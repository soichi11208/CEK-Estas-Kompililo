#include <stdio.h>

#if __STDC__ != 1 || __STDC_HOSTED__ != 1 || __STDC_VERSION__ != 202311L
#error incorrect C23 configuration
#endif
#if !defined(__FILE__) || !defined(__LINE__) || !defined(__DATE__) || !defined(__TIME__)
#error missing predefined macros
#endif

static const char *original_file = __FILE__;

#define LOCATION __FILE__
#define NEXT 120
#line NEXT "main-example.c"
static int first_line = __LINE__;
static const char *first_file = LOCATION;
#include "predefined_location.h"
static int restored_line = __LINE__;
static const char *restored_file = LOCATION;
#define JOINED 10 + \
    20
static int after_splice = __LINE__;

#define KEEP(x) (x)
#line 200 "splice-example.c"
static int continued = /* comment */ \
    __LINE__;
static int argument_line = KEEP(\
    __LINE__);
#if \
    __LINE__ != 205
#error wrong #if line
#endif

#define ALIASED_LINE __LINE__
#line 300
#if defined(KEEP) && __has_include(<stdio.h>) && \
    ALIASED_LINE == 301 && KEEP(ALIASED_LINE) == 301
static int conditional_line = __LINE__;
#else
#error incorrect macro line
#endif

int main(void) {
    printf("%s\n", original_file);
    printf("%s %d\n", first_file, first_line);
    printf("%s %d\n", included_file, included_line);
    printf("%s %d %d %d\n", restored_file, restored_line, after_splice, JOINED);
    printf("%u %u\n", (unsigned)sizeof(__DATE__), (unsigned)sizeof(__TIME__));
    printf("%d %d %d\n", continued, argument_line, conditional_line);
    return 0;
}
