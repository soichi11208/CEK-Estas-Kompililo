#include <pthread.h>
#include <stdio.h>

_Thread_local int counter = 100;

static void* worker(void* arg) {
    int* result = arg;
    counter += *result;
    counter *= 2;
    *result = counter;
    return NULL;
}

int main(void) {
    pthread_t a, b;
    int result_a = 10, result_b = 20;
    counter = 7;
    if (pthread_create(&a, NULL, worker, &result_a) != 0) return 1;
    if (pthread_create(&b, NULL, worker, &result_b) != 0) return 1;
    if (pthread_join(a, NULL) != 0 || pthread_join(b, NULL) != 0) return 1;
    printf("thread 10: %d\n", result_a);
    printf("thread 20: %d\n", result_b);
    printf("main: %d\n", counter);
    return 0;
}
