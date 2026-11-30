#include <stdio.h>

static float arithmetic = (1.5f + 2.0f) * 3.0f;
static double rounded = (16777216.0f + 1) - 16777216.0f;
static float cast = (float)(0x1p62 + 0x1p40);
static double values[2] = {3 ? 6.0 / 2.0 : 1.0, -(0.5 + 1.25)};

int main(void) {
    printf("%.2f %.2f %d %.2f %.2f\n",
           arithmetic, rounded, cast > 0x1p62, values[0], values[1]);
    return 0;
}
