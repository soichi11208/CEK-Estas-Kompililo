#include <stdio.h>
#include <string.h>
typedef struct { int x, y; } P;
static int sum2(P a) { return a.x + a.y; }
static int tab[3][2] = { {1,2}, {3,4}, {5,6} };
static const char *names[] = { "aa", "bb", "cc" };
static int apply(int (*f)(int), int v) { return f(v); }
static int dbl(int v) { return v * 2; }
static void mat(int m[][2], int r) { printf("%d %d\n", m[1][0], m[r-1][1]); }
int main(void) {
    /* 無符号比較 */
    unsigned u = 1, v = 2;
    printf("u1=%d\n", u - v > 0);              /* unsigned: 1 (ラップ) */
    printf("u2=%d\n", u < v);                 /* 1 */
    unsigned big = 0xFFFFFFFFu;
    printf("u3=%d\n", big > 5);               /* 1 */
    int s = -1;
    printf("s1=%d\n", s < 0);                 /* 1 */
    /* 複合リテラルを引数に */
    printf("cl=%d\n", sum2((P){ 7, 8 }));
    /* 関数ポインタ配列経由 */
    printf("fp=%d\n", apply(dbl, 21));
    /* 静的テーブル */
    printf("t=%d %s\n", tab[2][1], names[1]);
    mat(tab, 3);
    /* 負数の除算・剰余 */
    printf("d=%d %d %d %d\n", -7 / 2, -7 % 2, 7 / -2, 7 % -2);
    /* シフト */
    int sh = 1 << 10;
    printf("sh=%d %d\n", sh, -8 >> 2);
    /* 文字列操作 */
    char buf[16];
    strcpy(buf, "xy");
    strcat(buf, "zw");
    printf("b=%s %zu\n", buf, strlen(buf));
    /* 三項で構造体 */
    P p1 = { 1, 2 }, p2 = { 3, 4 };
    P pr = (1 ? p1 : p2);
    printf("tern=%d\n", pr.x + pr.y);
    return 0;
}
