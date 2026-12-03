#include <assert.h>
#include <complex.h>
#include <ctype.h>
#include <errno.h>
#include <fenv.h>
#include <float.h>
#include <inttypes.h>
#include <iso646.h>
#include <limits.h>
#include <locale.h>
#include <math.h>
#include <setjmp.h>
#include <signal.h>
#include <stdalign.h>
#include <stdarg.h>
#include <stdatomic.h>
#include <stdbit.h>
#include <stdbool.h>
#include <stdckdint.h>
#include <stdcountof.h>
#include <stddef.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <stdnoreturn.h>
#include <string.h>
#include <tgmath.h>
#include <threads.h>
#include <time.h>
#include <uchar.h>
#include <wchar.h>

static int worker(void* arg) { return *(int*)arg * 2; }

int main(void) {
    /* limits.h: C23 幅マクロ */
    printf("widths %d %d %d %d %d\n", INT_WIDTH, LONG_WIDTH, LLONG_WIDTH, BOOL_WIDTH, CHAR_WIDTH);
    printf("max %d %d %lld %llu\n", INT_MAX, MB_LEN_MAX, LLONG_MAX, ULLONG_MAX);

    /* stdint / float */
    int64_t i64 = INT64_C(1234567890123);
    printf("i64 %lld %d %d\n", (long long)i64, INT64_WIDTH, FLT_DIG);
    printf("float %d %d %.3f\n", DBL_DIG, LDBL_DIG > 0, DBL_EPSILON * 0 + 1.5);

    /* inttypes */
    char ib[64];
    snprintf(ib, sizeof ib, "%016" PRIx64, (uint64_t)0xabcdef);
    printf("pri %s\n", ib);

    /* stdcountof */
    int arr[9];
    (void)arr;
    printf("countof %zu\n", (size_t)countof(arr));

    /* stdbit */
    printf("stdbit %u %u %u\n", (unsigned)stdc_count_ones(0xF0u),
           (unsigned)stdc_leading_zeros(0xF0u), (unsigned)stdc_bit_width(0x0F0u));

    /* stdckdint */
    int ck;
    bool ov = ckd_add(&ck, 1, 2);
    printf("ckd %d %d\n", (int)ov, ck);

    /* string.h 拡張 */
    char sbuf[32];
    strcpy(sbuf, "hello world");
    char* save = NULL;
    char* tok = strtok_r(sbuf, " ", &save);
    printf("tok %s %s\n", tok ? tok : "(null)", save ? "yes" : "no");
    char dst[8];
    void* end = memccpy(dst, "abcdef", 'c', 6);
    printf("memccpy %d\n", end ? (int)((char*)end - dst) : -1);
    printf("strcoll %d\n", strcoll("abc", "abd") < 0);

    /* stdlib 拡張 */
    printf("atof %.2f llabs %lld\n", atof("2.5"), llabs(-7LL));
    lldiv_t ld = lldiv(17, 5);
    printf("lldiv %lld %lld\n", ld.quot, ld.rem);

    /* stdio 追加: fgetpos/fsetpos */
    FILE* tmpf = tmpfile();
    fpos_t fpos;
    fputs("xy", tmpf);
    printf("stdio %d\n", (fgetpos(tmpf, &fpos) == 0 && fsetpos(tmpf, &fpos) == 0));
    fclose(tmpf);

    /* time.h C23 */
    struct timespec ts;
    printf("getres %d\n", timespec_getres(&ts, TIME_MONOTONIC));
    printf("clock %d\n", (clock() >= 0));

    /* locale.h */
    struct lconv* lc = localeconv();
    printf("locale %s\n", lc && lc->decimal_point ? lc->decimal_point : "?");

    /* wchar.h */
    wchar_t w1[16], w2[16];
    wcscpy(w1, L"abc");
    wcscpy(w2, L"abd");
    wchar_t wbuf[8];
    wmemcpy(wbuf, w1, 4);
    printf("wchar %zu %d %d\n", (size_t)wcslen(w1), wcscoll(w1, w2) < 0, (int)wbuf[2]);

    /* fenv.h */
    printf("fenv %d %d\n", fegetround() == FE_TONEAREST, feclearexcept(FE_ALL_EXCEPT));

    /* threads.h */
    thrd_t th;
    int v = 21, res = 0;
    int cr = thrd_create(&th, worker, &v);
    int jr = thrd_join(th, &res);
    printf("thrd %d %d %d\n", cr == thrd_success, jr == thrd_success, res);

    /* stdatomic */
    _Atomic int ai = 5;
    int old = atomic_fetch_add(&ai, 3);
    printf("atomic %d %d\n", old, (int)ai);

    /* complex / math */
    double complex z = 1.0 + 2.0i;
    printf("cplx %.1f %.1f\n", creal(z * 2.0), cimag(z + 1.0));
    printf("math %.1f %.1f\n", sqrt(16.0), fabs(-2.5));

    /* signal / setjmp / uchar */
    sig_atomic_t sig = 0;
    (void)sig;
    char16_t c16 = u'A';
    printf("uchar %d %d\n", (int)c16, (int)U'A');

    /* stdalign / stddef */
    alignas(16) char aligned_buf[16];
    printf("align %d %d\n", (int)((size_t)aligned_buf % 16 == 0), (int)alignof(double));

    /* stdbool / iso646 / stdnoreturn */
    bool flag = true and not false;
    printf("bool %d\n", (int)flag);
    return 0;
}
