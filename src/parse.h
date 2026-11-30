#pragma once
#include "ast.h"
#include "lex.h"
#include <stdbool.h>
#include <inttypes.h>

Program* parse_program(const char* filename, const char* source, int* err_or_0);
void parse_set_std(bool c23);   // -std=c23 / -std=c17|c11 の切り替え

int object_type_alignment(Type* type);
int field_align_public(Type* type);
bool eval_const_int(Expr* expression, long long* value);
