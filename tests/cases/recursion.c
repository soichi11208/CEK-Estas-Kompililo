#include <stdio.h>
static int fib(int n) {
    if (n <= 1) return n;
    return fib(n - 1) + fib(n - 2);
}
static int fact(int n) { return n <= 1 ? 1 : n * fact(n - 1); }
int main(void) {
    int i;
    for (i = 0; i < 8; i++) printf("%d ", fib(i));
    printf("\n%d\n", fact(5));
    return 0;
}
