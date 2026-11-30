#include <stdatomic.h>
#include <stdio.h>

static atomic_int total = 12;
static atomic_uint_least16_t narrow = 20;
static atomic_uintptr_t address;
static atomic_int_fast32_t fast = 5;
static atomic_char8_t code = u8'e';

int main(void) {
    int value = 0;
    atomic_store(&address, (uintptr_t)&value);
    if ((int *)atomic_load(&address) != &value)
        return 1;
    if (atomic_fetch_add(&fast, 5) != 5)
        return 2;
    if (ATOMIC_CHAR8_T_LOCK_FREE != 2 || code != u8'e')
        return 3;
    printf("%d\n", (int)(total + narrow + fast));
    return 0;
}
