#include <stdint.h>
#include <stddef.h>
#include <stdio.h>

#if INT8_MIN != -128 || UINT64_MAX != UINT64_C(18446744073709551615)
#error incorrect specified-width limits
#endif
#if UINT_FAST32_WIDTH != 64 || INT_LEAST16_WIDTH != 16 || PTRDIFF_WIDTH != 64
#error incorrect target widths
#endif

static_assert(_Generic(UINT16_MAX, int: 1, default: 0));
static_assert(_Generic(UINT32_C(1), uint_least32_t: 1, default: 0));
static_assert(_Generic(INT64_C(1), int_least64_t: 1, default: 0));
static_assert(_Generic(SIZE_MAX, size_t: 1, default: 0));
static_assert(_Generic(INTPTR_MAX, intptr_t: 1, default: 0));

int main(void) {
    uint64_t high = UINT64_C(18446744073709551615);
    printf("%d\n", high == UINTMAX_MAX && INTMAX_MIN < -INTMAX_C(1) ? 42 : 0);
    return 0;
}
