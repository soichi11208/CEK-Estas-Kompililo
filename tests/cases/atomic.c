#include <stdio.h>
#include <stdatomic.h>
static _Atomic int counter = 0;
static _Atomic long total = 100;
int main(void) {
    counter++;
    ++counter;
    counter += 5;
    printf("c=%d\n", counter);
    int old = counter++;
    printf("old=%d c=%d\n", old, counter);
    total -= 30;
    printf("t=%d\n", (int)total);
    _Atomic unsigned u = 0;
    u--;                     /* ラップ */
    printf("u=%u\n", (unsigned)u);
    return 0;
}
