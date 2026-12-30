#include "opt.h"
#include "sema.h"
#include <string.h>

static bool is_volatile_type(Type* t) {
    return t && (t->qualifiers & QUAL_VOLATILE) != 0;
}

static bool is_plain_int_type(Type* t) {
    if (!t) return false;
    switch (t->kind) {
    case T_BOOL: case T_CHAR: case T_SCHAR: case T_UCHAR:
    case T_SHORT: case T_USHORT: case T_INT: case T_UINT:
    case T_LONG: case T_ULONG: case T_LLONG: case T_ULLONG:
    case T_ENUM:
        return true;
    default:
        return false;
    }
}

static bool is_int_const(Expr* e, int64_t* out) {
    if (!e) return false;
    if (e->kind == NK_INT) { *out = e->u.int_v; return true; }
    if (e->kind == NK_CHAR) { *out = e->u.char_v; return true; }
    if (e->kind == NK_BOOL) { *out = 1; return true; }
    return false;
}

static bool has_side_effect(Expr* e) {
    if (!e) return false;
    if (is_volatile_type(e->ty)) return true;
    switch (e->kind) {
    case NK_INT: case NK_FLOAT: case NK_CHAR: case NK_BOOL:
    case NK_NULL: case NK_STR: case NK_WSTR: case NK_CPLX:
        return false;
    case NK_IDENT:
        return is_volatile_type(e->ty);
    case NK_SIZEOF:
        return e->var_slot > 0;
    case NK_UNARY:
        if (e->u.un.op == OP_INC || e->u.un.op == OP_DEC ||
            e->u.un.op == OP_POSTINC || e->u.un.op == OP_POSTDEC)
            return true;
        if (e->u.un.op == OP_DEREF && e->u.un.e && e->u.un.e->ty &&
            e->u.un.e->ty->elem && is_volatile_type(e->u.un.e->ty->elem))
            return true;
        return has_side_effect(e->u.un.e);
    case NK_BIN:
        if (e->u.bin.op >= OP_ASSIGN && e->u.bin.op <= OP_XOR_ASSIGN) return true;
        return has_side_effect(e->u.bin.l) || has_side_effect(e->u.bin.r);
    case NK_TERNARY:
        return has_side_effect(e->u.ternary.cond) ||
               has_side_effect(e->u.ternary.then_) ||
               has_side_effect(e->u.ternary.else_);
    case NK_CAST:
        return has_side_effect(e->u.sizeof_e.e);
    case NK_INDEX:
        return has_side_effect(e->u.index.base) || has_side_effect(e->u.index.index);
    case NK_FIELD:
        return has_side_effect(e->u.field.base);
    case NK_CREAL:
    case NK_CIMAG:
        return has_side_effect(e->u.cpart.e);
    default:
        return true;
    }
}

static bool same_pure_expr(Expr* a, Expr* b) {
    if (!a || !b || a->kind != b->kind) return false;
    if (has_side_effect(a) || has_side_effect(b)) return false;
    if (a->kind == NK_IDENT) {
        if (a->var_slot && b->var_slot) return a->var_slot == b->var_slot;
        return a->u.ident.name && b->u.ident.name &&
               strcmp(a->u.ident.name, b->u.ident.name) == 0;
    }
    if (a->kind == NK_INT) return a->u.int_v == b->u.int_v;
    return false;
}

static int exact_log2_u64(uint64_t v) {
    if (v == 0 || (v & (v - 1)) != 0) return -1;
    int k = 0;
    while ((v >> k) > 1) k++;
    return k;
}

static Expr* make_int_like(int64_t val, Type* ty, int line, int col) {
    Expr* r = ast_calloc(1, sizeof(Expr));
    r->kind = NK_INT;
    r->line = line;
    r->col = col;
    r->ty = ty;
    r->u.int_v = convert_integer_constant(ty, val);
    return r;
}

static Stmt* opt_stmt(Stmt* s, int level);
static Expr* try_inline_call(Expr* e, int level);

static Expr* opt_expr(Expr* e, int level) {
    if (!e) return NULL;
    switch (e->kind) {
    case NK_CAST:
        e->u.sizeof_e.e = opt_expr(e->u.sizeof_e.e, level);
        if (e->u.sizeof_e.e && is_plain_int_type(e->ty) &&
            is_plain_int_type(e->u.sizeof_e.e->ty)) {
            int64_t v;
            if (is_int_const(e->u.sizeof_e.e, &v))
                return make_int_like(v, e->ty, e->line, e->col);
        }
        return e;
    case NK_UNARY: {
        e->u.un.e = opt_expr(e->u.un.e, level);
        Op op = e->u.un.op;
        int64_t v;
        if (is_plain_int_type(e->ty) && is_int_const(e->u.un.e, &v)) {
            if (op == OP_POS) return make_int_like(v, e->ty, e->line, e->col);
            if (op == OP_NEG) return make_int_like((int64_t)(0ULL - (uint64_t)v), e->ty, e->line, e->col);
            if (op == OP_BIT_NOT) return make_int_like(~v, e->ty, e->line, e->col);
            if (op == OP_NOT) return make_int_like(!v, e->ty, e->line, e->col);
        }
        if (op == OP_POS && e->ty && e->u.un.e->ty && e->ty->kind == e->u.un.e->ty->kind &&
            e->ty->size == e->u.un.e->ty->size && e->ty->is_signed == e->u.un.e->ty->is_signed) {
            return e->u.un.e;
        }
        if (e->u.un.e && e->u.un.e->kind == NK_FLOAT && e->ty && e->ty->kind == T_DOUBLE &&
            e->u.un.e->ty && e->u.un.e->ty->kind == T_DOUBLE) {
            if (op == OP_POS) return e->u.un.e;
            if (op == OP_NEG) {
                Expr* r = ast_calloc(1, sizeof(Expr));
                r->kind = NK_FLOAT;
                r->line = e->line;
                r->col = e->col;
                r->ty = e->ty;
                r->u.float_v = -e->u.un.e->u.float_v;
                return r;
            }
        }
        return e;
    }
    case NK_BIN: {
        Op op = e->u.bin.op;
        e->u.bin.l = opt_expr(e->u.bin.l, level);
        e->u.bin.r = opt_expr(e->u.bin.r, level);
        Expr* l = e->u.bin.l;
        Expr* r = e->u.bin.r;

        if (op == OP_COMMA && l && !has_side_effect(l))
            return r;

        int64_t lv = 0, rv = 0;
        bool lc = is_int_const(l, &lv);
        bool rc = is_int_const(r, &rv);

        // Short-circuit constant folding
        if (op == OP_LOG_AND && lc && lv == 0)
            return make_int_like(0, e->ty, e->line, e->col);
        if (op == OP_LOG_OR && lc && lv != 0)
            return make_int_like(1, e->ty, e->line, e->col);
        if (op == OP_LOG_AND && lc && lv != 0 && rc)
            return make_int_like(rv != 0, e->ty, e->line, e->col);
        if (op == OP_LOG_OR && lc && lv == 0 && rc)
            return make_int_like(rv != 0, e->ty, e->line, e->col);

        // Integer constant folding (avoid folding 64-bit pointer/long-double edge cases)
        if (lc && rc && is_plain_int_type(e->ty) &&
            is_plain_int_type(l->ty) && is_plain_int_type(r->ty) &&
            l->ty->kind != T_BITINT && r->ty->kind != T_BITINT) {
            Type* arith = e->u.bin.arithmetic_ty;
            if (!arith) {
                if (op == OP_SHL || op == OP_SHR) arith = integer_promote(l->ty);
                else if (op == OP_EQ || op == OP_NE || op == OP_LT || op == OP_LE || op == OP_GT || op == OP_GE)
                    arith = usual_arith(integer_promote(l->ty), integer_promote(r->ty));
                else arith = e->ty;
            }
            int64_t folded = 0;
            if (fold_integer_binary(op, arith, lv, rv, &folded))
                return make_int_like(folded, e->ty, e->line, e->col);
        }

        // Double constant folding
        if (level >= 2 && l && r && l->kind == NK_FLOAT && r->kind == NK_FLOAT &&
            e->ty && e->ty->kind == T_DOUBLE &&
            l->ty && l->ty->kind == T_DOUBLE && r->ty && r->ty->kind == T_DOUBLE) {
            double a = l->u.float_v, b = r->u.float_v, out = 0.0;
            bool ok = true;
            if (op == OP_ADD) out = a + b;
            else if (op == OP_SUB) out = a - b;
            else if (op == OP_MUL) out = a * b;
            else if (op == OP_DIV && b != 0.0) out = a / b;
            else ok = false;
            if (ok) {
                Expr* res = ast_calloc(1, sizeof(Expr));
                res->kind = NK_FLOAT;
                res->line = e->line;
                res->col = e->col;
                res->ty = e->ty;
                res->u.float_v = out;
                return res;
            }
        }

        // Algebraic simplification & strength reduction for integer types
        if (is_plain_int_type(e->ty) && l && r && l->ty && r->ty &&
            is_plain_int_type(l->ty) && is_plain_int_type(r->ty) &&
            e->ty->kind != T_BITINT && l->ty->kind != T_BITINT && r->ty->kind != T_BITINT) {
            bool same_lr_ty = (l->ty->kind == e->ty->kind && l->ty->is_signed == e->ty->is_signed);
            bool same_rl_ty = (r->ty->kind == e->ty->kind && r->ty->is_signed == e->ty->is_signed);
            if (op == OP_ADD) {
                if (rc && rv == 0 && same_lr_ty) return l;
                if (lc && lv == 0 && same_rl_ty) return r;
            } else if (op == OP_SUB) {
                if (rc && rv == 0 && same_lr_ty) return l;
                if (same_pure_expr(l, r)) return make_int_like(0, e->ty, e->line, e->col);
            } else if (op == OP_MUL) {
                if (rc && rv == 1 && same_lr_ty) return l;
                if (lc && lv == 1 && same_rl_ty) return r;
                if (rc && rv == 0 && !has_side_effect(l)) return make_int_like(0, e->ty, e->line, e->col);
                if (lc && lv == 0 && !has_side_effect(r)) return make_int_like(0, e->ty, e->line, e->col);
                if (rc && rv > 1 && same_lr_ty) {
                    int sh = exact_log2_u64((uint64_t)rv);
                    if (sh > 0 && sh < e->ty->size * 8) {
                        e->u.bin.op = OP_SHL;
                        e->u.bin.r = make_int_like(sh, r->ty, r->line, r->col);
                        return e;
                    }
                }
                if (lc && lv > 1 && same_rl_ty) {
                    int sh = exact_log2_u64((uint64_t)lv);
                    if (sh > 0 && sh < e->ty->size * 8) {
                        e->u.bin.op = OP_SHL;
                        e->u.bin.l = r;
                        e->u.bin.r = make_int_like(sh, l->ty, l->line, l->col);
                        return e;
                    }
                }
            } else if (op == OP_DIV) {
                if (rc && rv == 1 && same_lr_ty) return l;
                if (rc && rv > 1 && !e->ty->is_signed && same_lr_ty) {
                    int sh = exact_log2_u64((uint64_t)rv);
                    if (sh > 0) {
                        e->u.bin.op = OP_SHR;
                        e->u.bin.r = make_int_like(sh, r->ty, r->line, r->col);
                        return e;
                    }
                }
            } else if (op == OP_MOD) {
                if (rc && rv == 1 && !has_side_effect(l)) return make_int_like(0, e->ty, e->line, e->col);
                if (rc && rv > 1 && !e->ty->is_signed && same_lr_ty) {
                    int sh = exact_log2_u64((uint64_t)rv);
                    if (sh > 0) {
                        e->u.bin.op = OP_BIT_AND;
                        e->u.bin.r = make_int_like(rv - 1, r->ty, r->line, r->col);
                        return e;
                    }
                }
            } else if (op == OP_BIT_AND) {
                if (rc && rv == 0 && !has_side_effect(l)) return make_int_like(0, e->ty, e->line, e->col);
                if (lc && lv == 0 && !has_side_effect(r)) return make_int_like(0, e->ty, e->line, e->col);
                if (same_pure_expr(l, r) && same_lr_ty) return l;
            } else if (op == OP_BIT_OR) {
                if (rc && rv == 0 && same_lr_ty) return l;
                if (lc && lv == 0 && same_rl_ty) return r;
                if (same_pure_expr(l, r) && same_lr_ty) return l;
            } else if (op == OP_BIT_XOR) {
                if (rc && rv == 0 && same_lr_ty) return l;
                if (lc && lv == 0 && same_rl_ty) return r;
                if (same_pure_expr(l, r)) return make_int_like(0, e->ty, e->line, e->col);
            } else if (op == OP_SHL || op == OP_SHR) {
                if (rc && rv == 0 && same_lr_ty) return l;
            }
        }
        return e;
    }
    case NK_TERNARY: {
        e->u.ternary.cond = opt_expr(e->u.ternary.cond, level);
        e->u.ternary.then_ = opt_expr(e->u.ternary.then_, level);
        e->u.ternary.else_ = opt_expr(e->u.ternary.else_, level);
        int64_t cv;
        if (is_int_const(e->u.ternary.cond, &cv)) {
            Expr* chosen = cv ? e->u.ternary.then_ : e->u.ternary.else_;
            if (chosen && e->ty && chosen->ty && chosen->ty->kind == e->ty->kind &&
                chosen->ty->size == e->ty->size && chosen->ty->is_signed == e->ty->is_signed) {
                return chosen;
            }
            if (chosen && e->ty) {
                Expr* cast = ast_calloc(1, sizeof(Expr));
                cast->kind = NK_CAST;
                cast->line = e->line;
                cast->col = e->col;
                cast->ty = e->ty;
                cast->cast_ty = e->ty;
                cast->u.sizeof_e.e = chosen;
                return opt_expr(cast, level);
            }
        }
        return e;
    }
    case NK_CALL:
        e->u.call.fn = opt_expr(e->u.call.fn, level);
        for (int i = 0; i < e->u.call.n_args; i++)
            e->u.call.args[i] = opt_expr(e->u.call.args[i], level);
        if (level >= 3) {
            Expr* inlined = try_inline_call(e, level);
            if (inlined) return inlined;
        }
        return e;
    case NK_INDEX:
        e->u.index.base = opt_expr(e->u.index.base, level);
        e->u.index.index = opt_expr(e->u.index.index, level);
        return e;
    case NK_FIELD:
        e->u.field.base = opt_expr(e->u.field.base, level);
        return e;
    case NK_INIT_LIST:
        for (int i = 0; i < e->u.init.n; i++)
            e->u.init.items[i].value = opt_expr(e->u.init.items[i].value, level);
        return e;
    case NK_COMPOUND:
        e->u.compound.init = opt_expr(e->u.compound.init, level);
        return e;
    case NK_CREAL:
    case NK_CIMAG:
        e->u.cpart.e = opt_expr(e->u.cpart.e, level);
        return e;
    case NK_STMT_EXPR: {
        Stmt* blk = e->u.stmt_expr.block;
        if (blk && blk->kind == SK_BLOCK && blk->u.block.n > 0) {
            int last_i = blk->u.block.n - 1;
            for (int i = 0; i < last_i; i++)
                blk->u.block.stmts[i] = opt_stmt(blk->u.block.stmts[i], level);
            Stmt* last = blk->u.block.stmts[last_i];
            if (last && last->kind == SK_EXPR_STMT)
                last->u.expr.expr = opt_expr(last->u.expr.expr, level);
            else if (last)
                blk->u.block.stmts[last_i] = opt_stmt(last, level);
        }
        return e;
    }
    default:
        return e;
    }
}

static bool stmt_has_target(Stmt* s) {
    if (!s) return false;
    switch (s->kind) {
    case SK_LABEL:
    case SK_CASE:
        return true;
    case SK_BLOCK:
        for (int i = 0; i < s->u.block.n; i++)
            if (stmt_has_target(s->u.block.stmts[i])) return true;
        return false;
    case SK_IF:
        return stmt_has_target(s->u.if_.then) || stmt_has_target(s->u.if_.else_);
    case SK_WHILE:
        return stmt_has_target(s->u.while_.body);
    case SK_DO:
        return stmt_has_target(s->u.do_.body);
    case SK_FOR:
        return stmt_has_target(s->u.for_.init_stmt) || stmt_has_target(s->u.for_.body);
    case SK_SWITCH:
        for (int i = 0; i < s->u.switch_.n_body; i++)
            if (stmt_has_target(s->u.switch_.body[i])) return true;
        return false;
    default:
        return false;
    }
}

static Stmt* make_empty_block(int line, int col) {
    Stmt* b = ast_calloc(1, sizeof(Stmt));
    b->kind = SK_BLOCK;
    b->line = line;
    b->col = col;
    return b;
}

static Stmt* opt_stmt(Stmt* s, int level) {
    if (!s) return NULL;
    switch (s->kind) {
    case SK_EXPR_STMT:
        s->u.expr.expr = opt_expr(s->u.expr.expr, level);
        if (s->u.expr.expr && !has_side_effect(s->u.expr.expr))
            return make_empty_block(s->line, s->col);
        return s;
    case SK_DECL:
        if (s->u.decl.init) s->u.decl.init = opt_expr(s->u.decl.init, level);
        return s;
    case SK_BLOCK: {
        int out = 0;
        bool dead = false;
        for (int i = 0; i < s->u.block.n; i++) {
            Stmt* sub = s->u.block.stmts[i];
            if (dead) {
                if (stmt_has_target(sub)) dead = false;
                else continue;
            }
            sub = opt_stmt(sub, level);
            if (!sub) continue;
            if (sub->kind == SK_BLOCK && sub->u.block.n == 0) continue;
            s->u.block.stmts[out++] = sub;
            if (level >= 1 && (sub->kind == SK_RETURN || sub->kind == SK_BREAK ||
                               sub->kind == SK_CONTINUE || sub->kind == SK_GOTO)) {
                dead = true;
            }
        }
        s->u.block.n = out;
        return s;
    }
    case SK_IF: {
        s->u.if_.cond = opt_expr(s->u.if_.cond, level);
        s->u.if_.then = opt_stmt(s->u.if_.then, level);
        if (s->u.if_.else_) s->u.if_.else_ = opt_stmt(s->u.if_.else_, level);
        int64_t cv;
        if (is_int_const(s->u.if_.cond, &cv)) {
            if (cv && !stmt_has_target(s->u.if_.else_))
                return s->u.if_.then ? s->u.if_.then : make_empty_block(s->line, s->col);
            if (!cv && !stmt_has_target(s->u.if_.then))
                return s->u.if_.else_ ? s->u.if_.else_ : make_empty_block(s->line, s->col);
        }
        return s;
    }
    case SK_WHILE: {
        s->u.while_.cond = opt_expr(s->u.while_.cond, level);
        s->u.while_.body = opt_stmt(s->u.while_.body, level);
        int64_t cv;
        if (is_int_const(s->u.while_.cond, &cv) && cv == 0 && !stmt_has_target(s->u.while_.body))
            return make_empty_block(s->line, s->col);
        return s;
    }
    case SK_DO:
        s->u.do_.body = opt_stmt(s->u.do_.body, level);
        s->u.do_.cond = opt_expr(s->u.do_.cond, level);
        return s;
    case SK_FOR:
        if (s->u.for_.init_stmt) s->u.for_.init_stmt = opt_stmt(s->u.for_.init_stmt, level);
        if (s->u.for_.cond) s->u.for_.cond = opt_expr(s->u.for_.cond, level);
        if (s->u.for_.post) s->u.for_.post = opt_expr(s->u.for_.post, level);
        s->u.for_.body = opt_stmt(s->u.for_.body, level);
        return s;
    case SK_SWITCH:
        s->u.switch_.cond = opt_expr(s->u.switch_.cond, level);
        for (int i = 0; i < s->u.switch_.n_body; i++)
            s->u.switch_.body[i] = opt_stmt(s->u.switch_.body[i], level);
        return s;
    case SK_CASE:
        for (int i = 0; i < s->u.case_.n_body; i++)
            s->u.case_.body[i] = opt_stmt(s->u.case_.body[i], level);
        return s;
    case SK_RETURN:
        if (s->u.return_.expr) s->u.return_.expr = opt_expr(s->u.return_.expr, level);
        return s;
    default:
        return s;
    }
}

void optimize_program(Program* prog, int level);

/* ================= Helpers for TCO & LICM ================= */

static bool is_opt_int_type(Type* t) {
    if (!t || !is_plain_int_type(t)) return false;
    if (t->kind == T_BOOL || t->kind == T_BITINT || t->is_atomic || is_volatile_type(t))
        return false;
    return t->size >= 1 && t->size <= 8;
}

static bool same_int_type(Type* a, Type* b) {
    if (!a || !b) return false;
    return a->kind == b->kind && a->size == b->size && a->is_signed == b->is_signed &&
           a->is_atomic == b->is_atomic &&
           (a->qualifiers & QUAL_VOLATILE) == (b->qualifiers & QUAL_VOLATILE);
}

static bool is_tco_param_type(Type* t) {
    if (!t || t->is_atomic || is_volatile_type(t)) return false;
    if (is_opt_int_type(t)) return true;
    return t->kind == T_POINTER;
}

static bool same_scalar_type(Type* a, Type* b) {
    if (!a || !b) return false;
    if (a->kind == T_POINTER && b->kind == T_POINTER) return true;
    return same_int_type(a, b);
}

static Expr* make_ident_expr(const char* name, int var_slot, Type* ty, int line, int col) {
    Expr* e = ast_calloc(1, sizeof(Expr));
    e->kind = NK_IDENT;
    e->line = line;
    e->col = col;
    e->ty = ty;
    e->var_slot = var_slot;
    e->u.ident.name = (char*)name;
    return e;
}

static Expr* make_bin_expr(Op op, Expr* l, Expr* r, Type* ty, int line, int col) {
    Expr* e = ast_calloc(1, sizeof(Expr));
    e->kind = NK_BIN;
    e->line = line;
    e->col = col;
    e->ty = ty;
    e->u.bin.op = op;
    e->u.bin.l = l;
    e->u.bin.r = r;
    e->u.bin.arithmetic_ty = ty;
    return e;
}

static Expr* make_cast_expr(Type* ty, Expr* inner, int line, int col) {
    Expr* e = ast_calloc(1, sizeof(Expr));
    e->kind = NK_CAST;
    e->line = line;
    e->col = col;
    e->ty = ty;
    e->cast_ty = ty;
    e->u.sizeof_e.e = inner;
    return e;
}

static Stmt* make_expr_stmt(Expr* e) {
    Stmt* s = ast_calloc(1, sizeof(Stmt));
    s->kind = SK_EXPR_STMT;
    s->line = e->line;
    s->col = e->col;
    s->u.expr.expr = e;
    return s;
}

static Stmt* make_decl_stmt(const char* name, int var_slot, Type* ty, Expr* init, int line, int col) {
    Stmt* s = ast_calloc(1, sizeof(Stmt));
    s->kind = SK_DECL;
    s->line = line;
    s->col = col;
    s->u.decl.ty = ty;
    s->u.decl.name = (char*)name;
    s->u.decl.init = init;
    s->u.decl.var_slot = var_slot;
    return s;
}

static Stmt* make_block_stmt(Stmt** stmts, int n, int line, int col) {
    Stmt* b = ast_calloc(1, sizeof(Stmt));
    b->kind = SK_BLOCK;
    b->line = line;
    b->col = col;
    b->u.block.stmts = stmts;
    b->u.block.n = n;
    return b;
}

static Stmt* make_return_stmt(Expr* e, int line, int col) {
    Stmt* s = ast_calloc(1, sizeof(Stmt));
    s->kind = SK_RETURN;
    s->line = line;
    s->col = col;
    s->u.return_.expr = e;
    return s;
}

static Stmt* make_continue_stmt(int line, int col) {
    Stmt* s = ast_calloc(1, sizeof(Stmt));
    s->kind = SK_CONTINUE;
    s->line = line;
    s->col = col;
    return s;
}

static bool can_clone_expr(Expr* e) {
    if (!e) return false;
    switch (e->kind) {
    case NK_INT:
    case NK_CHAR:
    case NK_BOOL:
    case NK_IDENT:
        return !is_volatile_type(e->ty);
    case NK_CAST:
        return can_clone_expr(e->u.sizeof_e.e);
    case NK_UNARY:
        if (e->u.un.op == OP_INC || e->u.un.op == OP_DEC ||
            e->u.un.op == OP_POSTINC || e->u.un.op == OP_POSTDEC ||
            e->u.un.op == OP_ADDR || e->u.un.op == OP_DEREF)
            return false;
        return can_clone_expr(e->u.un.e);
    case NK_BIN:
        if (e->u.bin.op >= OP_ASSIGN && e->u.bin.op <= OP_XOR_ASSIGN) return false;
        return can_clone_expr(e->u.bin.l) && can_clone_expr(e->u.bin.r);
    case NK_TERNARY:
        return can_clone_expr(e->u.ternary.cond) &&
               can_clone_expr(e->u.ternary.then_) &&
               can_clone_expr(e->u.ternary.else_);
    default:
        return false;
    }
}

static Expr* clone_expr(Expr* e) {
    if (!e) return NULL;
    Expr* c = ast_calloc(1, sizeof(Expr));
    *c = *e;
    switch (e->kind) {
    case NK_INT:
    case NK_CHAR:
    case NK_BOOL:
    case NK_IDENT:
        return c;
    case NK_CAST:
        c->u.sizeof_e.e = clone_expr(e->u.sizeof_e.e);
        return c;
    case NK_UNARY:
        c->u.un.e = clone_expr(e->u.un.e);
        return c;
    case NK_BIN:
        c->u.bin.l = clone_expr(e->u.bin.l);
        c->u.bin.r = clone_expr(e->u.bin.r);
        return c;
    case NK_TERNARY:
        c->u.ternary.cond = clone_expr(e->u.ternary.cond);
        c->u.ternary.then_ = clone_expr(e->u.ternary.then_);
        c->u.ternary.else_ = clone_expr(e->u.ternary.else_);
        return c;
    default:
        return NULL;
    }
}

static bool is_special_barrier_call(const char* name) {
    if (!name) return false;
    return strcmp(name, "alloca") == 0 ||
           strcmp(name, "__builtin_alloca") == 0 ||
           strcmp(name, "setjmp") == 0 ||
           strcmp(name, "_setjmp") == 0 ||
           strcmp(name, "sigsetjmp") == 0 ||
           strcmp(name, "__sigsetjmp") == 0 ||
           strcmp(name, "vfork") == 0;
}

static int addr_taken_root_slot(Expr* e) {
    while (e) {
        if (e->kind == NK_IDENT) return e->var_slot;
        if (e->kind == NK_FIELD) {
            if (!e->u.field.base || !e->u.field.base->ty ||
                e->u.field.base->ty->kind == T_POINTER)
                return 0;
            e = e->u.field.base;
            continue;
        }
        if (e->kind == NK_INDEX) {
            if (!e->u.index.base || !e->u.index.base->ty ||
                e->u.index.base->ty->kind != T_ARRAY)
                return 0;
            e = e->u.index.base;
            continue;
        }
        return 0;
    }
    return 0;
}

/* ================= 1. Tail-Recursion & Associative-Accumulator TCO ================= */

static bool is_assoc_acc_op(Op op) {
    return op == OP_ADD || op == OP_MUL || op == OP_BIT_OR ||
           op == OP_BIT_XOR || op == OP_BIT_AND;
}

static Op assoc_compound_op(Op op) {
    switch (op) {
    case OP_ADD:     return OP_ADD_ASSIGN;
    case OP_MUL:     return OP_MUL_ASSIGN;
    case OP_BIT_OR:  return OP_OR_ASSIGN;
    case OP_BIT_XOR: return OP_XOR_ASSIGN;
    case OP_BIT_AND: return OP_AND_ASSIGN;
    default:         return OP_ASSIGN;
    }
}

static int64_t assoc_identity(Op op) {
    switch (op) {
    case OP_MUL:     return 1;
    case OP_BIT_AND: return -1;
    default:         return 0;
    }
}

static bool is_self_call(Expr* e, const FuncDef* fd) {
    if (!e || e->kind != NK_CALL || !fd || !fd->name) return false;
    Expr* fn = e->u.call.fn;
    if (!fn || fn->kind != NK_IDENT || fn->var_slot != 0 || !fn->u.ident.name) return false;
    if (strcmp(fn->u.ident.name, fd->name) != 0) return false;
    return e->u.call.n_args == fd->n_params;
}

static bool expr_has_self_call(Expr* e, const FuncDef* fd) {
    if (!e) return false;
    if (is_self_call(e, fd)) return true;
    switch (e->kind) {
    case NK_CAST:
    case NK_SIZEOF:
        return expr_has_self_call(e->u.sizeof_e.e, fd);
    case NK_UNARY:
        return expr_has_self_call(e->u.un.e, fd);
    case NK_BIN:
        return expr_has_self_call(e->u.bin.l, fd) || expr_has_self_call(e->u.bin.r, fd);
    case NK_TERNARY:
        return expr_has_self_call(e->u.ternary.cond, fd) ||
               expr_has_self_call(e->u.ternary.then_, fd) ||
               expr_has_self_call(e->u.ternary.else_, fd);
    case NK_CALL:
        if (expr_has_self_call(e->u.call.fn, fd)) return true;
        for (int i = 0; i < e->u.call.n_args; i++)
            if (expr_has_self_call(e->u.call.args[i], fd)) return true;
        return false;
    case NK_INDEX:
        return expr_has_self_call(e->u.index.base, fd) ||
               expr_has_self_call(e->u.index.index, fd);
    case NK_FIELD:
        return expr_has_self_call(e->u.field.base, fd);
    case NK_INIT_LIST:
        for (int i = 0; i < e->u.init.n; i++)
            if (expr_has_self_call(e->u.init.items[i].value, fd)) return true;
        return false;
    case NK_COMPOUND:
        return expr_has_self_call(e->u.compound.init, fd);
    case NK_CREAL:
    case NK_CIMAG:
        return expr_has_self_call(e->u.cpart.e, fd);
    default:
        return false;
    }
}

static bool is_param_slot(const FuncDef* fd, int slot) {
    if (slot <= 0) return false;
    for (int i = 0; i < fd->n_params; i++)
        if (fd->param_slots[i] == slot) return true;
    return false;
}

static bool expr_modifies_param(Expr* e, const FuncDef* fd) {
    if (!e) return false;
    switch (e->kind) {
    case NK_CAST:
    case NK_SIZEOF:
        return expr_modifies_param(e->u.sizeof_e.e, fd);
    case NK_UNARY:
        if ((e->u.un.op == OP_INC || e->u.un.op == OP_DEC ||
             e->u.un.op == OP_POSTINC || e->u.un.op == OP_POSTDEC) &&
            e->u.un.e && e->u.un.e->kind == NK_IDENT &&
            is_param_slot(fd, e->u.un.e->var_slot))
            return true;
        return expr_modifies_param(e->u.un.e, fd);
    case NK_BIN:
        if (e->u.bin.op >= OP_ASSIGN && e->u.bin.op <= OP_XOR_ASSIGN &&
            e->u.bin.l && e->u.bin.l->kind == NK_IDENT &&
            is_param_slot(fd, e->u.bin.l->var_slot))
            return true;
        return expr_modifies_param(e->u.bin.l, fd) ||
               expr_modifies_param(e->u.bin.r, fd);
    case NK_TERNARY:
        return expr_modifies_param(e->u.ternary.cond, fd) ||
               expr_modifies_param(e->u.ternary.then_, fd) ||
               expr_modifies_param(e->u.ternary.else_, fd);
    case NK_CALL:
        if (expr_modifies_param(e->u.call.fn, fd)) return true;
        for (int i = 0; i < e->u.call.n_args; i++)
            if (expr_modifies_param(e->u.call.args[i], fd)) return true;
        return false;
    case NK_INDEX:
        return expr_modifies_param(e->u.index.base, fd) ||
               expr_modifies_param(e->u.index.index, fd);
    case NK_FIELD:
        return expr_modifies_param(e->u.field.base, fd);
    default:
        return false;
    }
}

static bool match_tail_return(Expr* ret_e, const FuncDef* fd,
                              Expr** out_call, Expr** out_acc_rhs, Op* out_acc_op) {
    if (!ret_e || !fd) return false;
    if (is_self_call(ret_e, fd)) {
        if (!same_scalar_type(ret_e->ty, fd->ret_ty)) return false;
        *out_call = ret_e;
        *out_acc_rhs = NULL;
        return true;
    }
    if (ret_e->kind == NK_BIN && is_assoc_acc_op(ret_e->u.bin.op) &&
        is_opt_int_type(fd->ret_ty)) {
        Expr* l = ret_e->u.bin.l;
        Expr* r = ret_e->u.bin.r;
        if (!l || !r ||
            !is_opt_int_type(ret_e->ty) || !is_opt_int_type(l->ty) || !is_opt_int_type(r->ty) ||
            !same_int_type(ret_e->ty, fd->ret_ty) ||
            !same_int_type(l->ty, fd->ret_ty) ||
            !same_int_type(r->ty, fd->ret_ty))
            return false;
        /* Prefer tail-looping on the right operand (e.g. in fib(n-1)+fib(n-2), loop on n-2). */
        if (is_self_call(r, fd) && !expr_modifies_param(l, fd)) {
            *out_call = r;
            *out_acc_rhs = l;
            *out_acc_op = ret_e->u.bin.op;
            return true;
        }
        if (is_self_call(l, fd) && !expr_modifies_param(r, fd)) {
            *out_call = l;
            *out_acc_rhs = r;
            *out_acc_op = ret_e->u.bin.op;
            return true;
        }
    }
    return false;
}

typedef struct {
    const FuncDef* fd;
    bool bad;
    int n_pure_tail;
    int n_acc_tail;
    bool has_acc_op;
    Op acc_op;
    bool has_null_return;
} TcoScan;

static void tco_scan_expr(TcoScan* ts, Expr* e) {
    if (!e || ts->bad) return;
    switch (e->kind) {
    case NK_ASM:
    case NK_VA_START:
    case NK_VA_ARG:
    case NK_STMT_EXPR:
        ts->bad = true;
        return;
    case NK_CALL:
        if (e->u.call.fn && e->u.call.fn->kind == NK_IDENT &&
            is_special_barrier_call(e->u.call.fn->u.ident.name)) {
            ts->bad = true;
            return;
        }
        tco_scan_expr(ts, e->u.call.fn);
        for (int i = 0; i < e->u.call.n_args; i++)
            tco_scan_expr(ts, e->u.call.args[i]);
        return;
    case NK_UNARY:
        if (e->u.un.op == OP_ADDR) {
            int slot = addr_taken_root_slot(e->u.un.e);
            if (is_param_slot(ts->fd, slot)) {
                ts->bad = true;
                return;
            }
        }
        tco_scan_expr(ts, e->u.un.e);
        return;
    case NK_BIN:
        tco_scan_expr(ts, e->u.bin.l);
        tco_scan_expr(ts, e->u.bin.r);
        return;
    case NK_TERNARY:
        tco_scan_expr(ts, e->u.ternary.cond);
        tco_scan_expr(ts, e->u.ternary.then_);
        tco_scan_expr(ts, e->u.ternary.else_);
        return;
    case NK_CAST:
    case NK_SIZEOF:
        tco_scan_expr(ts, e->u.sizeof_e.e);
        return;
    case NK_INDEX:
        tco_scan_expr(ts, e->u.index.base);
        tco_scan_expr(ts, e->u.index.index);
        return;
    case NK_FIELD:
        tco_scan_expr(ts, e->u.field.base);
        return;
    case NK_INIT_LIST:
        for (int i = 0; i < e->u.init.n; i++)
            tco_scan_expr(ts, e->u.init.items[i].value);
        return;
    case NK_COMPOUND:
        tco_scan_expr(ts, e->u.compound.init);
        return;
    case NK_CREAL:
    case NK_CIMAG:
        tco_scan_expr(ts, e->u.cpart.e);
        return;
    case NK_ATOMICRMW:
        ts->bad = true;
        return;
    case NK_BUILTIN1:
        tco_scan_expr(ts, e->u.builtin1.arg);
        return;
    default:
        return;
    }
}

static void tco_scan_stmt(TcoScan* ts, Stmt* s, int inner_depth) {
    if (!s || ts->bad) return;
    switch (s->kind) {
    case SK_LABEL:
    case SK_GOTO:
        ts->bad = true;
        return;
    case SK_DECL:
        if (s->u.decl.vla_stack_slot > 0 || s->u.decl.variably_modified) {
            ts->bad = true;
            return;
        }
        tco_scan_expr(ts, s->u.decl.init);
        return;
    case SK_EXPR_STMT:
        tco_scan_expr(ts, s->u.expr.expr);
        return;
    case SK_BLOCK:
        for (int i = 0; i < s->u.block.n; i++)
            tco_scan_stmt(ts, s->u.block.stmts[i], inner_depth);
        return;
    case SK_IF:
        tco_scan_expr(ts, s->u.if_.cond);
        tco_scan_stmt(ts, s->u.if_.then, inner_depth);
        tco_scan_stmt(ts, s->u.if_.else_, inner_depth);
        return;
    case SK_WHILE:
        tco_scan_expr(ts, s->u.while_.cond);
        tco_scan_stmt(ts, s->u.while_.body, inner_depth + 1);
        return;
    case SK_DO:
        tco_scan_stmt(ts, s->u.do_.body, inner_depth + 1);
        tco_scan_expr(ts, s->u.do_.cond);
        return;
    case SK_FOR:
        tco_scan_stmt(ts, s->u.for_.init_stmt, inner_depth + 1);
        tco_scan_expr(ts, s->u.for_.cond);
        tco_scan_expr(ts, s->u.for_.post);
        tco_scan_stmt(ts, s->u.for_.body, inner_depth + 1);
        return;
    case SK_SWITCH:
        tco_scan_expr(ts, s->u.switch_.cond);
        for (int i = 0; i < s->u.switch_.n_body; i++)
            tco_scan_stmt(ts, s->u.switch_.body[i], inner_depth + 1);
        return;
    case SK_CASE:
        for (int i = 0; i < s->u.case_.n_body; i++)
            tco_scan_stmt(ts, s->u.case_.body[i], inner_depth + 1);
        return;
    case SK_RETURN: {
        Expr* re = s->u.return_.expr;
        if (!re) {
            ts->has_null_return = true;
            return;
        }
        tco_scan_expr(ts, re);
        if (ts->bad || inner_depth > 0) return;
        Expr* call = NULL;
        Expr* acc_rhs = NULL;
        Op aop = OP_ADD;
        if (match_tail_return(re, ts->fd, &call, &acc_rhs, &aop)) {
            if (!acc_rhs) {
                ts->n_pure_tail++;
            } else {
                if (!ts->has_acc_op) {
                    ts->has_acc_op = true;
                    ts->acc_op = aop;
                } else if (ts->acc_op != aop) {
                    ts->bad = true;
                    return;
                }
                ts->n_acc_tail++;
            }
        }
        return;
    }
    default:
        return;
    }
}

static Stmt* unwrap_single_return(Stmt* s) {
    if (!s) return NULL;
    if (s->kind == SK_RETURN) return s;
    if (s->kind == SK_BLOCK && s->u.block.n == 1 &&
        s->u.block.stmts[0] && s->u.block.stmts[0]->kind == SK_RETURN)
        return s->u.block.stmts[0];
    return NULL;
}

static bool stmt_always_exits(Stmt* s) {
    if (!s) return false;
    switch (s->kind) {
    case SK_RETURN:
    case SK_CONTINUE:
    case SK_BREAK:
    case SK_GOTO:
        return true;
    case SK_BLOCK:
        if (s->u.block.n <= 0) return false;
        return stmt_always_exits(s->u.block.stmts[s->u.block.n - 1]);
    case SK_IF:
        return s->u.if_.else_ &&
               stmt_always_exits(s->u.if_.then) &&
               stmt_always_exits(s->u.if_.else_);
    default:
        return false;
    }
}

typedef struct {
    FuncDef* fd;
    bool use_acc;
    Op acc_op;
    int acc_slot;
    int tmp_slots[16];
} TcoCtx;

static Expr* wrap_with_acc(TcoCtx* ctx, Expr* e, int line, int col) {
    if (!same_int_type(e->ty, ctx->fd->ret_ty))
        e = make_cast_expr(ctx->fd->ret_ty, e, line, col);
    Expr* acc = make_ident_expr("__tco_acc", ctx->acc_slot, ctx->fd->ret_ty, line, col);
    return make_bin_expr(ctx->acc_op, acc, e, ctx->fd->ret_ty, line, col);
}

static Stmt* build_tail_step(TcoCtx* ctx, Expr* call, Expr* acc_rhs,
                             bool emit_continue, int line, int col) {
    FuncDef* fd = ctx->fd;
    int np = fd->n_params;
    int changed[16];
    int n_changed = 0;
    for (int i = 0; i < np; i++) {
        Expr* arg = call->u.call.args[i];
        if (arg->kind == NK_IDENT && arg->var_slot == fd->param_slots[i]) {
            changed[i] = 0;
        } else {
            changed[i] = 1;
            n_changed++;
        }
    }

    int cap = 1 + n_changed * 2 + (emit_continue ? 1 : 0);
    Stmt** out = ast_calloc((size_t)(cap > 0 ? cap : 1), sizeof(Stmt*));
    int n = 0;

    if (acc_rhs) {
        Expr* acc_lhs = make_ident_expr("__tco_acc", ctx->acc_slot, fd->ret_ty, line, col);
        Expr* upd = make_bin_expr(assoc_compound_op(ctx->acc_op), acc_lhs, acc_rhs,
                                  fd->ret_ty, line, col);
        out[n++] = make_expr_stmt(upd);
    }

    if (n_changed == 1) {
        for (int i = 0; i < np; i++) {
            if (!changed[i]) continue;
            Expr* arg = call->u.call.args[i];
            Type* pty = fd->param_types[i];
            Expr* lhs = make_ident_expr(fd->param_names[i], fd->param_slots[i], pty, line, col);
            out[n++] = make_expr_stmt(make_bin_expr(OP_ASSIGN, lhs, arg, pty, line, col));
        }
    } else if (n_changed > 1) {
        for (int i = 0; i < np; i++) {
            if (!changed[i]) continue;
            Type* pty = fd->param_types[i];
            if (ctx->tmp_slots[i] == 0)
                ctx->tmp_slots[i] = sema_add_temp_local(fd, pty);
            Expr* lhs = make_ident_expr("__tco_p", ctx->tmp_slots[i], pty, line, col);
            out[n++] = make_expr_stmt(make_bin_expr(OP_ASSIGN, lhs, call->u.call.args[i], pty, line, col));
        }
        for (int i = 0; i < np; i++) {
            if (!changed[i]) continue;
            Type* pty = fd->param_types[i];
            Expr* lhs = make_ident_expr(fd->param_names[i], fd->param_slots[i], pty, line, col);
            Expr* rhs = make_ident_expr("__tco_p", ctx->tmp_slots[i], pty, line, col);
            out[n++] = make_expr_stmt(make_bin_expr(OP_ASSIGN, lhs, rhs, pty, line, col));
        }
    }

    if (emit_continue)
        out[n++] = make_continue_stmt(line, col);

    if (n == 1) return out[0];
    return make_block_stmt(out, n, line, col);
}

static Stmt* tco_rewrite_stmt(TcoCtx* ctx, Stmt* s, int inner_depth) {
    if (!s) return NULL;
    switch (s->kind) {
    case SK_BLOCK:
        for (int i = 0; i < s->u.block.n; i++)
            s->u.block.stmts[i] = tco_rewrite_stmt(ctx, s->u.block.stmts[i], inner_depth);
        return s;
    case SK_IF:
        s->u.if_.then = tco_rewrite_stmt(ctx, s->u.if_.then, inner_depth);
        if (s->u.if_.else_)
            s->u.if_.else_ = tco_rewrite_stmt(ctx, s->u.if_.else_, inner_depth);
        return s;
    case SK_WHILE:
        s->u.while_.body = tco_rewrite_stmt(ctx, s->u.while_.body, inner_depth + 1);
        return s;
    case SK_DO:
        s->u.do_.body = tco_rewrite_stmt(ctx, s->u.do_.body, inner_depth + 1);
        return s;
    case SK_FOR:
        s->u.for_.body = tco_rewrite_stmt(ctx, s->u.for_.body, inner_depth + 1);
        return s;
    case SK_SWITCH:
        for (int i = 0; i < s->u.switch_.n_body; i++)
            s->u.switch_.body[i] = tco_rewrite_stmt(ctx, s->u.switch_.body[i], inner_depth + 1);
        return s;
    case SK_CASE:
        for (int i = 0; i < s->u.case_.n_body; i++)
            s->u.case_.body[i] = tco_rewrite_stmt(ctx, s->u.case_.body[i], inner_depth + 1);
        return s;
    case SK_RETURN: {
        Expr* re = s->u.return_.expr;
        if (!re) return s;
        if (inner_depth == 0) {
            Expr* call = NULL;
            Expr* acc_rhs = NULL;
            Op aop = OP_ADD;
            if (match_tail_return(re, ctx->fd, &call, &acc_rhs, &aop)) {
                return build_tail_step(ctx, call, acc_rhs, true, s->line, s->col);
            }
        }
        if (ctx->use_acc)
            s->u.return_.expr = wrap_with_acc(ctx, re, s->line, s->col);
        return s;
    }
    default:
        return s;
    }
}

static void strip_trailing_continue(Stmt* s) {
    if (!s || s->kind != SK_BLOCK || s->u.block.n <= 0) return;
    Stmt* last = s->u.block.stmts[s->u.block.n - 1];
    if (!last) return;
    if (last->kind == SK_CONTINUE) {
        s->u.block.n--;
    } else if (last->kind == SK_BLOCK && last->u.block.n > 0 &&
               last->u.block.stmts[last->u.block.n - 1] &&
               last->u.block.stmts[last->u.block.n - 1]->kind == SK_CONTINUE) {
        last->u.block.n--;
    }
}

static Expr* make_cond_true(int line, int col) {
    Type* ty = ast_calloc(1, sizeof(Type));
    ty->kind = T_INT;
    ty->size = 4;
    ty->is_signed = true;
    return make_int_like(1, ty, line, col);
}

static bool try_tco_func(FuncDef* fd) {
    if (!fd || !fd->is_definition || fd->variadic || !fd->body ||
        fd->body->kind != SK_BLOCK || fd->body->u.block.n <= 0)
        return false;
    if (fd->n_params <= 0 || fd->n_params > 16 || !fd->param_slots)
        return false;
    if (!is_tco_param_type(fd->ret_ty))
        return false;
    for (int i = 0; i < fd->n_params; i++) {
        if (fd->param_slots[i] <= 0 || !is_tco_param_type(fd->param_types[i]))
            return false;
    }

    TcoScan ts;
    memset(&ts, 0, sizeof(ts));
    ts.fd = fd;
    tco_scan_stmt(&ts, fd->body, 0);
    if (ts.bad) return false;
    if (ts.n_pure_tail == 0 && ts.n_acc_tail == 0) return false;

    bool use_acc = (ts.n_acc_tail > 0);
    if (use_acc) {
        if (!is_opt_int_type(fd->ret_ty) || ts.has_null_return) return false;
        for (int i = 0; i < fd->n_params; i++) {
            /* All params are already checked by is_tco_param_type (plain int or ptr). */
        }
    }

    TcoCtx ctx;
    memset(&ctx, 0, sizeof(ctx));
    ctx.fd = fd;
    ctx.use_acc = use_acc;
    ctx.acc_op = ts.acc_op;

    if (use_acc) {
        ctx.acc_slot = sema_add_temp_local(fd, fd->ret_ty);
        if (ctx.acc_slot <= 0) return false;
    }

    Stmt** stmts = fd->body->u.block.stmts;
    int n_stmts = fd->body->u.block.n;

    /* Check if stmts[0] is a pure base-case guard: if (cond) return base; */
    bool has_guard = false;
    Expr* guard_cond = NULL;
    Expr* guard_base = NULL;
    Stmt* guard_stmt = NULL;
    if (stmts[0] && stmts[0]->kind == SK_IF && !stmts[0]->u.if_.else_) {
        Stmt* rs = unwrap_single_return(stmts[0]->u.if_.then);
        if (rs && rs->u.return_.expr &&
            !expr_has_self_call(stmts[0]->u.if_.cond, fd) &&
            !expr_has_self_call(rs->u.return_.expr, fd)) {
            has_guard = true;
            guard_stmt = stmts[0];
            guard_cond = stmts[0]->u.if_.cond;
            guard_base = rs->u.return_.expr;
        }
    }

    /* Fast path for 2-statement guard + tail-return (e.g. fib, fact):
     *   if (cond) return base;
     *   T __tco_acc = id;
     *   do { <step without continue> } while (!(cond));
     *   return __tco_acc OP base;
     */
    if (use_acc && has_guard && n_stmts == 2 &&
        stmts[1] && stmts[1]->kind == SK_RETURN && stmts[1]->u.return_.expr &&
        !has_side_effect(guard_cond) && can_clone_expr(guard_cond) &&
        !has_side_effect(guard_base) && can_clone_expr(guard_base)) {
        Expr* call = NULL;
        Expr* acc_rhs = NULL;
        Op aop = OP_ADD;
        if (match_tail_return(stmts[1]->u.return_.expr, fd, &call, &acc_rhs, &aop) &&
            acc_rhs) {
            Expr* cond_clone = clone_expr(guard_cond);
            Expr* base_clone = clone_expr(guard_base);
            if (cond_clone && base_clone) {
                Stmt* step = build_tail_step(&ctx, call, acc_rhs, false,
                                             stmts[1]->line, stmts[1]->col);
                Expr* not_cond = ast_calloc(1, sizeof(Expr));
                not_cond->kind = NK_UNARY;
                not_cond->line = guard_cond->line;
                not_cond->col = guard_cond->col;
                not_cond->ty = guard_cond->ty;
                not_cond->u.un.op = OP_NOT;
                not_cond->u.un.e = cond_clone;

                Stmt* loop = ast_calloc(1, sizeof(Stmt));
                loop->kind = SK_DO;
                loop->line = stmts[1]->line;
                loop->col = stmts[1]->col;
                loop->u.do_.body = step;
                loop->u.do_.cond = not_cond;

                Expr* init_e = make_int_like(assoc_identity(ctx.acc_op), fd->ret_ty,
                                             fd->line, fd->col);
                Stmt* acc_decl = make_decl_stmt("__tco_acc", ctx.acc_slot, fd->ret_ty,
                                                init_e, fd->line, fd->col);
                Expr* ret_e = wrap_with_acc(&ctx, base_clone, guard_base->line, guard_base->col);
                Stmt* ret_s = make_return_stmt(ret_e, guard_base->line, guard_base->col);

                int n_out = 4;
                Stmt** out = ast_calloc((size_t)n_out, sizeof(Stmt*));
                out[0] = guard_stmt;
                out[1] = acc_decl;
                out[2] = loop;
                out[3] = ret_s;
                fd->body = make_block_stmt(out, n_out, fd->body->line, fd->body->col);
                return true;
            }
        }
    }

    /* General path: while (1) { ... } with optional pre-loop pure guard. */
    bool hoist_guard = use_acc && has_guard && n_stmts >= 2 &&
                       can_clone_expr(guard_cond) && can_clone_expr(guard_base) &&
                       !has_side_effect(guard_cond) && !has_side_effect(guard_base);

    Stmt* loop_body = fd->body;
    if (hoist_guard) {
        /* Rewrite guard inside loop so it exits with __tco_acc OP base. */
        Expr* cond_c = clone_expr(guard_cond);
        Expr* base_c = clone_expr(guard_base);
        Stmt* guard_in_loop = ast_calloc(1, sizeof(Stmt));
        guard_in_loop->kind = SK_IF;
        guard_in_loop->line = guard_stmt->line;
        guard_in_loop->col = guard_stmt->col;
        guard_in_loop->u.if_.cond = cond_c;
        guard_in_loop->u.if_.then = make_return_stmt(base_c, guard_base->line, guard_base->col);
        Stmt** new_stmts = ast_calloc((size_t)n_stmts, sizeof(Stmt*));
        new_stmts[0] = guard_in_loop;
        for (int i = 1; i < n_stmts; i++) new_stmts[i] = stmts[i];
        loop_body = make_block_stmt(new_stmts, n_stmts, fd->body->line, fd->body->col);
    }

    loop_body = tco_rewrite_stmt(&ctx, loop_body, 0);
    if (!stmt_always_exits(loop_body)) {
        Stmt** padded = ast_calloc((size_t)(loop_body->u.block.n + 1), sizeof(Stmt*));
        for (int i = 0; i < loop_body->u.block.n; i++)
            padded[i] = loop_body->u.block.stmts[i];
        Stmt* brk = ast_calloc(1, sizeof(Stmt));
        brk->kind = SK_BREAK;
        brk->line = fd->body->line;
        brk->col = fd->body->col;
        padded[loop_body->u.block.n] = brk;
        loop_body->u.block.stmts = padded;
        loop_body->u.block.n++;
    } else {
        strip_trailing_continue(loop_body);
    }

    Stmt* loop = ast_calloc(1, sizeof(Stmt));
    loop->kind = SK_WHILE;
    loop->line = fd->body->line;
    loop->col = fd->body->col;
    loop->u.while_.cond = make_cond_true(fd->line, fd->col);
    loop->u.while_.body = loop_body;

    int cap = 3;
    Stmt** out = ast_calloc((size_t)cap, sizeof(Stmt*));
    int n_out = 0;
    if (hoist_guard)
        out[n_out++] = guard_stmt;
    if (use_acc) {
        Expr* init_e = make_int_like(assoc_identity(ctx.acc_op), fd->ret_ty,
                                     fd->line, fd->col);
        out[n_out++] = make_decl_stmt("__tco_acc", ctx.acc_slot, fd->ret_ty,
                                      init_e, fd->line, fd->col);
    }
    out[n_out++] = loop;
    fd->body = make_block_stmt(out, n_out, fd->body->line, fd->body->col);
    return true;
}

/* ================= 2. Loop-Invariant Code Motion (LICM) ================= */

#define LICM_MAX_SLOTS 1024
#define LICM_MAX_HOIST 4

typedef struct {
    int slots[LICM_MAX_SLOTS];
    int n;
    bool full;
} SlotSet;

static void slotset_add(SlotSet* ss, int slot) {
    if (slot <= 0 || ss->full) return;
    for (int i = 0; i < ss->n; i++)
        if (ss->slots[i] == slot) return;
    if (ss->n >= LICM_MAX_SLOTS) { ss->full = true; return; }
    ss->slots[ss->n++] = slot;
}

static bool slotset_has(const SlotSet* ss, int slot) {
    if (slot <= 0) return false;
    if (ss->full) return true;
    for (int i = 0; i < ss->n; i++)
        if (ss->slots[i] == slot) return true;
    return false;
}

static bool licm_scan_func_expr(Expr* e, SlotSet* addr_taken) {
    if (!e) return true;
    switch (e->kind) {
    case NK_ASM:
        return false;
    case NK_CALL:
        if (e->u.call.fn && e->u.call.fn->kind == NK_IDENT &&
            is_special_barrier_call(e->u.call.fn->u.ident.name))
            return false;
        if (!licm_scan_func_expr(e->u.call.fn, addr_taken)) return false;
        for (int i = 0; i < e->u.call.n_args; i++)
            if (!licm_scan_func_expr(e->u.call.args[i], addr_taken)) return false;
        return true;
    case NK_UNARY:
        if (e->u.un.op == OP_ADDR) {
            int slot = addr_taken_root_slot(e->u.un.e);
            if (slot > 0) slotset_add(addr_taken, slot);
        }
        return licm_scan_func_expr(e->u.un.e, addr_taken);
    case NK_BIN:
        return licm_scan_func_expr(e->u.bin.l, addr_taken) &&
               licm_scan_func_expr(e->u.bin.r, addr_taken);
    case NK_TERNARY:
        return licm_scan_func_expr(e->u.ternary.cond, addr_taken) &&
               licm_scan_func_expr(e->u.ternary.then_, addr_taken) &&
               licm_scan_func_expr(e->u.ternary.else_, addr_taken);
    case NK_CAST:
    case NK_SIZEOF:
        return licm_scan_func_expr(e->u.sizeof_e.e, addr_taken);
    case NK_INDEX:
        return licm_scan_func_expr(e->u.index.base, addr_taken) &&
               licm_scan_func_expr(e->u.index.index, addr_taken);
    case NK_FIELD:
        return licm_scan_func_expr(e->u.field.base, addr_taken);
    case NK_INIT_LIST:
        for (int i = 0; i < e->u.init.n; i++)
            if (!licm_scan_func_expr(e->u.init.items[i].value, addr_taken)) return false;
        return true;
    case NK_COMPOUND:
        return licm_scan_func_expr(e->u.compound.init, addr_taken);
    case NK_CREAL:
    case NK_CIMAG:
        return licm_scan_func_expr(e->u.cpart.e, addr_taken);
    case NK_VA_START:
    case NK_VA_ARG:
        if (e->u.va.ap && e->u.va.ap->kind == NK_IDENT)
            slotset_add(addr_taken, e->u.va.ap->var_slot);
        return licm_scan_func_expr(e->u.va.ap, addr_taken);
    case NK_ATOMICRMW:
        if (e->u.armw.addr && e->u.armw.addr->kind == NK_IDENT)
            slotset_add(addr_taken, e->u.armw.addr->var_slot);
        if (e->u.armw.expected && e->u.armw.expected->kind == NK_IDENT)
            slotset_add(addr_taken, e->u.armw.expected->var_slot);
        return licm_scan_func_expr(e->u.armw.addr, addr_taken) &&
               licm_scan_func_expr(e->u.armw.val, addr_taken) &&
               licm_scan_func_expr(e->u.armw.expected, addr_taken);
    case NK_STMT_EXPR:
        return false;
    case NK_BUILTIN1:
        return licm_scan_func_expr(e->u.builtin1.arg, addr_taken);
    default:
        return true;
    }
}

static bool licm_scan_func_stmt(Stmt* s, SlotSet* addr_taken) {
    if (!s) return true;
    switch (s->kind) {
    case SK_EXPR_STMT:
        return licm_scan_func_expr(s->u.expr.expr, addr_taken);
    case SK_DECL:
        return licm_scan_func_expr(s->u.decl.init, addr_taken);
    case SK_BLOCK:
        for (int i = 0; i < s->u.block.n; i++)
            if (!licm_scan_func_stmt(s->u.block.stmts[i], addr_taken)) return false;
        return true;
    case SK_IF:
        return licm_scan_func_expr(s->u.if_.cond, addr_taken) &&
               licm_scan_func_stmt(s->u.if_.then, addr_taken) &&
               licm_scan_func_stmt(s->u.if_.else_, addr_taken);
    case SK_WHILE:
        return licm_scan_func_expr(s->u.while_.cond, addr_taken) &&
               licm_scan_func_stmt(s->u.while_.body, addr_taken);
    case SK_DO:
        return licm_scan_func_stmt(s->u.do_.body, addr_taken) &&
               licm_scan_func_expr(s->u.do_.cond, addr_taken);
    case SK_FOR:
        return licm_scan_func_stmt(s->u.for_.init_stmt, addr_taken) &&
               licm_scan_func_expr(s->u.for_.cond, addr_taken) &&
               licm_scan_func_expr(s->u.for_.post, addr_taken) &&
               licm_scan_func_stmt(s->u.for_.body, addr_taken);
    case SK_SWITCH:
        if (!licm_scan_func_expr(s->u.switch_.cond, addr_taken)) return false;
        for (int i = 0; i < s->u.switch_.n_body; i++)
            if (!licm_scan_func_stmt(s->u.switch_.body[i], addr_taken)) return false;
        return true;
    case SK_CASE:
        for (int i = 0; i < s->u.case_.n_body; i++)
            if (!licm_scan_func_stmt(s->u.case_.body[i], addr_taken)) return false;
        return true;
    case SK_RETURN:
        return licm_scan_func_expr(s->u.return_.expr, addr_taken);
    default:
        return true;
    }
}

static bool licm_collect_expr(Expr* e, SlotSet* mod) {
    if (!e) return true;
    switch (e->kind) {
    case NK_ASM:
    case NK_STMT_EXPR:
        return false;
    case NK_UNARY:
        if (e->u.un.op == OP_INC || e->u.un.op == OP_DEC ||
            e->u.un.op == OP_POSTINC || e->u.un.op == OP_POSTDEC) {
            int slot = addr_taken_root_slot(e->u.un.e);
            if (slot > 0) slotset_add(mod, slot);
        } else if (e->u.un.op == OP_ADDR) {
            int slot = addr_taken_root_slot(e->u.un.e);
            if (slot > 0) slotset_add(mod, slot);
        }
        return licm_collect_expr(e->u.un.e, mod);
    case NK_BIN:
        if (e->u.bin.op >= OP_ASSIGN && e->u.bin.op <= OP_XOR_ASSIGN) {
            int slot = addr_taken_root_slot(e->u.bin.l);
            if (slot > 0) slotset_add(mod, slot);
        }
        return licm_collect_expr(e->u.bin.l, mod) &&
               licm_collect_expr(e->u.bin.r, mod);
    case NK_TERNARY:
        return licm_collect_expr(e->u.ternary.cond, mod) &&
               licm_collect_expr(e->u.ternary.then_, mod) &&
               licm_collect_expr(e->u.ternary.else_, mod);
    case NK_CAST:
    case NK_SIZEOF:
        return licm_collect_expr(e->u.sizeof_e.e, mod);
    case NK_CALL:
        if (!licm_collect_expr(e->u.call.fn, mod)) return false;
        for (int i = 0; i < e->u.call.n_args; i++)
            if (!licm_collect_expr(e->u.call.args[i], mod)) return false;
        return true;
    case NK_INDEX:
        return licm_collect_expr(e->u.index.base, mod) &&
               licm_collect_expr(e->u.index.index, mod);
    case NK_FIELD:
        return licm_collect_expr(e->u.field.base, mod);
    case NK_INIT_LIST:
        for (int i = 0; i < e->u.init.n; i++)
            if (!licm_collect_expr(e->u.init.items[i].value, mod)) return false;
        return true;
    case NK_COMPOUND:
        return licm_collect_expr(e->u.compound.init, mod);
    case NK_CREAL:
    case NK_CIMAG:
        return licm_collect_expr(e->u.cpart.e, mod);
    case NK_ATOMICRMW: {
        int s1 = addr_taken_root_slot(e->u.armw.addr);
        int s2 = addr_taken_root_slot(e->u.armw.expected);
        if (s1 > 0) slotset_add(mod, s1);
        if (s2 > 0) slotset_add(mod, s2);
        return licm_collect_expr(e->u.armw.addr, mod) &&
               licm_collect_expr(e->u.armw.val, mod) &&
               licm_collect_expr(e->u.armw.expected, mod);
    }
    case NK_BUILTIN1:
        return licm_collect_expr(e->u.builtin1.arg, mod);
    default:
        return true;
    }
}

static bool licm_collect_stmt(Stmt* s, SlotSet* mod, SlotSet* decls) {
    if (!s) return true;
    switch (s->kind) {
    case SK_LABEL:
    case SK_GOTO:
        return false;
    case SK_DECL:
        if (s->u.decl.vla_stack_slot > 0 || s->u.decl.variably_modified)
            return false;
        if (s->u.decl.var_slot > 0) slotset_add(decls, s->u.decl.var_slot);
        return licm_collect_expr(s->u.decl.init, mod);
    case SK_EXPR_STMT:
        return licm_collect_expr(s->u.expr.expr, mod);
    case SK_BLOCK:
        for (int i = 0; i < s->u.block.n; i++)
            if (!licm_collect_stmt(s->u.block.stmts[i], mod, decls)) return false;
        return true;
    case SK_IF:
        return licm_collect_expr(s->u.if_.cond, mod) &&
               licm_collect_stmt(s->u.if_.then, mod, decls) &&
               licm_collect_stmt(s->u.if_.else_, mod, decls);
    case SK_WHILE:
        return licm_collect_expr(s->u.while_.cond, mod) &&
               licm_collect_stmt(s->u.while_.body, mod, decls);
    case SK_DO:
        return licm_collect_stmt(s->u.do_.body, mod, decls) &&
               licm_collect_expr(s->u.do_.cond, mod);
    case SK_FOR:
        return licm_collect_stmt(s->u.for_.init_stmt, mod, decls) &&
               licm_collect_expr(s->u.for_.cond, mod) &&
               licm_collect_expr(s->u.for_.post, mod) &&
               licm_collect_stmt(s->u.for_.body, mod, decls);
    case SK_SWITCH:
        if (!licm_collect_expr(s->u.switch_.cond, mod)) return false;
        for (int i = 0; i < s->u.switch_.n_body; i++)
            if (!licm_collect_stmt(s->u.switch_.body[i], mod, decls)) return false;
        return true;
    case SK_CASE:
        for (int i = 0; i < s->u.case_.n_body; i++)
            if (!licm_collect_stmt(s->u.case_.body[i], mod, decls)) return false;
        return true;
    case SK_RETURN:
        return licm_collect_expr(s->u.return_.expr, mod);
    default:
        return true;
    }
}

static bool same_inv_expr(Expr* a, Expr* b) {
    if (!a || !b || a->kind != b->kind) return false;
    switch (a->kind) {
    case NK_INT:   return a->u.int_v == b->u.int_v && same_int_type(a->ty, b->ty);
    case NK_CHAR:  return a->u.char_v == b->u.char_v && same_int_type(a->ty, b->ty);
    case NK_BOOL:  return true;
    case NK_IDENT: return a->var_slot > 0 && a->var_slot == b->var_slot;
    case NK_CAST:
        return same_int_type(a->ty, b->ty) &&
               same_inv_expr(a->u.sizeof_e.e, b->u.sizeof_e.e);
    case NK_BIN:
        return a->u.bin.op == b->u.bin.op &&
               same_int_type(a->ty, b->ty) &&
               same_inv_expr(a->u.bin.l, b->u.bin.l) &&
               same_inv_expr(a->u.bin.r, b->u.bin.r);
    default:
        return false;
    }
}

typedef struct {
    FuncDef* fd;
    const SlotSet* addr_taken;
    const SlotSet* mod;
    const SlotSet* decls;
    Expr* hoisted_exprs[LICM_MAX_HOIST];
    int hoisted_slots[LICM_MAX_HOIST];
    int n_hoisted;
} LicmCtx;

static bool is_pure_inv_op(Op op) {
    return op == OP_MUL || op == OP_ADD || op == OP_SUB ||
           op == OP_BIT_AND || op == OP_BIT_OR || op == OP_BIT_XOR ||
           op == OP_SHL || op == OP_SHR;
}

static bool licm_is_invariant_expr(const LicmCtx* ctx, Expr* e) {
    if (!e || !is_opt_int_type(e->ty)) return false;
    switch (e->kind) {
    case NK_INT:
    case NK_CHAR:
    case NK_BOOL:
        return true;
    case NK_IDENT: {
        if (e->var_slot <= 0) return false;
        VarInfo* v = sema_var_at(e->var_slot - 1);
        if (!v || v->is_global || v->is_thread_local || v->fn || v->vla_object_type)
            return false;
        if (!is_opt_int_type(v->ty)) return false;
        if (slotset_has(ctx->addr_taken, e->var_slot)) return false;
        if (slotset_has(ctx->mod, e->var_slot)) return false;
        if (slotset_has(ctx->decls, e->var_slot)) return false;
        return true;
    }
    case NK_CAST:
        return licm_is_invariant_expr(ctx, e->u.sizeof_e.e);
    case NK_BIN: {
        Op op = e->u.bin.op;
        if (!is_pure_inv_op(op)) return false;
        if (op == OP_SHL || op == OP_SHR) {
            int64_t rv;
            if (!is_int_const(e->u.bin.r, &rv) || rv < 0 || rv >= e->ty->size * 8)
                return false;
        }
        return licm_is_invariant_expr(ctx, e->u.bin.l) &&
               licm_is_invariant_expr(ctx, e->u.bin.r);
    }
    default:
        return false;
    }
}

static bool licm_should_hoist(const LicmCtx* ctx, Expr* e) {
    if (!e || e->kind != NK_BIN || !licm_is_invariant_expr(ctx, e)) return false;
    int64_t tmp;
    bool lc = is_int_const(e->u.bin.l, &tmp);
    bool rc = is_int_const(e->u.bin.r, &tmp);
    if (lc && rc) return false;
    /* Skip trivial (var op const) except non-pow2 multiplies which are expensive. */
    if (e->u.bin.op != OP_MUL) {
        if ((lc && e->u.bin.r->kind == NK_IDENT) ||
            (rc && e->u.bin.l->kind == NK_IDENT))
            return false;
    }
    return true;
}

static Expr* licm_rewrite_expr(LicmCtx* ctx, Expr* e) {
    if (!e) return NULL;
    if (licm_should_hoist(ctx, e)) {
        for (int i = 0; i < ctx->n_hoisted; i++) {
            if (same_inv_expr(ctx->hoisted_exprs[i], e))
                return make_ident_expr("__licm_t", ctx->hoisted_slots[i], e->ty, e->line, e->col);
        }
        if (ctx->n_hoisted < LICM_MAX_HOIST) {
            int slot = sema_add_temp_local(ctx->fd, e->ty);
            if (slot > 0) {
                int idx = ctx->n_hoisted++;
                ctx->hoisted_exprs[idx] = e;
                ctx->hoisted_slots[idx] = slot;
                return make_ident_expr("__licm_t", slot, e->ty, e->line, e->col);
            }
        }
    }
    switch (e->kind) {
    case NK_BIN:
        e->u.bin.l = licm_rewrite_expr(ctx, e->u.bin.l);
        e->u.bin.r = licm_rewrite_expr(ctx, e->u.bin.r);
        return e;
    case NK_UNARY:
        if (e->u.un.op != OP_ADDR)
            e->u.un.e = licm_rewrite_expr(ctx, e->u.un.e);
        return e;
    case NK_CAST:
        e->u.sizeof_e.e = licm_rewrite_expr(ctx, e->u.sizeof_e.e);
        return e;
    case NK_TERNARY:
        e->u.ternary.cond = licm_rewrite_expr(ctx, e->u.ternary.cond);
        e->u.ternary.then_ = licm_rewrite_expr(ctx, e->u.ternary.then_);
        e->u.ternary.else_ = licm_rewrite_expr(ctx, e->u.ternary.else_);
        return e;
    case NK_INDEX:
        e->u.index.base = licm_rewrite_expr(ctx, e->u.index.base);
        e->u.index.index = licm_rewrite_expr(ctx, e->u.index.index);
        return e;
    case NK_FIELD:
        e->u.field.base = licm_rewrite_expr(ctx, e->u.field.base);
        return e;
    case NK_CALL:
        e->u.call.fn = licm_rewrite_expr(ctx, e->u.call.fn);
        for (int i = 0; i < e->u.call.n_args; i++)
            e->u.call.args[i] = licm_rewrite_expr(ctx, e->u.call.args[i]);
        return e;
    default:
        return e;
    }
}

static void licm_rewrite_stmt(LicmCtx* ctx, Stmt* s) {
    if (!s) return;
    switch (s->kind) {
    case SK_EXPR_STMT:
        s->u.expr.expr = licm_rewrite_expr(ctx, s->u.expr.expr);
        return;
    case SK_DECL:
        if (s->u.decl.init) s->u.decl.init = licm_rewrite_expr(ctx, s->u.decl.init);
        return;
    case SK_BLOCK:
        for (int i = 0; i < s->u.block.n; i++)
            licm_rewrite_stmt(ctx, s->u.block.stmts[i]);
        return;
    case SK_IF:
        s->u.if_.cond = licm_rewrite_expr(ctx, s->u.if_.cond);
        licm_rewrite_stmt(ctx, s->u.if_.then);
        licm_rewrite_stmt(ctx, s->u.if_.else_);
        return;
    case SK_WHILE:
        s->u.while_.cond = licm_rewrite_expr(ctx, s->u.while_.cond);
        licm_rewrite_stmt(ctx, s->u.while_.body);
        return;
    case SK_DO:
        licm_rewrite_stmt(ctx, s->u.do_.body);
        s->u.do_.cond = licm_rewrite_expr(ctx, s->u.do_.cond);
        return;
    case SK_FOR:
        licm_rewrite_stmt(ctx, s->u.for_.init_stmt);
        s->u.for_.cond = licm_rewrite_expr(ctx, s->u.for_.cond);
        s->u.for_.post = licm_rewrite_expr(ctx, s->u.for_.post);
        licm_rewrite_stmt(ctx, s->u.for_.body);
        return;
    case SK_SWITCH:
        s->u.switch_.cond = licm_rewrite_expr(ctx, s->u.switch_.cond);
        for (int i = 0; i < s->u.switch_.n_body; i++)
            licm_rewrite_stmt(ctx, s->u.switch_.body[i]);
        return;
    case SK_CASE:
        for (int i = 0; i < s->u.case_.n_body; i++)
            licm_rewrite_stmt(ctx, s->u.case_.body[i]);
        return;
    case SK_RETURN:
        if (s->u.return_.expr) s->u.return_.expr = licm_rewrite_expr(ctx, s->u.return_.expr);
        return;
    default:
        return;
    }
}

static Stmt* licm_stmt(FuncDef* fd, Stmt* s, const SlotSet* addr_taken) {
    if (!s) return NULL;
    switch (s->kind) {
    case SK_BLOCK:
        for (int i = 0; i < s->u.block.n; i++)
            s->u.block.stmts[i] = licm_stmt(fd, s->u.block.stmts[i], addr_taken);
        return s;
    case SK_IF:
        s->u.if_.then = licm_stmt(fd, s->u.if_.then, addr_taken);
        s->u.if_.else_ = licm_stmt(fd, s->u.if_.else_, addr_taken);
        return s;
    case SK_DO:
        s->u.do_.body = licm_stmt(fd, s->u.do_.body, addr_taken);
        return s;
    case SK_SWITCH:
        for (int i = 0; i < s->u.switch_.n_body; i++)
            s->u.switch_.body[i] = licm_stmt(fd, s->u.switch_.body[i], addr_taken);
        return s;
    case SK_CASE:
        for (int i = 0; i < s->u.case_.n_body; i++)
            s->u.case_.body[i] = licm_stmt(fd, s->u.case_.body[i], addr_taken);
        return s;
    case SK_FOR:
    case SK_WHILE: {
        Stmt* body = (s->kind == SK_FOR) ? s->u.for_.body : s->u.while_.body;
        body = licm_stmt(fd, body, addr_taken);
        if (s->kind == SK_FOR) s->u.for_.body = body;
        else s->u.while_.body = body;
        if (!body) return s;

        SlotSet mod, decls;
        memset(&mod, 0, sizeof(mod));
        memset(&decls, 0, sizeof(decls));
        bool ok = true;
        if (s->kind == SK_FOR) {
            if (s->u.for_.init_stmt && !licm_collect_stmt(s->u.for_.init_stmt, &mod, &decls))
                ok = false;
            if (ok && s->u.for_.cond && !licm_collect_expr(s->u.for_.cond, &mod))
                ok = false;
            if (ok && s->u.for_.post && !licm_collect_expr(s->u.for_.post, &mod))
                ok = false;
        } else {
            if (s->u.while_.cond && !licm_collect_expr(s->u.while_.cond, &mod))
                ok = false;
        }
        if (ok && !licm_collect_stmt(body, &mod, &decls)) ok = false;
        if (!ok) return s;

        LicmCtx ctx;
        memset(&ctx, 0, sizeof(ctx));
        ctx.fd = fd;
        ctx.addr_taken = addr_taken;
        ctx.mod = &mod;
        ctx.decls = &decls;
        licm_rewrite_stmt(&ctx, body);
        if (ctx.n_hoisted == 0) return s;

        Stmt** stmts = ast_calloc((size_t)(ctx.n_hoisted + 1), sizeof(Stmt*));
        for (int i = 0; i < ctx.n_hoisted; i++) {
            stmts[i] = make_decl_stmt("__licm_t", ctx.hoisted_slots[i],
                                      ctx.hoisted_exprs[i]->ty,
                                      ctx.hoisted_exprs[i], s->line, s->col);
        }
        stmts[ctx.n_hoisted] = s;
        return make_block_stmt(stmts, ctx.n_hoisted + 1, s->line, s->col);
    }
    default:
        return s;
    }
}

static void licm_func(FuncDef* fd) {
    if (!fd || !fd->is_definition || !fd->body) return;
    SlotSet addr_taken;
    memset(&addr_taken, 0, sizeof(addr_taken));
    if (!licm_scan_func_stmt(fd->body, &addr_taken)) return;
    fd->body = licm_stmt(fd, fd->body, &addr_taken);
}

/* ================= 3. Tiny Single-Return Leaf Static Inlining ================= */

enum {
    INLINE_MAX_PARAMS = 6,
    INLINE_MAX_COST   = 20,
    INLINE_MAX_DEPTH  = 2,
    INLINE_MAX_PER_FN = 64
};

typedef struct {
    FuncDef* fd;
    Stmt* ret_stmt;
    int param_uses[INLINE_MAX_PARAMS];
    bool param_cond[INLINE_MAX_PARAMS];
} InlineCand;

typedef struct {
    InlineCand* items;
    int n;
} InlineTable;

typedef struct {
    const InlineTable* tab;
    FuncDef* cur_fn;
    int depth;
    int count;
} InlineState;

static InlineState* g_inline_state = NULL;

static bool is_inline_scalar_type(Type* t) {
    if (!t || t->is_atomic || is_volatile_type(t) || t->vla_len)
        return false;
    switch (t->kind) {
    case T_BOOL:
    case T_CHAR: case T_SCHAR: case T_UCHAR:
    case T_SHORT: case T_USHORT:
    case T_INT: case T_UINT:
    case T_LONG: case T_ULONG:
    case T_LLONG: case T_ULLONG:
    case T_ENUM:
        return t->size >= 1 && t->size <= 8;
    case T_POINTER:
        return t->size == 8;
    case T_FLOAT:
        return t->size == 4;
    case T_DOUBLE:
        return t->size == 8;
    default:
        return false;
    }
}

static bool same_inline_type(Type* a, Type* b) {
    if (!a || !b) return false;
    if (a == b) return true;
    if (a->kind != b->kind || a->size != b->size || a->is_signed != b->is_signed)
        return false;
    if (a->is_atomic != b->is_atomic)
        return false;
    if ((a->qualifiers & QUAL_VOLATILE) != (b->qualifiers & QUAL_VOLATILE))
        return false;
    if (a->kind == T_POINTER) {
        if (!a->elem && !b->elem) return true;
        if (!a->elem || !b->elem) return false;
        return a->elem->kind == b->elem->kind &&
               a->elem->size == b->elem->size &&
               a->elem->struct_id == b->elem->struct_id;
    }
    return true;
}

static bool is_inline_trivial_pure_arg(Expr* e) {
    if (!e || is_volatile_type(e->ty)) return false;
    switch (e->kind) {
    case NK_INT:
    case NK_FLOAT:
    case NK_CHAR:
    case NK_BOOL:
    case NK_IDENT:
        return true;
    default:
        return false;
    }
}

static Stmt* unwrap_nested_single_return(Stmt* s) {
    while (s && s->kind == SK_BLOCK && s->u.block.n == 1)
        s = s->u.block.stmts[0];
    if (s && s->kind == SK_RETURN && s->u.return_.expr)
        return s;
    return NULL;
}

static bool inline_check_expr(Expr* e, const FuncDef* fd, int* cost,
                              int* param_uses, bool* param_cond, bool in_cond) {
    if (!e || !e->ty) return false;
    if (++(*cost) > INLINE_MAX_COST) return false;
    switch (e->kind) {
    case NK_INT:
    case NK_FLOAT:
    case NK_CHAR:
    case NK_BOOL:
    case NK_NULL:
    case NK_STR:
    case NK_WSTR:
        return true;
    case NK_IDENT: {
        if (e->var_slot <= 0) return false;
        for (int k = 0; k < fd->n_params; k++) {
            if (fd->param_slots[k] == e->var_slot) {
                param_uses[k]++;
                if (in_cond) param_cond[k] = true;
                return true;
            }
        }
        VarInfo* v = sema_var_at(e->var_slot - 1);
        return v && v->is_global && !v->fn && !v->asm_name;
    }
    case NK_CAST:
        if (!e->cast_ty || !is_inline_scalar_type(e->cast_ty)) return false;
        return inline_check_expr(e->u.sizeof_e.e, fd, cost, param_uses, param_cond, in_cond);
    case NK_UNARY: {
        Op op = e->u.un.op;
        if (op == OP_INC || op == OP_DEC || op == OP_POSTINC || op == OP_POSTDEC)
            return false;
        if (op == OP_ADDR) {
            int root = addr_taken_root_slot(e->u.un.e);
            if (root > 0 && is_param_slot(fd, root))
                return false;
        }
        return inline_check_expr(e->u.un.e, fd, cost, param_uses, param_cond, in_cond);
    }
    case NK_BIN: {
        Op op = e->u.bin.op;
        if (op >= OP_ASSIGN && op <= OP_XOR_ASSIGN)
            return false;
        if (!inline_check_expr(e->u.bin.l, fd, cost, param_uses, param_cond, in_cond))
            return false;
        bool r_cond = in_cond || op == OP_LOG_AND || op == OP_LOG_OR;
        return inline_check_expr(e->u.bin.r, fd, cost, param_uses, param_cond, r_cond);
    }
    case NK_TERNARY:
        return inline_check_expr(e->u.ternary.cond, fd, cost, param_uses, param_cond, in_cond) &&
               inline_check_expr(e->u.ternary.then_, fd, cost, param_uses, param_cond, true) &&
               inline_check_expr(e->u.ternary.else_, fd, cost, param_uses, param_cond, true);
    case NK_INDEX:
        return inline_check_expr(e->u.index.base, fd, cost, param_uses, param_cond, in_cond) &&
               inline_check_expr(e->u.index.index, fd, cost, param_uses, param_cond, in_cond);
    case NK_FIELD:
        return inline_check_expr(e->u.field.base, fd, cost, param_uses, param_cond, in_cond);
    case NK_SIZEOF:
    case NK_ALIGNOF:
        return e->u.sizeof_e.e == NULL && e->var_slot == 0 &&
               e->cast_ty && !e->cast_ty->vla_len;
    default:
        return false;
    }
}

static Expr* inline_clone_expr(Expr* e, const InlineCand* cand, Expr** subst_args) {
    if (!e) return NULL;
    if (cand && subst_args && e->kind == NK_IDENT && e->var_slot > 0) {
        for (int k = 0; k < cand->fd->n_params; k++) {
            if (cand->fd->param_slots[k] == e->var_slot) {
                Expr* arg = (cand->param_uses[k] == 1)
                    ? subst_args[k]
                    : inline_clone_expr(subst_args[k], NULL, NULL);
                if (!arg) return NULL;
                if (!same_inline_type(arg->ty, cand->fd->param_types[k]))
                    arg = make_cast_expr(cand->fd->param_types[k], arg, e->line, e->col);
                return arg;
            }
        }
    }
    Expr* c = ast_calloc(1, sizeof(Expr));
    *c = *e;
    switch (e->kind) {
    case NK_INT:
    case NK_FLOAT:
    case NK_CHAR:
    case NK_BOOL:
    case NK_NULL:
    case NK_STR:
    case NK_WSTR:
    case NK_IDENT:
    case NK_SIZEOF:
    case NK_ALIGNOF:
        return c;
    case NK_CAST:
        c->u.sizeof_e.e = inline_clone_expr(e->u.sizeof_e.e, cand, subst_args);
        return c->u.sizeof_e.e ? c : NULL;
    case NK_UNARY:
        c->u.un.e = inline_clone_expr(e->u.un.e, cand, subst_args);
        return c->u.un.e ? c : NULL;
    case NK_BIN:
        c->u.bin.l = inline_clone_expr(e->u.bin.l, cand, subst_args);
        c->u.bin.r = inline_clone_expr(e->u.bin.r, cand, subst_args);
        return (c->u.bin.l && c->u.bin.r) ? c : NULL;
    case NK_TERNARY:
        c->u.ternary.cond = inline_clone_expr(e->u.ternary.cond, cand, subst_args);
        c->u.ternary.then_ = inline_clone_expr(e->u.ternary.then_, cand, subst_args);
        c->u.ternary.else_ = inline_clone_expr(e->u.ternary.else_, cand, subst_args);
        return (c->u.ternary.cond && c->u.ternary.then_ && c->u.ternary.else_) ? c : NULL;
    case NK_INDEX:
        c->u.index.base = inline_clone_expr(e->u.index.base, cand, subst_args);
        c->u.index.index = inline_clone_expr(e->u.index.index, cand, subst_args);
        return (c->u.index.base && c->u.index.index) ? c : NULL;
    case NK_FIELD:
        c->u.field.base = inline_clone_expr(e->u.field.base, cand, subst_args);
        return c->u.field.base ? c : NULL;
    default:
        return NULL;
    }
}

static const InlineCand* inline_find_cand(const InlineTable* tab, const char* name) {
    if (!tab || !name) return NULL;
    for (int i = 0; i < tab->n; i++) {
        const char* cname = tab->items[i].fd->name;
        if (cname[0] == name[0] && strcmp(cname, name) == 0)
            return &tab->items[i];
    }
    return NULL;
}

static InlineCand* inline_find_cand_mut(InlineTable* tab, const FuncDef* fd) {
    if (!tab || !fd) return NULL;
    for (int i = 0; i < tab->n; i++) {
        if (tab->items[i].fd == fd)
            return &tab->items[i];
    }
    return NULL;
}

static bool inline_analyze_cand(InlineCand* cand) {
    Stmt* ret_stmt = unwrap_nested_single_return(cand->fd->body);
    if (!ret_stmt || !ret_stmt->u.return_.expr ||
        !is_inline_scalar_type(ret_stmt->u.return_.expr->ty)) {
        cand->ret_stmt = NULL;
        return false;
    }
    memset(cand->param_uses, 0, sizeof(cand->param_uses));
    memset(cand->param_cond, 0, sizeof(cand->param_cond));
    int cost = 0;
    if (!inline_check_expr(ret_stmt->u.return_.expr, cand->fd, &cost,
                           cand->param_uses, cand->param_cond, false)) {
        cand->ret_stmt = NULL;
        return false;
    }
    cand->ret_stmt = ret_stmt;
    return true;
}

static void inline_build_table(Program* prog, InlineTable* tab) {
    tab->items = NULL;
    tab->n = 0;
    if (!prog || prog->n_functions <= 0) return;
    tab->items = ast_calloc((size_t)prog->n_functions, sizeof(InlineCand));
    for (int i = 0; i < prog->n_functions; i++) {
        FuncDef* fd = prog->functions[i];
        if (!fd || !fd->is_definition || !fd->is_static ||
            fd->variadic || fd->no_prototype || !fd->name || !fd->name[0] ||
            fd->n_params < 0 || fd->n_params > INLINE_MAX_PARAMS || !fd->body)
            continue;
        if (!is_inline_scalar_type(fd->ret_ty)) continue;
        if (inline_find_cand(tab, fd->name)) continue;
        bool params_ok = true;
        for (int k = 0; k < fd->n_params; k++) {
            if (!fd->param_types || !is_inline_scalar_type(fd->param_types[k]) ||
                !fd->param_slots || fd->param_slots[k] <= 0 ||
                (fd->param_array_bounds && fd->param_array_bounds[k])) {
                params_ok = false;
                break;
            }
        }
        if (!params_ok) continue;
        InlineCand cand;
        memset(&cand, 0, sizeof(cand));
        cand.fd = fd;
        if (!inline_analyze_cand(&cand))
            continue;
        tab->items[tab->n++] = cand;
    }
}

static Expr* try_inline_call(Expr* e, int level) {
    InlineState* st = g_inline_state;
    if (!st || !st->tab || st->depth >= INLINE_MAX_DEPTH || st->count >= INLINE_MAX_PER_FN)
        return NULL;
    Expr* fn = e->u.call.fn;
    if (!fn || fn->kind != NK_IDENT || fn->var_slot != 0 || !fn->u.ident.name)
        return NULL;
    const InlineCand* cand = inline_find_cand(st->tab, fn->u.ident.name);
    if (!cand || cand->fd == st->cur_fn)
        return NULL;
    if (e->u.call.n_args != cand->fd->n_params)
        return NULL;
    Expr* body = cand->ret_stmt ? cand->ret_stmt->u.return_.expr : NULL;
    if (!body || !body->ty || !e->ty ||
        !is_inline_scalar_type(body->ty) || !is_inline_scalar_type(e->ty))
        return NULL;
    for (int k = 0; k < cand->fd->n_params; k++) {
        Expr* arg = e->u.call.args[k];
        if (!arg || !arg->ty || !is_inline_scalar_type(arg->ty))
            return NULL;
        int uses = cand->param_uses[k];
        if (uses == 0) {
            if (has_side_effect(arg)) return NULL;
        } else if (uses == 1) {
            if (has_side_effect(arg) && (e->u.call.n_args != 1 || cand->param_cond[k]))
                return NULL;
        } else {
            if (!is_inline_trivial_pure_arg(arg))
                return NULL;
        }
    }
    Expr* res = inline_clone_expr(body, cand, e->u.call.args);
    if (!res) return NULL;
    if (!same_inline_type(res->ty, cand->fd->ret_ty))
        res = make_cast_expr(cand->fd->ret_ty, res, e->line, e->col);
    if (!same_inline_type(res->ty, e->ty))
        res = make_cast_expr(e->ty, res, e->line, e->col);
    st->count++;
    st->depth++;
    res = opt_expr(res, level);
    st->depth--;
    return res;
}

void optimize_program(Program* prog, int level) {
    if (!prog || level <= 0) return;
    g_inline_state = NULL;
    InlineTable inl_tab;
    memset(&inl_tab, 0, sizeof(inl_tab));
    if (level >= 3)
        inline_build_table(prog, &inl_tab);
    for (int i = 0; i < prog->n_globals; i++) {
        if (prog->globals[i].init)
            prog->globals[i].init = opt_expr(prog->globals[i].init, level);
    }
    for (int i = 0; i < prog->n_functions; i++) {
        FuncDef* fd = prog->functions[i];
        if (!fd || !fd->is_definition || !fd->body) continue;
        if (level >= 3 && inl_tab.n > 0) {
            InlineState st;
            st.tab = &inl_tab;
            st.cur_fn = fd;
            st.depth = 0;
            st.count = 0;
            g_inline_state = &st;
            fd->body = opt_stmt(fd->body, level);
            g_inline_state = NULL;
            InlineCand* self_cand = inline_find_cand_mut(&inl_tab, fd);
            if (self_cand)
                inline_analyze_cand(self_cand);
        } else {
            fd->body = opt_stmt(fd->body, level);
        }
        if (level >= 2) {
            if (try_tco_func(fd))
                fd->body = opt_stmt(fd->body, level);
            licm_func(fd);
        }
    }
    g_inline_state = NULL;
}
