#include <stdio.h>

static int classify(unsigned value, signed char small) {
    int result = 0;
    switch (value) {
    case -1: result += 20; break;
    default: return 0;
    }
    switch (small) {
    case -1: result += 22; break;
    case 255: return 0;
    }
    return result;
}

int main(void) {
    printf("%d\n", classify(-1u, -1));
    return 0;
}
