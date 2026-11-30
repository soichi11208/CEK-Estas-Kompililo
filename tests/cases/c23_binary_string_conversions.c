#include <inttypes.h>
#include <stdio.h>
#include <stdlib.h>
#include <wchar.h>

int main(void) {
    char *tail;
    wchar_t *wide_tail;
    long (*convert)(const char *, char **, int) = strtol;
    if (convert(" -0B101010z", &tail, 0) != -42 || *tail != 'z')
        return 1;
    if (strtoll("+0b101010x", &tail, 2) != 42 || *tail != 'x')
        return 2;
    if (strtoul("0b10102", &tail, 2) != 10 || *tail != '2')
        return 3;
    if (strtoull("0b101010", &tail, 16) != 0xb101010ull || *tail)
        return 4;
    if (strtoimax("0b101010", &tail, 0) != 42 || *tail ||
        strtoumax("0b101010", &tail, 2) != 42 || *tail)
        return 5;
    if (wcstol(L"0b101010z", &wide_tail, 0) != 42 || *wide_tail != L'z' ||
        wcstoll(L"0B101010", &wide_tail, 2) != 42 || *wide_tail ||
        wcstoul(L"0b101010", &wide_tail, 0) != 42 || *wide_tail ||
        wcstoull(L"0B101010", &wide_tail, 2) != 42 || *wide_tail ||
        wcstoimax(L"-0b101010", &wide_tail, 0) != -42 || *wide_tail ||
        wcstoumax(L"0B101010", &wide_tail, 2) != 42 || *wide_tail)
        return 6;
    printf("%ld\n", convert("0b101010", 0, 2));
    return 0;
}
