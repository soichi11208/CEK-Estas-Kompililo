#pragma once
#include "ast.h"
#include <stdbool.h>
#include <inttypes.h>

typedef struct FileObjectType FileObjectType;

typedef struct {
    char* name;
    Type* ty;
    Type* vla_object_type;
    bool has_constant_value;
    long long constant_value;
    FuncDef* fn;
    GlobalDecl* global_decl;
    FileObjectType* file_types;
    int extern_alignment;
    int size;
    int align;
    int offset; // ローカルは %rbp オフセット(負)
    int slot_id; // 翻訳単位内で一意
    int reg_id;  // 0 = スタック, 1..5 = rbx/r12/r13/r14/r15 (-O2 レジスタ割当)
    bool is_global;
    bool is_thread_local;
    char* asm_name; // static ローカルの実シンボル名(NULL なら name を使う)
} VarInfo;

typedef struct {
    char* name;
    Type* ret_ty;
    Type** param_types;
    FuncDef* declaration;
    int n_params;
    bool variadic;
    bool defined;
} FuncInfo;

// 解析実行(エラー数を返す)
int sema_program(Program* p);

VarInfo* sema_find_var(const char* name); // 関数終了後はグローバルのみ
int sema_var_index(const char* name);    // -1 = 未宣言
VarInfo* sema_var_at(int idx);
VarInfo* sema_find_local(const char* name);
FuncInfo* sema_find_func(const char* name);
FuncInfo* sema_find_func_pub(const char* name);
int field_size_public(Type* t);
int sema_frame_size(void); // 直前の関数のフレームサイズ
int sema_add_temp_local(FuncDef* fd, Type* ty); // 1-based var_slot, 0 = 失敗
int sema_global_offset(VarInfo* v);

Op compound_base_op(Op op);
Type* usual_arith(Type* a, Type* b);
Type* integer_promote(Type* t);
bool is_integer_type(Type* t);
