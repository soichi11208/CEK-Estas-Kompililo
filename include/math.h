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
double modf(double v, double* ip); float modff(float v, float* ip); long double modfl(long double v, long double* ip);
double hypot(double x, double y); float hypotf(float x, float y); long double hypotl(long double x, long double y);
double fmax(double x, double y); float fmaxf(float x, float y); long double fmaxl(long double x, long double y);
double fmin(double x, double y); float fminf(float x, float y); long double fminl(long double x, long double y);
double copysign(double x, double y); float copysignf(float x, float y); long double copysignl(long double x, long double y);
double nextafter(double x, double y); float nextafterf(float x, float y); long double nextafterl(long double x, long double y);
double nexttoward(double x, long double y); float nexttowardf(float x, long double y); long double nexttowardl(long double x, long double y);
double scalbn(double x, int e); float scalbnf(float x, int e); long double scalbnl(long double x, int e);
double scalbln(double x, long e); float scalblnf(float x, long e); long double scalblnl(long double x, long e);
double fma(double x, double y, double z); float fmaf(float x, float y, float z); long double fmal(long double x, long double y, long double z);
/* 型総称の分類マクロ (C99 7.12)。double 版だけでなく float / long double を
   正しく判定する。実体は glibc の内部関数 (__isnanl 等)。 */
int __isnan(double x); int __isnanf(float x); int __isnanl(long double x);
int __isinf(double x); int __isinff(float x); int __isinfl(long double x);
int __finite(double x); int __finitef(float x); int __finitel(long double x);
int __signbit(double x); int __signbitf(float x); int __signbitl(long double x);
#define isnan(x)    _Generic((x), float: __isnanf, long double: __isnanl, default: __isnan)(x)
#define isinf(x)    _Generic((x), float: __isinff, long double: __isinfl, default: __isinf)(x)
#define isfinite(x) _Generic((x), float: __finitef, long double: __finitel, default: __finite)(x)
#define signbit(x)  _Generic((x), float: __signbitf, long double: __signbitl, default: __signbit)(x)
double erf(double x); float erff(float x); long double erfl(long double x);
double erfc(double x); float erfcf(float x); long double erfcl(long double x);
double tgamma(double x); float tgammaf(float x); long double tgammal(long double x);
double lgamma(double x); float lgammaf(float x); long double lgammal(long double x);
long lround(double x); long long llround(double x);
long lroundf(float x); long long llroundf(float x); long lroundl(long double x); long long llroundl(long double x);
long lrint(double x); long long llrint(double x); long lrintf(float x); long long llrintf(float x); long lrintl(long double x); long long llrintl(long double x);
double rint(double x); float rintf(float x); long double rintl(long double x);
double nearbyint(double x); float nearbyintf(float x); long double nearbyintl(long double x);
double cbrt(double x); float cbrtf(float x); long double cbrtl(long double x);
double log1p(double x); float log1pf(float x); long double log1pl(long double x);
double expm1(double x); float expm1f(float x); long double expm1l(long double x);
double logb(double x); float logbf(float x); long double logbl(long double x);
int ilogb(double x); int ilogbf(float x); int ilogbl(long double x);
double remainder(double x, double y); float remainderf(float x, float y); long double remainderl(long double x, long double y);
double fdim(double x, double y); float fdimf(float x, float y); long double fdiml(long double x, long double y);
double acosh(double x); float acoshf(float x); long double acoshl(long double x);
double asinh(double x); float asinhf(float x); long double asinhl(long double x);
double atanh(double x); float atanhf(float x); long double atanhl(long double x);
