// cc23 driver
#define _POSIX_C_SOURCE 200809L
#include "common.h"
#include "diag.h"
#include "pp.h"
#include "parse.h"
#include "sema.h"
#include "codegen.h"
#include <unistd.h>
#include <sys/wait.h>

static char* read_file(const char* path, long* out_len) {
    FILE* f = fopen(path, "rb");
    if (!f) return NULL;
    fseek(f, 0, SEEK_END);
    long len = ftell(f);
    fseek(f, 0, SEEK_SET);
    if (len < 0 || len > MAX_SRC) { fclose(f); return NULL; }
    char* buf = xmalloc(len + 1);
    if (fread(buf, 1, len, f) != (size_t)len) { fclose(f); free(buf); return NULL; }
    buf[len] = '\0';
    fclose(f);
    if (out_len) *out_len = len;
    return buf;
}

static int run_cc(const char* asm_path, const char* out_path, bool only_obj) {
    pid_t pid = fork();
    if (pid < 0) return 1;
    if (pid == 0) {
        if (only_obj) execlp("cc", "cc", "-c", "-o", out_path, asm_path, (char*)NULL);
        else execlp("cc", "cc", "-o", out_path, asm_path, "-lm", (char*)NULL);
        _exit(127);
    }
    int status = 0;
    waitpid(pid, &status, 0);
    return WIFEXITED(status) ? WEXITSTATUS(status) : 1;
}

static void default_out_name(const char* input, const char* ext, char* buf, size_t cap) {
    const char* slash = strrchr(input, '/');
    const char* base = slash ? slash + 1 : input;
    const char* dot = strrchr(base, '.');
    size_t stem_len = dot ? (size_t)(dot - base) : strlen(base);
    if (stem_len + strlen(ext) + 1 > cap) stem_len = cap - strlen(ext) - 1;
    memcpy(buf, base, stem_len);
    strcpy(buf + stem_len, ext);
}

int main(int argc, char** argv) {
    const char* input = NULL;
    const char* output = NULL;
    bool only_asm = false;
    bool only_obj = false;
    const char* std_level = "c23";

    for (int i = 1; i < argc; i++) {
        if (strcmp(argv[i], "-o") == 0 && i + 1 < argc) { output = argv[++i]; }
        else if (strcmp(argv[i], "-S") == 0) { only_asm = true; }
        else if (strcmp(argv[i], "-c") == 0) { only_obj = true; }
        else if (strncmp(argv[i], "--std=", 6) == 0) { std_level = argv[i] + 6; }
        else if (strncmp(argv[i], "-std=", 5) == 0) { std_level = argv[i] + 5; }
        else if (strcmp(argv[i], "-std") == 0 || strcmp(argv[i], "--std") == 0) {
            if (i + 1 >= argc) {
                fprintf(stderr, "cc23: error: missing standard after '%s'\n", argv[i]);
                return 1;
            }
            std_level = argv[++i];
        }
        else if (strcmp(argv[i], "--version") == 0) { printf("cc23 0.1.0 (self-made C compiler, target: x86-64 Linux)\n"); return 0; }
        else if (strcmp(argv[i], "-h") == 0 || strcmp(argv[i], "--help") == 0) {
            printf("usage: cc23 [-o OUT | -S] [--std=c11|c17|c23] INPUT.c\n");
            return 0;
        }
        else if (strcmp(argv[i], "-I") == 0 && i + 1 < argc) { pp_add_include_dir(argv[++i]); }
        else if (strncmp(argv[i], "-I", 2) == 0 && argv[i][2] != '\0') { pp_add_include_dir(argv[i] + 2); }
        else if (strcmp(argv[i], "-D") == 0 && i + 1 < argc) { pp_add_define(argv[++i]); }
        else if (strncmp(argv[i], "-D", 2) == 0 && argv[i][2] != '\0') { pp_add_define(argv[i] + 2); }
        else if (argv[i][0] == '-') { fprintf(stderr, "cc23: warning: ignoring unknown option '%s'\n", argv[i]); }
        else input = argv[i];
    }
    if (!input) { fprintf(stderr, "cc23: error: no input file\n"); return 1; }
    char default_out[1024];
    if (!output) {
        if (only_asm) default_out_name(input, ".s", default_out, sizeof(default_out));
        else if (only_obj) default_out_name(input, ".o", default_out, sizeof(default_out));
        else snprintf(default_out, sizeof(default_out), "a.out");
        output = default_out;
    }
    const char* std_version;
    if (strcmp(std_level, "c23") == 0) std_version = "202311L";
    else if (strcmp(std_level, "c17") == 0) std_version = "201710L";
    else if (strcmp(std_level, "c11") == 0) std_version = "201112L";
    else {
        fprintf(stderr, "cc23: error: unsupported standard '%s' (use c11, c17 or c23)\n", std_level);
        return 1;
    }

    long len = 0;
    char* src = read_file(input, &len);
    if (!src) { fprintf(stderr, "cc23: error: cannot read input file '%s'\n", input); return 1; }

    // 1) 前処理(エラーは diag で報告し、ここで終了)
    diag_init(input, src);
    int perr = 0;
    char* expanded = preprocess(input, src, std_version, &perr);
    free(src);
    if (getenv("CC23_PP_DUMP")) fputs(expanded, stderr);
    if (perr > 0) {
        fprintf(stderr, "%d preprocessor error%s generated.\n", perr, perr == 1 ? "" : "s");
        free(expanded);
        return 1;
    }

    // 2) 字句解析・構文解析(展開後ソースに対して)
    parse_set_std(strcmp(std_version, "202311L") == 0);
    diag_init(input, expanded);
    int parse_errs = 0;
    Program* prog = parse_program(input, expanded, &parse_errs);
    if (parse_errs > 0 || diag_errors() > 0) {
        fprintf(stderr, "%d error%s generated.\n", diag_errors(), diag_errors() == 1 ? "" : "s");
        free(expanded);
        return 1;
    }

    int errs = sema_program(prog);
    if (errs > 0) {
        fprintf(stderr, "%d error%s generated.\n", errs, errs == 1 ? "" : "s");
        return 1;
    }

    char asm_path[1024];
    if (only_asm) snprintf(asm_path, sizeof(asm_path), "%s", output);
    else snprintf(asm_path, sizeof(asm_path), "/tmp/cc23-%d.s", (int)getpid());

    int cg_rc = codegen_emit(prog, asm_path);
    free(expanded);
    if (cg_rc != 0) return 1;

    if (only_asm) return 0;

    int rc = run_cc(asm_path, output, only_obj);
    unlink(asm_path);
    if (rc != 0) {
        fprintf(stderr, "cc23: error: %s failed (exit %d)\n", only_obj ? "assembler" : "linker", rc);
        return rc;
    }
    return 0;
}
