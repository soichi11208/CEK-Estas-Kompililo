#include <stdio.h>

typedef short Value;

static int read(double Value) {
    if (sizeof(Value) != sizeof(double))
        return 0;
    return (int)Value;
}

int main(void) {
    Value outside = 2;
    {
        int Value = 40;
        Value = Value + outside;
        if (sizeof(Value) != sizeof(int) || read(Value) != 42)
            return 1;
        {
            typedef unsigned char Value;
            if (sizeof(Value) != 1)
                return 2;
        }
        if (Value != 42)
            return 3;
    }
    Value final = 42;
    printf("%d\n", (int)final);
    return 0;
}
