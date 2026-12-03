#include <stdio.h>

static int order[4];
static int next_index;

__attribute__((constructor)) static void first(void) { order[next_index++] = 1; }
__attribute__((constructor)) static void second(void) { order[next_index++] = 2; }
__attribute__((destructor)) static void last(void) { printf("fini %d\n", next_index); }

int main(void) {
    printf("init %d%d\n", order[0], order[1]);
    order[next_index++] = 3;
    return 0;
}
