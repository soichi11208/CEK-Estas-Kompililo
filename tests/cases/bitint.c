#include <limits.h>
#include <stdio.h>

typedef unsigned _BitInt(3) U3;
typedef _BitInt(9) I9;

static_assert(7uwb + 1uwb == 0);
static_assert((U3)13 == 5);
static_assert((9223372036854775808uwb >> 63) == 1);
static_assert(-1L < 1U);
static_assert(sizeof(7uwb + 1uwb) == sizeof(U3));
constexpr U3 named = 6uwb + 4uwb;
static_assert(named == 2);
enum { folded = 7uwb + 2uwb };
static_assert(folded == 1);
struct AssertMember {
    static_assert((1 ? 7uwb + 2uwb : 3uwb) == 1, "same " "precision");
    int member;
};
static int sized[7uwb + 2uwb];
static_assert(sizeof(sized) == sizeof(int));

static U3 global = 7uwb + 1uwb;
static U3 array[] = {15, 10, 8};
static unsigned _BitInt(64) upper = (9223372036854775808uwb >> 63);
static I9 narrow(int value) { return value; }

int main(void) {
    U3 x = 7;
    int before = x++;
    int after = ++x;
    int wrapped = (x += 7);
    int combined = 7uwb + 3uwb;
    int converted = (U3)13;
    int inverted = (int)~0uwb;
    int negative = narrow(-17);
    I9 y = -128;
    int shifted = y >> 3;
    int divided = y / 4uwb;
    int mixed = -1 < 7uwb;
    int rank = _Generic(1uwb + 4uwb, unsigned _BitInt(3): 3, default: 0);
    unsigned _BitInt(64) high = 1uwb;
    high <<= 63;
    printf("%d %d %d %d %d %d %d %d %d %d %d\n", before, after, wrapped,
           combined, converted, inverted, negative, shifted, divided, mixed, rank);
    x ^= 5uwb;
    x &= 3uwb;
    x |= 2uwb;
    printf("%d %d %d %d %d %d %d %d\n", (int)global, (int)array[0], (int)array[1],
           (int)array[2], (int)(high >> 63), BITINT_MAXWIDTH >= 64, (int)upper, (int)x);
    switch (folded) {
    case 7uwb + 2uwb:
        return 0;
    default:
        return 1;
    }
}
