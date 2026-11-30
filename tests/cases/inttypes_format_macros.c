#include <inttypes.h>
#include <stdio.h>

int main(void) {
    struct { uint8_t small; uint8_t guard; } bytes = {0, 7};
    int_least16_t narrow = 0;
    uint_fast32_t fast = 0;
    uintptr_t pointer_bits = 0;
    uint64_t binary = 0;
    if (sscanf("255 -42 100000000 2a 101010",
               "%" SCNu8 " %" SCNdLEAST16 " %" SCNuFAST32 " %" SCNxPTR " %" SCNb64,
               &bytes.small, &narrow, &fast, &pointer_bits, &binary) != 5)
        return 1;
    if (bytes.guard != 7 || bytes.small != 255 || narrow != -42 ||
        fast != 100000000UL || pointer_bits != 42 || binary != 42)
        return 2;
    char output[100];
    snprintf(output, sizeof output, "%" PRIu8 " %" PRIdLEAST16 " %" PRIuFAST32
             " %" PRIXPTR " %#" PRIB64 " %" PRIdMAX,
             bytes.small, narrow, fast, pointer_bits, binary, INTMAX_C(42));
    puts(output);
    return 0;
}
