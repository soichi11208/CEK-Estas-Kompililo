#include <stdio.h>
static int sum8(int a, int b, int c, int d, int e, int f, int g, int h) {
    return a + b + c + d + e + f + g + h;
}
int main(void) {
    int x = 10;
    printf("%d %d %d %d %d %d %d %d\n", 1, 2, 3, 4, 5, 6, 7, 8);
    printf("%d\n", x + sum8(1, 2, 3, 4, 5, 6, 7, 8));
    return 0;
}
