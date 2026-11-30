#include <stdio.h>
struct P { int x; int y; };
static int deref(int *p) { return *p; }
static int sum2(int *a) { return a[0] + a[1]; }
static int byval(struct P p) { return p.x * 10 + p.y; }
static void setp(int *p, int v) { *p = v; }
int main(void) {
    int v = 9;
    int arr[2] = {5, 6};
    struct P s = {2, 3};
    int out = 0;
    setp(&out, 42);
    printf("%d %d %d\n", deref(&v), sum2(arr), byval(s));
    printf("%d %d\n", out, sum2((int[]){7, 8}));
    return 0;
}
