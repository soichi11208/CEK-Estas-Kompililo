#pragma once
/* C23 <stdbit.h> — bit manipulation (self-contained implementations) */
#include <stdint.h>
#include <stdbool.h>

static inline unsigned int cc23_popcount_ui(unsigned int x) {
    unsigned int c = 0;
    while (x) { c += (x & 1u); x >>= 1; }
    return c;
}
static inline unsigned int cc23_popcount_ull(unsigned long long x) {
    unsigned int c = 0;
    while (x) { c += (unsigned int)(x & 1ull); x >>= 1; }
    return c;
}
static inline unsigned int cc23_clz_ui(unsigned int x) {
    unsigned int n = 0;
    if (!x) return 32u;
    while (!(x & 0x80000000u)) { x <<= 1; n++; }
    return n;
}
static inline unsigned int cc23_clz_ull(unsigned long long x) {
    unsigned int n = 0;
    if (!x) return 64u;
    while (!(x & 0x8000000000000000ull)) { x <<= 1; n++; }
    return n;
}
static inline unsigned int cc23_ctz_ui(unsigned int x) {
    unsigned int n = 0;
    if (!x) return 32u;
    while (!(x & 1u)) { x >>= 1; n++; }
    return n;
}
static inline unsigned int cc23_ctz_ull(unsigned long long x) {
    unsigned int n = 0;
    if (!x) return 64u;
    while (!(x & 1ull)) { x >>= 1; n++; }
    return n;
}
static inline unsigned int cc23_first_leading_one_ui(unsigned int x) { return x ? 32u - cc23_clz_ui(x) : 0u; }

#define stdc_count_ones(x)     _Generic((x), unsigned int: cc23_popcount_ui, int: cc23_popcount_ui, default: cc23_popcount_ull)(x)
#define stdc_count_zeros(x)    _Generic((x), unsigned int: (32u - cc23_popcount_ui), default: (64u - cc23_popcount_ull))(x)
#define stdc_leading_zeros(x)  _Generic((x), unsigned int: cc23_clz_ui, int: cc23_clz_ui, default: cc23_clz_ull)(x)
#define stdc_trailing_zeros(x) _Generic((x), unsigned int: cc23_ctz_ui, int: cc23_ctz_ui, default: cc23_ctz_ull)(x)
#define stdc_leading_ones(x)   (stdc_leading_zeros(~(x)))
#define stdc_trailing_ones(x)  (stdc_trailing_zeros(~(x)))
#define stdc_has_single_bit(x) (stdc_count_ones(x) == 1)
#define stdc_bit_width(x)      ((x) == 0 ? 0 : stdc_leading_zeros(0) - stdc_leading_zeros(x))
#define stdc_bit_floor(x)      ((x) == 0 ? 0 : (((x) >> 1) | ((x) >> 2) | 1u) & 0)  /* placeholder */
#define stdc_bit_ceil(x)       ((x) <= 1 ? 1 : (1u << stdc_bit_width((x) - 1)))
