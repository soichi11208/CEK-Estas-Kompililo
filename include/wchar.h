#pragma once
/* C23 <wchar.h> — ワイド文字列(glibc インターオペラ) */
#include <stddef.h>
#include <stdio.h>
#include <time.h>

typedef unsigned int wint_t;   /* C 標準: wint_t は wchar.h で定義 */

/* Layout used by glibc on Linux x86-64. */
typedef struct {
    int __count;
    union {
        unsigned int __wch;
        char __wchb[4];
    } __value;
} mbstate_t;

size_t wcslen(const wchar_t *s);
wchar_t *wcscpy(wchar_t *dst, const wchar_t *src);
wchar_t *wcscat(wchar_t *dst, const wchar_t *src);
int wcscmp(const wchar_t *a, const wchar_t *b);
int wprintf(const wchar_t *fmt, ...);

#if __STDC_VERSION__ >= 202311L
#define wscanf __isoc23_wscanf
#define fwscanf __isoc23_fwscanf
#define swscanf __isoc23_swscanf
#define vwscanf __isoc23_vwscanf
#define vfwscanf __isoc23_vfwscanf
#define vswscanf __isoc23_vswscanf
#endif
int wscanf(const wchar_t* restrict fmt, ...);
int fwscanf(FILE* restrict stream, const wchar_t* restrict fmt, ...);
int swscanf(const wchar_t* restrict str, const wchar_t* restrict fmt, ...);
int vwscanf(const wchar_t* restrict fmt, va_list ap);
int vfwscanf(FILE* restrict stream, const wchar_t* restrict fmt, va_list ap);
int vswscanf(const wchar_t* restrict str, const wchar_t* restrict fmt, va_list ap);

/* マルチバイト ⇔ ワイド変換(glibc) */
size_t mbstowcs(wchar_t *dst, const char *src, size_t n);
size_t wcstombs(char *dst, const wchar_t *src, size_t n);
int mbsinit(const mbstate_t *state);
size_t mbrlen(const char *restrict input, size_t length, mbstate_t *restrict state);
size_t mbrtowc(wchar_t *restrict output, const char *restrict input,
              size_t length, mbstate_t *restrict state);
size_t wcrtomb(char *restrict output, wchar_t unit, mbstate_t *restrict state);
size_t mbsrtowcs(wchar_t *restrict output, const char **restrict input,
                 size_t length, mbstate_t *restrict state);
size_t wcsrtombs(char *restrict output, const wchar_t **restrict input,
                 size_t length, mbstate_t *restrict state);

/* glibc 2.38 and later provide the C23 binary-prefix conversions. */
#if __STDC_VERSION__ >= 202311L
#define wcstol __isoc23_wcstol
#define wcstoll __isoc23_wcstoll
#define wcstoul __isoc23_wcstoul
#define wcstoull __isoc23_wcstoull
#endif
long wcstol(const wchar_t* s, wchar_t** endp, int base);
long long wcstoll(const wchar_t* s, wchar_t** endp, int base);
unsigned long wcstoul(const wchar_t* s, wchar_t** endp, int base);
unsigned long long wcstoull(const wchar_t* s, wchar_t** endp, int base);

/* ---- ワイド文字列の残り ---- */
wchar_t* wcsncpy(wchar_t* dst, const wchar_t* src, size_t n);
wchar_t* wcsncat(wchar_t* dst, const wchar_t* src, size_t n);
int wcsncmp(const wchar_t* a, const wchar_t* b, size_t n);
size_t wcsnlen(const wchar_t* s, size_t max);
wchar_t* wcschr(const wchar_t* s, wchar_t c);
wchar_t* wcsrchr(const wchar_t* s, wchar_t c);
wchar_t* wcsstr(const wchar_t* hay, const wchar_t* needle);
wchar_t* wcspbrk(const wchar_t* s, const wchar_t* accept);
size_t wcsspn(const wchar_t* s, const wchar_t* accept);
size_t wcscspn(const wchar_t* s, const wchar_t* reject);
int wcscoll(const wchar_t* a, const wchar_t* b);
size_t wcsxfrm(wchar_t* dst, const wchar_t* src, size_t n);
wchar_t* wcsdup(const wchar_t* s);
long wcstol(const wchar_t* s, wchar_t** endp, int base);
unsigned long wcstoul(const wchar_t* s, wchar_t** endp, int base);
long long wcstoll(const wchar_t* s, wchar_t** endp, int base);
double wcstod(const wchar_t* s, wchar_t** endp);
float wcstof(const wchar_t* s, wchar_t** endp);
long double wcstold(const wchar_t* s, wchar_t** endp);
int wctob(wint_t c);
wint_t btowc(int c);
int fwide(FILE* stream, int mode);
size_t wcsftime(wchar_t* buf, size_t max, const wchar_t* fmt, const struct tm* tm);
wchar_t* wmemcpy(wchar_t* dst, const wchar_t* src, size_t n);
wchar_t* wmemmove(wchar_t* dst, const wchar_t* src, size_t n);
int wmemcmp(const wchar_t* a, const wchar_t* b, size_t n);
wchar_t* wmemset(wchar_t* s, wchar_t c, size_t n);
wchar_t* wmemchr(const wchar_t* s, wchar_t c, size_t n);
size_t wcrtomb(char* s, wchar_t wc, mbstate_t* ps);
size_t wcsrtombs(char* dst, const wchar_t** src, size_t len, mbstate_t* ps);
size_t mbsrtowcs(wchar_t* dst, const char** src, size_t len, mbstate_t* ps);

/* ---- ワイド版 printf ---- */
int fwprintf(FILE* stream, const wchar_t* fmt, ...);
int swprintf(wchar_t* buf, size_t n, const wchar_t* fmt, ...);
int vfwprintf(FILE* stream, const wchar_t* fmt, va_list ap);
int vswprintf(wchar_t* buf, size_t n, const wchar_t* fmt, va_list ap);
