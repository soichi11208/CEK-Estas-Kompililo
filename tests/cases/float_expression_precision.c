#include <stdio.h>

int main(void) {
    float big = 16777216.0f;
    int one = 1;
    if (sizeof(1.0f) != sizeof(float) || sizeof(big + one) != sizeof(float))
        return 1;
    if ((big + one) - big != 0.0 || (big + 1.0) - big != 1.0)
        return 2;
    if ((double)0x1.0000010000000001p0f != 0x1.000002p0)
        return 3;
    float result = 0.5f;
    result += 16777217;
    printf("%.0f\n", result);
    return 0;
}
