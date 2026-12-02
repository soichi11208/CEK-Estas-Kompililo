#include "diag.h"

static const char* g_file = "<input>";
static const char* g_src = NULL;
static int g_errors = 0;

static int line_of(int line, const char** out_line, int* out_line_len) {
    int count = 1;
    const char* cur = g_src;
    while (cur && *cur) {
        if (count == line) break;
        if (*cur == '\n') count++;
        cur++;
    }
    if (!cur || *cur == '\0') { *out_line = ""; *out_line_len = 0; return 0; }
    *out_line = cur;
    const char* end = cur;
    while (*end && *end != '\n') end++;
    *out_line_len = (int)(end - cur);
    return 1;
}

static void emit(const char* kind, int line, int col, const char* msg) {
    fprintf(stderr, "%s: %s\n", kind, msg);
    fprintf(stderr, "  --> %s:%d:%d\n", g_file, line, col);
    const char* line_text = ""; int line_len = 0;
    if (line_of(line, &line_text, &line_len)) {
        fprintf(stderr, "   |\n");
        fprintf(stderr, "%3d | ", line);
        fwrite(line_text, 1, line_len, stderr);
        fputc('\n', stderr);
        fprintf(stderr, "   | ");
        for (int i = 0; i < col - 1; i++) fputc(' ', stderr);
        fprintf(stderr, "^\n");
    }
}

void diag_init(const char* filename, const char* source) {
    g_file = filename;
    g_src = source;
    g_errors = 0;
}

void diag_error(int line, int col, const char* fmt, ...) {
    va_list ap; va_start(ap, fmt);
    char buf[1024];
    vsnprintf(buf, sizeof(buf), fmt, ap);
    va_end(ap);
    g_errors++;
    if (g_errors > 50) return;  // エラー嵐の防止
    emit("error", line, col, buf);
}

static bool g_warnings_enabled = true;

void diag_set_warnings(bool enable) { g_warnings_enabled = enable; }

void diag_warn(int line, int col, const char* fmt, ...) {
    if (!g_warnings_enabled) return;
    va_list ap; va_start(ap, fmt);
    char buf[1024];
    vsnprintf(buf, sizeof(buf), fmt, ap);
    va_end(ap);
    emit("warning", line, col, buf);
}

void diag_fatal(const char* fmt, ...) {
    va_list ap; va_start(ap, fmt);
    char buf[1024];
    vsnprintf(buf, sizeof(buf), fmt, ap);
    va_end(ap);
    fprintf(stderr, "error: %s\n", buf);
    exit(1);
}

int diag_errors(void) { return g_errors; }
