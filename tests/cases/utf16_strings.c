#include <stdio.h>
#include <uchar.h>

static const char16_t *international = u"\u03a9" "🙂";
static char16_t stored[] = "A" u"\U0001f642\0B";
static const char32_t *full = U"🙂";
static char8_t utf8[] = u8"\u03a9";
static const char16_t *two_byte = u"x";
static const char32_t *four_byte = U"x";

static_assert(sizeof(u"🙂") == 6);
static_assert(sizeof(u8"\u03a9") == 3);
static_assert(sizeof(stored) == 12);

int main(void) {
    char16_t local[] = u"🙂";
    struct Record { char16_t text[5]; int check; } item = {u"Ω", 5};
    printf("%x %x %x %x\n", (unsigned)international[0], (unsigned)international[1],
           (unsigned)international[2], (unsigned)international[3]);
    printf("%x %x %x %x %x\n", (unsigned)stored[0], (unsigned)stored[2],
           (unsigned)stored[3], (unsigned)stored[4], (unsigned)full[0]);
    printf("%x %x %x %x %d %x %x %x\n", (unsigned)local[0], (unsigned)local[1],
           (unsigned)item.text[0], (unsigned)item.text[4], item.check,
           (unsigned)utf8[1], (unsigned)two_byte[0], (unsigned)four_byte[0]);
    return 0;
}
