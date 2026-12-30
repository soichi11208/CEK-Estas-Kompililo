#include "codegen_internal.h"

void gen_expr(Expr* e) {
    bool discard = g_discard_val;
    g_discard_val = false;
    if (e && e->ty && cplx_ld_elem(e->ty)) {
        gen_expr_cld(e);
        emit("\taddq\t$32, %%rsp");
        g_sp_depth -= 32;
    }
    else if (e && e->ty && is_cplx_ty(e->ty)) gen_expr_cplx(e);
    else if (e && e->ty && e->ty->kind == T_LONGDOUBLE) {
        gen_expr_ld(e);
        emit("\tfstp\t%%st(0)");   // 文脈では値を使わない: x87 を空に戻す
    }
    else if (e && e->ty && is_i128_ty(e->ty)) gen_expr_i128(e);
    else if (e && e->ty && e->ty->kind == T_FLOAT) gen_expr_f32(e);
    else if (e && e->ty && is_flt_ty(e->ty)) gen_expr_flt(e);
    else { g_discard_val = discard; gen_expr_int(e); }
}

static int g_break_label, g_continue_label;
static int g_cur_epilogue;

static void gen_store_from_rax(Type* t) {  // 助役(未使用でも可)
    store_val_to_rax_addr(t, "rdx");
}
static void gen_store_from_rax_unused(Type* t) { (void)t; }

static void gen_switch_chain(Expr** cases, Stmt** bodies, int n, int end_label);


static int struct_field_count(Type* t) {
    if (!t || (t->kind != T_STRUCT && t->kind != T_UNION)) return 0;
    int idx = struct_id_of(t);
    if (idx < 0 || idx >= g_program.n_type_defs) return 0;
    return g_program.type_defs[idx].n_fields;
}

void gen_zero_slot(int off, int size) {
    for (int i = 0; i + 8 <= size; i += 8) emit("\tmovq\t$0, %d(%%rbp)", off + i);
    int rem = size % 8;
    if (rem >= 4) { emit("\tmovl\t$0, %d(%%rbp)", off + size - rem); rem -= 4; }
    if (rem >= 2) { emit("\tmovw\t$0, %d(%%rbp)", off + size - rem); rem -= 2; }
    if (rem >= 1) { emit("\tmovb\t$0, %d(%%rbp)", off + size - 1); }
}

static void gen_local_init_str(Type* t, int off, Expr* literal) {
    if (!t || t->kind != T_ARRAY) return;
    const char* str = literal->u.str.bytes;
    int n = literal->u.str.length + 1;
    if (t->array_count > 0 && t->array_count < n) n = t->array_count;
    for (int i = 0; i < n; i++) emit("\tmovb\t$%d, %d(%%rbp)", (unsigned char)str[i], off + i);
}

static void gen_local_init_wstr(Type* t, int off, Expr* literal) {
    int width = ty_size(t->elem);
    gen_zero_slot(off, t->array_count * width);
    for (int i = 0; i <= literal->u.wstr.n && i < t->array_count; i++) {
        emit(width == 2 ? "\tmovw\t$%u, %d(%%rbp)" : "\tmovl\t$%u, %d(%%rbp)",
             literal->u.wstr.cps[i], off + i * width);
    }
}

int td_field_index(TypeDef* td, const char* name) {
    for (int i = 0; i < td->n_fields; i++)
        if (td->fields[i].name && strcmp(td->fields[i].name, name) == 0) return i;
    return -1;
}

// 指定子 .name が匿名 struct/union メンバ内部にあるか(再帰)。見つかれば最上位フィールド番号
int anon_member_containing(TypeDef* td, const char* name) {
    extern Program g_program;
    for (int a = 0; a < td->n_fields; a++) {
        if (!td->fields[a].name || td->fields[a].name[0] != '\0') continue;
        Type* sub = td->fields[a].ty;
        if (!sub || (sub->kind != T_STRUCT && sub->kind != T_UNION)) continue;
        if (sub->struct_id < 0 || sub->struct_id >= g_program.n_type_defs) continue;
        TypeDef* s2 = &g_program.type_defs[sub->struct_id];
        if (td_field_index(s2, name) >= 0) return a;
        if (anon_member_containing(s2, name) >= 0) return a;
    }
    return -1;
}

static void init_object(Type* t, int off, InitCur* c, bool is_top);

static void init_scalar(Type* t, int off, Expr* v) {
    if (!v) return;
    if (v->kind == NK_INIT_LIST) {   // スカラーへのブレース
        InitCur sub = { v->u.init.items, v->u.init.n, 0 };
        if (sub.n > 0) init_scalar(t, off, sub.items[0].value);
        return;
    }
    if (t && is_i128_ty(t)) {   // 128bit: 16 バイト格納
        gen_expr_i128(v);
        i128_norm(t);
        emit("\tmovq\t%%rax, %d(%%rbp)", off);
        emit("\tmovq\t%%rdx, %d(%%rbp)", off + 8);
        return;
    }
    if (t && cplx_ld_elem(t)) {
        gen_expr_cld(v);
        emit("\tleaq\t%d(%%rbp), %%rdx", off);
        cld_copy("rdx", 0, "rax", 0);
        emit("\taddq\t$32, %%rsp");
        g_sp_depth -= 32;
        return;
    }
    if (t && is_cplx_ty(t)) {
        gen_expr_cplx(v);
        emit("\tleaq\t%d(%%rbp), %%rax", off);
        store_cplx_pair(t, "rax", 0);
        return;
    }
    if (t && is_flt_ty(t)) {
        if (t->kind == T_LONGDOUBLE) {
            gen_expr_ld(v);
            emit("\tfstpt\t%d(%%rbp)", off);
            return;
        }
        gen_real_operand(v, t->kind == T_FLOAT);
        emit("\tleaq\t%d(%%rbp), %%rax", off);
        store_val_to_rax_addr(t, "rdx");
        return;
    }
    if (v->kind == NK_STR && t && t->kind == T_ARRAY) { gen_local_init_str(t, off, v); return; }
    gen_integer_conversion(v, t);
    if (t && is_int_ty(t) && !is_i128_ty(t) && t->kind != T_BITINT && !t->is_atomic) {
        emit_store_local_rax(t, off);
        return;
    }
    emit("\tmovq\t%%rax, %%rdx");
    emit("\tleaq\t%d(%%rbp), %%rax", off);
    store_val_to_rax_addr(t, "rdx");
}

// ブレース省略(elision)対応の再帰初期化
static void init_object(Type* t, int off, InitCur* c, bool is_top);

// 指定子付き項目の値をそのまま部分オブジェクトの初期化に使う。
// ブレースなら新しいカーソル(is_top=true)で、そうじゃなければスカラーとして。
static void init_from_value(Type* t, int off, Expr* v) {
    if (!v) return;
    if (v->kind == NK_INIT_LIST) {
        InitCur sub = { v->u.init.items, v->u.init.n, 0 };
        init_object(t, off, &sub, true);
    } else {
        init_scalar(t, off, v);
    }
}

static void init_object(Type* t, int off, InitCur* c, bool is_top) {
    if (!t) return;
    if (!is_top && c->pos < c->n) {
        InitItem* it = &c->items[c->pos];
        if (it->value && it->value->kind == NK_INIT_LIST && !it->member && it->index < 0) {
            InitCur sub = { it->value->u.init.items, it->value->u.init.n, 0 };
            c->pos++;
            init_object(t, off, &sub, true);
            return;
        }
    }
    if (t->kind == T_ARRAY) {
        int esz = ty_size(t->elem);
        if (esz <= 0) esz = 1;
        int cnt = t->array_count > 0 ? t->array_count : (1 << 20);
        int i = 0;
        while (c->pos < c->n) {
            InitItem* it = &c->items[c->pos];
            if (it->member) break;
            if (it->value && it->value->kind == NK_STR && esz == 1) {
                gen_local_init_str(t, off, it->value);
                c->pos++;
                return;
            }
            if (it->value && it->value->kind == NK_WSTR &&
                esz == ty_size(it->value->ty->elem)) {
                gen_local_init_wstr(t, off, it->value);
                c->pos++;
                return;
            }
            int idx = it->index >= 0 ? (int)it->index : i;
            if (idx < 0 || idx >= cnt) break;
            if (it->index >= 0) {
                // [n] をここで消費し、値を要素へ渡す。
                c->pos++;
                init_from_value(t->elem, off + idx * esz, it->value);
            } else {
                init_object(t->elem, off + idx * esz, c, false);
            }
            i = idx + 1;
        }
        return;
    }
    if (t->kind == T_STRUCT || t->kind == T_UNION) {
        int tidx = struct_id_of(t);
        if (tidx < 0 || tidx >= g_program.n_type_defs) return;
        TypeDef* td = &g_program.type_defs[tidx];
        int nf = (t->kind == T_UNION) ? (td->n_fields > 0 ? 1 : 0) : td->n_fields;
        int i = 0;
        while (c->pos < c->n) {
            InitItem* it = &c->items[c->pos];
            if (it->index >= 0) break;
            int fi;
            if (it->member) {
                fi = td_field_index(td, it->member);
                if (fi < 0) {
                    int a = anon_member_containing(td, it->member);
                    if (a >= 0) {
                        init_object(td->fields[a].ty, off + td->fields[a].offset, c, false);
                        i = a + 1;
                        continue;
                    }
                    if (is_top) { c->pos++; continue; }   // 不明な指定子は読み飛ばし
                    break;   // 上位レベルへ委ねる(現在の部分オブジェクトはここで終了)
                }
            } else {
                // 名前なしビットフィールド / :0 は位置初期化の対象外
                while (i < nf && td->fields[i].name && td->fields[i].name[0] == '\0' &&
                       (td->fields[i].bit_width > 0 || td->fields[i].size == 0) &&
                       !(td->fields[i].ty && (td->fields[i].ty->kind == T_STRUCT || td->fields[i].ty->kind == T_UNION)))
                    i++;
                if (i >= nf) break;
                fi = i;
            }
            if (td->fields[fi].bit_width > 0) {
                if (c->pos < c->n && c->items[c->pos].value) {
                    emit("\tleaq\t%d(%%rbp), %%rax", off + td->fields[fi].offset);
                    sp_push_rax();
                    gen_expr_int(c->items[c->pos].value);
                    emit("\tmovq\t%%rax, %%rdx");
                    sp_pop_reg("rax");
                    emit_bit_store_rdx(td->fields[fi].size, td->fields[fi].bit_offset, td->fields[fi].bit_width);
                    c->pos++;
                }
                i = fi + 1;
                continue;
            }
            if (it->member) {
                // .name をここで消費し、値をメンバへ渡す。
                Expr* v = it->value;
                c->pos++;
                init_from_value(td->fields[fi].ty, off + td->fields[fi].offset, v);
                i = fi + 1;
                continue;
            }
            init_object(td->fields[fi].ty, off + td->fields[fi].offset, c, false);
            i = fi + 1;
        }
        return;
    }
    if (c->pos >= c->n) return;
    InitItem* it = &c->items[c->pos];
    init_scalar(t, off, it->value);
    c->pos++;
}

void gen_local_init(Type* t, int off, Expr* init) {
    if (!init) return;
    if (init->kind != NK_INIT_LIST) {
        init_scalar(t, off, init);
        return;
    }
    if (!t) return;
    InitCur c = { init->u.init.items, init->u.init.n, 0 };
    init_object(t, off, &c, true);
}

// src(%%rax) から dst_off(%%rbp) へ sz バイトコピー
static void gen_copy_from_rax(int dst_off, int sz) {
    for (int k = 0; k + 8 <= sz; k += 8) {
        emit("\tmovq\t%d(%%rax), %%rdx", k);
        emit("\tmovq\t%%rdx, %d(%%rbp)", dst_off + k);
    }
    for (int k = (sz / 8) * 8; k < sz; k++) {
        emit("\tmovzbl\t%d(%%rax), %%edx", k);
        emit("\tmovb\t%%dl, %d(%%rbp)", dst_off + k);
    }
}

static Stmt* g_active_vla;
static Stmt* g_break_vla;
static Stmt* g_continue_vla;
static Stmt* g_cur_func_body;
static int g_cur_caller_reg_mask;
static int g_cur_xmm_reg_mask;
static int g_cur_rsp_mod16;

static const char* stmt_reg32(int id) {
    static const char* regs[10] = {
        NULL, "ebx", "r12d", "r13d", "r14d", "r15d", "r10d", "r11d", "r8d", "r9d"
    };
    return (id >= 1 && id <= 9) ? regs[id] : NULL;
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

extern VarInfo* fp_local_var(Expr* e, TypeKind kind);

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

static bool has_label_in_stmt(Stmt* s) {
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

static bool expr_has_stmt_or_asm(Expr* e) {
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

static Stmt* unwrap_single_stmt(Stmt* s) {
    if (s && s->kind == SK_BLOCK && s->u.block.n == 1) return s->u.block.stmts[0];
    return s;
}

// 4x unrolled byte-store strided loop preheader (sieve inner loop); returns scalar tail label or -1
static int try_emit_unrolled_byte_for(Stmt* s) {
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
static int try_emit_avx2_int32_for(Stmt* s) {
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
static int try_emit_avx2_fp_mac_for(Stmt* s) {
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
static int try_emit_avx2_fp_dot_for(Stmt* s) {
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
static bool try_emit_memset_for(Stmt* s, int l_end) {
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
static bool try_emit_avx2_byte_count_for(Stmt* s, int l_end) {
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
static bool try_emit_dot_int32_for(Stmt* s, int l_end) {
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

static void restore_vla_stack(Stmt* surviving) {
    Stmt* oldest = NULL;
    for (Stmt* active = g_active_vla; active != surviving; active = active->previous_vla)
        if (active->u.decl.vla_stack_slot) oldest = active;
    if (oldest) {
        VarInfo* stack = sema_var_at(oldest->u.decl.vla_stack_slot - 1);
        emit("\tmovq\t%d(%%rbp), %%rsp", stack->offset);
    }
}

void gen_stmt(Stmt* s) {
    if (!s) return;
    switch (s->kind) {
    case SK_STATIC_ASSERT: return;
    case SK_EXPR_STMT: g_discard_val = true; gen_expr(s->u.expr.expr); g_discard_val = false; return;
    case SK_TYPEDEF:
    case SK_DECL: {
        if (s->u.decl.variably_modified) {
            g_active_vla = s;
            gen_array_bounds(s->u.decl.ty, s);
        }
        if (s->kind == SK_TYPEDEF || s->u.decl.is_static || s->u.decl.is_extern || s->u.decl.fn) return;
        if (s->u.decl.vla_stack_slot) {
            VarInfo* vv = s->u.decl.var_slot > 0 ? sema_var_at(s->u.decl.var_slot - 1) : NULL;
            VarInfo* stack = sema_var_at(s->u.decl.vla_stack_slot - 1);
            emit("\tmovq\t%%rsp, %d(%%rbp)", stack->offset);
            gen_array_size(s->u.decl.ty, "rax");
            if (s->u.decl.init) emit("\tmovq\t%%rax, %%rcx");
            emit("\taddq\t$15, %%rax");
            emit("\tandq\t$-16, %%rax");
            emit("\tsubq\t%%rax, %%rsp");
            int alignment = field_align_public(s->u.decl.ty);
            if (s->u.decl.alignment > alignment) alignment = s->u.decl.alignment;
            if (alignment > 16) emit("\tandq\t$-%d, %%rsp", alignment);
            if (vv) emit("\tmovq\t%%rsp, %d(%%rbp)", vv->offset);
            if (s->u.decl.init) {
                emit("\tmovq\t%%rsp, %%rdi");
                emit("\txorl\t%%eax, %%eax");
                emit("\trep stosb");
            }
            return;
        }
        VarInfo* v = s->u.decl.var_slot > 0 ? sema_var_at(s->u.decl.var_slot - 1) : sema_find_local(s->u.decl.name);
        if (!v) { emit("\t# duplicate local %s", s->u.decl.name); return; }
        if (s->u.decl.init && s->u.decl.ty &&
            (s->u.decl.ty->kind == T_STRUCT || s->u.decl.ty->kind == T_UNION) &&
            s->u.decl.init->kind != NK_INIT_LIST) {
            // 集成体の値源: 減衰したアドレスが %rax へ(呼び出し結果は sret バッファ)
            gen_expr(s->u.decl.init);
            gen_copy_from_rax(v->offset, ty_size(s->u.decl.ty));
            return;
        }
        if (s->u.decl.init && s->u.decl.init->kind == NK_STR && s->u.decl.ty && s->u.decl.ty->kind == T_ARRAY) {
            gen_zero_slot(v->offset, v->size);
            gen_local_init_str(s->u.decl.ty, v->offset, s->u.decl.init);
            return;
        }
        if (s->u.decl.init && s->u.decl.init->kind == NK_WSTR && s->u.decl.ty && s->u.decl.ty->kind == T_ARRAY) {
            gen_local_init_wstr(s->u.decl.ty, v->offset, s->u.decl.init);
            return;
        }
        if (s->u.decl.init && s->u.decl.init->kind == NK_INIT_LIST) {
            gen_zero_slot(v->offset, v->size);
            gen_local_init(s->u.decl.ty, v->offset, s->u.decl.init);
            return;
        }
        if (s->u.decl.init) {
            Type* it = s->u.decl.init->ty;
            if (it && cplx_ld_elem(it)) {
                gen_expr_cld(s->u.decl.init);
                emit("\tleaq\t%d(%%rbp), %%rdx", v->offset);
                cld_copy("rdx", 0, "rax", 0);
                emit("\taddq\t$32, %%rsp");
                g_sp_depth -= 32;
            } else if (it && is_cplx_ty(it)) {   // 複素数変数: 宣言型に合わせて re/im を格納
                gen_expr_cplx(s->u.decl.init);
                emit("\tleaq\t%d(%%rbp), %%rax", v->offset);
                store_cplx_pair(s->u.decl.ty, "rax", 0);
            } else if (s->u.decl.ty->kind == T_LONGDOUBLE) {
                gen_expr_ld(s->u.decl.init);
                emit("\tfstpt\t%d(%%rbp)", v->offset);
            } else if (is_flt_ty(s->u.decl.ty)) {
                if (v->reg_id >= 10 && s->u.decl.ty->kind == T_FLOAT) {
                    bool save_f32 = g_keep_f32;
                    g_keep_f32 = false;
                    if (s->u.decl.init->ty && s->u.decl.init->ty->kind == T_FLOAT) {
                        gen_expr_f32(s->u.decl.init);
                    } else {
                        gen_real_operand(s->u.decl.init, true);
                        emit("\tcvtsd2ss\t%%xmm0, %%xmm0");
                    }
                    g_keep_f32 = save_f32;
                    emit("\tmovss\t%%xmm0, %%%s", k_xmm[v->reg_id]);
                } else if (v->reg_id >= 10 && s->u.decl.ty->kind == T_DOUBLE) {
                    gen_real_operand(s->u.decl.init, false);
                    emit("\tmovsd\t%%xmm0, %%%s", k_xmm[v->reg_id]);
                } else {
                    gen_real_operand(s->u.decl.init, s->u.decl.ty->kind == T_FLOAT);
                    emit("\tleaq\t%d(%%rbp), %%rax", v->offset);
                    store_val_to_rax_addr(s->u.decl.ty, "rdx");
                }
            } else if (is_i128_ty(s->u.decl.ty)) {
                gen_expr_i128(s->u.decl.init);
                i128_norm(s->u.decl.ty);
                emit("\tmovq\t%%rax, %d(%%rbp)", v->offset);
                emit("\tmovq\t%%rdx, %d(%%rbp)", v->offset + 8);
            } else {
                gen_integer_conversion(s->u.decl.init, s->u.decl.ty);
                if (v->reg_id > 0) {
                    emit("\tmovq\t%%rax, %%%s", k_reg64[v->reg_id]);
                } else {
                    emit_store_local_rax(s->u.decl.ty, v->offset);
                }
            }
        }
        return;
    }
    case SK_BLOCK: {
        Stmt* entry = g_active_vla;
        for (int i = 0; i < s->u.block.n; i++) gen_stmt(s->u.block.stmts[i]);
        if (!s->decl_group) {
            restore_vla_stack(entry);
            g_active_vla = entry;
        }
        return;
    }
    case SK_IF: {
        int l_else = new_label(), l_end = new_label();
        gen_branch_if(s->u.if_.cond, s->u.if_.else_ ? l_else : l_end, false);
        gen_stmt(s->u.if_.then);
        if (s->u.if_.else_) {
            emit_jmp_local(l_end);
            emit_local_label(l_else);
            gen_stmt(s->u.if_.else_);
        }
        emit_local_label(l_end);
        return;
    }
    case SK_WHILE: {
        int l_top = new_label(), l_end = new_label();
        Stmt* save_break_vla = g_break_vla;
        Stmt* save_continue_vla = g_continue_vla;
        Stmt* entry = g_active_vla;
        int save_brk = g_break_label, save_cont = g_continue_label;
        if (g_opt_level >= 2 && s->u.while_.cond &&
            !has_label_in_stmt(s->u.while_.body) && !expr_has_stmt_or_asm(s->u.while_.cond)) {
            int l_cont = new_label();
            g_break_label = l_end; g_continue_label = l_cont;
            g_break_vla = g_continue_vla = entry;
            gen_branch_if(s->u.while_.cond, l_end, false);
            emit("\t.p2align\t4");
            emit_local_label(l_top);
            gen_stmt(s->u.while_.body);
            emit_local_label(l_cont);
            gen_branch_if(s->u.while_.cond, l_top, true);
            emit_local_label(l_end);
        } else {
            g_break_label = l_end; g_continue_label = l_top;
            g_break_vla = g_continue_vla = entry;
            if (g_opt_level >= 2) emit("\t.p2align\t4");
            emit_local_label(l_top);
            gen_branch_if(s->u.while_.cond, l_end, false);
            gen_stmt(s->u.while_.body);
            emit_jmp_local(l_top);
            emit_local_label(l_end);
        }
        g_break_label = save_brk; g_continue_label = save_cont;
        g_break_vla = save_break_vla;
        g_continue_vla = save_continue_vla;
        return;
    }
    case SK_DO: {
        int l_top = new_label(), l_cond = new_label(), l_end = new_label();
        Stmt* save_break_vla = g_break_vla;
        Stmt* save_continue_vla = g_continue_vla;
        Stmt* entry = g_active_vla;
        int save_brk = g_break_label, save_cont = g_continue_label;
        g_break_label = l_end; g_continue_label = l_cond;
        g_break_vla = g_continue_vla = entry;
        emit_local_label(l_top);
        gen_stmt(s->u.do_.body);
        emit_local_label(l_cond);
        gen_branch_if(s->u.do_.cond, l_top, true);
        emit_local_label(l_end);
        g_break_label = save_brk; g_continue_label = save_cont;
        g_break_vla = save_break_vla;
        g_continue_vla = save_continue_vla;
        return;
    }
    case SK_FOR: {
        int l_top = new_label(), l_end = new_label(), l_cont = new_label();
        Stmt* save_break_vla = g_break_vla;
        Stmt* save_continue_vla = g_continue_vla;
        Stmt* entry = g_active_vla;
        int save_brk = g_break_label, save_cont = g_continue_label;
        g_break_label = l_end; g_continue_label = l_cont;
        if (s->u.for_.init_stmt) gen_stmt(s->u.for_.init_stmt);
        g_break_vla = g_continue_vla = g_active_vla;
        bool can_invert = g_opt_level >= 2 && s->u.for_.cond &&
                          !has_label_in_stmt(s->u.for_.body) &&
                          !expr_has_stmt_or_asm(s->u.for_.cond);
        int l_scalar = -1;
        if (g_opt_level >= 3 && can_invert && g_active_vla == entry) {
            if (try_emit_memset_for(s, l_end) ||
                try_emit_avx2_byte_count_for(s, l_end) ||
                try_emit_dot_int32_for(s, l_end)) {
                emit_local_label(l_end);
                restore_vla_stack(entry);
                g_active_vla = entry;
                g_break_label = save_brk; g_continue_label = save_cont;
                g_break_vla = save_break_vla;
                g_continue_vla = save_continue_vla;
                return;
            }
            l_scalar = try_emit_unrolled_byte_for(s);
            if (l_scalar < 0) l_scalar = try_emit_avx2_int32_for(s);
            if (l_scalar < 0) l_scalar = try_emit_avx2_fp_mac_for(s);
            if (l_scalar < 0) l_scalar = try_emit_avx2_fp_dot_for(s);
        }
        if (l_scalar >= 0) emit_local_label(l_scalar);
        if (can_invert) {
            gen_branch_if(s->u.for_.cond, l_end, false);
            emit("\t.p2align\t4");
            emit_local_label(l_top);
            gen_stmt(s->u.for_.body);
            emit_local_label(l_cont);
            if (s->u.for_.post) { g_discard_val = true; gen_expr(s->u.for_.post); g_discard_val = false; }
            gen_branch_if(s->u.for_.cond, l_top, true);
            emit_local_label(l_end);
        } else {
            if (g_opt_level >= 2) emit("\t.p2align\t4");
            emit_local_label(l_top);
            if (s->u.for_.cond) {
                gen_branch_if(s->u.for_.cond, l_end, false);
            }
            gen_stmt(s->u.for_.body);
            emit_local_label(l_cont);
            if (s->u.for_.post) { g_discard_val = true; gen_expr(s->u.for_.post); g_discard_val = false; }
            emit_jmp_local(l_top);
            emit_local_label(l_end);
        }
        restore_vla_stack(entry);
        g_active_vla = entry;
        g_break_label = save_brk; g_continue_label = save_cont;
        g_break_vla = save_break_vla;
        g_continue_vla = save_continue_vla;
        return;
    }
    case SK_CASE: {
        // 入れ子の case/default は出現位置にラベルを置く。
        if (s->u.case_.nested) emit(".Lcase%d:", s->u.case_.label);
        for (int i = 0; i < s->u.case_.n_body; i++) gen_stmt(s->u.case_.body[i]);
        return;
    }
    case SK_SWITCH: {
        // Jump table (dense -O2+) or comparison chain (fallthrough compatible)
        int l_end = new_label();
        gen_expr_int(s->u.switch_.cond);
        convert_integer_rax(integer_promote(s->u.switch_.cond->ty));
        int* lcases = xcalloc(s->u.switch_.n_body, sizeof(int));
        for (int i = 0; i < s->u.switch_.n_body; i++) lcases[i] = new_label();
        int l_default = l_end;
        int l_default_case = -1;          // 入れ子の default ラベル(末尾にラベルを出す)

        bool can_jtbl = (g_opt_level >= 2);
        int n_cases = 0;
        int64_t min_val = 0, max_val = 0;
        for (int i = 0; i < s->u.switch_.n_body; i++) {
            Stmt* c = s->u.switch_.body[i];
            if (c->kind != SK_CASE) continue;
            if (c->u.case_.nested) { can_jtbl = false; continue; }
            if (c->u.case_.is_default) {
                l_default = lcases[i];
            } else {
                int64_t v = c->u.case_.value;
                if (n_cases == 0) { min_val = max_val = v; }
                else {
                    if (v < min_val) min_val = v;
                    if (v > max_val) max_val = v;
                }
                n_cases++;
            }
        }
        uint64_t span = 0;
        int tbl_labels[513];
        if (can_jtbl && n_cases >= 5 && max_val >= min_val &&
            (uint64_t)max_val - (uint64_t)min_val <= 512) {
            span = (uint64_t)max_val - (uint64_t)min_val;
            if (span > (uint64_t)n_cases * 4) can_jtbl = false;
        } else {
            can_jtbl = false;
        }
        if (can_jtbl) {
            for (uint64_t k = 0; k <= span; k++) tbl_labels[k] = -1;
            for (int i = 0; i < s->u.switch_.n_body; i++) {
                Stmt* c = s->u.switch_.body[i];
                if (c->kind != SK_CASE || c->u.case_.is_default) continue;
                uint64_t idx = (uint64_t)c->u.case_.value - (uint64_t)min_val;
                if (tbl_labels[idx] != -1) { can_jtbl = false; break; }
                tbl_labels[idx] = lcases[i];
            }
        }

        int tbl_id = -1;
        if (can_jtbl) {
            tbl_id = new_label();
            if (min_val != 0) {
                if (min_val >= -2147483648LL && min_val <= 2147483647LL) {
                    emit("\tsubq\t$%lld, %%rax", (long long)min_val);
                } else {
                    emit("\tmovabsq\t$%lld, %%rdx", (long long)min_val);
                    emit("\tsubq\t%%rdx, %%rax");
                }
            }
            emit("\tcmpq\t$%llu, %%rax", (unsigned long long)span);
            emit("\tja\t.L%d", l_default);
            emit("\tleaq\t.LJtbl_%d(%%rip), %%rdx", tbl_id);
            emit("\tmovslq\t(%%rdx,%%rax,4), %%rcx");
            emit("\taddq\t%%rcx, %%rdx");
            emit("\tjmp\t*%%rdx");
        } else {
            l_default = l_end;
            for (int i = 0; i < s->u.switch_.n_body; i++) {
                Stmt* c = s->u.switch_.body[i];
                if (c->kind != SK_CASE) continue;
                bool placeholder = c->u.case_.nested && c->u.case_.n_body == 0;
                if (c->u.case_.is_default) {
                    if (placeholder) l_default_case = c->u.case_.label;
                    else l_default = lcases[i];
                } else {
                    long long cv = (long long)c->u.case_.value;
                    if (cv >= -2147483648LL && cv <= 2147483647LL) {
                        emit("\tcmpq\t$%lld, %%rax", cv);
                    } else {
                        emit("\tmovabsq\t$%lld, %%rdx", cv);
                        emit("\tcmpq\t%%rdx, %%rax");
                    }
                    emit(placeholder ? "\tje\t.Lcase%d" : "\tje\t.L%d",
                         placeholder ? c->u.case_.label : lcases[i]);
                }
            }
            if (l_default_case >= 0) emit("\tjmp\t.Lcase%d", l_default_case);
            else emit("\tjmp\t.L%d", l_default);
        }

        Stmt* save_break_vla = g_break_vla;
        Stmt* entry = g_active_vla;
        g_break_vla = entry;
        int save_brk = g_break_label;
        g_break_label = l_end;
        for (int i = 0; i < s->u.switch_.n_body; i++) {
            Stmt* c = s->u.switch_.body[i];
            if (c->kind != SK_CASE) {
                gen_stmt(c);
                continue;
            }
            if (c->u.case_.nested && c->u.case_.n_body == 0) continue;   // 入れ子ラベルは本体側で打つ
            emit(".L%d:", lcases[i]);
            for (int j = 0; j < c->u.case_.n_body; j++) gen_stmt(c->u.case_.body[j]);
        }
        restore_vla_stack(entry);
        g_active_vla = entry;
        g_break_vla = save_break_vla;
        g_break_label = save_brk;
        free(lcases);
        emit(".L%d:", l_end);
        if (tbl_id >= 0) {
            emit("\t.section .rodata");
            emit("\t.balign\t4");
            emit(".LJtbl_%d:", tbl_id);
            for (uint64_t k = 0; k <= span; k++) {
                int target_lbl = (tbl_labels[k] >= 0) ? tbl_labels[k] : l_default;
                emit("\t.long\t.L%d - .LJtbl_%d", target_lbl, tbl_id);
            }
            emit("\t.text");
        }
        return;
    }
    case SK_RETURN:
        if (s->u.return_.expr) {
            Type* rt = s->u.return_.expr->ty;
            if (is_i128_ty(g_return_ty)) {   // 128bit は %rax:%rdx で返す
                gen_expr_i128(s->u.return_.expr);
                emit("\tjmp\t.Lepi_%d", g_cur_epilogue);
                return;
            }
            if (is_integer_type(g_return_ty))
                gen_integer_conversion(s->u.return_.expr, g_return_ty);
            else if (g_return_ty->kind == T_LONGDOUBLE) {
                gen_expr_ld(s->u.return_.expr);   // そのまま %st(0) で返す
            }
            else if (g_return_ty->kind == T_FLOAT) {
                bool save_f32 = g_keep_f32;
                g_keep_f32 = false;
                if (rt && rt->kind == T_FLOAT) {
                    gen_expr_f32(s->u.return_.expr);
                } else {
                    gen_real_operand(s->u.return_.expr, true);
                    emit("\tcvtsd2ss\t%%xmm0, %%xmm0");
                }
                g_keep_f32 = save_f32;
            }
            else if (is_flt_ty(g_return_ty)) {
                gen_real_operand(s->u.return_.expr, false);
            } else if (cplx_ld_elem(g_return_ty)) {
                gen_expr_cld(s->u.return_.expr);
                emit("\tmovq\t%d(%%rbp), %%rdx", g_sret_save_off);
                cld_copy("rdx", 0, "rax", 0);
                emit("\taddq\t$32, %%rsp");
                g_sp_depth -= 32;
                emit("\tmovq\t%d(%%rbp), %%rax", g_sret_save_off);
                emit("\tjmp\t.Lepi_%d", g_cur_epilogue);
                return;
            } else
                gen_expr(s->u.return_.expr);
            if (g_sret_save_off && rt && is_cplx_ty(rt) && !cplx_ld_elem(rt)) {
                // 複素数戻り値: sret 領域へ格納し %rax = sret
                if (cplx_ld_elem(rt)) {
                    emit("\tmovq\t%d(%%rbp), %%rdx", g_sret_save_off);
                    for (int k = 0; k < 32; k += 8) {
                        emit("\tmovq\t%d(%%rax), %%rcx", k);
                        emit("\tmovq\t%%rcx, %d(%%rdx)", k);
                    }
                    emit("\tmovq\t%%rdx, %%rax");
                } else {
                    emit("\tmovq\t%d(%%rbp), %%rax", g_sret_save_off);
                    store_cplx_pair(rt, "rax", 0);
                }
                emit("\tjmp\t.Lepi_%d", g_cur_epilogue);
                return;
            }
            if (rt && (rt->kind == T_STRUCT || rt->kind == T_UNION) && struct_ret_in_regs(rt)) {
                // 小さな整数クラス集成体: %rax(:%rdx) で返す
                int rsz = ty_size(rt);
                emit("\tmovq\t(%%rax), %%r10");
                if (rsz > 8) emit("\tmovq\t8(%%rax), %%rdx");
                emit("\tmovq\t%%r10, %%rax");
                emit("\tjmp\t.Lepi_%d", g_cur_epilogue);
                return;
            }
            if (g_sret_save_off && rt && (rt->kind == T_STRUCT || rt->kind == T_UNION)) {
                // 集成体戻り値: sret 領域へバイトコピーし %rax = sret ポインタ
                int sz = ty_size(rt);
                int l_loop = new_label(), l_done = new_label();
                emit("\tmovq\t%%rax, %%rsi");
                emit("\tmovq\t%d(%%rbp), %%r11", g_sret_save_off);
                emit("\txorl\t%%ecx, %%ecx");
                emit(".L%d:", l_loop);
                emit("\tcmpq\t$%d, %%rcx", sz);
                emit("\tjae\t.L%d", l_done);
                emit("\tmovzbl\t(%%rsi,%%rcx), %%edx");
                emit("\tmovb\t%%dl, (%%r11,%%rcx)");
                emit("\tincq\t%%rcx");
                emit("\tjmp\t.L%d", l_loop);
                emit(".L%d:", l_done);
                emit("\tmovq\t%%r11, %%rax");
            }
        }
        emit("\tjmp\t.Lepi_%d", g_cur_epilogue);
        return;
    case SK_BREAK:
        restore_vla_stack(g_break_vla);
        emit("\tjmp\t.L%d", g_break_label);
        return;
    case SK_CONTINUE:
        restore_vla_stack(g_continue_vla);
        emit("\tjmp\t.L%d", g_continue_label);
        return;
    case SK_GOTO: {
        Stmt* target = s->u.label.target;
        restore_vla_stack(target->previous_vla);
        emit("\tjmp\t.Luser_%d_%d", g_cur_epilogue, target->u.label.id);
        return;
    }
    case SK_LABEL:
        emit(".Luser_%d_%d:", g_cur_epilogue, s->u.label.id);
        return;
    default:
        emit("\t# unsupported stmt kind %d", (int)s->kind);
        return;
    }
}
int g_func_no;
static const char* argreg6[6] = { "rdi", "rsi", "rdx", "rcx", "r8", "r9" };
static const char* argreg6_32[6] = { "edi", "esi", "edx", "ecx", "r8d", "r9d" };
static const char* win_argreg4[4] = { "rcx", "rdx", "r8", "r9" };

static bool try_emit_shrink_wrap(FuncDef* fd) {
    if (g_opt_level < 2 || g_win64 || fd->variadic || fd->frame_alignment > 16 || fd->n_params > 6)
        return false;
    if (!fd->body || fd->body->kind != SK_BLOCK || fd->body->u.block.n < 2) return false;
    if (!fd->ret_ty || !is_integer_type(fd->ret_ty) || is_i128_ty(fd->ret_ty) ||
        fd->ret_ty->kind == T_BITINT)
        return false;
    for (int i = 0; i < fd->n_params; i++) {
        Type* pt = fd->param_types[i];
        if (!pt || !is_int_ty(pt) || is_i128_ty(pt) || pt->kind == T_BITINT ||
            pt->kind == T_HALF || passes_in_xmm(pt) || is_x87_ty(pt) || fd->param_array_bounds[i])
            return false;
    }
    Stmt* s0 = fd->body->u.block.stmts[0];
    if (!s0 || s0->kind != SK_IF || s0->u.if_.else_) return false;
    Stmt* ret_s = unwrap_single_stmt(s0->u.if_.then);
    if (!ret_s || ret_s->kind != SK_RETURN || !ret_s->u.return_.expr) return false;

    Expr* cond = s0->u.if_.cond;
    if (!cond || cond->kind != NK_BIN) return false;
    Op op = cond->u.bin.op;
    if (op != OP_LE && op != OP_LT && op != OP_EQ) return false;
    VarInfo* pv = simple_local_var(cond->u.bin.l);
    if (!pv) return false;
    int pi = -1;
    for (int i = 0; i < fd->n_params; i++) {
        if (fd->param_slots[i] > 0 && sema_var_at(fd->param_slots[i] - 1) == pv) {
            pi = i;
            break;
        }
    }
    if (pi < 0) return false;
    int psz = ty_size(pv->ty);
    if (pv->ty->kind == T_BOOL || (psz != 4 && psz != 8)) return false;
    if (psz == 4 && !ty_is_signed(pv->ty)) return false;
    Type* at = cond->u.bin.arithmetic_ty;
    if (!at || ty_size(at) != psz) return false;
    if (psz == 4 && !ty_is_signed(at)) return false;
    bool cmp_signed = ty_is_signed(at);

    long long imm = 0;
    if (!eval_const_int(cond->u.bin.r, &imm)) return false;
    if (imm < -2147483648LL || imm > 2147483647LL) return false;

    Expr* re = ret_s->u.return_.expr;
    bool ret_param = (simple_local_var(re) == pv);
    long long imm2 = 0;
    if (ret_param) {
        int rsz = ty_size(fd->ret_ty);
        if (fd->ret_ty->kind == T_BOOL || (rsz != 4 && rsz != 8)) return false;
    } else {
        if (!eval_const_int(re, &imm2)) return false;
        imm2 = (long long)convert_integer_constant(fd->ret_ty, imm2);
    }

    int l_body = new_label();
    if (psz == 4) emit("\tcmpl\t$%lld, %%%s", imm, argreg6_32[pi]);
    else emit("\tcmpq\t$%lld, %%%s", imm, argreg6[pi]);
    const char* jcc = (op == OP_EQ) ? "jne" :
                      (op == OP_LT) ? (cmp_signed ? "jge" : "jae") :
                                      (cmp_signed ? "jg"  : "ja");
    emit("\t%s\t.L%d", jcc, l_body);
    if (ret_param) {
        int rsz = ty_size(fd->ret_ty);
        if (rsz == 4) emit("\tmovl\t%%%s, %%eax", argreg6_32[pi]);
        else if (psz == 4 && ty_is_signed(pv->ty)) emit("\tmovslq\t%%%s, %%rax", argreg6_32[pi]);
        else if (psz == 4) emit("\tmovl\t%%%s, %%eax", argreg6_32[pi]);
        else emit("\tmovq\t%%%s, %%rax", argreg6[pi]);
    } else {
        if (imm2 == 0) emit("\txorl\t%%eax, %%eax");
        else if (imm2 > 0 && imm2 <= 2147483647LL) emit("\tmovl\t$%lld, %%eax", imm2);
        else if (imm2 >= -2147483648LL && imm2 < 0) {
            if (ty_size(fd->ret_ty) <= 4) emit("\tmovl\t$%lld, %%eax", imm2);
            else emit("\tmovq\t$%lld, %%rax", imm2);
        } else emit("\tmovabsq\t$%lld, %%rax", imm2);
    }
    emit("\tret");
    emit_local_label(l_body);
    return true;
}

void gen_function(FuncDef* fd) {
    VarInfo* reg_vars[17];
    bool frameless = false;
    bool is_leaf = false;
    int n_reg_vars = alloc_func_regs(fd, reg_vars, &frameless, &is_leaf);
    VarInfo* callee_vars[5];
    int n_callee_vars = 0;
    g_cur_func_body = fd->body;
    g_cur_caller_reg_mask = 0;
    g_cur_xmm_reg_mask = 0;
    for (int i = 0; i < n_reg_vars; i++) {
        int rid = reg_vars[i]->reg_id;
        if (rid >= 1 && rid <= 5) callee_vars[n_callee_vars++] = reg_vars[i];
        else if (rid >= 6 && rid <= 9) g_cur_caller_reg_mask |= (1 << rid);
        else if (rid >= 10 && rid <= 17) g_cur_xmm_reg_mask |= (1 << rid);
    }
    g_active_vla = g_break_vla = g_continue_vla = NULL;
    g_return_ty = fd->ret_ty;
    g_cur_epilogue = g_func_no;
    bool sret = fd->ret_ty && (fd->ret_ty->kind == T_STRUCT || fd->ret_ty->kind == T_UNION || is_cplx_ty(fd->ret_ty));
    if (sret && struct_ret_in_regs(fd->ret_ty)) sret = false;   // %rax/%rdx 返し
    if (sret) frameless = false;
    g_sret_save_off = sret ? -(fd->frame_size + 16) : 0;
    // 可変引数関数: レジスタ保存領域(SYSV ABI 準拠: GP 48B + SSE 128B)
    bool variadic = fd->variadic;
    g_va_save_off = 0; g_va_named_gp = 0; g_va_named_flt = 0; g_va_named_stack = 0;
    if (variadic && g_win64) {
        g_va_named_gp = fd->n_params;
    } else if (variadic) {   // g_va_named_stack は「スタック渡し名前付き引数のバイト数」
        for (int i = 0; i < fd->n_params; i++) {
            Type* pt = fd->param_types[i];
            if (is_x87_ty(pt)) {
                g_va_named_stack = (g_va_named_stack + 15) & ~15;
                g_va_named_stack += 16;
            } else if (passes_in_xmm(pt)) {
                if (g_va_named_flt < 8) g_va_named_flt++;
                else g_va_named_stack += 8;
            } else if (g_va_named_gp < 6) g_va_named_gp++;
            else g_va_named_stack += 8;
        }
    }
    int va_area = (variadic && !g_win64) ? 176 : 0;
    int win_callee_save = g_win64 ? 16 : 0;
    int reg_save_bytes = n_callee_vars > 0 ? (((n_callee_vars * 8) + 15) & ~15) : 0;
    int frame = fd->frame_size + (sret ? 16 : 0) + va_area + win_callee_save + reg_save_bytes;
    int reg_save_off = -frame;
    g_win64_save_off = g_win64 ? -(frame - reg_save_bytes) : 0;
    // An over-aligned frame keeps the original stack base for arguments and return.
    g_incoming_frame_slot = fd->frame_alignment > 16 ? -(frame + 8) : 0;
    if (variadic && !g_win64) g_va_save_off = -(frame - reg_save_bytes - win_callee_save);   // 保存領域はフレーム最下位から
    emit("\t.text");
    if (!fd->is_static) emit("\t.globl\t%s", fd->name);   // static は内部結合
    emit("\t.type\t%s, @function", fd->name);
    emit("%s:", fd->name);
    int start_stmt = 0;
    if (!g_win64 && frameless && !is_leaf && n_callee_vars > 0 && !sret && try_emit_shrink_wrap(fd)) {
        start_stmt = 1;
    }
    bool frameless_align_pad = frameless && !is_leaf && ((n_callee_vars & 1) == 0);
    g_cur_rsp_mod16 = frameless ? ((8 + n_callee_vars * 8 + (frameless_align_pad ? 8 : 0)) & 15) : (frame & 15);
    if (frameless) {
        for (int i = 0; i < n_callee_vars; i++)
            emit("\tpushq\t%%%s", k_reg64[callee_vars[i]->reg_id]);
        if (frameless_align_pad) emit("\tsubq\t$8, %%rsp");
    } else {
        emit("\tpushq\t%%rbp");
        if (g_incoming_frame_slot) {
            emit("\tmovq\t%%rsp, %%r11");
            emit("\tandq\t$-%d, %%rsp", fd->frame_alignment);
        }
        emit("\tmovq\t%%rsp, %%rbp");
        if (g_incoming_frame_slot) {
            emit("\tsubq\t$%d, %%rsp", frame + 16);
            emit("\tmovq\t%%r11, %d(%%rbp)", g_incoming_frame_slot);
        } else if (frame) {
            emit("\tsubq\t$%d, %%rsp", frame);
        }
        for (int i = 0; i < n_callee_vars; i++)
            emit("\tmovq\t%%%s, %d(%%rbp)", k_reg64[callee_vars[i]->reg_id], reg_save_off + i * 8);
    }
    if (g_win64) {
        emit("\tmovq\t%%rsi, %d(%%rbp)", g_win64_save_off);
        emit("\tmovq\t%%rdi, %d(%%rbp)", g_win64_save_off + 8);
    }
    if (sret) emit("\tmovq\t%%r10, %d(%%rbp)", g_sret_save_off);   // sret ポインタ退避
    if (variadic && g_win64) {
        for (int i = 0; i < 4; i++)
            emit("\tmovq\t%%%s, %d(%%%s)", win_argreg4[i], 16 + 8 * i, g_incoming_frame_slot ? "r11" : "rbp");
    } else if (variadic) {
        // 可変引数: 到着時点の全レジスタ引数を保存(va_list の reg_save_area)
        for (int i = 0; i < 6; i++)
            emit("\tmovq\t%%%s, %d(%%rbp)", argreg6[i], g_va_save_off + 8 * i);
        for (int i = 0; i < 8; i++)
            emit("\tmovsd\t%%xmm%d, %d(%%rbp)", i, g_va_save_off + 48 + 16 * i);
    }
    g_sp_depth = 0;
    int named_gp = 0, named_fp = 0, stack_index = 0;   // stack_index はバイト数
    for (int i = 0; i < fd->n_params; i++) {
        Type* type = fd->param_types[i];
        bool x87 = is_x87_ty(type);
        bool floating = passes_in_xmm(type);
        bool i128p = is_i128_ty(type);
        int reg = 0;
        bool on_stack;
        int incoming = 0;
        if (g_win64) {
            if (x87) {
                stack_index = (stack_index + 15) & ~15;
                incoming = 48 + stack_index;
                stack_index += 16;
                on_stack = true;
            } else if (i128p) {
                if (i + 1 < 4 && named_gp <= 2) { reg = i; named_gp = i + 2; on_stack = false; }
                else {
                    stack_index = (stack_index + 15) & ~15;
                    incoming = 48 + stack_index;
                    stack_index += 16;
                    on_stack = true;
                    named_gp = 4;
                }
            } else if (i < 4 && named_gp <= i) {
                reg = i;
                named_gp = i + 1;
                on_stack = false;
            } else {
                incoming = 48 + stack_index;
                stack_index += 8;
                on_stack = true;
            }
        } else {
            if (x87) { on_stack = true; }                       // X87 は常にメモリ
            else if (i128p) {                                   // 128bit は GP 2 個
                if (named_gp + 1 < 6) { reg = named_gp; named_gp += 2; on_stack = false; }
                else { reg = 6; on_stack = true; named_gp = 6; }
            } else if (floating) { reg = named_fp++; on_stack = reg >= 8; }
            else { reg = named_gp++; on_stack = reg >= 6; }
            if (x87) {
                stack_index = (stack_index + 15) & ~15;
                incoming = 16 + stack_index;
                stack_index += 16;
            } else if (i128p && on_stack) {
                stack_index = (stack_index + 15) & ~15;
                incoming = 16 + stack_index;
                stack_index += 16;
            } else if (on_stack) {
                incoming = 16 + stack_index;
                stack_index += 8;
            }
        }
        VarInfo* v = fd->param_slots[i] ? sema_var_at(fd->param_slots[i] - 1) : NULL;
        if (!v) continue;

        if (i128p) {   // 128bit: レジスタ対 or スタック 16 バイト
            if (on_stack) {
                for (int k = 0; k < 16; k += 8) {
                    emit("\tmovq\t%d(%%%s), %%rax", incoming + k, g_incoming_frame_slot ? "r11" : "rbp");
                    emit("\tmovq\t%%rax, %d(%%rbp)", v->offset + k);
                }
            } else {
                const char** gr = g_win64 ? win_argreg4 : argreg6;
                emit("\tmovq\t%%%s, %d(%%rbp)", gr[reg], v->offset);
                emit("\tmovq\t%%%s, %d(%%rbp)", gr[reg + 1], v->offset + 8);
            }
            continue;
        }
        if (x87) {   // 16 バイトの x87 値をそのままローカル枠へ
            for (int k = 0; k < 16; k += 8) {
                emit("\tmovq\t%d(%%%s), %%rax", incoming + k, g_incoming_frame_slot ? "r11" : "rbp");
                emit("\tmovq\t%%rax, %d(%%rbp)", v->offset + k);
            }
            continue;
        }

        if (type->kind == T_HALF) {
            const char** gp = g_win64 ? win_argreg4 : argreg6;
            // GPR(またはスタック)の下位 16bit = binary16
            if (on_stack) emit("\tmovq\t%d(%%%s), %%rax", incoming, g_incoming_frame_slot ? "r11" : "rbp");
            else emit("\tmovq\t%%%s, %%rax", gp[reg]);
            emit("\tmovw\t%%ax, %d(%%rbp)", v->offset);
            (void)0;
            continue;
        }
        if (type->kind == T_FLOAT) {
            if (v->reg_id >= 10) {
                if (on_stack)
                    emit("\tmovss\t%d(%%%s), %%%s", incoming, g_incoming_frame_slot ? "r11" : "rbp", k_xmm[v->reg_id]);
                else
                    emit("\tmovss\t%%xmm%d, %%%s", reg, k_xmm[v->reg_id]);
            } else if (on_stack) {
                emit("\tmovl\t%d(%%%s), %%eax", incoming, g_incoming_frame_slot ? "r11" : "rbp");
                emit("\tmovl\t%%eax, %d(%%rbp)", v->offset);
            } else {
                emit("\tmovss\t%%xmm%d, %d(%%rbp)", reg, v->offset);
            }
            continue;
        }
        if (floating) {
            if (v->reg_id >= 10) {
                if (on_stack)
                    emit("\tmovsd\t%d(%%%s), %%%s", incoming, g_incoming_frame_slot ? "r11" : "rbp", k_xmm[v->reg_id]);
                else
                    emit("\tmovsd\t%%xmm%d, %%%s", reg, k_xmm[v->reg_id]);
                continue;
            }
            if (!on_stack) {
                emit("\tmovsd\t%%xmm%d, %d(%%rbp)", reg, v->offset);
                continue;
            }
        }
        if (!on_stack && type->kind != T_STRUCT && type->kind != T_UNION && !is_cplx_ty(type)) {
            const char* src = (g_win64 ? win_argreg4 : argreg6)[reg];
            if (v->reg_id > 0) emit("\tmovq\t%%%s, %%%s", src, k_reg64[v->reg_id]);
            else emit("\tmovq\t%%%s, %d(%%rbp)", src, v->offset);
            continue;
        }
        if (on_stack)
            emit("\tmovq\t%d(%%%s), %%rax", incoming, g_incoming_frame_slot ? "r11" : "rbp");
        else
            emit("\tmovq\t%%%s, %%rax", (g_win64 ? win_argreg4 : argreg6)[reg]);

        if (type->kind == T_STRUCT || type->kind == T_UNION || is_cplx_ty(type)) {
            int size = ty_size(type);
            for (int k = 0; k + 8 <= size; k += 8) {
                emit("\tmovq\t%d(%%rax), %%r11", k);
                emit("\tmovq\t%%r11, %d(%%rbp)", v->offset + k);
            }
            for (int k = (size / 8) * 8; k < size; k++) {
                emit("\tmovzbl\t%d(%%rax), %%r11d", k);
                emit("\tmovb\t%%r11b, %d(%%rbp)", v->offset + k);
            }
        } else if (v->reg_id > 0) {
            emit("\tmovq\t%%rax, %%%s", k_reg64[v->reg_id]);
        } else {
            emit("\tmovq\t%%rax, %d(%%rbp)", v->offset);
        }
    }
    // VLA パラメータ: 実行時の配列次元をフレームスロットへ保存する。
    for (int i = 0; i < fd->n_params; i++) {
        Expr* bound = fd->param_array_bounds[i];
        if (bound) {
            long long constant;
            if (!eval_const_int(bound, &constant)) gen_expr_int(bound);
        }
        gen_array_bounds(fd->param_types[i], fd);
    }
    if (fd->body) {
        for (int i = start_stmt; i < fd->body->u.block.n; i++) gen_stmt(fd->body->u.block.stmts[i]);
    }
    // main は暗黙に 0 を返す(C17 15.15.5p2)。
    if (fd->ret_ty->kind == T_INT && strcmp(fd->name, "main") == 0) emit("\txorl\t%%eax, %%eax");
    emit(".Lepi_%d:", g_cur_epilogue);
    if (frameless) {
        if (frameless_align_pad) emit("\taddq\t$8, %%rsp");
        for (int i = n_callee_vars - 1; i >= 0; i--)
            emit("\tpopq\t%%%s", k_reg64[callee_vars[i]->reg_id]);
    } else {
        for (int i = 0; i < n_callee_vars; i++)
            emit("\tmovq\t%d(%%rbp), %%%s", reg_save_off + i * 8, k_reg64[callee_vars[i]->reg_id]);
        if (g_win64) {
            emit("\tmovq\t%d(%%rbp), %%rsi", g_win64_save_off);
            emit("\tmovq\t%d(%%rbp), %%rdi", g_win64_save_off + 8);
        }
        if (g_incoming_frame_slot) {
            emit("\tmovq\t%d(%%rbp), %%rsp", g_incoming_frame_slot);
            emit("\tpopq\t%%rbp");
        } else {
            emit("\tleave");
        }
    }
    emit("\tret");
    emit("\t.size\t%s, .-%s", fd->name, fd->name);
    for (int i = 0; i < n_reg_vars; i++) reg_vars[i]->reg_id = 0;
    g_cur_func_body = NULL;
    g_cur_caller_reg_mask = 0;
    g_cur_xmm_reg_mask = 0;
    g_cur_rsp_mod16 = 0;
}

