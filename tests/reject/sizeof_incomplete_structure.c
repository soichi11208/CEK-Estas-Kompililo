struct Incomplete;
unsigned long invalid(struct Incomplete *pointer) {
    return sizeof *pointer;
}
