#include <stdio.h>

static int read(int *size, int values[const *][*], int (*row)[*]);
static int read(int *size, int values[*size][2], int (*row)[2]) {
    return values[1][0] + (*row)[1];
}

int main(void) {
    int size = 2;
    int values[2][2] = {{0, 12}, {30, 0}};
    printf("%d\n", read(&size, values, values));
    return 0;
}
