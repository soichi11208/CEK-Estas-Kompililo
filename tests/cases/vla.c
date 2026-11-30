#include <stdio.h>
int main(void) {
    int n = 5;
    int vla[n];
    for (int i = 0; i < n; i++) vla[i] = i * i;
    printf("sz=%d vla4=%d\n", (int)sizeof(vla), vla[4]);
    return 0;
}
