#include <stdio.h>

typedef int Row[2];

static int sum(int *first, int *second, int (*matrix)[2]);
static int sum(Row first, int second[const static 2],
               int matrix[static restrict 2][2]) {
    return first[0] + second[1] + matrix[1][0];
}

int main(void) {
    Row first = {10, 0};
    Row second = {0, 20};
    int matrix[2][2] = {{0, 0}, {12, 0}};
    printf("%d\n", sum(first, second, matrix));
    return 0;
}
