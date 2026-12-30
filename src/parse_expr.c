#include "parse_internal.h"


Expr* parse_assignment(void) {
    Expr* left = parse_ternary();
    if (g_cur.kind == TK_PUNCT) {
        const char* s = tok_text(&g_cur);
        int n = tok_len(&g_cur);
        if (n > 0 && n <= 3) {
            char buf[4] = {0};
            memcpy(buf, s, n); buf[n] = '\0';
            if (strcmp(buf, "=") == 0 || strcmp(buf, "+=") == 0 || strcmp(buf, "-=") == 0
                || strcmp(buf, "*=") == 0 || strcmp(buf, "/=") == 0 || strcmp(buf, "%=") == 0
                || strcmp(buf, "<<=") == 0 || strcmp(buf, ">>=") == 0
                || strcmp(buf, "&=") == 0 || strcmp(buf, "^=") == 0 || strcmp(buf, "|=") == 0) {
                Op op;
                if (strcmp(buf, "=") == 0) op = OP_ASSIGN;
                else if (strcmp(buf, "+=") == 0) op = OP_ADD_ASSIGN;
                else if (strcmp(buf, "-=") == 0) op = OP_SUB_ASSIGN;
                else if (strcmp(buf, "*=") == 0) op = OP_MUL_ASSIGN;
                else if (strcmp(buf, "/=") == 0) op = OP_DIV_ASSIGN;
                else if (strcmp(buf, "%=") == 0) op = OP_MOD_ASSIGN;
                else if (strcmp(buf, "<<=") == 0) op = OP_SHL_ASSIGN;
                else if (strcmp(buf, ">>=") == 0) op = OP_SHR_ASSIGN;
                else if (strcmp(buf, "&=") == 0) op = OP_AND_ASSIGN;
                else if (strcmp(buf, "^=") == 0) op = OP_XOR_ASSIGN;
                else op = OP_OR_ASSIGN;
                int line = g_cur.line, col = g_cur.col;
                next_token();
                Expr* right = parse_assignment();
                return mk_bin(op, left, right, line, col);
            }
        }
    }
    return left;
}

Expr* parse_ternary(void) {
    Expr* cond = parse_log_or();
    if (check_punct("?")) {
        int line = g_cur.line, col = g_cur.col;
        next_token();
        Expr* then_ = parse_expr();   // 第2オペランドは expression(カンマ演算子を含む)
        expect_punct(":");
        Expr* else_ = parse_ternary();
        return mk_ternary(cond, then_, else_, line, col);
    }
    return cond;
}

Expr* parse_log_or(void) {
    Expr* left = parse_log_and();
    while (accept_punct("||")) {
        int line = g_cur.line, col = g_cur.col;
        Expr* right = parse_log_and();
        left = mk_bin(OP_LOG_OR, left, right, line, col);
    }
    return left;
}
Expr* parse_log_and(void) {
    Expr* left = parse_bit_or();
    while (accept_punct("&&")) {
        int line = g_cur.line, col = g_cur.col;
        Expr* right = parse_bit_or();
        left = mk_bin(OP_LOG_AND, left, right, line, col);
    }
    return left;
}
Expr* parse_bit_or(void) {
    Expr* left = parse_bit_xor();
    while (accept_punct("|")) {
        int line = g_cur.line, col = g_cur.col;
        Expr* right = parse_bit_xor();
        left = mk_bin(OP_BIT_OR, left, right, line, col);
    }
    return left;
}
Expr* parse_bit_xor(void) {
    Expr* left = parse_bit_and();
    while (accept_punct("^")) {
        int line = g_cur.line, col = g_cur.col;
        Expr* right = parse_bit_and();
        left = mk_bin(OP_BIT_XOR, left, right, line, col);
    }
    return left;
}
Expr* parse_bit_and(void) {
    Expr* left = parse_equality();
    while (accept_punct("&")) {
        int line = g_cur.line, col = g_cur.col;
        Expr* right = parse_equality();
        left = mk_bin(OP_BIT_AND, left, right, line, col);
    }
    return left;
}
Expr* parse_equality(void) {
    Expr* left = parse_relational();
    for (;;) {
        if (check_punct("==") || check_punct("!=")) {
            int line = g_cur.line, col = g_cur.col;
            Op op = check_punct("==") ? OP_EQ : OP_NE;
            next_token();
            Expr* right = parse_relational();
            left = mk_bin(op, left, right, line, col);
        } else break;
    }
    return left;
}
Expr* parse_relational(void) {
    Expr* left = parse_shift();
    for (;;) {
        if (check_punct("<") || check_punct("<=") || check_punct(">") || check_punct(">=")) {
            int line = g_cur.line, col = g_cur.col;
            Op op;
            if (check_punct("<")) op = OP_LT;
            else if (check_punct("<=")) op = OP_LE;
            else if (check_punct(">")) op = OP_GT;
            else op = OP_GE;
            next_token();
            Expr* right = parse_shift();
            left = mk_bin(op, left, right, line, col);
        } else break;
    }
    return left;
}
Expr* parse_shift(void) {
    Expr* left = parse_additive();
    for (;;) {
        if (check_punct("<<") || check_punct(">>")) {
            int line = g_cur.line, col = g_cur.col;
            Op op = check_punct("<<") ? OP_SHL : OP_SHR;
            next_token();
            Expr* right = parse_additive();
            left = mk_bin(op, left, right, line, col);
        } else break;
    }
    return left;
}
Expr* parse_additive(void) {
    Expr* left = parse_multiplicative();
    for (;;) {
        if (check_punct("+") || check_punct("-")) {
            int line = g_cur.line, col = g_cur.col;
            Op op = check_punct("+") ? OP_ADD : OP_SUB;
            next_token();
            Expr* right = parse_multiplicative();
            left = mk_bin(op, left, right, line, col);
        } else break;
    }
    return left;
}
Expr* parse_multiplicative(void) {
    Expr* left = parse_unary();
    for (;;) {
        if (check_punct("*") || check_punct("/") || check_punct("%")) {
            int line = g_cur.line, col = g_cur.col;
            Op op;
            if (check_punct("*")) op = OP_MUL;
            else if (check_punct("/")) op = OP_DIV;
            else op = OP_MOD;
            next_token();
            Expr* right = parse_unary();
            left = mk_bin(op, left, right, line, col);
        } else break;
    }
    return left;
}


bool accept_array_star(void) {
    if (!check_punct("*")) return false;
    Lexer save_lx = g_lx;
    Token save_cur = g_cur;
    next_token();
    if (check_punct("]")) return true;
    g_lx = save_lx;
    g_cur = save_cur;
    return false;
}

Type* parse_abstract_array_suffix(Type* t, bool* has_prototype_star) {
    int dims[8];
    Expr* lengths[8] = {0};
    int nd = 0;
    while (accept_punct("[")) {
        long long count = 0;
        Expr* runtime_length = NULL;
        if (has_prototype_star && accept_array_star()) {
            *has_prototype_star = true;
        } else if (!check_punct("]")) {
            Expr* size = parse_assignment();
            if (!eval_const_int(size, &count)) runtime_length = size;
        }
        expect_punct("]");
        if (nd < 8) {
            dims[nd] = (int)count;
            lengths[nd++] = runtime_length;
        }
    }
    for (int i = nd - 1; i >= 0; i--) {
        Type* at = type_make(T_ARRAY);
        at->elem = t;
        at->array_count = dims[i];
        at->vla_len = lengths[i];
        t = at;
    }
    return t;
}

Type* parse_grouped_pointer_chain(Type** innermost) {
    Type* pointers = NULL;
    while (accept_punct("*")) {
        pointers = type_ptr(pointers);
        parse_pointer_qualifiers(pointers);
        if (!*innermost) *innermost = pointers;
    }
    return pointers;
}

void finish_grouped_pointer_type(Type* innermost, Type* base, bool* has_prototype_star) {
    int line = g_cur.line, col = g_cur.col;
    if (accept_punct("(")) {
        innermost->elem = base;
        innermost->prototype = parse_params_after_lparen(base, NULL, line, col);
    } else {
        innermost->elem = parse_abstract_array_suffix(base, has_prototype_star);
    }
}

Type* parse_type_name(void) {
    Type* base = parse_type(true);
    if (!base) return NULL;
    while (accept_punct("*")) {
        base = type_ptr(base);
        parse_pointer_qualifiers(base);
    }
    if (check_punct("(")) {
        Lexer save_lx = g_lx;
        Token save_cur = g_cur;
        next_token();
        if (check_punct("*")) {
            Type* innermost = NULL;
            Type* pointers = parse_grouped_pointer_chain(&innermost);
            expect_punct(")");
            finish_grouped_pointer_type(innermost, base, NULL);
            return pointers;
        }
        g_lx = save_lx;
        g_cur = save_cur;
    }
    return parse_abstract_array_suffix(base, NULL);
}

Expr* parse_sizeof_expr(void) {
    int line = g_cur.line, col = g_cur.col;
    next_token();
    if (accept_punct("(")) {
        Lexer save_lx = g_lx;
        Token save_cur = g_cur;
        Type* t = parse_type_name();
        if (t != NULL && check_punct(")")) {
            next_token();
            return mk_sizeof_type(t, line, col);
        }
        g_lx = save_lx; g_cur = save_cur;
        Expr* e = parse_expr();
        expect_punct(")");
        return mk_sizeof_expr(e, line, col);
    }
    Expr* e = parse_unary();
    return mk_sizeof_expr(e, line, col);
}

static Expr* parse_alignof(void) {
    int line = g_cur.line, col = g_cur.col;
    next_token();
    expect_punct("(");
    Type* type = parse_type_name();
    expect_punct(")");
    if (type && type->kind == T_AUTO) {
        Expr* expr = ast_calloc(1, sizeof(Expr));
        expr->kind = NK_ALIGNOF;
        expr->line = line;
        expr->col = col;
        expr->cast_ty = type;
        return expr;
    }
    int alignment = object_type_alignment(type);
    if (!alignment) diag_error(line, col, "'alignof' requires a complete object type");
    Expr* expr = mk_int(alignment, line, col);
    expr->ty = type_make(T_ULONG);
    return expr;
}

Expr* parse_unary(void) {
    if (check_kw("sizeof")) return parse_sizeof_expr();
    if (check_kw("alignof") || check_kw("_Alignof")) return parse_alignof();
    if (check_kw("__real__") || check_kw("__imag__")) {
        bool real = check_kw("__real__");
        int line = g_cur.line, col = g_cur.col;
        next_token();
        Expr* e = parse_unary();
        Expr* p = ast_calloc(1, sizeof(Expr));
        p->kind = real ? NK_CREAL : NK_CIMAG;
        p->line = line; p->col = col;
        p->u.cpart.e = e;
        return p;
    }
    if (check_punct("++") || check_punct("--")) {
        int line = g_cur.line, col = g_cur.col;
        Op op = check_punct("++") ? OP_INC : OP_DEC;
        next_token();
        Expr* e = parse_unary();
        return mk_un(op, e, line, col);
    }
    if (check_punct("!")) {
        int line = g_cur.line, col = g_cur.col;
        next_token();
        Expr* e = parse_unary();
        return mk_un(OP_NOT, e, line, col);
    }
    if (check_punct("~")) {
        int line = g_cur.line, col = g_cur.col;
        next_token();
        Expr* e = parse_unary();
        return mk_un(OP_BIT_NOT, e, line, col);
    }
    if (check_punct("-")) {
        int line = g_cur.line, col = g_cur.col;
        next_token();
        Expr* e = parse_unary();
        return mk_un(OP_NEG, e, line, col);
    }
    if (check_punct("+")) {
        int line = g_cur.line, col = g_cur.col;
        next_token();
        Expr* e = parse_unary();
        return mk_un(OP_POS, e, line, col);
    }
    if (check_punct("&") && !check_punct("&&")) {
        int line = g_cur.line, col = g_cur.col;
        next_token();
        Expr* e = parse_unary();
        return mk_un(OP_ADDR, e, line, col);
    }
    if (check_punct("*")) {
        int line = g_cur.line, col = g_cur.col;
        next_token();
        Expr* e = parse_unary();
        return mk_un(OP_DEREF, e, line, col);
    }
    if (check_punct("(")) {
        int cline = g_cur.line, ccol = g_cur.col;
        Lexer save_lx = g_lx;
        Token save_cur = g_cur;
        next_token();
        Type* t = parse_type_name();
        if (t != NULL && check_punct(")")) {
            next_token();
            if (check_punct("{")) {
                Expr* cl = ast_calloc(1, sizeof(Expr));
                cl->kind = NK_COMPOUND;
                cl->line = cline; cl->col = ccol;
                cl->cast_ty = t;
                cl->u.compound.init = parse_initializer();
                fix_unsized_array(t, cl->u.compound.init);
                return parse_postfix(cl);
            }
            Expr* e = parse_unary();
            return mk_cast(t, e, cline, ccol);
        }
        g_lx = save_lx; g_cur = save_cur;
        next_token();
        if (check_punct("{")) {
            Stmt* blk = parse_block();
            expect_punct(")");
            Expr* se = ast_calloc(1, sizeof(Expr));
            se->kind = NK_STMT_EXPR;
            se->line = cline; se->col = ccol;
            se->u.stmt_expr.block = blk;
            return parse_postfix(se);
        }
        Expr* e = parse_expr();   // カンマ演算子を含む完全式
        expect_punct(")");
        return parse_postfix(e);
    }
    return parse_postfix(parse_primary());
}

Expr* parse_postfix(Expr* e) {
    for (;;) {
        int line = g_cur.line, col = g_cur.col;
        if (check_punct(".")) {
            next_token();
            char* member = eat_ident();
            if (member) e = mk_field(e, member, line, col);
            continue;
        }
        if (check_punct("->")) {
            next_token();
            char* member = eat_ident();
            if (member) e = mk_field(e, member, line, col);
            continue;
        }
        if (check_punct("(")) {
            next_token();
            Expr** args = NULL;
            int n_args = 0;
            if (!check_punct(")")) {
                for (;;) {
                    Expr* arg = parse_assignment();
                    if (n_args == 0) args = xmalloc(sizeof(Expr*) * 8);
                    else if (n_args >= 8 && (n_args & (n_args - 1)) == 0)
                        args = xrealloc(args, sizeof(Expr*) * (size_t)(n_args * 2));
                    args[n_args++] = arg;
                    if (accept_punct(",")) continue;
                    break;
                }
            }
            expect_punct(")");
            Expr* c = mk_call(e, args, n_args, line, col);
            Expr* b = builtin_float_call(e, line, col);
            e = b ? b : c;
            continue;
        }
        if (check_punct("[")) {
            next_token();
            Expr* idx = parse_assignment();
            expect_punct("]");
            e = mk_index(e, idx, line, col);
            continue;
        }
        if (check_punct("++")) { next_token(); e = mk_un(OP_POSTINC, e, line, col); continue; }
        if (check_punct("--")) { next_token(); e = mk_un(OP_POSTDEC, e, line, col); continue; }
        break;
    }
    return e;
}

// offsetof のメンバー指定子を辿る。匿名 struct/union メンバの中も再帰で探す
static bool offsetof_member(Type* cur, const char* mem, long long* off, Type** out) {
    if (!cur || (cur->kind != T_STRUCT && cur->kind != T_UNION)) return false;
    if (cur->struct_id < 0 || cur->struct_id >= g_program.n_type_defs) return false;
    TypeDef* td = &g_program.type_defs[cur->struct_id];
    for (int k = 0; k < td->n_fields; k++) {
        if (td->fields[k].name && strcmp(td->fields[k].name, mem) == 0) {
            *off += td->fields[k].offset;
            *out = td->fields[k].ty;
            return true;
        }
    }
    for (int k = 0; k < td->n_fields; k++) {
        if (td->fields[k].name && td->fields[k].name[0]) continue;   // 名前付きはスキップ
        if (!td->fields[k].ty) continue;
        long long add = 0;
        Type* inner = NULL;
        if (offsetof_member(td->fields[k].ty, mem, &add, &inner)) {
            *off += td->fields[k].offset + add;
            *out = inner;
            return true;
        }
    }
    return false;
}

Expr* parse_primary(void) {
    int line = g_cur.line, col = g_cur.col;
    // 関数名の文字列: __func__ (C99) と GNU の __FUNCTION__ 別名
    if (g_cur.kind == TK_IDENT && (tok_is(&g_cur, "__func__") || tok_is(&g_cur, "__FUNCTION__"))) {
        int lf = g_cur.line, cf = g_cur.col;
        const char* fname = g_current_func_name ? g_current_func_name : "";
        Expr* literal = mk_str(strdup(fname), (int)strlen(fname), lf, cf);
        next_token();
        return literal;
    }
    if (g_cur.kind == TK_INT) {
        Expr* literal = parse_integer_literal(&g_cur);
        next_token();
        return literal;
    }
    if (g_cur.kind == TK_FLOAT) {
        bool single, half, ldouble;
        long double lv = 0.0L;
        double v = eval_float_token(&g_cur, &single, &half, &ldouble, &lv);
        int line_f = g_cur.line, col_f = g_cur.col;
        const char* tx = tok_text(&g_cur);
        int tl = g_cur.len;
        // 虚数接尾辞: 末尾 2 文字のいずれかに i/I/j/J (2.0i / 2.0fi / 2.0if)
        bool imag = tl > 0 && tl <= 40;
        if (imag) {
            char c1 = tx[tl-1];
            char c2 = tl >= 2 ? tx[tl-2] : 0;
            bool i1 = (c1=='i'||c1=='I'||c1=='j'||c1=='J');
            bool i2 = (c2=='i'||c2=='I'||c2=='j'||c2=='J');
            imag = i1 || (i2 && (c1=='f'||c1=='F'));
        }
        if (imag) {
            next_token();
            Expr* c = ast_calloc(1, sizeof(Expr));
            c->kind = NK_CPLX; c->line = line_f; c->col = col_f;
            c->u.cplx.re = 0.0; c->u.cplx.im = v;
            return c;
        }
        next_token();
        Expr* literal = mk_float(v, line_f, col_f);
        literal->float_ld = lv;
        if (half) literal->ty = type_make(T_HALF);
        else if (single) literal->ty = type_make(T_FLOAT);
        else if (ldouble) literal->ty = type_make(T_LONGDOUBLE);
        return literal;
    }
    if (g_cur.kind == TK_CHAR) {
        int64_t value = 0;
        bool uns = false;
        if (!decode_character_constant(tok_text(&g_cur), g_cur.len, &value, &uns))
            diag_error(line, col, "invalid character constant");
        const char* spelling = tok_text(&g_cur);
        TypeKind kind = T_INT;
        if (uns) kind = spelling[0] == 'U' ? T_UINT : spelling[1] == '8' ? T_UCHAR : T_USHORT;
        Expr* literal = mk_char(value, line, col);
        literal->ty = type_make(kind);
        next_token();
        return literal;
    }
    if (g_cur.kind == TK_STR) {
        int line_s = g_cur.line, col_s = g_cur.col;
        Lexer saved_lexer = g_lx;
        Token saved_token = g_cur;
        int encoding = 0;
        while (g_cur.kind == TK_STR) {
            const char* text = tok_text(&g_cur);
            int prefix = *text == '"' ? 0 : *text == 'u' && text[1] == '8' ? '8' : *text;
            if (prefix) {
                if (encoding && encoding != prefix)
                    diag_error(g_cur.line, g_cur.col, "incompatible string literal prefixes");
                else encoding = prefix;
            }
            next_token();
        }
        g_lx = saved_lexer;
        g_cur = saved_token;

        if (encoding && encoding != '8') {
            int count = 0;
            unsigned* units = NULL;
            while (g_cur.kind == TK_STR) {
                int n = 0;
                unsigned* part = decode_wstring_token(&g_cur, encoding == 'u', &n);
                units = xrealloc(units, sizeof(unsigned) * (size_t)(count + n + 1));
                memcpy(units + count, part, sizeof(unsigned) * (size_t)(n + 1));
                count += n;
                free(part);
                next_token();
            }
            Expr* literal = ast_calloc(1, sizeof(Expr));
            literal->kind = NK_WSTR;
            literal->line = line_s;
            literal->col = col_s;
            literal->u.wstr.cps = units;
            literal->u.wstr.n = count;
            TypeKind element = encoding == 'u' ? T_USHORT : encoding == 'U' ? T_UINT : T_INT;
            literal->ty = type_make(T_ARRAY);
            literal->ty->elem = type_make(element);
            literal->ty->array_count = count + 1;
            literal->ty->size = field_size(literal->ty);
            return literal;
        }
        int len = 0;
        char* bytes = NULL;
        while (g_cur.kind == TK_STR) {
            int n = 0;
            char* part = decode_string_token(&g_cur, &n);
            bytes = xrealloc(bytes, (size_t)len + (size_t)n + 1);
            memcpy(bytes + len, part, (size_t)n + 1);
            len += n;
            free(part);
            next_token();
        }
        Expr* literal = mk_str(bytes, len, line_s, col_s);
        if (encoding == '8') {
            literal->ty = type_make(T_ARRAY);
            literal->ty->elem = type_make(T_UCHAR);
            literal->ty->array_count = len + 1;
            literal->ty->size = len + 1;
        }
        return literal;
    }
    if (check_kw("__builtin_trap")) {
        next_token(); expect_punct("("); expect_punct(")");
        Expr* e = ast_calloc(1, sizeof(Expr));
        e->kind = NK_ASM; e->line = line; e->col = col;
        e->u.asm_e.tmpl = strdup("ud2");
        return e;
    }
    if (check_kw("__builtin_prefetch")) {
        next_token(); expect_punct("(");
        while (!check_punct(")") && g_cur.kind != TK_EOF) {
            parse_assignment();
            if (check_punct(",")) next_token();
        }
        expect_punct(")");
        Expr* e = ast_calloc(1, sizeof(Expr));
        e->kind = NK_INT; e->u.int_v = 0; e->line = line; e->col = col;
        return e;
    }
    {
        int bcode = -1;
        if (check_kw("__builtin_bswap16")) bcode = 0;
        else if (check_kw("__builtin_bswap32")) bcode = 1;
        else if (check_kw("__builtin_bswap64")) bcode = 2;
        if (bcode >= 0) {
            next_token(); expect_punct("(");
            Expr* arg = parse_assignment();
            expect_punct(")");
            Expr* e = ast_calloc(1, sizeof(Expr));
            e->kind = NK_BUILTIN1; e->line = line; e->col = col;
            e->u.builtin1.code = bcode; e->u.builtin1.arg = arg;
            return e;
        }
    }
    {
        int kind = -1, wide = 0;
        if (check_kw("__builtin_clz")) { kind = 0; next_token(); if (check_kw("ll")) { wide = 2; next_token(); } else if (check_kw("l")) { wide = 1; next_token(); } }
        else if (check_kw("__builtin_ctz")) { kind = 1; next_token(); if (check_kw("ll")) { wide = 2; next_token(); } else if (check_kw("l")) { wide = 1; next_token(); } }
        else if (check_kw("__builtin_popcount")) { kind = 2; next_token(); if (check_kw("ll")) { wide = 2; next_token(); } else if (check_kw("l")) { wide = 1; next_token(); } }
        if (kind >= 0) {
            expect_punct("(");
            Expr* arg = parse_assignment();
            expect_punct(")");
            Expr* e = ast_calloc(1, sizeof(Expr));
            e->kind = NK_BUILTIN1; e->line = line; e->col = col;
            e->u.builtin1.code = 10 + kind * 10 + (wide ? 1 : 0); e->u.builtin1.arg = arg;
            return e;
        }
    }
    if (check_kw("__builtin_assume_aligned")) {
        next_token(); expect_punct("(");
        Expr* arg = parse_assignment();
        while (accept_punct(",")) parse_assignment();
        expect_punct(")");
        return arg;
    }
    if (check_kw("__builtin_expect")) {
        next_token();
        expect_punct("(");
        Expr* e = parse_assignment();
        if (accept_punct(",")) { Expr* v = parse_assignment(); (void)v; }
        expect_punct(")");
        return e;
    }
    if (check_kw("__builtin_constant_p")) {
        next_token();
        expect_punct("(");
        Expr* e = parse_assignment();
        expect_punct(")");
        long long cv = 0;
        bool is_const = eval_const_int(e, &cv);
        return mk_int(is_const ? 1 : 0, line, col);
    }
    if (check_kw("__builtin_types_compatible_p")) {
        next_token();
        expect_punct("(");
        Type* a = parse_type_name();
        expect_punct(",");
        Type* b = parse_type_name();
        expect_punct(")");
        bool same = a && b && a->kind == b->kind;
        if (same && a->kind == T_POINTER) same = a->elem && b->elem && a->elem->kind == b->elem->kind;
        if (same && (a->kind == T_STRUCT || a->kind == T_UNION)) same = a->struct_id == b->struct_id;
        return mk_int(same ? 1 : 0, line, col);
    }
    if (check_kw("__builtin_unreachable")) {
        next_token();
        expect_punct("(");
        expect_punct(")");
        return mk_int(0, line, col);
    }
    if (accept_kw("__cek_atomic_is_lock_free")) {
        expect_punct("(");
        Expr* pointer = parse_assignment();
        expect_punct(")");
        Expr* query = ast_calloc(1, sizeof(Expr));
        query->kind = NK_ATOMIC_IS_LOCK_FREE;
        query->line = line;
        query->col = col;
        query->u.lock_free.pointer = pointer;
        return query;
    }
    if (check_kw("__cek_atomic_thread_fence") || check_kw("__cek_atomic_signal_fence")) {
        bool signal = check_kw("__cek_atomic_signal_fence");
        next_token();
        expect_punct("(");
        Expr* order = parse_assignment();
        expect_punct(")");
        Expr* fence = ast_calloc(1, sizeof(Expr));
        fence->kind = NK_ATOMIC_FENCE;
        fence->line = line;
        fence->col = col;
        fence->u.fence.order = order;
        fence->u.fence.signal = signal;
        return fence;
    }
    if (check_kw("__atomic_load_n") || check_kw("__builtin_atomic_load_n")) {
        int line_a = g_cur.line, col_a = g_cur.col;
        next_token();
        expect_punct("(");
        Expr* addr = parse_assignment();
        expect_punct(",");
        Expr* order = parse_assignment();
        (void)order;
        expect_punct(")");
        Expr* deref = ast_calloc(1, sizeof(Expr));
        deref->kind = NK_UNARY;
        deref->line = line_a;
        deref->col = col_a;
        deref->u.un.op = OP_DEREF;
        deref->u.un.e = addr;
        return deref;
    }
    if (check_kw("__atomic_store_n") || check_kw("__builtin_atomic_store_n")) {
        int line_a = g_cur.line, col_a = g_cur.col;
        next_token();
        expect_punct("(");
        Expr* addr = parse_assignment();
        expect_punct(",");
        Expr* val = parse_assignment();
        expect_punct(",");
        Expr* order = parse_assignment();
        (void)order;
        expect_punct(")");
        Expr* deref = ast_calloc(1, sizeof(Expr));
        deref->kind = NK_UNARY;
        deref->line = line_a;
        deref->col = col_a;
        deref->u.un.op = OP_DEREF;
        deref->u.un.e = addr;
        Expr* assign = ast_calloc(1, sizeof(Expr));
        assign->kind = NK_BIN;
        assign->line = line_a;
        assign->col = col_a;
        assign->u.bin.op = OP_ASSIGN;
        assign->u.bin.l = deref;
        assign->u.bin.r = val;
        return assign;
    }
    Op fetch_op = OP_ASSIGN;
    if (check_kw("__atomic_fetch_add") || check_kw("__builtin_atomic_fetch_add")) fetch_op = OP_ADD;
    else if (check_kw("__atomic_fetch_sub") || check_kw("__builtin_atomic_fetch_sub")) fetch_op = OP_SUB;
    else if (check_kw("__cek_atomic_fetch_and")) fetch_op = OP_BIT_AND;
    else if (check_kw("__cek_atomic_fetch_or")) fetch_op = OP_BIT_OR;
    else if (check_kw("__cek_atomic_fetch_xor")) fetch_op = OP_BIT_XOR;
    if (fetch_op != OP_ASSIGN || check_kw("__cek_atomic_compare_exchange") ||
        check_kw("__cek_atomic_exchange")) {
        bool compare = check_kw("__cek_atomic_compare_exchange");
        bool exchange = compare || check_kw("__cek_atomic_exchange");
        int line_a = g_cur.line, col_a = g_cur.col;
        next_token();
        expect_punct("(");
        Expr* addr = parse_assignment();
        expect_punct(",");
        Expr* expected = compare ? parse_assignment() : NULL;
        if (compare) expect_punct(",");
        Expr* val = parse_assignment();
        expect_punct(")");
        Expr* ae = ast_calloc(1, sizeof(Expr));
        ae->kind = NK_ATOMICRMW; ae->line = line_a; ae->col = col_a;
        ae->u.armw.addr = addr; ae->u.armw.val = val; ae->u.armw.expected = expected; ae->u.armw.fetch_op = fetch_op; ae->u.armw.exchange = exchange;
        return ae;
    }
    if (check_kw("__builtin_va_start")) {
        next_token();
        expect_punct("(");
        Expr* ap = parse_assignment();
        if (accept_punct(",")) {   // GCC 互換: __builtin_va_start(ap, last)
            Expr* last = parse_assignment();
            (void)last;
        }
        expect_punct(")");
        Expr* e = ast_calloc(1, sizeof(Expr));
        e->kind = NK_VA_START; e->line = line; e->col = col;
        e->u.va.ap = ap;
        return e;
    }
    if (check_kw("__builtin_va_arg")) {
        next_token();
        expect_punct("(");
        Expr* ap = parse_assignment();
        expect_punct(",");
        Type* t = parse_type_name();
        expect_punct(")");
        Expr* e = ast_calloc(1, sizeof(Expr));
        e->kind = NK_VA_ARG; e->line = line; e->col = col;
        e->u.va.ap = ap;
        e->cast_ty = t;
        return e;
    }
    if (check_kw("__builtin_offsetof") || check_kw("offsetof")) {
        next_token();
        expect_punct("(");
        Type* t = parse_type_name();
        expect_punct(",");
        long long off = 0;
        Type* cur = t;
        for (;;) {
            if (g_cur.kind != TK_IDENT) break;
            char* mem = strndup(tok_text(&g_cur), g_cur.len);
            next_token();
            if (cur && (cur->kind == T_STRUCT || cur->kind == T_UNION)) {
                if (cur->struct_id < 0 || cur->struct_id >= g_program.n_type_defs) {
                    diag_error(line, col, "offsetof of incomplete type '%s'", cur->struct_name);
                    break;
                }
                Type* nxt = NULL;
                if (offsetof_member(cur, mem, &off, &nxt)) cur = nxt;
                else { diag_error(line, col, "no member named '%s' in offsetof", mem); break; }
            }
            while (accept_punct("[")) {
                Expr* ie = parse_ternary();
                long long idx = 0;
                eval_const_int(ie, &idx);
                expect_punct("]");
                if (cur && cur->kind == T_ARRAY) { off += idx * field_size(cur->elem); cur = cur->elem; }
                else if (cur && cur->kind == T_POINTER) { off += idx * field_size(cur->elem); cur = cur->elem; }
            }
            if (!accept_punct(".")) break;
        }
        expect_punct(")");
        return mk_int((int64_t)off, line, col);
    }
    if ((check_kw("true") || check_kw("false")) && g_std_c23) {
        bool v = check_kw("true");
        next_token();
        Expr* literal = mk_int(v ? 1 : 0, line, col);
        literal->ty = type_make(T_BOOL);
        return literal;
    }
    if (check_kw("nullptr") && g_std_c23) {
        next_token();
        Expr* nl = ast_calloc(1, sizeof(Expr));
        nl->kind = NK_NULL;
        nl->line = line; nl->col = col;
        return nl;
    }
    if (check_kw("_Generic")) {
        next_token();
        expect_punct("(");
        Expr* ctrl = parse_assignment();
        expect_punct(",");
        Expr* g = ast_calloc(1, sizeof(Expr));
        g->kind = NK_GENERIC;
        g->line = line; g->col = col;
        g->u.generic.ctrl = ctrl;
        g->u.generic.def = -1;
        while (!check_punct(")") && g_cur.kind != TK_EOF) {
            if (accept_kw("default")) {
                expect_punct(":");
                Expr* val = parse_assignment();
                g->u.generic.exprs = xrealloc(g->u.generic.exprs, sizeof(Expr*) * (g->u.generic.n + 1));
                g->u.generic.tys = xrealloc(g->u.generic.tys, sizeof(Type*) * (g->u.generic.n + 1));
                g->u.generic.exprs[g->u.generic.n] = val;
                g->u.generic.tys[g->u.generic.n] = NULL;
                g->u.generic.def = g->u.generic.n;
                g->u.generic.n++;
            } else {
                Type* at = parse_type_name();
                expect_punct(":");
                Expr* val = parse_assignment();
                g->u.generic.exprs = xrealloc(g->u.generic.exprs, sizeof(Expr*) * (g->u.generic.n + 1));
                g->u.generic.tys = xrealloc(g->u.generic.tys, sizeof(Type*) * (g->u.generic.n + 1));
                g->u.generic.exprs[g->u.generic.n] = val;
                g->u.generic.tys[g->u.generic.n] = at;
                g->u.generic.n++;
            }
            if (!accept_punct(",")) break;
        }
        expect_punct(")");
        return g;
    }
    if (g_cur.kind == TK_IDENT) {
        char* name = strndup(tok_text(&g_cur), g_cur.len);
        int line_i = g_cur.line, col_i = g_cur.col;
        PtVarEntry* binding = ptvar_find(name, g_cur.len);
        if (binding && binding->is_typedef)
            diag_error(line_i, col_i, "typedef name '%s' cannot be used as an expression", name);
        next_token();
        if (binding && binding->enum_owner) {
            Expr* literal = mk_int(binding->constant, line_i, col_i);
            literal->ty = binding->ty;
            return literal;
        }
        Expr* e = mk_ident(name, line_i, col_i);
        return e;
    }
    if (check_punct("(")) {
        next_token();
        if (check_punct("{")) {
            Stmt* blk = parse_block();
            expect_punct(")");
            Expr* se = ast_calloc(1, sizeof(Expr));
            se->kind = NK_STMT_EXPR;
            se->line = line; se->col = col;
            se->u.stmt_expr.block = blk;
            return se;
        }
        Expr* e = parse_expr();   // カンマ演算子対応
        expect_punct(")");
        return e;
    }
    diag_error(line, col, "expected expression, got '%.*s'", tok_len(&g_cur), tok_text(&g_cur));
    next_token();
    return mk_int(0, line, col);
}

Expr* parse_expr(void) {
    Expr* e = parse_assignment();
    while (check_punct(",")) {
        int line = g_cur.line, col = g_cur.col;
        next_token();
        Expr* r = parse_assignment();
        e = mk_bin(OP_COMMA, e, r, line, col);
    }
    return e;
}

Stmt* mk_block(void) {
    Stmt* s = ast_calloc(1, sizeof(Stmt));
    s->kind = SK_BLOCK;
    s->u.block.stmts = NULL;
    s->u.block.n = 0;
    return s;
}
void block_add(Stmt* block, Stmt* s) {
    if (!s) return;
    if (s->kind == SK_BLOCK && s->decl_group) {   // 宣言群はそのまま展開
        for (int i = 0; i < s->u.block.n; i++) block_add(block, s->u.block.stmts[i]);
        return;
    }
    int n = block->u.block.n;
    if (n == 0) block->u.block.stmts = xmalloc(sizeof(Stmt*) * 8);
    else if (n >= 8 && (n & (n - 1)) == 0)
        block->u.block.stmts = xrealloc(block->u.block.stmts, sizeof(Stmt*) * (size_t)(n * 2));
    block->u.block.stmts[block->u.block.n++] = s;
}

bool check_punct_next_is_colon(void) {
    if (g_cur.kind != TK_IDENT) return false;
    Lexer save_lx = g_lx; Token save_cur = g_cur;
    next_token();
    bool r = check_punct(":");
    g_cur = save_cur; g_lx = save_lx;
    return r;
}

// ブロック本体('{' 消費済み)をパース
Stmt* parse_block_body(void) {
    int variables_at_entry = g_n_ptvars;
    Stmt* block = mk_block();
    while (!check_punct("}")) {
        if (g_cur.kind == TK_EOF) { diag_error(g_cur.line, g_cur.col, "unexpected end of file in block"); break; }
        Stmt* s = parse_stmt();
        if (s) block_add(block, s);
    }
    expect_punct("}");
    ptvar_truncate(variables_at_entry);
    return block;
}

Stmt* parse_block(void) {
    expect_punct("{");
    return parse_block_body();
}

static int g_static_seq;

Stmt* parse_decl_or_block_of_decls(Type* base, int line, int col, bool is_static, bool is_extern, int alignment) {
    Stmt* block = NULL;
    bool is_decl = false;
    for (;;) {
        Declarator d = parse_declarator(base);
        skip_attributes();   // 宣言子の後ろに付く GNU 属性/アセンブララベル
        if (!d.name) break;
        is_decl = true;
        Stmt* ds = ast_calloc(1, sizeof(Stmt));
        ds->kind = SK_DECL; ds->line = line; ds->col = col;
        ds->u.decl.ty = d.ty;
        ds->u.decl.name = d.name;
        ds->u.decl.init = d.init;
        ds->u.decl.fn = d.fn;
        ds->u.decl.is_static = is_static;
        ds->u.decl.is_extern = is_extern;
        ds->u.decl.is_constexpr = g_constexpr_mode;
        ds->u.decl.alignment = alignment;
        if (d.fn && alignment) diag_error(line, col, "alignment on a function");
        if (d.fn && is_static)
            diag_error(line, col, "block-scope function declaration cannot be static");
        if (is_static && !d.fn) {
            // 静的記憶域: 一意なシンボルを作り、グローバル領域として登録する
            char buf[MAX_IDENT + 32];
            snprintf(buf, sizeof(buf), "__st_%d_%s", g_static_seq++, d.name);
            ds->u.decl.asm_name = strdup(buf);
            GlobalDecl gd = {0};
            gd.ty = d.ty; gd.name = ds->u.decl.asm_name; gd.init = d.init;
            gd.alignment = alignment;
            gd.is_static = true;
            gd.is_static_local = true;
            gd.is_constexpr = g_constexpr_mode; gd.line = line; gd.col = col;
            g_program.globals = xrealloc(g_program.globals,
                sizeof(GlobalDecl) * (g_program.n_globals + 1));
            g_program.globals[g_program.n_globals++] = gd;
        }
        if (!block) block = mk_block();
        block_add(block, ds);
        if (base->kind != T_AUTO && accept_punct(",")) continue;
        break;
    }
    expect_punct(";");
    if (!is_decl) return NULL;
    if (block->u.block.n == 1) {
        Stmt* s = block->u.block.stmts[0];
        free(block->u.block.stmts);
        return s;
    }
    block->decl_group = true;   // 囲みブロックへ展開してスコープを作らない
    return block;
}



// 型付け前の sizeof 用に式の型を求める。
static Type* const_expr_operand_type(Expr* e) {
    if (!e) return NULL;
    if (e->ty) return e->ty;
    switch (e->kind) {
    case NK_IDENT:
        return ptvar_lookup(e->u.ident.name, (int)strlen(e->u.ident.name));
    case NK_INDEX: {
        Type* b = const_expr_operand_type(e->u.index.base);
        return (b && (b->kind == T_ARRAY || b->kind == T_POINTER)) ? b->elem : NULL;
    }
    case NK_UNARY:
        if (e->u.un.op != OP_DEREF) return NULL;
        {
            Type* b = const_expr_operand_type(e->u.un.e);
            return (b && b->kind == T_POINTER) ? b->elem : NULL;
        }
    case NK_FIELD: {
        Type* b = const_expr_operand_type(e->u.field.base);
        if (!b || (b->kind != T_STRUCT && b->kind != T_UNION)) return NULL;
        if (b->struct_id < 0 || b->struct_id >= g_program.n_type_defs) return NULL;
        TypeDef* td = &g_program.type_defs[b->struct_id];
        for (int i = 0; i < td->n_fields; i++)
            if (td->fields[i].name && strcmp(td->fields[i].name, e->u.field.member) == 0)
                return td->fields[i].ty;
        return NULL;
    }
    default:
        return NULL;
    }
}

bool eval_typed_const_int(Expr* e, int64_t* value, Type** type) {
    if (!e) return false;
    switch (e->kind) {
    case NK_INT:
        *type = e->ty ? e->ty : type_make(T_INT);
        if (!is_integer_type(*type)) return false;
        *value = convert_integer_constant(*type, e->u.int_v);
        return true;
    case NK_CHAR:
    case NK_BOOL:
        *type = e->ty ? e->ty : type_make(e->kind == NK_CHAR ? T_INT : T_BOOL);
        *value = e->kind == NK_CHAR ? e->u.char_v : 1;
        return true;
    case NK_SIZEOF: {
        Expr* operand = e->u.sizeof_e.e;
        Type* sized = e->cast_ty;
        if (!sized && operand) {
            sized = operand->ty;
            if (!sized && operand->kind == NK_IDENT)
                sized = ptvar_lookup(operand->u.ident.name, (int)strlen(operand->u.ident.name));
            if (!sized) {
                int64_t ignored;
                eval_typed_const_int(operand, &ignored, &sized);
            }
            if (!sized) sized = const_expr_operand_type(operand);
        }
        if (sized && sized->kind == T_AUTO) return false;
        for (Type* array = sized; array && array->kind == T_ARRAY; array = array->elem)
            if (array->vla_len) return false;
        *type = type_make(T_ULONG);
        if (sized) *value = field_size(sized);
        else if (operand && operand->kind == NK_STR) *value = operand->u.str.length + 1;
        else *value = 8;
        return true;
    }
    case NK_CAST:
        if (!is_integer_type(e->cast_ty) ||
            !eval_typed_const_int(e->u.sizeof_e.e, value, type)) return false;
        *type = e->cast_ty;
        *value = convert_integer_constant(*type, *value);
        return true;
    case NK_IDENT: {
        if (e->var_slot > 0) {
            VarInfo* var = sema_var_at(e->var_slot - 1);
            if (!var || !var->has_constant_value) return false;
            *type = e->ty;
            *value = var->constant_value;
            return true;
        }
        PtVarEntry* binding = ptvar_find(e->u.ident.name, (int)strlen(e->u.ident.name));
        if (binding) {
            if (!binding->has_constant) return false;
            *type = binding->ty;
            *value = binding->constant;
            return true;
        }
        return false;
    }
    case NK_UNARY: {
        if (!eval_typed_const_int(e->u.un.e, value, type)) return false;
        Op op = e->u.un.op;
        if (op == OP_NOT) {
            *type = type_make(T_INT);
            *value = !*value;
            return true;
        }
        *type = integer_promote(*type);
        if (op == OP_NEG) *value = (int64_t)(0ULL - (uint64_t)*value);
        else if (op == OP_POS) { }
        else if (op == OP_BIT_NOT) *value = ~*value;
        else return false;
        *value = convert_integer_constant(*type, *value);
        return true;
    }
    case NK_BIN: {
        int64_t left, right;
        Type* lt;
        Type* rt;
        Op op = e->u.bin.op;
        if (!eval_typed_const_int(e->u.bin.l, &left, &lt)) return false;
        if ((op == OP_LOG_AND && !left) || (op == OP_LOG_OR && left)) {
            *type = type_make(T_INT);
            *value = op == OP_LOG_OR;
            return true;
        }
        if (!eval_typed_const_int(e->u.bin.r, &right, &rt)) return false;
        Type* converted = NULL;
        if (op == OP_SHL || op == OP_SHR)
            converted = integer_promote(lt);
        else if (op != OP_LOG_AND && op != OP_LOG_OR)
            converted = usual_arith(integer_promote(lt), integer_promote(rt));
        if (!fold_integer_binary(op, converted, left, right, value)) return false;
        if ((op >= OP_LT && op <= OP_NE) || op == OP_LOG_AND || op == OP_LOG_OR)
            *type = type_make(T_INT);
        else
            *type = converted;
        *value = convert_integer_constant(*type, *value);
        return true;
    }
    case NK_GENERIC:
        if (!e->ty || e->u.generic.chosen < 0) return false;
        return eval_typed_const_int(e->u.generic.exprs[e->u.generic.chosen], value, type);
    case NK_TERNARY: {
        int64_t cond, left, right;
        Type* cond_type;
        Type* lt;
        Type* rt;
        if (!eval_typed_const_int(e->u.ternary.cond, &cond, &cond_type) ||
            !eval_typed_const_int(e->u.ternary.then_, &left, &lt) ||
            !eval_typed_const_int(e->u.ternary.else_, &right, &rt)) return false;
        *type = usual_arith(integer_promote(lt), integer_promote(rt));
        *value = convert_integer_constant(*type, cond ? left : right);
        return true;
    }
    default: return false;
    }
}

bool eval_const_int(Expr* e, long long* out) {
    int64_t value;
    Type* type = NULL;
    if (!eval_typed_const_int(e, &value, &type)) return false;
    *out = (long long)value;
    return true;
}

// _Static_assert(...) / static_assert(...)  (キーワード消費済み)
Stmt* parse_static_assert_rest(int line, int col) {
    expect_punct("(");
    Expr* cond = parse_assignment();
    if (accept_punct(",")) {
        if (g_cur.kind != TK_STR)
            diag_error(g_cur.line, g_cur.col, "expected a string literal in static assertion");
        while (g_cur.kind == TK_STR) next_token();
    }
    expect_punct(")");
    expect_punct(";");
    Stmt* assertion = ast_calloc(1, sizeof(Stmt));
    assertion->kind = SK_STATIC_ASSERT;
    assertion->line = line;
    assertion->col = col;
    assertion->u.expr.expr = cond;
    return assertion;
}

static Stmt* parse_substatement(void) {
    Stmt* statement = parse_stmt();
    if (!statement || statement->kind != SK_LABEL) return statement;

    // A label used as a statement prefix owns the following statement.
    Stmt* sequence = mk_block();
    block_add(sequence, statement);
    while (statement && statement->kind == SK_LABEL) {
        statement = parse_stmt();
        if (statement) block_add(sequence, statement);
    }
    return sequence;
}

void asm_str_content(const char* src, char* buf, size_t cap) {
    size_t n = 0;
    if (*src == '"') src++;
    while (*src && *src != '"' && n + 1 < cap) buf[n++] = *src++;
    buf[n] = '\0';
}

// __asm__ [volatile] ( "template" [ : outputs [ : inputs [ : clobbers ] ] ] )
static Expr* parse_asm_expr(void) {
    int line = g_cur.line, col = g_cur.col;
    next_token();   // asm / __asm__ / __asm
    int is_vol = 0;
    while (check_kw("volatile") || check_kw("__volatile__") || check_kw("__volatile") ||
           check_kw("inline") || check_kw("__inline__") || check_kw("__inline") ||
           check_kw("goto")) {
        if (!check_kw("inline") && !check_kw("goto")) is_vol = 1;
        next_token();
    }
    if (!check_punct("(")) { diag_error(line, col, "expected '(' after asm"); return NULL; }
    next_token();
    Expr* e = ast_calloc(1, sizeof(Expr));
    e->kind = NK_ASM; e->line = line; e->col = col;
    e->u.asm_e.is_volatile = is_vol;
    if (g_cur.kind == TK_STR) {
        char buf[1024] = {0};
        while (g_cur.kind == TK_STR) {
            size_t used = strlen(buf);
            char piece[512];
            asm_str_content(tok_text(&g_cur), piece, sizeof(piece));
            size_t plen = strlen(piece);
            if (used + plen < sizeof(buf)) memcpy(buf + used, piece, plen);
            next_token();
        }
        e->u.asm_e.tmpl = strdup(buf);
    } else {
        diag_error(g_cur.line, g_cur.col, "expected string literal in asm");
        e->u.asm_e.tmpl = strdup("");
    }
    // : outputs : inputs : clobbers
    for (int sec = 0; sec < 3 && check_punct(":"); sec++) {
        next_token();
        while (!check_punct(":") && !check_punct(")") && g_cur.kind != TK_EOF) {
            if (sec == 2) {   // clobbers: 文字列のみ
                next_token();
                if (check_punct(",")) { next_token(); continue; }
                break;
            }
            char cons[32] = {0};
            if (g_cur.kind == TK_STR) {
                asm_str_content(tok_text(&g_cur), cons, sizeof(cons));
                next_token();
            }
            Expr* op = NULL;
            if (accept_punct("(")) { op = parse_assignment(); expect_punct(")"); }
            else if (check_punct("*")) { op = parse_assignment(); }
            else op = parse_assignment();
            int n = e->u.asm_e.n_ops;
            e->u.asm_e.ops = xrealloc(e->u.asm_e.ops, sizeof(Expr*) * (n + 1));
            e->u.asm_e.cons = xrealloc(e->u.asm_e.cons, sizeof(char*) * (n + 1));
            e->u.asm_e.ops[n] = op;
            e->u.asm_e.cons[n] = strdup(cons);
            e->u.asm_e.n_ops = n + 1;
            if (sec == 0) e->u.asm_e.n_out++;
            if (check_punct(",")) { next_token(); continue; }
            break;
        }
    }
    expect_punct(")");
    return e;
}

Stmt* parse_stmt(void) {
    int line = g_cur.line, col = g_cur.col;

    if (check_kw("__asm__") || check_kw("asm")) {   // 属性処理より先に判定する
        Expr* ae = parse_asm_expr();
        if (check_punct(";")) next_token();
        Stmt* st = ast_calloc(1, sizeof(Stmt));
        st->kind = SK_EXPR_STMT; st->line = line; st->col = col;
        st->u.expr.expr = ae;
        return st;
    }

    // switch 本体の深い位置にある case/default ラベル。
    // 外側 switch のジャンプ先として登録し、次の文にラベルを付けた扱いにする。
    if ((check_kw("case") || check_kw("default")) && g_parse_switch_depth > 0 && !g_in_switch_top) {
        int case_line = g_cur.line, case_col = g_cur.col;
        bool is_default = check_kw("default");
        next_token();
        long long cval = 0;
        if (!is_default) {
            Expr* value = parse_assignment();
            if (!eval_const_int(value, &cval))
                diag_error(case_line, case_col, "case label is not an integer constant expression");
        }
        expect_punct(":");
        Stmt* cs = ast_calloc(1, sizeof(Stmt));
        cs->kind = SK_CASE; cs->line = case_line; cs->col = case_col;
        cs->u.case_.is_default = is_default;
        cs->u.case_.value = cval;
        cs->u.case_.nested = true;
        cs->u.case_.label = g_case_label_no++;
        switch_pending_add(cs);
        Stmt* body = parse_stmt();
        if (body) {
            int nb = cs->u.case_.n_body;
            if (nb == 0) cs->u.case_.body = xmalloc(sizeof(Stmt*) * 8);
            else if (nb >= 8 && (nb & (nb - 1)) == 0)
                cs->u.case_.body = xrealloc(cs->u.case_.body, sizeof(Stmt*) * (size_t)(nb * 2));
            cs->u.case_.body[cs->u.case_.n_body++] = body;
        }
        return cs;
    }

    if (check_punct(";")) {
        next_token();
        Stmt* empty = ast_calloc(1, sizeof(Stmt));
        empty->kind = SK_EXPR_STMT; empty->line = line; empty->col = col;
        empty->u.expr.expr = mk_int(0, line, col);
        return empty;
    }
    if (check_punct("{")) return parse_block();
    if (accept_kw("typedef")) {
        Stmt* declarations = mk_block();
        declarations->decl_group = true;
        parse_typedef(declarations);
        return declarations;
    }
    if (accept_kw("_Static_assert") || accept_kw("static_assert"))
        return parse_static_assert_rest(line, col);

    if (accept_kw("return")) {
        Stmt* s = ast_calloc(1, sizeof(Stmt));
        s->kind = SK_RETURN; s->line = line; s->col = col;
        if (check_punct(";")) {
            next_token();
        } else {
            s->u.return_.expr = parse_expr();
            expect_punct(";");
        }
        return s;
    }
    if (accept_kw("break")) {
        expect_punct(";");
        Stmt* s = ast_calloc(1, sizeof(Stmt));
        s->kind = SK_BREAK; s->line = line; s->col = col;
        return s;
    }
    if (accept_kw("continue")) {
        expect_punct(";");
        Stmt* s = ast_calloc(1, sizeof(Stmt));
        s->kind = SK_CONTINUE; s->line = line; s->col = col;
        return s;
    }
    if (accept_kw("goto")) {
        char* label = eat_ident();
        expect_punct(";");
        Stmt* s = ast_calloc(1, sizeof(Stmt));
        s->kind = SK_GOTO; s->line = line; s->col = col;
        s->u.label.label = label;
        return s;
    }
    if (accept_kw("if")) {
        expect_punct("(");
        Expr* cond = parse_expr();
        expect_punct(")");
        Stmt* then_ = parse_substatement();
        Stmt* else_ = NULL;
        if (accept_kw("else")) else_ = parse_substatement();
        Stmt* s = ast_calloc(1, sizeof(Stmt));
        s->kind = SK_IF; s->line = line; s->col = col;
        s->u.if_.cond = cond; s->u.if_.then = then_; s->u.if_.else_ = else_;
        return s;
    }
    if (accept_kw("while")) {
        expect_punct("(");
        Expr* cond = parse_expr();
        expect_punct(")");
        Stmt* body = parse_substatement();
        Stmt* s = ast_calloc(1, sizeof(Stmt));
        s->kind = SK_WHILE; s->line = line; s->col = col;
        s->u.while_.cond = cond; s->u.while_.body = body;
        return s;
    }
    if (accept_kw("do")) {
        Stmt* body = parse_substatement();
        if (!accept_kw("while")) { diag_error(g_cur.line, g_cur.col, "expected 'while' in do-while"); return NULL; }
        expect_punct("(");
        Expr* cond = parse_expr();
        expect_punct(")");
        expect_punct(";");
        Stmt* s = ast_calloc(1, sizeof(Stmt));
        s->kind = SK_DO; s->line = line; s->col = col;
        s->u.do_.cond = cond; s->u.do_.body = body;
        return s;
    }
    if (accept_kw("for")) {
        int variables_at_entry = g_n_ptvars;
        expect_punct("(");
        Stmt* init_stmt = NULL;
        Expr* cond = NULL;
        Expr* post = NULL;
        if (accept_punct(";")) {
            init_stmt = NULL;
        } else {
            Lexer save_lx = g_lx; Token save_cur = g_cur;
            int alignment = parse_alignment_specifiers(0);
            Type* t = parse_type(false);
            if (t != NULL) {
                init_stmt = parse_decl_or_block_of_decls(t, line, col, false, false, parse_alignment_specifiers(alignment));
                if (!init_stmt) {
// 宣言失敗時は式として再パース
                    g_lx = save_lx; g_cur = save_cur;
                    init_stmt = ast_calloc(1, sizeof(Stmt));
                    init_stmt->kind = SK_EXPR_STMT; init_stmt->line = line; init_stmt->col = col;
                    init_stmt->u.expr.expr = parse_expr();
                    expect_punct(";");
                }
            } else {
                g_lx = save_lx; g_cur = save_cur;
                init_stmt = ast_calloc(1, sizeof(Stmt));
                init_stmt->kind = SK_EXPR_STMT; init_stmt->line = line; init_stmt->col = col;
                init_stmt->u.expr.expr = parse_expr();
                expect_punct(";");
            }
        }
        if (accept_punct(";")) {
            cond = NULL;
        } else if (!check_punct(")")) {
            cond = parse_expr();
            expect_punct(";");
        }
        if (!accept_punct(")")) {
            post = parse_expr();   // カンマ演算子対応 (i++, j++)
            expect_punct(")");
        }
        Stmt* body = parse_substatement();
        Stmt* s = ast_calloc(1, sizeof(Stmt));
        s->kind = SK_FOR; s->line = line; s->col = col;
        s->u.for_.init_stmt = init_stmt; s->u.for_.cond = cond; s->u.for_.post = post; s->u.for_.body = body;
        ptvar_truncate(variables_at_entry);
        return s;
    }
    if (accept_kw("switch")) {
        int variables_at_entry = g_n_ptvars;
        expect_punct("(");
        Expr* cond = parse_expr();
        expect_punct(")");
        expect_punct("{");
        int pending_base = g_n_pending_cases;
        bool outer_in_switch_top = g_in_switch_top;
        g_parse_switch_depth++;
        Stmt* cases = mk_block();
        while (!check_punct("}")) {
            if (g_cur.kind == TK_EOF) { diag_error(g_cur.line, g_cur.col, "unexpected end of file in switch"); break; }
            if (check_kw("case") || check_kw("default")) {
                int case_line = g_cur.line, case_col = g_cur.col;
                bool is_default = check_kw("default");
                next_token();
                Expr* value = NULL;
                if (!is_default) value = parse_assignment();
                expect_punct(":");
                Stmt* cs = ast_calloc(1, sizeof(Stmt));
                cs->kind = SK_CASE; cs->line = case_line; cs->col = case_col;
                long long cval = 0;
                if (!is_default && !eval_const_int(value, &cval))
                    diag_error(cs->line, cs->col, "case label is not an integer constant expression");
                cs->u.case_.is_default = is_default;
                cs->u.case_.value = cval;
                g_in_switch_top = false;
                while (!check_kw("case") && !check_kw("default") && !check_punct("}") && g_cur.kind != TK_EOF) {
                    Stmt* s2 = parse_stmt();
                    if (s2) {
                        int nb = cs->u.case_.n_body;
                        if (nb == 0) cs->u.case_.body = xmalloc(sizeof(Stmt*) * 8);
                        else if (nb >= 8 && (nb & (nb - 1)) == 0)
                            cs->u.case_.body = xrealloc(cs->u.case_.body, sizeof(Stmt*) * (size_t)(nb * 2));
                        cs->u.case_.body[cs->u.case_.n_body++] = s2;
                    }
                }
                g_in_switch_top = outer_in_switch_top;
                block_add(cases, cs);
                continue;
            }
            g_in_switch_top = false;
            Stmt* s = parse_stmt();
            g_in_switch_top = outer_in_switch_top;
            if (s) block_add(cases, s);
        }
        expect_punct("}");
        // 入れ子の case は比較チェーンへ複製し、ラベルは本体に置く。
        for (int i = pending_base; i < g_n_pending_cases; i++) {
            Stmt* ph = ast_calloc(1, sizeof(Stmt));
            *ph = *g_pending_cases[i];
            ph->u.case_.body = NULL;
            ph->u.case_.n_body = 0;
            block_add(cases, ph);
        }
        g_n_pending_cases = pending_base;
        g_parse_switch_depth--;
        Stmt* s2 = ast_calloc(1, sizeof(Stmt));
        s2->kind = SK_SWITCH; s2->line = line; s2->col = col;
        s2->u.switch_.cond = cond;
        s2->u.switch_.body = cases->u.block.stmts;
        s2->u.switch_.n_body = cases->u.block.n;
        ptvar_truncate(variables_at_entry);
        return s2;
    }
    if (check_punct_next_is_colon()) {
        char* label = eat_ident();
        expect_punct(":");
        Stmt* s = ast_calloc(1, sizeof(Stmt));
        s->kind = SK_LABEL; s->line = line; s->col = col;
        s->u.label.label = label;
        return s;
    }

    Lexer save_lx = g_lx; Token save_cur = g_cur;
    int alignment = parse_alignment_specifiers(0);
    bool blk_constexpr = false;
    bool is_static = false;
    bool is_extern = false;
    for (;;) {
        alignment = parse_alignment_specifiers(alignment);
        if (accept_kw("constexpr")) { blk_constexpr = true; continue; }
        if (check_kw("static")) { next_token(); is_static = true; continue; }
        if (check_kw("extern") || check_kw("register") || check_kw("_Thread_local")) {
            is_extern = is_extern || check_kw("extern");
            next_token();
            continue;
        }
        break;
    }
    Type* t = parse_type(true);   // void* 宣言のため void を許可
    if (t) alignment = parse_alignment_specifiers(alignment);
    if (t != NULL && check_punct(";")) {
        next_token();
        Stmt* empty = ast_calloc(1, sizeof(Stmt));
        empty->kind = SK_EXPR_STMT; empty->line = line; empty->col = col;
        empty->u.expr.expr = mk_int(0, line, col);
        g_constexpr_mode = false;
        return empty;
    }
    if (t != NULL) {
        g_constexpr_mode = blk_constexpr;
        Stmt* ds = parse_decl_or_block_of_decls(t, line, col, is_static, is_extern, alignment);
        g_constexpr_mode = false;
        if (ds) return ds;
// 宣言失敗時は式として再パース
        g_lx = save_lx; g_cur = save_cur;
    } else {
        g_lx = save_lx; g_cur = save_cur;
    }
    Expr* expr = parse_expr();   // 式文はカンマ演算子を含む
    expect_punct(";");
    Stmt* s = ast_calloc(1, sizeof(Stmt));
    s->kind = SK_EXPR_STMT; s->line = line; s->col = col;
    s->u.expr.expr = expr;
    return s;
}

// パラメータリスト('(' は消費済み)
