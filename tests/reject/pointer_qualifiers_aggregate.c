struct Inner { int *pointer; };
struct Outer { int number; struct Inner inner[2]; };

void test(const int *source) {
    struct Outer record = {0, { {0}, {.pointer = source} }};
}
