#include <stdio.h>

static int increment(int value) { return value + 1; }

int main(void) {
    int values[2] = { 4, 5 };
    int (*callback)(int) = increment;
    printf("%d %d %d %d\n",
           ((int (*)(int))callback)(10),
           (*(int (**)(int))&callback)(20),
           (*(int (*)[2])&values)[1],
           _Generic(callback, int (*)(int): 1, int (*)(long): 0));
    return 0;
}
