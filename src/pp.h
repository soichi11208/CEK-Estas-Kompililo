#pragma once
#include "common.h"
#include <stdbool.h>
#include <stddef.h>

// 展開結果は呼び出し側が free する。

char* preprocess(const char* main_filename, const char* source, const char* std_version, int* errs_out);

// -I <dir>: <...> および "..." の検索で内蔵ディレクトリより先に使う。
void pp_add_include_dir(const char* dir);
// -D NAME[=VALUE]: 事前にマクロを定義する(既定値は 1)。
void pp_add_define(const char* s);
// -U NAME: 既定マクロ(または -D)を無効化する。
void pp_undefine(const char* name);
void pp_add_system_include_dir(const char* dir);
void pp_set_nostdinc(int on);
void pp_set_program_path(const char* path);
void pp_add_include_file(const char* path);
void pp_set_pch_input(const char* path);
int  pp_write_pch(const char* path, const char* expanded);
void pp_set_win64(int on);
