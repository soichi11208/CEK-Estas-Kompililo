#include <stdio.h>

static void p128(unsigned __int128 v) {
    char buf[64];
    int n = 0;
    if (v == 0) { printf("0"); return; }
    while (v != 0) { buf[n++] = (char)('0' + (int)(v % 10)); v /= 10; }
    while (n--) putchar(buf[n]);
}
static void ps128(__int128 v) {
    if (v < 0) { printf("-"); p128((unsigned __int128)0 - (unsigned __int128)v); }
    else p128((unsigned __int128)v);
}

int main(void) {
    __int128 a = 1, b = 2;
    a <<= 100;                      /* 2^100 */
    p128((unsigned __int128)a); printf("\n");
    b <<= 64;                       /* 2^64 */
    p128((unsigned __int128)b); printf("\n");
    printf("%d %d %d %d\n", a > b, a < b, a == b, a != b);
    __int128 c = a + b;
    p128((unsigned __int128)c); printf("\n");
    __int128 d = a - b;
    p128((unsigned __int128)d); printf("\n");
    __int128 e = b * 3;
    p128((unsigned __int128)e); printf("\n");
    __int128 f = e / 2;
    p128((unsigned __int128)f); printf("\n");
    __int128 g = e % 5;
    p128((unsigned __int128)g); printf("\n");
    /* 符号付き */
    __int128 n = -1;
    n <<= 70;
    ps128(n); printf("\n");
    ps128(-n); printf("\n");
    printf("%d %d\n", n < 0, n / 3 < 0);
    /* 128 -> 64 / 64 -> 128 */
    __int128 big = (__int128)1 << 64;
    unsigned long long lo = (unsigned long long)big;
    long long hi = (long long)(big >> 64);
    printf("%llu %lld\n", lo, hi);
    __int128 fromint = (__int128)-123456789;
    ps128(fromint); printf("\n");
    /* 浮動小数との変換 */
    __int128 f1 = (__int128)1.0e30;
    ps128(f1); printf("\n");
    printf("%.6e\n", (double)((__int128)1 << 100));
    /* ビット演算 */
    __int128 x = ((__int128)0xF0 << 64) | 0x0F;
    p128((unsigned __int128)(x & ~(__int128)0x0F)); printf("\n");
    p128((unsigned __int128)(x | 0xF0)); printf("\n");
    p128((unsigned __int128)(x ^ (__int128)0xFF)); printf("\n");
    p128((unsigned __int128)(~x)); printf("\n");
    /* 単項・複合 */
    __int128 k = 10;
    k += 5; k -= 3; k *= 4; k /= 2; k %= 7;
    ps128(k); printf("\n");
    k++; ++k; k--; --k;
    ps128(k); printf("\n");
    /* 三項・真偽 */
    printf("%d\n", (__int128)0 ? 1 : 0);
    printf("%d\n", ((__int128)1 << 70) ? 1 : 0);
    ps128(((__int128)5 > 3) ? (__int128)111 : (__int128)222); printf("\n");
    return 0;
}
