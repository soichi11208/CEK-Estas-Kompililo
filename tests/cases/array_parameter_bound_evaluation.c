#include <stdio.h>

static int take(int *count, int values[static ++*count]);

static int take(int *count, int values[static ++*count]) {
    return *count + values[0];
}

int main(void) {
    int count = 1;
    int values[3] = { 40, 0, 0 };
    printf("%d\n", take(&count, values));
    return count != 2;
}
