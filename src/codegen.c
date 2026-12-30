#include "codegen_internal.h"
#include "parse.h"
#include "sema.h"
#include "diag.h"
#include <string.h>
#include <stdlib.h>



// 構造体型ID解決(前方宣言 typedef は本体定義後に名前で引き直す)
int struct_id_of(Type* t) {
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

static char* g_out_buf;
static size_t g_out_len;
static size_t g_out_cap;
int g_opt_level;
int g_direct_asm;
bool g_discard_val;

static void out_grow_slow(size_t need) {
    size_t cap = g_out_cap ? g_out_cap * 2 : 262144;
    while (cap < g_out_len + need) cap *= 2;
    g_out_buf = xrealloc(g_out_buf, cap);
    g_out_cap = cap;
}

#define out_grow(need) do { \
    size_t _og_need = (need); \
    if (g_out_len + _og_need > g_out_cap) out_grow_slow(_og_need); \
} while (0)

#define out_bytes(s, n) do { \
    size_t _ob_n = (n); \
    out_grow(_ob_n + 1); \
    memcpy(g_out_buf + g_out_len, (s), _ob_n); \
    g_out_len += _ob_n; \
} while (0)

#define out_char(c) do { \
    if (g_out_len + 2 > g_out_cap) out_grow_slow(2); \
    g_out_buf[g_out_len++] = (c); \
} while (0)

static void out_u64(unsigned long long v) {
    char tmp[24];
    int n = 0;
    do {
        tmp[n++] = (char)('0' + (v % 10));
        v /= 10;
    } while (v);
    out_grow((size_t)n + 1);
    while (n > 0) g_out_buf[g_out_len++] = tmp[--n];
}

static void out_i64(long long v) {
    if (v < 0) {
        out_char('-');
        out_u64((unsigned long long)(-(v + 1)) + 1ULL);
    } else {
        out_u64((unsigned long long)v);
    }
}

static void out_hex64(unsigned long long v) {
    static const char hex[] = "0123456789abcdef";
    char tmp[20];
    int n = 0;
    do {
        tmp[n++] = hex[v & 15];
        v >>= 4;
    } while (v);
    out_grow((size_t)n + 1);
    while (n > 0) g_out_buf[g_out_len++] = tmp[--n];
}
int g_win64;
int g_win64_save_off;
static int g_noopt_depth;

void codegen_set_win64(int on) { g_win64 = on; }


AsmLine* g_asm_lines;
int g_n_asm_lines;
static int g_cap_asm_lines;
Arena g_peep_arena;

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

int g_label_count;
int g_str_count;
int g_sp_depth; // 一時 push で積んだバイト数(call の 16 バイト整列用)
Type* g_return_ty;
int g_incoming_frame_slot;
int g_sret_save_off;   // 戻り値が集成体の関数: %r10(sret ポインタ)の退避先 (0 = 対象外)
int g_va_save_off;    // 可変引数関数: レジスタ保存領域の %rbp オフセット (0 = 対象外)
int g_va_named_gp;    // 名前付き引数が使う GP レジスタ数
int g_va_named_flt;   // 名前付き引数が使う SSE レジスタ数
int g_va_named_stack; // 名前付き引数のうちスタック渡しの個数


void emit(const char* fmt, ...) {
    const char* fp = fmt;
    const char* first_nl = NULL;
    while (*fp && *fp != '%') {
        if (*fp == '\n' && !first_nl) first_nl = fp;
        fp++;
    }
    if (!*fp) {
        size_t len = (size_t)(fp - fmt);
        if (g_opt_level > 0) {
            if (!first_nl) {
                push_asm_line(fmt, (int)len);
            } else {
                const char* sp = fmt;
                const char* nl = first_nl;
                for (;;) {
                    push_asm_line(sp, (int)(nl - sp));
                    sp = nl + 1;
                    nl = strchr(sp, '\n');
                    if (!nl) {
                        push_asm_line(sp, (int)((fmt + len) - sp));
                        break;
                    }
                }
            }
            return;
        }
        if (g_direct_asm) {
            if (len < 512) {
                char lbuf[512];
                memcpy(lbuf, fmt, len + 1);
                asm_stream_text_line(lbuf);
            } else {
                g_out_len = 0;
                out_bytes(fmt, len);
                out_char('\0');
                asm_stream_text_line(g_out_buf);
                g_out_len = 0;
            }
            return;
        }
        out_bytes(fmt, len);
        out_char('\n');
        return;
    }
    va_list ap;
    size_t save_len = g_out_len;
    va_start(ap, fmt);
    const char* p = fmt;
    bool fallback = false;
    bool first_pct = true;
    while (*p) {
        const char* pct = first_pct ? fp : strchr(p, '%');
        first_pct = false;
        if (!pct) {
            out_bytes(p, strlen(p));
            break;
        }
        if (pct > p) out_bytes(p, (size_t)(pct - p));
        p = pct + 1;
        if (*p == '%') { out_char('%'); p++; }
        else if (*p == 's') {
            const char* s = va_arg(ap, const char*);
            if (!s) s = "(null)";
            out_bytes(s, strlen(s));
            p++;
        } else if (*p == 'd' || *p == 'i') {
            out_i64((long long)va_arg(ap, int));
            p++;
        } else if (*p == 'u') {
            out_u64((unsigned long long)va_arg(ap, unsigned int));
            p++;
        } else if (*p == 'x') {
            out_hex64((unsigned long long)va_arg(ap, unsigned int));
            p++;
        } else if (*p == 'c') {
            out_char((char)va_arg(ap, int));
            p++;
        } else if (*p == 'l' && p[1] == 'd') {
            out_i64((long long)va_arg(ap, long));
            p += 2;
        } else if (*p == 'l' && p[1] == 'u') {
            out_u64((unsigned long long)va_arg(ap, unsigned long));
            p += 2;
        } else if (*p == 'l' && p[1] == 'x') {
            out_hex64((unsigned long long)va_arg(ap, unsigned long));
            p += 2;
        } else if (*p == 'l' && p[1] == 'l' && p[2] == 'd') {
            out_i64(va_arg(ap, long long));
            p += 3;
        } else if (*p == 'l' && p[1] == 'l' && p[2] == 'u') {
            out_u64(va_arg(ap, unsigned long long));
            p += 3;
        } else if (*p == 'l' && p[1] == 'l' && p[2] == 'x') {
            out_hex64(va_arg(ap, unsigned long long));
            p += 3;
        } else {
            fallback = true;
            break;
        }
    }
    va_end(ap);
    if (fallback) {
        g_out_len = save_len;
        char stack_buf[512];
        va_start(ap, fmt);
        int n = vsnprintf(stack_buf, sizeof(stack_buf), fmt, ap);
        va_end(ap);
        if (n >= 0 && n < (int)sizeof(stack_buf)) {
            out_bytes(stack_buf, (size_t)n);
        } else if (n >= (int)sizeof(stack_buf)) {
            char* heap_buf = xmalloc((size_t)n + 1);
            va_start(ap, fmt);
            vsnprintf(heap_buf, (size_t)n + 1, fmt, ap);
            va_end(ap);
            out_bytes(heap_buf, (size_t)n);
            free(heap_buf);
        }
    }
    if (g_opt_level > 0) {
        out_grow(1);
        g_out_buf[g_out_len] = '\0';
        const char* sp = g_out_buf + save_len;
        const char* nl = memchr(sp, '\n', g_out_len - save_len);
        if (!nl) {
            push_asm_line(sp, (int)(g_out_len - save_len));
        } else {
            for (;;) {
                nl = strchr(sp, '\n');
                if (!nl) {
                    push_asm_line(sp, (int)strlen(sp));
                    break;
                }
                push_asm_line(sp, (int)(nl - sp));
                sp = nl + 1;
            }
        }
        g_out_len = save_len;
        return;
    }
    if (g_direct_asm) {
        out_grow(1);
        g_out_buf[g_out_len] = '\0';
        asm_stream_text_line(g_out_buf);
        g_out_len = 0;
        return;
    }
    out_char('\n');
}

int new_label(void) { return g_label_count++; }

void sp_push_rax(void) {
    if (g_direct_asm) { asm_stream_u8(0x50); g_sp_depth += 8; return; }
    emit("\tpushq\t%%rax"); g_sp_depth += 8;
}
void sp_push_reg(const char* r) { emit("\tpushq\t%%%s", r); g_sp_depth += 8; }
void sp_pop_reg(const char* r) {
    if (g_direct_asm && r[0] == 'r') {
        if (r[1] == 'a' && r[2] == 'x' && !r[3]) { asm_stream_u8(0x58); g_sp_depth -= 8; return; }
        if (r[1] == 'c' && r[2] == 'x' && !r[3]) { asm_stream_u8(0x59); g_sp_depth -= 8; return; }
        if (r[1] == 'd' && r[2] == 'x' && !r[3]) { asm_stream_u8(0x5a); g_sp_depth -= 8; return; }
        if (r[1] == 's' && r[2] == 'i' && !r[3]) { asm_stream_u8(0x5e); g_sp_depth -= 8; return; }
    }
    emit("\tpopq\t%%%s", r); g_sp_depth -= 8;
}
int sema_frame_size(void);

bool is_int_ty(Type* t) {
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

bool is_flt_ty(Type* t) { return t && (t->kind == T_HALF || t->kind == T_FLOAT || t->kind == T_DOUBLE || t->kind == T_LONGDOUBLE); }
// 引数の _Float16 は GPR で binary16 として渡す。
bool passes_in_xmm(Type* t) { return is_flt_ty(t) && t->kind != T_HALF && t->kind != T_LONGDOUBLE; }
// x86-64 SysV: long double は X87 クラス。引数は 16 バイトのスタック渡し、戻り値は %st(0)。
bool is_x87_ty(Type* t) { return t && t->kind == T_LONGDOUBLE; }
bool is_cplx_ty(Type* t) { return t && t->kind == T_COMPLEX; }
bool cplx_float_elem(Type* t) { return t && t->kind == T_COMPLEX && t->elem && t->elem->kind == T_FLOAT; }
bool cplx_ld_elem(Type* t) { return t && t->kind == T_COMPLEX && t->elem && t->elem->kind == T_LONGDOUBLE; }
int ty_size(Type* t) { return field_size_public(t); }

// 整数クラスの小さな集成体は %rax と %rdx で返す。
bool struct_ret_in_regs(Type* t) {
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

bool ty_is_signed(Type* t) { return t && t->is_signed; }

VarInfo* var_of(const char* name, int slot) {
    if (slot > 0) {
        VarInfo* v = sema_var_at(slot - 1);
        if (v) return v;
    }
    return sema_find_var(name);
}

// 静的記憶域のシンボル名(static ローカルは別名を持つ)
const char* sym_of(VarInfo* v, const char* name) {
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

const char* k_reg64[10] = { NULL, "rbx", "r12", "r13", "r14", "r15", "r10", "r11", "r8", "r9" };
const char* k_reg32[10] = { NULL, "ebx", "r12d", "r13d", "r14d", "r15d", "r10d", "r11d", "r8d", "r9d" };
const char* k_argreg6[6] = { "rdi", "rsi", "rdx", "rcx", "r8", "r9" };
const char* k_argreg32[6] = { "edi", "esi", "edx", "ecx", "r8d", "r9d" };
const char* k_win_argreg4[4] = { "rcx", "rdx", "r8", "r9" };
static const char* k_reg16[10] = { NULL, "bx", "r12w", "r13w", "r14w", "r15w", "r10w", "r11w", "r8w", "r9w" };
static const char* k_reg8[10]  = { NULL, "bl", "r12b", "r13b", "r14b", "r15b", "r10b", "r11b", "r8b", "r9b" };

static void emit_load_local_var(VarInfo* v, const char* dst64, const char* dst32) {
    Type* t = v->ty;
    bool sgn = ty_is_signed(t);
    int sz = ty_size(t);
    if (g_direct_asm && v->reg_id == 0) {
        if (dst64[0] == 'r' && dst64[1] == 'a' && dst64[2] == 'x' && !dst64[3]) {
            if (sz == 8) { asm_stream_disp_rbp(0x48, 0x8b, v->offset); return; }
            if (sz == 4 && sgn) { asm_stream_disp_rbp(0x48, 0x63, v->offset); return; }
            if (sz == 4 && !sgn) { asm_stream_disp_rbp(0, 0x8b, v->offset); return; }
        }
    }
    if (v->reg_id > 0) {
        int r = v->reg_id;
        switch (sz) {
        case 1: emit(sgn ? "\tmovsbq\t%%%s, %%%s" : "\tmovzbl\t%%%s, %%%s", k_reg8[r], sgn ? dst64 : dst32); break;
        case 2: emit(sgn ? "\tmovswq\t%%%s, %%%s" : "\tmovzwl\t%%%s, %%%s", k_reg16[r], sgn ? dst64 : dst32); break;
        case 4: emit(sgn ? "\tmovslq\t%%%s, %%%s" : "\tmovl\t%%%s, %%%s", k_reg32[r], sgn ? dst64 : dst32); break;
        default: emit("\tmovq\t%%%s, %%%s", k_reg64[r], dst64); break;
        }
        return;
    }
    switch (sz) {
    case 1: emit(sgn ? "\tmovsbq\t%d(%%rbp), %%%s" : "\tmovzbl\t%d(%%rbp), %%%s", v->offset, sgn ? dst64 : dst32); break;
    case 2: emit(sgn ? "\tmovswq\t%d(%%rbp), %%%s" : "\tmovzwl\t%d(%%rbp), %%%s", v->offset, sgn ? dst64 : dst32); break;
    case 4: emit(sgn ? "\tmovslq\t%d(%%rbp), %%%s" : "\tmovl\t%d(%%rbp), %%%s", v->offset, sgn ? dst64 : dst32); break;
    default: emit("\tmovq\t%d(%%rbp), %%%s", v->offset, dst64); break;
    }
}

void gen_addr_slot(const char* name, int slot) {
    VarInfo* v = var_of(name, slot);
    if (v && v->reg_id > 0) diag_fatal("internal: address taken of register variable '%s'", name);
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
        if (g_direct_asm) { asm_stream_disp_rbp(0x48, 0x8d, v->offset); return; }
        emit("\tleaq\t%d(%%rbp), %%rax", v->offset);
    }
}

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
        emit_load_local_var(v, "rax", "eax");
    }
    normalize_bitint(t, "rax");
}

// %rax に「値」を入れる(浮動小数は %xmm0 に)
// 格納先(%rax)を計算する。lvalue ならそのアドレス、代入は別途処理。
void gen_expr(Expr* e);      // 整数→%rax / 浮動→%xmm0 (型を見て分岐)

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
            if (m < n && !is_mem[m]) memcpy(reg[i], reg[m], 8);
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
void gen_expr_i128(Expr* e); // 128bit 整数→%rax(下位)/%rdx(上位)
void gen_expr_int(Expr* e);  // 整数として %rax
void gen_expr_flt(Expr* e);  // 浮動として %xmm0
void gen_expr_f32(Expr* e);  // 32bit float として %xmm0
VarInfo* fp_local_var(Expr* e, TypeKind kind);
bool fp_direct_operand(Expr* e, bool single, char* buf, size_t cap);
bool fp_operand_safe_across(Expr* op_expr, Expr* other_expr);
void gen_expr_ld(Expr* e);   // long double として %st(0) (80bit)
void gen_expr_cld(Expr* e);  // long double _Complex として一時領域のアドレスを %rax へ
void gen_cld_eq(Expr* e);    // long double _Complex の ==/!= 比較
void ld_to_rax_int(Type* t); // %st(0) -> %rax (0 方向丸め)
void gen_expr_cplx(Expr* e); // 複素数として %xmm0(実部) / %xmm1(虚部)
bool g_keep_st0;             // gen_call: long double 戻り値を %st(0) のまま残す

bool has_evaluated_array_bound(Type* type) {
    for (; type && type->kind == T_ARRAY; type = type->elem)
        if (type->vla_len && type->vla_len->vla_bound_slot) return true;
    return false;
}

void gen_array_size(Type* type, const char* reg) {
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

void gen_array_bounds(Type* type, const void* owner) {
    for (; type && !type->prototype && (type->kind == T_POINTER || type->kind == T_ARRAY); type = type->elem) {
        Expr* bound = type->vla_len;
        if (!bound || !bound->vla_bound_slot || bound->vla_bound_owner != owner) continue;
        VarInfo* slot = sema_var_at(bound->vla_bound_slot - 1);
        gen_expr_int(bound);
        emit("\tmovq\t%%rax, %d(%%rbp)", slot->offset);
    }
}

static bool expr_simple_imm32(Expr* e, long long* out);

int find_field_offset_rec(TypeDef* td, const char* name, int base_off) {
    extern Program g_program;
    if (!td || !name) return -1;
    for (int i = 0; i < td->n_fields; i++) {
        const char* fn = td->fields[i].name;
        if (fn && strcmp(fn, name) == 0) return base_off + td->fields[i].offset;
        if (fn && fn[0] == '\0') {
            Type* sub = td->fields[i].ty;
            if (sub && (sub->kind == T_STRUCT || sub->kind == T_UNION)) {
                int sidx = struct_id_of(sub);
                if (sidx >= 0 && sidx < g_program.n_type_defs) {
                    int found = find_field_offset_rec(&g_program.type_defs[sidx], name, base_off + td->fields[i].offset);
                    if (found >= 0) return found;
                }
            }
        }
    }
    return -1;
}

// %rax ← 値のアドレス (lvalue address)
void gen_addr(Expr* e) {
    g_discard_val = false;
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
        bool vla = has_evaluated_array_bound(element_type);
        long long imm_idx;
        if (!vla && expr_simple_imm32(e->u.index.index, &imm_idx)) {
            gen_expr_int(e->u.index.base);
            long long off = imm_idx * (long long)elem;
            if (off != 0) emit("\taddq\t$%lld, %%rax", off);
            return;
        }
        VarInfo* bv = simple_local_var(e->u.index.base);
        if (!vla && bv && (elem == 1 || elem == 2 || elem == 4 || elem == 8)) {
            gen_expr_int(e->u.index.index);
            const char* breg;
            if (bv->reg_id > 0) {
                breg = k_reg64[bv->reg_id];
            } else {
                emit("\tmovq\t%d(%%rbp), %%rcx", bv->offset);
                breg = "rcx";
            }
            if (elem == 1) emit("\tleaq\t(%%%s,%%rax), %%rax", breg);
            else emit("\tleaq\t(%%%s,%%rax,%d), %%rax", breg, elem);
            return;
        }
        gen_expr_int(e->u.index.index);
        emit("\tmovq\t%%rax, %%rcx");
        if (vla) {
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
                int off = find_field_offset_rec(&g_program.type_defs[idx], e->u.field.member, 0);
                if (off > 0) emit("\taddq\t$%d, %%rax", off);
                return;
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

void load_val_from_rax(Type* t) {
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

static void load_val_to_rax(Type* t) {
    if (t && (t->kind == T_HALF || is_flt_ty(t))) {
        load_val_from_rax(t);
        return;
    }
    int sz = ty_size(t);
    if (g_direct_asm && (!t || t->kind != T_BITINT)) {
        if (sz == 8) { static const unsigned char b[] = {0x48,0x8b,0x00}; asm_stream_bytes(b, 3); return; }
        if (sz == 4) {
            if (ty_is_signed(t)) { static const unsigned char b[] = {0x48,0x63,0x00}; asm_stream_bytes(b, 3); return; }
            else { static const unsigned char b[] = {0x8b,0x00}; asm_stream_bytes(b, 2); return; }
        }
    }
    switch (sz) {
    case 1: emit(ty_is_signed(t) ? "\tmovsbq\t(%%rax), %%rax" : "\tmovzbl\t(%%rax), %%eax"); break;
    case 2: emit(ty_is_signed(t) ? "\tmovswq\t(%%rax), %%rax" : "\tmovzwl\t(%%rax), %%eax"); break;
    case 4: emit(ty_is_signed(t) ? "\tmovslq\t(%%rax), %%rax" : "\tmovl\t(%%rax), %%eax"); break;
    default: emit("\tmovq\t(%%rax), %%rax"); break;
    }
    normalize_bitint(t, "rax");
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
void store_val_to_rax_addr(Type* t, const char* valreg) {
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

void convert_integer_rax(Type* type) {
    if (!is_integer_type(type) || (type->size == 8 && type->kind != T_BITINT)) return;
    if (g_direct_asm && type->kind != T_BOOL && type->kind != T_BITINT && type->size == 4) {
        if (type->is_signed) { static const unsigned char b[] = {0x48,0x63,0xc0}; asm_stream_bytes(b, 3); return; }
        else { static const unsigned char b[] = {0x89,0xc0}; asm_stream_bytes(b, 2); return; }
    }
    if (type->kind == T_BOOL) {
        emit("\ttestq\t%%rax, %%rax");
        emit("\tsetne\t%%al");
        emit("\tmovzbq\t%%al, %%rax");
        return;
    }
    if (type->kind == T_BITINT) {
        normalize_bitint(type, "rax");
        return;
    }
    switch (type->size) {
    case 1: emit(type->is_signed ? "\tmovsbq\t%%al, %%rax" : "\tmovzbl\t%%al, %%eax"); break;
    case 2: emit(type->is_signed ? "\tmovswq\t%%ax, %%rax" : "\tmovzwl\t%%ax, %%eax"); break;
    case 4: emit(type->is_signed ? "\tmovslq\t%%eax, %%rax" : "\tmovl\t%%eax, %%eax"); break;
    default: break;
    }
}

VarInfo* simple_local_var(Expr* e) {
    if (!e || e->kind != NK_IDENT) return NULL;
    VarInfo* v = var_of(e->u.ident.name, e->var_slot);
    if (!v || v->is_global || v->is_thread_local || v->fn) return NULL;
    Type* t = v->ty;
    if (!t || !is_int_ty(t) || is_i128_ty(t) || t->kind == T_BITINT || t->is_atomic) return NULL;
    return v;
}

void emit_store_local_rax(Type* t, int off) {
    int sz = ty_size(t);
    if (g_direct_asm) {
        if (sz == 8) { asm_stream_disp_rbp(0x48, 0x89, off); return; }
        if (sz == 4) { asm_stream_disp_rbp(0, 0x89, off); return; }
    }
    switch (sz) {
    case 1: emit("\tmovb\t%%al, %d(%%rbp)", off); break;
    case 2: emit("\tmovw\t%%ax, %d(%%rbp)", off); break;
    case 4: emit("\tmovl\t%%eax, %d(%%rbp)", off); break;
    default: emit("\tmovq\t%%rax, %d(%%rbp)", off); break;
    }
}

static void emit_store_local_var_rax(VarInfo* v) {
    if (v->reg_id > 0) {
        emit("\tmovq\t%%rax, %%%s", k_reg64[v->reg_id]);
        return;
    }
    emit_store_local_rax(v->ty, v->offset);
}

static void emit_load_local_rcx(VarInfo* v) {
    emit_load_local_var(v, "rcx", "ecx");
}

static bool expr_simple_imm32(Expr* e, long long* out) {
    if (!e) return false;
    if (e->kind == NK_INT) {
        long long v = e->u.int_v;
        if (v >= -2147483648LL && v <= 2147483647LL) { *out = v; return true; }
    } else if (e->kind == NK_CHAR) {
        *out = e->u.char_v;
        return true;
    }
    return false;
}

static void gen_bin_eval_lr(Expr* l, Expr* r) {
    long long imm;
    VarInfo* rv;
    if (expr_simple_imm32(r, &imm)) {
        gen_expr_int(l);
        if (g_direct_asm) asm_stream_mov_imm32_reg(1, (int)imm);
        else emit("\tmovq\t$%lld, %%rcx", imm);
    } else if ((rv = simple_local_var(r)) != NULL) {
        gen_expr_int(l);
        emit_load_local_rcx(rv);
    } else {
        gen_expr_int(l);
        sp_push_rax();
        gen_expr_int(r);
        emit("\tmovq\t%%rax, %%rcx");
        sp_pop_reg("rax");
    }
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

static const char* jcc_for(Op op, bool is_uns, bool invert) {
    if (invert) {
        switch (op) {
        case OP_EQ: op = OP_NE; break;
        case OP_NE: op = OP_EQ; break;
        case OP_LT: op = OP_GE; break;
        case OP_LE: op = OP_GT; break;
        case OP_GT: op = OP_LE; break;
        case OP_GE: op = OP_LT; break;
        default: break;
        }
    }
    switch (op) {
    case OP_EQ: return "je";
    case OP_NE: return "jne";
    case OP_LT: return is_uns ? "jb"  : "jl";
    case OP_LE: return is_uns ? "jbe" : "jle";
    case OP_GT: return is_uns ? "ja"  : "jg";
    case OP_GE: return is_uns ? "jae" : "jge";
    default:    return "je";
    }
}

static bool is_pointer_operand(Type* type);

static unsigned char jcc_code_for(Op op, bool is_uns, bool invert) {
    if (invert) {
        switch (op) {
        case OP_EQ: op = OP_NE; break;
        case OP_NE: op = OP_EQ; break;
        case OP_LT: op = OP_GE; break;
        case OP_LE: op = OP_GT; break;
        case OP_GT: op = OP_LE; break;
        case OP_GE: op = OP_LT; break;
        default: break;
        }
    }
    switch (op) {
    case OP_EQ: return 0x84;
    case OP_NE: return 0x85;
    case OP_LT: return is_uns ? 0x82 : 0x8c;
    case OP_LE: return is_uns ? 0x86 : 0x8e;
    case OP_GT: return is_uns ? 0x87 : 0x8f;
    case OP_GE: return is_uns ? 0x83 : 0x8d;
    default:    return 0x84;
    }
}

static bool emit_int_cmp_flags(Expr* e, bool* uns_out) {
    Type* left_type = e->u.bin.l->ty;
    Type* right_type = e->u.bin.r->ty;
    if (is_i128_ty(left_type) || is_i128_ty(right_type)) return false;
    if (is_cplx_ty(left_type) || is_cplx_ty(right_type)) return false;
    if (is_flt_ty(left_type) || is_flt_ty(right_type)) return false;
    bool uns = is_pointer_operand(left_type) || is_pointer_operand(right_type) ||
               (left_type && !left_type->is_signed) ||
               (right_type && !right_type->is_signed);
    Type* converted = e->u.bin.arithmetic_ty;
    bool no_bitint = !converted || converted->kind != T_BITINT;
    long long imm;
    VarInfo* lv = simple_local_var(e->u.bin.l);
    VarInfo* rv = simple_local_var(e->u.bin.r);
    // 1. レジスタ割り当て済みローカル変数 vs 即値 (1命令)
    if (!g_direct_asm && no_bitint && lv && lv->reg_id > 0 && expr_simple_imm32(e->u.bin.r, &imm)) {
        if (converted) uns = !converted->is_signed;
        int lsz = ty_size(lv->ty);
        if (lsz == 8 && (!converted || converted->kind != T_UINT)) {
            emit("\tcmpq\t$%lld, %%%s", imm, k_reg64[lv->reg_id]);
            *uns_out = uns;
            return true;
        }
        if (lsz == 4 && ty_is_signed(lv->ty) && !uns && (!converted || converted->kind != T_UINT)) {
            emit("\tcmpl\t$%lld, %%%s", imm, k_reg32[lv->reg_id]);
            *uns_out = false;
            return true;
        }
        if (lsz == 4 && !ty_is_signed(lv->ty) && uns && imm >= 0 && imm <= 2147483647LL &&
            converted && converted->kind == T_UINT) {
            emit("\tcmpl\t$%lld, %%%s", imm, k_reg32[lv->reg_id]);
            *uns_out = true;
            return true;
        }
    }
    // 2. レジスタ割り当て済みローカル変数 vs ローカル変数 (1命令)
    if (!g_direct_asm && no_bitint && lv && lv->reg_id > 0 && rv) {
        if (converted) uns = !converted->is_signed;
        int lsz = ty_size(lv->ty), rsz = ty_size(rv->ty);
        if (lsz == 8 && rsz == 8 && (!converted || converted->kind != T_UINT)) {
            if (rv->reg_id > 0) emit("\tcmpq\t%%%s, %%%s", k_reg64[rv->reg_id], k_reg64[lv->reg_id]);
            else emit("\tcmpq\t%d(%%rbp), %%%s", rv->offset, k_reg64[lv->reg_id]);
            *uns_out = uns;
            return true;
        }
        if (lsz == 4 && rsz == 4 && ty_is_signed(lv->ty) == ty_is_signed(rv->ty) &&
            (ty_is_signed(lv->ty) ? !uns : (uns && (!converted || converted->kind == T_UINT)))) {
            if (rv->reg_id > 0) emit("\tcmpl\t%%%s, %%%s", k_reg32[rv->reg_id], k_reg32[lv->reg_id]);
            else emit("\tcmpl\t%d(%%rbp), %%%s", rv->offset, k_reg32[lv->reg_id]);
            *uns_out = uns;
            return true;
        }
    }
    if ((!converted || (converted->kind != T_UINT && converted->kind != T_BITINT)) &&
        expr_simple_imm32(e->u.bin.r, &imm)) {
        gen_expr_int(e->u.bin.l);
        if (converted) uns = !converted->is_signed;
        if (g_direct_asm) asm_stream_cmp_imm32_rax((int32_t)imm);
        else emit("\tcmpq\t$%lld, %%rax", imm);
        *uns_out = uns;
        return true;
    }
    if (!g_direct_asm && no_bitint && rv && rv->reg_id > 0 && ty_size(rv->ty) == 8 &&
        (!converted || converted->kind != T_UINT)) {
        gen_expr_int(e->u.bin.l);
        if (converted) uns = !converted->is_signed;
        emit("\tcmpq\t%%%s, %%rax", k_reg64[rv->reg_id]);
        *uns_out = uns;
        return true;
    }
    gen_bin_eval_lr(e->u.bin.l, e->u.bin.r);
    if (converted) {
        if (converted->kind == T_UINT) {
            emit("\tmovl\t%%eax, %%eax");
            emit("\tmovl\t%%ecx, %%ecx");
        }
        normalize_bitint(converted, "rax");
        normalize_bitint(converted, "rcx");
        uns = !converted->is_signed;
    }
    if (g_direct_asm) { static const unsigned char b[] = {0x48,0x39,0xc8}; asm_stream_bytes(b, 3); }
    else emit("\tcmpq\t%%rcx, %%rax");
    *uns_out = uns;
    return true;
}

// %rax = 左, %rcx = 右 の二項演算(結果は %rax)
static void arith_bin_op(Op plain, Type* res_ty) {
    bool uns = res_ty && !ty_is_signed(res_ty);
    switch (plain) {
    case OP_ADD:
        if (g_direct_asm) { static const unsigned char b[] = {0x48,0x01,0xc8}; asm_stream_bytes(b, 3); break; }
        emit("\taddq\t%%rcx, %%rax"); break;
    case OP_SUB:
        if (g_direct_asm) { static const unsigned char b[] = {0x48,0x29,0xc8}; asm_stream_bytes(b, 3); break; }
        emit("\tsubq\t%%rcx, %%rax"); break;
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

void gen_call(Expr* e) {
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
    if (fn->kind == NK_IDENT && n == 3 &&
        (strcmp(fn->u.ident.name, "__builtin_add_overflow") == 0 ||
         strcmp(fn->u.ident.name, "__builtin_sub_overflow") == 0 ||
         strcmp(fn->u.ident.name, "__builtin_mul_overflow") == 0)) {
        const char* name = fn->u.ident.name;
        bool is_add = name[10] == 'a';
        bool is_sub = name[10] == 's';
        Type* res_ty = e->u.call.args[2]->ty;
        Type* elem = (res_ty && res_ty->kind == T_POINTER && res_ty->elem) ? res_ty->elem : NULL;
        bool is_signed = !elem || ty_is_signed(elem);
        int sz = elem ? ty_size(elem) : 8;
        gen_expr_int(e->u.call.args[0]);
        sp_push_rax();
        gen_expr_int(e->u.call.args[1]);
        sp_push_rax();
        gen_expr_int(e->u.call.args[2]);   // %rax = dst ptr
        emit("\tmovq\t%%rax, %%rdx");
        sp_pop_reg("rcx");                 // %rcx = b
        sp_pop_reg("rax");                 // %rax = a
        if (is_add) emit("\taddq\t%%rcx, %%rax");
        else if (is_sub) emit("\tsubq\t%%rcx, %%rax");
        else emit("\timulq\t%%rcx, %%rax");
        emit(is_signed ? "\tseto\t%%cl" : "\tsetc\t%%cl");
        if (sz == 4) emit("\tmovl\t%%eax, (%%rdx)");
        else if (sz == 2) emit("\tmovw\t%%ax, (%%rdx)");
        else if (sz == 1) emit("\tmovb\t%%al, (%%rdx)");
        else emit("\tmovq\t%%rax, (%%rdx)");
        emit("\tmovzbl\t%%cl, %%eax");
        return;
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
    bool save_keep_f32 = g_keep_f32;
    g_keep_f32 = false;
    if (!g_win64 && g_opt_level >= 2 && !indirect && n == 1) {
        const char* callee = fn->u.ident.name;
        Expr* a0 = e->u.call.args[0];
        bool is_fabsf = (strcmp(callee, "fabsf") == 0 && e->ty && e->ty->kind == T_FLOAT);
        bool is_fabs = (strcmp(callee, "fabs") == 0 && e->ty && e->ty->kind == T_DOUBLE);
        bool is_sqrtf = (strcmp(callee, "sqrtf") == 0 && e->ty && e->ty->kind == T_FLOAT);
        bool is_sqrt = (strcmp(callee, "sqrt") == 0 && e->ty && e->ty->kind == T_DOUBLE);
        if ((is_fabsf || is_fabs || is_sqrtf || is_sqrt) &&
            a0 && a0->ty && !is_cplx_ty(a0->ty) && !is_i128_ty(a0->ty) &&
            (e->u.call.n_parameters == 0 ||
             (e->u.call.parameter_types[0] &&
              e->u.call.parameter_types[0]->kind == ((is_fabsf || is_sqrtf) ? T_FLOAT : T_DOUBLE)))) {
            if (is_fabsf) {
                gen_expr_f32(a0);
                emit("\tandps\t.LCabsf(%%rip), %%xmm0");
                if (!save_keep_f32) emit("\tcvtss2sd\t%%xmm0, %%xmm0");
                g_keep_f32 = save_keep_f32;
                return;
            }
            if (is_fabs) {
                gen_expr_flt(a0);
                emit("\tandpd\t.LCabsd(%%rip), %%xmm0");
                g_keep_f32 = save_keep_f32;
                return;
            }
            if (is_sqrtf) {
                int l_libm = new_label(), l_done = new_label();
                int pad = (g_sp_depth % 16) != 0 ? 8 : 0;
                gen_expr_f32(a0);
                emit("\txorps\t%%xmm1, %%xmm1");
                emit("\tucomiss\t%%xmm1, %%xmm0");
                emit("\tjb\t.L%d", l_libm);
                emit("\tsqrtss\t%%xmm0, %%xmm0");
                emit("\tjmp\t.L%d", l_done);
                emit(".L%d:", l_libm);
                if (pad) emit("\tsubq\t$8, %%rsp");
                emit(g_pic ? "\tcall\tsqrtf@PLT" : "\tcall\tsqrtf");
                if (pad) emit("\taddq\t$8, %%rsp");
                emit(".L%d:", l_done);
                if (!save_keep_f32) emit("\tcvtss2sd\t%%xmm0, %%xmm0");
                g_keep_f32 = save_keep_f32;
                return;
            }
            if (is_sqrt) {
                int l_libm = new_label(), l_done = new_label();
                int pad = (g_sp_depth % 16) != 0 ? 8 : 0;
                gen_expr_flt(a0);
                emit("\txorpd\t%%xmm1, %%xmm1");
                emit("\tucomisd\t%%xmm1, %%xmm0");
                emit("\tjb\t.L%d", l_libm);
                emit("\tsqrtsd\t%%xmm0, %%xmm0");
                emit("\tjmp\t.L%d", l_done);
                emit(".L%d:", l_libm);
                if (pad) emit("\tsubq\t$8, %%rsp");
                emit(g_pic ? "\tcall\tsqrt@PLT" : "\tcall\tsqrt");
                if (pad) emit("\taddq\t$8, %%rsp");
                emit(".L%d:", l_done);
                g_keep_f32 = save_keep_f32;
                return;
            }
        }
    }
    // Fast path for direct SysV calls with 0-2 simple integer/pointer args
    if (!g_win64 && !indirect && n <= 2 &&
        (!e->ty || (e->ty->kind != T_STRUCT && e->ty->kind != T_UNION &&
                    e->ty->kind != T_FLOAT && e->ty->kind != T_LONGDOUBLE && !is_cplx_ty(e->ty)))) {
        const char* callee = fn->u.ident.name;
        if (strncmp(callee, "__builtin_", 10) != 0) {
            bool simple_args = true;
            for (int i = 0; i < n; i++) {
                Type* t = i < e->u.call.n_parameters ? e->u.call.parameter_types[i] : e->u.call.args[i]->ty;
                argument_types[i] = t;
                if (t && (!is_int_ty(t) || is_i128_ty(t))) { simple_args = false; break; }
            }
            FuncInfo* cfi = sema_find_func(callee);
            bool need_al = !cfi || cfi->variadic || (cfi->declaration && cfi->declaration->no_prototype);
            bool aligned = (g_sp_depth & 15) == 0;
            if (simple_args && n == 0 && aligned) {
                if (g_direct_asm && !g_pic) {
                    if (need_al) { static const unsigned char z[] = {0xb8,0,0,0,0}; asm_stream_bytes(z, 5); }
                    asm_stream_call_sym(callee);
                    return;
                }
                if (need_al) emit("\tmovl\t$0, %%eax");
                emit(g_pic ? "\tcall\t%s@PLT" : "\tcall\t%s", callee);
                return;
            }
            if (simple_args && n == 1) {
                Expr* a0 = e->u.call.args[0];
                bool p0_int32 = !g_direct_asm && g_opt_level >= 2 && !need_al &&
                                0 < e->u.call.n_parameters && argument_types[0] &&
                                (argument_types[0]->kind == T_INT || argument_types[0]->kind == T_UINT);
                if (p0_int32) {
                    long long imm;
                    if (a0->kind == NK_BIN && (a0->u.bin.op == OP_ADD || a0->u.bin.op == OP_SUB)) {
                        VarInfo* av = simple_local_var(a0->u.bin.l);
                        if (av && av->reg_id > 0 && ty_size(av->ty) == 4 && ty_is_signed(av->ty) &&
                            a0->ty && ty_size(a0->ty) == 4 && ty_is_signed(a0->ty) &&
                            (!a0->u.bin.arithmetic_ty ||
                             (a0->u.bin.arithmetic_ty->kind != T_UINT &&
                              a0->u.bin.arithmetic_ty->kind != T_BITINT &&
                              !is_flt_ty(a0->u.bin.arithmetic_ty))) &&
                            expr_simple_imm32(a0->u.bin.r, &imm)) {
                            long long delta = (a0->u.bin.op == OP_ADD) ? imm : -imm;
                            if (delta >= -2147483648LL && delta <= 2147483647LL) {
                                if (!aligned) { emit("\tsubq\t$8, %%rsp"); g_sp_depth += 8; }
                                if (delta == 0) emit("\tmovl\t%%%s, %%edi", k_reg32[av->reg_id]);
                                else emit("\tleal\t%lld(%%%s), %%edi", delta, k_reg64[av->reg_id]);
                                emit(g_pic ? "\tcall\t%s@PLT" : "\tcall\t%s", callee);
                                if (!aligned) { emit("\taddq\t$8, %%rsp"); g_sp_depth -= 8; }
                                return;
                            }
                        }
                    }
                    VarInfo* av = simple_local_var(a0);
                    if (av && av->reg_id > 0 && ty_size(av->ty) == 4 && av->ty->kind != T_BOOL) {
                        if (!aligned) { emit("\tsubq\t$8, %%rsp"); g_sp_depth += 8; }
                        emit("\tmovl\t%%%s, %%edi", k_reg32[av->reg_id]);
                        emit(g_pic ? "\tcall\t%s@PLT" : "\tcall\t%s", callee);
                        if (!aligned) { emit("\taddq\t$8, %%rsp"); g_sp_depth -= 8; }
                        return;
                    }
                    if (expr_simple_imm32(a0, &imm)) {
                        if (!aligned) { emit("\tsubq\t$8, %%rsp"); g_sp_depth += 8; }
                        emit("\tmovl\t$%lld, %%edi", imm);
                        emit(g_pic ? "\tcall\t%s@PLT" : "\tcall\t%s", callee);
                        if (!aligned) { emit("\taddq\t$8, %%rsp"); g_sp_depth -= 8; }
                        return;
                    }
                    if (!a0->ty || (!is_flt_ty(a0->ty) && !is_i128_ty(a0->ty) && !is_cplx_ty(a0->ty)))
                        gen_expr_int(a0);
                    else
                        gen_integer_conversion(a0, argument_types[0]);
                    if (!aligned) { emit("\tsubq\t$8, %%rsp"); g_sp_depth += 8; }
                    emit("\tmovl\t%%eax, %%edi");
                    emit(g_pic ? "\tcall\t%s@PLT" : "\tcall\t%s", callee);
                    if (!aligned) { emit("\taddq\t$8, %%rsp"); g_sp_depth -= 8; }
                    return;
                }
                gen_integer_conversion(a0, argument_types[0]);
                if (!aligned) { emit("\tsubq\t$8, %%rsp"); g_sp_depth += 8; }
                if (g_direct_asm && !g_pic) {
                    static const unsigned char m[] = {0x48,0x89,0xc7};
                    asm_stream_bytes(m, 3);
                    if (need_al) { static const unsigned char z[] = {0xb8,0,0,0,0}; asm_stream_bytes(z, 5); }
                    asm_stream_call_sym(callee);
                } else {
                    emit("\tmovq\t%%rax, %%rdi");
                    if (need_al) emit("\tmovl\t$0, %%eax");
                    emit(g_pic ? "\tcall\t%s@PLT" : "\tcall\t%s", callee);
                }
                if (!aligned) { emit("\taddq\t$8, %%rsp"); g_sp_depth -= 8; }
                return;
            }
            if (simple_args && n == 2 && aligned) {
                Expr* a0 = e->u.call.args[0];
                Expr* a1 = e->u.call.args[1];
                bool proto2 = !g_direct_asm && g_opt_level >= 2 && !need_al && e->u.call.n_parameters >= 2;
                bool p0_int32 = proto2 && argument_types[0] &&
                                (argument_types[0]->kind == T_INT || argument_types[0]->kind == T_UINT);
                bool p1_int32 = proto2 && argument_types[1] &&
                                (argument_types[1]->kind == T_INT || argument_types[1]->kind == T_UINT);
                long long imm1;
                VarInfo* v1 = simple_local_var(a1);
                if (expr_simple_imm32(a1, &imm1) && (!argument_types[1] || argument_types[1]->kind != T_BOOL)) {
                    if (p0_int32 && (!a0->ty || (!is_flt_ty(a0->ty) && !is_i128_ty(a0->ty) && !is_cplx_ty(a0->ty))))
                        gen_expr_int(a0);
                    else
                        gen_integer_conversion(a0, argument_types[0]);
                    if (g_direct_asm && !g_pic) {
                        static const unsigned char m1[] = {0x48,0x89,0xc7};
                        asm_stream_bytes(m1, 3);
                        asm_stream_mov_imm32_reg(6, (int32_t)imm1);
                        if (need_al) { static const unsigned char z[] = {0xb8,0,0,0,0}; asm_stream_bytes(z, 5); }
                        asm_stream_call_sym(callee);
                        return;
                    }
                    emit(p0_int32 ? "\tmovl\t%%eax, %%edi" : "\tmovq\t%%rax, %%rdi");
                    emit(p1_int32 ? "\tmovl\t$%lld, %%esi" : "\tmovq\t$%lld, %%rsi", imm1);
                    if (need_al) emit("\tmovl\t$0, %%eax");
                    emit(g_pic ? "\tcall\t%s@PLT" : "\tcall\t%s", callee);
                    return;
                }
                if (v1 && (!argument_types[1] || (argument_types[1]->kind == v1->ty->kind && argument_types[1]->size == v1->ty->size && argument_types[1]->is_signed == v1->ty->is_signed))) {
                    if (p0_int32 && (!a0->ty || (!is_flt_ty(a0->ty) && !is_i128_ty(a0->ty) && !is_cplx_ty(a0->ty))))
                        gen_expr_int(a0);
                    else
                        gen_integer_conversion(a0, argument_types[0]);
                    emit(p0_int32 ? "\tmovl\t%%eax, %%edi" : "\tmovq\t%%rax, %%rdi");
                    if (p1_int32 && v1->reg_id > 0 && ty_size(v1->ty) == 4)
                        emit("\tmovl\t%%%s, %%esi", k_reg32[v1->reg_id]);
                    else
                        emit_load_local_var(v1, "rsi", "esi");
                    if (need_al) emit("\tmovl\t$0, %%eax");
                    emit(g_pic ? "\tcall\t%s@PLT" : "\tcall\t%s", callee);
                    return;
                }
            }
        }
    }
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
    FuncInfo* gen_cfi = (!g_win64 && !g_direct_asm && g_opt_level >= 2 && !indirect && fn->kind == NK_IDENT)
                        ? sema_find_func(fn->u.ident.name) : NULL;
    bool proto_nonvar = gen_cfi && !gen_cfi->variadic &&
                        !(gen_cfi->declaration && gen_cfi->declaration->no_prototype);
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
            if (single && a->ty && a->ty->kind == T_FLOAT) {
                gen_expr_f32(a);
            } else {
                gen_real_operand(a, single);
                if (single) emit("\tcvtsd2ss\t%%xmm0, %%xmm0");
            }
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
            } else if (proto_nonvar && i < e->u.call.n_parameters && type &&
                       (type->kind == T_INT || type->kind == T_UINT) &&
                       (!a->ty || (!is_flt_ty(a->ty) && !is_i128_ty(a->ty) && !is_cplx_ty(a->ty)))) {
                gen_expr_int(a);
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
    for (int i = 0; i < n; i++) {
        int location = locations[i];
        if (location < 0) continue;
        if (g_win64) {
            if (is_i128_ty(argument_types[i])) {
                emit("\tmovq\t%d(%%rsp), %%%s", stage[i], k_win_argreg4[location]);
                emit("\tmovq\t%d(%%rsp), %%%s", stage[i] + 8, k_win_argreg4[location + 1]);
            } else if (passes_in_xmm(argument_types[i])) {
                emit("\tmovq\t%d(%%rsp), %%xmm%d", stage[i], location);
                emit("\tmovq\t%d(%%rsp), %%%s", stage[i], k_win_argreg4[location]);
            } else {
                emit("\tmovq\t%d(%%rsp), %%%s", stage[i], k_win_argreg4[location]);
            }
            continue;
        }
        if (is_i128_ty(argument_types[i])) {
            emit("\tmovq\t%d(%%rsp), %%%s", stage[i], k_argreg6[location]);
            emit("\tmovq\t%d(%%rsp), %%%s", stage[i] + 8, k_argreg6[location + 1]);
        } else if (passes_in_xmm(argument_types[i])) {
            emit("\tmovq\t%d(%%rsp), %%xmm%d", stage[i], location);
        } else if (proto_nonvar && i < e->u.call.n_parameters && argument_types[i] &&
                   (argument_types[i]->kind == T_INT || argument_types[i]->kind == T_UINT)) {
            emit("\tmovl\t%d(%%rsp), %%%s", stage[i], k_argreg32[location]);
        } else {
            emit("\tmovq\t%d(%%rsp), %%%s", stage[i], k_argreg6[location]);
        }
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
    } else if (e->ty && e->ty->kind == T_FLOAT && !save_keep_f32)
        emit("\tcvtss2sd\t%%xmm0, %%xmm0");
    g_keep_f32 = save_keep_f32;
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
void emit_bit_store_rdx(int S, int O, int W) {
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

void gen_real_operand(Expr* operand, bool single_precision) {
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

    if (single_precision && operand->ty && operand->ty->kind == T_FLOAT) {
        gen_expr_f32(operand);
        emit("\tcvtss2sd\t%%xmm0, %%xmm0");
        return;
    }
    if (!single_precision && operand->ty && operand->ty->kind == T_DOUBLE) {
        gen_expr_flt(operand);
        return;
    }
    gen_expr_flt(operand);
    if (single_precision || operand->ty->kind == T_FLOAT) {
        emit("\tcvtsd2ss\t%%xmm0, %%xmm0");
        emit("\tcvtss2sd\t%%xmm0, %%xmm0");
    }
}

static bool is_sse_fp_cmp(Expr* l, Expr* r) {
    if (!l || !r || !l->ty || !r->ty) return false;
    if (!is_flt_ty(l->ty) && !is_flt_ty(r->ty)) return false;
    if (is_cplx_ty(l->ty) || is_cplx_ty(r->ty)) return false;
    if (cplx_ld_elem(l->ty) || cplx_ld_elem(r->ty)) return false;
    if (is_i128_ty(l->ty) || is_i128_ty(r->ty)) return false;
    if (l->ty->kind == T_LONGDOUBLE || r->ty->kind == T_LONGDOUBLE) return false;
    if (l->ty->kind == T_HALF || r->ty->kind == T_HALF) return false;
    return true;
}

static void emit_sse_cmp_val(Expr* x, bool single) {
    if (single) gen_expr_f32(x);
    else gen_real_operand(x, false);
}

static void emit_sse_cmp_operands(Expr* left, Expr* right, Op op, bool single) {
    bool flip_for_order = (op == OP_LT || op == OP_LE);
    Expr* first = flip_for_order ? right : left;
    Expr* second = flip_for_order ? left : right;
    const char* cmp_mn = single ? "ucomiss" : "ucomisd";
    const char* mov_mn = single ? "movss" : "movsd";
    char opbuf[64];
    if (fp_direct_operand(second, single, opbuf, sizeof(opbuf)) &&
        fp_operand_safe_across(second, first)) {
        emit_sse_cmp_val(first, single);
        emit("\t%s\t%s, %%xmm0", cmp_mn, opbuf);
        return;
    }
    if (fp_direct_operand(first, single, opbuf, sizeof(opbuf)) &&
        fp_operand_safe_across(first, second)) {
        emit_sse_cmp_val(second, single);
        if (op == OP_EQ || op == OP_NE) {
            emit("\t%s\t%s, %%xmm0", cmp_mn, opbuf);
        } else {
            emit("\t%s\t%s, %%xmm1", mov_mn, opbuf);
            emit("\t%s\t%%xmm0, %%xmm1", cmp_mn);
        }
        return;
    }
    emit_sse_cmp_val(second, single);
    emit("\tsubq\t$16, %%rsp"); g_sp_depth += 16;
    emit("\t%s\t%%xmm0, (%%rsp)", mov_mn);
    emit_sse_cmp_val(first, single);
    emit("\t%s\t(%%rsp), %%xmm1", mov_mn);
    emit("\taddq\t$16, %%rsp"); g_sp_depth -= 16;
    emit("\t%s\t%%xmm1, %%xmm0", cmp_mn);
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
    Op op = e->u.bin.op;
    emit_sse_cmp_operands(left, right, op, single_precision);
    switch (op) {
    case OP_LT:
    case OP_GT:
        emit("\tseta\t%%al");
        break;
    case OP_LE:
    case OP_GE:
        emit("\tsetae\t%%al");
        break;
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
    default:
        emit("\txorl\t%%eax, %%eax");
        break;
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

void gen_truth(Expr* e) {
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

void gen_branch_if(Expr* e, int target, bool jump_if_true) {
    if (!e) return;
    if (e->kind == NK_TERNARY) {
        long long cval;
        if (eval_const_int(e->u.ternary.cond, &cval)) {
            gen_branch_if(cval ? e->u.ternary.then_ : e->u.ternary.else_, target, jump_if_true);
            return;
        }
    }
    if (e->kind == NK_UNARY && e->u.un.op == OP_NOT) {
        gen_branch_if(e->u.un.e, target, !jump_if_true);
        return;
    }
    if (e->kind == NK_BIN) {
        Op op = e->u.bin.op;
        if (op == OP_LOG_AND) {
            if (!jump_if_true) {
                gen_branch_if(e->u.bin.l, target, false);
                gen_branch_if(e->u.bin.r, target, false);
            } else {
                int skip = new_label();
                gen_branch_if(e->u.bin.l, skip, false);
                gen_branch_if(e->u.bin.r, target, true);
                emit(".L%d:", skip);
            }
            return;
        }
        if (op == OP_LOG_OR) {
            if (jump_if_true) {
                gen_branch_if(e->u.bin.l, target, true);
                gen_branch_if(e->u.bin.r, target, true);
            } else {
                int skip = new_label();
                gen_branch_if(e->u.bin.l, skip, true);
                gen_branch_if(e->u.bin.r, target, false);
                emit(".L%d:", skip);
            }
            return;
        }
        if (op == OP_EQ || op == OP_NE || op == OP_LT || op == OP_LE || op == OP_GT || op == OP_GE) {
            if (is_sse_fp_cmp(e->u.bin.l, e->u.bin.r)) {
                Expr* l = e->u.bin.l;
                Expr* r = e->u.bin.r;
                bool single = (l->ty->kind == T_FLOAT && r->ty->kind == T_FLOAT) ||
                              (l->ty->kind == T_FLOAT && is_integer_type(r->ty)) ||
                              (is_integer_type(l->ty) && r->ty->kind == T_FLOAT);
                emit_sse_cmp_operands(l, r, op, single);
                if (op == OP_LT || op == OP_GT) {
                    emit(jump_if_true ? "\tja\t.L%d" : "\tjbe\t.L%d", target);
                } else if (op == OP_LE || op == OP_GE) {
                    emit(jump_if_true ? "\tjae\t.L%d" : "\tjb\t.L%d", target);
                } else if (op == OP_EQ) {
                    if (jump_if_true) {
                        int skip = new_label();
                        emit("\tjp\t.L%d", skip);
                        emit("\tje\t.L%d", target);
                        emit(".L%d:", skip);
                    } else {
                        emit("\tjp\t.L%d", target);
                        emit("\tjne\t.L%d", target);
                    }
                } else {
                    if (jump_if_true) {
                        emit("\tjp\t.L%d", target);
                        emit("\tjne\t.L%d", target);
                    } else {
                        int skip = new_label();
                        emit("\tjp\t.L%d", skip);
                        emit("\tje\t.L%d", target);
                        emit(".L%d:", skip);
                    }
                }
                return;
            }
            bool uns = false;
            if (emit_int_cmp_flags(e, &uns)) {
                if (g_direct_asm) asm_stream_jmp_local(0x0f, jcc_code_for(op, uns, !jump_if_true), target);
                else emit("\t%s\t.L%d", jcc_for(op, uns, !jump_if_true), target);
                return;
            }
        }
    }
    if (!e->ty || (!is_i128_ty(e->ty) && !is_cplx_ty(e->ty) && !is_flt_ty(e->ty))) {
        if (!g_direct_asm && g_opt_level >= 2 && e->kind == NK_INDEX &&
            e->ty && is_int_ty(e->ty) && !is_i128_ty(e->ty) && e->ty->kind != T_BITINT &&
            e->ty->kind != T_POINTER && !e->ty->is_atomic && !(e->ty->qualifiers & QUAL_VOLATILE)) {
            int elem = ty_size(e->ty);
            VarInfo* bv = simple_local_var(e->u.index.base);
            VarInfo* iv = simple_local_var(e->u.index.index);
            if ((elem == 1 || elem == 4) && bv && bv->reg_id > 0 &&
                bv->ty && bv->ty->kind == T_POINTER &&
                !(bv->ty->qualifiers & QUAL_VOLATILE) &&
                (!bv->ty->elem || !(bv->ty->elem->qualifiers & QUAL_VOLATILE)) &&
                !has_evaluated_array_bound(bv->ty->elem) &&
                iv && iv->reg_id > 0 && iv->ty->kind != T_BOOL &&
                (ty_size(iv->ty) == 4 || ty_size(iv->ty) == 8)) {
                emit_load_local_var(iv, "rax", "eax");
                if (elem == 1) emit("\tcmpb\t$0, (%%%s,%%rax)", k_reg64[bv->reg_id]);
                else emit("\tcmpl\t$0, (%%%s,%%rax,4)", k_reg64[bv->reg_id]);
                emit(jump_if_true ? "\tjne\t.L%d" : "\tje\t.L%d", target);
                return;
            }
        }
        gen_expr_int(e);
        if (g_direct_asm) {
            static const unsigned char t[] = {0x48,0x85,0xc0};
            asm_stream_bytes(t, 3);
            asm_stream_jmp_local(0x0f, jump_if_true ? 0x85 : 0x84, target);
            return;
        }
        emit("\ttestq\t%%rax, %%rax");
        emit(jump_if_true ? "\tjne\t.L%d" : "\tje\t.L%d", target);
        return;
    }
    gen_truth(e);
    emit("\ttestq\t%%rax, %%rax");
    emit(jump_if_true ? "\tjne\t.L%d" : "\tje\t.L%d", target);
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

void gen_integer_conversion(Expr* operand, Type* target) {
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
    if (operand->ty && operand->ty->kind == T_FLOAT && target->kind != T_BOOL &&
        (ty_is_signed(target) || ty_size(target) < 8)) {
        gen_expr_f32(operand);
        if (ty_is_signed(target) && ty_size(target) <= 4)
            emit("\tcvttss2sil\t%%xmm0, %%eax");
        else
            emit("\tcvttss2siq\t%%xmm0, %%rax");
        convert_integer_rax(target);
        return;
    }
    gen_expr_flt(operand);
    gen_real_as_integer(target);
}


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

void gen_atomic_exchange(Expr* e) {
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
        load_val_to_rax(left->ty);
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

void gen_expr_int(Expr* e) {
    bool discard = g_discard_val;
    g_discard_val = false;
    if (e && e->ty && is_i128_ty(e->ty)) {   // 128bit 値は下位ワードだけを返す
        gen_expr_i128(e);
        return;
    }
    switch (e->kind) {
    case NK_INT:
        if (g_direct_asm && e->u.int_v >= -2147483648LL && e->u.int_v <= 2147483647LL) {
            asm_stream_mov_imm32_reg(0, (int32_t)e->u.int_v); return;
        }
        emit("\tmovq\t$%ld, %%rax", (long)e->u.int_v); return;
    case NK_CHAR:
        if (g_direct_asm) { asm_stream_mov_imm32_reg(0, (int32_t)e->u.char_v); return; }
        emit("\tmovq\t$%ld, %%rax", (long)e->u.char_v); return;
    case NK_BOOL:
        if (g_direct_asm) { asm_stream_mov_imm32_reg(0, 1); return; }
        emit("\tmovq\t$1, %%rax"); return;
    case NK_NULL:
        if (g_direct_asm) { asm_stream_mov_imm32_reg(0, 0); return; }
        emit("\tmovq\t$0, %%rax"); return;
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
        load_val_to_rax(ct);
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
            load_val_to_rax(e->ty);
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
            VarInfo* incv = simple_local_var(e->u.un.e);
            if (incv && e->ty && e->ty->kind != T_BOOL &&
                !(e->ty->kind == T_POINTER && has_evaluated_array_bound(e->ty->elem))) {
                int sz = ty_size(incv->ty);
                if (incv->reg_id > 0) {
                    if (post && !discard) emit_load_local_var(incv, "rax", "eax");
                    if (sz == 4) {
                        emit("\t%s\t$%d, %%%s", inc ? "addl" : "subl", step, k_reg32[incv->reg_id]);
                    } else {
                        emit("\t%s\t$%d, %%%s", inc ? "addq" : "subq", step, k_reg64[incv->reg_id]);
                    }
                    if (!post && !discard) emit_load_local_var(incv, "rax", "eax");
                    return;
                }
                if (sz == 4 || sz == 8) {
                    const char* opm = (sz == 4) ? (inc ? "addl" : "subl") : (inc ? "addq" : "subq");
                    if (post && !discard) emit_load_local_var(incv, "rax", "eax");
                    emit("\t%s\t$%d, %d(%%rbp)", opm, step, incv->offset);
                    if (!post && !discard) emit_load_local_var(incv, "rax", "eax");
                    return;
                }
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
        // Fast direct SIB load for pointer-variable[index]
        Type* et = e->ty;
        VarInfo* bv = simple_local_var(e->u.index.base);
        if (bv && et && is_int_ty(et) && !is_i128_ty(et) && et->kind != T_BITINT &&
            !has_evaluated_array_bound(e->u.index.base->ty ? e->u.index.base->ty->elem : NULL)) {
            int elem = ty_size(et);
            if (elem == 1 || elem == 2 || elem == 4 || elem == 8) {
                gen_expr_int(e->u.index.index);
                const char* breg;
                if (bv->reg_id > 0) breg = k_reg64[bv->reg_id];
                else { emit("\tmovq\t%d(%%rbp), %%rcx", bv->offset); breg = "rcx"; }
                bool sgn = ty_is_signed(et);
                if (elem == 1) emit(sgn ? "\tmovsbq\t(%%%s,%%rax), %%rax" : "\tmovzbl\t(%%%s,%%rax), %%eax", breg);
                else if (elem == 2) emit(sgn ? "\tmovswq\t(%%%s,%%rax,2), %%rax" : "\tmovzwl\t(%%%s,%%rax,2), %%eax", breg);
                else if (elem == 4) emit(sgn ? "\tmovslq\t(%%%s,%%rax,4), %%rax" : "\tmovl\t(%%%s,%%rax,4), %%eax", breg);
                else emit("\tmovq\t(%%%s,%%rax,8), %%rax", breg);
                return;
            }
        }
        gen_addr(e);
        load_val_to_rax(e->ty);
        return;
    }
    case NK_FIELD: {
        if (e->u.field.bit_width == 0 && e->ty && is_int_ty(e->ty) && !is_i128_ty(e->ty) && e->ty->kind != T_BITINT) {
            Type* bt = e->u.field.base->ty;
            VarInfo* bv = (bt && bt->kind == T_POINTER) ? simple_local_var(e->u.field.base) : NULL;
            if (bv && bt->elem && (bt->elem->kind == T_STRUCT || bt->elem->kind == T_UNION)) {
                int idx = struct_id_of(bt->elem);
                if (idx >= 0 && idx < g_program.n_type_defs) {
                    int foff = find_field_offset_rec(&g_program.type_defs[idx], e->u.field.member, 0);
                    if (foff >= 0) {
                        const char* breg;
                        if (bv->reg_id > 0) breg = k_reg64[bv->reg_id];
                        else { emit("\tmovq\t%d(%%rbp), %%rax", bv->offset); breg = "rax"; }
                        int sz = ty_size(e->ty);
                        bool sgn = ty_is_signed(e->ty);
                        if (foff == 0) {
                            switch (sz) {
                            case 1: emit(sgn ? "\tmovsbq\t(%%%s), %%rax" : "\tmovzbl\t(%%%s), %%eax", breg); break;
                            case 2: emit(sgn ? "\tmovswq\t(%%%s), %%rax" : "\tmovzwl\t(%%%s), %%eax", breg); break;
                            case 4: emit(sgn ? "\tmovslq\t(%%%s), %%rax" : "\tmovl\t(%%%s), %%eax", breg); break;
                            default: emit("\tmovq\t(%%%s), %%rax", breg); break;
                            }
                        } else {
                            switch (sz) {
                            case 1: emit(sgn ? "\tmovsbq\t%d(%%%s), %%rax" : "\tmovzbl\t%d(%%%s), %%eax", foff, breg); break;
                            case 2: emit(sgn ? "\tmovswq\t%d(%%%s), %%rax" : "\tmovzwl\t%d(%%%s), %%eax", foff, breg); break;
                            case 4: emit(sgn ? "\tmovslq\t%d(%%%s), %%rax" : "\tmovl\t%d(%%%s), %%eax", foff, breg); break;
                            default: emit("\tmovq\t%d(%%%s), %%rax", foff, breg); break;
                            }
                        }
                        return;
                    }
                }
            }
        }
        gen_addr(e);   // ビットフィールドでも格納単位アドレスが返る
        if (e->u.field.bit_width > 0) {
            emit_bit_load(e->u.field.bit_unit_sz, e->u.field.bit_off, e->u.field.bit_width, e->u.field.bit_signed);
            return;
        }
        if (e->ty && (e->ty->kind == T_ARRAY || e->ty->kind == T_STRUCT || e->ty->kind == T_UNION)) return;  // 配列/集成体はアドレス
        load_val_to_rax(e->ty);
        return;
    }
    case NK_TERNARY: {
        long long cval;
        if (eval_const_int(e->u.ternary.cond, &cval)) {
            gen_expr_int(cval ? e->u.ternary.then_ : e->u.ternary.else_);
            if (is_integer_type(e->u.ternary.then_->ty) && is_integer_type(e->u.ternary.else_->ty))
                convert_integer_rax(e->ty);
            return;
        }
        int l_true = new_label(), l_end = new_label();
        gen_branch_if(e->u.ternary.cond, l_true, false);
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
            VarInfo* clv = simple_local_var(e->u.bin.l);
            if (clv && clv->ty->kind != T_BOOL) {
                long long rimm;
                VarInfo* crv = simple_local_var(e->u.bin.r);
                if (clv->reg_id > 0 && clv->ty->kind != T_POINTER &&
                    (plain == OP_ADD || plain == OP_SUB || plain == OP_BIT_AND ||
                     plain == OP_BIT_OR || plain == OP_BIT_XOR) &&
                    (!e->u.bin.arithmetic_ty ||
                     (!is_flt_ty(e->u.bin.arithmetic_ty) && e->u.bin.arithmetic_ty->kind != T_BITINT &&
                      !is_i128_ty(e->u.bin.arithmetic_ty)))) {
                    int csz = ty_size(clv->ty);
                    if (csz == 8 && (plain == OP_ADD || plain == OP_SUB) &&
                        (!e->u.bin.arithmetic_ty || e->u.bin.arithmetic_ty->kind != T_UINT)) {
                        if (expr_simple_imm32(e->u.bin.r, &rimm)) {
                            emit(plain == OP_ADD ? "\taddq\t$%lld, %%%s" : "\tsubq\t$%lld, %%%s", rimm, k_reg64[clv->reg_id]);
                            if (!discard) emit("\tmovq\t%%%s, %%rax", k_reg64[clv->reg_id]);
                            return;
                        }
                        if (crv) {
                            emit_load_local_var(crv, "rax", "eax");
                            emit(plain == OP_ADD ? "\taddq\t%%rax, %%%s" : "\tsubq\t%%rax, %%%s", k_reg64[clv->reg_id]);
                            if (!discard) emit("\tmovq\t%%%s, %%rax", k_reg64[clv->reg_id]);
                            return;
                        }
                    }
                    if (!g_direct_asm && csz == 4 && (!e->u.bin.r->ty || !is_i128_ty(e->u.bin.r->ty))) {
                        const char* mnem = (plain == OP_ADD) ? "addl" :
                                           (plain == OP_SUB) ? "subl" :
                                           (plain == OP_BIT_AND) ? "andl" :
                                           (plain == OP_BIT_OR) ? "orl" : "xorl";
                        const char* d32 = k_reg32[clv->reg_id];
                        if (expr_simple_imm32(e->u.bin.r, &rimm)) {
                            emit("\t%s\t$%lld, %%%s", mnem, rimm, d32);
                        } else if (crv && crv->reg_id > 0 && ty_size(crv->ty) == 4) {
                            emit("\t%s\t%%%s, %%%s", mnem, k_reg32[crv->reg_id], d32);
                        } else {
                            gen_expr_int(e->u.bin.r);
                            emit("\t%s\t%%eax, %%%s", mnem, d32);
                        }
                        if (!discard) {
                            emit(ty_is_signed(clv->ty) ? "\tmovslq\t%%%s, %%rax" : "\tmovl\t%%%s, %%eax", d32);
                        }
                        return;
                    }
                }
                if (expr_simple_imm32(e->u.bin.r, &rimm)) {
                    emit("\tmovq\t$%lld, %%rcx", rimm);
                } else if (crv) {
                    emit_load_local_var(crv, "rcx", "ecx");
                } else {
                    gen_expr_int(e->u.bin.r);
                    emit("\tmovq\t%%rax, %%rcx");
                }
                emit_load_local_var(clv, "rax", "eax");
                if (e->ty && e->ty->kind == T_POINTER && (plain == OP_ADD || plain == OP_SUB))
                    gen_pointer_arithmetic(plain, e->u.bin.l->ty, e->u.bin.r->ty);
                else
                    gen_integer_arithmetic(e, plain, e->ty);
                convert_integer_rax(clv->ty);
                emit_store_local_var_rax(clv);
                return;
            }
            if ((plain == OP_ADD || plain == OP_SUB) && e->u.bin.l->ty &&
                is_int_ty(e->u.bin.l->ty) && !is_i128_ty(e->u.bin.l->ty) &&
                e->u.bin.l->ty->kind != T_BOOL && e->u.bin.l->ty->kind != T_BITINT &&
                e->u.bin.l->ty->kind != T_POINTER && !e->u.bin.l->ty->is_atomic &&
                (ty_size(e->u.bin.l->ty) == 4 || ty_size(e->u.bin.l->ty) == 8)) {
                int lsz = ty_size(e->u.bin.l->ty);
                gen_addr(e->u.bin.l);
                sp_push_rax();
                gen_expr_int(e->u.bin.r);
                sp_pop_reg("rcx");
                if (lsz == 4) {
                    emit(plain == OP_ADD ? "\taddl\t%%eax, (%%rcx)" : "\tsubl\t%%eax, (%%rcx)");
                    if (!discard) emit(ty_is_signed(e->u.bin.l->ty) ? "\tmovslq\t(%%rcx), %%rax" : "\tmovl\t(%%rcx), %%eax");
                } else {
                    emit(plain == OP_ADD ? "\taddq\t%%rax, (%%rcx)" : "\tsubq\t%%rax, (%%rcx)");
                    if (!discard) emit("\tmovq\t(%%rcx), %%rax");
                }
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
            VarInfo* lv = simple_local_var(e->u.bin.l);
            if (lv) {
                if (!g_direct_asm && lv->reg_id > 0 && ty_size(lv->ty) == 4 &&
                    lv->ty->kind != T_BOOL && lv->ty->kind != T_BITINT && !lv->ty->is_atomic) {
                    Expr* rhs = e->u.bin.r;
                    long long imm;
                    if (rhs->kind == NK_BIN && (rhs->u.bin.op == OP_ADD || rhs->u.bin.op == OP_SUB) &&
                        simple_local_var(rhs->u.bin.l) == lv && expr_simple_imm32(rhs->u.bin.r, &imm) &&
                        (!rhs->ty || (!is_flt_ty(rhs->ty) && !is_cplx_ty(rhs->ty) && !is_i128_ty(rhs->ty))) &&
                        (!rhs->u.bin.arithmetic_ty ||
                         (!is_flt_ty(rhs->u.bin.arithmetic_ty) && !is_cplx_ty(rhs->u.bin.arithmetic_ty) &&
                          rhs->u.bin.arithmetic_ty->kind != T_BITINT && !is_i128_ty(rhs->u.bin.arithmetic_ty)))) {
                        long long delta = (rhs->u.bin.op == OP_ADD) ? imm : -imm;
                        if (discard) {
                            emit(rhs->u.bin.op == OP_ADD ? "\taddl\t$%lld, %%%s" : "\tsubl\t$%lld, %%%s",
                                 imm, k_reg32[lv->reg_id]);
                            return;
                        }
                        if (delta >= -2147483648LL && delta <= 2147483647LL) {
                            if (delta != 0) emit("\tleal\t%lld(%%%s), %%%s", delta, k_reg64[lv->reg_id], k_reg32[lv->reg_id]);
                            emit(ty_is_signed(lv->ty) ? "\tmovslq\t%%%s, %%rax" : "\tmovl\t%%%s, %%eax",
                                 k_reg32[lv->reg_id]);
                            return;
                        }
                    }
                    if (discard && (!rhs->ty || (!is_flt_ty(rhs->ty) && !is_i128_ty(rhs->ty) && !is_cplx_ty(rhs->ty)))) {
                        if (expr_simple_imm32(rhs, &imm)) {
                            emit("\tmovl\t$%lld, %%%s", imm, k_reg32[lv->reg_id]);
                            return;
                        }
                        VarInfo* rv = simple_local_var(rhs);
                        if (rv && rv->reg_id > 0 && ty_size(rv->ty) == 4) {
                            emit("\tmovl\t%%%s, %%%s", k_reg32[rv->reg_id], k_reg32[lv->reg_id]);
                            return;
                        }
                        gen_expr_int(rhs);
                        emit("\tmovl\t%%eax, %%%s", k_reg32[lv->reg_id]);
                        return;
                    }
                }
                gen_integer_conversion(e->u.bin.r, lv->ty);
                emit_store_local_var_rax(lv);
                return;
            }
            Type* lt = e->u.bin.l->ty;
            long long rimm;
            if (lt && is_int_ty(lt) && !is_i128_ty(lt) && lt->kind != T_BOOL && lt->kind != T_BITINT && !lt->is_atomic) {
                if (expr_simple_imm32(e->u.bin.r, &rimm)) {
                    if (e->u.bin.l->kind == NK_INDEX) {
                        VarInfo* bv = simple_local_var(e->u.bin.l->u.index.base);
                        int elem = ty_size(lt);
                        if (bv && (elem == 1 || elem == 4 || elem == 8) &&
                            !has_evaluated_array_bound(e->u.bin.l->u.index.base->ty ? e->u.bin.l->u.index.base->ty->elem : NULL)) {
                            gen_expr_int(e->u.bin.l->u.index.index);
                            const char* breg;
                            if (bv->reg_id > 0) breg = k_reg64[bv->reg_id];
                            else { emit("\tmovq\t%d(%%rbp), %%rcx", bv->offset); breg = "rcx"; }
                            if (elem == 1) emit("\tmovb\t$%d, (%%%s,%%rax)", (int)(rimm & 0xff), breg);
                            else if (elem == 4) emit("\tmovl\t$%lld, (%%%s,%%rax,4)", rimm, breg);
                            else emit("\tmovq\t$%lld, (%%%s,%%rax,8)", rimm, breg);
                            if (!discard) emit("\tmovq\t$%lld, %%rax", rimm);
                            return;
                        }
                    }
                    gen_addr(e->u.bin.l);
                    emit("\tmovq\t$%lld, %%rdx", rimm);
                    store_val_to_rax_addr(lt, "rdx");
                    if (!discard) emit("\tmovq\t%%rdx, %%rax");
                    return;
                }
                VarInfo* rv = simple_local_var(e->u.bin.r);
                if (rv && rv->ty->kind == lt->kind && rv->ty->size == lt->size && rv->ty->is_signed == lt->is_signed) {
                    gen_addr(e->u.bin.l);
                    emit_load_local_var(rv, "rdx", "edx");
                    store_val_to_rax_addr(lt, "rdx");
                    if (!discard) emit("\tmovq\t%%rdx, %%rax");
                    return;
                }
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
            bool uns = false;
            emit_int_cmp_flags(e, &uns);
            emit("\t%s\t%%al", setcc_for(op, uns));
            emit("\tmovzbq\t%%al, %%rax");
            return;
        }
        // 通常の二項: 即値・可換入れ替えファストパス
        Type* left = e->u.bin.l->ty;
        Type* right = e->u.bin.r->ty;
        bool ptr_arith = (op == OP_ADD || op == OP_SUB) &&
                         (is_pointer_operand(left) || is_pointer_operand(right));
        if (!ptr_arith) {
            Type* converted = e->u.bin.arithmetic_ty;
            long long imm;
            bool ok_conv = !converted || (converted->kind != T_UINT && converted->kind != T_BITINT);
            bool uns_op = (converted ? !ty_is_signed(converted) : (e->ty && !ty_is_signed(e->ty)));
            if (ok_conv && expr_simple_imm32(e->u.bin.r, &imm)) {
                if (!g_direct_asm && (op == OP_ADD || op == OP_SUB)) {
                    VarInfo* lv_i = simple_local_var(e->u.bin.l);
                    long long delta = (op == OP_ADD) ? imm : -imm;
                    if (lv_i && lv_i->reg_id > 0 && delta >= -2147483648LL && delta <= 2147483647LL) {
                        int lsz = ty_size(lv_i->ty), rsz = ty_size(e->ty);
                        if (lsz == 8 && rsz == 8) {
                            emit("\tleaq\t%lld(%%%s), %%rax", delta, k_reg64[lv_i->reg_id]);
                            return;
                        }
                        if (lsz == 4 && rsz == 4 && ty_is_signed(e->ty)) {
                            emit("\tleal\t%lld(%%%s), %%eax", delta, k_reg64[lv_i->reg_id]);
                            emit("\tmovslq\t%%eax, %%rax");
                            return;
                        }
                    }
                }
                if (op == OP_MUL && imm > 0 && (imm & (imm - 1)) == 0) {
                    int sh = 0;
                    long long t = imm;
                    while (t > 1) { t >>= 1; sh++; }
                    gen_expr_int(e->u.bin.l);
                    if (sh > 0) emit("\tsalq\t$%d, %%rax", sh);
                    convert_integer_rax(e->ty);
                    return;
                }
                if (uns_op && (op == OP_DIV || op == OP_MOD) && imm > 0 && (imm & (imm - 1)) == 0 &&
                    (!converted || converted->kind != T_BITINT)) {
                    int sh = 0;
                    long long t = imm;
                    while (t > 1) { t >>= 1; sh++; }
                    gen_expr_int(e->u.bin.l);
                    if (op == OP_DIV) {
                        if (sh > 0) emit("\tshrq\t$%d, %%rax", sh);
                    } else {
                        emit("\tandq\t$%lld, %%rax", imm - 1);
                    }
                    convert_integer_rax(e->ty);
                    return;
                }
                if (op == OP_ADD || op == OP_SUB || op == OP_MUL ||
                    op == OP_BIT_AND || op == OP_BIT_OR || op == OP_BIT_XOR) {
                    gen_expr_int(e->u.bin.l);
                    if (op == OP_ADD) emit("\taddq\t$%lld, %%rax", imm);
                    else if (op == OP_SUB) emit("\tsubq\t$%lld, %%rax", imm);
                    else if (op == OP_MUL) emit("\timulq\t$%lld, %%rax, %%rax", imm);
                    else if (op == OP_BIT_AND) emit("\tandq\t$%lld, %%rax", imm);
                    else if (op == OP_BIT_OR) emit("\torq\t$%lld, %%rax", imm);
                    else emit("\txorq\t$%lld, %%rax", imm);
                    convert_integer_rax(e->ty);
                    return;
                } else if ((op == OP_SHL || op == OP_SHR) && imm >= 0 && imm < 64) {
                    gen_expr_int(e->u.bin.l);
                    if (op == OP_SHL) emit("\tsalq\t$%lld, %%rax", imm);
                    else emit(uns_op ? "\tshrq\t$%lld, %%rax" : "\tsarq\t$%lld, %%rax", imm);
                    convert_integer_rax(e->ty);
                    return;
                }
            }
            // レジスタ割り当て済み右辺との直接 ALU (movslq/movq %rcx 省略)
            if (!g_direct_asm && ok_conv &&
                (op == OP_ADD || op == OP_SUB || op == OP_MUL ||
                 op == OP_BIT_AND || op == OP_BIT_OR || op == OP_BIT_XOR)) {
                VarInfo* rv_reg = simple_local_var(e->u.bin.r);
                if (rv_reg && rv_reg->reg_id > 0) {
                    int rsz = ty_size(rv_reg->ty), esz = ty_size(e->ty);
                    if (rsz == 8 && esz == 8) {
                        gen_expr_int(e->u.bin.l);
                        const char* rr = k_reg64[rv_reg->reg_id];
                        if (op == OP_ADD) emit("\taddq\t%%%s, %%rax", rr);
                        else if (op == OP_SUB) emit("\tsubq\t%%%s, %%rax", rr);
                        else if (op == OP_MUL) emit("\timulq\t%%%s, %%rax", rr);
                        else if (op == OP_BIT_AND) emit("\tandq\t%%%s, %%rax", rr);
                        else if (op == OP_BIT_OR) emit("\torq\t%%%s, %%rax", rr);
                        else emit("\txorq\t%%%s, %%rax", rr);
                        return;
                    }
                    if (rsz == 4 && esz == 4) {
                        gen_expr_int(e->u.bin.l);
                        const char* rr = k_reg32[rv_reg->reg_id];
                        if (op == OP_ADD) emit("\taddl\t%%%s, %%eax", rr);
                        else if (op == OP_SUB) emit("\tsubl\t%%%s, %%eax", rr);
                        else if (op == OP_MUL) emit("\timull\t%%%s, %%eax", rr);
                        else if (op == OP_BIT_AND) emit("\tandl\t%%%s, %%eax", rr);
                        else if (op == OP_BIT_OR) emit("\torl\t%%%s, %%eax", rr);
                        else emit("\txorl\t%%%s, %%eax", rr);
                        convert_integer_rax(e->ty);
                        return;
                    }
                }
            }
            bool comm = (op == OP_ADD || op == OP_MUL || op == OP_BIT_AND || op == OP_BIT_OR || op == OP_BIT_XOR);
            if (comm && !expr_simple_imm32(e->u.bin.r, &imm) && !simple_local_var(e->u.bin.r)) {
                VarInfo* lv_c = simple_local_var(e->u.bin.l);
                if (expr_simple_imm32(e->u.bin.l, &imm)) {
                    gen_expr_int(e->u.bin.r);
                    emit("\tmovq\t$%lld, %%rcx", imm);
                    gen_integer_arithmetic(e, op, e->ty);
                    return;
                }
                if (lv_c) {
                    gen_expr_int(e->u.bin.r);
                    if (!g_direct_asm && ok_conv && lv_c->reg_id > 0) {
                        int lsz = ty_size(lv_c->ty), esz = ty_size(e->ty);
                        if (lsz == 8 && esz == 8) {
                            const char* lr = k_reg64[lv_c->reg_id];
                            if (op == OP_ADD) emit("\taddq\t%%%s, %%rax", lr);
                            else if (op == OP_MUL) emit("\timulq\t%%%s, %%rax", lr);
                            else if (op == OP_BIT_AND) emit("\tandq\t%%%s, %%rax", lr);
                            else if (op == OP_BIT_OR) emit("\torq\t%%%s, %%rax", lr);
                            else emit("\txorq\t%%%s, %%rax", lr);
                            return;
                        }
                        if (lsz == 4 && esz == 4) {
                            const char* lr = k_reg32[lv_c->reg_id];
                            if (op == OP_ADD) emit("\taddl\t%%%s, %%eax", lr);
                            else if (op == OP_MUL) emit("\timull\t%%%s, %%eax", lr);
                            else if (op == OP_BIT_AND) emit("\tandl\t%%%s, %%eax", lr);
                            else if (op == OP_BIT_OR) emit("\torl\t%%%s, %%eax", lr);
                            else emit("\txorl\t%%%s, %%eax", lr);
                            convert_integer_rax(e->ty);
                            return;
                        }
                    }
                    emit_load_local_var(lv_c, "rcx", "ecx");
                    gen_integer_arithmetic(e, op, e->ty);
                    return;
                }
            }
        }
        gen_bin_eval_lr(e->u.bin.l, e->u.bin.r);
        if (ptr_arith)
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

static void codegen_emit_body(Program* p) {
    g_n_asm_lines = 0;
    g_label_count = 0;
    g_str_count = 0;
    codegen_rodata_reset();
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
    codegen_rodata_finish();
}

int codegen_emit_obj(Program* p, const char* obj_path) {
    g_out_buf = NULL;
    g_out_len = 0;
    g_out_cap = 0;
    out_grow(4096);
    g_direct_asm = (g_opt_level <= 0);
    asm_stream_begin();
    codegen_emit_body(p);
    if (g_opt_level > 0) {
        peephole_optimize();
        char lbuf[512];
        for (int i = 0; i < g_n_asm_lines; i++) {
            const char* s = g_asm_lines[i].text;
            size_t l = strlen(s);
            if (l < sizeof(lbuf)) {
                memcpy(lbuf, s, l + 1);
                if (g_asm_lines[i].noopt)
                    asm_stream_text_line(lbuf);
                else
                    asm_stream_single_line(lbuf);
            } else {
                g_out_len = 0;
                out_bytes(s, l);
                out_char('\0');
                if (g_asm_lines[i].noopt)
                    asm_stream_text_line(g_out_buf);
                else
                    asm_stream_single_line(g_out_buf);
            }
        }
        arena_free(&g_peep_arena);
        free(g_asm_lines);
        g_asm_lines = NULL;
        g_n_asm_lines = 0;
        g_cap_asm_lines = 0;
    }
    g_direct_asm = 0;
    free(g_out_buf);
    g_out_buf = NULL;
    g_out_len = 0;
    g_out_cap = 0;
    int rc = asm_stream_finish(obj_path);
    return (rc != 0 || diag_errors()) ? -1 : 0;
}

int codegen_emit_mem(Program* p, char** out_buf, size_t* out_len) {
    g_out_buf = NULL;
    g_out_len = 0;
    g_out_cap = 0;
    out_grow(262144);
    g_direct_asm = 0;
    codegen_emit_body(p);
    if (g_opt_level > 0) {
        peephole_optimize();
        for (int i = 0; i < g_n_asm_lines; i++) {
            size_t l = strlen(g_asm_lines[i].text);
            out_bytes(g_asm_lines[i].text, l);
            out_char('\n');
        }
        arena_free(&g_peep_arena);
        free(g_asm_lines);
        g_asm_lines = NULL;
        g_n_asm_lines = 0;
        g_cap_asm_lines = 0;
    }
    out_grow(1);
    g_out_buf[g_out_len] = '\0';
    *out_buf = g_out_buf;
    *out_len = g_out_len;
    g_out_buf = NULL;
    g_out_len = 0;
    g_out_cap = 0;
    return diag_errors() ? -1 : 0;
}

int codegen_emit(Program* p, const char* asm_path) {
    char* buf = NULL;
    size_t len = 0;
    int rc = codegen_emit_mem(p, &buf, &len);
    if (rc != 0) { free(buf); return rc; }
    FILE* f = fopen(asm_path, "wb");
    if (!f) { free(buf); diag_fatal("cannot open %s", asm_path); return -1; }
    if (len > 0) fwrite(buf, 1, len, f);
    fclose(f);
    free(buf);
    return 0;
}
