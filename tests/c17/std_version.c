#include <stdio.h>
#if __STDC_VERSION__ != 201710L
#error "wrong __STDC_VERSION__ for -std=c17"
#endif
int main(void) { printf("%ld\n", (long)__STDC_VERSION__); return 0; }
