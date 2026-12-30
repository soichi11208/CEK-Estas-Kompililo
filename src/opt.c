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

void optimize_program(Program* prog, int level) {
    if (!prog || level <= 0) return;
    for (int i = 0; i < prog->n_globals; i++) {
        if (prog->globals[i].init)
            prog->globals[i].init = opt_expr(prog->globals[i].init, level);
    }
    for (int i = 0; i < prog->n_functions; i++) {
        FuncDef* fd = prog->functions[i];
        if (fd && fd->is_definition && fd->body)
            fd->body = opt_stmt(fd->body, level);
    }
}
