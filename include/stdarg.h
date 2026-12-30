#pragma once
/* C23 <stdarg.h> — x86-64 System V ABI 準拠の va_list。
   構造体レイアウトは glibc の __builtin_va_list と同一なので、
   この va_list を vprintf 等の libc 関数へそのまま渡せる。 */
#ifdef _WIN64
typedef char *va_list;
typedef char *__gnuc_va_list;
#else
typedef struct {
    unsigned int gp_offset;   /* 次の GP レジスタ保存スロットへのオフセット */
    unsigned int fp_offset;   /* 次の SSE レジスタ保存スロットへのオフセット */
    void *overflow_arg_area; /* スタック引数領域 */
    void *reg_save_area;     /* レジスタ保存領域 */
} __cek_va_elem;

typedef __cek_va_elem va_list[1];

/* glibc は va_list 以外にも __gnuc_va_list を使う(syslog.h 等) */
typedef __cek_va_elem __gnuc_va_list[1];
#endif

#if __STDC_VERSION__ >= 202311L
#define va_start(ap, ...)  __builtin_va_start(ap)
#else
#define va_start(ap, last) __builtin_va_start(ap)
#endif
#define va_arg(ap, ty)     __builtin_va_arg(ap, ty)
#define va_end(ap)         ((void)(ap))
#define va_copy(dst, src)  __builtin_va_copy(dst, src)
