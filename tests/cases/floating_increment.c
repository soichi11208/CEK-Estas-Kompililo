#include <stdio.h>

int main(void) {
    float values[] = { 4.5f, 10.25f, 16777216.0f };
    float *cursor = values;
    float previous = (*cursor++)++;
    if (previous != 4.5f || values[0] != 5.5f || cursor != values + 1)
        return 1;
    if (--*cursor != 9.25f || values[1] != 9.25f)
        return 2;
    if (++values[2] != 16777216.0f)
        return 3;

    double number = 2.5;
    double old = number--;
    int after = (number++, (int)number);
    printf("%.1f %.1f %d\n", old, number, after);
    return 0;
}
