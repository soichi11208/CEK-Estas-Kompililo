#include <stdio.h>
#include <limits.h>

static signed char global = -7;
static bool flag = 256;

static short small_return(int value) { return value; }

int main(void) {
    signed char local = -5;
    short values[] = {-101, -202};
    struct Pair { unsigned char byte; short number; } item = {255, -8};
    int prefix = ++item.byte;
    unsigned int max = UINT_MAX;
    unsigned int wrap = (max + 1U) / 2U;
    unsigned int compound = 7;
    compound /= -1;
    bool truth = 256;
    bool flags[] = {256, 0};
    int logical = 0 || local;
    int called = small_return(65535);
    int literal = (signed char){-6};
    short* pointer = 1 ? (1 ? values : (short*)0) : (0 ? values : (short*)0);
    if (pointer != values || sizeof(1 ? values : (short*)0) != sizeof(short*)) return 1;
    printf("%d %d %d %d %d %d %d\n", (int)global, (int)local, (int)values[1],
           (int)item.number, prefix, called, literal);
    printf("%u %u %d %d %d %d %d %d\n", wrap, compound, -1L < 1U,
           (unsigned char)2 > -1, flag, truth, flags[0], logical);
    return 0;
}
