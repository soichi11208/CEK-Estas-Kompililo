#include <stdio.h>

static int divisor(int *calls) {
    ++*calls;
    return 2;
}

int main(void) {
    _Atomic signed char small = -9;
    _Atomic unsigned word = 0x80000000u;
    _Atomic bool flag = true;
    int calls = 0;
    if ((small /= divisor(&calls)) != -4 || calls != 1 || small != -4)
        return 1;
    if ((word >>= 31) != 1u || (word <<= 5) != 32u)
        return 2;
    if ((word |= 8u) != 40u || (word ^= 2u) != 42u || (word &= 63u) != 42u)
        return 3;
    if ((flag += 255) != true || !flag)
        return 4;
    if ((small *= 3) != -12 || (small %= 5) != -2)
        return 5;
    printf("%u\n", (unsigned)word);
    return 0;
}
