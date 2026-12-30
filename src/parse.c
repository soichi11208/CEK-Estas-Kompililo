#include "parse_internal.h"
#include "diag.h"
#include "sema.h"
#include <string.h>
#include <stdio.h>
#include <inttypes.h>
#include <limits.h>
#include <errno.h>
#include <stdlib.h>

Lexer g_lx;
Token g_cur;

Program g_program;

static void program_init(void) { memset(&g_program, 0, sizeof(g_program)); }

bool g_constexpr_mode;
const char* g_current_func_name;   // 関数本体の解析中: __func__ 用
bool g_std_c23 = true;               // -std=c23 のとき true(C17 では C23 専用構文を拒否する)
// 入れ子の case/default を外側の switch に登録する状態。
int g_parse_switch_depth;      // switch の本体を解析中なら >0
bool g_in_switch_top;          // switch 本体の直下(case を直接解釈する位置)なら true
Stmt** g_pending_cases;        // 入れ子で現れた case ラベル
int g_n_pending_cases;
int g_case_label_no;           // .Lcase%d に使う独立番号

void switch_pending_add(Stmt* cs) {
    g_pending_cases = xrealloc(g_pending_cases, sizeof(Stmt*) * (size_t)(g_n_pending_cases + 1));
    g_pending_cases[g_n_pending_cases++] = cs;
}

bool eval_const_int(Expr* e, long long* out);

static void type_fix(Type* t) {
    switch (t->kind) {
    case T_VOID: t->size = 0; t->is_signed = false; break;
    case T_BOOL: t->size = 1; t->is_signed = false; break;
    case T_CHAR: case T_SCHAR: t->size = 1; t->is_signed = true; break;
    case T_UCHAR: t->size = 1; t->is_signed = false; break;
    case T_SHORT: t->size = 2; t->is_signed = true; break;
    case T_USHORT: t->size = 2; t->is_signed = false; break;
    case T_INT: t->size = 4; t->is_signed = true; break;
    case T_UINT: t->size = 4; t->is_signed = false; break;
    case T_LONG: t->size = 8; t->is_signed = true; break;
    case T_ULONG: t->size = 8; t->is_signed = false; break;
    case T_LLONG: t->size = 8; t->is_signed = true; break;
    case T_ULLONG: t->size = 8; t->is_signed = false; break;
    case T_FLOAT: t->size = 4; t->is_signed = true; break;
    case T_HALF: t->size = 2; t->is_signed = true; break;
    case T_DOUBLE: t->size = 8; t->is_signed = true; break;
    case T_LONGDOUBLE: t->size = 16; t->is_signed = true; break;
    case T_POINTER: t->size = 8; t->is_signed = false; break;
    case T_STRUCT: case T_UNION: t->size = 0; t->is_signed = false; break;
    case T_ENUM: t->size = 4; t->is_signed = true; break;
    default: t->size = 0; t->is_signed = false; break;
    }
}
Type* type_make(TypeKind kind) {
    Type* t = ast_calloc(1, sizeof(Type));
    t->kind = kind;
    type_fix(t);
    return t;
}
static Type* type_bitint(long long bits, bool is_unsigned, int line, int col) {
    if (bits < (is_unsigned ? 1 : 2) || bits > CEK_BITINT_MAXWIDTH) {
        diag_error(line, col, "_BitInt width must be between %d and %d",
                   is_unsigned ? 1 : 2, CEK_BITINT_MAXWIDTH);
        bits = 32;
    }
    Type* t = type_make(T_BITINT);
    t->is_signed = !is_unsigned;
    t->bit_width = (int)bits;
    t->size = bits <= 8 ? 1 : bits <= 16 ? 2 : bits <= 32 ? 4 : bits <= 64 ? 8 : 16;
    return t;
}

Type* type_ptr(Type* elem) {
    Type* p = type_make(T_POINTER);
    p->elem = elem;
    return p;
}

static Type* type_pointer_to(Type* base) {
    if (base && base->kind == T_FUNCTION) {
        Type* p = type_ptr(base->elem);
        p->prototype = base->prototype;
        return p;
    }
    return type_ptr(base);
}


static PtVarEntry* g_ptvars;
int g_n_ptvars;
static int g_cap_ptvars;
#define PTVAR_HASH_SZ 4096
static int g_ptvar_head[PTVAR_HASH_SZ];
static bool g_ptvar_hash_init;

static uint32_t ptvar_hash(const char* name, int len) {
    uint32_t h = 2166136261u;
    for (int i = 0; i < len; i++) {
        h ^= (unsigned char)name[i];
        h *= 16777619u;
    }
    return h & (PTVAR_HASH_SZ - 1);
}

static void ptvar_reset(void) {
    for (int i = 0; i < PTVAR_HASH_SZ; i++) g_ptvar_head[i] = -1;
    g_ptvar_hash_init = true;
    g_n_ptvars = 0;
}

void ptvar_truncate(int saved) {
    while (g_n_ptvars > saved) {
        g_n_ptvars--;
        g_ptvar_head[g_ptvars[g_n_ptvars].bucket] = g_ptvars[g_n_ptvars].prev_in_bucket;
    }
}

static void ptvar_add(const char* name, Type* ty) {
    if (!name || !ty) return;
    if (!g_ptvar_hash_init) ptvar_reset();
    if (g_n_ptvars >= g_cap_ptvars) {
        g_cap_ptvars = g_cap_ptvars ? g_cap_ptvars * 2 : 512;
        g_ptvars = xrealloc(g_ptvars, sizeof(PtVarEntry) * (size_t)g_cap_ptvars);
    }
    int idx = g_n_ptvars++;
    int len = (int)strlen(name);
    uint32_t b = ptvar_hash(name, len);
    PtVarEntry* entry = &g_ptvars[idx];
    entry->name = ast_strdup(name);
    entry->name_len = len;
    entry->ty = ty;
    entry->is_typedef = false;
    entry->enum_owner = NULL;
    entry->has_constant = false;
    entry->bucket = b;
    entry->prev_in_bucket = g_ptvar_head[b];
    g_ptvar_head[b] = idx;
}

PtVarEntry* ptvar_find(const char* name, int len) {
    if (!g_ptvar_hash_init) return NULL;
    uint32_t b = ptvar_hash(name, len);
    for (int i = g_ptvar_head[b]; i >= 0; i = g_ptvars[i].prev_in_bucket) {
        if (g_ptvars[i].name_len == len && memcmp(g_ptvars[i].name, name, (size_t)len) == 0)
            return &g_ptvars[i];
    }
    return NULL;
}

Type* ptvar_lookup(const char* name, int len) {
    PtVarEntry* entry = ptvar_find(name, len);
    return entry && !entry->is_typedef ? entry->ty : NULL;
}

static Type* typedef_lookup(const char* name, int len) {
    PtVarEntry* entry = ptvar_find(name, len);
    return entry && entry->is_typedef ? entry->ty : NULL;
}

static void typedef_reg(const char* name, Type* ty) {
    ptvar_add(name, ty);
    g_ptvars[g_n_ptvars - 1].is_typedef = true;
}

static int type_def_index(const char* name, TypeKind kind) {
    for (int i = 0; i < g_program.n_type_defs; i++) {
        if (g_program.type_defs[i].kind == kind
            && g_program.type_defs[i].name && strcmp(g_program.type_defs[i].name, name) == 0)
            return i;
    }
    return -1;
}

// タグの前方宣言と本体は同じ struct_id を共有する。
static int type_def_reserve(const char* name, TypeKind kind) {
    int existing = type_def_index(name, kind);
    if (existing >= 0) return existing;
    TypeDef td;
    memset(&td, 0, sizeof(td));
    td.kind = kind;
    td.name = strdup(name);
    g_program.type_defs = xrealloc(g_program.type_defs, sizeof(TypeDef) * (g_program.n_type_defs + 1));
    g_program.type_defs[g_program.n_type_defs] = td;
    return g_program.n_type_defs++;
}

bool check_punct_multi(const char* s) {
    if (g_cur.punct != 128 || g_cur.start[0] != s[0] || g_cur.start[1] != s[1]) return false;
    if (!s[2]) return g_cur.len == 2;
    return g_cur.len == 3 && g_cur.start[2] == s[2];
}
bool accept_punct_multi(const char* s) { if (check_punct_multi(s)) { next_token(); return true; } return false; }
// 構文エラー後の同期点(`;` `}` 文頭キーワード)までトークンを進める。
static bool is_sync_token(void) {
    if (check_punct(";") || check_punct("}")) return true;
    if (g_cur.kind != TK_IDENT) return false;
    return check_kw("return") || check_kw("case") || check_kw("default") || check_kw("do") || check_kw("else");
}
void expect_punct_fail(const char* s) {
    diag_error(g_cur.line, g_cur.col, "expected '%s', got '%.*s'", s, g_cur.len, g_cur.start);
    next_token();
    while (g_cur.kind != TK_EOF && !is_sync_token()) next_token();
}
void expect_punct_ch(unsigned char c, const char* s) { if (g_cur.punct == c) next_token(); else expect_punct_fail(s); }
void expect_punct_multi(const char* s) { if (check_punct_multi(s)) next_token(); else expect_punct_fail(s); }
char* eat_ident(void) {
    if (g_cur.kind != TK_IDENT) {
        diag_error(g_cur.line, g_cur.col, "expected identifier, got '%.*s'", tok_len(&g_cur), tok_text(&g_cur));
        next_token();
        return NULL;
    }
    char* n = ast_strndup(tok_text(&g_cur), g_cur.len);
    next_token();
    return n;
}
static bool accept_ident_name(char* out, int cap) {
    if (g_cur.kind != TK_IDENT) return false;
    if (g_cur.len >= cap) { diag_error(g_cur.line, g_cur.col, "identifier too long"); return false; }
    memcpy(out, tok_text(&g_cur), g_cur.len); out[g_cur.len] = '\0';
    next_token();
    return true;
}

Expr* mk_int(int64_t v, int line, int col) {
    Expr* e = ast_calloc(1, sizeof(Expr));
    e->kind = NK_INT; e->line = line; e->col = col; e->u.int_v = v;
    return e;
}
Expr* mk_float(double v, int line, int col) {
    Expr* e = ast_calloc(1, sizeof(Expr));
    e->kind = NK_FLOAT; e->line = line; e->col = col; e->u.float_v = v;
    return e;
}
Expr* mk_char(int64_t v, int line, int col) {
    Expr* e = ast_calloc(1, sizeof(Expr));
    e->kind = NK_CHAR; e->line = line; e->col = col; e->u.char_v = v;
    return e;
}
Expr* mk_str(char* v, int length, int line, int col) {
    Expr* e = ast_calloc(1, sizeof(Expr));
    e->kind = NK_STR; e->line = line; e->col = col; e->u.str.bytes = v; e->u.str.length = length;
    return e;
}
Expr* mk_ident(char* name, int line, int col) {
    Expr* e = ast_calloc(1, sizeof(Expr));
    e->kind = NK_IDENT; e->line = line; e->col = col; e->u.ident.name = name;
    return e;
}
Expr* mk_bin(Op op, Expr* l, Expr* r, int line, int col) {
    Expr* e = ast_calloc(1, sizeof(Expr));
    e->kind = NK_BIN; e->line = line; e->col = col;
    e->u.bin.op = op; e->u.bin.l = l; e->u.bin.r = r;
    return e;
}
Expr* mk_un(Op op, Expr* e, int line, int col) {
    Expr* out = ast_calloc(1, sizeof(Expr));
    out->kind = NK_UNARY; out->line = line; out->col = col;
    out->u.un.op = op; out->u.un.e = e;
    return out;
}
Expr* mk_call(Expr* fn, Expr** args, int n_args, int line, int col) {
    Expr* e = ast_calloc(1, sizeof(Expr));
    e->kind = NK_CALL; e->line = line; e->col = col;
    e->u.call.fn = fn; e->u.call.args = args; e->u.call.n_args = n_args;
    return e;
}
Expr* builtin_float_call(Expr* fn, int line, int col) {
    if (!fn || fn->kind != NK_IDENT) return NULL;
    const char* name = fn->u.ident.name;
    if (strncmp(name, "__builtin_", 10) != 0) return NULL;
    const char* k = name + 10;
    bool is_nan;
    int kind;
    if (strcmp(k, "nan") == 0 || strcmp(k, "nans") == 0) { is_nan = true; kind = T_DOUBLE; }
    else if (strcmp(k, "nanf") == 0 || strcmp(k, "nansf") == 0) { is_nan = true; kind = T_FLOAT; }
    else if (strcmp(k, "nanl") == 0 || strcmp(k, "nansl") == 0) { is_nan = true; kind = T_LONGDOUBLE; }
    else if (strcmp(k, "inf") == 0 || strcmp(k, "huge_val") == 0) { is_nan = false; kind = T_DOUBLE; }
    else if (strcmp(k, "inff") == 0 || strcmp(k, "huge_valf") == 0) { is_nan = false; kind = T_FLOAT; }
    else if (strcmp(k, "infl") == 0 || strcmp(k, "huge_vall") == 0) { is_nan = false; kind = T_LONGDOUBLE; }
    else return NULL;

    const char* spelling = is_nan ? "nan" : "inf";
    double dv = strtod(spelling, NULL);
    Expr* lit = mk_float(dv, line, col);
    lit->ty = type_make(kind);
    if (kind == T_LONGDOUBLE) lit->float_ld = strtold(spelling, NULL);
    return lit;
}

Expr* mk_index(Expr* base, Expr* index, int line, int col) {
    Expr* e = ast_calloc(1, sizeof(Expr));
    e->kind = NK_INDEX; e->line = line; e->col = col;
    e->u.index.base = base; e->u.index.index = index;
    return e;
}
Expr* mk_field(Expr* base, char* member, int line, int col) {
    Expr* e = ast_calloc(1, sizeof(Expr));
    e->kind = NK_FIELD; e->line = line; e->col = col;
    e->u.field.base = base; e->u.field.member = member;
    return e;
}
Expr* mk_cast(Type* ty, Expr* e, int line, int col) {
    Expr* out = ast_calloc(1, sizeof(Expr));
    out->kind = NK_CAST; out->line = line; out->col = col;
    out->cast_ty = ty; out->u.sizeof_e.e = e;
    return out;
}
Expr* mk_sizeof_type(Type* ty, int line, int col) {
    Expr* out = ast_calloc(1, sizeof(Expr));
    out->kind = NK_SIZEOF; out->line = line; out->col = col;
    out->cast_ty = ty;
    return out;
}
Expr* mk_sizeof_expr(Expr* e, int line, int col) {
    Expr* out = ast_calloc(1, sizeof(Expr));
    out->kind = NK_SIZEOF; out->line = line; out->col = col;
    out->u.sizeof_e.e = e;
    return out;
}
Expr* mk_ternary(Expr* cond, Expr* then_, Expr* else_, int line, int col) {
    Expr* e = ast_calloc(1, sizeof(Expr));
    e->kind = NK_TERNARY; e->line = line; e->col = col;
    e->u.ternary.cond = cond; e->u.ternary.then_ = then_; e->u.ternary.else_ = else_;
    return e;
}


static unsigned parse_cv_qualifiers(void);
static Type* parse_struct_type(TypeKind kind);
static Type* parse_struct_body(TypeKind kind, char* name);
static Type* parse_enum_type(void);

int parse_alignment_specifiers(int alignment) {
    skip_attributes();
    while (check_kw("alignas") || check_kw("_Alignas")) {
        int line = g_cur.line, col = g_cur.col;
        next_token();
        expect_punct("(");
        Lexer saved_lexer = g_lx;
        Token saved_token = g_cur;
        Type* type = parse_type_name();
        long long value = 0;
        if (type && check_punct(")")) {
            value = object_type_alignment(type);
            if (!value) diag_error(line, col, "'alignas' requires a complete object type");
        } else {
            g_lx = saved_lexer;
            g_cur = saved_token;
            Expr* expr = parse_ternary();
            if (!eval_const_int(expr, &value))
                diag_error(line, col, "'alignas' requires an integer constant expression");
        }
        expect_punct(")");
        if (value < 0 || value > 4096 || (value && (value & (value - 1))))
            diag_error(line, col, "unsupported alignment (expected zero or a power of two up to 4096)");
        else if (value > alignment)
            alignment = (int)value;
        skip_attributes();
    }
    return alignment;
}

static void compute_struct_layout(TypeDef* td);
static int field_align(Type* ty);
static bool parse_top_level(void);
static bool parse_global_decl_after_type(Type* t, bool is_static, bool is_extern, int line, int col, int alignment);


void parse_pointer_qualifiers(Type* pointer) {
    pointer->qualifiers = parse_cv_qualifiers();
    while (accept_kw("_Atomic")) {
        pointer->is_atomic = true;
        pointer->qualifiers |= parse_cv_qualifiers();
    }
}


static bool check_punct_next_is_rparen(void) {
    if (g_cur.kind != TK_IDENT) return false;
    Lexer save_lx = g_lx; Token save_cur = g_cur;
    next_token();
    bool r = check_punct(")");
    g_cur = save_cur; g_lx = save_lx;
    return r;
}

static int encode_utf8(char* out, unsigned unit) {
    if (unit <= 0x7f) {
        out[0] = (char)unit;
        return 1;
    }
    int bytes = unit <= 0x7ff ? 2 : unit <= 0xffff ? 3 : 4;
    for (int i = bytes - 1; i > 0; i--) {
        out[i] = (char)(0x80 | (unit & 0x3f));
        unit >>= 6;
    }
    unsigned prefix = bytes == 2 ? 0xc0 : bytes == 3 ? 0xe0 : 0xf0;
    out[0] = (char)(prefix | unit);
    return bytes;
}

unsigned* decode_wstring_token(const Token* tok, bool utf16, int* out_n) {
    const char* text = tok_text(tok);
    const char* q = text + (*text == '"' ? 1 : 2);
    const char* end = text + tok_len(tok) - 1;
    unsigned* out = xmalloc(sizeof(unsigned) * (size_t)(tok_len(tok) + 1));
    int count = 0;
    while (q < end) {
        int advance = 1;
        unsigned unit = 0;
        bool code_point = *q != '\\' || q[1] == 'u' || q[1] == 'U';
        if (*q != '\\') unit = decode_utf8(q, &advance);
        else if (code_point) {
            if (!decode_universal_character(q, end, &unit, &advance))
                diag_error(tok->line, tok->col, "invalid universal character name in string");
        } else {
            unit = (unsigned)unescape_char(q, &advance);
        }
        if (utf16 && unit > 0xffff) {
            if (!code_point) {
                diag_error(tok->line, tok->col, "escape does not fit in a UTF-16 code unit");
                unit = 0;
            } else {
                unit -= 0x10000;
                out[count++] = 0xd800 | (unit >> 10);
                unit = 0xdc00 | (unit & 0x3ff);
            }
        }
        out[count++] = unit;
        q += advance;
    }
    out[count] = 0;
    *out_n = count;
    return out;
}

char* decode_string_token(const Token* tok, int* out_len) {
    const char* p = tok_text(tok);
    int len = tok_len(tok);
    if (len < 2) { *out_len = 0; return strdup(""); }
    if (len >= 3 && p[0] == 'u' && p[1] == '8') { p += 2; len -= 2; }
    else if (p[0] == 'u' || p[0] == 'U' || p[0] == 'L') {
        if (p[1] == '"' || p[1] == '\'') { p += 1; len -= 1; }
    }
    p++; len -= 2;
    size_t cap = len * 2 + 2;
    char* out = xmalloc(cap);
    int oi = 0;
    const char* q = p;
    const char* endp = p + len;
    while (q < endp) {
        if (*q == '\\') {
            int adv = 1;
            if (q[1] == 'u' || q[1] == 'U') {
                unsigned unit = 0;
                if (decode_universal_character(q, endp, &unit, &adv))
                    oi += encode_utf8(out + oi, unit);
                else
                    diag_error(tok->line, tok->col, "invalid universal character name in string");
            } else {
                out[oi++] = (char)unescape_char(q, &adv);
            }
            q += adv;
        } else {
            out[oi++] = *q;
            q++;
        }
        if (oi + 2 >= (int)cap) { cap *= 2; out = xrealloc(out, cap); }
    }
    out[oi] = '\0';
    *out_len = oi;
    return out;
}

// Select the first representable type from the LP64 integer literal candidates.
Expr* parse_integer_literal(const Token* tok) {
    const char* text = tok_text(tok);
    char* spelling = xmalloc(tok->len + 1);
    int length = 0;
    for (int i = 0; i < tok->len; i++) {
        if (text[i] != '\'' && text[i] != '_') spelling[length++] = text[i];
    }
    spelling[length] = '\0';

    int base = spelling[0] == '0' ? 8 : 10;
    char* digits = spelling;
    if (base == 8) {
        if (spelling[1] == 'x' || spelling[1] == 'X') { base = 16; digits += 2; }
        else if (spelling[1] == 'b' || spelling[1] == 'B') { base = 2; digits += 2; }
        else if (spelling[1] == 'o' || spelling[1] == 'O') { digits += 2; }
    }
    errno = 0;
    char* suffix = NULL;
    unsigned long long value = strtoull(digits, &suffix, base);
    bool overflow = errno == ERANGE;
    bool no_digits = suffix == digits;
    bool is_unsigned = false;
    int longs = 0;
    if (*suffix == 'u' || *suffix == 'U') { is_unsigned = true; suffix++; }
    if ((suffix[0] == 'w' && suffix[1] == 'b') ||
        (suffix[0] == 'W' && suffix[1] == 'B')) {
        suffix += 2;
        if (!is_unsigned && (*suffix == 'u' || *suffix == 'U')) {
            is_unsigned = true;
            suffix++;
        }
        if (*suffix || no_digits || overflow)
            diag_error(tok->line, tok->col, "invalid or out-of-range bit-precise integer literal");
        int bits = 0;
        for (unsigned long long rest = value; rest; rest >>= 1) bits++;
        if (!bits) bits = 1;
        Expr* literal = mk_int((int64_t)value, tok->line, tok->col);
        literal->ty = type_bitint(bits + !is_unsigned, is_unsigned, tok->line, tok->col);
        free(spelling);
        return literal;
    }
    if (*suffix == 'l' || *suffix == 'L') {
        char letter = *suffix++;
        longs = 1;
        if (*suffix == letter) { longs++; suffix++; }
    }
    if (!is_unsigned && (*suffix == 'u' || *suffix == 'U')) {
        is_unsigned = true;
        suffix++;
    }
    if (*suffix || no_digits || overflow)
        diag_error(tok->line, tok->col, "invalid or out-of-range integer literal");

    TypeKind kind;
    if (!longs && !is_unsigned && value <= INT_MAX) kind = T_INT;
    else if (!longs && (is_unsigned || base != 10) && value <= UINT_MAX) kind = T_UINT;
    else if (!is_unsigned && value <= LONG_MAX) kind = longs == 2 ? T_LLONG : T_LONG;
    else if (is_unsigned || base != 10) kind = longs == 2 ? T_ULLONG : T_ULONG;
    else {
        diag_error(tok->line, tok->col, "decimal integer literal is too large for a signed type");
        kind = T_LLONG;
    }
    free(spelling);
    Expr* literal = mk_int((int64_t)value, tok->line, tok->col);
    literal->ty = type_make(kind);
    return literal;
}

double eval_float_token(const Token* tok, bool* single_precision, bool* half_precision,
                               bool* long_precision, long double* long_value) {
    const char* text = tok_text(tok);
    int end = tok_len(tok);
    bool imaginary = false;
    bool single = false;
    bool half = false;
    bool ldouble = false;
    if (end > 0 && (text[end - 1] == 'i' || text[end - 1] == 'I')) {
        imaginary = true;
        end--;
    }
    if (end >= 3 && (text[end - 3] == 'f' || text[end - 3] == 'F') &&
        text[end - 2] == '1' && text[end - 1] == '6') {
        half = true;
        end -= 3;
    }
    if (end > 0 && (text[end - 1] == 'f' || text[end - 1] == 'F')) {
        single = true;
        end--;
    } else if (end > 0 && (text[end - 1] == 'l' || text[end - 1] == 'L')) {
        ldouble = true;
        end--;
    }
    if (!imaginary && single && end > 0 && (text[end - 1] == 'i' || text[end - 1] == 'I'))
        end--;

    char* spelling = xmalloc(end + 1);
    int length = 0;
    for (int i = 0; i < end; i++) {
        if (text[i] != '_' && text[i] != '\'') spelling[length++] = text[i];
    }
    spelling[length] = '\0';
    char* tail = NULL;
    *single_precision = single;
    *half_precision = half;
    *long_precision = ldouble;
    long double ld_value = 0.0L;
    double value;
    if (ldouble) {
        ld_value = strtold(spelling, &tail);
        value = (double)ld_value;
    } else {
        value = (single || half) ? strtof(spelling, &tail) : strtod(spelling, &tail);
        ld_value = (long double)value;
    }
    *long_value = ld_value;
    bool hex = length >= 2 && spelling[0] == '0' && (spelling[1] == 'x' || spelling[1] == 'X');
    if (tail == spelling || *tail || (hex && !strchr(spelling, 'p') && !strchr(spelling, 'P')))
        diag_error(tok->line, tok->col, "invalid floating literal");
    free(spelling);
    return value;
}

static bool is_array_type(Type* ty) { return ty && ty->kind == T_ARRAY; }

static int field_align(Type* ty) {
    if (!ty) return 1;
    if (is_array_type(ty)) return field_align(ty->elem);
    switch (ty->kind) {
    case T_VOID: return 1;
    case T_BOOL: case T_CHAR: case T_SCHAR: case T_UCHAR: return 1;
    case T_SHORT: case T_USHORT: return 2;
    case T_INT: case T_UINT: return 4;
    case T_ENUM: return ty->size > 0 ? ty->size : 4;   // C23: 基底型つき enum
    case T_BITINT: return ty->size > 0 ? ty->size : 4;
    case T_LONG: case T_ULONG: case T_LLONG: case T_ULLONG: case T_DOUBLE: case T_POINTER: return 8;
    case T_FLOAT: return 4;
    case T_HALF: return 2;
    case T_LONGDOUBLE: return 16;
    case T_COMPLEX: return ty->elem ? field_align(ty->elem) : 8;
    case T_STRUCT: case T_UNION: {
        int idx = ty->struct_id;
        if (idx < 0 && ty->struct_name[0]) idx = type_def_index(ty->struct_name, ty->kind);
        if (idx >= 0 && idx < g_program.n_type_defs) return g_program.type_defs[idx].align > 0 ? g_program.type_defs[idx].align : 4;
        return 4;
    }
    default: return 8;
    }
}

int field_size(Type* ty) {
    if (!ty) return 0;
    if (is_array_type(ty)) {
        int sz = field_size(ty->elem);
        if (sz <= 0) return 0;
        return sz * ty->array_count;
    }
    switch (ty->kind) {
    case T_VOID: return 0;
    case T_BOOL: case T_CHAR: case T_SCHAR: case T_UCHAR: return 1;
    case T_SHORT: case T_USHORT: return 2;
    case T_INT: case T_UINT: return 4;
    case T_ENUM: return ty->size > 0 ? ty->size : 4;   // C23: 基底型つき enum
    case T_BITINT: return ty->size > 0 ? ty->size : 4;
    case T_LONG: case T_ULONG: case T_LLONG: case T_ULLONG: return 8;
    case T_FLOAT: return 4;
    case T_HALF: return 2;
    case T_DOUBLE: return 8;
    case T_LONGDOUBLE: return 16;
    case T_COMPLEX: return ty->elem ? 2 * field_size(ty->elem) : 16;
    case T_POINTER: return 8;
    case T_STRUCT: case T_UNION: {
        int idx = ty->struct_id;
        if (idx < 0 && ty->struct_name[0])
            idx = type_def_index(ty->struct_name, ty->kind);   // 前方宣言型は名前で解決
        if (idx >= 0 && idx < g_program.n_type_defs) return g_program.type_defs[idx].total_size;
        return 0;
    }
    case T_FUNCTION: return 0;
    default: return 0;
    }
}

int object_type_alignment(Type* type) {
    if (!type || type->kind == T_AUTO) return 0;
    if (type->kind == T_ARRAY) {
        if (type->array_count <= 0 && !type->vla_len) return 0;
        return object_type_alignment(type->elem);
    }
    if (field_size(type) <= 0) return 0;
    return field_align(type);
}

static void compute_struct_layout(TypeDef* td) {
    if (td->kind == T_UNION) {
        int maxsz = 0, align_max = 1;
        for (int i = 0; i < td->n_fields; i++) {
            Type* ty = td->fields[i].ty;
            int al = field_align(ty);
            if (td->fields[i].alignment > al) al = td->fields[i].alignment;
            int sz = field_size(ty);
            td->fields[i].offset = 0;
            td->fields[i].size = sz;
            td->fields[i].bit_offset = 0;   // 共用体のビットフィールドは全て bit 0 から
            if (sz > maxsz) maxsz = sz;
            if (al > align_max) align_max = al;
        }
        td->total_size = (maxsz + align_max - 1) & ~(align_max - 1);
        td->align = align_max;
        return;
    }
    // 構造体: ビットフィールドは宣言型の格納単位内に LSB 先頭でパッキングする
    int offset = 0;
    int align_max = 1;
    int cur_bit = -1;        // 現在の格納単位内のビット位置 (-1 = 単位なし)
    int cur_unit_off = 0;    // 現在の格納単位のバイトオフセット
    int cur_unit_sz = 0;     // 現在の格納単位のバイト数
    for (int i = 0; i < td->n_fields; i++) {
        Type* ty = td->fields[i].ty;
        int bw = td->fields[i].bit_width;
        int al = field_align(ty);
        if (td->fields[i].alignment > al) al = td->fields[i].alignment;
        int sz = field_size(ty);
        if (al < 1) al = 1;
        if (bw > 0 && sz < 1) sz = 1;   // ビットフィールドの格納単位のみ補正(柔軟配列の 0 は保持)
        if (al > align_max) align_max = al;
        if (bw == 0 && td->fields[i].name && td->fields[i].name[0] == '\0' &&
            !(ty && (ty->kind == T_STRUCT || ty->kind == T_UNION))) {
            // 名前なし :0 — 次の格納単位境界へ進める(匿名メンバは対象外)
            if (cur_bit >= 0) {
                cur_bit = -1;
                offset = cur_unit_off + cur_unit_sz;
            } else {
                offset = (offset + al - 1) & ~(al - 1);
            }
            td->fields[i].offset = offset;
            td->fields[i].size = 0;
            continue;
        }
        if (bw > 0) {
            if (cur_bit < 0 || cur_bit + bw > cur_unit_sz * 8) {
                cur_unit_off = (offset + al - 1) & ~(al - 1);
                cur_unit_sz = sz;
                cur_bit = 0;
                offset = cur_unit_off + sz;
            }
            td->fields[i].offset = cur_unit_off;   // 格納単位の先頭
            td->fields[i].size = cur_unit_sz;       // アクセスに使う単位サイズ
            td->fields[i].bit_offset = cur_bit;
            cur_bit += bw;
            continue;
        }
        // 通常のメンバ: 開いている格納単位を閉じる
        cur_bit = -1;
        offset = (offset + al - 1) & ~(al - 1);
        td->fields[i].offset = offset;
        td->fields[i].size = sz;
        offset += sz;
    }
    offset = (offset + align_max - 1) & ~(align_max - 1);
    td->total_size = offset;
    td->align = align_max;
}

static Type* parse_struct_type(TypeKind kind);
static Type* parse_struct_body(TypeKind kind, char* name);
static Type* parse_enum_type(void);

static int g_anon_struct_no;

// '{' 消費前から構造体本体を解析してテーブルへ登録し、型を返す
static Type* parse_struct_body(TypeKind kind, char* name) {
    TypeDef td;
    memset(&td, 0, sizeof(td));
    td.kind = kind;
    td.name = name;
    expect_punct("{");
    while (!check_punct("}")) {
        if (g_cur.kind == TK_EOF) { diag_error(g_cur.line, g_cur.col, "unexpected end of file in struct definition"); return NULL; }
        if (accept_kw("_Static_assert") || accept_kw("static_assert")) {
            Stmt* assertion = parse_static_assert_rest(g_cur.line, g_cur.col);
            long long value;
            if (!eval_const_int(assertion->u.expr.expr, &value))
                diag_warn(assertion->line, assertion->col, "static assertion is not an integer constant expression");
            else if (!value)
                diag_error(assertion->line, assertion->col, "static assertion failed");
            continue;
        }
        int alignment = parse_alignment_specifiers(0);
        Type* base = parse_type(true);   // void* メンバのため void を許可
        if (base == NULL) { diag_error(g_cur.line, g_cur.col, "expected field type in struct"); return NULL; }
        alignment = parse_alignment_specifiers(alignment);
        if (check_punct(";")) {          // 匿名 struct/union メンバ (C11/C23)
            next_token();
            td.fields = xrealloc(td.fields, sizeof(*td.fields) * (td.n_fields + 1));
            memset(&td.fields[td.n_fields], 0, sizeof(*td.fields));
            td.fields[td.n_fields].name = strdup("");
            td.fields[td.n_fields].ty = base;
            td.fields[td.n_fields].alignment = alignment;
            td.fields[td.n_fields].index = td.n_fields;
            td.n_fields++;
            skip_attributes();
            continue;
        }
        for (;;) {
            Type* fty = base;
            char fname[MAX_IDENT];
            fname[0] = '\0';
            bool fnptr_done = false;
            while (accept_punct("*")) {
                fty = type_pointer_to(fty);
                parse_pointer_qualifiers(fty);
            }
            if (check_punct("(")) {
                Lexer save_lx = g_lx; Token save_cur = g_cur;
                next_token();
                if (check_punct("*")) {
                    Type* innermost = NULL;
                    Type* grouped = parse_grouped_pointer_chain(&innermost);
                    if (check_punct("(")) {
                        // (*(*name)(params1))(params2) — 関数ポインタを返す関数ポインタ
                        next_token();
                        if (check_punct("*")) {
                            Type* innermost2 = NULL;
                            parse_grouped_pointer_chain(&innermost2);
                            if (g_cur.kind == TK_IDENT) {
                                accept_ident_name(fname, sizeof(fname));
                                if (accept_punct(")") && accept_punct("(")) {
                                    FuncDef* fd1 = parse_params_after_lparen(fty, NULL, g_cur.line, g_cur.col);
                                    if (accept_punct(")")) {
                                        Type* ret_ty = fty;
                                        if (accept_punct("(")) {
                                            FuncDef* fd2 = parse_params_after_lparen(fty, NULL, g_cur.line, g_cur.col);
                                            Type* p2 = type_ptr(fty);
                                            p2->prototype = fd2;
                                            p2->elem = fty;
                                            ret_ty = p2;
                                        }
                                        Type* p1 = type_ptr(ret_ty);
                                        fd1->ret_ty = ret_ty;
                                        p1->prototype = fd1;
                                        p1->elem = ret_ty;
                                        fty = p1;
                                        fnptr_done = true;
                                    }
                                }
                            }
                        }
                    } else if (g_cur.kind == TK_IDENT) {
                        accept_ident_name(fname, sizeof(fname));
                        // (*name[N])(args) — 関数ポインタの配列
                        int fdims[8]; int fnd = 0;
                        while (check_punct("[")) {
                            next_token();
                            long c = 0;
                            if (!check_punct("]")) {
                                Expr* e2 = parse_ternary();
                                long long cv = 0;
                                if (e2 && eval_const_int(e2, &cv)) c = (long)cv;
                            }
                            expect_punct("]");
                            if (fnd < 8) fdims[fnd++] = (int)c;
                        }
                        if (check_punct(")")) {
                            next_token();
                            finish_grouped_pointer_type(innermost, fty, NULL);
                            Type* mt = grouped;
                            if (check_punct("(")) {
                                next_token();
                                FuncDef* mfd = parse_params_after_lparen(fty, NULL, g_cur.line, g_cur.col);
                                Type* fnty = type_make(T_FUNCTION);
                                fnty->elem = fty;
                                fnty->prototype = mfd;
                                mt = type_ptr(fnty);
                            }
                            for (int di = fnd - 1; di >= 0; di--) {
                                Type* at = type_make(T_ARRAY);
                                at->elem = mt; at->array_count = fdims[di];
                                mt = at;
                            }
                            fty = mt;
                            fnptr_done = true;
                        }
                    }
                }
                if (!fnptr_done) { g_lx = save_lx; g_cur = save_cur; fname[0] = '\0'; }
            }
            if (!fnptr_done) {
                if (g_cur.kind == TK_IDENT) { accept_ident_name(fname, sizeof(fname)); }
                else if (!check_punct(":")) { diag_error(g_cur.line, g_cur.col, "expected field name"); return NULL; }
            }
            while (accept_punct("[")) {
                long count = 0;
                if (!check_punct("]")) {
                    Expr* size = parse_ternary();
                    long long cv = 0;
                    if (size && eval_const_int(size, &cv)) count = (long)cv;
                    else if (size && size->kind == NK_INT) count = (long)size->u.int_v;
                }
                expect_punct("]");
                // count == 0 は柔軟配列メンバ(C23: 構造体の最後のメンバのみ)
                if (count < 0) { diag_error(g_cur.line, g_cur.col, "array size must be a positive constant"); return NULL; }
                Type* at = type_make(T_ARRAY);
                at->elem = fty; at->array_count = (int)count;
                fty = at;
            }
            int bw = 0;
            if (accept_punct(":")) {
                if (alignment) diag_error(g_cur.line, g_cur.col, "alignment on a bit-field");
                Expr* w = parse_ternary();
                if (w && w->kind == NK_INT) bw = (int)w->u.int_v;
            }
            skip_attributes();   // `char buf[32] __attribute((__nonstring__));` の後置属性
            td.fields = xrealloc(td.fields, sizeof(*td.fields) * (td.n_fields + 1));
            memset(&td.fields[td.n_fields], 0, sizeof(*td.fields));
            td.fields[td.n_fields].name = strdup(fname);
            if (alignment && alignment < field_align(fty))
                diag_error(g_cur.line, g_cur.col, "alignment is weaker than the member type requires");
            td.fields[td.n_fields].ty = fty;
            td.fields[td.n_fields].alignment = alignment;
            td.fields[td.n_fields].index = td.n_fields;
            td.fields[td.n_fields].bit_width = bw;
            td.n_fields++;
            if (accept_punct(",")) continue;
            break;
        }
        expect_punct(";");
        skip_attributes();
    }
    expect_punct("}");
    compute_struct_layout(&td);
    if (!td.name) {
        char buf[64];
        snprintf(buf, sizeof(buf), "anon$%d", ++g_anon_struct_no);
        td.name = strdup(buf);
    }
    int existing = type_def_index(td.name, kind);
    if (existing >= 0) g_program.type_defs[existing] = td;
    else {
        g_program.type_defs = xrealloc(g_program.type_defs, sizeof(TypeDef) * (g_program.n_type_defs + 1));
        g_program.type_defs[g_program.n_type_defs] = td;
        g_program.n_type_defs++;
    }
    Type* t = type_make(kind);
    snprintf(t->struct_name, sizeof(t->struct_name), "%s", td.name);
    t->struct_id = type_def_index(td.name, kind);
    return t;
}


// __attribute__((...)) / [[...]] を読み飛ばす
static void skip_balanced_parens(void) {
    if (!check_punct("(")) return;
    int depth = 0;
    while (g_cur.kind != TK_EOF) {
        if (check_punct("(")) depth++;
        else if (check_punct(")")) { depth--; if (depth == 0) { next_token(); return; } }
        next_token();
    }
}

static int g_attr_ctor, g_attr_dtor;
static char* g_attr_alias;
static int g_attr_weak;
static int g_saw_thread_local;

static void alias_register(const char* name) {
    if (!g_attr_alias || !name) return;
    int n = g_program.n_aliases;
    g_program.aliases = xrealloc(g_program.aliases, sizeof(*g_program.aliases) * (size_t)(n + 1));
    g_program.aliases[n].name = strdup(name);
    g_program.aliases[n].target = g_attr_alias;
    g_program.aliases[n].weak = g_attr_weak;
    g_program.n_aliases = n + 1;
    g_attr_alias = NULL;
    g_attr_weak = 0;
}
static char* g_attr_alias;      // __attribute__((alias("...")))
static int g_attr_weak;
static int g_stmt_asm_ok;

// __attribute__((...)) の中に constructor / destructor があるか調べる

void skip_attributes(void) {
    for (;;) {
        if (check_kw("__attribute__") || check_kw("__attribute")) {
            next_token();
            if (check_punct("(")) {
                Lexer save_lx = g_lx; Token save_cur = g_cur;
                next_token();
                int depth = 1;
                while (g_cur.kind != TK_EOF && depth > 0) {
                    if (check_punct("(")) depth++;
                    else if (check_punct(")")) depth--;
                    if (depth > 0 && g_cur.kind == TK_IDENT) {
                        if (check_kw("constructor")) g_attr_ctor = 1;
                        else if (check_kw("destructor")) g_attr_dtor = 1;
                        else if (check_kw("weak") || check_kw("__weak__") || check_kw("weakref")) g_attr_weak = 1;
                        else if ((check_kw("alias") || check_kw("__alias__"))) {
                            next_token();
                            if (check_punct("(")) {
                                next_token();
                                if (g_cur.kind == TK_STR) {
                                    char nm[256];
                                    asm_str_content(tok_text(&g_cur), nm, sizeof(nm));
                                    free(g_attr_alias);
                                    g_attr_alias = strdup(nm);
                                    next_token();
                                }
                                while (!check_punct(")") && g_cur.kind != TK_EOF) next_token();
                                if (check_punct(")")) next_token();
                            }
                            continue;
                        }
                    }
                    next_token();
                }
                g_lx = save_lx; g_cur = save_cur;
            }
            skip_balanced_parens();
            continue;
        }
        if (check_punct("[") && g_std_c23) {
            Lexer save_lx = g_lx; Token save_cur = g_cur;
            next_token();
            if (check_punct("[")) {
                next_token();
                int depth = 2;
                while (g_cur.kind != TK_EOF && depth > 0) {
                    if (check_punct("[")) depth++;
                    else if (check_punct("]")) depth--;
                    if (depth == 0) { next_token(); break; }
                    next_token();
                }
                continue;
            }
            g_lx = save_lx; g_cur = save_cur;
            break;      // 配列次元などは属性ではない
        }
        // GNU のアセンブララベル指定: extern int foo(...) __asm__("foo64");
        if ((check_kw("__asm__") || check_kw("__asm")) && !g_stmt_asm_ok) {
            next_token();
            if (check_punct("(")) skip_balanced_parens();
            continue;
        }
        if (check_kw("__declspec")) {
            next_token();
            skip_balanced_parens();
            continue;
        }
        if (check_punct("[") && g_std_c23) {
            Lexer save_lx = g_lx; Token save_cur = g_cur;
            next_token();
            if (!check_punct("[")) { g_lx = save_lx; g_cur = save_cur; return; }
            next_token();
            int depth = 1;
            while (g_cur.kind != TK_EOF) {
                if (check_punct("[")) depth++;
                else if (check_punct("]")) {
                    depth--;
                    if (depth == 0) {
                        next_token();
                        if (check_punct("]")) next_token();
                        return;
                    }
                }
                next_token();
            }
            return;
        }
        return;
    }
}


static Type* parse_struct_type(TypeKind kind) {
    Type* t = type_make(kind);
    t->struct_name[0] = '\0';
    skip_attributes();   // `struct __attribute__((...)) name` のようにタグの前に付く属性
    if (g_cur.kind == TK_IDENT) {
        if (g_cur.len < (int)sizeof(t->struct_name)) {
            memcpy(t->struct_name, tok_text(&g_cur), g_cur.len);
            t->struct_name[g_cur.len] = '\0';
        }
        next_token();
        if (check_punct("{")) {
            Type* def = parse_struct_body(kind, strdup(t->struct_name));
            if (def) { skip_attributes(); return def; }
            return t;
        }
        t->struct_id = type_def_reserve(t->struct_name, kind);
        return t;
    }
    if (check_punct("{")) {
        Type* def = parse_struct_body(kind, NULL);
        if (def) { skip_attributes(); return def; }
        return t;
    }
    diag_error(g_cur.line, g_cur.col, "expected struct/union name, got '%.*s'", tok_len(&g_cur), tok_text(&g_cur));
    return NULL;
}


static bool enum_value_fits(Type* target, Type* source, int64_t value) {
    if (target->is_signed) {
        if (!source->is_signed && value < 0) return false;
    } else if (source->is_signed && value < 0) {
        return false;
    }
    return convert_integer_constant(target, value) == value;
}

static Type* parse_enum_type(void) {
    char tname[MAX_IDENT];
    tname[0] = '\0';
    bool has_name = false;
    if (g_cur.kind == TK_IDENT) {
        if (g_cur.len < (int)sizeof(tname)) { memcpy(tname, tok_text(&g_cur), g_cur.len); tname[g_cur.len] = '\0'; }
        next_token();
        has_name = true;
    }
    Type* t = type_make(T_ENUM);
    Type* underlying = NULL;
    if (accept_punct(":")) {
        underlying = parse_type(false);
        if (!is_integer_type(underlying)) {
            diag_error(g_cur.line, g_cur.col, "enum underlying type must be an integer type");
            underlying = type_make(T_INT);
        }
        t->elem = underlying;
        t->size = underlying->size;
        t->is_signed = underlying->is_signed;
    }
    if (!check_punct("{")) {
        if (!has_name) { diag_error(g_cur.line, g_cur.col, "expected enum name or body"); return NULL; }
        snprintf(t->struct_name, sizeof(t->struct_name), "%s", tname);
        t->struct_id = type_def_index(tname, T_ENUM);
        if (t->struct_id >= 0 && t->struct_id < g_program.n_type_defs) {
            TypeDef* etd = &g_program.type_defs[t->struct_id];
            if (etd->total_size > 0) t->size = etd->total_size;
            t->is_signed = etd->is_signed;
            if (!t->elem) t->elem = etd->enum_underlying;
        }
        return t;
    }
    next_token();
    TypeDef td;
    memset(&td, 0, sizeof(td));
    td.kind = T_ENUM;
    td.name = has_name ? strdup(tname) : NULL;
    int first_member = g_n_ptvars;
    int64_t minimum = 0;
    uint64_t maximum_value = 0;
    int64_t value = 0;
    Type* source = type_make(T_INT);
    bool next_overflows = false;
    while (!check_punct("}") && g_cur.kind != TK_EOF) {
        char nm[MAX_IDENT];
        int line = g_cur.line, col = g_cur.col;
        if (!accept_ident_name(nm, sizeof(nm))) { diag_error(line, col, "expected enumerator name"); break; }
        skip_attributes();
        if (accept_punct("=")) {
            Expr* e = parse_ternary();
            if (!eval_typed_const_int(e, &value, &source)) {
                diag_error(line, col, "enumerator value must be an integer constant expression");
                value = 0;
                source = type_make(T_INT);
            }
            next_overflows = false;
        }
        if (underlying && (next_overflows || !enum_value_fits(underlying, source, value)))
            diag_error(line, col, "enumerator value is out of range for its underlying type");

        if (!underlying && next_overflows)
            diag_error(line, col, "implicit enumerator value exceeds supported integer range");
        if (source->is_signed && value < 0) {
            if (value < minimum) minimum = value;
        } else if ((uint64_t)value > maximum_value) {
            maximum_value = (uint64_t)value;
        }
        Type* type = underlying;
        if (!type) {
            Type* integer = type_make(T_INT);
            type = enum_value_fits(integer, source, value) ? integer : source;
        }
        ptvar_add(nm, type);
        PtVarEntry* binding = &g_ptvars[g_n_ptvars - 1];
        binding->enum_owner = t;
        binding->has_constant = true;
        binding->constant = (long long)convert_integer_constant(type, value);

        if (underlying) {
            int width = underlying->kind == T_BITINT ? underlying->bit_width : underlying->size * 8;
            int magnitude = underlying->is_signed ? width - 1 : width;
            uint64_t maximum = underlying->kind == T_BOOL ? 1 :
                magnitude == 64 ? UINT64_MAX : (1ULL << magnitude) - 1;
            next_overflows = (uint64_t)value == maximum;
            source = underlying;
        }
        if (!underlying) {
            source = type;
            next_overflows = type->is_signed ? value == LONG_MAX : (uint64_t)value == UINT64_MAX;
            if (type->is_signed && value == INT_MAX) source = type_make(T_LONG);
            if (!type->is_signed && (uint64_t)value == UINT_MAX) source = type_make(T_ULONG);
        }
        value = (int64_t)((uint64_t)value + 1);
        if (!accept_punct(",")) break;
    }
    expect_punct("}");
    if (!underlying) {
        bool fits_int = minimum >= INT_MIN && maximum_value <= INT_MAX;
        if (minimum < 0 && maximum_value > LONG_MAX)
            diag_error(g_cur.line, g_cur.col, "no supported integer type represents all enumerators");
        TypeKind kind = T_INT;
        if (!fits_int) {
            if (minimum >= 0 && maximum_value <= UINT_MAX) kind = T_UINT;
            else if (maximum_value <= LONG_MAX || minimum < 0) kind = T_LONG;
            else kind = T_ULONG;
        }
        underlying = type_make(kind);
        t->elem = underlying;
        if (!fits_int)
            for (int i = first_member; i < g_n_ptvars; i++)
                if (g_ptvars[i].enum_owner == t) g_ptvars[i].ty = underlying;
    }
    td.total_size = (underlying && underlying->size > 0) ? underlying->size : 4;
    td.align = td.total_size;
    td.enum_underlying = underlying;
    td.is_signed = underlying ? underlying->is_signed : true;
    if (underlying && underlying->size > 0) {
        t->size = underlying->size;
        t->is_signed = underlying->is_signed;
    }
    if (!td.name) { char buf[64]; snprintf(buf, sizeof(buf), "anonenum$%d", ++g_anon_struct_no); td.name = strdup(buf); }
    int existing = type_def_index(td.name, T_ENUM);
    if (existing >= 0) g_program.type_defs[existing] = td;
    else {
        g_program.type_defs = xrealloc(g_program.type_defs, sizeof(TypeDef) * (g_program.n_type_defs + 1));
        g_program.type_defs[g_program.n_type_defs] = td;
        g_program.n_type_defs++;
    }
    snprintf(t->struct_name, sizeof(t->struct_name), "%s", td.name);
    t->struct_id = type_def_index(td.name, T_ENUM);
    skip_attributes();
    return t;
}



static void finish_typedef(Stmt* block, char* name, Type* type, int line, int col) {
    typedef_reg(name, type);
    for (Type* part = type; part && !part->prototype &&
         (part->kind == T_ARRAY || part->kind == T_POINTER); part = part->elem) {
        if (!part->vla_len) continue;
        if (!block) {
            diag_error(line, col, "variably modified typedef requires block scope");
            return;
        }
        Stmt* declaration = ast_calloc(1, sizeof(Stmt));
        declaration->kind = SK_TYPEDEF;
        declaration->line = line;
        declaration->col = col;
        declaration->u.decl.ty = type;
        block_add(block, declaration);
        return;
    }
}

bool parse_typedef(Stmt* block) {
    int line = g_cur.line, col = g_cur.col;
    skip_attributes();
    Type* base = parse_type(true);
    if (!base) { diag_error(line, col, "expected type in typedef"); return false; }
    skip_attributes();
    if (check_punct(";")) { next_token(); return true; }
    for (;;) {
        Type* ty = base;
        while (accept_punct("*")) {
            ty = type_pointer_to(ty);
            parse_pointer_qualifiers(ty);
        }
        // 関数ポインタ typedef: typedef RET (*name)(params)
        if (check_punct("(")) {
            Lexer save_lx = g_lx; Token save_cur = g_cur;
            next_token();
            if (check_punct("*")) {
                Type* innermost = NULL;
                Type* grouped = parse_grouped_pointer_chain(&innermost);
                if (g_cur.kind == TK_IDENT) {
                    char* nm = strndup(tok_text(&g_cur), g_cur.len);
                    next_token();
                    if (check_punct(")")) {
                        next_token();
                        finish_grouped_pointer_type(innermost, ty, NULL);
                        finish_typedef(block, nm, grouped, line, col);
                        if (accept_punct(",")) continue;
                        break;
                    }
                }
            }
            // 関数型そのものの typedef: typedef RET (name)(params)
            if (g_cur.kind == TK_IDENT) {
                Lexer s2lx = g_lx; Token s2cur = g_cur;
                next_token();
                bool closed = check_punct(")");
                g_lx = s2lx; g_cur = s2cur;
                if (closed) {
                    char* nm = strndup(tok_text(&g_cur), g_cur.len);
                    next_token();
                    next_token();       // ')'
                    Type* fty = type_make(T_FUNCTION);
                    fty->elem = ty;
                    if (check_punct("(")) {
                        int fl = g_cur.line, fc = g_cur.col;
                        next_token();
                        fty->prototype = parse_params_after_lparen(ty, strdup(nm), fl, fc);
                    }
                    finish_typedef(block, nm, fty, line, col);
                    if (accept_punct(",")) continue;
                    break;
                }
            }
            g_lx = save_lx; g_cur = save_cur;
        }
        if (g_cur.kind != TK_IDENT) {
            diag_error(g_cur.line, g_cur.col, "expected typedef name, got '%.*s'", tok_len(&g_cur), tok_text(&g_cur));
            return false;
        }
        char* name = strndup(tok_text(&g_cur), g_cur.len);
        next_token();
        skip_attributes();
        Type* type = parse_abstract_array_suffix(ty, NULL);
        if (check_punct("(")) {
            // typedef RET name(params) は関数型そのもの。`name*` が関数ポインタになる。
            int fl = g_cur.line, fc = g_cur.col;
            next_token();
            Type* fty = type_make(T_FUNCTION);
            fty->elem = type;
            fty->prototype = parse_params_after_lparen(type, strdup(name), fl, fc);
            type = fty;
        }
        skip_attributes();
        finish_typedef(block, name, type, line, col);
        if (accept_punct(",")) continue;
        break;
    }
    expect_punct(";");
    return true;
}

static Type* parse_type_inner(bool allow_void);

static unsigned parse_cv_qualifiers(void) {
    unsigned qualifiers = 0;
    for (;;) {
        if (accept_kw("const") || accept_kw("__const") || accept_kw("__const__")) qualifiers |= QUAL_CONST;
        else if (accept_kw("volatile") || accept_kw("__volatile") || accept_kw("__volatile__")) qualifiers |= QUAL_VOLATILE;
        else if (accept_kw("restrict") || accept_kw("__restrict") || accept_kw("__restrict__")) qualifiers |= QUAL_RESTRICT;
        else return qualifiers;
    }
}

Type* parse_type(bool allow_void) {
    unsigned qualifiers = parse_cv_qualifiers();
    bool atomic = false;
    while (accept_kw("_Atomic")) {
        atomic = true;
        if (accept_punct("(")) {
            Type* type = parse_type_name();
            expect_punct(")");
            qualifiers |= parse_cv_qualifiers();
            if (!type) return NULL;
            Type* result = xmalloc(sizeof(Type));
            *result = *type;
            result->is_atomic = true;
            return type_add_qualifiers(result, qualifiers);
        }
        qualifiers |= parse_cv_qualifiers();
    }
    Type* type = parse_type_inner(allow_void);
    if (!type) return NULL;
    qualifiers |= parse_cv_qualifiers();
    if (atomic && !type->is_atomic) {
        Type* result = xmalloc(sizeof(Type));
        *result = *type;
        result->is_atomic = true;
        type = result;
    }
    return type_add_qualifiers(type, qualifiers);
}

static Type* unqualified_type(Type* type) {
    if (!type || (!type->qualifiers && !type->is_atomic && type->kind != T_ARRAY)) return type;
    Type* result = xmalloc(sizeof(Type));
    *result = *type;
    result->qualifiers = 0;
    result->is_atomic = false;
    if (type->kind == T_ARRAY) result->elem = unqualified_type(type->elem);
    return result;
}

static Type* parse_expr_type_hint(Expr* e) {
    if (!e) return NULL;
    if (e->ty) return e->ty;
    switch (e->kind) {
    case NK_IDENT: {
        Type* v = ptvar_lookup(e->u.ident.name, (int)strlen(e->u.ident.name));
        if (v) return v;
        for (int i = g_program.n_functions - 1; i >= 0; i--) {
            FuncDef* fd = g_program.functions[i];
            if (!fd->name || strcmp(fd->name, e->u.ident.name) != 0) continue;
            Type* fty = type_make(T_FUNCTION);
            fty->elem = fd->ret_ty;
            fty->array_count = fd->n_params;
            fty->prototype = fd;
            return fty;
        }
        return NULL;
    }
    case NK_INT: return type_make(T_INT);
    case NK_CHAR: return type_make(T_INT);
    case NK_BOOL: return type_make(T_BOOL);
    case NK_FLOAT: return type_make(T_DOUBLE);
    case NK_STR: return type_ptr(type_make(T_CHAR));
    case NK_NULL: return type_ptr(type_make(T_VOID));
    case NK_CAST: return e->cast_ty;
    case NK_SIZEOF: case NK_ALIGNOF: return type_make(T_ULONG);
    case NK_UNARY: {
        Type* t = parse_expr_type_hint(e->u.un.e);
        if (e->u.un.op == OP_NOT) return type_make(T_INT);
        if (e->u.un.op == OP_ADDR && t) return type_ptr(t);
        if (e->u.un.op == OP_DEREF && t && (t->kind == T_POINTER || t->kind == T_ARRAY)) return t->elem;
        if ((e->u.un.op == OP_NEG || e->u.un.op == OP_POS || e->u.un.op == OP_BIT_NOT) && t)
            return integer_promote(t);
        return t;
    }
    case NK_BIN: {
        Op op = e->u.bin.op;
        if (op == OP_COMMA) return parse_expr_type_hint(e->u.bin.r);
        if (op == OP_EQ || op == OP_NE || op == OP_LT || op == OP_LE ||
            op == OP_GT || op == OP_GE || op == OP_LOG_AND || op == OP_LOG_OR)
            return type_make(T_INT);
        Type* lt = parse_expr_type_hint(e->u.bin.l);
        if (op >= OP_ASSIGN && op <= OP_XOR_ASSIGN) return lt;
        if (op == OP_SHL || op == OP_SHR) return lt ? integer_promote(lt) : NULL;
        Type* rt = parse_expr_type_hint(e->u.bin.r);
        if (lt && rt) return usual_arith(integer_promote(lt), integer_promote(rt));
        return lt ? lt : rt;
    }
    case NK_TERNARY: {
        Type* tt = parse_expr_type_hint(e->u.ternary.then_);
        Type* et = parse_expr_type_hint(e->u.ternary.else_);
        if (tt && et) return usual_arith(integer_promote(tt), integer_promote(et));
        return tt ? tt : et;
    }
    case NK_INDEX: {
        Type* bt = parse_expr_type_hint(e->u.index.base);
        if (bt && (bt->kind == T_ARRAY || bt->kind == T_POINTER)) return bt->elem;
        return NULL;
    }
    case NK_STMT_EXPR: {
        Stmt* blk = e->u.stmt_expr.block;
        if (blk && blk->kind == SK_BLOCK && blk->u.block.n > 0) {
            Stmt* last = blk->u.block.stmts[blk->u.block.n - 1];
            if (last && last->kind == SK_EXPR_STMT)
                return parse_expr_type_hint(last->u.expr.expr);
        }
        return type_make(T_VOID);
    }
    default: return NULL;
    }
}

static Type* parse_type_inner(bool allow_void) {
    if (check_kw("auto")) {
        if (!g_std_c23)
            diag_error(g_cur.line, g_cur.col, "'auto' type deduction is only available with -std=c23");
        next_token();
        Lexer save_lx = g_lx;
        Token save_cur = g_cur;
        Type* explicit_type = parse_type(allow_void);
        if (explicit_type) return explicit_type;
        g_lx = save_lx;
        g_cur = save_cur;
        return type_make(T_AUTO);
    }
    if (accept_kw("struct")) return parse_struct_type(T_STRUCT);
    if (accept_kw("union")) return parse_struct_type(T_UNION);
    if (accept_kw("enum")) return parse_enum_type();
    if (accept_kw("void")) { if (!allow_void) return NULL; return type_make(T_VOID); }

    if (check_kw("unsigned") || check_kw("signed") || check_kw("__signed__") || check_kw("__signed")) {
        bool is_unsigned = accept_kw("unsigned");
        if (!is_unsigned) { if (!accept_kw("signed")) { (void)(accept_kw("__signed__") || accept_kw("__signed")); } }
        if (accept_kw("long")) {
            int n = 1;
            while (accept_kw("long")) n++;
            if (accept_kw("double")) return type_make(T_LONGDOUBLE);
            accept_kw("int");
            if (n == 1) return type_make(is_unsigned ? T_ULONG : T_LONG);
            if (n == 2) return type_make(is_unsigned ? T_ULLONG : T_LLONG);
            diag_error(g_cur.line, g_cur.col, "too many 'long's");
            return NULL;
        }
        if (accept_kw("short")) {
            accept_kw("int");
            return type_make(is_unsigned ? T_USHORT : T_SHORT);
        }
        if (check_kw("__int128") || check_kw("__int128_t") || check_kw("__uint128_t")) {
            next_token();
            return type_bitint(128, is_unsigned, g_cur.line, g_cur.col);
        }
        if (check_kw("char") || check_kw("char8_t")) {
            int is_c8 = check_kw("char8_t");
            next_token();
            if (!is_c8 && check_kw("unsigned")) { next_token(); is_unsigned = 1; }
            else if (!is_c8 && check_kw("signed")) { next_token(); is_unsigned = 0; }
            if (is_c8) return type_make(T_UCHAR);
            return type_make(is_unsigned ? T_UCHAR : T_SCHAR);
        }
        if (check_kw("_BitInt")) {
            if (!g_std_c23)
                diag_error(g_cur.line, g_cur.col, "'_BitInt' is only available with -std=c23");
            next_token();
            expect_punct("(");
            Expr* we = parse_ternary();
            expect_punct(")");
            long long w = 32;
            if (!eval_const_int(we, &w))
                diag_error(g_cur.line, g_cur.col, "_BitInt width must be an integer constant expression");
            return type_bitint(w, is_unsigned, g_cur.line, g_cur.col);
        }
        accept_kw("int");
        return type_make(is_unsigned ? T_UINT : T_INT);
    }

    if (accept_kw("short")) {
        bool uns = accept_kw("unsigned");
        if (!uns) { if (accept_kw("signed") || accept_kw("__signed__") || accept_kw("__signed")) uns = false; }
        if (accept_kw("long")) {
            while (accept_kw("long")) ;
            accept_kw("int");
            return type_make(uns ? T_ULONG : T_LONG);
        }
        accept_kw("int");
        return type_make(uns ? T_USHORT : T_SHORT);
    }

    if (accept_kw("long")) {
        int n = 1;
        while (accept_kw("long")) n++;
        if (n > 2) { diag_error(g_cur.line, g_cur.col, "too many 'long's"); return NULL; }
        bool uns = accept_kw("unsigned");
        if (!uns) { if (accept_kw("signed") || accept_kw("__signed__") || accept_kw("__signed")) uns = false; }
        if (accept_kw("double")) {
            if (accept_kw("_Complex")) {
                Type* c = type_make(T_COMPLEX);
                c->elem = type_make(T_LONGDOUBLE);
                c->size = 32; c->is_signed = true;
                return c;
            }
            return type_make(T_LONGDOUBLE);
        }
        accept_kw("int");
        if (n == 1) return type_make(uns ? T_ULONG : T_LONG);
        return type_make(uns ? T_ULLONG : T_LLONG);
    }

    // GNU 拡張: 128bit 整数 (内部では _BitInt(128) と同じ表現)
    if (check_kw("__int128") || check_kw("__int128_t") || check_kw("__uint128_t")) {
        bool uns = check_kw("__uint128_t");
        next_token();
        return type_bitint(128, uns, g_cur.line, g_cur.col);
    }
    if (accept_kw("int")) return type_make(T_INT);
    if (accept_kw("char")) {
        if (accept_kw("unsigned")) return type_make(T_UCHAR);
        if (accept_kw("signed") || accept_kw("__signed__") || accept_kw("__signed")) return type_make(T_SCHAR);
        return type_make(T_CHAR);
    }
    if (accept_kw("_Float16")) return type_make(T_HALF);
    if (accept_kw("_Float32")) return type_make(T_FLOAT);
    if (accept_kw("_Float64")) return type_make(T_DOUBLE);
    if (accept_kw("float")) {
        if (accept_kw("_Complex")) { Type* c = type_make(T_COMPLEX); c->elem = type_make(T_FLOAT); c->size = 8; c->is_signed = true; return c; }
        return type_make(T_FLOAT);
    }
    if (accept_kw("double")) {
        if (accept_kw("_Complex")) { Type* c = type_make(T_COMPLEX); c->elem = type_make(T_DOUBLE); c->size = 16; c->is_signed = true; return c; }
        return type_make(T_DOUBLE);
    }
    if (accept_kw("_Bool") || (g_std_c23 && accept_kw("bool"))) return type_make(T_BOOL);
    if (accept_kw("char8_t")) return type_make(T_UCHAR);
    if (check_kw("_BitInt")) {
        if (!g_std_c23)
            diag_error(g_cur.line, g_cur.col, "'_BitInt' is only available with -std=c23");
        next_token();
        expect_punct("(");
        Expr* we = parse_ternary();
        expect_punct(")");
        long long w = 32;
        if (!eval_const_int(we, &w))
            diag_error(g_cur.line, g_cur.col, "_BitInt width must be an integer constant expression");
        return type_bitint(w, false, g_cur.line, g_cur.col);
    }
    if (accept_kw("_Complex") || accept_kw("_Imaginary")) {
        // _Complex double / _Complex float / _Complex long double / _Complex (既定 double)
        Type* base;
        if (accept_kw("long")) { accept_kw("double"); base = type_make(T_LONGDOUBLE); }
        else if (accept_kw("double")) base = type_make(T_DOUBLE);
        else if (accept_kw("float")) base = type_make(T_FLOAT);
        else base = type_make(T_DOUBLE);
        Type* c = type_make(T_COMPLEX);
        c->elem = base;
        c->size = base->kind == T_LONGDOUBLE ? 32 : (base->kind == T_FLOAT ? 8 : 16);
        c->is_signed = true;
        return c;
    }
    if (check_kw("typeof") || check_kw("typeof_unqual") || check_kw("__typeof__") || check_kw("__typeof")) {
        bool unqual = check_kw("typeof_unqual");
        next_token();
        if (!check_punct("(")) { diag_error(g_cur.line, g_cur.col, "expected '(' after typeof"); return NULL; }
        next_token();
        Lexer save_lx = g_lx; Token save_cur = g_cur;
        Type* t = parse_type_name();
        if (t && check_punct(")")) { next_token(); return unqual ? unqualified_type(t) : t; }
        g_lx = save_lx; g_cur = save_cur;
        Expr* e = parse_assignment();
        expect_punct(")");
        Type* ht = parse_expr_type_hint(e);
        if (ht) return unqual ? unqualified_type(ht) : ht;
        diag_warn(g_cur.line, g_cur.col, "typeof of unsupported expression; assuming long");
        return type_make(T_LONG);
    }

    if (g_cur.kind == TK_IDENT) {
        Type* t = typedef_lookup(tok_text(&g_cur), g_cur.len);
        if (t) { next_token(); return t; }
    }

    return NULL;
}

static Expr* mk_init_list(int line, int col) {
    Expr* e = ast_calloc(1, sizeof(Expr));
    e->kind = NK_INIT_LIST;
    e->line = line; e->col = col;
    return e;
}

Expr* parse_initializer(void) {
    int line = g_cur.line, col = g_cur.col;
    if (check_punct("{")) {
        next_token();
        Expr* e = mk_init_list(line, col);
        while (!check_punct("}") && g_cur.kind != TK_EOF) {
            char* member = NULL;
            long long index = -1;
            int saw_designator = 0;
            if (check_punct(".") || check_punct("[")) saw_designator = 1;
            if (accept_punct(".")) {
                member = eat_ident();
                // 連鎖指定子 .a.b[0].c は入れ子の初期化リストに変換する
                if (check_punct(".") || check_punct("[")) {
                    char* path[16];
                    long long idxpath[16];
                    int np = 0;
                    while (np < 16) {
                        if (check_punct(".")) {
                            next_token();
                            path[np] = eat_ident();
                            idxpath[np] = -1;
                            np++;
                        } else if (check_punct("[")) {
                            next_token();
                            Expr* ix = parse_ternary();
                            expect_punct("]");
                            path[np] = NULL;
                            idxpath[np] = (ix && ix->kind == NK_INT) ? ix->u.int_v : 0;
                            np++;
                        } else break;
                    }
                    accept_punct("=");
                    Expr* val = parse_initializer();
                    for (int pi = np - 1; pi >= 0; pi--) {
                        Expr* wrap = mk_init_list(line, col);
                        wrap->u.init.items = xmalloc(sizeof(InitItem));
                        wrap->u.init.items[0].member = path[pi];
                        wrap->u.init.items[0].index = idxpath[pi];
                        wrap->u.init.items[0].value = val;
                        wrap->u.init.n = 1;
                        val = wrap;
                    }
                    if (e->u.init.n == 0) e->u.init.items = xmalloc(sizeof(InitItem) * 8);
                    else if (e->u.init.n >= 8 && (e->u.init.n & (e->u.init.n - 1)) == 0)
                        e->u.init.items = xrealloc(e->u.init.items, sizeof(InitItem) * (size_t)(e->u.init.n * 2));
                    e->u.init.items[e->u.init.n].member = member;
                    e->u.init.items[e->u.init.n].index = -1;
                    e->u.init.items[e->u.init.n].value = val;
                    e->u.init.n++;
                    if (!accept_punct(",")) break;
                    continue;
                }
            } else if (accept_punct("[")) {
                Expr* idx = parse_ternary();
                long long iv = 0;
                if (idx && idx->kind == NK_INT) index = idx->u.int_v;
                else if (idx && eval_const_int(idx, &iv)) index = iv;
                expect_punct("]");
            }
            if (saw_designator) accept_punct("=");
            Expr* val = parse_initializer();
            if (e->u.init.n == 0) e->u.init.items = xmalloc(sizeof(InitItem) * 8);
            else if (e->u.init.n >= 8 && (e->u.init.n & (e->u.init.n - 1)) == 0)
                e->u.init.items = xrealloc(e->u.init.items, sizeof(InitItem) * (size_t)(e->u.init.n * 2));
            e->u.init.items[e->u.init.n].member = member;
            e->u.init.items[e->u.init.n].index = index;
            e->u.init.items[e->u.init.n].value = val;
            e->u.init.n++;
            if (!accept_punct(",")) break;
        }
        expect_punct("}");
        return e;
    }
    return parse_assignment();
}

// 省略サイズ配列の確定
void fix_unsized_array(Type* t, Expr* init) {
    if (!t || t->kind != T_ARRAY || t->array_count != 0 || !init) return;
    if (init->kind == NK_INIT_LIST) {
        // [index] 指定子があれば「最大の index + 1」が要素数になる。
        // 指定子のない要素は直前(または暗黙の次)の位置を占める。
        long long next = 0, max = -1;
        for (int i = 0; i < init->u.init.n; i++) {
            long long idx = init->u.init.items[i].index >= 0
                ? init->u.init.items[i].index : next;
            if (idx > max) max = idx;
            next = idx + 1;
            if (init->u.init.items[i].value &&
                init->u.init.items[i].value->kind == NK_INIT_LIST) {
                fix_unsized_array(t->elem, init->u.init.items[i].value);
            }
        }
        t->array_count = max + 1 > 0 ? (int)(max + 1) : 1;
    } else if (init->kind == NK_STR) {
        t->array_count = init->u.str.length + 1;
    } else if (init->kind == NK_WSTR) {
        t->array_count = init->u.wstr.n + 1;
    } else {
        t->array_count = 1;
    }
    t->size = field_size(t);
}

Declarator parse_declarator(Type* base) {
    Declarator d = {0};
    if (base->kind == T_AUTO) {
        int parens = 0;
        while (accept_punct("(")) parens++;
        d.name = eat_ident();
        skip_attributes();
        while (parens-- > 0) expect_punct(")");
        skip_attributes();
        d.ty = base;
        expect_punct("=");
        d.init = parse_assignment();
        ptvar_add(d.name, base);
        return d;
    }
    Type* cur = base;
    while (accept_punct("*")) {
        cur = type_pointer_to(cur);
        parse_pointer_qualifiers(cur);
    }
    if (check_punct("(")) {
        // (*name) 関数ポインタ宣言子
        Lexer save_lx = g_lx; Token save_cur = g_cur;
        next_token();
        if (check_punct("*")) {
            Type* innermost = NULL;
            Type* grouped = parse_grouped_pointer_chain(&innermost);
            bool rparen_next = check_punct_next_is_rparen();
            bool dims_next = false;
            if (!rparen_next && g_cur.kind == TK_IDENT) {
                Lexer s2lx = g_lx; Token s2cur = g_cur;
                next_token();
                dims_next = check_punct("[");
                g_lx = s2lx; g_cur = s2cur;
            }
            bool params_next = false;
            if (!rparen_next && !dims_next && g_cur.kind == TK_IDENT) {
                Lexer s3lx = g_lx; Token s3cur = g_cur;
                next_token();
                params_next = check_punct("(");
                g_lx = s3lx; g_cur = s3cur;
            }
            if (rparen_next && g_cur.kind != TK_IDENT) {
                // 無名の関数ポインタ型: int (*)(...) / int (*)(void)
                expect_punct(")");
                Type* ret = cur;
                while (check_punct("(")) {
                    next_token();
                    FuncDef* fd = parse_params_after_lparen(ret, NULL, g_cur.line, g_cur.col);
                    Type* fnty = type_make(T_FUNCTION);
                    fnty->elem = ret;
                    fnty->prototype = fd;
                    ret = type_ptr(fnty);
                }
                d.ty = ret;
                d.name = NULL;
                return d;
            }
            if (g_cur.kind == TK_IDENT && params_next) {
                // (*name(params))(args): 関数ポインタを返す関数。
                d.name = strndup(tok_text(&g_cur), g_cur.len);
                next_token();
                int fn_line = g_cur.line, fn_col = g_cur.col;
                next_token();       // 外側関数の '(' を消費
                FuncDef* outer = parse_params_after_lparen(type_make(T_INT), strdup(d.name), fn_line, fn_col);
                expect_punct(")");
                Type* ret = cur;
                while (accept_punct("(")) {
                    Type* p = type_ptr(ret);
                    p->prototype = parse_params_after_lparen(ret, NULL, g_cur.line, g_cur.col);
                    p->elem = ret;
                    ret = p;
                }
                outer->ret_ty = ret;
                d.ty = ret; d.fn = outer;
                return d;
            }
            if (g_cur.kind == TK_IDENT && (rparen_next || dims_next)) {
                d.name = strndup(tok_text(&g_cur), g_cur.len);
                next_token();
                // 配列次元: (*name[N])(args) → 関数ポインタの配列
                int dims[8]; int nd = 0;
                while (accept_punct("[")) {
                    long c = 0;
                    if (!check_punct("]")) {
                        Expr* n = parse_ternary();
                        long long cv = 0;
                        if (n && eval_const_int(n, &cv)) c = (long)cv;
                    }
                    expect_punct("]");
                    if (nd < 8) dims[nd++] = (int)c;
                }
                expect_punct(")");
                finish_grouped_pointer_type(innermost, cur, NULL);
                Type* elem_ty = grouped;
                if (check_punct("(")) {
                    next_token();
                    FuncDef* fd = parse_params_after_lparen(cur, NULL, g_cur.line, g_cur.col);
                    Type* fnty = type_make(T_FUNCTION);
                    fnty->elem = cur;
                    fnty->prototype = fd;
                    elem_ty = type_ptr(fnty);
                }
                Type* t = elem_ty;
                for (int i = nd - 1; i >= 0; i--) {
                    Type* at = type_make(T_ARRAY);
                    at->elem = t; at->array_count = dims[i];
                    t = at;
                }
                d.ty = t;
                ptvar_add(d.name, d.ty);
                if (accept_punct("=")) {
                    d.init = parse_initializer();
                    if (d.ty->kind == T_ARRAY && d.ty->array_count == 0 &&
                        d.init && d.init->kind == NK_INIT_LIST) {
                        d.ty->array_count = d.init->u.init.n;
                    }
                }
                return d;
            }
        }
        // ( ident [次元...] ) : 括弧付き宣言子。`T * ( a )` や冗長な `char *(name[3])` を受理する。
        if (g_cur.kind == TK_IDENT) {
            Lexer s4lx = g_lx; Token s4cur = g_cur;
            next_token();
            bool shape_ok = false;
            for (;;) {
                if (check_punct(")")) { shape_ok = true; break; }
                if (!check_punct("[")) break;
                int depth_dims = 0;
                while (g_cur.kind != TK_EOF) {
                    if (check_punct("[")) depth_dims++;
                    else if (check_punct("]")) {
                        depth_dims--;
                        if (depth_dims == 0) { next_token(); break; }
                    }
                    next_token();
                }
            }
            g_lx = s4lx; g_cur = s4cur;
            if (shape_ok) {
                d.name = strndup(tok_text(&g_cur), g_cur.len);
                next_token();
                // かっこ内の次元を先に base へ巻き付ける
                for (;;) {
                    if (!accept_punct("[")) break;
                    long count = 0;
                    if (!check_punct("]")) {
                        Expr* size = parse_ternary();
                        long long cv = 0;
                        if (size && eval_const_int(size, &cv)) count = (long)cv;
                        else if (size && size->kind == NK_INT) count = (long)size->u.int_v;
                    }
                    expect_punct("]");
                    Type* at = type_make(T_ARRAY);
                    at->elem = cur; at->array_count = (int)count;
                    cur = at;
                }
                expect_punct(")");
                d.ty = cur;
                goto declarator_suffix;
            }
        }
        g_lx = save_lx; g_cur = save_cur;
    }
    if (g_cur.kind != TK_IDENT) {
        diag_error(g_cur.line, g_cur.col, "expected identifier in declarator, got '%.*s'", tok_len(&g_cur), tok_text(&g_cur));
        d.ty = base; return d;
    }
    d.name = strndup(tok_text(&g_cur), g_cur.len);
    next_token();
    if (check_punct("(")) {
        next_token();
        FuncDef* fd = parse_params_after_lparen(cur, strdup(d.name), g_cur.line, g_cur.col);
        d.ty = cur; d.init = NULL;
        d.fn = fd;
        return d;
    }
    d.ty = cur;
declarator_suffix: ;
    // 次元: 内側から外側へ組み立てる
    int dims[16]; int ndims = 0; int unsized_from = -1;
    Expr* vla_exprs[16] = {0};
    for (;;) {
        if (!accept_punct("[")) break;
        long count = 0;
        if (check_punct("]")) {
            count = 0;
            if (unsized_from < 0) unsized_from = ndims;
        } else {
            Expr* size = parse_ternary();
            long long cv = 0;
            if (size && eval_const_int(size, &cv)) count = (long)cv;
            else if (size && size->kind == NK_INT) count = (long)size->u.int_v;
            else {
                count = 0;
                if (ndims < 16) vla_exprs[ndims] = size;   // 実行時サイズ(VLA)
            }
        }
        expect_punct("]");
        if (ndims < 16) dims[ndims++] = (int)count;
    }
    if (ndims > 0) {
        Type* t = d.ty;
        for (int i = ndims - 1; i >= 0; i--) {
            Type* at = type_make(T_ARRAY);
            at->elem = t; at->array_count = dims[i];
            t = at;
        }
        d.ty = t;
        // 外側次元から順に vla_len を対応付ける
        Type* walk = d.ty;
        for (int i = 0; i < ndims && walk; i++) {
            if (vla_exprs[i]) walk->vla_len = vla_exprs[i];
            walk = walk->elem;
        }
    }
    if (g_constexpr_mode) d.ty = type_add_qualifiers(d.ty, QUAL_CONST);
    skip_attributes();   // register long r10 __asm__("r10") = a4; の asm ラベル
    ptvar_add(d.name, d.ty);
    int binding = g_n_ptvars - 1;
    if (accept_punct("=")) {
        d.init = parse_initializer();
        fix_unsized_array(d.ty, d.init);
        long long value;
        if (g_constexpr_mode && is_integer_type(d.ty) && eval_const_int(d.init, &value)) {
            g_ptvars[binding].has_constant = true;
            g_ptvars[binding].constant = (long long)convert_integer_constant(d.ty, (int64_t)value);
        }
    }
    return d;
}

FuncDef* parse_params_after_lparen(Type* ret_ty, char* name, int line, int col) {
    int variables_at_entry = g_n_ptvars;
    FuncDef* fd = ast_calloc(1, sizeof(FuncDef));
    fd->ret_ty = ret_ty; fd->name = name; fd->line = line; fd->col = col;
    if (check_punct(")")) fd->no_prototype = true;   // () は引数情報なし
    if (!check_punct(")")) {
        for (;;) {
            skip_attributes();   // 仮数部につく C23/GNU 属性
            if (check_punct("...")) {
                next_token();
                fd->variadic = true;
                break;
            }
            if (check_kw("void")) {
                Lexer save_lx = g_lx; Token save_cur = g_cur;
                next_token();
                if (check_punct(")")) break;
                g_lx = save_lx; g_cur = save_cur;
            }
            Type* pt = parse_type(true);
            if (pt == NULL && g_cur.kind == TK_IDENT) {
                // GNU 拡張の型名省略は int として扱う。
                diag_warn(g_cur.line, g_cur.col, "type defaults to 'int' in declaration of '%.*s'",
                          tok_len(&g_cur), tok_text(&g_cur));
                pt = type_make(T_INT);
            }
            if (pt == NULL) {
                diag_error(g_cur.line, g_cur.col, "expected parameter type, got '%.*s'", tok_len(&g_cur), tok_text(&g_cur));
                while (g_cur.kind != TK_EOF && !check_punct(")")) next_token();
                break;
            }
            while (accept_punct("*")) {
                pt = type_pointer_to(pt);
                parse_pointer_qualifiers(pt);
            }
            char* pname = NULL;
            Type* innermost = NULL;
            Type* grouped = NULL;
            if (check_punct("(")) {
                Lexer save_lx = g_lx;
                Token save_cur = g_cur;
                next_token();
                if (check_punct("*")) {
                    grouped = parse_grouped_pointer_chain(&innermost);
                } else {
                    g_lx = save_lx;
                    g_cur = save_cur;
                }
            }
            if (g_cur.kind == TK_IDENT) {
                pname = strndup(tok_text(&g_cur), g_cur.len);
                next_token();
            }
            if (grouped) {
                expect_punct(")");
                finish_grouped_pointer_type(innermost, pt, &fd->has_prototype_array_star);
                pt = grouped;
            }
            Expr* array_bound = NULL;
            if (accept_punct("[")) {
                int bound_line = g_cur.line, bound_col = g_cur.col;
                bool minimum_bound = accept_kw("static");
                unsigned qualifiers = parse_cv_qualifiers();
                if (!minimum_bound) minimum_bound = accept_kw("static");
                if (accept_array_star()) {
                    fd->has_prototype_array_star = true;
                    if (minimum_bound)
                        diag_error(bound_line, bound_col, "static array parameter requires an expression bound");
                } else if (!check_punct("]")) {
                    array_bound = parse_assignment();
                    long long count;
                    if (eval_const_int(array_bound, &count) && count <= 0)
                        diag_error(bound_line, bound_col, "array parameter bound must be positive");
                } else if (minimum_bound) {
                    diag_error(bound_line, bound_col, "static array parameter requires a bound");
                }
                expect_punct("]");
                pt = type_ptr(parse_abstract_array_suffix(pt, &fd->has_prototype_array_star));
                pt->qualifiers = qualifiers;
            } else if (pt->kind == T_ARRAY) {
                pt = type_ptr(pt->elem);
            }
            if (pname) ptvar_add(pname, pt);
            fd->param_types = xrealloc(fd->param_types, sizeof(Type*) * (fd->n_params + 1));
            fd->param_types[fd->n_params] = pt;
            fd->param_names = xrealloc(fd->param_names, sizeof(char*) * (fd->n_params + 1));
            fd->param_names[fd->n_params] = pname ? pname : strdup("");
            fd->param_array_bounds = xrealloc(fd->param_array_bounds, sizeof(Expr*) * (fd->n_params + 1));
            fd->param_array_bounds[fd->n_params] = array_bound;
            fd->n_params++;
            if (accept_punct(",")) continue;
            break;
        }
    }
    expect_punct(")");
    ptvar_truncate(variables_at_entry);
    return fd;
}

static bool parse_global_decl_after_type(Type* t, bool is_static, bool is_extern, int line, int col, int alignment) {
    skip_attributes();
    // `double (cimag)(double complex z)` のような括弧付き関数名
    if (check_punct("(")) {
        Lexer s_lx = g_lx; Token s_cur = g_cur;
        next_token();
        if (g_cur.kind == TK_IDENT) {
            char* nm = strndup(tok_text(&g_cur), g_cur.len);
            next_token();
            if (check_punct(")")) {
                next_token();
                if (check_punct("(")) {
                    next_token();
                    FuncDef* fd = parse_params_after_lparen(t, nm, s_cur.line, s_cur.col);
                    fd->is_static = is_static;
                    skip_attributes();
                    if (check_punct("{")) {
                        next_token();
                        int variables_at_entry = g_n_ptvars;
                        for (int i = 0; i < fd->n_params; i++)
                            if (fd->param_names[i][0]) ptvar_add(fd->param_names[i], fd->param_types[i]);
                        const char* prev = g_current_func_name;
                        g_current_func_name = fd->name;
                        fd->body = parse_block_body();
                        g_current_func_name = prev;
                        ptvar_truncate(variables_at_entry);
                        fd->is_definition = true;
                    } else if (check_punct(";")) {
                        next_token();
                        fd->is_definition = false;
                        alias_register(fd->name);
                        fd->body = NULL;
                    } else {
                        diag_error(g_cur.line, g_cur.col, "expected '{' or ';' after function signature");
                        return false;
                    }
                    g_program.functions = xrealloc(g_program.functions, sizeof(FuncDef*) * (g_program.n_functions + 1));
                    g_program.functions[g_program.n_functions++] = fd;
                    return true;
                }
            }
            free(nm);
        }
        g_lx = s_lx; g_cur = s_cur;
    }
    skip_attributes();
    if (t->kind != T_AUTO && check_punct(";")) {
        if (alignment) diag_error(line, col, "alignment requires an object declaration");
        next_token(); return true;
    }   // struct S {...}; 形式
    Lexer save_lx = g_lx; Token save_cur = g_cur;
    Type* cur = t;
    while (accept_punct("*")) {
        cur = type_pointer_to(cur);
        parse_pointer_qualifiers(cur);
    }
    if (t->kind != T_AUTO && g_cur.kind == TK_IDENT) {
        Token save2_cur = g_cur;
        char* name = strndup(tok_text(&g_cur), g_cur.len);
        next_token();
        if (check_punct("(")) {
            int fnline = save2_cur.line, fncol = save2_cur.col;
            if (alignment) diag_error(fnline, fncol, "alignment on a function");
            next_token();
            FuncDef* fd = parse_params_after_lparen(cur, name, fnline, fncol);
            fd->is_static = is_static;
            skip_attributes();
            if (check_punct(";")) {
                next_token();
                fd->is_definition = false;
                alias_register(fd->name);
                fd->body = NULL;
            } else if (check_punct(",")) {
                // 同じ宣言内で次の宣言子が続く: long f(int), g(int), h();
                next_token();
                fd->is_definition = false;
                alias_register(fd->name);
                fd->body = NULL;
                g_program.functions = xrealloc(g_program.functions, sizeof(FuncDef*) * (g_program.n_functions + 1));
                g_program.functions[g_program.n_functions++] = fd;
                while (g_cur.kind == TK_IDENT) {
                    char* nm2 = strndup(tok_text(&g_cur), g_cur.len);
                    next_token();
                    if (!check_punct("(")) break;
                    next_token();
                    FuncDef* fd2 = parse_params_after_lparen(cur, nm2, g_cur.line, g_cur.col);
                    fd2->is_static = is_static;
                    skip_attributes();
                    fd2->is_definition = false;
                    fd2->body = NULL;
                    alias_register(fd2->name);
                    g_program.functions = xrealloc(g_program.functions, sizeof(FuncDef*) * (g_program.n_functions + 1));
                    g_program.functions[g_program.n_functions++] = fd2;
                    if (check_punct(",")) { next_token(); continue; }
                    if (check_punct(";")) next_token();
                    break;
                }
                return true;
            } else if (check_punct("{")) {
                if (fd->has_prototype_array_star)
                    diag_error(fnline, fncol, "array bound '*' requires function prototype scope");
                next_token();
                int variables_at_entry = g_n_ptvars;
                for (int i = 0; i < fd->n_params; i++) {
                    if (fd->param_names[i][0]) ptvar_add(fd->param_names[i], fd->param_types[i]);
                }
                const char* prev_func_name = g_current_func_name;
                g_current_func_name = fd->name;
                fd->body = parse_block_body();
                g_current_func_name = prev_func_name;
                ptvar_truncate(variables_at_entry);
                fd->is_definition = true;
                if (g_attr_ctor) {
                    g_program.ctors = xrealloc(g_program.ctors, sizeof(FuncDef*) * (g_program.n_ctors + 1));
                    g_program.ctors[g_program.n_ctors++] = fd;
                }
                if (g_attr_dtor) {
                    g_program.dtors = xrealloc(g_program.dtors, sizeof(FuncDef*) * (g_program.n_dtors + 1));
                    g_program.dtors[g_program.n_dtors++] = fd;
                }
            } else {
                diag_error(g_cur.line, g_cur.col, "expected '{' or ';' after function signature");
                return false;
            }
            g_attr_ctor = g_attr_dtor = 0;
            g_program.functions = xrealloc(g_program.functions, sizeof(FuncDef*) * (g_program.n_functions + 1));
            g_program.functions[g_program.n_functions++] = fd;
            return true;
        }
        g_lx = save_lx; g_cur = save_cur;
    }
    // ここに来る場合(例: `void *(*fp)(void)`)、先読みで消費した '*' を戻す。
    g_lx = save_lx; g_cur = save_cur;
    for (;;) {
        int decl_line = g_cur.line, decl_col = g_cur.col;
        Declarator d = parse_declarator(t);
        skip_attributes();   // 宣言子の後ろに付く GNU 属性/アセンブララベル
        if (!d.name) {
            diag_error(g_cur.line, g_cur.col, "expected variable name in global declaration");
            return false;
        }
        if (d.fn) {
            // TYPE (*name(args))(void): 関数ポインタを返す関数。
            d.fn->is_static = is_static;
            skip_attributes();
            if (check_punct("{")) {
                next_token();
                int vars_entry = g_n_ptvars;
                for (int i = 0; i < d.fn->n_params; i++)
                    if (d.fn->param_names[i][0]) ptvar_add(d.fn->param_names[i], d.fn->param_types[i]);
                const char* prev_name = g_current_func_name;
                g_current_func_name = d.fn->name;
                d.fn->body = parse_block_body();
                g_current_func_name = prev_name;
                ptvar_truncate(vars_entry);
                d.fn->is_definition = true;
            } else {
                d.fn->is_definition = false;
            }
            g_program.functions = xrealloc(g_program.functions, sizeof(FuncDef*) * (g_program.n_functions + 1));
            g_program.functions[g_program.n_functions++] = d.fn;
            if (d.fn->is_definition) return true;   // 本体まで読んだので ';' は不要
            if (t->kind != T_AUTO && accept_punct(",")) continue;
            break;
        }
        alias_register(d.name);
        // 関数型の宣言子 (例: extern __typeof(f) g;) は関数宣言として扱う
        if (d.ty && d.ty->kind == T_FUNCTION) {
            FuncDef* fd = ast_calloc(1, sizeof(FuncDef));
            fd->name = d.name;
            fd->ret_ty = d.ty->elem;
            fd->is_definition = false;
            fd->is_static = is_static;
            fd->body = NULL;
            if (d.ty->prototype) {
                FuncDef* p0 = d.ty->prototype;
                fd->n_params = p0->n_params;
                fd->variadic = p0->variadic;
                if (p0->n_params > 0) {
                    fd->param_types = xmalloc(sizeof(Type*) * (size_t)p0->n_params);
                    fd->param_names = xmalloc(sizeof(char*) * (size_t)p0->n_params);
                    fd->param_slots = xcalloc((size_t)p0->n_params, sizeof(int));
                    for (int i = 0; i < p0->n_params; i++) {
                        fd->param_types[i] = p0->param_types ? p0->param_types[i] : type_make(T_INT);
                        fd->param_names[i] = p0->param_names && p0->param_names[i] ? strdup(p0->param_names[i]) : strdup("");
                    }
                }
            }
            g_program.functions = xrealloc(g_program.functions, sizeof(FuncDef*) * (g_program.n_functions + 1));
            g_program.functions[g_program.n_functions++] = fd;
            if (g_cur.kind != TK_EOF && t->kind != T_AUTO && !check_punct(";")) { }
            if (accept_punct(",")) continue;
            break;
        }
        GlobalDecl gd = {0};
        gd.ty = d.ty;
        gd.name = d.name;
        gd.init = d.init;
        gd.is_constexpr = g_constexpr_mode;
        gd.is_extern = is_extern;
        gd.is_thread_local = g_saw_thread_local != 0;
        // C23 12.2p3: constexpr は暗黙に内部連結(static)。
        gd.is_static = is_static || gd.is_constexpr;
        gd.alignment = alignment;
        gd.line = decl_line; gd.col = decl_col;
        g_program.globals = xrealloc(g_program.globals, sizeof(GlobalDecl) * (g_program.n_globals + 1));
        g_program.globals[g_program.n_globals++] = gd;
        if (t->kind != T_AUTO && accept_punct(",")) continue;
        break;
    }
    expect_punct(";");
    g_saw_thread_local = 0;
    return true;
}

static bool parse_top_level(void) {
    int alignment = parse_alignment_specifiers(0);
    if (accept_kw("typedef")) return parse_typedef(NULL);
    if (accept_kw("_Static_assert") || accept_kw("static_assert")) {
        Stmt* assertion = parse_static_assert_rest(g_cur.line, g_cur.col);
        int count = g_program.n_static_assertions;
        g_program.static_assertions = xrealloc(g_program.static_assertions, sizeof(Stmt*) * (count + 1));
        g_program.static_assertions[count] = assertion;
        g_program.n_static_assertions++;
        return true;
    }
    bool is_constexpr = false, is_static = false, is_extern = false;
    for (;;) {
        alignment = parse_alignment_specifiers(alignment);
        if (accept_kw("constexpr")) { is_constexpr = true; continue; }
        if (accept_kw("static")) { is_static = true; continue; }
        if (accept_kw("extern")) { is_extern = true; continue; }
        if (check_kw("_Thread_local")) { g_saw_thread_local = 1; next_token(); continue; }
        if (check_kw("inline") || check_kw("_Noreturn") ||
            check_kw("__inline") || check_kw("__inline__") || check_kw("__forceinline")) { next_token(); continue; }
        break;
    }
    g_constexpr_mode = is_constexpr;
    alignment = parse_alignment_specifiers(alignment);
    int line = g_cur.line, col = g_cur.col;
    Type* t = parse_type(true);
    if (t == NULL) {
        if (check_punct(";")) { next_token(); return true; }
        diag_error(line, col, "expected declaration, got '%.*s'", tok_len(&g_cur), tok_text(&g_cur));
        return false;
    }
    return parse_global_decl_after_type(t, is_static, is_extern, line, col, parse_alignment_specifiers(alignment));
}

void parse_set_std(bool c23) { g_std_c23 = c23; }

Program* parse_program(const char* filename, const char* source, int* err_or_0) {
    (void)filename;
    g_lex_c23 = g_std_c23;   // lex 側の C23 数値拡張も同じ設定に揃える
    program_init();
    ptvar_reset();
    lex_init(&g_lx, source);
    next_token();

    while (g_cur.kind != TK_EOF) {
        if (!parse_top_level()) {
            // トップレベルの同期点は ; またはブロックの末尾。
            while (g_cur.kind != TK_EOF && !check_punct(";")) {
                if (accept_punct("{")) {
                    int depth = 1;
                    while (g_cur.kind != TK_EOF && depth > 0) {
                        if (check_punct("{")) depth++;
                        else if (check_punct("}")) depth--;
                        if (depth == 0) { next_token(); break; }
                        next_token();
                    }
                    continue;
                }
                next_token();
            }
            if (check_punct(";")) next_token();
        }
    }
    if (err_or_0) *err_or_0 = diag_errors();
    return &g_program;
}

int field_size_public(Type* ty) { return field_size(ty); }
int field_align_public(Type* ty) { return field_align(ty); }
