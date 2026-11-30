#include <stdio.h>
typedef int Integer;

static int read_qualified(const volatile int *pointer) { return *pointer; }

int main(void) {
    const Integer left = 7;
    volatile int right = 9;
    int ordinary = 2;
    int *const fixed = &ordinary;
    auto copy = left;
    typeof_unqual(left) mutable = 1;
    typeof_unqual(int *const) moving = &copy;
    moving = &mutable;
    copy++;
    ++*fixed;
    ++*moving;
    int qualified = _Generic(1 ? &left : &right,
        const int*: 1, volatile int*: 2, const volatile int*: 3, default: 0);
    int void_type = _Generic(0 ? (void*)&ordinary : &left,
        void*: 1, const void*: 2, default: 0);
    const volatile void *erased = &right;
    const volatile int *restored = erased;
    restored = &left;
    struct Pointers { const volatile int *values[2]; };
    struct Pointers group = {{&ordinary, &right}};
    struct Pointers selected = (struct Pointers){{&left, &ordinary}};
    printf("%d %d %d %d %d %d %d %d %d\n", copy, mutable, ordinary, qualified, void_type,
           read_qualified(&right), read_qualified(restored), *group.values[0], *selected.values[0]);
    return 0;
}
