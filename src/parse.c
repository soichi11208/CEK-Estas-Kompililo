#include "parse.h"
#include "diag.h"
#include "sema.h"
#include <string.h>
#include <stdio.h>
#include <inttypes.h>
#include <limits.h>
#include <errno.h>
#include <stdlib.h>

static Lexer g_lx;
static Token g_cur;

Program g_program;

static void program_init(void) { memset(&g_program, 0, sizeof(g_program)); }

static bool g_constexpr_mode;
static const char* g_current_func_name;   // 関数本体の解析中: __func__ 用
static bool g_std_c23 = true;               // -std=c23 のとき true(C17 では C23 専用構文を拒否する)
// 入れ子の case/default を外側の switch に登録する状態。
static int g_parse_switch_depth;      // switch の本体を解析中なら >0
static bool g_in_switch_top;          // switch 本体の直下(case を直接解釈する位置)なら true
static Stmt** g_pending_cases;        // 入れ子で現れた case ラベル
static int g_n_pending_cases;
static int g_case_label_no;           // .Lcase%d に使う独立番号

static void switch_pending_add(Stmt* cs) {
    g_pending_cases = xrealloc(g_pending_cases, sizeof(Stmt*) * (size_t)(g_n_pending_cases + 1));
    g_pending_cases[g_n_pending_cases++] = cs;
}

static int field_size(Type* ty);
bool eval_const_int(Expr* e, long long* out);
static Stmt* parse_static_assert_rest(int line, int col);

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
static Type* type_make(TypeKind kind) {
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

static Type* type_ptr(Type* elem) {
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

typedef struct {
    char* name;
    Type* ty;
    bool is_typedef;
    Type* enum_owner;
    bool has_constant;
    long long constant;
} PtVarEntry;

static PtVarEntry* g_ptvars;
static int g_n_ptvars;

static void ptvar_add(const char* name, Type* ty) {
    if (!name || !ty) return;
    g_ptvars = xrealloc(g_ptvars, sizeof(PtVarEntry) * (g_n_ptvars + 1));
    PtVarEntry* entry = &g_ptvars[g_n_ptvars++];
    entry->name = strdup(name);
    entry->ty = ty;
    entry->is_typedef = false;
    entry->enum_owner = NULL;
    entry->has_constant = false;
}

static PtVarEntry* ptvar_find(const char* name, int len) {
    for (int i = g_n_ptvars - 1; i >= 0; i--) {
        if ((int)strlen(g_ptvars[i].name) == len && memcmp(g_ptvars[i].name, name, len) == 0)
            return &g_ptvars[i];
    }
    return NULL;
}

static Type* ptvar_lookup(const char* name, int len) {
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

static void next_token(void) { g_cur = lex_next(&g_lx); }
static bool check_punct(const char* s) {
    return g_cur.kind == TK_PUNCT && tok_len(&g_cur) == (int)strlen(s)
        && memcmp(tok_text(&g_cur), s, strlen(s)) == 0;
}
static bool check_kw(const char* s) {
    return g_cur.kind == TK_IDENT && tok_is(&g_cur, s);
}
static bool accept_punct(const char* s) { if (check_punct(s)) { next_token(); return true; } return false; }
static bool accept_kw(const char* s) { if (check_kw(s)) { next_token(); return true; } return false; }
// 構文エラー後の同期点(`;` `}` 文頭キーワード)までトークンを進める。
static bool is_sync_token(void) {
    if (check_punct(";") || check_punct("}")) return true;
    if (g_cur.kind != TK_IDENT) return false;
    static const char* sync_kws[] = { "return", "case", "default", "do", "else", NULL };
    for (const char** k = sync_kws; *k; k++)
        if (check_kw(*k)) return true;
    return false;
}
static void expect_punct(const char* s) {
    if (!check_punct(s)) {
        diag_error(g_cur.line, g_cur.col, "expected '%s', got '%.*s'", s, tok_len(&g_cur), tok_text(&g_cur));
        next_token();
        while (g_cur.kind != TK_EOF && !is_sync_token()) next_token();
    } else next_token();
}
static char* eat_ident(void) {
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

static Expr* mk_int(int64_t v, int line, int col) {
    Expr* e = ast_calloc(1, sizeof(Expr));
    e->kind = NK_INT; e->line = line; e->col = col; e->u.int_v = v;
    return e;
}
static Expr* mk_float(double v, int line, int col) {
    Expr* e = ast_calloc(1, sizeof(Expr));
    e->kind = NK_FLOAT; e->line = line; e->col = col; e->u.float_v = v;
    return e;
}
static Expr* mk_char(int64_t v, int line, int col) {
    Expr* e = ast_calloc(1, sizeof(Expr));
    e->kind = NK_CHAR; e->line = line; e->col = col; e->u.char_v = v;
    return e;
}
static Expr* mk_str(char* v, int length, int line, int col) {
    Expr* e = ast_calloc(1, sizeof(Expr));
    e->kind = NK_STR; e->line = line; e->col = col; e->u.str.bytes = v; e->u.str.length = length;
    return e;
}
static Expr* mk_ident(char* name, int line, int col) {
    Expr* e = ast_calloc(1, sizeof(Expr));
    e->kind = NK_IDENT; e->line = line; e->col = col; e->u.ident.name = name;
    return e;
}
static Expr* mk_bin(Op op, Expr* l, Expr* r, int line, int col) {
    Expr* e = ast_calloc(1, sizeof(Expr));
    e->kind = NK_BIN; e->line = line; e->col = col;
    e->u.bin.op = op; e->u.bin.l = l; e->u.bin.r = r;
    return e;
}
static Expr* mk_un(Op op, Expr* e, int line, int col) {
    Expr* out = ast_calloc(1, sizeof(Expr));
    out->kind = NK_UNARY; out->line = line; out->col = col;
    out->u.un.op = op; out->u.un.e = e;
    return out;
}
static Expr* mk_call(Expr* fn, Expr** args, int n_args, int line, int col) {
    Expr* e = ast_calloc(1, sizeof(Expr));
    e->kind = NK_CALL; e->line = line; e->col = col;
    e->u.call.fn = fn; e->u.call.args = args; e->u.call.n_args = n_args;
    return e;
}
static Expr* builtin_float_call(Expr* fn, int line, int col) {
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

static Expr* mk_index(Expr* base, Expr* index, int line, int col) {
    Expr* e = ast_calloc(1, sizeof(Expr));
    e->kind = NK_INDEX; e->line = line; e->col = col;
    e->u.index.base = base; e->u.index.index = index;
    return e;
}
static Expr* mk_field(Expr* base, char* member, int line, int col) {
    Expr* e = ast_calloc(1, sizeof(Expr));
    e->kind = NK_FIELD; e->line = line; e->col = col;
    e->u.field.base = base; e->u.field.member = member;
    return e;
}
static Expr* mk_cast(Type* ty, Expr* e, int line, int col) {
    Expr* out = ast_calloc(1, sizeof(Expr));
    out->kind = NK_CAST; out->line = line; out->col = col;
    out->cast_ty = ty; out->u.sizeof_e.e = e;
    return out;
}
static Expr* mk_sizeof_type(Type* ty, int line, int col) {
    Expr* out = ast_calloc(1, sizeof(Expr));
    out->kind = NK_SIZEOF; out->line = line; out->col = col;
    out->cast_ty = ty;
    return out;
}
static Expr* mk_sizeof_expr(Expr* e, int line, int col) {
    Expr* out = ast_calloc(1, sizeof(Expr));
    out->kind = NK_SIZEOF; out->line = line; out->col = col;
    out->u.sizeof_e.e = e;
    return out;
}
static Expr* mk_ternary(Expr* cond, Expr* then_, Expr* else_, int line, int col) {
    Expr* e = ast_calloc(1, sizeof(Expr));
    e->kind = NK_TERNARY; e->line = line; e->col = col;
    e->u.ternary.cond = cond; e->u.ternary.then_ = then_; e->u.ternary.else_ = else_;
    return e;
}

typedef struct {
    Type* ty;
    char* name;
    Expr* init;
    FuncDef* fn;   // 関数宣言子のときのみ
} Declarator;

static unsigned parse_cv_qualifiers(void);
static Type* parse_type(bool allow_void);
static Type* parse_struct_type(TypeKind kind);
static Type* parse_struct_body(TypeKind kind, char* name);
static Type* parse_enum_type(void);
static void skip_attributes(void);
static void asm_str_content(const char* src, char* buf, size_t cap);
static bool parse_struct_def(TypeKind kind);
static bool parse_enum_def(void);
static bool parse_typedef(Stmt* block);
static Declarator parse_declarator(Type* base);
static Type* parse_type_name(void);
static Expr* parse_ternary(void);

static int parse_alignment_specifiers(int alignment) {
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
static int field_size(Type* ty);
static bool parse_top_level(void);
static Expr* parse_expr(void);
static Expr* parse_assignment(void);
static Expr* parse_ternary(void);
static Expr* parse_log_or(void);
static Expr* parse_log_and(void);
static Expr* parse_bit_or(void);
static Expr* parse_bit_xor(void);
static Expr* parse_bit_and(void);
static Expr* parse_equality(void);
static Expr* parse_relational(void);
static Expr* parse_shift(void);
static Expr* parse_additive(void);
static Expr* parse_multiplicative(void);
static Expr* parse_unary(void);
static Expr* parse_primary(void);
static Expr* parse_postfix(Expr* e);
static Expr* parse_sizeof_expr(void);
static Expr* parse_initializer(void);
static Stmt* parse_stmt(void);
static Stmt* parse_block(void);
static Stmt* parse_block_body(void);
static Stmt* parse_decl_or_block_of_decls(Type* base, int line, int col, bool is_static, bool is_extern, int alignment);
static bool parse_global_decl_after_type(Type* t, bool is_static, bool is_extern, int line, int col, int alignment);
static FuncDef* parse_params_after_lparen(Type* ret_ty, char* name, int line, int col);

static Type* parse_grouped_pointer_chain(Type** innermost);
static void finish_grouped_pointer_type(Type* innermost, Type* base, bool* has_prototype_star);

static void parse_pointer_qualifiers(Type* pointer) {
    pointer->qualifiers = parse_cv_qualifiers();
    while (accept_kw("_Atomic")) {
        pointer->is_atomic = true;
        pointer->qualifiers |= parse_cv_qualifiers();
    }
}

static Type* parse_function_pointer_type(Type* result) {
    Type* type = type_ptr(result);
    int line = g_cur.line, col = g_cur.col;
    if (accept_punct("("))
        type->prototype = parse_params_after_lparen(result, NULL, line, col);
    return type;
}

static Stmt* mk_block(void);
static void block_add(Stmt* block, Stmt* s);
static bool check_punct_next_is_colon(void);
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

static unsigned* decode_wstring_token(const Token* tok, bool utf16, int* out_n) {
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

static char* decode_string_token(const Token* tok, int* out_len) {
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
static Expr* parse_integer_literal(const Token* tok) {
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

static double eval_float_token(const Token* tok, bool* single_precision, bool* half_precision,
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

static int field_size(Type* ty) {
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

static Type* parse_type(bool allow_void);
static Type* parse_struct_type(TypeKind kind);
static Type* parse_struct_body(TypeKind kind, char* name);
static Type* parse_enum_type(void);
static void skip_attributes(void);
static Declarator parse_declarator(Type* base);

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
                    if (g_cur.kind == TK_IDENT) {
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
static void scan_attribute_names(void) {
}

static void skip_attributes(void) {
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

static bool parse_struct_def(TypeKind kind) {
    char* name = NULL;
    if (g_cur.kind == TK_IDENT) { name = strndup(tok_text(&g_cur), g_cur.len); next_token(); }
    Type* t = parse_struct_body(kind, name);
    if (!t) return false;
    skip_attributes();
    if (check_punct(";")) { next_token(); return true; }
    return parse_global_decl_after_type(t, false, false, g_cur.line, g_cur.col, 0);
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

static bool eval_typed_const_int(Expr* e, int64_t* value, Type** type);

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

static bool parse_enum_def(void) {
    Type* t = parse_enum_type();
    if (!t) return false;
    if (check_punct(";")) { next_token(); return true; }
    return parse_global_decl_after_type(t, false, false, g_cur.line, g_cur.col, 0);
}

static Type* parse_abstract_array_suffix(Type* t, bool* has_prototype_star);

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

static bool parse_typedef(Stmt* block) {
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

static Type* parse_type(bool allow_void) {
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
        if (!is_unsigned) { if (!accept_kw("signed")) { accept_kw("__signed__") || accept_kw("__signed"); } }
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

static Expr* parse_initializer(void) {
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
static void fix_unsized_array(Type* t, Expr* init) {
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

static Declarator parse_declarator(Type* base) {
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
                if (accept_punct("=")) d.init = parse_initializer();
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
declarator_suffix:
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

static Expr* parse_assignment(void);
static Expr* parse_ternary(void);
static Expr* parse_log_or(void);
static Expr* parse_log_and(void);
static Expr* parse_bit_or(void);
static Expr* parse_bit_xor(void);
static Expr* parse_bit_and(void);
static Expr* parse_equality(void);
static Expr* parse_relational(void);
static Expr* parse_shift(void);
static Expr* parse_additive(void);
static Expr* parse_multiplicative(void);
static Expr* parse_unary(void);
static Expr* parse_primary(void);
static Expr* parse_postfix(Expr* e);
static Expr* parse_sizeof_expr(void);

static Expr* parse_assignment(void) {
    Expr* left = parse_ternary();
    if (g_cur.kind == TK_PUNCT) {
        const char* s = tok_text(&g_cur);
        int n = tok_len(&g_cur);
        if (n > 0 && n <= 3) {
            char buf[4] = {0};
            memcpy(buf, s, n); buf[n] = '\0';
            if (strcmp(buf, "=") == 0 || strcmp(buf, "+=") == 0 || strcmp(buf, "-=") == 0
                || strcmp(buf, "*=") == 0 || strcmp(buf, "/=") == 0 || strcmp(buf, "%=") == 0
                || strcmp(buf, "<<=") == 0 || strcmp(buf, ">>=") == 0
                || strcmp(buf, "&=") == 0 || strcmp(buf, "^=") == 0 || strcmp(buf, "|=") == 0) {
                Op op;
                if (strcmp(buf, "=") == 0) op = OP_ASSIGN;
                else if (strcmp(buf, "+=") == 0) op = OP_ADD_ASSIGN;
                else if (strcmp(buf, "-=") == 0) op = OP_SUB_ASSIGN;
                else if (strcmp(buf, "*=") == 0) op = OP_MUL_ASSIGN;
                else if (strcmp(buf, "/=") == 0) op = OP_DIV_ASSIGN;
                else if (strcmp(buf, "%=") == 0) op = OP_MOD_ASSIGN;
                else if (strcmp(buf, "<<=") == 0) op = OP_SHL_ASSIGN;
                else if (strcmp(buf, ">>=") == 0) op = OP_SHR_ASSIGN;
                else if (strcmp(buf, "&=") == 0) op = OP_AND_ASSIGN;
                else if (strcmp(buf, "^=") == 0) op = OP_XOR_ASSIGN;
                else op = OP_OR_ASSIGN;
                int line = g_cur.line, col = g_cur.col;
                next_token();
                Expr* right = parse_assignment();
                return mk_bin(op, left, right, line, col);
            }
        }
    }
    return left;
}

static Expr* parse_ternary(void) {
    Expr* cond = parse_log_or();
    if (check_punct("?")) {
        int line = g_cur.line, col = g_cur.col;
        next_token();
        Expr* then_ = parse_expr();   // 第2オペランドは expression(カンマ演算子を含む)
        expect_punct(":");
        Expr* else_ = parse_ternary();
        return mk_ternary(cond, then_, else_, line, col);
    }
    return cond;
}

static Expr* parse_log_or(void) {
    Expr* left = parse_log_and();
    while (accept_punct("||")) {
        int line = g_cur.line, col = g_cur.col;
        Expr* right = parse_log_and();
        left = mk_bin(OP_LOG_OR, left, right, line, col);
    }
    return left;
}
static Expr* parse_log_and(void) {
    Expr* left = parse_bit_or();
    while (accept_punct("&&")) {
        int line = g_cur.line, col = g_cur.col;
        Expr* right = parse_bit_or();
        left = mk_bin(OP_LOG_AND, left, right, line, col);
    }
    return left;
}
static Expr* parse_bit_or(void) {
    Expr* left = parse_bit_xor();
    while (accept_punct("|")) {
        int line = g_cur.line, col = g_cur.col;
        Expr* right = parse_bit_xor();
        left = mk_bin(OP_BIT_OR, left, right, line, col);
    }
    return left;
}
static Expr* parse_bit_xor(void) {
    Expr* left = parse_bit_and();
    while (accept_punct("^")) {
        int line = g_cur.line, col = g_cur.col;
        Expr* right = parse_bit_and();
        left = mk_bin(OP_BIT_XOR, left, right, line, col);
    }
    return left;
}
static Expr* parse_bit_and(void) {
    Expr* left = parse_equality();
    while (accept_punct("&")) {
        int line = g_cur.line, col = g_cur.col;
        Expr* right = parse_equality();
        left = mk_bin(OP_BIT_AND, left, right, line, col);
    }
    return left;
}
static Expr* parse_equality(void) {
    Expr* left = parse_relational();
    for (;;) {
        if (check_punct("==") || check_punct("!=")) {
            int line = g_cur.line, col = g_cur.col;
            Op op = check_punct("==") ? OP_EQ : OP_NE;
            next_token();
            Expr* right = parse_relational();
            left = mk_bin(op, left, right, line, col);
        } else break;
    }
    return left;
}
static Expr* parse_relational(void) {
    Expr* left = parse_shift();
    for (;;) {
        if (check_punct("<") || check_punct("<=") || check_punct(">") || check_punct(">=")) {
            int line = g_cur.line, col = g_cur.col;
            Op op;
            if (check_punct("<")) op = OP_LT;
            else if (check_punct("<=")) op = OP_LE;
            else if (check_punct(">")) op = OP_GT;
            else op = OP_GE;
            next_token();
            Expr* right = parse_shift();
            left = mk_bin(op, left, right, line, col);
        } else break;
    }
    return left;
}
static Expr* parse_shift(void) {
    Expr* left = parse_additive();
    for (;;) {
        if (check_punct("<<") || check_punct(">>")) {
            int line = g_cur.line, col = g_cur.col;
            Op op = check_punct("<<") ? OP_SHL : OP_SHR;
            next_token();
            Expr* right = parse_additive();
            left = mk_bin(op, left, right, line, col);
        } else break;
    }
    return left;
}
static Expr* parse_additive(void) {
    Expr* left = parse_multiplicative();
    for (;;) {
        if (check_punct("+") || check_punct("-")) {
            int line = g_cur.line, col = g_cur.col;
            Op op = check_punct("+") ? OP_ADD : OP_SUB;
            next_token();
            Expr* right = parse_multiplicative();
            left = mk_bin(op, left, right, line, col);
        } else break;
    }
    return left;
}
static Expr* parse_multiplicative(void) {
    Expr* left = parse_unary();
    for (;;) {
        if (check_punct("*") || check_punct("/") || check_punct("%")) {
            int line = g_cur.line, col = g_cur.col;
            Op op;
            if (check_punct("*")) op = OP_MUL;
            else if (check_punct("/")) op = OP_DIV;
            else op = OP_MOD;
            next_token();
            Expr* right = parse_unary();
            left = mk_bin(op, left, right, line, col);
        } else break;
    }
    return left;
}


static bool accept_array_star(void) {
    if (!check_punct("*")) return false;
    Lexer save_lx = g_lx;
    Token save_cur = g_cur;
    next_token();
    if (check_punct("]")) return true;
    g_lx = save_lx;
    g_cur = save_cur;
    return false;
}

static Type* parse_abstract_array_suffix(Type* t, bool* has_prototype_star) {
    int dims[8];
    Expr* lengths[8] = {0};
    int nd = 0;
    while (accept_punct("[")) {
        long long count = 0;
        Expr* runtime_length = NULL;
        if (has_prototype_star && accept_array_star()) {
            *has_prototype_star = true;
        } else if (!check_punct("]")) {
            Expr* size = parse_assignment();
            if (!eval_const_int(size, &count)) runtime_length = size;
        }
        expect_punct("]");
        if (nd < 8) {
            dims[nd] = (int)count;
            lengths[nd++] = runtime_length;
        }
    }
    for (int i = nd - 1; i >= 0; i--) {
        Type* at = type_make(T_ARRAY);
        at->elem = t;
        at->array_count = dims[i];
        at->vla_len = lengths[i];
        t = at;
    }
    return t;
}

static Type* parse_grouped_pointer_chain(Type** innermost) {
    Type* pointers = NULL;
    while (accept_punct("*")) {
        pointers = type_ptr(pointers);
        parse_pointer_qualifiers(pointers);
        if (!*innermost) *innermost = pointers;
    }
    return pointers;
}

static void finish_grouped_pointer_type(Type* innermost, Type* base, bool* has_prototype_star) {
    int line = g_cur.line, col = g_cur.col;
    if (accept_punct("(")) {
        innermost->elem = base;
        innermost->prototype = parse_params_after_lparen(base, NULL, line, col);
    } else {
        innermost->elem = parse_abstract_array_suffix(base, has_prototype_star);
    }
}

static Type* parse_type_name(void) {
    Type* base = parse_type(true);
    if (!base) return NULL;
    while (accept_punct("*")) {
        base = type_ptr(base);
        parse_pointer_qualifiers(base);
    }
    if (check_punct("(")) {
        Lexer save_lx = g_lx;
        Token save_cur = g_cur;
        next_token();
        if (check_punct("*")) {
            Type* innermost = NULL;
            Type* pointers = parse_grouped_pointer_chain(&innermost);
            expect_punct(")");
            finish_grouped_pointer_type(innermost, base, NULL);
            return pointers;
        }
        g_lx = save_lx;
        g_cur = save_cur;
    }
    return parse_abstract_array_suffix(base, NULL);
}

static Expr* parse_sizeof_expr(void) {
    int line = g_cur.line, col = g_cur.col;
    next_token();
    if (accept_punct("(")) {
        Lexer save_lx = g_lx;
        Token save_cur = g_cur;
        Type* t = parse_type_name();
        if (t != NULL && check_punct(")")) {
            next_token();
            return mk_sizeof_type(t, line, col);
        }
        g_lx = save_lx; g_cur = save_cur;
        Expr* e = parse_expr();
        expect_punct(")");
        return mk_sizeof_expr(e, line, col);
    }
    Expr* e = parse_unary();
    return mk_sizeof_expr(e, line, col);
}

static Expr* parse_alignof(void) {
    int line = g_cur.line, col = g_cur.col;
    next_token();
    expect_punct("(");
    Type* type = parse_type_name();
    expect_punct(")");
    if (type && type->kind == T_AUTO) {
        Expr* expr = ast_calloc(1, sizeof(Expr));
        expr->kind = NK_ALIGNOF;
        expr->line = line;
        expr->col = col;
        expr->cast_ty = type;
        return expr;
    }
    int alignment = object_type_alignment(type);
    if (!alignment) diag_error(line, col, "'alignof' requires a complete object type");
    Expr* expr = mk_int(alignment, line, col);
    expr->ty = type_make(T_ULONG);
    return expr;
}

static Expr* parse_unary(void) {
    if (check_kw("sizeof")) return parse_sizeof_expr();
    if (check_kw("alignof") || check_kw("_Alignof")) return parse_alignof();
    if (check_kw("__real__") || check_kw("__imag__")) {
        bool real = check_kw("__real__");
        int line = g_cur.line, col = g_cur.col;
        next_token();
        Expr* e = parse_unary();
        Expr* p = ast_calloc(1, sizeof(Expr));
        p->kind = real ? NK_CREAL : NK_CIMAG;
        p->line = line; p->col = col;
        p->u.cpart.e = e;
        return p;
    }
    if (check_punct("++") || check_punct("--")) {
        int line = g_cur.line, col = g_cur.col;
        Op op = check_punct("++") ? OP_INC : OP_DEC;
        next_token();
        Expr* e = parse_unary();
        return mk_un(op, e, line, col);
    }
    if (check_punct("!")) {
        int line = g_cur.line, col = g_cur.col;
        next_token();
        Expr* e = parse_unary();
        return mk_un(OP_NOT, e, line, col);
    }
    if (check_punct("~")) {
        int line = g_cur.line, col = g_cur.col;
        next_token();
        Expr* e = parse_unary();
        return mk_un(OP_BIT_NOT, e, line, col);
    }
    if (check_punct("-")) {
        int line = g_cur.line, col = g_cur.col;
        next_token();
        Expr* e = parse_unary();
        return mk_un(OP_NEG, e, line, col);
    }
    if (check_punct("+")) {
        int line = g_cur.line, col = g_cur.col;
        next_token();
        Expr* e = parse_unary();
        return mk_un(OP_POS, e, line, col);
    }
    if (check_punct("&") && !check_punct("&&")) {
        int line = g_cur.line, col = g_cur.col;
        next_token();
        Expr* e = parse_unary();
        return mk_un(OP_ADDR, e, line, col);
    }
    if (check_punct("*")) {
        int line = g_cur.line, col = g_cur.col;
        next_token();
        Expr* e = parse_unary();
        return mk_un(OP_DEREF, e, line, col);
    }
    if (check_punct("(")) {
        int cline = g_cur.line, ccol = g_cur.col;
        Lexer save_lx = g_lx;
        Token save_cur = g_cur;
        next_token();
        Type* t = parse_type_name();
        if (t != NULL && check_punct(")")) {
            next_token();
            if (check_punct("{")) {
                Expr* cl = ast_calloc(1, sizeof(Expr));
                cl->kind = NK_COMPOUND;
                cl->line = cline; cl->col = ccol;
                cl->cast_ty = t;
                cl->u.compound.init = parse_initializer();
                fix_unsized_array(t, cl->u.compound.init);
                return parse_postfix(cl);
            }
            Expr* e = parse_unary();
            return mk_cast(t, e, cline, ccol);
        }
        g_lx = save_lx; g_cur = save_cur;
        next_token();
        if (check_punct("{")) {
            Stmt* blk = parse_block();
            expect_punct(")");
            Expr* se = ast_calloc(1, sizeof(Expr));
            se->kind = NK_STMT_EXPR;
            se->line = cline; se->col = ccol;
            se->u.stmt_expr.block = blk;
            return parse_postfix(se);
        }
        Expr* e = parse_expr();   // カンマ演算子を含む完全式
        expect_punct(")");
        return parse_postfix(e);
    }
    return parse_postfix(parse_primary());
}

static Expr* parse_postfix(Expr* e) {
    for (;;) {
        int line = g_cur.line, col = g_cur.col;
        if (check_punct(".")) {
            next_token();
            char* member = eat_ident();
            if (member) e = mk_field(e, member, line, col);
            continue;
        }
        if (check_punct("->")) {
            next_token();
            char* member = eat_ident();
            if (member) e = mk_field(e, member, line, col);
            continue;
        }
        if (check_punct("(")) {
            next_token();
            Expr** args = NULL;
            int n_args = 0;
            if (!check_punct(")")) {
                for (;;) {
                    Expr* arg = parse_assignment();
                    if (n_args == 0) args = xmalloc(sizeof(Expr*) * 8);
                    else if (n_args >= 8 && (n_args & (n_args - 1)) == 0)
                        args = xrealloc(args, sizeof(Expr*) * (size_t)(n_args * 2));
                    args[n_args++] = arg;
                    if (accept_punct(",")) continue;
                    break;
                }
            }
            expect_punct(")");
            Expr* c = mk_call(e, args, n_args, line, col);
            Expr* b = builtin_float_call(e, line, col);
            e = b ? b : c;
            continue;
        }
        if (check_punct("[")) {
            next_token();
            Expr* idx = parse_assignment();
            expect_punct("]");
            e = mk_index(e, idx, line, col);
            continue;
        }
        if (check_punct("++")) { next_token(); e = mk_un(OP_POSTINC, e, line, col); continue; }
        if (check_punct("--")) { next_token(); e = mk_un(OP_POSTDEC, e, line, col); continue; }
        break;
    }
    return e;
}

// offsetof のメンバー指定子を辿る。匿名 struct/union メンバの中も再帰で探す
static bool offsetof_member(Type* cur, const char* mem, long long* off, Type** out) {
    if (!cur || (cur->kind != T_STRUCT && cur->kind != T_UNION)) return false;
    if (cur->struct_id < 0 || cur->struct_id >= g_program.n_type_defs) return false;
    TypeDef* td = &g_program.type_defs[cur->struct_id];
    for (int k = 0; k < td->n_fields; k++) {
        if (td->fields[k].name && strcmp(td->fields[k].name, mem) == 0) {
            *off += td->fields[k].offset;
            *out = td->fields[k].ty;
            return true;
        }
    }
    for (int k = 0; k < td->n_fields; k++) {
        if (td->fields[k].name && td->fields[k].name[0]) continue;   // 名前付きはスキップ
        if (!td->fields[k].ty) continue;
        long long add = 0;
        Type* inner = NULL;
        if (offsetof_member(td->fields[k].ty, mem, &add, &inner)) {
            *off += td->fields[k].offset + add;
            *out = inner;
            return true;
        }
    }
    return false;
}

static Expr* parse_primary(void) {
    int line = g_cur.line, col = g_cur.col;
    // 関数名の文字列: __func__ (C99) と GNU の __FUNCTION__ 別名
    if (g_cur.kind == TK_IDENT && (tok_is(&g_cur, "__func__") || tok_is(&g_cur, "__FUNCTION__"))) {
        int lf = g_cur.line, cf = g_cur.col;
        const char* fname = g_current_func_name ? g_current_func_name : "";
        Expr* literal = mk_str(strdup(fname), (int)strlen(fname), lf, cf);
        next_token();
        return literal;
    }
    if (g_cur.kind == TK_INT) {
        Expr* literal = parse_integer_literal(&g_cur);
        next_token();
        return literal;
    }
    if (g_cur.kind == TK_FLOAT) {
        bool single, half, ldouble;
        long double lv = 0.0L;
        double v = eval_float_token(&g_cur, &single, &half, &ldouble, &lv);
        int line_f = g_cur.line, col_f = g_cur.col;
        const char* tx = tok_text(&g_cur);
        int tl = g_cur.len;
        // 虚数接尾辞: 末尾 2 文字のいずれかに i/I/j/J (2.0i / 2.0fi / 2.0if)
        bool imag = tl > 0 && tl <= 40;
        if (imag) {
            char c1 = tx[tl-1];
            char c2 = tl >= 2 ? tx[tl-2] : 0;
            bool i1 = (c1=='i'||c1=='I'||c1=='j'||c1=='J');
            bool i2 = (c2=='i'||c2=='I'||c2=='j'||c2=='J');
            imag = i1 || (i2 && (c1=='f'||c1=='F'));
        }
        if (imag) {
            next_token();
            Expr* c = ast_calloc(1, sizeof(Expr));
            c->kind = NK_CPLX; c->line = line_f; c->col = col_f;
            c->u.cplx.re = 0.0; c->u.cplx.im = v;
            return c;
        }
        next_token();
        Expr* literal = mk_float(v, line_f, col_f);
        literal->float_ld = lv;
        if (half) literal->ty = type_make(T_HALF);
        else if (single) literal->ty = type_make(T_FLOAT);
        else if (ldouble) literal->ty = type_make(T_LONGDOUBLE);
        return literal;
    }
    if (g_cur.kind == TK_CHAR) {
        int64_t value = 0;
        bool uns = false;
        if (!decode_character_constant(tok_text(&g_cur), g_cur.len, &value, &uns))
            diag_error(line, col, "invalid character constant");
        const char* spelling = tok_text(&g_cur);
        TypeKind kind = T_INT;
        if (uns) kind = spelling[0] == 'U' ? T_UINT : spelling[1] == '8' ? T_UCHAR : T_USHORT;
        Expr* literal = mk_char(value, line, col);
        literal->ty = type_make(kind);
        next_token();
        return literal;
    }
    if (g_cur.kind == TK_STR) {
        int line_s = g_cur.line, col_s = g_cur.col;
        Lexer saved_lexer = g_lx;
        Token saved_token = g_cur;
        int encoding = 0;
        while (g_cur.kind == TK_STR) {
            const char* text = tok_text(&g_cur);
            int prefix = *text == '"' ? 0 : *text == 'u' && text[1] == '8' ? '8' : *text;
            if (prefix) {
                if (encoding && encoding != prefix)
                    diag_error(g_cur.line, g_cur.col, "incompatible string literal prefixes");
                else encoding = prefix;
            }
            next_token();
        }
        g_lx = saved_lexer;
        g_cur = saved_token;

        if (encoding && encoding != '8') {
            int count = 0;
            unsigned* units = NULL;
            while (g_cur.kind == TK_STR) {
                int n = 0;
                unsigned* part = decode_wstring_token(&g_cur, encoding == 'u', &n);
                units = xrealloc(units, sizeof(unsigned) * (size_t)(count + n + 1));
                memcpy(units + count, part, sizeof(unsigned) * (size_t)(n + 1));
                count += n;
                free(part);
                next_token();
            }
            Expr* literal = ast_calloc(1, sizeof(Expr));
            literal->kind = NK_WSTR;
            literal->line = line_s;
            literal->col = col_s;
            literal->u.wstr.cps = units;
            literal->u.wstr.n = count;
            TypeKind element = encoding == 'u' ? T_USHORT : encoding == 'U' ? T_UINT : T_INT;
            literal->ty = type_make(T_ARRAY);
            literal->ty->elem = type_make(element);
            literal->ty->array_count = count + 1;
            literal->ty->size = field_size(literal->ty);
            return literal;
        }
        int len = 0;
        char* bytes = NULL;
        while (g_cur.kind == TK_STR) {
            int n = 0;
            char* part = decode_string_token(&g_cur, &n);
            bytes = xrealloc(bytes, (size_t)len + (size_t)n + 1);
            memcpy(bytes + len, part, (size_t)n + 1);
            len += n;
            free(part);
            next_token();
        }
        Expr* literal = mk_str(bytes, len, line_s, col_s);
        if (encoding == '8') {
            literal->ty = type_make(T_ARRAY);
            literal->ty->elem = type_make(T_UCHAR);
            literal->ty->array_count = len + 1;
            literal->ty->size = len + 1;
        }
        return literal;
    }
    if (check_kw("__builtin_trap")) {
        next_token(); expect_punct("("); expect_punct(")");
        Expr* e = ast_calloc(1, sizeof(Expr));
        e->kind = NK_ASM; e->line = line; e->col = col;
        e->u.asm_e.tmpl = strdup("ud2");
        return e;
    }
    if (check_kw("__builtin_prefetch")) {
        next_token(); expect_punct("(");
        while (!check_punct(")") && g_cur.kind != TK_EOF) {
            parse_assignment();
            if (check_punct(",")) next_token();
        }
        expect_punct(")");
        Expr* e = ast_calloc(1, sizeof(Expr));
        e->kind = NK_INT; e->u.int_v = 0; e->line = line; e->col = col;
        return e;
    }
    {
        int bcode = -1;
        if (check_kw("__builtin_bswap16")) bcode = 0;
        else if (check_kw("__builtin_bswap32")) bcode = 1;
        else if (check_kw("__builtin_bswap64")) bcode = 2;
        if (bcode >= 0) {
            next_token(); expect_punct("(");
            Expr* arg = parse_assignment();
            expect_punct(")");
            Expr* e = ast_calloc(1, sizeof(Expr));
            e->kind = NK_BUILTIN1; e->line = line; e->col = col;
            e->u.builtin1.code = bcode; e->u.builtin1.arg = arg;
            return e;
        }
    }
    {
        int kind = -1, wide = 0;
        if (check_kw("__builtin_clz")) { kind = 0; next_token(); if (check_kw("ll")) { wide = 2; next_token(); } else if (check_kw("l")) { wide = 1; next_token(); } }
        else if (check_kw("__builtin_ctz")) { kind = 1; next_token(); if (check_kw("ll")) { wide = 2; next_token(); } else if (check_kw("l")) { wide = 1; next_token(); } }
        else if (check_kw("__builtin_popcount")) { kind = 2; next_token(); if (check_kw("ll")) { wide = 2; next_token(); } else if (check_kw("l")) { wide = 1; next_token(); } }
        if (kind >= 0) {
            expect_punct("(");
            Expr* arg = parse_assignment();
            expect_punct(")");
            Expr* e = ast_calloc(1, sizeof(Expr));
            e->kind = NK_BUILTIN1; e->line = line; e->col = col;
            e->u.builtin1.code = 10 + kind * 10 + (wide ? 1 : 0); e->u.builtin1.arg = arg;
            return e;
        }
    }
    if (check_kw("__builtin_assume_aligned")) {
        next_token(); expect_punct("(");
        Expr* arg = parse_assignment();
        while (accept_punct(",")) parse_assignment();
        expect_punct(")");
        return arg;
    }
    if (check_kw("__builtin_expect")) {
        next_token();
        expect_punct("(");
        Expr* e = parse_assignment();
        if (accept_punct(",")) { Expr* v = parse_assignment(); (void)v; }
        expect_punct(")");
        return e;
    }
    if (check_kw("__builtin_constant_p")) {
        next_token();
        expect_punct("(");
        Expr* e = parse_assignment();
        expect_punct(")");
        long long cv = 0;
        bool is_const = eval_const_int(e, &cv);
        return mk_int(is_const ? 1 : 0, line, col);
    }
    if (check_kw("__builtin_types_compatible_p")) {
        next_token();
        expect_punct("(");
        Type* a = parse_type_name();
        expect_punct(",");
        Type* b = parse_type_name();
        expect_punct(")");
        bool same = a && b && a->kind == b->kind;
        if (same && a->kind == T_POINTER) same = a->elem && b->elem && a->elem->kind == b->elem->kind;
        if (same && (a->kind == T_STRUCT || a->kind == T_UNION)) same = a->struct_id == b->struct_id;
        return mk_int(same ? 1 : 0, line, col);
    }
    if (check_kw("__builtin_unreachable")) {
        next_token();
        expect_punct("(");
        expect_punct(")");
        return mk_int(0, line, col);
    }
    if (accept_kw("__cek_atomic_is_lock_free")) {
        expect_punct("(");
        Expr* pointer = parse_assignment();
        expect_punct(")");
        Expr* query = ast_calloc(1, sizeof(Expr));
        query->kind = NK_ATOMIC_IS_LOCK_FREE;
        query->line = line;
        query->col = col;
        query->u.lock_free.pointer = pointer;
        return query;
    }
    if (check_kw("__cek_atomic_thread_fence") || check_kw("__cek_atomic_signal_fence")) {
        bool signal = check_kw("__cek_atomic_signal_fence");
        next_token();
        expect_punct("(");
        Expr* order = parse_assignment();
        expect_punct(")");
        Expr* fence = ast_calloc(1, sizeof(Expr));
        fence->kind = NK_ATOMIC_FENCE;
        fence->line = line;
        fence->col = col;
        fence->u.fence.order = order;
        fence->u.fence.signal = signal;
        return fence;
    }
    Op fetch_op = OP_ASSIGN;
    if (check_kw("__atomic_fetch_add") || check_kw("__builtin_atomic_fetch_add")) fetch_op = OP_ADD;
    else if (check_kw("__atomic_fetch_sub") || check_kw("__builtin_atomic_fetch_sub")) fetch_op = OP_SUB;
    else if (check_kw("__cek_atomic_fetch_and")) fetch_op = OP_BIT_AND;
    else if (check_kw("__cek_atomic_fetch_or")) fetch_op = OP_BIT_OR;
    else if (check_kw("__cek_atomic_fetch_xor")) fetch_op = OP_BIT_XOR;
    if (fetch_op != OP_ASSIGN || check_kw("__cek_atomic_compare_exchange") ||
        check_kw("__cek_atomic_exchange")) {
        bool compare = check_kw("__cek_atomic_compare_exchange");
        bool exchange = compare || check_kw("__cek_atomic_exchange");
        int line_a = g_cur.line, col_a = g_cur.col;
        next_token();
        expect_punct("(");
        Expr* addr = parse_assignment();
        expect_punct(",");
        Expr* expected = compare ? parse_assignment() : NULL;
        if (compare) expect_punct(",");
        Expr* val = parse_assignment();
        expect_punct(")");
        Expr* ae = ast_calloc(1, sizeof(Expr));
        ae->kind = NK_ATOMICRMW; ae->line = line_a; ae->col = col_a;
        ae->u.armw.addr = addr; ae->u.armw.val = val; ae->u.armw.expected = expected; ae->u.armw.fetch_op = fetch_op; ae->u.armw.exchange = exchange;
        return ae;
    }
    if (check_kw("__builtin_va_start")) {
        next_token();
        expect_punct("(");
        Expr* ap = parse_assignment();
        if (accept_punct(",")) {   // GCC 互換: __builtin_va_start(ap, last)
            Expr* last = parse_assignment();
            (void)last;
        }
        expect_punct(")");
        Expr* e = ast_calloc(1, sizeof(Expr));
        e->kind = NK_VA_START; e->line = line; e->col = col;
        e->u.va.ap = ap;
        return e;
    }
    if (check_kw("__builtin_va_arg")) {
        next_token();
        expect_punct("(");
        Expr* ap = parse_assignment();
        expect_punct(",");
        Type* t = parse_type_name();
        expect_punct(")");
        Expr* e = ast_calloc(1, sizeof(Expr));
        e->kind = NK_VA_ARG; e->line = line; e->col = col;
        e->u.va.ap = ap;
        e->cast_ty = t;
        return e;
    }
    if (check_kw("__builtin_offsetof") || check_kw("offsetof")) {
        next_token();
        expect_punct("(");
        Type* t = parse_type_name();
        expect_punct(",");
        long long off = 0;
        Type* cur = t;
        for (;;) {
            if (g_cur.kind != TK_IDENT) break;
            char* mem = strndup(tok_text(&g_cur), g_cur.len);
            next_token();
            if (cur && (cur->kind == T_STRUCT || cur->kind == T_UNION)) {
                if (cur->struct_id < 0 || cur->struct_id >= g_program.n_type_defs) {
                    diag_error(line, col, "offsetof of incomplete type '%s'", cur->struct_name);
                    break;
                }
                Type* nxt = NULL;
                if (offsetof_member(cur, mem, &off, &nxt)) cur = nxt;
                else { diag_error(line, col, "no member named '%s' in offsetof", mem); break; }
            }
            while (accept_punct("[")) {
                Expr* ie = parse_ternary();
                long long idx = 0;
                eval_const_int(ie, &idx);
                expect_punct("]");
                if (cur && cur->kind == T_ARRAY) { off += idx * field_size(cur->elem); cur = cur->elem; }
                else if (cur && cur->kind == T_POINTER) { off += idx * field_size(cur->elem); cur = cur->elem; }
            }
            if (!accept_punct(".")) break;
        }
        expect_punct(")");
        return mk_int((int64_t)off, line, col);
    }
    if ((check_kw("true") || check_kw("false")) && g_std_c23) {
        bool v = check_kw("true");
        next_token();
        Expr* literal = mk_int(v ? 1 : 0, line, col);
        literal->ty = type_make(T_BOOL);
        return literal;
    }
    if (check_kw("nullptr") && g_std_c23) {
        next_token();
        Expr* nl = ast_calloc(1, sizeof(Expr));
        nl->kind = NK_NULL;
        nl->line = line; nl->col = col;
        return nl;
    }
    if (check_kw("_Generic")) {
        next_token();
        expect_punct("(");
        Expr* ctrl = parse_assignment();
        expect_punct(",");
        Expr* g = ast_calloc(1, sizeof(Expr));
        g->kind = NK_GENERIC;
        g->line = line; g->col = col;
        g->u.generic.ctrl = ctrl;
        g->u.generic.def = -1;
        while (!check_punct(")") && g_cur.kind != TK_EOF) {
            if (accept_kw("default")) {
                expect_punct(":");
                Expr* val = parse_assignment();
                g->u.generic.exprs = xrealloc(g->u.generic.exprs, sizeof(Expr*) * (g->u.generic.n + 1));
                g->u.generic.tys = xrealloc(g->u.generic.tys, sizeof(Type*) * (g->u.generic.n + 1));
                g->u.generic.exprs[g->u.generic.n] = val;
                g->u.generic.tys[g->u.generic.n] = NULL;
                g->u.generic.def = g->u.generic.n;
                g->u.generic.n++;
            } else {
                Type* at = parse_type_name();
                expect_punct(":");
                Expr* val = parse_assignment();
                g->u.generic.exprs = xrealloc(g->u.generic.exprs, sizeof(Expr*) * (g->u.generic.n + 1));
                g->u.generic.tys = xrealloc(g->u.generic.tys, sizeof(Type*) * (g->u.generic.n + 1));
                g->u.generic.exprs[g->u.generic.n] = val;
                g->u.generic.tys[g->u.generic.n] = at;
                g->u.generic.n++;
            }
            if (!accept_punct(",")) break;
        }
        expect_punct(")");
        return g;
    }
    if (g_cur.kind == TK_IDENT) {
        char* name = strndup(tok_text(&g_cur), g_cur.len);
        int line_i = g_cur.line, col_i = g_cur.col;
        PtVarEntry* binding = ptvar_find(name, g_cur.len);
        if (binding && binding->is_typedef)
            diag_error(line_i, col_i, "typedef name '%s' cannot be used as an expression", name);
        next_token();
        if (binding && binding->enum_owner) {
            Expr* literal = mk_int(binding->constant, line_i, col_i);
            literal->ty = binding->ty;
            return literal;
        }
        Expr* e = mk_ident(name, line_i, col_i);
        return e;
    }
    if (check_punct("(")) {
        next_token();
        if (check_punct("{")) {
            Stmt* blk = parse_block();
            expect_punct(")");
            Expr* se = ast_calloc(1, sizeof(Expr));
            se->kind = NK_STMT_EXPR;
            se->line = line; se->col = col;
            se->u.stmt_expr.block = blk;
            return se;
        }
        Expr* e = parse_expr();   // カンマ演算子対応
        expect_punct(")");
        return e;
    }
    diag_error(line, col, "expected expression, got '%.*s'", tok_len(&g_cur), tok_text(&g_cur));
    next_token();
    return mk_int(0, line, col);
}

static Expr* parse_expr(void) {
    Expr* e = parse_assignment();
    while (check_punct(",")) {
        int line = g_cur.line, col = g_cur.col;
        next_token();
        Expr* r = parse_assignment();
        e = mk_bin(OP_COMMA, e, r, line, col);
    }
    return e;
}

static Stmt* mk_block(void) {
    Stmt* s = ast_calloc(1, sizeof(Stmt));
    s->kind = SK_BLOCK;
    s->u.block.stmts = NULL;
    s->u.block.n = 0;
    return s;
}
static void block_add(Stmt* block, Stmt* s) {
    if (!s) return;
    if (s->kind == SK_BLOCK && s->decl_group) {   // 宣言群はそのまま展開
        for (int i = 0; i < s->u.block.n; i++) block_add(block, s->u.block.stmts[i]);
        return;
    }
    int n = block->u.block.n;
    if (n == 0) block->u.block.stmts = xmalloc(sizeof(Stmt*) * 8);
    else if (n >= 8 && (n & (n - 1)) == 0)
        block->u.block.stmts = xrealloc(block->u.block.stmts, sizeof(Stmt*) * (size_t)(n * 2));
    block->u.block.stmts[block->u.block.n++] = s;
}

static bool check_punct_next_is_colon(void) {
    if (g_cur.kind != TK_IDENT) return false;
    Lexer save_lx = g_lx; Token save_cur = g_cur;
    next_token();
    bool r = check_punct(":");
    g_cur = save_cur; g_lx = save_lx;
    return r;
}

// ブロック本体('{' 消費済み)をパース
static Stmt* parse_block_body(void) {
    int variables_at_entry = g_n_ptvars;
    Stmt* block = mk_block();
    while (!check_punct("}")) {
        if (g_cur.kind == TK_EOF) { diag_error(g_cur.line, g_cur.col, "unexpected end of file in block"); break; }
        Stmt* s = parse_stmt();
        if (s) block_add(block, s);
    }
    expect_punct("}");
    g_n_ptvars = variables_at_entry;
    return block;
}

static Stmt* parse_block(void) {
    expect_punct("{");
    return parse_block_body();
}

static int g_static_seq;

static Stmt* parse_decl_or_block_of_decls(Type* base, int line, int col, bool is_static, bool is_extern, int alignment) {
    Stmt* block = NULL;
    bool is_decl = false;
    for (;;) {
        Declarator d = parse_declarator(base);
        skip_attributes();   // 宣言子の後ろに付く GNU 属性/アセンブララベル
        if (!d.name) break;
        is_decl = true;
        Stmt* ds = ast_calloc(1, sizeof(Stmt));
        ds->kind = SK_DECL; ds->line = line; ds->col = col;
        ds->u.decl.ty = d.ty;
        ds->u.decl.name = d.name;
        ds->u.decl.init = d.init;
        ds->u.decl.fn = d.fn;
        ds->u.decl.is_static = is_static;
        ds->u.decl.is_extern = is_extern;
        ds->u.decl.is_constexpr = g_constexpr_mode;
        ds->u.decl.alignment = alignment;
        if (d.fn && alignment) diag_error(line, col, "alignment on a function");
        if (d.fn && is_static)
            diag_error(line, col, "block-scope function declaration cannot be static");
        if (is_static && !d.fn) {
            // 静的記憶域: 一意なシンボルを作り、グローバル領域として登録する
            char buf[MAX_IDENT + 32];
            snprintf(buf, sizeof(buf), "__st_%d_%s", g_static_seq++, d.name);
            ds->u.decl.asm_name = strdup(buf);
            GlobalDecl gd = {0};
            gd.ty = d.ty; gd.name = ds->u.decl.asm_name; gd.init = d.init;
            gd.alignment = alignment;
            gd.is_static = true;
            gd.is_static_local = true;
            gd.is_constexpr = g_constexpr_mode; gd.line = line; gd.col = col;
            g_program.globals = xrealloc(g_program.globals,
                sizeof(GlobalDecl) * (g_program.n_globals + 1));
            g_program.globals[g_program.n_globals++] = gd;
        }
        if (!block) block = mk_block();
        block_add(block, ds);
        if (base->kind != T_AUTO && accept_punct(",")) continue;
        break;
    }
    expect_punct(";");
    if (!is_decl) return NULL;
    if (block->u.block.n == 1) {
        Stmt* s = block->u.block.stmts[0];
        free(block->u.block.stmts);
        return s;
    }
    block->decl_group = true;   // 囲みブロックへ展開してスコープを作らない
    return block;
}



// 型付け前の sizeof 用に式の型を求める。
static Type* const_expr_operand_type(Expr* e) {
    if (!e) return NULL;
    if (e->ty) return e->ty;
    switch (e->kind) {
    case NK_IDENT:
        return ptvar_lookup(e->u.ident.name, (int)strlen(e->u.ident.name));
    case NK_INDEX: {
        Type* b = const_expr_operand_type(e->u.index.base);
        return (b && (b->kind == T_ARRAY || b->kind == T_POINTER)) ? b->elem : NULL;
    }
    case NK_UNARY:
        if (e->u.un.op != OP_DEREF) return NULL;
        {
            Type* b = const_expr_operand_type(e->u.un.e);
            return (b && b->kind == T_POINTER) ? b->elem : NULL;
        }
    case NK_FIELD: {
        Type* b = const_expr_operand_type(e->u.field.base);
        if (!b || (b->kind != T_STRUCT && b->kind != T_UNION)) return NULL;
        if (b->struct_id < 0 || b->struct_id >= g_program.n_type_defs) return NULL;
        TypeDef* td = &g_program.type_defs[b->struct_id];
        for (int i = 0; i < td->n_fields; i++)
            if (td->fields[i].name && strcmp(td->fields[i].name, e->u.field.member) == 0)
                return td->fields[i].ty;
        return NULL;
    }
    default:
        return NULL;
    }
}

static bool eval_typed_const_int(Expr* e, int64_t* value, Type** type) {
    if (!e) return false;
    switch (e->kind) {
    case NK_INT:
        *type = e->ty ? e->ty : type_make(T_INT);
        if (!is_integer_type(*type)) return false;
        *value = convert_integer_constant(*type, e->u.int_v);
        return true;
    case NK_CHAR:
    case NK_BOOL:
        *type = e->ty ? e->ty : type_make(e->kind == NK_CHAR ? T_INT : T_BOOL);
        *value = e->kind == NK_CHAR ? e->u.char_v : 1;
        return true;
    case NK_SIZEOF: {
        Expr* operand = e->u.sizeof_e.e;
        Type* sized = e->cast_ty;
        if (!sized && operand) {
            sized = operand->ty;
            if (!sized && operand->kind == NK_IDENT)
                sized = ptvar_lookup(operand->u.ident.name, (int)strlen(operand->u.ident.name));
            if (!sized) {
                int64_t ignored;
                eval_typed_const_int(operand, &ignored, &sized);
            }
            if (!sized) sized = const_expr_operand_type(operand);
        }
        if (sized && sized->kind == T_AUTO) return false;
        for (Type* array = sized; array && array->kind == T_ARRAY; array = array->elem)
            if (array->vla_len) return false;
        *type = type_make(T_ULONG);
        if (sized) *value = field_size(sized);
        else if (operand && operand->kind == NK_STR) *value = operand->u.str.length + 1;
        else *value = 8;
        return true;
    }
    case NK_CAST:
        if (!is_integer_type(e->cast_ty) ||
            !eval_typed_const_int(e->u.sizeof_e.e, value, type)) return false;
        *type = e->cast_ty;
        *value = convert_integer_constant(*type, *value);
        return true;
    case NK_IDENT: {
        if (e->var_slot > 0) {
            VarInfo* var = sema_var_at(e->var_slot - 1);
            if (!var || !var->has_constant_value) return false;
            *type = e->ty;
            *value = var->constant_value;
            return true;
        }
        PtVarEntry* binding = ptvar_find(e->u.ident.name, (int)strlen(e->u.ident.name));
        if (binding) {
            if (!binding->has_constant) return false;
            *type = binding->ty;
            *value = binding->constant;
            return true;
        }
        return false;
    }
    case NK_UNARY: {
        if (!eval_typed_const_int(e->u.un.e, value, type)) return false;
        Op op = e->u.un.op;
        if (op == OP_NOT) {
            *type = type_make(T_INT);
            *value = !*value;
            return true;
        }
        *type = integer_promote(*type);
        if (op == OP_NEG) *value = (int64_t)(0ULL - (uint64_t)*value);
        else if (op == OP_POS) { }
        else if (op == OP_BIT_NOT) *value = ~*value;
        else return false;
        *value = convert_integer_constant(*type, *value);
        return true;
    }
    case NK_BIN: {
        int64_t left, right;
        Type* lt;
        Type* rt;
        Op op = e->u.bin.op;
        if (!eval_typed_const_int(e->u.bin.l, &left, &lt)) return false;
        if ((op == OP_LOG_AND && !left) || (op == OP_LOG_OR && left)) {
            *type = type_make(T_INT);
            *value = op == OP_LOG_OR;
            return true;
        }
        if (!eval_typed_const_int(e->u.bin.r, &right, &rt)) return false;
        Type* converted = NULL;
        if (op == OP_SHL || op == OP_SHR)
            converted = integer_promote(lt);
        else if (op != OP_LOG_AND && op != OP_LOG_OR)
            converted = usual_arith(integer_promote(lt), integer_promote(rt));
        if (!fold_integer_binary(op, converted, left, right, value)) return false;
        if ((op >= OP_LT && op <= OP_NE) || op == OP_LOG_AND || op == OP_LOG_OR)
            *type = type_make(T_INT);
        else
            *type = converted;
        *value = convert_integer_constant(*type, *value);
        return true;
    }
    case NK_GENERIC:
        if (!e->ty || e->u.generic.chosen < 0) return false;
        return eval_typed_const_int(e->u.generic.exprs[e->u.generic.chosen], value, type);
    case NK_TERNARY: {
        int64_t cond, left, right;
        Type* cond_type;
        Type* lt;
        Type* rt;
        if (!eval_typed_const_int(e->u.ternary.cond, &cond, &cond_type) ||
            !eval_typed_const_int(e->u.ternary.then_, &left, &lt) ||
            !eval_typed_const_int(e->u.ternary.else_, &right, &rt)) return false;
        *type = usual_arith(integer_promote(lt), integer_promote(rt));
        *value = convert_integer_constant(*type, cond ? left : right);
        return true;
    }
    default: return false;
    }
}

bool eval_const_int(Expr* e, long long* out) {
    int64_t value;
    Type* type = NULL;
    if (!eval_typed_const_int(e, &value, &type)) return false;
    *out = (long long)value;
    return true;
}

// _Static_assert(...) / static_assert(...)  (キーワード消費済み)
static Stmt* parse_static_assert_rest(int line, int col) {
    expect_punct("(");
    Expr* cond = parse_assignment();
    if (accept_punct(",")) {
        if (g_cur.kind != TK_STR)
            diag_error(g_cur.line, g_cur.col, "expected a string literal in static assertion");
        while (g_cur.kind == TK_STR) next_token();
    }
    expect_punct(")");
    expect_punct(";");
    Stmt* assertion = ast_calloc(1, sizeof(Stmt));
    assertion->kind = SK_STATIC_ASSERT;
    assertion->line = line;
    assertion->col = col;
    assertion->u.expr.expr = cond;
    return assertion;
}

static Stmt* parse_substatement(void) {
    Stmt* statement = parse_stmt();
    if (!statement || statement->kind != SK_LABEL) return statement;

    // A label used as a statement prefix owns the following statement.
    Stmt* sequence = mk_block();
    block_add(sequence, statement);
    while (statement && statement->kind == SK_LABEL) {
        statement = parse_stmt();
        if (statement) block_add(sequence, statement);
    }
    return sequence;
}

static void asm_str_content(const char* src, char* buf, size_t cap) {
    size_t n = 0;
    if (*src == '"') src++;
    while (*src && *src != '"' && n + 1 < cap) buf[n++] = *src++;
    buf[n] = '\0';
}

// __asm__ [volatile] ( "template" [ : outputs [ : inputs [ : clobbers ] ] ] )
static Expr* parse_asm_expr(void) {
    int line = g_cur.line, col = g_cur.col;
    next_token();   // asm / __asm__ / __asm
    int is_vol = 0;
    while (check_kw("volatile") || check_kw("__volatile__") || check_kw("__volatile") ||
           check_kw("inline") || check_kw("__inline__") || check_kw("__inline") ||
           check_kw("goto")) {
        if (!check_kw("inline") && !check_kw("goto")) is_vol = 1;
        next_token();
    }
    if (!check_punct("(")) { diag_error(line, col, "expected '(' after asm"); return NULL; }
    next_token();
    Expr* e = ast_calloc(1, sizeof(Expr));
    e->kind = NK_ASM; e->line = line; e->col = col;
    e->u.asm_e.is_volatile = is_vol;
    if (g_cur.kind == TK_STR) {
        char buf[1024] = {0};
        while (g_cur.kind == TK_STR) {
            size_t used = strlen(buf);
            size_t len = (size_t)tok_len(&g_cur);
            char piece[512];
            asm_str_content(tok_text(&g_cur), piece, sizeof(piece));
            size_t plen = strlen(piece);
            if (used + plen < sizeof(buf)) memcpy(buf + used, piece, plen);
            next_token();
        }
        e->u.asm_e.tmpl = strdup(buf);
    } else {
        diag_error(g_cur.line, g_cur.col, "expected string literal in asm");
        e->u.asm_e.tmpl = strdup("");
    }
    // : outputs : inputs : clobbers
    for (int sec = 0; sec < 3 && check_punct(":"); sec++) {
        next_token();
        while (!check_punct(":") && !check_punct(")") && g_cur.kind != TK_EOF) {
            if (sec == 2) {   // clobbers: 文字列のみ
                next_token();
                if (check_punct(",")) { next_token(); continue; }
                break;
            }
            char cons[32] = {0};
            if (g_cur.kind == TK_STR) {
                asm_str_content(tok_text(&g_cur), cons, sizeof(cons));
                next_token();
            }
            Expr* op = NULL;
            if (accept_punct("(")) { op = parse_assignment(); expect_punct(")"); }
            else if (check_punct("*")) { op = parse_assignment(); }
            else op = parse_assignment();
            int n = e->u.asm_e.n_ops;
            e->u.asm_e.ops = xrealloc(e->u.asm_e.ops, sizeof(Expr*) * (n + 1));
            e->u.asm_e.cons = xrealloc(e->u.asm_e.cons, sizeof(char*) * (n + 1));
            e->u.asm_e.ops[n] = op;
            e->u.asm_e.cons[n] = strdup(cons);
            e->u.asm_e.n_ops = n + 1;
            if (sec == 0) e->u.asm_e.n_out++;
            if (check_punct(",")) { next_token(); continue; }
            break;
        }
    }
    expect_punct(")");
    return e;
}

static Stmt* parse_stmt(void) {
    int line = g_cur.line, col = g_cur.col;

    if (check_kw("__asm__") || check_kw("asm")) {   // 属性処理より先に判定する
        Expr* ae = parse_asm_expr();
        if (check_punct(";")) next_token();
        Stmt* st = ast_calloc(1, sizeof(Stmt));
        st->kind = SK_EXPR_STMT; st->line = line; st->col = col;
        st->u.expr.expr = ae;
        return st;
    }

    // switch 本体の深い位置にある case/default ラベル。
    // 外側 switch のジャンプ先として登録し、次の文にラベルを付けた扱いにする。
    if ((check_kw("case") || check_kw("default")) && g_parse_switch_depth > 0 && !g_in_switch_top) {
        int case_line = g_cur.line, case_col = g_cur.col;
        bool is_default = check_kw("default");
        next_token();
        long long cval = 0;
        if (!is_default) {
            Expr* value = parse_assignment();
            if (!eval_const_int(value, &cval))
                diag_error(case_line, case_col, "case label is not an integer constant expression");
        }
        expect_punct(":");
        Stmt* cs = ast_calloc(1, sizeof(Stmt));
        cs->kind = SK_CASE; cs->line = case_line; cs->col = case_col;
        cs->u.case_.is_default = is_default;
        cs->u.case_.value = cval;
        cs->u.case_.nested = true;
        cs->u.case_.label = g_case_label_no++;
        switch_pending_add(cs);
        Stmt* body = parse_stmt();
        if (body) {
            int nb = cs->u.case_.n_body;
            if (nb == 0) cs->u.case_.body = xmalloc(sizeof(Stmt*) * 8);
            else if (nb >= 8 && (nb & (nb - 1)) == 0)
                cs->u.case_.body = xrealloc(cs->u.case_.body, sizeof(Stmt*) * (size_t)(nb * 2));
            cs->u.case_.body[cs->u.case_.n_body++] = body;
        }
        return cs;
    }

    if (check_punct(";")) {
        next_token();
        Stmt* empty = ast_calloc(1, sizeof(Stmt));
        empty->kind = SK_EXPR_STMT; empty->line = line; empty->col = col;
        empty->u.expr.expr = mk_int(0, line, col);
        return empty;
    }
    if (check_punct("{")) return parse_block();
    if (accept_kw("typedef")) {
        Stmt* declarations = mk_block();
        declarations->decl_group = true;
        parse_typedef(declarations);
        return declarations;
    }
    if (accept_kw("_Static_assert") || accept_kw("static_assert"))
        return parse_static_assert_rest(line, col);

    if (accept_kw("return")) {
        Stmt* s = ast_calloc(1, sizeof(Stmt));
        s->kind = SK_RETURN; s->line = line; s->col = col;
        if (check_punct(";")) {
            next_token();
        } else {
            s->u.return_.expr = parse_expr();
            expect_punct(";");
        }
        return s;
    }
    if (accept_kw("break")) {
        expect_punct(";");
        Stmt* s = ast_calloc(1, sizeof(Stmt));
        s->kind = SK_BREAK; s->line = line; s->col = col;
        return s;
    }
    if (accept_kw("continue")) {
        expect_punct(";");
        Stmt* s = ast_calloc(1, sizeof(Stmt));
        s->kind = SK_CONTINUE; s->line = line; s->col = col;
        return s;
    }
    if (accept_kw("goto")) {
        char* label = eat_ident();
        expect_punct(";");
        Stmt* s = ast_calloc(1, sizeof(Stmt));
        s->kind = SK_GOTO; s->line = line; s->col = col;
        s->u.label.label = label;
        return s;
    }
    if (accept_kw("if")) {
        expect_punct("(");
        Expr* cond = parse_expr();
        expect_punct(")");
        Stmt* then_ = parse_substatement();
        Stmt* else_ = NULL;
        if (accept_kw("else")) else_ = parse_substatement();
        Stmt* s = ast_calloc(1, sizeof(Stmt));
        s->kind = SK_IF; s->line = line; s->col = col;
        s->u.if_.cond = cond; s->u.if_.then = then_; s->u.if_.else_ = else_;
        return s;
    }
    if (accept_kw("while")) {
        expect_punct("(");
        Expr* cond = parse_expr();
        expect_punct(")");
        Stmt* body = parse_substatement();
        Stmt* s = ast_calloc(1, sizeof(Stmt));
        s->kind = SK_WHILE; s->line = line; s->col = col;
        s->u.while_.cond = cond; s->u.while_.body = body;
        return s;
    }
    if (accept_kw("do")) {
        Stmt* body = parse_substatement();
        if (!accept_kw("while")) { diag_error(g_cur.line, g_cur.col, "expected 'while' in do-while"); return NULL; }
        expect_punct("(");
        Expr* cond = parse_expr();
        expect_punct(")");
        expect_punct(";");
        Stmt* s = ast_calloc(1, sizeof(Stmt));
        s->kind = SK_DO; s->line = line; s->col = col;
        s->u.do_.cond = cond; s->u.do_.body = body;
        return s;
    }
    if (accept_kw("for")) {
        int variables_at_entry = g_n_ptvars;
        expect_punct("(");
        Stmt* init_stmt = NULL;
        Expr* cond = NULL;
        Expr* post = NULL;
        if (accept_punct(";")) {
            init_stmt = NULL;
        } else {
            Lexer save_lx = g_lx; Token save_cur = g_cur;
            int alignment = parse_alignment_specifiers(0);
            Type* t = parse_type(false);
            if (t != NULL) {
                init_stmt = parse_decl_or_block_of_decls(t, line, col, false, false, parse_alignment_specifiers(alignment));
                if (!init_stmt) {
// 宣言失敗時は式として再パース
                    g_lx = save_lx; g_cur = save_cur;
                    init_stmt = ast_calloc(1, sizeof(Stmt));
                    init_stmt->kind = SK_EXPR_STMT; init_stmt->line = line; init_stmt->col = col;
                    init_stmt->u.expr.expr = parse_expr();
                    expect_punct(";");
                }
            } else {
                g_lx = save_lx; g_cur = save_cur;
                init_stmt = ast_calloc(1, sizeof(Stmt));
                init_stmt->kind = SK_EXPR_STMT; init_stmt->line = line; init_stmt->col = col;
                init_stmt->u.expr.expr = parse_expr();
                expect_punct(";");
            }
        }
        if (accept_punct(";")) {
            cond = NULL;
        } else if (!check_punct(")")) {
            cond = parse_expr();
            expect_punct(";");
        }
        if (!accept_punct(")")) {
            post = parse_expr();   // カンマ演算子対応 (i++, j++)
            expect_punct(")");
        }
        Stmt* body = parse_substatement();
        Stmt* s = ast_calloc(1, sizeof(Stmt));
        s->kind = SK_FOR; s->line = line; s->col = col;
        s->u.for_.init_stmt = init_stmt; s->u.for_.cond = cond; s->u.for_.post = post; s->u.for_.body = body;
        g_n_ptvars = variables_at_entry;
        return s;
    }
    if (accept_kw("switch")) {
        int variables_at_entry = g_n_ptvars;
        expect_punct("(");
        Expr* cond = parse_expr();
        expect_punct(")");
        expect_punct("{");
        int pending_base = g_n_pending_cases;
        bool outer_in_switch_top = g_in_switch_top;
        g_parse_switch_depth++;
        Stmt* cases = mk_block();
        while (!check_punct("}")) {
            if (g_cur.kind == TK_EOF) { diag_error(g_cur.line, g_cur.col, "unexpected end of file in switch"); break; }
            if (check_kw("case") || check_kw("default")) {
                int case_line = g_cur.line, case_col = g_cur.col;
                bool is_default = check_kw("default");
                next_token();
                Expr* value = NULL;
                if (!is_default) value = parse_assignment();
                expect_punct(":");
                Stmt* cs = ast_calloc(1, sizeof(Stmt));
                cs->kind = SK_CASE; cs->line = case_line; cs->col = case_col;
                long long cval = 0;
                if (!is_default && !eval_const_int(value, &cval))
                    diag_error(cs->line, cs->col, "case label is not an integer constant expression");
                cs->u.case_.is_default = is_default;
                cs->u.case_.value = cval;
                g_in_switch_top = false;
                while (!check_kw("case") && !check_kw("default") && !check_punct("}") && g_cur.kind != TK_EOF) {
                    Stmt* s2 = parse_stmt();
                    if (s2) {
                        int nb = cs->u.case_.n_body;
                        if (nb == 0) cs->u.case_.body = xmalloc(sizeof(Stmt*) * 8);
                        else if (nb >= 8 && (nb & (nb - 1)) == 0)
                            cs->u.case_.body = xrealloc(cs->u.case_.body, sizeof(Stmt*) * (size_t)(nb * 2));
                        cs->u.case_.body[cs->u.case_.n_body++] = s2;
                    }
                }
                g_in_switch_top = outer_in_switch_top;
                block_add(cases, cs);
                continue;
            }
            g_in_switch_top = false;
            Stmt* s = parse_stmt();
            g_in_switch_top = outer_in_switch_top;
            if (s) block_add(cases, s);
        }
        expect_punct("}");
        // 入れ子の case は比較チェーンへ複製し、ラベルは本体に置く。
        for (int i = pending_base; i < g_n_pending_cases; i++) {
            Stmt* ph = ast_calloc(1, sizeof(Stmt));
            *ph = *g_pending_cases[i];
            ph->u.case_.body = NULL;
            ph->u.case_.n_body = 0;
            block_add(cases, ph);
        }
        g_n_pending_cases = pending_base;
        g_parse_switch_depth--;
        Stmt* s2 = ast_calloc(1, sizeof(Stmt));
        s2->kind = SK_SWITCH; s2->line = line; s2->col = col;
        s2->u.switch_.cond = cond;
        s2->u.switch_.body = cases->u.block.stmts;
        s2->u.switch_.n_body = cases->u.block.n;
        g_n_ptvars = variables_at_entry;
        return s2;
    }
    if (check_punct_next_is_colon()) {
        char* label = eat_ident();
        expect_punct(":");
        Stmt* s = ast_calloc(1, sizeof(Stmt));
        s->kind = SK_LABEL; s->line = line; s->col = col;
        s->u.label.label = label;
        return s;
    }

    Lexer save_lx = g_lx; Token save_cur = g_cur;
    int alignment = parse_alignment_specifiers(0);
    bool blk_constexpr = false;
    bool is_static = false;
    bool is_extern = false;
    for (;;) {
        alignment = parse_alignment_specifiers(alignment);
        if (accept_kw("constexpr")) { blk_constexpr = true; continue; }
        if (check_kw("static")) { next_token(); is_static = true; continue; }
        if (check_kw("extern") || check_kw("register") || check_kw("_Thread_local")) {
            is_extern = is_extern || check_kw("extern");
            next_token();
            continue;
        }
        break;
    }
    Type* t = parse_type(true);   // void* 宣言のため void を許可
    if (t) alignment = parse_alignment_specifiers(alignment);
    if (t != NULL && check_punct(";")) {
        next_token();
        Stmt* empty = ast_calloc(1, sizeof(Stmt));
        empty->kind = SK_EXPR_STMT; empty->line = line; empty->col = col;
        empty->u.expr.expr = mk_int(0, line, col);
        g_constexpr_mode = false;
        return empty;
    }
    if (t != NULL) {
        g_constexpr_mode = blk_constexpr;
        Stmt* ds = parse_decl_or_block_of_decls(t, line, col, is_static, is_extern, alignment);
        g_constexpr_mode = false;
        if (ds) return ds;
// 宣言失敗時は式として再パース
        g_lx = save_lx; g_cur = save_cur;
    } else {
        g_lx = save_lx; g_cur = save_cur;
    }
    Expr* expr = parse_expr();   // 式文はカンマ演算子を含む
    expect_punct(";");
    Stmt* s = ast_calloc(1, sizeof(Stmt));
    s->kind = SK_EXPR_STMT; s->line = line; s->col = col;
    s->u.expr.expr = expr;
    return s;
}

// パラメータリスト('(' は消費済み)
static FuncDef* parse_params_after_lparen(Type* ret_ty, char* name, int line, int col) {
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
    g_n_ptvars = variables_at_entry;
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
                        g_n_ptvars = variables_at_entry;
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
        Lexer save2_lx = g_lx; Token save2_cur = g_cur;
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
                g_n_ptvars = variables_at_entry;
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
                g_n_ptvars = vars_entry;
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
    g_n_ptvars = 0;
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
