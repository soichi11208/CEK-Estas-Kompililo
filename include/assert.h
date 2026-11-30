#pragma once
/* minimal standard <assert.h> for cc23 */
#include <stdio.h>
#include <stdlib.h>
#define assert(expr) ((expr) ? (void)0 : (fprintf(stderr, "assertion failed: %s\n", #expr), abort(), (void)0))
