#include "ast.h"
#include <limits.h>

void* xmalloc(size_t n) { void* p = malloc(n); if (!p) { fprintf(stderr, "cc23: out of memory\n"); exit(1); } return p; }
void* xcalloc(size_t n, size_t for_n) { void* p = calloc(n, for_n); if (!p) { fprintf(stderr, "cc23: out of memory\n"); exit(1); } return p; }
void* xrealloc(void* ptr, size_t n) { void* p = realloc(ptr, n); if (!p) { fprintf(stderr, "cc23: out of memory\n"); exit(1); } return p; }

int64_t convert_bitint_constant(Type* t, int64_t value) {
    if (!t || t->kind != T_BITINT || t->bit_width == 64) return value;
    uint64_t sign = 1ULL << (t->bit_width - 1);
    uint64_t bits = (uint64_t)value & ((sign << 1) - 1);
    if (t->is_signed) bits = (bits ^ sign) - sign;
    return (int64_t)bits;
}

int64_t convert_integer_constant(Type* t, int64_t value) {
    if (!t) return value;
    if (t->kind == T_BITINT) return convert_bitint_constant(t, value);
    switch (t->kind) {
    case T_BOOL: return value != 0;
    case T_CHAR: case T_SCHAR: case T_UCHAR:
    case T_SHORT: case T_USHORT: case T_INT: case T_UINT:
    case T_LONG: case T_ULONG: case T_LLONG: case T_ULLONG: case T_ENUM:
        break;
    default: return value;
    }
    if (t->size <= 0 || t->size >= 8) return value;
    uint64_t sign = 1ULL << (t->size * 8 - 1);
    uint64_t bits = (uint64_t)value & ((sign << 1) - 1);
    if (t->is_signed) bits = (bits ^ sign) - sign;
    return (int64_t)bits;
}

bool fold_integer_binary(Op op, Type* converted, int64_t l, int64_t r, int64_t* out) {
    bool uns = converted && !converted->is_signed;
    l = convert_integer_constant(converted, l);
    if (op != OP_SHL && op != OP_SHR) r = convert_integer_constant(converted, r);
    uint64_t ul = (uint64_t)l;
    uint64_t ur = (uint64_t)r;
    switch (op) {
    case OP_ADD: *out = (int64_t)(ul + ur); return true;
    case OP_SUB: *out = (int64_t)(ul - ur); return true;
    case OP_MUL: *out = (int64_t)(ul * ur); return true;
    case OP_DIV:
    case OP_MOD:
        if (!r || (!uns && l == LLONG_MIN && r == -1)) return false;
        if (uns) *out = (int64_t)(op == OP_DIV ? ul / ur : ul % ur);
        else *out = op == OP_DIV ? l / r : l % r;
        return true;
    case OP_SHL: if (ur >= 64) return false; *out = (int64_t)(ul << r); return true;
    case OP_SHR: if (ur >= 64) return false; *out = uns ? (int64_t)(ul >> r) : l >> r; return true;
    case OP_BIT_AND: *out = l & r; return true;
    case OP_BIT_OR: *out = l | r; return true;
    case OP_BIT_XOR: *out = l ^ r; return true;
    case OP_LT: *out = uns ? ul < ur : l < r; return true;
    case OP_LE: *out = uns ? ul <= ur : l <= r; return true;
    case OP_GT: *out = uns ? ul > ur : l > r; return true;
    case OP_GE: *out = uns ? ul >= ur : l >= r; return true;
    case OP_EQ: *out = l == r; return true;
    case OP_NE: *out = l != r; return true;
    case OP_LOG_AND: *out = l && r; return true;
    case OP_LOG_OR: *out = l || r; return true;
    default: return false;
    }
}


Type* type_add_qualifiers(Type* type, unsigned qualifiers) {
    if (!type || !qualifiers || (type->qualifiers & qualifiers) == qualifiers) return type;
    Type* qualified = xmalloc(sizeof(Type));
    *qualified = *type;
    qualified->qualifiers |= qualifiers;
    if (type->kind == T_ARRAY)
        qualified->elem = type_add_qualifiers(type->elem, qualifiers);
    return qualified;
}
