int get(void);
unsigned long invalid(void) {
    int (*callback)(void) = get;
    return sizeof get + sizeof *callback;
}
