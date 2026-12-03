#pragma once
#include "common.h"
#include <stdbool.h>
#include <stddef.h>

// cc23 preprocessor.
//
// preprocess() takes the source of a translation unit plus the path of the
// main file and returns the fully-expanded source (heap-allocated, caller
// must free). Included headers are resolved recursively:
//   "..."  -> directory of the including file, then builtin include dir, then system paths
//   <...>  -> builtin include dir, then system paths
// The builtin include dir is the repo's include/ directory (found relative to
// the cc23 executable), containing minimal standard headers shipped with cc23.
//
// Directives supported:
//   #include, #define (object-like & function-like, recursive), #undef,
//   #if / #ifdef / #ifndef / #elif / #else / #endif,
//   #pragma once, #pragma <ignored>, #error, #warning, #line
// Unknown directives are diagnosed and skipped.
//
// The line numbers in the expanded source do not perfectly track the
// included files (directives and includes emit lines but the main file's
// line numbering is preserved for content before/after an include only).

char* preprocess(const char* main_filename, const char* source, const char* std_version, int* errs_out);

// -I <dir>: <...> および "..." の検索で内蔵ディレクトリより先に使う。
void pp_add_include_dir(const char* dir);
// -D NAME[=VALUE]: 事前にマクロを定義する(既定値は 1)。
void pp_add_define(const char* s);
// -U NAME: 既定マクロ(または -D)を無効化する。
void pp_undefine(const char* name);
void pp_add_system_include_dir(const char* dir);
void pp_set_nostdinc(int on);
