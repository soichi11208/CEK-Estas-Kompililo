#include <stdio.h>
enum Wide { WideValue = 1ul << 63, WideNext };
enum Mixed { Negative = -1, Positive = 1l << 40 };
enum Growing { AtLimit = 2147483647, PastLimit };
static_assert(sizeof WideValue == sizeof(enum Wide));
static_assert(PastLimit == 2147483648ul);
int main(void) {
    enum Wide wide = WideNext;
    enum Mixed mixed = Negative;
    printf("%d\n", wide - WideValue == 1 && mixed < 0 ? 42 : 0);
}
