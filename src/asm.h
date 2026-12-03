#pragma once
/* cc23 用アセンブラ: AT&T 構文の .s を ELF64 リロケータブルオブジェクトへ */
int assemble_file(const char* asm_path, const char* obj_path);
