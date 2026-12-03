#pragma once
#include "common.h"

void diag_init(const char* filename, const char* source);
void diag_set_line_offset(int offset);
void diag_push_file(const char* file, const char* source);
void diag_pop_file(void);
void diag_error(int line, int col, const char* fmt, ...);
void diag_warn(int line, int col, const char* fmt, ...);
void diag_fatal(const char* fmt, ...);
int  diag_errors(void);
void diag_set_warnings(bool enable);
