#pragma once
/* C23 <stdckdint.h> — checked integer arithmetic
 *
 * 演算は符号+絶対値(unsigned long long)で行い、結果型 (*result の型) の
 * 範囲に収まるかを判定する。*result を別の型のポインタとして書き換える
 * ことはしない。 */
#include <stdbool.h>
#include <limits.h>

/* 符号+絶対値での加算。戻り値は絶対値が unsigned long long を溢れたか。 */
static inline bool __cc23_ckd_add_value(unsigned long long amag, int aneg,
                                        unsigned long long bmag, int bneg,
                                        unsigned long long* outmag,
                                        int* outneg) {
    if (aneg == bneg) {
        *outneg = aneg;
        if (amag > ULLONG_MAX - bmag) {
            *outmag = amag + bmag;
            return true;
        }
        *outmag = amag + bmag;
        return false;
    }
    if (amag >= bmag) {
        *outneg = aneg;
        *outmag = amag - bmag;
    } else {
        *outneg = bneg;
        *outmag = bmag - amag;
    }
    if (*outmag == 0) *outneg = 0;
    return false;
}

static inline bool __cc23_ckd_sub_value(unsigned long long amag, int aneg,
                                        unsigned long long bmag, int bneg,
                                        unsigned long long* outmag,
                                        int* outneg) {
    if (bmag != 0) bneg = !bneg;
    return __cc23_ckd_add_value(amag, aneg, bmag, bneg, outmag, outneg);
}

static inline bool __cc23_ckd_mul_value(unsigned long long amag, int aneg,
                                        unsigned long long bmag, int bneg,
                                        unsigned long long* outmag,
                                        int* outneg) {
    bool overflow = amag != 0 && bmag > ULLONG_MAX / amag;
    *outmag = amag * bmag;
    *outneg = (aneg != bneg) && *outmag != 0;
    return overflow;
}

static inline bool __cc23_ckd_in_range(unsigned long long mag, int neg,
                                       unsigned long long maxpos,
                                       unsigned long long maxneg) {
    return neg ? mag <= maxneg : mag <= maxpos;
}

/* ---- 結果型ごとのラッパー ----
 * オペランドは「unsigned long long へ変換したビット列」と「元の型が
 * 符号付きか」の組で受け取る。符号付きの負値は 2 の補数として
 * 渡ってくるので、絶対値は 0 - bits で復元できる。 */
#define __CC23_CKD_DEFINE(SUFFIX, T, MAXPOS, MAXNEG)                          \
static inline bool __cc23_ckd_add_##SUFFIX(T* r, unsigned long long abits,    \
                                           int asigned,                       \
                                           unsigned long long bbits,          \
                                           int bsigned) {                     \
    int aneg = asigned && (abits >> 63);                                      \
    int bneg = bsigned && (bbits >> 63);                                      \
    unsigned long long amag = aneg ? 0ULL - abits : abits;                    \
    unsigned long long bmag = bneg ? 0ULL - bbits : bbits;                    \
    unsigned long long mag;                                                   \
    int neg;                                                                  \
    bool overflow = __cc23_ckd_add_value(amag, aneg, bmag, bneg,              \
                                         &mag, &neg);                         \
    *r = (T)(neg ? 0ULL - mag : mag);                                         \
    return overflow || !__cc23_ckd_in_range(mag, neg, MAXPOS, MAXNEG);        \
}                                                                             \
static inline bool __cc23_ckd_sub_##SUFFIX(T* r, unsigned long long abits,    \
                                           int asigned,                       \
                                           unsigned long long bbits,          \
                                           int bsigned) {                     \
    int aneg = asigned && (abits >> 63);                                      \
    int bneg = bsigned && (bbits >> 63);                                      \
    unsigned long long amag = aneg ? 0ULL - abits : abits;                    \
    unsigned long long bmag = bneg ? 0ULL - bbits : bbits;                    \
    unsigned long long mag;                                                   \
    int neg;                                                                  \
    bool overflow = __cc23_ckd_sub_value(amag, aneg, bmag, bneg,              \
                                         &mag, &neg);                         \
    *r = (T)(neg ? 0ULL - mag : mag);                                         \
    return overflow || !__cc23_ckd_in_range(mag, neg, MAXPOS, MAXNEG);        \
}                                                                             \
static inline bool __cc23_ckd_mul_##SUFFIX(T* r, unsigned long long abits,    \
                                           int asigned,                       \
                                           unsigned long long bbits,          \
                                           int bsigned) {                     \
    int aneg = asigned && (abits >> 63);                                      \
    int bneg = bsigned && (bbits >> 63);                                      \
    unsigned long long amag = aneg ? 0ULL - abits : abits;                    \
    unsigned long long bmag = bneg ? 0ULL - bbits : bbits;                    \
    unsigned long long mag;                                                   \
    int neg;                                                                  \
    bool overflow = __cc23_ckd_mul_value(amag, aneg, bmag, bneg,              \
                                         &mag, &neg);                         \
    *r = (T)(neg ? 0ULL - mag : mag);                                         \
    return overflow || !__cc23_ckd_in_range(mag, neg, MAXPOS, MAXNEG);        \
}

__CC23_CKD_DEFINE(sc,  signed char,        (unsigned long long)SCHAR_MAX, (unsigned long long)SCHAR_MAX + 1ULL)
__CC23_CKD_DEFINE(uc,  unsigned char,      (unsigned long long)UCHAR_MAX, 0ULL)
__CC23_CKD_DEFINE(c,   char,               (unsigned long long)CHAR_MAX,  (unsigned long long)CHAR_MAX + 1ULL)
__CC23_CKD_DEFINE(s,   short,              (unsigned long long)SHRT_MAX,  (unsigned long long)SHRT_MAX + 1ULL)
__CC23_CKD_DEFINE(us,  unsigned short,     (unsigned long long)USHRT_MAX, 0ULL)
__CC23_CKD_DEFINE(i,   int,                (unsigned long long)INT_MAX,   (unsigned long long)INT_MAX + 1ULL)
__CC23_CKD_DEFINE(ui,  unsigned int,       (unsigned long long)UINT_MAX,  0ULL)
__CC23_CKD_DEFINE(l,   long,               (unsigned long long)LONG_MAX,  (unsigned long long)LONG_MAX + 1ULL)
__CC23_CKD_DEFINE(ul,  unsigned long,      (unsigned long long)ULONG_MAX, 0ULL)
__CC23_CKD_DEFINE(ll,  long long,          (unsigned long long)LLONG_MAX, (unsigned long long)LLONG_MAX + 1ULL)
__CC23_CKD_DEFINE(ull, unsigned long long, (unsigned long long)ULLONG_MAX, 0ULL)
__CC23_CKD_DEFINE(b,   bool,               1ULL, 0ULL)

/* オペランドの型が符号付きか (制御式は評価されない) */
#define __CC23_CKD_SIGNED(x)                                                  \
    _Generic((x),                                                             \
        char:               ((char)-1 < 0),                                   \
        signed char:        1,                                                \
        unsigned char:      0,                                                \
        short:              1,                                                \
        unsigned short:     0,                                                \
        int:                1,                                                \
        unsigned int:       0,                                                \
        long:               1,                                                \
        unsigned long:      0,                                                \
        long long:          1,                                                \
        unsigned long long: 0,                                                \
        bool:               0                                                 \
    )

/* ---- 結果ポインタの型に応じたラッパーの選択 ---- */

#define __CC23_CKD_DISPATCH(op, r, a, b)                                      \
    _Generic((r),                                                             \
        signed char*:        __cc23_ckd_##op##_sc,                            \
        unsigned char*:      __cc23_ckd_##op##_uc,                            \
        char*:               __cc23_ckd_##op##_c,                             \
        short*:              __cc23_ckd_##op##_s,                             \
        unsigned short*:     __cc23_ckd_##op##_us,                            \
        int*:                __cc23_ckd_##op##_i,                             \
        unsigned int*:       __cc23_ckd_##op##_ui,                            \
        long*:               __cc23_ckd_##op##_l,                             \
        unsigned long*:      __cc23_ckd_##op##_ul,                            \
        long long*:          __cc23_ckd_##op##_ll,                            \
        unsigned long long*: __cc23_ckd_##op##_ull,                           \
        bool*:               __cc23_ckd_##op##_b                              \
    )((r),                                                                    \
      (unsigned long long)(a), __CC23_CKD_SIGNED(a),                          \
      (unsigned long long)(b), __CC23_CKD_SIGNED(b))

#define ckd_add(r, a, b) __CC23_CKD_DISPATCH(add, r, a, b)
#define ckd_sub(r, a, b) __CC23_CKD_DISPATCH(sub, r, a, b)
#define ckd_mul(r, a, b) __CC23_CKD_DISPATCH(mul, r, a, b)
