#define STDIO <stdio.h>
#define LOCAL() "macro_header.h"
#define NO_HEADER "missing-test-header.h"

#if !__has_include(STDIO) || !__has_include(LOCAL())
#error expected both headers to exist
#endif
#if __has_include(NO_HEADER)
#error unexpected header
#endif

#include STDIO
#include LOCAL()
#include"macro_header.h"

static int count = 11;
#define count(x) ((x) + 10)

int main(void) {
    printf("%d %d %d\n", count, count(5), header_value());
    return 0;
}
