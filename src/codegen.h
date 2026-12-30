#pragma once
// x86-64 System V ABI (AT&T asm)
#include <stddef.h>
#include "ast.h"

// アセンブリをファイルに書く(失敗で -1)
int codegen_emit(Program* p, const char* asm_path);
// アセンブリをメモリバッファに出力する(失敗で -1, 成功時は *out_buf を free すること)
int codegen_emit_mem(Program* p, char** out_buf, size_t* out_len);
// -O0 向け: アセンブラへ直接バイナリ出力して ELF .o を生成する(失敗で -1)
int codegen_emit_obj(Program* p, const char* obj_path);
void codegen_set_pic(int on);
void codegen_set_opt(int level);
void codegen_set_win64(int on);
