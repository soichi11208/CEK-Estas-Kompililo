#include <stdio.h>

static int scalar = -42.75;
static unsigned long large = 0x1.8p63;
static double nested = (int)(6.5 / 2.0) + 0.5;
static signed char values[] = { -128.75, (signed char)127.99 };
static unsigned zero = -0.75;

int main(void) {
    if (large != 0xc000000000000000ul || nested != 3.5 || zero != 0)
        return 1;
    printf("%d %d %d\n", scalar, values[0], values[1]);
    return 0;
}
