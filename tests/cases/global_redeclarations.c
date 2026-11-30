#include <stdio.h>

int value;
extern int value;
int value;
int value = 42;
extern int value;

extern int values[];
int values[3];
extern int values[];
int fallback[];

static int hidden;
extern int hidden;
static int hidden = 9;

alignas(64) extern int aligned;
alignas(64) int aligned = 7;
extern int aligned;

extern int initialized;

int main(void) {
    values[1] = 21;
    fallback[0] = 4;
    printf("%d %d %d %d %d %d %d %d\n", value, values[1], (int)sizeof(values),
           fallback[0], hidden, aligned, (int)((unsigned long)&aligned % 64), initialized);
    return 0;
}

extern int initialized = 3;
