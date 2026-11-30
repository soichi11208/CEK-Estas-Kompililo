#include <math.h>
#include <stdio.h>

static long truncate_value(double value) {
    return value;
}

int main(void) {
    double negative = -42.75;
    double high = 0x1.8p63;
    double zero = -0.0;
    int first = negative;
    unsigned long second = high;
    int third = 0;
    third = negative;
    int values[2] = { negative, 1.5 };
    if ((unsigned long)high != 0xc000000000000000ul || second != (unsigned long)high)
        return 1;
    if (first != -42 || third != -42 || values[0] != -42 || values[1] != 1)
        return 2;
    if ((bool)zero || !(bool)NAN || truncate_value(negative) != -42)
        return 3;
    printf("%d\n", -third);
    return 0;
}
