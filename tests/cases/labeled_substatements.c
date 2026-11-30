#include <stdio.h>

static int run(int enter) {
    int value = 0;
    if (enter == 2) goto first;
    if (enter == 1)
    first:
    second:
        value = 20;
    else
        value = 11;
    while (value < 30)
    increment:
        value += 10;
    do
    add:
        value += 12;
    while (0);
    return value;
}

int main(void) {
    printf("%d %d %d\n", run(0), run(1), run(2));
    return 0;
}
