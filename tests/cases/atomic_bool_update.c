#include <stdio.h>

int main(void) {
    struct { _Atomic bool flag; unsigned char guard; } data = { true, 42 };
    if (!data.flag++ || (int)data.flag != 1 || data.guard != 42)
        return 1;
    if (!data.flag-- || data.flag)
        return 2;
    if (!--data.flag || (int)data.flag != 1)
        return 3;
    if (!++data.flag || (int)data.flag != 1)
        return 4;
    printf("%d\n", data.guard);
    return 0;
}
