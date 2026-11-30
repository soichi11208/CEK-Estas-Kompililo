int examine(int length) {
    goto inside;
    int (*pointer)[length];
inside:
    return sizeof *pointer;
}
