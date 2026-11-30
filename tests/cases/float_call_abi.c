#include <math.h>
#include <stdio.h>

static float sum(float a, float b, float c, float d, float e,
                 float f, float g, float h, float i) {
    return a + b + c + d + e + f + g + h + i;
}

static float integer_result(void) {
    return 17;
}

int main(void) {
    float (*root)(float) = sqrtf;
    float value = 25.0f;
    printf("%.1f %.1f %.1f %.1f\n", sqrtf(value), root(value),
           sum(1, 2, 3, 4, 5, 6, 7, 8, 9.5), integer_result());
    return 0;
}
