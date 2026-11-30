#include <stdio.h>
enum Color { RED, GREEN = 5, BLUE };
typedef int myint;
typedef struct Node { int v; } Node;
int main(void) {
    myint x = 3;
    Node n = {7};
    enum Color c = BLUE;
    printf("%d %d %d %d\n", RED, GREEN, c, x + n.v);
    return 0;
}
