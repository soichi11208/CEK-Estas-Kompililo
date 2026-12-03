#include <stdio.h>
#include <complex.h>
#include <math.h>
int main(void) {
    double complex z = 1.0 + 2.0i;
    double complex e = cexp(z), l = clog(z), s = csqrt(z), p = cpow(z, 2.0);
    double complex sn = csin(z), cs = ccos(z), tn = ctan(z);
    double complex cc = conj(z), pr = cproj(z);
    printf("%.6f %.6f\n", creal(e), cimag(e));
    printf("%.6f %.6f\n", creal(l), cimag(l));
    printf("%.6f %.6f\n", creal(s), cimag(s));
    printf("%.6f %.6f\n", creal(p), cimag(p));
    printf("%.6f %.6f %.6f %.6f\n", creal(sn), cimag(sn), creal(cs), cimag(cs));
    printf("%.6f %.6f\n", creal(tn), cimag(tn));
    printf("%.6f %.6f %.6f\n", creal(cc), cimag(cc), creal(pr));
    printf("%.6f %.6f\n", carg(z), cabs(z));
    float complex zf = 1.0f + 2.0f * I;
    printf("%.6f %.6f\n", crealf(cexpf(zf)), cimagf(cexpf(zf)));
    long double complex zl = 1.0L + 2.0L * I;
    printf("%.6Lf %.6Lf\n", creall(cexpl(zl)), cimagl(cexpl(zl)));
    return 0;
}
