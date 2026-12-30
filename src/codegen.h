#pragma once
// x86-64 System V ABI (AT&T asm)
#include "ast.h"

// アセンブリをファイルに書く(失敗で -1)
int codegen_emit(Program* p, const char* asm_path);
void codegen_set_pic(int on);
void codegen_set_opt(int level);
void codegen_set_win64(int on);
