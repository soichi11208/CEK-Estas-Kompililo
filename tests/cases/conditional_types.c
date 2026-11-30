#include <stdio.h>
#include <stddef.h>

struct Value { int number; };

static int first(void) { return 5; }
static int second(void) { return 9; }

int main(void) {
    struct Value a = {3}, b = {4};
    struct Value chosen = 0 ? a : b;
    int number = 17;
    int* pointer = 1 ? &number : (void*)(2 - 2);
    const char* text = 1 ? "ok" : nullptr;
    int (*function)(void) = 0 ? first : second;
    void* erased = &number;
    if (sizeof(*(1 ? &number : (void*)0)) != sizeof(int)) return 1;
    if ((1 ? erased : &number) != erased) return 2;
    printf("%d %d %s %d\n", chosen.number, *pointer, text, function());
    return 0;
}
