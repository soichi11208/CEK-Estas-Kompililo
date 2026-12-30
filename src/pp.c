#define _XOPEN_SOURCE 700

#include "pp.h"
#include "ast.h"
#include "lex.h"
#include "diag.h"
#include <ctype.h>
#include <stdarg.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <unistd.h>
#include <limits.h>
#include <errno.h>
#include <time.h>
#include <sys/stat.h>

#define PP_MAX_MACROS 1024
#define PP_MAX_INCLUDE_DEPTH 64
#define PP_MAX_CONDS 256
#define PP_MAX_VISITED 512
#define EXPAND_MAX_DEPTH 48
#define PP_EXPR_BUF (16 * 1024)


typedef struct {
    char* text;
    size_t len;
    size_t cap;
} Buf;

static void buf_init(Buf* b) { b->text = NULL; b->len = 0; b->cap = 0; }

static void buf_ensure(Buf* b, size_t extra) {
    if (b->len + extra + 2 > b->cap) {
        size_t nc = b->cap ? b->cap * 2 : 4096;
        while (nc < b->len + extra + 2) nc *= 2;
        b->text = xrealloc(b->text, nc);
        b->cap = nc;
    }
}

static void buf_putc_slow(Buf* b, int c) {
    buf_ensure(b, 2);
    b->text[b->len++] = (char)c;
    b->text[b->len] = '\0';
}

#define buf_putc(b, c) do { \
    Buf* _buf_putc_b = (b); \
    int _buf_putc_c = (c); \
    if (_buf_putc_b->len + 1 < _buf_putc_b->cap) { \
        _buf_putc_b->text[_buf_putc_b->len++] = (char)_buf_putc_c; \
        _buf_putc_b->text[_buf_putc_b->len] = '\0'; \
    } else { \
        buf_putc_slow(_buf_putc_b, _buf_putc_c); \
    } \
} while (0)

static void buf_putn(Buf* b, const char* s, size_t n) {
    if (n == 0) return;
    buf_ensure(b, n + 2);
    memcpy(b->text + b->len, s, n);
    b->len += n;
    b->text[b->len] = '\0';
}

static void buf_puts(Buf* b, const char* s) { if (!s) return; buf_putn(b, s, strlen(s)); }


typedef struct {
    char name[MAX_IDENT];
    bool is_function;
    bool expanding;
    char* args;   // comma-joined parameter names (function-like), NULL otherwise
    char* body;   // replacement text
    int line;
} PpMacro;

static PpMacro* g_macros;
static int g_macros_cap;
static int g_n_macros;
#define PP_MACRO_HASH_SZ 8192
static int g_macro_hash[PP_MACRO_HASH_SZ];
static int g_pch_macro_start;
static const char* g_source_file;
static long long g_source_line;
static bool g_c23_mode;
static int g_win64;

void pp_set_win64(int on) { g_win64 = on; }

static uint32_t pp_hash_str(const char* s, size_t len) {
    uint32_t h = 2166136261u;
    for (size_t i = 0; i < len; i++) {
        h ^= (unsigned char)s[i];
        h *= 16777619u;
    }
    return h;
}

static void macro_hash_reset(void) {
    for (int i = 0; i < PP_MACRO_HASH_SZ; i++) g_macro_hash[i] = -1;
}

static PpMacro* macro_lookup(const char* name, size_t len) {
    if (!name || len == 0 || len >= MAX_IDENT) return NULL;
    uint32_t mask = PP_MACRO_HASH_SZ - 1;
    uint32_t idx = pp_hash_str(name, len) & mask;
    for (int probe = 0; probe < PP_MACRO_HASH_SZ; probe++) {
        int slot = g_macro_hash[idx];
        if (slot == -1) return NULL;
        if (slot >= 0 && g_macros[slot].name[0] != '\0' &&
            strlen(g_macros[slot].name) == len &&
            memcmp(g_macros[slot].name, name, len) == 0)
            return &g_macros[slot];
        idx = (idx + 1) & mask;
    }
    return NULL;
}

static bool macro_defined(const char* name) {
    return strcmp(name, "__LINE__") == 0 || strcmp(name, "__FILE__") == 0 ||
           macro_lookup(name, strlen(name)) != NULL;
}

static void macro_undef(const char* name) {
    size_t len = strlen(name);
    if (len == 0 || len >= MAX_IDENT) return;
    uint32_t mask = PP_MACRO_HASH_SZ - 1;
    uint32_t idx = pp_hash_str(name, len) & mask;
    for (int probe = 0; probe < PP_MACRO_HASH_SZ; probe++) {
        int slot = g_macro_hash[idx];
        if (slot == -1) return;
        if (slot >= 0 && g_macros[slot].name[0] != '\0' &&
            strcmp(g_macros[slot].name, name) == 0) {
            free(g_macros[slot].args);
            free(g_macros[slot].body);
            g_macros[slot].args = NULL;
            g_macros[slot].body = NULL;
            g_macros[slot].name[0] = '\0';
            g_macro_hash[idx] = -2;
            return;
        }
        idx = (idx + 1) & mask;
    }
}

static void macro_insert_raw(const char* name, bool is_function, char* args, char* body, int line) {
    macro_undef(name);
    if (g_n_macros >= g_macros_cap) {   // マクロ表は必要に応じて拡張する
        int cap = g_macros_cap ? g_macros_cap * 2 : PP_MAX_MACROS;
        g_macros = xrealloc(g_macros, sizeof(PpMacro) * (size_t)cap);
        memset(g_macros + g_macros_cap, 0, sizeof(PpMacro) * (size_t)(cap - g_macros_cap));
        g_macros_cap = cap;
    }
    int slot = g_n_macros++;
    PpMacro* m = &g_macros[slot];
    memset(m, 0, sizeof(*m));
    snprintf(m->name, sizeof(m->name), "%s", name);
    m->is_function = is_function;
    m->args = args;
    m->body = body;
    m->line = line;
    size_t len = strlen(m->name);
    uint32_t mask = PP_MACRO_HASH_SZ - 1;
    uint32_t idx = pp_hash_str(m->name, len) & mask;
    while (g_macro_hash[idx] >= 0) idx = (idx + 1) & mask;
    g_macro_hash[idx] = slot;
}

static void macro_define(const char* name, bool is_function, char* args, char* body, int line) {
    // オブジェクト形式マクロは定義内の自己参照に展開禁止の印を付ける。
    if (!is_function && body && strstr(body, name)) {
        size_t nlen = strlen(name);
        Buf nb; buf_init(&nb);
        const char* q = body;
        while (*q) {
            int word_start = (isalpha((unsigned char)*q) || *q == '_') &&
                             (q == body || !(isalnum((unsigned char)q[-1]) || q[-1] == '_'));
            if (word_start && strncmp(q, name, nlen) == 0 &&
                !(isalnum((unsigned char)q[nlen]) || q[nlen] == '_')) {
                buf_putc(&nb, '\x01');
                buf_putn(&nb, q, nlen);
                q += nlen;
                continue;
            }
            buf_putc(&nb, *q++);
        }
        if (nb.text && strchr(nb.text, '\x01')) { free(body); body = nb.text; }
        else free(nb.text);
    }
    macro_insert_raw(name, is_function, args, body, line);
}


static const char* skip_ws_comment(const char* p) {
    for (;;) {
        while (isspace((unsigned char)*p)) p++;
        if (p[0] == '/' && p[1] == '/') { while (*p && *p != '\n') p++; continue; }
        if (p[0] == '/' && p[1] == '*') {
            p += 2;
            while (*p && !(*p == '*' && p[1] == '/')) p++;
            if (*p == '*' && p[1] == '/') p += 2;
            continue;
        }
        break;
    }
    return p;
}

// Keep preprocessing numbers intact before interpreting identifiers or quotes.
static const char* pp_number_end(const char* p) {
    if (!isdigit((unsigned char)*p) &&
        !(*p == '.' && isdigit((unsigned char)p[1]))) return p;
    const char* q = p + 1;
    while (*q) {
        if (isalnum((unsigned char)*q) || *q == '_' || *q == '.') {
            q++;
        } else if (*q == '\'' && (isalnum((unsigned char)q[1]) || q[1] == '_')) {
            q += 2;
        } else if ((*q == '+' || *q == '-') &&
                   (q[-1] == 'e' || q[-1] == 'E' || q[-1] == 'p' || q[-1] == 'P')) {
            q++;
        } else {
            break;
        }
    }
    return q;
}

static const char* pp_literal_quote(const char* p) {
    if (p[0] == 'u' && p[1] == '8' && (p[2] == '"' || p[2] == '\'')) return p + 2;
    if ((p[0] == 'u' || p[0] == 'U' || p[0] == 'L') &&
        (p[1] == '"' || p[1] == '\'')) return p + 1;
    if (*p == '"' || *p == '\'') return p;
    return NULL;
}

// Copy a string/char literal verbatim (p points at the quote char).
static const char* copy_literal(Buf* out, const char* p) {
    char quote = *p++;
    buf_putc(out, quote);
    while (*p) {
        if (*p == '\\' && p[1]) { buf_putc(out, *p++); buf_putc(out, *p++); continue; }
        if (*p == quote) { buf_putc(out, *p++); return p; }
        buf_putc(out, *p++);
    }
    return p;
}

// Find the balanced closing paren matching the one at p (p points at '(').
static const char* find_close_paren(const char* p) {
    int depth = 0;
    bool in_str = false, in_char = false;
    for (const char* q = p; *q; q++) {
        if (in_str) {
            if (*q == '\\') { q++; continue; }
            if (*q == '"') in_str = false;
            continue;
        }
        if (in_char) {
            if (*q == '\\') { q++; continue; }
            if (*q == '\'') in_char = false;
            continue;
        }
        const char* number_end = pp_number_end(q);
        if (number_end != q) { q = number_end - 1; continue; }
        if (*q == '"') { in_str = true; continue; }
        if (*q == '\'') { in_char = true; continue; }
        if (*q == '/' && q[1] == '/') { while (*q && *q != '\n') q++; continue; }
        if (*q == '/' && q[1] == '*') {
            q += 2;
            while (*q && !(*q == '*' && q[1] == '/')) q++;
            if (*q == '*' && q[1] == '/') q++;
            continue;
        }
        if (*q == '(') depth++;
        else if (*q == ')') { depth--; if (depth == 0) return q; }
    }
    return NULL;
}

// Split a string on top-level commas; entries are heap-allocated (caller frees).
static int split_top_level(const char* s, const char** out, int cap, size_t* offsets) {
    int n = 0;
    int depth = 0;
    bool in_str = false, in_char = false;
    size_t start = 0;
    for (size_t i = 0; s[i]; i++) {
        if (in_str) {
            if (s[i] == '\\') { i++; continue; }
            if (s[i] == '"') in_str = false;
            continue;
        }
        if (in_char) {
            if (s[i] == '\\') { i++; continue; }
            if (s[i] == '\'') in_char = false;
            continue;
        }
        const char* number_end = pp_number_end(s + i);
        if (number_end != s + i) { i = number_end - s - 1; continue; }
        if (s[i] == '"') { in_str = true; continue; }
        if (s[i] == '\'') { in_char = true; continue; }
        if (s[i] == '/' && s[i + 1] == '/') { while (s[i] && s[i] != '\n') i++; continue; }
        if (s[i] == '/' && s[i + 1] == '*') {
            i += 2;
            while (s[i] && !(s[i] == '*' && s[i + 1] == '/')) i++;
            if (s[i]) i++;
            continue;
        }
        if (s[i] == '(' || s[i] == '[' || s[i] == '{') depth++;
        else if (s[i] == ')' || s[i] == ']' || s[i] == '}') depth--;
        else if (s[i] == ',' && depth == 0) {
            size_t len = i - start;
            char* tmp = xmalloc(len + 1);
            memcpy(tmp, s + start, len); tmp[len] = '\0';
            const char* t = tmp;
            while (*t == ' ' || *t == '\t' || *t == '\r' || *t == '\n') t++;
            size_t tl = strlen(t);
            while (tl > 0 && (t[tl - 1] == ' ' || t[tl - 1] == '\t' || t[tl - 1] == '\r' || t[tl - 1] == '\n')) tl--;
            char* trimmed = xmalloc(tl + 1);
            memcpy(trimmed, t, tl); trimmed[tl] = '\0';
            if (n < cap) {
                if (offsets) offsets[n] = start + (size_t)(t - tmp);
                out[n++] = trimmed;
            } else free(trimmed);
            free(tmp);
            start = i + 1;
        }
    }
    size_t len = strlen(s + start);
    char* tmp = xmalloc(len + 1);
    memcpy(tmp, s + start, len); tmp[len] = '\0';
    const char* t = tmp;
    while (*t == ' ' || *t == '\t' || *t == '\r' || *t == '\n') t++;
    size_t tl = strlen(t);
    while (tl > 0 && (t[tl - 1] == ' ' || t[tl - 1] == '\t' || t[tl - 1] == '\r' || t[tl - 1] == '\n')) tl--;
    char* trimmed = xmalloc(tl + 1);
    memcpy(trimmed, t, tl); trimmed[tl] = '\0';
    if (n < cap) {
        if (offsets) offsets[n] = start + (size_t)(t - tmp);
        out[n++] = trimmed;
    } else free(trimmed);
    free(tmp);
    return n;
}

static void stringify_argument(Buf* out, const char* arg) {
    const char* p = skip_ws_comment(arg);
    buf_putc(out, '"');
    while (*p) {
        if (isspace((unsigned char)*p)) {
            p = skip_ws_comment(p);
            if (*p) buf_putc(out, ' ');
            continue;
        }
        const char* number = pp_number_end(p);
        if (number != p) {
            buf_putn(out, p, number - p);
            p = number;
            continue;
        }
        if (*p == '"' || *p == '\'') {
            char quote = *p;
            if (quote == '"') buf_putc(out, '\\');
            buf_putc(out, *p++);
            while (*p) {
                char c = *p++;
                if (c == '"' || c == '\\') buf_putc(out, '\\');
                buf_putc(out, c);
                if (c == quote) break;
                if (c == '\\' && *p) {
                    if (*p == '"' || *p == '\\') buf_putc(out, '\\');
                    buf_putc(out, *p++);
                }
            }
            continue;
        }
        buf_putc(out, *p++);
    }
    buf_putc(out, '"');
}

// 引数は文字列化・トークン連結に使う場合を除き、展開してから代入する。
static void substitute_args(Buf* out, const char* body, const char** params, int n_params,
                           const char** args, const char** expanded_args, int n_args) {
    int variadic_idx = -1;
    for (int i = 0; i < n_params; i++) {
        if (strcmp(params[i], "...") == 0 || strcmp(params[i], "__VA_ARGS__") == 0)
            variadic_idx = i;
    }
    const char* p = body;
    bool after_paste = false;
    while (*p) {
        bool paste_left = after_paste;
        after_paste = false;
        if (p[0] == '/' && p[1] == '/') { while (*p && *p != '\n') p++; continue; }
        if (p[0] == '/' && p[1] == '*') {
            p += 2;
            while (*p && !(p[0] == '*' && p[1] == '/')) p++;
            if (p[0] == '*' && p[1] == '/') p += 2;
            continue;
        }
        const char* number_end = pp_number_end(p);
        if (number_end != p) {
            buf_putn(out, p, number_end - p);
            p = number_end;
            continue;
        }
        const char* quote = pp_literal_quote(p);
        if (quote) {
            buf_putn(out, p, quote - p);
            p = copy_literal(out, quote);
            continue;
        }
        if (p[0] == '#' && p[1] == '#') {
            while (out->len > 0 && (out->text[out->len - 1] == ' ' || out->text[out->len - 1] == '\t')) out->len--;
            if (out->text) out->text[out->len] = '\0';
            p += 2;
            while (*p == ' ' || *p == '\t') p++;
            after_paste = true;
            continue;
        }
        if (p[0] == '#' && p[1] != '#') {
            const char* r = p + 1;
            while (*r == ' ' || *r == '\t') r++;
            const char* q0 = r;
            if (isalpha((unsigned char)*r) || *r == '_') {
                while (isalnum((unsigned char)*r) || *r == '_') r++;
                size_t len = (size_t)(r - q0);
                for (int i = 0; i < n_params; i++) {
                    if ((size_t)strlen(params[i]) == len && memcmp(params[i], q0, len) == 0) {
                        const char* arg = (i < n_args) ? args[i] : "";
                        stringify_argument(out, arg);
                        p = r;
                        goto next_char;
                    }
                }
            }
        }
        if (strncmp(p, "__VA_OPT__", 10) == 0 && (p[10] == '(' )) {
            const char* r = p + 10;
            if (*r == '(') {
                int depth = 0;
                const char* body = r + 1;
                const char* q = body;
                while (*q) {
                    if (*q == '(') depth++;
                    else if (*q == ')') { if (depth == 0) break; depth--; }
                    q++;
                }
                bool has = variadic_idx >= 0 &&
                    (n_args > variadic_idx + 1 ||
                     (n_args > variadic_idx && *skip_ws_comment(expanded_args[variadic_idx])));
                if (has) {
                    char* inner = strndup(body, (size_t)(q - body));
                    substitute_args(out, inner, params, n_params, args, expanded_args, n_args);
                    free(inner);
                }
                p = (*q == ')') ? q + 1 : q;
                continue;
            }
        }
        if (isalpha((unsigned char)*p) || *p == '_') {
            const char* start = p;
            while (isalnum((unsigned char)*p) || *p == '_') p++;
            size_t len = (size_t)(p - start);
            const char* next = skip_ws_comment(p);
            bool paste_right = next[0] == '#' && next[1] == '#';
            const char** values = paste_left || paste_right ? args : expanded_args;
            if (len == 11 && memcmp(start, "__VA_ARGS__", 11) == 0 && variadic_idx >= 0) {
                for (int i = variadic_idx; i < n_args; i++) {
                    if (i > variadic_idx) buf_puts(out, ", ");
                    buf_puts(out, values[i]);
                }
                continue;
            }
            bool found = false;
            for (int i = 0; i < n_params; i++) {
                if (strlen(params[i]) == len && memcmp(params[i], start, len) == 0) {
                    if (i < n_args) buf_puts(out, values[i]);
                    found = true;
                    break;
                }
            }
            if (!found) buf_putn(out, start, len);
            continue;
        }
        buf_putc(out, *p++);
        next_char: ;
    }
}

typedef struct {
    const char* text;
    const int* physical;
    long long offset;
    long long base_line;
    const char* cached_pos;
    long long cached_line;
} ExpansionLines;

static long long expansion_line(ExpansionLines* lines, const char* position) {
    if (lines->physical) return lines->offset + lines->physical[position - lines->text];
    if (!lines->cached_pos || position < lines->cached_pos) {
        lines->cached_pos = lines->text;
        lines->cached_line = lines->base_line;
    }
    const char* p = lines->cached_pos;
    long long ln = lines->cached_line;
    while (p < position) {
        if (*p == '\n') ln++;
        p++;
    }
    lines->cached_pos = p;
    lines->cached_line = ln;
    return lines->offset + ln;
}

// Replacement text is rescanned with access to the input that follows it.
typedef struct ExpansionTail {
    const char** cursor;
    struct ExpansionTail* next;
    const char* text;
    const char* origin;
} ExpansionTail;

static char* read_macro_arguments(ExpansionTail* owner, const char** origin,
                                  const char** closing_origin) {
    while (owner && !*skip_ws_comment(*owner->cursor)) owner = owner->next;
    const char* open = owner ? skip_ws_comment(*owner->cursor) : NULL;
    if (!open || *open != '(') return NULL;
    const char* close = find_close_paren(open);
    if (close) {
        if (owner->origin) {
            *origin = owner->origin + (open + 1 - owner->text);
            *closing_origin = owner->origin + (close - owner->text);
        }
        *owner->cursor = close + 1;
        return strndup(open + 1, close - open - 1);
    }
    if (!owner->next) return NULL;

    Buf joined;
    buf_init(&joined);
    buf_puts(&joined, open);
    for (ExpansionTail* rest = owner->next; rest; rest = rest->next) {
        size_t begin = joined.len + 1;
        buf_putc(&joined, ' ');
        buf_puts(&joined, *rest->cursor);
        close = find_close_paren(joined.text);
        if (close) {
            char* args = strndup(joined.text + 1, close - joined.text - 1);
            for (; owner != rest; owner = owner->next)
                *owner->cursor += strlen(*owner->cursor);
            size_t consumed = (size_t)(close - joined.text) - begin;
            if (rest->origin)
                *closing_origin = rest->origin + (*rest->cursor - rest->text) + consumed;
            *rest->cursor += consumed + 1;
            free(joined.text);
            return args;
        }
    }
    free(joined.text);
    return NULL;
}

static void expand_into(Buf* out, const char* src, int depth, ExpansionTail* tail,
                        ExpansionLines* lines, const char* origin);

static void expand_into(Buf* out, const char* src, int depth, ExpansionTail* tail,
                        ExpansionLines* lines, const char* origin) {
    if (depth <= 0 || !src) { if (src) buf_puts(out, src); return; }
    const char* p = src;
    while (*p) {
        unsigned char ch = (unsigned char)*p;
        if (ch == '/' && p[1] == '/') { while (*p && *p != '\n') p++; continue; }
        if (ch == '/' && p[1] == '*') { p += 2; while (*p && !(p[0] == '*' && p[1] == '/')) p++; if (p[0] == '*' && p[1] == '/') p += 2; continue; }
        if ((ch >= '0' && ch <= '9') || (ch == '.' && p[1] >= '0' && p[1] <= '9')) {
            const char* number_end = pp_number_end(p);
            if (number_end != p) {
                buf_putn(out, p, number_end - p);
                p = number_end;
                continue;
            }
        }
        if (ch == '"' || ch == '\'' ||
            ((ch == 'u' || ch == 'U' || ch == 'L') &&
             (p[1] == '"' || p[1] == '\'' || (ch == 'u' && p[1] == '8' && (p[2] == '"' || p[2] == '\''))))) {
            const char* quote = pp_literal_quote(p);
            if (quote) {
                buf_putn(out, p, quote - p);
                p = copy_literal(out, quote);
                continue;
            }
        }
        if ((ch >= 'a' && ch <= 'z') || (ch >= 'A' && ch <= 'Z') || ch == '_' || ch == '\x01') {
            const char* s = p;
            if (*p == '\x01') p++;
            for (;;) {
                unsigned char c2 = (unsigned char)*p;
                if ((c2 >= 'a' && c2 <= 'z') || (c2 >= 'A' && c2 <= 'Z') ||
                    (c2 >= '0' && c2 <= '9') || c2 == '_') p++;
                else break;
            }
            size_t len = (size_t)(p - s);
            if (len == 8 && s[0] == '_' && s[1] == '_') {
                if (memcmp(s, "__LINE__", 8) == 0) {
                    if (origin) g_source_line = expansion_line(lines, origin + (s - src));
                    char line[32];
                    snprintf(line, sizeof(line), "%lld", g_source_line);
                    buf_puts(out, line);
                    continue;
                }
                if (memcmp(s, "__FILE__", 8) == 0) {
                    buf_puts(out, g_source_file);
                    continue;
                }
            }
            PpMacro* m = macro_lookup(s, len);
            if (m && !m->expanding) {
                if (origin) g_source_line = expansion_line(lines, origin + (s - src));
                long long invocation_line = g_source_line;
                ExpansionTail following = { &p, tail, src, origin };
                if (m->is_function) {
                    const char* argument_origin = NULL;
                    const char* closing_origin = NULL;
                    char* arguments = read_macro_arguments(&following, &argument_origin, &closing_origin);
                    if (!arguments) {
                        buf_putn(out, s, len);
                        continue;
                    }
                    const char* args[32] = {0};
                    const char* expanded[32] = {0};
                    const char* params[32] = {0};
                    size_t offsets[32] = {0};
                    int n_args = split_top_level(arguments, args, 32, offsets);
                    int n_params = m->args ? split_top_level(m->args, params, 32, NULL) : 0;
                    for (int i = 0; i < n_args; i++) {
                        Buf arg;
                        buf_init(&arg);
                        g_source_line = invocation_line;
                        const char* arg_start = argument_origin ? argument_origin + offsets[i] : NULL;
                        expand_into(&arg, args[i], depth - 1, NULL, lines, arg_start);
                        expanded[i] = arg.text ? arg.text : strdup("");
                    }
                    Buf replacement;
                    buf_init(&replacement);
                    substitute_args(&replacement, m->body, params, n_params, args, expanded, n_args);
                    g_source_line = closing_origin ? expansion_line(lines, closing_origin) : invocation_line;
                    m->expanding = true;
                    buf_putc(out, ' ');
                    expand_into(out, replacement.text, depth - 1, &following, lines, NULL);
                    buf_putc(out, ' ');
                    m->expanding = false;
                    free(replacement.text);
                    for (int i = 0; i < n_args; i++) {
                        free((char*)args[i]);
                        free((char*)expanded[i]);
                    }
                    for (int i = 0; i < n_params; i++) free((char*)params[i]);
                    free(arguments);
                } else {
                    m->expanding = true;
                    buf_putc(out, ' ');
                    expand_into(out, m->body, depth - 1, &following, lines, NULL);
                    buf_putc(out, ' ');
                    m->expanding = false;
                }
                g_source_line = origin ? expansion_line(lines, origin + (p - src)) : invocation_line;
                continue;
            }
            buf_putn(out, s, len);
            continue;
        }
        const char* run = p++;
        for (;;) {
            unsigned char c2 = (unsigned char)*p;
            if (!c2 || (c2 >= 'a' && c2 <= 'z') || (c2 >= 'A' && c2 <= 'Z') ||
                (c2 >= '0' && c2 <= '9') || c2 == '_' || c2 == '/' || c2 == '"' ||
                c2 == '\'' || c2 == '.' || c2 == '\x01') break;
            p++;
        }
        buf_putn(out, run, (size_t)(p - run));
    }
}

static char* expand_string(const char* s, int depth) {
    Buf out; buf_init(&out);
    expand_into(&out, s, depth, NULL, NULL, NULL);
    return out.text ? out.text : strdup("");
}


typedef enum { ET_NUM, ET_CHAR, ET_IDENT, ET_PUNCT } ETokKind;
typedef struct {
    ETokKind kind;
    char text[64];
    int len;
} ETok;

static const char* const k_punct[] = {
    "<<=", ">>=", "==", "!=", "<=", ">=", "&&", "||", "<<", ">>", "+=",
    "-=", "*=", "/=", "%=", "&=", "|=", "^=", "!", "<", ">", "&", "|", "^",
    "~", "+", "-", "*", "/", "%", "(", ")", "?", ":"
};

static int e_tokenize(const char* s, ETok* toks, int max) {
    int n = 0;
    const char* p = s;
    while (*p && n < max) {
        if (*p == ' ' || *p == '\t' || *p == '\r' || *p == '\n') { p++; continue; }
        const char* end = pp_number_end(p);
        if (end != p) {
            size_t len = (size_t)(end - p);
            if (len >= sizeof(toks[n].text)) return -1;
            toks[n].kind = ET_NUM;
            memcpy(toks[n].text, p, len);
            toks[n].text[len] = '\0';
            toks[n++].len = (int)len;
            p = end;
            continue;
        }
        const char* quote = pp_literal_quote(p);
        if (quote && *quote == '\'') {
            Lexer lexer;
            lex_init(&lexer, p);
            Token token = lex_next(&lexer);
            if (token.kind != TK_CHAR || token.len >= (int)sizeof(toks[n].text)) return -1;
            toks[n].kind = ET_CHAR;
            memcpy(toks[n].text, p, token.len);
            toks[n].text[token.len] = '\0';
            toks[n++].len = token.len;
            p += token.len;
            continue;
        }
        if (isalpha((unsigned char)*p) || *p == '_') {
            const char* start = p;
            while (isalnum((unsigned char)*p) || *p == '_') p++;
            size_t len = (size_t)(p - start);
            if (len >= sizeof(toks[n].text)) return -1;
            toks[n].kind = ET_IDENT;
            memcpy(toks[n].text, start, len);
            toks[n].text[len] = '\0';
            toks[n].len = (int)len;
            n++;
            continue;
        }
        bool matched = false;
        for (size_t i = 0; i < sizeof(k_punct) / sizeof(k_punct[0]); i++) {
            size_t plen = strlen(k_punct[i]);
            if (strncmp(p, k_punct[i], plen) == 0) {
                toks[n].kind = ET_PUNCT;
                memcpy(toks[n].text, k_punct[i], plen);
                toks[n].len = (int)plen;
                p += plen;
                n++;
                matched = true;
                break;
            }
        }
        if (matched) continue;
        return -1;
    }
    return *p ? -1 : n;
}

typedef struct {
    ETok* toks;
    int n;
    int pos;
    bool unevaluated;
    bool is_unsigned;
} EParser;

static const ETok* ecur(EParser* p) { return p->pos < p->n ? &p->toks[p->pos] : NULL; }
static const ETok* epick(EParser* p) { return p->pos < p->n ? &p->toks[p->pos++] : NULL; }

static bool echeck_punct(EParser* p, const char* s) {
    const ETok* t = ecur(p);
    if (!t || t->kind != ET_PUNCT) return false;
    size_t len = strlen(s);
    return (size_t)t->len == len && memcmp(t->text, s, len) == 0;
}

static bool eaccept_punct(EParser* p, const char* s) {
    if (echeck_punct(p, s)) { p->pos++; return true; }
    return false;
}

static bool echeck_ident(EParser* p, const char* s) {
    const ETok* t = ecur(p);
    if (!t || t->kind != ET_IDENT) return false;
    return (size_t)t->len == strlen(s) && memcmp(t->text, s, strlen(s)) == 0;
}

static long long e_eval_primary(EParser* p, bool* ok);
static long long e_parse_unary(EParser* p, bool* ok);
static long long e_parse_multiplicative(EParser* p, bool* ok);
static long long e_parse_additive(EParser* p, bool* ok);
static long long e_parse_shift(EParser* p, bool* ok);
static long long e_parse_relational(EParser* p, bool* ok);
static long long e_parse_equality(EParser* p, bool* ok);
static long long e_parse_bitand(EParser* p, bool* ok);
static long long e_parse_bitxor(EParser* p, bool* ok);
static long long e_parse_bitor(EParser* p, bool* ok);
static long long e_parse_logand(EParser* p, bool* ok);
static long long e_parse_logor(EParser* p, bool* ok);
static long long e_parse_ternary(EParser* p, bool* ok);

static long long e_eval_number(EParser* p, const char* text, int len, bool* ok) {
    char spelling[65];
    int length = 0;
    for (int i = 0; i < len; i++) {
        if (text[i] != '_' && text[i] != '\'') spelling[length++] = text[i];
    }
    spelling[length] = '\0';
    int base = spelling[0] == '0' ? 8 : 10;
    const char* digits = spelling;
    if (base == 8) {
        if (spelling[1] == 'x' || spelling[1] == 'X') { base = 16; digits += 2; }
        else if (spelling[1] == 'b' || spelling[1] == 'B') { base = 2; digits += 2; }
        else if (spelling[1] == 'o' || spelling[1] == 'O') digits += 2;
    }
    errno = 0;
    char* suffix = NULL;
    unsigned long long value = strtoull(digits, &suffix, base);
    bool valid = suffix != digits && errno != ERANGE;
    bool uns = *suffix == 'u' || *suffix == 'U';
    if (uns) suffix++;
    bool bit_precise = g_c23_mode &&
        ((suffix[0] == 'w' && suffix[1] == 'b') || (suffix[0] == 'W' && suffix[1] == 'B'));
    if (bit_precise) suffix += 2;
    else if (*suffix == 'l' || *suffix == 'L') {
        char letter = *suffix++;
        if (*suffix == letter) suffix++;
    }
    if (!uns && (*suffix == 'u' || *suffix == 'U')) {
        uns = true;
        suffix++;
    }
    if (*suffix || !valid || (!uns && (base == 10 || bit_precise) && value > LLONG_MAX)) {
        *ok = false;
        return 0;
    }
    p->is_unsigned = uns || value > LLONG_MAX;
    return (long long)value;
}

static long long e_eval_primary(EParser* p, bool* ok) {
    p->is_unsigned = false;
    const ETok* t = ecur(p);
    if (!t) { *ok = false; return 0; }
    if (t->kind == ET_NUM) {
        epick(p);
        bool ok2 = true;
        long long v = e_eval_number(p, t->text, t->len, &ok2);
        if (!ok2) { *ok = false; return 0; }
        return v;
    }
    if (t->kind == ET_CHAR) {
        epick(p);
        int64_t value = 0;
        if (!decode_character_constant(t->text, t->len, &value, &p->is_unsigned)) *ok = false;
        return (long long)value;
    }
    if (t->kind == ET_IDENT) {
        if (strcmp(t->text, "defined") == 0) {
            epick(p);
            bool has_paren = false;
            if (echeck_punct(p, "(")) { p->pos++; has_paren = true; }
            const ETok* id = ecur(p);
            if (!id || id->kind != ET_IDENT) { *ok = false; return 0; }
            char name[MAX_IDENT];
            int len = id->len < (int)sizeof(name) - 1 ? id->len : (int)sizeof(name) - 1;
            memcpy(name, id->text, len); name[len] = '\0';
            epick(p);
            if (has_paren && !eaccept_punct(p, ")")) { *ok = false; return 0; }
            return macro_defined(name) ? 1 : 0;
        }
        epick(p);
        return g_c23_mode && strcmp(t->text, "true") == 0;
    }
    if (eaccept_punct(p, "(")) {
        long long v = e_parse_ternary(p, ok);
        if (!eaccept_punct(p, ")")) { *ok = false; return 0; }
        return v;
    }
    *ok = false;
    return 0;
}

static long long e_parse_unary(EParser* p, bool* ok) {
    if (echeck_punct(p, "!")) { epick(p); long long v = e_parse_unary(p, ok); p->is_unsigned = false; return v == 0 ? 1 : 0; }
    if (echeck_punct(p, "~")) { epick(p); return ~e_parse_unary(p, ok); }
    if (echeck_punct(p, "-")) { epick(p); return (long long)(0ULL - (unsigned long long)e_parse_unary(p, ok)); }
    if (echeck_punct(p, "+")) { epick(p); return e_parse_unary(p, ok); }
    return e_eval_primary(p, ok);
}

static long long pp_fold(EParser* p, Op op, long long left, long long right,
                         bool is_unsigned, bool* ok) {
    p->is_unsigned = is_unsigned && !(op >= OP_LT && op <= OP_NE);
    if (p->unevaluated) return 0;
    Type ut = {0};
    ut.kind = T_ULLONG;
    ut.size = 8;
    int64_t result;
    if (!fold_integer_binary(op, is_unsigned ? &ut : NULL, left, right, &result)) {
        *ok = false;
        return 0;
    }
    return (long long)result;
}

static long long e_parse_multiplicative(EParser* p, bool* ok) {
    long long left = e_parse_unary(p, ok);
    for (;;) {
        Op op;
        if (eaccept_punct(p, "*")) op = OP_MUL;
        else if (eaccept_punct(p, "/")) op = OP_DIV;
        else if (eaccept_punct(p, "%")) op = OP_MOD;
        else return left;
        bool left_unsigned = p->is_unsigned;
        long long right = e_parse_unary(p, ok);
        left = pp_fold(p, op, left, right, p->is_unsigned || left_unsigned, ok);
    }
}

static long long e_parse_additive(EParser* p, bool* ok) {
    long long left = e_parse_multiplicative(p, ok);
    for (;;) {
        Op op;
        if (eaccept_punct(p, "+")) op = OP_ADD;
        else if (eaccept_punct(p, "-")) op = OP_SUB;
        else return left;
        bool left_unsigned = p->is_unsigned;
        long long right = e_parse_multiplicative(p, ok);
        left = pp_fold(p, op, left, right, p->is_unsigned || left_unsigned, ok);
    }
}

static long long e_parse_shift(EParser* p, bool* ok) {
    long long left = e_parse_additive(p, ok);
    for (;;) {
        Op op;
        if (eaccept_punct(p, "<<")) op = OP_SHL;
        else if (eaccept_punct(p, ">>")) op = OP_SHR;
        else return left;
        bool left_unsigned = p->is_unsigned;
        long long right = e_parse_additive(p, ok);
        left = pp_fold(p, op, left, right, left_unsigned, ok);
    }
}

static long long e_parse_relational(EParser* p, bool* ok) {
    long long left = e_parse_shift(p, ok);
    for (;;) {
        Op op;
        if (eaccept_punct(p, "<=")) op = OP_LE;
        else if (eaccept_punct(p, ">=")) op = OP_GE;
        else if (eaccept_punct(p, "<")) op = OP_LT;
        else if (eaccept_punct(p, ">")) op = OP_GT;
        else return left;
        bool left_unsigned = p->is_unsigned;
        long long right = e_parse_shift(p, ok);
        left = pp_fold(p, op, left, right, left_unsigned || p->is_unsigned, ok);
    }
}

static long long e_parse_equality(EParser* p, bool* ok) {
    long long left = e_parse_relational(p, ok);
    for (;;) {
        Op op;
        if (eaccept_punct(p, "==")) op = OP_EQ;
        else if (eaccept_punct(p, "!=")) op = OP_NE;
        else return left;
        bool left_unsigned = p->is_unsigned;
        long long right = e_parse_relational(p, ok);
        left = pp_fold(p, op, left, right, left_unsigned || p->is_unsigned, ok);
    }
}

static long long e_parse_bitand(EParser* p, bool* ok) {
    long long left = e_parse_equality(p, ok);
    for (;;) {
        Op op;
        if (eaccept_punct(p, "&")) op = OP_BIT_AND;
        else return left;
        bool left_unsigned = p->is_unsigned;
        long long right = e_parse_equality(p, ok);
        left = pp_fold(p, op, left, right, left_unsigned || p->is_unsigned, ok);
    }
}

static long long e_parse_bitxor(EParser* p, bool* ok) {
    long long left = e_parse_bitand(p, ok);
    for (;;) {
        Op op;
        if (eaccept_punct(p, "^")) op = OP_BIT_XOR;
        else return left;
        bool left_unsigned = p->is_unsigned;
        long long right = e_parse_bitand(p, ok);
        left = pp_fold(p, op, left, right, left_unsigned || p->is_unsigned, ok);
    }
}

static long long e_parse_bitor(EParser* p, bool* ok) {
    long long left = e_parse_bitxor(p, ok);
    for (;;) {
        Op op;
        if (eaccept_punct(p, "|")) op = OP_BIT_OR;
        else return left;
        bool left_unsigned = p->is_unsigned;
        long long right = e_parse_bitxor(p, ok);
        left = pp_fold(p, op, left, right, left_unsigned || p->is_unsigned, ok);
    }
}

static long long e_parse_logand(EParser* p, bool* ok) {
    long long left = e_parse_bitor(p, ok);
    for (;;) {
        if (eaccept_punct(p, "&&")) {
            bool previous = p->unevaluated;
            p->unevaluated = previous || left == 0;
            long long right = e_parse_bitor(p, ok);
            p->unevaluated = previous;
            p->is_unsigned = false;
            left = (left != 0 && right != 0) ? 1 : 0;
        } else return left;
    }
}

static long long e_parse_logor(EParser* p, bool* ok) {
    long long left = e_parse_logand(p, ok);
    for (;;) {
        if (eaccept_punct(p, "||")) {
            bool previous = p->unevaluated;
            p->unevaluated = previous || left != 0;
            long long right = e_parse_logand(p, ok);
            p->unevaluated = previous;
            p->is_unsigned = false;
            left = (left != 0 || right != 0) ? 1 : 0;
        } else return left;
    }
}

static long long e_parse_ternary(EParser* p, bool* ok) {
    long long cond = e_parse_logor(p, ok);
    if (eaccept_punct(p, "?")) {
        bool previous = p->unevaluated;
        p->unevaluated = previous || cond == 0;
        long long then_ = e_parse_ternary(p, ok);
        bool then_unsigned = p->is_unsigned;
        p->unevaluated = previous;
        if (!eaccept_punct(p, ":")) { *ok = false; return 0; }
        p->unevaluated = previous || cond != 0;
        long long else_ = e_parse_ternary(p, ok);
        p->unevaluated = previous;
        p->is_unsigned = p->is_unsigned || then_unsigned;
        return cond ? then_ : else_;
    }
    return cond;
}

// #if 式の `defined X` / `defined(X)` をマクロ展開より先に 1/0 へ置換する
static bool pp_is_ident_start(int c) { return (c >= 'a' && c <= 'z') || (c >= 'A' && c <= 'Z') || c == '_'; }
static bool pp_is_ident_char(int c) { return pp_is_ident_start(c) || (c >= '0' && c <= '9'); }

static char** g_builtin_dirs;   // 実体は includes 節で初期化
static int g_n_builtin_dirs;
static char** g_system_dirs;
static int g_n_system_dirs;
static bool pp_file_exists_probe(const char* path);
static bool pp_file_exists_probe(const char* path) {
    FILE* f = fopen(path, "rb");
    if (!f) return false;
    fclose(f);
    return true;
}

static bool pp_include_exists(const char* name, bool quoted, const char* dir) {
    if (*name == '/') return pp_file_exists_probe(name);
    if (quoted && dir && *name) {
        char p[4096];
        snprintf(p, sizeof(p), "%s/%s", dir, name);
        if (pp_file_exists_probe(p)) return true;
    }
    for (int i = 0; i < g_n_builtin_dirs; i++) {
        char p[4096];
        snprintf(p, sizeof(p), "%s/%s", g_builtin_dirs[i], name);
        if (pp_file_exists_probe(p)) return true;
    }
    for (int i = 0; i < g_n_system_dirs; i++) {
        char p[4096];
        snprintf(p, sizeof(p), "%s/%s", g_system_dirs[i], name);
        if (pp_file_exists_probe(p)) return true;
    }
    return false;
}

static char* parse_header_name(const char* argument, bool* quoted) {
    const char* p = skip_ws_comment(argument);
    char* expanded = NULL;
    if (*p != '"' && *p != '<') {
        expanded = expand_string(p, EXPAND_MAX_DEPTH);
        p = skip_ws_comment(expanded);
    }
    *quoted = *p == '"';
    char* name = NULL;
    if (*quoted || *p == '<') {
        const char* end = strchr(p + 1, *quoted ? '"' : '>');
        if (end && end != p + 1 && !*skip_ws_comment(end + 1))
            name = strndup(p + 1, end - p - 1);
    }
    free(expanded);
    return name;
}

static int process_embed(Buf* out, const char* arg, const char* dir, int line);

// ソースマップ用にバイト位置を維持する。
static void write_pp_condition(Buf* out, int value, const char* start, const char* end) {
    buf_putc(out, '0' + value);
    for (const char* p = start + 1; p < end; p++) buf_putc(out, ' ');
}

static char* pp_subst_defined(const char* s, const char* base_dir) {
    Buf b; buf_init(&b);
    const char* p = s;
    while (*p) {
        const char* end = pp_number_end(p);
        if (end != p) {
            buf_putn(&b, p, end - p);
            p = end;
            continue;
        }
        const char* quote = pp_literal_quote(p);
        if (quote) {
            buf_putn(&b, p, quote - p);
            p = copy_literal(&b, quote);
            continue;
        }
        if (pp_is_ident_start((unsigned char)*p)) {
            const char* q = p;
            while (pp_is_ident_char((unsigned char)*q)) q++;
            int len = (int)(q - p);
            if (len == 11 && memcmp(p, "__has_embed", 11) == 0) {
                const char* open = skip_ws_comment(q);
                const char* close = *open == '(' ? find_close_paren(open) : NULL;
                if (close) {
                    char* arg = strndup(open + 1, close - open - 1);
                    int status = process_embed(NULL, arg, base_dir, 0);
                    free(arg);
                    write_pp_condition(&b, status, p, close + 1);
                    p = close + 1;
                    continue;
                }
            }
            if (len == 13 && memcmp(p, "__has_include", 13) == 0) {
                const char* open = skip_ws_comment(q);
                const char* close = *open == '(' ? find_close_paren(open) : NULL;
                if (close) {
                    char* arg = strndup(open + 1, close - open - 1);
                    bool quoted = false;
                    char* name = parse_header_name(arg, &quoted);
                    if (name) {
                        write_pp_condition(&b, pp_include_exists(name, quoted, base_dir), p, close + 1);
                        free(name);
                        free(arg);
                        p = close + 1;
                        continue;
                    }
                    free(arg);
                }
            }
            if ((len == 18 && memcmp(p, "__has_c_attribute", 18) == 0)
                || (len == 15 && memcmp(p, "__has_attribute", 15) == 0)) {
                const char* r = q;
                while (*r == ' ' || *r == '\t') r++;
                if (*r == '(') {
                    int depth = 0;
                    while (*r) { if (*r == '(') depth++; else if (*r == ')') { depth--; if (!depth) { r++; break; } } r++; }
                }
                write_pp_condition(&b, 0, p, r);
                p = r;
                continue;
            }
            if (len == 7 && memcmp(p, "defined", 7) == 0) {
                const char* r = q;
                while (*r == ' ' || *r == '\t') r++;
                bool paren = false;
                if (*r == '(') { paren = true; r++; while (*r == ' ' || *r == '\t') r++; }
                char name[MAX_IDENT];
                int n = 0;
                while (pp_is_ident_char((unsigned char)*r) && n < (int)sizeof(name) - 1) name[n++] = *r++;
                name[n] = '\0';
                if (paren) {
                    while (*r == ' ' || *r == '\t') r++;
                    if (*r == ')') r++;
                }
                write_pp_condition(&b, n > 0 && macro_defined(name), p, r);
                p = r;
                continue;
            }
            buf_putn(&b, p, (size_t)len);
            p = q;
            continue;
        }
        buf_putc(&b, *p++);
    }
    return b.text ? b.text : strdup("");
}

static long long eval_if_expr(const char* s, bool* ok, bool* is_unsigned) {
    ETok toks[2048];
    int n = e_tokenize(s, toks, 2048);
    if (n < 0) { *ok = false; return 0; }
    int j = 0;
    for (int i = 0; i < n; i++) {
        if (toks[i].kind == ET_PUNCT && toks[i].len == 0) continue;
        toks[j++] = toks[i];
    }
    EParser p = { toks, j, 0, false, false };
    bool tok_ok = true;
    long long v = e_parse_ternary(&p, &tok_ok);
    bool fully_parsed = (tok_ok && p.pos == j);
    *ok = fully_parsed;
    if (is_unsigned) *is_unsigned = p.is_unsigned;
    return v;
}




static bool file_exists(const char* path) { return access(path, F_OK) == 0; }

static const char* g_program_path;

void pp_set_program_path(const char* path) { g_program_path = path; }

static char* resolve_program_path(const char* program) {
    if (!program || !*program) return NULL;
    if (strchr(program, '/')) return realpath(program, NULL);

    const char* directory = getenv("PATH");
    if (!directory) return NULL;
    size_t program_len = strlen(program);
    for (;;) {
        const char* end = strchr(directory, ':');
        size_t dir_len = end ? (size_t)(end - directory) : strlen(directory);
        char* candidate = xmalloc(dir_len + program_len + 2);
        memcpy(candidate, directory, dir_len);
        size_t offset = dir_len;
        if (dir_len) candidate[offset++] = '/';
        memcpy(candidate + offset, program, program_len + 1);
        struct stat info;
        char* resolved = NULL;
        if (stat(candidate, &info) == 0 && S_ISREG(info.st_mode) && access(candidate, X_OK) == 0)
            resolved = realpath(candidate, NULL);
        free(candidate);
        if (resolved || !end) return resolved;
        directory = end + 1;
    }
}

static char* exe_dir(void) {
    char* path = resolve_program_path(g_program_path);
    if (!path) return NULL;
    char* slash = strrchr(path, '/');
    if (slash) {
        *slash = '\0';
        return path;
    }
    free(path);
    return NULL;
}

static char** g_isystem_dirs;
static int g_n_isystem_dirs;
void pp_add_system_include_dir(const char* dir) {
    if (!dir) return;
    g_isystem_dirs = xrealloc(g_isystem_dirs, sizeof(char*) * (g_n_isystem_dirs + 1));
    g_isystem_dirs[g_n_isystem_dirs++] = strdup(dir);
}

static int g_nostdinc;
static bool g_builtin_include_missing;
void pp_set_nostdinc(int on) { g_nostdinc = on; }

// -I で追加されたユーザ指定インクルードディレクトリ(preprocess ごとに消えない)
static char** g_user_dirs;
static int g_n_user_dirs;
void pp_add_include_dir(const char* dir) {
    if (!dir) return;
    g_user_dirs = xrealloc(g_user_dirs, sizeof(char*) * (g_n_user_dirs + 1));
    g_user_dirs[g_n_user_dirs++] = strdup(dir);
}

// -D で追加されたマクロ定義(preprocess ごとに消えない)
static char** g_user_defines;
static int g_n_user_defines;
void pp_add_define(const char* s) {
    if (!s) return;
    g_user_defines = xrealloc(g_user_defines, sizeof(char*) * (g_n_user_defines + 1));
    g_user_defines[g_n_user_defines++] = strdup(s);
}

static char** g_user_undefines;
static int g_n_user_undefines;

void pp_undefine(const char* s) {
    if (!s) return;
    g_user_undefines = xrealloc(g_user_undefines, sizeof(char*) * (g_n_user_undefines + 1));
    g_user_undefines[g_n_user_undefines++] = strdup(s);
}

static void init_include_dirs(void) {
    char* edir = exe_dir();
    if (edir) {
        char p[4096];
        snprintf(p, sizeof(p), "%s/include", edir);
        if (file_exists(p)) {
            g_builtin_dirs = xrealloc(g_builtin_dirs, sizeof(char*) * (g_n_builtin_dirs + 1));
            g_builtin_dirs[g_n_builtin_dirs++] = strdup(p);
        }
        snprintf(p, sizeof(p), "%s/../include", edir);
        char* canon = realpath(p, NULL);
        if (canon && file_exists(canon)) {
            g_builtin_dirs = xrealloc(g_builtin_dirs, sizeof(char*) * (g_n_builtin_dirs + 1));
            g_builtin_dirs[g_n_builtin_dirs++] = strdup(canon);
            free(canon);
        } else free(canon);
    }
    const char* local = "include";
    if (file_exists(local)) {
        g_builtin_dirs = xrealloc(g_builtin_dirs, sizeof(char*) * (g_n_builtin_dirs + 1));
        g_builtin_dirs[g_n_builtin_dirs++] = strdup(local);
    }
    g_builtin_include_missing = (g_n_builtin_dirs == 0 && g_n_user_dirs == 0);
    free(edir);
    for (int i = 0; i < g_n_isystem_dirs; i++) {
        g_system_dirs = xrealloc(g_system_dirs, sizeof(char*) * (g_n_system_dirs + 1));
        g_system_dirs[g_n_system_dirs++] = strdup(g_isystem_dirs[i]);
    }
    if (g_nostdinc) return;
    static const char* sys_dirs[] = { "/usr/include", "/usr/local/include", "/usr/include/x86_64-linux-gnu" };
    for (size_t i = 0; i < sizeof(sys_dirs) / sizeof(sys_dirs[0]); i++) {
        if (file_exists(sys_dirs[i])) {
            g_system_dirs = xrealloc(g_system_dirs, sizeof(char*) * (g_n_system_dirs + 1));
            g_system_dirs[g_n_system_dirs++] = strdup(sys_dirs[i]);
        }
    }
}

static char* cur_dir_of(const char* filename) {
    if (!filename) return strdup(".");
    const char* slash = strrchr(filename, '/');
    if (!slash) return strdup(".");
    size_t len = (size_t)(slash - filename);
    if (len == 0) return strdup("/");
    char* out = xmalloc(len + 1);
    memcpy(out, filename, len);
    out[len] = '\0';
    return out;
}

static void report_missing_include(const char* name, int line) {
    char dirs[1024];
    size_t used = 0;
    dirs[0] = '\0';
    int total = g_n_builtin_dirs + g_n_system_dirs;
    for (int i = 0; i < total; i++) {
        const char* dir = i < g_n_builtin_dirs ? g_builtin_dirs[i]
                                                : g_system_dirs[i - g_n_builtin_dirs];
        int n = snprintf(dirs + used, sizeof(dirs) - used, "%s%s", used ? ", " : "", dir);
        if (n < 0 || (size_t)n >= sizeof(dirs) - used) {
            strcpy(dirs + used, used + 4 < sizeof(dirs) ? ", ..." : "");
            break;
        }
        used += (size_t)n;
    }
    if (!dirs[0]) strcpy(dirs, "(none)");
    const char* hint = g_builtin_include_missing
        ? ". The CEK include directory was not found (looked for <exe dir>/include and ./include)"
        : "";
    diag_error(line, 0, "cannot find included file '%s' (searched: %s)%s", name, dirs, hint);
}

static char* resolve_include(const char* name, const char* including_dir, bool quoted, int line) {
    if (*name == '/' && file_exists(name)) return strdup(name);
    if (quoted && including_dir) {
        char p[4096];
        snprintf(p, sizeof(p), "%s/%s", including_dir, name);
        if (file_exists(p)) return strdup(p);
    }
    for (int i = 0; i < g_n_builtin_dirs; i++) {
        char p[4096];
        snprintf(p, sizeof(p), "%s/%s", g_builtin_dirs[i], name);
        if (file_exists(p)) return strdup(p);
    }
    for (int i = 0; i < g_n_system_dirs; i++) {
        char p[4096];
        snprintf(p, sizeof(p), "%s/%s", g_system_dirs[i], name);
        if (file_exists(p)) return strdup(p);
    }
    if (line) report_missing_include(name, line);
    return NULL;
}

// A null output probes availability without emitting the resource.
static int process_embed(Buf* out, const char* arg, const char* dir, int line) {
    const char* p = skip_ws_comment(arg);
    char* expanded = NULL;
    if (*p != '"' && *p != '<') {
        expanded = expand_string(p, EXPAND_MAX_DEPTH);
        p = skip_ws_comment(expanded);
    }
    bool quoted = *p == '"';
    const char* end = NULL;
    if (quoted || *p == '<') end = strchr(p + 1, quoted ? '"' : '>');
    if (!end || end == p + 1) {
        if (out) diag_error(line, 0, "preprocessor: expected resource name in #embed");
        free(expanded);
        return 0;
    }
    char* name = strndup(p + 1, end - p - 1);
    char* params = expand_string(end + 1, EXPAND_MAX_DEPTH);
    free(expanded);

    static const char* keywords[] = { "limit", "prefix", "suffix", "if_empty" };
    char* values[4] = {0};
    bool valid = true;
    for (p = skip_ws_comment(params); *p; p = skip_ws_comment(end + 1)) {
        const char* token_end = p;
        while (pp_is_ident_char((unsigned char)*token_end)) token_end++;
        const char* open = skip_ws_comment(token_end);
        const char* keyword = p;
        size_t length = token_end - p;
        if (length > 4 && p[0] == '_' && p[1] == '_' &&
            token_end[-1] == '_' && token_end[-2] == '_') {
            keyword += 2;
            length -= 4;
        }
        int index = 0;
        for (; index < 4; index++) {
            if (strlen(keywords[index]) == length &&
                memcmp(keyword, keywords[index], length) == 0) break;
        }
        end = *open == '(' ? find_close_paren(open) : NULL;
        if (index == 4 || !end || values[index]) {
            valid = false;
            break;
        }
        values[index] = strndup(open + 1, end - open - 1);
    }

    unsigned long long remaining = ULLONG_MAX;
    if (valid && values[0]) {
        bool ok = false;
        bool is_unsigned = false;
        long long limit = eval_if_expr(values[0], &ok, &is_unsigned);
        valid = ok && (is_unsigned || limit >= 0);
        if (valid) remaining = (unsigned long long)limit;
    }

    int result = 0;
    if (valid) {
        char* path = resolve_include(name, dir, quoted, 0);
        FILE* resource = path ? fopen(path, "rb") : NULL;
        free(path);
        if (resource) {
            unsigned char bytes[4096];
            bool first = true;
            while (remaining) {
                size_t want = sizeof(bytes);
                if (remaining < want) want = (size_t)remaining;
                if (!out) want = 1;
                size_t n = fread(bytes, 1, want, resource);
                if (!n) break;
                if (!out) { first = false; break; }
                if (first && values[1]) {
                    buf_puts(out, values[1]);
                    buf_putc(out, ' ');
                }
                for (size_t i = 0; i < n; i++) {
                    if (!first) buf_putc(out, ',');
                    char number[8];
                    snprintf(number, sizeof(number), "%u", (unsigned)bytes[i]);
                    buf_puts(out, number);
                    first = false;
                }
                remaining -= n;
            }
            if (!ferror(resource)) {
                result = first ? 2 : 1;
                if (out && first && values[3]) buf_puts(out, values[3]);
                if (out && !first && values[2]) {
                    buf_putc(out, ' ');
                    buf_puts(out, values[2]);
                }
            }
            fclose(resource);
        }
        if (!result && out)
            diag_error(line, 0, "preprocessor: cannot read embedded resource '%s'", name);
    } else if (out) {
        diag_error(line, 0, "preprocessor: invalid or unsupported #embed parameter");
    }

    for (int i = 0; i < 4; i++) free(values[i]);
    free(params);
    free(name);
    return result;
}

// #pragma once visited set (canonical paths)
static char* g_once_files[PP_MAX_VISITED];
static int g_n_once_files;

static bool once_add(const char* abs_path) {
    char* canon = realpath(abs_path, NULL);
    char* key = canon ? canon : strdup(abs_path);
    for (int i = 0; i < g_n_once_files; i++) {
        if (strcmp(g_once_files[i], key) == 0) {
            free(key);
            return false;
        }
    }
    if (g_n_once_files < PP_MAX_VISITED) {
        g_once_files[g_n_once_files++] = key;
    } else {
        free(key);
    }
    return true;
}

static bool once_seen(const char* abs_path) {
    for (int i = 0; i < g_n_once_files; i++) {
        if (strcmp(g_once_files[i], abs_path) == 0) return true;
    }
    char* canon = realpath(abs_path, NULL);
    if (!canon) return false;
    bool seen = false;
    for (int i = 0; i < g_n_once_files; i++) {
        if (strcmp(g_once_files[i], canon) == 0) { seen = true; break; }
    }
    free(canon);
    return seen;
}


typedef struct {
    bool emit;
    bool taken;
    bool saw_else;
} PpFrame;

static PpFrame g_frames[PP_MAX_CONDS];
static int g_n_frames;

static bool frames_emit(int count) {
    for (int i = 0; i < count; i++) if (!g_frames[i].emit) return false;
    return true;
}

static void push_frame(bool emit, bool taken) {
    if (g_n_frames >= PP_MAX_CONDS) {
        diag_error(0, 0, "preprocessor: too many nested conditionals");
        return;
    }
    g_frames[g_n_frames].emit = emit;
    g_frames[g_n_frames].taken = taken;
    g_frames[g_n_frames].saw_else = false;
    g_n_frames++;
}

static void pop_frame(void) {
    if (g_n_frames > 0) g_n_frames--;
}

static PpFrame* top_frame(void) {
    if (g_n_frames <= 0) return NULL;
    return &g_frames[g_n_frames - 1];
}


static char* load_file_text(const char* path, bool* ok_out) {
    FILE* f = fopen(path, "rb");
    if (!f) { *ok_out = false; return NULL; }
    fseek(f, 0, SEEK_END);
    long len = ftell(f);
    fseek(f, 0, SEEK_SET);
    if (len < 0 || len > 64 * 1024 * 1024) { fclose(f); *ok_out = false; return NULL; }
    char* buf = xmalloc((size_t)len + 1);
    if (fread(buf, 1, (size_t)len, f) != (size_t)len) { free(buf); fclose(f); *ok_out = false; return NULL; }
    buf[len] = '\0';
    fclose(f);
    *ok_out = true;
    return buf;
}

// コメント除去時も改行とリテラルを維持する (インプレース書き換え・ゼロコピー)
static void strip_comments_inplace(char* buf) {
    char* p = buf;
    while (*p) {
        unsigned char c = (unsigned char)*p;
        if (c == '/') {
            if (p[1] == '/') {
                while (*p && *p != '\n') *p++ = ' ';
                continue;
            }
            if (p[1] == '*') {
                *p++ = ' '; *p++ = ' ';
                while (*p && !(p[0] == '*' && p[1] == '/')) {
                    if (*p != '\n') *p = ' ';
                    p++;
                }
                if (*p) { *p++ = ' '; *p++ = ' '; }
                continue;
            }
            p++;
            continue;
        }
        if (c >= '0' && c <= '9') {
            const char* ne = pp_number_end(p);
            if (ne != p) { p = (char*)ne; continue; }
            p++;
            continue;
        }
        if (c == '"' || c == '\'') {
            char quote = *p++;
            while (*p) {
                if (*p == '\\' && p[1]) { p += 2; continue; }
                if (*p == quote) { p++; break; }
                if (*p == '\n') { p++; break; }
                p++;
            }
            continue;
        }
        p++;
    }
}

static char* join_continuations(const char* src, int** physical_lines) {
    size_t n = strlen(src);
    char* out = xmalloc(n + 1);
    if (!strstr(src, "\\\n") && !strstr(src, "\\\r\n")) {
        memcpy(out, src, n + 1);
        *physical_lines = NULL;
        return out;
    }
    int* physical_at = xmalloc((n + 2) * sizeof(int));
    int physical = 1;
    size_t o = 0;
    size_t i = 0;
    while (i < n) {
        if (src[i] == '\\' && src[i + 1] == '\n') {
            i += 2;
            physical++;
            continue;
        }
        if (src[i] == '\\' && src[i + 1] == '\r' && src[i + 2] == '\n') {
            i += 3;
            physical++;
            continue;
        }
        char c = src[i++];
        physical_at[o] = physical;
        out[o++] = c;
        if (c == '\n') physical++;
    }
    out[o] = '\0';
    physical_at[o] = physical;
    physical_at[o + 1] = physical;
    *physical_lines = physical_at;
    return out;
}

static char** split_lines_inplace(char* src, int* out_n, size_t** offsets) {
    int n = 1;
    for (const char* p = src; *p; p++) if (*p == '\n') n++;
    char** lines = xmalloc((size_t)n * sizeof(char*));
    *offsets = xmalloc((size_t)n * sizeof(size_t));
    char* cur = src;
    int i = 0;
    while (*cur) {
        char* end = strchr(cur, '\n');
        (*offsets)[i] = (size_t)(cur - src);
        lines[i++] = cur;
        if (!end) {
            size_t len = strlen(cur);
            if (len > 0 && cur[len - 1] == '\r') cur[len - 1] = ' ';
            break;
        }
        if (end > cur && end[-1] == '\r') end[-1] = ' ';
        *end = '\0';
        cur = end + 1;
    }
    *out_n = i;
    return lines;
}


static bool parse_directive(const char* line, char* kw_out, size_t kw_cap, char* arg_out, size_t arg_cap, size_t* arg_offset) {
    const char* p = skip_ws_comment(line);
    if (*p != '#') return false;
    p++;
    p = skip_ws_comment(p);
    const char* kw_start = p;
    while (pp_is_ident_char((unsigned char)*p)) p++;
    size_t kw_len = (size_t)(p - kw_start);
    if (kw_len >= kw_cap) kw_len = kw_cap - 1;
    memcpy(kw_out, kw_start, kw_len); kw_out[kw_len] = '\0';
    const char* q = skip_ws_comment(p);
    *arg_offset = (size_t)(q - line);
    size_t arg_len = strlen(q);
    while (arg_len > 0 && (q[arg_len - 1] == ' ' || q[arg_len - 1] == '\t' || q[arg_len - 1] == '\r' || q[arg_len - 1] == '\n')) arg_len--;
    if (arg_len >= arg_cap) arg_len = arg_cap - 1;
    memcpy(arg_out, q, arg_len); arg_out[arg_len] = '\0';
    return true;
}

static bool do_define(const char* arg, int line) {
    char buf[PP_EXPR_BUF];
    size_t n = strlen(arg);
    if (n >= sizeof(buf)) { diag_error(line, 0, "line too long in #define"); return false; }
    memcpy(buf, arg, n); buf[n] = '\0';
    while (n > 0 && (buf[n - 1] == ' ' || buf[n - 1] == '\t' || buf[n - 1] == '\r' || buf[n - 1] == '\n')) { n--; buf[n] = '\0'; }
    const char* p = buf;
    while (*p == ' ' || *p == '\t') p++;
    const char* start = p;
    while (isalnum((unsigned char)*p) || *p == '_') p++;
    if (p == start) { diag_error(line, 0, "expected identifier after #define"); return false; }
    size_t namelen = (size_t)(p - start);
    char name[MAX_IDENT];
    if (namelen >= sizeof(name)) namelen = sizeof(name) - 1;
    memcpy(name, start, namelen); name[namelen] = '\0';
    bool is_function = false;
    char* args = NULL;
    const char* q = p;   // 名前の直後(空白があれば関数形式ではない)
    // 関数形式は名前の直後(空白を挟まず)に '(' がある場合のみ。
    if (*q == '(') {
        is_function = true;
        const char* close = find_close_paren(q);
        if (!close) { diag_error(line, 0, "unbalanced '(' in #define"); return false; }
        size_t arg_len = (size_t)(close - q - 1);
        char* arg_text = xmalloc(arg_len + 1);
        memcpy(arg_text, q + 1, arg_len); arg_text[arg_len] = '\0';
        const char* parts[32] = {0};
        int n_parts = split_top_level(arg_text, parts, 32, NULL);
        Buf argsbuf; buf_init(&argsbuf);
        for (int i = 0; i < n_parts; i++) {
            if (i > 0) buf_puts(&argsbuf, ", ");
            buf_puts(&argsbuf, parts[i]);
        }
        args = argsbuf.text ? strdup(argsbuf.text) : strdup("");
        free(argsbuf.text);
        for (int i = 0; i < n_parts; i++) free((char*)parts[i]);
        free(arg_text);
        q = skip_ws_comment(close + 1);
    }
    const char* body_start = skip_ws_comment(q);
    size_t body_len = strlen(body_start);
    while (body_len > 0 && (body_start[body_len - 1] == ' ' || body_start[body_len - 1] == '\t' || body_start[body_len - 1] == '\r' || body_start[body_len - 1] == '\n')) body_len--;
    char* body = xmalloc(body_len + 1);
    memcpy(body, body_start, body_len); body[body_len] = '\0';
    macro_define(name, is_function, args, body, line);
    return true;
}


static const char* g_main_filename;
static char* g_main_source;

static char* quote_filename(const char* filename) {
    Buf quoted;
    buf_init(&quoted);
    buf_putc(&quoted, '"');
    for (const char* p = filename; *p; p++) {
        if (*p == '\\' || *p == '"') buf_putc(&quoted, '\\');
        if (*p == '\n') buf_puts(&quoted, "\\n");
        else if (*p == '\r') buf_puts(&quoted, "\\r");
        else buf_putc(&quoted, *p);
    }
    buf_putc(&quoted, '"');
    return quoted.text;
}

static long long parse_line_directive(const char* arg, char** filename, int line) {
    char* expanded = expand_string(arg, EXPAND_MAX_DEPTH);
    const char* p = skip_ws_comment(expanded);
    const char* digits = p;
    long long value = 0;
    while (isdigit((unsigned char)*p)) {
        if (value <= INT_MAX) value = value * 10 + (*p - '0');
        p++;
    }
    bool valid = p != digits && value > 0 && value <= INT_MAX;
    if (*p && !isspace((unsigned char)*p)) valid = false;
    p = skip_ws_comment(p);
    char* new_filename = NULL;
    if (*p == '"') {
        const char* end = p + 1;
        while (*end && *end != '"') {
            if (*end == '\\' && end[1]) end++;
            end++;
        }
        if (*end == '"') {
            new_filename = strndup(p, end - p + 1);
            p = skip_ws_comment(end + 1);
        }
    }
    if (!valid || *p) {
        diag_error(line, 0, "preprocessor: invalid #line directive '%s'", arg);
        free(new_filename);
        value = 0;
    } else if (new_filename) {
        free(*filename);
        *filename = new_filename;
    }
    free(expanded);
    return value;
}


static void process_lines(Buf* out, const char* base_path, const char* base_dir, int depth, int* errs);

static void process_lines(Buf* out, const char* base_path, const char* base_dir, int depth, int* errs) {
    if (depth >= PP_MAX_INCLUDE_DEPTH) {
        diag_error(1, 0, "preprocessor: include depth exceeded at '%s'", base_path ? base_path : "<main>");
        if (errs) (*errs)++;
        return;
    }
    int initial_frames = g_n_frames;
    bool read_ok = false;
    bool freed = false;
    char* src = NULL;
    if (base_path) {
        src = load_file_text(base_path, &read_ok);
        freed = true;
    } else {
        src = g_main_source ? g_main_source : "";
        read_ok = true;
    }
    if (!read_ok || !src) {
        diag_error(1, 0, "preprocessor: cannot read file '%s'", base_path ? base_path : "<main>");
        if (errs) (*errs)++;
        if (freed) free(src);
        return;
    }
    int* physical_lines = NULL;
    char* stripped = join_continuations(src, &physical_lines);
    strip_comments_inplace(stripped);
    int n_lines = 0;
    size_t* offsets = NULL;
    char** lines = split_lines_inplace(stripped, &n_lines, &offsets);

    diag_push_file(base_path ? base_path : (g_main_filename ? g_main_filename : "<input>"), src);
    char* presumed_file = quote_filename(base_path ? base_path : g_main_filename);
    long long line_offset = 0;
    for (int i = 0; i < n_lines; i++) {
        g_source_file = presumed_file;
        g_source_line = line_offset + (physical_lines ? physical_lines[offsets[i]] : (i + 1));
        const char* raw_line = lines[i];
        const char* p = skip_ws_comment(raw_line);

        if (*p == '\0') {
            buf_putc(out, '\n');
            continue;
        }

        bool line_active = frames_emit(g_n_frames);

        if (*p == '#') {
            char kw[32];
            char arg[PP_EXPR_BUF];
            size_t arg_offset = 0;
            if (!parse_directive(raw_line, kw, sizeof(kw), arg, sizeof(arg), &arg_offset)) {
                diag_error(i + 1, 0, "preprocessor: malformed directive '%.100s'", p);
                if (errs) (*errs)++;
                buf_putc(out, '\n');
                continue;
            }

            if (strcmp(kw, "pragma") == 0) {
                const char* q = skip_ws_comment(arg);
                if (line_active && strcmp(q, "once") == 0 && base_path) {
                    once_add(base_path);
                }
                buf_putc(out, '\n');
                continue;
            }
            if (strcmp(kw, "define") == 0) {
                if (line_active && !do_define(arg, i + 1) && errs) (*errs)++;
                buf_putc(out, '\n');
                continue;
            }
            if (strcmp(kw, "undef") == 0) {
                if (line_active) {
                    char name[MAX_IDENT];
                    size_t len = strlen(arg);
                    if (len >= sizeof(name)) len = sizeof(name) - 1;
                    memcpy(name, arg, len); name[len] = '\0';
                    macro_undef(name);
                }
                buf_putc(out, '\n');
                continue;
            }
            if (strcmp(kw, "include") == 0) {
                if (!line_active) { buf_putc(out, '\n'); continue; }
                bool quoted = false;
                char* name = parse_header_name(arg, &quoted);
                char* abs_path = NULL;
                if (name) {
                    abs_path = resolve_include(name, base_dir, quoted, i + 1);
                    free(name);
                } else {
                    diag_error(i + 1, 0, "preprocessor: expected header name in #include");
                }
                if (!abs_path) {
                    if (errs) (*errs)++;
                    buf_putc(out, '\n');
                    continue;
                }
                if (!once_seen(abs_path)) {
                    const char* inc_dir = cur_dir_of(abs_path);
                    process_lines(out, abs_path, inc_dir, depth + 1, errs);
                    free((void*)inc_dir);
                }
                free(abs_path);
                buf_putc(out, '\n');
                continue;
            }
            if (strcmp(kw, "error") == 0) {
                if (!line_active) { buf_putc(out, '\n'); continue; }
                diag_error(i + 1, 0, "#error: %s", arg);
                if (errs) (*errs)++;
                buf_putc(out, '\n');
                continue;
            }
            if (strcmp(kw, "warning") == 0) {
                if (!line_active) { buf_putc(out, '\n'); continue; }
                diag_warn(i + 1, 0, "#warning: %s", arg);
                buf_putc(out, '\n');
                continue;
            }
            if (strcmp(kw, "line") == 0) {
                if (line_active) {
                    long long next = parse_line_directive(arg, &presumed_file, i + 1);
                    if (!next) {
                        if (errs) (*errs)++;
                    } else if (i + 1 < n_lines) {
                        line_offset = next - (physical_lines ? (physical_lines[offsets[i + 1] - 1] + 1) : (i + 2));
                    }
                }
                buf_putc(out, '\n');
                continue;
            }
            if (strcmp(kw, "ifdef") == 0) {
                char name[MAX_IDENT];
                size_t len = strlen(arg);
                if (len >= sizeof(name)) len = sizeof(name) - 1;
                memcpy(name, arg, len); name[len] = '\0';
                bool cond = macro_defined(name);
                if (line_active) push_frame(cond, cond);
                else push_frame(false, false);
                buf_putc(out, '\n');
                continue;
            }
            if (strcmp(kw, "ifndef") == 0) {
                char name[MAX_IDENT];
                size_t len = strlen(arg);
                if (len >= sizeof(name)) len = sizeof(name) - 1;
                memcpy(name, arg, len); name[len] = '\0';
                bool cond = !macro_defined(name);
                if (line_active) push_frame(cond, cond);
                else push_frame(false, false);
                buf_putc(out, '\n');
                continue;
            }
            if (strcmp(kw, "if") == 0 || strcmp(kw, "elif") == 0) {
                bool is_elif = strcmp(kw, "elif") == 0;
                PpFrame* top = g_n_frames > initial_frames ? top_frame() : NULL;
                if (is_elif && !top) {
                    diag_error(i + 1, 0, "preprocessor: #elif without matching #if");
                    if (errs) (*errs)++;
                    buf_putc(out, '\n');
                    continue;
                }
                if (is_elif && top->saw_else) {
                    diag_error(i + 1, 0, "preprocessor: #elif after #else");
                    if (errs) (*errs)++;
                    top->emit = false;
                    buf_putc(out, '\n');
                    continue;
                }
                bool evaluate = is_elif ? !top->taken && frames_emit(g_n_frames - 1)
                                        : line_active;
                bool cond = false;
                if (evaluate) {
                    char* with_defined = pp_subst_defined(arg, base_dir);
                    ExpansionLines locations = { with_defined, physical_lines ? (physical_lines + offsets[i] + arg_offset) : NULL, line_offset, i + 1, NULL, 0 };
                    Buf expanded;
                    buf_init(&expanded);
                    expand_into(&expanded, with_defined, EXPAND_MAX_DEPTH, NULL, &locations, with_defined);
                    free(with_defined);
                    bool ok = false;
                    long long val = eval_if_expr(expanded.text ? expanded.text : "", &ok, NULL);
                    free(expanded.text);
                    cond = ok && val != 0;
                    if (!ok) {
                        diag_error(i + 1, 0, "preprocessor: invalid #%s expression '%s'", kw, arg);
                        if (errs) (*errs)++;
                    }
                }
                if (is_elif) {
                    top->emit = cond;
                    if (cond) top->taken = true;
                } else {
                    push_frame(cond, cond);
                }
                buf_putc(out, '\n');
                continue;
            }
            if (strcmp(kw, "elifdef") == 0 || strcmp(kw, "elifndef") == 0) {
                PpFrame* top = g_n_frames > initial_frames ? top_frame() : NULL;
                if (!top) {
                    diag_error(i + 1, 0, "preprocessor: #elifdef without matching #if");
                    if (errs) (*errs)++;
                    buf_putc(out, '\n');
                    continue;
                }
                if (top->saw_else) {
                    diag_error(i + 1, 0, "preprocessor: #%s after #else", kw);
                    if (errs) (*errs)++;
                    top->emit = false;
                    buf_putc(out, '\n');
                    continue;
                }
                if (!top->taken) {
                    char name[MAX_IDENT];
                    size_t len = strlen(arg);
                    if (len >= sizeof(name)) len = sizeof(name) - 1;
                    memcpy(name, arg, len); name[len] = '\0';
                    bool cond = macro_defined(name);
                    if (strcmp(kw, "elifndef") == 0) cond = !cond;
                    top->taken = cond;
                    top->emit = cond;
                } else {
                    top->emit = false;
                }
                buf_putc(out, '\n');
                continue;
            }
            if (strcmp(kw, "embed") == 0) {
                if (line_active && !process_embed(out, arg, base_dir, i + 1) && errs)
                    (*errs)++;
                buf_putc(out, '\n');
                continue;
            }
            if (strcmp(kw, "else") == 0) {
                PpFrame* top = g_n_frames > initial_frames ? top_frame() : NULL;
                if (!top) {
                    diag_error(i + 1, 0, "preprocessor: #else without matching #if");
                    if (errs) (*errs)++;
                    buf_putc(out, '\n');
                    continue;
                }
                if (top->saw_else) {
                    diag_error(i + 1, 0, "preprocessor: duplicate #else");
                    if (errs) (*errs)++;
                }
                top->saw_else = true;
                if (!top->taken) {
                    top->taken = true;
                    top->emit = true;
                } else {
                    top->emit = false;
                }
                buf_putc(out, '\n');
                continue;
            }
            if (strcmp(kw, "endif") == 0) {
                if (g_n_frames == initial_frames) {
                    diag_error(i + 1, 0, "preprocessor: #endif without matching #if");
                    if (errs) (*errs)++;
                    buf_putc(out, '\n');
                    continue;
                }
                pop_frame();
                buf_putc(out, '\n');
                continue;
            }
            if (line_active && (*kw || *arg))
                diag_warn(i + 1, 0, "preprocessor: ignoring unsupported directive '#%s'", kw);
            buf_putc(out, '\n');
            continue;
        }

        if (line_active) {
            int end = i + 1;
            while (end < n_lines && *skip_ws_comment(lines[end]) != '#') end++;
            for (int j = i; j + 1 < end; j++) {
                lines[j + 1][-1] = '\n';
            }
            ExpansionLines locations = { lines[i], physical_lines ? (physical_lines + offsets[i]) : NULL, line_offset, i + 1, NULL, 0 };
            expand_into(out, lines[i], EXPAND_MAX_DEPTH, NULL, &locations, lines[i]);
            buf_putc(out, '\n');
            i = end - 1;
        } else {
            buf_putc(out, '\n');
        }
    }

    free(presumed_file);
    free(physical_lines);
    free(offsets);
    free(lines);
    free(stripped);
    if (g_n_frames != initial_frames) {
        diag_error(n_lines, 0, "preprocessor: unterminated conditional in '%s'",
                   base_path ? base_path : g_main_filename);
        if (errs) (*errs)++;
        g_n_frames = initial_frames;
    }
    diag_pop_file();
    if (freed) free(src);
}


static char** g_include_files;
static int g_n_include_files;
static char* g_pch_input;

void pp_add_include_file(const char* path) {
    g_include_files = xrealloc(g_include_files, sizeof(char*) * (size_t)(g_n_include_files + 1));
    g_include_files[g_n_include_files++] = strdup(path);
}

void pp_set_pch_input(const char* path) {
    free(g_pch_input);
    g_pch_input = path ? strdup(path) : NULL;
}

static void pch_write_u32(FILE* f, uint32_t v) { fwrite(&v, 4, 1, f); }
static bool pch_read_u32(const unsigned char* p, size_t sz, size_t* off, uint32_t* out) {
    if (*off + 4 > sz) return false;
    memcpy(out, p + *off, 4);
    *off += 4;
    return true;
}

int pp_write_pch(const char* path, const char* expanded) {
    FILE* f = fopen(path, "wb");
    if (!f) return -1;
    fwrite("CEKPCH1\0", 1, 8, f);
    // Strip blank lines from PCH expanded text to minimize lexing work.
    char* compact = NULL;
    uint32_t exp_len = 0;
    if (expanded) {
        size_t raw_len = strlen(expanded);
        compact = xmalloc(raw_len + 1);
        const char* p = expanded;
        while (*p) {
            const char* nl = strchr(p, '\n');
            size_t len = nl ? (size_t)(nl - p) : strlen(p);
            bool non_empty = false;
            for (size_t k = 0; k < len; k++) {
                if (p[k] != ' ' && p[k] != '\t' && p[k] != '\r') { non_empty = true; break; }
            }
            if (non_empty) {
                memcpy(compact + exp_len, p, len);
                exp_len += (uint32_t)len;
                compact[exp_len++] = '\n';
            }
            if (!nl) break;
            p = nl + 1;
        }
    }
    pch_write_u32(f, exp_len);
    if (exp_len) fwrite(compact, 1, exp_len, f);
    free(compact);
    pch_write_u32(f, (uint32_t)g_n_once_files);
    for (int i = 0; i < g_n_once_files; i++) {
        uint32_t l = (uint32_t)strlen(g_once_files[i]);
        pch_write_u32(f, l);
        fwrite(g_once_files[i], 1, l, f);
    }
    uint32_t nm = 0;
    for (int i = g_pch_macro_start; i < g_n_macros; i++)
        if (g_macros[i].name[0] != '\0') nm++;
    pch_write_u32(f, nm);
    for (int i = g_pch_macro_start; i < g_n_macros; i++) {
        PpMacro* m = &g_macros[i];
        if (m->name[0] == '\0') continue;
        unsigned char is_fn = m->is_function ? 1 : 0;
        fwrite(&is_fn, 1, 1, f);
        uint32_t nl = (uint32_t)strlen(m->name);
        uint32_t al = m->args ? (uint32_t)strlen(m->args) : 0;
        uint32_t bl = m->body ? (uint32_t)strlen(m->body) : 0;
        pch_write_u32(f, nl);
        pch_write_u32(f, al);
        pch_write_u32(f, bl);
        pch_write_u32(f, (uint32_t)m->line);
        fwrite(m->name, 1, nl, f);
        if (al) fwrite(m->args, 1, al, f);
        if (bl) fwrite(m->body, 1, bl, f);
    }
    fclose(f);
    return 0;
}

static bool load_pch(const char* path, Buf* out) {
    FILE* f = fopen(path, "rb");
    if (!f) return false;
    fseek(f, 0, SEEK_END);
    long sz = ftell(f);
    fseek(f, 0, SEEK_SET);
    if (sz < 16) { fclose(f); return false; }
    unsigned char* buf = xmalloc((size_t)sz);
    if (fread(buf, 1, (size_t)sz, f) != (size_t)sz) { fclose(f); free(buf); return false; }
    fclose(f);
    if (memcmp(buf, "CEKPCH1\0", 8) != 0) { free(buf); return false; }
    size_t off = 8;
    uint32_t exp_len = 0, n_once = 0, nm = 0;
    if (!pch_read_u32(buf, (size_t)sz, &off, &exp_len) || off + exp_len > (size_t)sz) { free(buf); return false; }
    if (exp_len) {
        buf_putn(out, (const char*)(buf + off), exp_len);
        buf_putc(out, '\n');
        off += exp_len;
    }
    if (!pch_read_u32(buf, (size_t)sz, &off, &n_once)) { free(buf); return false; }
    for (uint32_t i = 0; i < n_once; i++) {
        uint32_t l = 0;
        if (!pch_read_u32(buf, (size_t)sz, &off, &l) || off + l > (size_t)sz) { free(buf); return false; }
        if (g_n_once_files < PP_MAX_VISITED) {
            char* p = xmalloc(l + 1);
            memcpy(p, buf + off, l); p[l] = '\0';
            g_once_files[g_n_once_files++] = p;
        }
        off += l;
    }
    if (!pch_read_u32(buf, (size_t)sz, &off, &nm)) { free(buf); return false; }
    for (uint32_t i = 0; i < nm; i++) {
        if (off + 1 > (size_t)sz) { free(buf); return false; }
        bool is_fn = buf[off++] != 0;
        uint32_t nl = 0, al = 0, bl = 0, ln = 0;
        if (!pch_read_u32(buf, (size_t)sz, &off, &nl) ||
            !pch_read_u32(buf, (size_t)sz, &off, &al) ||
            !pch_read_u32(buf, (size_t)sz, &off, &bl) ||
            !pch_read_u32(buf, (size_t)sz, &off, &ln) ||
            off + nl + al + bl > (size_t)sz) { free(buf); return false; }
        char name[MAX_IDENT];
        size_t cnl = nl < MAX_IDENT - 1 ? nl : MAX_IDENT - 1;
        memcpy(name, buf + off, cnl); name[cnl] = '\0';
        off += nl;
        char* args = NULL;
        if (al) { args = xmalloc(al + 1); memcpy(args, buf + off, al); args[al] = '\0'; off += al; }
        char* body = xmalloc(bl + 1);
        if (bl) memcpy(body, buf + off, bl);
        body[bl] = '\0';
        off += bl;
        macro_insert_raw(name, is_fn, args, body, (int)ln);
    }
    free(buf);
    return true;
}

char* preprocess(const char* main_filename, const char* source, const char* std_version, int* errs_out) {
    if (errs_out) *errs_out = 0;
    g_n_macros = 0;
    macro_hash_reset();
    g_n_frames = 0;
    g_n_once_files = 0;
    for (int i = 0; i < g_n_builtin_dirs; i++) free(g_builtin_dirs[i]);
    for (int i = 0; i < g_n_system_dirs; i++) free(g_system_dirs[i]);
    for (int i = 0; i < g_n_once_files; i++) free(g_once_files[i]);
    g_n_once_files = 0;
    free(g_builtin_dirs); g_builtin_dirs = NULL;
    free(g_system_dirs); g_system_dirs = NULL;
    g_n_builtin_dirs = 0; g_n_system_dirs = 0;

    init_include_dirs();
    if (g_n_user_dirs > 0) {
        int n0 = g_n_builtin_dirs;
        g_builtin_dirs = xrealloc(g_builtin_dirs, sizeof(char*) * (n0 + g_n_user_dirs));
        memmove(g_builtin_dirs + g_n_user_dirs, g_builtin_dirs, sizeof(char*) * n0);
        for (int i = 0; i < g_n_user_dirs; i++) g_builtin_dirs[i] = strdup(g_user_dirs[i]);
        g_n_builtin_dirs = n0 + g_n_user_dirs;
    }
    macro_define("__STDC__", false, NULL, strdup("1"), 0);
    macro_define("__STDC_HOSTED__", false, NULL, strdup("1"), 0);
    macro_define("__STDC_UTF_16__", false, NULL, strdup("1"), 0);
    {
        static const struct { const char* name; const char* val; } gcc_types[] = {
            {"__CHAR_TYPE__", "char"}, {"__SHORT_TYPE__", "short int"},
            {"__INT_TYPE__", "int"}, {"__LONG_TYPE__", "long int"},
            {"__LONG_LONG_TYPE__", "long long int"},
            {"__UNSIGNED_CHAR_TYPE__", "unsigned char"},
            {"__UNSIGNED_SHORT_TYPE__", "short unsigned int"},
            {"__UNSIGNED_INT_TYPE__", "unsigned int"},
            {"__UNSIGNED_LONG_TYPE__", "long unsigned int"},
            {"__UNSIGNED_LONG_LONG_TYPE__", "long long unsigned int"},
            {"__FLOAT_TYPE__", "float"}, {"__DOUBLE_TYPE__", "double"},
            {"__LONG_DOUBLE_TYPE__", "long double"},
            {"__SIZE_TYPE__", "long unsigned int"},
            {"__PTRDIFF_TYPE__", "long int"},
            {"__WCHAR_TYPE__", "int"}, {"__WINT_TYPE__", "unsigned int"},
            {"__SIG_ATOMIC_TYPE__", "int"},
            {"__INT8_TYPE__", "signed char"}, {"__INT16_TYPE__", "short int"},
            {"__INT32_TYPE__", "int"}, {"__INT64_TYPE__", "long int"},
            {"__UINT8_TYPE__", "unsigned char"},
            {"__UINT16_TYPE__", "short unsigned int"},
            {"__UINT32_TYPE__", "unsigned int"}, {"__UINT64_TYPE__", "long unsigned int"},
            {"__INT_LEAST8_TYPE__", "signed char"}, {"__INT_LEAST16_TYPE__", "short int"},
            {"__INT_LEAST32_TYPE__", "int"}, {"__INT_LEAST64_TYPE__", "long int"},
            {"__UINT_LEAST8_TYPE__", "unsigned char"},
            {"__UINT_LEAST16_TYPE__", "short unsigned int"},
            {"__UINT_LEAST32_TYPE__", "unsigned int"},
            {"__UINT_LEAST64_TYPE__", "long unsigned int"},
            {"__INT_FAST8_TYPE__", "signed char"}, {"__INT_FAST16_TYPE__", "long int"},
            {"__INT_FAST32_TYPE__", "long int"}, {"__INT_FAST64_TYPE__", "long int"},
            {"__UINT_FAST8_TYPE__", "unsigned char"},
            {"__UINT_FAST16_TYPE__", "long unsigned int"},
            {"__UINT_FAST32_TYPE__", "long unsigned int"},
            {"__UINT_FAST64_TYPE__", "long unsigned int"},
            {"__INTMAX_TYPE__", "long int"}, {"__UINTMAX_TYPE__", "long unsigned int"},
            {"__INTPTR_TYPE__", "long int"}, {"__UINTPTR_TYPE__", "long unsigned int"},
            {"__CHAR16_TYPE__", "short unsigned int"}, {"__CHAR32_TYPE__", "unsigned int"},
            {"__BOOL_TYPE__", "unsigned char"},
            {"__SIZEOF_POINTER__", "8"}, {"__SIZEOF_SHORT__", "2"},
            {"__SIZEOF_INT__", "4"}, {"__SIZEOF_LONG__", "8"},
            {"__SIZEOF_LONG_LONG__", "8"}, {"__SIZEOF_FLOAT__", "4"},
            {"__SIZEOF_DOUBLE__", "8"}, {"__SIZEOF_LONG_DOUBLE__", "16"},
            {"__SIZEOF_CHAR16_T__", "2"}, {"__SIZEOF_CHAR32_T__", "4"},
            {"__SIZEOF_WCHAR_T__", "4"}, {"__SIZEOF_WINT_T__", "4"},
            {"__SIZEOF_PTRDIFF_T__", "8"}, {"__SIZEOF_SIZE_T__", "8"},
            {"__BYTE_ORDER__", "__ORDER_LITTLE_ENDIAN__"},
            {"__FLOAT_WORD_ORDER__", "__ORDER_LITTLE_ENDIAN__"},
            {"__ORDER_LITTLE_ENDIAN__", "1234"}, {"__ORDER_BIG_ENDIAN__", "4321"},
            {"__ORDER_PDP_ENDIAN__", "3412"},
            {"__STDC_IEC_559__", "1"}, {"__STDC_IEC_60559_BFP__", "201404L"},
            {"__STDC_IEC_559_COMPLEX__", "1"}, {"__STDC_IEC_60559_COMPLEX__", "201404L"},
            {"__STDC_ISO_10646__", "201706L"},
        };
        for (unsigned k = 0; k < sizeof(gcc_types) / sizeof(gcc_types[0]); k++)
            macro_define(gcc_types[k].name, false, NULL, strdup(gcc_types[k].val), 0);
    }
    macro_define("__STDC_UTF_32__", false, NULL, strdup("1"), 0);
    macro_define("__STDC_VERSION__", false, NULL, strdup(std_version), 0);
    macro_define("__x86_64__", false, NULL, strdup("1"), 0);
    macro_define("__x86_64", false, NULL, strdup("1"), 0);
    macro_define("__amd64__", false, NULL, strdup("1"), 0);
    macro_define("__amd64", false, NULL, strdup("1"), 0);
    macro_define("__LP64__", false, NULL, strdup("1"), 0);
    macro_define("_LP64", false, NULL, strdup("1"), 0);
    if (g_win64) {
        macro_define("_WIN32", false, NULL, strdup("1"), 0);
        macro_define("_WIN64", false, NULL, strdup("1"), 0);
        macro_define("__WIN32__", false, NULL, strdup("1"), 0);
        macro_define("__WIN64__", false, NULL, strdup("1"), 0);
    } else {
        macro_define("__linux__", false, NULL, strdup("1"), 0);
        macro_define("__linux", false, NULL, strdup("1"), 0);
        macro_define("__unix__", false, NULL, strdup("1"), 0);
        macro_define("__unix", false, NULL, strdup("1"), 0);
        macro_define("__gnu_linux__", false, NULL, strdup("1"), 0);
        macro_define("__ELF__", false, NULL, strdup("1"), 0);
    }
    macro_define("__GNUC__", false, NULL, strdup("13"), 0);
    macro_define("__GNUC_MINOR__", false, NULL, strdup("2"), 0);
    macro_define("__GNUC_PATCHLEVEL__", false, NULL, strdup("0"), 0);
    macro_define("__GNUC_STDC_INLINE__", false, NULL, strdup("1"), 0);
    macro_define("__VERSION__", false, NULL, strdup("\"cek 0.1.0\""), 0);
    g_c23_mode = strcmp(std_version, "202311L") == 0;
    if (g_c23_mode) {
        macro_define("__STDC_EMBED_NOT_FOUND__", false, NULL, strdup("0"), 0);
        macro_define("__STDC_EMBED_FOUND__", false, NULL, strdup("1"), 0);
        macro_define("__STDC_EMBED_EMPTY__", false, NULL, strdup("2"), 0);
    }
    for (int i = 0; i < g_n_user_defines; i++) {
        const char* s = g_user_defines[i];
        const char* eq = strchr(s, '=');
        char* name = eq ? strndup(s, (size_t)(eq - s)) : strdup(s);
        macro_define(name, false, NULL, eq ? strdup(eq + 1) : strdup("1"), 0);
        free(name);
    }
    for (int i = 0; i < g_n_user_undefines; i++) macro_undef(g_user_undefines[i]);
    char date[32] = "\"Jan  1 1970\"";
    char clock_time[32] = "\"00:00:00\"";
    time_t now = time(NULL);
    struct tm* local = now != (time_t)-1 ? localtime(&now) : NULL;
    if (local) {
        strftime(date, sizeof(date), "\"%b %e %Y\"", local);
        strftime(clock_time, sizeof(clock_time), "\"%H:%M:%S\"", local);
    }
    macro_define("__DATE__", false, NULL, strdup(date), 0);
    macro_define("__TIME__", false, NULL, strdup(clock_time), 0);

    int errs = 0;
    Buf out; buf_init(&out);

    g_pch_macro_start = g_n_macros;
    if (g_pch_input) {
        if (!load_pch(g_pch_input, &out)) {
            diag_error(1, 0, "preprocessor: cannot load PCH '%s'", g_pch_input);
            errs++;
        }
    }
    g_main_filename = main_filename;
    g_main_source = (char*)source;
    const char* main_dir = cur_dir_of(main_filename);
    for (int i = 0; i < g_n_include_files; i++) {
        char* abs_path = resolve_include(g_include_files[i], main_dir, true, 0);
        if (!abs_path) { errs++; continue; }
        if (!once_seen(abs_path)) {
            const char* inc_dir = cur_dir_of(abs_path);
            process_lines(&out, abs_path, inc_dir, 1, &errs);
            free((void*)inc_dir);
        }
        free(abs_path);
    }
    process_lines(&out, NULL, main_dir, 0, &errs);
    g_main_source = NULL;

    free((char*)main_dir);

    if (errs_out) *errs_out = errs;
    if (out.text) {
        char* w = out.text, *r = out.text;
        while (*r) { if (*r != '\x01') *w++ = *r; r++; }
        *w = '\0';
    }
    return out.text ? out.text : strdup("");
}

void pp_cleanup(void) {}
