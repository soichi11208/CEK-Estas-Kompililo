#pragma once
/* minimal standard <stddef.h> for cc23 */
#define NULL ((void*)0)
typedef unsigned long size_t;
typedef long ptrdiff_t;
/* 多くの glibc ヘッダが間に time.h を引き込むため、先に必要とするコードが多い */
typedef long time_t;
/* offsetof(S, m): offset of a field — requires sizeof, no macro expansion issues */
#define offsetof(S, m) __builtin_offsetof(S, m)
/* ワイド文字型(本コンパイラでは UTF-32 を 4 バイト int で表現) */
typedef int wchar_t;
/* C23 */
#if __STDC_VERSION__ >= 202311L
typedef typeof(nullptr) nullptr_t;
#endif
#define unreachable() __builtin_unreachable()

/* 全スカラ型以上の整列を持つ型 (glibc x86-64 と同じ 32 byte / align 16) */
typedef struct {
    long long   __max_align_ll;
    long double __max_align_ld;
} max_align_t;
