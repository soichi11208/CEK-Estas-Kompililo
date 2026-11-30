#include <stdio.h>

constexpr int width = 2;

static int parameter_shadows(int width) {
    int matrix[1][width];
    return sizeof matrix / sizeof(int);
}

int main(void) {
    {
        int width = 17;
        int array[width];
        if (sizeof array != 17 * sizeof(int)) return 1;
    }
    for (int width = 21; width < 22; width++) {
        int array[width];
        if (sizeof array != 21 * sizeof(int)) return 2;
    }
    int array[width];
    if (sizeof array != 2 * sizeof(int)) return 3;
    printf("%d\n", parameter_shadows(42));
    return 0;
}
