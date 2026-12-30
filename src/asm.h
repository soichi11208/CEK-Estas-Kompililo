#pragma once
#include <stddef.h>
/* cek 用アセンブラ: AT&T 構文の .s を ELF64 リロケータブルオブジェクトへ */
int assemble_file(const char* asm_path, const char* obj_path);
int assemble_memory(char* text, size_t len, const char* obj_path);

/* Direct streaming binary emitter (for -O0 fast path) */
void asm_stream_begin(void);
void asm_stream_text_line(char* line);
void asm_stream_single_line(char* line);
void asm_stream_bytes(const void* data, size_t n);
void asm_stream_u8(unsigned b);
void asm_stream_disp_rbp(unsigned char rex, unsigned char op, int disp);
void asm_stream_local_label(int id);
void asm_stream_jmp_local(unsigned char op1, unsigned char op2, int id);
void asm_stream_call_sym(const char* sym);
void asm_stream_mov_imm32_reg(int reg, int imm);
void asm_stream_cmp_imm32_rax(int imm);
int  asm_stream_finish(const char* obj_path);
