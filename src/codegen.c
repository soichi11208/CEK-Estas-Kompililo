#include "codegen.h"
#include "parse.h"
#include "sema.h"
#include "diag.h"
#include <string.h>
#include <stdlib.h>

typedef struct { InitItem* items; int n; int pos; } InitCur;

static int td_field_index(TypeDef* td, const char* name);
static bool is_i128_ty(Type* t);

// 構造体型ID解決(前方宣言 typedef は本体定義後に名前で引き直す)
static int struct_id_of(Type* t) {
    extern Program g_program;
    if (!t) return -1;
    if (t->struct_id >= 0 && t->struct_id < g_program.n_type_defs) return t->struct_id;
    if (t->struct_name[0]) {
        for (int i = 0; i < g_program.n_type_defs; i++)
            if (g_program.type_defs[i].kind == t->kind &&
                g_program.type_defs[i].name && strcmp(g_program.type_defs[i].name, t->struct_name) == 0)
                return i;
    }
    return -1;
}
static int anon_member_containing(TypeDef* td, const char* name);

static FILE* g_out;
static int g_opt_level;
static int g_win64;
static int g_win64_save_off;
static int g_noopt_depth;

void codegen_set_win64(int on) { g_win64 = on; }

typedef struct {
    char* text;
    bool noopt;
} AsmLine;

static AsmLine* g_asm_lines;
static int g_n_asm_lines;
static int g_cap_asm_lines;
static Arena g_peep_arena;

void codegen_set_opt(int level) { g_opt_level = level; }

static void push_asm_line(const char* s, int len) {
    if (g_n_asm_lines == g_cap_asm_lines) {
        g_cap_asm_lines = g_cap_asm_lines ? g_cap_asm_lines * 2 : 1024;
        g_asm_lines = xrealloc(g_asm_lines, sizeof(AsmLine) * (size_t)g_cap_asm_lines);
    }
    char* copy = arena_alloc(&g_peep_arena, (size_t)len + 1);
    memcpy(copy, s, (size_t)len);
    copy[len] = '\0';
    g_asm_lines[g_n_asm_lines].text = copy;
    g_asm_lines[g_n_asm_lines].noopt = g_noopt_depth > 0;
    g_n_asm_lines++;
}

static int g_label_count;
static int g_str_count;
static int g_frame;   // 現在の関数のフレームサイズ
static int g_sp_depth; // 一時 push で積んだバイト数(call の 16 バイト整列用)
static Type* g_return_ty;
static int g_incoming_frame_slot;
static int g_sret_save_off;   // 戻り値が集成体の関数: %r10(sret ポインタ)の退避先 (0 = 対象外)
static int g_va_save_off;    // 可変引数関数: レジスタ保存領域の %rbp オフセット (0 = 対象外)
static int g_va_named_gp;    // 名前付き引数が使う GP レジスタ数
static int g_va_named_flt;   // 名前付き引数が使う SSE レジスタ数
static int g_va_named_stack; // 名前付き引数のうちスタック渡しの個数


static void emit(const char* fmt, ...) {
    va_list ap;
    if (g_opt_level <= 0) {
        va_start(ap, fmt);
        vfprintf(g_out, fmt, ap);
        va_end(ap);
        fputc('\n', g_out);
        return;
    }
    char stack_buf[512];
    va_start(ap, fmt);
    int n = vsnprintf(stack_buf, sizeof(stack_buf), fmt, ap);
    va_end(ap);
    char* buf = stack_buf;
    char* heap_buf = NULL;
    if (n >= (int)sizeof(stack_buf)) {
        heap_buf = xmalloc((size_t)n + 1);
        va_start(ap, fmt);
        vsnprintf(heap_buf, (size_t)n + 1, fmt, ap);
        va_end(ap);
        buf = heap_buf;
    }
    const char* p = buf;
    for (;;) {
        const char* nl = strchr(p, '\n');
        if (!nl) {
            push_asm_line(p, (int)strlen(p));
            break;
        }
        push_asm_line(p, (int)(nl - p));
        p = nl + 1;
    }
    free(heap_buf);
}

static int new_label(void) { return g_label_count++; }

static void sp_push_rax(void) { emit("\tpushq\t%%rax"); g_sp_depth += 8; }
static void sp_push_reg(const char* r) { emit("\tpushq\t%%%s", r); g_sp_depth += 8; }
static void sp_pop_reg(const char* r) { emit("\tpopq\t%%%s", r); g_sp_depth -= 8; }
int sema_frame_size(void);

static bool is_int_ty(Type* t) {
    if (!t) return true;
    switch (t->kind) {
    case T_BOOL: case T_CHAR: case T_SCHAR: case T_UCHAR:
    case T_SHORT: case T_USHORT: case T_INT: case T_UINT:
    case T_LONG: case T_ULONG: case T_LLONG: case T_ULLONG:
    case T_ENUM: case T_POINTER: case T_BITINT:
        return true;
    default: return false;
    }
}
#define MAX_CALL_ARGS 256   // 呼び出し引数の上限(stbir などの広い引数リスト対策)

static bool is_flt_ty(Type* t) { return t && (t->kind == T_HALF || t->kind == T_FLOAT || t->kind == T_DOUBLE || t->kind == T_LONGDOUBLE); }
// 引数の _Float16 は GPR で binary16 として渡す。
static bool passes_in_xmm(Type* t) { return is_flt_ty(t) && t->kind != T_HALF && t->kind != T_LONGDOUBLE; }
// x86-64 SysV: long double は X87 クラス。引数は 16 バイトのスタック渡し、戻り値は %st(0)。
static bool is_x87_ty(Type* t) { return t && t->kind == T_LONGDOUBLE; }
static bool is_cplx_ty(Type* t) { return t && t->kind == T_COMPLEX; }
static bool cplx_float_elem(Type* t) { return t && t->kind == T_COMPLEX && t->elem && t->elem->kind == T_FLOAT; }
static bool cplx_ld_elem(Type* t) { return t && t->kind == T_COMPLEX && t->elem && t->elem->kind == T_LONGDOUBLE; }
static void store_cplx_pair(Type* t, const char* base, int off);
static void load_cplx_pair(Type* t, const char* base, int off);
static int ty_size(Type* t) { extern int field_size_public(Type*); return field_size_public(t); }

// 整数クラスの小さな集成体は %rax と %rdx で返す。
static bool struct_ret_in_regs(Type* t) {
    extern Program g_program;
    if (!t) return false;
    if (t->kind != T_STRUCT && t->kind != T_UNION) return false;
    int sz = ty_size(t);
    if (sz <= 0 || sz > 16) return false;
    int id = struct_id_of(t);
    if (id < 0) return false;
    TypeDef* td = &g_program.type_defs[id];
    for (int i = 0; i < td->n_fields; i++) {
        Type* ft = td->fields[i].ty;
        if (!ft) continue;
        if (is_flt_ty(ft) || is_cplx_ty(ft)) return false;
        if (ft->kind == T_ARRAY) return false;
        if (ft->kind == T_STRUCT || ft->kind == T_UNION) {
            if (!struct_ret_in_regs(ft)) return false;
        }
    }
    return true;
}

static bool ty_is_signed(Type* t) { return t && t->is_signed; }
static bool type_is_bool(Type* t) { return t && t->kind == T_BOOL; }

static void emit_rodata_string(int id, const char* s, int length) {
    emit("\t.section .rodata");
    emit(".LC%d:", id);
    for (int offset = 0; offset < length;) {
        char buf[128];
        int pos = snprintf(buf, sizeof(buf), "\t.byte\t");
        for (int i = 0; i < 16 && offset < length; i++, offset++) {
            pos += snprintf(buf + pos, sizeof(buf) - (size_t)pos, "%s%u", i ? "," : "", (unsigned char)s[offset]);
        }
        emit("%s", buf);
    }
    emit("\t.byte\t0");
}

static struct { const char* src; int length; int id; } *g_strs;
static int g_n_strs;
static int g_str_capacity;

static int str_get_id(Expr* literal) {
    const char* bytes = literal->u.str.bytes;
    int length = literal->u.str.length;
    for (int i = 0; i < g_n_strs; i++) {
        if (g_strs[i].length == length && memcmp(g_strs[i].src, bytes, (size_t)length) == 0)
            return g_strs[i].id;
    }
    if (g_n_strs == g_str_capacity) {
        g_str_capacity = g_str_capacity ? g_str_capacity * 2 : 64;
        g_strs = xrealloc(g_strs, sizeof(*g_strs) * (size_t)g_str_capacity);
    }
    int id = g_str_count++;
    g_strs[g_n_strs].src = bytes;
    g_strs[g_n_strs].length = length;
    g_strs[g_n_strs].id = id;
    g_n_strs++;
    return id;
}

static int g_n_wstrs;
static int g_wstr_capacity;
static struct { const unsigned* units; int n; int width; int id; } *g_wstrs;

static int wstr_get_id(Expr* literal) {
    const unsigned* units = literal->u.wstr.cps;
    int n = literal->u.wstr.n;
    int width = ty_size(literal->ty->elem);
    for (int i = 0; i < g_n_wstrs; i++) {
        if (g_wstrs[i].width == width && g_wstrs[i].n == n &&
            memcmp(g_wstrs[i].units, units, sizeof(unsigned) * (size_t)n) == 0)
            return g_wstrs[i].id;
    }
    if (g_n_wstrs == g_wstr_capacity) {
        g_wstr_capacity = g_wstr_capacity ? g_wstr_capacity * 2 : 32;
        g_wstrs = xrealloc(g_wstrs, sizeof(*g_wstrs) * (size_t)g_wstr_capacity);
    }
    int id = g_label_count++;
    g_wstrs[g_n_wstrs].units = units;
    g_wstrs[g_n_wstrs].n = n;
    g_wstrs[g_n_wstrs].width = width;
    g_wstrs[g_n_wstrs].id = id;
    g_n_wstrs++;
    return id;
}

static void emit_rodata_wstring(int id, const unsigned* units, int n, int width) {
    emit("\t.section .rodata");
    emit("\t.balign\t%d", width);
    emit(".LW%d:", id);
    for (int i = 0; i <= n; i++)
        emit(width == 2 ? "\t.word\t%u" : "\t.long\t%u", units[i]);
    emit("\t.text");
}

static bool const_eval(Expr* e, int64_t* out);

static bool const_eval_real(Expr* expr, bool single, double* out);
static bool const_eval_ld(Expr* expr, long double* out);

static bool const_eval_truth(Expr* expr, bool* out) {
    if (expr->ty && expr->ty->kind == T_LONGDOUBLE) {
        long double value;
        if (!const_eval_ld(expr, &value)) return false;
        *out = value != 0.0L;
    } else if (is_flt_ty(expr->ty)) {
        double value;
        if (!const_eval_real(expr, false, &value)) return false;
        *out = value != 0.0;
    } else {
        int64_t value;
        if (!const_eval(expr, &value)) return false;
        *out = value != 0;
    }
    return true;
}

static bool const_real_to_integer(Expr* expr, Type* target, int64_t* out) {
    int width = target->kind == T_BITINT ? target->bit_width : ty_size(target) * 8;
    if (width < 1 || width > 64) return false;
    bool signed_target = target->is_signed;
    int exponent = signed_target ? width - 1 : width;

    if (expr->ty && expr->ty->kind == T_LONGDOUBLE) {
        long double value;
        if (!const_eval_ld(expr, &value)) return false;
        long double limit = 1.0L;
        for (int i = 0; i < exponent; i++) limit *= 2.0L;
        if (!(value < limit)) return false;
        if (signed_target) {
            if (value < -limit && value <= -limit - 1.0L) return false;
            *out = (int64_t)value;
        } else {
            if (value <= -1.0L) return false;
            *out = (int64_t)(uint64_t)value;
        }
        return true;
    }

    double value;
    if (!const_eval_real(expr, false, &value)) return false;
    double limit = 1.0;
    for (int i = 0; i < exponent; i++) limit *= 2.0;
    if (!(value < limit)) return false;
    if (signed_target) {
        // Fractions immediately below the minimum can truncate to the minimum.
        if (value < -limit && value <= -limit - 1.0) return false;
        *out = (int64_t)value;
    } else {
        if (value <= -1.0) return false;
        *out = (int64_t)(uint64_t)value;
    }
    return true;
}

static bool const_eval_raw(Expr* e, int64_t* out) {
    if (!e) return false;
    switch (e->kind) {
    case NK_INT: *out = e->u.int_v; return true;
    case NK_IDENT: {
        long long value;
        if (!e->var_slot || !eval_const_int(e, &value)) return false;
        *out = value;
        return true;
    }
    case NK_CHAR: *out = e->u.char_v; return true;
    case NK_BOOL: *out = 1; return true;
    case NK_SIZEOF: {
        int sz = 8;
        if (e->cast_ty) sz = ty_size(e->cast_ty);
        else if (e->u.sizeof_e.e && e->u.sizeof_e.e->ty) sz = ty_size(e->u.sizeof_e.e->ty);
        if (sz <= 0) return false;
        *out = sz; return true;
    }
    case NK_CAST:
        if (e->cast_ty->kind == T_BOOL) {
            bool truth;
            if (!const_eval_truth(e->u.sizeof_e.e, &truth)) return false;
            *out = truth;
            return true;
        }
        if (is_integer_type(e->cast_ty) && is_flt_ty(e->u.sizeof_e.e->ty))
            return const_real_to_integer(e->u.sizeof_e.e, e->cast_ty, out);
        if (!const_eval(e->u.sizeof_e.e, out)) return false;
        *out = convert_integer_constant(e->cast_ty, *out);
        return true;
    case NK_UNARY: {
        if (e->u.un.op == OP_NOT) {
            bool truth;
            if (!const_eval_truth(e->u.un.e, &truth)) return false;
            *out = !truth;
            return true;
        }
        int64_t v;
        if (!const_eval(e->u.un.e, &v)) return false;
        switch (e->u.un.op) {
        case OP_NEG: *out = (int64_t)(0ULL - (uint64_t)v); return true;
        case OP_POS: *out = v; return true;
        case OP_BIT_NOT: *out = ~v; return true;
        default: return false;
        }
    }
    case NK_TERNARY: {
        bool condition;
        if (!const_eval_truth(e->u.ternary.cond, &condition)) return false;
        return const_eval(condition ? e->u.ternary.then_ : e->u.ternary.else_, out);
    }
    case NK_BIN: {
        Op op = e->u.bin.op;
        Expr* left = e->u.bin.l;
        Expr* right = e->u.bin.r;
        if (op == OP_LOG_AND || op == OP_LOG_OR) {
            bool truth;
            if (!const_eval_truth(left, &truth)) return false;
            if ((op == OP_LOG_AND && truth) || (op == OP_LOG_OR && !truth)) {
                if (!const_eval_truth(right, &truth)) return false;
            }
            *out = truth;
            return true;
        }
        if (is_flt_ty(left->ty) || is_flt_ty(right->ty)) {
            Type* common = usual_arith(left->ty, right->ty);
            if (common->kind == T_LONGDOUBLE) {
                long double a, b;
                if (!const_eval_ld(left, &a) || !const_eval_ld(right, &b)) return false;
                switch (op) {
                case OP_EQ: *out = a == b; return true;
                case OP_NE: *out = a != b; return true;
                case OP_LT: *out = a < b; return true;
                case OP_LE: *out = a <= b; return true;
                case OP_GT: *out = a > b; return true;
                case OP_GE: *out = a >= b; return true;
                default: return false;
                }
            }
            bool single = common->kind == T_FLOAT;
            double a, b;
            if (!const_eval_real(left, single, &a) || !const_eval_real(right, single, &b))
                return false;
            switch (op) {
            case OP_EQ: *out = a == b; return true;
            case OP_NE: *out = a != b; return true;
            case OP_LT: *out = a < b; return true;
            case OP_LE: *out = a <= b; return true;
            case OP_GT: *out = a > b; return true;
            case OP_GE: *out = a >= b; return true;
            default: return false;
            }
        }
        int64_t l, r;
        if (!const_eval(left, &l) || !const_eval(right, &r)) return false;
        return fold_integer_binary(op, e->u.bin.arithmetic_ty, l, r, out);
    }
    default: return false;
    }
}

static bool const_eval(Expr* e, int64_t* out) {
    if (!const_eval_raw(e, out)) return false;
    *out = convert_integer_constant(e->ty, *out);
    return true;
}

static bool const_eval_real(Expr* expr, bool single, double* out) {
    if (is_integer_type(expr->ty)) {
        int64_t value;
        if (!const_eval(expr, &value)) return false;
        if (expr->ty->is_signed) {
            if (single) *out = (float)value;
            else *out = (double)value;
        } else {
            if (single) *out = (float)(uint64_t)value;
            else *out = (double)(uint64_t)value;
        }
        return true;
    }

    bool expr_single = expr->ty && expr->ty->kind == T_FLOAT;
    double result;
    switch (expr->kind) {
    case NK_FLOAT:
        result = expr->u.float_v;
        break;
    case NK_UNARY:
        if (expr->u.un.op != OP_POS && expr->u.un.op != OP_NEG) return false;
        if (!const_eval_real(expr->u.un.e, expr_single, &result)) return false;
        if (expr->u.un.op == OP_NEG) result = -result;
        break;
    case NK_CAST:
        if (!is_flt_ty(expr->ty) || !const_eval_real(expr->u.sizeof_e.e, expr_single, &result)) return false;
        break;
    case NK_TERNARY: {
        bool condition;
        if (!const_eval_truth(expr->u.ternary.cond, &condition)) return false;
        Expr* selected = condition ? expr->u.ternary.then_ : expr->u.ternary.else_;
        if (!const_eval_real(selected, expr_single, &result)) return false;
        break;
    }
    case NK_BIN: {
        double left, right;
        if (!const_eval_real(expr->u.bin.l, expr_single, &left) ||
            !const_eval_real(expr->u.bin.r, expr_single, &right)) return false;
        if (expr_single) {
            float a = (float)left, b = (float)right;
            switch (expr->u.bin.op) {
            case OP_ADD: result = a + b; break;
            case OP_SUB: result = a - b; break;
            case OP_MUL: result = a * b; break;
            case OP_DIV: result = a / b; break;
            default: return false;
            }
        } else {
            switch (expr->u.bin.op) {
            case OP_ADD: result = left + right; break;
            case OP_SUB: result = left - right; break;
            case OP_MUL: result = left * right; break;
            case OP_DIV: result = left / right; break;
            default: return false;
            }
        }
        break;
    }
    default:
        return false;
    }
    if (single || expr_single) result = (float)result;
    *out = result;
    return true;
}

// long double の定数評価 (80bit 精度を保つ)。
static bool const_eval_ld(Expr* expr, long double* out) {
    if (!expr) return false;
    if (is_integer_type(expr->ty)) {
        int64_t value;
        if (!const_eval(expr, &value)) return false;   // 型は const_eval が反映済み
        *out = (long double)value;
        return true;
    }
    // 式の型が double/float なら、そこで丸めてから long double へ。
    if (expr->ty && expr->ty->kind != T_LONGDOUBLE) {
        double d;
        if (!const_eval_real(expr, expr->ty && expr->ty->kind == T_FLOAT, &d)) return false;
        *out = (long double)d;
        return true;
    }
    switch (expr->kind) {
    case NK_FLOAT:
        *out = expr->float_ld;
        return true;
    case NK_UNARY:
        if (expr->u.un.op != OP_POS && expr->u.un.op != OP_NEG) return false;
        if (!const_eval_ld(expr->u.un.e, out)) return false;
        if (expr->u.un.op == OP_NEG) *out = -*out;
        return true;
    case NK_CAST: {
        Expr* src = expr->u.sizeof_e.e;
        if (is_integer_type(src->ty)) {
            int64_t value;
            if (!const_eval(src, &value)) return false;
            *out = (long double)value;
            return true;
        }
        if (src->ty && src->ty->kind != T_LONGDOUBLE) {
            double d;
            if (!const_eval_real(src, src->ty && src->ty->kind == T_FLOAT, &d)) return false;
            *out = (long double)d;
            return true;
        }
        return const_eval_ld(src, out);
    }
    case NK_TERNARY: {
        bool condition;
        if (!const_eval_truth(expr->u.ternary.cond, &condition)) return false;
        return const_eval_ld(condition ? expr->u.ternary.then_ : expr->u.ternary.else_, out);
    }
    case NK_BIN: {
        long double a, b;
        if (!const_eval_ld(expr->u.bin.l, &a) || !const_eval_ld(expr->u.bin.r, &b)) return false;
        switch (expr->u.bin.op) {
        case OP_ADD: *out = a + b; return true;
        case OP_SUB: *out = a - b; return true;
        case OP_MUL: *out = a * b; return true;
        case OP_DIV: *out = a / b; return true;
        default: return false;
        }
    }
    default:
        return false;
    }
}

// 複素数定数式の評価 (要素型 float のときは single=true で丸める)。
static bool const_eval_cplx(Expr* expr, bool single, double* re, double* im) {
    if (!expr) return false;
    if (expr->ty && expr->ty->kind == T_COMPLEX) {
        switch (expr->kind) {
        case NK_CPLX:
            *re = expr->u.cplx.re; *im = expr->u.cplx.im; return true;
        case NK_UNARY: {
            if (expr->u.un.op != OP_POS && expr->u.un.op != OP_NEG) break;
            if (!const_eval_cplx(expr->u.un.e, single, re, im)) return false;
            if (expr->u.un.op == OP_NEG) { *re = -*re; *im = -*im; }
            return true;
        }
        case NK_CAST:
            return const_eval_cplx(expr->u.sizeof_e.e, single, re, im);
        case NK_TERNARY: {
            bool cond;
            if (!const_eval_truth(expr->u.ternary.cond, &cond)) return false;
            return const_eval_cplx(cond ? expr->u.ternary.then_ : expr->u.ternary.else_, single, re, im);
        }
        case NK_BIN: {
            double ar, ai, br, bi;
            if (!const_eval_cplx(expr->u.bin.l, single, &ar, &ai)) return false;
            if (!const_eval_cplx(expr->u.bin.r, single, &br, &bi)) return false;
            switch (expr->u.bin.op) {
            case OP_ADD: *re = ar + br; *im = ai + bi; break;
            case OP_SUB: *re = ar - br; *im = ai - bi; break;
            case OP_MUL: *re = ar * br - ai * bi; *im = ar * bi + ai * br; break;
            case OP_DIV: {
                double den = br * br + bi * bi;
                *re = (ar * br + ai * bi) / den;
                *im = (ai * br - ar * bi) / den;
                break;
            }
            default: return false;
            }
            if (single) { *re = (float)*re; *im = (float)*im; }
            return true;
        }
        default: break;
        }
    }
    double v;
    if (!const_eval_real(expr, single, &v)) return false;
    *re = v; *im = 0.0;
    return true;
}

// long double _Complex の定数評価 (実数オペランドも許容する)
static bool const_eval_cld(Expr* expr, long double* re, long double* im) {
    if (!expr) return false;
    if (expr->ty && is_cplx_ty(expr->ty)) {
        switch (expr->kind) {
        case NK_CPLX:
            *re = (long double)expr->u.cplx.re; *im = (long double)expr->u.cplx.im; return true;
        case NK_UNARY: {
            if (expr->u.un.op != OP_POS && expr->u.un.op != OP_NEG) break;
            if (!const_eval_cld(expr->u.un.e, re, im)) return false;
            if (expr->u.un.op == OP_NEG) { *re = -*re; *im = -*im; }
            return true;
        }
        case NK_CAST:
            return const_eval_cld(expr->u.sizeof_e.e, re, im);
        case NK_TERNARY: {
            bool cond;
            if (!const_eval_truth(expr->u.ternary.cond, &cond)) return false;
            return const_eval_cld(cond ? expr->u.ternary.then_ : expr->u.ternary.else_, re, im);
        }
        case NK_BIN: {
            long double ar, ai, br, bi;
            if (!const_eval_cld(expr->u.bin.l, &ar, &ai)) return false;
            if (!const_eval_cld(expr->u.bin.r, &br, &bi)) return false;
            switch (expr->u.bin.op) {
            case OP_ADD: *re = ar + br; *im = ai + bi; return true;
            case OP_SUB: *re = ar - br; *im = ai - bi; return true;
            case OP_MUL: *re = ar * br - ai * bi; *im = ar * bi + ai * br; return true;
            case OP_DIV: {
                long double den = br * br + bi * bi;
                *re = (ar * br + ai * bi) / den;
                *im = (ai * br - ar * bi) / den;
                return true;
            }
            default: return false;
            }
        }
        default: break;
        }
    }
    long double v;
    if (!const_eval_ld(expr, &v)) return false;
    *re = v; *im = 0.0L;
    return true;
}

// 静的初期化子の書き込みはオフセット順に出力する。
typedef struct {
    int off;
    int sz;
    long long val;
    char* sym;      // 非 NULL なら .quad シンボル
} GWrite;

static GWrite* g_writes;
static int g_n_writes;

static void gwrite_add(int off, int sz, long long val, char* sym);

// ビットフィールド書き込み: 同じ格納単位の既存エントリへビットマージする
static void gwrite_add_bit(int off, int sz, long long val, int bit_off, int bit_width) {
    long long mask = (bit_width >= 64) ? -1LL : ((1LL << bit_width) - 1);
    unsigned long long umask = (unsigned long long)mask;
    long long shifted = (long long)(((unsigned long long)(val & mask)) << bit_off);
    for (int i = 0; i < g_n_writes; i++) {
        if (g_writes[i].off == off && g_writes[i].sz == sz && !g_writes[i].sym) {
            g_writes[i].val = (long long)(((unsigned long long)g_writes[i].val & ~(umask << bit_off)) | (unsigned long long)shifted);
            return;
        }
    }
    gwrite_add(off, sz, shifted, NULL);
}

static void gwrite_add(int off, int sz, long long val, char* sym) {
    g_writes = xrealloc(g_writes, sizeof(GWrite) * (g_n_writes + 1));
    g_writes[g_n_writes].off = off;
    g_writes[g_n_writes].sz = sz;
    g_writes[g_n_writes].val = val;
    g_writes[g_n_writes].sym = sym;
    g_n_writes++;
}

static int gwrite_cmp(const void* a, const void* b) {
    const GWrite* x = a;
    const GWrite* y = b;
    return x->off - y->off;
}

static void gwrite_flush(int total) {
    qsort(g_writes, g_n_writes, sizeof(GWrite), gwrite_cmp);
    int off = 0;
    for (int i = 0; i < g_n_writes; i++) {
        GWrite* w = &g_writes[i];
        if (w->off < off) continue;         // 重複は無視
        if (w->off > off) { emit("\t.zero\t%d", w->off - off); off = w->off; }
        if (w->sym) { emit("\t.quad\t%s", w->sym); off += 8; continue; }
        switch (w->sz) {
        case 1: emit("\t.byte\t%lld", w->val); break;
        case 2: emit("\t.word\t%lld", w->val); break;
        case 4: emit("\t.long\t%lld", w->val); break;
        default: emit("\t.quad\t%lld", w->val); break;
        }
        off += w->sz;
    }
    if (total > off) emit("\t.zero\t%d", total - off);
    g_n_writes = 0;
}

static void emit_global_init(Type* t, int off, Expr* init);
static void emit_ginit_object(Type* t, int off, InitCur* c, bool is_top);

// IEEE binary16 のビット列を計算する(定数初期化用、丸めは nearest even)。
static long long half_bits(double d) {
    float f = (float)d;
    unsigned x;
    memcpy(&x, &f, sizeof(x));
    unsigned sign = (x >> 16) & 0x8000u;
    unsigned raw = x & 0x7fffffffu;
    unsigned exp = (raw >> 23) & 0xffu;
    unsigned mant = raw & 0x7fffffu;
    if (exp == 0xff) return (long long)(sign | (mant ? 0x7e00u : 0x7c00u));
    int e = (int)exp - 127 + 15;
    if (e >= 31) return (long long)(sign | 0x7c00u);            // オーバーフローは Inf
    if (e <= 0) {                                               // 非正規
        if (e < -10) return (long long)sign;
        unsigned m = mant | 0x800000u;
        unsigned shift = (unsigned)(14 - e);
        unsigned r = m >> shift;
        if ((m >> (shift - 1)) & 1u) {
            unsigned low = (1u << (shift - 1)) - 1u;
            if ((m & low) || (r & 1u)) r++;
        }
        return (long long)(sign | r);
    }
    unsigned r = ((unsigned)e << 10) | (mant >> 13);
    if ((mant >> 12) & 1u) { if ((mant & 0xfffu) || (r & 1u)) r++; }
    return (long long)(sign | r);
}


static bool const_eval_u128(Expr* e, unsigned long long* lo, unsigned long long* hi);
static bool ce128_scalar(Expr* e, unsigned long long* lo, unsigned long long* hi) {
    if (is_i128_ty(e->ty)) return const_eval_u128(e, lo, hi);
    if (e->ty && is_flt_ty(e->ty)) {   // 浮動小数 → 整数 (0 方向)
        long double d;
        if (!const_eval_ld(e, &d)) return false;
        if (d != d || d >= 1.70141183460469231731687303715884105728e38L ||
            d <= -1.70141183460469231731687303715884105728e38L) { *lo = 0; *hi = 0; return true; }
        bool neg = d < 0;
        if (neg) d = -d;
        unsigned long long hi_v = 0, lo_v = 0;
        if (d > 0) {
            long double scale = 18446744073709551616.0L;   // 2^64
            long double hi_f = floorl(d / scale);
            long double lo_f = d - hi_f * scale;
            hi_v = (unsigned long long)hi_f;
            lo_v = (unsigned long long)lo_f;
        }
        if (neg) { lo_v = ~lo_v; hi_v = ~hi_v; lo_v += 1; if (lo_v == 0) hi_v += 1; }
        *lo = lo_v; *hi = hi_v;
        return true;
    }
    int64_t v = 0;
    if (!const_eval(e, &v)) return false;
    *lo = (unsigned long long)v;
    *hi = (v < 0) ? ~0ULL : 0ULL;
    return true;
}
static bool const_eval_u128(Expr* e, unsigned long long* lo, unsigned long long* hi) {
    if (!e) { *lo = 0; *hi = 0; return true; }
    switch (e->kind) {
    case NK_INT:
        *lo = (unsigned long long)e->u.int_v;
        *hi = (e->u.int_v < 0) ? ~0ULL : 0ULL;
        return true;
    case NK_CHAR: *lo = (unsigned long long)e->u.char_v; *hi = (e->u.char_v < 0) ? ~0ULL : 0ULL; return true;
    case NK_BOOL: *lo = 1; *hi = 0; return true;
    case NK_NULL: *lo = 0; *hi = 0; return true;
    case NK_CAST: {
        Expr* op = e->u.sizeof_e.e;
        if (!ce128_scalar(op, lo, hi)) return false;
        Type* dst = e->cast_ty ? e->cast_ty : e->ty;
        if (dst && is_i128_ty(dst)) return true;
        int bytes = dst ? ty_size(dst) : 8;
        if (bytes < 1) bytes = 1;
        if (bytes < 8) {
            unsigned long long mask = (1ULL << (bytes * 8)) - 1;
            *lo &= mask;
            bool sgn = ty_is_signed(dst) && ((*lo >> (bytes * 8 - 1)) & 1);
            *hi = sgn ? ~0ULL : 0ULL;
            if (sgn) *lo |= ~mask;
        } else if (bytes == 8) {
            *hi = ty_is_signed(dst) && ((*lo >> 63) & 1) ? ~0ULL : 0ULL;
        }
        return true;
    }
    case NK_UNARY: {
        unsigned long long a, b;
        if (!const_eval_u128(e->u.un.e, &a, &b)) return false;
        switch (e->u.un.op) {
        case OP_NEG: *lo = ~a + 1; *hi = ~b + ((*lo == 0) ? 1 : 0); return true;
        case OP_BIT_NOT: *lo = ~a; *hi = ~b; return true;
        case OP_NOT: *lo = (a == 0 && b == 0) ? 0 : 1; *hi = 0; return true;
        default: return false;
        }
    }
    case NK_BIN: {
        unsigned long long al, ah, bl, bh;
        if (!const_eval_u128(e->u.bin.l, &al, &ah)) return false;
        if (!const_eval_u128(e->u.bin.r, &bl, &bh)) return false;
        switch (e->u.bin.op) {
        case OP_ADD: {
            unsigned long long l = al + bl;
            *hi = ah + bh + (l < al ? 1 : 0);
            *lo = l; return true;
        }
        case OP_SUB: {
            unsigned long long l = al - bl;
            *hi = ah - bh - (al < bl ? 1 : 0);
            *lo = l; return true;
        }
        case OP_MUL: {
            unsigned long long a0 = al & 0xffffffffULL, a1 = al >> 32;
            unsigned long long b0 = bl & 0xffffffffULL, b1 = bl >> 32;
            unsigned long long p00 = a0 * b0, p01 = a0 * b1, p10 = a1 * b0, p11 = a1 * b1;
            unsigned long long mid = (p00 >> 32) + (p01 & 0xffffffffULL) + (p10 & 0xffffffffULL);
            *lo = (p00 & 0xffffffffULL) | (mid << 32);
            *hi = p11 + (p01 >> 32) + (p10 >> 32) + (mid >> 32) + al * bh + ah * bl;
            return true;
        }
        case OP_BIT_AND: *lo = al & bl; *hi = ah & bh; return true;
        case OP_BIT_OR:  *lo = al | bl; *hi = ah | bh; return true;
        case OP_BIT_XOR: *lo = al ^ bl; *hi = ah ^ bh; return true;
        case OP_SHL: {
            unsigned long long n = bl & 127;
            if (n == 0) { *lo = al; *hi = ah; }
            else if (n < 64) { *lo = al << n; *hi = (ah << n) | (al >> (64 - n)); }
            else { *lo = 0; *hi = al << (n - 64); }
            return true;
        }
        case OP_SHR: {
            unsigned long long n = bl & 127;
            if (n == 0) { *lo = al; *hi = ah; }
            else if (n < 64) { *lo = (al >> n) | (ah << (64 - n)); *hi = ah >> n; }
            else { *lo = ah >> (n - 64); *hi = 0; }
            return true;
        }
        case OP_EQ: *lo = (al == bl && ah == bh); *hi = 0; return true;
        case OP_NE: *lo = !(al == bl && ah == bh); *hi = 0; return true;
        case OP_LOG_AND: *lo = ((al | ah) != 0) && ((bl | bh) != 0); *hi = 0; return true;
        case OP_LOG_OR:  *lo = ((al | ah) != 0) || ((bl | bh) != 0); *hi = 0; return true;
        default: return false;
        }
    }
    case NK_TERNARY: {
        bool c;
        if (!const_eval_truth(e->u.ternary.cond, &c)) return false;
        return const_eval_u128(c ? e->u.ternary.then_ : e->u.ternary.else_, lo, hi);
    }
    default:
        return ce128_scalar(e, lo, hi);
    }
}

static void emit_ginit_scalar(Type* t, int off, Expr* v) {
    int sz = ty_size(t);
    if (sz <= 0) sz = 8;
    if (!v) return;
    if (is_i128_ty(t)) {   // 128bit: 下位/上位ワードを 8 バイトずつ
        unsigned long long lo = 0, hi = 0;
        if (!const_eval_u128(v, &lo, &hi)) {
            diag_error(v->line, v->col, "cannot evaluate 128-bit initializer at compile time");
            return;
        }
        gwrite_add(off, 8, (long long)lo, NULL);
        gwrite_add(off + 8, 8, (long long)hi, NULL);
        return;
    }
    if (v->kind == NK_STR && t && t->kind == T_ARRAY) {
        const char* str = v->u.str.bytes;
        int n = v->u.str.length;
        if (t->array_count > 0 && t->array_count < n) n = t->array_count;
        for (int i = 0; i < n; i++) gwrite_add(off + i, 1, (unsigned char)str[i], NULL);
        return;
    }
    if (v->kind == NK_WSTR) {
        if (t && t->kind == T_ARRAY) {
            int width = ty_size(t->elem);
            for (int k = 0; k <= v->u.wstr.n && k < t->array_count; k++)
                gwrite_add(off + k * width, width, (long long)v->u.wstr.cps[k], NULL);
        } else {
            char label[64];
            snprintf(label, sizeof(label), ".LW%d", wstr_get_id(v));
            gwrite_add(off, 8, 0, strdup(label));
        }
        return;
    }
    if (cplx_ld_elem(t)) {
        long double re, im;
        if (!const_eval_cld(v, &re, &im)) {
            diag_error(v->line, v->col, "cannot evaluate complex initializer at compile time");
            return;
        }
        unsigned char buf[16];
        memset(buf, 0, sizeof(buf));
        memcpy(buf, &re, 10);
        for (int k = 0; k < 16; k++) gwrite_add(off + k, 1, buf[k], NULL);
        memset(buf, 0, sizeof(buf));
        memcpy(buf, &im, 10);
        for (int k = 0; k < 16; k++) gwrite_add(off + 16 + k, 1, buf[k], NULL);
        return;
    }
    if (is_cplx_ty(t)) {
        double re, im;
        bool single = cplx_float_elem(t);
        if (!const_eval_cplx(v, single, &re, &im)) {
            diag_error(v->line, v->col, "cannot evaluate complex initializer at compile time");
            return;
        }
        if (single) {
            float fr = (float)re, fi = (float)im;
            uint32_t br, bi;
            memcpy(&br, &fr, sizeof(br));
            memcpy(&bi, &fi, sizeof(bi));
            gwrite_add(off, 4, br, NULL);
            gwrite_add(off + 4, 4, bi, NULL);
        } else {
            uint64_t br, bi;
            memcpy(&br, &re, sizeof(br));
            memcpy(&bi, &im, sizeof(bi));
            gwrite_add(off, 8, (long long)br, NULL);
            gwrite_add(off + 8, 8, (long long)bi, NULL);
        }
        return;
    }
    if (is_flt_ty(t)) {
        if (t->kind == T_LONGDOUBLE) {
            long double ld;
            if (!const_eval_ld(v, &ld)) {
                diag_error(v->line, v->col, "cannot evaluate floating-point initializer at compile time");
                return;
            }
            unsigned char buf[16];
            memset(buf, 0, sizeof(buf));
            memcpy(buf, &ld, 10);   // x86-64 の long double は先頭 10 バイト
            for (int k = 0; k < 16; k++) gwrite_add(off + k, 1, buf[k], NULL);
            return;
        }
        double value;
        if (!const_eval_real(v, t->kind == T_FLOAT, &value)) {
            diag_error(v->line, v->col, "cannot evaluate floating-point initializer at compile time");
            return;
        }
        if (t->kind == T_HALF) {
            gwrite_add(off, 2, half_bits(value), NULL);
        } else if (t->kind == T_FLOAT) {
            float single = (float)value;
            uint32_t bits;
            memcpy(&bits, &single, sizeof(bits));
            gwrite_add(off, 4, bits, NULL);
        } else {
            uint64_t bits;
            memcpy(&bits, &value, sizeof(bits));
            gwrite_add(off, 8, (long long)bits, NULL);
        }
        return;
    }
    if (is_integer_type(t)) {
        int64_t value;
        bool valid;
        if (t->kind == T_BOOL) {
            bool truth;
            valid = const_eval_truth(v, &truth);
            value = valid && truth;
        } else {
            valid = is_flt_ty(v->ty) ? const_real_to_integer(v, t, &value) : const_eval(v, &value);
        }
        if (valid) gwrite_add(off, sz, convert_integer_constant(t, value), NULL);
        else diag_error(v->line, v->col, "cannot evaluate integer initializer at compile time");
        return;
    }
    if (v->kind == NK_IDENT || (v->kind == NK_STR && sz == 8)) {
        char* sym;
        if (v->kind == NK_STR) { char buf[64]; snprintf(buf, sizeof(buf), ".LC%d", str_get_id(v)); sym = strdup(buf); }
        else sym = strdup(v->u.ident.name);
        gwrite_add(off, 8, 0, sym);
        return;
    }
    int64_t val;
    if (const_eval(v, &val)) gwrite_add(off, sz, convert_integer_constant(t, val), NULL);
}

static void emit_ginit_object(Type* t, int off, InitCur* c, bool is_top);

static Expr* ginit_find_initializer(const char* name) {
    if (!name) return NULL;
    for (int i = 0; i < g_program.n_globals; i++) {
        GlobalDecl* gd = &g_program.globals[i];
        if (gd->name && strcmp(gd->name, name) == 0 && gd->init) return gd->init;
    }
    return NULL;
}

// 初期化子リストの idx 番目(指定子 [n] を含む)の値を返す。
static Expr* ginit_list_item(Expr* list, long long idx) {
    if (!list || list->kind != NK_INIT_LIST) return NULL;
    long long pos = 0;
    for (int i = 0; i < list->u.init.n; i++) {
        InitItem* it = &list->u.init.items[i];
        if (it->index >= 0) pos = it->index;
        if (pos == idx) return it->value;
        pos++;
    }
    return NULL;
}

static void emit_ginit_from_value(Type* t, int off, Expr* v) {
    if (!v) return;
    if (v->kind == NK_INIT_LIST) {
        InitCur sub = { v->u.init.items, v->u.init.n, 0 };
        emit_ginit_object(t, off, &sub, true);
    } else if (v->kind == NK_COMPOUND && v->u.compound.init &&
               v->u.compound.init->kind == NK_INIT_LIST) {
        InitCur sub = { v->u.compound.init->u.init.items, v->u.compound.init->u.init.n, 0 };
        emit_ginit_object(t, off, &sub, true);
    } else if (v->kind == NK_INDEX && v->u.index.base && v->u.index.base->kind == NK_IDENT) {
        int64_t idx = 0;
        Expr* init = ginit_find_initializer(v->u.index.base->u.ident.name);
        Expr* item = const_eval(v->u.index.index, &idx) ? ginit_list_item(init, idx) : NULL;
        if (item) { emit_ginit_from_value(t, off, item); return; }
        emit_ginit_scalar(t, off, v);
    } else if (t && (t->kind == T_STRUCT || t->kind == T_UNION || t->kind == T_ARRAY) &&
               v->kind == NK_IDENT) {
        Expr* init = ginit_find_initializer(v->u.ident.name);
        if (init) { emit_ginit_from_value(t, off, init); return; }
        emit_ginit_scalar(t, off, v);
    } else {
        emit_ginit_scalar(t, off, v);
    }
}

static void emit_ginit_object(Type* t, int off, InitCur* c, bool is_top) {
    if (!t) return;
    if (!is_top && c->pos < c->n) {
        InitItem* it = &c->items[c->pos];
        if (it->value && it->value->kind == NK_INIT_LIST && !it->member && it->index < 0) {
            InitCur sub = { it->value->u.init.items, it->value->u.init.n, 0 };
            c->pos++;
            emit_ginit_object(t, off, &sub, true);
            return;
        }
        if (!it->member && it->index < 0 && it->value &&
            (it->value->kind == NK_INDEX || it->value->kind == NK_IDENT) &&
            it->value->ty && (it->value->ty->kind == T_STRUCT || it->value->ty->kind == T_UNION ||
                               it->value->ty->kind == T_ARRAY) &&
            (t->kind == T_STRUCT || t->kind == T_UNION || t->kind == T_ARRAY)) {
            c->pos++;
            emit_ginit_from_value(t, off, it->value);
            return;
        }
        if (it->value && it->value->kind == NK_COMPOUND && !it->member && it->index < 0 &&
            (t->kind == T_STRUCT || t->kind == T_UNION || t->kind == T_ARRAY) &&
            it->value->u.compound.init && it->value->u.compound.init->kind == NK_INIT_LIST) {
            InitCur sub = { it->value->u.compound.init->u.init.items,
                            it->value->u.compound.init->u.init.n, 0 };
            c->pos++;
            emit_ginit_object(t, off, &sub, true);
            return;
        }
    }
    if (t->kind == T_ARRAY) {
        int esz = ty_size(t->elem);
        if (esz <= 0) esz = 1;
        int cnt = t->array_count > 0 ? t->array_count : (1 << 20);
        int i = 0;
        while (c->pos < c->n) {
            InitItem* it = &c->items[c->pos];
            if (it->member) break;
            if (it->value && it->value->kind == NK_STR && esz == 1) {
                emit_ginit_scalar(t, off, it->value);
                c->pos++;
                return;
            }
            if (it->value && it->value->kind == NK_WSTR &&
                esz == ty_size(it->value->ty->elem)) {
                emit_ginit_scalar(t, off, it->value);
                c->pos++;
                return;
            }
            int idx = it->index >= 0 ? (int)it->index : i;
            if (idx < 0 || idx >= cnt) break;
            if (it->index >= 0) {
                // [n] をここで消費し、値を要素へ渡す。
                c->pos++;
                emit_ginit_from_value(t->elem, off + idx * esz, it->value);
            } else {
                emit_ginit_object(t->elem, off + idx * esz, c, false);
            }
            i = idx + 1;
        }
        return;
    }
    if (t->kind == T_STRUCT || t->kind == T_UNION) {
        int tidx = struct_id_of(t);
        if (tidx < 0 || tidx >= g_program.n_type_defs) return;
        TypeDef* td = &g_program.type_defs[tidx];
        int nf = (t->kind == T_UNION) ? (td->n_fields > 0 ? 1 : 0) : td->n_fields;
        int i = 0;
        while (c->pos < c->n) {
            InitItem* it = &c->items[c->pos];
            if (it->index >= 0) break;
            int fi;
            if (it->member) {
                fi = td_field_index(td, it->member);
                if (fi < 0) {
                    int a = anon_member_containing(td, it->member);
                    if (a >= 0) {
                        emit_ginit_object(td->fields[a].ty, off + td->fields[a].offset, c, false);
                        i = a + 1;
                        continue;
                    }
                    if (is_top) { c->pos++; continue; }
                    break;
                }
            } else {
                // 名前なしビットフィールド / :0 は位置初期化の対象外
                while (i < nf && td->fields[i].name && td->fields[i].name[0] == '\0' &&
                       (td->fields[i].bit_width > 0 || td->fields[i].size == 0) &&
                       !(td->fields[i].ty && (td->fields[i].ty->kind == T_STRUCT || td->fields[i].ty->kind == T_UNION)))
                    i++;
                if (i >= nf) break;
                fi = i;
            }
            if (td->fields[fi].bit_width > 0) {
                if (c->pos < c->n && c->items[c->pos].value) {
                    int64_t bval;
                    if (const_eval(c->items[c->pos].value, &bval)) {
                        gwrite_add_bit(off + td->fields[fi].offset, td->fields[fi].size,
                                       (long long)bval, td->fields[fi].bit_offset, td->fields[fi].bit_width);
                    }
                    c->pos++;
                }
                i = fi + 1;
                continue;
            }
            if (it->member) {
                // .name 指定子: 項目をここで消費してフィールドへ渡す
                Expr* v = it->value;
                c->pos++;
                emit_ginit_from_value(td->fields[fi].ty, off + td->fields[fi].offset, v);
                i = fi + 1;
                continue;
            }
            emit_ginit_object(td->fields[fi].ty, off + td->fields[fi].offset, c, false);
            i = fi + 1;
        }
        return;
    }
    if (c->pos >= c->n) return;
    emit_ginit_from_value(t, off, c->items[c->pos].value);
    c->pos++;
}

static void emit_global_init(Type* t, int off, Expr* init) {
    if (!init) return;
    if (init->kind != NK_INIT_LIST) { emit_ginit_scalar(t, off, init); return; }
    InitCur c = { init->u.init.items, init->u.init.n, 0 };
    emit_ginit_object(t, off, &c, true);
}

static void emit_globals(Program* p) {
    int bss_idx = 0;
    (void)bss_idx;
    for (int i = 0; i < p->n_globals; i++) {
        GlobalDecl* gd = &p->globals[i];
        if (gd->is_extern && !gd->init) continue;   // extern 宣言は記憶域を出力しない(他オブジェクトの定義を参照)
        int sz = ty_size(gd->ty);
        int alignment = field_align_public(gd->ty);
        if (gd->alignment > alignment) alignment = gd->alignment;
        bool has_init = gd->init != NULL;
        int64_t ival = 0;
        bool is_zero_scalar = false;
        if (gd->init && gd->init->kind == NK_INT) ival = gd->init->u.int_v;
        if (gd->init && gd->init->kind == NK_FLOAT) has_init = true;
        is_zero_scalar = (gd->init == NULL) || (gd->init->kind == NK_INT && ival == 0);
        if (is_zero_scalar) {
            emit(gd->is_thread_local ? "\t.section\t.tbss,\"awT\",@nobits" : "\t.bss");
            emit("\t.balign\t%d", alignment);
            if (!gd->is_static) emit("\t.globl\t%s", gd->name);
            if (!gd->is_static) emit("\t.type\t%s, @object", gd->name);
            emit("%s:", gd->name);
            emit("\t.zero\t%d", sz);
            if (!gd->is_static) emit("\t.size\t%s, %d", gd->name, sz);
        } else if (has_init) {
            emit(gd->is_thread_local ? "\t.section\t.tdata,\"awT\",@progbits" : "\t.data");
            emit("\t.balign\t%d", alignment);
            if (!gd->is_static) emit("\t.globl\t%s", gd->name);
            if (!gd->is_static) emit("\t.type\t%s, @object", gd->name);
            emit("%s:", gd->name);
            if (gd->ty && (gd->ty->kind == T_ARRAY || gd->ty->kind == T_STRUCT || gd->ty->kind == T_UNION || is_cplx_ty(gd->ty))) {
                emit_global_init(gd->ty, 0, gd->init);
                gwrite_flush(sz);
                if (!gd->is_static) emit("\t.size\t%s, %d", gd->name, sz);
                continue;
            }
            if (is_integer_type(gd->ty) || is_flt_ty(gd->ty)) {
                emit_global_init(gd->ty, 0, gd->init);
                gwrite_flush(sz);
                if (!gd->is_static) emit("\t.size\t%s, %d", gd->name, sz);
                continue;
            }
            if (gd->init->kind == NK_STR) {
                emit("\t.quad\t.LC%d", str_get_id(gd->init));
            } else if (gd->init->kind == NK_WSTR) {
                emit("\t.quad\t.LW%d", wstr_get_id(gd->init));
            } else if (gd->init->kind == NK_FLOAT) {
                emit("\t.quad\t0x%016" PRIx64, *(uint64_t*)&gd->init->u.float_v);
            } else if (gd->init->kind == NK_IDENT) {
                emit("\t.quad\t%s", gd->init->u.ident.name);
            } else if (gd->init->kind == NK_INT) {
                int64_t v;
                if (const_eval(gd->init, &v)) {
                    switch (sz) {
                    case 1: emit("\t.byte\t%lld", (long long)v); break;
                    case 2: emit("\t.word\t%lld", (long long)v); break;
                    case 4: emit("\t.long\t%lld", (long long)v); break;
                    default: emit("\t.quad\t%lld", (long long)v); break;
                    }
                }
            } else if (const_eval(gd->init, &ival)) {
                switch (sz) {
                case 1: emit("\t.byte\t%lld", (long long)ival); break;
                case 2: emit("\t.word\t%lld", (long long)ival); break;
                case 4: emit("\t.long\t%lld", (long long)ival); break;
                default: emit("\t.quad\t%lld", (long long)ival); break;
                }
            } else {
                emit("\t.quad\t0");
            }
        } else {
            emit("\t.bss");
            emit("\t.balign\t%d", alignment);
            if (!gd->is_static) emit("\t.globl\t%s", gd->name);
            if (!gd->is_static) emit("\t.type\t%s, @object", gd->name);
            emit("%s:", gd->name);
            emit("\t.zero\t%d", sz);
            if (!gd->is_static) emit("\t.size\t%s, %d", gd->name, sz);
        }
    }
}

static VarInfo* var_of(const char* name, int slot) {
    if (slot > 0) {
        VarInfo* v = sema_var_at(slot - 1);
        if (v) return v;
    }
    return sema_find_var(name);
}

// 静的記憶域のシンボル名(static ローカルは別名を持つ)
static const char* sym_of(VarInfo* v, const char* name) {
    return (v && v->asm_name) ? v->asm_name : name;
}

// %rax に「アドレス」を入れる(実体 address of)
static int g_pic;   // 1: 位置独立コード (-fPIC / -shared)

void codegen_set_pic(int on) { g_pic = on; }

static int global_is_preemptible(VarInfo* v) {
    if (!v || !v->is_global) return 0;
    if (v->asm_name) return 0;                       // static ローカル
    if (v->global_decl && (v->global_decl->is_static || v->global_decl->is_constexpr)) return 0;
    return 1;
}

static void gen_addr_slot(const char* name, int slot) {
    VarInfo* v = var_of(name, slot);
    if (!v || v->fn) {
        emit("\tmovq\t%s@GOTPCREL(%%rip), %%rax", name);
    } else if (v->vla_object_type) {
        emit("\tmovq\t%d(%%rbp), %%rax", v->offset);
    } else if (v->is_global && v->is_thread_local) {
        if (g_pic) {
            // general-dynamic: __tls_get_addr に問い合わせる
            emit("\tleaq\t%s@tlsgd(%%rip), %%rdi", sym_of(v, name));
            emit("\tcall\t__tls_get_addr@PLT");
        } else {
            // ローカル実行モデル TLS: %fs:0 + tpoff
            emit("\tmovq\t%%fs:0, %%rax");
            emit("\tleaq\t%s@tpoff(%%rax), %%rax", sym_of(v, name));
        }
    } else if (v->is_global) {
        if (g_pic && global_is_preemptible(v))
            emit("\tmovq\t%s@GOTPCREL(%%rip), %%rax", sym_of(v, name));
        else
            emit("\tleaq\t%s(%%rip), %%rax", sym_of(v, name));
    } else {
        emit("\tleaq\t%d(%%rbp), %%rax", v->offset);
    }
}

static void gen_addr_ident(const char* name) { gen_addr_slot(name, 0); }

static void normalize_bitint(Type* t, const char* reg) {
    if (!t || t->kind != T_BITINT || t->bit_width == 64) return;
    if (ty_size(t) > 8) return;   // 128bit は i128 側で正規化する
    int shift = 64 - t->bit_width;
    emit("\tshlq\t$%d, %%%s", shift, reg);
    emit(t->is_signed ? "\tsarq\t$%d, %%%s" : "\tshrq\t$%d, %%%s", shift, reg);
}

// %rax に「値」を入れる
static void gen_val_ident(Expr* e) {
    const char* name = e->u.ident.name;
    VarInfo* v = var_of(name, e->var_slot);
    if (!v) {
        if (sema_find_func(name)) { gen_addr_slot(name, e->var_slot); return; }
        emit("\tmovq\t$0, %%rax\t# unresolved %s", name);
        return;
    }
    Type* t = v->ty;
    if (v->fn || (t && (t->kind == T_ARRAY || t->kind == T_STRUCT || t->kind == T_UNION))) {
        gen_addr_slot(name, e->var_slot);
        return;
    }
    bool sgn = ty_is_signed(t);   // 32bit 符号付きは符号拡張(movl は上位をゼロ埋めする)
    if (v->is_thread_local) {
        gen_addr_slot(name, e->var_slot);
        switch (ty_size(t)) {
        case 1: emit(sgn ? "\tmovsbq\t(%%rax), %%rax" : "\tmovzbl\t(%%rax), %%eax"); break;
        case 2: emit(sgn ? "\tmovswq\t(%%rax), %%rax" : "\tmovzwl\t(%%rax), %%eax"); break;
        case 4: emit(sgn ? "\tmovslq\t(%%rax), %%rax" : "\tmovl\t(%%rax), %%eax"); break;
        default: emit("\tmovq\t(%%rax), %%rax"); break;
        }
        normalize_bitint(t, "rax");
        return;
    }
    if (v->is_global && g_pic && global_is_preemptible(v)) {
        gen_addr_slot(name, e->var_slot);
        switch (ty_size(t)) {
        case 1: emit(sgn ? "\tmovsbq\t(%%rax), %%rax" : "\tmovzbl\t(%%rax), %%eax"); break;
        case 2: emit(sgn ? "\tmovswq\t(%%rax), %%rax" : "\tmovzwl\t(%%rax), %%eax"); break;
        case 4: emit(sgn ? "\tmovslq\t(%%rax), %%rax" : "\tmovl\t(%%rax), %%eax"); break;
        default: emit("\tmovq\t(%%rax), %%rax"); break;
        }
        normalize_bitint(t, "rax");
        return;
    }
    if (v->is_global) {
        const char* sym = sym_of(v, name);
        switch (ty_size(t)) {
        case 1: emit(sgn ? "\tmovsbq\t%s(%%rip), %%rax" : "\tmovzbl\t%s(%%rip), %%eax", sym); break;
        case 2: emit(sgn ? "\tmovswq\t%s(%%rip), %%rax" : "\tmovzwl\t%s(%%rip), %%eax", sym); break;
        case 4: emit(sgn ? "\tmovslq\t%s(%%rip), %%rax" : "\tmovl\t%s(%%rip), %%eax", sym); break;
        default: emit("\tmovq\t%s(%%rip), %%rax", sym); break;
        }
    } else {
        switch (ty_size(t)) {
        case 1: emit(sgn ? "\tmovsbq\t%d(%%rbp), %%rax" : "\tmovzbl\t%d(%%rbp), %%eax", v->offset); break;
        case 2: emit(sgn ? "\tmovswq\t%d(%%rbp), %%rax" : "\tmovzwl\t%d(%%rbp), %%eax", v->offset); break;
        case 4: emit(sgn ? "\tmovslq\t%d(%%rbp), %%rax" : "\tmovl\t%d(%%rbp), %%eax", v->offset); break;
        default: emit("\tmovq\t%d(%%rbp), %%rax", v->offset); break;
        }
    }
    normalize_bitint(t, "rax");
}

// %rax に「値」を入れる(浮動小数は %xmm0 に)
// 格納先(%rax)を計算する。lvalue ならそのアドレス、代入は別途処理。
static void gen_addr(Expr* e);
static void gen_expr(Expr* e);      // 整数→%rax / 浮動→%xmm0 (型を見て分岐)
static void gen_expr_int(Expr* e);

// 64bit レジスタ名 → 指定サイズの名前
static const char* sized_reg(const char* r64, int sz, char* buf) {
    static const struct { const char* q; const char* d; const char* w; const char* b; } tab[] = {
        {"rax","eax","ax","al"}, {"rcx","ecx","cx","cl"}, {"rdx","edx","dx","dl"},
        {"rbx","ebx","bx","bl"}, {"rsp","esp","sp","spl"}, {"rbp","ebp","bp","bpl"},
        {"rsi","esi","si","sil"}, {"rdi","edi","di","dil"},
        {"r8","r8d","r8w","r8b"}, {"r9","r9d","r9w","r9b"},
        {"r10","r10d","r10w","r10b"}, {"r11","r11d","r11w","r11b"},
        {"r12","r12d","r12w","r12b"}, {"r13","r13d","r13w","r13b"},
        {"r14","r14d","r14w","r14b"}, {"r15","r15d","r15w","r15b"},
    };
    for (int i = 0; i < 16; i++) {
        if (strcmp(tab[i].q, r64) != 0) continue;
        const char* n = (sz == 1) ? tab[i].b : (sz == 2) ? tab[i].w : (sz == 4) ? tab[i].d : tab[i].q;
        snprintf(buf, 8, "%s", n);
        return buf;
    }
    snprintf(buf, 8, "%s", r64);
    return buf;
}


static const char* asm_constraint_reg(const char* cons, int idx, char* buf) {
    const char* c = cons;
    while (*c == '=' || *c == '+') c++;
    if (!strcmp(c, "a")) return "rax";
    if (!strcmp(c, "d")) return "rdx";
    if (!strcmp(c, "S")) return "rsi";
    if (!strcmp(c, "D")) return "rdi";
    if (!strcmp(c, "c")) return "rcx";
    if (!strcmp(c, "b")) return "rbx";
    if (!strcmp(c, "r10")) return "r10";
    if (!strcmp(c, "r8")) return "r8";
    if (!strcmp(c, "r9")) return "r9";
    if (!strcmp(c, "r11")) return "r11";
    static const char* pool[] = { "r11", "r10", "r8", "r9", "rsi", "rdi", "rcx", "rdx", "rbx" };
    snprintf(buf, 8, "%s", pool[idx % 9]);
    return buf;
}

// 単純な変数のアドレスを指定レジスタへ
static int gen_addr_into(Expr* e, const char* reg) {
    if (!e || e->kind != NK_IDENT) return 0;
    VarInfo* v = var_of(e->u.ident.name, e->var_slot);
    if (!v) return 0;
    if (v->fn) { emit("\tleaq\t%s(%%rip), %%%s", e->u.ident.name, reg); return 1; }
    if (v->is_global && v->is_thread_local) return 0;
    if (v->is_global) { emit("\tleaq\t%s(%%rip), %%%s", sym_of(v, e->u.ident.name), reg); return 1; }
    emit("\tleaq\t%d(%%rbp), %%%s", v->offset, reg);
    return 1;
}

static void gen_asm(Expr* e) {
    int n = e->u.asm_e.n_ops;
    int nout = e->u.asm_e.n_out;
    if (n > 12) n = 12;
    char sub[12][32];      // テンプレート置換テキスト
    char reg[12][8];       // レジスタ名
    int is_mem[12] = {0};
    int is_xmm[12] = {0};
    int used[16] = {0};    // 使用済み GP レジスタ番号
    static const char* pool[] = { "r11", "r10", "r8", "r9", "rbx", "r12", "r13", "r14", "r15" };
    int pool_used = 0;
    static const char* fixed_names[] = { "rax","rcx","rdx","rbx","rsp","rbp","rsi","rdi",
                                         "r8","r9","r10","r11","r12","r13","r14","r15" };
    // 制約 → レジスタ (pass 1)
    for (int i = 0; i < n; i++) {
        const char* c = e->u.asm_e.cons[i];
        if (*c == '"') c++;                 // 文字列トークンの引用符
        while (*c == '=' || *c == '+') c++;
        if (strchr(c, 'm') && !strchr(c, 'r')) { is_mem[i] = 1; reg[i][0] = 0; continue; }
        if (strchr(c, 'x') && !strchr(c, 'r') && !strchr(c, 'a') && !strchr(c, 'd')) {
            static int xpool = 0;
            snprintf(reg[i], 8, "xmm%d", 1 + (xpool++ % 7));
            is_xmm[i] = 1;
            continue;
        }
        const char* r = NULL;
        if (!strcmp(c, "a") || !strcmp(c, "al") || !strcmp(c, "ax") || !strcmp(c, "eax")) r = "rax";
        else if (!strcmp(c, "d") || !strcmp(c, "edx")) r = "rdx";
        else if (!strcmp(c, "S") || !strcmp(c, "esi")) r = "rsi";
        else if (!strcmp(c, "D") || !strcmp(c, "edi")) r = "rdi";
        else if (!strcmp(c, "c") || !strcmp(c, "ecx")) r = "rcx";
        else if (!strcmp(c, "b") || !strcmp(c, "ebx")) r = "rbx";
        else if (!strcmp(c, "r10")) r = "r10";
        else if (!strcmp(c, "r8")) r = "r8";
        else if (!strcmp(c, "r9")) r = "r9";
        else if (!strcmp(c, "r11")) r = "r11";
        if (!r) {
            while (pool_used < 9) {
                r = pool[pool_used++];
                int k = 0;
                for (int q = 0; q < 16; q++) if (!strcmp(fixed_names[q], r)) { k = q; break; }
                if (!used[k]) { used[k] = 1; break; }
                r = NULL;
            }
            if (!r) r = "r15";
        }
        snprintf(reg[i], 8, "%s", r);
    }
    // マッチング制約 "0".."9" (pass 1.5)
    for (int i = 0; i < n; i++) {
        const char* c = e->u.asm_e.cons[i];
        if (*c == '"') c++;
        if (is_mem[i]) continue;
        if (c[0] >= '0' && c[0] <= '9') {
            int m = c[0] - '0';
            if (m < n && !is_mem[m]) snprintf(reg[i], 8, "%s", reg[m]);
        }
    }
    // メモリオペランド用のスクラッチ (pass 2)
    for (int i = 0; i < n; i++) {
        if (!is_mem[i]) continue;
        const char* r = NULL;
        while (pool_used < 9) {
            r = pool[pool_used++];
            int k = 0;
            for (int q = 0; q < 16; q++) if (!strcmp(fixed_names[q], r)) { k = q; break; }
            if (!used[k]) { used[k] = 1; break; }
            r = NULL;
        }
        if (!r) r = "r15";
        snprintf(reg[i], 8, "%s", r);
    }
    int esz[12] = {0};
    char sreg[12][8];
    for (int i = 0; i < n; i++) {
        int z = 8;
        if (!is_mem[i] && e->u.asm_e.ops[i] && e->u.asm_e.ops[i]->ty) {
            z = ty_size(e->u.asm_e.ops[i]->ty);
            if (z != 1 && z != 2 && z != 4) z = 8;
        }
        esz[i] = z;
        if (!is_mem[i]) sized_reg(reg[i], z, sreg[i]);
    }
    for (int i = 0; i < n; i++) {
        if (is_mem[i]) snprintf(sub[i], sizeof(sub[i]), "(%%%s)", reg[i]);
        else if (is_xmm[i]) snprintf(sub[i], sizeof(sub[i]), "%%%s", reg[i]);
        else snprintf(sub[i], sizeof(sub[i]), "%%%s", sreg[i]);
    }
    // %rax を使う入力評価より先にメモリオペランドのアドレスを確定する。
    for (int i = 0; i < n; i++) {
        if (!is_mem[i]) continue;
        if (!gen_addr_into(e->u.asm_e.ops[i], reg[i])) {
            gen_addr(e->u.asm_e.ops[i]);
            emit("\tmovq\t%%rax, %%%s", reg[i]);
        }
    }
    // %rax への入力は最後にロードする。
    for (int pass = 0; pass < 2; pass++) {
        for (int i = nout; i < n; i++) {
            if (is_mem[i]) continue;
            if (is_xmm[i]) {
                if (pass != 0) continue;
                gen_expr(e->u.asm_e.ops[i]);
                if (strcmp(reg[i], "xmm0") != 0) {
                    emit(ty_size(e->u.asm_e.ops[i]->ty) == 4 ? "\tmovss\t%%xmm0, %%%s" : "\tmovsd\t%%xmm0, %%%s", reg[i]);
                }
                continue;
            }
            int to_rax = (strcmp(reg[i], "rax") == 0);
            if ((pass == 0) == to_rax) continue;
            gen_expr_int(e->u.asm_e.ops[i]);
            if (!to_rax) {
                char src[8];
                sized_reg("rax", esz[i], src);
                emit(esz[i] == 4 ? "\tmovl\t%%%s, %%%s" : esz[i] == 2 ? "\tmovw\t%%%s, %%%s"
                     : esz[i] == 1 ? "\tmovb\t%%%s, %%%s" : "\tmovq\t%%%s, %%%s", src, sreg[i]);
            }
        }
    }
    char out[1024];
    int o = 0;
    const char* t = e->u.asm_e.tmpl ? e->u.asm_e.tmpl : "";
    for (const char* p = t; *p && o < 1000; ) {
        if (*p == '%') {
            if (p[1] == '%') { out[o++] = '%'; p += 2; continue; }
            if (p[1] >= '0' && p[1] <= '9') {
                int d = p[1] - '0';
                o += snprintf(out + o, sizeof(out) - (size_t)o, "%s",
                              d < n ? sub[d] : "%rax");
                p += 2;
                continue;
            }
        }
        out[o++] = *p++;
    }
    out[o] = '\0';
    emit("\t%s", out);
    for (int i = 0; i < nout; i++) {
        if (is_mem[i]) continue;      // メモリ出力は asm が直接書いている
        Expr* op = e->u.asm_e.ops[i];
        if (!op) continue;
        if (is_xmm[i]) {
            if (gen_addr_into(op, "rcx")) {
                emit(ty_size(op->ty) == 4 ? "\tmovss\t%%%s, (%%rcx)" : "\tmovsd\t%%%s, (%%rcx)", reg[i]);
            } else { gen_addr(op); emit("\tmovsd\t%%%s, (%%rax)", reg[i]); }
            continue;
        }
        int done = 0;
        char src[8];
        if (strcmp(reg[i], "rax") != 0 && gen_addr_into(op, "rcx")) {
            sized_reg(reg[i], esz[i], src);
            emit(esz[i] == 4 ? "\tmovl\t%%%s, (%%rcx)" : esz[i] == 2 ? "\tmovw\t%%%s, (%%rcx)"
                 : esz[i] == 1 ? "\tmovb\t%%%s, (%%rcx)" : "\tmovq\t%%%s, (%%rcx)", src);
            done = 1;
        } else if (gen_addr_into(op, "rcx")) {
            sized_reg("rax", esz[i], src);
            emit(esz[i] == 4 ? "\tmovl\t%%%s, (%%rcx)" : esz[i] == 2 ? "\tmovw\t%%%s, (%%rcx)"
                 : esz[i] == 1 ? "\tmovb\t%%%s, (%%rcx)" : "\tmovq\t%%%s, (%%rcx)", src);
            done = 1;
        }
        if (!done) { sized_reg("rax", esz[i], src); gen_addr(op); emit("\tmovq\t%%%s, (%%rax)", src); }
    }
}
static void gen_expr_i128(Expr* e); // 128bit 整数→%rax(下位)/%rdx(上位)
static bool is_i128_ty(Type* t);
static void gen_expr_int(Expr* e);  // 整数として %rax
static void gen_expr_flt(Expr* e);  // 浮動として %xmm0
static void gen_expr_ld(Expr* e);   // long double として %st(0) (80bit)
static void gen_expr_cld(Expr* e);  // long double _Complex として一時領域のアドレスを %rax へ
static void gen_cld_eq(Expr* e);    // long double _Complex の ==/!= 比較
static void ld_to_rax_int(Type* t); // %st(0) -> %rax (0 方向丸め)
static void gen_expr_cplx(Expr* e); // 複素数として %xmm0(実部) / %xmm1(虚部)
static bool g_keep_st0;             // gen_call: long double 戻り値を %st(0) のまま残す
static void gen_stmt(Stmt* s);
static void gen_zero_slot(int off, int size);
static void gen_local_init(Type* t, int off, Expr* init);

static bool has_evaluated_array_bound(Type* type) {
    for (; type && type->kind == T_ARRAY; type = type->elem)
        if (type->vla_len && type->vla_len->vla_bound_slot) return true;
    return false;
}

static void gen_array_size(Type* type, const char* reg) {
    Type* array = type;
    int fixed_size = 1;
    for (; type && type->kind == T_ARRAY; type = type->elem) {
        if (!type->vla_len || !type->vla_len->vla_bound_slot) fixed_size *= type->array_count;
    }
    emit("\tmovq\t$%d, %%%s", fixed_size * ty_size(type), reg);
    for (; array && array->kind == T_ARRAY; array = array->elem) {
        if (!array->vla_len || !array->vla_len->vla_bound_slot) continue;
        VarInfo* bound = sema_var_at(array->vla_len->vla_bound_slot - 1);
        emit("\timulq\t%d(%%rbp), %%%s", bound->offset, reg);
    }
}

static void gen_array_bounds(Type* type, const void* owner) {
    for (; type && !type->prototype && (type->kind == T_POINTER || type->kind == T_ARRAY); type = type->elem) {
        Expr* bound = type->vla_len;
        if (!bound || !bound->vla_bound_slot || bound->vla_bound_owner != owner) continue;
        VarInfo* slot = sema_var_at(bound->vla_bound_slot - 1);
        gen_expr_int(bound);
        emit("\tmovq\t%%rax, %d(%%rbp)", slot->offset);
    }
}

// %rax ← 値のアドレス (lvalue address)
static void gen_addr(Expr* e) {
    switch (e->kind) {
    case NK_IDENT: gen_addr_slot(e->u.ident.name, e->var_slot); return;
    case NK_STR:
    case NK_WSTR:
        gen_expr_int(e);
        return;
    case NK_INDEX: {
        Type* element_type = e->u.index.base->ty ? e->u.index.base->ty->elem : NULL;
        int elem = element_type ? ty_size(element_type) : 1;
        if (elem <= 0) elem = 1;
        gen_expr_int(e->u.index.index);
        emit("\tmovq\t%%rax, %%rcx");
        if (has_evaluated_array_bound(element_type)) {
            gen_array_size(element_type, "rdx");
            emit("\timulq\t%%rdx, %%rcx");
        } else if (elem > 1) emit("\timulq\t$%d, %%rcx, %%rcx", elem);
        sp_push_reg("rcx");          // 添字を退避(再帰呼び出しで rcx が壊れる)
        gen_expr_int(e->u.index.base);
        sp_pop_reg("rcx");
        emit("\taddq\t%%rcx, %%rax");
        return;
    }
    case NK_FIELD: {
        extern Program g_program;
        Type* bt = e->u.field.base->ty;
        if (bt && bt->kind == T_POINTER) {
            gen_expr_int(e->u.field.base);            // p->m : ポインタ値がアドレス
        } else if (e->u.field.base->kind == NK_UNARY && e->u.field.base->u.un.op == OP_DEREF) {
            gen_expr_int(e->u.field.base->u.un.e);
        } else if (e->u.field.base->kind == NK_IDENT) {
            gen_addr_slot(e->u.field.base->u.ident.name, e->u.field.base->var_slot);
        } else if (bt && (bt->kind == T_STRUCT || bt->kind == T_UNION)) {
            // 集成体の一時値(f().m): 式が返す %rax は既に減衰アドレス。
            gen_expr_int(e->u.field.base);
        } else {
            gen_addr(e->u.field.base);
        }
        Type* t = e->u.field.base->ty;
        if (t && t->kind == T_ARRAY) t = t->elem;   // `lp->m->next` 配列から要素へ
        if (t && t->kind == T_POINTER) t = t->elem;
        if (t && (t->kind == T_STRUCT || t->kind == T_UNION)) {
            int idx = struct_id_of(t);
            if (idx >= 0 && idx < g_program.n_type_defs) {
                TypeDef* td = &g_program.type_defs[idx];
                for (int i = 0; i < td->n_fields; i++) {
                    if (strcmp(td->fields[i].name, e->u.field.member) == 0) {
                        if (td->fields[i].offset) emit("\taddq\t$%d, %%rax", td->fields[i].offset);
                        return;
                    }
                    if (td->fields[i].name && td->fields[i].name[0] == '\0') {
                        Type* sub = td->fields[i].ty;
                        if (sub && struct_id_of(sub) >= 0) {
                            TypeDef* s2 = &g_program.type_defs[sub->struct_id];
                            for (int k = 0; k < s2->n_fields; k++)
                                if (strcmp(s2->fields[k].name, e->u.field.member) == 0) {
                                    int off = td->fields[i].offset + s2->fields[k].offset;
                                    if (off) emit("\taddq\t$%d, %%rax", off);
                                    return;
                                }
                        }
                    }
                }
            }
        }
        return;
    }
    case NK_UNARY:
        if (e->u.un.op == OP_DEREF) { gen_expr_int(e->u.un.e); return; }
        if (e->u.un.op == OP_ADDR) { gen_addr(e->u.un.e); return; }
        gen_expr_int(e);  // fallback
        return;
    case NK_COMPOUND: {
        VarInfo* v = e->var_slot > 0 ? sema_var_at(e->var_slot - 1) : NULL;
        if (!v) { emit("\tmovq\t$0, %%rax"); return; }
        gen_zero_slot(v->offset, v->size);
        gen_local_init(e->cast_ty, v->offset, e->u.compound.init);
        emit("\tleaq\t%d(%%rbp), %%rax", v->offset);
        return;
    }
    case NK_CREAL:
        gen_addr(e->u.cpart.e);
        return;
    case NK_CIMAG: {
        gen_addr(e->u.cpart.e);
        Type* ct = e->u.cpart.e->ty;
        int esz = (ct && ct->kind == T_COMPLEX && ct->elem) ? ty_size(ct->elem) : 8;
        if (esz != 0) emit("\taddq\t$%d, %%rax", esz);
        return;
    }
    default:
        // 集成体の一時値は %rax にアドレスを返す。
        if (e->ty && (e->ty->kind == T_STRUCT || e->ty->kind == T_UNION)) { gen_expr_int(e); return; }
        gen_expr_int(e);
        emit("\tpushq\t%%rax");
        emit("\tmovq\t%%rsp, %%rax");
        return;
    }
}

// %rax 指す場所の値を %rdx(整数) / %xmm0(浮動) へ
// _Float16 は内部的に double で保持し、メモリとの受け渡しだけ F16C 命令で行う。
static void gen_load_half_rax(void) {
    emit("\tmovzwl\t(%%rax), %%edx");
    emit("\tmovd\t%%edx, %%xmm1");
    emit("\tvcvtph2ps\t%%xmm1, %%xmm0");
    emit("\tcvtss2sd\t%%xmm0, %%xmm0");
}

static void gen_store_half_rax(void) {
    emit("\tcvtsd2ss\t%%xmm0, %%xmm2");
    emit("\tvcvtps2ph\t$0, %%xmm2, %%xmm2");
    // %rdx は呼び出し側で値入れに使われることがあるので退避してから借りる。
    emit("\tpushq\t%%rdx");
    emit("\tmovd\t%%xmm2, %%edx");
    emit("\tmovw\t%%dx, (%%rax)");
    emit("\tpopq\t%%rdx");
}

static void load_val_from_rax(Type* t) {
    int sz = ty_size(t);
    if (t && t->kind == T_HALF) { gen_load_half_rax(); return; }
    if (t && is_flt_ty(t)) {
        if (is_x87_ty(t)) {   // メモリ上の long double は x87 80bit
            emit("\tfldt\t(%%rax)");
            emit("\tfstpl\t-8(%%rsp)");
            emit("\tmovsd\t-8(%%rsp), %%xmm0");
        } else if (sz <= 4) emit("\tcvtss2sd\t(%%rax), %%xmm0");
        else emit("\tmovsd\t(%%rax), %%xmm0");
        return;
    }
    switch (sz) {
    case 1: emit(ty_is_signed(t) ? "\tmovsbq\t(%%rax), %%rdx" : "\tmovzbl\t(%%rax), %%edx"); break;
    case 2: emit(ty_is_signed(t) ? "\tmovswq\t(%%rax), %%rdx" : "\tmovzwl\t(%%rax), %%edx"); break;
    case 4: emit(ty_is_signed(t) ? "\tmovslq\t(%%rax), %%rdx" : "\tmovl\t(%%rax), %%edx"); break;
    default: emit("\tmovq\t(%%rax), %%rdx"); break;
    }
    normalize_bitint(t, "rdx");
}

// On x86, a memory xchg is locked and orders the store against later loads.
static void gen_atomic_exchange_from_rcx(int size) {
    const char* reg;
    switch (size) {
    case 1: reg = "cl"; break;
    case 2: reg = "cx"; break;
    case 4: reg = "ecx"; break;
    default: reg = "rcx"; break;
    }
    emit("\txchg %%%s, (%%rax)", reg);
}

// %rax が指す場所へ %valreg(整数) / %xmm0(浮動) を格納
static void store_val_to_rax_addr(Type* t, const char* valreg) {
    int sz = ty_size(t);
    if (t && t->kind == T_HALF) { gen_store_half_rax(); return; }
    if (t && is_flt_ty(t)) {
        if (is_x87_ty(t)) {   // double 精度の値を 80bit に拡張して格納
            emit("\tmovsd\t%%xmm0, -8(%%rsp)");
            emit("\tfldl\t-8(%%rsp)");
            emit("\tfstpt\t(%%rax)");
            return;
        }
        if (sz <= 4) {
            emit("\tcvtsd2ss\t%%xmm0, %%xmm2");
            if (t->is_atomic) {
                emit("\tmovd\t%%xmm2, %%ecx");
                gen_atomic_exchange_from_rcx(4);
            } else {
                emit("\tmovss\t%%xmm2, (%%rax)");
            }
            emit("\tcvtss2sd\t%%xmm2, %%xmm0");
        } else if (t->is_atomic) {
            emit("\tmovq\t%%xmm0, %%rcx");
            gen_atomic_exchange_from_rcx(8);
        } else {
            emit("\tmovsd\t%%xmm0, (%%rax)");
        }
        return;
    }
    if (t && t->is_atomic) {
        emit("\tmovq\t%%%s, %%rcx", valreg);
        gen_atomic_exchange_from_rcx(sz);
        return;
    }
    if (strcmp(valreg, "rdx") == 0) {
        switch (sz) {
        case 1: emit("\tmovb\t%%dl, (%%rax)"); break;
        case 2: emit("\tmovw\t%%dx, (%%rax)"); break;
        case 4: emit("\tmovl\t%%edx, (%%rax)"); break;
        default: emit("\tmovq\t%%rdx, (%%rax)"); break;
        }
        return;
    }
    emit("\tmovq\t%%%s, (%%rax)", valreg);
}

// Apply the conversion to the destination integer type without rereading it.
static void convert_integer_rdx(Type* t) {
    if (!is_int_ty(t) || t->kind == T_POINTER) return;
    if (t->kind == T_BITINT) {
        normalize_bitint(t, "rdx");
        return;
    }
    if (t->kind == T_BOOL) {
        emit("\ttestq\t%%rdx, %%rdx");
        emit("\tsetne\t%%dl");
        emit("\tmovzbq\t%%dl, %%rdx");
        return;
    }
    switch (ty_size(t)) {
    case 1: emit(ty_is_signed(t) ? "\tmovsbq\t%%dl, %%rdx" : "\tmovzbq\t%%dl, %%rdx"); break;
    case 2: emit(ty_is_signed(t) ? "\tmovswq\t%%dx, %%rdx" : "\tmovzwq\t%%dx, %%rdx"); break;
    case 4: emit(ty_is_signed(t) ? "\tmovslq\t%%edx, %%rdx" : "\tmovl\t%%edx, %%edx"); break;
    default: break;
    }
}

static void convert_integer_rax(Type* type) {
    if (!is_integer_type(type) || (type->size == 8 && type->kind != T_BITINT)) return;
    emit("\tmovq\t%%rax, %%rdx");
    convert_integer_rdx(type);
    emit("\tmovq\t%%rdx, %%rax");
}

static const char* setcc_for(Op op, bool is_uns) {
    switch (op) {
    case OP_EQ: return "sete";
    case OP_NE: return "setne";
    case OP_LT: return is_uns ? "setb"  : "setl";
    case OP_LE: return is_uns ? "setbe" : "setle";
    case OP_GT: return is_uns ? "seta"  : "setg";
    case OP_GE: return is_uns ? "setae" : "setge";
    default:    return "sete";
    }
}

// %rax = 左, %rcx = 右 の比較結果を %rax に 0/1 で
static void gen_cmp(Op op, bool is_uns) {
    emit("\tcmpq\t%%rcx, %%rax");
    emit("\t%s\t%%al", setcc_for(op, is_uns));
    emit("\tmovzbq\t%%al, %%rax");
}

// %rax = 左, %rcx = 右 の二項演算(結果は %rax)
static void arith_bin_op(Op plain, Type* res_ty) {
    bool uns = res_ty && !ty_is_signed(res_ty);
    switch (plain) {
    case OP_ADD: emit("\taddq\t%%rcx, %%rax"); break;
    case OP_SUB: emit("\tsubq\t%%rcx, %%rax"); break;
    case OP_MUL: emit("\timulq\t%%rcx, %%rax"); break;
    case OP_DIV:
        if (uns) { emit("\txorl\t%%edx, %%edx"); emit("\tdivq\t%%rcx"); }
        else { emit("\tcqto"); emit("\tidivq\t%%rcx"); }
        break;
    case OP_MOD:
        if (uns) { emit("\txorl\t%%edx, %%edx"); emit("\tdivq\t%%rcx"); }
        else { emit("\tcqto"); emit("\tidivq\t%%rcx"); }
        emit("\tmovq\t%%rdx, %%rax");
        break;
    case OP_SHL: emit("\tsalq\t%%cl, %%rax"); break;
    case OP_SHR:
        if (uns) emit("\tshrq\t%%cl, %%rax");
        else emit("\tsarq\t%%cl, %%rax");
        break;
    case OP_BIT_AND: emit("\tandq\t%%rcx, %%rax"); break;
    case OP_BIT_OR:  emit("\torq\t%%rcx, %%rax"); break;
    case OP_BIT_XOR: emit("\txorq\t%%rcx, %%rax"); break;
    default:
        emit("\t# unsupported binop %d", (int)plain);
        break;
    }
}

static void gen_integer_arithmetic(Expr* e, Op op, Type* result) {
    Type* converted = e->u.bin.arithmetic_ty;
    if (converted) {
        if (converted->kind == T_UINT) {
            emit("\tmovl\t%%eax, %%eax");
            if (op != OP_SHL && op != OP_SHR) emit("\tmovl\t%%ecx, %%ecx");
        }
        normalize_bitint(converted, "rax");
        if (op != OP_SHL && op != OP_SHR) normalize_bitint(converted, "rcx");
    }
    arith_bin_op(op, converted ? converted : result);
    convert_integer_rax(result);
}

// 関数呼び出し(System V AMD64: 引数評価 → 逆順でレジスタへ)
static void gen_integer_conversion(Expr* operand, Type* target);
static void gen_real_operand(Expr* operand, bool single_precision);

static void gen_call(Expr* e) {
    Expr* fn = e->u.call.fn;
    int n = e->u.call.n_args;
    if (fn->kind == NK_IDENT && strcmp(fn->u.ident.name, "__builtin_trap") == 0) {
        emit("\tud2");
        return;
    }
    if (fn->kind == NK_IDENT && strcmp(fn->u.ident.name, "__builtin_prefetch") == 0) {
        for (int i = 0; i < n; i++) gen_expr_int(e->u.call.args[i]);   // 副作用だけ残して命令は出さない
        return;
    }
    if (fn->kind == NK_IDENT && n == 1 && strncmp(fn->u.ident.name, "__builtin_", 10) == 0) {
        const char* b = fn->u.ident.name + 10;
        if (strcmp(b, "bswap32") == 0) { gen_expr_int(e->u.call.args[0]); emit("\tbswap\t%%eax"); return; }
        if (strcmp(b, "bswap64") == 0) { gen_expr_int(e->u.call.args[0]); emit("\tbswap\t%%rax"); return; }
        if (strcmp(b, "bswap16") == 0) {
            gen_expr_int(e->u.call.args[0]);
            emit("\tmovzwl\t%%ax, %%eax");
            emit("\tmovl\t%%eax, %%edx");
            emit("\tshll\t$8, %%edx");
            emit("\tandl\t$0xff00, %%edx");
            emit("\tshrl\t$8, %%eax");
            emit("\tmovzbl\t%%al, %%eax");
            emit("\torl\t%%edx, %%eax");
            return;
        }
        if (strcmp(b, "popcount") == 0) {
            gen_expr_int(e->u.call.args[0]);
            emit("\tmovl\t%%eax, %%edi");
            emit("\tcall\t__popcountdi2");
            return;
        }
        if (strcmp(b, "ctz") == 0) {
            gen_expr_int(e->u.call.args[0]);
            emit("\tmovl\t%%eax, %%edi");
            emit("\tcall\t__ctzdi2");
            return;
        }
        if (strcmp(b, "clz") == 0) {
            gen_expr_int(e->u.call.args[0]);
            emit("\tmovl\t%%eax, %%edi");
            emit("\tcall\t__clzdi2");
            emit("\tsubl\t$32, %%eax");
            return;
        }
        if (strcmp(b, "popcountl") == 0 || strcmp(b, "popcountll") == 0) {
            gen_expr_int(e->u.call.args[0]);
            emit("\tmovq\t%%rax, %%rdi");
            emit("\tcall\t__popcountdi2");
            return;
        }
        if (strcmp(b, "ctzl") == 0 || strcmp(b, "ctzll") == 0) {
            gen_expr_int(e->u.call.args[0]);
            emit("\tmovq\t%%rax, %%rdi");
            emit("\tcall\t__ctzdi2");
            return;
        }
        if (strcmp(b, "clzl") == 0 || strcmp(b, "clzll") == 0) {
            gen_expr_int(e->u.call.args[0]);
            emit("\tmovq\t%%rax, %%rdi");
            emit("\tcall\t__clzdi2");
            return;
        }
    }
    if (fn->kind == NK_IDENT && strcmp(fn->u.ident.name, "__builtin_va_copy") == 0 && n == 2) {
        if (g_win64) {
            gen_addr(e->u.call.args[0]);
            sp_push_rax();
            gen_expr_int(e->u.call.args[1]);
            sp_pop_reg("rsi");
            emit("\tmovq\t%%rax, (%%rsi)");
            return;
        }
        gen_expr_int(e->u.call.args[0]);
        sp_push_rax();
        gen_expr_int(e->u.call.args[1]);
        sp_pop_reg("rsi");
        for (int k = 0; k < 24; k += 8) {
            emit("\tmovq\t%d(%%rax), %%rdx", k);
            emit("\tmovq\t%%rdx, %d(%%rsi)", k);
        }
        return;
    }
    if (n > MAX_CALL_ARGS) {
        diag_error(e->line, e->col, "too many call arguments (max %d)", MAX_CALL_ARGS);
        n = MAX_CALL_ARGS;
    }
    Type* argument_types[MAX_CALL_ARGS];
    int locations[MAX_CALL_ARGS];
    int nflt = 0, ngp = 0, nstack = 0, ncplx = 0;
    bool indirect = fn->kind != NK_IDENT || fn->var_slot > 0;
    if (indirect) {
        gen_expr_int(fn);
        sp_push_rax();
    }
    for (int i = 0; i < n; i++) {
        Type* type = i < e->u.call.n_parameters ? e->u.call.parameter_types[i] :
            e->u.call.args[i]->ty;
        argument_types[i] = type;
        if (is_cplx_ty(type)) ncplx++;
        if (is_x87_ty(type)) { locations[i] = -1 - nstack++; continue; }   // X87 は常にメモリ
        if (g_win64) {
            if (is_i128_ty(type)) {
                if (i + 1 < 4 && ngp <= 2) { locations[i] = i; ngp = i + 2; }
                else { locations[i] = -1 - nstack++; }
            } else if (i < 4 && ngp <= i) {
                locations[i] = i;
                ngp = i + 1;
                if (passes_in_xmm(type)) nflt++;
            } else {
                locations[i] = -1 - nstack++;
            }
            continue;
        }
        if (is_i128_ty(type)) {   // 128bit は GP 2 個を消費する
            if (ngp + 1 < 6) { locations[i] = ngp; ngp += 2; }
            else { locations[i] = -1 - nstack++; ngp = 6; }
            continue;
        }
        if (passes_in_xmm(type) && nflt < 8) locations[i] = nflt++;
        else if (!passes_in_xmm(type) && ngp < 6) locations[i] = ngp++;
        else locations[i] = -1 - nstack++;
    }
    // スタック引数のレイアウト: long double は 16 バイト・16 バイト境界
    int stack_sz[MAX_CALL_ARGS], stack_off[MAX_CALL_ARGS];
    {
        int soff = 0;
        for (int i = 0; i < n; i++) {
            if (locations[i] >= 0) { stack_off[i] = -1; stack_sz[i] = 0; continue; }
            int ssz = (is_x87_ty(argument_types[i]) || is_i128_ty(argument_types[i])) ? 16 : 8;
            soff = (soff + ssz - 1) & ~(ssz - 1);
            stack_off[i] = soff;
            stack_sz[i] = ssz;
            soff += ssz;
        }
        nstack = (soff + 15) & ~15;
    }
    if (ncplx > 0) {
        emit("\tsubq\t$%d, %%rsp", ncplx * 32);   // 最下位に確保 (long double 複素数は 32B)
        g_sp_depth += ncplx * 32;
    }
    int cplx_next = 0;
    // 集成体・複素数を返す呼び出し: sret バッファを確保し %r10 で渡す
    // (引数の直下 = 呼び出し時 rsp + n*8 + pad + nstack*8 に来る)
    int sret_sz = 0;
    bool ret_regs = struct_ret_in_regs(e->ty);   // %rax/%rdx 返しの小さな集成体
    if (e->ty && (e->ty->kind == T_STRUCT || e->ty->kind == T_UNION || is_cplx_ty(e->ty))) {
        sret_sz = (ty_size(e->ty) + 15) & ~15;
        if (sret_sz < 16) sret_sz = 16;
        emit("\tsubq\t$%d, %%rsp", sret_sz);
        g_sp_depth += sret_sz;
    }
    int pushed = 0;
    for (int i = 0; i < n; i++) {
        Expr* a = e->u.call.args[i];
        Type* type = argument_types[i];
        if (is_cplx_ty(type)) {
            // 一時領域へ re/im を格納し、その絶対アドレスを渡す
            int coff = sret_sz + cplx_next + pushed;   // 既に push 済みの引数スロット分だけ沈んでいる
            if (cplx_ld_elem(type)) {
                gen_expr_cld(a);
                for (int k = 0; k < 32; k += 8) {
                    emit("\tmovq\t%d(%%rax), %%rdx", k);
                    emit("\tmovq\t%%rdx, %d(%%rsp)", coff + 32 + k);   // 一時領域(32B)の上へ
                }
                emit("\taddq\t$32, %%rsp");   // 一時領域を解放
                g_sp_depth -= 32;
            } else {
                gen_expr_cplx(a);
                if (cplx_float_elem(type)) {
                    emit("\tcvtsd2ss\t%%xmm0, %%xmm2");
                    emit("\tmovss\t%%xmm2, %d(%%rsp)", coff);
                    emit("\tcvtsd2ss\t%%xmm1, %%xmm2");
                    emit("\tmovss\t%%xmm2, %d(%%rsp)", coff + 4);
                } else {
                    emit("\tmovsd\t%%xmm0, %d(%%rsp)", coff);
                    emit("\tmovsd\t%%xmm1, %d(%%rsp)", coff + 8);
                }
            }
            emit("\tmovq\t%%rsp, %%rax");
            emit("\taddq\t$%d, %%rax", coff);
            sp_push_rax();   // 以降の引数評価で rsp が動くため値(絶対アドレス)を保存
            pushed += 8;
            cplx_next += 32;
        } else if (is_i128_ty(type)) {
            gen_expr_i128(a);
            emit("\tpushq\t%%rdx");
            emit("\tpushq\t%%rax");
            g_sp_depth += 16;
            pushed += 16;
        } else if (is_x87_ty(type)) {
            gen_expr_ld(a);
            emit("\tsubq\t$16, %%rsp");
            emit("\tfstpt\t(%%rsp)");
            g_sp_depth += 16;
            pushed += 16;
        } else if (passes_in_xmm(type)) {
            bool single = i < e->u.call.n_parameters && type->kind == T_FLOAT;
            gen_real_operand(a, single);
            if (single) emit("\tcvtsd2ss\t%%xmm0, %%xmm0");
            emit("\tsubq\t$8, %%rsp");
            emit("\tmovq\t%%xmm0, (%%rsp)");
            g_sp_depth += 8;
            pushed += 8;
        } else {
            if (type && type->kind == T_HALF) {
                // _Float16 引数: binary16 のビット列を GPR で渡す
                gen_real_operand(a, false);
                emit("\tcvtsd2ss\t%%xmm0, %%xmm2");
                emit("\tvcvtps2ph\t$0, %%xmm2, %%xmm2");
                emit("\tmovd\t%%xmm2, %%eax");
            } else {
                gen_integer_conversion(a, type);
            }
            sp_push_rax();
            pushed += 8;
        }
    }
    // 各引数の退避値が rsp からどれだけ離れているか(サイズが可変なので後ろから累積)
    int stage[MAX_CALL_ARGS];
    {
        int acc = 0;
        for (int i = n - 1; i >= 0; i--) {
            stage[i] = acc;
            if (is_cplx_ty(argument_types[i])) acc += 8;
            else if (is_i128_ty(argument_types[i])) acc += 16;
            else acc += is_x87_ty(argument_types[i]) ? 16 : 8;
        }
    }
    static const char* argreg[6] = { "rdi", "rsi", "rdx", "rcx", "r8", "r9" };
    static const char* win_argreg[4] = { "rcx", "rdx", "r8", "r9" };
    for (int i = 0; i < n; i++) {
        int location = locations[i];
        if (location < 0) continue;
        if (g_win64) {
            if (is_i128_ty(argument_types[i])) {
                emit("\tmovq\t%d(%%rsp), %%%s", stage[i], win_argreg[location]);
                emit("\tmovq\t%d(%%rsp), %%%s", stage[i] + 8, win_argreg[location + 1]);
            } else if (passes_in_xmm(argument_types[i])) {
                emit("\tmovq\t%d(%%rsp), %%xmm%d", stage[i], location);
                emit("\tmovq\t%d(%%rsp), %%%s", stage[i], win_argreg[location]);
            } else {
                emit("\tmovq\t%d(%%rsp), %%%s", stage[i], win_argreg[location]);
            }
            continue;
        }
        if (is_i128_ty(argument_types[i])) {
            emit("\tmovq\t%d(%%rsp), %%%s", stage[i], argreg[location]);
            emit("\tmovq\t%d(%%rsp), %%%s", stage[i] + 8, argreg[location + 1]);
        } else if (passes_in_xmm(argument_types[i]))
            emit("\tmovq\t%d(%%rsp), %%xmm%d", stage[i], location);
        else
            emit("\tmovq\t%d(%%rsp), %%%s", stage[i], argreg[location]);
    }
    int shadow = g_win64 ? 32 : 0;
    int total_stack = shadow + nstack;
    int depth_final = g_sp_depth + total_stack;
    int pad = (depth_final % 16) != 0 ? 8 : 0;
    if (pad) { emit("\tsubq\t$8, %%rsp"); g_sp_depth += 8; }
    if (total_stack > 0) {
        emit("\tsubq\t$%d, %%rsp", total_stack);
        g_sp_depth += total_stack;
        for (int i = 0; i < n; i++) {
            if (locations[i] >= 0) continue;
            int src = stage[i] + total_stack + pad;
            int dst = shadow + stack_off[i];
            for (int k = 0; k < stack_sz[i]; k += 8) {
                emit("\tmovq\t%d(%%rsp), %%rax", src + k);
                emit("\tmovq\t%%rax, %d(%%rsp)", dst + k);
            }
        }
    }
    if (sret_sz && !ret_regs) {
        int bufoff = total_stack + pad + pushed;
        emit("\tleaq\t%d(%%rsp), %%r10", bufoff);   // sret バッファアドレス
    }
    if (!g_win64) emit("\tmovl\t$%d, %%eax", nflt);
    if (indirect) {
        int offset = total_stack + pad + pushed + sret_sz + ncplx * 32;
        emit("\tcallq\t*%d(%%rsp)", offset);
    } else {
        const char* callee = fn->u.ident.name;
        if (strncmp(callee, "__builtin_", 10) == 0) {
            callee += 10;
            if (strcmp(callee, "popcountll") == 0) callee = "__popcountdi2";
            else if (strcmp(callee, "ctzll") == 0) callee = "__ctzdi2";
            else if (strcmp(callee, "clzll") == 0) callee = "__clzdi2";

            else if (strcmp(callee, "bswap16") == 0) callee = "__bswaphi2";
            else if (strcmp(callee, "bswap32") == 0) callee = "__bswapsi2";
            else if (strcmp(callee, "bswap64") == 0) callee = "__bswapdi2";
        }
        emit("\tcall\t%s", callee);
    }
    if (pad) { emit("\taddq\t$8, %%rsp"); g_sp_depth -= 8; }
    if (total_stack > 0) { emit("\taddq\t$%d, %%rsp", total_stack); g_sp_depth -= total_stack; }
    emit("\taddq\t$%d, %%rsp", pushed);
    g_sp_depth -= pushed;
    if (sret_sz) {
        if (ret_regs) {   // 戻り値は %rax(:%rdx) で来る → 一時バッファへ格納
            emit("\tmovq\t%%rax, (%%rsp)");
            if (ty_size(e->ty) > 8) emit("\tmovq\t%%rdx, 8(%%rsp)");
        }
        emit("\tmovq\t%%rsp, %%rax");   // %rax = sret バッファ(集成体はアドレス減衰)
        if (e->ty && is_cplx_ty(e->ty) && !cplx_ld_elem(e->ty))
            load_cplx_pair(e->ty, "rax", 0);   // 解放前に値を xmm0/xmm1 へ
        emit("\taddq\t$%d, %%rsp", sret_sz);
        g_sp_depth -= sret_sz;
    }
    if (ncplx > 0) { emit("\taddq\t$%d, %%rsp", ncplx * 32); g_sp_depth -= ncplx * 32; }
    if (indirect) { emit("\taddq\t$8, %%rsp"); g_sp_depth -= 8; }
    if (e->ty && e->ty->kind == T_LONGDOUBLE) {   // %st(0) (必要なら double 表現へ)
        if (!g_keep_st0) {
            emit("\tsubq\t$8, %%rsp");
            emit("\tfstpl\t(%%rsp)");
            emit("\tmovsd\t(%%rsp), %%xmm0");
            emit("\taddq\t$8, %%rsp");
        }
    } else if (e->ty && e->ty->kind == T_FLOAT)
        emit("\tcvtss2sd\t%%xmm0, %%xmm0");
    return;
}

// ビットフィールド読み出し: %rax = 格納単位アドレス → %rax = 値(拡張済み)
static void emit_bit_load(int S, int O, int W, bool sgn) {
    switch (S) {
    case 1: emit("\tmovzbl\t(%%rax), %%eax"); break;
    case 2: emit("\tmovzwl\t(%%rax), %%eax"); break;
    case 4: emit("\tmovl\t(%%rax), %%eax"); break;
    default: emit("\tmovq\t(%%rax), %%rax"); break;
    }
    int lsh = 64 - O - W;
    if (lsh > 0) emit("\tshlq\t$%d, %%rax", lsh);
    int rsh = 64 - W;
    if (rsh > 0) emit("\t%sq\t$%d, %%rax", sgn ? "sar" : "shr", rsh);
}

// ビットフィールド書き込み: %rax = 格納単位アドレス, %rdx = 値 (読み出し-変更-書き戻し)
static void emit_bit_store_rdx(int S, int O, int W) {
    long long mask = (W >= 64) ? -1LL : ((1LL << W) - 1);
    long long clr  = ~((unsigned long long)mask << O);
    switch (S) {
    case 1: emit("\tmovzbl\t(%%rax), %%ecx"); break;
    case 2: emit("\tmovzwl\t(%%rax), %%ecx"); break;
    case 4: emit("\tmovl\t(%%rax), %%ecx"); break;
    default: emit("\tmovq\t(%%rax), %%rcx"); break;
    }
    emit("\tmovabsq\t$%lld, %%r8", (long long)mask);
    emit("\tandq\t%%r8, %%rdx");
    if (O > 0) emit("\tshlq\t$%d, %%rdx", O);
    emit("\tmovabsq\t$%lld, %%r8", (long long)clr);
    emit("\tandq\t%%r8, %%rcx");
    emit("\torq\t%%rdx, %%rcx");
    switch (S) {
    case 1: emit("\tmovb\t%%cl, (%%rax)"); break;
    case 2: emit("\tmovw\t%%cx, (%%rax)"); break;
    case 4: emit("\tmovl\t%%ecx, (%%rax)"); break;
    default: emit("\tmovq\t%%rcx, (%%rax)"); break;
    }
}

// 整数として評価 → %rax
// Inputs are the left operand in rax and the right operand in rcx.
static bool is_pointer_operand(Type* type) {
    return type && (type->kind == T_POINTER || type->kind == T_ARRAY);
}

static void gen_pointer_arithmetic(Op op, Type* left, Type* right) {
    bool left_ptr = is_pointer_operand(left);
    bool right_ptr = is_pointer_operand(right);
    Type* pointer = left_ptr ? left : right;
    Type* element = pointer ? pointer->elem : NULL;
    int size = element ? ty_size(element) : 1;
    bool runtime_size = has_evaluated_array_bound(element);
    if (left_ptr && right_ptr) {
        emit("\tsubq\t%%rcx, %%rax");
        if (runtime_size || size > 1) {
            if (runtime_size) gen_array_size(element, "rcx");
            else emit("\tmovq\t$%d, %%rcx", size);
            emit("\tcqto");
            emit("\tidivq\t%%rcx");
        }
        return;
    }
    const char* index = left_ptr ? "rcx" : "rax";
    if (runtime_size) {
        gen_array_size(element, "rdx");
        emit("\timulq\t%%rdx, %%%s", index);
    } else if (size > 1) {
        emit("\timulq\t$%d, %%%s, %%%s", size, index, index);
    }
    emit(op == OP_SUB ? "\tsubq\t%%rcx, %%rax" : "\taddq\t%%rcx, %%rax");
}

static void gen_integer_rax_as_real(Type* type, bool single_precision) {
    const char* convert = single_precision ? "cvtsi2ssq" : "cvtsi2sdq";
    if (!ty_is_signed(type) && ty_size(type) == 8) {
        int large = new_label(), done = new_label();
        emit("\ttestq\t%%rax, %%rax");
        emit("\tjs\t.L%d", large);
        emit("\t%s\t%%rax, %%xmm0", convert);
        emit("\tjmp\t.L%d", done);
        emit(".L%d:", large);
        // Halve the unsigned value, keeping discarded information in the low bit.
        emit("\tmovq\t%%rax, %%rcx");
        emit("\tandl\t$1, %%ecx");
        emit("\tshrq\t%%rax");
        emit("\torq\t%%rcx, %%rax");
        emit("\t%s\t%%rax, %%xmm0", convert);
        emit(single_precision ? "\taddss\t%%xmm0, %%xmm0" : "\taddsd\t%%xmm0, %%xmm0");
        emit(".L%d:", done);
    } else {
        emit("\t%s\t%%rax, %%xmm0", convert);
    }
    if (single_precision) emit("\tcvtss2sd\t%%xmm0, %%xmm0");
}

static void gen_real_operand(Expr* operand, bool single_precision) {
    if (is_integer_type(operand->ty)) {
        gen_expr_int(operand);
        gen_integer_rax_as_real(operand->ty, single_precision);
        return;
    }
    if (operand->ty && operand->ty->kind == T_LONGDOUBLE) {
        // 80bit で評価してから double へ丸める (この先の演算が double の場合)
        gen_expr_ld(operand);
        emit("\tfstpl\t-8(%%rsp)");
        emit("\tmovsd\t-8(%%rsp), %%xmm0");
        if (single_precision) {
            emit("\tcvtsd2ss\t%%xmm0, %%xmm0");
            emit("\tcvtss2sd\t%%xmm0, %%xmm0");
        }
        return;
    }

    gen_expr_flt(operand);
    if (single_precision || operand->ty->kind == T_FLOAT) {
        emit("\tcvtsd2ss\t%%xmm0, %%xmm0");
        emit("\tcvtss2sd\t%%xmm0, %%xmm0");
    }
}

static void gen_floating_comparison(Expr* e) {
    Expr* left = e->u.bin.l;
    Expr* right = e->u.bin.r;
    bool left_ld = left->ty && left->ty->kind == T_LONGDOUBLE;
    bool right_ld = right->ty && right->ty->kind == T_LONGDOUBLE;
    if (left_ld || right_ld) {
        // 比較には丸め前の 80 ビット値を使う。
        gen_expr_ld(left);
        emit("\tsubq\t$16, %%rsp"); g_sp_depth += 16;
        emit("\tfstpt\t(%%rsp)");
        gen_expr_ld(right);                       // %st(0) = right
        emit("\tfldt\t(%%rsp)");                 // %st(0) = left, %st(1) = right
        emit("\taddq\t$16, %%rsp"); g_sp_depth -= 16;
        emit("\tfxch\t%%st(1)");                 // %st(0) = right, %st(1) = left
        emit("\tfucomip\t%%st(1), %%st");        // right ? left / right を pop
        emit("\tfstp\t%%st(0)");
        Op op = e->u.bin.op;
        switch (op) {
        case OP_LT: emit("\tseta\t%%al"); break;    // right > left
        case OP_LE: emit("\tsetae\t%%al"); break;   // right >= left
        case OP_GT: emit("\tsetb\t%%al"); break;    // right < left
        case OP_GE: emit("\tsetbe\t%%al"); break;   // right <= left
        case OP_EQ:
            emit("\tsete\t%%al");
            emit("\tsetnp\t%%dl");
            emit("\tandb\t%%dl, %%al");
            break;
        case OP_NE:
            emit("\tsetne\t%%al");
            emit("\tsetp\t%%dl");
            emit("\torb\t%%dl, %%al");
            break;
        default: emit("\txorl\t%%eax, %%eax"); break;
        }
        emit("\tmovzbq\t%%al, %%rax");
        return;
    }
    bool single_precision = (left->ty->kind == T_FLOAT || is_integer_type(left->ty)) &&
                            (right->ty->kind == T_FLOAT || is_integer_type(right->ty));
    gen_real_operand(left, single_precision);
    emit("\tsubq\t$16, %%rsp"); g_sp_depth += 16;
    emit("\tmovsd\t%%xmm0, (%%rsp)");
    gen_real_operand(right, single_precision);
    emit("\tmovsd\t(%%rsp), %%xmm1");
    emit("\taddq\t$16, %%rsp"); g_sp_depth -= 16;

    Op op = e->u.bin.op;
    if (op == OP_LT || op == OP_LE) {
        emit("\tucomisd\t%%xmm1, %%xmm0");
        emit(op == OP_LT ? "\tseta\t%%al" : "\tsetae\t%%al");
    } else {
        emit("\tucomisd\t%%xmm0, %%xmm1");
        emit("\t%s\t%%al", setcc_for(op, true));
        if (op == OP_EQ) {
            emit("\tsetnp\t%%dl");
            emit("\tandb\t%%dl, %%al");
        } else if (op == OP_NE) {
            emit("\tsetp\t%%dl");
            emit("\torb\t%%dl, %%al");
        }
    }
    emit("\tmovzbq\t%%al, %%rax");
}

static void gen_floating_truth(const char* value) {
    emit("\tucomisd\t%%xmm2, %%%s", value);
    emit("\tsetne\t%%al");
    emit("\tsetp\t%%dl");
    emit("\torb\t%%dl, %%al");
    emit("\tmovzbq\t%%al, %%rax");
}

static void gen_truth(Expr* e) {
    if (e->ty && is_i128_ty(e->ty)) {   // 128bit: 両ワードの論理和を 0/1 に
        gen_expr_i128(e);
        emit("\torq\t%%rdx, %%rax");
        emit("\ttestq\t%%rax, %%rax");
        emit("\tsetne\t%%al");
        emit("\tmovzbq\t%%al, %%rax");
        return;
    }
    if (is_cplx_ty(e->ty)) {
        gen_expr_cplx(e);
        emit("\txorpd\t%%xmm2, %%xmm2");
        gen_floating_truth("xmm0");
        emit("\tmovq\t%%rax, %%rcx");
        gen_floating_truth("xmm1");
        emit("\torq\t%%rcx, %%rax");
    } else if (e->ty && cplx_ld_elem(e->ty)) {
        gen_expr_cld(e);
        emit("\tfldt\t(%%rax)");
        emit("\tfldz");
        emit("\tfucomip\t%%st(1), %%st");
        emit("\tfstp\t%%st(0)");
        emit("\tsetne\t%%al");
        emit("\tsetp\t%%dl");
        emit("\torb\t%%dl, %%al");
        emit("\tfldt\t16(%%rax)");
        emit("\tfldz");
        emit("\tfucomip\t%%st(1), %%st");
        emit("\tfstp\t%%st(0)");
        emit("\tsetne\t%%cl");
        emit("\tsetp\t%%dl");
        emit("\torb\t%%dl, %%cl");
        emit("\torb\t%%cl, %%al");
        emit("\tmovzbq\t%%al, %%rax");
        emit("\taddq\t$32, %%rsp");
        g_sp_depth -= 32;
    } else if (e->ty && e->ty->kind == T_LONGDOUBLE) {
        gen_expr_ld(e);
        emit("\tfldz");
        emit("\tfucomip\t%%st(1), %%st");   // 0 ? value / 0 を pop
        emit("\tfstp\t%%st(0)");
        emit("\tsetne\t%%al");
        emit("\tsetp\t%%dl");
        emit("\torb\t%%dl, %%al");
        emit("\tmovzbq\t%%al, %%rax");
    } else if (is_flt_ty(e->ty)) {
        gen_expr_flt(e);
        emit("\txorpd\t%%xmm2, %%xmm2");
        gen_floating_truth("xmm0");
    } else {
        gen_expr_int(e);
        emit("\ttestq\t%%rax, %%rax");
        emit("\tsetne\t%%al");
        emit("\tmovzbq\t%%al, %%rax");
    }
}

static void gen_real_as_integer(Type* target) {
    if (target->kind == T_BOOL) {
        emit("\txorpd\t%%xmm2, %%xmm2");
        gen_floating_truth("xmm0");
        return;
    }
    if (!ty_is_signed(target) && ty_size(target) == 8) {
        int below = new_label(), done = new_label();
        emit("\tmovabsq\t$0x43e0000000000000, %%rdx");
        emit("\tmovq\t%%rdx, %%xmm1");  // 2^63
        emit("\tucomisd\t%%xmm1, %%xmm0");
        emit("\tjb\t.L%d", below);
        emit("\tsubsd\t%%xmm1, %%xmm0");
        emit("\tcvttsd2siq\t%%xmm0, %%rax");
        emit("\tbtsq\t$63, %%rax");
        emit("\tjmp\t.L%d", done);
        emit(".L%d:", below);
        emit("\tcvttsd2siq\t%%xmm0, %%rax");
        emit(".L%d:", done);
    } else {
        emit("\tcvttsd2siq\t%%xmm0, %%rax");
    }
    convert_integer_rax(target);
}

static void gen_integer_conversion(Expr* operand, Type* target) {
    if (target && target->kind == T_BOOL) {
        gen_truth(operand);
        return;
    }
    if (operand && operand->ty && is_i128_ty(operand->ty)) {
        // 128bit 源: 下位ワードを取り出して対象型へ切り詰め/拡張
        gen_expr_i128(operand);
        convert_integer_rax(target);
        return;
    }
    if (!is_integer_type(target) || !is_flt_ty(operand->ty)) {
        gen_expr_int(operand);
        convert_integer_rax(target);
        return;
    }

    if (operand->ty && operand->ty->kind == T_LONGDOUBLE) {
        gen_expr_ld(operand);
        ld_to_rax_int(target);
        return;
    }
    gen_expr_flt(operand);
    gen_real_as_integer(target);
}

static void gen_real_arithmetic(Op op, bool single);

// The addend is in rax and the address is in rcx. Return the old value.
static void gen_atomic_fetch_add(Type* type) {
    const char* value;
    switch (ty_size(type)) {
    case 1: value = "al"; break;
    case 2: value = "ax"; break;
    case 4: value = "eax"; break;
    default: value = "rax"; break;
    }
    emit("\tlock xadd %%%s, (%%rcx)", value);
    convert_integer_rax(type);
}

static void gen_atomic_exchange_value(Expr* value, Type* type) {
    if (type->kind == T_HALF) {
        gen_real_operand(value, false);
        emit("\tcvtsd2ss\t%%xmm0, %%xmm2");
        emit("\tvcvtps2ph\t$0, %%xmm2, %%xmm2");
        emit("\tmovd\t%%xmm2, %%ecx");
    } else if (is_flt_ty(type)) {
        bool single = type->kind == T_FLOAT;
        gen_real_operand(value, single);
        if (single) {
            emit("\tcvtsd2ss\t%%xmm0, %%xmm0");
            emit("\tmovd\t%%xmm0, %%ecx");
        } else {
            emit("\tmovq\t%%xmm0, %%rcx");
        }
    } else {
        gen_integer_conversion(value, type);
        emit("\tmovq\t%%rax, %%rcx");
    }
}

static void gen_atomic_compare_exchange(Expr* e) {
    Type* object = e->u.armw.addr->ty->elem;
    gen_expr_int(e->u.armw.addr);
    sp_push_rax();
    gen_expr_int(e->u.armw.expected);
    sp_push_rax();
    gen_atomic_exchange_value(e->u.armw.val, object);
    sp_pop_reg("r8");
    sp_pop_reg("r9");

    const char* accumulator;
    const char* desired;
    switch (ty_size(object)) {
    case 1: accumulator = "al"; desired = "cl"; break;
    case 2: accumulator = "ax"; desired = "cx"; break;
    case 4: accumulator = "eax"; desired = "ecx"; break;
    default: accumulator = "rax"; desired = "rcx"; break;
    }
    int success = new_label(), end = new_label();
    emit("\tmov\t(%%r8), %%%s", accumulator);
    emit("\tlock cmpxchg %%%s, (%%r9)", desired);
    emit("\tje\t.L%d", success);
    emit("\tmov\t%%%s, (%%r8)", accumulator);
    emit("\txorl\t%%eax, %%eax");
    emit("\tjmp\t.L%d", end);
    emit(".L%d:", success);
    emit("\tmovl\t$1, %%eax");
    emit(".L%d:", end);
}

static void gen_atomic_exchange(Expr* e) {
    Type* type = e->ty;
    gen_expr_int(e->u.armw.addr);
    sp_push_rax();
    gen_atomic_exchange_value(e->u.armw.val, type);
    sp_pop_reg("rax");
    gen_atomic_exchange_from_rcx(ty_size(type));
    if (type->kind == T_HALF) {
        emit("\tmovd\t%%ecx, %%xmm1");
        emit("\tvcvtph2ps\t%%xmm1, %%xmm0");
        emit("\tcvtss2sd\t%%xmm0, %%xmm0");
    } else if (type->kind == T_FLOAT) {
        emit("\tmovd\t%%ecx, %%xmm0");
        emit("\tcvtss2sd\t%%xmm0, %%xmm0");
    } else if (is_flt_ty(type)) {
        emit("\tmovq\t%%rcx, %%xmm0");
    } else {
        emit("\tmovq\t%%rcx, %%rax");
        convert_integer_rax(type);
    }
}

static void gen_atomic_integer_update(Expr* e, Op op, bool postfix) {
    bool unary = e->kind == NK_UNARY;
    bool fetch = e->kind == NK_ATOMICRMW;
    Expr* left = unary ? e->u.un.e : fetch ? e->u.armw.addr : e->u.bin.l;
    Type* type = fetch ? e->ty : left->ty;
    Type* common = unary || fetch ? NULL : e->u.bin.arithmetic_ty;
    bool real = is_flt_ty(common);
    bool single = real && common->kind == T_FLOAT;
    if (fetch) gen_expr_int(left);
    else gen_addr(left);
    sp_push_rax();
    if (real) {
        gen_real_operand(e->u.bin.r, single);
        emit("\tmovapd\t%%xmm0, %%xmm4");
    } else if (!unary) {
        if (fetch) gen_integer_conversion(e->u.armw.val, type);
        else gen_expr_int(e->u.bin.r);
        emit("\tmovq\t%%rax, %%r8");
    }
    sp_pop_reg("r9");

    const char* operand;
    int retry = new_label();
    emit(".L%d:", retry);
    switch (ty_size(type)) {
    case 1: emit("\tmovzbl\t(%%r9), %%eax"); operand = "dl"; break;
    case 2: emit("\tmovzwl\t(%%r9), %%eax"); operand = "dx"; break;
    case 4: emit("\tmovl\t(%%r9), %%eax"); operand = "edx"; break;
    default: emit("\tmovq\t(%%r9), %%rax"); operand = "rdx"; break;
    }
    emit("\tmovq\t%%rax, %%r10");
    convert_integer_rax(type);
    if (real) {
        gen_integer_rax_as_real(type, single);
        emit("\tmovapd\t%%xmm4, %%xmm1");
        gen_real_arithmetic(op, single);
        gen_real_as_integer(type);
    } else if (unary) {
        emit(op == OP_ADD ? "\taddq\t$1, %%rax" : "\tsubq\t$1, %%rax");
        convert_integer_rax(type);
    } else {
        emit("\tmovq\t%%r8, %%rcx");
        if (fetch) {
            arith_bin_op(op, type);
            convert_integer_rax(type);
        } else {
            gen_integer_arithmetic(e, op, type);
        }
    }
    emit("\tmovq\t%%rax, %%rdx");
    emit("\tmovq\t%%r10, %%rax");
    emit("\tlock cmpxchg %%%s, (%%r9)", operand);
    emit("\tjne\t.L%d", retry);
    if (postfix) convert_integer_rax(type);
    else emit("\tmovq\t%%rdx, %%rax");
}

static void gen_mixed_compound_assignment(Expr* e, Op op) {
    Expr* left = e->u.bin.l;
    bool single = e->u.bin.arithmetic_ty->kind == T_FLOAT;
    bool field = left->kind == NK_FIELD && left->u.field.bit_width > 0;

    gen_addr(left);
    sp_push_rax();
    gen_real_operand(e->u.bin.r, single);
    emit("\tmovapd\t%%xmm0, %%xmm1");
    emit("\tmovq\t(%%rsp), %%rax");
    if (field) {
        emit_bit_load(left->u.field.bit_unit_sz, left->u.field.bit_off,
                      left->u.field.bit_width, left->u.field.bit_signed);
    } else {
        load_val_from_rax(left->ty);
        emit("\tmovq\t%%rdx, %%rax");
    }
    gen_integer_rax_as_real(left->ty, single);
    gen_real_arithmetic(op, single);
    gen_real_as_integer(left->ty);
    emit("\tmovq\t%%rax, %%rdx");
    sp_pop_reg("rax");
    if (field) {
        emit_bit_store_rdx(left->u.field.bit_unit_sz, left->u.field.bit_off, left->u.field.bit_width);
        emit_bit_load(left->u.field.bit_unit_sz, left->u.field.bit_off,
                      left->u.field.bit_width, left->u.field.bit_signed);
    } else {
        store_val_to_rax_addr(left->ty, "rdx");
        emit("\tmovq\t%%rdx, %%rax");
    }
}

static void gen_expr_int(Expr* e) {
    if (e && e->ty && is_i128_ty(e->ty)) {   // 128bit 値は下位ワードだけを返す
        gen_expr_i128(e);
        return;
    }
    switch (e->kind) {
    case NK_INT: emit("\tmovq\t$%ld, %%rax", (long)e->u.int_v); return;
    case NK_CHAR: emit("\tmovq\t$%ld, %%rax", (long)e->u.char_v); return;
    case NK_BOOL: emit("\tmovq\t$1, %%rax"); return;
    case NK_NULL: emit("\tmovq\t$0, %%rax"); return;
    case NK_INIT_LIST: emit("\tmovq\t$0, %%rax\t# init-list in expr context"); return;
    case NK_GENERIC:
        gen_expr_int(e->u.generic.exprs[e->u.generic.chosen]);
        return;
    case NK_COMPOUND: {
        VarInfo* v = e->var_slot > 0 ? sema_var_at(e->var_slot - 1) : NULL;
        if (!v) { emit("\tmovq\t$0, %%rax"); return; }
        gen_zero_slot(v->offset, v->size);
        gen_local_init(e->cast_ty, v->offset, e->u.compound.init);
        Type* ct = e->cast_ty;
        if (ct && (ct->kind == T_ARRAY || ct->kind == T_STRUCT || ct->kind == T_UNION)) {
            emit("\tleaq\t%d(%%rbp), %%rax", v->offset);
            return;
        }
        emit("\tleaq\t%d(%%rbp), %%rax", v->offset);
        load_val_from_rax(ct);
        emit("\tmovq\t%%rdx, %%rax");
        return;
    }
    case NK_STR: emit("\tleaq\t.LC%d(%%rip), %%rax", str_get_id(e)); return;
    case NK_WSTR: emit("\tleaq\t.LW%d(%%rip), %%rax", wstr_get_id(e)); return;
    case NK_IDENT: gen_val_ident(e); return;
    case NK_FLOAT: {
        double d = e->u.float_v;
        uint64_t bits; memcpy(&bits, &d, 8);
        emit("\tmovabsq\t$0x%llx, %%rax", (unsigned long long)bits);
        emit("\t# float literal (int context)");
        return;
    }
    case NK_SIZEOF: {
        Type* operand_type = e->cast_ty;
        if (!operand_type && e->u.sizeof_e.e) operand_type = e->u.sizeof_e.e->ty;
        if (has_evaluated_array_bound(operand_type)) {
            if (!e->u.sizeof_e.e) gen_array_bounds(operand_type, e);
            else if (!e->cast_ty) gen_expr_int(e->u.sizeof_e.e);
            gen_array_size(operand_type, "rax");
            return;
        }
        int sz = 8;
        if (e->cast_ty) sz = ty_size(e->cast_ty);
        else if (e->u.sizeof_e.e && e->u.sizeof_e.e->ty) sz = ty_size(e->u.sizeof_e.e->ty);
        emit("\tmovq\t$%d, %%rax", sz);
        return;
    }
    case NK_CAST: {
        Expr* op = e->u.sizeof_e.e;
        bool tgt_flt = is_flt_ty(e->ty);
        if (tgt_flt) {
            gen_expr_flt(e);
            emit("\tmovq\t%%xmm0, %%rax");
            return;
        }
        gen_integer_conversion(op, e->ty);
        return;
    }
    case NK_UNARY: {
        Op op = e->u.un.op;
        if (op == OP_ADDR) { gen_addr(e->u.un.e); return; }
        if (op == OP_DEREF) {
            gen_expr_int(e->u.un.e);
            if (e->u.un.e->ty && e->u.un.e->ty->prototype) return;
            if (e->ty && (e->ty->kind == T_ARRAY || e->ty->kind == T_STRUCT ||
                          e->ty->kind == T_UNION)) return;
            load_val_from_rax(e->ty);
            emit("\tmovq\t%%rdx, %%rax");
            return;
        }
        if (op == OP_NOT) {
            gen_truth(e->u.un.e);
            emit("\txorq\t$1, %%rax");
            return;
        }
        if (op == OP_NEG) {
            gen_expr_int(e->u.un.e);
            emit("\tnegq\t%%rax");
            convert_integer_rax(e->ty);
            return;
        }
        if (op == OP_BIT_NOT) {
            gen_expr_int(e->u.un.e);
            emit("\tnotq\t%%rax");
            convert_integer_rax(e->ty);
            return;
        }
        if (op == OP_INC || op == OP_DEC || op == OP_POSTINC || op == OP_POSTDEC) {
            bool post = (op == OP_POSTINC || op == OP_POSTDEC);
            bool inc = (op == OP_INC || op == OP_POSTINC);
            int step = 1;
            if (e->ty && e->ty->kind == T_POINTER && e->ty->elem) step = ty_size(e->ty->elem);
            if (e->u.un.e->ty && e->u.un.e->ty->is_atomic) {
                if (e->ty->kind == T_BOOL || e->ty->kind == T_BITINT) {
                    gen_atomic_integer_update(e, inc ? OP_ADD : OP_SUB, post);
                    return;
                }
                gen_addr(e->u.un.e);
                emit("\tmovq\t%%rax, %%rcx");       // アドレス
                emit("\tmovq\t$%d, %%rax", inc ? step : -step);
                gen_atomic_fetch_add(e->ty);
                if (!post) {
                    emit("\t%s\t$%d, %%rax", inc ? "addq" : "subq", step);
                    convert_integer_rax(e->ty);
                }
                return;
            }
            if (e->u.un.e->kind == NK_FIELD && e->u.un.e->u.field.bit_width > 0) {
                gen_addr(e->u.un.e);
                sp_push_rax();                     // 単位アドレス退避
                emit("\tmovq\t(%%rsp), %%rax");
                emit_bit_load(e->u.un.e->u.field.bit_unit_sz, e->u.un.e->u.field.bit_off,
                              e->u.un.e->u.field.bit_width, e->u.un.e->u.field.bit_signed);
                if (post) emit("\tmovq\t%%rax, %%r8");
                emit("\t%s\t$%d, %%rax", inc ? "addq" : "subq", step);
                emit("\tmovq\t%%rax, %%rdx");
                sp_pop_reg("rax");
                emit_bit_store_rdx(e->u.un.e->u.field.bit_unit_sz, e->u.un.e->u.field.bit_off,
                                   e->u.un.e->u.field.bit_width);
                if (post) emit("\tmovq\t%%r8, %%rax");
                return;
            }
            gen_addr(e->u.un.e);              // rax = アドレス
            emit("\tmovq\t%%rax, %%rcx");     // rcx = アドレス
            load_val_from_rax(e->ty);         // rdx = 現在値
            if (post) emit("\tmovq\t%%rdx, %%r8");   // 旧値を退避
            const char* adjust = inc ? "addq" : "subq";
            if (e->ty && e->ty->kind == T_POINTER && has_evaluated_array_bound(e->ty->elem)) {
                gen_array_size(e->ty->elem, "rax");
                emit("\t%s\t%%rax, %%rdx", adjust);
            } else {
                emit("\t%s\t$%d, %%rdx", adjust, step);
            }
            emit("\tmovq\t%%rcx, %%rax");     // アドレスを戻す
            convert_integer_rdx(e->ty);
            store_val_to_rax_addr(e->ty, "rdx");
            if (post) emit("\tmovq\t%%r8, %%rax");
            else emit("\tmovq\t%%rdx, %%rax");
            return;
        }
        gen_expr_int(e->u.un.e);
        return;
    }
    case NK_INDEX: {
        // 配列・集成体はアドレスへ減衰
        if (e->ty && (e->ty->kind == T_ARRAY || e->ty->kind == T_STRUCT || e->ty->kind == T_UNION)) {
            gen_addr(e);
            return;
        }
        gen_addr(e);
        load_val_from_rax(e->ty);
        emit("\tmovq\t%%rdx, %%rax");
        return;
    }
    case NK_FIELD: {
        gen_addr(e);   // ビットフィールドでも格納単位アドレスが返る
        if (e->u.field.bit_width > 0) {
            emit_bit_load(e->u.field.bit_unit_sz, e->u.field.bit_off, e->u.field.bit_width, e->u.field.bit_signed);
            return;
        }
        if (e->ty && (e->ty->kind == T_ARRAY || e->ty->kind == T_STRUCT || e->ty->kind == T_UNION)) return;  // 配列/集成体はアドレス
        load_val_from_rax(e->ty);
        emit("\tmovq\t%%rdx, %%rax");
        return;
    }
    case NK_TERNARY: {
        int l_true = new_label(), l_end = new_label();
        gen_truth(e->u.ternary.cond);
        emit("\ttestq\t%%rax, %%rax");
        emit("\tje\t.L%d", l_true);
        gen_expr_int(e->u.ternary.then_);
        emit("\tjmp\t.L%d", l_end);
        emit(".L%d:", l_true);
        gen_expr_int(e->u.ternary.else_);
        emit(".L%d:", l_end);
        if (is_integer_type(e->u.ternary.then_->ty) && is_integer_type(e->u.ternary.else_->ty))
            convert_integer_rax(e->ty);
        return;
    }
    case NK_ASM: g_noopt_depth++; gen_asm(e); g_noopt_depth--; return;
    case NK_STMT_EXPR: {
        Stmt* blk = e->u.stmt_expr.block;
        if (blk && blk->kind == SK_BLOCK && blk->u.block.n > 0) {
            int last_i = blk->u.block.n - 1;
            for (int i = 0; i < last_i; i++) gen_stmt(blk->u.block.stmts[i]);
            Stmt* last = blk->u.block.stmts[last_i];
            if (last && last->kind == SK_EXPR_STMT) gen_expr_int(last->u.expr.expr);
            else gen_stmt(last);
        }
        return;
    }
    case NK_BUILTIN1: {
        gen_expr_int(e->u.builtin1.arg);
        int code = e->u.builtin1.code;
        switch (code) {
        case 0: emit("\tbswapl\t%%eax"); emit("\tshrl\t$16, %%eax"); break;   // bswap16
        case 1: emit("\tbswapl\t%%eax"); break;
        case 2: emit("\tbswapq\t%%rax"); break;
        case 10: emit("\tbsrl\t%%eax, %%ecx"); emit("\tmovl\t$31, %%eax"); emit("\tsubl\t%%ecx, %%eax"); break;  // clz32
        case 11: emit("\tbsrq\t%%rax, %%rcx"); emit("\tmovl\t$63, %%eax"); emit("\tsubq\t%%rcx, %%rax"); break;  // clz64
        case 12: emit("\tbsrl\t%%eax, %%ecx"); emit("\tmovl\t$31, %%eax"); emit("\tsubl\t%%ecx, %%eax"); break;  // clzl
        case 13: emit("\tbsrq\t%%rax, %%rcx"); emit("\tmovl\t$63, %%eax"); emit("\tsubq\t%%rcx, %%rax"); break;  // clzll
        case 20: case 22: emit("\tbsfl\t%%eax, %%eax"); break;   // ctz32/l
        case 21: case 23: emit("\tbsfq\t%%rax, %%rax"); break;   // ctz64/ll
        case 30: case 32: emit("\tpopcntl\t%%eax, %%eax"); break;
        case 31: case 33: emit("\tpopcntq\t%%rax, %%rax"); break;
        default: break;
        }
        return;
    }
    case NK_VA_START: {
        if (g_win64) {
            gen_addr(e->u.va.ap);   // rax = &va_list (char**)
            if (g_incoming_frame_slot) {
                emit("\tmovq\t%d(%%rbp), %%rcx", g_incoming_frame_slot);
                emit("\taddq\t$%d, %%rcx", 16 + g_va_named_gp * 8);
            } else {
                emit("\tleaq\t%d(%%rbp), %%rcx", 16 + g_va_named_gp * 8);
            }
            emit("\tmovq\t%%rcx, (%%rax)");
            return;
        }
        gen_expr_int(e->u.va.ap);   // rax = &va_list
        emit("\tmovl\t$%d, (%%rax)", g_va_named_gp * 8);
        emit("\tmovl\t$%d, 4(%%rax)", 48 + g_va_named_flt * 16);   // SSE 領域は GP 48B の後
        if (g_incoming_frame_slot) {
            emit("\tmovq\t%d(%%rbp), %%rcx", g_incoming_frame_slot);
            emit("\taddq\t$%d, %%rcx", 16 + g_va_named_stack);
        } else {
            emit("\tleaq\t%d(%%rbp), %%rcx", 16 + g_va_named_stack);
        }
        emit("\tmovq\t%%rcx, 8(%%rax)");    // overflow_arg_area
        emit("\tleaq\t%d(%%rbp), %%rcx", g_va_save_off);
        emit("\tmovq\t%%rcx, 16(%%rax)");   // reg_save_area
        return;
    }
    case NK_VA_ARG: {
        if (g_win64) {
            gen_addr(e->u.va.ap);   // rax = &va_list (char**)
            emit("\tmovq\t(%%rax), %%rdx");
            emit("\taddq\t$8, (%%rax)");
        } else {
            gen_expr_int(e->u.va.ap);   // rax = &va_list
            int l_ov = new_label(), l_done = new_label();
            emit("\tmovl\t(%%rax), %%ecx");
            emit("\tcmpl\t$48, %%ecx");
            emit("\tjae\t.L%d", l_ov);
            emit("\tmovq\t16(%%rax), %%rdx");   // reg_save_area
            emit("\taddq\t%%rcx, %%rdx");
            emit("\taddl\t$8, (%%rax)");
            emit("\tjmp\t.L%d", l_done);
            emit(".L%d:", l_ov);
            emit("\tmovq\t8(%%rax), %%rdx");     // overflow_arg_area
            emit("\taddq\t$8, 8(%%rax)");
            emit(".L%d:", l_done);
        }
        bool vsgn = e->cast_ty ? ty_is_signed(e->cast_ty) : true;
        switch (ty_size(e->cast_ty)) {
        case 1: emit("\tmovzbl\t(%%rdx), %%eax"); break;
        case 2: emit("\tmovzwl\t(%%rdx), %%eax"); break;
        case 4: emit(vsgn ? "\tmovslq\t(%%rdx), %%rax" : "\tmovl\t(%%rdx), %%eax"); break;
        default: emit("\tmovq\t(%%rdx), %%rax"); break;
        }
        return;
    }
    case NK_ATOMIC_IS_LOCK_FREE:
        gen_expr_int(e->u.lock_free.pointer);
        emit("\tmovl\t$%d, %%eax", (int)e->u.lock_free.result);
        return;
    case NK_ATOMIC_FENCE:
        gen_expr_int(e->u.fence.order);
        if (!e->u.fence.signal) {
            int done = new_label();
            // memory_order_relaxed is zero in stdatomic.h.
            emit("\ttestq\t%%rax, %%rax");
            emit("\tje\t.L%d", done);
            emit("\tmfence");
            emit(".L%d:", done);
        }
        return;
    case NK_ATOMICRMW: {
        if (e->u.armw.expected) {
            gen_atomic_compare_exchange(e);
            return;
        }
        if (e->u.armw.exchange) {
            gen_atomic_exchange(e);
            return;
        }
        Op op = e->u.armw.fetch_op;
        if (op == OP_BIT_AND || op == OP_BIT_OR || op == OP_BIT_XOR) {
            gen_atomic_integer_update(e, op, true);
            return;
        }
        gen_expr_int(e->u.armw.addr);
        sp_push_rax();
        gen_expr_int(e->u.armw.val);
        sp_pop_reg("rcx");
        if (op == OP_SUB) emit("\tnegq\t%%rax");
        gen_atomic_fetch_add(e->ty);
        return;
    }
    case NK_CALL:
        gen_call(e);
        convert_integer_rax(e->ty);
        return;
    case NK_BIN: {
        Op op = e->u.bin.op;
        if (op == OP_COMMA) {   // 左を評価(捨て)て右の値
            gen_expr(e->u.bin.l);
            gen_expr_int(e->u.bin.r);
            return;
        }
        // 128bit オペランドの比較・論理演算は 128bit 経路で (結果は %rax に 0/1)
        if ((is_i128_ty(e->u.bin.l->ty) || is_i128_ty(e->u.bin.r->ty)) &&
            (op == OP_EQ || op == OP_NE || op == OP_LT || op == OP_LE || op == OP_GT ||
             op == OP_GE || op == OP_LOG_AND || op == OP_LOG_OR)) {
            gen_expr_i128(e);
            return;
        }
        if (op == OP_LOG_AND || op == OP_LOG_OR) {
            int end = new_label();
            gen_truth(e->u.bin.l);
            emit("\ttestq\t%%rax, %%rax");
            emit(op == OP_LOG_AND ? "\tje\t.L%d" : "\tjne\t.L%d", end);
            gen_truth(e->u.bin.r);
            emit(".L%d:", end);
            return;
        }
        if (op >= OP_ADD_ASSIGN && op <= OP_XOR_ASSIGN) {
            Op plain = compound_base_op(op);
            if (is_integer_type(e->ty)) {
                bool real = is_flt_ty(e->u.bin.arithmetic_ty);
                if (e->ty->is_atomic &&
                    (real || (plain != OP_ADD && plain != OP_SUB) ||
                     e->ty->kind == T_BOOL || e->ty->kind == T_BITINT)) {
                    gen_atomic_integer_update(e, plain, false);
                    return;
                }
                if (real) {
                    gen_mixed_compound_assignment(e, plain);
                    return;
                }
            }
            if ((plain == OP_ADD || plain == OP_SUB) &&
                e->u.bin.l->ty && e->u.bin.l->ty->is_atomic) {
                gen_addr(e->u.bin.l);
                sp_push_rax();
                gen_expr_int(e->u.bin.r);
                Type* type = e->u.bin.l->ty;
                if (type->kind == T_POINTER) {
                    if (has_evaluated_array_bound(type->elem)) {
                        gen_array_size(type->elem, "rdx");
                        emit("\timulq\t%%rdx, %%rax");
                    } else {
                        emit("\timulq\t$%d, %%rax", ty_size(type->elem));
                    }
                }
                sp_pop_reg("rcx");
                if (plain == OP_SUB) emit("\tnegq\t%%rax");
                emit("\tmovq\t%%rax, %%r8");
                gen_atomic_fetch_add(type);
                emit("\taddq\t%%r8, %%rax");
                convert_integer_rax(type);
                return;
            }
            if (e->u.bin.l->kind == NK_FIELD && e->u.bin.l->u.field.bit_width > 0) {
                gen_addr(e->u.bin.l);
                sp_push_rax();                     // 単位アドレス退避
                emit("\tmovq\t(%%rsp), %%rax");
                emit_bit_load(e->u.bin.l->u.field.bit_unit_sz, e->u.bin.l->u.field.bit_off,
                              e->u.bin.l->u.field.bit_width, e->u.bin.l->u.field.bit_signed);
                sp_push_rax();                     // 旧値退避
                gen_expr_int(e->u.bin.r);          // 右辺
                emit("\tmovq\t%%rax, %%rcx");
                sp_pop_reg("rax");                 // 旧値
                arith_bin_op(plain, e->ty);
                emit("\tmovq\t%%rax, %%rdx");
                sp_pop_reg("rax");                 // 単位アドレス
                emit_bit_store_rdx(e->u.bin.l->u.field.bit_unit_sz, e->u.bin.l->u.field.bit_off,
                                   e->u.bin.l->u.field.bit_width);
                return;
            }
            gen_addr(e->u.bin.l);
            sp_push_rax();                       // アドレスを退避
            load_val_from_rax(e->u.bin.l->ty);   // rdx = 左値
            sp_push_reg("rdx");                  // 左値を退避
            gen_expr_int(e->u.bin.r);            // rax = 右値
            emit("\tmovq\t%%rax, %%rcx");       // 右 → rcx
            sp_pop_reg("rax");                   // 左 → rax
            if (e->ty && e->ty->kind == T_POINTER && (plain == OP_ADD || plain == OP_SUB))
                gen_pointer_arithmetic(plain, e->u.bin.l->ty, e->u.bin.r->ty);
            else
                gen_integer_arithmetic(e, plain, e->ty);
            emit("\tmovq\t%%rax, %%rdx");
            sp_pop_reg("rax");                   // アドレス
            convert_integer_rdx(e->u.bin.l->ty);
            store_val_to_rax_addr(e->u.bin.l->ty, "rdx");
            emit("\tmovq\t%%rdx, %%rax");
            return;
        }
        if (op == OP_ASSIGN) {
            if (e->u.bin.l->ty && e->u.bin.l->ty->kind == T_ARRAY) {
                diag_error(e->line, e->col, "assignment to arrays is not supported");
                return;
            }
            if (e->u.bin.l->kind == NK_FIELD && e->u.bin.l->u.field.bit_width > 0) {
                gen_addr(e->u.bin.l);
                sp_push_rax();
                gen_expr_int(e->u.bin.r);
                emit("\tmovq\t%%rax, %%rdx");
                sp_pop_reg("rax");
                emit_bit_store_rdx(e->u.bin.l->u.field.bit_unit_sz, e->u.bin.l->u.field.bit_off,
                                   e->u.bin.l->u.field.bit_width);
                return;
            }
            if (e->u.bin.l->ty &&
                (e->u.bin.l->ty->kind == T_STRUCT || e->u.bin.l->ty->kind == T_UNION)) {
                gen_addr(e->u.bin.l);
                sp_push_rax();
                gen_expr_int(e->u.bin.r);   // 集成体右辺は減衰アドレス(sret 含む)
                emit("\tmovq\t%%rax, %%rsi");
                sp_pop_reg("rax");
                int sz = ty_size(e->u.bin.l->ty);
                for (int k = 0; k + 8 <= sz; k += 8) {
                    emit("\tmovq\t%d(%%rsi), %%rdx", k);
                    emit("\tmovq\t%%rdx, %d(%%rax)", k);
                }
                for (int k = (sz / 8) * 8; k < sz; k++) {
                    emit("\tmovzbl\t%d(%%rsi), %%edx", k);
                    emit("\tmovb\t%%dl, %d(%%rax)", k);
                }
                return;
            }
            gen_addr(e->u.bin.l);
            sp_push_rax();
            gen_integer_conversion(e->u.bin.r, e->u.bin.l->ty);
            emit("\tmovq\t%%rax, %%rdx");
            sp_pop_reg("rax");
            store_val_to_rax_addr(e->u.bin.l->ty, "rdx");
            emit("\tmovq\t%%rdx, %%rax");
            return;
        }
        // 比較(符号無しは ja 系)
        if (op == OP_EQ || op == OP_NE || op == OP_LT || op == OP_LE || op == OP_GT || op == OP_GE) {
            Type* left_type = e->u.bin.l->ty;
            Type* right_type = e->u.bin.r->ty;
            if ((is_cplx_ty(left_type) || is_cplx_ty(right_type)) &&
                (op == OP_EQ || op == OP_NE)) {
                if (cplx_ld_elem(left_type) || cplx_ld_elem(right_type)) gen_cld_eq(e);
                else gen_expr_cplx(e);
                return;
            }
            if ((is_flt_ty(left_type) || is_flt_ty(right_type)) &&
                !is_cplx_ty(left_type) && !is_cplx_ty(right_type)) {
                gen_floating_comparison(e);
                return;
            }
            bool uns = is_pointer_operand(left_type) || is_pointer_operand(right_type) ||
                       (left_type && !left_type->is_signed) ||
                       (right_type && !right_type->is_signed);
            gen_expr_int(e->u.bin.l);
            sp_push_rax();
            gen_expr_int(e->u.bin.r);
            emit("\tmovq\t%%rax, %%rcx");
            sp_pop_reg("rax");
            Type* converted = e->u.bin.arithmetic_ty;
            if (converted) {
                if (converted->kind == T_UINT) {
                    emit("\tmovl\t%%eax, %%eax");
                    emit("\tmovl\t%%ecx, %%ecx");
                }
                normalize_bitint(converted, "rax");
                normalize_bitint(converted, "rcx");
                uns = !converted->is_signed;
            }
            gen_cmp(op, uns);
            return;
        }
        // 通常の二項: %rax = 左, %rcx = 右
        gen_expr_int(e->u.bin.l);
        sp_push_rax();
        gen_expr_int(e->u.bin.r);
        emit("\tmovq\t%%rax, %%rcx");
        sp_pop_reg("rax");
        Type* left = e->u.bin.l->ty;
        Type* right = e->u.bin.r->ty;
        if ((op == OP_ADD || op == OP_SUB) &&
            (is_pointer_operand(left) || is_pointer_operand(right)))
            gen_pointer_arithmetic(op, left, right);
        else
            gen_integer_arithmetic(e, op, e->ty);
        return;
    }
    default:
        emit("\tmovl\t$0, %%eax\t# unsupported expr kind %d", (int)e->kind);
        return;
    }
}

static void gen_real_arithmetic(Op op, bool single) {
    const char* instruction;
    switch (op) {
    case OP_ADD: instruction = single ? "addss" : "addsd"; break;
    case OP_SUB: instruction = single ? "subss" : "subsd"; break;
    case OP_MUL: instruction = single ? "mulss" : "mulsd"; break;
    case OP_DIV: instruction = single ? "divss" : "divsd"; break;
    default: return;
    }
    if (single) {
        emit("\tcvtsd2ss\t%%xmm0, %%xmm0");
        emit("\tcvtsd2ss\t%%xmm1, %%xmm1");
    }
    emit("\t%s\t%%xmm1, %%xmm0", instruction);
    if (single) emit("\tcvtss2sd\t%%xmm0, %%xmm0");
}

static void gen_atomic_real_update(Expr* left, Expr* right, Op op, bool single, bool postfix) {
    bool float_object = left->ty->kind == T_FLOAT;
    gen_addr(left);
    sp_push_rax();
    if (right) {
        gen_real_operand(right, single);
        emit("\tmovapd\t%%xmm0, %%xmm4");
    } else {
        emit("\tmovabsq\t$0x3ff0000000000000, %%rdx");
        emit("\tmovq\t%%rdx, %%xmm4");
    }
    sp_pop_reg("rcx");

    int retry = new_label();
    emit(".L%d:", retry);
    if (float_object) {
        emit("\tmovl\t(%%rcx), %%eax");
        emit("\tmovd\t%%eax, %%xmm0");
        emit("\tcvtss2sd\t%%xmm0, %%xmm0");
    } else {
        emit("\tmovq\t(%%rcx), %%rax");
        emit("\tmovq\t%%rax, %%xmm0");
    }
    if (postfix) emit("\tmovapd\t%%xmm0, %%xmm3");
    emit("\tmovapd\t%%xmm4, %%xmm1");
    gen_real_arithmetic(op, single);
    if (float_object) {
        emit("\tcvtsd2ss\t%%xmm0, %%xmm0");
        emit("\tmovd\t%%xmm0, %%edx");
        emit("\tlock cmpxchgl\t%%edx, (%%rcx)");
    } else {
        emit("\tmovq\t%%xmm0, %%rdx");
        emit("\tlock cmpxchgq\t%%rdx, (%%rcx)");
    }
    emit("\tjne\t.L%d", retry);
    if (postfix) emit("\tmovapd\t%%xmm3, %%xmm0");
    else if (float_object) emit("\tcvtss2sd\t%%xmm0, %%xmm0");
}

static void gen_expr_flt(Expr* e) {
    if (!e) { emit("\txorps\t%%xmm0, %%xmm0"); return; }
    if (is_integer_type(e->ty)) {
        gen_real_operand(e, false);
        return;
    }
    switch (e->kind) {
    case NK_ATOMICRMW:
        gen_atomic_exchange(e);
        return;
    case NK_CALL:
        if (e->ty && is_flt_ty(e->ty)) { gen_call(e); return; }
        gen_expr_int(e);
        emit("\tcvtsi2sdq\t%%rax, %%xmm0");
        return;
    case NK_VA_ARG: {
        if (g_win64) {
            gen_addr(e->u.va.ap);   // rax = &va_list (char**)
            emit("\tmovq\t(%%rax), %%rdx");
            emit("\taddq\t$8, (%%rax)");
            if (e->cast_ty && e->cast_ty->kind == T_FLOAT) emit("\tmovss\t(%%rdx), %%xmm0");
            else emit("\tmovsd\t(%%rdx), %%xmm0");
            return;
        }
        gen_expr_int(e->u.va.ap);   // rax = &va_list
        if (e->ty && e->ty->kind == T_LONGDOUBLE) {
            // X87 引数は overflow_arg_area の 16 バイト境界から 16 バイト読む。
            emit("\tmovq\t8(%%rax), %%rdx");     // overflow_arg_area
            emit("\taddq\t$15, %%rdx");
            emit("\tandq\t$-16, %%rdx");
            emit("\tleaq\t16(%%rdx), %%rcx");
            emit("\tmovq\t%%rcx, 8(%%rax)");
            emit("\tfldt\t(%%rdx)");
            emit("\tfstpl\t-8(%%rsp)");
            emit("\tmovsd\t-8(%%rsp), %%xmm0");
            return;
        }
        int l_ov = new_label(), l_done = new_label();
        emit("\tmovl\t4(%%rax), %%ecx");
        emit("\tcmpl\t$176, %%ecx");   // 48(GP) + 128(SSE)
        emit("\tjae\t.L%d", l_ov);
        emit("\tmovq\t16(%%rax), %%rdx");   // reg_save_area
        emit("\taddq\t%%rcx, %%rdx");
        emit("\taddl\t$16, 4(%%rax)");
        emit("\tjmp\t.L%d", l_done);
        emit(".L%d:", l_ov);
        emit("\tmovq\t8(%%rax), %%rdx");     // overflow_arg_area
        emit("\taddq\t$8, 8(%%rax)");
        emit(".L%d:", l_done);
        if (e->cast_ty && e->cast_ty->kind == T_FLOAT) emit("\tmovss\t(%%rdx), %%xmm0");
        else emit("\tmovsd\t(%%rdx), %%xmm0");
        return;
    }
    case NK_FLOAT: {
        double d = e->u.float_v;
        uint64_t bits; memcpy(&bits, &d, 8);
        int id = new_label();
        emit("\t.section .rodata");
        emit(".LF%d:", id);
        emit("\t.quad\t0x%016llx", (unsigned long long)bits);
        emit("\t.text");
        emit("\tmovsd\t.LF%d(%%rip), %%xmm0", id);
        return;
    }
    case NK_IDENT:
        gen_addr_slot(e->u.ident.name, e->var_slot);
        load_val_from_rax(e->ty);
        return;
    case NK_CREAL:
    case NK_CIMAG:
        gen_expr_cplx(e);   // 該当成分が %xmm0 に入る
        return;
    case NK_CAST:
        if (e->u.sizeof_e.e->ty && is_i128_ty(e->u.sizeof_e.e->ty)) {
            gen_expr_i128(e->u.sizeof_e.e);
            emit("\tmovq\t%%rax, %%rdi");
            emit("\tmovq\t%%rdx, %%rsi");
            emit(ty_is_signed(e->u.sizeof_e.e->ty) ? "\tcall\t__floattidf" : "\tcall\t__floatuntidf");
            if (e->ty->kind == T_FLOAT) emit("\tcvtsd2ss\t%%xmm0, %%xmm0");
            return;
        }
        if (e->u.sizeof_e.e->ty && cplx_ld_elem(e->u.sizeof_e.e->ty)) {
            gen_expr_cld(e->u.sizeof_e.e);
            emit("\tfldt\t(%%rax)");
            emit("\tfstpl\t-8(%%rsp)");
            emit("\tmovsd\t-8(%%rsp), %%xmm0");
            emit("\tfldt\t16(%%rax)");
            emit("\tfstpl\t-8(%%rsp)");
            emit("\tmovsd\t-8(%%rsp), %%xmm1");
            emit("\taddq\t$32, %%rsp");
            g_sp_depth -= 32;
            return;
        }
        gen_real_operand(e->u.sizeof_e.e, e->ty->kind == T_FLOAT);
        return;
    case NK_SIZEOF: {
        int sz = 8;
        if (e->cast_ty) sz = ty_size(e->cast_ty);
        emit("\tmovq\t$%d, %%rax", sz);
        emit("\tcvtsi2sdq\t%%rax, %%xmm0");
        return;
    }
    case NK_UNARY: {
        Op op = e->u.un.op;
        if (op == OP_INC || op == OP_DEC || op == OP_POSTINC || op == OP_POSTDEC) {
            bool postfix = op == OP_POSTINC || op == OP_POSTDEC;
            bool increment = op == OP_INC || op == OP_POSTINC;
            if (e->u.un.e->ty->is_atomic) {
                gen_atomic_real_update(e->u.un.e, NULL, increment ? OP_ADD : OP_SUB,
                                       e->ty->kind == T_FLOAT, postfix);
                return;
            }
            gen_addr(e->u.un.e);
            load_val_from_rax(e->ty);
            if (postfix) emit("\tmovapd\t%%xmm0, %%xmm3");
            emit("\tmovabsq\t$0x3ff0000000000000, %%rdx");
            emit("\tmovq\t%%rdx, %%xmm1");
            gen_real_arithmetic(increment ? OP_ADD : OP_SUB, e->ty->kind == T_FLOAT);
            store_val_to_rax_addr(e->ty, "rdx");
            if (postfix) emit("\tmovapd\t%%xmm3, %%xmm0");
            return;
        }
        if (e->u.un.op == OP_NEG) { gen_expr_flt(e->u.un.e); emit("\tmovsd\t.LCneg(%%rip), %%xmm1"); emit("\txorpd\t%%xmm1, %%xmm0"); return; }
        if (e->u.un.op == OP_DEREF) {
            gen_expr_int(e->u.un.e);
            load_val_from_rax(e->ty);
            return;
        }
        gen_expr_flt(e->u.un.e);
        return;
    }
    case NK_TERNARY: {
        int l_true = new_label(), l_end = new_label();
        gen_truth(e->u.ternary.cond);
        emit("\ttestq\t%%rax, %%rax");
        emit("\tje\t.L%d", l_true);
        gen_real_operand(e->u.ternary.then_, e->ty->kind == T_FLOAT);
        emit("\tjmp\t.L%d", l_end);
        emit(".L%d:", l_true);
        gen_real_operand(e->u.ternary.else_, e->ty->kind == T_FLOAT);
        emit(".L%d:", l_end);
        return;
    }
    case NK_INDEX: {
        gen_addr(e);
        load_val_from_rax(e->ty);
        return;
    }
    case NK_FIELD: {
        gen_addr(e);
        load_val_from_rax(e->ty);
        return;
    }
    case NK_BIN: {
        Op op = e->u.bin.op;
        if (op == OP_COMMA) {   // 左を評価(捨て)て右の値
            gen_expr(e->u.bin.l);
            gen_expr_flt(e->u.bin.r);
            return;
        }
        if (op >= OP_ADD_ASSIGN && op <= OP_XOR_ASSIGN) {
            Op plain = compound_base_op(op);
            bool single = e->u.bin.arithmetic_ty && e->u.bin.arithmetic_ty->kind == T_FLOAT;
            if (e->u.bin.l->ty->is_atomic) {
                gen_atomic_real_update(e->u.bin.l, e->u.bin.r, plain, single, false);
                return;
            }
            gen_addr(e->u.bin.l);
            sp_push_rax();
            gen_real_operand(e->u.bin.r, single);
            emit("\tmovsd\t%%xmm0, %%xmm1");
            sp_pop_reg("rax");
            load_val_from_rax(e->ty);
            gen_real_arithmetic(plain, single);
            store_val_to_rax_addr(e->ty, "rdx");
            return;
        }
        if (op == OP_ASSIGN) {
            gen_addr(e->u.bin.l);
            sp_push_rax();
            gen_real_operand(e->u.bin.r, e->ty->kind == T_FLOAT);
            sp_pop_reg("rax");
            store_val_to_rax_addr(e->ty, "rdx");
            return;
        }
        // 右辺は左辺を評価する間スタックに保持する。
        bool single = e->ty->kind == T_FLOAT;
        gen_real_operand(e->u.bin.r, single);
        emit("\tsubq\t$16, %%rsp"); g_sp_depth += 16;
        emit("\tmovsd\t%%xmm0, (%%rsp)");
        gen_real_operand(e->u.bin.l, single);
        emit("\tmovsd\t(%%rsp), %%xmm1");
        emit("\taddq\t$16, %%rsp"); g_sp_depth -= 16;
        gen_real_arithmetic(op, single);
        return;
    }
    default:
        gen_expr_int(e);
        emit("\tcvtsi2sdq\t%%rax, %%xmm0");
        return;
    }
}

// long double (%st(0), x87 80bit) の評価

static void emit_ld_constant(long double v) {
    unsigned char buf[16];
    memset(buf, 0, sizeof(buf));
    memcpy(buf, &v, 10);
    int id = new_label();
    emit("\t.section .rodata");
    emit(".LT%d:", id);
    for (int i = 0; i < 16; i++) emit("\t.byte\t%u", (unsigned)buf[i]);
    emit("\t.text");
    emit("\tfldt\t.LT%d(%%rip)", id);
}

// %xmm0 の double を %st(0) へ
static void ld_from_xmm_double(void) {
    emit("\tmovsd\t%%xmm0, -8(%%rsp)");
    emit("\tfldl\t-8(%%rsp)");
}

// %rax の整数を %st(0) へ (符号なし 64bit にも対応)
static void ld_from_rax_int(Type* t) {
    emit("\tmovq\t%%rax, -8(%%rsp)");
    emit("\tfildq\t-8(%%rsp)");
    if (t && t->kind != T_BITINT && !ty_is_signed(t) && ty_size(t) == 8) {
        int skip = new_label();
        emit("\ttestq\t%%rax, %%rax");
        emit("\tjns\t.L%d", skip);
        int id = new_label();
        emit("\t.section .rodata");
        emit(".LT%d:", id);
        emit("\t.quad\t0x43f0000000000000");   // 2^64
        emit("\t.text");
        emit("\tfaddl\t.LT%d(%%rip)", id);
        emit(".L%d:", skip);
    }
}

// %st(0) を %rax の整数へ (丸めは 0 方向、符号なし 64bit にも対応)
static void ld_to_rax_int(Type* t) {
    if (t && t->kind != T_BITINT && !ty_is_signed(t) && ty_size(t) == 8) {
        int big = new_label(), done = new_label();
        int id = new_label();
        emit("\t.section .rodata");
        emit(".LT%d:", id);
        emit("\t.quad\t0x43e0000000000000");   // 2^63
        emit("\t.text");
        emit("\tfldl\t.LT%d(%%rip)", id);       // %st(0)=2^63, %st(1)=x
        emit("\tfucomip\t%%st(1), %%st");       // 2^63 ? x / 2^63 を pop
        emit("\tjbe\t.L%d", big);               // x >= 2^63 (NaN 含む)
        emit("\tfisttpq\t-8(%%rsp)");
        emit("\tmovq\t-8(%%rsp), %%rax");
        emit("\tjmp\t.L%d", done);
        emit(".L%d:", big);
        emit("\tfldl\t.LT%d(%%rip)", id);
        emit("\tfsubrp\t%%st, %%st(1)");        // x - 2^63
        emit("\tfisttpq\t-8(%%rsp)");
        emit("\tmovq\t-8(%%rsp), %%rax");
        emit("\tbtsq\t$63, %%rax");
        emit(".L%d:", done);
        convert_integer_rax(t);
        return;
    }
    emit("\tfisttpq\t-8(%%rsp)");
    emit("\tmovq\t-8(%%rsp), %%rax");
    convert_integer_rax(t);
}

// long double の値を %st(0) に残す。呼び出し側は必ず 1 個だけ pop すること。
static void gen_expr_ld(Expr* e) {
    if (!e) { emit("\tfldz"); return; }
    if (is_integer_type(e->ty)) {
        gen_expr_int(e);
        ld_from_rax_int(e->ty);
        return;
    }
    // double/float の式は double へ丸めてから 80bit へ
    if (e->ty && is_flt_ty(e->ty) && e->ty->kind != T_LONGDOUBLE) {
        gen_expr_flt(e);
        ld_from_xmm_double();
        return;
    }
    switch (e->kind) {
    case NK_FLOAT:
        emit_ld_constant(e->float_ld);
        return;
    case NK_CALL: {
        bool save = g_keep_st0;
        g_keep_st0 = true;
        gen_call(e);
        g_keep_st0 = save;
        return;
    }
    case NK_VA_ARG: {
        gen_expr_int(e->u.va.ap);   // rax = &va_list
        emit("\tmovq\t8(%%rax), %%rdx");     // overflow_arg_area
        emit("\taddq\t$15, %%rdx");
        emit("\tandq\t$-16, %%rdx");
        emit("\tleaq\t16(%%rdx), %%rcx");
        emit("\tmovq\t%%rcx, 8(%%rax)");
        emit("\tfldt\t(%%rdx)");
        return;
    }
    case NK_CREAL:
    case NK_CIMAG:
        if (e->u.cpart.e && e->u.cpart.e->ty && cplx_ld_elem(e->u.cpart.e->ty)) {
            gen_expr_cld(e->u.cpart.e);
            emit("\tfldt\t%d(%%rax)", e->kind == NK_CREAL ? 0 : 16);
            emit("\taddq\t$32, %%rsp");
            g_sp_depth -= 32;
            return;
        }
        gen_expr_flt(e);
        ld_from_xmm_double();
        return;
    case NK_CAST: {
        Expr* src = e->u.sizeof_e.e;
        if (src->ty && is_i128_ty(src->ty)) {
            // 128bit → long double (libgcc: 結果は %st(0))
            gen_expr_i128(src);
            emit("\tmovq\t%%rax, %%rdi");
            emit("\tmovq\t%%rdx, %%rsi");
            emit(ty_is_signed(src->ty) ? "\tcall\t__floattixf" : "\tcall\t__floatuntixf");
        } else if (is_integer_type(src->ty)) {
            gen_expr_int(src);
            ld_from_rax_int(src->ty);
        } else if (src->ty && cplx_ld_elem(src->ty)) {
            gen_expr_cld(src);
            emit("\tfldt\t(%%rax)");   // 実部
            emit("\taddq\t$32, %%rsp");
            g_sp_depth -= 32;
        } else if (is_cplx_ty(src->ty)) {
            gen_expr_cplx(src);   // 実部が %xmm0
            ld_from_xmm_double();
        } else {
            gen_real_operand(src, src->ty && src->ty->kind == T_FLOAT);
            ld_from_xmm_double();
        }
        return;
    }
    case NK_UNARY: {
        Op op = e->u.un.op;
        if (op == OP_INC || op == OP_DEC || op == OP_POSTINC || op == OP_POSTDEC) {
            bool postfix = op == OP_POSTINC || op == OP_POSTDEC;
            bool increment = op == OP_INC || op == OP_POSTINC;
            gen_addr(e->u.un.e);
            sp_push_rax();
            emit("\tfldt\t(%%rax)");           // %st(0) = old
            if (postfix) emit("\tfld\t%%st(0)"); // 旧値をもう 1 個残す
            emit("\tfld1");                    // %st(0) = 1
            if (!increment) emit("\tfchs");    // %st(0) = -1
            emit("\tfaddp\t%%st, %%st(1)");    // %st(0) = old ± 1
            sp_pop_reg("rax");
            if (postfix) {
                emit("\tfstpt\t(%%rax)");      // 新値を格納し、旧値が %st(0) に残る
            } else {
                emit("\tfld\t%%st(0)");
                emit("\tfstpt\t(%%rax)");      // 新値を格納し、値も残す
            }
            return;
        }
        if (op == OP_NEG) { gen_expr_ld(e->u.un.e); emit("\tfchs"); return; }
        if (op == OP_POS) { gen_expr_ld(e->u.un.e); return; }
        if (op == OP_DEREF) { gen_addr(e); emit("\tfldt\t(%%rax)"); return; }
        gen_expr_flt(e);
        ld_from_xmm_double();
        return;
    }
    case NK_TERNARY: {
        int l_true = new_label(), l_end = new_label();
        gen_truth(e->u.ternary.cond);
        emit("\ttestq\t%%rax, %%rax");
        emit("\tje\t.L%d", l_true);
        gen_expr_ld(e->u.ternary.then_);
        emit("\tjmp\t.L%d", l_end);
        emit(".L%d:", l_true);
        gen_expr_ld(e->u.ternary.else_);
        emit(".L%d:", l_end);
        return;
    }
    case NK_IDENT:
    case NK_INDEX:
    case NK_FIELD:
        gen_addr(e);
        emit("\tfldt\t(%%rax)");
        return;
    case NK_COMPOUND: {
        VarInfo* v = e->var_slot > 0 ? sema_var_at(e->var_slot - 1) : NULL;
        if (!v) { emit("\tfldz"); return; }
        gen_zero_slot(v->offset, v->size);
        gen_local_init(e->cast_ty, v->offset, e->u.compound.init);
        emit("\tfldt\t%d(%%rbp)", v->offset);
        return;
    }
    case NK_BIN: {
        Op op = e->u.bin.op;
        if (op == OP_COMMA) { gen_expr(e->u.bin.l); gen_expr_ld(e->u.bin.r); return; }
        if (op == OP_ASSIGN) {
            gen_addr(e->u.bin.l);
            sp_push_rax();
            gen_expr_ld(e->u.bin.r);           // %st(0) = value
            sp_pop_reg("rax");
            emit("\tfld\t%%st(0)");
            emit("\tfstpt\t(%%rax)");          // 複製を格納し、元の値を残す
            return;
        }
        if (op >= OP_ADD_ASSIGN && op <= OP_XOR_ASSIGN) {
            Op plain = compound_base_op(op);
            gen_addr(e->u.bin.l);
            sp_push_rax();
            gen_expr_ld(e->u.bin.r);           // %st(0) = rhs
            sp_pop_reg("rax");
            emit("\tfldt\t(%%rax)");           // %st(0) = lhs, %st(1) = rhs
            emit("\tfxch\t%%st(1)");           // %st(0) = rhs, %st(1) = lhs
            switch (plain) {
            case OP_ADD: emit("\tfaddp\t%%st, %%st(1)"); break;
            case OP_SUB: emit("\tfsubrp\t%%st, %%st(1)"); break;
            case OP_MUL: emit("\tfmulp\t%%st, %%st(1)"); break;
            case OP_DIV: emit("\tfdivrp\t%%st, %%st(1)"); break;
            default: break;
            }
            emit("\tfld\t%%st(0)");
            emit("\tfstpt\t(%%rax)");
            return;
        }
        // 左辺は右辺を評価する間スタックに保持する。
        gen_expr_ld(e->u.bin.l);
        emit("\tsubq\t$16, %%rsp"); g_sp_depth += 16;
        emit("\tfstpt\t(%%rsp)");
        gen_expr_ld(e->u.bin.r);
        emit("\tfldt\t(%%rsp)");               // %st(0) = lhs, %st(1) = rhs
        emit("\taddq\t$16, %%rsp"); g_sp_depth -= 16;
        emit("\tfxch\t%%st(1)");               // %st(0) = rhs, %st(1) = lhs
        switch (op) {
        case OP_ADD: emit("\tfaddp\t%%st, %%st(1)"); break;
        case OP_SUB: emit("\tfsubrp\t%%st, %%st(1)"); break;
        case OP_MUL: emit("\tfmulp\t%%st, %%st(1)"); break;
        case OP_DIV: emit("\tfdivrp\t%%st, %%st(1)"); break;
        default: break;
        }
        return;
    }
    default:
        gen_expr_flt(e);
        ld_from_xmm_double();
        return;
    }
}


// long double _Complex (%rax が 32 バイト一時領域を指す)

static void cld_copy(const char* dst, int doff, const char* src, int soff) {
    for (int k = 0; k < 32; k += 8) {
        emit("\tmovq\t%d(%%%s), %%r10", soff + k, src);
        emit("\tmovq\t%%r10, %d(%%%s)", doff + k, dst);
    }
}

// a = a op b (a, b は 32 バイト複素数のアドレスを持つレジスタ名)
static void cld_binop(Op op, const char* areg, const char* breg) {
    if (op == OP_ADD || op == OP_SUB) {
        for (int off = 0; off < 32; off += 16) {
            emit("\tfldt\t%d(%%%s)", off, areg);
            emit("\tfldt\t%d(%%%s)", off, breg);
            emit(op == OP_ADD ? "\tfaddp\t%%st, %%st(1)" : "\tfsubrp\t%%st, %%st(1)");
            emit("\tfstpt\t%d(%%%s)", off, areg);
        }
        return;
    }
    if (op == OP_MUL) {
        // ar を上書きする前に im = ar*bi + ai*br を求める。
        emit("\tfldt\t(%%%s)", areg);
        emit("\tfldt\t16(%%%s)", breg);
        emit("\tfmulp\t%%st, %%st(1)");
        emit("\tfldt\t16(%%%s)", areg);
        emit("\tfldt\t(%%%s)", breg);
        emit("\tfmulp\t%%st, %%st(1)");
        emit("\tfaddp\t%%st, %%st(1)");
        emit("\tfstpt\t-16(%%rsp)");
        // re = ar*br - ai*bi
        emit("\tfldt\t(%%%s)", areg);
        emit("\tfldt\t(%%%s)", breg);
        emit("\tfmulp\t%%st, %%st(1)");
        emit("\tfldt\t16(%%%s)", areg);
        emit("\tfldt\t16(%%%s)", breg);
        emit("\tfmulp\t%%st, %%st(1)");
        emit("\tfsubrp\t%%st, %%st(1)");
        emit("\tfstpt\t(%%%s)", areg);
        emit("\tfldt\t-16(%%rsp)");
        emit("\tfstpt\t16(%%%s)", areg);
        return;
    }
    if (op == OP_DIV) {
        // スクラッチは %rsp-16 に den、%rsp-32 に im。
        emit("\tfldt\t(%%%s)", breg);
        emit("\tfldt\t(%%%s)", breg);
        emit("\tfmulp\t%%st, %%st(1)");
        emit("\tfldt\t16(%%%s)", breg);
        emit("\tfldt\t16(%%%s)", breg);
        emit("\tfmulp\t%%st, %%st(1)");
        emit("\tfaddp\t%%st, %%st(1)");
        emit("\tfstpt\t-16(%%rsp)");
        // im = (ai*br - ar*bi)/den
        emit("\tfldt\t16(%%%s)", areg);
        emit("\tfldt\t(%%%s)", breg);
        emit("\tfmulp\t%%st, %%st(1)");
        emit("\tfldt\t(%%%s)", areg);
        emit("\tfldt\t16(%%%s)", breg);
        emit("\tfmulp\t%%st, %%st(1)");
        emit("\tfsubrp\t%%st, %%st(1)");
        emit("\tfldt\t-16(%%rsp)");
        emit("\tfdivrp\t%%st, %%st(1)");
        emit("\tfstpt\t-32(%%rsp)");
        // re = (ar*br + ai*bi)/den
        emit("\tfldt\t(%%%s)", areg);
        emit("\tfldt\t(%%%s)", breg);
        emit("\tfmulp\t%%st, %%st(1)");
        emit("\tfldt\t16(%%%s)", areg);
        emit("\tfldt\t16(%%%s)", breg);
        emit("\tfmulp\t%%st, %%st(1)");
        emit("\tfaddp\t%%st, %%st(1)");
        emit("\tfldt\t-16(%%rsp)");
        emit("\tfdivrp\t%%st, %%st(1)");
        emit("\tfstpt\t(%%%s)", areg);
        emit("\tfldt\t-32(%%rsp)");
        emit("\tfstpt\t16(%%%s)", areg);
        return;
    }
}

// 任意の式を long double 複素数の一時領域へ (アドレスを %rax で返す)
static void eval_to_cld(Expr* x) {
    if (x && x->ty && cplx_ld_elem(x->ty)) { gen_expr_cld(x); return; }
    emit("\tsubq\t$32, %%rsp");
    g_sp_depth += 32;
    if (x && x->ty && is_cplx_ty(x->ty)) {
        gen_expr_cplx(x);   // 内部表現 double のペア
        emit("\tmovsd\t%%xmm0, (%%rsp)");
        emit("\tfldl\t(%%rsp)");
        emit("\tfstpt\t(%%rsp)");
        emit("\tmovsd\t%%xmm1, 16(%%rsp)");
        emit("\tfldl\t16(%%rsp)");
        emit("\tfstpt\t16(%%rsp)");
    } else {
        gen_expr_ld(x);
        emit("\tfstpt\t(%%rsp)");
        emit("\tfldz");
        emit("\tfstpt\t16(%%rsp)");
    }
    emit("\tmovq\t%%rsp, %%rax");
}

static void gen_cld_eq(Expr* e) {
    eval_to_cld(e->u.bin.l);
    emit("\tpushq\t%%rax");
    g_sp_depth += 8;
    eval_to_cld(e->u.bin.r);
    emit("\tmovq\t32(%%rsp), %%rcx");   // 左辺テンポラリ (右辺 32B の上)
    emit("\tmovq\t%%rax, %%r8");        // 右辺テンポラリ
    emit("\tfldt\t(%%rcx)");
    emit("\tfldt\t(%%r8)");
    emit("\tfucomip\t%%st(1), %%st");
    emit("\tfstp\t%%st(0)");
    emit("\tsete\t%%al");
    emit("\tsetnp\t%%dl");
    emit("\tandb\t%%dl, %%al");
    emit("\tfldt\t16(%%rcx)");
    emit("\tfldt\t16(%%r8)");
    emit("\tfucomip\t%%st(1), %%st");
    emit("\tfstp\t%%st(0)");
    emit("\tsete\t%%r9b");
    emit("\tsetnp\t%%dl");
    emit("\tandb\t%%dl, %%r9b");
    emit("\tandb\t%%r9b, %%al");
    if (e->u.bin.op == OP_NE) emit("\txorb\t$1, %%al");
    emit("\tmovzbq\t%%al, %%rax");
    emit("\taddq\t$72, %%rsp");   // 右辺 32 + 退避 8 + 左辺 32
    g_sp_depth -= 72;
}

static void gen_expr_cld(Expr* e) {
    if (!e) {
        emit("\tsubq\t$32, %%rsp"); g_sp_depth += 32;
        emit("\tfldz"); emit("\tfstpt\t(%%rsp)");
        emit("\tfldz"); emit("\tfstpt\t16(%%rsp)");
        emit("\tmovq\t%%rsp, %%rax");
        return;
    }
    if (!(e->ty && cplx_ld_elem(e->ty))) { eval_to_cld(e); return; }
    switch (e->kind) {
    case NK_CPLX:
        emit("\tsubq\t$32, %%rsp"); g_sp_depth += 32;
        emit_ld_constant((long double)e->u.cplx.re);
        emit("\tfstpt\t(%%rsp)");
        emit_ld_constant((long double)e->u.cplx.im);
        emit("\tfstpt\t16(%%rsp)");
        emit("\tmovq\t%%rsp, %%rax");
        return;
    case NK_IDENT:
    case NK_INDEX:
    case NK_FIELD:
        gen_addr(e);
        emit("\tsubq\t$32, %%rsp"); g_sp_depth += 32;
        cld_copy("rsp", 0, "rax", 0);
        emit("\tmovq\t%%rsp, %%rax");
        return;
    case NK_COMPOUND: {
        VarInfo* v = e->var_slot > 0 ? sema_var_at(e->var_slot - 1) : NULL;
        if (!v) {
            emit("\tsubq\t$32, %%rsp"); g_sp_depth += 32;
            emit("\tfldz"); emit("\tfstpt\t(%%rsp)");
            emit("\tfldz"); emit("\tfstpt\t16(%%rsp)");
            emit("\tmovq\t%%rsp, %%rax");
            return;
        }
        gen_zero_slot(v->offset, v->size);
        gen_local_init(e->cast_ty, v->offset, e->u.compound.init);
        emit("\tleaq\t%d(%%rbp), %%rax", v->offset);
        emit("\tsubq\t$32, %%rsp"); g_sp_depth += 32;
        cld_copy("rsp", 0, "rax", 0);
        emit("\tmovq\t%%rsp, %%rax");
        return;
    }
    case NK_CALL:
        gen_call(e);            // %rax = sret バッファ (32B, 解放済み領域)
        emit("\tsubq\t$32, %%rsp"); g_sp_depth += 32;
        cld_copy("rsp", 0, "rax", 0);
        emit("\tmovq\t%%rsp, %%rax");
        return;
    case NK_VA_ARG: {
        gen_expr_int(e->u.va.ap);
        emit("\tmovq\t8(%%rax), %%rdx");
        emit("\taddq\t$15, %%rdx");
        emit("\tandq\t$-16, %%rdx");
        emit("\tleaq\t32(%%rdx), %%rcx");
        emit("\tmovq\t%%rcx, 8(%%rax)");
        emit("\tsubq\t$32, %%rsp"); g_sp_depth += 32;
        cld_copy("rsp", 0, "rdx", 0);
        emit("\tmovq\t%%rsp, %%rax");
        return;
    }
    case NK_CAST:
        eval_to_cld(e->u.sizeof_e.e);
        return;
    case NK_UNARY: {
        Op op = e->u.un.op;
        if (op == OP_INC || op == OP_DEC || op == OP_POSTINC || op == OP_POSTDEC) {
            bool postfix = op == OP_POSTINC || op == OP_POSTDEC;
            bool increment = op == OP_INC || op == OP_POSTINC;
            gen_addr(e->u.un.e);
            sp_push_rax();
            sp_pop_reg("rdx");                 // アドレス (以降の呼び出しなし)
            emit("\tsubq\t$32, %%rsp"); g_sp_depth += 32;
            cld_copy("rsp", 0, "rdx", 0);      // 旧値
            emit("\tfldt\t(%%rdx)");
            emit("\tfld1");
            if (!increment) emit("\tfchs");
            emit("\tfaddp\t%%st, %%st(1)");
            emit("\tfstpt\t(%%rdx)");
            if (!postfix) cld_copy("rsp", 0, "rdx", 0);   // 前置は新値
            emit("\tmovq\t%%rsp, %%rax");
            return;
        }
        if (op == OP_NEG) {
            eval_to_cld(e->u.un.e);
            emit("\tfldt\t(%%rax)"); emit("\tfchs"); emit("\tfstpt\t(%%rax)");
            emit("\tfldt\t16(%%rax)"); emit("\tfchs"); emit("\tfstpt\t16(%%rax)");
            return;
        }
        if (op == OP_DEREF) {
            gen_addr(e);
            emit("\tsubq\t$32, %%rsp"); g_sp_depth += 32;
            cld_copy("rsp", 0, "rax", 0);
            emit("\tmovq\t%%rsp, %%rax");
            return;
        }
        eval_to_cld(e->u.un.e);
        return;
    }
    case NK_TERNARY: {
        int l_else = new_label(), l_end = new_label();
        gen_truth(e->u.ternary.cond);
        emit("\ttestq\t%%rax, %%rax");
        emit("\tje\t.L%d", l_else);
        eval_to_cld(e->u.ternary.then_);
        emit("\tjmp\t.L%d", l_end);
        emit(".L%d:", l_else);
        eval_to_cld(e->u.ternary.else_);
        emit(".L%d:", l_end);
        return;
    }
    case NK_BIN: {
        Op op = e->u.bin.op;
        if (op == OP_COMMA) { gen_expr(e->u.bin.l); eval_to_cld(e->u.bin.r); return; }
        if (op == OP_ASSIGN) {
            gen_addr(e->u.bin.l);
            sp_push_rax();                     // X-8 に左辺アドレス
            eval_to_cld(e->u.bin.r);           // X-40 に値 (32B)
            emit("\tmovq\t32(%%rsp), %%rdx");  // 左辺アドレス
            cld_copy("rdx", 0, "rsp", 0);
            // 値を 8 バイト上へ移してアドレス退避分を回収
            for (int k = 24; k >= 0; k -= 8) {
                emit("\tmovq\t%d(%%rsp), %%r10", k);
                emit("\tmovq\t%%r10, %d(%%rsp)", k + 8);
            }
            emit("\taddq\t$8, %%rsp");
            g_sp_depth -= 8;
            emit("\tmovq\t%%rsp, %%rax");
            return;   // 一時領域を値として残す
        }
        if (op >= OP_ADD_ASSIGN && op <= OP_XOR_ASSIGN) {
            Op plain = compound_base_op(op);
            gen_addr(e->u.bin.l);
            sp_push_rax();                     // 左辺アドレス
            eval_to_cld(e->u.bin.l);           // T
            eval_to_cld(e->u.bin.r);           // R (T の下)
            emit("\tleaq\t32(%%rsp), %%rcx");  // T
            cld_binop(plain, "rcx", "rsp");
            emit("\taddq\t$32, %%rsp"); g_sp_depth -= 32;   // R を解放
            emit("\tmovq\t32(%%rsp), %%rdx");  // 左辺アドレス
            cld_copy("rdx", 0, "rsp", 0);
            // T を 8 バイト上へ移してアドレス退避分を回収
            for (int k = 24; k >= 0; k -= 8) {
                emit("\tmovq\t%d(%%rsp), %%r10", k);
                emit("\tmovq\t%%r10, %d(%%rsp)", k + 8);
            }
            emit("\taddq\t$8, %%rsp");
            g_sp_depth -= 8;
            emit("\tmovq\t%%rsp, %%rax");
            return;
        }
        emit("\tsubq\t$32, %%rsp"); g_sp_depth += 32;   // 結果領域
        eval_to_cld(e->u.bin.l);
        emit("\tleaq\t32(%%rsp), %%rdx");   // 結果領域 (左テンポラリの上)
        cld_copy("rdx", 0, "rax", 0);
        emit("\taddq\t$32, %%rsp"); g_sp_depth -= 32;   // 左テンポラリ解放
        eval_to_cld(e->u.bin.r);
        emit("\tleaq\t32(%%rsp), %%rcx");   // 結果領域 (右テンポラリの上)
        cld_binop(op, "rcx", "rsp");
        emit("\taddq\t$32, %%rsp"); g_sp_depth -= 32;   // 右テンポラリ解放
        emit("\tmovq\t%%rsp, %%rax");
        return;
    }
    default:
        emit("\tsubq\t$32, %%rsp"); g_sp_depth += 32;
        emit("\tfldz"); emit("\tfstpt\t(%%rsp)");
        emit("\tfldz"); emit("\tfstpt\t16(%%rsp)");
        emit("\tmovq\t%%rsp, %%rax");
        return;
    }
}

static int cplx_const_id;
static void emit_cplx_const(double re, double im) {
    int id = new_label();
    uint64_t rb; memcpy(&rb, &re, 8);
    uint64_t ib; memcpy(&ib, &im, 8);
    emit("\t.section .rodata");
    emit(".LZ%d:", id);
    emit("\t.quad\t0x%016llx", (unsigned long long)rb);
    emit("\t.quad\t0x%016llx", (unsigned long long)ib);
    emit("\t.text");
    emit("\tmovsd\t.LZ%d(%%rip), %%xmm0", id);
    emit("\tmovsd\t.LZ%d+8(%%rip), %%xmm1", id);
    (void)cplx_const_id;
}

// 複素数ペアのメモリ入出力。float 要素は 4 バイト、それ以外は 8 バイトで
// 格納する (内部表現は double なので変換する)。
static void store_cplx_pair(Type* t, const char* base, int off) {
    if (cplx_float_elem(t)) {
        emit("\tcvtsd2ss\t%%xmm0, %%xmm2");
        emit("\tmovss\t%%xmm2, %d(%%%s)", off, base);
        emit("\tcvtsd2ss\t%%xmm1, %%xmm2");
        emit("\tmovss\t%%xmm2, %d(%%%s)", off + 4, base);
    } else {
        emit("\tmovsd\t%%xmm0, %d(%%%s)", off, base);
        emit("\tmovsd\t%%xmm1, %d(%%%s)", off + 8, base);
    }
}
static void load_cplx_pair(Type* t, const char* base, int off) {
    if (cplx_float_elem(t)) {
        emit("\tcvtss2sd\t%d(%%%s), %%xmm0", off, base);
        emit("\tcvtss2sd\t%d(%%%s), %%xmm1", off + 4, base);
    } else {
        emit("\tmovsd\t%d(%%%s), %%xmm0", off, base);
        emit("\tmovsd\t%d(%%%s), %%xmm1", off + 8, base);
    }
}

// 複素数評価: 実部 → %xmm0, 虚部 → %xmm1
static void gen_expr_cplx(Expr* e) {
    if (!e) { emit("\txorps\t%%xmm0, %%xmm0"); emit("\txorps\t%%xmm1, %%xmm1"); return; }
    switch (e->kind) {
    case NK_CPLX:
        emit_cplx_const(e->u.cplx.re, e->u.cplx.im);
        return;
    case NK_IDENT: {
        const char* name = e->u.ident.name;
        VarInfo* v = var_of(name, e->var_slot);
        if (!v) { emit("\txorps\t%%xmm0, %%xmm0"); emit("\txorps\t%%xmm1, %%xmm1"); return; }
        if (!is_cplx_ty(e->ty)) {
            gen_expr_flt(e);
            emit("\txorps\t%%xmm1, %%xmm1");
            return;
        }
        if (v->is_global) emit("\tleaq\t%s(%%rip), %%rax", sym_of(v, name));
        else emit("\tleaq\t%d(%%rbp), %%rax", v->offset);
        load_cplx_pair(e->ty, "rax", 0);
        return;
    }
    case NK_INDEX:
    case NK_FIELD: {
        gen_addr(e);
        Type* ot = e->ty;
        if (e->kind == NK_FIELD && e->u.field.member) {
        }
        load_cplx_pair(ot, "rax", 0);
        return;
    }
    case NK_CREAL:
        // 抽出値は実スカラー: (re, 0) として扱う
        gen_expr_cplx(e->u.cpart.e);
        emit("\txorps\t%%xmm1, %%xmm1");
        return;
    case NK_CIMAG:
        gen_expr_cplx(e->u.cpart.e);
        emit("\tmovsd\t%%xmm1, %%xmm0");
        emit("\txorps\t%%xmm1, %%xmm1");
        return;
    case NK_BIN: {
        Op op = e->u.bin.op;
        // 加減算の一方の値はもう一方を評価する間スタックに保持する。
        if (op == OP_ADD || op == OP_SUB) {
            Expr* first = (op == OP_SUB) ? e->u.bin.r : e->u.bin.l;   // 減算は右を先に退避
            Expr* second = (op == OP_SUB) ? e->u.bin.l : e->u.bin.r;
            gen_expr_cplx(first);
            emit("\tsubq\t$16, %%rsp"); g_sp_depth += 16;
            emit("\tmovsd\t%%xmm0, (%%rsp)");
            emit("\tmovsd\t%%xmm1, 8(%%rsp)");
            gen_expr_cplx(second);   // second の値が xmm0/xmm1
            if (op == OP_ADD) {
                emit("\tmovsd\t(%%rsp), %%xmm2"); emit("\taddsd\t%%xmm2, %%xmm0");
                emit("\tmovsd\t8(%%rsp), %%xmm3"); emit("\taddsd\t%%xmm3, %%xmm1");
            } else {
                // l − r: second(=l) から退避した r を引く
                emit("\tmovsd\t(%%rsp), %%xmm2"); emit("\tsubsd\t%%xmm2, %%xmm0");
                emit("\tmovsd\t8(%%rsp), %%xmm3"); emit("\tsubsd\t%%xmm3, %%xmm1");
            }
            emit("\taddq\t$16, %%rsp"); g_sp_depth -= 16;
            return;
        }
        // 乗算: (a+bi)(c+di) = (ac-bd) + (ad+bc)i
        if (op == OP_MUL) {
            gen_expr_cplx(e->u.bin.l);              // a=xmm0, b=xmm1
            emit("\tsubq\t$16, %%rsp"); g_sp_depth += 16;
            emit("\tmovsd\t%%xmm0, (%%rsp)");      // a 退避
            emit("\tmovsd\t%%xmm1, 8(%%rsp)");     // b 退避
            gen_expr_cplx(e->u.bin.r);              // c=xmm0, d=xmm1
            emit("\tmovsd\t%%xmm0, %%xmm4");      // c
            emit("\tmovsd\t%%xmm1, %%xmm5");      // d
            emit("\tmovsd\t(%%rsp), %%xmm2");     // a
            emit("\tmulsd\t%%xmm4, %%xmm2");      // ac
            emit("\tmovsd\t8(%%rsp), %%xmm3");    // b
            emit("\tmulsd\t%%xmm5, %%xmm3");      // bd
            emit("\tsubsd\t%%xmm3, %%xmm2");      // re = ac-bd
            emit("\tmovsd\t(%%rsp), %%xmm0");     // a
            emit("\tmulsd\t%%xmm5, %%xmm0");      // ad
            emit("\tmovsd\t8(%%rsp), %%xmm1");    // b
            emit("\tmulsd\t%%xmm4, %%xmm1");      // bc
            emit("\taddsd\t%%xmm1, %%xmm0");      // im = ad+bc
            emit("\tmovsd\t%%xmm0, %%xmm3");      // im 待避
            emit("\tmovsd\t%%xmm2, %%xmm0");      // re → xmm0
            emit("\tmovsd\t%%xmm3, %%xmm1");      // im → xmm1
            emit("\taddq\t$16, %%rsp"); g_sp_depth -= 16;
            return;
        }
        // 除算: (a+bi)/(c+di) = ((ac+bd) + (bc-ad)i) / (cc+dd)
        if (op == OP_DIV) {
            gen_expr_cplx(e->u.bin.l);              // a=xmm0, b=xmm1
            emit("\tsubq\t$16, %%rsp"); g_sp_depth += 16;
            emit("\tmovsd\t%%xmm0, (%%rsp)");      // a 退避
            emit("\tmovsd\t%%xmm1, 8(%%rsp)");     // b 退避
            gen_expr_cplx(e->u.bin.r);              // c=xmm0, d=xmm1
            emit("\tmovsd\t%%xmm0, %%xmm4");      // c
            emit("\tmovsd\t%%xmm1, %%xmm5");      // d
            emit("\tmovsd\t%%xmm0, %%xmm6");
            emit("\tmulsd\t%%xmm6, %%xmm6");      // cc
            emit("\tmovsd\t%%xmm1, %%xmm7");
            emit("\tmulsd\t%%xmm7, %%xmm7");      // dd
            emit("\taddsd\t%%xmm7, %%xmm6");      // den = cc+dd
            emit("\tmovsd\t(%%rsp), %%xmm2");     // a
            emit("\tmulsd\t%%xmm4, %%xmm2");      // ac
            emit("\tmovsd\t8(%%rsp), %%xmm3");    // b
            emit("\tmulsd\t%%xmm5, %%xmm3");      // bd
            emit("\taddsd\t%%xmm3, %%xmm2");      // ac+bd
            emit("\tdivsd\t%%xmm6, %%xmm2");      // re
            emit("\tmovsd\t8(%%rsp), %%xmm0");    // b
            emit("\tmulsd\t%%xmm4, %%xmm0");      // bc
            emit("\tmovsd\t(%%rsp), %%xmm1");     // a
            emit("\tmulsd\t%%xmm5, %%xmm1");      // ad
            emit("\tsubsd\t%%xmm1, %%xmm0");      // bc-ad
            emit("\tdivsd\t%%xmm6, %%xmm0");      // im
            emit("\tmovsd\t%%xmm0, %%xmm3");      // im 待避
            emit("\tmovsd\t%%xmm2, %%xmm0");      // re → xmm0
            emit("\tmovsd\t%%xmm3, %%xmm1");      // im → xmm1
            emit("\taddq\t$16, %%rsp"); g_sp_depth -= 16;
            return;
        }
        // 比較(==/!=): 両成分一致(左辺はスタックへ退避)
        if (op == OP_EQ || op == OP_NE) {
            gen_expr_cplx(e->u.bin.l);
            emit("\tsubq\t$16, %%rsp"); g_sp_depth += 16;
            emit("\tmovsd\t%%xmm0, (%%rsp)");
            emit("\tmovsd\t%%xmm1, 8(%%rsp)");
            gen_expr_cplx(e->u.bin.r);
            emit("\tmovsd\t(%%rsp), %%xmm2");
            emit("\tmovsd\t8(%%rsp), %%xmm3");
            emit("\taddq\t$16, %%rsp"); g_sp_depth -= 16;
            emit("\tcomisd\t%%xmm0, %%xmm2");
            emit("\tsete\t%%al");
            emit("\tmovzbq\t%%al, %%rax");
            emit("\tcomisd\t%%xmm1, %%xmm3");
            emit("\tsete\t%%cl");
            emit("\tandb\t%%cl, %%al");
            if (op == OP_NE) emit("\txorb\t$1, %%al");
            emit("\tmovzbq\t%%al, %%rax");
            return;
        }
        if (op == OP_ASSIGN) {
            gen_addr(e->u.bin.l);
            sp_push_rax();
            gen_expr_cplx(e->u.bin.r);
            sp_pop_reg("rax");
            store_cplx_pair(e->u.bin.l->ty, "rax", 0);
            return;
        }
        gen_expr_cplx(e->u.bin.l);
        return;
    }
    case NK_CALL:
        gen_call(e);   // 複素数戻り値は %xmm0/%%xmm1 に読み込み済み
        return;
    case NK_UNARY:
        if (e->u.un.op == OP_NEG) {
            gen_expr_cplx(e->u.un.e);
            emit("\tmovsd\t.LCneg(%%rip), %%xmm2");
            emit("\txorpd\t%%xmm2, %%xmm0");
            emit("\txorpd\t%%xmm2, %%xmm1");
            return;
        }
        gen_expr_cplx(e->u.un.e);
        return;
    default:
        // 実数式を複素数文脈へ: 実部のみ
        gen_expr_flt(e);
        emit("\txorps\t%%xmm1, %%xmm1");
        return;
    }
}


// 128bit 整数 (__int128 / _BitInt(65..128))
// 値は %rax = 下位 64bit, %rdx = 上位 64bit。メモリ上は 16 バイト (lo, hi)。
static bool is_i128_ty(Type* t) { return t && t->kind == T_BITINT && ty_size(t) > 8; }

static void i128_norm(Type* t) {
    if (!t || t->kind != T_BITINT || t->bit_width >= 128) return;
    int n = t->bit_width;
    if (n <= 64) {
        if (n < 64) {
            int sh = 64 - n;
            emit("\tshlq\t$%d, %%rax", sh);
            emit(t->is_signed ? "\tsarq\t$%d, %%rax" : "\tshrq\t$%d, %%rax", sh);
        }
        if (t->is_signed) { emit("\tmovq\t%%rax, %%rdx"); emit("\tsarq\t$63, %%rdx"); }
        else emit("\txorl\t%%edx, %%edx");
        return;
    }
    int k = 128 - n;   // 1..63
    if (!t->is_signed) {
        unsigned long long mask = (1ULL << (n - 64)) - 1;
        emit("\tmovabsq\t$%llu, %%rcx", mask);
        emit("\tandq\t%%rcx, %%rdx");
        return;
    }
    emit("\tshldq\t$%d, %%rax, %%rdx", k);
    emit("\tshlq\t$%d, %%rax", k);
    emit("\tshrdq\t$%d, %%rdx, %%rax", k);
    emit("\tsarq\t$%d, %%rdx", k);
}

// アドレス用レジスタが rax/rdx と衝突する場合は %r10 経由にする
static const char* i128_addr_reg(const char* reg) {
    if (strcmp(reg, "rax") == 0 || strcmp(reg, "rdx") == 0) {
        emit("\tmovq\t%%%s, %%r10", reg);
        return "r10";
    }
    return reg;
}
static void i128_load_mem(const char* reg) {   // %reg が指す 16B → rax:rdx
    reg = i128_addr_reg(reg);
    emit("\tmovq\t8(%%%s), %%rdx", reg);
    emit("\tmovq\t(%%%s), %%rax", reg);
}
static void i128_store_mem(const char* reg) {  // rax:rdx → %reg が指す 16B
    reg = i128_addr_reg(reg);
    emit("\tmovq\t%%rax, (%%%s)", reg);
    emit("\tmovq\t%%rdx, 8(%%%s)", reg);
}
static void i128_push(void) {
    emit("\tpushq\t%%rdx");
    emit("\tpushq\t%%rax");
    g_sp_depth += 16;
}
static void i128_pop(const char* lo, const char* hi) {
    emit("\tpopq\t%%%s", lo);
    emit("\tpopq\t%%%s", hi);
    g_sp_depth -= 16;
}
// rax の整数値を 128bit へ (src の符号で拡張)
static void i128_extend_from(Type* src) {
    if (src && ty_is_signed(src)) emit("\tcqto");
    else emit("\txorl\t%%edx, %%edx");
}
// 比較: left(rax:rdx) と right(r11:rcx) を比べ、結果を %rax の 0/1 で返す
static void i128_compare(Op op, bool is_signed) {
    int l_true = new_label(), l_false = new_label(), l_end = new_label();
    if (op == OP_EQ || op == OP_NE) {
        emit("\tcmpq\t%%rcx, %%rdx");
        emit("\tjne\t.L%d", l_false);
        emit("\tcmpq\t%%r11, %%rax");
        emit("\tjne\t.L%d", l_false);
        if (op == OP_EQ) { emit("\tmovl\t$1, %%eax"); emit("\tjmp\t.L%d", l_end); }
        else { emit("\tmovl\t$1, %%eax"); emit("\tjmp\t.L%d", l_end); }
        emit(".L%d:", l_false);
        emit("\txorl\t%%eax, %%eax");
        emit(".L%d:", l_end);
        if (op == OP_NE) emit("\txorl\t$1, %%eax");
        return;
    }
    const char* hi_true = is_signed ? "jl" : "jb";
    const char* hi_false = is_signed ? "jg" : "ja";
    const char* lo_true = "jb";
    switch (op) {
    case OP_LT: hi_true = is_signed ? "jl" : "jb"; hi_false = is_signed ? "jg" : "ja"; lo_true = "jb"; break;
    case OP_LE: hi_true = is_signed ? "jl" : "jb"; hi_false = is_signed ? "jg" : "ja"; lo_true = "jbe"; break;
    case OP_GT: hi_true = is_signed ? "jg" : "ja"; hi_false = is_signed ? "jl" : "jb"; lo_true = "ja"; break;
    case OP_GE: hi_true = is_signed ? "jg" : "ja"; hi_false = is_signed ? "jl" : "jb"; lo_true = "jae"; break;
    default: break;
    }
    emit("\tcmpq\t%%rcx, %%rdx");        // 上位ワード
    emit("\t%s\t.L%d", hi_true, l_true);
    emit("\t%s\t.L%d", hi_false, l_false);
    emit("\tcmpq\t%%r11, %%rax");        // 上位が等しい → 下位(符号なし)
    emit("\t%s\t.L%d", lo_true, l_true);
    emit("\tjmp\t.L%d", l_false);
    emit(".L%d:", l_true);
    emit("\tmovl\t$1, %%eax");
    emit("\tjmp\t.L%d", l_end);
    emit(".L%d:", l_false);
    emit("\txorl\t%%eax, %%eax");
    emit(".L%d:", l_end);
}

// 128bit 式を評価して %rax(lo) / %rdx(hi) に置く
static void gen_expr_i128(Expr* e) {
    if (!e) { emit("\txorl\t%%eax, %%eax"); emit("\txorl\t%%edx, %%edx"); return; }
    switch (e->kind) {
    case NK_INT: case NK_CHAR: case NK_BOOL: case NK_NULL: {
        long long v = e->kind == NK_CHAR ? e->u.char_v : (e->kind == NK_INT ? e->u.int_v : (e->kind == NK_BOOL ? 1 : 0));
        emit("\tmovq\t$%lld, %%rax", v);
        i128_extend_from(e->kind == NK_CHAR ? e->ty : e->ty);
        i128_norm(e->ty);
        return;
    }
    case NK_FLOAT:   // 128bit 文脈の浮動小数リテラルは整数へ切り捨て
        gen_expr_int(e);
        i128_extend_from(e->ty);
        return;
    case NK_IDENT: case NK_FIELD: case NK_INDEX: case NK_COMPOUND: case NK_STR: case NK_WSTR: {
        if (!is_i128_ty(e->ty)) {   // 64bit 以下の型: 値を読んで 128bit へ拡張
            gen_expr_int(e);
            i128_extend_from(e->ty);
            return;
        }
        gen_addr(e);
        i128_load_mem("rax");
        return;
    }
    case NK_UNARY: {
        Op op = e->u.un.op;
        if (op == OP_DEREF) {
            gen_expr_int(e->u.un.e);          // rax = ポインタ
            if (!is_i128_ty(e->ty)) {         // 64bit 以下の pointee
                load_val_from_rax(e->ty);     // 値を %rdx へ (符号/ゼロ拡張済み)
                emit("\tmovq\t%%rdx, %%rax");
                i128_extend_from(e->ty);
                return;
            }
            i128_load_mem("rax");
            return;
        }
        if (op == OP_INC || op == OP_DEC || op == OP_POSTINC || op == OP_POSTDEC) {
            gen_expr_i128(e->u.un.e);          // 旧値
            i128_push();
            gen_addr(e->u.un.e);
            emit("\tmovq\t%%rax, %%r9");
            i128_pop("rax", "rdx");
            i128_push();
            if (op == OP_INC || op == OP_POSTINC) { emit("\taddq\t$1, %%rax"); emit("\tadcq\t$0, %%rdx"); }
            else { emit("\tsubq\t$1, %%rax"); emit("\tsbbq\t$0, %%rdx"); }
            i128_norm(e->u.un.e->ty);
            i128_store_mem("r9");
            i128_pop("rax", "rdx");
            if (op == OP_POSTINC || op == OP_POSTDEC) { }
            return;
        }
        if (op == OP_NEG) {
            gen_expr_i128(e->u.un.e);
            emit("\tnotq\t%%rax");
            emit("\tnotq\t%%rdx");
            emit("\taddq\t$1, %%rax");
            emit("\tadcq\t$0, %%rdx");
            i128_norm(e->ty);
            return;
        }
        if (op == OP_BIT_NOT) {
            gen_expr_i128(e->u.un.e);
            emit("\tnotq\t%%rax");
            emit("\tnotq\t%%rdx");
            i128_norm(e->ty);
            return;
        }
        if (op == OP_NOT) {
            gen_expr_i128(e->u.un.e);
            emit("\torq\t%%rdx, %%rax");
            emit("\ttestq\t%%rax, %%rax");
            emit("\tsete\t%%al");
            emit("\tmovzbq\t%%al, %%rax");
            emit("\txorl\t%%edx, %%edx");
            return;
        }
        gen_expr_i128(e->u.un.e);
        return;
    }
    case NK_BIN: {
        Op op = e->u.bin.op;
        Expr* l = e->u.bin.l;
        Expr* r = e->u.bin.r;
        if (op == OP_COMMA) { gen_expr(l); gen_expr_i128(r); return; }
        if (op == OP_ASSIGN) {
            gen_addr(l);
            sp_push_rax();
            gen_expr_i128(r);
            i128_norm(l->ty);
            sp_pop_reg("rcx");
            i128_store_mem("rcx");
            return;
        }
        if (op >= OP_ADD_ASSIGN && op <= OP_OR_ASSIGN) {
            Op plain = op - OP_ADD_ASSIGN + OP_ADD;
            gen_addr(l);
            sp_push_rax();
            gen_expr_i128(r);
            emit("\tmovq\t%%rax, %%r11");
            emit("\tmovq\t%%rdx, %%rcx");
            sp_pop_reg("r9");
            i128_load_mem("r9");
            // rax:rdx = メモリ値, r11:rcx = 右辺
            switch (plain) {
            case OP_ADD: emit("\taddq\t%%r11, %%rax"); emit("\tadcq\t%%rcx, %%rdx"); break;
            case OP_SUB: emit("\tsubq\t%%r11, %%rax"); emit("\tsbbq\t%%rcx, %%rdx"); break;
            case OP_BIT_AND: emit("\tandq\t%%r11, %%rax"); emit("\tandq\t%%rcx, %%rdx"); break;
            case OP_BIT_OR: emit("\torq\t%%r11, %%rax"); emit("\torq\t%%rcx, %%rdx"); break;
            case OP_BIT_XOR: emit("\txorq\t%%r11, %%rax"); emit("\txorq\t%%rcx, %%rdx"); break;
            case OP_MUL: case OP_DIV: case OP_MOD:
                emit("\tmovq\t%%rax, %%rdi"); emit("\tmovq\t%%rdx, %%rsi");
                emit("\tmovq\t%%r11, %%rdx"); emit("\tmovq\t%%rcx, %%rcx");
                emit("\tmovq\t%%r9, %%rax");
                sp_push_rax();                       // 呼び出しで r9 が壊れるため退避
                if (plain == OP_MUL) emit("\tcall\t__multi3");
                else if (plain == OP_DIV)
                    emit((l->ty && ty_is_signed(l->ty)) ? "\tcall\t__divti3" : "\tcall\t__udivti3");
                else
                    emit((l->ty && ty_is_signed(l->ty)) ? "\tcall\t__modti3" : "\tcall\t__umodti3");
                sp_pop_reg("r9");
                break;
            case OP_SHL: case OP_SHR:
                // シフト用のランタイム呼び出しをまたいでアドレスを保持する。
                emit("\tmovq\t%%rax, %%rdi");
                emit("\tmovq\t%%rdx, %%rsi");
                emit("\tmovq\t%%r9, %%rax");
                sp_push_rax();
                emit("\tmovq\t%%r11, %%rdx");
                if (plain == OP_SHL) emit("\tcall\t__ashlti3");
                else emit((ty_is_signed(l->ty) ? "\tcall\t__ashrti3" : "\tcall\t__lshrti3"));
                sp_pop_reg("r9");
                break;
            default:
                break;
            }
            i128_norm(l->ty);
            i128_store_mem("r9");
            return;
        }
        if (op == OP_LOG_AND || op == OP_LOG_OR) {
            int l_false = new_label(), l_end = new_label();
            gen_truth(l);
            emit("\ttestq\t%%rax, %%rax");
            if (op == OP_LOG_AND) emit("\tje\t.L%d", l_false); else emit("\tjne\t.L%d", l_end);
            gen_truth(r);
            emit("\ttestq\t%%rax, %%rax");
            emit(op == OP_LOG_AND ? "\tje\t.L%d" : "\tjne\t.L%d", l_false);
            if (op == OP_LOG_AND) { emit("\tmovl\t$1, %%eax"); emit("\tjmp\t.L%d", l_end); }
            emit(".L%d:", l_false);
            emit("\txorl\t%%eax, %%eax");
            emit(".L%d:", l_end);
            emit("\txorl\t%%edx, %%edx");
            return;
        }
        if (op == OP_EQ || op == OP_NE || op == OP_LT || op == OP_LE || op == OP_GT || op == OP_GE) {
            bool sgn = (e->u.bin.arithmetic_ty ? ty_is_signed(e->u.bin.arithmetic_ty) : ty_is_signed(l->ty));
            if (is_flt_ty(l->ty) || is_flt_ty(r->ty) || is_cplx_ty(l->ty) || is_cplx_ty(r->ty)) {
                gen_expr_flt(e);   // 浮動小数比較は既存経路へ
                return;
            }
            gen_expr_i128(l);
            i128_push();
            gen_expr_i128(r);
            emit("\tmovq\t%%rax, %%r11");
            emit("\tmovq\t%%rdx, %%rcx");
            i128_pop("rax", "rdx");
            i128_compare(op, sgn);
            emit("\txorl\t%%edx, %%edx");
            return;
        }
        if (op == OP_SHL || op == OP_SHR) {
            gen_expr_i128(l);
            i128_push();
            gen_expr_int(r);
            emit("\tmovq\t%%rax, %%r11");
            i128_pop("rax", "rdx");
            emit("\tmovq\t%%rax, %%rdi");
            emit("\tmovq\t%%rdx, %%rsi");
            emit("\tmovq\t%%r11, %%rdx");
            if (op == OP_SHL) emit("\tcall\t__ashlti3");
            else if (e->u.bin.arithmetic_ty && ty_is_signed(e->u.bin.arithmetic_ty)) emit("\tcall\t__ashrti3");
            else if (ty_is_signed(l->ty)) emit("\tcall\t__ashrti3");
            else emit("\tcall\t__lshrti3");
            i128_norm(e->ty);
            return;
        }
        gen_expr_i128(l);
        i128_push();
        gen_expr_i128(r);
        emit("\tmovq\t%%rax, %%r11");
        emit("\tmovq\t%%rdx, %%rcx");
        i128_pop("rax", "rdx");
        switch (op) {
        case OP_ADD: emit("\taddq\t%%r11, %%rax"); emit("\tadcq\t%%rcx, %%rdx"); break;
        case OP_SUB: emit("\tsubq\t%%r11, %%rax"); emit("\tsbbq\t%%rcx, %%rdx"); break;
        case OP_BIT_AND: emit("\tandq\t%%r11, %%rax"); emit("\tandq\t%%rcx, %%rdx"); break;
        case OP_BIT_OR: emit("\torq\t%%r11, %%rax"); emit("\torq\t%%rcx, %%rdx"); break;
        case OP_BIT_XOR: emit("\txorq\t%%r11, %%rax"); emit("\txorq\t%%rcx, %%rdx"); break;
        case OP_MUL:
            emit("\tmovq\t%%rax, %%rdi"); emit("\tmovq\t%%rdx, %%rsi");
            emit("\tmovq\t%%r11, %%rdx"); emit("\tmovq\t%%rcx, %%rcx");
            emit("\tcall\t__multi3");
            break;
        case OP_DIV:
            emit("\tmovq\t%%rax, %%rdi"); emit("\tmovq\t%%rdx, %%rsi");
            emit("\tmovq\t%%r11, %%rdx"); emit("\tmovq\t%%rcx, %%rcx");
            emit((e->u.bin.arithmetic_ty ? ty_is_signed(e->u.bin.arithmetic_ty) : ty_is_signed(l->ty)) ? "\tcall\t__divti3" : "\tcall\t__udivti3");
            break;
        case OP_MOD:
            emit("\tmovq\t%%rax, %%rdi"); emit("\tmovq\t%%rdx, %%rsi");
            emit("\tmovq\t%%r11, %%rdx"); emit("\tmovq\t%%rcx, %%rcx");
            emit((e->u.bin.arithmetic_ty ? ty_is_signed(e->u.bin.arithmetic_ty) : ty_is_signed(l->ty)) ? "\tcall\t__modti3" : "\tcall\t__umodti3");
            break;
        default:
            break;
        }
        i128_norm(e->ty);
        return;
    }
    case NK_TERNARY: {
        int l_else = new_label(), l_end = new_label();
        gen_truth(e->u.ternary.cond);
        emit("\ttestq\t%%rax, %%rax");
        emit("\tje\t.L%d", l_else);
        gen_expr_i128(e->u.ternary.then_);
        emit("\tjmp\t.L%d", l_end);
        emit(".L%d:", l_else);
        gen_expr_i128(e->u.ternary.else_);
        emit(".L%d:", l_end);
        return;
    }
    case NK_CAST: {
        Expr* op = e->u.sizeof_e.e;
        Type* dst = e->cast_ty ? e->cast_ty : e->ty;
        Type* src = op->ty;
        if (is_i128_ty(src)) {
            if (dst && is_flt_ty(dst)) {
                gen_expr_i128(op);
                emit("\tmovq\t%%rax, %%rdi"); emit("\tmovq\t%%rdx, %%rsi");
                if (dst->kind == T_LONGDOUBLE) emit(ty_is_signed(src) ? "\tcall\t__floattixf" : "\tcall\t__floatuntixf");
                else emit(ty_is_signed(src) ? "\tcall\t__floattidf" : "\tcall\t__floatuntidf");
                if (dst->kind == T_FLOAT) emit("\tcvtsd2ss\t%%xmm0, %%xmm0");
                return;
            }
            gen_expr_i128(op);
            // 128bit 同士のキャストは符号属性の付け替えだけ
            i128_norm(dst);
            return;
        }
        if (src && is_flt_ty(src)) {
            if (src->kind == T_LONGDOUBLE) {
                gen_expr_ld(op);
                emit("\tsubq\t$16, %%rsp");
                emit("\tfstpt\t(%%rsp)");
                emit("\tmovq\t(%%rsp), %%rdi");
                emit("\tmovq\t8(%%rsp), %%rsi");
                emit("\taddq\t$16, %%rsp");
                emit(ty_is_signed(dst) ? "\tcall\t__fixxfti" : "\tcall\t__fixunsxfti");
            } else {
                gen_expr_flt(op);
                if (src->kind == T_FLOAT) emit("\tcvtss2sd\t%%xmm0, %%xmm0");
                emit(ty_is_signed(dst) ? "\tcall\t__fixdfti" : "\tcall\t__fixunsdfti");
            }
            i128_norm(dst);
            return;
        }
        gen_expr_int(op);
        i128_extend_from(src);
        i128_norm(dst);
        return;
    }
    case NK_CALL: {
        gen_call(e);   // 128bit 戻り値は %rax:%rdx のまま返る
        return;
    }
    case NK_VA_ARG: {
        // 128bit の可変引数: GP 2 スロット(または overflow 領域 16B)
        gen_expr_int(e->u.va.ap);   // rax = va_list
        int l_ov = new_label(), l_done = new_label();
        emit("\tmovl\t(%%rax), %%ecx");
        emit("\tcmpl\t$40, %%ecx");        // 48 - 16
        emit("\tjae\t.L%d", l_ov);
        emit("\tmovq\t16(%%rax), %%rdx");   // reg_save_area
        emit("\taddq\t%%rcx, %%rdx");
        emit("\taddl\t$16, (%%rax)");
        emit("\tjmp\t.L%d", l_done);
        emit(".L%d:", l_ov);
        emit("\tmovq\t8(%%rax), %%rdx");     // overflow_arg_area
        emit("\taddq\t$15, %%rdx");
        emit("\tandq\t$-16, %%rdx");
        emit("\tleaq\t16(%%rdx), %%rcx");
        emit("\tmovq\t%%rcx, 8(%%rax)");
        emit(".L%d:", l_done);
        i128_load_mem("rdx");
        return;
    }
    case NK_SIZEOF: case NK_GENERIC:
    default:
        gen_expr_int(e);
        if (!is_i128_ty(e->ty)) i128_extend_from(e->ty);
        return;
    }
}

static void gen_expr(Expr* e) {
    if (e && e->ty && cplx_ld_elem(e->ty)) {
        gen_expr_cld(e);
        emit("\taddq\t$32, %%rsp");
        g_sp_depth -= 32;
    }
    else if (e && e->ty && is_cplx_ty(e->ty)) gen_expr_cplx(e);
    else if (e && e->ty && e->ty->kind == T_LONGDOUBLE) {
        gen_expr_ld(e);
        emit("\tfstp\t%%st(0)");   // 文脈では値を使わない: x87 を空に戻す
    }
    else if (e && e->ty && is_i128_ty(e->ty)) gen_expr_i128(e);
    else if (e && e->ty && is_flt_ty(e->ty)) gen_expr_flt(e);
    else gen_expr_int(e);
}

static int g_break_label, g_continue_label;
static int g_cur_epilogue;

static void gen_store_from_rax(Type* t) {  // 助役(未使用でも可)
    store_val_to_rax_addr(t, "rdx");
}
static void gen_store_from_rax_unused(Type* t) { (void)t; }

static void gen_switch_chain(Expr** cases, Stmt** bodies, int n, int end_label);


static int struct_field_count(Type* t) {
    if (!t || (t->kind != T_STRUCT && t->kind != T_UNION)) return 0;
    int idx = struct_id_of(t);
    if (idx < 0 || idx >= g_program.n_type_defs) return 0;
    return g_program.type_defs[idx].n_fields;
}

static void gen_zero_slot(int off, int size) {
    for (int i = 0; i + 8 <= size; i += 8) emit("\tmovq\t$0, %d(%%rbp)", off + i);
    int rem = size % 8;
    if (rem >= 4) { emit("\tmovl\t$0, %d(%%rbp)", off + size - rem); rem -= 4; }
    if (rem >= 2) { emit("\tmovw\t$0, %d(%%rbp)", off + size - rem); rem -= 2; }
    if (rem >= 1) { emit("\tmovb\t$0, %d(%%rbp)", off + size - 1); }
}

static void gen_local_init_str(Type* t, int off, Expr* literal) {
    if (!t || t->kind != T_ARRAY) return;
    const char* str = literal->u.str.bytes;
    int n = literal->u.str.length + 1;
    if (t->array_count > 0 && t->array_count < n) n = t->array_count;
    for (int i = 0; i < n; i++) emit("\tmovb\t$%d, %d(%%rbp)", (unsigned char)str[i], off + i);
}

static void gen_local_init_wstr(Type* t, int off, Expr* literal) {
    int width = ty_size(t->elem);
    gen_zero_slot(off, t->array_count * width);
    for (int i = 0; i <= literal->u.wstr.n && i < t->array_count; i++) {
        emit(width == 2 ? "\tmovw\t$%u, %d(%%rbp)" : "\tmovl\t$%u, %d(%%rbp)",
             literal->u.wstr.cps[i], off + i * width);
    }
}

static int td_field_index(TypeDef* td, const char* name) {
    for (int i = 0; i < td->n_fields; i++)
        if (td->fields[i].name && strcmp(td->fields[i].name, name) == 0) return i;
    return -1;
}

// 指定子 .name が匿名 struct/union メンバ内部にあるか(再帰)。見つかれば最上位フィールド番号
static int anon_member_containing(TypeDef* td, const char* name) {
    extern Program g_program;
    for (int a = 0; a < td->n_fields; a++) {
        if (!td->fields[a].name || td->fields[a].name[0] != '\0') continue;
        Type* sub = td->fields[a].ty;
        if (!sub || (sub->kind != T_STRUCT && sub->kind != T_UNION)) continue;
        if (sub->struct_id < 0 || sub->struct_id >= g_program.n_type_defs) continue;
        TypeDef* s2 = &g_program.type_defs[sub->struct_id];
        if (td_field_index(s2, name) >= 0) return a;
        if (anon_member_containing(s2, name) >= 0) return a;
    }
    return -1;
}

static void init_object(Type* t, int off, InitCur* c, bool is_top);

static void init_scalar(Type* t, int off, Expr* v) {
    if (!v) return;
    if (v->kind == NK_INIT_LIST) {   // スカラーへのブレース
        InitCur sub = { v->u.init.items, v->u.init.n, 0 };
        if (sub.n > 0) init_scalar(t, off, sub.items[0].value);
        return;
    }
    if (t && is_i128_ty(t)) {   // 128bit: 16 バイト格納
        gen_expr_i128(v);
        i128_norm(t);
        emit("\tmovq\t%%rax, %d(%%rbp)", off);
        emit("\tmovq\t%%rdx, %d(%%rbp)", off + 8);
        return;
    }
    if (t && cplx_ld_elem(t)) {
        gen_expr_cld(v);
        emit("\tleaq\t%d(%%rbp), %%rdx", off);
        cld_copy("rdx", 0, "rax", 0);
        emit("\taddq\t$32, %%rsp");
        g_sp_depth -= 32;
        return;
    }
    if (t && is_cplx_ty(t)) {
        gen_expr_cplx(v);
        emit("\tleaq\t%d(%%rbp), %%rax", off);
        store_cplx_pair(t, "rax", 0);
        return;
    }
    if (t && is_flt_ty(t)) {
        if (t->kind == T_LONGDOUBLE) {
            gen_expr_ld(v);
            emit("\tfstpt\t%d(%%rbp)", off);
            return;
        }
        gen_real_operand(v, t->kind == T_FLOAT);
        emit("\tleaq\t%d(%%rbp), %%rax", off);
        store_val_to_rax_addr(t, "rdx");
        return;
    }
    if (v->kind == NK_STR && t && t->kind == T_ARRAY) { gen_local_init_str(t, off, v); return; }
    gen_integer_conversion(v, t);
    emit("\tmovq\t%%rax, %%rdx");
    emit("\tleaq\t%d(%%rbp), %%rax", off);
    store_val_to_rax_addr(t, "rdx");
}

// ブレース省略(elision)対応の再帰初期化
static void init_object(Type* t, int off, InitCur* c, bool is_top);

// 指定子付き項目の値をそのまま部分オブジェクトの初期化に使う。
// ブレースなら新しいカーソル(is_top=true)で、そうじゃなければスカラーとして。
static void init_from_value(Type* t, int off, Expr* v) {
    if (!v) return;
    if (v->kind == NK_INIT_LIST) {
        InitCur sub = { v->u.init.items, v->u.init.n, 0 };
        init_object(t, off, &sub, true);
    } else {
        init_scalar(t, off, v);
    }
}

static void init_object(Type* t, int off, InitCur* c, bool is_top) {
    if (!t) return;
    if (!is_top && c->pos < c->n) {
        InitItem* it = &c->items[c->pos];
        if (it->value && it->value->kind == NK_INIT_LIST && !it->member && it->index < 0) {
            InitCur sub = { it->value->u.init.items, it->value->u.init.n, 0 };
            c->pos++;
            init_object(t, off, &sub, true);
            return;
        }
    }
    if (t->kind == T_ARRAY) {
        int esz = ty_size(t->elem);
        if (esz <= 0) esz = 1;
        int cnt = t->array_count > 0 ? t->array_count : (1 << 20);
        int i = 0;
        while (c->pos < c->n) {
            InitItem* it = &c->items[c->pos];
            if (it->member) break;
            if (it->value && it->value->kind == NK_STR && esz == 1) {
                gen_local_init_str(t, off, it->value);
                c->pos++;
                return;
            }
            if (it->value && it->value->kind == NK_WSTR &&
                esz == ty_size(it->value->ty->elem)) {
                gen_local_init_wstr(t, off, it->value);
                c->pos++;
                return;
            }
            int idx = it->index >= 0 ? (int)it->index : i;
            if (idx < 0 || idx >= cnt) break;
            if (it->index >= 0) {
                // [n] をここで消費し、値を要素へ渡す。
                c->pos++;
                init_from_value(t->elem, off + idx * esz, it->value);
            } else {
                init_object(t->elem, off + idx * esz, c, false);
            }
            i = idx + 1;
        }
        return;
    }
    if (t->kind == T_STRUCT || t->kind == T_UNION) {
        int tidx = struct_id_of(t);
        if (tidx < 0 || tidx >= g_program.n_type_defs) return;
        TypeDef* td = &g_program.type_defs[tidx];
        int nf = (t->kind == T_UNION) ? (td->n_fields > 0 ? 1 : 0) : td->n_fields;
        int i = 0;
        while (c->pos < c->n) {
            InitItem* it = &c->items[c->pos];
            if (it->index >= 0) break;
            int fi;
            if (it->member) {
                fi = td_field_index(td, it->member);
                if (fi < 0) {
                    int a = anon_member_containing(td, it->member);
                    if (a >= 0) {
                        init_object(td->fields[a].ty, off + td->fields[a].offset, c, false);
                        i = a + 1;
                        continue;
                    }
                    if (is_top) { c->pos++; continue; }   // 不明な指定子は読み飛ばし
                    break;   // 上位レベルへ委ねる(現在の部分オブジェクトはここで終了)
                }
            } else {
                // 名前なしビットフィールド / :0 は位置初期化の対象外
                while (i < nf && td->fields[i].name && td->fields[i].name[0] == '\0' &&
                       (td->fields[i].bit_width > 0 || td->fields[i].size == 0) &&
                       !(td->fields[i].ty && (td->fields[i].ty->kind == T_STRUCT || td->fields[i].ty->kind == T_UNION)))
                    i++;
                if (i >= nf) break;
                fi = i;
            }
            if (td->fields[fi].bit_width > 0) {
                if (c->pos < c->n && c->items[c->pos].value) {
                    emit("\tleaq\t%d(%%rbp), %%rax", off + td->fields[fi].offset);
                    sp_push_rax();
                    gen_expr_int(c->items[c->pos].value);
                    emit("\tmovq\t%%rax, %%rdx");
                    sp_pop_reg("rax");
                    emit_bit_store_rdx(td->fields[fi].size, td->fields[fi].bit_offset, td->fields[fi].bit_width);
                    c->pos++;
                }
                i = fi + 1;
                continue;
            }
            if (it->member) {
                // .name をここで消費し、値をメンバへ渡す。
                Expr* v = it->value;
                c->pos++;
                init_from_value(td->fields[fi].ty, off + td->fields[fi].offset, v);
                i = fi + 1;
                continue;
            }
            init_object(td->fields[fi].ty, off + td->fields[fi].offset, c, false);
            i = fi + 1;
        }
        return;
    }
    if (c->pos >= c->n) return;
    InitItem* it = &c->items[c->pos];
    init_scalar(t, off, it->value);
    c->pos++;
}

static void gen_local_init(Type* t, int off, Expr* init) {
    if (!init) return;
    if (init->kind != NK_INIT_LIST) {
        init_scalar(t, off, init);
        return;
    }
    if (!t) return;
    InitCur c = { init->u.init.items, init->u.init.n, 0 };
    init_object(t, off, &c, true);
}

// src(%%rax) から dst_off(%%rbp) へ sz バイトコピー
static void gen_copy_from_rax(int dst_off, int sz) {
    for (int k = 0; k + 8 <= sz; k += 8) {
        emit("\tmovq\t%d(%%rax), %%rdx", k);
        emit("\tmovq\t%%rdx, %d(%%rbp)", dst_off + k);
    }
    for (int k = (sz / 8) * 8; k < sz; k++) {
        emit("\tmovzbl\t%d(%%rax), %%edx", k);
        emit("\tmovb\t%%dl, %d(%%rbp)", dst_off + k);
    }
}

static Stmt* g_active_vla;
static Stmt* g_break_vla;
static Stmt* g_continue_vla;

static void restore_vla_stack(Stmt* surviving) {
    Stmt* oldest = NULL;
    for (Stmt* active = g_active_vla; active != surviving; active = active->previous_vla)
        if (active->u.decl.vla_stack_slot) oldest = active;
    if (oldest) {
        VarInfo* stack = sema_var_at(oldest->u.decl.vla_stack_slot - 1);
        emit("\tmovq\t%d(%%rbp), %%rsp", stack->offset);
    }
}

static void gen_stmt(Stmt* s) {
    if (!s) return;
    switch (s->kind) {
    case SK_STATIC_ASSERT: return;
    case SK_EXPR_STMT: gen_expr(s->u.expr.expr); return;
    case SK_TYPEDEF:
    case SK_DECL: {
        if (s->u.decl.variably_modified) {
            g_active_vla = s;
            gen_array_bounds(s->u.decl.ty, s);
        }
        if (s->kind == SK_TYPEDEF || s->u.decl.is_static || s->u.decl.is_extern || s->u.decl.fn) return;
        if (s->u.decl.vla_stack_slot) {
            VarInfo* vv = s->u.decl.var_slot > 0 ? sema_var_at(s->u.decl.var_slot - 1) : NULL;
            VarInfo* stack = sema_var_at(s->u.decl.vla_stack_slot - 1);
            emit("\tmovq\t%%rsp, %d(%%rbp)", stack->offset);
            gen_array_size(s->u.decl.ty, "rax");
            if (s->u.decl.init) emit("\tmovq\t%%rax, %%rcx");
            emit("\taddq\t$15, %%rax");
            emit("\tandq\t$-16, %%rax");
            emit("\tsubq\t%%rax, %%rsp");
            int alignment = field_align_public(s->u.decl.ty);
            if (s->u.decl.alignment > alignment) alignment = s->u.decl.alignment;
            if (alignment > 16) emit("\tandq\t$-%d, %%rsp", alignment);
            if (vv) emit("\tmovq\t%%rsp, %d(%%rbp)", vv->offset);
            if (s->u.decl.init) {
                emit("\tmovq\t%%rsp, %%rdi");
                emit("\txorl\t%%eax, %%eax");
                emit("\trep stosb");
            }
            return;
        }
        VarInfo* v = s->u.decl.var_slot > 0 ? sema_var_at(s->u.decl.var_slot - 1) : sema_find_local(s->u.decl.name);
        if (!v) { emit("\t# duplicate local %s", s->u.decl.name); return; }
        if (s->u.decl.init && s->u.decl.ty &&
            (s->u.decl.ty->kind == T_STRUCT || s->u.decl.ty->kind == T_UNION) &&
            s->u.decl.init->kind != NK_INIT_LIST) {
            // 集成体の値源: 減衰したアドレスが %rax へ(呼び出し結果は sret バッファ)
            gen_expr(s->u.decl.init);
            gen_copy_from_rax(v->offset, ty_size(s->u.decl.ty));
            return;
        }
        if (s->u.decl.init && s->u.decl.init->kind == NK_STR && s->u.decl.ty && s->u.decl.ty->kind == T_ARRAY) {
            gen_zero_slot(v->offset, v->size);
            gen_local_init_str(s->u.decl.ty, v->offset, s->u.decl.init);
            return;
        }
        if (s->u.decl.init && s->u.decl.init->kind == NK_WSTR && s->u.decl.ty && s->u.decl.ty->kind == T_ARRAY) {
            gen_local_init_wstr(s->u.decl.ty, v->offset, s->u.decl.init);
            return;
        }
        if (s->u.decl.init && s->u.decl.init->kind == NK_INIT_LIST) {
            gen_zero_slot(v->offset, v->size);
            gen_local_init(s->u.decl.ty, v->offset, s->u.decl.init);
            return;
        }
        if (s->u.decl.init) {
            Type* it = s->u.decl.init->ty;
            if (it && cplx_ld_elem(it)) {
                gen_expr_cld(s->u.decl.init);
                emit("\tleaq\t%d(%%rbp), %%rdx", v->offset);
                cld_copy("rdx", 0, "rax", 0);
                emit("\taddq\t$32, %%rsp");
                g_sp_depth -= 32;
            } else if (it && is_cplx_ty(it)) {   // 複素数変数: 宣言型に合わせて re/im を格納
                gen_expr_cplx(s->u.decl.init);
                emit("\tleaq\t%d(%%rbp), %%rax", v->offset);
                store_cplx_pair(s->u.decl.ty, "rax", 0);
            } else if (s->u.decl.ty->kind == T_LONGDOUBLE) {
                gen_expr_ld(s->u.decl.init);
                emit("\tfstpt\t%d(%%rbp)", v->offset);
            } else if (is_flt_ty(s->u.decl.ty)) {
                gen_real_operand(s->u.decl.init, s->u.decl.ty->kind == T_FLOAT);
                emit("\tleaq\t%d(%%rbp), %%rax", v->offset);
                store_val_to_rax_addr(s->u.decl.ty, "rdx");
            } else if (is_i128_ty(s->u.decl.ty)) {
                gen_expr_i128(s->u.decl.init);
                i128_norm(s->u.decl.ty);
                emit("\tmovq\t%%rax, %d(%%rbp)", v->offset);
                emit("\tmovq\t%%rdx, %d(%%rbp)", v->offset + 8);
            } else {
                gen_integer_conversion(s->u.decl.init, s->u.decl.ty);
                switch (v->size) {
                case 1: emit("\tmovb\t%%al, %d(%%rbp)", v->offset); break;
                case 2: emit("\tmovw\t%%ax, %d(%%rbp)", v->offset); break;
                case 4: emit("\tmovl\t%%eax, %d(%%rbp)", v->offset); break;
                default: emit("\tmovq\t%%rax, %d(%%rbp)", v->offset); break;
                }
            }
        }
        return;
    }
    case SK_BLOCK: {
        Stmt* entry = g_active_vla;
        for (int i = 0; i < s->u.block.n; i++) gen_stmt(s->u.block.stmts[i]);
        if (!s->decl_group) {
            restore_vla_stack(entry);
            g_active_vla = entry;
        }
        return;
    }
    case SK_IF: {
        int l_else = new_label(), l_end = new_label();
        gen_truth(s->u.if_.cond);
        emit("\ttestq\t%%rax, %%rax");
        emit("\tje\t.L%d", s->u.if_.else_ ? l_else : l_end);
        gen_stmt(s->u.if_.then);
        if (s->u.if_.else_) {
            emit("\tjmp\t.L%d", l_end);
            emit(".L%d:", l_else);
            gen_stmt(s->u.if_.else_);
        }
        emit(".L%d:", l_end);
        return;
    }
    case SK_WHILE: {
        int l_top = new_label(), l_end = new_label();
        Stmt* save_break_vla = g_break_vla;
        Stmt* save_continue_vla = g_continue_vla;
        Stmt* entry = g_active_vla;
        int save_brk = g_break_label, save_cont = g_continue_label;
        g_break_label = l_end; g_continue_label = l_top;
        g_break_vla = g_continue_vla = entry;
        emit(".L%d:", l_top);
        gen_truth(s->u.while_.cond);
        emit("\ttestq\t%%rax, %%rax");
        emit("\tje\t.L%d", l_end);
        gen_stmt(s->u.while_.body);
        emit("\tjmp\t.L%d", l_top);
        emit(".L%d:", l_end);
        g_break_label = save_brk; g_continue_label = save_cont;
        g_break_vla = save_break_vla;
        g_continue_vla = save_continue_vla;
        return;
    }
    case SK_DO: {
        int l_top = new_label(), l_cond = new_label(), l_end = new_label();
        Stmt* save_break_vla = g_break_vla;
        Stmt* save_continue_vla = g_continue_vla;
        Stmt* entry = g_active_vla;
        int save_brk = g_break_label, save_cont = g_continue_label;
        g_break_label = l_end; g_continue_label = l_cond;
        g_break_vla = g_continue_vla = entry;
        emit(".L%d:", l_top);
        gen_stmt(s->u.do_.body);
        emit(".L%d:", l_cond);
        gen_truth(s->u.do_.cond);
        emit("\ttestq\t%%rax, %%rax");
        emit("\tjne\t.L%d", l_top);
        emit(".L%d:", l_end);
        g_break_label = save_brk; g_continue_label = save_cont;
        g_break_vla = save_break_vla;
        g_continue_vla = save_continue_vla;
        return;
    }
    case SK_FOR: {
        int l_top = new_label(), l_end = new_label(), l_cont = new_label();
        Stmt* save_break_vla = g_break_vla;
        Stmt* save_continue_vla = g_continue_vla;
        Stmt* entry = g_active_vla;
        int save_brk = g_break_label, save_cont = g_continue_label;
        g_break_label = l_end; g_continue_label = l_cont;
        if (s->u.for_.init_stmt) gen_stmt(s->u.for_.init_stmt);
        g_break_vla = g_continue_vla = g_active_vla;
        emit(".L%d:", l_top);
        if (s->u.for_.cond) {
            gen_truth(s->u.for_.cond);
            emit("\ttestq\t%%rax, %%rax");
            emit("\tje\t.L%d", l_end);
        }
        gen_stmt(s->u.for_.body);
        emit(".L%d:", l_cont);
        if (s->u.for_.post) gen_expr(s->u.for_.post);
        emit("\tjmp\t.L%d", l_top);
        emit(".L%d:", l_end);
        restore_vla_stack(entry);
        g_active_vla = entry;
        g_break_label = save_brk; g_continue_label = save_cont;
        g_break_vla = save_break_vla;
        g_continue_vla = save_continue_vla;
        return;
    }
    case SK_CASE: {
        // 入れ子の case/default は出現位置にラベルを置く。
        if (s->u.case_.nested) emit(".Lcase%d:", s->u.case_.label);
        for (int i = 0; i < s->u.case_.n_body; i++) gen_stmt(s->u.case_.body[i]);
        return;
    }
    case SK_SWITCH: {
        // 単純な比較チェーン: 各 case へのジャンプを先に並べ、本体を出現順に並べる(fallthrough 対応)
        int l_end = new_label();
        gen_expr_int(s->u.switch_.cond);
        convert_integer_rax(integer_promote(s->u.switch_.cond->ty));
        int* lcases = xcalloc(s->u.switch_.n_body, sizeof(int));
        for (int i = 0; i < s->u.switch_.n_body; i++) lcases[i] = new_label();
        int l_default = l_end;
        int l_default_case = -1;          // 入れ子の default ラベル(末尾にラベルを出す)
        for (int i = 0; i < s->u.switch_.n_body; i++) {
            Stmt* c = s->u.switch_.body[i];
            if (c->kind != SK_CASE) continue;
            bool placeholder = c->u.case_.nested && c->u.case_.n_body == 0;
            if (c->u.case_.is_default) {
                if (placeholder) l_default_case = c->u.case_.label;
                else l_default = lcases[i];
            } else {
                emit("\tmovabsq\t$%ld, %%rdx", (long)c->u.case_.value);
                emit("\tcmpq\t%%rdx, %%rax");
                emit(placeholder ? "\tje\t.Lcase%d" : "\tje\t.L%d",
                     placeholder ? c->u.case_.label : lcases[i]);
            }
        }
        if (l_default_case >= 0) emit("\tjmp\t.Lcase%d", l_default_case);
        else emit("\tjmp\t.L%d", l_default);
        Stmt* save_break_vla = g_break_vla;
        Stmt* entry = g_active_vla;
        g_break_vla = entry;
        int save_brk = g_break_label;
        g_break_label = l_end;
        for (int i = 0; i < s->u.switch_.n_body; i++) {
            Stmt* c = s->u.switch_.body[i];
            if (c->kind != SK_CASE) {
                gen_stmt(c);
                continue;
            }
            if (c->u.case_.nested && c->u.case_.n_body == 0) continue;   // 入れ子ラベルは本体側で打つ
            emit(".L%d:", lcases[i]);
            for (int j = 0; j < c->u.case_.n_body; j++) gen_stmt(c->u.case_.body[j]);
        }
        restore_vla_stack(entry);
        g_active_vla = entry;
        g_break_vla = save_break_vla;
        g_break_label = save_brk;
        free(lcases);
        emit(".L%d:", l_end);
        return;
    }
    case SK_RETURN:
        if (s->u.return_.expr) {
            Type* rt = s->u.return_.expr->ty;
            if (is_i128_ty(g_return_ty)) {   // 128bit は %rax:%rdx で返す
                gen_expr_i128(s->u.return_.expr);
                emit("\tjmp\t.Lepi_%d", g_cur_epilogue);
                return;
            }
            if (is_integer_type(g_return_ty))
                gen_integer_conversion(s->u.return_.expr, g_return_ty);
            else if (g_return_ty->kind == T_LONGDOUBLE) {
                gen_expr_ld(s->u.return_.expr);   // そのまま %st(0) で返す
            }
            else if (is_flt_ty(g_return_ty)) {
                bool single = g_return_ty->kind == T_FLOAT;
                gen_real_operand(s->u.return_.expr, single);
                if (single) emit("\tcvtsd2ss\t%%xmm0, %%xmm0");
            } else if (cplx_ld_elem(g_return_ty)) {
                gen_expr_cld(s->u.return_.expr);
                emit("\tmovq\t%d(%%rbp), %%rdx", g_sret_save_off);
                cld_copy("rdx", 0, "rax", 0);
                emit("\taddq\t$32, %%rsp");
                g_sp_depth -= 32;
                emit("\tmovq\t%d(%%rbp), %%rax", g_sret_save_off);
                emit("\tjmp\t.Lepi_%d", g_cur_epilogue);
                return;
            } else
                gen_expr(s->u.return_.expr);
            if (g_sret_save_off && rt && is_cplx_ty(rt) && !cplx_ld_elem(rt)) {
                // 複素数戻り値: sret 領域へ格納し %rax = sret
                if (cplx_ld_elem(rt)) {
                    emit("\tmovq\t%d(%%rbp), %%rdx", g_sret_save_off);
                    for (int k = 0; k < 32; k += 8) {
                        emit("\tmovq\t%d(%%rax), %%rcx", k);
                        emit("\tmovq\t%%rcx, %d(%%rdx)", k);
                    }
                    emit("\tmovq\t%%rdx, %%rax");
                } else {
                    emit("\tmovq\t%d(%%rbp), %%rax", g_sret_save_off);
                    store_cplx_pair(rt, "rax", 0);
                }
                emit("\tjmp\t.Lepi_%d", g_cur_epilogue);
                return;
            }
            if (rt && (rt->kind == T_STRUCT || rt->kind == T_UNION) && struct_ret_in_regs(rt)) {
                // 小さな整数クラス集成体: %rax(:%rdx) で返す
                int rsz = ty_size(rt);
                emit("\tmovq\t(%%rax), %%r10");
                if (rsz > 8) emit("\tmovq\t8(%%rax), %%rdx");
                emit("\tmovq\t%%r10, %%rax");
                emit("\tjmp\t.Lepi_%d", g_cur_epilogue);
                return;
            }
            if (g_sret_save_off && rt && (rt->kind == T_STRUCT || rt->kind == T_UNION)) {
                // 集成体戻り値: sret 領域へバイトコピーし %rax = sret ポインタ
                int sz = ty_size(rt);
                int l_loop = new_label(), l_done = new_label();
                emit("\tmovq\t%%rax, %%rsi");
                emit("\tmovq\t%d(%%rbp), %%r11", g_sret_save_off);
                emit("\txorl\t%%ecx, %%ecx");
                emit(".L%d:", l_loop);
                emit("\tcmpq\t$%d, %%rcx", sz);
                emit("\tjae\t.L%d", l_done);
                emit("\tmovzbl\t(%%rsi,%%rcx), %%edx");
                emit("\tmovb\t%%dl, (%%r11,%%rcx)");
                emit("\tincq\t%%rcx");
                emit("\tjmp\t.L%d", l_loop);
                emit(".L%d:", l_done);
                emit("\tmovq\t%%r11, %%rax");
            }
        }
        emit("\tjmp\t.Lepi_%d", g_cur_epilogue);
        return;
    case SK_BREAK:
        restore_vla_stack(g_break_vla);
        emit("\tjmp\t.L%d", g_break_label);
        return;
    case SK_CONTINUE:
        restore_vla_stack(g_continue_vla);
        emit("\tjmp\t.L%d", g_continue_label);
        return;
    case SK_GOTO: {
        Stmt* target = s->u.label.target;
        restore_vla_stack(target->previous_vla);
        emit("\tjmp\t.Luser_%d_%d", g_cur_epilogue, target->u.label.id);
        return;
    }
    case SK_LABEL:
        emit(".Luser_%d_%d:", g_cur_epilogue, s->u.label.id);
        return;
    default:
        emit("\t# unsupported stmt kind %d", (int)s->kind);
        return;
    }
}
static int g_func_no;
static const char* argreg6[6] = { "rdi", "rsi", "rdx", "rcx", "r8", "r9" };
static const char* win_argreg4[4] = { "rcx", "rdx", "r8", "r9" };

static void gen_function(FuncDef* fd) {
    g_active_vla = g_break_vla = g_continue_vla = NULL;
    g_return_ty = fd->ret_ty;
    g_cur_epilogue = g_func_no;
    bool sret = fd->ret_ty && (fd->ret_ty->kind == T_STRUCT || fd->ret_ty->kind == T_UNION || is_cplx_ty(fd->ret_ty));
    if (sret && struct_ret_in_regs(fd->ret_ty)) sret = false;   // %rax/%rdx 返し
    g_sret_save_off = sret ? -(fd->frame_size + 16) : 0;
    // 可変引数関数: レジスタ保存領域(SYSV ABI 準拠: GP 48B + SSE 128B)
    bool variadic = fd->variadic;
    g_va_save_off = 0; g_va_named_gp = 0; g_va_named_flt = 0; g_va_named_stack = 0;
    if (variadic && g_win64) {
        g_va_named_gp = fd->n_params;
    } else if (variadic) {   // g_va_named_stack は「スタック渡し名前付き引数のバイト数」
        for (int i = 0; i < fd->n_params; i++) {
            Type* pt = fd->param_types[i];
            if (is_x87_ty(pt)) {
                g_va_named_stack = (g_va_named_stack + 15) & ~15;
                g_va_named_stack += 16;
            } else if (passes_in_xmm(pt)) {
                if (g_va_named_flt < 8) g_va_named_flt++;
                else g_va_named_stack += 8;
            } else if (g_va_named_gp < 6) g_va_named_gp++;
            else g_va_named_stack += 8;
        }
    }
    int va_area = (variadic && !g_win64) ? 176 : 0;
    int win_callee_save = g_win64 ? 16 : 0;
    int frame = fd->frame_size + (sret ? 16 : 0) + va_area + win_callee_save;
    g_win64_save_off = g_win64 ? -frame : 0;
    // An over-aligned frame keeps the original stack base for arguments and return.
    g_incoming_frame_slot = fd->frame_alignment > 16 ? -(frame + 8) : 0;
    if (variadic && !g_win64) g_va_save_off = -frame;   // 保存領域はフレーム最下位から
    emit("\t.text");
    if (!fd->is_static) emit("\t.globl\t%s", fd->name);   // static は内部結合
    emit("\t.type\t%s, @function", fd->name);
    emit("%s:", fd->name);
    emit("\tpushq\t%%rbp");
    if (g_incoming_frame_slot) {
        emit("\tmovq\t%%rsp, %%r11");
        emit("\tandq\t$-%d, %%rsp", fd->frame_alignment);
    }
    emit("\tmovq\t%%rsp, %%rbp");
    if (g_incoming_frame_slot) {
        emit("\tsubq\t$%d, %%rsp", frame + 16);
        emit("\tmovq\t%%r11, %d(%%rbp)", g_incoming_frame_slot);
    } else if (frame) {
        emit("\tsubq\t$%d, %%rsp", frame);
    }
    if (g_win64) {
        emit("\tmovq\t%%rsi, %d(%%rbp)", g_win64_save_off);
        emit("\tmovq\t%%rdi, %d(%%rbp)", g_win64_save_off + 8);
    }
    if (sret) emit("\tmovq\t%%r10, %d(%%rbp)", g_sret_save_off);   // sret ポインタ退避
    if (variadic && g_win64) {
        for (int i = 0; i < 4; i++)
            emit("\tmovq\t%%%s, %d(%%%s)", win_argreg4[i], 16 + 8 * i, g_incoming_frame_slot ? "r11" : "rbp");
    } else if (variadic) {
        // 可変引数: 到着時点の全レジスタ引数を保存(va_list の reg_save_area)
        for (int i = 0; i < 6; i++)
            emit("\tmovq\t%%%s, %d(%%rbp)", argreg6[i], g_va_save_off + 8 * i);
        for (int i = 0; i < 8; i++)
            emit("\tmovsd\t%%xmm%d, %d(%%rbp)", i, g_va_save_off + 48 + 16 * i);
    }
    g_sp_depth = 0;
    int named_gp = 0, named_fp = 0, stack_index = 0;   // stack_index はバイト数
    for (int i = 0; i < fd->n_params; i++) {
        Type* type = fd->param_types[i];
        bool x87 = is_x87_ty(type);
        bool floating = passes_in_xmm(type);
        bool i128p = is_i128_ty(type);
        int reg = 0;
        bool on_stack;
        int incoming = 0;
        if (g_win64) {
            if (x87) {
                stack_index = (stack_index + 15) & ~15;
                incoming = 48 + stack_index;
                stack_index += 16;
                on_stack = true;
            } else if (i128p) {
                if (i + 1 < 4 && named_gp <= 2) { reg = i; named_gp = i + 2; on_stack = false; }
                else {
                    stack_index = (stack_index + 15) & ~15;
                    incoming = 48 + stack_index;
                    stack_index += 16;
                    on_stack = true;
                    named_gp = 4;
                }
            } else if (i < 4 && named_gp <= i) {
                reg = i;
                named_gp = i + 1;
                on_stack = false;
            } else {
                incoming = 48 + stack_index;
                stack_index += 8;
                on_stack = true;
            }
        } else {
            if (x87) { on_stack = true; }                       // X87 は常にメモリ
            else if (i128p) {                                   // 128bit は GP 2 個
                if (named_gp + 1 < 6) { reg = named_gp; named_gp += 2; on_stack = false; }
                else { reg = 6; on_stack = true; named_gp = 6; }
            } else if (floating) { reg = named_fp++; on_stack = reg >= 8; }
            else { reg = named_gp++; on_stack = reg >= 6; }
            if (x87) {
                stack_index = (stack_index + 15) & ~15;
                incoming = 16 + stack_index;
                stack_index += 16;
            } else if (i128p && on_stack) {
                stack_index = (stack_index + 15) & ~15;
                incoming = 16 + stack_index;
                stack_index += 16;
            } else if (on_stack) {
                incoming = 16 + stack_index;
                stack_index += 8;
            }
        }
        VarInfo* v = fd->param_slots[i] ? sema_var_at(fd->param_slots[i] - 1) : NULL;
        if (!v) continue;

        if (i128p) {   // 128bit: レジスタ対 or スタック 16 バイト
            if (on_stack) {
                for (int k = 0; k < 16; k += 8) {
                    emit("\tmovq\t%d(%%%s), %%rax", incoming + k, g_incoming_frame_slot ? "r11" : "rbp");
                    emit("\tmovq\t%%rax, %d(%%rbp)", v->offset + k);
                }
            } else {
                const char** gr = g_win64 ? win_argreg4 : argreg6;
                emit("\tmovq\t%%%s, %d(%%rbp)", gr[reg], v->offset);
                emit("\tmovq\t%%%s, %d(%%rbp)", gr[reg + 1], v->offset + 8);
            }
            continue;
        }
        if (x87) {   // 16 バイトの x87 値をそのままローカル枠へ
            for (int k = 0; k < 16; k += 8) {
                emit("\tmovq\t%d(%%%s), %%rax", incoming + k, g_incoming_frame_slot ? "r11" : "rbp");
                emit("\tmovq\t%%rax, %d(%%rbp)", v->offset + k);
            }
            continue;
        }

        if (type->kind == T_HALF) {
            const char** gp = g_win64 ? win_argreg4 : argreg6;
            // GPR(またはスタック)の下位 16bit = binary16
            if (on_stack) emit("\tmovq\t%d(%%%s), %%rax", incoming, g_incoming_frame_slot ? "r11" : "rbp");
            else emit("\tmovq\t%%%s, %%rax", gp[reg]);
            emit("\tmovw\t%%ax, %d(%%rbp)", v->offset);
            (void)0;
            continue;
        }
        if (type->kind == T_FLOAT) {
            if (on_stack)
                emit("\tmovss\t%d(%%%s), %%xmm8", incoming, g_incoming_frame_slot ? "r11" : "rbp");
            else
                emit("\tmovss\t%%xmm%d, %%xmm8", reg);
            emit("\tmovss\t%%xmm8, %d(%%rbp)", v->offset);
            continue;
        }
        if (floating && !on_stack) {
            emit("\tmovsd\t%%xmm%d, %d(%%rbp)", reg, v->offset);
            continue;
        }
        if (on_stack)
            emit("\tmovq\t%d(%%%s), %%rax", incoming, g_incoming_frame_slot ? "r11" : "rbp");
        else
            emit("\tmovq\t%%%s, %%rax", (g_win64 ? win_argreg4 : argreg6)[reg]);

        if (type->kind == T_STRUCT || type->kind == T_UNION || is_cplx_ty(type)) {
            int size = ty_size(type);
            for (int k = 0; k + 8 <= size; k += 8) {
                emit("\tmovq\t%d(%%rax), %%r11", k);
                emit("\tmovq\t%%r11, %d(%%rbp)", v->offset + k);
            }
            for (int k = (size / 8) * 8; k < size; k++) {
                emit("\tmovzbl\t%d(%%rax), %%r11d", k);
                emit("\tmovb\t%%r11b, %d(%%rbp)", v->offset + k);
            }
        } else {
            emit("\tmovq\t%%rax, %d(%%rbp)", v->offset);
        }
    }
    // VLA パラメータ: 実行時の配列次元をフレームスロットへ保存する。
    for (int i = 0; i < fd->n_params; i++) {
        Expr* bound = fd->param_array_bounds[i];
        if (bound) {
            long long constant;
            if (!eval_const_int(bound, &constant)) gen_expr_int(bound);
        }
        gen_array_bounds(fd->param_types[i], fd);
    }
    if (fd->body) {
        for (int i = 0; i < fd->body->u.block.n; i++) gen_stmt(fd->body->u.block.stmts[i]);
    }
    // main は暗黙に 0 を返す(C17 15.15.5p2)。
    if (fd->ret_ty->kind == T_INT && strcmp(fd->name, "main") == 0) emit("\txorl\t%%eax, %%eax");
    emit(".Lepi_%d:", g_cur_epilogue);
    if (g_win64) {
        emit("\tmovq\t%d(%%rbp), %%rsi", g_win64_save_off);
        emit("\tmovq\t%d(%%rbp), %%rdi", g_win64_save_off + 8);
    }
    if (g_incoming_frame_slot) {
        emit("\tmovq\t%d(%%rbp), %%rsp", g_incoming_frame_slot);
        emit("\tpopq\t%%rbp");
    } else {
        emit("\tleave");
    }
    emit("\tret");
    emit("\t.size\t%s, .-%s", fd->name, fd->name);
}

static bool asm_is_inst(const AsmLine* l) {
    return l && !l->noopt && l->text && l->text[0] == '\t' && l->text[1] != '.' && l->text[1] != '#';
}

static bool asm_mentions_rax(const char* s) {
    return strstr(s, "%rax") || strstr(s, "%eax") || strstr(s, "%ax") || strstr(s, "%al") || strstr(s, "%ah");
}

static bool asm_ends_with(const char* s, const char* suffix) {
    size_t slen = strlen(s), tlen = strlen(suffix);
    return slen >= tlen && strcmp(s + slen - tlen, suffix) == 0;
}

static bool asm_starts_with(const char* s, const char* prefix) {
    return strncmp(s, prefix, strlen(prefix)) == 0;
}

static bool asm_reads_flags(const char* s) {
    if (!s || s[0] != '\t') return true;
    const char* p = s + 1;
    if (asm_starts_with(p, "jmp\t")) return false;
    if (p[0] == 'j' || asm_starts_with(p, "set") || asm_starts_with(p, "cmov") ||
        asm_starts_with(p, "adc") || asm_starts_with(p, "sbb"))
        return true;
    return false;
}

static bool asm_overwrites_rax_purely(const char* s) {
    if (!s || s[0] != '\t') return false;
    if (strcmp(s, "\tpopq\t%rax") == 0) return true;
    if (strcmp(s, "\txorl\t%eax, %eax") == 0) return true;
    if (!asm_ends_with(s, ", %rax") && !asm_ends_with(s, ", %eax")) return false;
    if (!(asm_starts_with(s, "\tmovq\t") || asm_starts_with(s, "\tmovl\t") ||
          asm_starts_with(s, "\tmovzbl\t") || asm_starts_with(s, "\tmovzwl\t") ||
          asm_starts_with(s, "\tmovslq\t") || asm_starts_with(s, "\tmovabsq\t") ||
          asm_starts_with(s, "\tleaq\t")))
        return false;
    const char* comma = strrchr(s, ',');
    if (!comma) return false;
    size_t src_len = (size_t)(comma - s);
    char src[256];
    if (src_len >= sizeof(src)) return false;
    memcpy(src, s, src_len);
    src[src_len] = '\0';
    return !asm_mentions_rax(src);
}

static bool asm_writes_32bit_zero_ext(const char* s, const char* reg32) {
    char pat[16];
    snprintf(pat, sizeof(pat), ", %%%s", reg32);
    if (!asm_ends_with(s, pat)) return false;
    return asm_starts_with(s, "\tmovl\t") || asm_starts_with(s, "\tmovzbl\t") ||
           asm_starts_with(s, "\tmovzwl\t") || asm_starts_with(s, "\txorl\t");
}

static char* asm_replace_fmt(const char* fmt, ...) {
    char buf[512];
    va_list ap;
    va_start(ap, fmt);
    int n = vsnprintf(buf, sizeof(buf), fmt, ap);
    va_end(ap);
    if (n < 0) n = 0;
    if (n >= (int)sizeof(buf)) n = (int)sizeof(buf) - 1;
    char* res = arena_alloc(&g_peep_arena, (size_t)n + 1);
    memcpy(res, buf, (size_t)n);
    res[n] = '\0';
    return res;
}

static void peephole_optimize(void) {
    for (int pass = 0; pass < 8; pass++) {
        bool changed = false;
        bool in_text = false;
        int out = 0;
        for (int i = 0; i < g_n_asm_lines; i++) {
            AsmLine cur = g_asm_lines[i];
            if (strcmp(cur.text, "\t.text") == 0 || asm_starts_with(cur.text, "\t.section .text")) {
                in_text = true;
            } else if (asm_starts_with(cur.text, "\t.section ") ||
                       strcmp(cur.text, "\t.data") == 0 ||
                       strcmp(cur.text, "\t.bss") == 0) {
                in_text = false;
            }
            if (!in_text || cur.noopt) {
                g_asm_lines[out++] = cur;
                continue;
            }

            // 1. jmp .Lxxx followed immediately by .Lxxx:
            if (asm_starts_with(cur.text, "\tjmp\t") && i + 1 < g_n_asm_lines) {
                const char* target = cur.text + 5;
                size_t tlen = strlen(target);
                const char* next = g_asm_lines[i + 1].text;
                if (strncmp(next, target, tlen) == 0 && next[tlen] == ':' && next[tlen + 1] == '\0') {
                    changed = true;
                    continue;
                }
            }

            // 2. Redundant self-move / addq $0 / subq $0
            if (asm_is_inst(&cur)) {
                if (strcmp(cur.text, "\tmovq\t%rax, %rax") == 0 ||
                    strcmp(cur.text, "\tmovq\t%rcx, %rcx") == 0 ||
                    strcmp(cur.text, "\tmovq\t%rdx, %rdx") == 0) {
                    changed = true;
                    continue;
                }
                if ((asm_starts_with(cur.text, "\taddq\t$0, %") ||
                     asm_starts_with(cur.text, "\tsubq\t$0, %")) &&
                    (i + 1 >= g_n_asm_lines || !asm_reads_flags(g_asm_lines[i + 1].text))) {
                    changed = true;
                    continue;
                }
            }

            // 3. pushq %rax + popq ...
            if (strcmp(cur.text, "\tpushq\t%rax") == 0 && i + 1 < g_n_asm_lines &&
                asm_is_inst(&g_asm_lines[i + 1])) {
                const char* n1 = g_asm_lines[i + 1].text;
                if (strcmp(n1, "\tpopq\t%rax") == 0) {
                    i += 1;
                    changed = true;
                    continue;
                }
                if (asm_starts_with(n1, "\tpopq\t%") && strcmp(n1, "\tpopq\t%rsp") != 0) {
                    cur.text = asm_replace_fmt("\tmovq\t%%rax, %s", n1 + 6);
                    i += 1;
                    g_asm_lines[out++] = cur;
                    changed = true;
                    continue;
                }
                // pushq %rax ; <pure load into %rax/%eax> ; movq %rax, %rcx ; popq %rax
                if (i + 3 < g_n_asm_lines &&
                    asm_is_inst(&g_asm_lines[i + 2]) &&
                    asm_is_inst(&g_asm_lines[i + 3]) &&
                    strcmp(g_asm_lines[i + 2].text, "\tmovq\t%rax, %rcx") == 0 &&
                    strcmp(g_asm_lines[i + 3].text, "\tpopq\t%rax") == 0 &&
                    asm_overwrites_rax_purely(n1)) {
                    const char* comma = strrchr(n1, ',');
                    if (comma && (strcmp(comma, ", %rax") == 0 || strcmp(comma, ", %eax") == 0)) {
                        int prefix_len = (int)(comma - n1);
                        const char* dst = strcmp(comma, ", %rax") == 0 ? "%rcx" : "%ecx";
                        if (strcmp(n1, "\txorl\t%eax, %eax") == 0) {
                            cur.text = "\txorl\t%ecx, %ecx";
                        } else {
                            cur.text = asm_replace_fmt("%.*s, %s", prefix_len, n1, dst);
                        }
                        i += 3;
                        g_asm_lines[out++] = cur;
                        changed = true;
                        continue;
                    }
                }
            }

            // 4. leaq OFF(%rbp), %rax + load/store (%rax)
            if (asm_starts_with(cur.text, "\tleaq\t") && asm_ends_with(cur.text, "(%rbp), %rax") &&
                i + 1 < g_n_asm_lines && asm_is_inst(&g_asm_lines[i + 1])) {
                const char* comma = strrchr(cur.text, ',');
                int mem_len = (int)(comma - (cur.text + 6));
                const char* mem = cur.text + 6;
                const char* n1 = g_asm_lines[i + 1].text;
                const char* p_ind = strstr(n1, "(%rax)");
                bool next_overwrites_rax = (i + 2 < g_n_asm_lines && asm_overwrites_rax_purely(g_asm_lines[i + 2].text));
                bool writes_rax_itself = asm_ends_with(n1, ", %rax") || asm_ends_with(n1, ", %eax");
                if (p_ind && (writes_rax_itself || next_overwrites_rax)) {
                    int pre_len = (int)(p_ind - n1);
                    const char* post = p_ind + 6;
                    bool extra_rax = false;
                    for (int k = 0; k <= pre_len - 4; k++) {
                        if (strncmp(n1 + k, "%rax", 4) == 0 || strncmp(n1 + k, "%eax", 4) == 0) {
                            extra_rax = true;
                            break;
                        }
                    }
                    if (!extra_rax && !writes_rax_itself && asm_mentions_rax(post)) extra_rax = true;
                    if (!extra_rax) {
                        char* replaced = asm_replace_fmt("%.*s%.*s%s", pre_len, n1, mem_len, mem, post);
                        cur.text = replaced;
                        i += 1;
                        g_asm_lines[out++] = cur;
                        changed = true;
                        continue;
                    }
                }
            }

            // 5. cvtss2sd %xmm0, %xmm0 + cvtsd2ss %xmm0, %xmm0
            if (strcmp(cur.text, "\tcvtss2sd\t%xmm0, %xmm0") == 0 && i + 1 < g_n_asm_lines &&
                strcmp(g_asm_lines[i + 1].text, "\tcvtsd2ss\t%xmm0, %xmm0") == 0) {
                i += 1;
                changed = true;
                continue;
            }

            // 6. Redundant reverse move or redundant 32-bit zero-extension using previous kept instruction
            if (out > 0 && asm_is_inst(&cur) && asm_is_inst(&g_asm_lines[out - 1])) {
                const char* prev = g_asm_lines[out - 1].text;
                if ((strcmp(prev, "\tmovq\t%rdx, %rax") == 0 && strcmp(cur.text, "\tmovq\t%rax, %rdx") == 0) ||
                    (strcmp(prev, "\tmovq\t%rax, %rdx") == 0 && strcmp(cur.text, "\tmovq\t%rdx, %rax") == 0) ||
                    (strcmp(prev, "\tmovq\t%rcx, %rax") == 0 && strcmp(cur.text, "\tmovq\t%rax, %rcx") == 0) ||
                    (strcmp(prev, "\tmovq\t%rax, %rcx") == 0 && strcmp(cur.text, "\tmovq\t%rcx, %rax") == 0)) {
                    changed = true;
                    continue;
                }
                if (strcmp(cur.text, "\tmovl\t%eax, %eax") == 0 && asm_writes_32bit_zero_ext(prev, "eax")) {
                    changed = true;
                    continue;
                }
                if (strcmp(cur.text, "\tmovl\t%edx, %edx") == 0 && asm_writes_32bit_zero_ext(prev, "edx")) {
                    changed = true;
                    continue;
                }
                if (strcmp(cur.text, "\tmovslq\t%edx, %rdx") == 0 &&
                    asm_starts_with(prev, "\tmovslq\t") && asm_ends_with(prev, ", %rdx")) {
                    changed = true;
                    continue;
                }
            }

            // 7. movq $0, %rax -> xorl %eax, %eax (when flags not read)
            if (g_opt_level >= 2 && asm_is_inst(&cur) &&
                (i + 1 >= g_n_asm_lines || !asm_reads_flags(g_asm_lines[i + 1].text))) {
                if (strcmp(cur.text, "\tmovq\t$0, %rax") == 0) {
                    cur.text = "\txorl\t%eax, %eax";
                    changed = true;
                } else if (strcmp(cur.text, "\tmovq\t$0, %rcx") == 0) {
                    cur.text = "\txorl\t%ecx, %ecx";
                    changed = true;
                } else if (strcmp(cur.text, "\tmovq\t$0, %rdx") == 0) {
                    cur.text = "\txorl\t%edx, %edx";
                    changed = true;
                }
            }

            g_asm_lines[out++] = cur;
        }
        g_n_asm_lines = out;
        if (!changed) break;
    }
}

int codegen_emit(Program* p, const char* asm_path) {
    g_out = fopen(asm_path, "w");
    if (!g_out) { diag_fatal("cannot open %s", asm_path); return -1; }
    g_n_asm_lines = 0;
    g_label_count = 0;
    g_str_count = 0;
    g_n_strs = 0;
    g_n_wstrs = 0;
    g_func_no = 0;
    emit("\t.file\t\"cek\"");
    emit_globals(p);
    for (int i = 0; i < p->n_aliases; i++) {
        if (p->aliases[i].weak) emit("\t.weak\t%s", p->aliases[i].name);
        else emit("\t.globl\t%s", p->aliases[i].name);
        emit("\t.set\t%s, %s", p->aliases[i].name, p->aliases[i].target);
    }
    // リンカは配列の境界シンボルから DT_INIT_ARRAY / DT_FINI_ARRAY を作る。
    if (p->n_ctors > 0) {
        emit("\t.data");
        emit("\t.balign\t8");
        emit("\t.globl\t__cek_init_array_start");
        emit("__cek_init_array_start:");
        for (int i = 0; i < p->n_ctors; i++)
            emit("\t.quad\t%s", p->ctors[i]->name);
        emit("\t.globl\t__cek_init_array_end");
        emit("__cek_init_array_end:");
    }
    if (p->n_dtors > 0) {
        emit("\t.data");
        emit("\t.balign\t8");
        emit("\t.globl\t__cek_fini_array_start");
        emit("__cek_fini_array_start:");
        for (int i = 0; i < p->n_dtors; i++)
            emit("\t.quad\t%s", p->dtors[i]->name);
        emit("\t.globl\t__cek_fini_array_end");
        emit("__cek_fini_array_end:");
    }
    emit("\t.section .rodata");
    emit("\t.balign\t8");
    emit(".LCneg:");
    emit("\t.quad\t0x8000000000000000");
    emit("\t.quad\t0");
    for (int i = 0; i < p->n_functions; i++) {
        FuncDef* fd = p->functions[i];
        if (fd->is_definition) gen_function(fd);
        g_func_no++;
    }
    emit("\t.section .note.GNU-stack,\"\",@progbits");
    for (int i = 0; i < g_n_strs; i++) emit_rodata_string(g_strs[i].id, g_strs[i].src, g_strs[i].length);
    for (int i = 0; i < g_n_wstrs; i++) emit_rodata_wstring(g_wstrs[i].id, g_wstrs[i].units, g_wstrs[i].n, g_wstrs[i].width);
    free(g_wstrs); g_wstrs = NULL; g_wstr_capacity = 0;
    free(g_strs); g_strs = NULL; g_str_capacity = 0;
    if (g_opt_level > 0) {
        peephole_optimize();
        for (int i = 0; i < g_n_asm_lines; i++) {
            fputs(g_asm_lines[i].text, g_out);
            fputc('\n', g_out);
        }
        arena_free(&g_peep_arena);
        free(g_asm_lines);
        g_asm_lines = NULL;
        g_n_asm_lines = 0;
        g_cap_asm_lines = 0;
    }
    fclose(g_out);
    g_out = NULL;
    return diag_errors() ? -1 : 0;
}
