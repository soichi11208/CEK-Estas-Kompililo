#include <stdio.h>
static void pw(const char* t, unsigned long long lo, unsigned long long hi) { printf("%s=%llu:%llu\n", t, lo, hi); }
int main(void) {
    /* 64bit との混在演算 */
    __int128 a = 1000000000000000000LL;   /* 1e18 */
    long long m = 3;
    __int128 r1 = a * m;
    pw("mul", (unsigned long long)r1, (unsigned long long)(r1 >> 64));
    __int128 r2 = a + 5;
    pw("add", (unsigned long long)r2, (unsigned long long)(r2 >> 64));
    __int128 r3 = a / m;
    pw("div", (unsigned long long)r3, (unsigned long long)(r3 >> 64));
    __int128 r4 = a % m;
    pw("mod", (unsigned long long)r4, (unsigned long long)(r4 >> 64));
    printf("cmp %d %d %d\n", (int)(a == 1000000000000000000LL), (int)(a > m), (int)(m < a));
    /* 符号付き除算・剰余 */
    __int128 n = -1000000000000000000LL;
    __int128 q = n / 7, rm = n % 7;
    printf("sq %lld %lld\n", (long long)q, (long long)rm);
    /* 符号なし除算 */
    unsigned __int128 u = (unsigned __int128)-1;
    unsigned long long uq = (unsigned long long)(u / 10);
    unsigned long long ur = (unsigned long long)(u % 10);
    printf("uq %llu %llu\n", uq, ur);
    /* シフトの境界 */
    __int128 s1 = (__int128)1 << 63;
    pw("s63", (unsigned long long)s1, (unsigned long long)(s1 >> 64));
    __int128 s2 = (__int128)1 << 127;    /* 符号ビット */
    pw("s127", (unsigned long long)s2, (unsigned long long)(s2 >> 64));
    printf("s2<0 %d\n", (int)(s2 < 0));
    __int128 s3 = s2 >> 120;             /* 算術シフト: 全 1 */
    printf("s3 %lld\n", (long long)s3);
    unsigned __int128 u3 = (unsigned __int128)1 << 127;
    unsigned long long u3s = (unsigned long long)(u3 >> 120);
    printf("u3s %llu\n", u3s);
    /* 変数シフト */
    int sh = 70;
    __int128 s4 = (__int128)1 << sh;
    pw("s4", (unsigned long long)s4, (unsigned long long)(s4 >> 64));
    return 0;
}
