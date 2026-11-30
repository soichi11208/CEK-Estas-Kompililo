#pragma once
/* minimal standard <stdbool.h> for cc23 */
#ifndef _Bool
typedef _Bool bool;
#endif
#ifndef __bool_true_false_are_defined
#define true 1
#define false 0
#define __bool_true_false_are_defined 1
#endif
