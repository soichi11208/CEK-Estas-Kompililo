#include <stdio.h>

static double factor(int *calls) {
    ++*calls;
    return 1.5;
}

int main(void) {
    _Atomic signed char small = -7;
    _Atomic unsigned short medium = 40;
    _Atomic int wide = 2;
    _Atomic unsigned long large = 1ul << 63;
    int calls = 0;
    if ((small *= factor(&calls)) != -10 || calls != 1 || small != -10)
        return 1;
    if ((medium += 2.75) != 42 || medium != 42)
        return 2;
    if ((wide -= 0.5f) != 1 || wide != 1)
        return 3;
    if ((large *= 1.5) != 0xc000000000000000ul)
        return 4;
    printf("%d\n", (int)medium);
    return 0;
}
