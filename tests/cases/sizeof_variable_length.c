#include <stdio.h>

static int measure(int size) {
    int data[2][size];
    int index = 0;
    unsigned long a = sizeof data[index++];
    unsigned long b = sizeof(int[2][size++]);
    unsigned long c = sizeof(int (*)[size++]);
    unsigned long d = sizeof(index++, 1);
    if (a != 3 * sizeof(int) || b != 6 * sizeof(int) || c != sizeof(int *) ||
        d != sizeof(int) || index != 1 || size < 4 || size > 5)
        return 0;
    return 42;
}

int main(void) {
    printf("%d\n", measure(3));
    return 0;
}
