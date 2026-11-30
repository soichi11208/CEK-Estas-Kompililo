#include <stdatomic.h>
#include <stdio.h>

static int next(int *calls) {
    ++*calls;
    return 42;
}

int main(void) {
    struct { _Atomic signed char value; unsigned char guard; } data = {-7, 41};
    _Atomic float real = 1.25f;
    _Atomic double wide = 2.5;
    int first = 1, second = 2;
    int * _Atomic pointer = &first;
    int calls = 0;
    if (atomic_exchange(&data.value, next(&calls)) != -7 || calls != 1)
        return 1;
    if (atomic_exchange(&real, 3.5) != 1.25f || real != 3.5f)
        return 2;
    if (atomic_exchange(&wide, 4) != 2.5 || wide != 4.0)
        return 3;
    if (atomic_exchange(&pointer, &second) != &first || pointer != &second)
        return 4;
    if (data.guard != 41) return 5;
    printf("%d\n", (int)data.value);
    return 0;
}
