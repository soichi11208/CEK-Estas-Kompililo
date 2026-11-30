#include <locale.h>
#include <stdio.h>
#include <uchar.h>
#include <wchar.h>

#if __STDC_UTF_16__ != 1 || __STDC_UTF_32__ != 1
#error missing UTF encoding macros
#endif

int main(void) {
    if (!setlocale(LC_CTYPE, "C.UTF-8")) return 1;
    const char input[] = "\xf0\x9f\x99\x82";
    mbstate_t from8 = {0}, to8 = {0};
    mbstate_t from16 = {0}, to16 = {0};
    mbstate_t from32 = {0}, to32 = {0};
    char output[8] = {0};
    char8_t unit8 = 0;
    char16_t high = 0, low = 0;
    char32_t unit32 = 0;

    if (mbrtoc16(&high, input, 2, &from16) != (size_t)-2) return 2;
    if (mbrtoc16(&high, input + 2, 2, &from16) != 2) return 3;
    if (mbrtoc16(&low, "", 1, &from16) != (size_t)-3 || !mbsinit(&from16)) return 4;
    if (c16rtomb(output, high, &to16) != 0 || c16rtomb(output, low, &to16) != 4) return 5;
    printf("%x %x %s\n", (unsigned)high, (unsigned)low, output);

    if (mbrtoc32(&unit32, input, 4, &from32) != 4 ||
        c32rtomb(output, unit32, &to32) != 4 || !mbsinit(&to32)) return 6;
    printf("%x %s\n", (unsigned)unit32, output);

    for (int i = 0; i < 4; i++) {
        size_t consumed = mbrtoc8(&unit8, input, 4, &from8);
        if (consumed != (i == 0 ? (size_t)4 : (size_t)-3)) return 7;
        if (c8rtomb(output, unit8, &to8) != (i == 3 ? (size_t)4 : (size_t)0)) return 8;
        if (unit8 != (unsigned char)input[i]) return 9;
    }
    printf("%s\n", output);
    return 0;
}
