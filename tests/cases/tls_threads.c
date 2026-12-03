#include <pthread.h>
#include <stdio.h>

_Thread_local int counter = 100;

static void* worker(void* arg) {
    int id = (int)(long)arg;
    counter += id;
    counter *= 2;
    printf("thread %d: %d\n", id, counter);
    return NULL;
}

int main(void) {
    pthread_t a, b;
    counter = 7;
    pthread_create(&a, NULL, worker, (void*)10);
    pthread_create(&b, NULL, worker, (void*)20);
    pthread_join(a, NULL);
    pthread_join(b, NULL);
    printf("main: %d\n", counter);
    return 0;
}
