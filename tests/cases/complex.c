#include <stdio.h>
#include <complex.h>

int main(void) {
    double _Complex a = 1.0 + 2.0i;
    double _Complex b = 3.0 + 4.0i;
    printf("a=(%f,%f) b=(%f,%f)\n", creal(a), cimag(a), creal(b), cimag(b));

    double _Complex s = a + b;
    double _Complex d = a - b;
    printf("sum=(%f,%f) diff=(%f,%f)\n", creal(s), cimag(s), creal(d), cimag(d));

    double _Complex p = a * b;      /* (1+2i)(3+4i) = 3+4i+6i+8i² = -5+10i */
    printf("prod=(%f,%f)\n", creal(p), cimag(p));

    double _Complex q = b / a;      /* (3+4i)/(1+2i) = (11+2i)/5 = 2.2+0.4i */
    printf("quot=(%f,%f)\n", creal(q), cimag(q));

    double _Complex z = 1.0 + 2.0i;
    z = z * z;                       /* -3+4i */
    printf("zz=(%f,%f) sz=%d\n", creal(z), cimag(z), (int)sizeof(z));
    printf("neg=(%f,%f)\n", creal(-z), cimag(-z));
    return 0;
}
