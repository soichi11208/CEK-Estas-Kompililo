#pragma once
#include "common.h"

void diag_init(const char* filename, const char* source);
void diag_error(int line, int col, const char* fmt, ...);
void diag_warn(int line, int col, const char* fmt, ...);
void diag_fatal(const char* fmt, ...);
int  diag_errors(void);
// -w: 警告を出さなくする。
void diag_set_warnings(bool enable);
