#include <stdio.h>
static void p128(unsigned __int128 v, char* buf, int* n) {
    *n = 0;
    if (v == 0) { buf[(*n)++] = '0'; return; }
    while (v) { buf[(*n)++] = (char)('0' + (int)(v % 10)); v /= 10; }
}
int main(void) {
    char buf[64]; int n;
    /* 34! は 128bit に収まる */
    unsigned __int128 f = 1;
    for (int i = 2; i <= 34; i++) f *= i;
    p128(f, buf, &n);
    while (n--) putchar(buf[n]);
    putchar('\n');
    /* 2 の累乗 */
    for (int i = 0; i <= 127; i += 17) {
        unsigned __int128 p = (unsigned __int128)1 << i;
        p128(p, buf, &n);
        while (n--) putchar(buf[n]);
        putchar(' ');
    }
    putchar('\n');
    /* _BitInt(100) の乗算ラップ */
    unsigned _BitInt(100) a = 1; a <<= 90;
    unsigned _BitInt(100) b = a * a;      /* 180bit 分 → 100bit でラップ */
    printf("%llu %llu\n", (unsigned long long)b, (unsigned long long)(b >> 64));
    /* 除算の連鎖 */
    __int128 x = (__int128)1 << 126;
    for (int i = 0; i < 10; i++) x /= 3;
    printf("%llu %llu\n", (unsigned long long)x, (unsigned long long)(x >> 64));
    /* 剰余の連鎖 */
    unsigned __int128 y = (unsigned __int128)-1;
    for (int i = 0; i < 5; i++) y %= 1000000007;
    printf("%llu %llu\n", (unsigned long long)y, (unsigned long long)(y >> 64));
    /* GCD (128bit) */
    unsigned __int128 g1 = (unsigned __int128)1 << 100, g2 = (unsigned __int128)3 << 80;
    while (g2 != 0) { unsigned __int128 t = g1 % g2; g1 = g2; g2 = t; }
    printf("%llu %llu\n", (unsigned long long)g1, (unsigned long long)(g1 >> 64));
    return 0;
}
