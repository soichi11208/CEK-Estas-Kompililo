#pragma once
/* minimal standard <stddef.h> for cc23 */
#define NULL ((void*)0)
typedef unsigned long size_t;
typedef long ptrdiff_t;
/* offsetof(S, m): offset of a field — requires sizeof, no macro expansion issues */
#define offsetof(S, m) __builtin_offsetof(S, m)
/* ワイド文字型(本コンパイラでは UTF-32 を 4 バイト int で表現) */
typedef int wchar_t;
/* C23 */
typedef typeof(nullptr) nullptr_t;
#define unreachable() __builtin_unreachable()
