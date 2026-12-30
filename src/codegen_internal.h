#pragma once
#include "codegen.h"
#include "asm.h"
#include "parse.h"
#include "sema.h"
#include "diag.h"
#include <string.h>
#include <stdlib.h>

extern int g_direct_asm;
extern bool g_discard_val;

typedef struct { InitItem* items; int n; int pos; } InitCur;

typedef struct {
    char* text;
    bool noopt;
} AsmLine;

// Shared state (defined in codegen.c / codegen_stmt.c)
extern int g_opt_level;
extern int g_win64;
extern int g_win64_save_off;
extern AsmLine* g_asm_lines;
extern int g_n_asm_lines;
extern Arena g_peep_arena;
extern int g_label_count;
extern int g_str_count;
extern int g_sp_depth;
extern Type* g_return_ty;
extern int g_incoming_frame_slot;
extern int g_sret_save_off;
extern int g_va_save_off;
extern int g_va_named_gp;
extern int g_va_named_flt;
extern int g_va_named_stack;
extern bool g_keep_st0;
extern bool g_keep_f32;
extern Program g_program;
extern const char* k_reg64[10];
extern const char* k_reg32[10];
extern const char* k_argreg6[6];
extern const char* k_argreg32[6];
extern const char* k_win_argreg4[4];
extern const char* k_xmm[18];
extern int g_func_no;

// Core helpers (codegen.c)
void emit(const char* fmt, ...);
static inline void emit_local_label(int id) { if (g_direct_asm) asm_stream_local_label(id); else emit(".L%d:", id); }
static inline void emit_jmp_local(int id) { if (g_direct_asm) asm_stream_jmp_local(0xe9, 0, id); else emit("\tjmp\t.L%d", id); }
int new_label(void);
void sp_push_rax(void);
void sp_push_reg(const char* r);
void sp_pop_reg(const char* r);
int struct_id_of(Type* t);
bool is_int_ty(Type* t);
bool is_flt_ty(Type* t);
bool passes_in_xmm(Type* t);
bool is_x87_ty(Type* t);
bool is_cplx_ty(Type* t);
bool cplx_float_elem(Type* t);
bool cplx_ld_elem(Type* t);
int ty_size(Type* t);
bool struct_ret_in_regs(Type* t);
bool ty_is_signed(Type* t);
VarInfo* var_of(const char* name, int slot);
const char* sym_of(VarInfo* v, const char* name);
void gen_addr_slot(const char* name, int slot);
void gen_addr(Expr* e);
int find_field_offset_rec(TypeDef* td, const char* name, int base_off);
void gen_expr_int(Expr* e);
bool has_evaluated_array_bound(Type* type);
void gen_array_size(Type* type, const char* reg);
void gen_array_bounds(Type* type, const void* owner);
void load_val_from_rax(Type* t);
void store_val_to_rax_addr(Type* t, const char* valreg);
void convert_integer_rax(Type* type);
VarInfo* simple_local_var(Expr* e);
void emit_store_local_rax(Type* t, int off);
void gen_call(Expr* e);
void emit_bit_store_rdx(int S, int O, int W);
void gen_real_operand(Expr* operand, bool single_precision);
void gen_truth(Expr* e);
void gen_branch_if(Expr* e, int target, bool jump_if_true);
void gen_integer_conversion(Expr* operand, Type* target);
void gen_atomic_exchange(Expr* e);

// Const/global/rodata/regalloc/peephole (codegen_const.c)
int str_get_id(Expr* literal);
int wstr_get_id(Expr* literal);
int fp_const_f64_id(double v);
int fp_const_f32_id(float v);
void emit_globals(Program* p);
int alloc_func_regs(FuncDef* fd, VarInfo* out_vars[17], bool* out_frameless, bool* out_is_leaf);
void peephole_optimize(void);
void codegen_rodata_reset(void);
void codegen_rodata_finish(void);

// Float / long double / complex / i128 (codegen_ext.c)
void gen_real_arithmetic(Op op, bool single);
VarInfo* fp_local_var(Expr* e, TypeKind kind);
void gen_expr_flt(Expr* e);
void gen_expr_f32(Expr* e);
void ld_to_rax_int(Type* t);
void gen_expr_ld(Expr* e);
void cld_copy(const char* dst, int doff, const char* src, int soff);
void gen_cld_eq(Expr* e);
void gen_expr_cld(Expr* e);
void store_cplx_pair(Type* t, const char* base, int off);
void load_cplx_pair(Type* t, const char* base, int off);
void gen_expr_cplx(Expr* e);
bool is_i128_ty(Type* t);
void i128_norm(Type* t);
void gen_expr_i128(Expr* e);

// Loop optimizations (codegen_loop.c)
extern Stmt* g_cur_func_body;
extern int g_cur_caller_reg_mask;
extern int g_cur_xmm_reg_mask;
extern int g_cur_rsp_mod16;
bool has_label_in_stmt(Stmt* s);
bool expr_has_stmt_or_asm(Expr* e);
Stmt* unwrap_single_stmt(Stmt* s);
int try_emit_unrolled_byte_for(Stmt* s);
int try_emit_avx2_int32_for(Stmt* s);
int try_emit_avx2_fp_mac_for(Stmt* s);
int try_emit_avx2_fp_dot_for(Stmt* s);
bool try_emit_memset_for(Stmt* s, int l_end);
bool try_emit_avx2_byte_count_for(Stmt* s, int l_end);
bool try_emit_dot_int32_for(Stmt* s, int l_end);

// Statements / local init / functions (codegen_stmt.c)
void gen_expr(Expr* e);
void gen_zero_slot(int off, int size);
int td_field_index(TypeDef* td, const char* name);
int anon_member_containing(TypeDef* td, const char* name);
void gen_local_init(Type* t, int off, Expr* init);
void gen_stmt(Stmt* s);
void gen_function(FuncDef* fd);
