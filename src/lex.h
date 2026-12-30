#pragma once
#include "common.h"

typedef struct {
    const char* src;
    const char* cur;
    int line;
    int col;
} Lexer;

extern bool g_lex_c23;   // C23 の数値リテラル拡張を受理するか(-std=c17 などで false)

void   lex_init(Lexer* lx, const char* source);
Token  lex_next(Lexer* lx);
void   lex_next_into(Lexer* lx, Token* out);

int unescape_char(const char* p, int* advance);
unsigned decode_utf8(const char* p, int* advance);
bool decode_character_constant(const char* text, int len, int64_t* value, bool* is_unsigned);
bool decode_universal_character(const char* p, const char* end, unsigned* value, int* advance);
