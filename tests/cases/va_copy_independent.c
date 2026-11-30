#include <stdarg.h>
#include <stdio.h>

static va_list *select_list(va_list *list, int *calls) {
    ++*calls;
    return list;
}

static int read_twice(int expected, ...) {
    va_list original, copy;
    int calls = 0;
    va_start(original);
    int marker = va_arg(original, int);
    va_copy(*select_list(&copy, &calls), *select_list(&original, &calls));
    double first = va_arg(original, double);
    int second = va_arg(original, int);
    double duplicate_first = va_arg(copy, double);
    int duplicate_second = va_arg(copy, int);
    va_end(copy);
    va_end(original);
    if (calls != 2 || marker != expected || first != duplicate_first ||
        second != duplicate_second)
        return 0;
    return (int)first + second;
}

int main(void) {
    printf("%d\n", read_twice(9, 9, 20.5, 22));
    return 0;
}
