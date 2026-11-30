#include <stdio.h>
#include <stddef.h>

enum Small : unsigned char { SA = 1, SB = 2 };       /* C23 fixed underlying type */
struct Flex { int n; int a[]; };                      /* C23 flexible array member */

[[nodiscard]] static int nd(void) { return 7; }       /* C23 attribute */

int main(void) {
    printf("%d %d\n", (int)sizeof(enum Small), (int)sizeof(struct Flex));
    printf("%d %d %d %d\n", SA, SB, (int)sizeof(SA), nd());

    int bin = 0b1010;              /* binary literal */
    long sep = 1'000'000;          /* digit separator */
    int ch = u8'a';                /* u8 character literal */
    printf("%d %ld %d\n", bin, sep, ch);

    int z[4] = {};                 /* C23 empty initializer */
    struct Flex f = {};            /* 空初期化子(構造体) */
    printf("%d %d %d %d %d\n", z[0], z[1], z[2], z[3], f.n);

    typeof(bin) t = 42;            /* typeof */
    constexpr int ce = 5;          /* constexpr */
    printf("%d %d\n", t, ce);

    int arr[3] = {[2] = 9};        /* designated initializer */
    printf("%d %d %d\n", arr[0], arr[1], arr[2]);
    return 0;
}
