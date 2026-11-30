#include <stdio.h>

#define p0 100
#define ID(x) (x)
#define ADDEND 1
#define HEX_VALUE 0x1.8p+2
static double global = 0X.AP-1;

int main(void) {
    double decimal = 1. + .5 + 2.e1;
    double hex = HEX_VALUE + 0x2p-1 + 0x1.p0;
    double separated = ID(0x1'a.8p0) + 1'2.5 /* removed */ + ADDEND;
    printf("%.2f %.2f %.4f %.2f\n", decimal, hex, global, separated);
    return 0;
}
