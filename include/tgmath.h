#pragma once
/* C23 <tgmath.h> — type-generic math.
   引数の型 (float / double / long double) に応じて
   float 版 (*f), double 版, long double 版 (*l) を選ぶ。
   整数型の引数は double として扱う(C 標準の規則)。 */
#include <math.h>
#include <stdlib.h>   // abs 等 (fabs を stdlib.h 側で宣言しない前提)

/* 1 引数 */
#define __CC23_TG1(F, x) \
    _Generic((x), float: F##f, long double: F##l, default: F)(x)

/* 2 引数 (どれかが long double なら l、float があれば f、他は double) */
#define __CC23_TG2(F, x, y)                                                    \
    _Generic((x),                                                              \
        long double: F##l,                                                     \
        float: _Generic((y), long double: F##l, float: F##f, default: F##f),   \
        default: _Generic((y), long double: F##l, float: F##f, default: F))(x, y)

/* 3 引数 (fma 用) */
#define __CC23_TG3(F, x, y, z)                                                 \
    _Generic((x),                                                              \
        long double: F##l,                                                     \
        float: _Generic((y),                                                   \
            long double: F##l,                                                 \
            default: _Generic((z), long double: F##l, float: F##f, default: F##f)), \
        default: _Generic((y),                                                 \
            long double: F##l,                                                 \
            float: _Generic((z), long double: F##l, default: F##f),            \
            default: _Generic((z), long double: F##l, float: F##f, default: F)))(x, y, z)

/* --- 1 引数の関数 --- */
#define acos(x)      __CC23_TG1(acos, x)
#define asin(x)      __CC23_TG1(asin, x)
#define atan(x)      __CC23_TG1(atan, x)
#define cos(x)       __CC23_TG1(cos, x)
#define sin(x)       __CC23_TG1(sin, x)
#define tan(x)       __CC23_TG1(tan, x)
#define acosh(x)     __CC23_TG1(acosh, x)
#define asinh(x)     __CC23_TG1(asinh, x)
#define atanh(x)     __CC23_TG1(atanh, x)
#define cosh(x)      __CC23_TG1(cosh, x)
#define sinh(x)      __CC23_TG1(sinh, x)
#define tanh(x)      __CC23_TG1(tanh, x)
#define exp(x)       __CC23_TG1(exp, x)
#define exp2(x)      __CC23_TG1(exp2, x)
#define expm1(x)     __CC23_TG1(expm1, x)
#define log(x)       __CC23_TG1(log, x)
#define log10(x)     __CC23_TG1(log10, x)
#define log1p(x)     __CC23_TG1(log1p, x)
#define log2(x)      __CC23_TG1(log2, x)
#define logb(x)      __CC23_TG1(logb, x)
#define ilogb(x)     __CC23_TG1(ilogb, x)
#define cbrt(x)      __CC23_TG1(cbrt, x)
#define fabs(x)      __CC23_TG1(fabs, x)
#define erf(x)       __CC23_TG1(erf, x)
#define erfc(x)      __CC23_TG1(erfc, x)
#define lgamma(x)    __CC23_TG1(lgamma, x)
#define tgamma(x)    __CC23_TG1(tgamma, x)
#define ceil(x)      __CC23_TG1(ceil, x)
#define floor(x)     __CC23_TG1(floor, x)
#define nearbyint(x) __CC23_TG1(nearbyint, x)
#define rint(x)      __CC23_TG1(rint, x)
#define lrint(x)     __CC23_TG1(lrint, x)
#define llrint(x)    __CC23_TG1(llrint, x)
#define round(x)     __CC23_TG1(round, x)
#define lround(x)    __CC23_TG1(lround, x)
#define llround(x)   __CC23_TG1(llround, x)
#define trunc(x)     __CC23_TG1(trunc, x)
#define sqrt(x)      __CC23_TG1(sqrt, x)

/* --- 2 引数の関数 --- */
#define atan2(x, y)      __CC23_TG2(atan2, x, y)
#define fmod(x, y)       __CC23_TG2(fmod, x, y)
#define remainder(x, y)  __CC23_TG2(remainder, x, y)
#define copysign(x, y)   __CC23_TG2(copysign, x, y)
#define nextafter(x, y)  __CC23_TG2(nextafter, x, y)
#define fdim(x, y)       __CC23_TG2(fdim, x, y)
#define fmax(x, y)       __CC23_TG2(fmax, x, y)
#define fmin(x, y)       __CC23_TG2(fmin, x, y)
#define hypot(x, y)      __CC23_TG2(hypot, x, y)
#define pow(x, y)        __CC23_TG2(pow, x, y)

/* --- 3 引数 --- */
#define fma(x, y, z)     __CC23_TG3(fma, x, y, z)

/* --- 第 2 引数が int* / long double のもの --- */
#define frexp(x, e)      _Generic((x), float: frexpf, long double: frexpl, default: frexp)(x, e)
#define modf(x, p)       _Generic((x), float: modff, long double: modfl, default: modf)(x, p)
#define ldexp(x, e)      _Generic((x), float: ldexpf, long double: ldexpl, default: ldexp)(x, e)
#define scalbn(x, e)     _Generic((x), float: scalbnf, long double: scalbnl, default: scalbn)(x, e)
#define scalbln(x, e)    _Generic((x), float: scalblnf, long double: scalblnl, default: scalbln)(x, e)
#define nexttoward(x, y) _Generic((x), float: nexttowardf, long double: nexttowardl, default: nexttoward)(x, y)
