#include <stdio.h>

static int calculate(double real, int whole, bool flag) {
    return (int)real + whole + flag;
}

static int mixed(double first, int a, int b, int c, int d, int e, int f,
                 double second, int overflow) {
    return (int)first + a + b + c + d + e + f + (int)second + overflow;
}

int main(void) {
    int (*callback)(double, int, bool) = calculate;
    printf("%d %d %d\n", calculate(30, 11.75, -2.5),
           (*callback)(30, 11.75, -2.5),
           mixed(10, 1, 2, 3, 4, 5, 6, 3, 8.75));
    return 0;
}
