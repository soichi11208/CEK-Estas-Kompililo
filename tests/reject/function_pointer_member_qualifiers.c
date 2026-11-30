struct Operations { void (*write)(int *); };

void test(struct Operations *operations, volatile int *source) {
    operations->write(source);
}
