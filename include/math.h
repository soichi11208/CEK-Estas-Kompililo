#pragma once
/* minimal standard <math.h> for cc23 (double / float / long double variants) */
#define M_PI 3.14159265358979323846
#define M_E 2.7182818284590452354
#define M_SQRT2 1.41421356237309504880
#define M_LN2 0.69314718055994530942
#define INFINITY (1.0e400)
#define NAN (0.0 / 0.0)
#define HUGE_VAL (1.0e400)
#define HUGE_VALF (1.0e400f)
#define HUGE_VALL (1.0e400L)

double sin(double x);   float sinf(float x);     long double sinl(long double x);
double cos(double x);   float cosf(float x);     long double cosl(long double x);
double tan(double x);   float tanf(float x);     long double tanl(long double x);
double asin(double x);  float asinf(float x);    long double asinl(long double x);
double acos(double x);  float acosf(float x);    long double acosl(long double x);
double atan(double x);  float atanf(float x);    long double atanl(long double x);
double atan2(double y, double x); float atan2f(float y, float x); long double atan2l(long double y, long double x);
double sinh(double x);  float sinhf(float x);    long double sinhl(long double x);
double cosh(double x);  float coshf(float x);    long double coshl(long double x);
double tanh(double x);  float tanhf(float x);    long double tanhl(long double x);
double exp(double x);   float expf(float x);     long double expl(long double x);
double exp2(double x);  float exp2f(float x);    long double exp2l(long double x);
double log(double x);   float logf(float x);     long double logl(long double x);
double log2(double x);  float log2f(float x);    long double log2l(long double x);
double log10(double x); float log10f(float x);   long double log10l(long double x);
double sqrt(double x);  float sqrtf(float x);    long double sqrtl(long double x);
double pow(double x, double y); float powf(float x, float y); long double powl(long double x, long double y);
double fabs(double x);  float fabsf(float x);    long double fabsl(long double x);
double floor(double x); float floorf(float x);   long double floorl(long double x);
double ceil(double x);  float ceilf(float x);    long double ceill(long double x);
double round(double x); float roundf(float x);   long double roundl(long double x);
double trunc(double x); float truncf(float x);   long double truncl(long double x);
double fmod(double x, double y); float fmodf(float x, float y); long double fmodl(long double x, long double y);
double ldexp(double x, int e); float ldexpf(float x, int e); long double ldexpl(long double x, int e);
double frexp(double v, int* e); float frexpf(float v, int* e); long double frexpl(long double v, int* e);
double modf(double v, double* ip);
double hypot(double x, double y); float hypotf(float x, float y);
double fmax(double x, double y); float fmaxf(float x, float y);
double fmin(double x, double y); float fminf(float x, float y);
double copysign(double x, double y); float copysignf(float x, float y);
double nextafter(double x, double y);
int isnan(double x); int isinf(double x); int isfinite(double x); int signbit(double x);
int isnanf(float x);
double erf(double x); double erfc(double x); double tgamma(double x); double lgamma(double x);
long lround(double x); long long llround(double x);
