#include <stdio.h>
#include <stdint.h>

struct ops { int (*add)(int, int); int (*sub)(int, int); };
static int f_add(int a, int b) { return a + b; }
static int f_sub(int a, int b) { return a - b; }

struct bits { unsigned a : 3; unsigned b : 5; signed c : 4; };
union U { int i; float f; unsigned char b[4]; };
struct Nest { struct { int x, y; }; union { int u; struct { short lo, hi; }; }; };

typedef struct { int x, y; } Point;

static Point mk(int x, int y) { Point p = { x, y }; return p; }

int main(void) {
    struct ops o = { f_add, f_sub };
    printf("%d %d\n", o.add(3, 4), o.sub(9, 2));

    struct bits b = { 5, 17, -3 };
    printf("%u %u %d\n", b.a, b.b, b.c);
    b.a = 7; b.c = 2;
    printf("%u %d\n", b.a, b.c);

    union U u; u.i = 0x41424344;
    printf("%c%c\n", u.b[0], u.b[1]);

    struct Nest n = { 1, 2, .u = 7 };
    printf("%d %d %d\n", n.x, n.y, n.u);

    Point p = mk(10, 20);
    printf("%d %d\n", p.x, p.y);

    uint64_t big = 1ULL << 40;
    printf("%llu\n", (unsigned long long)big);

    int arr[3][2] = { {1,2}, {3,4}, {5,6} };
    printf("%d %d\n", arr[1][0], arr[2][1]);

    const char *s = "a" "b" "c";
    printf("%s %zu\n", s, sizeof("abc"));
    return 0;
}
