#include <stdio.h>

static int read(int width, int matrix[][width]) {
    width = 1;
    int result = sizeof matrix[0] + matrix[1][2];
    if ((matrix + 1) - matrix != 1 || (*(matrix + 1))[2] != 30)
        return 0;
    ++matrix;
    return matrix[0][2] == 30 ? result : 0;
}

int main(void) {
    int matrix[2][3] = {{0, 0, 0}, {0, 0, 30}};
    printf("%d\n", read(3, matrix));
    return 0;
}
