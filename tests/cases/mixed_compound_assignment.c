#include <stdio.h>

static double factor(void) { return 1.5; }

int main(void) {
    int values[] = { -7, 8 };
    int *cursor = values;
    int result = (*cursor++ *= factor());
    if (result != -10 || values[0] != -10 || cursor != values + 1)
        return 1;
    struct Bits { signed int value : 5; } bits = { 9 };
    if ((bits.value /= 2.0) != 4 || bits.value != 4)
        return 2;
    unsigned long big = 1ul << 63;
    big *= 1.5;
    if (big != 0xc000000000000000ul)
        return 3;
    bool flag = true;
    flag *= -0.0;
    if (flag) return 4;
    printf("%d\n", (*cursor += 0.75f) - result + bits.value);
    return 0;
}
