struct Record { int *pointer; };

void test(volatile int *source) {
    (void)(struct Record){.pointer = source};
}
