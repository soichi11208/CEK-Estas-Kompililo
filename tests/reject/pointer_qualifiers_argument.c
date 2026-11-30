void take(int *);
void test(volatile int *source) {
    take(source);
}
