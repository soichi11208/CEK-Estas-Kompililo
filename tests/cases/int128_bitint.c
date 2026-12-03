#include <stdio.h>
static void pw(const char* t, unsigned long long lo, unsigned long long hi) { printf("%s=%llu:%llu\n", t, lo, hi); }
int main(void) {
    _BitInt(65) a = 1; a <<= 64;           /* 2^64 ちょうど */
    pw("a", (unsigned long long)a, (unsigned long long)(a >> 64));
    _BitInt(65) b = -1;
    pw("b", (unsigned long long)b, (unsigned long long)(b >> 64));
    _BitInt(100) c = -1;
    pw("c", (unsigned long long)c, (unsigned long long)(c >> 64));
    unsigned _BitInt(100) d = -1;
    pw("d", (unsigned long long)d, (unsigned long long)(d >> 64));
    _BitInt(100) e = 1; e <<= 99;
    pw("e", (unsigned long long)e, (unsigned long long)(e >> 64));
    e <<= 1;                                /* 100bit でラップ → 0 */
    pw("e2", (unsigned long long)e, (unsigned long long)(e >> 64));
    _BitInt(128) f = -1;
    pw("f", (unsigned long long)f, (unsigned long long)(f >> 64));
    unsigned _BitInt(128) g = -1;
    pw("g", (unsigned long long)g, (unsigned long long)(g >> 64));
    _BitInt(72) h = 1; h <<= 71;
    pw("h", (unsigned long long)h, (unsigned long long)(h >> 64));
    h <<= 1;
    pw("h2", (unsigned long long)h, (unsigned long long)(h >> 64));
    return 0;
}
