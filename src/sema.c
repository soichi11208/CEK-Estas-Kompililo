#include "sema.h"
#include "parse.h"
#include "diag.h"
#include <string.h>
#include <stdlib.h>

int field_size_public(Type* ty);

#define MAX_VARS 65536
static VarInfo g_vars[MAX_VARS];
static int g_n_vars;
// コード生成のために「全関数を通じて一意な」スロット表を別に持つ
static VarInfo g_all[MAX_VARS];
static int g_n_all;
static int g_n_globals;
static int g_scope_stack[256];
static int g_scope_depth;

#define MAX_FUNCS 512
static FuncInfo* g_funcs;
static int g_funcs_cap;
static int g_n_funcs;

#define SEMA_VAR_HASH_SZ 4096
#define SEMA_FUNC_HASH_SZ 2048
static int g_var_head[SEMA_VAR_HASH_SZ];
static int g_var_prev[MAX_VARS];
static uint16_t g_var_bucket[MAX_VARS];
static int g_func_head[SEMA_FUNC_HASH_SZ];
static int* g_func_prev;
static bool g_sema_hash_ready;

static uint32_t sema_hash_str(const char* s) {
    uint32_t h = 2166136261u;
    while (*s) { h ^= (unsigned char)*s++; h *= 16777619u; }
    return h;
}

static void sema_hash_init_if_needed(void) {
    if (g_sema_hash_ready) return;
    for (int i = 0; i < SEMA_VAR_HASH_SZ; i++) g_var_head[i] = -1;
    for (int i = 0; i < SEMA_FUNC_HASH_SZ; i++) g_func_head[i] = -1;
    g_sema_hash_ready = true;
}

static void sema_var_hash_push(int idx, const char* name) {
    sema_hash_init_if_needed();
    uint32_t b = sema_hash_str(name) & (SEMA_VAR_HASH_SZ - 1);
    g_var_bucket[idx] = (uint16_t)b;
    g_var_prev[idx] = g_var_head[b];
    g_var_head[b] = idx;
}

static FuncInfo* func_add(char* name) {
    sema_hash_init_if_needed();
    if (g_n_funcs >= g_funcs_cap) {
        int cap = g_funcs_cap ? g_funcs_cap * 2 : MAX_FUNCS;
        g_funcs = xrealloc(g_funcs, sizeof(FuncInfo) * (size_t)cap);
        g_func_prev = xrealloc(g_func_prev, sizeof(int) * (size_t)cap);
        g_funcs_cap = cap;
    }
    int idx = g_n_funcs++;
    FuncInfo* f = &g_funcs[idx];
    memset(f, 0, sizeof(*f));
    f->name = name;
    uint32_t b = sema_hash_str(name) & (SEMA_FUNC_HASH_SZ - 1);
    g_func_prev[idx] = g_func_head[b];
    g_func_head[b] = idx;
    return f;
}

static int g_frame_size;
static int g_frame_alignment;
static int g_n_vars_max;

// __builtin_* の戻り型(実体は libc の同名関数へ解決する)
static bool builtin_returns_double(const char* n) {
    static const char* names[] = {
        "sqrt","sqrtf","fabs","fabsf","sin","cos","tan","asin","acos","atan","atan2",
        "sinh","cosh","tanh","exp","exp2","expm1","log","log2","log10","log1p",
        "pow","floor","ceil","round","trunc","rint","nearbyint","fmod","remainder",
        "cbrt","hypot","ldexp","frexp","modf","copysign","fmax","fmin","fdim","fma",
        "erf","erfc","tgamma","lgamma","nextafter","scalbn","ilogb","logb","nan",
        NULL
    };
    for (int i = 0; names[i]; i++) if (strcmp(n, names[i]) == 0) return true;
    return false;
}

static int align_up(int x, int a) { return (x + a - 1) & ~(a - 1); }

static VarInfo* var_add_local(char* name, Type* ty, int alignment) {
    if (g_n_vars >= MAX_VARS) { diag_error(0, 0, "too many variables"); return NULL; }
    int idx = g_n_vars++;
    VarInfo* v = &g_vars[idx];
    if (g_n_vars > g_n_vars_max) g_n_vars_max = g_n_vars;
    memset(v, 0, sizeof(*v));
    v->name = name;
    sema_var_hash_push(idx, name);
    v->ty = ty;
    v->is_global = false;
    int sz = field_size_public(ty);
    int al = field_align_public(ty);
    if (sz < 1) sz = 1;
    if (al < 1) al = 1;
    if (alignment > al) al = alignment;
    if (al > g_frame_alignment) g_frame_alignment = al;
    // スロットはスカラー格納幅と型のアラインメントを満たす。
    sz = align_up(sz, 8);
    v->size = sz;
    v->align = al;
    g_frame_size += sz;
    g_frame_size = align_up(g_frame_size, al > 8 ? al : 8);
    v->offset = -g_frame_size;
    if (g_n_all < MAX_VARS) {
        g_all[g_n_all] = *v;
        g_all[g_n_all].slot_id = g_n_all;
        v->slot_id = g_n_all;
        g_n_all++;
    }
    return v;
}

// static ローカル: スコープはローカル、実体は静的領域(シンボル参照)
// g_all にコピー済みの VarInfo を最新化する (codegen は g_all を参照する)
static void sema_sync_all(VarInfo* v) {
    if (v->slot_id >= 0 && v->slot_id < g_n_all) g_all[v->slot_id] = *v;
}

static VarInfo* var_add_static(char* name, Type* ty, char* asm_name) {
    if (g_n_vars >= MAX_VARS) { diag_error(0, 0, "too many variables"); return NULL; }
    int idx = g_n_vars++;
    VarInfo* v = &g_vars[idx];
    if (g_n_vars > g_n_vars_max) g_n_vars_max = g_n_vars;
    memset(v, 0, sizeof(*v));
    v->name = name;
    sema_var_hash_push(idx, name);
    v->ty = ty;
    v->is_global = true;
    v->asm_name = asm_name;
    v->size = field_size_public(ty);
    v->align = field_align_public(ty);
    if (v->size < 1) v->size = 1;
    v->offset = 0;
    if (g_n_all < MAX_VARS) {
        g_all[g_n_all] = *v;
        g_all[g_n_all].slot_id = g_n_all;
        v->slot_id = g_n_all;
        g_n_all++;
    }
    return v;
}

static VarInfo* var_add_global(char* name, Type* ty) {
    if (g_n_globals >= MAX_VARS) { diag_error(0, 0, "too many globals"); return NULL; }
    int idx = g_n_globals++;
    VarInfo* v = &g_vars[idx];
    memset(v, 0, sizeof(*v));
    if (g_n_vars < g_n_globals) g_n_vars = g_n_globals;   // グローバルは低位スロット
    v->name = name;
    sema_var_hash_push(idx, name);
    v->ty = ty;
    v->is_global = true;
    v->size = field_size_public(ty);
    v->align = field_align_public(ty);
    v->offset = 0;
    if (g_n_all < MAX_VARS) {
        g_all[g_n_all] = *v;
        g_all[g_n_all].slot_id = g_n_all;
        v->slot_id = g_n_all;
        g_n_all++;
    }
    return v;
}

VarInfo* sema_find_local(const char* name) {
    if (!g_sema_hash_ready || g_n_vars <= g_n_globals) return NULL;
    uint32_t b = sema_hash_str(name) & (SEMA_VAR_HASH_SZ - 1);
    for (int i = g_var_head[b]; i >= g_n_globals; i = g_var_prev[i])
        if (strcmp(g_vars[i].name, name) == 0) return &g_vars[i];
    return NULL;
}
int sema_var_index(const char* name) {
    if (!g_sema_hash_ready) return -1;
    uint32_t b = sema_hash_str(name) & (SEMA_VAR_HASH_SZ - 1);
    for (int i = g_var_head[b]; i >= 0; i = g_var_prev[i])
        if (strcmp(g_vars[i].name, name) == 0) return g_vars[i].slot_id;
    return -1;
}
VarInfo* sema_var_at(int idx) {
    if (idx < 0 || idx >= g_n_all) return NULL;
    return &g_all[idx];
}

static VarInfo* find_file_object(const char* name) {
    if (!g_sema_hash_ready) return NULL;
    uint32_t b = sema_hash_str(name) & (SEMA_VAR_HASH_SZ - 1);
    for (int i = g_var_head[b]; i >= 0; i = g_var_prev[i]) {
        if (i < g_n_globals && strcmp(g_vars[i].name, name) == 0) return &g_vars[i];
    }
    return NULL;
}

VarInfo* sema_find_var(const char* name) {
    if (!g_sema_hash_ready) return NULL;
    uint32_t b = sema_hash_str(name) & (SEMA_VAR_HASH_SZ - 1);
    for (int i = g_var_head[b]; i >= 0; i = g_var_prev[i])
        if (strcmp(g_vars[i].name, name) == 0) return &g_vars[i];
    return NULL;
}
struct FileObjectType {
    Type* type;
    int line, col;
    FileObjectType* previous;
};

static Type* object_type_at(VarInfo* var, int line, int col) {
    if (!var) return NULL;
    if (!var->file_types) return var->vla_object_type ? var->vla_object_type : var->ty;
    for (FileObjectType* entry = var->file_types; entry; entry = entry->previous) {
        if (entry->line < line || (entry->line == line && entry->col <= col))
            return entry->type;
    }
    return NULL;
}

static void record_file_object_type(VarInfo* var, int line, int col) {
    if (var->file_types && var->file_types->type == var->ty) return;
    FileObjectType* entry = xmalloc(sizeof(FileObjectType));
    entry->type = var->ty;
    entry->line = line;
    entry->col = col;
    entry->previous = var->file_types;
    var->file_types = entry;
    g_all[var->slot_id].file_types = entry;
}

FuncInfo* sema_find_func(const char* name) {
    if (!g_sema_hash_ready) return NULL;
    uint32_t b = sema_hash_str(name) & (SEMA_FUNC_HASH_SZ - 1);
    for (int i = g_func_head[b]; i >= 0; i = g_func_prev[i])
        if (strcmp(g_funcs[i].name, name) == 0) return &g_funcs[i];
    return NULL;
}
int sema_frame_size(void) { return align_up(g_frame_size, 16); }

int sema_add_temp_local(FuncDef* fd, Type* ty) {
    if (!fd || !ty || g_n_all >= MAX_VARS) return 0;
    int sz = field_size_public(ty);
    int al = field_align_public(ty);
    if (sz < 1) sz = 1;
    if (al < 1) al = 1;
    if (al > fd->frame_alignment) fd->frame_alignment = al;
    sz = align_up(sz, 8);
    int fs = fd->frame_size + sz;
    fs = align_up(fs, al > 8 ? al : 8);
    VarInfo* v = &g_all[g_n_all];
    memset(v, 0, sizeof(*v));
    v->name = "__opt_tmp";
    v->ty = ty;
    v->is_global = false;
    v->size = sz;
    v->align = al;
    v->offset = -fs;
    v->slot_id = g_n_all;
    g_n_all++;
    fd->frame_size = align_up(fs, 16);
    return v->slot_id + 1;
}

static void enter_scope(void) {
    if (g_scope_depth < 256) g_scope_stack[g_scope_depth] = g_n_vars;
    g_scope_depth++;
}
static void leave_scope(void) {
    if (g_scope_depth > 0) {
        g_scope_depth--;
        int target = g_scope_stack[g_scope_depth];
        while (g_n_vars > target) {
            g_n_vars--;
            g_var_head[g_var_bucket[g_n_vars]] = g_var_prev[g_n_vars];
        }
    }
}

static TypeDef* find_aggregate_def(Type* type) {
    if (!type || (type->kind != T_STRUCT && type->kind != T_UNION)) return NULL;
    if (type->struct_id >= 0 && type->struct_id < g_program.n_type_defs)
        return &g_program.type_defs[type->struct_id];
    if (!type->struct_name[0]) return NULL;
    for (int i = 0; i < g_program.n_type_defs; i++) {
        TypeDef* def = &g_program.type_defs[i];
        if (def->kind == type->kind && def->name && strcmp(def->name, type->struct_name) == 0)
            return def;
    }
    return NULL;
}

static int struct_field_index_bit(Type* struct_ty, const char* member, int* out_offset, Type** out_ty, int* out_size,
                                  int* out_bit_off, int* out_bit_width, int* out_base_off) {
    TypeDef* td = find_aggregate_def(struct_ty);
    if (!td) return -1;
    for (int i = 0; i < td->n_fields; i++) {
        if (strcmp(td->fields[i].name, member) == 0) {
            if (out_base_off) *out_base_off = td->fields[i].offset;   // ビットフィールドの格納単位先頭
            *out_offset = td->fields[i].bit_width > 0 ? td->fields[i].offset : td->fields[i].offset;
            *out_ty = td->fields[i].ty;
            *out_size = td->fields[i].size;
            if (out_bit_off) *out_bit_off = td->fields[i].bit_width > 0 ? td->fields[i].bit_offset : 0;
            if (out_bit_width) *out_bit_width = td->fields[i].bit_width;
            return i;
        }
        if (td->fields[i].name && td->fields[i].name[0] == '\0') {
            Type* sub = td->fields[i].ty;
            int so = 0; Type* sty = NULL; int ssz = 0; int sbo = 0, sbw = 0, sbr = 0;
            if (struct_field_index_bit(sub, member, &so, &sty, &ssz, &sbo, &sbw, &sbr) >= 0) {
                *out_offset = td->fields[i].offset + so;
                *out_ty = sty;
                *out_size = ssz;
                if (out_bit_off) *out_bit_off = sbo;
                if (out_bit_width) *out_bit_width = sbw;
                if (out_base_off) *out_base_off = td->fields[i].offset + sbr;
                return i;
            }
        }
    }
    return -1;
}

static int struct_field_index(Type* struct_ty, const char* member, int* out_offset, Type** out_ty, int* out_size) {
    return struct_field_index_bit(struct_ty, member, out_offset, out_ty, out_size, NULL, NULL, NULL);
}

bool is_integer_type(Type* t) {
    if (!t) return false;
    switch (t->kind) {
    case T_BOOL: case T_CHAR: case T_SCHAR: case T_UCHAR:
    case T_SHORT: case T_USHORT: case T_INT: case T_UINT:
    case T_LONG: case T_ULONG: case T_LLONG: case T_ULLONG:
    case T_ENUM: case T_BITINT:
        return true;
    default: return false;
    }
}
static bool is_floating_type(Type* t) {
    if (!t) return false;
    return t->kind == T_HALF || t->kind == T_FLOAT || t->kind == T_DOUBLE || t->kind == T_LONGDOUBLE;
}
#define is_complex_type(t) ((t) && (t)->kind == T_COMPLEX)
#define is_scalar_type(t) (is_integer_type(t) || is_floating_type(t) || is_complex_type(t) || ((t) && (t)->kind == T_POINTER))
static bool is_signed_type(Type* t) { return t && t->is_signed; }

static bool type_compatible(Type* a, Type* b) {
    if (!a || !b) return false;
    if (a->kind == T_ARRAY) a = a->elem;
    if (b->kind == T_ARRAY) b = b->elem;
    if (a->kind == b->kind) {
        if (a->kind == T_POINTER) return type_compatible(a->elem, b->elem);
        if (a->kind == T_BITINT)
            return a->bit_width == b->bit_width && a->is_signed == b->is_signed;
        if (a->kind == T_STRUCT || a->kind == T_UNION) return a->struct_id == b->struct_id;
        return true;
    }
    if (a->kind == T_POINTER && a->elem && a->elem->kind == T_VOID) return true;
    if (b->kind == T_POINTER && b->elem && b->elem->kind == T_VOID) return true;
    return false;
}

static Type g_ty_void   = { .kind = T_VOID };
static Type g_ty_bool   = { .kind = T_BOOL,   .size = 1 };
static Type g_ty_int    = { .kind = T_INT,    .size = 4, .is_signed = true };
static Type g_ty_uint   = { .kind = T_UINT,   .size = 4, .is_signed = false };
static Type g_ty_long   = { .kind = T_LONG,   .size = 8, .is_signed = true };
static Type g_ty_ulong  = { .kind = T_ULONG,  .size = 8, .is_signed = false };
static Type g_ty_double = { .kind = T_DOUBLE, .size = 8, .is_signed = true };
static Type g_ty_float4 = { .kind = T_FLOAT,  .size = 4, .is_signed = true };
static Type g_ty_half   = { .kind = T_HALF,   .size = 2, .is_signed = true };
static Type g_ty_char   = { .kind = T_CHAR,   .size = 1, .is_signed = true };

#define ty_void()   (&g_ty_void)
#define ty_bool()   (&g_ty_bool)
#define ty_int()    (&g_ty_int)
#define ty_uint()   (&g_ty_uint)
#define ty_long()   (&g_ty_long)
#define ty_ulong()  (&g_ty_ulong)
#define ty_double() (&g_ty_double)
#define ty_float4() (&g_ty_float4)
#define ty_half()   (&g_ty_half)
#define ty_char()   (&g_ty_char)

static Type* g_ty_cplx_cache;
static Type* ty_cplx(void) {
    if (!g_ty_cplx_cache) {
        Type* t = ast_calloc(1, sizeof(Type));
        t->kind = T_COMPLEX; t->size = 16; t->is_signed = true; t->elem = ty_double();
        g_ty_cplx_cache = t;
    }
    return g_ty_cplx_cache;
}

static Type* g_ty_charp_cache;
static Type* ty_charp(void) {
    if (!g_ty_charp_cache) {
        Type* t = ast_calloc(1, sizeof(Type));
        t->kind = T_POINTER; t->size = 8; t->elem = ty_char();
        g_ty_charp_cache = t;
    }
    return g_ty_charp_cache;
}

static bool is_bitint(Type* t) { return t && t->kind == T_BITINT; }

static int type_rank_for_promote(Type* t);

static Type* integer_common_type(Type* a, Type* b) {
    int aw = is_bitint(a) ? a->bit_width : a->size * 8;
    int bw = is_bitint(b) ? b->bit_width : b->size * 8;
    if (aw < bw || (aw == bw && type_rank_for_promote(a) < type_rank_for_promote(b))) {
        Type* temp = a; a = b; b = temp;
        int width = aw; aw = bw; bw = width;
    }
    if (a->is_signed == b->is_signed || !a->is_signed || aw > bw) return a;
    if (is_bitint(a) && is_bitint(b)) return b;
    if (a->kind == T_INT) return ty_uint();
    if (a->kind == T_LONG) return ty_ulong();
    Type* result = ast_calloc(1, sizeof(Type));
    *result = *a;
    result->kind = T_ULLONG;
    result->is_signed = false;
    return result;
}

// 通常演算変換(簡易版)
Type* usual_arith(Type* a, Type* b) {
    if (is_complex_type(a) || is_complex_type(b)) {
        Type* ea = is_complex_type(a) ? a->elem : a;
        Type* eb = is_complex_type(b) ? b->elem : b;
        Type* c = ast_calloc(1, sizeof(Type));
        c->kind = T_COMPLEX; c->is_signed = true;
        if ((ea && ea->kind == T_LONGDOUBLE) || (eb && eb->kind == T_LONGDOUBLE)) {
            Type* ld = ast_calloc(1, sizeof(Type));
            ld->kind = T_LONGDOUBLE; ld->size = 16; ld->is_signed = true;
            c->elem = ld; c->size = 32;
        } else if ((ea && ea->kind == T_FLOAT) && (eb && eb->kind == T_FLOAT)) {
            c->elem = ty_float4(); c->size = 8;
        } else {
            c->elem = ty_double(); c->size = 16;
        }
        return c;
    }
    if (is_floating_type(a) || is_floating_type(b)) {
        if ((a && a->kind == T_LONGDOUBLE) || (b && b->kind == T_LONGDOUBLE)) { Type* t = ast_calloc(1, sizeof(Type)); t->kind = T_LONGDOUBLE; t->size = 16; t->is_signed = true; return t; }
        if ((a && a->kind == T_DOUBLE) || (b && b->kind == T_DOUBLE)) return ty_double();
        if ((a && a->kind == T_FLOAT) || (b && b->kind == T_FLOAT)) return ty_float4();
        return ty_half();   // 残りは _Float16 と整数など
    }
    if (is_integer_type(a) && is_integer_type(b))
        return integer_common_type(a, b);
    int sa = is_integer_type(a) ? (a->size < 4 ? 4 : a->size) : 0;
    int sb = is_integer_type(b) ? (b->size < 4 ? 4 : b->size) : 0;
    int s = sa > sb ? sa : sb;
    bool uns = (a && !a->is_signed) || (b && !b->is_signed);
    if (s <= 4) return uns ? ty_uint() : ty_int();
    return uns ? ty_ulong() : ty_long();
}

static int type_rank_for_promote(Type* t) {
    if (!t) return 0;
    switch (t->kind) {
    case T_BOOL: case T_CHAR: case T_SCHAR: case T_UCHAR: return 1;
    case T_SHORT: case T_USHORT: return 2;
    case T_INT: case T_UINT: return 3;
    case T_LONG: case T_ULONG: return 4;
    case T_LLONG: case T_ULLONG: return 5;
    case T_ENUM: return 3;
    default: return 0;
    }
}
Type* integer_promote(Type* t) {
    if (t && t->kind == T_ENUM && t->elem) t = t->elem;
    if (!is_integer_type(t) || is_bitint(t)) return t;   // 整数以外(浮動小数点等)は変換しない
    if (type_rank_for_promote(t) >= 3) return t;
    return ty_int();
}

static const char* g_inferred_name;
static Type* composite_object_type(Type* first, Type* next);

static bool compatible_function_types(FuncDef* first, FuncDef* next) {
    if (first == next) return true;
    if (!first || !next) return false;
    // プロトタイプのない () 宣言は任意の関数型と両立する
    if (first->no_prototype || next->no_prototype) return true;
    if (first->n_params != next->n_params || first->variadic != next->variadic) return false;
    if (!composite_object_type(first->ret_ty, next->ret_ty)) return false;
    for (int i = 0; i < first->n_params; i++) {
        Type a = *first->param_types[i];
        Type b = *next->param_types[i];
        // Parameter qualifiers at the outermost level do not affect the signature.
        a.qualifiers = 0;
        b.qualifiers = 0;
        a.is_atomic = false;
        b.is_atomic = false;
        if (!composite_object_type(&a, &b)) return false;
    }
    return true;
}

static Type* function_pointer_type(FuncDef* signature) {
    Type* pointer = ast_calloc(1, sizeof(Type));
    pointer->kind = T_POINTER;
    pointer->size = 8;
    pointer->elem = signature->ret_ty;
    pointer->prototype = signature;
    return pointer;
}

static Type* conditional_operand_type(Expr* operand, Type* type) {
    if (operand->kind == NK_IDENT) {
        VarInfo* local = sema_find_local(operand->u.ident.name);
        if (local && local->fn) return function_pointer_type(local->fn);
    }
    if (type && type->kind == T_ARRAY) {
        Type* pointer = ast_calloc(1, sizeof(Type));
        pointer->kind = T_POINTER;
        pointer->size = 8;
        pointer->elem = type->elem;
        return pointer;
    }
    if (!type && operand->kind == NK_IDENT) {
        FuncInfo* function = sema_find_func(operand->u.ident.name);
        if (function && function->declaration)
            return function_pointer_type(function->declaration);
    }
    return type;
}

static Type* infer(Expr* e);
static void check_block(Stmt* s);

static void check_condition(Expr* expression) {
    Type* type = conditional_operand_type(expression, infer(expression));
    if (!is_scalar_type(type))
        diag_error(expression->line, expression->col, "condition must have scalar type");
}

static bool is_null_pointer_constant(Expr* operand) {
    if (operand->kind == NK_NULL) return true;
    if (operand->kind == NK_CAST && operand->cast_ty &&
        operand->cast_ty->kind == T_POINTER && operand->cast_ty->elem &&
        operand->cast_ty->elem->kind == T_VOID) operand = operand->u.sizeof_e.e;
    long long value;
    return is_integer_type(operand->ty) && eval_const_int(operand, &value) && value == 0;
}

static bool compatible_pointer_comparison(Expr* e, Type* left, Type* right) {
    bool equality = e->u.bin.op == OP_EQ || e->u.bin.op == OP_NE;
    bool lp = left->kind == T_POINTER, rp = right->kind == T_POINTER;
    if (equality && ((lp && (is_null_pointer_constant(e->u.bin.r) || (rp && !right->elem))) ||
                     (rp && (is_null_pointer_constant(e->u.bin.l) || (lp && !left->elem)))))
        return true;
    if (!lp || !rp || !left->elem || !right->elem) return false;
    if (left->prototype || right->prototype)
        return equality && compatible_function_types(left->prototype, right->prototype);
    if (left->elem->kind == T_VOID || right->elem->kind == T_VOID) return equality;

    Type a = *left->elem, b = *right->elem;
    a.qualifiers = b.qualifiers = 0;
    return composite_object_type(&a, &b) != NULL;
}

static void check_scalar_conversion(Type* destination, Expr* source, Type* source_type) {
    if (!destination) return;
    while (source->kind == NK_INIT_LIST) {
        if (source->u.init.n != 1) return;
        source = source->u.init.items[0].value;
        source_type = source->ty;
    }
    source_type = conditional_operand_type(source, source_type);
    if (!source_type) return;
    if (destination->kind != T_POINTER) {
        if (source_type->kind == T_POINTER && destination->kind != T_BOOL &&
            (is_integer_type(destination) || is_floating_type(destination) || is_complex_type(destination)))
        {
            // { "..." } による char 配列初期化 (GCC 拡張) は許可する
            if (source->kind == NK_STR && field_size_public(destination) == 1) return;
            diag_error(source->line, source->col, "implicit conversion from pointer to arithmetic type requires bool");
        }
        return;
    }
    if (!destination->elem) return;
    if (is_null_pointer_constant(source)) return;
    if (source_type->kind != T_POINTER) {
        diag_error(source->line, source->col, "implicit conversion to pointer requires a pointer or null pointer constant");
        return;
    }
    if (!source_type->elem) return;

    if (destination->prototype || source_type->prototype) {
        if (!compatible_function_types(destination->prototype, source_type->prototype)) {
            // 明示的なキャストは GCC 同様に許可し、暗黙変換は診断する
            if (source->kind == NK_CAST)
                diag_warn(source->line, source->col, "conversion between incompatible function pointer types");
            else
                diag_error(source->line, source->col, "conversion between incompatible function pointer types");
        }
        return;
    }

    Type* target = destination->elem;
    Type* original = source_type->elem;
    if (original->qualifiers & ~target->qualifiers) {
        diag_error(source->line, source->col, "pointer conversion discards qualifiers from the pointed-to type");
        return;
    }
    if (target->kind == T_VOID || original->kind == T_VOID) return;
    unsigned qualifiers = target->qualifiers | original->qualifiers;
    if (!composite_object_type(type_add_qualifiers(target, qualifiers),
                               type_add_qualifiers(original, qualifiers)))
        diag_warn(source->line, source->col, "conversion between incompatible pointer types");
}

static void check_argument_conversions(Expr* call, Type** parameter_types, int n_parameters) {
    if (!parameter_types) return;
    call->u.call.parameter_types = parameter_types;
    call->u.call.n_parameters = n_parameters;
    int n = call->u.call.n_args < n_parameters ? call->u.call.n_args : n_parameters;
    for (int i = 0; i < n; i++) {
        Expr* argument = call->u.call.args[i];
        check_scalar_conversion(parameter_types[i], argument, argument->ty);
    }
}

static Type* check_indirect_call(Expr* call, Type* callee) {
    FuncDef* signature = callee && callee->kind == T_POINTER ? callee->prototype
                      : (callee && callee->kind == T_FUNCTION ? callee->prototype : NULL);
    if (!signature) {
        diag_error(call->line, call->col, "called expression does not have function pointer type");
        return ty_int();
    }
    int n = call->u.call.n_args;
    if (n < signature->n_params || (!signature->variadic && n > signature->n_params))
        diag_error(call->line, call->col, "wrong number of arguments to function pointer");
    check_argument_conversions(call, signature->param_types, signature->n_params);
    return signature->ret_ty;
}

static bool is_const_object(Type* type) {
    if (!type) return false;
    if (type->qualifiers & QUAL_CONST) return true;
    if (type->kind == T_ARRAY) return is_const_object(type->elem);
    TypeDef* def = find_aggregate_def(type);
    if (def) {
        for (int i = 0; i < def->n_fields; i++)
            if (is_const_object(def->fields[i].ty)) return true;
    }
    return false;
}

static bool check_array_bounds(Type* type, const void* owner);

static bool has_evaluated_array_bound(Type* type) {
    for (; type && type->kind == T_ARRAY; type = type->elem)
        if (type->vla_len && type->vla_len->vla_bound_slot) return true;
    return false;
}

static bool g_current_function_variadic;
static bool points_to_complete_object(Type* type) {
    if (!type || type->prototype || !type->elem) return false;
    return field_size_public(type->elem) > 0 || has_evaluated_array_bound(type->elem);
}

static Type* infer(Expr* e);
static void check_block(Stmt* s);

typedef struct {
    InitItem* items;
    int count;
    int position;
} InitCheck;

static void check_initializer_items(Type* type, InitCheck* list, bool designators);

static void check_initializer_item(Type* type, InitCheck* list) {
    Expr* value = list->items[list->position].value;
    // char 配列を { "..." } で初期化する形式 (GCC 拡張) を文字列初期化に畳む
    if (value->kind == NK_INIT_LIST && type->kind == T_ARRAY && value->u.init.n == 1 &&
        !value->u.init.items[0].member && value->u.init.items[0].index < 0 &&
        value->u.init.items[0].value &&
        (value->u.init.items[0].value->kind == NK_STR || value->u.init.items[0].value->kind == NK_WSTR)) {
        list->items[list->position].value = value->u.init.items[0].value;
        value = list->items[list->position].value;
    }
    if (value->kind == NK_INIT_LIST) {
        InitCheck nested = { value->u.init.items, value->u.init.n, 0 };
        list->position++;
        check_initializer_items(type, &nested, true);
    } else if (type->kind == T_ARRAY &&
               (value->kind == NK_STR || value->kind == NK_WSTR) &&
               field_size_public(type->elem) == field_size_public(value->ty->elem)) {
        list->position++;
    } else if ((type->kind != T_ARRAY && type->kind != T_STRUCT && type->kind != T_UNION) ||
               (value->ty && (value->ty->kind == T_STRUCT || value->ty->kind == T_UNION))) {
        check_scalar_conversion(type, value, value->ty);
        list->position++;
    } else {
        check_initializer_items(type, list, false);
    }
}

static void check_initializer_items(Type* type, InitCheck* list, bool designators) {
    if (!type || list->position >= list->count) return;
    TypeDef* aggregate = find_aggregate_def(type);
    if (type->kind != T_ARRAY && !aggregate) {
        check_initializer_item(type, list);
        return;
    }
    int next = 0;
    int start = list->position;
    while (list->position < list->count) {
        InitItem* item = &list->items[list->position];
        if (!designators && list->position != start && (item->member || item->index >= 0)) break;
        int index = next;
        Type* target = NULL;
        if (type->kind == T_ARRAY) {
            if (designators && item->index >= 0) index = (int)item->index;
            if ((designators && item->member) ||
                (type->array_count > 0 && index >= type->array_count)) break;
            target = type->elem;
        } else if (designators && item->member) {
            int offset, size;
            index = struct_field_index(type, item->member, &offset, &target, &size);
        } else {
            int limit = type->kind == T_UNION ? 1 : aggregate->n_fields;
            while (index < limit && index < aggregate->n_fields &&
                   !aggregate->fields[index].name[0] &&
                   !find_aggregate_def(aggregate->fields[index].ty)) index++;
            if (index >= limit || index >= aggregate->n_fields || (designators && item->index >= 0)) break;
            target = aggregate->fields[index].ty;
        }
        if (!target || index < 0) break;
        int previous = list->position;
        check_initializer_item(target, list);
        if (list->position == previous) break;
        next = type->kind == T_UNION ? aggregate->n_fields : index + 1;
    }
}

static void check_initializer(Type* type, Expr* init) {
    Type* source_type = infer(init);
    if (type && init->kind == NK_INIT_LIST) {
        InitCheck list = { init->u.init.items, init->u.init.n, 0 };
        check_initializer_items(type, &list, true);
    } else {
        check_scalar_conversion(type, init, source_type);
    }
}


Op compound_base_op(Op op) {
    switch (op) {
    case OP_AND_ASSIGN: return OP_BIT_AND;
    case OP_OR_ASSIGN: return OP_BIT_OR;
    case OP_XOR_ASSIGN: return OP_BIT_XOR;
    default: return op - OP_ADD_ASSIGN + OP_ADD;
    }
}

static Type* infer_binary(Expr* e) {
    if (e->u.bin.op == OP_COMMA) {   // カンマ演算子: 左を評価し右の値・型
        infer(e->u.bin.l);
        return e->ty = infer(e->u.bin.r);
    }
    Op op = e->u.bin.op;
    if (op == OP_LOG_AND || op == OP_LOG_OR) {
        check_condition(e->u.bin.l);
        check_condition(e->u.bin.r);
        return e->ty = ty_int();
    }
    Type* lt = infer(e->u.bin.l);
    Type* rt = infer(e->u.bin.r);

    if (op == OP_LT || op == OP_LE || op == OP_GT || op == OP_GE ||
        op == OP_EQ || op == OP_NE) {
        lt = conditional_operand_type(e->u.bin.l, lt);
        rt = conditional_operand_type(e->u.bin.r, rt);
        if (!is_scalar_type(lt) || !is_scalar_type(rt)) {
            diag_error(e->line, e->col, "invalid operands to binary comparison");
            return ty_int();
        }
        if ((lt->kind == T_POINTER || rt->kind == T_POINTER) &&
            !compatible_pointer_comparison(e, lt, rt))
            diag_error(e->line, e->col, "invalid types in pointer comparison");
        if (is_integer_type(lt) && is_integer_type(rt))
            e->u.bin.arithmetic_ty = usual_arith(integer_promote(lt), integer_promote(rt));
        e->ty = ty_int();
        return e->ty;
    }

    if (op >= OP_ASSIGN && op <= OP_XOR_ASSIGN && is_const_object(lt))
        diag_error(e->line, e->col, "cannot modify a const-qualified object");

    if (op == OP_ASSIGN) {
        check_scalar_conversion(lt, e->u.bin.r, rt);
        if (lt && (lt->kind == T_STRUCT || lt->kind == T_UNION)) {
            if (!type_compatible(lt, rt)) diag_error(e->line, e->col, "incompatible struct types in assignment");
            e->ty = lt;
            return e->ty;
        }
        if (!is_scalar_type(lt)) diag_error(e->line, e->col, "not an assignable scalar type");
        e->ty = lt;
        return e->ty;
    }

    Op plain = op;
    if (op >= OP_ADD_ASSIGN && op <= OP_XOR_ASSIGN) {
        plain = compound_base_op(op);
        if (lt && lt->kind == T_ARRAY)
            diag_error(e->line, e->col, "cannot assign to an array");
    }

    if (plain == OP_ADD || plain == OP_SUB) {
        if (op == plain) {
            lt = conditional_operand_type(e->u.bin.l, lt);
            rt = conditional_operand_type(e->u.bin.r, rt);
        }
        bool left_ptr = lt && lt->kind == T_POINTER;
        bool right_ptr = rt && rt->kind == T_POINTER;
        if (left_ptr || right_ptr) {
            if ((left_ptr && !points_to_complete_object(lt)) ||
                (right_ptr && !points_to_complete_object(rt))) {
                diag_error(e->line, e->col, "pointer arithmetic requires a complete object type");
                return e->ty = ty_int();
            }
            if (plain == OP_SUB && left_ptr && right_ptr) {
                Type left_element = *lt->elem;
                Type right_element = *rt->elem;
                left_element.qualifiers = right_element.qualifiers = 0;
                if (!composite_object_type(&left_element, &right_element))
                    diag_error(e->line, e->col, "pointer subtraction requires compatible object types");
                return e->ty = ty_long();
            }
            if (left_ptr && is_integer_type(rt)) return e->ty = lt;
            if (plain == OP_ADD && right_ptr && is_integer_type(lt)) return e->ty = rt;
            diag_error(e->line, e->col, "invalid pointer arithmetic");
            return e->ty = ty_int();
        }
    }

    // シフトは左オペランドのみ型決定
    if (plain == OP_SHL || plain == OP_SHR) {
        if (!is_integer_type(lt) || !is_integer_type(rt)) {
            diag_error(e->line, e->col, "shift operand must be integer");
        }
        e->u.bin.arithmetic_ty = integer_promote(lt);
        e->ty = op == plain ? e->u.bin.arithmetic_ty : lt;
        return e->ty;
    }

    if (!is_scalar_type(lt) || !is_scalar_type(rt)) {
        diag_error(e->line, e->col, "invalid operands to binary expression");
        e->ty = ty_int();
        return e->ty;
    }

    if (plain == OP_BIT_AND || plain == OP_BIT_OR || plain == OP_BIT_XOR) {
        if (!is_integer_type(lt) || !is_integer_type(rt)) {
            diag_error(e->line, e->col, "bitwise operands must be integer");
        }
    }

    Type* res = usual_arith(integer_promote(lt), integer_promote(rt));
    e->u.bin.arithmetic_ty = res;
    if (op == OP_ASSIGN || (op >= OP_ADD_ASSIGN && op <= OP_XOR_ASSIGN)) e->ty = lt;
    else e->ty = res;
    return e->ty;
}

static Type* infer_unary(Expr* e) {
    Op op = e->u.un.op;
    if (op == OP_INC || op == OP_DEC || op == OP_POSTINC || op == OP_POSTDEC) {
        Type* t = infer(e->u.un.e);
        if (is_const_object(t))
            diag_error(e->line, e->col, "cannot modify a const-qualified object");
        if (!is_scalar_type(t)) diag_error(e->line, e->col, "++/-- needs scalar operand");
        if (e->u.un.e->kind != NK_IDENT && e->u.un.e->kind != NK_INDEX && e->u.un.e->kind != NK_FIELD &&
            !(e->u.un.e->kind == NK_UNARY && e->u.un.e->u.un.op == OP_DEREF))
            diag_error(e->line, e->col, "++/-- needs modifiable lvalue");
        e->ty = t;
        return e->ty;
    }
    if (op == OP_ADDR) {
        Type* t = infer(e->u.un.e);
        Expr* operand = e->u.un.e;
        if (operand->kind == NK_IDENT) {
            VarInfo* var = sema_find_var(operand->u.ident.name);
            if (!var || var->fn) {
                Type* designator = conditional_operand_type(operand, t);
                if (designator && designator->prototype) return e->ty = designator;
            }
        } else if (operand->kind == NK_UNARY && operand->u.un.op == OP_DEREF &&
                   t && t->prototype) {
            return e->ty = t;
        }
        if (operand->kind == NK_FIELD && operand->u.field.bit_width > 0)
            diag_error(e->line, e->col, "cannot take the address of a bit-field");
        if (e->u.un.e->kind == NK_IDENT && e->u.un.e->var_slot > 0) {
            VarInfo* v = sema_var_at(e->u.un.e->var_slot - 1);
            Type* declared = object_type_at(v, e->u.un.e->line, e->u.un.e->col);
            if (declared && declared->kind == T_ARRAY) t = declared;
        }
        Type* p = ast_calloc(1, sizeof(Type)); p->kind = T_POINTER; p->size = 8; p->elem = t;
        e->ty = p;
        return e->ty;
    }
    if (op == OP_DEREF) {
        Type* t = conditional_operand_type(e->u.un.e, infer(e->u.un.e));
        if (!t || t->kind != T_POINTER) {
            diag_error(e->line, e->col, "invalid type argument of unary '*'");
            e->ty = ty_int();
            return e->ty;
        }
        e->ty = t->prototype ? t : t->elem ? t->elem : ty_char();
        return e->ty;
    }
    if (op == OP_NOT) {
        check_condition(e->u.un.e);
        return e->ty = ty_int();
    }
    if (op == OP_NEG || op == OP_POS) {
        Type* t = infer(e->u.un.e);
        if (!is_scalar_type(t)) diag_error(e->line, e->col, "unary '%c' needs scalar operand", op == OP_NEG ? '-' : '+');
        e->ty = integer_promote(t);
        return e->ty;
    }
    if (op == OP_BIT_NOT) {
        Type* t = infer(e->u.un.e);
        if (!is_integer_type(t)) diag_error(e->line, e->col, "'~' needs integer operand");
        e->ty = integer_promote(t);
        return e->ty;
    }
    e->ty = infer(e->u.un.e);
    return e->ty;
}

static Type* infer(Expr* e) {
    if (!e) return ty_int();
    if (e->ty) return e->ty;
    switch (e->kind) {
    case NK_INT: e->ty = ty_int(); return e->ty;
    case NK_FLOAT: if (!e->ty) e->ty = ty_double(); return e->ty;
    case NK_CHAR: e->ty = ty_int(); return e->ty;
    case NK_STR: {
        int n = e->u.str.length;
        Type* at = ast_calloc(1, sizeof(Type));
        at->kind = T_ARRAY; at->size = n + 1; at->is_signed = true;
        at->elem = ty_char(); at->array_count = n + 1;
        e->ty = at;
        return at;
    }
    case NK_BOOL: e->ty = ty_int(); return e->ty;
    case NK_NULL: { Type* p = ast_calloc(1, sizeof(Type)); p->kind = T_POINTER; p->size = 8; p->elem = NULL; e->ty = p; return p; }
    case NK_INIT_LIST: {
        // 初期化子リスト: 全要素を推論し(スロット解決のため)、最初の型をリスト型とする
        Type* first = NULL;
        for (int i = 0; i < e->u.init.n; i++) {
            Type* it = infer(e->u.init.items[i].value);
            if (it && !first) first = it;
        }
        e->ty = first ? first : ty_int();
        return e->ty;
    }
    case NK_IDENT: {
        if (g_inferred_name && strcmp(e->u.ident.name, g_inferred_name) == 0) {
            diag_error(e->line, e->col, "inferred variable '%s' used in its initializer", g_inferred_name);
            e->ty = ty_int();
            return e->ty;
        }
        VarInfo* v = sema_find_var(e->u.ident.name);
        Type* declared = object_type_at(v, e->line, e->col);
        if (!declared) {
            // 関数名は NULL を返し呼び出し側で解決
            extern FuncInfo* sema_find_func_pub(const char* name);
            if (sema_find_func_pub(e->u.ident.name)) {
                e->ty = NULL; // 関数ポインタ的(簡易)
                return e->ty;
            }
            diag_error(e->line, e->col, "undeclared identifier '%s'", e->u.ident.name);
            e->ty = ty_int();
            return e->ty;
        }
        e->var_slot = v->slot_id + 1;
        if (declared->kind == T_ARRAY) {
            Type* p = ast_calloc(1, sizeof(Type)); p->kind = T_POINTER; p->size = 8; p->elem = declared->elem;
            e->ty = p;
            return e->ty;
        }
        e->ty = declared;
        return e->ty;
    }
    case NK_COMPOUND: {
        Type* t = e->cast_ty;
        VarInfo* v = var_add_local("$compound", t, 0);
        if (v) e->var_slot = v->slot_id + 1;
        check_initializer(t, e->u.compound.init);
        e->ty = t;
        return e->ty;
    }
    case NK_GENERIC: {
        Type* ct = conditional_operand_type(e->u.generic.ctrl, infer(e->u.generic.ctrl));
        int chosen = -1;
        for (int i = 0; i < e->u.generic.n; i++) {
            Type* at = e->u.generic.tys[i];
            if (!at) continue;   // default
            bool compatible;
            if (ct && ct->kind == T_POINTER && at->kind == T_POINTER)
                compatible = compatible_function_types(ct->prototype, at->prototype) &&
                    composite_object_type(ct->elem, at->elem) != NULL;
            else
                compatible = type_compatible(ct, at);
            if (compatible) { chosen = i; break; }
        }
        if (chosen < 0) chosen = e->u.generic.def;
        if (chosen < 0) {
            diag_error(e->line, e->col, "no matching association in _Generic");
            e->ty = ty_int();
            return e->ty;
        }
        e->u.generic.chosen = chosen;
        Expr* selected = e->u.generic.exprs[chosen];
        e->ty = conditional_operand_type(selected, infer(selected));
        return e->ty;
    }
    case NK_CPLX: e->ty = ty_cplx(); return e->ty;
    case NK_ATOMIC_IS_LOCK_FREE: {
        Type* pointer = infer(e->u.lock_free.pointer);
        Type* object = pointer && pointer->kind == T_POINTER ? pointer->elem : NULL;
        if (!object || !object->is_atomic) {
            diag_error(e->line, e->col, "atomic_is_lock_free requires a pointer to an atomic object type");
        } else if (is_scalar_type(object) && !is_complex_type(object) &&
                   object->kind != T_LONGDOUBLE) {
            int size = field_size_public(object);
            e->u.lock_free.result = size == 1 || size == 2 || size == 4 || size == 8;
        }
        return e->ty = ty_bool();
    }
    case NK_ATOMIC_FENCE: {
        Type* order = infer(e->u.fence.order);
        if (!is_integer_type(order))
            diag_error(e->line, e->col, "atomic fence requires an integer memory order");
        return e->ty = ty_void();
    }
    case NK_ATOMICRMW: {
        Type* at = infer(e->u.armw.addr);   // ポインタ式
        Type* value = infer(e->u.armw.val);
        Type* object = at && at->kind == T_POINTER ? at->elem : NULL;
        if (e->u.armw.exchange) {
            if (!object || !object->is_atomic || is_const_object(object) ||
                !is_scalar_type(object) || is_complex_type(object) || field_size_public(object) > 8) {
                diag_error(e->line, e->col, "atomic exchange requires a supported modifiable atomic scalar");
                return e->ty = ty_int();
            }
            check_scalar_conversion(object, e->u.armw.val, value);
            if (e->u.armw.expected) {
                Type* pointer = infer(e->u.armw.expected);
                Type* expected = pointer && pointer->kind == T_POINTER ? pointer->elem : NULL;
                Type plain = *object;
                plain.is_atomic = false;
                plain.qualifiers = 0;
                if (expected && !expected->is_atomic && !is_const_object(expected)) {
                    Type expected_plain = *expected;
                    expected_plain.qualifiers = 0;
                    if (composite_object_type(&plain, &expected_plain))
                        return e->ty = ty_bool();
                }
                diag_error(e->line, e->col, "atomic compare exchange expected argument has incompatible type");
                return e->ty = ty_bool();
            }
        }
        Op op = e->u.armw.fetch_op;
        if (op == OP_BIT_AND || op == OP_BIT_OR || op == OP_BIT_XOR) {
            if (!object || !object->is_atomic || is_const_object(object) ||
                !is_integer_type(object) || object->kind == T_BOOL ||
                (object->kind == T_ENUM && object->elem && object->elem->kind == T_BOOL) ||
                !is_integer_type(value))
                diag_error(e->line, e->col, "atomic bitwise fetch requires an atomic integer and an integer operand");
        }
        e->ty = object ? object : ty_int();
        return e->ty;
    }
    case NK_CREAL: {
        Type* t = infer(e->u.cpart.e);
        e->ty = is_complex_type(t) ? (t->elem ? t->elem : ty_double()) : (t ? t : ty_double());
        return e->ty;
    }
    case NK_CIMAG: {
        Type* t = infer(e->u.cpart.e);
        e->ty = is_complex_type(t) ? (t->elem ? t->elem : ty_double()) : ty_double();
        return e->ty;
    }
    case NK_BUILTIN1:
        infer(e->u.builtin1.arg);
        return e->ty = ty_ulong();
    case NK_ASM:
        for (int i = 0; i < e->u.asm_e.n_ops; i++) {
            if (e->u.asm_e.ops[i]) infer(e->u.asm_e.ops[i]);
        }
        return e->ty = ty_void();
    case NK_VA_START:
        infer(e->u.va.ap);
        if (!g_current_function_variadic)
            diag_error(e->line, e->col, "va_start requires a variadic function definition");
        return e->ty = ty_void();
    case NK_VA_ARG: {
        infer(e->u.va.ap);
        Type* t = e->cast_ty;
        if (t && (t->kind == T_STRUCT || t->kind == T_UNION || t->kind == T_ARRAY)) {
            if (field_size_public(t) > 8)
                diag_warn(e->line, e->col, "va_arg of large aggregate types is not fully supported");
        }
        e->ty = t ? t : ty_int();
        return e->ty;
    }
    case NK_BIN: return infer_binary(e);
    case NK_UNARY: return infer_unary(e);
    case NK_TERNARY: {
        check_condition(e->u.ternary.cond);
        Expr* left = e->u.ternary.then_;
        Expr* right = e->u.ternary.else_;
        Type* tt = conditional_operand_type(left, infer(left));
        Type* et = conditional_operand_type(right, infer(right));
        bool then_pointer = tt && tt->kind == T_POINTER;
        bool else_pointer = et && et->kind == T_POINTER;
        if (then_pointer || else_pointer) {
            if (then_pointer && is_null_pointer_constant(right)) return e->ty = tt;
            if (else_pointer && is_null_pointer_constant(left)) return e->ty = et;
            if (then_pointer && else_pointer && tt->elem && et->elem &&
                compatible_function_types(tt->prototype, et->prototype)) {
                unsigned qualifiers = tt->elem->qualifiers | et->elem->qualifiers;
                Type* target;
                if (tt->elem->kind == T_VOID) target = type_add_qualifiers(tt->elem, qualifiers);
                else if (et->elem->kind == T_VOID) target = type_add_qualifiers(et->elem, qualifiers);
                else target = composite_object_type(type_add_qualifiers(tt->elem, qualifiers),
                                                    type_add_qualifiers(et->elem, qualifiers));
                if (target) {
                    Type* pointer = ast_calloc(1, sizeof(Type));
                    pointer->kind = T_POINTER;
                    pointer->size = 8;
                    pointer->elem = target;
                    pointer->prototype = tt->prototype ? tt->prototype : et->prototype;
                    return e->ty = pointer;
                }
            }
            diag_error(e->line, e->col, "incompatible pointer operands to conditional expression");
            return e->ty = then_pointer ? tt : et;
        }
        if (tt && et && (tt->kind == T_VOID || tt->kind == T_STRUCT || tt->kind == T_UNION)) {
            Type* composite = composite_object_type(tt, et);
            if (composite) return e->ty = composite;
        } else if ((is_integer_type(tt) || is_floating_type(tt) || is_complex_type(tt)) &&
                   (is_integer_type(et) || is_floating_type(et) || is_complex_type(et))) {
            return e->ty = usual_arith(integer_promote(tt), integer_promote(et));
        }
        diag_error(e->line, e->col, "incompatible operands to conditional expression");
        return e->ty = ty_int();
    }
    case NK_CALL: {
        Expr* fn = e->u.call.fn;
        for (int i = 0; i < e->u.call.n_args; i++) infer(e->u.call.args[i]);
        if (fn->kind == NK_IDENT && strcmp(fn->u.ident.name, "__builtin_va_copy") == 0) {
            if (e->u.call.n_args != 2)
                diag_error(e->line, e->col, "va_copy requires two arguments");
            return e->ty = ty_void();
        }
        if (fn->kind == NK_IDENT) {
            FuncInfo* fi = sema_find_func(fn->u.ident.name);
            VarInfo* fv = sema_find_var(fn->u.ident.name);
            if (fv && fv->fn) {
                FuncDef* decl = fv->fn;
                if (e->u.call.n_args < decl->n_params ||
                    (!decl->variadic && e->u.call.n_args > decl->n_params))
                    diag_error(e->line, e->col, "wrong number of arguments to function '%s'", decl->name);
                check_argument_conversions(e, decl->param_types, decl->n_params);
                e->ty = decl->ret_ty;
                return e->ty;
            }
            if (fv) {
                Type* callee = infer(fn);
                return e->ty = check_indirect_call(e, callee);
            }
            if (!fi && strncmp(fn->u.ident.name, "__builtin_", 10) == 0) {
                // コンパイラ組み込み関数: 宣言なしで許可し、戻り型を推定する
                {
                    FuncInfo* nf = func_add(strdup(fn->u.ident.name));
                    if (strcmp(fn->u.ident.name, "__builtin_trap") == 0)
                        nf->ret_ty = ty_void();
                    else if (builtin_returns_double(fn->u.ident.name + 10))
                        nf->ret_ty = ty_double();
                    else if (strcmp(fn->u.ident.name + 10, "bswap64") == 0 ||
                             strcmp(fn->u.ident.name + 10, "popcountll") == 0 ||
                             strcmp(fn->u.ident.name + 10, "popcountl") == 0 ||
                             strcmp(fn->u.ident.name + 10, "ctzll") == 0 ||
                             strcmp(fn->u.ident.name + 10, "ctzl") == 0 ||
                             strcmp(fn->u.ident.name + 10, "clzll") == 0 ||
                             strcmp(fn->u.ident.name + 10, "clzl") == 0)
                        nf->ret_ty = ty_long();
                    else
                        nf->ret_ty = ty_int();
                    nf->variadic = true;
                    fi = nf;
                }
            }
            if (!fi) {
                diag_error(e->line, e->col, "implicit declaration of function '%s' (calling as extern)", fn->u.ident.name);
                {
                    FuncInfo* nf = func_add(strdup(fn->u.ident.name));
                    nf->ret_ty = ty_int();
                    nf->variadic = true;
                    fi = nf;
                }
            }
            if (fi) {
                bool no_proto = fi->declaration && fi->declaration->no_prototype;
                if (!no_proto && (e->u.call.n_args < fi->n_params ||
                    (!fi->variadic && e->u.call.n_args > fi->n_params)))
                    diag_error(e->line, e->col, "too %s arguments to function '%s' (expects %d, got %d)",
                               e->u.call.n_args > fi->n_params ? "many" : "few",
                               fi->name, fi->n_params, e->u.call.n_args);
                if (!no_proto) check_argument_conversions(e, fi->param_types, fi->n_params);
                e->ty = fi->ret_ty;
                return e->ty;
            }
        } else {
            return e->ty = check_indirect_call(e, infer(fn));
        }
        e->ty = ty_int();
        return e->ty;
    }
    case NK_INDEX: {
        Type* base = infer(e->u.index.base);
        Type* index = infer(e->u.index.index);
        bool reversed = is_integer_type(base) && index &&
                        (index->kind == T_POINTER || index->kind == T_ARRAY);
        if (reversed) {
            Expr* operand = e->u.index.base;
            e->u.index.base = e->u.index.index;
            e->u.index.index = operand;
            Type* type = base;
            base = index;
            index = type;
        }
        if (!is_integer_type(index))
            diag_error(e->line, e->col, "array index must be integer");
        if (!base || (base->kind != T_POINTER && base->kind != T_ARRAY)) {
            diag_error(e->line, e->col, "subscripted value is not an array or pointer");
            return e->ty = ty_int();
        }
        if (!points_to_complete_object(base)) {
            diag_error(e->line, e->col, "subscript requires a pointer to a complete object type");
            return e->ty = ty_int();
        }
        return e->ty = base->elem;
    }
    case NK_FIELD: {
        if (e->u.field.base->kind == NK_IDENT && e->u.field.base->var_slot == 0) {
            int sidx = sema_var_index(e->u.field.base->u.ident.name);
            if (sidx >= 0) e->u.field.base->var_slot = sidx + 1;
        }
        Type* bt = infer(e->u.field.base);
        int off; Type* fty; int fsz; int boff = 0, bw = 0, base_off = 0;
        int fi = -1;
        if (bt && bt->kind == T_ARRAY) {
            Type* p = ast_calloc(1, sizeof(Type));
            p->kind = T_POINTER; p->elem = bt->elem; p->size = 8;
            bt = p;
        }
        if (bt && bt->kind == T_POINTER) {
            Type* elem = bt->elem;
            if (elem && (elem->kind == T_STRUCT || elem->kind == T_UNION)) {
                fi = struct_field_index_bit(elem, e->u.field.member, &off, &fty, &fsz, &boff, &bw, &base_off);
            }
        } else if (bt && (bt->kind == T_STRUCT || bt->kind == T_UNION)) {
            fi = struct_field_index_bit(bt, e->u.field.member, &off, &fty, &fsz, &boff, &bw, &base_off);
        }
        if (fi >= 0) {
            Type* aggregate = bt->kind == T_POINTER ? bt->elem : bt;
            e->ty = type_add_qualifiers(fty, aggregate->qualifiers & (QUAL_CONST | QUAL_VOLATILE));
            if (bw > 0) {   // ビットフィールド: 位置と幅を記録し、アドレスは格納単位先頭にする
                e->u.field.bit_off = boff;
                e->u.field.bit_width = bw;
                e->u.field.bit_signed = fty ? fty->is_signed : true;
                e->u.field.bit_base_off = base_off;
                e->u.field.bit_unit_sz = fsz;   // struct_field_index は単位サイズを返す
            }
            return e->ty;
        }
        diag_error(e->line, e->col, "no member named '%s'", e->u.field.member);
        e->ty = ty_int();
        return e->ty;
    }
    case NK_CAST: {
        infer(e->u.sizeof_e.e);
        e->ty = e->cast_ty;
        return e->ty;
    }
    case NK_ALIGNOF: {
        int alignment = object_type_alignment(e->cast_ty);
        if (!alignment) diag_error(e->line, e->col, "'alignof' requires a complete object type");
        e->kind = NK_INT;
        e->u.int_v = alignment;
        e->ty = ty_ulong();
        return e->ty;
    }
    case NK_SIZEOF: {
        Type* type = e->cast_ty;
        Expr* operand = e->u.sizeof_e.e;
        bool function = false;
        if (type && type->kind == T_ARRAY && !operand)
            check_array_bounds(type, e);
        if (!type && operand) {
            if (operand->kind == NK_IDENT &&
                (!g_inferred_name || strcmp(operand->u.ident.name, g_inferred_name) != 0)) {
                VarInfo* variable = sema_find_var(operand->u.ident.name);
                function = variable ? variable->fn != NULL : sema_find_func(operand->u.ident.name) != NULL;
                if (!function) {
                    type = object_type_at(variable, operand->line, operand->col);
                    if (type) e->cast_ty = type;
                }
            }
            if (!type && !function) type = infer(operand);
            if (operand->kind == NK_UNARY && operand->u.un.op == OP_DEREF &&
                type && type->prototype)
                function = true;
        }
        if (function || (type && type->kind == T_FUNCTION)) {
            diag_error(e->line, e->col, "invalid 'sizeof' of function type");
        } else if (operand && operand->kind == NK_FIELD && operand->u.field.bit_width > 0) {
            diag_error(e->line, e->col, "invalid 'sizeof' of bit-field");
        } else if (type && field_size_public(type) <= 0 && !has_evaluated_array_bound(type)) {
            diag_error(e->line, e->col, "invalid 'sizeof' of incomplete type");
        }
        return e->ty = ty_ulong();
    }
    case NK_STMT_EXPR: {
        Stmt* blk = e->u.stmt_expr.block;
        if (blk) check_block(blk);
        if (blk && blk->kind == SK_BLOCK && blk->u.block.n > 0) {
            Stmt* last = blk->u.block.stmts[blk->u.block.n - 1];
            if (last && last->kind == SK_EXPR_STMT && last->u.expr.expr && last->u.expr.expr->ty) {
                e->ty = last->u.expr.expr->ty;
                return e->ty;
            }
        }
        Type* vt = ast_calloc(1, sizeof(Type));
        vt->kind = T_VOID;
        e->ty = vt;
        return e->ty;
    }
    default:
        e->ty = ty_int();
        return e->ty;
    }
}

static bool is_lvalue(Expr* e) {
    if (!e) return false;
    if (e->kind == NK_UNARY) return e->u.un.op == OP_DEREF;
    return e->kind == NK_IDENT || e->kind == NK_INDEX || e->kind == NK_FIELD;
}

// 定数式評価(リテラル + sizeof)
static long long const_eval(Expr* e) {
    if (!e) return 0;
    if (e->kind == NK_INT) return e->u.int_v;
    if (e->kind == NK_CHAR) return e->u.char_v;
    if (e->kind == NK_SIZEOF) {
        if (e->cast_ty) return field_size_public(e->cast_ty);
        if (e->u.sizeof_e.e) {
            Type* t = e->u.sizeof_e.e->ty;
            return t ? field_size_public(t) : 8;
        }
    }
    if (e->kind == NK_UNARY && e->u.un.op == OP_NEG) return -const_eval(e->u.un.e);
    return 0;
}

static void resolve_auto_type(Type* declared, const char* name, Expr* init, int line, int col) {
    g_inferred_name = name;
    Type* source = init ? infer(init) : NULL;
    g_inferred_name = NULL;
    if (init && init->kind == NK_IDENT) {
        VarInfo* variable = sema_find_var(init->u.ident.name);
        FuncInfo* function = sema_find_func(init->u.ident.name);
        FuncDef* signature = NULL;
        if (variable && variable->fn) signature = variable->fn;
        else if (!variable && function) signature = function->declaration;
        if (signature) {
            declared->kind = T_POINTER;
            declared->size = 8;
            declared->elem = signature->ret_ty;
            declared->prototype = signature;
            return;
        }
    }
    if (!source || source->kind == T_AUTO || source->kind == T_VOID ||
        init->kind == NK_INIT_LIST) {
        diag_error(line, col, "cannot infer object type from initializer");
        return;
    }
    bool atomic = declared->is_atomic;
    unsigned qualifiers = declared->qualifiers;
    if (source->kind == T_ARRAY) {
        declared->kind = T_POINTER;
        declared->size = 8;
        declared->elem = source->elem;
    } else {
        *declared = *source;
    }
    declared->is_atomic = atomic;
    declared->qualifiers = qualifiers;
}

static Type* g_current_ret;
static int g_loop_depth;




static bool is_block_extern_object(VarInfo* var) {
    return var && var->is_global && !var->asm_name && !var->fn;
}

static bool in_current_scope(VarInfo* var) {
    return var && g_scope_depth > 0 && var >= &g_vars[g_scope_stack[g_scope_depth - 1]];
}

static void check_block_extern_object(Stmt* stmt) {
    const char* name = stmt->u.decl.name;
    Type* declared = stmt->u.decl.ty;
    VarInfo* local = sema_find_local(name);
    VarInfo* file = find_file_object(name);
    VarInfo* previous = is_block_extern_object(local) ? local : !local ? file : NULL;
    if (local && !is_block_extern_object(local) && in_current_scope(local)) {
        diag_error(stmt->line, stmt->col, "conflicting block declaration of '%s'", name);
    } else if (sema_find_func(name) && !previous) {
        diag_error(stmt->line, stmt->col, "'%s' was declared as a function", name);
    }

    if (stmt->u.decl.init)
        diag_error(stmt->line, stmt->col, "block-scope extern declaration cannot have an initializer");
    if (declared && declared->kind == T_ARRAY && declared->vla_len)
        diag_error(stmt->line, stmt->col, "extern array cannot have a variable length");

    Type* type = declared;
    if (previous) {
        Type* composite = composite_object_type(previous->ty, declared);
        if (!composite)
            diag_error(stmt->line, stmt->col, "conflicting types for '%s'", name);
        else {
            Type* visible = object_type_at(previous, stmt->line, stmt->col);
            if (visible) type = composite_object_type(visible, declared);
            if (!type) type = declared;
        }
    }

    int alignment = stmt->u.decl.alignment;
    GlobalDecl* definition = previous ? previous->global_decl : NULL;
    if (alignment && alignment < field_align_public(type))
        diag_error(stmt->line, stmt->col, "alignment is weaker than the object type requires");
    else if (alignment &&
             ((previous && previous->extern_alignment && alignment != previous->extern_alignment) ||
              (definition && ((definition->alignment && alignment != definition->alignment) ||
               ((!definition->is_extern || definition->init) && !definition->alignment)))))
        diag_error(stmt->line, stmt->col, "conflicting alignment for '%s'", name);

    VarInfo* var = var_add_static(stmt->u.decl.name, type, NULL);
    if (var) {
        var->global_decl = definition;
        var->extern_alignment = alignment ? alignment : previous ? previous->extern_alignment : 0;
        stmt->u.decl.var_slot = var->slot_id + 1;
    }
}

static void check_stmt(Stmt* s);

static int g_switch_depth;
static Stmt* g_active_vla;
static Stmt* g_labels;
static Stmt* g_gotos;
static int g_label_count;

static Stmt* find_label(const char* name) {
    for (Stmt* label = g_labels; label; label = label->u.label.next)
        if (strcmp(name, label->u.label.label) == 0) return label;
    return NULL;
}

static void resolve_gotos(void) {
    for (Stmt* jump = g_gotos; jump; jump = jump->u.label.next) {
        Stmt* target = find_label(jump->u.label.label);
        if (!target) {
            diag_error(jump->line, jump->col, "undefined label '%s'", jump->u.label.label);
            continue;
        }
        jump->u.label.target = target;
        Stmt* active = jump->previous_vla;
        while (active && active != target->previous_vla) active = active->previous_vla;
        if (active != target->previous_vla)
            diag_error(jump->line, jump->col, "goto enters the scope of a variable length array or variably modified declaration");
    }
}

static void check_block(Stmt* s) {
    Stmt* entry = g_active_vla;
    enter_scope();
    for (int i = 0; i < s->u.block.n; i++) check_stmt(s->u.block.stmts[i]);
    g_active_vla = entry;
    leave_scope();
}

static void bind_integer_constant(VarInfo* var, Type* type, Expr* init) {
    long long value;
    if (!var || !is_integer_type(type) || !init || !eval_const_int(init, &value)) return;
    var->has_constant_value = true;
    var->constant_value = (long long)convert_integer_constant(type, value);
    g_all[var->slot_id].has_constant_value = true;
    g_all[var->slot_id].constant_value = var->constant_value;
}

static void check_stmt(Stmt* s) {
    if (!s) return;
    switch (s->kind) {
    case SK_STATIC_ASSERT: {
        Expr* condition = s->u.expr.expr;
        Type* type = infer(condition);
        long long value;
        if (!is_integer_type(type) || !eval_const_int(condition, &value))
            diag_error(s->line, s->col, "static assertion is not an integer constant expression");
        else if (!value)
            diag_error(s->line, s->col, "static assertion failed");
        break;
    }
    case SK_EXPR_STMT: infer(s->u.expr.expr); break;
    case SK_TYPEDEF:
        s->u.decl.variably_modified = check_array_bounds(s->u.decl.ty, s);
        if (s->u.decl.variably_modified) {
            s->previous_vla = g_active_vla;
            g_active_vla = s;
        }
        break;
    case SK_DECL: {
        if (s->u.decl.fn) {
            FuncInfo* file = sema_find_func(s->u.decl.name);
            VarInfo* local = sema_find_local(s->u.decl.name);
            FuncDef* previous = local && local->fn ? local->fn : file ? file->declaration : NULL;
            if (previous && !compatible_function_types(previous, s->u.decl.fn))
                diag_error(s->line, s->col, "conflicting function declaration for '%s'", s->u.decl.name);
            VarInfo* v = var_add_static(s->u.decl.name, s->u.decl.ty, NULL);
            if (v) {
                v->fn = s->u.decl.fn;
                g_all[v->slot_id].fn = v->fn;
            }
            break;
        }
        if (s->u.decl.is_extern) {
            check_block_extern_object(s);
            break;
        }
        VarInfo* previous = sema_find_local(s->u.decl.name);
        if (is_block_extern_object(previous) && in_current_scope(previous))
            diag_error(s->line, s->col, "conflicting block declaration of '%s'", s->u.decl.name);
        bool inferred = s->u.decl.ty && s->u.decl.ty->kind == T_AUTO;
        if (inferred)
            resolve_auto_type(s->u.decl.ty, s->u.decl.name, s->u.decl.init, s->line, s->col);
        if (s->u.decl.alignment && s->u.decl.alignment < field_align_public(s->u.decl.ty))
            diag_error(s->line, s->col, "alignment is weaker than the object type requires");
        // VLA: 実体は実行時にスタック確保し、変数はそのポインタとして扱う
        s->u.decl.variably_modified = check_array_bounds(s->u.decl.ty, s);
        if (s->u.decl.variably_modified) {
            s->previous_vla = g_active_vla;
            g_active_vla = s;
        }
        if (has_evaluated_array_bound(s->u.decl.ty)) {
            if (s->u.decl.is_static)
                diag_error(s->line, s->col, "variable length array cannot have static storage duration");
            Type* pt = ast_calloc(1, sizeof(Type));
            pt->kind = T_POINTER; pt->size = 8; pt->is_signed = true;
            pt->elem = s->u.decl.ty->elem;
            VarInfo* vv = var_add_local(s->u.decl.name, pt, 0);
            if (vv) {
                s->u.decl.var_slot = vv->slot_id + 1;
                vv->vla_object_type = s->u.decl.ty;
                g_all[vv->slot_id].vla_object_type = vv->vla_object_type;
                VarInfo* stack = var_add_local("$vla-stack", ty_ulong(), 0);
                if (stack) s->u.decl.vla_stack_slot = stack->slot_id + 1;
                Expr* init = s->u.decl.init;
                if (init && (init->kind != NK_INIT_LIST || init->u.init.n))
                    diag_error(init->line, init->col, "variable length array requires an empty initializer");
            }
            break;
        }
        VarInfo* v = s->u.decl.is_static
            ? var_add_static(s->u.decl.name, s->u.decl.ty, s->u.decl.asm_name)
            : var_add_local(s->u.decl.name, s->u.decl.ty, s->u.decl.alignment);
        if (!v) break;
        s->u.decl.var_slot = v->slot_id + 1;
        if (!inferred && s->u.decl.init)
            check_initializer(v->ty, s->u.decl.init);
        if (s->u.decl.is_constexpr)
            bind_integer_constant(v, v->ty, s->u.decl.init);
        break;
    }
    case SK_BLOCK:
        if (s->decl_group) {
            for (int i = 0; i < s->u.block.n; i++) check_stmt(s->u.block.stmts[i]);
        } else {
            check_block(s);
        }
        break;
    case SK_IF:
        check_condition(s->u.if_.cond);
        check_stmt(s->u.if_.then);
        if (s->u.if_.else_) check_stmt(s->u.if_.else_);
        break;
    case SK_WHILE:
        check_condition(s->u.while_.cond);
        g_loop_depth++;
        check_stmt(s->u.while_.body);
        g_loop_depth--;
        break;
    case SK_DO:
        g_loop_depth++;
        check_stmt(s->u.do_.body);
        g_loop_depth--;
        check_condition(s->u.do_.cond);
        break;
    case SK_FOR: {
        Stmt* entry = g_active_vla;
        enter_scope();
        if (s->u.for_.init_stmt) check_stmt(s->u.for_.init_stmt);
        if (s->u.for_.cond) check_condition(s->u.for_.cond);
        if (s->u.for_.post) infer(s->u.for_.post);
        g_loop_depth++;
        check_stmt(s->u.for_.body);
        g_loop_depth--;
        g_active_vla = entry;
        leave_scope();
        break;
    }
    case SK_SWITCH: {
        Type* ct = infer(s->u.switch_.cond);
        if (!is_integer_type(ct)) diag_error(s->line, s->col, "switch expression must be integer");
        Type* promoted = integer_promote(ct);
        g_switch_depth++;
        Stmt* entry = g_active_vla;
        enter_scope();
        for (int i = 0; i < s->u.switch_.n_body; i++) {
            Stmt* child = s->u.switch_.body[i];
            if (child->kind == SK_CASE) {
                if (g_active_vla != entry)
                    diag_error(child->line, child->col, "switch enters the scope of a variable length array or variably modified declaration");
                bool is_default = child->u.case_.is_default;
                if (!is_default && is_integer_type(promoted))
                    child->u.case_.value = convert_integer_constant(promoted, child->u.case_.value);
                for (int j = 0; j < i; j++) {
                    Stmt* previous = s->u.switch_.body[j];
                    if (previous->kind != SK_CASE || previous->u.case_.is_default != is_default)
                        continue;
                    if (!is_default && previous->u.case_.value != child->u.case_.value)
                        continue;
                    diag_error(child->line, child->col,
                               is_default ? "duplicate default label" : "duplicate case value");
                    break;
                }
            }
            check_stmt(child);
        }
        g_active_vla = entry;
        leave_scope();
        g_switch_depth--;
        break;
    }
    case SK_CASE:
        for (int i = 0; i < s->u.case_.n_body; i++) check_stmt(s->u.case_.body[i]);
        break;
    case SK_RETURN: {
        Expr* value = s->u.return_.expr;
        bool returns_void = g_current_ret && g_current_ret->kind == T_VOID;
        if (value) {
            Type* source = infer(value);
            if (returns_void)
                diag_error(s->line, s->col, "return with a value in a void function");
            else if (source && source->kind == T_VOID)
                diag_error(s->line, s->col, "cannot return a void expression from a non-void function");
            else
                check_scalar_conversion(g_current_ret, value, source);
        } else if (g_current_ret && !returns_void) {
            diag_error(s->line, s->col, "return with no value in function returning non-void");
        }
        break;
    }
    case SK_BREAK:
        if (!g_loop_depth && !g_switch_depth) diag_error(s->line, s->col, "break statement not in loop or switch");
        break;
    case SK_CONTINUE:
        if (g_loop_depth <= 0) diag_error(s->line, s->col, "continue statement not in loop");
        break;
    case SK_GOTO:
        s->previous_vla = g_active_vla;
        s->u.label.next = g_gotos;
        g_gotos = s;
        break;
    case SK_LABEL:
        if (find_label(s->u.label.label))
            diag_error(s->line, s->col, "duplicate label '%s'", s->u.label.label);
        s->previous_vla = g_active_vla;
        s->u.label.id = ++g_label_count;
        s->u.label.next = g_labels;
        g_labels = s;
        break;
    default: break;
    }
}

static bool check_array_bounds(Type* type, const void* owner) {
    bool variable = false;
    for (; type && !type->prototype && (type->kind == T_POINTER || type->kind == T_ARRAY); type = type->elem) {
        if (type->kind != T_ARRAY || !type->vla_len) continue;
        variable = true;
        Expr* bound = type->vla_len;
        if (bound->vla_bound_slot) continue;
        if (!is_integer_type(infer(bound)))
            diag_error(bound->line, bound->col, "array bound must have integer type");
        VarInfo* slot = var_add_local("$array-bound", ty_ulong(), 0);
        if (slot) {
            bound->vla_bound_slot = slot->slot_id + 1;
            bound->vla_bound_owner = owner;
        }
    }
    return variable;
}

static void check_func(FuncDef* fd) {
    g_active_vla = g_labels = g_gotos = NULL;
    g_label_count = 0;
    g_frame_size = 0;
    g_frame_alignment = 16;
    // スロット番号は翻訳単位内で一意。
    g_scope_depth = 0;
    g_current_ret = fd->ret_ty;
    g_current_function_variadic = fd->variadic;
    g_loop_depth = g_switch_depth = 0;
    enter_scope();

    fd->param_slots = xcalloc(fd->n_params > 0 ? fd->n_params : 1, sizeof(int));
    for (int i = 0; i < fd->n_params; i++) {
        Expr* bound = fd->param_array_bounds[i];
        if (bound && !is_integer_type(infer(bound)))
            diag_error(bound->line, bound->col, "array parameter bound must have integer type");
        check_array_bounds(fd->param_types[i], fd);
        VarInfo* pv = var_add_local(fd->param_names[i], fd->param_types[i], 0);
        fd->param_slots[i] = pv ? pv->slot_id + 1 : 0;
    }
    if (fd->body) check_block(fd->body);
    resolve_gotos();
    fd->frame_size = sema_frame_size();
    fd->frame_alignment = g_frame_alignment;
    leave_scope();
    g_current_ret = NULL;
    g_current_function_variadic = false;
}

FuncInfo* sema_find_func_pub(const char* name) { return sema_find_func(name); }

static void register_forward_decls(Program* p) {
    for (int i = 0; i < p->n_functions; i++) {
        FuncDef* fd = p->functions[i];
        FuncInfo* fi = sema_find_func(fd->name);
        if (!fi) {
            fi = func_add(fd->name);
            fi->ret_ty = fd->ret_ty;
            fi->param_types = fd->param_types;
            fi->declaration = fd;
            fi->n_params = fd->n_params;
            fi->variadic = fd->variadic;
        } else if (!compatible_function_types(fi->declaration, fd)) {
            // プロトタイプなしの宣言が先にある場合は、後から来た宣言で補う
            if (fi->declaration && fi->declaration->no_prototype) {
                fi->declaration = fd;
                fi->n_params = fd->n_params;
                fi->param_types = fd->param_types;
                fi->variadic = fd->variadic;
            } else if (!fd->no_prototype) {
                diag_error(fd->line, fd->col, "conflicting function declaration for '%s'", fd->name);
            }
        }
        if (fd->is_definition && fi->defined)
            diag_error(fd->line, fd->col, "multiple definitions of function '%s'", fd->name);
        if (fd->is_definition) fi->defined = true;
    }
}

static Type* composite_object_type(Type* first, Type* next) {
    if (first == next) return first;
    if (!first || !next || first->kind != next->kind || first->is_atomic != next->is_atomic)
        return NULL;
    // 集成体の型比較では最上位の型修飾子を無視する。
    bool struct_like = first->kind == T_STRUCT || first->kind == T_UNION;
    if (first->qualifiers != next->qualifiers && !struct_like)
        return NULL;
    if (first->kind == T_ARRAY || first->kind == T_POINTER) {
        if (first->kind == T_POINTER &&
            !compatible_function_types(first->prototype, next->prototype)) return NULL;
        Type* element = composite_object_type(first->elem, next->elem);
        if (!element) return NULL;
        if (first->kind == T_ARRAY && first->array_count && next->array_count &&
            first->array_count != next->array_count) return NULL;
        Type* chosen = first;
        if (first->kind == T_ARRAY && !first->array_count && next->array_count)
            chosen = next;
        if (element == chosen->elem) return chosen;
        Type* composite = xmalloc(sizeof(Type));
        *composite = *chosen;
        composite->elem = element;
        return composite;
    }
    if (first->kind == T_BITINT)
        return first->bit_width == next->bit_width && first->is_signed == next->is_signed ? first : NULL;
    if (first->kind == T_COMPLEX)
        return composite_object_type(first->elem, next->elem) ? first : NULL;
    if (first->kind == T_STRUCT || first->kind == T_UNION || first->kind == T_ENUM)
        return (first->struct_id >= 0 && first->struct_id == next->struct_id) ||
            (first->struct_name[0] && strcmp(first->struct_name, next->struct_name) == 0) ? first : NULL;
    return first;
}

static void update_global_type(VarInfo* var, Type* type) {
    var->ty = type;
    var->size = field_size_public(type);
    var->align = field_align_public(type);
    if (var->slot_id < g_n_all) g_all[var->slot_id] = *var;
}

static void merge_global(VarInfo* var, GlobalDecl* next) {
    GlobalDecl* object = var->global_decl;
    Type* type = composite_object_type(object->ty, next->ty);
    if (!type)
        diag_error(next->line, next->col, "conflicting types for '%s'", next->name);
    else {
        object->ty = type;
        update_global_type(var, type);
    }
    if (object->is_static != next->is_static && !next->is_extern)
        diag_error(next->line, next->col, "conflicting linkage for '%s'", next->name);
    if (object->alignment && next->alignment && object->alignment != next->alignment)
        diag_error(next->line, next->col, "conflicting alignment for '%s'", next->name);
    if (next->alignment > object->alignment) object->alignment = next->alignment;
    if (next->init) {
        if (object->init)
            diag_error(next->line, next->col, "multiple definitions of '%s'", next->name);
        else {
            object->init = next->init;
            object->aligned_definition = next->aligned_definition;
        }
    } else if (!object->init && next->aligned_definition) {
        object->aligned_definition = true;
    }
    object->is_extern = object->is_extern && next->is_extern;
}

int sema_program(Program* p) {
    register_forward_decls(p);

    int n_objects = 0;
    for (int i = 0; i < p->n_globals; i++) {
        GlobalDecl declaration = p->globals[i];
        GlobalDecl* gd = &declaration;
        bool inferred = gd->ty->kind == T_AUTO;
        // A static local's backing object shares its declaration's type.
        if (inferred && strncmp(gd->name, "__st_", 5) != 0)
            resolve_auto_type(gd->ty, gd->name, gd->init, gd->line, gd->col);
        gd->aligned_definition = gd->alignment && (gd->init || !gd->is_extern);
        if (gd->ty->kind != T_AUTO && gd->alignment && gd->alignment < field_align_public(gd->ty))
            diag_error(gd->line, gd->col, "alignment is weaker than the object type requires");

        VarInfo* var = sema_find_var(gd->name);
        if (var) {
            merge_global(var, gd);
            if (gd->is_thread_local) { var->is_thread_local = true; sema_sync_all(var); }
        } else {
            p->globals[n_objects] = declaration;
            var = var_add_global(gd->name, gd->ty);
            if (var) {
                var->global_decl = &p->globals[n_objects];
                var->is_thread_local = gd->is_thread_local;
                sema_sync_all(var);
            }
            n_objects++;
        }
        if (var) record_file_object_type(var, gd->line, gd->col);
        // ブロックスコープ static の初期式は関数本体の検査で処理される
        if (!inferred && gd->init && !gd->is_static_local)
            check_initializer(gd->ty, gd->init);
        if (gd->is_constexpr && !gd->is_static_local)
            bind_integer_constant(var, gd->ty, gd->init);
    }
    for (int i = 0; i < p->n_static_assertions; i++)
        check_stmt(p->static_assertions[i]);

    p->n_globals = n_objects;
    for (int i = 0; i < p->n_globals; i++) {
        GlobalDecl* gd = &p->globals[i];
        if (gd->is_extern && !gd->init) continue;
        if (gd->alignment && !gd->aligned_definition)
            diag_error(gd->line, gd->col, "definition of '%s' lacks its declared alignment", gd->name);
        if (gd->ty->kind == T_ARRAY && !gd->ty->array_count && !gd->ty->vla_len && !gd->init) {
            if (gd->is_static) {
                diag_error(gd->line, gd->col, "incomplete tentative definition of '%s' with internal linkage", gd->name);
            } else {
                Type* complete = xmalloc(sizeof(Type));
                *complete = *gd->ty;
                complete->array_count = 1;
                gd->ty = complete;
                update_global_type(sema_find_var(gd->name), complete);
            }
        }
    }

    for (int i = 0; i < p->n_functions; i++) {
        if (p->functions[i]->is_definition) check_func(p->functions[i]);
    }

    return diag_errors();
}
