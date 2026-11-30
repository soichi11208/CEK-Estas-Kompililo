#include <stdio.h>
struct P { int x; int y; };
struct P origin = {0, 0};
struct P gp = {.y = 9, .x = 4};
int main(void) {
    struct P p = {3, 4};
    struct P q = {.y = 7, .x = 1};
    struct P arr[2] = {{1, 2}, {3, 4}};
    printf("%d %d\n", p.x + p.y, q.x + q.y);
    printf("%d %d %d\n", gp.x, gp.y, arr[1].y);
    printf("%d\n", origin.x + origin.y);
    return 0;
}
