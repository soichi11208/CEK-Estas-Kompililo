#include <stdio.h>

#define FEATURE
#if 0
#if )
#error inactive nested branch
#endif
#error inactive branch
#elifdef FEATURE
static int value = 41;
#elif defined(FEATURE)
#error branch already taken
#else
#error expected FEATURE
#endif

#if 0
#elif defined(FEATURE) && __has_include(<stdio.h>)
#else
#error expected FEATURE and stdio.h
#endif

struct Data {
    int value;
};

static int read_value(void) {
    extern int value;
    return value;
}

int main(void) {
    extern int read_value(void);
    struct Data source = {read_value()};
    struct Data copy = {0};
    struct Data *ptr = &source;
    copy = *ptr;

    switch (copy.value - 42) {
    default:
        return 1;
    case -1: {
        char result[32];
        snprintf(result, sizeof(result), "%d", copy.value);
        puts(result);
        break;
    }
    }
    return 0;
}
