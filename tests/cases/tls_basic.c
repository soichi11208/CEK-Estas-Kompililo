#include <stdio.h>

_Thread_local int tls_counter = 41;
static _Thread_local int tls_zero;
_Thread_local char tls_msg[8] = "tls";

static int bump(void) {
    tls_counter += 1;
    tls_zero += 3;
    return tls_counter;
}

int main(void) {
    int* before = &tls_counter;
    bump();
    bump();
    if (before != &tls_counter) return 1;
    if (tls_msg[0] != 't' || tls_msg[3] != '\0') return 2;
    printf("%d %d %s\n", tls_counter, tls_zero, tls_msg);
    return 0;
}
