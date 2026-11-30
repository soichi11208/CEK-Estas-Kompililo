#include <stdio.h>
static void callback(void) {}
int main(void) {
    int rows[1][2] = {{42, 0}};
    int evaluated = 0;
    if (!("" && callback) || !(rows[0] || ++evaluated) || evaluated)
        return 1;
    if (rows[0]) {
        do {
            printf("%d\n", callback ? rows[0][0] : 0);
        } while (*"");
    }
}
