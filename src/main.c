#define _POSIX_C_SOURCE 200809L
#include "common.h"
#include "diag.h"
#include "pp.h"
#include "parse.h"
#include "sema.h"
#include "opt.h"
#include "codegen.h"
#include "asm.h"
#include "link.h"
#include <errno.h>
#include <unistd.h>
#include <sys/wait.h>

#define MAX_SOURCES 128
#define MAX_PASSTHRU 256

static char* read_file(const char* path) {
    FILE* f = fopen(path, "rb");
    if (!f) return NULL;
    if (fseek(f, 0, SEEK_END) != 0) { fclose(f); return NULL; }
    long len = ftell(f);
    if (len < 0 || len > MAX_SRC || fseek(f, 0, SEEK_SET) != 0) { fclose(f); return NULL; }
    char* buf = xmalloc(len + 1);
    if (fread(buf, 1, len, f) != (size_t)len) { fclose(f); free(buf); return NULL; }
    buf[len] = '\0';
    fclose(f);
    return buf;
}

typedef struct {
    const char* sources[MAX_SOURCES];
    const char* assembly[MAX_SOURCES];
    char* link_arguments[MAX_PASSTHRU];
    int source_count;
    int assembly_count;
    int link_argument_count;
    const char* output;
    const char* standard;
    bool only_asm;
    bool only_obj;
    bool only_pp;
    bool emit_pch;
    bool pie;
    bool shared;
    bool pic;
    bool prefer_static;
    bool system_tools;
    bool target_win64;
    int opt_level;
} DriverOptions;

static int wait_for_child(pid_t pid) {
    int status;
    pid_t result;
    do {
        result = waitpid(pid, &status, 0);
    } while (result < 0 && errno == EINTR);
    if (result < 0 || !WIFEXITED(status)) return 1;
    return WEXITSTATUS(status);
}

static int run_cmd(char* const* argv) {
    pid_t pid = fork();
    if (pid < 0) return 1;
    if (pid == 0) {
        execvp(argv[0], argv);
        _exit(127);
    }
    return wait_for_child(pid);
}

static int assemble_with_system_tools(const char* input, const char* output) {
    char* argv[] = { "cc", "-c", "-o", (char*)output, (char*)input, NULL };
    return run_cmd(argv);
}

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

static int link_inputs(const char* output, char** inputs, int count, const DriverOptions* options) {
    if (options->system_tools) return run_link(output, inputs, count);

    link_set_default_libraries();
    link_set_pie(options->pie);
    link_set_shared(options->shared);
    link_set_prefer_static(options->prefer_static);
    link_set_win64(options->target_win64);
    return link_executable(inputs, count, output);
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

static char* preprocess_input(const char* input, const char* standard, int* errors) {
    char* source = read_file(input);
    if (!source) {
        fprintf(stderr, "cek: error: cannot read input file '%s'\n", input);
        return NULL;
    }
    diag_init(input, source);
    char* expanded = preprocess(input, source, standard, errors);
    free(source);
    return expanded;
}

static bool make_temporary_directory(char* path) {
    if (mkdtemp(path)) return true;
    fprintf(stderr, "cek: error: cannot create temporary directory: %s\n", strerror(errno));
    return false;
}

static int compile_one(const char* input, const char* output, bool only_asm,
                       const char* std_version, const DriverOptions* options) {
    pp_set_win64(options->target_win64);
    int perr = 0;
    char* expanded = preprocess_input(input, std_version, &perr);
    if (!expanded) return 1;
    if (getenv("CEK_PP_DUMP")) fputs(expanded, stderr);
    if (perr > 0) {
        fprintf(stderr, "%d preprocessor error%s generated.\n", perr, perr == 1 ? "" : "s");
        free(expanded);
        return 1;
    }

    parse_set_std(strcmp(std_version, "202311L") == 0);
    pp_set_win64(options->target_win64);
    codegen_set_pic(options->shared || options->pic);
    codegen_set_opt(options->opt_level);
    codegen_set_win64(options->target_win64);
    diag_init(input, expanded);
    static const char* kSysvPreamble =
        "typedef struct { unsigned int __gp_offset; unsigned int __fp_offset;"
        " void *__overflow_arg_area; void *__reg_save_area; } __cek_builtin_va_tag;"
        " typedef __cek_builtin_va_tag __builtin_va_list[1];\n";
    static const char* kWin64Preamble =
        "typedef char *__builtin_va_list;\n";
    const char* preamble = options->target_win64 ? kWin64Preamble : kSysvPreamble;
    diag_set_line_offset(-1);
    char* pre_src = xmalloc(strlen(preamble) + strlen(expanded) + 1);
    strcpy(pre_src, preamble);
    strcat(pre_src, expanded);
    int parse_errs = 0;
    Program* prog = parse_program(input, pre_src, &parse_errs);
    if (parse_errs > 0 || diag_errors() > 0) {
        fprintf(stderr, "%d error%s generated.\n", diag_errors(), diag_errors() == 1 ? "" : "s");
        free(pre_src);
        free(expanded);
        return 1;
    }

    int errs = sema_program(prog);
    if (errs > 0) {
        fprintf(stderr, "%d error%s generated.\n", errs, errs == 1 ? "" : "s");
        free(pre_src);
        free(expanded);
        return 1;
    }

    if (options->opt_level > 0) optimize_program(prog, options->opt_level);

    int rc = 0;
    if (!only_asm && !options->system_tools) {
        if (codegen_emit_obj(prog, output) != 0 || diag_errors() > 0) {
            fprintf(stderr, "cek: error: codegen/assembler failed\n");
            rc = 1;
        }
    } else {
        char directory[] = "/tmp/cek-asm.XXXXXX";
        char intermediate[64];
        const char* asm_path = output;
        if (!only_asm) {
            if (!make_temporary_directory(directory)) {
                free(pre_src);
                free(expanded);
                return 1;
            }
            snprintf(intermediate, sizeof(intermediate), "%s/input.s", directory);
            asm_path = intermediate;
        }

        rc = codegen_emit(prog, asm_path);
        if (rc != 0) {
            rc = 1;
        } else if (!only_asm) {
            rc = assemble_with_system_tools(asm_path, output);
            if (rc != 0) fprintf(stderr, "cek: error: assembler failed (exit %d)\n", rc);
        }
        if (!only_asm) {
            unlink(asm_path);
            rmdir(directory);
        }
    }
    free(pre_src);
    free(expanded);
    arena_free(&g_ast_arena);
    return rc;
}

static bool is_asm_file(const char* p) {
    const char* dot = strrchr(p, '.');
    return dot && (strcmp(dot, ".s") == 0 || strcmp(dot, ".S") == 0);
}

static bool is_source_file(const char* p) {
    const char* dot = strrchr(p, '.');
    if (!dot) return true;   // 拡張子なしはソース扱い
    return strcmp(dot, ".c") == 0 || strcmp(dot, ".i") == 0 || strcmp(dot, ".h") == 0;
}

typedef enum {
    ARGUMENT_OK,
    ARGUMENT_EXIT,
    ARGUMENT_ERROR
} ArgumentResult;

static bool add_link_argument(DriverOptions* options, char* argument) {
    if (options->link_argument_count == MAX_PASSTHRU) {
        fprintf(stderr, "cek: error: too many linker arguments\n");
        return false;
    }
    options->link_arguments[options->link_argument_count++] = argument;
    return true;
}

static const char* take_option_value(int argc, char** argv, int* index) {
    if (*index + 1 < argc) return argv[++*index];
    fprintf(stderr, "cek: error: missing argument after '%s'\n", argv[*index]);
    return NULL;
}

static ArgumentResult parse_arguments(int argc, char** argv, DriverOptions* options) {
    // -w はオプションの診断前に適用する。
    bool nowarn = false;
    for (int i = 1; i < argc; i++) if (strcmp(argv[i], "-w") == 0) nowarn = true;
    if (nowarn) diag_set_warnings(false);

    for (int i = 1; i < argc; i++) {
        char* arg = argv[i];
        if (strcmp(arg, "-o") == 0) {
            options->output = take_option_value(argc, argv, &i);
            if (!options->output) return ARGUMENT_ERROR;
        }
        else if (strcmp(arg, "-shared") == 0) { options->shared = 1; }
        else if (strcmp(arg, "-static") == 0) { options->prefer_static = 1; }
        else if (strcmp(arg, "-fPIC") == 0 || strcmp(arg, "-fpic") == 0) { options->pic = 1; }
        else if (strcmp(arg, "-no-pie") == 0 || strcmp(arg, "-fno-pie") == 0) { options->pie = 0; }
        else if (strcmp(arg, "-pie") == 0 || strcmp(arg, "-fPIE") == 0) { options->pie = 1; }
        else if (strcmp(arg, "-S") == 0) { options->only_asm = true; }
        else if (strcmp(arg, "-c") == 0) { options->only_obj = true; }
        else if (strcmp(arg, "-E") == 0) { options->only_pp = true; }
        else if (strcmp(arg, "-x") == 0) {
            const char* lang = take_option_value(argc, argv, &i);
            if (!lang) return ARGUMENT_ERROR;
            options->emit_pch = (strcmp(lang, "c-header") == 0);
        }
        else if (strcmp(arg, "-include-pch") == 0) {
            const char* pch = take_option_value(argc, argv, &i);
            if (!pch) return ARGUMENT_ERROR;
            pp_set_pch_input(pch);
        }
        else if (strcmp(arg, "-include") == 0) {
            const char* hdr = take_option_value(argc, argv, &i);
            if (!hdr) return ARGUMENT_ERROR;
            char pch_path[1024];
            snprintf(pch_path, sizeof(pch_path), "%s.pch", hdr);
            if (access(pch_path, R_OK) == 0) pp_set_pch_input(pch_path);
            else pp_add_include_file(hdr);
        }
        else if (strcmp(arg, "-w") == 0) { diag_set_warnings(false); }
        else if (strcmp(arg, "-MD") == 0 || strcmp(arg, "-MMD") == 0 ||
                 strcmp(arg, "-MP") == 0 || strcmp(arg, "-M") == 0 ||
                 strcmp(arg, "-MM") == 0 || strcmp(arg, "-pipe") == 0) { }
        else if (strcmp(arg, "-Werror") == 0) { }
        else if (strncmp(arg, "-std=", 5) == 0 || strncmp(arg, "--std=", 6) == 0) {
            options->standard = strchr(arg, '=') + 1;
        }
        else if (strcmp(arg, "-std") == 0 || strcmp(arg, "--std") == 0) {
            options->standard = take_option_value(argc, argv, &i);
            if (!options->standard) return ARGUMENT_ERROR;
        }
        else if (strcmp(arg, "--version") == 0) { printf("CEK 0.1.0 (CEK Estas Kompililo, target: x86-64 Linux)\n"); return ARGUMENT_EXIT; }
        else if (strcmp(arg, "-h") == 0 || strcmp(arg, "--help") == 0) {
            printf("usage: cek [-c | -S | -E] [-o OUT] [--std=c11|c17|c23] [-pie|-no-pie] [-shared] INPUT.c ... [LIBS]\n");
            return ARGUMENT_EXIT;
        }
        else if (strcmp(arg, "-nostdinc") == 0) { pp_set_nostdinc(1); }
        else if (strcmp(arg, "-isystem") == 0) {
            const char* value = take_option_value(argc, argv, &i);
            if (!value) return ARGUMENT_ERROR;
            pp_add_system_include_dir(value);
        }
        else if (arg[0] == '-' && (arg[1] == 'I' || arg[1] == 'D' || arg[1] == 'U')) {
            const char* value = arg[2] ? arg + 2 : take_option_value(argc, argv, &i);
            if (!value) return ARGUMENT_ERROR;
            if (arg[1] == 'I') pp_add_include_dir(value);
            else if (arg[1] == 'D') pp_add_define(value);
            else pp_undefine(value);
        }
        else if (strncmp(arg, "-l", 2) == 0 || strncmp(arg, "-L", 2) == 0 ||
                 strncmp(arg, "-Wl,", 4) == 0 || strcmp(arg, "-pthread") == 0 ||
                 strncmp(arg, "-framework", 10) == 0 || strcmp(arg, "-rdynamic") == 0) {
            if (!add_link_argument(options, arg)) return ARGUMENT_ERROR;
        }
        else if (strcmp(arg, "-target") == 0 || strcmp(arg, "--target") == 0) {
            const char* tgt = take_option_value(argc, argv, &i);
            if (!tgt) return ARGUMENT_ERROR;
            if (strstr(tgt, "win") || strcmp(tgt, "pe") == 0) options->target_win64 = true;
            else if (strstr(tgt, "linux")) options->target_win64 = false;
        }
        else if (strncmp(arg, "--target=", 9) == 0 || strncmp(arg, "-target=", 8) == 0) {
            const char* tgt = strchr(arg, '=') + 1;
            if (strstr(tgt, "win") || strcmp(tgt, "pe") == 0) options->target_win64 = true;
            else if (strstr(tgt, "linux")) options->target_win64 = false;
        }
        else if (strncmp(arg, "-O", 2) == 0) {
            if (arg[2] == '\0' || arg[2] == '1') options->opt_level = 1;
            else if (arg[2] == '0') options->opt_level = 0;
            else if (arg[2] == '2' || arg[2] == 's') options->opt_level = 2;
            else if (arg[2] == '3' || arg[2] == 'f') options->opt_level = 3;
            else options->opt_level = 1;
        }
        else if (strncmp(arg, "-g", 2) == 0 || strncmp(arg, "-f", 2) == 0 ||
                 strncmp(arg, "-m", 2) == 0 || strncmp(arg, "-B", 2) == 0 ||
                 strncmp(arg, "--param", 7) == 0) { }
        else if (arg[0] == '-') {
            if (!nowarn && strncmp(arg, "-W", 2) != 0)
                fprintf(stderr, "cek: warning: ignoring unknown option '%s'\n", arg);
        }
        else if (is_asm_file(arg)) {
            if (options->assembly_count == MAX_SOURCES) {
                fprintf(stderr, "cek: error: too many assembly inputs\n");
                return ARGUMENT_ERROR;
            }
            options->assembly[options->assembly_count++] = arg;
        }
        else if (is_source_file(arg)) {
            if (options->source_count == MAX_SOURCES) {
                fprintf(stderr, "cek: error: too many source files\n");
                return ARGUMENT_ERROR;
            }
            options->sources[options->source_count++] = arg;
        }
        else {   // .o / .a など: リンクへ渡す
            if (!add_link_argument(options, arg)) return ARGUMENT_ERROR;
        }
    }
    return ARGUMENT_OK;
}

static int assemble_inputs(const DriverOptions* options) {
    for (int i = 0; i < options->assembly_count; i++) {
        const char* input = options->assembly[i];
        char derived[1024];
        const char* output = options->output;
        if (!output) {
            snprintf(derived, sizeof(derived), "%s", input);
            char* dot = strrchr(derived, '.');
            if (!dot) dot = derived + strlen(derived);
            snprintf(dot, sizeof(derived) - (size_t)(dot - derived), ".o");
            output = derived;
        }
        if (assemble_file(input, output) != 0 || diag_errors() > 0) {
            fprintf(stderr, "cek: error: assembler failed\n");
            return 1;
        }
    }
    return 0;
}

static const char* standard_version(const char* standard) {
    if (strcmp(standard, "c23") == 0) return "202311L";
    if (strcmp(standard, "c17") == 0) return "201710L";
    if (strcmp(standard, "c11") == 0) return "201112L";
    fprintf(stderr, "cek: error: unsupported standard '%s' (use c11, c17 or c23)\n", standard);
    return NULL;
}

static int preprocess_inputs(const DriverOptions* options, const char* standard) {
    if (!options->source_count) {
        fprintf(stderr, "cek: error: -E needs a source file\n");
        return 1;
    }
    for (int i = 0; i < options->source_count; i++) {
        int errors = 0;
        char* expanded = preprocess_input(options->sources[i], standard, &errors);
        if (!expanded) return 1;
        fputs(expanded, stdout);
        free(expanded);
        if (errors) return 1;
    }
    return 0;
}

static int compile_in_child(const char* input, const char* output, bool assembly,
                            const char* standard, const DriverOptions* options) {
    // Each translation unit starts with fresh compiler state in its child.
    pid_t pid = fork();
    if (pid < 0) {
        fprintf(stderr, "cek: error: cannot start compiler process: %s\n", strerror(errno));
        return 1;
    }
    if (pid == 0) _exit(compile_one(input, output, assembly, standard, options));
    return wait_for_child(pid);
}

static int compile_outputs(const DriverOptions* options, const char* standard) {
    bool assembly = options->only_asm;
    if (options->source_count > 1 && options->output) {
        fprintf(stderr, "cek: error: -o requires a single source with -c or -S\n");
        return 1;
    }
    for (int i = 0; i < options->source_count; i++) {
        const char* input = options->sources[i];
        const char* output = options->source_count == 1 ? options->output : NULL;
        char derived[1024];
        if (!output) {
            default_out_name(input, assembly ? ".s" : ".o", derived, sizeof(derived));
            output = derived;
        }
        int rc = options->source_count == 1
            ? compile_one(input, output, assembly, standard, options)
            : compile_in_child(input, output, assembly, standard, options);
        if (rc != 0) return rc;
    }
    return 0;
}

static int link_compiled_sources(const DriverOptions* options, const char* standard) {
    char directory[] = "/tmp/cek-link.XXXXXX";
    if (!make_temporary_directory(directory)) return 1;
    char objects[MAX_SOURCES][64];
    char* inputs[MAX_SOURCES + MAX_PASSTHRU];
    pid_t pids[MAX_SOURCES];
    int nsrc = options->source_count;
    int max_jobs = 16;
    int failed = 0;
    for (int i = 0; i < nsrc; i++) {
        snprintf(objects[i], sizeof(objects[i]), "%s/%d.o", directory, i);
        inputs[i] = objects[i];
        pids[i] = -1;
    }
    // Sort compilation order by file size descending so the heaviest files start first,
    // and let the parent compile a medium/light file after launching all heavy children.
    int order[MAX_SOURCES];
    int prio[MAX_SOURCES];
    long sizes[MAX_SOURCES];
    for (int i = 0; i < nsrc; i++) {
        order[i] = i;
        sizes[i] = 0;
        const char* slash = strrchr(options->sources[i], '/');
        const char* base = slash ? slash + 1 : options->sources[i];
        prio[i] = (strcmp(base, "asm.c") == 0) ? 1 : 0;
        FILE* f = fopen(options->sources[i], "rb");
        if (f) {
            fseek(f, 0, SEEK_END);
            sizes[i] = ftell(f);
            fclose(f);
        }
    }
    for (int i = 1; i < nsrc; i++) {
        int oi = order[i];
        int pi = prio[oi];
        long si = sizes[oi];
        int j = i - 1;
        while (j >= 0 && (prio[order[j]] < pi || (prio[order[j]] == pi && sizes[order[j]] < si))) {
            order[j + 1] = order[j];
            j--;
        }
        order[j + 1] = oi;
    }
    int parent_idx = (nsrc > 1) ? order[nsrc - 1] : 0;
    int n_children = 0;
    int child_idx[MAX_SOURCES];
    int n_reaped = 0;
    int reaped_idx[MAX_SOURCES];
    for (int oi = 0; oi < nsrc; oi++) {
        int i = order[oi];
        if (i == parent_idx) continue;
        if (n_children >= max_jobs) {
            int ridx = child_idx[0];
            int rc = wait_for_child(pids[ridx]);
            if (rc != 0) failed = 1;
            else reaped_idx[n_reaped++] = ridx;
            for (int k = 1; k < n_children; k++) child_idx[k - 1] = child_idx[k];
            n_children--;
        }
        pid_t pid = fork();
        if (pid < 0) {
            fprintf(stderr, "cek: error: cannot start compiler process: %s\n", strerror(errno));
            failed = 1;
            break;
        }
        if (pid == 0) _exit(compile_one(options->sources[i], objects[i], false, standard, options));
        pids[i] = pid;
        child_idx[n_children++] = i;
    }
    bool preload = !failed && !options->system_tools && !options->target_win64 && nsrc > 0;
    if (!failed && nsrc > 0) {
        if (compile_one(options->sources[parent_idx], objects[parent_idx], false, standard, options) != 0)
            failed = 1;
    }
    if (preload && !failed) {
        if (link_preload_begin(nsrc)) {
            if (link_preload_object_at(parent_idx, objects[parent_idx]) != 0) failed = 1;
            unlink(objects[parent_idx]);
            for (int k = 0; k < n_reaped && !failed; k++) {
                int ridx = reaped_idx[k];
                if (link_preload_object_at(ridx, objects[ridx]) != 0) failed = 1;
                unlink(objects[ridx]);
            }
        } else {
            preload = false;
        }
    }
    int remaining = n_children;
    while (remaining > 0) {
        int st = 0;
        pid_t done = waitpid(-1, &st, 0);
        if (done < 0) { failed = 1; break; }
        int child_rc = (WIFEXITED(st) && WEXITSTATUS(st) == 0) ? 0 : 1;
        if (child_rc != 0) failed = 1;
        for (int k = 0; k < n_children; k++) {
            int idx = child_idx[k];
            if (idx >= 0 && pids[idx] == done) {
                if (preload && !failed) {
                    if (link_preload_object_at(idx, objects[idx]) != 0) failed = 1;
                    unlink(objects[idx]);
                }
                child_idx[k] = -1;
                remaining--;
                break;
            }
        }
    }
    if (failed) {
        if (preload) link_preload_abort();
        for (int i = 0; i < nsrc; i++) unlink(objects[i]);
        rmdir(directory);
        return 1;
    }
    int compiled = nsrc;

    int input_count = compiled;
    for (int i = 0; i < options->link_argument_count; i++) {
        char* argument = options->link_arguments[i];
        if (options->system_tools || access(argument, R_OK) == 0)
            inputs[input_count++] = argument;
    }
    int rc = link_inputs(options->output ? options->output : "a.out", inputs, input_count, options);
    if (!preload) {
        for (int i = 0; i < compiled; i++) unlink(objects[i]);
    }
    rmdir(directory);
    if (rc != 0) fprintf(stderr, "cek: error: linker failed (exit %d)\n", rc);
    return rc;
}

static int compile_pch(const DriverOptions* options, const char* standard) {
    if (options->source_count != 1) {
        fprintf(stderr, "cek: error: -x c-header requires a single header input\n");
        return 1;
    }
    const char* input = options->sources[0];
    char derived[1024];
    const char* output = options->output;
    if (!output) {
        snprintf(derived, sizeof(derived), "%s.pch", input);
        output = derived;
    }
    int perr = 0;
    char* expanded = preprocess_input(input, standard, &perr);
    if (!expanded) return 1;
    if (perr > 0) {
        fprintf(stderr, "%d preprocessor error%s generated.\n", perr, perr == 1 ? "" : "s");
        free(expanded);
        return 1;
    }
    if (pp_write_pch(output, expanded) != 0) {
        fprintf(stderr, "cek: error: cannot write PCH '%s'\n", output);
        free(expanded);
        return 1;
    }
    free(expanded);
    return 0;
}

static int run_driver(DriverOptions* options) {
    if (!options->source_count && !options->link_argument_count) {
        if (options->assembly_count) return assemble_inputs(options);
        fprintf(stderr, "cek: error: no input file\n");
        return 1;
    }

    const char* standard = standard_version(options->standard);
    if (!standard) return 1;
    if (options->emit_pch) return compile_pch(options, standard);
    if (options->only_pp) return preprocess_inputs(options, standard);
    if (!options->source_count) {
        int rc = link_inputs(options->output ? options->output : "a.out",
                             options->link_arguments, options->link_argument_count, options);
        if (rc != 0) fprintf(stderr, "cek: error: linker failed (exit %d)\n", rc);
        return rc;
    }
    if (options->only_obj || options->only_asm)
        return compile_outputs(options, standard);
    return link_compiled_sources(options, standard);
}

int main(int argc, char** argv) {
    pp_set_program_path(argc > 0 ? argv[0] : NULL);
    DriverOptions options = {0};
    options.standard = "c23";
    options.pie = true;
    options.system_tools = getenv("CEK_SYSTEM_TOOLS") != NULL;

    ArgumentResult result = parse_arguments(argc, argv, &options);
    if (result == ARGUMENT_EXIT) return 0;
    if (result == ARGUMENT_ERROR) return 1;
    if (!options.target_win64 && options.output) {
        size_t ol = strlen(options.output);
        if (ol > 4 && strcmp(options.output + ol - 4, ".exe") == 0) options.target_win64 = true;
    }
    return run_driver(&options);
}
