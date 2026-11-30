#include <stdio.h>
static int add(int a, int b) { return a + b; }
static int mul(int a, int b) { return a * b; }
typedef int (*binop)(int, int);
static int apply(binop f, int a, int b) { return f(a, b); }
int main(void) {
    binop f = add;
    int (*g)(int, int) = mul;
    printf("%d %d\n", f(2, 3), g(2, 3));
    printf("%d\n", apply(mul, 4, 5));
    return 0;
}
