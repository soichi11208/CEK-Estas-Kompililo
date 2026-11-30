#include <stdio.h>
#include <setjmp.h>
static jmp_buf env;
static int deep(int n) {
    if (n == 0) longjmp(env, 42);
    return deep(n - 1) + 1;
}
int main(void) {
    int r = setjmp(env);
    if (r == 0) {
        printf("first: d=%d\n", deep(5));
        return 0;
    }
    printf("jumped back: %d\n", r);
    return 0;
}
