#include <stdio.h>

typedef int (*Reader)(const int *);
struct Readers { int (*read)(const int *); };

static int read_value(const int *pointer) { return *pointer + 1; }

static int apply(int (*callback)(const int *), int *value) {
    return (*callback)(value);
}

int main(void) {
    int number = 7;
    Reader typedef_pointer = read_value;
    int (*direct)(const int *) = read_value;
    struct Readers object = {read_value};
    Reader array[] = {read_value};
    auto inferred = read_value;
    printf("%d %d %d %d %d %d\n", typedef_pointer(&number),
           (*direct)(&number), object.read(&number), array[0](&number),
           inferred(&number), apply(read_value, &number));
    return 0;
}
