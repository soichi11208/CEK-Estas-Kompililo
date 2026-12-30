#pragma once
#include "parse.h"
#include "sema.h"
#include "lex.h"
#include "diag.h"
#include <string.h>
#include <stdlib.h>
#include <ctype.h>
#include <limits.h>
#include <errno.h>

typedef struct {
    char* name;
    int name_len;
    Type* ty;
    bool is_typedef;
    Type* enum_owner;
    bool has_constant;
    long long constant;
    uint32_t bucket;
    int prev_in_bucket;
} PtVarEntry;

typedef struct {
    Type* ty;
    char* name;
    Expr* init;
    FuncDef* fn;
} Declarator;

extern Lexer g_lx;
extern Token g_cur;
extern bool g_std_c23;
extern const char* g_current_func_name;
extern bool g_constexpr_mode;
extern int g_parse_switch_depth;
extern bool g_in_switch_top;
extern int g_case_label_no;
extern Stmt** g_pending_cases;
extern int g_n_pending_cases;
extern int g_n_ptvars;

bool check_punct_multi(const char* s);
bool accept_punct_multi(const char* s);
void expect_punct_fail(const char* s);
void expect_punct_ch(unsigned char c, const char* s);
void expect_punct_multi(const char* s);
char* eat_ident(void);

#define next_token() lex_next_into(&g_lx, &g_cur)
#define accept_punct_ch(c) (g_cur.punct == (c) ? (next_token(), 1) : 0)
#define check_kw(s) (g_cur.kind == TK_IDENT && g_cur.len == (int)(sizeof(s) - 1) && g_cur.start[0] == (s)[0] && memcmp(g_cur.start, (s), sizeof(s) - 1) == 0)
#define accept_kw(s) (check_kw(s) ? (next_token(), 1) : 0)
#define check_punct(s) (sizeof(s) == 2 ? (g_cur.punct == (unsigned char)(s)[0]) : check_punct_multi(s))
#define accept_punct(s) (sizeof(s) == 2 ? accept_punct_ch((unsigned char)(s)[0]) : accept_punct_multi(s))
#define expect_punct(s) (sizeof(s) == 2 ? expect_punct_ch((unsigned char)(s)[0], (s)) : expect_punct_multi(s))

void switch_pending_add(Stmt* cs);
Type* type_make(TypeKind kind);
Type* type_ptr(Type* elem);
void ptvar_truncate(int saved);
PtVarEntry* ptvar_find(const char* name, int len);
Type* ptvar_lookup(const char* name, int len);

Expr* mk_int(int64_t v, int line, int col);
Expr* mk_float(double v, int line, int col);
Expr* mk_char(int64_t v, int line, int col);
Expr* mk_str(char* v, int length, int line, int col);
Expr* mk_ident(char* name, int line, int col);
Expr* mk_bin(Op op, Expr* l, Expr* r, int line, int col);
Expr* mk_un(Op op, Expr* e, int line, int col);
Expr* mk_ternary(Expr* cond, Expr* then_, Expr* else_, int line, int col);
Expr* mk_call(Expr* fn, Expr** args, int n_args, int line, int col);
Expr* mk_index(Expr* base, Expr* index, int line, int col);
Expr* mk_field(Expr* base, char* member, int line, int col);
Expr* mk_cast(Type* ty, Expr* e, int line, int col);
Expr* mk_sizeof_expr(Expr* e, int line, int col);
Expr* mk_sizeof_type(Type* ty, int line, int col);

int field_size(Type* ty);
Type* parse_type(bool allow_void);
void skip_attributes(void);
int parse_alignment_specifiers(int alignment);
bool parse_typedef(Stmt* block);
void parse_pointer_qualifiers(Type* pointer);
Expr* parse_initializer(void);
void fix_unsized_array(Type* t, Expr* init);
Declarator parse_declarator(Type* base);
FuncDef* parse_params_after_lparen(Type* ret_ty, char* name, int line, int col);
char* decode_string_token(const Token* tok, int* out_len);
unsigned* decode_wstring_token(const Token* tok, bool utf16, int* out_n);
Expr* parse_integer_literal(const Token* tok);
double eval_float_token(const Token* tok, bool* single_precision, bool* half_precision,
                        bool* long_double, long double* ld_out);
Expr* builtin_float_call(Expr* fn, int line, int col);

// parse_expr.c
Expr* parse_assignment(void);
Expr* parse_ternary(void);
Expr* parse_log_or(void);
Expr* parse_log_and(void);
Expr* parse_bit_or(void);
Expr* parse_bit_xor(void);
Expr* parse_bit_and(void);
Expr* parse_equality(void);
Expr* parse_relational(void);
Expr* parse_shift(void);
Expr* parse_additive(void);
Expr* parse_multiplicative(void);
Expr* parse_unary(void);
Expr* parse_primary(void);
Expr* parse_postfix(Expr* e);
Expr* parse_sizeof_expr(void);
bool accept_array_star(void);
Type* parse_abstract_array_suffix(Type* t, bool* has_prototype_star);
Type* parse_grouped_pointer_chain(Type** innermost);
void finish_grouped_pointer_type(Type* innermost, Type* base, bool* has_prototype_star);
Type* parse_type_name(void);
bool eval_typed_const_int(Expr* e, int64_t* value, Type** type);
Expr* parse_expr(void);
Stmt* mk_block(void);
void block_add(Stmt* block, Stmt* s);
Stmt* parse_decl_or_block_of_decls(Type* base, int line, int col, bool is_static, bool is_extern, int alignment);
Stmt* parse_static_assert_rest(int line, int col);
bool check_punct_next_is_colon(void);
Stmt* parse_block_body(void);
Stmt* parse_block(void);
void asm_str_content(const char* src, char* buf, size_t cap);
Stmt* parse_stmt(void);
