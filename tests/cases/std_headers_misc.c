#include <stdio.h>
#include <stddef.h>
#include <assert.h>
#include <setjmp.h>
#include <stdatomic.h>
#include <stdalign.h>
#include <string.h>
struct S { char c; int i; double d; };
static jmp_buf jb;
static sigjmp_buf sjb;
int main(void) {
    printf("size %zu %zu %zu %zu\n", sizeof(size_t), sizeof(ptrdiff_t), sizeof(max_align_t), sizeof(wchar_t));
    printf("offsetof %zu %zu %zu\n", offsetof(struct S, c), offsetof(struct S, i), offsetof(struct S, d));
    static_assert(sizeof(int) == 4, "int is 4 bytes");
    assert(1 + 1 == 2);
    nullptr_t np = nullptr;
    printf("nullptr %d\n", np == nullptr);
    if (sizeof(max_align_t) >= 16) printf("align ok\n");
    /* 全 atomic 型 */
    atomic_char ac = 1; atomic_schar asc = -1; atomic_uchar auc = 2;
    atomic_short as = 3; atomic_ushort aus = 4; atomic_int ai = 5; atomic_uint aui = 6;
    atomic_long al = 7; atomic_ulong aul = 8; atomic_llong all = 9; atomic_ullong aull = 10;
    atomic_size_t asz = 11; atomic_ptrdiff_t apd = 12; atomic_intptr_t aip = 13;
    atomic_uintptr_t aup = 14; atomic_intmax_t aim = 15; atomic_uintmax_t aum = 16;
    atomic_wchar_t awc = 17; atomic_bool ab = true; atomic_flag af = ATOMIC_FLAG_INIT;
    printf("atomic types %d %d %d %d %d %d %d %d %d %d %zu %zu\n",
        (int)ac, (int)asc, (int)auc, (int)as, (int)aus, (int)ai, (int)aui, (int)al, (int)aul, (int)all,
        sizeof(atomic_llong), sizeof(atomic_flag));
    (void)asz; (void)apd; (void)aip; (void)aup; (void)aim; (void)aum; (void)awc; (void)ab; (void)af; (void)aull;
    printf("atomics %d %d\n", ATOMIC_INT_LOCK_FREE, (int)atomic_is_lock_free(&ai));
    /* setjmp/sigsetjmp */
    volatile int hit = 0;
    if (setjmp(jb) == 0) { hit = 1; longjmp(jb, 7); }
    printf("setjmp %d %d\n", hit, 7);
    if (sigsetjmp(sjb, 1) == 0) { longjmp(sjb, 3); }
    printf("sigsetjmp ok\n");
    return 0;
}
