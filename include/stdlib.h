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
