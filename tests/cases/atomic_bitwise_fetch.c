#include <stdatomic.h>
#include <stdio.h>

static int mask(int *calls) {
    ++*calls;
    return 0x20;
}

int main(void) {
    struct { _Atomic unsigned char value; unsigned char guard; } data = { 0xfa, 42 };
    int calls = 0;
    if (atomic_fetch_and(&data.value, 0x1f) != 0xfa)
        return 1;
    if (atomic_fetch_or(&data.value, mask(&calls)) != 0x1a || calls != 1)
        return 2;
    if (atomic_fetch_xor_explicit(&data.value, 0x10, memory_order_relaxed) != 0x3a)
        return 3;
    if (data.guard != 42) return 4;
    printf("%u\n", (unsigned)data.value);
    return 0;
}
