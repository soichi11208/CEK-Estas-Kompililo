#include <stdio.h>
#include <limits.h>
#include <stdint.h>
#include <float.h>
int main(void) {
    printf("limits %d %d %d %d %d %d %d %d %d %d %d %d %d\n",
        CHAR_BIT, SCHAR_MIN, SCHAR_MAX, UCHAR_MAX, SHRT_MIN, SHRT_MAX, USHRT_MAX,
        INT_MIN, INT_MAX, UINT_MAX, LONG_MAX == 9223372036854775807L, LLONG_MAX == 9223372036854775807LL,
        MB_LEN_MAX);
    printf("widths %d %d %d %d %d %d %d %d %d %d %d %d %d\n",
        BOOL_WIDTH, CHAR_WIDTH, SCHAR_WIDTH, UCHAR_WIDTH, SHRT_WIDTH, USHRT_WIDTH,
        INT_WIDTH, UINT_WIDTH, LONG_WIDTH, ULONG_WIDTH, LLONG_WIDTH, ULLONG_WIDTH, BITINT_MAXWIDTH);
    printf("stdint %d %d %d %d %d %d %d %d\n", INT8_WIDTH, INT16_WIDTH, INT32_WIDTH, INT64_WIDTH,
        UINT8_WIDTH, UINT16_WIDTH, UINT32_WIDTH, UINT64_WIDTH);
    printf("minmax %lld %lld %llu %llu\n", (long long)INT64_MIN, (long long)INT64_MAX,
        (unsigned long long)UINT64_MAX, (unsigned long long)UINTPTR_MAX);
    printf("cstr %lld %llu %d %d\n", (long long)INT64_C(-5), (unsigned long long)UINT64_C(5),
        (int)INT8_C(3), (int)UINT8_C(200));
    printf("float %d %d %d %d %d\n", FLT_RADIX, FLT_MANT_DIG, DBL_MANT_DIG, LDBL_MANT_DIG, FLT_EVAL_METHOD);
    printf("float2 %d %d %d %d %d %d\n", FLT_DIG, DBL_DIG, LDBL_DIG, FLT_MIN_EXP, DBL_MAX_EXP, LDBL_MAX_EXP);
    printf("float3 %d %d %d %d\n", FLT_MAX_10_EXP, DBL_MIN_10_EXP, LDBL_MIN_10_EXP, DECIMAL_DIG);
    printf("float4 %d %d %d %d %d %d %d %d\n", FLT_HAS_SUBNORM, DBL_HAS_SUBNORM, LDBL_HAS_SUBNORM,
        FLT_DECIMAL_DIG, DBL_DECIMAL_DIG, LDBL_DECIMAL_DIG, FLT_TRUE_MIN > 0, LDBL_IS_IEC_60559);
    printf("float5 %.10e %.10e %.10Lg\n", (double)FLT_EPSILON, DBL_EPSILON, (long double)LDBL_EPSILON);
    return 0;
}
