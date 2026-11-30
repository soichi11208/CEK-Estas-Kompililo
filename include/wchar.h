#pragma once
/* C23 <wchar.h> — ワイド文字列(glibc インターオペラ) */
#include <stddef.h>
#include <stdio.h>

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
