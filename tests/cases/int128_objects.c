#include <stdio.h>
#include <stdarg.h>
static void p128(unsigned __int128 v) {
    char buf[64]; int n = 0;
    if (v == 0) { printf("0"); return; }
    while (v != 0) { buf[n++] = (char)('0' + (int)(v % 10)); v /= 10; }
    while (n--) putchar(buf[n]);
}
static __int128 mk(int hi) { __int128 v = 1; v <<= 64; v *= hi; return v; }
static __int128 add3(__int128 a, __int128 b, __int128 c) { return a + b + c; }
struct Box { int tag; __int128 v; };
static struct Box gbox = { 7, (__int128)1234567890123456789ULL };
static __int128 garr[3] = { 1, 2, 3 };
static __int128 gsum(void) { __int128 s = 0; for (int i = 0; i < 3; i++) s += garr[i]; return s; }
static __int128 vsum(int n, ...) {
    va_list ap; va_start(ap, n);
    __int128 s = 0;
    for (int i = 0; i < n; i++) s += va_arg(ap, __int128);
    va_end(ap);
    return s;
}
int main(void) {
    p128((unsigned __int128)mk(3)); printf("\n");
    __int128 a = 1; a <<= 80;
    __int128 b = 1; b <<= 40;
    p128((unsigned __int128)add3(a, b, (__int128)5)); printf("\n");
    printf("%d ", gbox.tag); p128((unsigned __int128)gbox.v); printf("\n");
    p128((unsigned __int128)gsum()); printf("\n");
    struct Box lb = { 9, (__int128)1 << 100 };
    printf("%d ", lb.tag); p128((unsigned __int128)lb.v); printf("\n");
    struct Box lb2 = lb;
    p128((unsigned __int128)lb2.v); printf("\n");
    __int128 arr[2]; arr[0] = b; arr[1] = a;
    p128((unsigned __int128)(arr[0] + arr[1])); printf("\n");
    __int128 *pa = &arr[1];
    p128((unsigned __int128)*pa); printf("\n");
    p128((unsigned __int128)vsum(3, a, b, (__int128)7)); printf("\n");
    return 0;
}
