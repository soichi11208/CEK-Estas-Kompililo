#pragma once
/* C23 <stdbit.h> — bit manipulation macros and functions.
   幅ごと (8/16/32/64bit) の関数を用意し、型総称マクロで振り分ける。 */
#include <stdbool.h>
#include <limits.h>

/* 幅ごとの実装を生成する。T はその幅の符号なし型、W はビット幅。 */
#define CEK_DEF_BITFNS(SFX, T, W)                                             \
static inline unsigned int cek_ones_##SFX(T x) {                              \
    unsigned int c = 0;                                                        \
    for (int i = 0; i < (W); i++) c += (unsigned int)((x >> i) & 1u);          \
    return c;                                                                  \
}                                                                              \
static inline unsigned int cek_zeros_##SFX(T x) {                             \
    return (unsigned int)(W) - cek_ones_##SFX(x);                             \
}                                                                              \
static inline unsigned int cek_lz_##SFX(T x) {                                \
    unsigned int n = 0;                                                        \
    for (int i = (W) - 1; i >= 0; i--) { if ((x >> i) & 1u) break; n++; }      \
    return n;                                                                  \
}                                                                              \
static inline unsigned int cek_tz_##SFX(T x) {                                \
    unsigned int n = 0;                                                        \
    for (int i = 0; i < (W); i++) { if ((x >> i) & 1u) break; n++; }           \
    return n;                                                                  \
}                                                                              \
static inline unsigned int cek_lo_##SFX(T x) {                                \
    unsigned int n = 0;                                                        \
    for (int i = (W) - 1; i >= 0; i--) { if (!((x >> i) & 1u)) break; n++; }   \
    return n;                                                                  \
}                                                                              \
static inline unsigned int cek_to_##SFX(T x) {                                \
    unsigned int n = 0;                                                        \
    for (int i = 0; i < (W); i++) { if (!((x >> i) & 1u)) break; n++; }        \
    return n;                                                                  \
}                                                                              \
static inline unsigned int cek_flo_##SFX(T x) {                               \
    unsigned int n = cek_lz_##SFX(x);                                         \
    return n == (unsigned int)(W) ? 0u : n + 1u;                               \
}                                                                              \
static inline unsigned int cek_flz_##SFX(T x) {                               \
    unsigned int n = cek_lo_##SFX(x);                                         \
    return n == (unsigned int)(W) ? 0u : n + 1u;                               \
}                                                                              \
static inline unsigned int cek_fto_##SFX(T x) {                               \
    unsigned int n = cek_tz_##SFX(x);                                         \
    return n == (unsigned int)(W) ? 0u : n + 1u;                               \
}                                                                              \
static inline unsigned int cek_ftz_##SFX(T x) {                               \
    unsigned int n = cek_to_##SFX(x);                                         \
    return n == (unsigned int)(W) ? 0u : n + 1u;                               \
}                                                                              \
static inline unsigned int cek_width_##SFX(T x) {                             \
    return (unsigned int)(W) - cek_lz_##SFX(x);                               \
}                                                                              \
static inline T cek_floor_##SFX(T x) {                                        \
    T r = (T)1;                                                                \
    if (x == (T)0) return (T)0;                                                \
    while ((T)(r << 1) != (T)0 && (T)(r << 1) <= x) r = (T)(r << 1);           \
    return r;                                                                  \
}                                                                              \
static inline T cek_ceil_##SFX(T x) {                                         \
    T r = (T)1;                                                                \
    if (x <= (T)1) return (T)1;                                                \
    while ((T)(r << 1) != (T)0 && (T)(r << 1) < x) r = (T)(r << 1);            \
    if ((T)(r << 1) == (T)0) return (T)0;   /* 表現できない場合は 0 */          \
    return (T)(r << 1);                                                        \
}

CEK_DEF_BITFNS(uc, unsigned char, 8)
CEK_DEF_BITFNS(us, unsigned short, 16)
CEK_DEF_BITFNS(ui, unsigned int, (int)(sizeof(unsigned int) * CHAR_BIT))
CEK_DEF_BITFNS(ul, unsigned long, (int)(sizeof(unsigned long) * CHAR_BIT))
CEK_DEF_BITFNS(ull, unsigned long long, (int)(sizeof(unsigned long long) * CHAR_BIT))

#undef CEK_DEF_BITFNS

/* 各幅の公開関数 (C23 7.18.1 の "stdc_foo_uc" 等) */
#define CEK_PUBLIC_BITFNS(SFX, T)                                        \
static inline unsigned int stdc_count_ones_##SFX(T x) { return cek_ones_##SFX(x); }           \
static inline unsigned int stdc_count_zeros_##SFX(T x) { return cek_zeros_##SFX(x); }         \
static inline unsigned int stdc_leading_zeros_##SFX(T x) { return cek_lz_##SFX(x); }          \
static inline unsigned int stdc_leading_ones_##SFX(T x) { return cek_lo_##SFX(x); }           \
static inline unsigned int stdc_trailing_zeros_##SFX(T x) { return cek_tz_##SFX(x); }         \
static inline unsigned int stdc_trailing_ones_##SFX(T x) { return cek_to_##SFX(x); }          \
static inline unsigned int stdc_first_leading_one_##SFX(T x) { return cek_flo_##SFX(x); }     \
static inline unsigned int stdc_first_leading_zero_##SFX(T x) { return cek_flz_##SFX(x); }    \
static inline unsigned int stdc_first_trailing_one_##SFX(T x) { return cek_fto_##SFX(x); }    \
static inline unsigned int stdc_first_trailing_zero_##SFX(T x) { return cek_ftz_##SFX(x); }   \
static inline unsigned int stdc_bit_width_##SFX(T x) { return cek_width_##SFX(x); }           \
static inline bool stdc_has_single_bit_##SFX(T x) { return cek_ones_##SFX(x) == 1; }          \
static inline T stdc_bit_floor_##SFX(T x) { return cek_floor_##SFX(x); }                      \
static inline T stdc_bit_ceil_##SFX(T x) { return cek_ceil_##SFX(x); }

CEK_PUBLIC_BITFNS(uc, unsigned char)
CEK_PUBLIC_BITFNS(us, unsigned short)
CEK_PUBLIC_BITFNS(ui, unsigned int)
CEK_PUBLIC_BITFNS(ul, unsigned long)
CEK_PUBLIC_BITFNS(ull, unsigned long long)

#undef CEK_PUBLIC_BITFNS

/* 型総称: 引数の型から幅を選ぶ。char/bool は 8bit として扱う。 */
#define CEK_BIT_CALL(fn, x) _Generic((x),                                        \
    bool: fn##_uc, char: fn##_uc, signed char: fn##_uc, unsigned char: fn##_uc,   \
    short: fn##_us, unsigned short: fn##_us,                                      \
    int: fn##_ui, unsigned int: fn##_ui,                                          \
    long: fn##_ul, unsigned long: fn##_ul,                                        \
    long long: fn##_ull, unsigned long long: fn##_ull,                            \
    default: fn##_ull)(x)

#define stdc_count_ones(x)        CEK_BIT_CALL(cek_ones, x)
#define stdc_count_zeros(x)       CEK_BIT_CALL(cek_zeros, x)
#define stdc_leading_zeros(x)     CEK_BIT_CALL(cek_lz, x)
#define stdc_leading_ones(x)      CEK_BIT_CALL(cek_lo, x)
#define stdc_trailing_zeros(x)    CEK_BIT_CALL(cek_tz, x)
#define stdc_trailing_ones(x)     CEK_BIT_CALL(cek_to, x)
#define stdc_first_leading_one(x) CEK_BIT_CALL(cek_flo, x)
#define stdc_first_leading_zero(x) CEK_BIT_CALL(cek_flz, x)
#define stdc_first_trailing_one(x) CEK_BIT_CALL(cek_fto, x)
#define stdc_first_trailing_zero(x) CEK_BIT_CALL(cek_ftz, x)
#define stdc_bit_width(x)         CEK_BIT_CALL(cek_width, x)
#define stdc_has_single_bit(x)    (CEK_BIT_CALL(cek_ones, x) == 1)
#define stdc_bit_floor(x)         CEK_BIT_CALL(cek_floor, x)
#define stdc_bit_ceil(x)          CEK_BIT_CALL(cek_ceil, x)
