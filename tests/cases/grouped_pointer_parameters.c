#include <stdio.h>

static int call(int (**callback)(int), int (*matrix)[2]);
static int call(int (**const callback)(int), int (*const matrix)[2]) {
    return (*callback)(matrix[1][0]);
}

static int increment(int value) { return value + 1; }

int main(void) {
    int matrix[2][2] = {{1, 2}, {41, 0}};
    int (*callback)(int) = increment;
    printf("%d\n", call(&callback, matrix));
    return 0;
}
