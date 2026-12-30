#include "codegen_internal.h"

void gen_real_arithmetic(Op op, bool single) {
    const char* instruction;
    switch (op) {
    case OP_ADD: instruction = single ? "addss" : "addsd"; break;
    case OP_SUB: instruction = single ? "subss" : "subsd"; break;
    case OP_MUL: instruction = single ? "mulss" : "mulsd"; break;
    case OP_DIV: instruction = single ? "divss" : "divsd"; break;
    default: return;
    }
    if (single) {
        emit("\tcvtsd2ss\t%%xmm0, %%xmm0");
        emit("\tcvtsd2ss\t%%xmm1, %%xmm1");
    }
    emit("\t%s\t%%xmm1, %%xmm0", instruction);
    if (single) emit("\tcvtss2sd\t%%xmm0, %%xmm0");
}

static void gen_atomic_real_update(Expr* left, Expr* right, Op op, bool single, bool postfix) {
    bool float_object = left->ty->kind == T_FLOAT;
    gen_addr(left);
    sp_push_rax();
    if (right) {
        gen_real_operand(right, single);
        emit("\tmovapd\t%%xmm0, %%xmm4");
    } else {
        emit("\tmovabsq\t$0x3ff0000000000000, %%rdx");
        emit("\tmovq\t%%rdx, %%xmm4");
    }
    sp_pop_reg("rcx");

    int retry = new_label();
    emit(".L%d:", retry);
    if (float_object) {
        emit("\tmovl\t(%%rcx), %%eax");
        emit("\tmovd\t%%eax, %%xmm0");
        emit("\tcvtss2sd\t%%xmm0, %%xmm0");
    } else {
        emit("\tmovq\t(%%rcx), %%rax");
        emit("\tmovq\t%%rax, %%xmm0");
    }
    if (postfix) emit("\tmovapd\t%%xmm0, %%xmm3");
    emit("\tmovapd\t%%xmm4, %%xmm1");
    gen_real_arithmetic(op, single);
    if (float_object) {
        emit("\tcvtsd2ss\t%%xmm0, %%xmm0");
        emit("\tmovd\t%%xmm0, %%edx");
        emit("\tlock cmpxchgl\t%%edx, (%%rcx)");
    } else {
        emit("\tmovq\t%%xmm0, %%rdx");
        emit("\tlock cmpxchgq\t%%rdx, (%%rcx)");
    }
    emit("\tjne\t.L%d", retry);
    if (postfix) emit("\tmovapd\t%%xmm3, %%xmm0");
    else if (float_object) emit("\tcvtss2sd\t%%xmm0, %%xmm0");
}

void gen_expr_flt(Expr* e) {
    if (!e) { emit("\txorps\t%%xmm0, %%xmm0"); return; }
    if (is_integer_type(e->ty)) {
        gen_real_operand(e, false);
        return;
    }
    switch (e->kind) {
    case NK_ATOMICRMW:
        gen_atomic_exchange(e);
        return;
    case NK_CALL:
        if (e->ty && is_flt_ty(e->ty)) { gen_call(e); return; }
        gen_expr_int(e);
        emit("\tcvtsi2sdq\t%%rax, %%xmm0");
        return;
    case NK_VA_ARG: {
        if (g_win64) {
            gen_addr(e->u.va.ap);   // rax = &va_list (char**)
            emit("\tmovq\t(%%rax), %%rdx");
            emit("\taddq\t$8, (%%rax)");
            if (e->cast_ty && e->cast_ty->kind == T_FLOAT) emit("\tmovss\t(%%rdx), %%xmm0");
            else emit("\tmovsd\t(%%rdx), %%xmm0");
            return;
        }
        gen_expr_int(e->u.va.ap);   // rax = &va_list
        if (e->ty && e->ty->kind == T_LONGDOUBLE) {
            // X87 引数は overflow_arg_area の 16 バイト境界から 16 バイト読む。
            emit("\tmovq\t8(%%rax), %%rdx");     // overflow_arg_area
            emit("\taddq\t$15, %%rdx");
            emit("\tandq\t$-16, %%rdx");
            emit("\tleaq\t16(%%rdx), %%rcx");
            emit("\tmovq\t%%rcx, 8(%%rax)");
            emit("\tfldt\t(%%rdx)");
            emit("\tfstpl\t-8(%%rsp)");
            emit("\tmovsd\t-8(%%rsp), %%xmm0");
            return;
        }
        int l_ov = new_label(), l_done = new_label();
        emit("\tmovl\t4(%%rax), %%ecx");
        emit("\tcmpl\t$176, %%ecx");   // 48(GP) + 128(SSE)
        emit("\tjae\t.L%d", l_ov);
        emit("\tmovq\t16(%%rax), %%rdx");   // reg_save_area
        emit("\taddq\t%%rcx, %%rdx");
        emit("\taddl\t$16, 4(%%rax)");
        emit("\tjmp\t.L%d", l_done);
        emit(".L%d:", l_ov);
        emit("\tmovq\t8(%%rax), %%rdx");     // overflow_arg_area
        emit("\taddq\t$8, 8(%%rax)");
        emit(".L%d:", l_done);
        if (e->cast_ty && e->cast_ty->kind == T_FLOAT) emit("\tmovss\t(%%rdx), %%xmm0");
        else emit("\tmovsd\t(%%rdx), %%xmm0");
        return;
    }
    case NK_FLOAT: {
        double d = e->u.float_v;
        uint64_t bits; memcpy(&bits, &d, 8);
        int id = new_label();
        emit("\t.section .rodata");
        emit(".LF%d:", id);
        emit("\t.quad\t0x%016llx", (unsigned long long)bits);
        emit("\t.text");
        emit("\tmovsd\t.LF%d(%%rip), %%xmm0", id);
        return;
    }
    case NK_IDENT:
        gen_addr_slot(e->u.ident.name, e->var_slot);
        load_val_from_rax(e->ty);
        return;
    case NK_CREAL:
    case NK_CIMAG:
        gen_expr_cplx(e);   // 該当成分が %xmm0 に入る
        return;
    case NK_CAST:
        if (e->u.sizeof_e.e->ty && is_i128_ty(e->u.sizeof_e.e->ty)) {
            gen_expr_i128(e->u.sizeof_e.e);
            emit("\tmovq\t%%rax, %%rdi");
            emit("\tmovq\t%%rdx, %%rsi");
            emit(ty_is_signed(e->u.sizeof_e.e->ty) ? "\tcall\t__floattidf" : "\tcall\t__floatuntidf");
            if (e->ty->kind == T_FLOAT) emit("\tcvtsd2ss\t%%xmm0, %%xmm0");
            return;
        }
        if (e->u.sizeof_e.e->ty && cplx_ld_elem(e->u.sizeof_e.e->ty)) {
            gen_expr_cld(e->u.sizeof_e.e);
            emit("\tfldt\t(%%rax)");
            emit("\tfstpl\t-8(%%rsp)");
            emit("\tmovsd\t-8(%%rsp), %%xmm0");
            emit("\tfldt\t16(%%rax)");
            emit("\tfstpl\t-8(%%rsp)");
            emit("\tmovsd\t-8(%%rsp), %%xmm1");
            emit("\taddq\t$32, %%rsp");
            g_sp_depth -= 32;
            return;
        }
        gen_real_operand(e->u.sizeof_e.e, e->ty->kind == T_FLOAT);
        return;
    case NK_SIZEOF: {
        int sz = 8;
        if (e->cast_ty) sz = ty_size(e->cast_ty);
        emit("\tmovq\t$%d, %%rax", sz);
        emit("\tcvtsi2sdq\t%%rax, %%xmm0");
        return;
    }
    case NK_UNARY: {
        Op op = e->u.un.op;
        if (op == OP_INC || op == OP_DEC || op == OP_POSTINC || op == OP_POSTDEC) {
            bool postfix = op == OP_POSTINC || op == OP_POSTDEC;
            bool increment = op == OP_INC || op == OP_POSTINC;
            if (e->u.un.e->ty->is_atomic) {
                gen_atomic_real_update(e->u.un.e, NULL, increment ? OP_ADD : OP_SUB,
                                       e->ty->kind == T_FLOAT, postfix);
                return;
            }
            gen_addr(e->u.un.e);
            load_val_from_rax(e->ty);
            if (postfix) emit("\tmovapd\t%%xmm0, %%xmm3");
            emit("\tmovabsq\t$0x3ff0000000000000, %%rdx");
            emit("\tmovq\t%%rdx, %%xmm1");
            gen_real_arithmetic(increment ? OP_ADD : OP_SUB, e->ty->kind == T_FLOAT);
            store_val_to_rax_addr(e->ty, "rdx");
            if (postfix) emit("\tmovapd\t%%xmm3, %%xmm0");
            return;
        }
        if (e->u.un.op == OP_NEG) { gen_expr_flt(e->u.un.e); emit("\tmovsd\t.LCneg(%%rip), %%xmm1"); emit("\txorpd\t%%xmm1, %%xmm0"); return; }
        if (e->u.un.op == OP_DEREF) {
            gen_expr_int(e->u.un.e);
            load_val_from_rax(e->ty);
            return;
        }
        gen_expr_flt(e->u.un.e);
        return;
    }
    case NK_TERNARY: {
        int l_true = new_label(), l_end = new_label();
        gen_truth(e->u.ternary.cond);
        emit("\ttestq\t%%rax, %%rax");
        emit("\tje\t.L%d", l_true);
        gen_real_operand(e->u.ternary.then_, e->ty->kind == T_FLOAT);
        emit("\tjmp\t.L%d", l_end);
        emit(".L%d:", l_true);
        gen_real_operand(e->u.ternary.else_, e->ty->kind == T_FLOAT);
        emit(".L%d:", l_end);
        return;
    }
    case NK_INDEX: {
        gen_addr(e);
        load_val_from_rax(e->ty);
        return;
    }
    case NK_FIELD: {
        gen_addr(e);
        load_val_from_rax(e->ty);
        return;
    }
    case NK_BIN: {
        Op op = e->u.bin.op;
        if (op == OP_COMMA) {   // 左を評価(捨て)て右の値
            gen_expr(e->u.bin.l);
            gen_expr_flt(e->u.bin.r);
            return;
        }
        if (op >= OP_ADD_ASSIGN && op <= OP_XOR_ASSIGN) {
            Op plain = compound_base_op(op);
            bool single = e->u.bin.arithmetic_ty && e->u.bin.arithmetic_ty->kind == T_FLOAT;
            if (e->u.bin.l->ty->is_atomic) {
                gen_atomic_real_update(e->u.bin.l, e->u.bin.r, plain, single, false);
                return;
            }
            gen_addr(e->u.bin.l);
            sp_push_rax();
            gen_real_operand(e->u.bin.r, single);
            emit("\tmovsd\t%%xmm0, %%xmm1");
            sp_pop_reg("rax");
            load_val_from_rax(e->ty);
            gen_real_arithmetic(plain, single);
            store_val_to_rax_addr(e->ty, "rdx");
            return;
        }
        if (op == OP_ASSIGN) {
            gen_addr(e->u.bin.l);
            sp_push_rax();
            gen_real_operand(e->u.bin.r, e->ty->kind == T_FLOAT);
            sp_pop_reg("rax");
            store_val_to_rax_addr(e->ty, "rdx");
            return;
        }
        // 右辺は左辺を評価する間スタックに保持する。
        bool single = e->ty->kind == T_FLOAT;
        gen_real_operand(e->u.bin.r, single);
        emit("\tsubq\t$16, %%rsp"); g_sp_depth += 16;
        emit("\tmovsd\t%%xmm0, (%%rsp)");
        gen_real_operand(e->u.bin.l, single);
        emit("\tmovsd\t(%%rsp), %%xmm1");
        emit("\taddq\t$16, %%rsp"); g_sp_depth -= 16;
        gen_real_arithmetic(op, single);
        return;
    }
    default:
        gen_expr_int(e);
        emit("\tcvtsi2sdq\t%%rax, %%xmm0");
        return;
    }
}

// long double (%st(0), x87 80bit) の評価

static void emit_ld_constant(long double v) {
    unsigned char buf[16];
    memset(buf, 0, sizeof(buf));
    memcpy(buf, &v, 10);
    int id = new_label();
    emit("\t.section .rodata");
    emit(".LT%d:", id);
    for (int i = 0; i < 16; i++) emit("\t.byte\t%u", (unsigned)buf[i]);
    emit("\t.text");
    emit("\tfldt\t.LT%d(%%rip)", id);
}

// %xmm0 の double を %st(0) へ
static void ld_from_xmm_double(void) {
    emit("\tmovsd\t%%xmm0, -8(%%rsp)");
    emit("\tfldl\t-8(%%rsp)");
}

// %rax の整数を %st(0) へ (符号なし 64bit にも対応)
static void ld_from_rax_int(Type* t) {
    emit("\tmovq\t%%rax, -8(%%rsp)");
    emit("\tfildq\t-8(%%rsp)");
    if (t && t->kind != T_BITINT && !ty_is_signed(t) && ty_size(t) == 8) {
        int skip = new_label();
        emit("\ttestq\t%%rax, %%rax");
        emit("\tjns\t.L%d", skip);
        int id = new_label();
        emit("\t.section .rodata");
        emit(".LT%d:", id);
        emit("\t.quad\t0x43f0000000000000");   // 2^64
        emit("\t.text");
        emit("\tfaddl\t.LT%d(%%rip)", id);
        emit(".L%d:", skip);
    }
}

// %st(0) を %rax の整数へ (丸めは 0 方向、符号なし 64bit にも対応)
void ld_to_rax_int(Type* t) {
    if (t && t->kind != T_BITINT && !ty_is_signed(t) && ty_size(t) == 8) {
        int big = new_label(), done = new_label();
        int id = new_label();
        emit("\t.section .rodata");
        emit(".LT%d:", id);
        emit("\t.quad\t0x43e0000000000000");   // 2^63
        emit("\t.text");
        emit("\tfldl\t.LT%d(%%rip)", id);       // %st(0)=2^63, %st(1)=x
        emit("\tfucomip\t%%st(1), %%st");       // 2^63 ? x / 2^63 を pop
        emit("\tjbe\t.L%d", big);               // x >= 2^63 (NaN 含む)
        emit("\tfisttpq\t-8(%%rsp)");
        emit("\tmovq\t-8(%%rsp), %%rax");
        emit("\tjmp\t.L%d", done);
        emit(".L%d:", big);
        emit("\tfldl\t.LT%d(%%rip)", id);
        emit("\tfsubrp\t%%st, %%st(1)");        // x - 2^63
        emit("\tfisttpq\t-8(%%rsp)");
        emit("\tmovq\t-8(%%rsp), %%rax");
        emit("\tbtsq\t$63, %%rax");
        emit(".L%d:", done);
        convert_integer_rax(t);
        return;
    }
    emit("\tfisttpq\t-8(%%rsp)");
    emit("\tmovq\t-8(%%rsp), %%rax");
    convert_integer_rax(t);
}

// long double の値を %st(0) に残す。呼び出し側は必ず 1 個だけ pop すること。
void gen_expr_ld(Expr* e) {
    if (!e) { emit("\tfldz"); return; }
    if (is_integer_type(e->ty)) {
        gen_expr_int(e);
        ld_from_rax_int(e->ty);
        return;
    }
    // double/float の式は double へ丸めてから 80bit へ
    if (e->ty && is_flt_ty(e->ty) && e->ty->kind != T_LONGDOUBLE) {
        gen_expr_flt(e);
        ld_from_xmm_double();
        return;
    }
    switch (e->kind) {
    case NK_FLOAT:
        emit_ld_constant(e->float_ld);
        return;
    case NK_CALL: {
        bool save = g_keep_st0;
        g_keep_st0 = true;
        gen_call(e);
        g_keep_st0 = save;
        return;
    }
    case NK_VA_ARG: {
        gen_expr_int(e->u.va.ap);   // rax = &va_list
        emit("\tmovq\t8(%%rax), %%rdx");     // overflow_arg_area
        emit("\taddq\t$15, %%rdx");
        emit("\tandq\t$-16, %%rdx");
        emit("\tleaq\t16(%%rdx), %%rcx");
        emit("\tmovq\t%%rcx, 8(%%rax)");
        emit("\tfldt\t(%%rdx)");
        return;
    }
    case NK_CREAL:
    case NK_CIMAG:
        if (e->u.cpart.e && e->u.cpart.e->ty && cplx_ld_elem(e->u.cpart.e->ty)) {
            gen_expr_cld(e->u.cpart.e);
            emit("\tfldt\t%d(%%rax)", e->kind == NK_CREAL ? 0 : 16);
            emit("\taddq\t$32, %%rsp");
            g_sp_depth -= 32;
            return;
        }
        gen_expr_flt(e);
        ld_from_xmm_double();
        return;
    case NK_CAST: {
        Expr* src = e->u.sizeof_e.e;
        if (src->ty && is_i128_ty(src->ty)) {
            // 128bit → long double (libgcc: 結果は %st(0))
            gen_expr_i128(src);
            emit("\tmovq\t%%rax, %%rdi");
            emit("\tmovq\t%%rdx, %%rsi");
            emit(ty_is_signed(src->ty) ? "\tcall\t__floattixf" : "\tcall\t__floatuntixf");
        } else if (is_integer_type(src->ty)) {
            gen_expr_int(src);
            ld_from_rax_int(src->ty);
        } else if (src->ty && cplx_ld_elem(src->ty)) {
            gen_expr_cld(src);
            emit("\tfldt\t(%%rax)");   // 実部
            emit("\taddq\t$32, %%rsp");
            g_sp_depth -= 32;
        } else if (is_cplx_ty(src->ty)) {
            gen_expr_cplx(src);   // 実部が %xmm0
            ld_from_xmm_double();
        } else {
            gen_real_operand(src, src->ty && src->ty->kind == T_FLOAT);
            ld_from_xmm_double();
        }
        return;
    }
    case NK_UNARY: {
        Op op = e->u.un.op;
        if (op == OP_INC || op == OP_DEC || op == OP_POSTINC || op == OP_POSTDEC) {
            bool postfix = op == OP_POSTINC || op == OP_POSTDEC;
            bool increment = op == OP_INC || op == OP_POSTINC;
            gen_addr(e->u.un.e);
            sp_push_rax();
            emit("\tfldt\t(%%rax)");           // %st(0) = old
            if (postfix) emit("\tfld\t%%st(0)"); // 旧値をもう 1 個残す
            emit("\tfld1");                    // %st(0) = 1
            if (!increment) emit("\tfchs");    // %st(0) = -1
            emit("\tfaddp\t%%st, %%st(1)");    // %st(0) = old ± 1
            sp_pop_reg("rax");
            if (postfix) {
                emit("\tfstpt\t(%%rax)");      // 新値を格納し、旧値が %st(0) に残る
            } else {
                emit("\tfld\t%%st(0)");
                emit("\tfstpt\t(%%rax)");      // 新値を格納し、値も残す
            }
            return;
        }
        if (op == OP_NEG) { gen_expr_ld(e->u.un.e); emit("\tfchs"); return; }
        if (op == OP_POS) { gen_expr_ld(e->u.un.e); return; }
        if (op == OP_DEREF) { gen_addr(e); emit("\tfldt\t(%%rax)"); return; }
        gen_expr_flt(e);
        ld_from_xmm_double();
        return;
    }
    case NK_TERNARY: {
        int l_true = new_label(), l_end = new_label();
        gen_truth(e->u.ternary.cond);
        emit("\ttestq\t%%rax, %%rax");
        emit("\tje\t.L%d", l_true);
        gen_expr_ld(e->u.ternary.then_);
        emit("\tjmp\t.L%d", l_end);
        emit(".L%d:", l_true);
        gen_expr_ld(e->u.ternary.else_);
        emit(".L%d:", l_end);
        return;
    }
    case NK_IDENT:
    case NK_INDEX:
    case NK_FIELD:
        gen_addr(e);
        emit("\tfldt\t(%%rax)");
        return;
    case NK_COMPOUND: {
        VarInfo* v = e->var_slot > 0 ? sema_var_at(e->var_slot - 1) : NULL;
        if (!v) { emit("\tfldz"); return; }
        gen_zero_slot(v->offset, v->size);
        gen_local_init(e->cast_ty, v->offset, e->u.compound.init);
        emit("\tfldt\t%d(%%rbp)", v->offset);
        return;
    }
    case NK_BIN: {
        Op op = e->u.bin.op;
        if (op == OP_COMMA) { gen_expr(e->u.bin.l); gen_expr_ld(e->u.bin.r); return; }
        if (op == OP_ASSIGN) {
            gen_addr(e->u.bin.l);
            sp_push_rax();
            gen_expr_ld(e->u.bin.r);           // %st(0) = value
            sp_pop_reg("rax");
            emit("\tfld\t%%st(0)");
            emit("\tfstpt\t(%%rax)");          // 複製を格納し、元の値を残す
            return;
        }
        if (op >= OP_ADD_ASSIGN && op <= OP_XOR_ASSIGN) {
            Op plain = compound_base_op(op);
            gen_addr(e->u.bin.l);
            sp_push_rax();
            gen_expr_ld(e->u.bin.r);           // %st(0) = rhs
            sp_pop_reg("rax");
            emit("\tfldt\t(%%rax)");           // %st(0) = lhs, %st(1) = rhs
            emit("\tfxch\t%%st(1)");           // %st(0) = rhs, %st(1) = lhs
            switch (plain) {
            case OP_ADD: emit("\tfaddp\t%%st, %%st(1)"); break;
            case OP_SUB: emit("\tfsubrp\t%%st, %%st(1)"); break;
            case OP_MUL: emit("\tfmulp\t%%st, %%st(1)"); break;
            case OP_DIV: emit("\tfdivrp\t%%st, %%st(1)"); break;
            default: break;
            }
            emit("\tfld\t%%st(0)");
            emit("\tfstpt\t(%%rax)");
            return;
        }
        // 左辺は右辺を評価する間スタックに保持する。
        gen_expr_ld(e->u.bin.l);
        emit("\tsubq\t$16, %%rsp"); g_sp_depth += 16;
        emit("\tfstpt\t(%%rsp)");
        gen_expr_ld(e->u.bin.r);
        emit("\tfldt\t(%%rsp)");               // %st(0) = lhs, %st(1) = rhs
        emit("\taddq\t$16, %%rsp"); g_sp_depth -= 16;
        emit("\tfxch\t%%st(1)");               // %st(0) = rhs, %st(1) = lhs
        switch (op) {
        case OP_ADD: emit("\tfaddp\t%%st, %%st(1)"); break;
        case OP_SUB: emit("\tfsubrp\t%%st, %%st(1)"); break;
        case OP_MUL: emit("\tfmulp\t%%st, %%st(1)"); break;
        case OP_DIV: emit("\tfdivrp\t%%st, %%st(1)"); break;
        default: break;
        }
        return;
    }
    default:
        gen_expr_flt(e);
        ld_from_xmm_double();
        return;
    }
}


// long double _Complex (%rax が 32 バイト一時領域を指す)

void cld_copy(const char* dst, int doff, const char* src, int soff) {
    for (int k = 0; k < 32; k += 8) {
        emit("\tmovq\t%d(%%%s), %%r10", soff + k, src);
        emit("\tmovq\t%%r10, %d(%%%s)", doff + k, dst);
    }
}

// a = a op b (a, b は 32 バイト複素数のアドレスを持つレジスタ名)
static void cld_binop(Op op, const char* areg, const char* breg) {
    if (op == OP_ADD || op == OP_SUB) {
        for (int off = 0; off < 32; off += 16) {
            emit("\tfldt\t%d(%%%s)", off, areg);
            emit("\tfldt\t%d(%%%s)", off, breg);
            emit(op == OP_ADD ? "\tfaddp\t%%st, %%st(1)" : "\tfsubrp\t%%st, %%st(1)");
            emit("\tfstpt\t%d(%%%s)", off, areg);
        }
        return;
    }
    if (op == OP_MUL) {
        // ar を上書きする前に im = ar*bi + ai*br を求める。
        emit("\tfldt\t(%%%s)", areg);
        emit("\tfldt\t16(%%%s)", breg);
        emit("\tfmulp\t%%st, %%st(1)");
        emit("\tfldt\t16(%%%s)", areg);
        emit("\tfldt\t(%%%s)", breg);
        emit("\tfmulp\t%%st, %%st(1)");
        emit("\tfaddp\t%%st, %%st(1)");
        emit("\tfstpt\t-16(%%rsp)");
        // re = ar*br - ai*bi
        emit("\tfldt\t(%%%s)", areg);
        emit("\tfldt\t(%%%s)", breg);
        emit("\tfmulp\t%%st, %%st(1)");
        emit("\tfldt\t16(%%%s)", areg);
        emit("\tfldt\t16(%%%s)", breg);
        emit("\tfmulp\t%%st, %%st(1)");
        emit("\tfsubrp\t%%st, %%st(1)");
        emit("\tfstpt\t(%%%s)", areg);
        emit("\tfldt\t-16(%%rsp)");
        emit("\tfstpt\t16(%%%s)", areg);
        return;
    }
    if (op == OP_DIV) {
        // スクラッチは %rsp-16 に den、%rsp-32 に im。
        emit("\tfldt\t(%%%s)", breg);
        emit("\tfldt\t(%%%s)", breg);
        emit("\tfmulp\t%%st, %%st(1)");
        emit("\tfldt\t16(%%%s)", breg);
        emit("\tfldt\t16(%%%s)", breg);
        emit("\tfmulp\t%%st, %%st(1)");
        emit("\tfaddp\t%%st, %%st(1)");
        emit("\tfstpt\t-16(%%rsp)");
        // im = (ai*br - ar*bi)/den
        emit("\tfldt\t16(%%%s)", areg);
        emit("\tfldt\t(%%%s)", breg);
        emit("\tfmulp\t%%st, %%st(1)");
        emit("\tfldt\t(%%%s)", areg);
        emit("\tfldt\t16(%%%s)", breg);
        emit("\tfmulp\t%%st, %%st(1)");
        emit("\tfsubrp\t%%st, %%st(1)");
        emit("\tfldt\t-16(%%rsp)");
        emit("\tfdivrp\t%%st, %%st(1)");
        emit("\tfstpt\t-32(%%rsp)");
        // re = (ar*br + ai*bi)/den
        emit("\tfldt\t(%%%s)", areg);
        emit("\tfldt\t(%%%s)", breg);
        emit("\tfmulp\t%%st, %%st(1)");
        emit("\tfldt\t16(%%%s)", areg);
        emit("\tfldt\t16(%%%s)", breg);
        emit("\tfmulp\t%%st, %%st(1)");
        emit("\tfaddp\t%%st, %%st(1)");
        emit("\tfldt\t-16(%%rsp)");
        emit("\tfdivrp\t%%st, %%st(1)");
        emit("\tfstpt\t(%%%s)", areg);
        emit("\tfldt\t-32(%%rsp)");
        emit("\tfstpt\t16(%%%s)", areg);
        return;
    }
}

// 任意の式を long double 複素数の一時領域へ (アドレスを %rax で返す)
static void eval_to_cld(Expr* x) {
    if (x && x->ty && cplx_ld_elem(x->ty)) { gen_expr_cld(x); return; }
    emit("\tsubq\t$32, %%rsp");
    g_sp_depth += 32;
    if (x && x->ty && is_cplx_ty(x->ty)) {
        gen_expr_cplx(x);   // 内部表現 double のペア
        emit("\tmovsd\t%%xmm0, (%%rsp)");
        emit("\tfldl\t(%%rsp)");
        emit("\tfstpt\t(%%rsp)");
        emit("\tmovsd\t%%xmm1, 16(%%rsp)");
        emit("\tfldl\t16(%%rsp)");
        emit("\tfstpt\t16(%%rsp)");
    } else {
        gen_expr_ld(x);
        emit("\tfstpt\t(%%rsp)");
        emit("\tfldz");
        emit("\tfstpt\t16(%%rsp)");
    }
    emit("\tmovq\t%%rsp, %%rax");
}

void gen_cld_eq(Expr* e) {
    eval_to_cld(e->u.bin.l);
    emit("\tpushq\t%%rax");
    g_sp_depth += 8;
    eval_to_cld(e->u.bin.r);
    emit("\tmovq\t32(%%rsp), %%rcx");   // 左辺テンポラリ (右辺 32B の上)
    emit("\tmovq\t%%rax, %%r8");        // 右辺テンポラリ
    emit("\tfldt\t(%%rcx)");
    emit("\tfldt\t(%%r8)");
    emit("\tfucomip\t%%st(1), %%st");
    emit("\tfstp\t%%st(0)");
    emit("\tsete\t%%al");
    emit("\tsetnp\t%%dl");
    emit("\tandb\t%%dl, %%al");
    emit("\tfldt\t16(%%rcx)");
    emit("\tfldt\t16(%%r8)");
    emit("\tfucomip\t%%st(1), %%st");
    emit("\tfstp\t%%st(0)");
    emit("\tsete\t%%r9b");
    emit("\tsetnp\t%%dl");
    emit("\tandb\t%%dl, %%r9b");
    emit("\tandb\t%%r9b, %%al");
    if (e->u.bin.op == OP_NE) emit("\txorb\t$1, %%al");
    emit("\tmovzbq\t%%al, %%rax");
    emit("\taddq\t$72, %%rsp");   // 右辺 32 + 退避 8 + 左辺 32
    g_sp_depth -= 72;
}

void gen_expr_cld(Expr* e) {
    if (!e) {
        emit("\tsubq\t$32, %%rsp"); g_sp_depth += 32;
        emit("\tfldz"); emit("\tfstpt\t(%%rsp)");
        emit("\tfldz"); emit("\tfstpt\t16(%%rsp)");
        emit("\tmovq\t%%rsp, %%rax");
        return;
    }
    if (!(e->ty && cplx_ld_elem(e->ty))) { eval_to_cld(e); return; }
    switch (e->kind) {
    case NK_CPLX:
        emit("\tsubq\t$32, %%rsp"); g_sp_depth += 32;
        emit_ld_constant((long double)e->u.cplx.re);
        emit("\tfstpt\t(%%rsp)");
        emit_ld_constant((long double)e->u.cplx.im);
        emit("\tfstpt\t16(%%rsp)");
        emit("\tmovq\t%%rsp, %%rax");
        return;
    case NK_IDENT:
    case NK_INDEX:
    case NK_FIELD:
        gen_addr(e);
        emit("\tsubq\t$32, %%rsp"); g_sp_depth += 32;
        cld_copy("rsp", 0, "rax", 0);
        emit("\tmovq\t%%rsp, %%rax");
        return;
    case NK_COMPOUND: {
        VarInfo* v = e->var_slot > 0 ? sema_var_at(e->var_slot - 1) : NULL;
        if (!v) {
            emit("\tsubq\t$32, %%rsp"); g_sp_depth += 32;
            emit("\tfldz"); emit("\tfstpt\t(%%rsp)");
            emit("\tfldz"); emit("\tfstpt\t16(%%rsp)");
            emit("\tmovq\t%%rsp, %%rax");
            return;
        }
        gen_zero_slot(v->offset, v->size);
        gen_local_init(e->cast_ty, v->offset, e->u.compound.init);
        emit("\tleaq\t%d(%%rbp), %%rax", v->offset);
        emit("\tsubq\t$32, %%rsp"); g_sp_depth += 32;
        cld_copy("rsp", 0, "rax", 0);
        emit("\tmovq\t%%rsp, %%rax");
        return;
    }
    case NK_CALL:
        gen_call(e);            // %rax = sret バッファ (32B, 解放済み領域)
        emit("\tsubq\t$32, %%rsp"); g_sp_depth += 32;
        cld_copy("rsp", 0, "rax", 0);
        emit("\tmovq\t%%rsp, %%rax");
        return;
    case NK_VA_ARG: {
        gen_expr_int(e->u.va.ap);
        emit("\tmovq\t8(%%rax), %%rdx");
        emit("\taddq\t$15, %%rdx");
        emit("\tandq\t$-16, %%rdx");
        emit("\tleaq\t32(%%rdx), %%rcx");
        emit("\tmovq\t%%rcx, 8(%%rax)");
        emit("\tsubq\t$32, %%rsp"); g_sp_depth += 32;
        cld_copy("rsp", 0, "rdx", 0);
        emit("\tmovq\t%%rsp, %%rax");
        return;
    }
    case NK_CAST:
        eval_to_cld(e->u.sizeof_e.e);
        return;
    case NK_UNARY: {
        Op op = e->u.un.op;
        if (op == OP_INC || op == OP_DEC || op == OP_POSTINC || op == OP_POSTDEC) {
            bool postfix = op == OP_POSTINC || op == OP_POSTDEC;
            bool increment = op == OP_INC || op == OP_POSTINC;
            gen_addr(e->u.un.e);
            sp_push_rax();
            sp_pop_reg("rdx");                 // アドレス (以降の呼び出しなし)
            emit("\tsubq\t$32, %%rsp"); g_sp_depth += 32;
            cld_copy("rsp", 0, "rdx", 0);      // 旧値
            emit("\tfldt\t(%%rdx)");
            emit("\tfld1");
            if (!increment) emit("\tfchs");
            emit("\tfaddp\t%%st, %%st(1)");
            emit("\tfstpt\t(%%rdx)");
            if (!postfix) cld_copy("rsp", 0, "rdx", 0);   // 前置は新値
            emit("\tmovq\t%%rsp, %%rax");
            return;
        }
        if (op == OP_NEG) {
            eval_to_cld(e->u.un.e);
            emit("\tfldt\t(%%rax)"); emit("\tfchs"); emit("\tfstpt\t(%%rax)");
            emit("\tfldt\t16(%%rax)"); emit("\tfchs"); emit("\tfstpt\t16(%%rax)");
            return;
        }
        if (op == OP_DEREF) {
            gen_addr(e);
            emit("\tsubq\t$32, %%rsp"); g_sp_depth += 32;
            cld_copy("rsp", 0, "rax", 0);
            emit("\tmovq\t%%rsp, %%rax");
            return;
        }
        eval_to_cld(e->u.un.e);
        return;
    }
    case NK_TERNARY: {
        int l_else = new_label(), l_end = new_label();
        gen_truth(e->u.ternary.cond);
        emit("\ttestq\t%%rax, %%rax");
        emit("\tje\t.L%d", l_else);
        eval_to_cld(e->u.ternary.then_);
        emit("\tjmp\t.L%d", l_end);
        emit(".L%d:", l_else);
        eval_to_cld(e->u.ternary.else_);
        emit(".L%d:", l_end);
        return;
    }
    case NK_BIN: {
        Op op = e->u.bin.op;
        if (op == OP_COMMA) { gen_expr(e->u.bin.l); eval_to_cld(e->u.bin.r); return; }
        if (op == OP_ASSIGN) {
            gen_addr(e->u.bin.l);
            sp_push_rax();                     // X-8 に左辺アドレス
            eval_to_cld(e->u.bin.r);           // X-40 に値 (32B)
            emit("\tmovq\t32(%%rsp), %%rdx");  // 左辺アドレス
            cld_copy("rdx", 0, "rsp", 0);
            // 値を 8 バイト上へ移してアドレス退避分を回収
            for (int k = 24; k >= 0; k -= 8) {
                emit("\tmovq\t%d(%%rsp), %%r10", k);
                emit("\tmovq\t%%r10, %d(%%rsp)", k + 8);
            }
            emit("\taddq\t$8, %%rsp");
            g_sp_depth -= 8;
            emit("\tmovq\t%%rsp, %%rax");
            return;   // 一時領域を値として残す
        }
        if (op >= OP_ADD_ASSIGN && op <= OP_XOR_ASSIGN) {
            Op plain = compound_base_op(op);
            gen_addr(e->u.bin.l);
            sp_push_rax();                     // 左辺アドレス
            eval_to_cld(e->u.bin.l);           // T
            eval_to_cld(e->u.bin.r);           // R (T の下)
            emit("\tleaq\t32(%%rsp), %%rcx");  // T
            cld_binop(plain, "rcx", "rsp");
            emit("\taddq\t$32, %%rsp"); g_sp_depth -= 32;   // R を解放
            emit("\tmovq\t32(%%rsp), %%rdx");  // 左辺アドレス
            cld_copy("rdx", 0, "rsp", 0);
            // T を 8 バイト上へ移してアドレス退避分を回収
            for (int k = 24; k >= 0; k -= 8) {
                emit("\tmovq\t%d(%%rsp), %%r10", k);
                emit("\tmovq\t%%r10, %d(%%rsp)", k + 8);
            }
            emit("\taddq\t$8, %%rsp");
            g_sp_depth -= 8;
            emit("\tmovq\t%%rsp, %%rax");
            return;
        }
        emit("\tsubq\t$32, %%rsp"); g_sp_depth += 32;   // 結果領域
        eval_to_cld(e->u.bin.l);
        emit("\tleaq\t32(%%rsp), %%rdx");   // 結果領域 (左テンポラリの上)
        cld_copy("rdx", 0, "rax", 0);
        emit("\taddq\t$32, %%rsp"); g_sp_depth -= 32;   // 左テンポラリ解放
        eval_to_cld(e->u.bin.r);
        emit("\tleaq\t32(%%rsp), %%rcx");   // 結果領域 (右テンポラリの上)
        cld_binop(op, "rcx", "rsp");
        emit("\taddq\t$32, %%rsp"); g_sp_depth -= 32;   // 右テンポラリ解放
        emit("\tmovq\t%%rsp, %%rax");
        return;
    }
    default:
        emit("\tsubq\t$32, %%rsp"); g_sp_depth += 32;
        emit("\tfldz"); emit("\tfstpt\t(%%rsp)");
        emit("\tfldz"); emit("\tfstpt\t16(%%rsp)");
        emit("\tmovq\t%%rsp, %%rax");
        return;
    }
}

static int cplx_const_id;
static void emit_cplx_const(double re, double im) {
    int id = new_label();
    uint64_t rb; memcpy(&rb, &re, 8);
    uint64_t ib; memcpy(&ib, &im, 8);
    emit("\t.section .rodata");
    emit(".LZ%d:", id);
    emit("\t.quad\t0x%016llx", (unsigned long long)rb);
    emit("\t.quad\t0x%016llx", (unsigned long long)ib);
    emit("\t.text");
    emit("\tmovsd\t.LZ%d(%%rip), %%xmm0", id);
    emit("\tmovsd\t.LZ%d+8(%%rip), %%xmm1", id);
    (void)cplx_const_id;
}

// 複素数ペアのメモリ入出力。float 要素は 4 バイト、それ以外は 8 バイトで
// 格納する (内部表現は double なので変換する)。
void store_cplx_pair(Type* t, const char* base, int off) {
    if (cplx_float_elem(t)) {
        emit("\tcvtsd2ss\t%%xmm0, %%xmm2");
        emit("\tmovss\t%%xmm2, %d(%%%s)", off, base);
        emit("\tcvtsd2ss\t%%xmm1, %%xmm2");
        emit("\tmovss\t%%xmm2, %d(%%%s)", off + 4, base);
    } else {
        emit("\tmovsd\t%%xmm0, %d(%%%s)", off, base);
        emit("\tmovsd\t%%xmm1, %d(%%%s)", off + 8, base);
    }
}
void load_cplx_pair(Type* t, const char* base, int off) {
    if (cplx_float_elem(t)) {
        emit("\tcvtss2sd\t%d(%%%s), %%xmm0", off, base);
        emit("\tcvtss2sd\t%d(%%%s), %%xmm1", off + 4, base);
    } else {
        emit("\tmovsd\t%d(%%%s), %%xmm0", off, base);
        emit("\tmovsd\t%d(%%%s), %%xmm1", off + 8, base);
    }
}

// 複素数評価: 実部 → %xmm0, 虚部 → %xmm1
void gen_expr_cplx(Expr* e) {
    if (!e) { emit("\txorps\t%%xmm0, %%xmm0"); emit("\txorps\t%%xmm1, %%xmm1"); return; }
    switch (e->kind) {
    case NK_CPLX:
        emit_cplx_const(e->u.cplx.re, e->u.cplx.im);
        return;
    case NK_IDENT: {
        const char* name = e->u.ident.name;
        VarInfo* v = var_of(name, e->var_slot);
        if (!v) { emit("\txorps\t%%xmm0, %%xmm0"); emit("\txorps\t%%xmm1, %%xmm1"); return; }
        if (!is_cplx_ty(e->ty)) {
            gen_expr_flt(e);
            emit("\txorps\t%%xmm1, %%xmm1");
            return;
        }
        if (v->is_global) emit("\tleaq\t%s(%%rip), %%rax", sym_of(v, name));
        else emit("\tleaq\t%d(%%rbp), %%rax", v->offset);
        load_cplx_pair(e->ty, "rax", 0);
        return;
    }
    case NK_INDEX:
    case NK_FIELD: {
        gen_addr(e);
        Type* ot = e->ty;
        if (e->kind == NK_FIELD && e->u.field.member) {
        }
        load_cplx_pair(ot, "rax", 0);
        return;
    }
    case NK_CREAL:
        // 抽出値は実スカラー: (re, 0) として扱う
        gen_expr_cplx(e->u.cpart.e);
        emit("\txorps\t%%xmm1, %%xmm1");
        return;
    case NK_CIMAG:
        gen_expr_cplx(e->u.cpart.e);
        emit("\tmovsd\t%%xmm1, %%xmm0");
        emit("\txorps\t%%xmm1, %%xmm1");
        return;
    case NK_BIN: {
        Op op = e->u.bin.op;
        // 加減算の一方の値はもう一方を評価する間スタックに保持する。
        if (op == OP_ADD || op == OP_SUB) {
            Expr* first = (op == OP_SUB) ? e->u.bin.r : e->u.bin.l;   // 減算は右を先に退避
            Expr* second = (op == OP_SUB) ? e->u.bin.l : e->u.bin.r;
            gen_expr_cplx(first);
            emit("\tsubq\t$16, %%rsp"); g_sp_depth += 16;
            emit("\tmovsd\t%%xmm0, (%%rsp)");
            emit("\tmovsd\t%%xmm1, 8(%%rsp)");
            gen_expr_cplx(second);   // second の値が xmm0/xmm1
            if (op == OP_ADD) {
                emit("\tmovsd\t(%%rsp), %%xmm2"); emit("\taddsd\t%%xmm2, %%xmm0");
                emit("\tmovsd\t8(%%rsp), %%xmm3"); emit("\taddsd\t%%xmm3, %%xmm1");
            } else {
                // l − r: second(=l) から退避した r を引く
                emit("\tmovsd\t(%%rsp), %%xmm2"); emit("\tsubsd\t%%xmm2, %%xmm0");
                emit("\tmovsd\t8(%%rsp), %%xmm3"); emit("\tsubsd\t%%xmm3, %%xmm1");
            }
            emit("\taddq\t$16, %%rsp"); g_sp_depth -= 16;
            return;
        }
        // 乗算: (a+bi)(c+di) = (ac-bd) + (ad+bc)i
        if (op == OP_MUL) {
            gen_expr_cplx(e->u.bin.l);              // a=xmm0, b=xmm1
            emit("\tsubq\t$16, %%rsp"); g_sp_depth += 16;
            emit("\tmovsd\t%%xmm0, (%%rsp)");      // a 退避
            emit("\tmovsd\t%%xmm1, 8(%%rsp)");     // b 退避
            gen_expr_cplx(e->u.bin.r);              // c=xmm0, d=xmm1
            emit("\tmovsd\t%%xmm0, %%xmm4");      // c
            emit("\tmovsd\t%%xmm1, %%xmm5");      // d
            emit("\tmovsd\t(%%rsp), %%xmm2");     // a
            emit("\tmulsd\t%%xmm4, %%xmm2");      // ac
            emit("\tmovsd\t8(%%rsp), %%xmm3");    // b
            emit("\tmulsd\t%%xmm5, %%xmm3");      // bd
            emit("\tsubsd\t%%xmm3, %%xmm2");      // re = ac-bd
            emit("\tmovsd\t(%%rsp), %%xmm0");     // a
            emit("\tmulsd\t%%xmm5, %%xmm0");      // ad
            emit("\tmovsd\t8(%%rsp), %%xmm1");    // b
            emit("\tmulsd\t%%xmm4, %%xmm1");      // bc
            emit("\taddsd\t%%xmm1, %%xmm0");      // im = ad+bc
            emit("\tmovsd\t%%xmm0, %%xmm3");      // im 待避
            emit("\tmovsd\t%%xmm2, %%xmm0");      // re → xmm0
            emit("\tmovsd\t%%xmm3, %%xmm1");      // im → xmm1
            emit("\taddq\t$16, %%rsp"); g_sp_depth -= 16;
            return;
        }
        // 除算: (a+bi)/(c+di) = ((ac+bd) + (bc-ad)i) / (cc+dd)
        if (op == OP_DIV) {
            gen_expr_cplx(e->u.bin.l);              // a=xmm0, b=xmm1
            emit("\tsubq\t$16, %%rsp"); g_sp_depth += 16;
            emit("\tmovsd\t%%xmm0, (%%rsp)");      // a 退避
            emit("\tmovsd\t%%xmm1, 8(%%rsp)");     // b 退避
            gen_expr_cplx(e->u.bin.r);              // c=xmm0, d=xmm1
            emit("\tmovsd\t%%xmm0, %%xmm4");      // c
            emit("\tmovsd\t%%xmm1, %%xmm5");      // d
            emit("\tmovsd\t%%xmm0, %%xmm6");
            emit("\tmulsd\t%%xmm6, %%xmm6");      // cc
            emit("\tmovsd\t%%xmm1, %%xmm7");
            emit("\tmulsd\t%%xmm7, %%xmm7");      // dd
            emit("\taddsd\t%%xmm7, %%xmm6");      // den = cc+dd
            emit("\tmovsd\t(%%rsp), %%xmm2");     // a
            emit("\tmulsd\t%%xmm4, %%xmm2");      // ac
            emit("\tmovsd\t8(%%rsp), %%xmm3");    // b
            emit("\tmulsd\t%%xmm5, %%xmm3");      // bd
            emit("\taddsd\t%%xmm3, %%xmm2");      // ac+bd
            emit("\tdivsd\t%%xmm6, %%xmm2");      // re
            emit("\tmovsd\t8(%%rsp), %%xmm0");    // b
            emit("\tmulsd\t%%xmm4, %%xmm0");      // bc
            emit("\tmovsd\t(%%rsp), %%xmm1");     // a
            emit("\tmulsd\t%%xmm5, %%xmm1");      // ad
            emit("\tsubsd\t%%xmm1, %%xmm0");      // bc-ad
            emit("\tdivsd\t%%xmm6, %%xmm0");      // im
            emit("\tmovsd\t%%xmm0, %%xmm3");      // im 待避
            emit("\tmovsd\t%%xmm2, %%xmm0");      // re → xmm0
            emit("\tmovsd\t%%xmm3, %%xmm1");      // im → xmm1
            emit("\taddq\t$16, %%rsp"); g_sp_depth -= 16;
            return;
        }
        // 比較(==/!=): 両成分一致(左辺はスタックへ退避)
        if (op == OP_EQ || op == OP_NE) {
            gen_expr_cplx(e->u.bin.l);
            emit("\tsubq\t$16, %%rsp"); g_sp_depth += 16;
            emit("\tmovsd\t%%xmm0, (%%rsp)");
            emit("\tmovsd\t%%xmm1, 8(%%rsp)");
            gen_expr_cplx(e->u.bin.r);
            emit("\tmovsd\t(%%rsp), %%xmm2");
            emit("\tmovsd\t8(%%rsp), %%xmm3");
            emit("\taddq\t$16, %%rsp"); g_sp_depth -= 16;
            emit("\tcomisd\t%%xmm0, %%xmm2");
            emit("\tsete\t%%al");
            emit("\tmovzbq\t%%al, %%rax");
            emit("\tcomisd\t%%xmm1, %%xmm3");
            emit("\tsete\t%%cl");
            emit("\tandb\t%%cl, %%al");
            if (op == OP_NE) emit("\txorb\t$1, %%al");
            emit("\tmovzbq\t%%al, %%rax");
            return;
        }
        if (op == OP_ASSIGN) {
            gen_addr(e->u.bin.l);
            sp_push_rax();
            gen_expr_cplx(e->u.bin.r);
            sp_pop_reg("rax");
            store_cplx_pair(e->u.bin.l->ty, "rax", 0);
            return;
        }
        gen_expr_cplx(e->u.bin.l);
        return;
    }
    case NK_CALL:
        gen_call(e);   // 複素数戻り値は %xmm0/%%xmm1 に読み込み済み
        return;
    case NK_UNARY:
        if (e->u.un.op == OP_NEG) {
            gen_expr_cplx(e->u.un.e);
            emit("\tmovsd\t.LCneg(%%rip), %%xmm2");
            emit("\txorpd\t%%xmm2, %%xmm0");
            emit("\txorpd\t%%xmm2, %%xmm1");
            return;
        }
        gen_expr_cplx(e->u.un.e);
        return;
    default:
        // 実数式を複素数文脈へ: 実部のみ
        gen_expr_flt(e);
        emit("\txorps\t%%xmm1, %%xmm1");
        return;
    }
}


// 128bit 整数 (__int128 / _BitInt(65..128))
// 値は %rax = 下位 64bit, %rdx = 上位 64bit。メモリ上は 16 バイト (lo, hi)。
bool is_i128_ty(Type* t) { return t && t->kind == T_BITINT && ty_size(t) > 8; }

void i128_norm(Type* t) {
    if (!t || t->kind != T_BITINT || t->bit_width >= 128) return;
    int n = t->bit_width;
    if (n <= 64) {
        if (n < 64) {
            int sh = 64 - n;
            emit("\tshlq\t$%d, %%rax", sh);
            emit(t->is_signed ? "\tsarq\t$%d, %%rax" : "\tshrq\t$%d, %%rax", sh);
        }
        if (t->is_signed) { emit("\tmovq\t%%rax, %%rdx"); emit("\tsarq\t$63, %%rdx"); }
        else emit("\txorl\t%%edx, %%edx");
        return;
    }
    int k = 128 - n;   // 1..63
    if (!t->is_signed) {
        unsigned long long mask = (1ULL << (n - 64)) - 1;
        emit("\tmovabsq\t$%llu, %%rcx", mask);
        emit("\tandq\t%%rcx, %%rdx");
        return;
    }
    emit("\tshldq\t$%d, %%rax, %%rdx", k);
    emit("\tshlq\t$%d, %%rax", k);
    emit("\tshrdq\t$%d, %%rdx, %%rax", k);
    emit("\tsarq\t$%d, %%rdx", k);
}

// アドレス用レジスタが rax/rdx と衝突する場合は %r10 経由にする
static const char* i128_addr_reg(const char* reg) {
    if (strcmp(reg, "rax") == 0 || strcmp(reg, "rdx") == 0) {
        emit("\tmovq\t%%%s, %%r10", reg);
        return "r10";
    }
    return reg;
}
static void i128_load_mem(const char* reg) {   // %reg が指す 16B → rax:rdx
    reg = i128_addr_reg(reg);
    emit("\tmovq\t8(%%%s), %%rdx", reg);
    emit("\tmovq\t(%%%s), %%rax", reg);
}
static void i128_store_mem(const char* reg) {  // rax:rdx → %reg が指す 16B
    reg = i128_addr_reg(reg);
    emit("\tmovq\t%%rax, (%%%s)", reg);
    emit("\tmovq\t%%rdx, 8(%%%s)", reg);
}
static void i128_push(void) {
    emit("\tpushq\t%%rdx");
    emit("\tpushq\t%%rax");
    g_sp_depth += 16;
}
static void i128_pop(const char* lo, const char* hi) {
    emit("\tpopq\t%%%s", lo);
    emit("\tpopq\t%%%s", hi);
    g_sp_depth -= 16;
}
// rax の整数値を 128bit へ (src の符号で拡張)
static void i128_extend_from(Type* src) {
    if (src && ty_is_signed(src)) emit("\tcqto");
    else emit("\txorl\t%%edx, %%edx");
}
// 比較: left(rax:rdx) と right(r11:rcx) を比べ、結果を %rax の 0/1 で返す
static void i128_compare(Op op, bool is_signed) {
    int l_true = new_label(), l_false = new_label(), l_end = new_label();
    if (op == OP_EQ || op == OP_NE) {
        emit("\tcmpq\t%%rcx, %%rdx");
        emit("\tjne\t.L%d", l_false);
        emit("\tcmpq\t%%r11, %%rax");
        emit("\tjne\t.L%d", l_false);
        if (op == OP_EQ) { emit("\tmovl\t$1, %%eax"); emit("\tjmp\t.L%d", l_end); }
        else { emit("\tmovl\t$1, %%eax"); emit("\tjmp\t.L%d", l_end); }
        emit(".L%d:", l_false);
        emit("\txorl\t%%eax, %%eax");
        emit(".L%d:", l_end);
        if (op == OP_NE) emit("\txorl\t$1, %%eax");
        return;
    }
    const char* hi_true = is_signed ? "jl" : "jb";
    const char* hi_false = is_signed ? "jg" : "ja";
    const char* lo_true = "jb";
    switch (op) {
    case OP_LT: hi_true = is_signed ? "jl" : "jb"; hi_false = is_signed ? "jg" : "ja"; lo_true = "jb"; break;
    case OP_LE: hi_true = is_signed ? "jl" : "jb"; hi_false = is_signed ? "jg" : "ja"; lo_true = "jbe"; break;
    case OP_GT: hi_true = is_signed ? "jg" : "ja"; hi_false = is_signed ? "jl" : "jb"; lo_true = "ja"; break;
    case OP_GE: hi_true = is_signed ? "jg" : "ja"; hi_false = is_signed ? "jl" : "jb"; lo_true = "jae"; break;
    default: break;
    }
    emit("\tcmpq\t%%rcx, %%rdx");        // 上位ワード
    emit("\t%s\t.L%d", hi_true, l_true);
    emit("\t%s\t.L%d", hi_false, l_false);
    emit("\tcmpq\t%%r11, %%rax");        // 上位が等しい → 下位(符号なし)
    emit("\t%s\t.L%d", lo_true, l_true);
    emit("\tjmp\t.L%d", l_false);
    emit(".L%d:", l_true);
    emit("\tmovl\t$1, %%eax");
    emit("\tjmp\t.L%d", l_end);
    emit(".L%d:", l_false);
    emit("\txorl\t%%eax, %%eax");
    emit(".L%d:", l_end);
}

// 128bit 式を評価して %rax(lo) / %rdx(hi) に置く
void gen_expr_i128(Expr* e) {
    if (!e) { emit("\txorl\t%%eax, %%eax"); emit("\txorl\t%%edx, %%edx"); return; }
    switch (e->kind) {
    case NK_INT: case NK_CHAR: case NK_BOOL: case NK_NULL: {
        long long v = e->kind == NK_CHAR ? e->u.char_v : (e->kind == NK_INT ? e->u.int_v : (e->kind == NK_BOOL ? 1 : 0));
        emit("\tmovq\t$%lld, %%rax", v);
        i128_extend_from(e->kind == NK_CHAR ? e->ty : e->ty);
        i128_norm(e->ty);
        return;
    }
    case NK_FLOAT:   // 128bit 文脈の浮動小数リテラルは整数へ切り捨て
        gen_expr_int(e);
        i128_extend_from(e->ty);
        return;
    case NK_IDENT: case NK_FIELD: case NK_INDEX: case NK_COMPOUND: case NK_STR: case NK_WSTR: {
        if (!is_i128_ty(e->ty)) {   // 64bit 以下の型: 値を読んで 128bit へ拡張
            gen_expr_int(e);
            i128_extend_from(e->ty);
            return;
        }
        gen_addr(e);
        i128_load_mem("rax");
        return;
    }
    case NK_UNARY: {
        Op op = e->u.un.op;
        if (op == OP_DEREF) {
            gen_expr_int(e->u.un.e);          // rax = ポインタ
            if (!is_i128_ty(e->ty)) {         // 64bit 以下の pointee
                load_val_from_rax(e->ty);     // 値を %rdx へ (符号/ゼロ拡張済み)
                emit("\tmovq\t%%rdx, %%rax");
                i128_extend_from(e->ty);
                return;
            }
            i128_load_mem("rax");
            return;
        }
        if (op == OP_INC || op == OP_DEC || op == OP_POSTINC || op == OP_POSTDEC) {
            gen_expr_i128(e->u.un.e);          // 旧値
            i128_push();
            gen_addr(e->u.un.e);
            emit("\tmovq\t%%rax, %%r9");
            i128_pop("rax", "rdx");
            i128_push();
            if (op == OP_INC || op == OP_POSTINC) { emit("\taddq\t$1, %%rax"); emit("\tadcq\t$0, %%rdx"); }
            else { emit("\tsubq\t$1, %%rax"); emit("\tsbbq\t$0, %%rdx"); }
            i128_norm(e->u.un.e->ty);
            i128_store_mem("r9");
            i128_pop("rax", "rdx");
            if (op == OP_POSTINC || op == OP_POSTDEC) { }
            return;
        }
        if (op == OP_NEG) {
            gen_expr_i128(e->u.un.e);
            emit("\tnotq\t%%rax");
            emit("\tnotq\t%%rdx");
            emit("\taddq\t$1, %%rax");
            emit("\tadcq\t$0, %%rdx");
            i128_norm(e->ty);
            return;
        }
        if (op == OP_BIT_NOT) {
            gen_expr_i128(e->u.un.e);
            emit("\tnotq\t%%rax");
            emit("\tnotq\t%%rdx");
            i128_norm(e->ty);
            return;
        }
        if (op == OP_NOT) {
            gen_expr_i128(e->u.un.e);
            emit("\torq\t%%rdx, %%rax");
            emit("\ttestq\t%%rax, %%rax");
            emit("\tsete\t%%al");
            emit("\tmovzbq\t%%al, %%rax");
            emit("\txorl\t%%edx, %%edx");
            return;
        }
        gen_expr_i128(e->u.un.e);
        return;
    }
    case NK_BIN: {
        Op op = e->u.bin.op;
        Expr* l = e->u.bin.l;
        Expr* r = e->u.bin.r;
        if (op == OP_COMMA) { gen_expr(l); gen_expr_i128(r); return; }
        if (op == OP_ASSIGN) {
            gen_addr(l);
            sp_push_rax();
            gen_expr_i128(r);
            i128_norm(l->ty);
            sp_pop_reg("rcx");
            i128_store_mem("rcx");
            return;
        }
        if (op >= OP_ADD_ASSIGN && op <= OP_OR_ASSIGN) {
            Op plain = op - OP_ADD_ASSIGN + OP_ADD;
            gen_addr(l);
            sp_push_rax();
            gen_expr_i128(r);
            emit("\tmovq\t%%rax, %%r11");
            emit("\tmovq\t%%rdx, %%rcx");
            sp_pop_reg("r9");
            i128_load_mem("r9");
            // rax:rdx = メモリ値, r11:rcx = 右辺
            switch (plain) {
            case OP_ADD: emit("\taddq\t%%r11, %%rax"); emit("\tadcq\t%%rcx, %%rdx"); break;
            case OP_SUB: emit("\tsubq\t%%r11, %%rax"); emit("\tsbbq\t%%rcx, %%rdx"); break;
            case OP_BIT_AND: emit("\tandq\t%%r11, %%rax"); emit("\tandq\t%%rcx, %%rdx"); break;
            case OP_BIT_OR: emit("\torq\t%%r11, %%rax"); emit("\torq\t%%rcx, %%rdx"); break;
            case OP_BIT_XOR: emit("\txorq\t%%r11, %%rax"); emit("\txorq\t%%rcx, %%rdx"); break;
            case OP_MUL: case OP_DIV: case OP_MOD:
                emit("\tmovq\t%%rax, %%rdi"); emit("\tmovq\t%%rdx, %%rsi");
                emit("\tmovq\t%%r11, %%rdx"); emit("\tmovq\t%%rcx, %%rcx");
                emit("\tmovq\t%%r9, %%rax");
                sp_push_rax();                       // 呼び出しで r9 が壊れるため退避
                if (plain == OP_MUL) emit("\tcall\t__multi3");
                else if (plain == OP_DIV)
                    emit((l->ty && ty_is_signed(l->ty)) ? "\tcall\t__divti3" : "\tcall\t__udivti3");
                else
                    emit((l->ty && ty_is_signed(l->ty)) ? "\tcall\t__modti3" : "\tcall\t__umodti3");
                sp_pop_reg("r9");
                break;
            case OP_SHL: case OP_SHR:
                // シフト用のランタイム呼び出しをまたいでアドレスを保持する。
                emit("\tmovq\t%%rax, %%rdi");
                emit("\tmovq\t%%rdx, %%rsi");
                emit("\tmovq\t%%r9, %%rax");
                sp_push_rax();
                emit("\tmovq\t%%r11, %%rdx");
                if (plain == OP_SHL) emit("\tcall\t__ashlti3");
                else emit((ty_is_signed(l->ty) ? "\tcall\t__ashrti3" : "\tcall\t__lshrti3"));
                sp_pop_reg("r9");
                break;
            default:
                break;
            }
            i128_norm(l->ty);
            i128_store_mem("r9");
            return;
        }
        if (op == OP_LOG_AND || op == OP_LOG_OR) {
            int l_false = new_label(), l_end = new_label();
            gen_truth(l);
            emit("\ttestq\t%%rax, %%rax");
            if (op == OP_LOG_AND) emit("\tje\t.L%d", l_false); else emit("\tjne\t.L%d", l_end);
            gen_truth(r);
            emit("\ttestq\t%%rax, %%rax");
            emit(op == OP_LOG_AND ? "\tje\t.L%d" : "\tjne\t.L%d", l_false);
            if (op == OP_LOG_AND) { emit("\tmovl\t$1, %%eax"); emit("\tjmp\t.L%d", l_end); }
            emit(".L%d:", l_false);
            emit("\txorl\t%%eax, %%eax");
            emit(".L%d:", l_end);
            emit("\txorl\t%%edx, %%edx");
            return;
        }
        if (op == OP_EQ || op == OP_NE || op == OP_LT || op == OP_LE || op == OP_GT || op == OP_GE) {
            bool sgn = (e->u.bin.arithmetic_ty ? ty_is_signed(e->u.bin.arithmetic_ty) : ty_is_signed(l->ty));
            if (is_flt_ty(l->ty) || is_flt_ty(r->ty) || is_cplx_ty(l->ty) || is_cplx_ty(r->ty)) {
                gen_expr_flt(e);   // 浮動小数比較は既存経路へ
                return;
            }
            gen_expr_i128(l);
            i128_push();
            gen_expr_i128(r);
            emit("\tmovq\t%%rax, %%r11");
            emit("\tmovq\t%%rdx, %%rcx");
            i128_pop("rax", "rdx");
            i128_compare(op, sgn);
            emit("\txorl\t%%edx, %%edx");
            return;
        }
        if (op == OP_SHL || op == OP_SHR) {
            gen_expr_i128(l);
            i128_push();
            gen_expr_int(r);
            emit("\tmovq\t%%rax, %%r11");
            i128_pop("rax", "rdx");
            emit("\tmovq\t%%rax, %%rdi");
            emit("\tmovq\t%%rdx, %%rsi");
            emit("\tmovq\t%%r11, %%rdx");
            if (op == OP_SHL) emit("\tcall\t__ashlti3");
            else if (e->u.bin.arithmetic_ty && ty_is_signed(e->u.bin.arithmetic_ty)) emit("\tcall\t__ashrti3");
            else if (ty_is_signed(l->ty)) emit("\tcall\t__ashrti3");
            else emit("\tcall\t__lshrti3");
            i128_norm(e->ty);
            return;
        }
        gen_expr_i128(l);
        i128_push();
        gen_expr_i128(r);
        emit("\tmovq\t%%rax, %%r11");
        emit("\tmovq\t%%rdx, %%rcx");
        i128_pop("rax", "rdx");
        switch (op) {
        case OP_ADD: emit("\taddq\t%%r11, %%rax"); emit("\tadcq\t%%rcx, %%rdx"); break;
        case OP_SUB: emit("\tsubq\t%%r11, %%rax"); emit("\tsbbq\t%%rcx, %%rdx"); break;
        case OP_BIT_AND: emit("\tandq\t%%r11, %%rax"); emit("\tandq\t%%rcx, %%rdx"); break;
        case OP_BIT_OR: emit("\torq\t%%r11, %%rax"); emit("\torq\t%%rcx, %%rdx"); break;
        case OP_BIT_XOR: emit("\txorq\t%%r11, %%rax"); emit("\txorq\t%%rcx, %%rdx"); break;
        case OP_MUL:
            emit("\tmovq\t%%rax, %%rdi"); emit("\tmovq\t%%rdx, %%rsi");
            emit("\tmovq\t%%r11, %%rdx"); emit("\tmovq\t%%rcx, %%rcx");
            emit("\tcall\t__multi3");
            break;
        case OP_DIV:
            emit("\tmovq\t%%rax, %%rdi"); emit("\tmovq\t%%rdx, %%rsi");
            emit("\tmovq\t%%r11, %%rdx"); emit("\tmovq\t%%rcx, %%rcx");
            emit((e->u.bin.arithmetic_ty ? ty_is_signed(e->u.bin.arithmetic_ty) : ty_is_signed(l->ty)) ? "\tcall\t__divti3" : "\tcall\t__udivti3");
            break;
        case OP_MOD:
            emit("\tmovq\t%%rax, %%rdi"); emit("\tmovq\t%%rdx, %%rsi");
            emit("\tmovq\t%%r11, %%rdx"); emit("\tmovq\t%%rcx, %%rcx");
            emit((e->u.bin.arithmetic_ty ? ty_is_signed(e->u.bin.arithmetic_ty) : ty_is_signed(l->ty)) ? "\tcall\t__modti3" : "\tcall\t__umodti3");
            break;
        default:
            break;
        }
        i128_norm(e->ty);
        return;
    }
    case NK_TERNARY: {
        int l_else = new_label(), l_end = new_label();
        gen_truth(e->u.ternary.cond);
        emit("\ttestq\t%%rax, %%rax");
        emit("\tje\t.L%d", l_else);
        gen_expr_i128(e->u.ternary.then_);
        emit("\tjmp\t.L%d", l_end);
        emit(".L%d:", l_else);
        gen_expr_i128(e->u.ternary.else_);
        emit(".L%d:", l_end);
        return;
    }
    case NK_CAST: {
        Expr* op = e->u.sizeof_e.e;
        Type* dst = e->cast_ty ? e->cast_ty : e->ty;
        Type* src = op->ty;
        if (is_i128_ty(src)) {
            if (dst && is_flt_ty(dst)) {
                gen_expr_i128(op);
                emit("\tmovq\t%%rax, %%rdi"); emit("\tmovq\t%%rdx, %%rsi");
                if (dst->kind == T_LONGDOUBLE) emit(ty_is_signed(src) ? "\tcall\t__floattixf" : "\tcall\t__floatuntixf");
                else emit(ty_is_signed(src) ? "\tcall\t__floattidf" : "\tcall\t__floatuntidf");
                if (dst->kind == T_FLOAT) emit("\tcvtsd2ss\t%%xmm0, %%xmm0");
                return;
            }
            gen_expr_i128(op);
            // 128bit 同士のキャストは符号属性の付け替えだけ
            i128_norm(dst);
            return;
        }
        if (src && is_flt_ty(src)) {
            if (src->kind == T_LONGDOUBLE) {
                gen_expr_ld(op);
                emit("\tsubq\t$16, %%rsp");
                emit("\tfstpt\t(%%rsp)");
                emit("\tmovq\t(%%rsp), %%rdi");
                emit("\tmovq\t8(%%rsp), %%rsi");
                emit("\taddq\t$16, %%rsp");
                emit(ty_is_signed(dst) ? "\tcall\t__fixxfti" : "\tcall\t__fixunsxfti");
            } else {
                gen_expr_flt(op);
                if (src->kind == T_FLOAT) emit("\tcvtss2sd\t%%xmm0, %%xmm0");
                emit(ty_is_signed(dst) ? "\tcall\t__fixdfti" : "\tcall\t__fixunsdfti");
            }
            i128_norm(dst);
            return;
        }
        gen_expr_int(op);
        i128_extend_from(src);
        i128_norm(dst);
        return;
    }
    case NK_CALL: {
        gen_call(e);   // 128bit 戻り値は %rax:%rdx のまま返る
        return;
    }
    case NK_VA_ARG: {
        // 128bit の可変引数: GP 2 スロット(または overflow 領域 16B)
        gen_expr_int(e->u.va.ap);   // rax = va_list
        int l_ov = new_label(), l_done = new_label();
        emit("\tmovl\t(%%rax), %%ecx");
        emit("\tcmpl\t$40, %%ecx");        // 48 - 16
        emit("\tjae\t.L%d", l_ov);
        emit("\tmovq\t16(%%rax), %%rdx");   // reg_save_area
        emit("\taddq\t%%rcx, %%rdx");
        emit("\taddl\t$16, (%%rax)");
        emit("\tjmp\t.L%d", l_done);
        emit(".L%d:", l_ov);
        emit("\tmovq\t8(%%rax), %%rdx");     // overflow_arg_area
        emit("\taddq\t$15, %%rdx");
        emit("\tandq\t$-16, %%rdx");
        emit("\tleaq\t16(%%rdx), %%rcx");
        emit("\tmovq\t%%rcx, 8(%%rax)");
        emit(".L%d:", l_done);
        i128_load_mem("rdx");
        return;
    }
    case NK_SIZEOF: case NK_GENERIC:
    default:
        gen_expr_int(e);
        if (!is_i128_ty(e->ty)) i128_extend_from(e->ty);
        return;
    }
}

