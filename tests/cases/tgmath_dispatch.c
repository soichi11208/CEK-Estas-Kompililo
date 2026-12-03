#include <stdio.h>
#include <tgmath.h>
#include <complex.h>
int main(void) {
    float f = 0.5f; double d = 0.5; long double ld = 0.5L;
    float sf = sin(f), cf = cos(f);
    double sd = sin(d), cd = cos(d);
    long double sld = sin(ld);
    printf("%.6f %.6f %.6f %.6f %.6Lf\n", sf, cf, sd, cd, sld);
    printf("%d %d %d\n", (int)sizeof(sin(f)), (int)sizeof(sin(d)), (int)sizeof(sin(ld)));
    float complex zf = 1.0f + 2.0f * I;
    double complex zd = 1.0 + 2.0 * I;
    printf("%.3f %.3f\n", crealf(csqrt(zf)), cimag(csqrt(zd)));
    /* tgmath で complex 引数 */
    printf("%.3f\n", creal(csqrt(4.0 + 0.0i)));
    return 0;
}
