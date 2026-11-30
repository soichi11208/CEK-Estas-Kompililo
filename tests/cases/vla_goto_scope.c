#include <stdio.h>

static int run(int size) {
    int iteration = 0;
    int outer[size];
    outer[0] = 42;
again:;
    int inner[size];
    inner[0] = outer[0];
    if (++iteration < 10000) goto again;
    {
        int temporary[size];
        temporary[0] = inner[0];
        if (temporary[0] == 42) goto done;
    }
    return 0;
done:
    return inner[0];
}

static int check(void) {
    goto done;
done:
    return 1;
}

int main(void) {
    printf("%d\n", check() ? run(4096) : 0);
    return 0;
}
