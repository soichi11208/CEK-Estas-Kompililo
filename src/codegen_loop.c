#include "codegen_internal.h"

Stmt* g_cur_func_body;
int g_cur_caller_reg_mask;
int g_cur_xmm_reg_mask;
int g_cur_rsp_mod16;


static const char* stmt_reg32(int id) {
    return (id >= 1 && id <= 9) ? k_reg32[id] : NULL;
}

static void stmt_load_int32_to(VarInfo* v, const char* dst64) {
    if (v->reg_id > 0) emit("\tmovslq\t%%%s, %%%s", stmt_reg32(v->reg_id), dst64);
    else emit("\tmovslq\t%d(%%rbp), %%%s", v->offset, dst64);
}

static void stmt_load_int32_zext_to(VarInfo* v, const char* dst32) {
    if (v->reg_id > 0) emit("\tmovl\t%%%s, %%%s", stmt_reg32(v->reg_id), dst32);
    else emit("\tmovl\t%d(%%rbp), %%%s", v->offset, dst32);
}

static void stmt_store_int32_from(VarInfo* v, const char* src32) {
    if (v->reg_id > 0) emit("\tmovl\t%%%s, %%%s", src32, stmt_reg32(v->reg_id));
    else emit("\tmovl\t%%%s, %d(%%rbp)", src32, v->offset);
}

static void stmt_load_ptr_to(VarInfo* v, const char* dst64) {
    if (v->reg_id > 0) emit("\tmovq\t%%%s, %%%s", k_reg64[v->reg_id], dst64);
    else emit("\tmovq\t%d(%%rbp), %%%s", v->offset, dst64);
}

static bool is_plain_int32_ty(Type* t) {
    return t && is_int_ty(t) && t->kind != T_BOOL && t->kind != T_BITINT &&
           !is_i128_ty(t) && ty_size(t) == 4 && ty_is_signed(t) &&
           !t->is_atomic && !(t->qualifiers & QUAL_VOLATILE);
}

static bool is_int32_any_sign_ty(Type* t) {
    return t && is_int_ty(t) && t->kind != T_BOOL && t->kind != T_BITINT &&
           !is_i128_ty(t) && ty_size(t) == 4 &&
           !t->is_atomic && !(t->qualifiers & QUAL_VOLATILE);
}

static VarInfo* strict_fp_local_var(Expr* e) {
    if (!e || e->var_slot <= 0 || !e->ty) return NULL;
    if (e->ty->kind != T_FLOAT && e->ty->kind != T_DOUBLE) return NULL;
    VarInfo* v = fp_local_var(e, e->ty->kind);
    if (!v || v->vla_object_type || !v->ty || v->ty->is_atomic ||
        (v->ty->qualifiers & QUAL_VOLATILE) ||
        (v->ty->kind != T_FLOAT && v->ty->kind != T_DOUBLE))
        return NULL;
    return v;
}

static VarInfo* strict_local_var(Expr* e) {
    if (!e || e->var_slot <= 0) return NULL;
    VarInfo* v = simple_local_var(e);
    if (!v || (v->ty->qualifiers & QUAL_VOLATILE)) return NULL;
    return v;
}

static bool is_ptr_to_plain_int32(Type* t) {
    return t && t->kind == T_POINTER && !t->is_atomic && !(t->qualifiers & QUAL_VOLATILE) &&
           t->elem && is_plain_int32_ty(t->elem) && !has_evaluated_array_bound(t->elem);
}

static bool is_plain_fp_ty(Type* t) {
    return t && (t->kind == T_FLOAT || t->kind == T_DOUBLE) &&
           !t->is_atomic && !(t->qualifiers & QUAL_VOLATILE);
}

static bool is_ptr_to_plain_fp(Type* t, TypeKind* out_kind) {
    if (!t || t->kind != T_POINTER || t->is_atomic || (t->qualifiers & QUAL_VOLATILE))
        return false;
    if (!t->elem || !is_plain_fp_ty(t->elem) || has_evaluated_array_bound(t->elem))
        return false;
    if (out_kind) *out_kind = t->elem->kind;
    return true;
}

static bool is_ptr_to_byte(Type* t) {
    if (!t || t->kind != T_POINTER || t->is_atomic || (t->qualifiers & QUAL_VOLATILE)) return false;
    Type* el = t->elem;
    if (!el || el->is_atomic || (el->qualifiers & QUAL_VOLATILE) || has_evaluated_array_bound(el)) return false;
    return el->kind == T_CHAR || el->kind == T_SCHAR || el->kind == T_UCHAR;
}

static bool is_ptr_to_byte_or_bool(Type* t) {
    if (!t || t->kind != T_POINTER || t->is_atomic || (t->qualifiers & QUAL_VOLATILE)) return false;
    Type* el = t->elem;
    if (!el || el->is_atomic || (el->qualifiers & QUAL_VOLATILE) || has_evaluated_array_bound(el)) return false;
    return el->kind == T_CHAR || el->kind == T_SCHAR || el->kind == T_UCHAR || el->kind == T_BOOL;
}

bool has_label_in_stmt(Stmt* s) {
    if (!s) return false;
    switch (s->kind) {
    case SK_LABEL:
    case SK_CASE:
        return true;
    case SK_BLOCK:
        for (int i = 0; i < s->u.block.n; i++)
            if (has_label_in_stmt(s->u.block.stmts[i])) return true;
        return false;
    case SK_IF:
        return has_label_in_stmt(s->u.if_.then) || has_label_in_stmt(s->u.if_.else_);
    case SK_WHILE:
        return has_label_in_stmt(s->u.while_.body);
    case SK_DO:
        return has_label_in_stmt(s->u.do_.body);
    case SK_FOR:
        return has_label_in_stmt(s->u.for_.init_stmt) || has_label_in_stmt(s->u.for_.body);
    case SK_SWITCH:
        for (int i = 0; i < s->u.switch_.n_body; i++) {
            Stmt* c = s->u.switch_.body[i];
            if (c->kind == SK_CASE) {
                for (int j = 0; j < c->u.case_.n_body; j++)
                    if (has_label_in_stmt(c->u.case_.body[j])) return true;
            } else if (has_label_in_stmt(c)) {
                return true;
            }
        }
        return false;
    default:
        return false;
    }
}

bool expr_has_stmt_or_asm(Expr* e) {
    if (!e) return false;
    switch (e->kind) {
    case NK_STMT_EXPR:
    case NK_ASM:
        return true;
    case NK_BIN:
        return expr_has_stmt_or_asm(e->u.bin.l) || expr_has_stmt_or_asm(e->u.bin.r);
    case NK_UNARY:
        return expr_has_stmt_or_asm(e->u.un.e);
    case NK_TERNARY:
        return expr_has_stmt_or_asm(e->u.ternary.cond) ||
               expr_has_stmt_or_asm(e->u.ternary.then_) ||
               expr_has_stmt_or_asm(e->u.ternary.else_);
    case NK_CALL:
        if (expr_has_stmt_or_asm(e->u.call.fn)) return true;
        for (int i = 0; i < e->u.call.n_args; i++)
            if (expr_has_stmt_or_asm(e->u.call.args[i])) return true;
        return false;
    case NK_INDEX:
        return expr_has_stmt_or_asm(e->u.index.base) || expr_has_stmt_or_asm(e->u.index.index);
    case NK_FIELD:
        return expr_has_stmt_or_asm(e->u.field.base);
    case NK_CAST:
        return expr_has_stmt_or_asm(e->u.sizeof_e.e);
    case NK_COMPOUND:
        return expr_has_stmt_or_asm(e->u.compound.init);
    case NK_INIT_LIST:
        for (int i = 0; i < e->u.init.n; i++)
            if (expr_has_stmt_or_asm(e->u.init.items[i].value)) return true;
        return false;
    case NK_GENERIC:
        if (expr_has_stmt_or_asm(e->u.generic.ctrl)) return true;
        for (int i = 0; i < e->u.generic.n; i++)
            if (expr_has_stmt_or_asm(e->u.generic.exprs[i])) return true;
        return false;
    case NK_BUILTIN1:
        return expr_has_stmt_or_asm(e->u.builtin1.arg);
    case NK_VA_START:
    case NK_VA_ARG:
        return expr_has_stmt_or_asm(e->u.va.ap);
    case NK_CREAL:
    case NK_CIMAG:
        return expr_has_stmt_or_asm(e->u.cpart.e);
    case NK_ATOMICRMW:
        return expr_has_stmt_or_asm(e->u.armw.addr) ||
               expr_has_stmt_or_asm(e->u.armw.val) ||
               expr_has_stmt_or_asm(e->u.armw.expected);
    default:
        return false;
    }
}

static bool stmt_takes_addr_of(Stmt* s, VarInfo* target);

static bool expr_takes_addr_of(Expr* e, VarInfo* target) {
    if (!e) return false;
    switch (e->kind) {
    case NK_UNARY:
        if (e->u.un.op == OP_ADDR && e->u.un.e && e->u.un.e->kind == NK_IDENT &&
            var_of(e->u.un.e->u.ident.name, e->u.un.e->var_slot) == target) return true;
        return expr_takes_addr_of(e->u.un.e, target);
    case NK_BIN:
        return expr_takes_addr_of(e->u.bin.l, target) || expr_takes_addr_of(e->u.bin.r, target);
    case NK_TERNARY:
        return expr_takes_addr_of(e->u.ternary.cond, target) ||
               expr_takes_addr_of(e->u.ternary.then_, target) ||
               expr_takes_addr_of(e->u.ternary.else_, target);
    case NK_CALL:
        if (expr_takes_addr_of(e->u.call.fn, target)) return true;
        for (int i = 0; i < e->u.call.n_args; i++)
            if (expr_takes_addr_of(e->u.call.args[i], target)) return true;
        return false;
    case NK_INDEX:
        return expr_takes_addr_of(e->u.index.base, target) || expr_takes_addr_of(e->u.index.index, target);
    case NK_FIELD:
        return expr_takes_addr_of(e->u.field.base, target);
    case NK_CAST:
        return expr_takes_addr_of(e->u.sizeof_e.e, target);
    case NK_COMPOUND:
        return expr_takes_addr_of(e->u.compound.init, target);
    case NK_INIT_LIST:
        for (int i = 0; i < e->u.init.n; i++)
            if (expr_takes_addr_of(e->u.init.items[i].value, target)) return true;
        return false;
    case NK_GENERIC:
        if (expr_takes_addr_of(e->u.generic.ctrl, target)) return true;
        for (int i = 0; i < e->u.generic.n; i++)
            if (expr_takes_addr_of(e->u.generic.exprs[i], target)) return true;
        return false;
    case NK_BUILTIN1:
        return expr_takes_addr_of(e->u.builtin1.arg, target);
    case NK_VA_START:
    case NK_VA_ARG:
        return expr_takes_addr_of(e->u.va.ap, target);
    case NK_CREAL:
    case NK_CIMAG:
        return expr_takes_addr_of(e->u.cpart.e, target);
    case NK_ATOMICRMW:
        return expr_takes_addr_of(e->u.armw.addr, target) ||
               expr_takes_addr_of(e->u.armw.val, target) ||
               expr_takes_addr_of(e->u.armw.expected, target);
    case NK_ASM:
        for (int i = 0; i < e->u.asm_e.n_ops; i++)
            if (expr_takes_addr_of(e->u.asm_e.ops[i], target)) return true;
        return false;
    case NK_STMT_EXPR:
        return stmt_takes_addr_of(e->u.stmt_expr.block, target);
    default:
        return false;
    }
}

static bool stmt_takes_addr_of(Stmt* s, VarInfo* target) {
    if (!s) return false;
    switch (s->kind) {
    case SK_EXPR_STMT:
        return expr_takes_addr_of(s->u.expr.expr, target);
    case SK_DECL:
        return expr_takes_addr_of(s->u.decl.init, target);
    case SK_BLOCK:
        for (int i = 0; i < s->u.block.n; i++)
            if (stmt_takes_addr_of(s->u.block.stmts[i], target)) return true;
        return false;
    case SK_IF:
        return expr_takes_addr_of(s->u.if_.cond, target) ||
               stmt_takes_addr_of(s->u.if_.then, target) ||
               stmt_takes_addr_of(s->u.if_.else_, target);
    case SK_WHILE:
        return expr_takes_addr_of(s->u.while_.cond, target) ||
               stmt_takes_addr_of(s->u.while_.body, target);
    case SK_DO:
        return stmt_takes_addr_of(s->u.do_.body, target) ||
               expr_takes_addr_of(s->u.do_.cond, target);
    case SK_FOR:
        return stmt_takes_addr_of(s->u.for_.init_stmt, target) ||
               expr_takes_addr_of(s->u.for_.cond, target) ||
               expr_takes_addr_of(s->u.for_.post, target) ||
               stmt_takes_addr_of(s->u.for_.body, target);
    case SK_SWITCH:
        if (expr_takes_addr_of(s->u.switch_.cond, target)) return true;
        for (int i = 0; i < s->u.switch_.n_body; i++)
            if (stmt_takes_addr_of(s->u.switch_.body[i], target)) return true;
        return false;
    case SK_CASE:
        for (int i = 0; i < s->u.case_.n_body; i++)
            if (stmt_takes_addr_of(s->u.case_.body[i], target)) return true;
        return false;
    case SK_RETURN:
        return expr_takes_addr_of(s->u.return_.expr, target);
    default:
        return false;
    }
}

static bool var_unaliased(VarInfo* v) {
    if (!v) return false;
    if (v->reg_id > 0) return true;
    return g_cur_func_body && !stmt_takes_addr_of(g_cur_func_body, v);
}

typedef struct {
    bool has_base;
    bool base_is_mul;
    VarInfo* v1;
    VarInfo* v2;
    long long imm2;
    bool has_imm2;
} VecIdx;

static bool match_vec_base(Expr* base, VarInfo* j, VecIdx* out) {
    VarInfo* v = simple_local_var(base);
    if (v) {
        if (v == j || !is_plain_int32_ty(v->ty) || !var_unaliased(v)) return false;
        out->has_base = true;
        out->base_is_mul = false;
        out->v1 = v;
        out->v2 = NULL;
        out->has_imm2 = false;
        out->imm2 = 0;
        return true;
    }
    if (!base || base->kind != NK_BIN || base->u.bin.op != OP_MUL) return false;
    if (!is_plain_int32_ty(base->ty) || !is_plain_int32_ty(base->u.bin.arithmetic_ty)) return false;
    VarInfo* v1 = simple_local_var(base->u.bin.l);
    VarInfo* v2 = simple_local_var(base->u.bin.r);
    if (v1 && v2) {
        if (v1 == j || v2 == j || !is_plain_int32_ty(v1->ty) || !is_plain_int32_ty(v2->ty)) return false;
        if (!var_unaliased(v1) || !var_unaliased(v2)) return false;
        out->has_base = true;
        out->base_is_mul = true;
        out->v1 = v1;
        out->v2 = v2;
        out->has_imm2 = false;
        out->imm2 = 0;
        return true;
    }
    long long imm;
    if (v1 && !v2 && eval_const_int(base->u.bin.r, &imm) &&
        imm >= -2147483648LL && imm <= 2147483647LL) {
        if (v1 == j || !is_plain_int32_ty(v1->ty) || !var_unaliased(v1)) return false;
        out->has_base = true;
        out->base_is_mul = true;
        out->v1 = v1;
        out->v2 = NULL;
        out->has_imm2 = true;
        out->imm2 = imm;
        return true;
    }
    if (v2 && !v1 && eval_const_int(base->u.bin.l, &imm) &&
        imm >= -2147483648LL && imm <= 2147483647LL) {
        if (v2 == j || !is_plain_int32_ty(v2->ty) || !var_unaliased(v2)) return false;
        out->has_base = true;
        out->base_is_mul = true;
        out->v1 = v2;
        out->v2 = NULL;
        out->has_imm2 = true;
        out->imm2 = imm;
        return true;
    }
    return false;
}

static bool match_vec_idx(Expr* idx, VarInfo* j, VecIdx* out) {
    if (simple_local_var(idx) == j) {
        out->has_base = false;
        out->base_is_mul = false;
        out->v1 = out->v2 = NULL;
        out->has_imm2 = false;
        out->imm2 = 0;
        return true;
    }
    if (!idx || idx->kind != NK_BIN || idx->u.bin.op != OP_ADD) return false;
    if (!is_plain_int32_ty(idx->ty) || !is_plain_int32_ty(idx->u.bin.arithmetic_ty)) return false;
    if (simple_local_var(idx->u.bin.l) == j) return match_vec_base(idx->u.bin.r, j, out);
    if (simple_local_var(idx->u.bin.r) == j) return match_vec_base(idx->u.bin.l, j, out);
    return false;
}

static void emit_vec_idx_into_rcx(const VecIdx* idx) {
    if (!idx->has_base) {
        emit("\tmovq\t%%rax, %%rcx");
        return;
    }
    stmt_load_int32_to(idx->v1, "rcx");
    if (idx->base_is_mul) {
        if (idx->has_imm2) emit("\timull\t$%lld, %%ecx, %%ecx", idx->imm2);
        else if (idx->v2->reg_id > 0) emit("\timull\t%%%s, %%ecx", stmt_reg32(idx->v2->reg_id));
        else emit("\timull\t%d(%%rbp), %%ecx", idx->v2->offset);
    }
    emit("\taddl\t%%eax, %%ecx");
    emit("\tmovslq\t%%ecx, %%rcx");
}

Stmt* unwrap_single_stmt(Stmt* s) {
    if (s && s->kind == SK_BLOCK && s->u.block.n == 1) return s->u.block.stmts[0];
    return s;
}

// 4x unrolled byte-store strided loop preheader (sieve inner loop); returns scalar tail label or -1
int try_emit_unrolled_byte_for(Stmt* s) {
    Expr* cond = s->u.for_.cond;
    Expr* post = s->u.for_.post;
    if (!cond || cond->kind != NK_BIN || (cond->u.bin.op != OP_LE && cond->u.bin.op != OP_LT)) return -1;
    if (!is_plain_int32_ty(cond->u.bin.arithmetic_ty)) return -1;
    VarInfo* j = simple_local_var(cond->u.bin.l);
    if (!j || j->reg_id <= 0 || !is_plain_int32_ty(j->ty)) return -1;

    VarInfo* limit_var = simple_local_var(cond->u.bin.r);
    long long limit_imm = 0;
    if (limit_var) {
        if (limit_var == j || limit_var->reg_id <= 0 || !is_plain_int32_ty(limit_var->ty)) return -1;
    } else {
        if (!eval_const_int(cond->u.bin.r, &limit_imm)) return -1;
        if (limit_imm < -2147483648LL || limit_imm > 2147483647LL) return -1;
        if (cond->u.bin.op == OP_LT && limit_imm == -2147483648LL) return -1;
    }

    if (!post || post->kind != NK_BIN || post->u.bin.op != OP_ADD_ASSIGN) return -1;
    if (simple_local_var(post->u.bin.l) != j) return -1;
    VarInfo* step_var = simple_local_var(post->u.bin.r);
    long long step_imm = 0;
    if (step_var) {
        if (step_var == j || step_var->reg_id <= 0 || !is_plain_int32_ty(step_var->ty)) return -1;
    } else {
        if (!eval_const_int(post->u.bin.r, &step_imm)) return -1;
        if (step_imm <= 0 || step_imm > 2147483647LL) return -1;
    }

    Stmt* bs = unwrap_single_stmt(s->u.for_.body);
    if (!bs || bs->kind != SK_EXPR_STMT || !bs->u.expr.expr) return -1;
    Expr* be = bs->u.expr.expr;
    if (be->kind != NK_BIN || be->u.bin.op != OP_ASSIGN) return -1;
    if (!be->u.bin.l || be->u.bin.l->kind != NK_INDEX) return -1;
    VarInfo* p = simple_local_var(be->u.bin.l->u.index.base);
    if (!p || p->reg_id <= 0 || p == j || p == limit_var || p == step_var || !is_ptr_to_byte(p->ty))
        return -1;
    if (simple_local_var(be->u.bin.l->u.index.index) != j) return -1;
    long long store_c = 0;
    if (!eval_const_int(be->u.bin.r, &store_c)) return -1;
    int byte_val = (int)(store_c & 0xff);

    int l_scalar = new_label();
    int l_unroll = new_label();
    emit("\tmovslq\t%%%s, %%rax", stmt_reg32(j->reg_id));
    if (step_var) {
        emit("\tmovslq\t%%%s, %%rsi", stmt_reg32(step_var->reg_id));
        emit("\ttestq\t%%rsi, %%rsi");
        emit("\tjle\t.L%d", l_scalar);
    } else {
        emit("\tmovq\t$%lld, %%rsi", step_imm);
    }
    if (limit_var) {
        emit("\tmovslq\t%%%s, %%rcx", stmt_reg32(limit_var->reg_id));
        if (cond->u.bin.op == OP_LT) emit("\tdecq\t%%rcx");
    } else {
        long long lim64 = limit_imm - (cond->u.bin.op == OP_LT ? 1 : 0);
        emit("\tmovq\t$%lld, %%rcx", lim64);
    }
    // Guard signed 32-bit wraparound on the final j += step after 4x iterations
    emit("\tleaq\t(%%rcx,%%rsi), %%rdx");
    emit("\tcmpq\t$2147483647, %%rdx");
    emit("\tjg\t.L%d", l_scalar);
    emit("\tleaq\t(%%rsi,%%rsi,2), %%rdx");
    emit("\tsubq\t%%rdx, %%rcx");
    emit("\tcmpq\t%%rcx, %%rax");
    emit("\tjg\t.L%d", l_scalar);

    emit("\tmovq\t%%%s, %%rdi", k_reg64[p->reg_id]);
    emit("\taddq\t%%rax, %%rdi");
    emit("\taddq\t%%%s, %%rcx", k_reg64[p->reg_id]);
    emit("\t.p2align\t4");
    emit_local_label(l_unroll);
    emit("\tmovb\t$%d, (%%rdi)", byte_val);
    emit("\tmovb\t$%d, (%%rdi,%%rsi)", byte_val);
    emit("\tleaq\t(%%rdi,%%rsi,2), %%rdx");
    emit("\tmovb\t$%d, (%%rdx)", byte_val);
    emit("\tmovb\t$%d, (%%rdx,%%rsi)", byte_val);
    emit("\tleaq\t(%%rdx,%%rsi,2), %%rdi");
    emit("\tcmpq\t%%rcx, %%rdi");
    emit("\tjle\t.L%d", l_unroll);
    emit("\tsubq\t%%%s, %%rdi", k_reg64[p->reg_id]);
    emit("\tmovl\t%%edi, %%%s", stmt_reg32(j->reg_id));
    return l_scalar;
}

// AVX2 auto-vectorization preheader for c[idx_c] += s * b[idx_b]; returns scalar tail label or -1
int try_emit_avx2_int32_for(Stmt* s) {
    Expr* cond = s->u.for_.cond;
    Expr* post = s->u.for_.post;
    if (!cond || cond->kind != NK_BIN || cond->u.bin.op != OP_LT) return -1;
    if (!is_plain_int32_ty(cond->u.bin.arithmetic_ty)) return -1;
    VarInfo* j = simple_local_var(cond->u.bin.l);
    if (!j || j->reg_id <= 0 || !is_plain_int32_ty(j->ty)) return -1;

    VarInfo* n_var = simple_local_var(cond->u.bin.r);
    long long n_imm = 0;
    if (n_var) {
        if (n_var == j || !is_plain_int32_ty(n_var->ty) || !var_unaliased(n_var)) return -1;
    } else {
        if (!eval_const_int(cond->u.bin.r, &n_imm)) return -1;
        if (n_imm < -2147483648LL || n_imm > 2147483647LL) return -1;
    }

    if (!post) return -1;
    if (post->kind == NK_UNARY && (post->u.un.op == OP_POSTINC || post->u.un.op == OP_INC)) {
        if (simple_local_var(post->u.un.e) != j) return -1;
    } else if (post->kind == NK_BIN && post->u.bin.op == OP_ADD_ASSIGN) {
        long long inc_v = 0;
        if (simple_local_var(post->u.bin.l) != j || !eval_const_int(post->u.bin.r, &inc_v) || inc_v != 1)
            return -1;
    } else {
        return -1;
    }

    Stmt* bs = unwrap_single_stmt(s->u.for_.body);
    if (!bs || bs->kind != SK_EXPR_STMT || !bs->u.expr.expr) return -1;
    Expr* be = bs->u.expr.expr;
    if (be->kind != NK_BIN || be->u.bin.op != OP_ADD_ASSIGN) return -1;
    if (!be->u.bin.l || be->u.bin.l->kind != NK_INDEX) return -1;
    VarInfo* c_var = simple_local_var(be->u.bin.l->u.index.base);
    if (!c_var || c_var == j || c_var == n_var || !is_ptr_to_plain_int32(c_var->ty) || !var_unaliased(c_var))
        return -1;
    VecIdx idx_c;
    if (!match_vec_idx(be->u.bin.l->u.index.index, j, &idx_c)) return -1;

    Expr* rhs = be->u.bin.r;
    if (!rhs || rhs->kind != NK_BIN || rhs->u.bin.op != OP_MUL ||
        !is_plain_int32_ty(rhs->ty) || !is_plain_int32_ty(rhs->u.bin.arithmetic_ty))
        return -1;
    VarInfo* s_var = simple_local_var(rhs->u.bin.l);
    Expr* b_expr = rhs->u.bin.r;
    if (!s_var) {
        s_var = simple_local_var(rhs->u.bin.r);
        b_expr = rhs->u.bin.l;
    }
    if (!s_var || s_var == j || s_var == c_var || !is_plain_int32_ty(s_var->ty) || !var_unaliased(s_var))
        return -1;
    if (!b_expr || b_expr->kind != NK_INDEX) return -1;
    VarInfo* b_var = simple_local_var(b_expr->u.index.base);
    if (!b_var || b_var == j || b_var == n_var || !is_ptr_to_plain_int32(b_var->ty) || !var_unaliased(b_var))
        return -1;
    VecIdx idx_b;
    if (!match_vec_idx(b_expr->u.index.index, j, &idx_b)) return -1;

    int l_scalar = new_label();
    int l_vec_ok = new_label();
    int l_vec = new_label();

    if (n_var) stmt_load_int32_to(n_var, "rdx");
    else emit("\tmovq\t$%lld, %%rdx", n_imm);
    emit("\tmovslq\t%%%s, %%rax", stmt_reg32(j->reg_id));
    emit("\tsubq\t%%rax, %%rdx");
    emit("\tcmpq\t$16, %%rdx");
    emit("\tjl\t.L%d", l_scalar);

    emit_vec_idx_into_rcx(&idx_c);
    stmt_load_ptr_to(c_var, "rdi");
    emit("\tleaq\t(%%rdi,%%rcx,4), %%rdi");
    emit_vec_idx_into_rcx(&idx_b);
    stmt_load_ptr_to(b_var, "rsi");
    emit("\tleaq\t(%%rsi,%%rcx,4), %%rsi");

    emit("\tleaq\t(%%rdi,%%rdx,4), %%rax");
    emit("\tleaq\t(%%rsi,%%rdx,4), %%rcx");
    emit("\tcmpq\t%%rcx, %%rdi");
    emit("\tjae\t.L%d", l_vec_ok);
    emit("\tcmpq\t%%rax, %%rsi");
    emit("\tjb\t.L%d", l_scalar);
    emit_local_label(l_vec_ok);

    if (s_var->reg_id > 0) emit("\tmovd\t%%%s, %%xmm0", stmt_reg32(s_var->reg_id));
    else emit("\tmovd\t%d(%%rbp), %%xmm0", s_var->offset);
    emit("\tvpbroadcastd\t%%xmm0, %%ymm0");

    emit("\txorl\t%%ecx, %%ecx");
    emit("\tleaq\t-15(%%rdx), %%rax");
    emit("\t.p2align\t4");
    emit_local_label(l_vec);
    emit("\tvmovdqu\t(%%rsi,%%rcx,4), %%ymm1");
    emit("\tvmovdqu\t32(%%rsi,%%rcx,4), %%ymm2");
    emit("\tvpmulld\t%%ymm0, %%ymm1, %%ymm1");
    emit("\tvpmulld\t%%ymm0, %%ymm2, %%ymm2");
    emit("\tvpaddd\t(%%rdi,%%rcx,4), %%ymm1, %%ymm1");
    emit("\tvpaddd\t32(%%rdi,%%rcx,4), %%ymm2, %%ymm2");
    emit("\tvmovdqu\t%%ymm1, (%%rdi,%%rcx,4)");
    emit("\tvmovdqu\t%%ymm2, 32(%%rdi,%%rcx,4)");
    emit("\taddq\t$16, %%rcx");
    emit("\tcmpq\t%%rax, %%rcx");
    emit("\tjl\t.L%d", l_vec);
    emit("\tvzeroupper");
    emit("\taddl\t%%ecx, %%%s", stmt_reg32(j->reg_id));
    return l_scalar;
}

static bool is_unit_inc_expr(Expr* e, VarInfo* iv) {
    if (!e || !iv) return false;
    if (e->kind == NK_UNARY && (e->u.un.op == OP_POSTINC || e->u.un.op == OP_INC))
        return strict_local_var(e->u.un.e) == iv;
    if (e->kind == NK_BIN && e->u.bin.op == OP_ADD_ASSIGN) {
        long long inc_v = 0;
        return strict_local_var(e->u.bin.l) == iv &&
               eval_const_int(e->u.bin.r, &inc_v) && inc_v == 1;
    }
    return false;
}

static bool match_byte_idx_expr(Expr* e, VarInfo* iv, VarInfo** out_p) {
    if (!e || e->kind != NK_INDEX) return false;
    VarInfo* p = strict_local_var(e->u.index.base);
    if (!p || p == iv || !is_ptr_to_byte_or_bool(p->ty) || !var_unaliased(p)) return false;
    if (strict_local_var(e->u.index.index) != iv) return false;
    *out_p = p;
    return true;
}

static bool match_int32_for_bounds(Stmt* s, VarInfo** out_i, VarInfo** out_lim_var,
                                   long long* out_lim_imm, bool* out_is_le) {
    Expr* cond = s->u.for_.cond;
    if (!cond || cond->kind != NK_BIN || (cond->u.bin.op != OP_LE && cond->u.bin.op != OP_LT))
        return false;
    if (!is_plain_int32_ty(cond->u.bin.arithmetic_ty)) return false;
    bool is_le = (cond->u.bin.op == OP_LE);
    VarInfo* i = strict_local_var(cond->u.bin.l);
    if (!i || !is_plain_int32_ty(i->ty) || !var_unaliased(i)) return false;
    if (!is_unit_inc_expr(s->u.for_.post, i)) return false;

    VarInfo* limit_var = strict_local_var(cond->u.bin.r);
    long long limit_imm = 0;
    if (limit_var) {
        if (limit_var == i || !is_plain_int32_ty(limit_var->ty) || !var_unaliased(limit_var))
            return false;
    } else {
        if (!eval_const_int(cond->u.bin.r, &limit_imm)) return false;
        if (limit_imm < -2147483648LL || limit_imm > 2147483647LL) return false;
        if (is_le && limit_imm == 2147483647LL) return false;
    }

    *out_i = i;
    *out_lim_var = limit_var;
    *out_lim_imm = limit_imm;
    *out_is_le = is_le;
    return true;
}

static bool match_int32_lt_for_bounds(Stmt* s, VarInfo** out_i, VarInfo** out_n_var,
                                      long long* out_n_imm) {
    Expr* cond = s->u.for_.cond;
    if (!cond || cond->kind != NK_BIN || cond->u.bin.op != OP_LT) return false;
    if (!is_plain_int32_ty(cond->u.bin.arithmetic_ty)) return false;
    VarInfo* i = strict_local_var(cond->u.bin.l);
    if (!i || !is_plain_int32_ty(i->ty) || !var_unaliased(i)) return false;
    if (!is_unit_inc_expr(s->u.for_.post, i)) return false;

    VarInfo* n_var = strict_local_var(cond->u.bin.r);
    long long n_imm = 0;
    if (n_var) {
        if (n_var == i || !is_plain_int32_ty(n_var->ty) || !var_unaliased(n_var)) return false;
    } else {
        if (!eval_const_int(cond->u.bin.r, &n_imm)) return false;
        if (n_imm < -2147483648LL || n_imm > 2147483647LL) return false;
    }

    *out_i = i;
    *out_n_var = n_var;
    *out_n_imm = n_imm;
    return true;
}

// -O3 AVX2 FP auto-vectorization preheader for c[idx_c] += s * b[idx_b]; returns scalar tail label or -1
int try_emit_avx2_fp_mac_for(Stmt* s) {
    VarInfo* j = NULL;
    VarInfo* n_var = NULL;
    long long n_imm = 0;
    if (!match_int32_lt_for_bounds(s, &j, &n_var, &n_imm)) return -1;

    Stmt* bs = unwrap_single_stmt(s->u.for_.body);
    if (!bs || bs->kind != SK_EXPR_STMT || !bs->u.expr.expr) return -1;
    Expr* be = bs->u.expr.expr;
    if (be->kind != NK_BIN || be->u.bin.op != OP_ADD_ASSIGN) return -1;
    if (!be->u.bin.l || be->u.bin.l->kind != NK_INDEX) return -1;

    VarInfo* c_var = strict_local_var(be->u.bin.l->u.index.base);
    TypeKind elem_kind = T_VOID;
    if (!c_var || c_var == j || c_var == n_var || !is_ptr_to_plain_fp(c_var->ty, &elem_kind) ||
        !var_unaliased(c_var))
        return -1;
    VecIdx idx_c;
    if (!match_vec_idx(be->u.bin.l->u.index.index, j, &idx_c)) return -1;

    Expr* rhs = be->u.bin.r;
    if (!rhs || rhs->kind != NK_BIN || rhs->u.bin.op != OP_MUL || !rhs->ty || rhs->ty->kind != elem_kind)
        return -1;
    VarInfo* s_var = strict_fp_local_var(rhs->u.bin.l);
    Expr* b_expr = rhs->u.bin.r;
    if (!s_var) {
        s_var = strict_fp_local_var(rhs->u.bin.r);
        b_expr = rhs->u.bin.l;
    }
    if (!s_var || s_var == j || s_var == c_var || s_var == n_var ||
        !is_plain_fp_ty(s_var->ty) || s_var->ty->kind != elem_kind || !var_unaliased(s_var))
        return -1;
    if (!b_expr || b_expr->kind != NK_INDEX) return -1;
    VarInfo* b_var = strict_local_var(b_expr->u.index.base);
    TypeKind b_kind = T_VOID;
    if (!b_var || b_var == j || b_var == n_var || !is_ptr_to_plain_fp(b_var->ty, &b_kind) ||
        b_kind != elem_kind || !var_unaliased(b_var))
        return -1;
    VecIdx idx_b;
    if (!match_vec_idx(b_expr->u.index.index, j, &idx_b)) return -1;

    bool is_f32 = (elem_kind == T_FLOAT);
    int elem_sz = is_f32 ? 4 : 8;
    int step = is_f32 ? 16 : 8;
    const char* vmov = is_f32 ? "vmovups" : "vmovupd";
    const char* vmul = is_f32 ? "vmulps"  : "vmulpd";
    const char* vadd = is_f32 ? "vaddps"  : "vaddpd";
    const char* vbcast = is_f32 ? "vbroadcastss" : "vbroadcastsd";

    int l_scalar = new_label();
    int l_vec_ok = new_label();
    int l_vec = new_label();

    if (n_var) stmt_load_int32_to(n_var, "rdx");
    else emit("\tmovq\t$%lld, %%rdx", n_imm);
    stmt_load_int32_to(j, "rax");
    emit("\tsubq\t%%rax, %%rdx");
    emit("\tcmpq\t$%d, %%rdx", step);
    emit("\tjl\t.L%d", l_scalar);

    emit_vec_idx_into_rcx(&idx_c);
    stmt_load_ptr_to(c_var, "rdi");
    emit("\tleaq\t(%%rdi,%%rcx,%d), %%rdi", elem_sz);
    emit_vec_idx_into_rcx(&idx_b);
    stmt_load_ptr_to(b_var, "rsi");
    emit("\tleaq\t(%%rsi,%%rcx,%d), %%rsi", elem_sz);

    emit("\tleaq\t(%%rdi,%%rdx,%d), %%rax", elem_sz);
    emit("\tleaq\t(%%rsi,%%rdx,%d), %%rcx", elem_sz);
    emit("\tcmpq\t%%rcx, %%rdi");
    emit("\tjae\t.L%d", l_vec_ok);
    emit("\tcmpq\t%%rax, %%rsi");
    emit("\tjb\t.L%d", l_scalar);
    emit_local_label(l_vec_ok);

    if (s_var->reg_id >= 10 && s_var->reg_id < 18 && k_xmm[s_var->reg_id])
        emit("\t%s\t%%%s, %%ymm0", vbcast, k_xmm[s_var->reg_id]);
    else
        emit("\t%s\t%d(%%rbp), %%ymm0", vbcast, s_var->offset);

    emit("\txorl\t%%ecx, %%ecx");
    emit("\tleaq\t-%d(%%rdx), %%rax", step - 1);
    emit("\t.p2align\t4");
    emit_local_label(l_vec);
    emit("\t%s\t(%%rsi,%%rcx,%d), %%ymm1", vmov, elem_sz);
    emit("\t%s\t32(%%rsi,%%rcx,%d), %%ymm2", vmov, elem_sz);
    emit("\t%s\t%%ymm0, %%ymm1, %%ymm1", vmul);
    emit("\t%s\t%%ymm0, %%ymm2, %%ymm2", vmul);
    emit("\t%s\t(%%rdi,%%rcx,%d), %%ymm1, %%ymm1", vadd, elem_sz);
    emit("\t%s\t32(%%rdi,%%rcx,%d), %%ymm2, %%ymm2", vadd, elem_sz);
    emit("\t%s\t%%ymm1, (%%rdi,%%rcx,%d)", vmov, elem_sz);
    emit("\t%s\t%%ymm2, 32(%%rdi,%%rcx,%d)", vmov, elem_sz);
    emit("\taddq\t$%d, %%rcx", step);
    emit("\tcmpq\t%%rax, %%rcx");
    emit("\tjl\t.L%d", l_vec);
    emit("\tvzeroupper");
    if (j->reg_id > 0) emit("\taddl\t%%ecx, %%%s", stmt_reg32(j->reg_id));
    else emit("\taddl\t%%ecx, %d(%%rbp)", j->offset);
    return l_scalar;
}

static bool vec_idx_valid_for_dot(const VecIdx* idx, VarInfo* sum_var);

// -O3 AVX2 FP auto-vectorization preheader for sum += a[idx_a] (* b[idx_b]); returns scalar tail label or -1
int try_emit_avx2_fp_dot_for(Stmt* s) {
    VarInfo* i = NULL;
    VarInfo* n_var = NULL;
    long long n_imm = 0;
    if (!match_int32_lt_for_bounds(s, &i, &n_var, &n_imm)) return -1;

    Stmt* bs = unwrap_single_stmt(s->u.for_.body);
    if (!bs || bs->kind != SK_EXPR_STMT || !bs->u.expr.expr) return -1;
    Expr* be = bs->u.expr.expr;
    if (be->kind != NK_BIN || be->u.bin.op != OP_ADD_ASSIGN) return -1;

    VarInfo* sum_var = strict_fp_local_var(be->u.bin.l);
    if (!sum_var || sum_var == i || sum_var == n_var ||
        !is_plain_fp_ty(sum_var->ty) || !var_unaliased(sum_var))
        return -1;
    TypeKind elem_kind = sum_var->ty->kind;

    Expr* rhs = be->u.bin.r;
    if (!rhs || !rhs->ty || rhs->ty->kind != elem_kind) return -1;
    VarInfo* a_var = NULL;
    VarInfo* b_var = NULL;
    VecIdx idx_a, idx_b;

    if (rhs->kind == NK_INDEX) {
        TypeKind a_kind = T_VOID;
        a_var = strict_local_var(rhs->u.index.base);
        if (!a_var || a_var == i || a_var == n_var || a_var == sum_var ||
            !is_ptr_to_plain_fp(a_var->ty, &a_kind) || a_kind != elem_kind || !var_unaliased(a_var))
            return -1;
        if (!match_vec_idx(rhs->u.index.index, i, &idx_a) || !vec_idx_valid_for_dot(&idx_a, sum_var))
            return -1;
    } else if (rhs->kind == NK_BIN && rhs->u.bin.op == OP_MUL) {
        Expr* el = rhs->u.bin.l;
        Expr* er = rhs->u.bin.r;
        if (!el || el->kind != NK_INDEX || !er || er->kind != NK_INDEX) return -1;
        TypeKind a_kind = T_VOID, b_kind = T_VOID;
        a_var = strict_local_var(el->u.index.base);
        b_var = strict_local_var(er->u.index.base);
        if (!a_var || a_var == i || a_var == n_var || a_var == sum_var ||
            !is_ptr_to_plain_fp(a_var->ty, &a_kind) || a_kind != elem_kind || !var_unaliased(a_var))
            return -1;
        if (!b_var || b_var == i || b_var == n_var || b_var == sum_var ||
            !is_ptr_to_plain_fp(b_var->ty, &b_kind) || b_kind != elem_kind || !var_unaliased(b_var))
            return -1;
        if (!match_vec_idx(el->u.index.index, i, &idx_a) || !vec_idx_valid_for_dot(&idx_a, sum_var))
            return -1;
        if (!match_vec_idx(er->u.index.index, i, &idx_b) || !vec_idx_valid_for_dot(&idx_b, sum_var))
            return -1;
    } else {
        return -1;
    }

    bool is_f32 = (elem_kind == T_FLOAT);
    int elem_sz = is_f32 ? 4 : 8;
    int step = is_f32 ? 16 : 8;
    const char* vxor = is_f32 ? "vxorps"  : "vxorpd";
    const char* vmov = is_f32 ? "vmovups" : "vmovupd";
    const char* vmul = is_f32 ? "vmulps"  : "vmulpd";
    const char* vadd = is_f32 ? "vaddps"  : "vaddpd";
    const char* hadd = is_f32 ? "haddps"  : "haddpd";
    const char* adds = is_f32 ? "addss"   : "addsd";
    const char* movs = is_f32 ? "movss"   : "movsd";

    int l_scalar = new_label();
    int l_vec = new_label();

    if (n_var) stmt_load_int32_to(n_var, "rdx");
    else emit("\tmovq\t$%lld, %%rdx", n_imm);
    stmt_load_int32_to(i, "rax");
    emit("\tsubq\t%%rax, %%rdx");
    emit("\tcmpq\t$%d, %%rdx", step);
    emit("\tjl\t.L%d", l_scalar);

    emit_vec_idx_into_rcx(&idx_a);
    stmt_load_ptr_to(a_var, "rdi");
    emit("\tleaq\t(%%rdi,%%rcx,%d), %%rdi", elem_sz);
    if (b_var) {
        emit_vec_idx_into_rcx(&idx_b);
        stmt_load_ptr_to(b_var, "rsi");
        emit("\tleaq\t(%%rsi,%%rcx,%d), %%rsi", elem_sz);
    }

    emit("\t%s\t%%ymm0, %%ymm0, %%ymm0", vxor);
    emit("\t%s\t%%ymm1, %%ymm1, %%ymm1", vxor);
    emit("\txorl\t%%ecx, %%ecx");
    emit("\tleaq\t-%d(%%rdx), %%rax", step - 1);
    emit("\t.p2align\t4");
    emit_local_label(l_vec);
    emit("\t%s\t(%%rdi,%%rcx,%d), %%ymm2", vmov, elem_sz);
    emit("\t%s\t32(%%rdi,%%rcx,%d), %%ymm3", vmov, elem_sz);
    if (b_var) {
        emit("\t%s\t(%%rsi,%%rcx,%d), %%ymm2, %%ymm2", vmul, elem_sz);
        emit("\t%s\t32(%%rsi,%%rcx,%d), %%ymm3, %%ymm3", vmul, elem_sz);
    }
    emit("\t%s\t%%ymm2, %%ymm0, %%ymm0", vadd);
    emit("\t%s\t%%ymm3, %%ymm1, %%ymm1", vadd);
    emit("\taddq\t$%d, %%rcx", step);
    emit("\tcmpq\t%%rax, %%rcx");
    emit("\tjl\t.L%d", l_vec);

    emit("\t%s\t%%ymm1, %%ymm0, %%ymm0", vadd);
    emit("\tvextractf128\t$1, %%ymm0, %%xmm1");
    emit("\t%s\t%%xmm1, %%xmm0, %%xmm0", vadd);
    emit("\tvzeroupper");
    emit("\t%s\t%%xmm0, %%xmm0", hadd);
    if (is_f32) emit("\t%s\t%%xmm0, %%xmm0", hadd);
    if (sum_var->reg_id >= 10 && sum_var->reg_id < 18 && k_xmm[sum_var->reg_id]) {
        emit("\t%s\t%%xmm0, %%%s", adds, k_xmm[sum_var->reg_id]);
    } else {
        emit("\t%s\t%d(%%rbp), %%xmm0", adds, sum_var->offset);
        emit("\t%s\t%%xmm0, %d(%%rbp)", movs, sum_var->offset);
    }
    if (i->reg_id > 0) emit("\taddl\t%%ecx, %%%s", stmt_reg32(i->reg_id));
    else emit("\taddl\t%%ecx, %d(%%rbp)", i->offset);
    return l_scalar;
}

// -O3 byte-fill for -> call memset (full replacement jumping to l_end)
bool try_emit_memset_for(Stmt* s, int l_end) {
    if (g_win64 || g_cur_xmm_reg_mask != 0 || (g_cur_rsp_mod16 & 7) != 0) return false;
    VarInfo* i = NULL;
    VarInfo* limit_var = NULL;
    long long limit_imm = 0;
    bool is_le = false;
    if (!match_int32_for_bounds(s, &i, &limit_var, &limit_imm, &is_le)) return false;

    Stmt* bs = unwrap_single_stmt(s->u.for_.body);
    if (!bs || bs->kind != SK_EXPR_STMT || !bs->u.expr.expr) return false;
    Expr* be = bs->u.expr.expr;
    if (be->kind != NK_BIN || be->u.bin.op != OP_ASSIGN) return false;
    VarInfo* p = NULL;
    if (!match_byte_idx_expr(be->u.bin.l, i, &p)) return false;
    if (p == limit_var) return false;
    long long store_c = 0;
    if (!eval_const_int(be->u.bin.r, &store_c)) return false;
    int byte_val = (p->ty->elem->kind == T_BOOL) ? (store_c != 0 ? 1 : 0) : (int)(store_c & 0xff);

    // Compute arguments before saving caller-saved regs so r8..r11 operands remain intact
    stmt_load_int32_to(i, "rcx");
    if (limit_var) {
        stmt_load_int32_to(limit_var, "rdx");
        if (is_le) emit("\taddq\t$1, %%rdx");
    } else {
        long long lim64 = limit_imm + (is_le ? 1LL : 0LL);
        emit("\tmovq\t$%lld, %%rdx", lim64);
    }
    emit("\tsubq\t%%rcx, %%rdx");
    emit("\ttestq\t%%rdx, %%rdx");
    emit("\tjle\t.L%d", l_end);

    stmt_load_ptr_to(p, "rdi");
    emit("\taddq\t%%rcx, %%rdi");
    if (byte_val == 0) emit("\txorl\t%%esi, %%esi");
    else emit("\tmovl\t$%d, %%esi", byte_val);

    int saved_regs[4];
    int n_saved = 0;
    for (int r = 6; r <= 9; r++) {
        if (g_cur_caller_reg_mask & (1 << r)) saved_regs[n_saved++] = r;
    }
    for (int k = 0; k < n_saved; k++)
        emit("\tpushq\t%%%s", k_reg64[saved_regs[k]]);
    bool need_pad = (((g_cur_rsp_mod16 + g_sp_depth + n_saved * 8) & 15) != 0);
    if (need_pad) emit("\tsubq\t$8, %%rsp");
    emit("\tcall\tmemset");
    if (need_pad) emit("\taddq\t$8, %%rsp");
    for (int k = n_saved - 1; k >= 0; k--)
        emit("\tpopq\t%%%s", k_reg64[saved_regs[k]]);

    if (limit_var) {
        stmt_load_int32_to(limit_var, "rcx");
        if (is_le) emit("\taddl\t$1, %%ecx");
        stmt_store_int32_from(i, "ecx");
    } else {
        long long final_i = limit_imm + (is_le ? 1LL : 0LL);
        if (i->reg_id > 0) emit("\tmovl\t$%lld, %%%s", final_i, stmt_reg32(i->reg_id));
        else emit("\tmovl\t$%lld, %d(%%rbp)", final_i, i->offset);
    }
    return true;
}

// -O3 AVX2 32B/iter byte-count for (full replacement jumping to l_end)
bool try_emit_avx2_byte_count_for(Stmt* s, int l_end) {
    VarInfo* i = NULL;
    VarInfo* limit_var = NULL;
    long long limit_imm = 0;
    bool is_le = false;
    if (!match_int32_for_bounds(s, &i, &limit_var, &limit_imm, &is_le)) return false;

    Stmt* bs = unwrap_single_stmt(s->u.for_.body);
    if (!bs || bs->kind != SK_IF || bs->u.if_.else_) return false;
    Expr* ic = bs->u.if_.cond;
    if (!ic) return false;

    VarInfo* p = NULL;
    bool count_nonzero = false;
    if (ic->kind == NK_INDEX) {
        if (!match_byte_idx_expr(ic, i, &p)) return false;
        count_nonzero = true;
    } else if (ic->kind == NK_UNARY && ic->u.un.op == OP_NOT) {
        if (!match_byte_idx_expr(ic->u.un.e, i, &p)) return false;
        count_nonzero = false;
    } else if (ic->kind == NK_BIN && (ic->u.bin.op == OP_EQ || ic->u.bin.op == OP_NE)) {
        long long z = 0;
        if (match_byte_idx_expr(ic->u.bin.l, i, &p) && eval_const_int(ic->u.bin.r, &z) && z == 0) {
            count_nonzero = (ic->u.bin.op == OP_NE);
        } else if (match_byte_idx_expr(ic->u.bin.r, i, &p) && eval_const_int(ic->u.bin.l, &z) && z == 0) {
            count_nonzero = (ic->u.bin.op == OP_NE);
        } else {
            return false;
        }
    } else {
        return false;
    }

    Stmt* ts = unwrap_single_stmt(bs->u.if_.then);
    if (!ts || ts->kind != SK_EXPR_STMT || !ts->u.expr.expr) return false;
    Expr* te = ts->u.expr.expr;
    VarInfo* cnt = NULL;
    if (te->kind == NK_UNARY && (te->u.un.op == OP_POSTINC || te->u.un.op == OP_INC)) {
        cnt = strict_local_var(te->u.un.e);
    } else if (te->kind == NK_BIN && te->u.bin.op == OP_ADD_ASSIGN) {
        long long inc_v = 0;
        if (eval_const_int(te->u.bin.r, &inc_v) && inc_v == 1)
            cnt = strict_local_var(te->u.bin.l);
    }
    if (!cnt || !is_int32_any_sign_ty(cnt->ty) || !var_unaliased(cnt)) return false;
    if (cnt == i || cnt == p || cnt == limit_var || p == limit_var) return false;

    int l_vec = new_label();
    int l_tail = new_label();
    int l_tail_loop = new_label();
    int l_done = new_label();

    stmt_load_ptr_to(p, "rdi");
    stmt_load_int32_to(i, "rcx");
    if (limit_var) {
        stmt_load_int32_to(limit_var, "rsi");
        if (is_le) emit("\taddq\t$1, %%rsi");
    } else {
        long long lim64 = limit_imm + (is_le ? 1LL : 0LL);
        emit("\tmovq\t$%lld, %%rsi", lim64);
    }
    emit("\tsubq\t%%rcx, %%rsi");
    emit("\tjle\t.L%d", l_end);

    stmt_load_int32_zext_to(cnt, "eax");
    emit("\tcmpq\t$32, %%rsi");
    emit("\tjl\t.L%d", l_tail);

    emit("\tvpxor\t%%ymm0, %%ymm0, %%ymm0");
    emit("\t.p2align\t4");
    emit_local_label(l_vec);
    emit("\tvpcmpeqb\t(%%rdi,%%rcx), %%ymm0, %%ymm1");
    emit("\tvpmovmskb\t%%ymm1, %%edx");
    if (count_nonzero) emit("\tnotl\t%%edx");
    emit("\tpopcntl\t%%edx, %%edx");
    emit("\taddl\t%%edx, %%eax");
    emit("\taddq\t$32, %%rcx");
    emit("\tsubq\t$32, %%rsi");
    emit("\tcmpq\t$32, %%rsi");
    emit("\tjge\t.L%d", l_vec);
    emit("\tvzeroupper");

    emit_local_label(l_tail);
    emit("\ttestq\t%%rsi, %%rsi");
    emit("\tjle\t.L%d", l_done);
    emit_local_label(l_tail_loop);
    emit("\tcmpb\t$0, (%%rdi,%%rcx)");
    emit(count_nonzero ? "\tsetne\t%%dl" : "\tsete\t%%dl");
    emit("\tmovzbl\t%%dl, %%edx");
    emit("\taddl\t%%edx, %%eax");
    emit("\taddq\t$1, %%rcx");
    emit("\tsubq\t$1, %%rsi");
    emit("\tjg\t.L%d", l_tail_loop);
    emit_local_label(l_done);

    stmt_store_int32_from(cnt, "eax");
    stmt_store_int32_from(i, "ecx");
    return true;
}

typedef struct {
    bool has_j;
    VarInfo* j_var;
    long long j_imm;
} StrideIdx;

static bool match_kn_mul(Expr* e, VarInfo* k, VarInfo* n_var, long long n_imm) {
    if (!e || e->kind != NK_BIN || e->u.bin.op != OP_MUL) return false;
    if (!is_plain_int32_ty(e->ty) || !is_plain_int32_ty(e->u.bin.arithmetic_ty)) return false;
    Expr* other = NULL;
    if (strict_local_var(e->u.bin.l) == k) other = e->u.bin.r;
    else if (strict_local_var(e->u.bin.r) == k) other = e->u.bin.l;
    else return false;
    if (n_var) return strict_local_var(other) == n_var;
    long long c = 0;
    return eval_const_int(other, &c) && c == n_imm;
}

static bool match_strided_idx(Expr* idx, VarInfo* k, VarInfo* n_var, long long n_imm,
                              VarInfo* sum_var, StrideIdx* out) {
    if (match_kn_mul(idx, k, n_var, n_imm)) {
        out->has_j = false;
        out->j_var = NULL;
        out->j_imm = 0;
        return true;
    }
    if (!idx || idx->kind != NK_BIN || idx->u.bin.op != OP_ADD) return false;
    if (!is_plain_int32_ty(idx->ty) || !is_plain_int32_ty(idx->u.bin.arithmetic_ty)) return false;
    Expr* j_expr = NULL;
    if (match_kn_mul(idx->u.bin.l, k, n_var, n_imm)) j_expr = idx->u.bin.r;
    else if (match_kn_mul(idx->u.bin.r, k, n_var, n_imm)) j_expr = idx->u.bin.l;
    else return false;

    VarInfo* jv = strict_local_var(j_expr);
    if (jv) {
        if (jv == k || jv == sum_var || !is_plain_int32_ty(jv->ty) || !var_unaliased(jv))
            return false;
        out->has_j = true;
        out->j_var = jv;
        out->j_imm = 0;
        return true;
    }
    long long imm = 0;
    if (eval_const_int(j_expr, &imm) && imm >= -2147483648LL && imm <= 2147483647LL) {
        out->has_j = (imm != 0);
        out->j_var = NULL;
        out->j_imm = imm;
        return true;
    }
    return false;
}

static bool vec_idx_valid_for_dot(const VecIdx* idx, VarInfo* sum_var) {
    if (!idx->has_base) return true;
    if (!idx->v1 || idx->v1 == sum_var || (idx->v1->ty->qualifiers & QUAL_VOLATILE)) return false;
    if (idx->base_is_mul && !idx->has_imm2) {
        if (!idx->v2 || idx->v2 == sum_var || (idx->v2->ty->qualifiers & QUAL_VOLATILE)) return false;
    }
    return true;
}

// -O3 pointer strength-reduced matmul_ijk dot-product for (full replacement jumping to l_end)
bool try_emit_dot_int32_for(Stmt* s, int l_end) {
    Expr* cond = s->u.for_.cond;
    if (!cond || cond->kind != NK_BIN || cond->u.bin.op != OP_LT) return false;
    if (!is_plain_int32_ty(cond->u.bin.arithmetic_ty)) return false;
    VarInfo* k = strict_local_var(cond->u.bin.l);
    if (!k || !is_plain_int32_ty(k->ty) || !var_unaliased(k)) return false;
    if (!is_unit_inc_expr(s->u.for_.post, k)) return false;

    VarInfo* n_var = strict_local_var(cond->u.bin.r);
    long long n_imm = 0;
    if (n_var) {
        if (n_var == k || !is_plain_int32_ty(n_var->ty) || !var_unaliased(n_var)) return false;
    } else {
        if (!eval_const_int(cond->u.bin.r, &n_imm)) return false;
        if (n_imm < -2147483648LL || n_imm > 2147483647LL) return false;
    }

    Stmt* bs = unwrap_single_stmt(s->u.for_.body);
    if (!bs || bs->kind != SK_EXPR_STMT || !bs->u.expr.expr) return false;
    Expr* be = bs->u.expr.expr;
    if (be->kind != NK_BIN || be->u.bin.op != OP_ADD_ASSIGN) return false;
    VarInfo* sum_var = strict_local_var(be->u.bin.l);
    if (!sum_var || sum_var == k || sum_var == n_var ||
        !is_plain_int32_ty(sum_var->ty) || !var_unaliased(sum_var))
        return false;

    Expr* rhs = be->u.bin.r;
    if (!rhs || rhs->kind != NK_BIN || rhs->u.bin.op != OP_MUL ||
        !is_plain_int32_ty(rhs->ty) || !is_plain_int32_ty(rhs->u.bin.arithmetic_ty))
        return false;
    Expr* el = rhs->u.bin.l;
    Expr* er = rhs->u.bin.r;
    if (!el || el->kind != NK_INDEX || !er || er->kind != NK_INDEX) return false;

    VarInfo* vl = strict_local_var(el->u.index.base);
    VarInfo* vr = strict_local_var(er->u.index.base);
    if (!vl || !is_ptr_to_plain_int32(vl->ty) || !var_unaliased(vl)) return false;
    if (!vr || !is_ptr_to_plain_int32(vr->ty) || !var_unaliased(vr)) return false;

    VarInfo* a_var = NULL;
    VarInfo* b_var = NULL;
    VecIdx idx_contig;
    StrideIdx idx_stride;
    if (match_vec_idx(el->u.index.index, k, &idx_contig) &&
        vec_idx_valid_for_dot(&idx_contig, sum_var) &&
        match_strided_idx(er->u.index.index, k, n_var, n_imm, sum_var, &idx_stride)) {
        a_var = vl;
        b_var = vr;
    } else if (match_vec_idx(er->u.index.index, k, &idx_contig) &&
               vec_idx_valid_for_dot(&idx_contig, sum_var) &&
               match_strided_idx(el->u.index.index, k, n_var, n_imm, sum_var, &idx_stride)) {
        a_var = vr;
        b_var = vl;
    } else {
        return false;
    }

    int l_dot = new_label();

    stmt_load_int32_to(k, "rcx");
    if (n_var) stmt_load_int32_to(n_var, "rdx");
    else emit("\tmovq\t$%lld, %%rdx", n_imm);
    emit("\tsubq\t%%rcx, %%rdx");
    emit("\ttestq\t%%rdx, %%rdx");
    emit("\tjle\t.L%d", l_end);

    // Save %rbx and count before touching %rbx so operands living in %rbx stay valid
    emit("\tpushq\t%%rbx");
    emit("\tpushq\t%%rdx");

    stmt_load_int32_to(k, "rax");
    emit_vec_idx_into_rcx(&idx_contig);
    stmt_load_ptr_to(a_var, "rdi");
    emit("\tleaq\t(%%rdi,%%rcx,4), %%rdi");

    stmt_load_int32_to(k, "rcx");
    if (n_var) {
        if (n_var->reg_id > 0) emit("\timull\t%%%s, %%ecx", stmt_reg32(n_var->reg_id));
        else emit("\timull\t%d(%%rbp), %%ecx", n_var->offset);
    } else {
        emit("\timull\t$%lld, %%ecx, %%ecx", n_imm);
    }
    if (idx_stride.has_j) {
        if (idx_stride.j_var) {
            if (idx_stride.j_var->reg_id > 0)
                emit("\taddl\t%%%s, %%ecx", stmt_reg32(idx_stride.j_var->reg_id));
            else
                emit("\taddl\t%d(%%rbp), %%ecx", idx_stride.j_var->offset);
        } else {
            emit("\taddl\t$%lld, %%ecx", idx_stride.j_imm);
        }
    }
    emit("\tmovslq\t%%ecx, %%rcx");
    stmt_load_ptr_to(b_var, "rsi");
    emit("\tleaq\t(%%rsi,%%rcx,4), %%rsi");

    if (n_var) stmt_load_int32_to(n_var, "rdx");
    else emit("\tmovq\t$%lld, %%rdx", n_imm);
    emit("\tshlq\t$2, %%rdx");

    stmt_load_int32_zext_to(sum_var, "eax");
    emit("\tpopq\t%%rbx");

    emit("\t.p2align\t4");
    emit_local_label(l_dot);
    emit("\tmovl\t(%%rdi), %%ecx");
    emit("\timull\t(%%rsi), %%ecx");
    emit("\taddl\t%%ecx, %%eax");
    emit("\taddq\t$4, %%rdi");
    emit("\taddq\t%%rdx, %%rsi");
    emit("\tsubq\t$1, %%rbx");
    emit("\tjg\t.L%d", l_dot);

    emit("\tpopq\t%%rbx");
    stmt_store_int32_from(sum_var, "eax");
    if (n_var) {
        stmt_load_int32_to(n_var, "rcx");
        stmt_store_int32_from(k, "ecx");
    } else {
        if (k->reg_id > 0) emit("\tmovl\t$%lld, %%%s", n_imm, stmt_reg32(k->reg_id));
        else emit("\tmovl\t$%lld, %d(%%rbp)", n_imm, k->offset);
    }
    return true;
}
