#pragma once
/* minimal standard <stdio.h> for cc23 */
#include <stddef.h>
#include <stdarg.h>
typedef struct FILE FILE;
extern FILE* stdin;
extern FILE* stdout;
extern FILE* stderr;
int printf(const char* fmt, ...);
int vprintf(const char* fmt, va_list ap);
int vfprintf(FILE* stream, const char* fmt, va_list ap);
int vsnprintf(char* buf, unsigned long n, const char* fmt, va_list ap);
int fprintf(FILE* stream, const char* fmt, ...);
int sprintf(char* buf, const char* fmt, ...);
/* glibc 2.38 and later implement C23 binary-prefix scanning. */
#if __STDC_VERSION__ >= 202311L
#define scanf __isoc23_scanf
#define fscanf __isoc23_fscanf
#define sscanf __isoc23_sscanf
#define vscanf __isoc23_vscanf
#define vfscanf __isoc23_vfscanf
#define vsscanf __isoc23_vsscanf
#endif
int scanf(const char* restrict fmt, ...);
int fscanf(FILE* restrict stream, const char* restrict fmt, ...);
int sscanf(const char* restrict str, const char* restrict fmt, ...);
int vscanf(const char* restrict fmt, va_list ap);
int vfscanf(FILE* restrict stream, const char* restrict fmt, va_list ap);
int vsscanf(const char* restrict str, const char* restrict fmt, va_list ap);
int puts(const char* s);
int putchar(int c);
int fputc(int c, FILE* stream);
int fputs(const char* s, FILE* stream);
int fseek(FILE* stream, long offset, int whence);
long ftell(FILE* stream);
size_t fread(void* buf, size_t size, size_t n, FILE* stream);
size_t fwrite(const void* buf, size_t size, size_t n, FILE* stream);
int fflush(FILE* stream);
int ferror(FILE* stream);
int feof(FILE* stream);
int remove(const char* path);
int rename(const char* oldp, const char* newp);
int getchar(void);
int putchar(int c);
char* fgets(char* buf, int n, FILE* stream);
int snprintf(char* buf, size_t n, const char* fmt, ...);
FILE* fopen(const char* path, const char* mode);
int fclose(FILE* stream);
FILE* tmpfile(void);
int fputs(const char* s, FILE* stream);
