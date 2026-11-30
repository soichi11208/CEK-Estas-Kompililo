#include <stdatomic.h>
#include <stdio.h>

static atomic_flag shared = ATOMIC_FLAG_INIT;

static atomic_flag *select_flag(int *calls) {
    ++*calls;
    return &shared;
}

int main(void) {
    atomic_flag local = ATOMIC_FLAG_INIT;
    int calls = 0;
    if (atomic_flag_test_and_set(&local) || !atomic_flag_test_and_set(&local))
        return 1;
    atomic_flag_clear(&local);
    if (atomic_flag_test_and_set(&local))
        return 2;

    if (atomic_flag_test_and_set_explicit(select_flag(&calls), memory_order_acquire))
        return 3;
    if (!atomic_flag_test_and_set(&shared))
        return 4;
    atomic_flag_clear_explicit(select_flag(&calls), memory_order_release);
    if (atomic_flag_test_and_set(&shared) || calls != 2)
        return 5;
    printf("%d\n", 40 + calls);
    return 0;
}
