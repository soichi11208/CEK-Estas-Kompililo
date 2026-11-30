#include <stdio.h>

static int exercise(int width) {
    int data[2][3] = {{0, 0, 0}, {0, 0, 42}};
    int (*row)[width++] = data;
    if (width != 4 || sizeof *row != 3 * sizeof(int))
        return 0;
    ++row;
    if ((*row)[2] != 42 || row - data != 1)
        return 0;
    return (*row)[2];
}

int main(void) {
    printf("%d\n", exercise(3));
    return 0;
}
