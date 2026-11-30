#include <stdio.h>
#include <stdatomic.h>

static unsigned delta(void) { return 1; }

int main(void) {
    struct {
        _Atomic unsigned char byte;
        unsigned char guard;
        _Atomic unsigned word;
        unsigned next_word;
    } data = { 255, 42, 0, 42 };
    if (data.byte++ != 255 || data.byte != 0 || data.guard != 42)
        return 1;
    if ((data.byte -= delta()) != 255 || data.guard != 42)
        return 2;
    if (atomic_fetch_sub(&data.word, delta()) != 0 || data.next_word != 42)
        return 3;
    if (++data.word != 0 || data.next_word != 42)
        return 4;
    printf("%d\n", data.guard);
    return 0;
}
