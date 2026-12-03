/* C23 固有ヘッダ (stdbit/stdckdint/stdatomic/inttypes/complex) の API 動作確認。
   評価順に依存しないよう各操作を文に分ける。 */
#include <stdio.h>
#include <stdbit.h>
#include <stdckdint.h>
#include <stdatomic.h>
#include <complex.h>
#include <inttypes.h>

int main(void) {
    unsigned v = 0xF0u;
    printf("bit %u %u %u %u %u %u\n",
        (unsigned)stdc_count_ones(v), (unsigned)stdc_count_zeros(v),
        (unsigned)stdc_leading_zeros(v), (unsigned)stdc_trailing_zeros(v),
        (unsigned)stdc_bit_width(v), (unsigned)stdc_bit_floor(v));
    printf("bit2 %u %u %u %u\n",
        (unsigned)stdc_first_leading_one(v), (unsigned)stdc_first_leading_zero(v),
        (unsigned)stdc_first_trailing_one(v), (unsigned)stdc_first_trailing_zero(v));
    printf("bit3 %u %u\n", (unsigned)stdc_has_single_bit(v), (unsigned)stdc_bit_ceil(v));

    int r = 0;
    printf("ckd %d %d %d %d\n", (int)ckd_add(&r, 1, 2), (int)ckd_sub(&r, 5, 3),
           (int)ckd_mul(&r, 2, 3), (int)ckd_mul(&r, 2000000000, 3));

    _Atomic int a = 1;
    atomic_store(&a, 5);
    int ld = atomic_load(&a);
    int ex = atomic_exchange(&a, 7);
    int expect = 7;
    int cas = atomic_compare_exchange_strong(&a, &expect, 9);
    printf("atomic %d %d %d %d\n", ld, ex, cas, (int)a);
    int o1 = atomic_fetch_or(&a, 2);
    int o2 = atomic_fetch_xor(&a, 1);
    int o3 = atomic_fetch_and(&a, 3);
    printf("atomic2 %d %d %d %d\n", o1, o2, o3, (int)a);

    atomic_flag fl = ATOMIC_FLAG_INIT;
    int f1 = atomic_flag_test_and_set(&fl);
    int f2 = atomic_flag_test_and_set(&fl);
    atomic_flag_clear(&fl);
    int f3 = atomic_flag_test_and_set(&fl);
    printf("flag %d %d %d\n", f1, f2, f3);
    atomic_thread_fence(memory_order_seq_cst);
    atomic_signal_fence(memory_order_seq_cst);
    printf("lockfree %d\n", (int)atomic_is_lock_free(&a) >= 0);

    double complex z = 3.0 + 4.0i;
    double complex w = conj(z);
    printf("cplx %.1f %.1f %.1f %.1f %.1f\n", creal(z), cimag(z), cabs(z), creal(w), cimag(w));

    imaxdiv_t id = imaxdiv(17, 5);
    printf("imaxdiv %lld %lld\n", (long long)id.quot, (long long)id.rem);
    intmax_t si = strtoimax("12345", 0, 10);
    printf("strtoimax %lld\n", (long long)si);
    return 0;
}
