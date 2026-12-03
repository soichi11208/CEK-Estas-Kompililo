#include <stdio.h>
#include <uchar.h>
#include <string.h>
int main(void) {
    char8_t u8s[8] = u8"hi";
    char16_t u16s[8] = u"hi";
    char32_t u32s[8] = U"hi";
    printf("%d %d %d %zu %zu\n", (int)u8s[0], (int)u16s[1], (int)u32s[1], sizeof(u8s), sizeof("hi"));
    /* char16 <-> マルチバイト */
    mbstate_t st; memset(&st, 0, sizeof st);
    char16_t out16[4]; size_t n = mbrtoc16(out16, "A", 1, &st);
    printf("mbrtoc16 %zu %d\n", n, (int)out16[0]);
    memset(&st, 0, sizeof st);
    char32_t out32[4]; n = mbrtoc32(out32, "A", 1, &st);
    printf("mbrtoc32 %zu %d\n", n, (int)out32[0]);
    char mb[8]; memset(&st, 0, sizeof st);
    size_t m = c16rtomb(mb, u'Z', &st);
    printf("c16rtomb %zu %c\n", m, mb[0]);
    return 0;
}
