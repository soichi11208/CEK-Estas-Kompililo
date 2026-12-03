#pragma once
/* C23 <setjmp.h> — glibc の setjmp/longjmp と互換。
   glibc x86-64 の jmp_buf は ~168 バイト(__jmp_buf[8] + sigmask)なので
   十分な大きさのバッファを確保する(本コンパイラの関数は全値を
   フレームに退避し callee-saved レジスタを使わないため直接利用可能)。 */
typedef char jmp_buf[256];
typedef char sigjmp_buf[256];

int setjmp(jmp_buf env);
int _setjmp(jmp_buf env);
void longjmp(jmp_buf env, int val);
void siglongjmp(sigjmp_buf env, int val);
/* glibc は sigsetjmp を __sigsetjmp のマクロとして提供する */
int __sigsetjmp(sigjmp_buf env, int savemask);
#define sigsetjmp(env, savemask) __sigsetjmp(env, savemask)
