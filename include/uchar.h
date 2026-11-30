#pragma once
#include <stdint.h>
#include <wchar.h>

typedef unsigned char char8_t;
typedef uint16_t char16_t;
typedef uint32_t char32_t;

#if __STDC_VERSION__ >= 202311L
size_t mbrtoc8(char8_t *restrict output, const char *restrict input,
              size_t length, mbstate_t *restrict state);
size_t c8rtomb(char *restrict output, char8_t unit, mbstate_t *restrict state);
#endif

size_t mbrtoc16(char16_t *restrict output, const char *restrict input,
               size_t length, mbstate_t *restrict state);
size_t c16rtomb(char *restrict output, char16_t unit, mbstate_t *restrict state);
size_t mbrtoc32(char32_t *restrict output, const char *restrict input,
               size_t length, mbstate_t *restrict state);
size_t c32rtomb(char *restrict output, char32_t unit, mbstate_t *restrict state);
