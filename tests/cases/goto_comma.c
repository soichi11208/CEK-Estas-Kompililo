#include <stdio.h>
int main(void) {
    int i = 0, s = 0;
loop:
    i++;
    s += i;
    if (i < 5) goto loop;
    printf("goto=%d\n", s);

    int j = 0;
    do { j += 2; if (j == 4) continue; } while (j < 8);
    printf("do=%d\n", j);

    for (int a = 0; a < 10; a++) {
        if (a % 2) continue;
        if (a > 6) break;
        printf("a=%d\n", a);
    }
    int x = (1, 2, 3);
    printf("comma=%d\n", x);
    return 0;
}
