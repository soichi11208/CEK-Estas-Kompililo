#include <stdio.h>

#define ADD(a, b) ((a) + (b))
#define CAPTURE(a, b) printf("%d %d %d %d\n", __LINE__, a, b, ADD(a, b))
#define ALIAS CAPTURE
#define STR(x) #x

int main(void) {
#line 100 "macro_multiline_example.c"
    ALIAS

    (
        __LINE__,
        ADD(
            __LINE__,
            1)
    ); printf("%d\n", __LINE__);
    puts(STR(
        alpha   + /* comment */
        "two  spaces"  +  1'000
    ));
    return 0;
}
