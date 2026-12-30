#include <stdio.h>

static int side_count = 0;
static int bump(void) {
    side_count++;
    return 42;
}

static int dead_code_test(int x) {
    if (0) {
        return 999;
    }
    if (1) {
        x += 5;
    } else {
        return -1;
    }
    while (0) {
        x += 100;
    }
    return x;
    x += 1000;
}

static int goto_into_dead_if(int flag) {
    if (flag) goto inside;
    if (0) {
    inside:
        return 77;
    }
    return 11;
}

int main(void) {
    // Constant folding
    int c1 = (1 + 2 * 3) << 2;
    int c2 = (10 > 3) ? (100 - 25) : bump();
    int c3 = (0 && bump()) + (1 || bump());
    double df = (1.5 + 2.5) * 3.0;

    // Algebraic simplification & strength reduction
    int x = 13;
    unsigned int u = 100u;
    int a1 = (x + 0) + (0 + x) - (x - x) + (x * 1) + (1 * x) + (x / 1);
    int a2 = (x * 0) + (0 * bump()); // bump() must still execute!
    int sr = (x * 8) + (8 * x) + (int)(u / 16u) + (int)(u % 16u);
    int xo = (x ^ x) + (x ^ 0) + (x | 0);

    // Volatile must not be folded away
    volatile int v = 7;
    int vv = v - v;

    printf("%d %d %d %.1f\n", c1, c2, c3, df);
    printf("%d %d %d %d %d\n", a1, a2, sr, xo, side_count);
    printf("%d %d %d %d\n", dead_code_test(10), goto_into_dead_if(1), goto_into_dead_if(0), vv);
    return 0;
}
