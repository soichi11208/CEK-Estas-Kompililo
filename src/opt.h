#pragma once
#include "ast.h"

// Optimize AST in-place after semantic analysis (level 0 = no-op).
void optimize_program(Program* prog, int level);
