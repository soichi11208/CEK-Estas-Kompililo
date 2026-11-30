#include <stdio.h>

int main(void) {
    int array[] = {3, 5, 8, 13};
    int *first = array;
    int *last;
    int *p = (last = 3 + first);
    int value = *(p -= 2);
    unsigned char byte = 250;
    int narrowed = (byte += 10);
    int assigned = (byte = 260);
    printf("%d %d %ld %ld %d %d\n", value, *(last - 1), last - first,
           first - last, narrowed, assigned);
    return 0;
}
