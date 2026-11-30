#include <stdio.h>

#define TAB '\t'
#define U 0

#if 'z' - 'a' != 25 || TAB != 9 || '\x41' != '\101' || '\xff' != -1
#error incorrect ordinary character constants
#endif
#if U'\U0001f642' != 0x1f642 || u'\u03a9' != 0x3a9 || L'界' != 0x754c
#error incorrect Unicode character constants
#endif
#if u8'A' != 65 || '\'' != 39 || '\\' != 92
#error incorrect UTF-8 or escaped character constant
#endif

static_assert(sizeof(u8'A') == 1);
static_assert(sizeof(u'\u03a9') == 2);
static_assert(sizeof(U'\U0001f642') == 4);
static_assert(U'\U0001f642' == 0x1f642);
static int omega = u'\u03a9';

int main(void) {
    printf("%d %d %d %d %d\n", TAB, '\xff', omega, (int)L'界', (int)U'🙂');
    return 0;
}
