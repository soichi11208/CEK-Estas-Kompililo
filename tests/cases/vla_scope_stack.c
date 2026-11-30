#include <stdio.h>

static void observe(int *value) {
    *value = 42;
}

static int run(int size) {
    int result = 0;
    for (int outer[size], i = 0; i < 10000; i++) {
        outer[0] = 0;
        {
            int inner[size];
            observe(inner);
            if (i % 2) continue;
            result = inner[0];
        }
        if (outer[0]) return 1;
    }
    for (int i = 0; i < 10000; i++) {
        while (1) {
            int inner[size];
            observe(inner);
            if (inner[0] == result) break;
        }
    }
    return result;
}

int main(void) {
    printf("%d\n", run(4096));
    return 0;
}
