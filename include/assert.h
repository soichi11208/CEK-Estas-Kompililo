#pragma once
/* C23 <assert.h> */
#include <stdio.h>
#include <stdlib.h>

#ifdef NDEBUG
#define assert(expr) ((void)0)
#else
#define assert(expr) ((expr) ? (void)0 : (fprintf(stderr, "assertion failed: %s\n", #expr), abort(), (void)0))
#endif
