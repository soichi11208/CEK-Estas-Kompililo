#include <stddef.h>
#include <stdarg.h>
#include <stdio.h>

alignas(64) static char global[4] = "yes";
struct Record { char before; alignas(32) char member; };
union Choice { _Alignas(64) int value; char byte; };

static_assert(offsetof(struct Record, member) == 32);
static_assert(alignof(struct Record) == 32);
static_assert(sizeof(struct Record) == 64);
static_assert(alignof(union Choice) == 64);

static int with_stack_argument(int a, int b, int c, int d, int e, int f, int g) {
    alignas(8) alignas(64) char local;
    static alignas(128) int persisted;
    if ((unsigned long)&local % 64 || (unsigned long)&persisted % 128) return -1;
    return a + b + c + d + e + f + g;
}

static int with_varargs(int marker, ...) {
    alignas(64) char local;
    if ((unsigned long)&local % 64) return -1;
    va_list args;
    va_start(args, marker);
    int sum = marker;
    for (int i = 0; i < 8; i++) sum += va_arg(args, int);
    va_end(args);
    return sum;
}

int main(void) {
    struct Record records[2];
    alignas(long double) int typed;
    int n = 5;
    alignas(64) char dynamic[n];
    if ((unsigned long)global % 64 || (unsigned long)&records[1].member % 32 ||
        (unsigned long)&typed % 16 || (unsigned long)dynamic % 64) return 1;
    printf("%s %d %d\n", global, with_stack_argument(1, 2, 3, 4, 5, 6, 7),
           with_varargs(1, 2, 3, 4, 5, 6, 7, 8, 9));
    return 0;
}
