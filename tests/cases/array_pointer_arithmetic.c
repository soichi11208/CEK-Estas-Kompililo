#include <stdio.h>

static int digits(int width, int grid[][width]) {
    return *(grid[1] + 1) + *(2 + grid[0]);
}

int main(void) {
    int grid[][3] = {{0, 0, 11}, {0, 29, 0}};
    if ((grid[1] + 3) - grid[1] != 3)
        return 1;
    if (*(1 + "ab") != 'b')
        return 2;
    const int *start = grid[0];
    if ((grid[0] + 2) - start != 2)
        return 3;
    printf("%d\n", digits(3, grid) + *((int[]){ 1, 2 } + 1));
    return 0;
}
