#include <stdio.h>
struct bits {
    unsigned a : 3;
    unsigned b : 5;
    signed   c : 4;
    int       plain;
};
struct mixed {
    char     flag : 1;
    char     tag  : 2;
    short    val;
};
int main(void) {
    printf("sz=%d %d\n", (int)sizeof(struct bits), (int)sizeof(struct mixed));
    struct bits x = { 5, 17, -3, 42 };
    printf("a=%u b=%u c=%d plain=%d\n", x.a, x.b, x.c, x.plain);
    x.a = 7;
    x.c = 2;
    printf("a=%u b=%u c=%d\n", x.a, x.b, x.c);   /* b は 17 のまま */
    x.a++;
    x.b = 31; x.b += 1;                            /* 31+1 → 0 (3bit? no b is 5bit: 31+1 wraps to 0) */
    printf("a=%u b=%u\n", x.a, x.b);
    struct mixed m = { 1, 2, 300 };
    printf("f=%d t=%d v=%d\n", m.flag, m.tag, m.val);
    return 0;
}
