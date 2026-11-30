#include <stdatomic.h>
#include <stdio.h>

int main(void) {
    _Atomic short object = -7;
    short expected = 0;
    if (atomic_compare_exchange_strong(&object, &expected, 8) ||
        expected != -7 || object != -7)
        return 1;
    if (!atomic_compare_exchange_strong(&object, &expected, 42) ||
        expected != -7 || object != 42)
        return 2;
    _Atomic float real = 1.25f;
    float guess = 2.5f;
    if (atomic_compare_exchange_weak(&real, &guess, 3.5f) ||
        guess != 1.25f || real != 1.25f)
        return 3;
    while (!atomic_compare_exchange_weak(&real, &guess, 3.5f)) {}
    if (real != 3.5f || guess != 1.25f) return 4;
    printf("%d\n", (int)object);
    return 0;
}
