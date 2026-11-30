#include <stdio.h>

static int read(const int values[2]);
static int read(const int *const values) { return values[0]; }

int main(void) {
    const int values[2] = { 42, 0 };
    int (*callback)(const int *) = &read;
    printf("%d\n", callback(values));
    return 0;
}
