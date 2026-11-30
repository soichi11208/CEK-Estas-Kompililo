int test(int choose, int *pointer, int integer) {
    return (choose ? pointer : integer) != 0;
}
