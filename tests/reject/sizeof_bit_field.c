struct Bits { unsigned bit : 1; };
unsigned long invalid(struct Bits value) {
    return sizeof value.bit;
}
