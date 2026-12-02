#pragma once
/* C23 <stdbit.h> — bit manipulation macros and functions.
   幅ごと (8/16/32/64bit) の関数を用意し、型総称マクロで振り分ける。 */
#include <stdbool.h>
#include <limits.h>

/* 幅ごとの実装を生成する。T はその幅の符号なし型、W はビット幅。 */
#define CC23_DEF_BITFNS(SFX, T, W)                                             \
static inline unsigned int cc23_ones_##SFX(T x) {                              \
    unsigned int c = 0;                                                        \
    for (int i = 0; i < (W); i++) c += (unsigned int)((x >> i) & 1u);          \
    return c;                                                                  \
}                                                                              \
static inline unsigned int cc23_zeros_##SFX(T x) {                             \
    return (unsigned int)(W) - cc23_ones_##SFX(x);                             \
}                                                                              \
static inline unsigned int cc23_lz_##SFX(T x) {                                \
    unsigned int n = 0;                                                        \
    for (int i = (W) - 1; i >= 0; i--) { if ((x >> i) & 1u) break; n++; }      \
    return n;                                                                  \
}                                                                              \
static inline unsigned int cc23_tz_##SFX(T x) {                                \
    unsigned int n = 0;                                                        \
    for (int i = 0; i < (W); i++) { if ((x >> i) & 1u) break; n++; }           \
    return n;                                                                  \
}                                                                              \
static inline unsigned int cc23_lo_##SFX(T x) {                                \
    unsigned int n = 0;                                                        \
    for (int i = (W) - 1; i >= 0; i--) { if (!((x >> i) & 1u)) break; n++; }   \
    return n;                                                                  \
}                                                                              \
static inline unsigned int cc23_to_##SFX(T x) {                                \
    unsigned int n = 0;                                                        \
    for (int i = 0; i < (W); i++) { if (!((x >> i) & 1u)) break; n++; }        \
    return n;                                                                  \
}                                                                              \
static inline unsigned int cc23_flo_##SFX(T x) {                               \
    unsigned int n = cc23_lz_##SFX(x);                                         \
    return n == (unsigned int)(W) ? 0u : n + 1u;                               \
}                                                                              \
static inline unsigned int cc23_flz_##SFX(T x) {                               \
    unsigned int n = cc23_lo_##SFX(x);                                         \
    return n == (unsigned int)(W) ? 0u : n + 1u;                               \
}                                                                              \
static inline unsigned int cc23_fto_##SFX(T x) {                               \
    unsigned int n = cc23_tz_##SFX(x);                                         \
    return n == (unsigned int)(W) ? 0u : n + 1u;                               \
}                                                                              \
static inline unsigned int cc23_ftz_##SFX(T x) {                               \
    unsigned int n = cc23_to_##SFX(x);                                         \
    return n == (unsigned int)(W) ? 0u : n + 1u;                               \
}                                                                              \
static inline unsigned int cc23_width_##SFX(T x) {                             \
    return (unsigned int)(W) - cc23_lz_##SFX(x);                               \
}                                                                              \
static inline T cc23_floor_##SFX(T x) {                                        \
    T r = (T)1;                                                                \
    if (x == (T)0) return (T)0;                                                \
    while ((T)(r << 1) != (T)0 && (T)(r << 1) <= x) r = (T)(r << 1);           \
    return r;                                                                  \
}                                                                              \
static inline T cc23_ceil_##SFX(T x) {                                         \
    T r = (T)1;                                                                \
    if (x <= (T)1) return (T)1;                                                \
    while ((T)(r << 1) != (T)0 && (T)(r << 1) < x) r = (T)(r << 1);            \
    if ((T)(r << 1) == (T)0) return (T)0;   /* 表現できない場合は 0 */          \
    return (T)(r << 1);                                                        \
}

CC23_DEF_BITFNS(uc, unsigned char, 8)
CC23_DEF_BITFNS(us, unsigned short, 16)
CC23_DEF_BITFNS(ui, unsigned int, (int)(sizeof(unsigned int) * CHAR_BIT))
CC23_DEF_BITFNS(ul, unsigned long, (int)(sizeof(unsigned long) * CHAR_BIT))
CC23_DEF_BITFNS(ull, unsigned long long, (int)(sizeof(unsigned long long) * CHAR_BIT))

#undef CC23_DEF_BITFNS

/* 各幅の公開関数 (C23 7.18.1 の "stdc_foo_uc" 等) */
#define CC23_PUBLIC_BITFNS(SFX, T)                                        \
static inline unsigned int stdc_count_ones_##SFX(T x) { return cc23_ones_##SFX(x); }           \
static inline unsigned int stdc_count_zeros_##SFX(T x) { return cc23_zeros_##SFX(x); }         \
static inline unsigned int stdc_leading_zeros_##SFX(T x) { return cc23_lz_##SFX(x); }          \
static inline unsigned int stdc_leading_ones_##SFX(T x) { return cc23_lo_##SFX(x); }           \
static inline unsigned int stdc_trailing_zeros_##SFX(T x) { return cc23_tz_##SFX(x); }         \
static inline unsigned int stdc_trailing_ones_##SFX(T x) { return cc23_to_##SFX(x); }          \
static inline unsigned int stdc_first_leading_one_##SFX(T x) { return cc23_flo_##SFX(x); }     \
static inline unsigned int stdc_first_leading_zero_##SFX(T x) { return cc23_flz_##SFX(x); }    \
static inline unsigned int stdc_first_trailing_one_##SFX(T x) { return cc23_fto_##SFX(x); }    \
static inline unsigned int stdc_first_trailing_zero_##SFX(T x) { return cc23_ftz_##SFX(x); }   \
static inline unsigned int stdc_bit_width_##SFX(T x) { return cc23_width_##SFX(x); }           \
static inline bool stdc_has_single_bit_##SFX(T x) { return cc23_ones_##SFX(x) == 1; }          \
static inline T stdc_bit_floor_##SFX(T x) { return cc23_floor_##SFX(x); }                      \
static inline T stdc_bit_ceil_##SFX(T x) { return cc23_ceil_##SFX(x); }

CC23_PUBLIC_BITFNS(uc, unsigned char)
CC23_PUBLIC_BITFNS(us, unsigned short)
CC23_PUBLIC_BITFNS(ui, unsigned int)
CC23_PUBLIC_BITFNS(ul, unsigned long)
CC23_PUBLIC_BITFNS(ull, unsigned long long)

#undef CC23_PUBLIC_BITFNS

/* 型総称: 引数の型から幅を選ぶ。char/bool は 8bit として扱う。 */
#define CC23_BIT_CALL(fn, x) _Generic((x),                                        \
    bool: fn##_uc, char: fn##_uc, signed char: fn##_uc, unsigned char: fn##_uc,   \
    short: fn##_us, unsigned short: fn##_us,                                      \
    int: fn##_ui, unsigned int: fn##_ui,                                          \
    long: fn##_ul, unsigned long: fn##_ul,                                        \
    long long: fn##_ull, unsigned long long: fn##_ull,                            \
    default: fn##_ull)(x)

#define stdc_count_ones(x)        CC23_BIT_CALL(cc23_ones, x)
#define stdc_count_zeros(x)       CC23_BIT_CALL(cc23_zeros, x)
#define stdc_leading_zeros(x)     CC23_BIT_CALL(cc23_lz, x)
#define stdc_leading_ones(x)      CC23_BIT_CALL(cc23_lo, x)
#define stdc_trailing_zeros(x)    CC23_BIT_CALL(cc23_tz, x)
#define stdc_trailing_ones(x)     CC23_BIT_CALL(cc23_to, x)
#define stdc_first_leading_one(x) CC23_BIT_CALL(cc23_flo, x)
#define stdc_first_leading_zero(x) CC23_BIT_CALL(cc23_flz, x)
#define stdc_first_trailing_one(x) CC23_BIT_CALL(cc23_fto, x)
#define stdc_first_trailing_zero(x) CC23_BIT_CALL(cc23_ftz, x)
#define stdc_bit_width(x)         CC23_BIT_CALL(cc23_width, x)
#define stdc_has_single_bit(x)    (CC23_BIT_CALL(cc23_ones, x) == 1)
#define stdc_bit_floor(x)         CC23_BIT_CALL(cc23_floor, x)
#define stdc_bit_ceil(x)          CC23_BIT_CALL(cc23_ceil, x)
