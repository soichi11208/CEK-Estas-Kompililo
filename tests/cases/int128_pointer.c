#include <stdio.h>
int main(void) {
    long long v = -5;
    long long* p = &v;
    __int128 x = *p;
    printf("%d %d\n", (int)x, (int)(x >> 64));
    int i = 7; int* q = &i;
    __int128 y = *q;
    printf("%d %d\n", (int)y, (int)(y >> 64));
    __int128 z = 42;
    __int128* r = &z;
    printf("%d\n", (int)*r);
    return 0;
}
