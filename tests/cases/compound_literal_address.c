/* 複合リテラルのアドレス取得 (C99/C23) */
#include <stdio.h>

struct P { int x, y; };
static int sum(const int* p) { return *p; }
static int sump(const struct P* p) { return p->x + p->y; }
static double add1(const double* d) { return *d + 1.0; }

int main(void) {
    /* スカラの複合リテラルのアドレス */
    printf("%d\n", sum(&(int){42}));
    /* 構造体の複合リテラル */
    printf("%d\n", sump(&(struct P){3, 4}));
    printf("%d\n", (struct P){7, 8}.y);
    /* ポインタ変数へ保持しても有効 (ブロックスコープ) */
    const double* pd = &(double){2.5};
    printf("%.1f %.1f\n", *pd, add1(pd));
    /* 配列の複合リテラル */
    int* arr = (int[]){10, 20, 30};
    printf("%d %d %d\n", arr[0], arr[1], arr[2]);
    /* 値としての複合リテラル */
    int v = (int){7} + (int){5};
    printf("%d\n", v);
    return 0;
}
