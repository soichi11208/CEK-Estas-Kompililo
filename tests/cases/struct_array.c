#include <stdio.h>
#include <stdlib.h>
#include <string.h>

typedef struct { int id; char name[16]; int score; } Rec;

static int cmp(const void *a, const void *b) {
    const Rec *x = a, *y = b;
    return y->score - x->score;
}

static void sort(Rec *r, int n) {
    int i, j;
    for (i = 0; i < n - 1; i++)
        for (j = 0; j < n - 1 - i; j++)
            if (r[j].score < r[j + 1].score) {
                Rec t = r[j];
                r[j] = r[j + 1];
                r[j + 1] = t;
            }
}

int main(void) {
    Rec recs[4] = {
        {1, "ann", 30},
        {2, "bob", 90},
        {3, "cy", 50},
        {4, "dee", 70}
    };
    int i, total = 0;
    sort(recs, 4);
    for (i = 0; i < 4; i++) {
        printf("%d %-4s %3d\n", recs[i].id, recs[i].name, recs[i].score);
        total += recs[i].score;
    }
    switch (total / 60) {
    case 4: printf("total=%d (A)\n", total); break;
    case 3: printf("total=%d (B)\n", total); break;
    default: printf("total=%d\n", total); break;
    }
    printf("len=%d\n", (int)strlen(recs[0].name));
    return 0;
}
