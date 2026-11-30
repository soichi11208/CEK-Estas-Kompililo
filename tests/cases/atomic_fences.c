#include <stdatomic.h>
#include <stdio.h>

static memory_order select_order(int *count, memory_order order) {
    ++*count;
    return order;
}

int main(void) {
    int calls = 39;
    atomic_thread_fence(select_order(&calls, memory_order_relaxed));
    atomic_thread_fence(select_order(&calls, memory_order_seq_cst));
    atomic_signal_fence(select_order(&calls, memory_order_acquire));
    printf("%d\n", calls);
    return 0;
}
