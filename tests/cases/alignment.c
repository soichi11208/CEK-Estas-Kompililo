#include <stdio.h>
#include <stddef.h>

struct Layout { char first; int values[3]; };
struct Extended { char first; long double value; };
static char preceding;
static struct Extended global;

static_assert(alignof(struct Layout) == 4);
static_assert(sizeof(struct Layout) == 16);
static_assert(alignof(int[2 + 2][2]) == 4);
static_assert(_Alignof(long double) == 16);
static_assert(alignof(float _Complex) == 4);
static_assert(alignof(struct Extended) == 16);
static_assert(offsetof(struct Extended, value) == 16);

int main(void) {
    char byte = 0;
    struct Extended local;
    auto number = 1;
    int n = 3;
    unsigned long alignment = alignof(int[++n]);
    if ((unsigned long)&global % 16 || (unsigned long)&local % 16) return 1;
    if (n != 3 || byte != preceding) return 2;
    printf("%u %u %u %u\n", (unsigned)alignment, (unsigned)alignof(typeof(number)),
           (unsigned)sizeof(local), (unsigned)alignof(struct Extended));
    return 0;
}
