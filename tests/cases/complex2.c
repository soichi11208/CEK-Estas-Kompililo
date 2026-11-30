#include <stdio.h>
#include <math.h>
static inline double _Complex myconj(double _Complex z) {
    return __real__ z - __imag__ z * 1.0i;
}
static double myabs(double _Complex z) {
    double re = __real__ z, im = __imag__ z;
    return sqrt(re * re + im * im);
}
int main(void) {
    double _Complex z = 3.0 + 4.0i;
    printf("re=%f im=%f\n", (double)__real__ z, (double)__imag__ z);
    printf("abs=%f\n", myabs(z));
    double _Complex c = myconj(z);
    printf("conj=(%f,%f)\n", __real__(c), __imag__(c));
    return 0;
}
