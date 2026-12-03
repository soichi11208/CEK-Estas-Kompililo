#pragma once
/* C23 <complex.h> — 複素数演算(コンパイラネイティブ)
   注: glibc の複素数関数は MEMORY クラス渡しのため本コンパイラの
   参照渡し規約と非互換。ここでは複素数の演算子を用いたネイティブ実装を
   ヘッダ内に提供する。 */
#include <math.h>

#define complex _Complex

#undef I
#define _Complex_I 1.0i
#define _Imaginary_I _Complex_I
#define I _Complex_I

#define CMPLX(x, y)   ((double _Complex)((double)(x) + (double)(y) * _Complex_I))
#define CMPLXF(x, y)  ((float _Complex)((float)(x) + (float)(y) * (float _Complex)_Complex_I))
#define CMPLXL(x, y)  ((long double _Complex)((long double)(x) + (long double)(y) * (long double _Complex)_Complex_I))

#define creal(z)  __real__ (z)
#define cimag(z)  __imag__ (z)
#define crealf(z) __real__ (z)
#define cimagf(z) __imag__ (z)
#define creall(z) __real__ (z)
#define cimagl(z) __imag__ (z)

/* 型ごとの実装を生成するマクロ
   SFX: 関数名接尾辞, T: 要素型,
   SQRT/HYPOT/ATAN2/EXP/LOG/SIN/COS/SINH/COSH/COPYSIGN/FABS: 対応する実数関数 */
#define CC23_COMPLEX_IMPL(SFX, T, SQRT, HYPOT, ATAN2, EXP, LOG, SIN, COS, SINH, COSH, COPYSIGN, FABS) \
static inline T _Complex conj##SFX(T _Complex z) {                                  \
    T _Complex r;                                                                   \
    __real__ r = __real__ z;                                                        \
    __imag__ r = -__imag__ z;                                                       \
    return r;                                                                       \
}                                                                                   \
static inline T cabs##SFX(T _Complex z) {                                           \
    return HYPOT(__real__ z, __imag__ z);                                           \
}                                                                                   \
static inline T carg##SFX(T _Complex z) {                                           \
    return ATAN2(__imag__ z, __real__ z);                                           \
}                                                                                   \
static inline T _Complex cproj##SFX(T _Complex z) {                                 \
    if (isinf(__real__ z) || isinf(__imag__ z)) {                                   \
        T _Complex r;                                                               \
        __real__ r = (T)INFINITY;                                                   \
        __imag__ r = COPYSIGN((T)0, __imag__ z);                                    \
        return r;                                                                   \
    }                                                                               \
    return z;                                                                       \
}                                                                                   \
static inline T _Complex cexp##SFX(T _Complex z) {                                  \
    T _Complex r;                                                                   \
    T e = EXP(__real__ z);                                                          \
    __real__ r = e * COS(__imag__ z);                                               \
    __imag__ r = e * SIN(__imag__ z);                                               \
    return r;                                                                       \
}                                                                                   \
static inline T _Complex clog##SFX(T _Complex z) {                                  \
    T _Complex r;                                                                   \
    __real__ r = LOG(HYPOT(__real__ z, __imag__ z));                                \
    __imag__ r = ATAN2(__imag__ z, __real__ z);                                     \
    return r;                                                                       \
}                                                                                   \
static inline T _Complex csqrt##SFX(T _Complex z) {                                 \
    T x = __real__ z, y = __imag__ z;                                               \
    T _Complex r;                                                                   \
    if (x == (T)0 && y == (T)0) {                                                   \
        __real__ r = (T)0; __imag__ r = (T)0; return r;                             \
    }                                                                               \
    T h = HYPOT(x, y);                                                              \
    T t = SQRT((FABS(x) + h) / (T)2);                                               \
    if (x >= (T)0) {                                                                \
        __real__ r = t;                                                             \
        __imag__ r = y / ((T)2 * t);                                                \
    } else {                                                                        \
        __imag__ r = (y >= (T)0) ? t : -t;                                          \
        __real__ r = y / ((T)2 * __imag__ r);                                       \
    }                                                                               \
    return r;                                                                       \
}                                                                                   \
static inline T _Complex cpow##SFX(T _Complex a, T _Complex b) {                    \
    return cexp##SFX(clog##SFX(a) * b);                                             \
}                                                                                   \
static inline T _Complex csin##SFX(T _Complex z) {                                  \
    T x = __real__ z, y = __imag__ z;                                               \
    T _Complex r;                                                                   \
    __real__ r = SIN(x) * COSH(y);                                                  \
    __imag__ r = COS(x) * SINH(y);                                                  \
    return r;                                                                       \
}                                                                                   \
static inline T _Complex ccos##SFX(T _Complex z) {                                  \
    T x = __real__ z, y = __imag__ z;                                               \
    T _Complex r;                                                                   \
    __real__ r = COS(x) * COSH(y);                                                  \
    __imag__ r = -(SIN(x) * SINH(y));                                               \
    return r;                                                                       \
}                                                                                   \
static inline T _Complex ctan##SFX(T _Complex z) {                                  \
    return csin##SFX(z) / ccos##SFX(z);                                             \
}                                                                                   \
static inline T _Complex csinh##SFX(T _Complex z) {                                 \
    T x = __real__ z, y = __imag__ z;                                               \
    T _Complex r;                                                                   \
    __real__ r = SINH(x) * COS(y);                                                  \
    __imag__ r = COSH(x) * SIN(y);                                                  \
    return r;                                                                       \
}                                                                                   \
static inline T _Complex ccosh##SFX(T _Complex z) {                                 \
    T x = __real__ z, y = __imag__ z;                                               \
    T _Complex r;                                                                   \
    __real__ r = COSH(x) * COS(y);                                                  \
    __imag__ r = SINH(x) * SIN(y);                                                  \
    return r;                                                                       \
}                                                                                   \
static inline T _Complex ctanh##SFX(T _Complex z) {                                 \
    return csinh##SFX(z) / ccosh##SFX(z);                                           \
}                                                                                   \
static inline T _Complex casin##SFX(T _Complex z) {                                 \
    T x = __real__ z, y = __imag__ z;                                               \
    T _Complex iz, zz, om, s, sum, l, r;                                            \
    __real__ iz = -y; __imag__ iz = x;              /* i*z */                       \
    zz = z * z;                                                                     \
    __real__ om = (T)1 - __real__ zz;                                               \
    __imag__ om = -__imag__ zz;                                                     \
    s = csqrt##SFX(om);                                                             \
    __real__ sum = __real__ iz + __real__ s;                                        \
    __imag__ sum = __imag__ iz + __imag__ s;                                        \
    l = clog##SFX(sum);                                                             \
    __real__ r = __imag__ l;                /* -i*(a+bi) = b - a i */               \
    __imag__ r = -__real__ l;                                                       \
    return r;                                                                       \
}                                                                                   \
static inline T _Complex cacos##SFX(T _Complex z) {                                 \
    T _Complex a = casin##SFX(z);                                                   \
    T _Complex r;                                                                   \
    __real__ r = (T)1.5707963267948966192313216916397514 - __real__ a;              \
    __imag__ r = -__imag__ a;                                                       \
    return r;                                                                       \
}                                                                                   \
static inline T _Complex catan##SFX(T _Complex z) {                                 \
    T x = __real__ z, y = __imag__ z;                                               \
    T _Complex w1, w2, d, l1, l2, r;                                                \
    __real__ w1 = (T)1 + y;  __imag__ w1 = -x;   /* 1 - i z */                      \
    __real__ w2 = (T)1 - y;  __imag__ w2 = x;    /* 1 + i z */                      \
    l1 = clog##SFX(w1);                                                             \
    l2 = clog##SFX(w2);                                                             \
    __real__ d = __real__ l1 - __real__ l2;                                         \
    __imag__ d = __imag__ l1 - __imag__ l2;                                         \
    __real__ r = -(T)0.5 * __imag__ d;      /* i/2 * d */                           \
    __imag__ r = (T)0.5 * __real__ d;                                               \
    return r;                                                                       \
}                                                                                   \
static inline T _Complex casinh##SFX(T _Complex z) {                                \
    T _Complex zz = z * z, om, s, sum;                                              \
    __real__ om = __real__ zz + (T)1;                                               \
    __imag__ om = __imag__ zz;                                                      \
    s = csqrt##SFX(om);                                                             \
    __real__ sum = __real__ z + __real__ s;                                         \
    __imag__ sum = __imag__ z + __imag__ s;                                         \
    return clog##SFX(sum);                                                          \
}                                                                                   \
static inline T _Complex cacosh##SFX(T _Complex z) {                                \
    T _Complex p, m, s1, s2, sum;                                                   \
    __real__ p = __real__ z + (T)1; __imag__ p = __imag__ z;                        \
    __real__ m = __real__ z - (T)1; __imag__ m = __imag__ z;                        \
    s1 = csqrt##SFX(p);                                                             \
    s2 = csqrt##SFX(m);                                                             \
    T _Complex prod = s1 * s2;                                                      \
    __real__ sum = __real__ z + __real__ prod;                                      \
    __imag__ sum = __imag__ z + __imag__ prod;                                      \
    return clog##SFX(sum);                                                          \
}                                                                                   \
static inline T _Complex catanh##SFX(T _Complex z) {                                \
    T _Complex w1, w2, q;                                                           \
    __real__ w1 = (T)1 + __real__ z; __imag__ w1 = __imag__ z;                      \
    __real__ w2 = (T)1 - __real__ z; __imag__ w2 = -__imag__ z;                     \
    q = w1 / w2;                                                                    \
    T _Complex l = clog##SFX(q);                                                    \
    T _Complex r;                                                                   \
    __real__ r = (T)0.5 * __real__ l;                                               \
    __imag__ r = (T)0.5 * __imag__ l;                                               \
    return r;                                                                       \
}

CC23_COMPLEX_IMPL(, double, sqrt, hypot, atan2, exp, log, sin, cos, sinh, cosh, copysign, fabs)
CC23_COMPLEX_IMPL(f, float, sqrtf, hypotf, atan2f, expf, logf, sinf, cosf, sinhf, coshf, copysignf, fabsf)
CC23_COMPLEX_IMPL(l, long double, sqrtl, hypotl, atan2l, expl, logl, sinl, cosl, sinhl, coshl, copysignl, fabsl)

#undef CC23_COMPLEX_IMPL
