#pragma once
#include "common.h"
#include "diag.h"
#include <stdint.h>
#include <stddef.h>
#include <string.h>

typedef struct {
    unsigned char e_ident[16];
    uint16_t e_type, e_machine;
    uint32_t e_version;
    uint64_t e_entry, e_phoff, e_shoff;
    uint32_t e_flags;
    uint16_t e_ehsize, e_phentsize, e_phnum, e_shentsize, e_shnum, e_shstrndx;
} Elf64_Ehdr;

typedef struct {
    uint32_t sh_name, sh_type;
    uint64_t sh_flags, sh_addr, sh_offset, sh_size;
    uint32_t sh_link, sh_info;
    uint64_t sh_addralign, sh_entsize;
} Elf64_Shdr;

typedef struct {
    uint32_t st_name;
    unsigned char st_info, st_other;
    uint16_t st_shndx;
    uint64_t st_value, st_size;
} Elf64_Sym;

typedef struct {
    uint64_t r_offset, r_info;
    int64_t r_addend;
} Elf64_Rela;

#define SHT_PROGBITS 1
#define SHT_SYMTAB 2
#define SHT_STRTAB 3
#define SHT_RELA 4
#define SHT_NOBITS 8
#define SHF_WRITE 1
#define SHF_ALLOC 2
#define SHF_EXECINSTR 4
#define SHF_TLS 0x400
#define STB_LOCAL 0
#define STB_GLOBAL 1
#define STT_NOTYPE 0
#define STT_OBJECT 1
#define STT_TLS 6
#define STT_FUNC 2
#define STT_SECTION 3
#define R_X86_64_64 1
#define R_X86_64_PC32 2
#define R_X86_64_PLT32 4
#define R_X86_64_GOTPCREL 9
#define R_X86_64_32S 11
#define R_X86_64_TPOFF64 18
#define R_X86_64_TLSGD 19
#define R_X86_64_TLSLD 20
#define R_X86_64_DTPOFF32 21
#define R_X86_64_GOTTPOFF 22
#define R_X86_64_TPOFF32 23
#define R_X86_64_DTPOFF64 17
#define R_X86_64_DTPMOD64 16

enum { SEC_UND, SEC_TEXT, SEC_DATA, SEC_RODATA, SEC_BSS, SEC_TDATA, SEC_TBSS, SEC_COUNT };

typedef struct { char* buf; size_t len, cap; } Buf;
static void buf_init(Buf* b) { b->buf = NULL; b->len = 0; b->cap = 0; }
static void buf_grow(Buf* b, size_t need) {
    if (b->len + need <= b->cap) return;
    size_t cap = b->cap ? b->cap : 256;
    while (cap < b->len + need) cap *= 2;
    b->buf = xrealloc(b->buf, cap);
    b->cap = cap;
}
static void buf_u8(Buf* b, unsigned v) { buf_grow(b, 1); b->buf[b->len++] = (char)(v & 0xff); }
static void buf_bytes(Buf* b, const void* p, size_t n) { buf_grow(b, n); memcpy(b->buf + b->len, p, n); b->len += n; }

typedef struct {
    char name[MAX_IDENT];
    int section;
    long long offset;
    long long size;
    int is_func;
    int is_global;
    int defined;
} Sym;

typedef struct {
    int section;
    int offset;
    char sym[MAX_IDENT];
    int type;
    long long addend;
    int resolved;
    long long value;
} Reloc;

extern Sym* g_syms;
extern int g_n_syms;
extern Reloc* g_relocs;
extern int g_n_relocs;
extern Buf g_sec[SEC_COUNT];
extern int g_sec_align[SEC_COUNT];

int asm_find_sym(const char* name);
int asm_write_object(const char* path);
