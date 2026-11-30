#include <stdio.h>

typedef int (* _Atomic Callback)(int);

static int increment(int value) { return value + 1; }

int main(void) {
    struct { int (* _Atomic callback)(int); } table = { increment };
    Callback callback = table.callback;
    _Atomic int object = 40;
    _Atomic int *pointee = &object;
    int value = 0;
    int *volatile _Atomic pointer = &value;
    *pointer = callback(++*pointee);
    printf("%d\n", value);
    return 0;
}
