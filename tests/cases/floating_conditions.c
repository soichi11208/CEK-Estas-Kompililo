#include <math.h>
#include <stdio.h>

int main(void) {
    double negative_zero = -0.0;
    double nan_value = NAN;
    double _Complex nonzero = 2.0;
    int side_effects = 0;
    if (negative_zero) return 1;
    while (negative_zero) return 2;
    if (!nan_value || !nonzero) return 3;
    if (negative_zero && ++side_effects) return 4;
    if (!(nan_value || ++side_effects)) return 5;
    if (negative_zero ? 1 : 0) return 6;
    double selected = nan_value ? 42.0 : 0.0;
    printf("%d %d\n", (int)selected, side_effects);
    return 0;
}
