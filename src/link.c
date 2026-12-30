#include "link.h"
#include "common.h"
#include "diag.h"
#include <string.h>
#include <stdlib.h>
#include <stdint.h>
#include <sys/stat.h>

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
    long out_text, out_rodata, out_data, out_bss, out_tdata, out_tbss;   // セクション内オフセット
    long size_text, size_rodata, size_data, size_bss, size_tdata, size_tbss;
    long align_text, align_rodata, align_data, align_bss, align_tdata, align_tbss;
} Obj;

#define MAX_OBJ 64
#define MAX_SYM 16384
#define MAX_LIB 8

typedef struct {
    char name[256];
    int defined;
    int sec;          // 定義セクション
    long sec_off;
    uint64_t vaddr;
    long size;
    int is_func;
    int lib;          // 提供ライブラリ (-1: 未解決)
    int plt;          // PLT スロット
    long copy_off;    // COPY 用 .bss オフセット
    int got;          // GOT スロット
    int dynidx;
    int dynstr_off;
} Gsym;

typedef struct { char* path; unsigned char* data; size_t size; Sym* dynsym; int ndyn; const char* strs; int* hash_tab; int hash_cap; } Lib;

typedef struct { int obj; int sym; int slot; } LocalGot;
static LocalGot g_lgot[4096];
static int g_nlgot;

static Obj g_obj[MAX_OBJ];
static int g_nobj;
static Gsym g_sym[MAX_SYM];
static int g_nsym;
#define SYM_HASH_SZ 32768
static int g_sym_hash[SYM_HASH_SZ];
static Lib g_lib[MAX_LIB];
static int g_nlib;
static char* g_extra_libs[MAX_LIB];
static int g_nextra;
static int g_pie;   // 1: PIE (ET_DYN) として出力
static int g_shared;   // 1: 共有ライブラリ (.so) を出力
static int g_have_dynlib;   // 入力に .so があった
static int g_prefer_static; // -static: .a を優先して静的に取り込む
static int g_win64;         // 1: Windows PE32+ (.exe) を出力

#define MAX_TLSREF 512
typedef struct { int obj; int symi; int slot; } TlsRef;
static TlsRef g_tlsgd[MAX_TLSREF];   int g_ntlsgd;
static TlsRef g_gottp[MAX_TLSREF];   int g_ngottp;

static void* rp(unsigned char* d, size_t sz, size_t off, size_t need) {
    if (off + need > sz) return NULL;
    return d + off;
}
static unsigned char* read_file(const char* path, size_t* out_sz) {
    FILE* f = fopen(path, "rb");
    if (!f) return NULL;
    fseek(f, 0, SEEK_END);
    long sz = ftell(f);
    fseek(f, 0, SEEK_SET);
    unsigned char* d = xmalloc((size_t)sz + 1);
    if (fread(d, 1, (size_t)sz, f) != (size_t)sz) { fclose(f); free(d); return NULL; }
    fclose(f);
    *out_sz = (size_t)sz;
    return d;
}
static int load_object_mem(const char* path, unsigned char* data, size_t size, Obj* o) {
    memset(o, 0, sizeof(*o));
    o->path = (char*)path;
    o->data = data;
    o->size = size;
    Ehdr* eh = rp(o->data, o->size, 0, sizeof(Ehdr));
    if (!eh || memcmp(eh->e_ident, "\177ELF", 4) != 0 || eh->e_type != 1) {
        diag_error(0, 0, "'%s' is not a relocatable object", path);
        return -1;
    }
    (void)0;
    o->sh = rp(o->data, o->size, (size_t)eh->e_shoff, (size_t)eh->e_shnum * sizeof(Shdr));
    if (!o->sh) { diag_error(0, 0, "'%s': broken section headers", path); return -1; }
    o->nsh = eh->e_shnum;
    Shdr* shstr = &o->sh[eh->e_shstrndx];
    o->shstr = (const char*)rp(o->data, o->size, (size_t)shstr->sh_offset, (size_t)shstr->sh_size);
    for (int i = 1; i < o->nsh; i++) {
        Shdr* s = &o->sh[i];
        const char* nm = o->shstr ? o->shstr + s->sh_name : "";
        if (s->sh_type == SHT_SYMTAB) {
            o->syms = rp(o->data, o->size, (size_t)s->sh_offset, (size_t)s->sh_size);
            o->nsyms = (int)(s->sh_size / sizeof(Sym));
            Shdr* st = &o->sh[s->sh_link];
            o->strtab = (const char*)rp(o->data, o->size, (size_t)st->sh_offset, (size_t)st->sh_size);
        }
        long al = (long)(s->sh_addralign ? s->sh_addralign : 1);
        if (strcmp(nm, ".text") == 0) { o->size_text = (long)s->sh_size; if (al > o->align_text) o->align_text = al; }
        else if (strcmp(nm, ".rodata") == 0) { o->size_rodata = (long)s->sh_size; if (al > o->align_rodata) o->align_rodata = al; }
        else if (strcmp(nm, ".data") == 0) { o->size_data = (long)s->sh_size; if (al > o->align_data) o->align_data = al; }
        else if (strcmp(nm, ".bss") == 0) { o->size_bss = (long)s->sh_size; if (al > o->align_bss) o->align_bss = al; }
        else if (strcmp(nm, ".tdata") == 0) { o->size_tdata = (long)s->sh_size; if (al > o->align_tdata) o->align_tdata = al; }
        else if (strcmp(nm, ".tbss") == 0) { o->size_tbss = (long)s->sh_size; if (al > o->align_tbss) o->align_tbss = al; }
    }
    return 0;
}
static int load_object(const char* path, Obj* o) {
    size_t sz = 0;
    unsigned char* data = read_file(path, &sz);
    if (!data) { diag_error(0, 0, "cannot open '%s'", path); return -1; }
    return load_object_mem(path, data, sz, o);
}

typedef struct { const char* name; unsigned char* data; size_t size; int used; } ArchMember;
static ArchMember g_arch[1024];
static int g_narch;
static char g_archpath[1024][256];

static int load_archive(const char* path) {
    size_t sz = 0;
    unsigned char* data = read_file(path, &sz);
    if (!data || sz < 8 || memcmp(data, "!<arch>\n", 8) != 0) { free(data); return -1; }
    size_t pos = 8;
    while (pos + 60 <= sz) {
        char* hdr = (char*)data + pos;
        char szbuf[12];
        memcpy(szbuf, hdr + 48, 10); szbuf[10] = '\0';
        long msz = atol(szbuf);
        unsigned char* mdata = (unsigned char*)hdr + 60;
        if (msz <= 0 || pos + 60 + (size_t)msz > sz) break;
        if (msz > 4 && memcmp(mdata, "\177ELF", 4) == 0) {
            if (g_narch < 1024) {
                char nm[17];
                memcpy(nm, hdr, 16); nm[16] = '\0';
                for (int i = 15; i >= 0 && nm[i] == ' '; i--) nm[i] = '\0';
                snprintf(g_archpath[g_narch], sizeof(g_archpath[0]), "%s(%s)", path, nm);
                g_arch[g_narch].name = g_archpath[g_narch];
                g_arch[g_narch].data = mdata;
                g_arch[g_narch].size = (size_t)msz;
                g_arch[g_narch].used = 0;
                g_narch++;
            }
        }
        pos += 60 + (size_t)msz;
        if (pos & 1) pos++;
    }
    return 0;
}

// アーカイブ内で name を定義しているメンバーを取り込む
static int archive_pull(const char* name) {
    for (int i = 0; i < g_narch; i++) {
        if (g_arch[i].used) continue;
        Obj tmp;
        if (load_object_mem(g_arch[i].name, g_arch[i].data, g_arch[i].size, &tmp) != 0) continue;
        int found = 0;
        for (int k = 1; k < tmp.nsyms; k++) {
            if (tmp.syms[k].st_shndx == SHN_UNDEF) continue;
            if (strcmp(tmp.strtab + tmp.syms[k].st_name, name) == 0) { found = 1; break; }
        }
        if (!found) continue;
        if (g_nobj >= MAX_OBJ) return 0;
        g_arch[i].used = 1;
        g_obj[g_nobj] = tmp;
        g_nobj++;
        return 1;
    }
    return 0;
}

static uint32_t sym_hash_str(const char* s) {
    uint32_t h = 2166136261u;
    for (; *s; s++) {
        h ^= (unsigned char)*s;
        h *= 16777619u;
    }
    return h;
}

static void lib_build_hash(Lib* L) {
    int cap = 16;
    while (cap < L->ndyn * 2) cap *= 2;
    L->hash_cap = cap;
    L->hash_tab = xmalloc(sizeof(int) * (size_t)cap);
    for (int i = 0; i < cap; i++) L->hash_tab[i] = -1;
    uint32_t mask = (uint32_t)(cap - 1);
    for (int k = 1; k < L->ndyn; k++) {
        Sym* s = &L->dynsym[k];
        if (s->st_shndx == SHN_UNDEF) continue;
        const char* nm = L->strs + s->st_name;
        uint32_t idx = sym_hash_str(nm) & mask;
        while (L->hash_tab[idx] >= 0) {
            if (strcmp(L->strs + L->dynsym[L->hash_tab[idx]].st_name, nm) == 0) break;
            idx = (idx + 1) & mask;
        }
        if (L->hash_tab[idx] < 0) L->hash_tab[idx] = k;
    }
}

static int load_library(const char* path) {
    for (int i = 0; i < g_nlib; i++) if (strcmp(g_lib[i].path, path) == 0) return i;
    if (g_nlib >= MAX_LIB) return -1;
    FILE* f = fopen(path, "rb");
    if (!f) return -1;
    Ehdr eh_hdr;
    if (fread(&eh_hdr, 1, sizeof(eh_hdr), f) != sizeof(eh_hdr) ||
        memcmp(eh_hdr.e_ident, "\177ELF", 4) != 0 || eh_hdr.e_type != 3) {
        fclose(f);
        return -1;
    }
    fseek(f, 0, SEEK_END);
    long sz = ftell(f);
    fseek(f, 0, SEEK_SET);
    if (sz <= 0) { fclose(f); return -1; }
    unsigned char* data = xmalloc((size_t)sz + 1);
    if (fread(data, 1, (size_t)sz, f) != (size_t)sz) { fclose(f); free(data); return -1; }
    fclose(f);
    Lib* L = &g_lib[g_nlib];
    memset(L, 0, sizeof(*L));
    L->path = strdup(path);
    L->data = data;
    L->size = (size_t)sz;
    Ehdr* eh = rp(L->data, L->size, 0, sizeof(Ehdr));
    if (!eh || eh->e_type != 3) { free(L->data); free(L->path); return -1; }
    Shdr* sh = rp(L->data, L->size, (size_t)eh->e_shoff, (size_t)eh->e_shnum * sizeof(Shdr));
    if (!sh) { free(L->data); free(L->path); return -1; }
    for (int i = 0; i < eh->e_shnum; i++) {
        if (sh[i].sh_type == SHT_DYNSYM) {
            L->dynsym = rp(L->data, L->size, (size_t)sh[i].sh_offset, (size_t)sh[i].sh_size);
            L->ndyn = (int)(sh[i].sh_size / sizeof(Sym));
            Shdr* st = &sh[sh[i].sh_link];
            L->strs = (const char*)rp(L->data, L->size, (size_t)st->sh_offset, (size_t)st->sh_size);
            break;
        }
    }
    if (!L->dynsym) {
        // セクションヘッダを持たない .so: PT_DYNAMIC から .dynsym を読む
        Phdr* ph = rp(L->data, L->size, (size_t)eh->e_phoff, (size_t)eh->e_phnum * sizeof(Phdr));
        if (!ph) { free(L->data); free(L->path); return -1; }
        uint64_t base = 0; int have_base = 0;
        long dyn_off = -1; long dyn_size = 0;
        for (int i = 0; i < eh->e_phnum; i++) {
            if (ph[i].p_type == PT_LOAD && !have_base) { base = ph[i].p_vaddr - ph[i].p_offset; have_base = 1; }
            if (ph[i].p_type == PT_DYNAMIC) { dyn_off = (long)ph[i].p_offset; dyn_size = (long)ph[i].p_filesz; }
        }
        if (dyn_off < 0) { free(L->data); free(L->path); return -1; }
        Dyn* d = (Dyn*)(L->data + dyn_off);
        uint64_t symtab = 0, strtab = 0, hash = 0;
        for (long i = 0; i < dyn_size / (long)sizeof(Dyn); i++) {
            if (d[0].d_tag == DT_NULL) break;
            if (d->d_tag == DT_SYMTAB) symtab = d->d_val;
            else if (d->d_tag == DT_STRTAB) strtab = d->d_val;
            else if (d->d_tag == 4 /*DT_HASH*/) hash = d->d_val;
            d++;
        }
        if (!symtab || !strtab) { free(L->data); free(L->path); return -1; }
        L->dynsym = (Sym*)(L->data + (symtab - base));
        L->strs = (const char*)(L->data + (strtab - base));
        L->ndyn = 0;
        if (hash) {
            uint32_t* h = (uint32_t*)(L->data + (hash - base));
            L->ndyn = (int)h[1];   // nchain = シンボル数
        }
        if (L->ndyn <= 0) { free(L->data); free(L->path); return -1; }
    }
    lib_build_hash(L);
    g_nlib++;
    return g_nlib - 1;
}
// ld.so が提供するシンボル (libc の .dynsym には載っていない)
static int ldso_lookup(const char* name, int* is_func, long* size) {
    if (strcmp(name, "__tls_get_addr") == 0) { *is_func = 1; *size = 0; return -2; }
    return -1;
}

static int lib_lookup(const char* name, int* is_func, long* size) {
    uint32_t h = sym_hash_str(name);
    for (int i = 0; i < g_nlib; i++) {
        Lib* L = &g_lib[i];
        if (!L->hash_tab) continue;
        uint32_t mask = (uint32_t)(L->hash_cap - 1);
        uint32_t idx = h & mask;
        while (L->hash_tab[idx] >= 0) {
            Sym* s = &L->dynsym[L->hash_tab[idx]];
            if (strcmp(L->strs + s->st_name, name) == 0) {
                int t = s->st_info & 0xf;
                // STT_FUNC と STT_GNU_IFUNC(10): glibc の wcslen/strlen 等は IFUNC
                *is_func = (t == STT_FUNC || t == 10);
                *size = (long)s->st_size;
                return i;
            }
            idx = (idx + 1) & mask;
        }
    }
    return -1;
}
static const char* lib_paths[] = {
    "/lib/x86_64-linux-gnu/%s", "/usr/lib/x86_64-linux-gnu/%s",
    "/lib64/%s", "/usr/lib64/%s", "/lib/%s", "/usr/lib/%s",
};
// GNU ld スクリプト (libm.a など) を解釈して中の .a を読み込む
static int load_ld_script(const char* path) {
    size_t sz = 0;
    unsigned char* d = read_file(path, &sz);
    if (!d) return -1;
    if (sz < 2 || d[0] != '/' || d[1] != '*') { free(d); return -1; }
    int loaded = 0;
    char* txt = (char*)d;
    for (size_t i = 0; i + 1 < sz; i++) {
        if (txt[i] != '/' ) continue;
        size_t j = i;
        char buf[512];
        int n = 0;
        while (j < sz && n < 500 && txt[j] != ' ' && txt[j] != ')' && txt[j] != '\n' &&
               txt[j] != '\r' && txt[j] != '\t') buf[n++] = txt[j++];
        buf[n] = '\0';
        if (n > 3 && strstr(buf, ".a") && buf[0] == '/') {
            FILE* tf = fopen(buf, "rb");
            if (tf) {
                fclose(tf);
                if (load_archive(buf) == 0) loaded++;
            }
        }
        if (n > 0) i = j - 1;
    }
    free(d);
    return loaded > 0 ? 0 : -1;
}

static int load_named_library(const char* name) {
    char fname[256];
    // -static では明示指定のアーカイブと既定の共有ライブラリを使う。
    if (0 && g_prefer_static && strcmp(name, "c") != 0) {
        static const char* apaths[] = {
            "/usr/lib/x86_64-linux-gnu/lib%s.a", "/usr/lib/lib%s.a",
            "/usr/lib64/lib%s.a", "/lib/x86_64-linux-gnu/lib%s.a",
        };
        for (int i = 0; i < (int)(sizeof(apaths)/sizeof(apaths[0])); i++) {
            char path[512];
            snprintf(path, sizeof(path), apaths[i], name);
            FILE* f = fopen(path, "rb");
            if (!f) continue;
            fclose(f);
            if (load_archive(path) == 0) return 0;
            if (load_ld_script(path) == 0) return 0;
        }
    }
    static const char* vers[] = { "", ".6", ".1", ".0" };
    for (int v = 0; v < 4; v++) {
        if (v == 0) snprintf(fname, sizeof(fname), "lib%s.so", name);
        else snprintf(fname, sizeof(fname), "lib%s.so%s", name, vers[v]);
        for (int i = 0; i < (int)(sizeof(lib_paths)/sizeof(lib_paths[0])); i++) {
            char path[512];
            snprintf(path, sizeof(path), lib_paths[i], fname);
            if (load_library(path) >= 0) return 0;
        }
    }
    return -1;
}
void link_set_pie(int on) { g_pie = on; }
void link_set_shared(int on) { g_shared = on; }
void link_set_prefer_static(int on) { g_prefer_static = on; }
void link_set_win64(int on) { g_win64 = on; }
void link_set_default_libraries(void) {
    link_add_library("m");
    link_add_library("gcc_s");
}
int link_add_library(const char* name) {
    if (g_nextra < MAX_LIB) g_extra_libs[g_nextra++] = strdup(name);
    return 0;
}
static Gsym* sym_find(const char* name) {
    uint32_t mask = SYM_HASH_SZ - 1;
    uint32_t idx = sym_hash_str(name) & mask;
    while (g_sym_hash[idx] >= 0) {
        Gsym* g = &g_sym[g_sym_hash[idx]];
        if (strcmp(g->name, name) == 0) return g;
        idx = (idx + 1) & mask;
    }
    return NULL;
}
static Gsym* sym_get(const char* name) {
    uint32_t mask = SYM_HASH_SZ - 1;
    uint32_t idx = sym_hash_str(name) & mask;
    while (g_sym_hash[idx] >= 0) {
        Gsym* g = &g_sym[g_sym_hash[idx]];
        if (strcmp(g->name, name) == 0) return g;
        idx = (idx + 1) & mask;
    }
    if (g_nsym >= MAX_SYM) return NULL;
    int slot = g_nsym++;
    g_sym_hash[idx] = slot;
    Gsym* s = &g_sym[slot];
    memset(s, 0, sizeof(*s));
    snprintf(s->name, sizeof(s->name), "%s", name);
    s->lib = -1; s->plt = -1; s->copy_off = -1; s->got = -1;
    return s;
}
static uint64_t align_up(uint64_t v, uint64_t a) { if (a < 1) a = 1; return (v + a - 1) & ~(a - 1); }

static char* g_dynstr; static int g_dynstr_len, g_dynstr_cap;
static int dynstr_add(const char* s) {
    int off = g_dynstr_len;
    int n = (int)strlen(s) + 1;
    if (g_dynstr_len + n > g_dynstr_cap) {
        g_dynstr_cap = g_dynstr_cap ? g_dynstr_cap * 2 : 1024;
        while (g_dynstr_cap < g_dynstr_len + n) g_dynstr_cap *= 2;
        g_dynstr = xrealloc(g_dynstr, (size_t)g_dynstr_cap);
    }
    memcpy(g_dynstr + g_dynstr_len, s, (size_t)n);
    g_dynstr_len += n;
    return off;
}

static int is_kernel32_sym(const char* name) {
    static const char* const k32[] = {
        "ExitProcess", "GetCommandLineA", "GetStdHandle", "WriteFile", "ReadFile",
        "CloseHandle", "CreateFileA", "GetLastError", "Sleep", "GetTickCount",
        "GetTickCount64", "QueryPerformanceCounter", "QueryPerformanceFrequency",
        "VirtualAlloc", "VirtualFree", "LoadLibraryA", "GetProcAddress",
        "FreeLibrary", "GetModuleHandleA", "GetEnvironmentVariableA",
        "SetEnvironmentVariableA", "GetCurrentProcessId", "CreateProcessA",
        "WaitForSingleObject", "GetExitCodeProcess", NULL
    };
    for (int i = 0; k32[i]; i++) if (strcmp(name, k32[i]) == 0) return 1;
    return 0;
}

static void w16(unsigned char* p, uint16_t v) { memcpy(p, &v, 2); }
static void w32(unsigned char* p, uint32_t v) { memcpy(p, &v, 4); }
static void w64(unsigned char* p, uint64_t v) { memcpy(p, &v, 8); }

static const char* pe_import_name(const char* name) {
    if (strcmp(name, "snprintf") == 0) return "_snprintf";
    if (strcmp(name, "vsnprintf") == 0) return "_vsnprintf";
    if (strcmp(name, "hypot") == 0) return "_hypot";
    if (strcmp(name, "strtok_r") == 0) return "strtok_s";
    if (strcmp(name, "__isoc23_sscanf") == 0) return "sscanf";
    if (strcmp(name, "__isoc23_strtol") == 0) return "strtol";
    if (strcmp(name, "__isoc23_strtoul") == 0) return "strtoul";
    if (strcmp(name, "__isoc23_strtoll") == 0) return "strtoll";
    if (strcmp(name, "__isoc23_strtoull") == 0) return "strtoull";
    return name;
}

static int link_pe_executable(char** objs, int n_objs, const char* out_path) {
    g_nobj = 0; g_nsym = 0;
    memset(g_sym_hash, -1, sizeof(g_sym_hash));
    g_nlgot = 0;
    if (n_objs > MAX_OBJ) { diag_error(0, 0, "too many object files"); return 1; }
    for (int i = 0; i < n_objs; i++) {
        if (load_object(objs[i], &g_obj[g_nobj]) != 0) return 1;
        g_nobj++;
    }

    long t = 0, r = 0, d = 0, b = 0;
    for (int oi = 0; oi < g_nobj; oi++) {
        Obj* o = &g_obj[oi];
        long at = o->align_text > 0 ? o->align_text : 16;
        long ar = o->align_rodata > 0 ? o->align_rodata : 16;
        long ad = o->align_data > 0 ? o->align_data : 16;
        long ab = o->align_bss > 0 ? o->align_bss : 16;
        t = (long)align_up((uint64_t)t, (uint64_t)at); o->out_text = t; t += o->size_text;
        r = (long)align_up((uint64_t)r, (uint64_t)ar); o->out_rodata = r; r += o->size_rodata;
        d = (long)align_up((uint64_t)d, (uint64_t)ad); o->out_data = d; d += o->size_data;
        b = (long)align_up((uint64_t)b, (uint64_t)ab); o->out_bss = b; b += o->size_bss;
    }
    long text_body_size = t, rodata_size = r, data_size = d, bss_size = b;

    for (int oi = 0; oi < g_nobj; oi++) {
        Obj* o = &g_obj[oi];
        for (int k = 1; k < o->nsyms; k++) {
            Sym* s = &o->syms[k];
            int bind = s->st_info >> 4;
            if (bind != STB_GLOBAL && bind != STB_WEAK) continue;
            if (s->st_shndx == SHN_UNDEF || s->st_shndx >= o->nsh) continue;
            Gsym* g = sym_get(o->strtab + s->st_name);
            if (!g || g->defined) continue;
            const char* sn = o->shstr + o->sh[s->st_shndx].sh_name;
            int sec = SEC_RODATA; long base = o->out_rodata;
            if (strcmp(sn, ".text") == 0) { sec = SEC_TEXT; base = o->out_text; }
            else if (strcmp(sn, ".rodata") == 0) { sec = SEC_RODATA; base = o->out_rodata; }
            else if (strcmp(sn, ".data") == 0) { sec = SEC_DATA; base = o->out_data; }
            else if (strcmp(sn, ".bss") == 0) { sec = SEC_BSS; base = o->out_bss; }
            g->defined = 1;
            g->sec = sec;
            g->sec_off = base + (long)s->st_value;
            g->is_func = (s->st_info & 0xf) == STT_FUNC;
            g->size = (long)s->st_size;
        }
    }

    // Ensure startup imports exist
    Gsym* g_getmain = sym_get("__getmainargs");
    Gsym* g_exitproc = sym_get("ExitProcess");
    if (g_getmain && !g_getmain->defined) g_getmain->lib = 1;   // msvcrt.dll
    if (g_exitproc && !g_exitproc->defined) g_exitproc->lib = 0; // kernel32.dll

    for (int oi = 0; oi < g_nobj; oi++) {
        Obj* o = &g_obj[oi];
        for (int si = 1; si < o->nsh; si++) {
            Shdr* rs = &o->sh[si];
            if (rs->sh_type != SHT_RELA) continue;
            Rela* rl = rp(o->data, o->size, (size_t)rs->sh_offset, (size_t)rs->sh_size);
            if (!rl) continue;
            int n = (int)(rs->sh_size / sizeof(Rela));
            for (int k = 0; k < n; k++) {
                int symi = (int)(rl[k].r_info >> 32);
                int type = (int)(rl[k].r_info & 0xffffffff);
                if (symi <= 0 || symi >= o->nsyms) continue;
                Sym* ls = &o->syms[symi];
                int bind = ls->st_info >> 4;
                if (ls->st_shndx == SHN_UNDEF && (bind == STB_GLOBAL || bind == STB_WEAK)) {
                    Gsym* g = sym_get(o->strtab + ls->st_name);
                    if (g && !g->defined && g->lib < 0)
                        g->lib = is_kernel32_sym(g->name) ? 0 : 1;
                } else if (type == R_X86_64_GOTPCREL) {
                    Gsym* g = sym_find(o->strtab + ls->st_name);
                    if (g && g->defined) { if (g->got < 0) g->got = 0; }
                    else if (g_nlgot < 4096) {
                        g_lgot[g_nlgot].obj = oi; g_lgot[g_nlgot].sym = symi; g_lgot[g_nlgot].slot = -1; g_nlgot++;
                    }
                }
            }
        }
    }

    int nk32 = 0, nmsv = 0, ngot = 0;
    for (int i = 0; i < g_nsym; i++) {
        Gsym* g = &g_sym[i];
        if (!g->defined && g->lib == 0) g->plt = nk32++;
        else if (!g->defined && g->lib == 1) g->plt = nmsv++;
        else if (g->defined && g->got >= 0) g->got = ngot++;
    }
    for (int i = 0; i < g_nlgot; i++) g_lgot[i].slot = ngot++;
    int nimp = nk32 + nmsv;

    // Layout:
    // .text: [0..192) _start | [192..192+text_body_size) code | [stub_off..) jmp *IAT stubs (8B each)
    long start_size = 192;
    long text_code_off = start_size;
    long stub_off = (long)align_up((uint64_t)(text_code_off + text_body_size), 16);
    long text_vsize = stub_off + nimp * 8;
    long text_fsize = (long)align_up((uint64_t)text_vsize, 0x200);

    uint64_t ImageBase = 0x400000ULL;
    uint32_t text_rva = 0x1000;
    uint32_t rdata_rva = (uint32_t)align_up((uint64_t)text_rva + (uint64_t)text_vsize, 0x1000);

    // .rdata: rodata | got (ngot*8) | ImportDir (3*20) | ILT_k32 | ILT_msv | IAT_k32 | IAT_msv | HintNames + DLL names
    long rodata_off = 0;
    long got_off = (long)align_up((uint64_t)rodata_size, 8);
    long idata_off = (long)align_up((uint64_t)(got_off + ngot * 8), 8);
    int ndlls = (nk32 > 0 ? 1 : 0) + (nmsv > 0 ? 1 : 0);
    long idt_off = idata_off;
    long ilt_k32_off = idt_off + (ndlls + 1) * 20;
    long ilt_msv_off = ilt_k32_off + (nk32 > 0 ? (nk32 + 1) * 8 : 0);
    long iat_k32_off = ilt_msv_off + (nmsv > 0 ? (nmsv + 1) * 8 : 0);
    long iat_msv_off = iat_k32_off + (nk32 > 0 ? (nk32 + 1) * 8 : 0);
    long names_off = iat_msv_off + (nmsv > 0 ? (nmsv + 1) * 8 : 0);

    // Precompute hint/name sizes
    long names_cur = names_off;
    long dll_k32_off = names_cur; if (nk32 > 0) names_cur += 14; // "kernel32.dll\0" + pad
    long dll_msv_off = names_cur; if (nmsv > 0) names_cur += 12; // "msvcrt.dll\0" + pad
    long* sym_hn_off = xcalloc((size_t)(g_nsym > 0 ? g_nsym : 1), sizeof(long));
    for (int i = 0; i < g_nsym; i++) {
        Gsym* g = &g_sym[i];
        if (g->defined || g->lib < 0) continue;
        const char* imp_name = pe_import_name(g->name);
        sym_hn_off[i] = names_cur;
        long sz = 2 + (long)strlen(imp_name) + 1;
        names_cur += (sz + 1) & ~1L;
    }
    long rdata_vsize = names_cur;
    long rdata_fsize = (long)align_up((uint64_t)rdata_vsize, 0x200);

    uint32_t data_rva = (uint32_t)align_up((uint64_t)rdata_rva + (uint64_t)rdata_vsize, 0x1000);
    long data_off = 0;
    long bss_off = (long)align_up((uint64_t)data_size, 16);
    long data_vsize = bss_off + bss_size;
    if (data_vsize == 0) data_vsize = 16;
    long data_fsize = (long)align_up((uint64_t)data_size, 0x200);
    uint32_t size_of_image = (uint32_t)align_up((uint64_t)data_rva + (uint64_t)data_vsize, 0x1000);

    // Assign virtual addresses to defined symbols
    for (int i = 0; i < g_nsym; i++) {
        Gsym* g = &g_sym[i];
        if (!g->defined) continue;
        switch (g->sec) {
        case SEC_TEXT:   g->vaddr = ImageBase + text_rva + (uint64_t)(text_code_off + g->sec_off); break;
        case SEC_RODATA: g->vaddr = ImageBase + rdata_rva + (uint64_t)(rodata_off + g->sec_off); break;
        case SEC_DATA:   g->vaddr = ImageBase + data_rva + (uint64_t)(data_off + g->sec_off); break;
        case SEC_BSS:    g->vaddr = ImageBase + data_rva + (uint64_t)(bss_off + g->sec_off); break;
        default:         g->vaddr = ImageBase + rdata_rva + (uint64_t)(rodata_off + g->sec_off); break;
        }
    }

    // Assign stub & IAT RVAs for imports
    // Map lib=0 (k32) slots [0..nk32), lib=1 (msv) slots [nk32..nk32+nmsv)
    uint64_t* sym_stub_va = xcalloc((size_t)(g_nsym > 0 ? g_nsym : 1), sizeof(uint64_t));
    uint64_t* sym_iat_va  = xcalloc((size_t)(g_nsym > 0 ? g_nsym : 1), sizeof(uint64_t));
    for (int i = 0; i < g_nsym; i++) {
        Gsym* g = &g_sym[i];
        if (g->defined || g->lib < 0) continue;
        int stub_idx = (g->lib == 0) ? g->plt : (nk32 + g->plt);
        long iat_off = (g->lib == 0) ? (iat_k32_off + g->plt * 8) : (iat_msv_off + g->plt * 8);
        sym_stub_va[i] = ImageBase + text_rva + (uint64_t)(stub_off + stub_idx * 8);
        sym_iat_va[i]  = ImageBase + rdata_rva + (uint64_t)iat_off;
    }

    unsigned char* sec_text = xcalloc((size_t)text_fsize, 1);
    unsigned char* sec_rdata = xcalloc((size_t)rdata_fsize, 1);
    unsigned char* sec_data = xcalloc((size_t)(data_fsize > 0 ? data_fsize : 16), 1);

    for (int oi = 0; oi < g_nobj; oi++) {
        Obj* o = &g_obj[oi];
        for (int si = 1; si < o->nsh; si++) {
            Shdr* sc = &o->sh[si];
            if (sc->sh_type != SHT_PROGBITS || !(sc->sh_flags & SHF_ALLOC)) continue;
            const char* nm = o->shstr + sc->sh_name;
            if (strcmp(nm, ".text") == 0) memcpy(sec_text + text_code_off + o->out_text, o->data + sc->sh_offset, (size_t)sc->sh_size);
            else if (strcmp(nm, ".rodata") == 0) memcpy(sec_rdata + rodata_off + o->out_rodata, o->data + sc->sh_offset, (size_t)sc->sh_size);
            else if (strcmp(nm, ".data") == 0) memcpy(sec_data + data_off + o->out_data, o->data + sc->sh_offset, (size_t)sc->sh_size);
        }
    }

    // Build import stubs in .text
    for (int i = 0; i < g_nsym; i++) {
        Gsym* g = &g_sym[i];
        if (g->defined || g->lib < 0) continue;
        int stub_idx = (g->lib == 0) ? g->plt : (nk32 + g->plt);
        unsigned char* p = sec_text + stub_off + stub_idx * 8;
        p[0] = 0xFF; p[1] = 0x25;
        int32_t rel = (int32_t)((int64_t)sym_iat_va[i] - (int64_t)(sym_stub_va[i] + 6));
        memcpy(p + 2, &rel, 4);
        p[6] = 0x90; p[7] = 0x90;
    }

    // Build _start in .text[0..96)
    {
        Gsym* gm = sym_find("main");
        if (!gm || !gm->defined) {
            diag_error(0, 0, "no 'main' function defined");
            free(sec_text); free(sec_rdata); free(sec_data); free(sym_hn_off); free(sym_stub_va); free(sym_iat_va);
            return 1;
        }
        unsigned char* p = sec_text;
        int k = 0;
        p[k++] = 0x48; p[k++] = 0x83; p[k++] = 0xEC; p[k++] = 0x48;                   // subq $72, %rsp
        p[k++] = 0x48; p[k++] = 0x8D; p[k++] = 0x4C; p[k++] = 0x24; p[k++] = 0x28;    // leaq 40(%rsp), %rcx
        p[k++] = 0x48; p[k++] = 0x8D; p[k++] = 0x54; p[k++] = 0x24; p[k++] = 0x30;    // leaq 48(%rsp), %rdx
        p[k++] = 0x4C; p[k++] = 0x8D; p[k++] = 0x44; p[k++] = 0x24; p[k++] = 0x38;    // leaq 56(%rsp), %r8
        p[k++] = 0x45; p[k++] = 0x31; p[k++] = 0xC9;                                  // xorl %r9d, %r9d
        p[k++] = 0x48; p[k++] = 0x8D; p[k++] = 0x44; p[k++] = 0x24; p[k++] = 0x40;    // leaq 64(%rsp), %rax
        p[k++] = 0x48; p[k++] = 0x89; p[k++] = 0x44; p[k++] = 0x24; p[k++] = 0x20;    // movq %rax, 32(%rsp)
        p[k++] = 0xC7; p[k++] = 0x44; p[k++] = 0x24; p[k++] = 0x40;                   // movl $0, 64(%rsp)
        p[k++] = 0x00; p[k++] = 0x00; p[k++] = 0x00; p[k++] = 0x00;
        int getmain_idx = (int)(g_getmain - g_sym);
        p[k++] = 0xE8;                                                                // call __getmainargs
        int32_t r1 = (int32_t)((int64_t)sym_stub_va[getmain_idx] - (int64_t)(ImageBase + text_rva + (uint64_t)k + 4));
        memcpy(p + k, &r1, 4); k += 4;
        // Run __cek_init_array if present
        Gsym* ia = sym_find("__cek_init_array_start");
        Gsym* ib = sym_find("__cek_init_array_end");
        if (ia && ib && ia->defined && ib->defined && ib->vaddr > ia->vaddr) {
            p[k++] = 0x48; p[k++] = 0xBB; w64(p + k, ia->vaddr); k += 8;              // movabsq $ia, %rbx
            p[k++] = 0x49; p[k++] = 0xBC; w64(p + k, ib->vaddr); k += 8;              // movabsq $ib, %r12
            int l_top = k;
            p[k++] = 0x4C; p[k++] = 0x39; p[k++] = 0xE3;                              // cmpq %r12, %rbx
            p[k++] = 0x73; p[k++] = 0x08;                                             // jae +8
            p[k++] = 0xFF; p[k++] = 0x13;                                             // callq *(%rbx)
            p[k++] = 0x48; p[k++] = 0x83; p[k++] = 0xC3; p[k++] = 0x08;               // addq $8, %rbx
            p[k++] = 0xEB; { int8_t jrel = (int8_t)(l_top - (k + 1)); p[k++] = (unsigned char)jrel; } // jmp l_top
        }
        p[k++] = 0x8B; p[k++] = 0x4C; p[k++] = 0x24; p[k++] = 0x28;                   // movl 40(%rsp), %ecx
        p[k++] = 0x48; p[k++] = 0x8B; p[k++] = 0x54; p[k++] = 0x24; p[k++] = 0x30;    // movq 48(%rsp), %rdx
        p[k++] = 0x4C; p[k++] = 0x8B; p[k++] = 0x44; p[k++] = 0x24; p[k++] = 0x38;    // movq 56(%rsp), %r8
        p[k++] = 0xE8;                                                                // call main
        int32_t r2 = (int32_t)((int64_t)gm->vaddr - (int64_t)(ImageBase + text_rva + (uint64_t)k + 4));
        memcpy(p + k, &r2, 4); k += 4;
        p[k++] = 0x41; p[k++] = 0x89; p[k++] = 0xC5;                                  // movl %eax, %r13d
        // Run __cek_fini_array if present
        Gsym* fa = sym_find("__cek_fini_array_start");
        Gsym* fb = sym_find("__cek_fini_array_end");
        if (fa && fb && fa->defined && fb->defined && fb->vaddr > fa->vaddr) {
            p[k++] = 0x48; p[k++] = 0xBB; w64(p + k, fa->vaddr); k += 8;              // movabsq $fa, %rbx
            p[k++] = 0x49; p[k++] = 0xBC; w64(p + k, fb->vaddr); k += 8;              // movabsq $fb, %r12
            int l_top = k;
            p[k++] = 0x4C; p[k++] = 0x39; p[k++] = 0xE3;                              // cmpq %r12, %rbx
            p[k++] = 0x73; p[k++] = 0x08;                                             // jae +8
            p[k++] = 0xFF; p[k++] = 0x13;                                             // callq *(%rbx)
            p[k++] = 0x48; p[k++] = 0x83; p[k++] = 0xC3; p[k++] = 0x08;               // addq $8, %rbx
            p[k++] = 0xEB; { int8_t jrel = (int8_t)(l_top - (k + 1)); p[k++] = (unsigned char)jrel; } // jmp l_top
        }
        p[k++] = 0x44; p[k++] = 0x89; p[k++] = 0xE9;                                  // movl %r13d, %ecx
        int exit_idx = (int)(g_exitproc - g_sym);
        p[k++] = 0xE8;                                                                // call ExitProcess
        int32_t r3 = (int32_t)((int64_t)sym_stub_va[exit_idx] - (int64_t)(ImageBase + text_rva + (uint64_t)k + 4));
        memcpy(p + k, &r3, 4); k += 4;
        p[k++] = 0xF4;                                                                // hlt
    }

    // Build .rdata Import Directory, ILT, IAT, Hint/Names, DLL names
    {
        int didx = 0;
        if (nk32 > 0) {
            memcpy(sec_rdata + dll_k32_off, "kernel32.dll", 13);
            unsigned char* idt = sec_rdata + idt_off + didx * 20;
            w32(idt + 0,  rdata_rva + (uint32_t)ilt_k32_off);
            w32(idt + 12, rdata_rva + (uint32_t)dll_k32_off);
            w32(idt + 16, rdata_rva + (uint32_t)iat_k32_off);
            didx++;
        }
        if (nmsv > 0) {
            memcpy(sec_rdata + dll_msv_off, "msvcrt.dll", 11);
            unsigned char* idt = sec_rdata + idt_off + didx * 20;
            w32(idt + 0,  rdata_rva + (uint32_t)ilt_msv_off);
            w32(idt + 12, rdata_rva + (uint32_t)dll_msv_off);
            w32(idt + 16, rdata_rva + (uint32_t)iat_msv_off);
            didx++;
        }
        for (int i = 0; i < g_nsym; i++) {
            Gsym* g = &g_sym[i];
            if (g->defined || g->lib < 0) continue;
            const char* imp_name = pe_import_name(g->name);
            long hn = sym_hn_off[i];
            w16(sec_rdata + hn, 0);
            memcpy(sec_rdata + hn + 2, imp_name, strlen(imp_name) + 1);
            uint64_t hn_rva = rdata_rva + (uint64_t)hn;
            long ilt_e = (g->lib == 0) ? (ilt_k32_off + g->plt * 8) : (ilt_msv_off + g->plt * 8);
            long iat_e = (g->lib == 0) ? (iat_k32_off + g->plt * 8) : (iat_msv_off + g->plt * 8);
            w64(sec_rdata + ilt_e, hn_rva);
            w64(sec_rdata + iat_e, hn_rva);
        }
        // Populate GOT entries if any
        for (int i = 0; i < g_nsym; i++)
            if (g_sym[i].defined && g_sym[i].got >= 0)
                w64(sec_rdata + got_off + g_sym[i].got * 8, g_sym[i].vaddr);
        for (int i = 0; i < g_nlgot; i++) {
            Obj* o = &g_obj[g_lgot[i].obj];
            Sym* ls = &o->syms[g_lgot[i].sym];
            const char* sn = o->shstr + o->sh[ls->st_shndx].sh_name;
            uint64_t va = ImageBase + rdata_rva + (uint64_t)rodata_off;
            if (strcmp(sn, ".text") == 0) va = ImageBase + text_rva + (uint64_t)(text_code_off + o->out_text + (long)ls->st_value);
            else if (strcmp(sn, ".rodata") == 0) va = ImageBase + rdata_rva + (uint64_t)(rodata_off + o->out_rodata + (long)ls->st_value);
            else if (strcmp(sn, ".data") == 0) va = ImageBase + data_rva + (uint64_t)(data_off + o->out_data + (long)ls->st_value);
            else if (strcmp(sn, ".bss") == 0) va = ImageBase + data_rva + (uint64_t)(bss_off + o->out_bss + (long)ls->st_value);
            w64(sec_rdata + got_off + g_lgot[i].slot * 8, va);
        }
    }

    // Apply relocations
    for (int oi = 0; oi < g_nobj; oi++) {
        Obj* o = &g_obj[oi];
        for (int si = 1; si < o->nsh; si++) {
            Shdr* rs = &o->sh[si];
            if (rs->sh_type != SHT_RELA) continue;
            Rela* rl = rp(o->data, o->size, (size_t)rs->sh_offset, (size_t)rs->sh_size);
            if (!rl) continue;
            const char* tname = o->shstr + o->sh[rs->sh_info].sh_name;
            unsigned char* buf; long base_off; uint64_t base_va;
            if (strcmp(tname, ".text") == 0) { buf = sec_text; base_off = text_code_off + o->out_text; base_va = ImageBase + text_rva + (uint64_t)base_off; }
            else if (strcmp(tname, ".rodata") == 0) { buf = sec_rdata; base_off = rodata_off + o->out_rodata; base_va = ImageBase + rdata_rva + (uint64_t)base_off; }
            else if (strcmp(tname, ".data") == 0) { buf = sec_data; base_off = data_off + o->out_data; base_va = ImageBase + data_rva + (uint64_t)base_off; }
            else continue;
            int n = (int)(rs->sh_size / sizeof(Rela));
            for (int k = 0; k < n; k++) {
                int symi = (int)(rl[k].r_info >> 32);
                int type = (int)(rl[k].r_info & 0xffffffff);
                const char* nm = o->strtab + o->syms[symi].st_name;
                Gsym* g = sym_find(nm);
                long where = (long)rl[k].r_offset;
                uint64_t P = base_va + (uint64_t)where;
                int64_t A = rl[k].r_addend;
                uint64_t S = 0;
                if (g && !g->defined && g->lib >= 0) {
                    int idx = (int)(g - g_sym);
                    if (type == R_X86_64_GOTPCREL) S = sym_iat_va[idx];
                    else S = sym_stub_va[idx];
                } else if (type == R_X86_64_GOTPCREL && g && g->defined && g->got >= 0) {
                    S = ImageBase + rdata_rva + (uint64_t)(got_off + g->got * 8);
                } else if (type == R_X86_64_GOTPCREL) {
                    int slot = -1;
                    for (int q = 0; q < g_nlgot; q++)
                        if (g_lgot[q].obj == oi && g_lgot[q].sym == symi) { slot = g_lgot[q].slot; break; }
                    if (slot < 0) { diag_error(0, 0, "cannot resolve PE GOT '%s'", nm); continue; }
                    S = ImageBase + rdata_rva + (uint64_t)(got_off + slot * 8);
                } else if (g && g->defined) {
                    S = g->vaddr;
                } else {
                    Sym* ls = &o->syms[symi];
                    if (ls->st_shndx == SHN_UNDEF || ls->st_shndx >= o->nsh) {
                        diag_error(0, 0, "undefined reference to '%s'", nm);
                        continue;
                    }
                    const char* sn = o->shstr + o->sh[ls->st_shndx].sh_name;
                    if (strcmp(sn, ".text") == 0) S = ImageBase + text_rva + (uint64_t)(text_code_off + o->out_text + (long)ls->st_value);
                    else if (strcmp(sn, ".rodata") == 0) S = ImageBase + rdata_rva + (uint64_t)(rodata_off + o->out_rodata + (long)ls->st_value);
                    else if (strcmp(sn, ".data") == 0) S = ImageBase + data_rva + (uint64_t)(data_off + o->out_data + (long)ls->st_value);
                    else if (strcmp(sn, ".bss") == 0) S = ImageBase + data_rva + (uint64_t)(bss_off + o->out_bss + (long)ls->st_value);
                    else S = ImageBase + rdata_rva + (uint64_t)(rodata_off + o->out_rodata + (long)ls->st_value);
                }
                unsigned char* p = buf + base_off + where;
                if (type == R_X86_64_64) { uint64_t v = S + (uint64_t)A; memcpy(p, &v, 8); }
                else if (type == R_X86_64_PC32 || type == R_X86_64_PLT32 || type == R_X86_64_GOTPCREL) {
                    int32_t v32 = (int32_t)((int64_t)(S + (uint64_t)A) - (int64_t)P);
                    memcpy(p, &v32, 4);
                } else if (type == R_X86_64_32S) {
                    uint32_t v = (uint32_t)(S + (uint64_t)A);
                    memcpy(p, &v, 4);
                }
            }
        }
    }
    if (diag_errors()) {
        free(sec_text); free(sec_rdata); free(sec_data); free(sym_hn_off); free(sym_stub_va); free(sym_iat_va);
        return 1;
    }

    // Build 512-byte PE32+ headers
    unsigned char hdr[512];
    memset(hdr, 0, sizeof(hdr));
    w16(hdr + 0, 0x5A4D);        // MZ
    w32(hdr + 0x3C, 0x80);       // e_lfanew
    memcpy(hdr + 0x80, "PE\0\0", 4);
    unsigned char* coff = hdr + 0x84;
    w16(coff + 0,  0x8664);      // AMD64
    w16(coff + 2,  3);           // NumberOfSections (.text, .rdata, .data)
    w16(coff + 16, 240);         // SizeOfOptionalHeader
    w16(coff + 18, 0x0023);      // RELOCS_STRIPPED | EXECUTABLE_IMAGE | LARGE_ADDRESS_AWARE

    unsigned char* opt = coff + 20;
    w16(opt + 0,   0x020B);      // PE32+
    opt[2] = 1;                  // MajorLinkerVersion
    w32(opt + 4,   (uint32_t)text_fsize);
    w32(opt + 8,   (uint32_t)(rdata_fsize + data_fsize));
    w32(opt + 16,  text_rva);    // AddressOfEntryPoint
    w32(opt + 20,  text_rva);    // BaseOfCode
    w64(opt + 24,  ImageBase);
    w32(opt + 32,  0x1000);      // SectionAlignment
    w32(opt + 36,  0x200);       // FileAlignment
    w16(opt + 40,  6);           // MajorOperatingSystemVersion
    w16(opt + 48,  6);           // MajorSubsystemVersion
    w32(opt + 56,  size_of_image);
    w32(opt + 60,  0x200);       // SizeOfHeaders
    w16(opt + 68,  3);           // Subsystem: WINDOWS_CUI
    w64(opt + 72,  0x100000);    // SizeOfStackReserve
    w64(opt + 80,  0x10000);     // SizeOfStackCommit
    w64(opt + 88,  0x100000);    // SizeOfHeapReserve
    w64(opt + 96,  0x1000);      // SizeOfHeapCommit
    w32(opt + 108, 16);          // NumberOfRvaAndSizes
    // DataDirectory[1]: Import Table
    w32(opt + 112 + 1 * 8,     rdata_rva + (uint32_t)idt_off);
    w32(opt + 112 + 1 * 8 + 4, (uint32_t)((ndlls + 1) * 20));
    // DataDirectory[12]: IAT
    w32(opt + 112 + 12 * 8,     rdata_rva + (uint32_t)iat_k32_off);
    w32(opt + 112 + 12 * 8 + 4, (uint32_t)(names_off - iat_k32_off));

    unsigned char* sh = opt + 240; // at 0x188
    uint32_t text_foff = 0x200;
    uint32_t rdata_foff = text_foff + (uint32_t)text_fsize;
    uint32_t data_foff = rdata_foff + (uint32_t)rdata_fsize;

    memcpy(sh + 0, ".text\0\0\0", 8);
    w32(sh + 8,  (uint32_t)text_vsize); w32(sh + 12, text_rva);
    w32(sh + 16, (uint32_t)text_fsize); w32(sh + 20, text_foff);
    w32(sh + 36, 0x60000020);
    sh += 40;

    memcpy(sh + 0, ".rdata\0\0", 8);
    w32(sh + 8,  (uint32_t)rdata_vsize); w32(sh + 12, rdata_rva);
    w32(sh + 16, (uint32_t)rdata_fsize); w32(sh + 20, rdata_foff);
    w32(sh + 36, 0x40000040);
    sh += 40;

    memcpy(sh + 0, ".data\0\0\0", 8);
    w32(sh + 8,  (uint32_t)data_vsize); w32(sh + 12, data_rva);
    w32(sh + 16, (uint32_t)data_fsize); w32(sh + 20, data_foff);
    w32(sh + 36, 0xC0000040);

    FILE* f = fopen(out_path, "wb");
    if (!f) {
        diag_error(0, 0, "cannot open '%s'", out_path);
        free(sec_text); free(sec_rdata); free(sec_data); free(sym_hn_off); free(sym_stub_va); free(sym_iat_va);
        return 1;
    }
    fwrite(hdr, 1, sizeof(hdr), f);
    fwrite(sec_text, 1, (size_t)text_fsize, f);
    fwrite(sec_rdata, 1, (size_t)rdata_fsize, f);
    if (data_fsize > 0) fwrite(sec_data, 1, (size_t)data_fsize, f);
    fclose(f);
    chmod(out_path, 0755);
    free(sec_text); free(sec_rdata); free(sec_data); free(sym_hn_off); free(sym_stub_va); free(sym_iat_va);
    return 0;
}

static int g_preloaded_objs;
static int g_preloaded_defaults;

int link_preload_begin(int n_objs) {
    if (g_win64 || n_objs <= 0 || n_objs > MAX_OBJ) return 0;
    g_nobj = n_objs;
    memset(g_obj, 0, sizeof(Obj) * (size_t)n_objs);
    g_nlib = 0;
    load_named_library("c");
    load_named_library("m");
    load_named_library("gcc_s");
    g_preloaded_objs = n_objs;
    g_preloaded_defaults = 1;
    return 1;
}

int link_preload_object_at(int idx, const char* path) {
    if (!g_preloaded_objs || idx < 0 || idx >= g_preloaded_objs) return 0;
    return load_object(path, &g_obj[idx]);
}

void link_preload_abort(void) {
    if (!g_preloaded_objs) return;
    for (int i = 0; i < g_preloaded_objs; i++) free(g_obj[i].data);
    g_nobj = 0;
    g_preloaded_objs = 0;
    g_preloaded_defaults = 0;
}

int link_executable(char** objs, int n_objs, const char* out_path) {
    if (g_win64) return link_pe_executable(objs, n_objs, out_path);
    int shared = g_shared;   // 0: 実行ファイル / 1: 共有ライブラリ
    int preloaded = g_preloaded_objs;
    int preloaded_defaults = g_preloaded_defaults;
    g_preloaded_objs = 0;
    g_preloaded_defaults = 0;
    g_nsym = 0;
    if (!preloaded) { g_nobj = 0; g_nlib = 0; }
    memset(g_sym_hash, -1, sizeof(g_sym_hash));
    g_dynstr_len = 0; g_dynstr_cap = 0; g_dynstr = NULL;
    g_nlgot = 0;
    if (n_objs > MAX_OBJ) { diag_error(0, 0, "too many object files"); return 1; }
    for (int i = preloaded; i < n_objs; i++) {
        int et = -1;
        {
            FILE* f = fopen(objs[i], "rb");
            if (f) {
                unsigned char h[18];
                size_t got = fread(h, 1, 18, f);
                if (got >= 8 && memcmp(h, "!<arch>\n", 8) == 0) et = -2;
                else if (got == 18 && memcmp(h, "\177ELF", 4) == 0) et = h[16] | (h[17] << 8);
                fclose(f);
            }
        }
        if (et == -2) {   // .a アーカイブ
            if (load_archive(objs[i]) != 0) {
                diag_error(0, 0, "cannot read archive '%s'", objs[i]);
                return 1;
            }
            continue;
        }
        if (et == 3) {   // ET_DYN = 共有ライブラリ
            g_have_dynlib = 1;
            if (load_library(objs[i]) < 0) {
                diag_error(0, 0, "cannot load shared library '%s'", objs[i]);
                return 1;
            }
            continue;
        }
        if (load_object(objs[i], &g_obj[g_nobj]) != 0) return 1;
        g_nobj++;
    }
    if (!preloaded) load_named_library("c");
    for (int i = 0; i < g_nextra; i++) {
        if (preloaded_defaults &&
            (strcmp(g_extra_libs[i], "m") == 0 || strcmp(g_extra_libs[i], "gcc_s") == 0))
            continue;
        load_named_library(g_extra_libs[i]);
    }

    // アーカイブからの取り込み (未定義シンボルを満たすメンバーだけ)
    if (g_narch > 0) {
        for (int pass = 0; pass < 32; pass++) {
            int changed = 0;
            for (int oi = 0; oi < g_nobj; oi++) {
                Obj* o = &g_obj[oi];
                for (int k = 1; k < o->nsyms; k++) {
                    Sym* s = &o->syms[k];
                    if (s->st_shndx != SHN_UNDEF) continue;
                    int bind = s->st_info >> 4;
                    if (bind != STB_GLOBAL && bind != STB_WEAK) continue;
                    const char* nm = o->strtab + s->st_name;
                    Gsym* ex = sym_find(nm);
                    if (ex && ex->defined) continue;
                    if (archive_pull(nm)) changed = 1;
                }
            }
            if (!changed) break;
        }
    }

    long t = 0, r = 0, d = 0, b = 0;
    long max_at = 16, max_ar = 16, max_ad = 16, max_ab = 16;
    for (int oi = 0; oi < g_nobj; oi++) {
        Obj* o = &g_obj[oi];
        long at = o->align_text > 0 ? o->align_text : 1;
        long ar = o->align_rodata > 0 ? o->align_rodata : 1;
        long ad = o->align_data > 0 ? o->align_data : 1;
        long ab = o->align_bss > 0 ? o->align_bss : 1;
        if (at > max_at) max_at = at;
        if (ar > max_ar) max_ar = ar;
        if (ad > max_ad) max_ad = ad;
        if (ab > max_ab) max_ab = ab;
        long atd = o->align_tdata > 0 ? o->align_tdata : 1;
        long atb = o->align_tbss > 0 ? o->align_tbss : 1;
        long td = 0, tb = 0;
        (void)atd; (void)atb; (void)td; (void)tb;
        t = (long)align_up((uint64_t)t, (uint64_t)at); o->out_text = t; t += o->size_text;
        r = (long)align_up((uint64_t)r, (uint64_t)ar); o->out_rodata = r; r += o->size_rodata;
        d = (long)align_up((uint64_t)d, (uint64_t)ad); o->out_data = d; d += o->size_data;
        b = (long)align_up((uint64_t)b, (uint64_t)ab); o->out_bss = b; b += o->size_bss;
    }
    long text_size = t, rodata_size = r, data_size = d, bss_size = b;
    long td_size = 0, tb_size = 0, max_atd = 1, max_atb = 1;
    for (int oi = 0; oi < g_nobj; oi++) {
        Obj* o = &g_obj[oi];
        long atd = o->align_tdata > 0 ? o->align_tdata : 1;
        long atb = o->align_tbss > 0 ? o->align_tbss : 1;
        if (atd > max_atd) max_atd = atd;
        if (atb > max_atb) max_atb = atb;
        td_size = (long)align_up((uint64_t)td_size, (uint64_t)atd); o->out_tdata = td_size; td_size += o->size_tdata;
        tb_size = (long)align_up((uint64_t)tb_size, (uint64_t)atb); o->out_tbss = tb_size; tb_size += o->size_tbss;
    }
    long tdata_size = td_size, tbss_size = tb_size;

    for (int oi = 0; oi < g_nobj; oi++) {
        Obj* o = &g_obj[oi];
        for (int k = 1; k < o->nsyms; k++) {
            Sym* s = &o->syms[k];
            int bind = s->st_info >> 4;
            if (bind != STB_GLOBAL && bind != STB_WEAK) continue;
            if (s->st_shndx == SHN_UNDEF || s->st_shndx >= o->nsh) continue;
            const char* nm = o->strtab + s->st_name;
            Gsym* g = sym_get(nm);
            if (!g || g->defined) continue;
            const char* sn = o->shstr + o->sh[s->st_shndx].sh_name;
            int sec = SEC_NONE; long base = 0;
            if (strcmp(sn, ".text") == 0) { sec = SEC_TEXT; base = o->out_text; }
            else if (strcmp(sn, ".rodata") == 0) { sec = SEC_RODATA; base = o->out_rodata; }
            else if (strcmp(sn, ".data") == 0) { sec = SEC_DATA; base = o->out_data; }
            else if (strcmp(sn, ".bss") == 0) { sec = SEC_BSS; base = o->out_bss; }
            else if (strcmp(sn, ".tdata") == 0) { sec = SEC_TDATA; base = o->out_tdata; }
            else if (strcmp(sn, ".tbss") == 0) { sec = SEC_TBSS; base = o->out_tbss; }
            else { sec = SEC_RODATA; base = o->out_rodata; }
            g->defined = 1;
            g->sec = sec;
            g->sec_off = base + (long)s->st_value;
            g->is_func = (s->st_info & 0xf) == STT_FUNC;
            g->size = (long)s->st_size;
        }
    }
    for (int oi = 0; oi < g_nobj; oi++) {
        Obj* o = &g_obj[oi];
        for (int k = 1; k < o->nsyms; k++) {
            Sym* s = &o->syms[k];
            int bind = s->st_info >> 4;
            if (bind != STB_GLOBAL && bind != STB_WEAK) continue;
            if (s->st_shndx != SHN_UNDEF) continue;
            Gsym* g = sym_get(o->strtab + s->st_name);
            if (!g || g->defined || g->lib != -1) continue;
            int is_func = 0; long sz = 0;
            int li = ldso_lookup(g->name, &is_func, &sz);
            if (li != -1) { g->lib = li; g->is_func = is_func; g->size = sz; }
            else if ((li = lib_lookup(g->name, &is_func, &sz)) >= 0) { g->lib = li; g->is_func = is_func; g->size = sz; }
        }
    }
    {
        Gsym* g = sym_get("__libc_start_main");
        if (!g->defined && g->lib == -1) {
            int is_func = 0; long sz = 0;
            int li = lib_lookup("__libc_start_main", &is_func, &sz);
            if (li >= 0) { g->lib = li; g->is_func = 1; g->size = sz; }
        }
    }

    // 参照の収集 (PLT/COPY/GOT)
    int need_c = 0;
    int n_relative = 0;
    for (int oi = 0; oi < g_nobj; oi++) {
        Obj* o = &g_obj[oi];
        for (int si = 1; si < o->nsh; si++) {
            Shdr* rs = &o->sh[si];
            if (rs->sh_type != SHT_RELA) continue;
            Rela* rl = rp(o->data, o->size, (size_t)rs->sh_offset, (size_t)rs->sh_size);
            if (!rl) continue;
            int n = (int)(rs->sh_size / sizeof(Rela));
            const char* tsn = o->shstr + o->sh[rs->sh_info].sh_name;
            int count64 = g_pie && (strcmp(tsn, ".data") == 0 || strcmp(tsn, ".rodata") == 0);
            for (int k = 0; k < n; k++) {
                int symi = (int)(rl[k].r_info >> 32);
                int type = (int)(rl[k].r_info & 0xffffffff);
                if (symi <= 0 || symi >= o->nsyms) continue;
                Gsym* g = sym_find(o->strtab + o->syms[symi].st_name);
                if (type == R_X86_64_TLSGD || type == R_X86_64_TLSLD) {
                    if (g_ntlsgd < MAX_TLSREF) {
                        g_tlsgd[g_ntlsgd].obj = oi; g_tlsgd[g_ntlsgd].symi = symi;
                        g_tlsgd[g_ntlsgd].slot = -1; g_ntlsgd++;
                    }
                    continue;
                }
                if (type == R_X86_64_GOTTPOFF) {
                    if (g_ngottp < MAX_TLSREF) {
                        g_gottp[g_ngottp].obj = oi; g_gottp[g_ngottp].symi = symi;
                        g_gottp[g_ngottp].slot = -1; g_ngottp++;
                    }
                    continue;
                }
                if (!g && type == R_X86_64_GOTPCREL) {
                    // ローカルシンボルの GOTPCREL: 専用スロットを用意する
                    if (g_nlgot < 4096) {
                        g_lgot[g_nlgot].obj = oi;
                        g_lgot[g_nlgot].sym = symi;
                        g_lgot[g_nlgot].slot = -1;
                        g_nlgot++;
                    }
                    continue;
                }
                if (!g || g->defined) {
                    if (g && g->defined && type == R_X86_64_GOTPCREL && g->got < 0) g->got = 0;  // 後で採番
                    if (count64 && type == R_X86_64_64) n_relative++;
                    continue;
                }
                if (g->lib == -1) {
                    if (getenv("LD23_DEBUG")) fprintf(stderr, "DBG unresolved at collect: %s (type=%d)\n", g->name, type);
                    diag_error(0, 0, "undefined reference to '%s'", g->name);
                    continue;
                }
                need_c = 1;
                if (g->is_func && g->plt < 0) g->plt = 0;          // 後で採番
                else if (!g->is_func && g->copy_off < 0) {
                    if (shared) {
                        diag_error(0, 0,
                            "shared library cannot reference external data '%s' directly "
                            "(export it through a function)", g->name);
                        continue;
                    }
                    g->copy_off = 0;
                }
            }
        }
    }
    if (getenv("LD23_DEBUG")) {
        for (int i = 0; i < g_nsym; i++)
            fprintf(stderr, "DBG sym %s def=%d lib=%d func=%d\n", g_sym[i].name, g_sym[i].defined, g_sym[i].lib, g_sym[i].is_func);
    }
    for (int i = 0; i < g_nsym; i++) if (g_sym[i].defined && g_sym[i].got < 0) g_sym[i].got = -1;
    if (diag_errors()) return 1;

    int nplt = 0, ngot = 0;
    long copy_bss = bss_size;
    for (int i = 0; i < g_nsym; i++) {
        Gsym* g = &g_sym[i];
        if (g->defined) { if (g->got >= 0) g->got = ngot++; continue; }
        if (g->plt >= 0) { g->plt = nplt++; g->got = ngot++; }
        if (g->copy_off >= 0) {
            long sz = g->size > 0 ? g->size : 8;
            copy_bss = (long)align_up((uint64_t)copy_bss, 8);
            g->copy_off = copy_bss;
            copy_bss += sz;
        }
        if (g->got >= 0) g->got = ngot++;
    }
    for (int i = 0; i < g_nlgot; i++) g_lgot[i].slot = ngot++;
    int ntlsgd = 0, ngottp = 0;
    for (int i = 0; i < g_ntlsgd; i++) g_tlsgd[i].slot = ntlsgd++;
    for (int i = 0; i < g_ngottp; i++) g_gottp[i].slot = ngottp++;
    bss_size = copy_bss;
    {
        Gsym* g = sym_find("__libc_start_main");
        if (getenv("LD23_DEBUG")) fprintf(stderr, "DBG: lsm plt=%d def=%d lib=%d nplt=%d\n", g?g->plt:-9, g?g->defined:-9, g?g->lib:-9, nplt);
        if (g && g->plt < 0 && g->defined == 0) { g->plt = nplt++; g->got = ngot++; }
    }

    if (getenv("LD23_DEBUG")) {
        for (int i = 0; i < g_nsym; i++)
            if (!g_sym[i].defined)
                fprintf(stderr, "DBG undef %s plt=%d got=%d copy=%ld lib=%d\n",
                        g_sym[i].name, g_sym[i].plt, g_sym[i].got, g_sym[i].copy_off, g_sym[i].lib);
        fprintf(stderr, "DBG nplt=%d ngot=%d nlocalgot=%d\n", nplt, ngot, g_nlgot);
    }
    g_dynstr_len = 0;
    dynstr_add("");
    int lib_needed_off[MAX_LIB];
    for (int i = 0; i < g_nlib; i++) {
        lib_needed_off[i] = -1;
        int used = 0;
        for (int k = 0; k < g_nsym; k++)
            if (!g_sym[k].defined && g_sym[k].lib == i &&
                (g_sym[k].plt >= 0 || g_sym[k].copy_off >= 0 || g_sym[k].got >= 0)) used = 1;
        if (used) {
            const char* base = strrchr(g_lib[i].path, '/');
            base = base ? base + 1 : g_lib[i].path;
            lib_needed_off[i] = dynstr_add(base);
        }
    }
    int soname_off = -1;
    if (shared) {
        const char* base = strrchr(out_path, '/');
        base = base ? base + 1 : out_path;
        soname_off = dynstr_add(base);
    }
    int n_import = 0;
    // 共有ライブラリでは定義済みグローバルも .dynsym に輸出する
    int n_export = 0;
    if (shared || g_have_dynlib) {
        for (int i = 0; i < g_nsym; i++) {
            Gsym* g = &g_sym[i];
            if (!g->defined) continue;
            if (g->name[0] == '\0') continue;
            g->dynstr_off = dynstr_add(g->name);
            g->dynidx = ++n_export;
        }
    }
    for (int i = 0; i < g_nsym; i++) {
        Gsym* g = &g_sym[i];
        if (g->defined) continue;
        if (g->plt >= 0 || g->copy_off >= 0 || g->got >= 0) {
            g->dynstr_off = dynstr_add(g->name);
            g->dynidx = n_export + (++n_import);
        }
    }
    n_import += n_export;

    // レイアウト
    const char* interp = "/lib64/ld-linux-x86-64.so.2";
    long interp_size = (long)strlen(interp) + 1;
    long dynsym_count = 1 + n_import;   // 未定義 + 輸出
    long dynsym_size = dynsym_count * 24;
    long relaplt_size = 0;   // JUMP_SLOT は使わず .rela.dyn の GLOB_DAT で解決する
    long reladyn_size = 24L * (ngot + (nplt - (ngot ? 0 : 0)) * 0);   // 下で再計算
    // .rela.dyn: GOT (GLOB_DAT) + COPY
    int ncopy = 0;
    for (int i = 0; i < g_nsym; i++) if (!g_sym[i].defined && g_sym[i].copy_off >= 0) ncopy++;
    {
        int ngot_defined = 0;
        for (int i = 0; i < g_nsym; i++) if (g_sym[i].defined && g_sym[i].got >= 0) ngot_defined++;
        if (g_pie) n_relative += ngot_defined + g_nlgot;
    }
    int n_tls_dyn = 0;
    for (int i = 0; i < g_ntlsgd; i++) {
        Obj* o = &g_obj[g_tlsgd[i].obj];
        Sym* ls = &o->syms[g_tlsgd[i].symi];
        Gsym* g = sym_find(o->strtab + ls->st_name);
        if (!g || !g->defined) n_tls_dyn += 2;   // DTPMOD64 + DTPOFF64
    }
    for (int i = 0; i < g_ngottp; i++) {
        Obj* o = &g_obj[g_gottp[i].obj];
        Sym* ls = &o->syms[g_gottp[i].symi];
        Gsym* g = sym_find(o->strtab + ls->st_name);
        if (!g || !g->defined) n_tls_dyn += 1;   // TPOFF64
    }
    reladyn_size = 24L * (ngot + ncopy + (g_pie ? n_relative : 0) + n_tls_dyn);

    long off = 64 + 7 * 56;
    long interp_off = off; off += interp_size;
    long dynstr_off = off; off += g_dynstr_len;
    long dynsym_off = (long)align_up((uint64_t)off, 8); off = dynsym_off + dynsym_size;
    long relaplt_off = (long)align_up((uint64_t)off, 8); off = relaplt_off + relaplt_size;
    long reladyn_off = (long)align_up((uint64_t)off, 8); off = reladyn_off + reladyn_size;
    long hash_off = (long)align_up((uint64_t)off, 8);
    long hash_size = 4L * (2 + 1 + dynsym_count);   // nbucket=1, nchain=dynsym_count
    off = hash_off + hash_size;
    long plt_off = (long)align_up((uint64_t)off, 16);
    long plt_size = 16L * (nplt + 1);
    off = plt_off + plt_size;
    long start_off = 0, start_size = 0;
    if (!shared) {
        start_off = (long)align_up((uint64_t)off, 16);
        start_size = 48;   // _start の実サイズは 33 バイト
        off = start_off + start_size;
    }
    long text_off = (long)align_up((uint64_t)off, (uint64_t)max_at);
    off = text_off + text_size;
    long rodata_off = (long)align_up((uint64_t)off, (uint64_t)max_ar);
    long rx_end = rodata_off + rodata_size;

    uint64_t RX = (g_pie || shared) ? 0 : 0x400000;
    uint64_t rw_base = align_up(RX + (uint64_t)rx_end, 0x1000);
    long dynamic_size = 32 * 24;
    long got_off = dynamic_size;
    long got_size = 8L * (3 + nplt + ngot) + 16L * ntlsgd + 8L * ngottp;
    long tlsidx_off = 8L * (3 + nplt + ngot);
    long gottp_off = tlsidx_off + 16L * ntlsgd;
    long data_off = (long)align_up((uint64_t)(got_off + got_size), (uint64_t)max_ad);
    long bss_off = (long)align_up((uint64_t)(data_off + data_size), (uint64_t)max_ab);
    long tdata_off = (long)align_up((uint64_t)(bss_off + bss_size), (uint64_t)max_atd);
    long tbss_off = (long)align_up((uint64_t)(tdata_off + tdata_size), (uint64_t)max_atb);
    long rw_filesz = (tdata_size > 0) ? (tdata_off + tdata_size) : (data_off + data_size);
    long rw_memsz = tbss_off + tbss_size;

    uint64_t v_interp = RX + (uint64_t)interp_off;
    uint64_t v_dynstr = RX + (uint64_t)dynstr_off;
    uint64_t v_dynsym = RX + (uint64_t)dynsym_off;
    uint64_t v_relaplt = RX + (uint64_t)relaplt_off;
    uint64_t v_reladyn = RX + (uint64_t)reladyn_off;
    uint64_t v_hash = RX + (uint64_t)hash_off;
    uint64_t v_plt = RX + (uint64_t)plt_off;
    uint64_t v_start = RX + (uint64_t)start_off;
    uint64_t v_text = RX + (uint64_t)text_off;
    uint64_t v_rodata = RX + (uint64_t)rodata_off;
    uint64_t v_dynamic = rw_base;
    uint64_t v_got = rw_base + (uint64_t)got_off;
    uint64_t v_data = rw_base + (uint64_t)data_off;
    uint64_t v_bss = rw_base + (uint64_t)bss_off;
    uint64_t v_tdata = rw_base + (uint64_t)tdata_off;
    uint64_t v_tbss = rw_base + (uint64_t)tbss_off;
    uint64_t tls_memsz = (uint64_t)(tdata_size + tbss_size);
    uint64_t tls_align = (uint64_t)(max_atd > max_atb ? max_atd : max_atb);
    if (tls_align < 1) tls_align = 1;
    // glibc は TLS ブロックを p_align で丸めたサイズで確保する
    uint64_t tls_blocksize = align_up(tls_memsz, tls_align);

    for (int i = 0; i < g_nsym; i++) {
        Gsym* g = &g_sym[i];
        if (!g->defined) continue;
        switch (g->sec) {
        case SEC_TEXT: g->vaddr = v_text + (uint64_t)g->sec_off; break;
        case SEC_RODATA: g->vaddr = v_rodata + (uint64_t)g->sec_off; break;
        case SEC_DATA: g->vaddr = v_data + (uint64_t)g->sec_off; break;
        case SEC_BSS: g->vaddr = v_bss + (uint64_t)g->sec_off; break;
        case SEC_TDATA: g->vaddr = v_tdata + (uint64_t)g->sec_off; break;
        case SEC_TBSS: g->vaddr = v_tbss + (uint64_t)g->sec_off; break;
        default: g->vaddr = v_rodata + (uint64_t)g->sec_off; break;
        }
    }

    int sh_interp = 0, sh_dynstr = 0, sh_dynsym = 0, sh_reladyn = 0, sh_hash = 0;
    int sh_plt = 0, sh_text = 0, sh_rodata = 0, sh_dynamic = 0, sh_got = 0;
    int sh_data = 0, sh_bss = 0, sh_tdata = 0, sh_tbss = 0, sh_shstr = 0;
    {
        int n = 1;   // 0 は SHT_NULL
        if (!shared) sh_interp = n++;
        sh_dynstr = n++; sh_dynsym = n++; sh_reladyn = n++; sh_hash = n++;
        sh_plt = n++; sh_text = n++; sh_rodata = n++;
        sh_dynamic = n++; sh_got = n++; sh_data = n++; sh_bss = n++;
        if (tls_memsz) { sh_tdata = n++; sh_tbss = n++; }
        sh_shstr = n++;
    }
    #define SEC_INDEX(sec_) ((sec_) == SEC_TEXT ? sh_text : (sec_) == SEC_RODATA ? sh_rodata : \
                             (sec_) == SEC_DATA ? sh_data : (sec_) == SEC_BSS ? sh_bss : \
                             (sec_) == SEC_TDATA ? sh_tdata : (sec_) == SEC_TBSS ? sh_tbss : sh_rodata)

    unsigned char* rx = xcalloc((size_t)rx_end + 64, 1);
    unsigned char* rw = xcalloc((size_t)rw_filesz + 64, 1);
    for (int oi = 0; oi < g_nobj; oi++) {
        Obj* o = &g_obj[oi];
        for (int si = 1; si < o->nsh; si++) {
            Shdr* sc = &o->sh[si];
            if (sc->sh_type != SHT_PROGBITS || !(sc->sh_flags & SHF_ALLOC)) continue;
            const char* nm = o->shstr + sc->sh_name;
            if (strcmp(nm, ".text") == 0) memcpy(rx + text_off + o->out_text, o->data + sc->sh_offset, (size_t)sc->sh_size);
            else if (strcmp(nm, ".rodata") == 0) memcpy(rx + rodata_off + o->out_rodata, o->data + sc->sh_offset, (size_t)sc->sh_size);
            else if (strcmp(nm, ".data") == 0) memcpy(rw + data_off + o->out_data, o->data + sc->sh_offset, (size_t)sc->sh_size);
            else if (strcmp(nm, ".tdata") == 0) memcpy(rw + tdata_off + o->out_tdata, o->data + sc->sh_offset, (size_t)sc->sh_size);
        }
    }
    memcpy(rx + interp_off, interp, (size_t)interp_size);
    memcpy(rx + dynstr_off, g_dynstr, (size_t)g_dynstr_len);

    {
        Sym* ds = (Sym*)(rx + dynsym_off);
        int idx = 1;
        for (int i = 0; i < g_nsym; i++) {
            Gsym* g = &g_sym[i];
            if (g->dynidx == 0) continue;
            if (g->defined) {
                Sym* s = &ds[g->dynidx];
                s->st_name = (uint32_t)g->dynstr_off;
                int t = g->is_func ? STT_FUNC : STT_OBJECT;
                if (g->sec == SEC_TDATA || g->sec == SEC_TBSS) t = 6 /*STT_TLS*/;
                s->st_info = (unsigned char)((STB_GLOBAL << 4) | t);
                s->st_shndx = (uint16_t)SEC_INDEX(g->sec);   // 非 UNDEF = 定義済み
                s->st_value = g->vaddr;
                s->st_size = (uint64_t)(g->size > 0 ? g->size : 0);
                continue;
            }
            Sym* s = &ds[g->dynidx];
            s->st_name = (uint32_t)g->dynstr_off;
            s->st_info = (unsigned char)((STB_GLOBAL << 4) | (g->copy_off >= 0 ? STT_OBJECT : STT_FUNC));
            s->st_shndx = g->copy_off >= 0 ? (uint16_t)sh_bss : 0;
            s->st_value = g->copy_off >= 0 ? v_bss + (uint64_t)g->copy_off : 0;
            s->st_size = (uint64_t)(g->size > 0 ? g->size : 0);
            idx = g->dynidx;
            (void)idx;
        }
    }
    {
        Sym* ds = (Sym*)(rx + dynsym_off);
        for (int i = 0; i < g_nsym; i++) {
            Gsym* g = &g_sym[i];
            if (g->defined || g->dynidx == 0) continue;
            if (g->copy_off >= 0) {
                ds[g->dynidx].st_shndx = (uint16_t)sh_bss;
                ds[g->dynidx].st_value = v_bss + (uint64_t)g->copy_off;
            }
        }
    }

    (void)0;
    // .rela.dyn: GOT (GLOB_DAT) + COPY
    {
        Rela* ra = (Rela*)(rx + reladyn_off);
        int k = 0;
        for (int i = 0; i < g_nsym; i++) {
            Gsym* g = &g_sym[i];
            if (!g->defined && g->got >= 0) {
                ra[k].r_offset = v_got + (uint64_t)(8 * (3 + g->got));
                ra[k].r_info = ((uint64_t)(uint32_t)g->dynidx << 32) | R_X86_64_GLOB_DAT;
                ra[k].r_addend = 0;
                k++;
            }
        }
        for (int i = 0; i < g_nsym; i++) {
            Gsym* g = &g_sym[i];
            if (!g->defined && g->copy_off >= 0) {
                ra[k].r_offset = v_bss + (uint64_t)g->copy_off;
                ra[k].r_info = ((uint64_t)(uint32_t)g->dynidx << 32) | R_X86_64_COPY;
                ra[k].r_addend = 0;
                k++;
            }
        }
        // TLS 動的再配置 (tls_index / gottpoff の未定義シンボル)
        for (int i = 0; i < g_ntlsgd; i++) {
            Obj* o = &g_obj[g_tlsgd[i].obj];
            Sym* ls = &o->syms[g_tlsgd[i].symi];
            Gsym* g = sym_find(o->strtab + ls->st_name);
            if (g && g->defined) continue;
            uint64_t base = v_got + (uint64_t)tlsidx_off + (uint64_t)(16 * g_tlsgd[i].slot);
            uint32_t dynidx = (g && g->dynidx) ? (uint32_t)g->dynidx : 0;
            ra[k].r_offset = base;
            ra[k].r_info = ((uint64_t)dynidx << 32) | R_X86_64_DTPMOD64;
            ra[k].r_addend = 0; k++;
            ra[k].r_offset = base + 8;
            ra[k].r_info = ((uint64_t)dynidx << 32) | R_X86_64_DTPOFF64;
            ra[k].r_addend = 0; k++;
        }
        for (int i = 0; i < g_ngottp; i++) {
            Obj* o = &g_obj[g_gottp[i].obj];
            Sym* ls = &o->syms[g_gottp[i].symi];
            Gsym* g = sym_find(o->strtab + ls->st_name);
            if (g && g->defined) continue;
            uint32_t dynidx = (g && g->dynidx) ? (uint32_t)g->dynidx : 0;
            ra[k].r_offset = v_got + (uint64_t)gottp_off + (uint64_t)(8 * g_gottp[i].slot);
            ra[k].r_info = ((uint64_t)dynidx << 32) | R_X86_64_TPOFF64;
            ra[k].r_addend = 0; k++;
        }
        if (g_pie) {
            // 定義済み GOT スロット: 共有ライブラリでは GLOB_DAT (差し替え可能)、
            // 実行ファイルでは RELATIVE
            for (int i = 0; i < g_nsym; i++) {
                Gsym* g = &g_sym[i];
                if (!g->defined || g->got < 0) continue;
                ra[k].r_offset = v_got + (uint64_t)(8 * (3 + g->got));
                if (shared && g->dynidx > 0) {
                    ra[k].r_info = ((uint64_t)(uint32_t)g->dynidx << 32) | R_X86_64_GLOB_DAT;
                    ra[k].r_addend = 0;
                } else {
                    ra[k].r_info = R_X86_64_RELATIVE;
                    ra[k].r_addend = (int64_t)g->vaddr;
                }
                k++;
            }
            // ローカルシンボル GOT の RELATIVE
            for (int i = 0; i < g_nlgot; i++) {
                Obj* o = &g_obj[g_lgot[i].obj];
                Sym* ls = &o->syms[g_lgot[i].sym];
                if (ls->st_shndx == SHN_UNDEF || ls->st_shndx >= o->nsh) continue;
                const char* sn = o->shstr + o->sh[ls->st_shndx].sh_name;
                uint64_t va;
                if (strcmp(sn, ".text") == 0) va = v_text + (uint64_t)(o->out_text + (long)ls->st_value);
                else if (strcmp(sn, ".rodata") == 0) va = v_rodata + (uint64_t)(o->out_rodata + (long)ls->st_value);
                else if (strcmp(sn, ".data") == 0) va = v_data + (uint64_t)(o->out_data + (long)ls->st_value);
                else va = v_rodata;
                ra[k].r_offset = v_got + (uint64_t)(8 * (3 + g_lgot[i].slot));
                ra[k].r_info = R_X86_64_RELATIVE;
                ra[k].r_addend = (int64_t)va;
                k++;
            }
            // .data/.rodata 内の絶対アドレス (R_X86_64_64) の RELATIVE
            for (int oi = 0; oi < g_nobj; oi++) {
                Obj* o = &g_obj[oi];
                for (int si = 1; si < o->nsh; si++) {
                    Shdr* rs = &o->sh[si];
                    if (rs->sh_type != SHT_RELA) continue;
                    Rela* rl2 = rp(o->data, o->size, (size_t)rs->sh_offset, (size_t)rs->sh_size);
                    if (!rl2) continue;
                    Shdr* tgt = &o->sh[rs->sh_info];
                    const char* tname = o->shstr + tgt->sh_name;
                    long base_off2; uint64_t base_va2;
                    if (strcmp(tname, ".data") == 0) { base_off2 = data_off + o->out_data; base_va2 = v_data + (uint64_t)o->out_data; }
                    else if (strcmp(tname, ".rodata") == 0) { base_off2 = rodata_off + o->out_rodata; base_va2 = v_rodata + (uint64_t)o->out_rodata; }
                    else continue;
                    int n2 = (int)(rs->sh_size / sizeof(Rela));
                    for (int q = 0; q < n2; q++) {
                        int symi2 = (int)(rl2[q].r_info >> 32);
                        int type2 = (int)(rl2[q].r_info & 0xffffffff);
                        if (type2 != R_X86_64_64) continue;
                        const char* nm2 = o->strtab + o->syms[symi2].st_name;
                        Gsym* g2 = sym_find(nm2);
                        int64_t target = 0;
                        if (g2 && g2->defined) target = (int64_t)g2->vaddr;
                        else {
                            Sym* ls2 = &o->syms[symi2];
                            if (ls2->st_shndx == SHN_UNDEF || ls2->st_shndx >= o->nsh) continue;
                            const char* sn2 = o->shstr + o->sh[ls2->st_shndx].sh_name;
                            if (strcmp(sn2, ".text") == 0) target = (int64_t)(v_text + (uint64_t)(o->out_text + (long)ls2->st_value));
                            else if (strcmp(sn2, ".rodata") == 0) target = (int64_t)(v_rodata + (uint64_t)(o->out_rodata + (long)ls2->st_value));
                            else if (strcmp(sn2, ".data") == 0) target = (int64_t)(v_data + (uint64_t)(o->out_data + (long)ls2->st_value));
                            else continue;
                        }
                        ra[k].r_offset = base_va2 + rl2[q].r_offset;
                        ra[k].r_info = R_X86_64_RELATIVE;
                        ra[k].r_addend = target + rl2[q].r_addend;
                        k++;
                        (void)base_off2;
                    }
                }
            }
        }
    }

    // .hash (nbucket=1 の簡易ハッシュ: 全シンボルを 1 本のチェーンに繋ぐ)
    {
        uint32_t* h = (uint32_t*)(rx + hash_off);
        h[0] = 1;                        // nbucket
        h[1] = (uint32_t)dynsym_count;   // nchain
        h[2] = dynsym_count > 1 ? 1 : 0; // buckets[0]
        for (long i = 0; i < dynsym_count; i++) {
            if (i + 1 < dynsym_count) h[3 + i] = (uint32_t)(i + 1);
            else h[3 + i] = 0;
        }
    }

    {
        unsigned char* p = rx + plt_off;
        // PLT0: push GOT+8; jmp *GOT+16
        p[0] = 0xFF; p[1] = 0x35;
        int32_t d1 = (int32_t)((v_got + 8) - (v_plt + 6));
        memcpy(p + 2, &d1, 4);
        p[6] = 0xFF; p[7] = 0x25;
        int32_t d2 = (int32_t)((v_got + 16) - (v_plt + 12));
        memcpy(p + 8, &d2, 4);
        p[12] = 0x0F; p[13] = 0x1F; p[14] = 0x40; p[15] = 0x00;
        for (int i = 0; i < g_nsym; i++) {
            Gsym* g = &g_sym[i];
            if (g->defined || g->plt < 0) continue;
            unsigned char* q = p + 16 * (g->plt + 1);
            uint64_t stub = v_plt + (uint64_t)(16 * (g->plt + 1));
            q[0] = 0xFF; q[1] = 0x25;   // jmp *GOT(%rip)
            int32_t dd = (int32_t)((v_got + (uint64_t)(8 * (3 + g->got))) - (stub + 6));
            memcpy(q + 2, &dd, 4);
            q[6] = 0x0F; q[7] = 0x1F; q[8] = 0x40; q[9] = 0x00;
            q[10] = 0x0F; q[11] = 0x1F; q[12] = 0x40; q[13] = 0x00;
            q[14] = 0x90; q[15] = 0x90;
        }
    }

    if (!shared) {
        unsigned char* p = rx + start_off;
        int k = 0;
        p[k++] = 0x31; p[k++] = 0xED;                   // xorl %ebp,%ebp
        p[k++] = 0x49; p[k++] = 0x89; p[k++] = 0xD1;    // movq %rdx,%r9
        p[k++] = 0x5E;                                  // popq %rsi
        p[k++] = 0x48; p[k++] = 0x89; p[k++] = 0xE2;    // movq %rsp,%rdx
        p[k++] = 0x48; p[k++] = 0x83; p[k++] = 0xE4; p[k++] = 0xF0;  // andq $-16,%rsp
        p[k++] = 0x50;                                  // pushq %rax
        p[k++] = 0x54;                                  // pushq %rsp
        p[k++] = 0x45; p[k++] = 0x31; p[k++] = 0xC0;    // xorl %r8d,%r8d
        p[k++] = 0x31; p[k++] = 0xC9;                   // xorl %ecx,%ecx
        p[k++] = 0x48; p[k++] = 0x8D; p[k++] = 0x3D;    // leaq main(%rip),%rdi
        int32_t mainrel_off = k;
        k += 4;
        p[k++] = 0xE8;                                  // call __libc_start_main
        int32_t lsmrel_off = k;
        k += 4;
        p[k++] = 0xF4;                                  // hlt
        Gsym* m = sym_find("main");
        if (!m || !m->defined) { diag_error(0, 0, "no 'main' function defined"); return 1; }
        int32_t rel = (int32_t)(m->vaddr - (v_start + (uint64_t)mainrel_off + 4));
        memcpy(p + mainrel_off, &rel, 4);
        Gsym* lsm = sym_find("__libc_start_main");
        uint64_t target;
        if (lsm && lsm->defined) target = lsm->vaddr;
        else {
            if (!lsm || lsm->plt < 0) { diag_error(0, 0, "cannot find __libc_start_main"); return 1; }
            target = v_plt + (uint64_t)(16 * (lsm->plt + 1));
        }
        int32_t rel2 = (int32_t)(target - (v_start + (uint64_t)lsmrel_off + 4));
        memcpy(p + lsmrel_off, &rel2, 4);
        if (getenv("LD23_DEBUG")) {
            fprintf(stderr, "DBG: v_text=%llx start=%llx main=%llx nplt=%d ngot=%d\n",
                (unsigned long long)v_text, (unsigned long long)v_start,
                (unsigned long long)(m ? m->vaddr : 0), nplt, ngot);
            for (int i = 0; i < g_nsym; i++)
                if (g_sym[i].defined) fprintf(stderr, "DBG sym %s sec=%d off=%ld va=%llx\n",
                    g_sym[i].name, g_sym[i].sec, g_sym[i].sec_off, (unsigned long long)g_sym[i].vaddr);
        }
    }

    int dynn = 0;
    Dyn* dyn = (Dyn*)(rw + 0);
    memset(dyn, 0, (size_t)dynamic_size);
    for (int i = 0; i < g_nlib; i++) {
        if (lib_needed_off[i] < 0) continue;
        int used = 0;
        for (int k = 0; k < g_nsym; k++)
            if (!g_sym[k].defined && g_sym[k].lib == i &&
                (g_sym[k].plt >= 0 || g_sym[k].copy_off >= 0)) used = 1;
        if (!used) continue;
        dyn[dynn].d_tag = DT_NEEDED; dyn[dynn].d_val = (uint64_t)lib_needed_off[i]; dynn++;
    }
    if (soname_off >= 0) { dyn[dynn].d_tag = 14 /*DT_SONAME*/; dyn[dynn].d_val = (uint64_t)soname_off; dynn++; }
    dyn[dynn].d_tag = 4 /*DT_HASH*/; dyn[dynn].d_val = v_hash; dynn++;
    dyn[dynn].d_tag = DT_STRTAB; dyn[dynn].d_val = v_dynstr; dynn++;
    dyn[dynn].d_tag = DT_SYMTAB; dyn[dynn].d_val = v_dynsym; dynn++;
    dyn[dynn].d_tag = DT_STRSZ; dyn[dynn].d_val = (uint64_t)g_dynstr_len; dynn++;
    dyn[dynn].d_tag = DT_SYMENT; dyn[dynn].d_val = 24; dynn++;
    dyn[dynn].d_tag = DT_RELA; dyn[dynn].d_val = v_reladyn; dynn++;
    dyn[dynn].d_tag = DT_RELASZ; dyn[dynn].d_val = (uint64_t)reladyn_size; dynn++;
    dyn[dynn].d_tag = DT_RELAENT; dyn[dynn].d_val = 24; dynn++;
    dyn[dynn].d_tag = DT_PLTGOT; dyn[dynn].d_val = v_got; dynn++;
    dyn[dynn].d_tag = DT_JMPREL; dyn[dynn].d_val = v_relaplt; dynn++;
    dyn[dynn].d_tag = DT_PLTRELSZ; dyn[dynn].d_val = (uint64_t)relaplt_size; dynn++;
    dyn[dynn].d_tag = DT_PLTREL; dyn[dynn].d_val = 7; dynn++;
    {
        Gsym* ia = sym_find("__cek_init_array_start");
        Gsym* ib = sym_find("__cek_init_array_end");
        if (ia && ib && ia->defined && ib->defined) {
            dyn[dynn].d_tag = DT_INIT_ARRAY; dyn[dynn].d_val = ia->vaddr; dynn++;
            dyn[dynn].d_tag = DT_INIT_ARRAYSZ; dyn[dynn].d_val = ib->vaddr - ia->vaddr; dynn++;
        }
        Gsym* fa = sym_find("__cek_fini_array_start");
        Gsym* fb = sym_find("__cek_fini_array_end");
        if (fa && fb && fa->defined && fb->defined) {
            dyn[dynn].d_tag = DT_FINI_ARRAY; dyn[dynn].d_val = fa->vaddr; dynn++;
            dyn[dynn].d_tag = DT_FINI_ARRAYSZ; dyn[dynn].d_val = fb->vaddr - fa->vaddr; dynn++;
        }
    }
    dyn[dynn].d_tag = DT_FLAGS; dyn[dynn].d_val = DF_BIND_NOW; dynn++;
    dyn[dynn].d_tag = DT_FLAGS_1; dyn[dynn].d_val = DF_1_NOW | ((g_pie && !shared) ? DF_1_PIE : 0); dynn++;
    dyn[dynn].d_tag = DT_NULL; dyn[dynn].d_val = 0; dynn++;

    {
        uint64_t* got = (uint64_t*)(rw + got_off);
        got[0] = v_dynamic;
        got[1] = 0;
        got[2] = 0;
        // TLS: tls_index と gottpoff スロット
        for (int i = 0; i < g_ntlsgd; i++) {
            Obj* o = &g_obj[g_tlsgd[i].obj];
            Sym* ls = &o->syms[g_tlsgd[i].symi];
            Gsym* g = sym_find(o->strtab + ls->st_name);
            uint64_t* ti = (uint64_t*)((unsigned char*)got + tlsidx_off + 16 * g_tlsgd[i].slot);
            int64_t symoff = 0;
            if (g && g->defined) {
                symoff = (g->sec == SEC_TDATA) ? g->sec_off
                       : (g->sec == SEC_TBSS) ? (long)(tdata_size + g->sec_off) : 0;
                ti[0] = 1;                      // main executable のモジュールID
                ti[1] = (uint64_t)symoff;
            } else {
                // 未定義: 16 = DTPMOD64, 17 = DTPOFF64 を .rela.dyn で解決
                ti[0] = 0; ti[1] = 0;
            }
            (void)symoff;
        }
        for (int i = 0; i < g_ngottp; i++) {
            Obj* o = &g_obj[g_gottp[i].obj];
            Sym* ls = &o->syms[g_gottp[i].symi];
            Gsym* g = sym_find(o->strtab + ls->st_name);
            uint64_t* slot = (uint64_t*)((unsigned char*)got + gottp_off + 8 * g_gottp[i].slot);
            int64_t symoff = 0;
            if (g && g->defined) {
                symoff = (g->sec == SEC_TDATA) ? g->sec_off
                       : (g->sec == SEC_TBSS) ? (long)(tdata_size + g->sec_off) : 0;
                *slot = (uint64_t)(symoff - (int64_t)tls_blocksize);
            } else {
                *slot = 0;   // TPOFF64 で解決
            }
            (void)symoff;
        }

        // 非 PIE 実行ファイルの GOT はリンク時に確定する。
        if (!g_pie && !shared)
            for (int i = 0; i < g_nsym; i++)
                if (g_sym[i].defined && g_sym[i].got >= 0)
                    got[3 + g_sym[i].got] = g_sym[i].vaddr;
        for (int i = 0; i < g_nlgot; i++) {
            Obj* o = &g_obj[g_lgot[i].obj];
            Sym* ls = &o->syms[g_lgot[i].sym];
            if (ls->st_shndx == SHN_UNDEF || ls->st_shndx >= o->nsh) continue;
            const char* sn = o->shstr + o->sh[ls->st_shndx].sh_name;
            uint64_t va;
            if (strcmp(sn, ".text") == 0) va = v_text + (uint64_t)(o->out_text + (long)ls->st_value);
            else if (strcmp(sn, ".rodata") == 0) va = v_rodata + (uint64_t)(o->out_rodata + (long)ls->st_value);
            else if (strcmp(sn, ".data") == 0) va = v_data + (uint64_t)(o->out_data + (long)ls->st_value);
            else if (strcmp(sn, ".bss") == 0) va = v_bss + (uint64_t)(o->out_bss + (long)ls->st_value);
            else va = v_rodata;
            if (!g_pie) got[3 + g_lgot[i].slot] = va;
        }
        (void)got;
    }

    // 再配置適用
    for (int oi = 0; oi < g_nobj; oi++) {
        Obj* o = &g_obj[oi];
        for (int si = 1; si < o->nsh; si++) {
            Shdr* rs = &o->sh[si];
            if (rs->sh_type != SHT_RELA) continue;
            Rela* rl = rp(o->data, o->size, (size_t)rs->sh_offset, (size_t)rs->sh_size);
            if (!rl) continue;
            Shdr* tgt = &o->sh[rs->sh_info];
            const char* tname = o->shstr + tgt->sh_name;
            unsigned char* buf; long base_off; uint64_t base_va;
            if (strcmp(tname, ".text") == 0) { buf = rx; base_off = text_off + o->out_text; base_va = v_text + (uint64_t)o->out_text; }
            else if (strcmp(tname, ".rodata") == 0) { buf = rx; base_off = rodata_off + o->out_rodata; base_va = v_rodata + (uint64_t)o->out_rodata; }
            else if (strcmp(tname, ".data") == 0) { buf = rw; base_off = data_off + o->out_data; base_va = v_data + (uint64_t)o->out_data; }
            else if (strcmp(tname, ".tdata") == 0) { buf = rw; base_off = tdata_off + o->out_tdata; base_va = v_tdata + (uint64_t)o->out_tdata; }
            else continue;
            int n = (int)(rs->sh_size / sizeof(Rela));
            for (int k = 0; k < n; k++) {
                int symi = (int)(rl[k].r_info >> 32);
                int type = (int)(rl[k].r_info & 0xffffffff);
                const char* nm = o->strtab + o->syms[symi].st_name;
                Gsym* g = sym_find(nm);
                long where = (long)rl[k].r_offset;
                uint64_t P = base_va + (uint64_t)where;
                int64_t A = rl[k].r_addend;
                uint64_t S;
                if (type == R_X86_64_GOTPCREL && g && g->got >= 0) S = v_got + (uint64_t)(8 * (3 + g->got));
                else if (type == R_X86_64_PLT32 && g && g->plt >= 0) S = v_plt + (uint64_t)(16 * (g->plt + 1));
                else if (g && g->defined) S = g->vaddr;
                else if (g && g->copy_off >= 0) S = v_bss + (uint64_t)g->copy_off;
                else if (type == R_X86_64_GOTPCREL) {
                    int slot = -1;
                    for (int q = 0; q < g_nlgot; q++)
                        if (g_lgot[q].obj == oi && g_lgot[q].sym == symi) { slot = g_lgot[q].slot; break; }
                    if (slot < 0) { diag_error(0, 0, "cannot resolve GOT reference '%s'", nm); continue; }
                    S = v_got + (uint64_t)(8 * (3 + slot));
                }
                else if (!g || !g->defined) {
                    Sym* ls = &o->syms[symi];
                    if (ls->st_shndx == SHN_UNDEF || ls->st_shndx >= o->nsh) {
                        diag_error(0, 0, "cannot resolve '%s'", nm);
                        continue;
                    }
                    const char* sn = o->shstr + o->sh[ls->st_shndx].sh_name;
                    if (strcmp(sn, ".text") == 0) S = v_text + (uint64_t)(o->out_text + (long)ls->st_value);
                    else if (strcmp(sn, ".rodata") == 0) S = v_rodata + (uint64_t)(o->out_rodata + (long)ls->st_value);
                    else if (strcmp(sn, ".data") == 0) S = v_data + (uint64_t)(o->out_data + (long)ls->st_value);
                    else if (strcmp(sn, ".bss") == 0) S = v_bss + (uint64_t)(o->out_bss + (long)ls->st_value);
                    else if (strcmp(sn, ".tdata") == 0) S = v_tdata + (uint64_t)(o->out_tdata + (long)ls->st_value);
                    else if (strcmp(sn, ".tbss") == 0) S = v_tbss + (uint64_t)(o->out_tbss + (long)ls->st_value);
                    else S = v_rodata + (uint64_t)(o->out_rodata + (long)ls->st_value);
                }
                else { diag_error(0, 0, "cannot resolve '%s'", nm); continue; }
                unsigned char* p = buf + base_off + where;
                if (type == R_X86_64_64) { if (g_pie) continue; uint64_t v = S + (uint64_t)A; memcpy(p, &v, 8); }
                else if (type == R_X86_64_PC32 || type == R_X86_64_PLT32 || type == R_X86_64_GOTPCREL) {
                    int64_t v = (int64_t)(S + (uint64_t)A) - (int64_t)P;
                    int32_t v32 = (int32_t)v;
                    memcpy(p, &v32, 4);
                } else if (type == R_X86_64_32S) {
                    uint32_t v = (uint32_t)(S + (uint64_t)A);
                    memcpy(p, &v, 4);
                } else if (type == R_X86_64_TLSGD || type == R_X86_64_TLSLD) {
                    int slot = -1;
                    for (int q = 0; q < g_ntlsgd; q++)
                        if (g_tlsgd[q].obj == oi && g_tlsgd[q].symi == symi) { slot = g_tlsgd[q].slot; break; }
                    if (slot < 0) { diag_error(0, 0, "cannot resolve TLSGD '%s'", nm); continue; }
                    S = v_got + (uint64_t)tlsidx_off + (uint64_t)(16 * slot);
                    { int64_t v = (int64_t)(S + (uint64_t)A) - (int64_t)P;
                      int32_t v32 = (int32_t)v; memcpy(p, &v32, 4); }
                    continue;
                } else if (type == R_X86_64_GOTTPOFF) {
                    int slot = -1;
                    for (int q = 0; q < g_ngottp; q++)
                        if (g_gottp[q].obj == oi && g_gottp[q].symi == symi) { slot = g_gottp[q].slot; break; }
                    if (slot < 0) { diag_error(0, 0, "cannot resolve GOTTPOFF '%s'", nm); continue; }
                    S = v_got + (uint64_t)gottp_off + (uint64_t)(8 * slot);
                    { int64_t v = (int64_t)(S + (uint64_t)A) - (int64_t)P;
                      int32_t v32 = (int32_t)v; memcpy(p, &v32, 4); }
                    continue;
                } else if (type == R_X86_64_DTPOFF32 || type == R_X86_64_DTPOFF64) {
                    // モジュール内 TLS ブロック先頭からのオフセット
                    int64_t off = 0;
                    if (g && g->defined) {
                        if (g->sec == SEC_TDATA) off = g->sec_off;
                        else if (g->sec == SEC_TBSS) off = (int64_t)tdata_size + g->sec_off;
                    } else {
                        Sym* ls = &o->syms[symi];
                        if (ls->st_shndx != SHN_UNDEF && ls->st_shndx < o->nsh) {
                            const char* sn = o->shstr + o->sh[ls->st_shndx].sh_name;
                            if (strcmp(sn, ".tdata") == 0) off = o->out_tdata + (long)ls->st_value;
                            else if (strcmp(sn, ".tbss") == 0) off = (int64_t)tdata_size + o->out_tbss + (long)ls->st_value;
                        }
                    }
                    if (type == R_X86_64_DTPOFF32) {
                        int32_t v32 = (int32_t)(off + A);
                        memcpy(p, &v32, 4);
                    } else {
                        int64_t v64 = off + A;
                        memcpy(p, &v64, 8);
                    }
                    continue;
                } else if (type == R_X86_64_TPOFF32) {
                    if (getenv("LD23_DEBUG")) fprintf(stderr, "DBG TPOFF %s sec=%d sec_off=%ld tdata_size=%ld blocksize=%lld\n",
                        nm, g ? g->sec : -1, g ? g->sec_off : -1, tdata_size, (long long)tls_blocksize);
                    // ローカル実行モデル: TPOFF = ブロック内オフセット - ブロックサイズ
                    int64_t off = 0;
                    if (g && g->defined) {
                        if (g->sec == SEC_TDATA) off = g->sec_off;
                        else if (g->sec == SEC_TBSS) off = tdata_size + g->sec_off;
                    } else {
                        Sym* ls = &o->syms[symi];
                        if (ls->st_shndx != SHN_UNDEF && ls->st_shndx < o->nsh) {
                            const char* sn = o->shstr + o->sh[ls->st_shndx].sh_name;
                            if (strcmp(sn, ".tdata") == 0) off = o->out_tdata + (long)ls->st_value;
                            else if (strcmp(sn, ".tbss") == 0) off = tdata_size + o->out_tbss + (long)ls->st_value;
                        }
                    }
                    int64_t v = off - (int64_t)tls_blocksize + A;
                    int32_t v32 = (int32_t)v;
                    memcpy(p, &v32, 4);
                }
            }
        }
    }
    if (diag_errors()) return 1;

    long total = rw_base - RX + (uint64_t)rw_filesz;

    static char shstr[1024];
    int shstr_len = 0;
    shstr[shstr_len++] = '\0';
    int nm_interp = 0, nm_dynstr = 0, nm_dynsym = 0, nm_reladyn = 0, nm_hash = 0;
    int nm_plt = 0, nm_text = 0, nm_rodata = 0, nm_dynamic = 0, nm_got = 0;
    int nm_data = 0, nm_bss = 0, nm_tdata = 0, nm_tbss = 0, nm_shstr = 0;
    #define ADD_NAME(var, str) do { var = shstr_len; \
        memcpy(shstr + shstr_len, (str), strlen(str) + 1); shstr_len += (int)strlen(str) + 1; } while (0)
    if (!shared) ADD_NAME(nm_interp, ".interp");
    ADD_NAME(nm_dynstr, ".dynstr");
    ADD_NAME(nm_dynsym, ".dynsym");
    ADD_NAME(nm_reladyn, ".rela.dyn");
    ADD_NAME(nm_hash, ".hash");
    ADD_NAME(nm_plt, ".plt");
    ADD_NAME(nm_text, ".text");
    ADD_NAME(nm_rodata, ".rodata");
    ADD_NAME(nm_dynamic, ".dynamic");
    ADD_NAME(nm_got, ".got");
    ADD_NAME(nm_data, ".data");
    ADD_NAME(nm_bss, ".bss");
    if (tls_memsz) { ADD_NAME(nm_tdata, ".tdata"); ADD_NAME(nm_tbss, ".tbss"); }
    ADD_NAME(nm_shstr, ".shstrtab");

    long shstr_off = (long)align_up((uint64_t)total, 8);
    total = shstr_off + shstr_len;
    long sh_off = (long)align_up((uint64_t)total, 8);
    int nsec = sh_shstr + 1;
    total = sh_off + (long)nsec * 64;
    unsigned char* img = xcalloc((size_t)total, 1);
    memcpy(img, rx, (size_t)rx_end);
    memcpy(img + (rw_base - RX), rw, (size_t)rw_filesz);

    Ehdr* eh = (Ehdr*)img;
    unsigned char ident[16] = { 0x7f, 'E', 'L', 'F', 2, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0 };
    memcpy(eh->e_ident, ident, 16);
    eh->e_type = (g_pie || shared) ? 3 : 2;   // ET_DYN(PIE/.so) / ET_EXEC
    eh->e_machine = 62;
    eh->e_version = 1;
    eh->e_entry = shared ? 0 : v_start;
    eh->e_phoff = 64;
    eh->e_shoff = (uint64_t)sh_off;
    eh->e_flags = 0;
    eh->e_ehsize = (uint16_t)sizeof(Ehdr);
    eh->e_phentsize = (uint16_t)sizeof(Phdr);
    eh->e_shentsize = 64;
    eh->e_shnum = (uint16_t)nsec;
    eh->e_shstrndx = (uint16_t)sh_shstr;

    memcpy(img + shstr_off, shstr, (size_t)shstr_len);
    {
        Shdr* sh = (Shdr*)(img + sh_off);
        memset(sh, 0, (size_t)nsec * sizeof(Shdr));
        int i = 1;
        if (!shared) {
            sh[i].sh_name = (uint32_t)nm_interp; sh[i].sh_type = SHT_PROGBITS;
            sh[i].sh_flags = SHF_ALLOC; sh[i].sh_addr = v_interp;
            sh[i].sh_offset = (uint64_t)interp_off; sh[i].sh_size = (uint64_t)interp_size;
            sh[i].sh_addralign = 1; i++;
        }
        sh[i].sh_name = (uint32_t)nm_dynstr; sh[i].sh_type = SHT_STRTAB;
        sh[i].sh_flags = SHF_ALLOC; sh[i].sh_addr = v_dynstr;
        sh[i].sh_offset = (uint64_t)dynstr_off; sh[i].sh_size = (uint64_t)g_dynstr_len; i++;
        sh[i].sh_name = (uint32_t)nm_dynsym; sh[i].sh_type = SHT_DYNSYM;
        sh[i].sh_flags = SHF_ALLOC; sh[i].sh_addr = v_dynsym;
        sh[i].sh_offset = (uint64_t)dynsym_off; sh[i].sh_size = (uint64_t)dynsym_size;
        sh[i].sh_link = (uint32_t)sh_dynstr; sh[i].sh_info = 1;
        sh[i].sh_addralign = 8; sh[i].sh_entsize = 24; i++;
        sh[i].sh_name = (uint32_t)nm_reladyn; sh[i].sh_type = SHT_RELA;
        sh[i].sh_flags = SHF_ALLOC; sh[i].sh_addr = v_reladyn;
        sh[i].sh_offset = (uint64_t)reladyn_off; sh[i].sh_size = (uint64_t)reladyn_size;
        sh[i].sh_link = (uint32_t)sh_dynsym; sh[i].sh_addralign = 8; sh[i].sh_entsize = 24; i++;
        sh[i].sh_name = (uint32_t)nm_hash; sh[i].sh_type = SHT_HASH;
        sh[i].sh_flags = SHF_ALLOC; sh[i].sh_addr = v_hash;
        sh[i].sh_offset = (uint64_t)hash_off; sh[i].sh_size = (uint64_t)hash_size;
        sh[i].sh_link = (uint32_t)sh_dynsym; sh[i].sh_addralign = 4; sh[i].sh_entsize = 4; i++;
        sh[i].sh_name = (uint32_t)nm_plt; sh[i].sh_type = SHT_PROGBITS;
        sh[i].sh_flags = SHF_ALLOC | SHF_EXECINSTR; sh[i].sh_addr = v_plt;
        sh[i].sh_offset = (uint64_t)plt_off; sh[i].sh_size = (uint64_t)plt_size;
        sh[i].sh_addralign = 16; i++;
        sh[i].sh_name = (uint32_t)nm_text; sh[i].sh_type = SHT_PROGBITS;
        sh[i].sh_flags = SHF_ALLOC | SHF_EXECINSTR; sh[i].sh_addr = v_text;
        sh[i].sh_offset = (uint64_t)text_off; sh[i].sh_size = (uint64_t)text_size;
        sh[i].sh_addralign = 16; i++;
        sh[i].sh_name = (uint32_t)nm_rodata; sh[i].sh_type = SHT_PROGBITS;
        sh[i].sh_flags = SHF_ALLOC; sh[i].sh_addr = v_rodata;
        sh[i].sh_offset = (uint64_t)rodata_off; sh[i].sh_size = (uint64_t)rodata_size;
        sh[i].sh_addralign = 16; i++;
        sh[i].sh_name = (uint32_t)nm_dynamic; sh[i].sh_type = SHT_DYNAMIC;
        sh[i].sh_flags = SHF_ALLOC | SHF_WRITE; sh[i].sh_addr = v_dynamic;
        sh[i].sh_offset = (uint64_t)(rw_base - RX); sh[i].sh_size = (uint64_t)(dynn * 16);
        sh[i].sh_link = (uint32_t)sh_dynstr; sh[i].sh_addralign = 8; sh[i].sh_entsize = 16; i++;
        sh[i].sh_name = (uint32_t)nm_got; sh[i].sh_type = SHT_PROGBITS;
        sh[i].sh_flags = SHF_ALLOC | SHF_WRITE; sh[i].sh_addr = v_got;
        sh[i].sh_offset = (uint64_t)(rw_base - RX + got_off); sh[i].sh_size = (uint64_t)got_size;
        sh[i].sh_addralign = 8; sh[i].sh_entsize = 8; i++;
        sh[i].sh_name = (uint32_t)nm_data; sh[i].sh_type = SHT_PROGBITS;
        sh[i].sh_flags = SHF_ALLOC | SHF_WRITE; sh[i].sh_addr = v_data;
        sh[i].sh_offset = (uint64_t)(rw_base - RX + data_off); sh[i].sh_size = (uint64_t)data_size;
        sh[i].sh_addralign = (uint64_t)max_ad; i++;
        sh[i].sh_name = (uint32_t)nm_bss; sh[i].sh_type = SHT_NOBITS;
        sh[i].sh_flags = SHF_ALLOC | SHF_WRITE; sh[i].sh_addr = v_bss;
        sh[i].sh_offset = (uint64_t)(rw_base - RX + bss_off); sh[i].sh_size = (uint64_t)bss_size;
        sh[i].sh_addralign = (uint64_t)max_ab; i++;
        if (tls_memsz) {
            sh[i].sh_name = (uint32_t)nm_tdata; sh[i].sh_type = SHT_PROGBITS;
            sh[i].sh_flags = SHF_ALLOC | SHF_WRITE | SHF_TLS; sh[i].sh_addr = v_tdata;
            sh[i].sh_offset = (uint64_t)(rw_base - RX + tdata_off); sh[i].sh_size = (uint64_t)tdata_size;
            sh[i].sh_addralign = tls_align; i++;
            sh[i].sh_name = (uint32_t)nm_tbss; sh[i].sh_type = SHT_NOBITS;
            sh[i].sh_flags = SHF_ALLOC | SHF_WRITE | SHF_TLS; sh[i].sh_addr = v_tbss;
            sh[i].sh_offset = (uint64_t)(rw_base - RX + tbss_off); sh[i].sh_size = (uint64_t)tbss_size;
            sh[i].sh_addralign = tls_align; i++;
        }
        sh[i].sh_name = (uint32_t)nm_shstr; sh[i].sh_type = SHT_STRTAB;
        sh[i].sh_offset = (uint64_t)shstr_off; sh[i].sh_size = (uint64_t)shstr_len;
        sh[i].sh_addralign = 1;
    }

    Phdr* ph = (Phdr*)(img + 64);
    int nph = 0;
    ph[nph].p_type = 6 /*PT_PHDR*/; ph[nph].p_flags = PF_R;
    ph[nph].p_offset = 64; ph[nph].p_vaddr = RX + 64; ph[nph].p_paddr = RX + 64;
    ph[nph].p_filesz = (uint64_t)(7 * 56); ph[nph].p_memsz = (uint64_t)(7 * 56); ph[nph].p_align = 8;
    nph++;
    if (!shared) {
    ph[nph].p_type = PT_INTERP; ph[nph].p_flags = PF_R;
    ph[nph].p_offset = (uint64_t)interp_off; ph[nph].p_vaddr = v_interp; ph[nph].p_paddr = v_interp;
    ph[nph].p_filesz = (uint64_t)interp_size; ph[nph].p_memsz = (uint64_t)interp_size; ph[nph].p_align = 1;
    nph++;
    }
    ph[nph].p_type = PT_LOAD; ph[nph].p_flags = PF_R | PF_X;
    ph[nph].p_offset = 0; ph[nph].p_vaddr = RX; ph[nph].p_paddr = RX;
    ph[nph].p_filesz = (uint64_t)rx_end; ph[nph].p_memsz = (uint64_t)rx_end; ph[nph].p_align = 0x1000;
    nph++;
    ph[nph].p_type = PT_LOAD; ph[nph].p_flags = PF_R | PF_W;
    ph[nph].p_offset = rw_base - RX; ph[nph].p_vaddr = rw_base; ph[nph].p_paddr = rw_base;
    ph[nph].p_filesz = (uint64_t)rw_filesz; ph[nph].p_memsz = (uint64_t)rw_memsz; ph[nph].p_align = 0x1000;
    nph++;
    ph[nph].p_type = PT_DYNAMIC; ph[nph].p_flags = PF_R | PF_W;
    ph[nph].p_offset = rw_base - RX; ph[nph].p_vaddr = v_dynamic; ph[nph].p_paddr = v_dynamic;
    ph[nph].p_filesz = (uint64_t)(dynn * 16); ph[nph].p_memsz = (uint64_t)(dynn * 16); ph[nph].p_align = 8;
    nph++;
    if (tls_memsz) {
        ph[nph].p_type = PT_TLS; ph[nph].p_flags = PF_R;
        ph[nph].p_offset = (uint64_t)(rw_base - RX + tdata_off);
        ph[nph].p_vaddr = v_tdata; ph[nph].p_paddr = v_tdata;
        ph[nph].p_filesz = (uint64_t)tdata_size; ph[nph].p_memsz = tls_memsz;
        ph[nph].p_align = tls_align;
        nph++;
    }
    ph[nph].p_type = PT_GNU_STACK; ph[nph].p_flags = PF_R | PF_W;
    ph[nph].p_offset = 0; ph[nph].p_vaddr = 0; ph[nph].p_paddr = 0;
    ph[nph].p_filesz = 0; ph[nph].p_memsz = 0; ph[nph].p_align = 16;
    nph++;
    eh->e_phnum = (uint16_t)nph;

    FILE* f = fopen(out_path, "wb");
    if (!f) { diag_error(0, 0, "cannot open '%s'", out_path); return 1; }
    fwrite(img, 1, (size_t)total, f);
    fclose(f);
    chmod(out_path, 0755);
    free(img); free(rx); free(rw);
    return 0;
}
