#include <stdio.h>

int counter(void) {
    static int n = 0;      /* 初期値つき static ローカル */
    n = n + 1;
    return n;
}

int accum(int x) {
    static int total;      /* ゼロ初期化 static ローカル */
    total += x;
    return total;
}

const char *name(void) {
    static const char *s = "static string";
    return s;
}

int main(void) {
    printf("%d %d %d\n", counter(), counter(), counter());
    printf("%d %d %d\n", accum(5), accum(10), accum(-3));
    printf("%s\n", name());
    return 0;
}
