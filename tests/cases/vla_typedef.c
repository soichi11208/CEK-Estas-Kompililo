#include <stdio.h>

static int exercise(int width) {
    typedef int Row[width++];
    Row first = {}, second = {};
    typedef const Row ConstRow;
    ConstRow third = {};
    first[1] = 42;
    {
        typedef int Row[2];
        if (sizeof(Row) != 2 * sizeof(int))
            return 0;
    }
    if (width != 4 || sizeof(Row) != 3 * sizeof(int) ||
        sizeof first != sizeof second || sizeof third != sizeof first)
        return 0;
    return first[1] + second[1] + third[1];
}

int main(void) {
    printf("%d\n", exercise(3));
    return 0;
}
