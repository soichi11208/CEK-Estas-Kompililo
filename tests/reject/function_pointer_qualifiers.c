typedef void (*Writer)(int *);

void test(Writer callback, const int *source) {
    (*callback)(source);
}
