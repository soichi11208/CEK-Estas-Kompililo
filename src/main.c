// cc23 driver
#define _POSIX_C_SOURCE 200809L
#include "common.h"
#include "diag.h"
#include "pp.h"
#include "parse.h"
#include "sema.h"
#include "codegen.h"
#include "asm.h"
#include "link.h"
#include <unistd.h>
#include <sys/wait.h>

#define MAX_SOURCES 128
#define MAX_PASSTHRU 256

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

// cc を子プロセスで実行する。argv は NULL 終端。
static int g_pie_default = 1;   // 既定は PIE
static int g_shared_mode = 0;   // -shared: 共有ライブラリを作る
static int g_pic_mode = 0;      // -fPIC: 位置独立コード
static int g_static_pref = 0;   // -static: 静的ライブラリを優先

static int run_cmd(char* const* argv) {
    pid_t pid = fork();
    if (pid < 0) return 1;
    if (pid == 0) {
        execvp(argv[0], argv);
        _exit(127);
    }
    int status = 0;
    waitpid(pid, &status, 0);
    return WIFEXITED(status) ? WEXITSTATUS(status) : 1;
}

// cc を呼んでアセンブリを .o にする(リンク時は追加の .o / -l 等を渡す)
static int run_cc(const char* asm_path, const char* out_path, bool only_obj,
                  char* const* extra, int n_extra) {
    char** argv = xmalloc(sizeof(char*) * (n_extra + 8));
    int k = 0;
    argv[k++] = "cc";
    if (only_obj) argv[k++] = "-c";
    argv[k++] = "-o";
    argv[k++] = (char*)out_path;
    argv[k++] = (char*)asm_path;
    for (int i = 0; i < n_extra; i++) argv[k++] = extra[i];
    if (!only_obj) argv[k++] = "-lm";
    argv[k] = NULL;
    int rc = run_cmd(argv);
    free(argv);
    return rc;
}

// オブジェクト/ライブラリ群を cc に渡してリンクする
static int run_link(const char* out_path, char* const* files, int n_files) {
    char** argv = xmalloc(sizeof(char*) * (n_files + 6));
    int k = 0;
    argv[k++] = "cc";
    argv[k++] = "-o";
    argv[k++] = (char*)out_path;
    for (int i = 0; i < n_files; i++) argv[k++] = files[i];
    argv[k++] = "-lm";
    argv[k] = NULL;
    int rc = run_cmd(argv);
    free(argv);
    return rc;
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

// 1 ファイルを前処理〜コード生成し、必要ならアセンブリ/オブジェクトまで書く。
static int compile_one(const char* input, const char* output, bool only_asm, bool only_obj,
                       const char* std_version, char* const* link_extra, int n_link_extra) {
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
    codegen_set_pic(g_shared_mode || g_pic_mode);
    diag_init(input, expanded);
    // コンパイラ組み込みの型定義 (GCC 互換)。
    // 改行を入れないことで以降の行番号をずらさない。
    static const char* kBuiltinPreamble =
        "typedef struct { unsigned int __gp_offset; unsigned int __fp_offset;"
        " void *__overflow_arg_area; void *__reg_save_area; } __cc23_builtin_va_tag;"
        " typedef __cc23_builtin_va_tag __builtin_va_list[1];";
    char* pre_src = xmalloc(strlen(kBuiltinPreamble) + strlen(expanded) + 1);
    strcpy(pre_src, kBuiltinPreamble);
    strcat(pre_src, expanded);
    int parse_errs = 0;
    Program* prog = parse_program(input, pre_src, &parse_errs);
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

    int rc;
    if (getenv("CC23_SYSTEM_TOOLS")) {
        rc = run_cc(asm_path, output, only_obj, link_extra, n_link_extra);
        if (rc != 0) {
            fprintf(stderr, "cc23: error: %s failed (exit %d)\n", only_obj ? "assembler" : "linker", rc);
            unlink(asm_path);
            return rc;
        }
    } else if (only_obj) {
        rc = assemble_file(asm_path, output);
        if (rc != 0 || diag_errors() > 0) {
            fprintf(stderr, "cc23: error: assembler failed\n");
            unlink(asm_path);
            return 1;
        }
    } else {
        // 単一ソース: 自前で .o を作ってから自前リンカで実行ファイルにする
        char obj_path[1024];
        snprintf(obj_path, sizeof(obj_path), "/tmp/cc23-%d.o", (int)getpid());
        rc = assemble_file(asm_path, obj_path);
        if (rc != 0 || diag_errors() > 0) {
            fprintf(stderr, "cc23: error: assembler failed\n");
            unlink(asm_path);
            return 1;
        }
        link_set_default_libraries();
        link_set_pie(g_pie_default);
        link_set_shared(g_shared_mode);
        link_set_prefer_static(g_static_pref);
        // 追加の .o/.so 入力も渡す
        char** objs = xmalloc(sizeof(char*) * (size_t)(n_link_extra + 1));
        int nobjs = 0;
        objs[nobjs++] = obj_path;
        for (int i = 0; i < n_link_extra; i++) {
            if (link_extra[i] && access(link_extra[i], R_OK) == 0) objs[nobjs++] = link_extra[i];
        }
        rc = link_executable(objs, nobjs, output);
        free(objs);
        unlink(obj_path);
        if (rc != 0 || diag_errors() > 0) {
            fprintf(stderr, "cc23: error: linker failed\n");
            unlink(asm_path);
            return 1;
        }
    }
    unlink(asm_path);
    return 0;
}

// 入力の種別(.c/.i/.s ...)を判定する。リンクに回す拡張子は false。
static bool is_asm_file(const char* p) {
    const char* dot = strrchr(p, '.');
    return dot && (strcmp(dot, ".s") == 0 || strcmp(dot, ".S") == 0);
}

static bool is_source_file(const char* p) {
    const char* dot = strrchr(p, '.');
    if (!dot) return true;   // 拡張子なしはソース扱い
    return strcmp(dot, ".c") == 0 || strcmp(dot, ".i") == 0;
}

int main(int argc, char** argv) {
    const char* sources[MAX_SOURCES];
    int n_sources = 0;
    const char* asm_inputs[MAX_SOURCES];
    int n_asm = 0;
    // .o/.a と -l/-L/-Wl 等はリンクコマンドへそのまま渡す
    char* passthru[MAX_PASSTHRU];
    int n_pass = 0;
    const char* output = NULL;
    bool only_asm = false;
    bool only_obj = false;
    bool only_pp = false;
        const char* std_level = "c23";

    // -w は前走査: 未知オプションの警告も黙らせるため
    bool nowarn = false;
    for (int i = 1; i < argc; i++) if (strcmp(argv[i], "-w") == 0) nowarn = true;
    if (nowarn) diag_set_warnings(false);

    for (int i = 1; i < argc; i++) {
        if (strcmp(argv[i], "-o") == 0 && i + 1 < argc) { output = argv[++i]; }
        else if (strcmp(argv[i], "-shared") == 0) { g_shared_mode = 1; }
        else if (strcmp(argv[i], "-static") == 0) { g_static_pref = 1; }
        else if (strcmp(argv[i], "-fPIC") == 0 || strcmp(argv[i], "-fpic") == 0) { g_pic_mode = 1; }
        else if (strcmp(argv[i], "-no-pie") == 0 || strcmp(argv[i], "-fno-pie") == 0) { g_pie_default = 0; }
        else if (strcmp(argv[i], "-pie") == 0 || strcmp(argv[i], "-fPIE") == 0) { g_pie_default = 1; }
        else if (strcmp(argv[i], "-S") == 0) { only_asm = true; }
        else if (strcmp(argv[i], "-c") == 0) { only_obj = true; }
        else if (strcmp(argv[i], "-E") == 0) { only_pp = true; }
        else if (strcmp(argv[i], "-w") == 0) { diag_set_warnings(false); }
        else if (strcmp(argv[i], "-MD") == 0 || strcmp(argv[i], "-MMD") == 0 ||
                 strcmp(argv[i], "-MP") == 0 || strcmp(argv[i], "-M") == 0 ||
                 strcmp(argv[i], "-MM") == 0 || strcmp(argv[i], "-fpic") == 0 ||
                 strcmp(argv[i], "-fPIC") == 0 || strcmp(argv[i], "-pipe") == 0) { /* 依存情報等は未サポート */ }
        else if (strcmp(argv[i], "-Werror") == 0) { /* 警告は出すが失敗はしない従来動作 */ }
        else if ((strncmp(argv[i], "-std=", 5) == 0 || strncmp(argv[i], "--std=", 6) == 0) &&
                 strchr(argv[i], '=') != NULL) {
            std_level = strchr(argv[i], '=') + 1;
        }
        else if (strcmp(argv[i], "-std") == 0 || strcmp(argv[i], "--std") == 0) {
            if (i + 1 >= argc) {
                fprintf(stderr, "cc23: error: missing standard after '%s'\n", argv[i]);
                return 1;
            }
            std_level = argv[++i];
        }
        else if (strcmp(argv[i], "--version") == 0) { printf("cc23 0.1.0 (self-made C compiler, target: x86-64 Linux)\n"); return 0; }
        else if (strcmp(argv[i], "-h") == 0 || strcmp(argv[i], "--help") == 0) {
            printf("usage: cc23 [-c | -S | -E] [-o OUT] [--std=c11|c17|c23] [-pie|-no-pie] [-shared] INPUT.c ... [LIBS]\n");
            return 0;
        }
        else if (strcmp(argv[i], "-nostdinc") == 0) { pp_set_nostdinc(1); }
        else if (strcmp(argv[i], "-isystem") == 0 && i + 1 < argc) { pp_add_system_include_dir(argv[++i]); }
        else if (strcmp(argv[i], "-I") == 0 && i + 1 < argc) { pp_add_include_dir(argv[++i]); }
        else if (strncmp(argv[i], "-I", 2) == 0 && argv[i][2] != '\0') { pp_add_include_dir(argv[i] + 2); }
        else if (strcmp(argv[i], "-D") == 0 && i + 1 < argc) { pp_add_define(argv[++i]); }
        else if (strncmp(argv[i], "-D", 2) == 0 && argv[i][2] != '\0') { pp_add_define(argv[i] + 2); }
        else if (strcmp(argv[i], "-U") == 0 && i + 1 < argc) { pp_undefine(argv[++i]); }
        else if (strncmp(argv[i], "-U", 2) == 0 && argv[i][2] != '\0') { pp_undefine(argv[i] + 2); }
        // リンクに渡す系オプションはcc23では意味を持たない(黙って通過させる)
        else if (strncmp(argv[i], "-l", 2) == 0 || strncmp(argv[i], "-L", 2) == 0 ||
                 strncmp(argv[i], "-Wl,", 4) == 0 || strcmp(argv[i], "-pthread") == 0 ||
                 strncmp(argv[i], "-framework", 10) == 0 || strcmp(argv[i], "-static") == 0 ||
                 strcmp(argv[i], "-shared") == 0 || strcmp(argv[i], "-rdynamic") == 0) {
            if (n_pass < MAX_PASSTHRU) passthru[n_pass++] = argv[i];
        }
        // 最適化/デバッグ情報系は受け付けて無視する
        else if (strncmp(argv[i], "-O", 2) == 0 || strcmp(argv[i], "-g") == 0 ||
                 strncmp(argv[i], "-g", 2) == 0 || strncmp(argv[i], "-f", 2) == 0 ||
                 strncmp(argv[i], "-m", 2) == 0 || strncmp(argv[i], "-B", 2) == 0 ||
                 strncmp(argv[i], "--param", 7) == 0) { /* noop */ }
        else if (argv[i][0] == '-') {
            if (!nowarn && strncmp(argv[i], "-W", 2) != 0)
                fprintf(stderr, "cc23: warning: ignoring unknown option '%s'\n", argv[i]);
        }
        else if (is_asm_file(argv[i])) {
            asm_inputs[n_asm++] = argv[i];
        }
        else if (is_source_file(argv[i])) {
            if (n_sources < MAX_SOURCES) sources[n_sources++] = argv[i];
        }
        else {   // .o / .a など: リンクへ渡す
            if (n_pass < MAX_PASSTHRU) passthru[n_pass++] = argv[i];
        }
    }
    if (n_sources == 0 && n_pass == 0 && n_asm == 0) { fprintf(stderr, "cc23: error: no input file\n"); return 1; }
    // .s 入力: アセンブルする (-o 指定がなければ .o を派生)
    if (n_asm > 0 && n_sources == 0 && n_pass == 0) {
        for (int i = 0; i < n_asm; i++) {
            char out[1024];
            if (output) snprintf(out, sizeof(out), "%s", output);
            else {
                snprintf(out, sizeof(out), "%s", asm_inputs[i]);
                char* dot = strrchr(out, '.');
                if (dot) snprintf(dot, sizeof(out) - (size_t)(dot - out), ".o");
                else snprintf(out + strlen(out), sizeof(out) - strlen(out), ".o");
            }
            if (assemble_file(asm_inputs[i], out) != 0 || diag_errors() > 0) {
                fprintf(stderr, "cc23: error: assembler failed\n");
                return 1;
            }
        }
        return 0;
    }

    const char* std_version;
    if (strcmp(std_level, "c23") == 0) std_version = "202311L";
    else if (strcmp(std_level, "c17") == 0) std_version = "201710L";
    else if (strcmp(std_level, "c11") == 0) std_version = "201112L";
    else {
        fprintf(stderr, "cc23: error: unsupported standard '%s' (use c11, c17 or c23)\n", std_level);
        return 1;
    }

    // 前処理だけ: -E
    if (only_pp) {
        if (n_sources == 0) { fprintf(stderr, "cc23: error: -E needs a source file\n"); return 1; }
        for (int i = 0; i < n_sources; i++) {
            long len = 0;
            char* src = read_file(sources[i], &len);
            if (!src) { fprintf(stderr, "cc23: error: cannot read input file '%s'\n", sources[i]); return 1; }
            diag_init(sources[i], src);
            int perr = 0;
            char* expanded = preprocess(sources[i], src, std_version, &perr);
            free(src);
            if (expanded) fputs(expanded, stdout);
            if (perr > 0) return 1;
        }
        return 0;
    }

    // ソースが無い(.o のリンクのみ)
    if (n_sources == 0) {
        if (!output) output = "a.out";
        int rc;
        if (getenv("CC23_SYSTEM_TOOLS")) rc = run_link(output, passthru, n_pass);
        else {
            link_set_default_libraries();
            link_set_pie(g_pie_default);
        link_set_shared(g_shared_mode);
        link_set_prefer_static(g_static_pref);
            rc = link_executable(passthru, n_pass, output);
        }
        if (rc != 0) fprintf(stderr, "cc23: error: linker failed (exit %d)\n", rc);
        return rc;
    }

    if (n_sources == 1 && (only_asm || only_obj)) {
        char default_out[1024];
        if (!output) {
            default_out_name(sources[0], only_asm ? ".s" : ".o", default_out, sizeof(default_out));
            output = default_out;
        }
        return compile_one(sources[0], output, only_asm, only_obj, std_version, NULL, 0);
    }

    if (only_obj) {
        // -c で複数ソース: 各々をデフォルト名で書く
        for (int i = 0; i < n_sources; i++) {
            char default_out[1024];
            default_out_name(sources[i], ".o", default_out, sizeof(default_out));
            if (compile_one(sources[i], default_out, false, true, std_version, NULL, 0) != 0) return 1;
        }
        return 0;
    }

    // リンク: 各ソースを子プロセスで /tmp の .o にコンパイルし、まとめて cc に渡す。
    // 子プロセスを使うのは、コンパイラのグローバル状態を TU ごとに初期化するため。
    char objs[MAX_SOURCES][1024];
    char* linkv[MAX_PASSTHRU + MAX_SOURCES + 2];
    int n_linkv = 0;
    for (int i = 0; i < n_sources; i++) {
        snprintf(objs[i], sizeof(objs[i]), "/tmp/cc23-%d-%d.o", (int)getpid(), i);
        pid_t pid = fork();
        if (pid < 0) return 1;
        if (pid == 0) _exit(compile_one(sources[i], objs[i], false, true, std_version, NULL, 0));
        int status = 0;
        waitpid(pid, &status, 0);
        if (!(WIFEXITED(status) && WEXITSTATUS(status) == 0)) return 1;
        linkv[n_linkv++] = objs[i];
    }
    if (!output) output = "a.out";
    int rc;
    if (getenv("CC23_SYSTEM_TOOLS")) {
        for (int i = 0; i < n_pass; i++) linkv[n_linkv++] = passthru[i];
        linkv[n_linkv] = NULL;
        rc = run_link(output, linkv, n_linkv);
    } else {
        const char* objs_only[MAX_SOURCES];
        char* extra[MAX_PASSTHRU];
        int n_objs = 0, n_extra = 0;
        for (int i = 0; i < n_sources; i++) objs_only[n_objs++] = objs[i];
        for (int i = 0; i < n_pass; i++)
            if (passthru[i] && access(passthru[i], R_OK) == 0) extra[n_extra++] = passthru[i];
        link_set_default_libraries();
        link_set_pie(g_pie_default);
        link_set_shared(g_shared_mode);
        link_set_prefer_static(g_static_pref);
        char** all = xmalloc(sizeof(char*) * (size_t)(n_objs + n_extra));
        int n_all = 0;
        for (int i = 0; i < n_objs; i++) all[n_all++] = (char*)objs_only[i];
        for (int i = 0; i < n_extra; i++) all[n_all++] = extra[i];
        rc = link_executable(all, n_all, output);
        free(all);
    }
    for (int i = 0; i < n_sources; i++) unlink(objs[i]);
    if (rc != 0) fprintf(stderr, "cc23: error: linker failed (exit %d)\n", rc);
    return rc;
}
