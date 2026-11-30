#include <stdio.h>
#include <stdatomic.h>

int main(void) {
    struct {
        _Atomic unsigned char byte;
        unsigned char guard;
    } data = { 0, 42 };
    _Atomic float real = 0.0f;
    _Atomic double wide = 0.0;
    int object = 17;
    int * _Atomic pointer = 0;
    atomic_store(&pointer, &object);
    atomic_store(&data.byte, 23);
    if ((real = 1.25f) != 1.25f || (wide = 0.75) != 0.75)
        return 1;
    if (atomic_load(&real) != 1.25f || atomic_load(&wide) != 0.75 || data.guard != 42)
        return 2;
    printf("%d\n", *atomic_load(&pointer) + (int)atomic_load(&data.byte) + (int)(real + wide));
    return 0;
}
