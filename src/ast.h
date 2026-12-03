#pragma once
#include "common.h"
#include <stdbool.h>
#include <inttypes.h>

typedef enum {
    T_UNKNOWN,
    T_VOID,
    T_BOOL,
    T_CHAR, T_UCHAR, T_SCHAR,
    T_INT, T_UINT,
    T_SHORT, T_USHORT,
    T_LONG, T_ULONG,
    T_LLONG, T_ULLONG,
    T_FLOAT, T_HALF, T_DOUBLE, T_LONGDOUBLE, T_COMPLEX,
    T_POINTER, T_ARRAY, T_STRUCT, T_UNION, T_ENUM, T_FUNCTION, T_AUTO, T_BITINT
} TypeKind;

enum { QUAL_CONST = 1, QUAL_VOLATILE = 2, QUAL_RESTRICT = 4 };

typedef struct FuncDef FuncDef;
typedef struct Type Type;
struct Expr;
struct Type {
    TypeKind kind;
    int size;
    bool is_signed;
    bool is_atomic;
    unsigned qualifiers;
    Type* elem;
    FuncDef* prototype;  // Signature carried by function pointers.
    int array_count;
    int bit_width;     // _BitInt precision, including the sign bit
    int struct_id; // テーブルID(-1 = 名前なし)
    char struct_name[MAX_IDENT];
    struct Expr* vla_len;   // VLA の実行時サイズ式(NULL なら固定長)
};

typedef enum {
    OP_ASSIGN, OP_ADD_ASSIGN, OP_SUB_ASSIGN, OP_MUL_ASSIGN, OP_DIV_ASSIGN, OP_MOD_ASSIGN,
    OP_SHL_ASSIGN, OP_SHR_ASSIGN, OP_AND_ASSIGN, OP_OR_ASSIGN, OP_XOR_ASSIGN,
    OP_ADD, OP_SUB, OP_MUL, OP_DIV, OP_MOD, OP_SHL, OP_SHR,
    OP_LT, OP_LE, OP_GT, OP_GE, OP_EQ, OP_NE,
    OP_BIT_AND, OP_BIT_OR, OP_BIT_XOR,
    OP_LOG_AND, OP_LOG_OR,
    OP_NEG, OP_POS, OP_NOT, OP_BIT_NOT, OP_INC, OP_DEC, OP_ADDR, OP_DEREF,
    OP_POSTINC, OP_POSTDEC,
    OP_TERN,
    OP_COMMA
} Op;

typedef enum {
    NK_INT, NK_FLOAT, NK_CHAR, NK_STR, NK_IDENT, NK_BOOL,
    NK_BIN, NK_UNARY, NK_TERNARY, NK_CALL, NK_INDEX, NK_FIELD,
    NK_CAST, NK_SIZEOF, NK_ALIGNOF, NK_NAMED_STRUCT_LIT,
    NK_INIT_LIST, NK_GENERIC, NK_COMPOUND, NK_NULL,
    NK_VA_START, NK_VA_ARG,
    NK_CPLX, NK_CREAL, NK_CIMAG,
    NK_WSTR,
    NK_ATOMICRMW, NK_ATOMIC_FENCE, NK_ATOMIC_IS_LOCK_FREE,
    NK_ASM, NK_BUILTIN1
} NKKind;

typedef struct Expr Expr;

// 初期化子リスト要素(指定子つき)
typedef struct {
    char* member;     // .member 指定子 (NULL なら指定子なし)
    long long index;  // [index] 指定子 (-1 なら指定子なし)
    Expr* value;      // 値(ネストしたリストは NK_INIT_LIST の Expr)
} InitItem;

typedef struct {
    InitItem* items;
    int n;
} InitList;

struct Expr {
    NKKind kind;
    int line, col;
    Type* ty; // sema で付与
    Type* cast_ty;    // NK_CAST のみ
    int vla_bound_slot;
    const void* vla_bound_owner;
    int var_slot;     // sema が解決した変数スロット + 1 (0 = 未解決)
    union {
        int64_t int_v;
        double float_v;
        int64_t char_v;
        struct { char* bytes; int length; } str;
        struct { char* name; } ident;
        struct { Op op; Expr* l; Expr* r; Type* arithmetic_ty; } bin;
        struct { Op op; Expr* e; } un;
        struct { Expr* cond; Expr* then_; Expr* else_; } ternary;
        struct { Expr* fn; Expr** args; int n_args; Type** parameter_types; int n_parameters; } call;
        struct { Expr* base; Expr* index; } index;
        struct { Expr* base; char* member; int bit_off; int bit_width; bool bit_signed; int bit_base_off; int bit_unit_sz; } field;
        struct { Expr* e; } sizeof_e;
        InitList init;
        struct { Expr* ctrl; Type** tys; Expr** exprs; int n; int def; int chosen; } generic;
        struct { Expr* init; } compound;
        struct { Expr* ap; } va;         // NK_VA_START / NK_VA_ARG (型は cast_ty)
        struct { int code; Expr* arg; } builtin1;   // NK_BUILTIN1
        struct {                          // NK_ASM (インラインアセンブリ)
            char* tmpl;                   // テンプレート文字列
            Expr** ops;                   // オペランド (出力が先)
            char** cons;                  // 各オペランドの制約文字列
            int n_ops;
            int n_out;                    // 先頭 n_out 個が出力
            char* clobbers;
            int is_volatile;
        } asm_e;
        struct { double re, im; } cplx; // NK_CPLX 定数
        struct { unsigned int* cps; int n; } wstr;   // NK_WSTR UTF-16 or UTF-32 code units
        struct { Expr* addr; Expr* val; Expr* expected; Op fetch_op; bool exchange; } armw;   // NK_ATOMICRMW
        struct { Expr* order; bool signal; } fence;
        struct { Expr* pointer; bool result; } lock_free;
        struct { Expr* e; } cpart;      // NK_CREAL / NK_CIMAG
    } u;
    long double float_ld;   // NK_FLOAT: L 接尾辞付きリテラルの 80bit 値 (union の外)
};

typedef enum {
    SK_EXPR_STMT, SK_DECL, SK_BLOCK, SK_IF, SK_WHILE, SK_FOR, SK_DO, SK_RETURN,
    SK_BREAK, SK_CONTINUE, SK_GOTO, SK_LABEL, SK_SWITCH, SK_CASE, SK_STATIC_ASSERT, SK_TYPEDEF
} SKKind;

typedef struct Stmt Stmt;
struct Stmt {
    SKKind kind;
    int line, col;
    Stmt* previous_vla;
    bool decl_group;   // 複数宣言子をまとめたブロック(スコープを作らない)
    union {
        struct { Expr* expr; } expr;
        struct { Type* ty; char* name; Expr* init; FuncDef* fn; int var_slot; bool is_static; bool is_extern; bool is_constexpr; bool is_thread_local; char* asm_name; int vla_stack_slot; bool variably_modified; int alignment; } decl;
        struct { struct Stmt** stmts; int n; } block;
        struct { Expr* cond; Stmt* then; Stmt* else_; } if_;
        struct { Expr* cond; Stmt* body; } while_;
        struct { Stmt* init_stmt; Expr* cond; Expr* post; Stmt* body; } for_;
        struct { Expr* cond; Stmt* body; } do_;
        struct { Expr* expr; } return_;
        struct { char* label; Stmt* next; Stmt* target; int id; } label;
        struct { Expr* cond; struct Stmt** body; int n_body; } switch_;
        struct { int64_t value; bool is_default; struct Stmt** body; int n_body;
                 bool nested; int label; } case_;   // nested: switch 本体の深さにあるラベル
    } u;
};

struct FuncDef {
    Type* ret_ty;
    char* name;
    Type** param_types;
    char** param_names;
    Expr** param_array_bounds;
    int* param_slots;   // sema が決定したフレームスロット (+1, 0=未解決)
    int frame_alignment;
    int frame_size;     // sema が決定したスタックフレームサイズ
    int n_params;
    bool variadic;
    bool has_prototype_array_star;
    bool no_prototype;   // () 宣言: 引数情報なし
    Stmt* body; // NULL = プロトタイプ
    bool is_definition;
    bool is_static;   // 内部結合: .globl を出力しない
    int line, col;
};

typedef struct {
    Type* ty;
    char* name;
    Expr* init; // NULL = 未初期化
    bool is_constexpr;
    int alignment;
    bool is_extern;
    bool is_thread_local;   // _Thread_local
    bool is_static;
    bool is_static_local;   // ブロックスコープ static の実体(初期式は関数側で検査)
    bool aligned_definition;
    int line, col;
} GlobalDecl;

typedef struct {
    TypeKind kind;
    char* name;
    struct { char* name; Type* ty; int offset; int size; int index; int bit_width; int bit_offset; int alignment; } * fields;
    int n_fields;
    Type* enum_underlying;
    int total_size;
    int align;
    bool is_signed;
    int line, col;
} TypeDef; // テーブル要素

typedef struct {
    FuncDef** functions;
    int n_functions;
    GlobalDecl* globals;
    int n_globals;
    Stmt** static_assertions;
    int n_static_assertions;
    TypeDef* type_defs;
    int n_type_defs;
    struct { char* name; char* target; int weak; }* aliases;   // __attribute__((alias))
    int n_aliases;
    FuncDef** ctors;      // __attribute__((constructor))
    int n_ctors;
    FuncDef** dtors;      // __attribute__((destructor))
    int n_dtors;
} Program;

extern Program g_program;
extern TypeDef* g_type_table; // = g_program.type_defs
extern int g_n_type_defs;

int64_t convert_bitint_constant(Type* t, int64_t value);
int64_t convert_integer_constant(Type* t, int64_t value);
bool fold_integer_binary(Op op, Type* converted, int64_t left, int64_t right, int64_t* out);

Type* type_add_qualifiers(Type* type, unsigned qualifiers);
