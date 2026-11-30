#include <stdio.h>

static void callback(void) {}

int main(void) {
    const char *text = "ab";
    int rows[2][2] = {{0}, {42}};
    int *start = rows[0];
    int *end = rows[1];
    if (text == nullptr || !(text < text + 1) || callback != &callback)
        return 1;
    if (rows[0] != start || rows[1] != end)
        return 2;
    printf("%d\n", rows[1][0]);
}
