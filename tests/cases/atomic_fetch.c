#include <stdio.h>
#include <stdatomic.h>
static _Atomic int n = 10;
int main(void) {
    int old = atomic_fetch_add(&n, 5);
    printf("old=%d n=%d\n", old, (int)n);
    old = atomic_fetch_sub(&n, 3);
    printf("old=%d n=%d\n", old, (int)n);
    _Atomic int local = 1;
    printf("l=%d %d\n", atomic_fetch_add(&local, 9), (int)local);
    return 0;
}
