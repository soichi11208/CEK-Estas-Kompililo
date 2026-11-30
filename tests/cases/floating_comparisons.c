#include <math.h>
#include <stdio.h>

int main(void) {
    double a = 1.25, b = 2.0, nan_value = NAN;
    unsigned long large = 1ul << 63;
    float single = 16777216.0f;
    if (!(a < b && a <= b && b > a && b >= a && b != a && a == a))
        return 1;
    if (a > b || a >= b || b < a || b <= a || a == b)
        return 2;
    if (nan_value == a || nan_value < a || nan_value <= a ||
        nan_value > a || nan_value >= a || !(nan_value != a))
        return 3;
    if (!(a < 2 && 2 > a && large == 0x1p63 && single == 16777217))
        return 4;
    long signed_midpoint = (1l << 62) + (1l << 38) + 1;
    unsigned long unsigned_midpoint = large + (1ul << 39) + 1;
    if (signed_midpoint == 0x1p62f || unsigned_midpoint == 0x1p63f)
        return 5;
    float rounded = signed_midpoint;
    if (rounded != 0x1.000002p62f || (double)(float)unsigned_midpoint != 0x1.000002p63)
        return 6;
    double from_comparison = a < b;
    printf("%d\n", (int)from_comparison);
    return 0;
}
