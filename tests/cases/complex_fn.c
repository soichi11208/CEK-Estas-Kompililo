#include <stdio.h>
#include <complex.h>

static double _Complex scale(double _Complex z, double k) {
    return z * k;
}

int main(void) {
    double _Complex v = (3.0 + 4.0i) * 1.0;
    double _Complex w = scale(v, 2.0);
    printf("w=(%f,%f)\n", creal(w), cimag(w));

    double _Complex arr[2] = {0};
    arr[0] = 1.0 + 1.0i;
    arr[1] = 2.0 + 0.5i;
    printf("a0=(%f,%f) a1=(%f,%f)\n", creal(arr[0]), cimag(arr[0]), creal(arr[1]), cimag(arr[1]));
    return 0;
}
