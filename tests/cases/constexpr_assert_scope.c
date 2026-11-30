#include <stdio.h>

constexpr int value = 40;
static_assert(value == 40);
constexpr int derived = value + 2;

static int exercise(void) {
    constexpr int value = 42;
    static_assert(value == 42);
    {
        constexpr int value = 7;
        static_assert(value == 7);
    }
    static_assert(value == 42);
    return value;
}

static_assert(value == 40);

int main(void) {
    printf("%d\n", derived == exercise() ? derived : 0);
    return 0;
}
