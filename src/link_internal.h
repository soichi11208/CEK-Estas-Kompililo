#pragma once
#include "common.h"
#include "diag.h"
#include <stdint.h>
#include <stddef.h>

typedef struct {
    unsigned char e_ident[16];
    uint16_t e_type, e_machine;
    uint32_t e_version;
    uint64_t e_entry, e_phoff, e_shoff;
    uint32_t e_flags;
    uint16_t e_ehsize, e_phentsize, e_phnum, e_shentsize, e_shnum, e_shstrndx;
} Ehdr;
typedef struct {
    uint32_t p_type, p_flags;
    uint64_t p_offset, p_vaddr, p_paddr, p_filesz, p_memsz, p_align;
} Phdr;
typedef struct {
    uint32_t sh_name, sh_type;
    uint64_t sh_flags, sh_addr, sh_offset, sh_size;
    uint32_t sh_link, sh_info;
    uint64_t sh_addralign, sh_entsize;
} Shdr;
typedef struct { uint32_t st_name; unsigned char st_info, st_other; uint16_t st_shndx; uint64_t st_value, st_size; } Sym;
typedef struct { uint64_t r_offset, r_info; int64_t r_addend; } Rela;
typedef struct { int64_t d_tag; uint64_t d_val; } Dyn;

#define PT_LOAD 1
#define PT_DYNAMIC 2
#define PT_INTERP 3
#define PT_GNU_STACK 0x6474e551
#define PT_TLS 7
#define PF_X 1
#define PF_W 2
#define PF_R 4
#define SHT_PROGBITS 1
#define SHT_SYMTAB 2
#define SHT_STRTAB 3
#define SHT_RELA 4
#define SHT_NOBITS 8
#define SHT_DYNSYM 11
#define SHT_HASH 5
#define SHT_DYNAMIC 6
#define SHF_ALLOC 2
#define SHF_WRITE 1
#define SHF_EXECINSTR 4
#define SHF_TLS 0x400
#define SHN_UNDEF 0
#define STB_GLOBAL 1
#define STB_WEAK 2
#define STT_FUNC 2
#define STT_OBJECT 1
#define R_X86_64_64 1
#define R_X86_64_PC32 2
#define R_X86_64_PLT32 4
#define R_X86_64_COPY 5
#define R_X86_64_GLOB_DAT 6
#define R_X86_64_JUMP_SLOT 7
#define R_X86_64_GOTPCREL 9
#define R_X86_64_32S 11
#define R_X86_64_TPOFF32 23
#define R_X86_64_RELATIVE 8
#define R_X86_64_DTPMOD64 16
#define R_X86_64_DTPOFF64 17
#define R_X86_64_TPOFF64 18
#define R_X86_64_TLSGD 19
#define R_X86_64_TLSLD 20
#define R_X86_64_DTPOFF32 21
#define R_X86_64_GOTTPOFF 22
#define DT_NULL 0
#define DT_NEEDED 1
#define DT_PLTRELSZ 2
#define DT_PLTGOT 3
#define DT_STRTAB 5
#define DT_SYMTAB 6
#define DT_RELA 7
#define DT_RELASZ 8
#define DT_RELAENT 9
#define DT_STRSZ 10
#define DT_SYMENT 11
#define DT_JMPREL 23
#define DT_PLTREL 20
#define DT_INIT 12
#define DT_FINI 13
#define DT_INIT_ARRAY 25
#define DT_INIT_ARRAYSZ 27
#define DT_FINI_ARRAY 26
#define DT_FINI_ARRAYSZ 28
#define DT_FLAGS 30
#define DT_FLAGS_1 0x6ffffffb
#define DF_BIND_NOW 8
#define DF_1_NOW 1
#define DF_1_PIE 0x08000000

enum { SEC_NONE, SEC_TEXT, SEC_RODATA, SEC_DATA, SEC_BSS, SEC_TDATA, SEC_TBSS };

typedef struct {
    char* path;
    unsigned char* data;
    size_t size;
    Shdr* sh;
    int nsh;
    const char* shstr;
    Sym* syms;
    int nsyms;
    const char* strtab;
    long out_text, out_rodata, out_data, out_bss, out_tdata, out_tbss;
    long size_text, size_rodata, size_data, size_bss, size_tdata, size_tbss;
    long align_text, align_rodata, align_data, align_bss, align_tdata, align_tbss;
} Obj;

#define MAX_OBJ 64
#define MAX_SYM 16384
#define MAX_LIB 8
#define SYM_HASH_SZ 32768

typedef struct {
    char name[256];
    int defined;
    int sec;
    long sec_off;
    uint64_t vaddr;
    long size;
    int is_func;
    int lib;
    int plt;
    long copy_off;
    int got;
    int dynidx;
    int dynstr_off;
} Gsym;

typedef struct { int obj; int sym; int slot; } LocalGot;

extern LocalGot g_lgot[4096];
extern int g_nlgot;
extern Obj g_obj[MAX_OBJ];
extern int g_nobj;
extern Gsym g_sym[MAX_SYM];
extern int g_nsym;
extern int g_sym_hash[SYM_HASH_SZ];

void* link_rp(unsigned char* d, size_t sz, size_t off, size_t need);
int link_load_object(const char* path, Obj* o);
Gsym* link_sym_find(const char* name);
Gsym* link_sym_get(const char* name);
uint64_t link_align_up(uint64_t v, uint64_t a);
int link_pe_executable(char** objs, int n_objs, const char* out_path);
