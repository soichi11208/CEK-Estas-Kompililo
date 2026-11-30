#include <stdio.h>
#include <complex.h>
int main(void) {
    double _Complex z = 3.0 + 4.0i;
    printf("abs=%f\n", cabs(z));            /* glibc: 5.0 */
    double _Complex c = conj(z);
    printf("conj=(%f,%f)\n", creal(c), cimag(c));
    float _Complex f = 1.0f + 2.0fi;
    printf("f=(%f,%f)\n", (double)crealf(f), (double)cimagf(f));
    double _Complex r = 2.0if;
    printf("r=(%f,%f)\n", creal(r), cimag(r));
    return 0;
}
