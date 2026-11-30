#include <stdio.h>
int main(void) {
    int k = 3;
    double d1 = k - 0.5;
    double d2 = 0.5 - k;
    double d3 = k * 2.0;
    printf("%.2f %.2f %.2f\n", d1, d2, d3);
    return 0;
}
