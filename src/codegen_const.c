#include "codegen_internal.h"

const char* k_xmm[18] = {
    NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL,
    "xmm8", "xmm9", "xmm10", "xmm11", "xmm12", "xmm13", "xmm14", "xmm15"
};
bool g_keep_f32;

#define FP_HASH_SZ 256

static struct { uint64_t bits; int id; int next; } *g_f64_consts;
static int g_n_f64_consts;
static int g_f64_const_cap;
static int g_f64_hash[FP_HASH_SZ];

static struct { uint32_t bits; int id; int next; } *g_f32_consts;
static int g_n_f32_consts;
static int g_f32_const_cap;
static int g_f32_hash[FP_HASH_SZ];

static uint32_t fp_hash_u64(uint64_t x) {
    x ^= x >> 33;
    x *= 0xff51afd7ed558ccdULL;
    x ^= x >> 33;
    return (uint32_t)x & (FP_HASH_SZ - 1);
}

static uint32_t fp_hash_u32(uint32_t x) {
    x ^= x >> 16;
    x *= 0x7feb352dU;
    x ^= x >> 15;
    return x & (FP_HASH_SZ - 1);
}

int fp_const_f64_id(double v) {
    uint64_t bits;
    memcpy(&bits, &v, sizeof(bits));
    uint32_t b = fp_hash_u64(bits);
    for (int i = g_f64_hash[b]; i >= 0; i = g_f64_consts[i].next) {
        if (g_f64_consts[i].bits == bits) return g_f64_consts[i].id;
    }
    if (g_n_f64_consts == g_f64_const_cap) {
        g_f64_const_cap = g_f64_const_cap ? g_f64_const_cap * 2 : 32;
        g_f64_consts = xrealloc(g_f64_consts, sizeof(*g_f64_consts) * (size_t)g_f64_const_cap);
    }
    int slot = g_n_f64_consts++;
    int id = g_label_count++;
    g_f64_consts[slot].bits = bits;
    g_f64_consts[slot].id = id;
    g_f64_consts[slot].next = g_f64_hash[b];
    g_f64_hash[b] = slot;
    return id;
}

int fp_const_f32_id(float v) {
    uint32_t bits;
    memcpy(&bits, &v, sizeof(bits));
    uint32_t b = fp_hash_u32(bits);
    for (int i = g_f32_hash[b]; i >= 0; i = g_f32_consts[i].next) {
        if (g_f32_consts[i].bits == bits) return g_f32_consts[i].id;
    }
    if (g_n_f32_consts == g_f32_const_cap) {
        g_f32_const_cap = g_f32_const_cap ? g_f32_const_cap * 2 : 32;
        g_f32_consts = xrealloc(g_f32_consts, sizeof(*g_f32_consts) * (size_t)g_f32_const_cap);
    }
    int slot = g_n_f32_consts++;
    int id = g_label_count++;
    g_f32_consts[slot].bits = bits;
    g_f32_consts[slot].id = id;
    g_f32_consts[slot].next = g_f32_hash[b];
    g_f32_hash[b] = slot;
    return id;
}

static char g_byte_dec[256][4];
static unsigned char g_byte_dlen[256];
static int g_byte_dec_ready;

static void init_byte_dec_table(void) {
    for (int i = 0; i < 256; i++) {
        int n = 0;
        if (i >= 100) {
            g_byte_dec[i][n++] = (char)('0' + i / 100);
            g_byte_dec[i][n++] = (char)('0' + (i / 10) % 10);
            g_byte_dec[i][n++] = (char)('0' + i % 10);
        } else if (i >= 10) {
            g_byte_dec[i][n++] = (char)('0' + i / 10);
            g_byte_dec[i][n++] = (char)('0' + i % 10);
        } else {
            g_byte_dec[i][n++] = (char)('0' + i);
        }
        g_byte_dec[i][n] = '\0';
        g_byte_dlen[i] = (unsigned char)n;
    }
    g_byte_dec_ready = 1;
}

void emit_rodata_string(int id, const char* s, int length) {
    if (!g_byte_dec_ready) init_byte_dec_table();
    emit("\t.section .rodata");
    emit(".LC%d:", id);
    for (int offset = 0; offset < length;) {
        char buf[128];
        buf[0] = '\t';
        buf[1] = '.';
        buf[2] = 'b';
        buf[3] = 'y';
        buf[4] = 't';
        buf[5] = 'e';
        buf[6] = '\t';
        int pos = 7;
        for (int i = 0; i < 16 && offset < length; i++, offset++) {
            if (i) buf[pos++] = ',';
            unsigned v = (unsigned char)s[offset];
            unsigned l = g_byte_dlen[v];
            buf[pos] = g_byte_dec[v][0];
            if (l > 1) {
                buf[pos + 1] = g_byte_dec[v][1];
                if (l > 2) buf[pos + 2] = g_byte_dec[v][2];
            }
            pos += (int)l;
        }
        buf[pos] = '\0';
        emit("%s", buf);
    }
    emit("\t.byte\t0");
}

struct { const char* src; int length; int id; int next; } *g_strs;
int g_n_strs;
int g_str_capacity;
#define STR_HASH_SZ 2048
int g_str_hash[STR_HASH_SZ];

static uint32_t str_hash_bytes(const char* s, int len) {
    uint32_t h = 2166136261u;
    for (int i = 0; i < len; i++) {
        h ^= (unsigned char)s[i];
        h *= 16777619u;
    }
    return h & (STR_HASH_SZ - 1);
}

int str_get_id(Expr* literal) {
    const char* bytes = literal->u.str.bytes;
    int length = literal->u.str.length;
    uint32_t b = str_hash_bytes(bytes, length);
    for (int i = g_str_hash[b]; i >= 0; i = g_strs[i].next) {
        if (g_strs[i].length == length && memcmp(g_strs[i].src, bytes, (size_t)length) == 0)
            return g_strs[i].id;
    }
    if (g_n_strs == g_str_capacity) {
        g_str_capacity = g_str_capacity ? g_str_capacity * 2 : 64;
        g_strs = xrealloc(g_strs, sizeof(*g_strs) * (size_t)g_str_capacity);
    }
    int slot = g_n_strs++;
    int id = g_str_count++;
    g_strs[slot].src = bytes;
    g_strs[slot].length = length;
    g_strs[slot].id = id;
    g_strs[slot].next = g_str_hash[b];
    g_str_hash[b] = slot;
    return id;
}

int g_n_wstrs;
int g_wstr_capacity;
struct { const unsigned* units; int n; int width; int id; } *g_wstrs;

int wstr_get_id(Expr* literal) {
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

void emit_rodata_wstring(int id, const unsigned* units, int n, int width) {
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
        if (w->sym) {
            if (w->val > 0) emit("\t.quad\t%s+%lld", w->sym, w->val);
            else if (w->val < 0) emit("\t.quad\t%s%lld", w->sym, w->val);
            else emit("\t.quad\t%s", w->sym);
            off += 8;
            continue;
        }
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

static bool ginit_eval_sym_addr(Expr* v, char** out_sym, long long* out_addend) {
    if (!v) return false;
    while (v->kind == NK_CAST) v = v->u.sizeof_e.e;
    if (v->kind == NK_IDENT) {
        *out_sym = strdup(v->u.ident.name);
        *out_addend = 0;
        return true;
    }
    if (v->kind == NK_STR) {
        char buf[64];
        snprintf(buf, sizeof(buf), ".LC%d", str_get_id(v));
        *out_sym = strdup(buf);
        *out_addend = 0;
        return true;
    }
    if (v->kind == NK_UNARY && v->u.un.op == OP_ADDR) {
        Expr* inner = v->u.un.e;
        if (!inner) return false;
        if (inner->kind == NK_IDENT) {
            *out_sym = strdup(inner->u.ident.name);
            *out_addend = 0;
            return true;
        }
        if (inner->kind == NK_INDEX) {
            char* base_sym = NULL;
            long long base_add = 0;
            int64_t idx = 0;
            if (ginit_eval_sym_addr(inner->u.index.base, &base_sym, &base_add) &&
                const_eval(inner->u.index.index, &idx)) {
                int esz = (inner->u.index.base->ty &&
                           (inner->u.index.base->ty->kind == T_ARRAY || inner->u.index.base->ty->kind == T_POINTER) &&
                           inner->u.index.base->ty->elem)
                          ? ty_size(inner->u.index.base->ty->elem) : 1;
                if (esz <= 0) esz = 1;
                *out_sym = base_sym;
                *out_addend = base_add + (long long)idx * esz;
                return true;
            }
            free(base_sym);
        }
        if (inner->kind == NK_FIELD) {
            char* base_sym = NULL;
            long long base_add = 0;
            if (inner->u.field.base && inner->u.field.base->ty &&
                (inner->u.field.base->ty->kind == T_STRUCT || inner->u.field.base->ty->kind == T_UNION) &&
                ginit_eval_sym_addr(inner->u.field.base, &base_sym, &base_add)) {
                int sid = inner->u.field.base->ty->struct_id;
                if (sid >= 0 && sid < g_program.n_type_defs) {
                    int foff = find_field_offset_rec(&g_program.type_defs[sid], inner->u.field.member, 0);
                    if (foff >= 0) {
                        *out_sym = base_sym;
                        *out_addend = base_add + foff;
                        return true;
                    }
                }
            }
            free(base_sym);
        }
        return false;
    }
    if (v->kind == NK_BIN && (v->u.bin.op == OP_ADD || v->u.bin.op == OP_SUB)) {
        char* base_sym = NULL;
        long long base_add = 0;
        int64_t delta = 0;
        if (ginit_eval_sym_addr(v->u.bin.l, &base_sym, &base_add) &&
            const_eval(v->u.bin.r, &delta)) {
            int esz = (v->u.bin.l->ty &&
                       (v->u.bin.l->ty->kind == T_ARRAY || v->u.bin.l->ty->kind == T_POINTER) &&
                       v->u.bin.l->ty->elem)
                      ? ty_size(v->u.bin.l->ty->elem) : 1;
            if (esz <= 0) esz = 1;
            *out_sym = base_sym;
            *out_addend = base_add + (v->u.bin.op == OP_ADD ? (long long)delta : -(long long)delta) * esz;
            return true;
        }
        free(base_sym);
    }
    return false;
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
    if (sz == 8) {
        char* sym = NULL;
        long long addend = 0;
        if (ginit_eval_sym_addr(v, &sym, &addend)) {
            gwrite_add(off, 8, addend, sym);
            return;
        }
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

void emit_globals(Program* p) {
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
            } else if (sz == 8) {
                char* sym = NULL;
                long long addend = 0;
                if (ginit_eval_sym_addr(gd->init, &sym, &addend)) {
                    if (addend > 0) emit("\t.quad\t%s+%lld", sym, addend);
                    else if (addend < 0) emit("\t.quad\t%s%lld", sym, addend);
                    else emit("\t.quad\t%s", sym);
                    free(sym);
                } else {
                    emit("\t.quad\t0");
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


typedef struct {
    int slot;
    int count;
    bool bad;
} RegCand;

typedef struct {
    RegCand cands[512];
    int n;
    bool abort_all;
    bool has_call;
    bool no_caller_regs;
    bool has_stack_use;
} RegScan;

static RegCand* regscan_find(RegScan* rs, int slot) {
    if (slot <= 0) return NULL;
    for (int i = 0; i < rs->n; i++)
        if (rs->cands[i].slot == slot) return &rs->cands[i];
    if (rs->n >= 512) return NULL;
    RegCand* c = &rs->cands[rs->n++];
    c->slot = slot; c->count = 0; c->bad = false;
    return c;
}

static void regscan_mark_bad(RegScan* rs, Expr* e) {
    if (e && e->kind == NK_IDENT && e->var_slot > 0) {
        RegCand* c = regscan_find(rs, e->var_slot);
        if (c) c->bad = true;
    }
}

static void regscan_stmt(RegScan* rs, Stmt* s, int weight);

static bool regscan_ty_needs_scratch(Type* t) {
    if (!t) return false;
    return t->kind == T_STRUCT || t->kind == T_UNION || t->kind == T_LONGDOUBLE ||
           t->kind == T_HALF || t->kind == T_BITINT || is_cplx_ty(t) || is_i128_ty(t) ||
           t->is_atomic;
}

static void regscan_expr(RegScan* rs, Expr* e, int weight) {
    if (!e || rs->abort_all) return;
    if (regscan_ty_needs_scratch(e->ty)) rs->no_caller_regs = true;
    switch (e->kind) {
    case NK_IDENT:
        if (e->var_slot > 0) {
            RegCand* c = regscan_find(rs, e->var_slot);
            if (c) c->count += weight;
        }
        return;
    case NK_ASM:
        rs->abort_all = true;
        return;
    case NK_CALL:
        rs->has_call = true;
        rs->no_caller_regs = true;
        if (e->u.call.fn && e->u.call.fn->kind == NK_IDENT) {
            const char* fn = e->u.call.fn->u.ident.name;
            if (strcmp(fn, "setjmp") == 0 || strcmp(fn, "_setjmp") == 0 ||
                strcmp(fn, "sigsetjmp") == 0 || strcmp(fn, "__sigsetjmp") == 0 ||
                strcmp(fn, "vfork") == 0) {
                rs->abort_all = true;
                return;
            }
            if (strcmp(fn, "alloca") == 0 || strcmp(fn, "__builtin_alloca") == 0)
                rs->has_stack_use = true;
        }
        regscan_expr(rs, e->u.call.fn, weight);
        for (int i = 0; i < e->u.call.n_args; i++) regscan_expr(rs, e->u.call.args[i], weight);
        return;
    case NK_UNARY: {
        Op op = e->u.un.op;
        if (op == OP_ADDR) {
            regscan_mark_bad(rs, e->u.un.e);
        } else if (op == OP_INC || op == OP_DEC || op == OP_POSTINC || op == OP_POSTDEC) {
            if (e->u.un.e && e->u.un.e->kind == NK_IDENT) {
                if (!e->ty || e->ty->kind == T_BOOL ||
                    (e->ty->kind == T_POINTER && has_evaluated_array_bound(e->ty->elem)))
                    regscan_mark_bad(rs, e->u.un.e);
            }
            if ((op == OP_POSTINC || op == OP_POSTDEC) && !simple_local_var(e->u.un.e))
                rs->no_caller_regs = true;
        }
        regscan_expr(rs, e->u.un.e, weight);
        return;
    }
    case NK_BIN: {
        Op op = e->u.bin.op;
        if (op >= OP_ADD_ASSIGN && op <= OP_XOR_ASSIGN) {
            VarInfo* lv = simple_local_var(e->u.bin.l);
            Type* at = e->u.bin.arithmetic_ty;
            bool ok_fp = lv && lv->ty && (lv->ty->kind == T_FLOAT || lv->ty->kind == T_DOUBLE) &&
                         at && (at->kind == T_FLOAT || at->kind == T_DOUBLE) &&
                         (op == OP_ADD_ASSIGN || op == OP_SUB_ASSIGN ||
                          op == OP_MUL_ASSIGN || op == OP_DIV_ASSIGN);
            if (!lv || lv->ty->kind == T_BOOL || (is_flt_ty(at) && !ok_fp))
                regscan_mark_bad(rs, e->u.bin.l);
        } else if (op == OP_ASSIGN) {
            if (e->u.bin.l && e->u.bin.l->kind == NK_IDENT && !simple_local_var(e->u.bin.l))
                regscan_mark_bad(rs, e->u.bin.l);
        }
        regscan_expr(rs, e->u.bin.l, weight);
        regscan_expr(rs, e->u.bin.r, weight);
        return;
    }
    case NK_TERNARY:
        regscan_expr(rs, e->u.ternary.cond, weight);
        regscan_expr(rs, e->u.ternary.then_, weight);
        regscan_expr(rs, e->u.ternary.else_, weight);
        return;
    case NK_CAST:
    case NK_SIZEOF:
        regscan_expr(rs, e->u.sizeof_e.e, weight);
        return;
    case NK_INDEX:
        regscan_expr(rs, e->u.index.base, weight);
        regscan_expr(rs, e->u.index.index, weight);
        return;
    case NK_FIELD:
        if (e->u.field.bit_width > 0) rs->no_caller_regs = true;
        if (!e->u.field.base || !e->u.field.base->ty || e->u.field.base->ty->kind != T_POINTER)
            regscan_mark_bad(rs, e->u.field.base);
        regscan_expr(rs, e->u.field.base, weight);
        return;
    case NK_INIT_LIST:
        rs->no_caller_regs = true;
        rs->has_stack_use = true;
        for (int i = 0; i < e->u.init.n; i++) regscan_expr(rs, e->u.init.items[i].value, weight);
        return;
    case NK_COMPOUND:
        rs->no_caller_regs = true;
        rs->has_stack_use = true;
        regscan_expr(rs, e->u.compound.init, weight);
        return;
    case NK_STMT_EXPR:
        rs->no_caller_regs = true;
        rs->has_stack_use = true;
        regscan_stmt(rs, e->u.stmt_expr.block, weight);
        return;
    case NK_VA_START:
    case NK_VA_ARG:
        rs->no_caller_regs = true;
        rs->has_stack_use = true;
        regscan_mark_bad(rs, e->u.va.ap);
        regscan_expr(rs, e->u.va.ap, weight);
        return;
    case NK_CREAL:
    case NK_CIMAG:
        rs->no_caller_regs = true;
        regscan_expr(rs, e->u.cpart.e, weight);
        return;
    case NK_ATOMICRMW:
        rs->no_caller_regs = true;
        regscan_mark_bad(rs, e->u.armw.addr);
        regscan_mark_bad(rs, e->u.armw.expected);
        regscan_expr(rs, e->u.armw.addr, weight);
        regscan_expr(rs, e->u.armw.val, weight);
        regscan_expr(rs, e->u.armw.expected, weight);
        return;
    case NK_GENERIC:
        if (e->u.generic.chosen >= 0 && e->u.generic.chosen < e->u.generic.n)
            regscan_expr(rs, e->u.generic.exprs[e->u.generic.chosen], weight);
        return;
    case NK_BUILTIN1:
        regscan_expr(rs, e->u.builtin1.arg, weight);
        return;
    default:
        return;
    }
}

static void regscan_stmt(RegScan* rs, Stmt* s, int weight) {
    if (!s || rs->abort_all) return;
    int nw = weight < 512 ? weight * 8 : 4096;
    switch (s->kind) {
    case SK_EXPR_STMT: regscan_expr(rs, s->u.expr.expr, weight); return;
    case SK_DECL:
        if (s->u.decl.var_slot > 0) {
            RegCand* c = regscan_find(rs, s->u.decl.var_slot);
            if (c) {
                if (s->u.decl.is_static || s->u.decl.is_extern || s->u.decl.fn ||
                    s->u.decl.vla_stack_slot || s->u.decl.variably_modified ||
                    (s->u.decl.init && s->u.decl.init->kind == NK_INIT_LIST))
                    c->bad = true;
                else
                    c->count += weight;
            }
        }
        regscan_expr(rs, s->u.decl.init, weight);
        return;
    case SK_BLOCK:
        for (int i = 0; i < s->u.block.n; i++) regscan_stmt(rs, s->u.block.stmts[i], weight);
        return;
    case SK_IF:
        regscan_expr(rs, s->u.if_.cond, weight);
        regscan_stmt(rs, s->u.if_.then, weight);
        regscan_stmt(rs, s->u.if_.else_, weight);
        return;
    case SK_WHILE:
        regscan_expr(rs, s->u.while_.cond, nw);
        regscan_stmt(rs, s->u.while_.body, nw);
        return;
    case SK_DO:
        regscan_stmt(rs, s->u.do_.body, nw);
        regscan_expr(rs, s->u.do_.cond, nw);
        return;
    case SK_FOR:
        regscan_stmt(rs, s->u.for_.init_stmt, weight);
        regscan_expr(rs, s->u.for_.cond, nw);
        regscan_stmt(rs, s->u.for_.body, nw);
        regscan_expr(rs, s->u.for_.post, nw);
        return;
    case SK_SWITCH:
        regscan_expr(rs, s->u.switch_.cond, weight);
        for (int i = 0; i < s->u.switch_.n_body; i++) regscan_stmt(rs, s->u.switch_.body[i], weight);
        return;
    case SK_CASE:
        for (int i = 0; i < s->u.case_.n_body; i++) regscan_stmt(rs, s->u.case_.body[i], weight);
        return;
    case SK_RETURN:
        regscan_expr(rs, s->u.return_.expr, weight);
        return;
    default:
        return;
    }
}

int alloc_func_regs(FuncDef* fd, VarInfo* out_vars[17], bool* out_frameless, bool* out_is_leaf) {
    *out_frameless = false;
    *out_is_leaf = false;
    if (g_opt_level < 2 || !fd->body) return 0;
    RegScan rs;
    rs.n = 0;
    rs.abort_all = false;
    rs.has_call = false;
    rs.no_caller_regs = g_win64 || fd->variadic || fd->frame_alignment > 16 || regscan_ty_needs_scratch(fd->ret_ty);
    rs.has_stack_use = g_win64 || fd->variadic || fd->frame_alignment > 16 ||
                       regscan_ty_needs_scratch(fd->ret_ty);
    int named_gp = 0, named_fp = 0;
    for (int i = 0; i < fd->n_params; i++) {
        Type* pt = fd->param_types[i];
        if (regscan_ty_needs_scratch(pt)) rs.no_caller_regs = true;
        if (!pt || fd->param_array_bounds[i] || is_i128_ty(pt) || pt->kind == T_BITINT ||
            pt->kind == T_HALF || is_x87_ty(pt)) {
            rs.has_stack_use = true;
        } else if (passes_in_xmm(pt)) {
            if (named_fp >= 8) rs.has_stack_use = true;
            named_fp++;
        } else if (is_int_ty(pt)) {
            if (named_gp >= 6) rs.has_stack_use = true;
            named_gp++;
        } else {
            rs.has_stack_use = true;
        }
        if (fd->param_slots[i] > 0) {
            RegCand* c = regscan_find(&rs, fd->param_slots[i]);
            if (c) c->count += 1;
        }
    }
    regscan_stmt(&rs, fd->body, 1);
    if (rs.abort_all) return 0;
    *out_is_leaf = !rs.has_call;
    if (named_fp > 0 && (g_win64 || rs.has_call || rs.no_caller_regs))
        rs.has_stack_use = true;

    // 割り当て可能レジスタプールを構築 (純粋リーフ関数は caller-saved %r10,%r11,%r8,%r9 を優先)
    int pool[9];
    int pool_n = 0;
    if (!rs.no_caller_regs) {
        pool[pool_n++] = 6; // r10
        pool[pool_n++] = 7; // r11
        if (named_gp < 5) pool[pool_n++] = 8; // r8
        if (named_gp < 6) pool[pool_n++] = 9; // r9
    }
    pool[pool_n++] = 1; // rbx
    pool[pool_n++] = 2; // r12
    pool[pool_n++] = 3; // r13
    pool[pool_n++] = 4; // r14
    pool[pool_n++] = 5; // r15

    int n_alloc = 0;
    for (int pick = 0; pick < pool_n; pick++) {
        int reg_id = pool[pick];
        int min_count = (reg_id >= 6) ? 1 : 2;
        int best = -1;
        for (int i = 0; i < rs.n; i++) {
            if (rs.cands[i].bad || rs.cands[i].count < min_count) continue;
            VarInfo* v = sema_var_at(rs.cands[i].slot - 1);
            if (!v || v->reg_id > 0 || v->is_global || v->is_thread_local || v->fn || v->vla_object_type) continue;
            Type* t = v->ty;
            if (!t || !is_int_ty(t) || is_i128_ty(t) || t->kind == T_BITINT || t->is_atomic ||
                (t->qualifiers & QUAL_VOLATILE)) continue;
            if (best < 0 || rs.cands[i].count > rs.cands[best].count) best = i;
        }
        if (best < 0) break;
        VarInfo* v = sema_var_at(rs.cands[best].slot - 1);
        v->reg_id = reg_id;
        out_vars[n_alloc++] = v;
    }

    // 純粋リーフ SysV 関数では %xmm8..%xmm15 (reg_id = 10..17) を float/double 変数へ割り当て
    if (!g_win64 && !rs.has_call && !rs.no_caller_regs) {
        for (int pick = 0; pick < 8; pick++) {
            int reg_id = 10 + pick;
            int best = -1;
            for (int i = 0; i < rs.n; i++) {
                if (rs.cands[i].bad || rs.cands[i].count < 1) continue;
                VarInfo* v = sema_var_at(rs.cands[i].slot - 1);
                if (!v || v->reg_id > 0 || v->is_global || v->is_thread_local || v->fn || v->vla_object_type) continue;
                Type* t = v->ty;
                if (!t || (t->kind != T_FLOAT && t->kind != T_DOUBLE) || t->is_atomic ||
                    (t->qualifiers & QUAL_VOLATILE)) continue;
                if (best < 0 || rs.cands[i].count > rs.cands[best].count) best = i;
            }
            if (best < 0) break;
            VarInfo* v = sema_var_at(rs.cands[best].slot - 1);
            v->reg_id = reg_id;
            out_vars[n_alloc++] = v;
        }
    }

    // 全ローカル変数がレジスタに収まり、スタックフレーム不要ならフレームレス化
    if (!rs.has_stack_use && rs.n < 512) {
        bool all_in_regs = true;
        for (int i = 0; i < rs.n; i++) {
            VarInfo* v = sema_var_at(rs.cands[i].slot - 1);
            if (!v || v->is_global || v->is_thread_local || v->fn) continue;
            if (v->global_decl && (v->global_decl->is_static || v->global_decl->is_extern)) continue;
            if (v->reg_id == 0) { all_in_regs = false; break; }
        }
        if (all_in_regs) *out_frameless = true;
    }
    return n_alloc;
}

#define asm_text_is_inst(s) ((s) && (s)[0] == '\t' && (s)[1] != '.' && (s)[1] != '#')
#define asm_is_inst_at(idx) (!g_asm_lines[(idx)].noopt && asm_text_is_inst(g_asm_lines[(idx)].text))

#define asm_starts_with(s, pfx) \
    ((s)[0] == (pfx)[0] && (s)[1] == (pfx)[1] && (s)[2] == (pfx)[2] && \
     (sizeof(pfx) <= 4 || strncmp((s), (pfx), sizeof(pfx) - 1) == 0))

#define asm_starts_with_len(s, slen, pfx) \
    ((slen) >= sizeof(pfx) - 1 && (s)[0] == (pfx)[0] && (s)[1] == (pfx)[1] && (s)[2] == (pfx)[2] && \
     (sizeof(pfx) <= 4 || memcmp((s), (pfx), sizeof(pfx) - 1) == 0))

#define asm_ends_with_lit(s, slen, suf) \
    ((slen) >= sizeof(suf) - 1 && \
     (s)[(slen) - 1] == (suf)[sizeof(suf) - 2] && \
     memcmp((s) + (slen) - (sizeof(suf) - 1), (suf), sizeof(suf) - 1) == 0)

static bool asm_mentions_rax(const char* s) {
    return strstr(s, "%rax") || strstr(s, "%eax") || strstr(s, "%ax") || strstr(s, "%al") || strstr(s, "%ah");
}

static bool asm_reads_flags(const char* s) {
    if (!s || s[0] != '\t') return true;
    const char* p = s + 1;
    if (p[0] == 'j') return !asm_starts_with(p, "jmp\t");
    if (p[0] == 's') return asm_starts_with(p, "set") || asm_starts_with(p, "sbb");
    if (p[0] == 'c') return asm_starts_with(p, "cmov");
    if (p[0] == 'a') return asm_starts_with(p, "adc");
    return false;
}

static bool asm_overwrites_rax_purely(const char* s) {
    if (!s || s[0] != '\t') return false;
    char c1 = s[1];
    if (c1 == 'p') return strcmp(s, "\tpopq\t%rax") == 0;
    if (c1 == 'x') return strcmp(s, "\txorl\t%eax, %eax") == 0;
    if (c1 != 'm' && c1 != 'l') return false;
    size_t slen = strlen(s);
    if (slen < 12 || s[slen - 1] != 'x' || s[slen - 2] != 'a') return false;
    if (!asm_ends_with_lit(s, slen, ", %rax") && !asm_ends_with_lit(s, slen, ", %eax")) return false;
    if (c1 == 'l') {
        if (!asm_starts_with_len(s, slen, "\tleaq\t")) return false;
    } else {
        if (!(asm_starts_with_len(s, slen, "\tmovq\t") || asm_starts_with_len(s, slen, "\tmovl\t") ||
              asm_starts_with_len(s, slen, "\tmovzbl\t") || asm_starts_with_len(s, slen, "\tmovzwl\t") ||
              asm_starts_with_len(s, slen, "\tmovslq\t") || asm_starts_with_len(s, slen, "\tmovabsq\t")))
            return false;
    }
    const char* comma = strrchr(s, ',');
    if (!comma) return false;
    size_t src_len = (size_t)(comma - s);
    char src[256];
    if (src_len >= sizeof(src)) return false;
    memcpy(src, s, src_len);
    src[src_len] = '\0';
    return !asm_mentions_rax(src);
}

static bool asm_writes_32bit_zero_ext(const char* s, size_t slen, const char* pat6) {
    if (slen < 8 || memcmp(s + slen - 6, pat6, 6) != 0) return false;
    switch (s[1]) {
    case 'm': return asm_starts_with_len(s, slen, "\tmovl\t") ||
                     asm_starts_with_len(s, slen, "\tmovzbl\t") ||
                     asm_starts_with_len(s, slen, "\tmovzwl\t");
    case 'x': return asm_starts_with_len(s, slen, "\txorl\t");
    case 'l': return asm_starts_with_len(s, slen, "\tleal\t");
    case 'a': return asm_starts_with_len(s, slen, "\taddl\t") || asm_starts_with_len(s, slen, "\tandl\t");
    case 's': return asm_starts_with_len(s, slen, "\tsubl\t");
    case 'i': return asm_starts_with_len(s, slen, "\timull\t");
    case 'o': return asm_starts_with_len(s, slen, "\torl\t");
    default: return false;
    }
}

static const char* reg64_to_32(const char* r64) {
    if (strcmp(r64, "rbx") == 0) return "ebx";
    if (strcmp(r64, "rcx") == 0) return "ecx";
    if (strcmp(r64, "rdx") == 0) return "edx";
    if (strcmp(r64, "rsi") == 0) return "esi";
    if (strcmp(r64, "rdi") == 0) return "edi";
    if (r64[0] == 'r' && r64[1] >= '8' && r64[1] <= '9' && r64[2] == '\0') {
        static const char* r8_9[2] = { "r8d", "r9d" };
        return r8_9[r64[1] - '8'];
    }
    if (r64[0] == 'r' && r64[1] == '1' && r64[2] >= '0' && r64[2] <= '5' && r64[3] == '\0') {
        static const char* r10_15[6] = { "r10d", "r11d", "r12d", "r13d", "r14d", "r15d" };
        return r10_15[r64[2] - '0'];
    }
    return NULL;
}

static bool parse_movq_pos_imm32_rax(const char* s, size_t slen, long long* out) {
    if (!asm_starts_with_len(s, slen, "\tmovq\t$")) return false;
    const char* p = s + 7;
    if (*p < '0' || *p > '9') return false;
    unsigned long long v = 0;
    while (*p >= '0' && *p <= '9') {
        v = v * 10 + (unsigned long long)(*p - '0');
        if (v > 2147483647ULL) return false;
        p++;
    }
    if (strcmp(p, ", %rax") != 0) return false;
    *out = (long long)v;
    return true;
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

void peephole_optimize(void) {
    for (int pass = 0; pass < 2; pass++) {
        bool changed = false;
        bool in_text = false;
        int out = 0;
        for (int i = 0; i < g_n_asm_lines; i++) {
            AsmLine cur = g_asm_lines[i];
            const char* ct = cur.text;
            if (ct[0] == '\t' && ct[1] == '.') {
                if (strcmp(ct, "\t.text") == 0 || asm_starts_with(ct, "\t.section .text")) {
                    in_text = true;
                } else if (asm_starts_with(ct, "\t.section ") ||
                           strcmp(ct, "\t.data") == 0 ||
                           strcmp(ct, "\t.bss") == 0) {
                    in_text = false;
                }
                g_asm_lines[out++] = cur;
                continue;
            }
            if (!in_text || cur.noopt || !asm_text_is_inst(ct)) {
                g_asm_lines[out++] = cur;
                continue;
            }

            size_t ct_len = strlen(ct);
            switch (ct[1]) {
            case 'j':
                // 1. jmp .Lxxx followed immediately by .Lxxx:
                if (asm_starts_with_len(ct, ct_len, "\tjmp\t") && i + 1 < g_n_asm_lines) {
                    const char* target = ct + 5;
                    size_t tlen = ct_len - 5;
                    const char* next = g_asm_lines[i + 1].text;
                    if (strncmp(next, target, tlen) == 0 && next[tlen] == ':' && next[tlen + 1] == '\0') {
                        changed = true;
                        continue;
                    }
                }
                break;

            case 'a':
            case 's':
                // 2. Redundant addq $0 / subq $0
                if ((asm_starts_with_len(ct, ct_len, "\taddq\t$0, %") ||
                     asm_starts_with_len(ct, ct_len, "\tsubq\t$0, %")) &&
                    (i + 1 >= g_n_asm_lines || !asm_reads_flags(g_asm_lines[i + 1].text))) {
                    changed = true;
                    continue;
                }
                break;

            case 'p':
                // 3. pushq %rax + popq ...
                if (strcmp(ct, "\tpushq\t%rax") == 0 && i + 1 < g_n_asm_lines &&
                    asm_is_inst_at(i + 1)) {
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
                        asm_is_inst_at(i + 2) &&
                        asm_is_inst_at(i + 3) &&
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
                break;

            case 'l':
                // 4. leaq OFF(%rbp), %rax + load/store (%rax)
                if (asm_starts_with_len(ct, ct_len, "\tleaq\t") && asm_ends_with_lit(ct, ct_len, "(%rbp), %rax") &&
                    i + 1 < g_n_asm_lines && asm_is_inst_at(i + 1)) {
                    const char* comma = strrchr(ct, ',');
                    int mem_len = (int)(comma - (ct + 6));
                    const char* mem = ct + 6;
                    const char* n1 = g_asm_lines[i + 1].text;
                    size_t n1_len = strlen(n1);
                    const char* p_ind = strstr(n1, "(%rax)");
                    bool next_overwrites_rax = (i + 2 < g_n_asm_lines && asm_overwrites_rax_purely(g_asm_lines[i + 2].text));
                    bool writes_rax_itself = asm_ends_with_lit(n1, n1_len, ", %rax") || asm_ends_with_lit(n1, n1_len, ", %eax");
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
                break;

            case 'c':
                // 5. cvtss2sd %xmm0, %xmm0 + cvtsd2ss %xmm0, %xmm0
                if (strcmp(ct, "\tcvtss2sd\t%xmm0, %xmm0") == 0 && i + 1 < g_n_asm_lines &&
                    asm_is_inst_at(i + 1) &&
                    strcmp(g_asm_lines[i + 1].text, "\tcvtsd2ss\t%xmm0, %xmm0") == 0) {
                    i += 1;
                    changed = true;
                    continue;
                }
                // 5b. cvtss2sd %xmm0, %xmm0 ; cvtsd2ss %xmm0, %xmm0 ; cvtss2sd %xmm0, %xmm0 -> drop last two
                if (out > 0 && asm_is_inst_at(out - 1) &&
                    strcmp(g_asm_lines[out - 1].text, "\tcvtss2sd\t%xmm0, %xmm0") == 0 &&
                    strcmp(ct, "\tcvtsd2ss\t%xmm0, %xmm0") == 0 &&
                    i + 1 < g_n_asm_lines && asm_is_inst_at(i + 1) &&
                    strcmp(g_asm_lines[i + 1].text, "\tcvtss2sd\t%xmm0, %xmm0") == 0) {
                    i += 1;
                    changed = true;
                    continue;
                }
                break;

            case 'x':
                // xorl %eax, %eax; movq %rax, %rX (+ pure overwrite of %rax) -> xorl %rXd, %rXd
                if (g_opt_level >= 2 && strcmp(ct, "\txorl\t%eax, %eax") == 0 &&
                    i + 2 < g_n_asm_lines && asm_is_inst_at(i + 1) &&
                    asm_is_inst_at(i + 2)) {
                    const char* n1 = g_asm_lines[i + 1].text;
                    if (asm_starts_with(n1, "\tmovq\t%rax, %") &&
                        asm_overwrites_rax_purely(g_asm_lines[i + 2].text)) {
                        const char* r32 = reg64_to_32(n1 + 13);
                        if (r32) {
                            cur.text = asm_replace_fmt("\txorl\t%%%s, %%%s", r32, r32);
                            i += 1;
                            g_asm_lines[out++] = cur;
                            changed = true;
                            continue;
                        }
                    }
                }
                break;

            case 'm': {
                // 2. Redundant self-move
                if (strcmp(ct, "\tmovq\t%rax, %rax") == 0 ||
                    strcmp(ct, "\tmovq\t%rcx, %rcx") == 0 ||
                    strcmp(ct, "\tmovq\t%rdx, %rdx") == 0) {
                    changed = true;
                    continue;
                }

                // 2b. Dead movslq %eax, %rax before 32-bit %eax ALU, movl %eax, %eax, or 32-bit %eax read + overwrite
                if (g_opt_level >= 2 && strcmp(ct, "\tmovslq\t%eax, %rax") == 0 &&
                    i + 1 < g_n_asm_lines && asm_is_inst_at(i + 1)) {
                    const char* n1 = g_asm_lines[i + 1].text;
                    size_t n1_len = strlen(n1);
                    if (strcmp(n1, "\tmovl\t%eax, %eax") == 0) {
                        changed = true;
                        continue;
                    }
                    if (asm_ends_with_lit(n1, n1_len, ", %eax") &&
                        (asm_starts_with_len(n1, n1_len, "\taddl\t") || asm_starts_with_len(n1, n1_len, "\tsubl\t") ||
                         asm_starts_with_len(n1, n1_len, "\timull\t") || asm_starts_with_len(n1, n1_len, "\tandl\t") ||
                         asm_starts_with_len(n1, n1_len, "\torl\t") || asm_starts_with_len(n1, n1_len, "\txorl\t"))) {
                        changed = true;
                        continue;
                    }
                    if (i + 2 < g_n_asm_lines && asm_is_inst_at(i + 2) &&
                        asm_overwrites_rax_purely(g_asm_lines[i + 2].text) &&
                        (asm_starts_with_len(n1, n1_len, "\tmovl\t%eax, ") || asm_starts_with_len(n1, n1_len, "\taddl\t%eax, ") ||
                         asm_starts_with_len(n1, n1_len, "\tsubl\t%eax, ") || asm_starts_with_len(n1, n1_len, "\tandl\t%eax, ") ||
                         asm_starts_with_len(n1, n1_len, "\torl\t%eax, ") || asm_starts_with_len(n1, n1_len, "\txorl\t%eax, ") ||
                         asm_starts_with_len(n1, n1_len, "\tcmpl\t%eax, "))) {
                        const char* comma = strrchr(n1, ',');
                        if (comma && !asm_mentions_rax(comma)) {
                            changed = true;
                            continue;
                        }
                    }
                }

                // movq $IMM32, %rax; [movslq %eax, %rax;] movq %rax, %rX (+ pure overwrite of %rax) -> movl $IMM32, %rXd
                long long imm32;
                if (g_opt_level >= 2 && parse_movq_pos_imm32_rax(ct, ct_len, &imm32)) {
                    if (i + 3 < g_n_asm_lines && asm_is_inst_at(i + 1) &&
                        asm_is_inst_at(i + 2) && asm_is_inst_at(i + 3) &&
                        strcmp(g_asm_lines[i + 1].text, "\tmovslq\t%eax, %rax") == 0) {
                        const char* n2 = g_asm_lines[i + 2].text;
                        if (asm_starts_with(n2, "\tmovq\t%rax, %") &&
                            asm_overwrites_rax_purely(g_asm_lines[i + 3].text)) {
                            const char* r32 = reg64_to_32(n2 + 13);
                            if (r32) {
                                cur.text = asm_replace_fmt("\tmovl\t$%lld, %%%s", imm32, r32);
                                i += 2;
                                g_asm_lines[out++] = cur;
                                changed = true;
                                continue;
                            }
                        }
                    }
                    if (i + 2 < g_n_asm_lines && asm_is_inst_at(i + 1) &&
                        asm_is_inst_at(i + 2)) {
                        const char* n1 = g_asm_lines[i + 1].text;
                        if (asm_starts_with(n1, "\tmovq\t%rax, %") &&
                            asm_overwrites_rax_purely(g_asm_lines[i + 2].text)) {
                            const char* r32 = reg64_to_32(n1 + 13);
                            if (r32) {
                                cur.text = asm_replace_fmt("\tmovl\t$%lld, %%%s", imm32, r32);
                                i += 1;
                                g_asm_lines[out++] = cur;
                                changed = true;
                                continue;
                            }
                        }
                    }
                }

                // 6. Redundant reverse move or redundant 32-bit zero/sign-extension using previous kept instruction
                if (out > 0 && asm_is_inst_at(out - 1)) {
                    const char* prev = g_asm_lines[out - 1].text;
                    size_t prev_len = strlen(prev);
                    if ((strcmp(prev, "\tmovq\t%rdx, %rax") == 0 && strcmp(ct, "\tmovq\t%rax, %rdx") == 0) ||
                        (strcmp(prev, "\tmovq\t%rax, %rdx") == 0 && strcmp(ct, "\tmovq\t%rdx, %rax") == 0) ||
                        (strcmp(prev, "\tmovq\t%rcx, %rax") == 0 && strcmp(ct, "\tmovq\t%rax, %rcx") == 0) ||
                        (strcmp(prev, "\tmovq\t%rax, %rcx") == 0 && strcmp(ct, "\tmovq\t%rcx, %rax") == 0)) {
                        changed = true;
                        continue;
                    }
                    if (ct_len >= 19 && ct[4] == 's' && (ct[5] == 'd' || ct[5] == 's') &&
                        prev_len == ct_len && prev[4] == 's' && prev[5] == ct[5] &&
                        asm_ends_with_lit(ct, ct_len, ", %xmm0") &&
                        ((ct[5] == 'd' &&
                          asm_starts_with_len(prev, prev_len, "\tmovsd\t%xmm0, %xmm") &&
                          asm_starts_with_len(ct, ct_len, "\tmovsd\t%xmm")) ||
                         (ct[5] == 's' &&
                          asm_starts_with_len(prev, prev_len, "\tmovss\t%xmm0, %xmm") &&
                          asm_starts_with_len(ct, ct_len, "\tmovss\t%xmm")))) {
                        const char* dst = prev + 14;
                        size_t dlen = prev_len - 14;
                        if (memcmp(ct + 7, dst, dlen) == 0) {
                            changed = true;
                            continue;
                        }
                    }
                    if (strcmp(ct, "\tmovl\t%eax, %eax") == 0 && asm_writes_32bit_zero_ext(prev, prev_len, ", %eax")) {
                        changed = true;
                        continue;
                    }
                    if (strcmp(ct, "\tmovl\t%edx, %edx") == 0 && asm_writes_32bit_zero_ext(prev, prev_len, ", %edx")) {
                        changed = true;
                        continue;
                    }
                    if (strcmp(ct, "\tmovslq\t%edx, %rdx") == 0 &&
                        asm_starts_with_len(prev, prev_len, "\tmovslq\t") && asm_ends_with_lit(prev, prev_len, ", %rdx")) {
                        changed = true;
                        continue;
                    }
                    if (strcmp(ct, "\tmovslq\t%eax, %rax") == 0) {
                        long long pimm;
                        if ((asm_starts_with_len(prev, prev_len, "\tmovslq\t") && asm_ends_with_lit(prev, prev_len, ", %rax")) ||
                            strcmp(prev, "\txorl\t%eax, %eax") == 0 ||
                            ((asm_starts_with_len(prev, prev_len, "\tmovzbl\t") || asm_starts_with_len(prev, prev_len, "\tmovzwl\t")) &&
                             asm_ends_with_lit(prev, prev_len, ", %eax")) ||
                            parse_movq_pos_imm32_rax(prev, prev_len, &pimm)) {
                            changed = true;
                            continue;
                        }
                    }
                    if (g_opt_level >= 2 && asm_starts_with_len(prev, prev_len, "\tmovq\t%rax, %r") &&
                        asm_starts_with_len(ct, ct_len, "\tmovq\t%r") && asm_ends_with_lit(ct, ct_len, ", %rax")) {
                        const char* dst_r = prev + 12; // "%r..."
                        size_t dlen = prev_len - 12;
                        if (strncmp(ct + 6, dst_r, dlen) == 0 && ct[6 + dlen] == ',') {
                            changed = true;
                            continue;
                        }
                    }
                    if (g_opt_level >= 2 && asm_starts_with_len(prev, prev_len, "\tmovq\t%r") && asm_ends_with_lit(prev, prev_len, ", %rax") &&
                        asm_starts_with_len(ct, ct_len, "\tmovq\t%rax, %r")) {
                        const char* src_r = prev + 6;
                        const char* comma = strchr(src_r, ',');
                        const char* dst_r = ct + 12;
                        if (comma && i + 1 < g_n_asm_lines && asm_is_inst_at(i + 1) &&
                            asm_overwrites_rax_purely(g_asm_lines[i + 1].text)) {
                            g_asm_lines[out - 1].text = asm_replace_fmt("\tmovq\t%.*s, %s", (int)(comma - src_r), src_r, dst_r);
                            changed = true;
                            continue;
                        }
                    }
                }

                // 7. movq $0, %rax -> xorl %eax, %eax (when flags not read)
                if (g_opt_level >= 2 &&
                    (i + 1 >= g_n_asm_lines || !asm_reads_flags(g_asm_lines[i + 1].text))) {
                    if (strcmp(ct, "\tmovq\t$0, %rax") == 0) {
                        cur.text = "\txorl\t%eax, %eax";
                        changed = true;
                    } else if (strcmp(ct, "\tmovq\t$0, %rcx") == 0) {
                        cur.text = "\txorl\t%ecx, %ecx";
                        changed = true;
                    } else if (strcmp(ct, "\tmovq\t$0, %rdx") == 0) {
                        cur.text = "\txorl\t%edx, %edx";
                        changed = true;
                    }
                }
                break;
            }

            default:
                break;
            }

            g_asm_lines[out++] = cur;
        }
        g_n_asm_lines = out;
        if (!changed) break;
    }
}


void codegen_rodata_reset(void) {
    g_n_strs = 0;
    for (int i = 0; i < STR_HASH_SZ; i++) g_str_hash[i] = -1;
    g_n_wstrs = 0;
    g_n_f64_consts = 0;
    g_n_f32_consts = 0;
    for (int i = 0; i < FP_HASH_SZ; i++) {
        g_f64_hash[i] = -1;
        g_f32_hash[i] = -1;
    }
}

void codegen_rodata_finish(void) {
    emit("\t.section .rodata");
    emit("\t.balign\t16");
    emit(".LCabsf:");
    emit("\t.long\t0x7fffffff,0x7fffffff,0x7fffffff,0x7fffffff");
    emit("\t.balign\t16");
    emit(".LCnegf:");
    emit("\t.long\t0x80000000,0x80000000,0x80000000,0x80000000");
    emit("\t.balign\t16");
    emit(".LCabsd:");
    emit("\t.quad\t0x7fffffffffffffff,0x7fffffffffffffff");
    for (int i = 0; i < g_n_f64_consts; i++) {
        emit("\t.balign\t8");
        emit(".LF%d:", g_f64_consts[i].id);
        emit("\t.quad\t0x%016" PRIx64, g_f64_consts[i].bits);
    }
    for (int i = 0; i < g_n_f32_consts; i++) {
        emit("\t.balign\t4");
        emit(".LFs%d:", g_f32_consts[i].id);
        emit("\t.long\t0x%08" PRIx32, g_f32_consts[i].bits);
    }
    for (int i = 0; i < g_n_strs; i++) emit_rodata_string(g_strs[i].id, g_strs[i].src, g_strs[i].length);
    for (int i = 0; i < g_n_wstrs; i++) emit_rodata_wstring(g_wstrs[i].id, g_wstrs[i].units, g_wstrs[i].n, g_wstrs[i].width);
    free(g_f64_consts); g_f64_consts = NULL; g_f64_const_cap = 0;
    free(g_f32_consts); g_f32_consts = NULL; g_f32_const_cap = 0;
    free(g_wstrs); g_wstrs = NULL; g_wstr_capacity = 0;
    free(g_strs); g_strs = NULL; g_str_capacity = 0;
}

