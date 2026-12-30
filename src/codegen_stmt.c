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
    if (psz == 4) emit("\tcmpl\t$%lld, %%%s", imm, k_argreg32[pi]);
    else emit("\tcmpq\t$%lld, %%%s", imm, k_argreg6[pi]);
    const char* jcc = (op == OP_EQ) ? "jne" :
                      (op == OP_LT) ? (cmp_signed ? "jge" : "jae") :
                                      (cmp_signed ? "jg"  : "ja");
    emit("\t%s\t.L%d", jcc, l_body);
    if (ret_param) {
        int rsz = ty_size(fd->ret_ty);
        if (rsz == 4) emit("\tmovl\t%%%s, %%eax", k_argreg32[pi]);
        else if (psz == 4 && ty_is_signed(pv->ty)) emit("\tmovslq\t%%%s, %%rax", k_argreg32[pi]);
        else if (psz == 4) emit("\tmovl\t%%%s, %%eax", k_argreg32[pi]);
        else emit("\tmovq\t%%%s, %%rax", k_argreg6[pi]);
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
            emit("\tmovq\t%%%s, %d(%%%s)", k_win_argreg4[i], 16 + 8 * i, g_incoming_frame_slot ? "r11" : "rbp");
    } else if (variadic) {
        // 可変引数: 到着時点の全レジスタ引数を保存(va_list の reg_save_area)
        for (int i = 0; i < 6; i++)
            emit("\tmovq\t%%%s, %d(%%rbp)", k_argreg6[i], g_va_save_off + 8 * i);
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
                const char** gr = g_win64 ? k_win_argreg4 : k_argreg6;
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
            const char** gp = g_win64 ? k_win_argreg4 : k_argreg6;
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
            const char* src = (g_win64 ? k_win_argreg4 : k_argreg6)[reg];
            if (v->reg_id > 0) emit("\tmovq\t%%%s, %%%s", src, k_reg64[v->reg_id]);
            else emit("\tmovq\t%%%s, %d(%%rbp)", src, v->offset);
            continue;
        }
        if (on_stack)
            emit("\tmovq\t%d(%%%s), %%rax", incoming, g_incoming_frame_slot ? "r11" : "rbp");
        else
            emit("\tmovq\t%%%s, %%rax", (g_win64 ? k_win_argreg4 : k_argreg6)[reg]);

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

