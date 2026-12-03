#pragma once
/* C23 <threads.h> — C11 threads API。
   glibc は thrd_create などの C11 threads 関数を libc に実装しているので、
   ここでは型と列挙値だけを glibc x86-64 ABI に合わせて定義する。 */
#include <time.h>

typedef unsigned long thrd_t;             /* pthread_t (8 byte) */
typedef int (*thrd_start_t)(void*);

typedef union { char __size[40]; long __align; } mtx_t;        /* pthread_mutex_t */
typedef union { char __size[48]; long long __align; } cnd_t;   /* pthread_cond_t */
typedef unsigned int tss_t;               /* pthread_key_t */
typedef void (*tss_dtor_t)(void*);
typedef struct { int __i; } once_flag;

#define ONCE_FLAG_INIT { 0 }
#define TSS_DTOR_ITERATIONS 4

#ifndef thread_local
#define thread_local _Thread_local
#endif

enum {
    thrd_success  = 0,
    thrd_busy     = 1,
    thrd_error    = 2,
    thrd_nomem    = 3,
    thrd_timedout = 4
};

enum {
    mtx_plain     = 0,
    mtx_recursive = 1,
    mtx_timed     = 2
};

int thrd_create(thrd_t* thr, thrd_start_t func, void* arg);
int thrd_equal(thrd_t a, thrd_t b);
thrd_t thrd_current(void);
int thrd_sleep(const struct timespec* duration, struct timespec* remaining);
void thrd_yield(void);
void thrd_exit(int res);
int thrd_detach(thrd_t thr);
int thrd_join(thrd_t thr, int* res);

int mtx_init(mtx_t* mtx, int type);
int mtx_lock(mtx_t* mtx);
int mtx_timedlock(mtx_t* mtx, const struct timespec* ts);
int mtx_trylock(mtx_t* mtx);
int mtx_unlock(mtx_t* mtx);
void mtx_destroy(mtx_t* mtx);

int cnd_init(cnd_t* cond);
int cnd_signal(cnd_t* cond);
int cnd_broadcast(cnd_t* cond);
int cnd_wait(cnd_t* cond, mtx_t* mtx);
int cnd_timedwait(cnd_t* cond, mtx_t* mtx, const struct timespec* ts);
void cnd_destroy(cnd_t* cond);

int tss_create(tss_t* key, tss_dtor_t dtor);
void* tss_get(tss_t key);
int tss_set(tss_t key, void* val);
void tss_delete(tss_t key);

void call_once(once_flag* flag, void (*func)(void));
