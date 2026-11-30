#include <stdio.h>

alignas(32) static int numbers[4] = {1, 2, 3, 4};
static int total = 5;

static int add(void) {
    alignas(32) extern int numbers[];
    extern int total;
    extern int numbers[];
    {
        extern int numbers[];
        total += numbers[3];
        return (int)sizeof(numbers);
    }
}

static int before_definition(void) {
    extern int external[2];
    extern int external[];
    return (int)sizeof(external) + external[1];
}

extern int completed[];
int completed[3];

static int after_completion(void) {
    extern int completed[];
    return (int)sizeof(completed);
}

int external[2] = {8, 9};

int main(void) {
    int total = 17;
    printf("%d %d %d %d\n", add(), total, before_definition(), numbers[3]);
    {
        extern int external[];
        printf("%d %d %d\n", (int)sizeof(external), external[0], after_completion());
    }
    return 0;
}
