#include "lex.h"
#include "diag.h"
#include <ctype.h>
#include <string.h>

static bool is_ident_start(int c) { return (c >= 'a' && c <= 'z') || (c >= 'A' && c <= 'Z') || c == '_'; }
static bool is_ident_char(int c) { return is_ident_start(c) || (c >= '0' && c <= '9'); }
static bool is_digit(int c) { return c >= '0' && c <= '9'; }
static bool is_hexdigit(int c) { return is_digit(c) || (c >= 'a' && c <= 'f') || (c >= 'A' && c <= 'F'); }

void lex_init(Lexer* lx, const char* source) {
    lx->src = source; lx->cur = source; lx->line = 1; lx->col = 1;
}

static void skip_space_comment(Lexer* lx) {
    for (;;) {
        int c = (unsigned char)*lx->cur;
        // SP, \t, \n, \v, \f, \r are whitespace (glibc headers use \f)
        if (c == ' ' || c == '\t' || c == '\r' || c == '\n' || c == '\v' || c == '\f') {
            if (c == '\n') { lx->line++; lx->col = 1; } else lx->col++;
            lx->cur++;
        } else if (c == '/' && lx->cur[1] == '/') {
            while (*lx->cur && *lx->cur != '\n') { lx->col++; lx->cur++; }
        } else if (c == '/' && lx->cur[1] == '*') {
            lx->cur += 2; lx->col += 2;
            while (*lx->cur && !(lx->cur[0] == '*' && lx->cur[1] == '/')) {
                if (*lx->cur == '\n') { lx->line++; lx->col = 1; } else lx->col++;
                lx->cur++;
            }
            if (lx->cur[0] == '*' && lx->cur[1] == '/') { lx->cur += 2; lx->col += 2; }
        } else break;
    }
}

static const char* punct_long(const char* p) {
    if (p[0] == '.' && p[1] == '.' && p[2] == '.') return "...";
    if (p[0] == '<' && p[1] == '<' && p[2] == '=') return "<<=";
    if (p[0] == '>' && p[1] == '>' && p[2] == '=') return ">>=";
    if (p[0] == '+' && p[1] == '+') return "++";
    if (p[0] == '-' && p[1] == '-') return "--";
    if (p[0] == '-' && p[1] == '>') return "->";
    if (p[0] == '=' && p[1] == '=') return "==";
    if (p[0] == '!' && p[1] == '=') return "!=";
    if (p[0] == '<' && p[1] == '=') return "<=";
    if (p[0] == '>' && p[1] == '=') return ">=";
    if (p[0] == '&' && p[1] == '&') return "&&";
    if (p[0] == '|' && p[1] == '|') return "||";
    if (p[0] == '<' && p[1] == '<') return "<<";
    if (p[0] == '>' && p[1] == '>') return ">>";
    if (p[0] == '+' && p[1] == '=') return "+=";
    if (p[0] == '-' && p[1] == '=') return "-=";
    if (p[0] == '*' && p[1] == '=') return "*=";
    if (p[0] == '/' && p[1] == '=') return "/=";
    if (p[0] == '%' && p[1] == '=') return "%=";
    if (p[0] == '&' && p[1] == '=') return "&=";
    if (p[0] == '|' && p[1] == '=') return "|=";
    if (p[0] == '^' && p[1] == '=') return "^=";
    return NULL;
}

static Token string_token(Lexer* lx, char quote) {
    const char* start = lx->cur;
    lx->cur++; lx->col++;
    for (;;) {
        if (*lx->cur == '\0') break;   // 未終端(パーサでエラー報告)
        if (*lx->cur == '\\') {
            lx->cur++; lx->col++;
            if (*lx->cur == '\0') break;
            if (*lx->cur == '\n') { lx->line++; lx->col = 1; } else lx->col++;
            lx->cur++;
            continue;
        }
        if (*lx->cur == quote) { lx->cur++; lx->col++; break; }
        if (*lx->cur == '\n') { lx->line++; lx->col = 1; } else lx->col++;
        lx->cur++;
    }
    Token t = { quote == '"' ? TK_STR : TK_CHAR, lx->line, lx->col, start, (int)(lx->cur - start), {0} };
    return t;
}

Token lex_next(Lexer* lx) {
    skip_space_comment(lx);
    Token t;
    t.line = lx->line; t.col = lx->col; t.start = lx->cur; t.len = 0; t.text[0] = '\0';

    int c = (unsigned char)*lx->cur;
    if (c == '\0') { t.kind = TK_EOF; t.start = NULL; return t; }

    // 接頭辞つき文字列/文字リテラル: u8"..." u"..." U"..." L"..." u8'c'
    if ((c == 'u' && lx->cur[1] == '8' && (lx->cur[2] == '"' || lx->cur[2] == '\''))
        || ((c == 'u' || c == 'U' || c == 'L') && (lx->cur[1] == '"' || lx->cur[1] == '\''))) {
        int plen = (c == 'u' && lx->cur[1] == '8') ? 2 : 1;
        lx->cur += plen; lx->col += plen;
        int q = (unsigned char)*lx->cur;
        Token st = string_token(lx, q);
        // 接頭辞を含む形に戻す
        st.start -= plen;
        st.len += plen;
        st.line = t.line; st.col = t.col;
        return st;
    }

    if (is_ident_start(c)) {
        const char* start = lx->cur;
        while (is_ident_char((unsigned char)*lx->cur)) { lx->col++; lx->cur++; }
        // GNU の __extension__ は意味を持たないキーワード。宣言子の前などに現れる。
        if ((size_t)(lx->cur - start) == 13 && memcmp(start, "__extension__", 13) == 0) {
            return lex_next(lx);
        }
        t.kind = TK_IDENT; t.len = (int)(lx->cur - start);
        return t;
    }

    if (is_digit(c) || (c == '.' && is_digit((unsigned char)lx->cur[1]))) {
        const char* start = lx->cur;
        bool is_float = false;
        bool seen_sep = false;
        bool hex = c == '0' && (lx->cur[1] == 'x' || lx->cur[1] == 'X');
        bool c23_prefix = false;
        if (hex) {
            lx->cur += 2;
            lx->col += 2;
        }
        if (!hex && c == '0' && (lx->cur[1] == 'o' || lx->cur[1] == 'O' ||
                                 lx->cur[1] == 'b' || lx->cur[1] == 'B')) {
            c23_prefix = true;
            lx->cur += 2;
            lx->col += 2;
            while (is_digit((unsigned char)*lx->cur) || *lx->cur == '_' || *lx->cur == '\'') {
                if (*lx->cur == '\'') { if (!seen_sep) { seen_sep = true; if (!g_lex_c23) diag_error(lx->line, lx->col, "digit separators are only available with -std=c23"); } }
                lx->cur++;
                lx->col++;
            }
        } else {
            while ((hex ? is_hexdigit((unsigned char)*lx->cur) : is_digit((unsigned char)*lx->cur)) ||
                   *lx->cur == '_' || *lx->cur == '\'') {
                if (*lx->cur == '\'') { if (!seen_sep) { seen_sep = true; if (!g_lex_c23) diag_error(lx->line, lx->col, "digit separators are only available with -std=c23"); } }
                lx->cur++;
                lx->col++;
            }
            if (*lx->cur == '.') {
                is_float = true;
                lx->cur++;
                lx->col++;
                while ((hex ? is_hexdigit((unsigned char)*lx->cur) : is_digit((unsigned char)*lx->cur)) ||
                       *lx->cur == '_' || *lx->cur == '\'') {
                    if (*lx->cur == '\'') { if (!seen_sep) { seen_sep = true; if (!g_lex_c23) diag_error(lx->line, lx->col, "digit separators are only available with -std=c23"); } }
                    lx->cur++;
                    lx->col++;
                }
            }
            if (hex ? (*lx->cur == 'p' || *lx->cur == 'P')
                    : (*lx->cur == 'e' || *lx->cur == 'E')) {
                is_float = true;
                lx->cur++;
                lx->col++;
                if (*lx->cur == '+' || *lx->cur == '-') { lx->cur++; lx->col++; }
                while (is_digit((unsigned char)*lx->cur) || *lx->cur == '_' || *lx->cur == '\'') {
                    if (*lx->cur == '\'') { if (!seen_sep) { seen_sep = true; if (!g_lex_c23) diag_error(lx->line, lx->col, "digit separators are only available with -std=c23"); } }
                    lx->cur++;
                    lx->col++;
                }
            }
        }
        if (!g_lex_c23 && c23_prefix && !seen_sep)
            diag_error(lx->line, lx->col, "'%c' integer prefixes are only available with -std=c23",
                       start[1]);
        if (!is_float) {
            const char* suffix = lx->cur;
            bool unsigned_prefix = *suffix == 'u' || *suffix == 'U';
            if (unsigned_prefix) suffix++;
            if ((suffix[0] == 'w' && suffix[1] == 'b') ||
                (suffix[0] == 'W' && suffix[1] == 'B')) {
                if (!g_lex_c23)
                    diag_error(lx->line, lx->col, "'wb' integer suffixes are only available with -std=c23");
                suffix += 2;
                if (!unsigned_prefix && (*suffix == 'u' || *suffix == 'U')) suffix++;
                lx->col += (int)(suffix - lx->cur);
                lx->cur = suffix;
                t.kind = TK_INT;
                t.len = (int)(lx->cur - start);
                return t;
            }
        }
        const char* save = lx->cur; int save_col = lx->col;
        if (*lx->cur == 'u' || *lx->cur == 'U') {
            lx->cur++; lx->col++;
            if (*lx->cur == 'l' || *lx->cur == 'L') { lx->cur++; lx->col++; }
            if (*lx->cur == 'l' || *lx->cur == 'L') { lx->cur++; lx->col++; }
        } else if (*lx->cur == 'l' || *lx->cur == 'L') {
            lx->cur++; lx->col++;
            if (*lx->cur == 'l' || *lx->cur == 'L') { lx->cur++; lx->col++; }
            if (!is_float && (*lx->cur == 'u' || *lx->cur == 'U')) { lx->cur++; lx->col++; }
        } else if (*lx->cur == 'f' || *lx->cur == 'F') {
            is_float = true;
            lx->cur++; lx->col++;
            // C23 の 16bit 浮動小数接尾辞: 1.0f16 / 1.0F16
            if (*lx->cur == '1' && lx->cur[1] == '6') { lx->cur += 2; lx->col += 2; }
            if (*lx->cur == 'i' || *lx->cur == 'I') { lx->cur++; lx->col++; }   // 2.0fi
        } else if (*lx->cur == 'i' || *lx->cur == 'I') {
            is_float = true;
            lx->cur++; lx->col++;
            if (*lx->cur == 'f' || *lx->cur == 'F') { lx->cur++; lx->col++; }   // 2.0if
        } else {
            lx->cur = save; lx->col = save_col;
        }
        t.kind = is_float ? TK_FLOAT : TK_INT;
        t.len = (int)(lx->cur - start);
        return t;
    }

    if (c == '"') return string_token(lx, '"');
    if (c == '\'') return string_token(lx, '\'');

    const char* p_ = punct_long(lx->cur);
    if (p_) {
        int plen = (int)strlen(p_);
        t.kind = TK_PUNCT; t.len = plen;
        lx->cur += plen; lx->col += plen;
        return t;
    }

    // 未知文字も消費(エラーはパーサへ)
    t.kind = TK_PUNCT; t.len = 1;
    lx->cur++; lx->col++;
    return t;
}

int unescape_char(const char* p, int* adv) {
    if (p[1] == '\0') { *adv = 1; return 0; }
    switch (p[1]) {
    case 'n': *adv = 2; return '\n';
    case 't': *adv = 2; return '\t';
    case 'r': *adv = 2; return '\r';
    case 'a': *adv = 2; return '\a';
    case 'b': *adv = 2; return '\b';
    case 'f': *adv = 2; return '\f';
    case 'v': *adv = 2; return '\v';
    case '\\': *adv = 2; return '\\';
    case 39: *adv = 2; return 39;
    case '"': *adv = 2; return '"';
    case '?': *adv = 2; return '?';
    case 'x': {
        unsigned v = 0; int n = 0; int i = 2;
        while ((p[i] >= '0' && p[i] <= '9') || (p[i] >= 'a' && p[i] <= 'f') || (p[i] >= 'A' && p[i] <= 'F')) {
            v = v * 16 + (p[i] <= '9' ? p[i] - '0' : (p[i] <= 'F' ? p[i] - 'A' + 10 : p[i] - 'a' + 10));
            n++; i++;
        }
        *adv = 2 + n;
        return (int)v;
    }
    default:
        if (p[1] >= '0' && p[1] <= '7') {
            int v = 0; int n = 0; int i = 1;
            while (n < 3 && p[i] >= '0' && p[i] <= '7') { v = v * 8 + (p[i] - '0'); n++; i++; }
            *adv = i;
            return (int)v;
        }
        *adv = 2;
        return (unsigned char)p[1];
    }
}

// UTF-8 1 文字を符号位置へ
unsigned decode_utf8(const char* q, int* adv) {
    unsigned char c = (unsigned char)*q;
    if (c < 0x80) { *adv = 1; return c; }
    if ((c & 0xE0) == 0xC0 && (q[1] & 0xC0) == 0x80) { *adv = 2; return ((unsigned)(c & 0x1F) << 6) | (unsigned char)(q[1] & 0x3F); }
    if ((c & 0xF0) == 0xE0 && (q[1] & 0xC0) == 0x80 && (q[2] & 0xC0) == 0x80) { *adv = 3; return ((unsigned)(c & 0x0F) << 12) | ((unsigned char)(q[1] & 0x3F) << 6) | (unsigned char)(q[2] & 0x3F); }
    if ((c & 0xF8) == 0xF0 && (q[1] & 0xC0) == 0x80 && (q[2] & 0xC0) == 0x80 && (q[3] & 0xC0) == 0x80) { *adv = 4; return ((unsigned)(c & 0x07) << 18) | ((unsigned char)(q[1] & 0x3F) << 12) | ((unsigned char)(q[2] & 0x3F) << 6) | (unsigned char)(q[3] & 0x3F); }
    *adv = 1; return c;   // 不正列はそのまま
}

// 数値リテラルの C23 拡張(0b/0o 前置き、' 区切り、wb 接尾辞)を受理するか。
bool g_lex_c23 = true;

bool decode_universal_character(const char* p, const char* end, unsigned* value, int* advance) {
    int digits = p[1] == 'u' ? 4 : 8;
    if (end - p < digits + 2) return false;
    unsigned unit = 0;
    for (int i = 2; i < digits + 2; i++) {
        unsigned c = (unsigned char)p[i];
        if (!is_hexdigit(c)) return false;
        unsigned digit = c <= '9' ? c - '0' : (c | 32) - 'a' + 10;
        unit = unit * 16 + digit;
    }
    if (unit > 0x10ffff || (unit >= 0xd800 && unit <= 0xdfff)) return false;
    *value = unit;
    *advance = digits + 2;
    return true;
}

// Decode the Linux execution character sets (UTF-8 and Unicode code units).
bool decode_character_constant(const char* text, int len, int64_t* value, bool* uns) {
    int prefix = 0;
    *uns = false;
    if (len >= 4 && (text[0] == 'L' || text[0] == 'u' || text[0] == 'U')) {
        prefix = text[0] == 'u' && text[1] == '8' ? 2 : 1;
        *uns = text[0] != 'L';
    }
    if (len - prefix < 3 || text[prefix] != '\'' || text[len - 1] != '\'') return false;
    const char* p = text + prefix + 1;
    const char* end = text + len - 1;
    unsigned result = 0;
    int count = 0;
    while (p < end) {
        int advance = 1;
        unsigned unit;
        if (*p == '\n' || *p == '\r') return false;
        if (*p == '\\') {
            if (p + 1 >= end) return false;
            if (p[1] == 'u' || p[1] == 'U') {
                if (!decode_universal_character(p, end, &unit, &advance) ||
                    (prefix == 2 && unit > 127U)) return false;
            } else {
                if (p[1] == 'x') {
                    if (p + 2 >= end || !is_hexdigit((unsigned char)p[2])) return false;
                } else if ((p[1] < '0' || p[1] > '7') && !strchr("ntrabfv\\'\"?", p[1])) {
                    return false;
                }
                unit = (unsigned)unescape_char(p, &advance);
            }
        } else {
            unit = decode_utf8(p, &advance);
            if (prefix == 2 && unit > 127U) return false;
        }
        if (advance > end - p) return false;
        if (prefix) {
            unsigned max = prefix == 2 ? 255U : text[0] == 'u' ? 65535U : 0xffffffffU;
            if (count || unit > max) return false;
            result = unit;
        } else {
            if (unit > 255U) return false;
            result = (result << 8) | unit;
        }
        count++;
        p += advance;
    }
    *value = *uns ? (int64_t)result : (int64_t)(int32_t)result;
    if (!prefix && count == 1) *value = (int64_t)(signed char)result;
    return count != 0;
}
