#include <stdio.h>

static float first = (1.25f < 2 && !(-0.0)) ? 40.0f : 0.0f;
static double second = (16777216.0f == 16777217) ? 2.0 : 0.0;
static int integer = 0.5 ? 17 : 0;
static bool truth = -0.25;
static bool false_value = -0.0;
static bool short_circuit = 1.0 || 1 / 0;

int main(void) {
    if (integer != 17 || !truth || false_value || !short_circuit)
        return 1;
    printf("%.0f\n", first + second);
    return 0;
}
