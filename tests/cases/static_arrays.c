#include <stdio.h>
static int one(void) { return 1; }
static int two(void) { return 2; }
static int (*table[])(void) = { one, two };        /* ファイルスコープ関数ポインタ表 */
int main(void) {
    static int counters[3] = { 10, 20, 30 };       /* static ローカル配列 */
    counters[1]++;
    printf("t=%d %d\n", table[0](), table[1]());
    printf("c=%d %d %d\n", counters[0], counters[1], counters[2]);
    static const char *msgs[2] = { "aa", "bb" };   /* static ローカル文字列配列 */
    printf("m=%s %s\n", msgs[0], msgs[1]);
    return 0;
}
