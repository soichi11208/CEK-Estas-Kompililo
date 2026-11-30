#include <stdio.h>
static_assert(sizeof(int) == 4, "int size");
int main(void) {
    int a = 1'000'000;
    int b = 0b1010;
    int c = 0o17;
    int d = 0xFF;
    bool t = true;
    bool f = false;
    int* p = nullptr;
    printf("%d %d %d %d %d %d %d\n", a / 1000, b, c, d, t, f, p == nullptr);
    return 0;
}
