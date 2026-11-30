void test(int choose, int *writeable, const int *readonly) {
    *(choose ? writeable : readonly) = 1;
}
