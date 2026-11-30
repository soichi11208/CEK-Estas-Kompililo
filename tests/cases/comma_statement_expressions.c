#include <stdio.h>

static int run(void) {
    int i = 0;
    int total = 0;
    if (total = 1, i == 0) total += 2;
    while (++i, i <= 2) total += i;
    do {
        total += 3;
    } while (++i, i < 5);
    for (i = 0, total += 2; total++, i < 2; ++i, total += 2)
        total += i;
    switch (total += 2, i) {
    case 2: total += 18; break;
    default: return 0;
    }
    return total += 3, total + 7;
}

int main(void) {
    printf("%d\n", run());
    return 0;
}
