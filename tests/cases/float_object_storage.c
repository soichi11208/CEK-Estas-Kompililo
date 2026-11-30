#include <stdio.h>

static float global[] = {1.25f, -2.5f, 3};
static float scalar = 5.5f;

int main(void) {
    struct Pair { float a, b; };
    struct Pair pair = {4.25f, 8.5f};
    float values[2] = {3.25f, 7.0f};
    float *ptr = values;
    *ptr += 0.5f;
    pair.a = *ptr;
    if (sizeof(float) != 4 || sizeof pair != 8)
        return 1;
    printf("%.2f %.2f %.2f %.2f %.2f %.2f %.2f\n",
           global[0], global[1], global[2], scalar, pair.a, pair.b, ptr[1]);
    return 0;
}
