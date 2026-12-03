#pragma once
#define _POSIX_C_SOURCE 200809L
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <stdarg.h>
#include <stdbool.h>
#include <inttypes.h>
#include <math.h>

#define MAX_SRC (64 * 1024 * 1024)
#define MAX_TOK 512
#define MAX_IDENT 256

typedef enum {
    TK_EOF,
    TK_IDENT,
    TK_INT,
    TK_FLOAT,
    TK_CHAR,
    TK_STR,
    TK_PUNCT,
} TokKind;

typedef struct {
    TokKind kind;
    int line;
    int col;
    const char* start; // NULL なら text 使用
    int len;
    char text[MAX_TOK]; // 正規化テキスト(start 非NULL ならそちら優先)
} Token;

static inline const char* tok_text(const Token* t) { return t->start ? t->start : t->text; }
static inline int tok_len(const Token* t) { return t->start ? t->len : (int)strlen(t->text); }
static inline int tok_is(const Token* t, const char* s) { return tok_len(t) == (int)strlen(s) && memcmp(tok_text(t), s, strlen(s)) == 0; }

#define DIAG_MAX_ERRORS 50
void diag_init(const char* filename, const char* source);
void diag_error(int line, int col, const char* fmt, ...);
void diag_warn(int line, int col, const char* fmt, ...);
void diag_fatal(const char* fmt, ...);
int  diag_errors(void);

void* xrealloc(void* ptr, size_t n);
void* xmalloc(size_t n);
void* xcalloc(size_t n, size_t for_n);

#define CC23_BITINT_MAXWIDTH 128
