#include <stdio.h>

enum Wide : unsigned long { High = (1ul << 63), Next, Derived = Next + 1 };
enum Tiny : unsigned char { TinyValue = 40 };

static_assert(Next == (1ul << 63) + 1);
static_assert(Derived == (1ul << 63) + 2);
static_assert(sizeof(enum Wide) == sizeof(unsigned long));

int main(void) {
    enum Wide value = Derived;
    {
        enum { TinyValue = 7, Another = TinyValue + 1 };
        if (Another != 8)
            return 1;
    }
    if (value - High != 2)
        return 2;
    printf("%d\n", TinyValue + 2);
    return 0;
}
