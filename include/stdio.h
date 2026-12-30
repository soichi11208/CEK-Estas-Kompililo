#pragma once
/* minimal standard <stdio.h> for cek */
#include <stddef.h>
#include <stdarg.h>
/* glibc の <stdio.h> と同じタグ名にして、両方が見える翻訳単位でも
   FILE が同一型になるようにする(違うタグだと関数宣言が競合する)。 */
typedef struct _IO_FILE FILE;
#define _IOFBF 0
#define _IOLBF 1
#define _IONBF 2
#define EOF (-1)
#define SEEK_SET 0
#define SEEK_CUR 1
#define SEEK_END 2
#define BUFSIZ 1024
#define FILENAME_MAX 4096
#define L_tmpnam 20
#define TMP_MAX 238328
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
/* POSIX / 入出力の追加宣言 */
int fgetc(FILE* stream);
int getc(FILE* stream);
int ungetc(int c, FILE* stream);
void rewind(FILE* stream);
int setvbuf(FILE* stream, char* buf, int mode, size_t size);
void setbuf(FILE* stream, char* buf);
FILE* freopen(const char* path, const char* mode, FILE* stream);
/* LP64 では off_t = long */
int fseeko(FILE* stream, long offset, int whence);
long ftello(FILE* stream);
int putc(int c, FILE* stream);
int getchar(void);
void clearerr(FILE* stream);

/* ---- 追加分 ---- */
typedef struct { long __pos; } fpos_t;
int perror(const char* s);
int fgetpos(FILE* stream, fpos_t* pos);
int fsetpos(FILE* stream, const fpos_t* pos);

int vsprintf(char* buf, const char* fmt, va_list ap);
char* tmpnam(char* buf);
