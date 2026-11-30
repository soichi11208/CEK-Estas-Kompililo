#include <stdio.h>
int g[3] = {10, 20, 30};
int g2[] = {1, 2, 3, 4};
int main(void) {
    int a[3] = {1, 2, 3};
    int b[] = {4, 5, 6};
    int m[2][3] = {{1, 2, 3}, {4, 5, 6}};
    int n[6] = {1, 2, 3, 4, 5, 6};
    printf("%d %d %d\n", a[0] + a[2], b[2], g[1]);
    printf("%d %d %d\n", g2[3], m[1][2], n[1]);
    return 0;
}
