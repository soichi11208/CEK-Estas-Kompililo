#include <stdio.h>

static int exercise(int size) {
    int values[size];
    (*(&values))[1] = 42;
    if (sizeof *(&values) != 3 * sizeof(int) || &values + 1 - &values != 1)
        return 0;
    {
        int values = 2;
        if (sizeof values != sizeof(int))
            return 0;
    }
    return values[1];
}

int main(void) {
    char (*literal)[3] = &"ab";
    if (sizeof *literal != 3 || (*literal)[1] != 'b' || *"ab" != 'a')
        return 1;
    printf("%d\n", exercise(3));
    return 0;
}
