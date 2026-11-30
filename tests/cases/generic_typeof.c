#include <stdio.h>
#define typename(x) _Generic((x), int: "int", char: "char", double: "double", int*: "int*", default: "other")
int main(void) {
    int i = 0;
    char c = 0;
    double d = 0;
    int *p = &i;
    typeof(i) j = 4;
    typeof_unqual(d) e = 2.5;
    printf("%s %s %s %s\n", typename(i), typename(c), typename(d), typename(p));
    printf("%d %d\n", j, (int)(e + 0.5));
    return 0;
}
