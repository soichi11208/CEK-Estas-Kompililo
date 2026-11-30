#include <stdio.h>

static int measure(int rows, int cols) {
    int matrix[rows++][cols++] = {};
    int fixed_outer[2][cols];
    matrix[1][2] = 7;
    fixed_outer[1][3] = 9;
    return rows == 3 && cols == 4 && matrix[0][2] == 0
        && sizeof matrix[0] == 3 * sizeof(int)
        && sizeof matrix == 6 * sizeof(int)
        && sizeof fixed_outer == 8 * sizeof(int)
        ? matrix[1][2] + fixed_outer[1][3] : 0;
}

int main(void) {
    printf("%d\n", measure(2, 3));
    return 0;
}
