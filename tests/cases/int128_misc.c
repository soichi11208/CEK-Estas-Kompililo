#include <stdio.h>
struct S2 { __int128 a; __int128 b; };
static struct S2 mk(__int128 x) { struct S2 s = { x, x + 1 }; return s; }
static __int128 g1 = (__int128)1 << 100;
static unsigned __int128 g2 = (unsigned __int128)-1;
static __int128 g3 = -123456789012345LL;
static void pw(const char* t, __int128 v) {
    printf("%s %llu:%llu\n", t, (unsigned long long)v, (unsigned long long)(v >> 64));
}
int main(void) {
    pw("g1", g1);
    printf("g2 %llu:%llu\n", (unsigned long long)g2, (unsigned long long)(g2 >> 64));
    pw("g3", g3);
    struct S2 s = mk((__int128)1 << 90);
    pw("s.a", s.a); pw("s.b", s.b);
    unsigned __int128 u = (unsigned __int128)-1;
    __int128 si = (__int128)-1;
    printf("ucmp %d %d\n", (int)(u > 0), (int)(si < 0));
    printf("mixcmp %d\n", (int)(u > (unsigned __int128)si));   /* 両方 2^128-1 → 偽 */
    __int128 c = (u > 0) ? (__int128)11 : (__int128)22;
    pw("tern", c);
    __int128 loop = 0;
    for (int i = 0; i < 5; i++) loop += (__int128)1 << (i * 30);
    pw("loop", loop);
    __int128 w = 0;
    while (w < ((__int128)1 << 100)) w += (__int128)1 << 98;
    pw("while", w);
    return 0;
}
