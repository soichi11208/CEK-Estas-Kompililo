#include <stdio.h>
int main(void) {
    int k = 3;
    double a = 1.5 * 2;
    double b = 10.0 / k;
    double c = 2.5 + k;
    double d = k - 0.5;
    printf("%.2f %.2f %.2f %.2f\n", a, b, c, d);
    return 0;
}
