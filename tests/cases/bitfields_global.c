#include <stdio.h>
struct flags {
    unsigned ready : 1;
    unsigned mode  : 3;
    unsigned port  : 8;
    unsigned       : 4;    /* 名前なしパディング */
    unsigned extra : 16;
};
static struct flags g = { 1, 5, 0xAA, 0 };       /* グローバル(定数初期化) */
static struct flags g2 = { .mode = 6, .port = 0x55, .extra = 0x1234 };  /* 指定子 */
int main(void) {
    printf("g: %u %u %u %u\n", g.ready, g.mode, g.port, g.extra);
    printf("g2: %u %u %u %u\n", g2.ready, g2.mode, g2.port, g2.extra);
    struct flags l = { .ready = 1, .mode = 2 };
    printf("l: %u %u %u %u\n", l.ready, l.mode, l.port, l.extra);
    printf("sz=%d\n", (int)sizeof(struct flags));
    return 0;
}
