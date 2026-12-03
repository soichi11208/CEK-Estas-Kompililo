#include <stdio.h>
#include <stddef.h>
struct S1 { char c; __int128 v; };
struct S2 { __int128 a; __int128 b; };
union U1 { __int128 v; char b[16]; };
static __int128 id(__int128 x) { return x; }
static __int128 many(int a, __int128 b, int c, __int128 d, int e, __int128 f, int g, __int128 h) {
    return b + d + f + h + a + c + e + g;
}
int main(void) {
    printf("sizeof %zu %zu %zu %zu %zu\n", sizeof(__int128), sizeof(unsigned __int128),
           _Alignof(__int128), sizeof(struct S1), sizeof(struct S2));
    printf("offsets %zu %zu %zu\n", offsetof(struct S1, c), offsetof(struct S1, v), offsetof(struct S2, b));
    printf("alignof %zu %zu\n", _Alignof(struct S1), _Alignof(struct S2));
    __int128 v = id((__int128)1 << 100);
    printf("id %llu %llu\n", (unsigned long long)v, (unsigned long long)(v >> 64));
    __int128 r = many(1, (__int128)10, 2, (__int128)20 << 64, 3, (__int128)30 << 100, 4, (__int128)40);
    printf("many %llu %llu\n", (unsigned long long)r, (unsigned long long)(r >> 64));
    union U1 u; u.v = (__int128)1 << 70;
    printf("union %llu %llu\n", (unsigned long long)u.v, (unsigned long long)(u.v >> 64));
    struct S2 s2 = { (__int128)1, (__int128)2 << 100 };
    printf("s2 %llu %llu\n", (unsigned long long)s2.b, (unsigned long long)(s2.b >> 64));
    __int128 arr[2] = { (__int128)1 << 64, (__int128)3 };
    printf("arr %llu %llu\n", (unsigned long long)arr[0], (unsigned long long)arr[1]);
    return 0;
}
