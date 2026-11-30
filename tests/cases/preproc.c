#include <stdio.h>
#define MAX(a, b) ((a) > (b) ? (a) : (b))
#define SQR(x) ((x) * (x))
#define STR(x) #x
#define CAT(a, b) a##b
#define LOG(fmt, ...) printf(fmt, ##__VA_ARGS__)
#define OPT(...) printf("opt:" __VA_OPT__("yes") __VA_OPT__("\n"))
#if (0 && (1 / 0)) || !(1 || (1 % 0)) || (1 ? 0 : (1 / 0))
#error incorrect short-circuit evaluation
#endif
#if -1 < 1U || (1 ? -1 : 0U) < 0 || (-1 >> 63U) != -1
#error incorrect signedness of comparison, conditional or shift
#endif
#if (0xffffffffffffffffULL / 3) != 0x5555555555555555 || (0b1'0000U >> 2) != 4
#error incorrect unsigned division or binary literal
#endif
#if ((1U << 63) >> 63) != 1 || ((-1U) >> 63) != 1 || !true || false
#error incorrect unsigned shift or Boolean constant
#endif
#if 7uwb + 1uwb != 8
#error incorrect bit-precise preprocessing arithmetic
#endif
#define DEBUG 1
#if DEBUG && defined(MAX)
#define LEVEL 2
#elif defined(NOPE)
#define LEVEL 1
#else
#define LEVEL 0
#endif
int main(void) {
    int CAT(var, 1) = 5;
    printf("%d %d %d\n", MAX(3, 7), SQR(4), LEVEL);
    printf("%s %d\n", STR(hello), var1);
    LOG("%d\n", 9);
    OPT(1);
    return 0;
}
