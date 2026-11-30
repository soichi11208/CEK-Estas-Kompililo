#include <stdio.h>

auto file_value = 42;
auto greeting = "hi";

struct Pair { int left; int right; };

static int increment(int value) { return value + 1; }

int main(void) {
    static auto static_value = 3;
    auto (number) = file_value;
    auto pointer = &number;
    auto callback = increment;
    auto pair = (struct Pair){7, 8};
    int items[] = {4, 5};
    auto start = items;
    auto whole = &items;
    auto yes = true;
    auto hex = 0xffffffffUL;
    auto wide = 4294967296;
    auto low = 0x1b;
    auto fraction = 1.5;
    typeof(number) sum = 0;
    for (auto index = 0; index < 2; ++index)
        sum += start[index];
    printf("%d %c %d %d %d %d %d\n", *pointer, greeting[1],
           callback(static_value), pair.left, pair.right, sum,
           fraction > 1.0 && fraction < 2.0);
    printf("%d %d %d\n", (int)sizeof(number), (int)sizeof(fraction),
           (int)(sizeof(start) == sizeof(int *)));
    printf("%d %d %d %d %d %d\n", (int)sizeof(*whole), (*whole)[1],
           (int)sizeof(yes), (int)sizeof(hex), (int)sizeof(wide), low);
    return 0;
}
