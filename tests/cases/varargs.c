#include <stdio.h>
#include <stdarg.h>

static int sum_n(int n, ...) {
    va_list ap;
    va_start(ap, n);
    int total = 0;
    for (int i = 0; i < n; i++) total += va_arg(ap, int);
    va_end(ap);
    return total;
}

static double avg_f(int n, ...) {
    va_list ap;
    va_start(ap, n);
    double s = 0;
    for (int i = 0; i < n; i++) s += va_arg(ap, double);
    va_end(ap);
    return s / n;
}

static void emit_all(const char* label, int n, ...) {
    va_list ap;
    va_start(ap, n);
    printf("%s:", label);
    for (int i = 0; i < n; i++) printf(" %d", va_arg(ap, int));
    printf("\n");
    va_end(ap);
}

static void my_vprintf(const char* fmt, ...) {
    va_list ap;
    va_start(ap, fmt);
    vprintf(fmt, ap);      /* glibc への va_list 互換渡し */
    va_end(ap);
}

int main(void) {
    printf("%d\n", sum_n(3, 10, 20, 30));
    printf("%d\n", sum_n(5, 1, 2, 3, 4, 5));
    printf("%.2f\n", avg_f(3, 1.5, 2.5, 4.0));
    emit_all("vals", 4, 7, 8, 9, 10);
    my_vprintf("x=%d y=%d (%s)\n", 7, 9, "ok");
    return 0;
}
