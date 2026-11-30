struct Record { int marker; int *pointers[2]; };

void test(const int *source) {
    struct Record record = {1, 0, source};
}
