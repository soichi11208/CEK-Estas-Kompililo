#pragma once
/* C23 <complex.h> — 複素数演算(コンパイラネイティブ)
   注: glibc の複素数関数は MEMORY クラス渡しのため本コンパイラの
   参照渡し規約と非互換。conj/cabs/carg はネイティブ実装を提供する。 */
#include <math.h>

#define complex _Complex

#undef I
#define I 1.0i

#define creal(z)  __real__ (z)
#define cimag(z)  __imag__ (z)
#define crealf(z) __real__ (z)
#define cimagf(z) __imag__ (z)

/* 共役: re - im*i */
static inline double _Complex conj(double _Complex z) {
    return __real__ z - __imag__ z * 1.0i;
}

/* 絶対値 */
static inline double cabs(double _Complex z) {
    double re = __real__ z, im = __imag__ z;
    return sqrt(re * re + im * im);
}

/* 偏角 */
static inline double carg(double _Complex z) {
    return atan2(__imag__ z, __real__ z);
}
