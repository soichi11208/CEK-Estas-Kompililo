#include <stdarg.h>
#include <stdio.h>

static int read_args(...) {
    va_list arguments;
    va_start(arguments);
    int first = va_arg(arguments, int);
    double second = va_arg(arguments, double);
    va_end(arguments);
    return first + (int)second;
}

static int read_with_ignored_arguments(int first, ...) {
    va_list arguments;
    va_start(arguments, ++first, first = 0);
    int result = first + va_arg(arguments, int);
    va_end(arguments);
    return result;
}

int main(void) {
    printf("%d %d\n", read_args((short)40, 2.5f),
           read_with_ignored_arguments(20, 22));
    return 0;
}
