#include <stdatomic.h>
#include <stdio.h>

static memory_order choose(int *calls, memory_order order) {
    ++*calls;
    return order;
}

int main(void) {
    _Atomic int value = 0;
    _Atomic float real = 1.5f;
    int calls = 0, failures = 0;
    atomic_store_explicit(&value, 2, choose(&calls, memory_order_release));
    if (atomic_load_explicit(&value, choose(&calls, memory_order_acquire)) != 2)
        return 1;
    if (atomic_exchange_explicit(&real, 2.5f, choose(&calls, memory_order_relaxed)) != 1.5f)
        return 2;
    if (atomic_fetch_add_explicit(&value, 40, choose(&calls, memory_order_acq_rel)) != 2)
        return 3;
    int expected = 0;
    if (atomic_compare_exchange_strong_explicit(&value, &expected, 9,
            choose(&calls, memory_order_acq_rel), choose(&failures, memory_order_acquire)))
        return 4;
    if (calls != 5 || failures != 1 || real != 2.5f)
        return 5;
    printf("%d\n", expected);
    return 0;
}
