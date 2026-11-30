#pragma once
/* C23 <stdatomic.h> — _Atomic 変数の演算は lock 命令でアトミックに行う。
   アライン済みスカラーの load は通常のロード、store は xchg を使う。 */
#include <stddef.h>
#include <stdint.h>
#include <uchar.h>

#define _Atomic_lock_free 2
#define ATOMIC_BOOL_LOCK_FREE 2
#define ATOMIC_CHAR_LOCK_FREE 2
#if __STDC_VERSION__ >= 202311L
#define ATOMIC_CHAR8_T_LOCK_FREE 2
#endif
#define ATOMIC_CHAR16_T_LOCK_FREE 2
#define ATOMIC_CHAR32_T_LOCK_FREE 2
#define ATOMIC_WCHAR_T_LOCK_FREE 2
#define ATOMIC_SHORT_LOCK_FREE 2
#define ATOMIC_INT_LOCK_FREE 2
#define ATOMIC_LONG_LOCK_FREE 2
#define ATOMIC_LLONG_LOCK_FREE 2
#define ATOMIC_POINTER_LOCK_FREE 2

typedef _Atomic bool atomic_bool;
typedef _Atomic char atomic_char;
typedef _Atomic signed char atomic_schar;
typedef _Atomic unsigned char atomic_uchar;
typedef _Atomic short atomic_short;
typedef _Atomic unsigned short atomic_ushort;
typedef _Atomic int atomic_int;
typedef _Atomic unsigned int atomic_uint;
typedef _Atomic long atomic_long;
typedef _Atomic unsigned long atomic_ulong;
typedef _Atomic long long atomic_llong;
typedef _Atomic unsigned long long atomic_ullong;
#if __STDC_VERSION__ >= 202311L
typedef _Atomic char8_t atomic_char8_t;
#endif
typedef _Atomic char16_t atomic_char16_t;
typedef _Atomic char32_t atomic_char32_t;
typedef _Atomic wchar_t atomic_wchar_t;

typedef _Atomic int_least8_t atomic_int_least8_t;
typedef _Atomic uint_least8_t atomic_uint_least8_t;
typedef _Atomic int_least16_t atomic_int_least16_t;
typedef _Atomic uint_least16_t atomic_uint_least16_t;
typedef _Atomic int_least32_t atomic_int_least32_t;
typedef _Atomic uint_least32_t atomic_uint_least32_t;
typedef _Atomic int_least64_t atomic_int_least64_t;
typedef _Atomic uint_least64_t atomic_uint_least64_t;

typedef _Atomic int_fast8_t atomic_int_fast8_t;
typedef _Atomic uint_fast8_t atomic_uint_fast8_t;
typedef _Atomic int_fast16_t atomic_int_fast16_t;
typedef _Atomic uint_fast16_t atomic_uint_fast16_t;
typedef _Atomic int_fast32_t atomic_int_fast32_t;
typedef _Atomic uint_fast32_t atomic_uint_fast32_t;
typedef _Atomic int_fast64_t atomic_int_fast64_t;
typedef _Atomic uint_fast64_t atomic_uint_fast64_t;

typedef _Atomic intptr_t atomic_intptr_t;
typedef _Atomic uintptr_t atomic_uintptr_t;
typedef _Atomic size_t atomic_size_t;
typedef _Atomic ptrdiff_t atomic_ptrdiff_t;
typedef _Atomic intmax_t atomic_intmax_t;
typedef _Atomic uintmax_t atomic_uintmax_t;

#define ATOMIC_VAR_INIT(x) (x)
#define atomic_init(a, v) (*(a) = (v))

/* 基本操作(単一スレッドでも正しい逐次意味論; RMW は lock 命令) */
#define atomic_is_lock_free(a) __cc23_atomic_is_lock_free(a)
#define atomic_load(a) (*(a))
#define atomic_store(a, v) ((void)(*(a) = (v)))
#define atomic_fetch_add(a, v) __atomic_fetch_add(a, v)
#define atomic_fetch_sub(a, v) __atomic_fetch_sub(a, v)
#define atomic_fetch_and(a, v) __cc23_atomic_fetch_and(a, v)
#define atomic_fetch_or(a, v) __cc23_atomic_fetch_or(a, v)
#define atomic_fetch_xor(a, v) __cc23_atomic_fetch_xor(a, v)
#define atomic_exchange(a, v) __cc23_atomic_exchange(a, v)
#define atomic_compare_exchange_strong(a, e, v) __cc23_atomic_compare_exchange(a, e, v)
#define atomic_compare_exchange_weak(a, e, v) __cc23_atomic_compare_exchange(a, e, v)

typedef enum {
    memory_order_relaxed,
    memory_order_consume,
    memory_order_acquire,
    memory_order_release,
    memory_order_acq_rel,
    memory_order_seq_cst
} memory_order;

/* The x86-64 backend uses sequentially consistent operations for all orders. */
#define atomic_load_explicit(a, order) ((void)(order), atomic_load(a))
#define atomic_store_explicit(a, v, order) ((void)(order), atomic_store(a, v))
#define atomic_exchange_explicit(a, v, order) ((void)(order), atomic_exchange(a, v))
#define atomic_fetch_add_explicit(a, v, order) ((void)(order), atomic_fetch_add(a, v))
#define atomic_fetch_sub_explicit(a, v, order) ((void)(order), atomic_fetch_sub(a, v))
#define atomic_fetch_and_explicit(a, v, order) ((void)(order), atomic_fetch_and(a, v))
#define atomic_fetch_or_explicit(a, v, order) ((void)(order), atomic_fetch_or(a, v))
#define atomic_fetch_xor_explicit(a, v, order) ((void)(order), atomic_fetch_xor(a, v))
#define atomic_compare_exchange_strong_explicit(a, e, v, success, failure) \
    ((void)(success), (void)(failure), atomic_compare_exchange_strong(a, e, v))
#define atomic_compare_exchange_weak_explicit(a, e, v, success, failure) \
    ((void)(success), (void)(failure), atomic_compare_exchange_weak(a, e, v))

#define atomic_thread_fence(order) __cc23_atomic_thread_fence(order)
#define atomic_signal_fence(order) __cc23_atomic_signal_fence(order)

typedef struct {
    _Atomic bool __state;
} atomic_flag;

#define ATOMIC_FLAG_INIT { false }
#define atomic_flag_test_and_set(a) atomic_exchange(&((a)->__state), true)
#define atomic_flag_clear(a) atomic_store(&((a)->__state), false)
#define atomic_flag_test_and_set_explicit(a, order) \
    atomic_exchange_explicit(&((a)->__state), true, order)
#define atomic_flag_clear_explicit(a, order) \
    atomic_store_explicit(&((a)->__state), false, order)
