#include <stdio.h>

static char global[] = "a\0" "b";
static char exact[3] = "a\0b";
static const char *first = "a\0b";
static const char *second = "a\0c";
static const char *unicode = "A\u03a9\0\U0001f642";
static_assert(sizeof("a\0b") == 4);
static_assert(sizeof("\u03a9\U0001f642") == 7);

int main(void) {
    char local[] = "A\0" "B";
    struct Data { char text[4]; } record = {"C\0D"};
    printf("%d %d %d %d %d %c %c\n", (int)sizeof(global), global[2],
           global[3], (int)sizeof(local), local[2], exact[2], record.text[2]);
    printf("%c %c %d %d %d\n", first[2], second[2], first[3],
           (unsigned char)unicode[2], (unsigned char)unicode[4]);
    return 0;
}
