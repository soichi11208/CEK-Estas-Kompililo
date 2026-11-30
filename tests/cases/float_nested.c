#include <stdio.h>
int main(void) {
    double a = 1.5, b = 2.0, c = 3.0, d = 4.0;
    printf("%.2f\n", a * b + c * d);        /* 3 + 12 = 15 */
    printf("%.2f\n", a * b - c * d);        /* 3 - 12 = -9 */
    printf("%.2f\n", (a + b) * (c - d));    /* 3.5 * -1 = -3.5 */
    printf("%.2f\n", a + b * c + d);        /* 1.5 + 6 + 4 = 11.5 */
    float x = 2.0f;
    printf("%.2f\n", x * x + x * x);        /* 8 */
    printf("%d\n", (a * b + c) > (d - b));  /* 6 > 2 → 1 */
    return 0;
}
