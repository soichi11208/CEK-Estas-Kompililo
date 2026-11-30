#include <stdio.h>

static double factor(int *calls) {
    ++*calls;
    return 2.0;
}

int main(void) {
    struct { _Atomic float value; float guard; } data = { 10.25f, 42.0f };
    _Atomic double total = 2.5;
    int calls = 0;
    if (data.value++ != 10.25f || data.value != 11.25f)
        return 1;
    if ((data.value *= factor(&calls)) != 22.5f || calls != 1 || data.guard != 42.0f)
        return 2;
    if (--total != 1.5 || (total /= 2) != 0.75)
        return 3;
    if ((data.value += 0.25f) != 22.75f || (total -= 0.25) != 0.5)
        return 4;
    printf("%.2f %.2f\n", data.value, total);
    return 0;
}
