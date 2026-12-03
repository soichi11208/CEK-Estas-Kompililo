#pragma once
/* minimal standard <stdlib.h> for cc23 */
#include <stddef.h>
#define EXIT_SUCCESS 0
#define EXIT_FAILURE 1
void exit(int code);
void abort(void);
int atexit(void (*func)(void));
void _Exit(int code);
void quick_exit(int code);
int at_quick_exit(void (*func)(void));
typedef struct { int quot; int rem; } div_t;
typedef struct { long quot; long rem; } ldiv_t;
div_t div(int numer, int denom);
ldiv_t ldiv(long numer, long denom);
void* malloc(size_t n);
void* calloc(size_t n, size_t sz);
void* realloc(void* p, size_t n);
void free(void* p);
float strtof(const char* s, char** endp);
double strtod(const char* s, char** endp);
long double strtold(const char* s, char** endp);
size_t mbstowcs(wchar_t *restrict dst, const char *restrict src, size_t n);
size_t wcstombs(char *restrict dst, const wchar_t *restrict src, size_t n);
/* glibc 2.38 and later provide the C23 binary-prefix conversions. */
#if __STDC_VERSION__ >= 202311L
#define strtol __isoc23_strtol
#define strtoll __isoc23_strtoll
#define strtoul __isoc23_strtoul
#define strtoull __isoc23_strtoull
#endif
long strtol(const char* s, char** endp, int base);
long long strtoll(const char* s, char** endp, int base);
unsigned long strtoul(const char* s, char** endp, int base);
unsigned long long strtoull(const char* s, char** endp, int base);
char* getenv(const char* name);
void abort(void);
int abs(int x);
long labs(long x);
void qsort(void* base, size_t n, size_t sz, int (*cmp)(const void*, const void*));
void* bsearch(const void* key, const void* base, size_t n, size_t sz, int (*cmp)(const void*, const void*));
char* realpath(const char* path, char* resolved);
char* mkdtemp(char* template_name);
int mkstemp(char* template_name);
int atoi(const char* s);
long atol(const char* s);
long long atoll(const char* s);
int abs(int n);
#define RAND_MAX 2147483647
int rand(void);
int rand_r(unsigned int* seed);
void srand(unsigned int seed);
/* C11 */
void* aligned_alloc(unsigned long alignment, unsigned long size);

/* ---- C11/C23 追加分 ---- */
double atof(const char* s);
float strtof(const char* s, char** endp);
long double strtold(const char* s, char** endp);
long long llabs(long long x);
typedef struct { long long quot; long long rem; } lldiv_t;
lldiv_t lldiv(long long num, long long den);
int system(const char* cmd);
#ifndef RAND_MAX
#define RAND_MAX 2147483647
#endif
/* C23: サイズ指定解放とメモリ整列照会 */
void free_sized(void* ptr, size_t size);
void free_aligned_sized(void* ptr, size_t alignment, size_t size);
size_t memalignment(const void* ptr);
/* C23: 浮動小数 → 文字列 */
int strfromd(char* str, size_t n, const char* fmt, double fp);
int strfromf(char* str, size_t n, const char* fmt, float fp);
int strfroml(char* str, size_t n, const char* fmt, long double fp);
/* C23: 整数 → 文字列 (xtoa) は規格外のため無し */
