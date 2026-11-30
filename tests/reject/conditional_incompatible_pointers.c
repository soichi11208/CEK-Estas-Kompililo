int test(int choose, int *left, double *right) {
    return (choose ? left : right) != 0;
}
