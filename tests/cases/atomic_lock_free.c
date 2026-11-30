#include <stdatomic.h>
#include <stdio.h>

static atomic_int object;

static const volatile atomic_int *select_object(int *count) {
    ++*count;
    return &object;
}

int main(void) {
    int calls = 41;
    atomic_bool flag = false;
    _Atomic float number = 0.0f;
    int * _Atomic ptr = 0;
    if (!atomic_is_lock_free(select_object(&calls)) || !atomic_is_lock_free(&flag) ||
        !atomic_is_lock_free(&number) || !atomic_is_lock_free(&ptr))
        return 1;
    printf("%d\n", calls);
    return 0;
}
