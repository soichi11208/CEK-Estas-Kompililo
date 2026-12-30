#include "asm.h"
#include "common.h"
#include "diag.h"
#include <string.h>
#include <stdlib.h>
#include <stdint.h>
#include <ctype.h>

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
static void buf_u32(Buf* b, uint32_t v) { for (int i = 0; i < 4; i++) buf_u8(b, (unsigned)(v >> (8 * i))); }
static void buf_u64(Buf* b, uint64_t v) { for (int i = 0; i < 8; i++) buf_u8(b, (unsigned)(v >> (8 * i))); }
static void buf_bytes(Buf* b, const void* p, size_t n) { buf_grow(b, n); memcpy(b->buf + b->len, p, n); b->len += n; }
static void buf_zeros(Buf* b, size_t n) { buf_grow(b, n); memset(b->buf + b->len, 0, n); b->len += n; }
static void buf_pad(Buf* b, size_t align, unsigned fill) {
    if (align < 1) return;
    while (b->len % align) buf_u8(b, fill);
}

typedef struct {
    char name[MAX_IDENT];
    int section;      // SEC_*
    long long offset;
    long long size;
    int is_func;
    int is_global;
    int defined;
} Sym;

typedef struct {
    int section;      // 再配置を置くセクション
    int offset;
    char sym[MAX_IDENT];
    int type;
    long long addend;
    int resolved;     // 同一セクション内で解決済みなら 1
    long long value;  // 解決値 (セクション先頭からの相対)
} Reloc;

static Sym* g_syms;
static int g_n_syms, g_cap_syms;
static Reloc* g_relocs;
static int g_n_relocs, g_cap_relocs;
static Buf g_sec[SEC_COUNT];
static int g_sec_align[SEC_COUNT];
static int g_cur_sec;
static char g_file_name[256];
typedef struct { char name[MAX_IDENT]; char target[MAX_IDENT]; } AsmAlias;
static AsmAlias g_aliases[512];
static int g_nalias;

static int g_asm_errors;
static int* g_sym_hash;
static int g_sym_hash_cap;

static uint32_t asm_hash_str(const char* s) {
    uint32_t h = 2166136261u;
    for (; *s; s++) {
        h ^= (unsigned char)*s;
        h *= 16777619u;
    }
    return h;
}

static void asm_sym_hash_rebuild(int new_cap) {
    free(g_sym_hash);
    g_sym_hash_cap = new_cap;
    g_sym_hash = xmalloc(sizeof(int) * (size_t)new_cap);
    for (int i = 0; i < new_cap; i++) g_sym_hash[i] = -1;
    uint32_t mask = (uint32_t)(new_cap - 1);
    for (int i = 0; i < g_n_syms; i++) {
        uint32_t idx = asm_hash_str(g_syms[i].name) & mask;
        while (g_sym_hash[idx] >= 0) idx = (idx + 1) & mask;
        g_sym_hash[idx] = i;
    }
}

static void asm_sym_hash_reset(void) {
    if (!g_sym_hash || g_sym_hash_cap < 4096) {
        asm_sym_hash_rebuild(4096);
    } else {
        for (int i = 0; i < g_sym_hash_cap; i++) g_sym_hash[i] = -1;
    }
}

static int find_sym(const char* name) {
    if (!g_sym_hash) return -1;
    uint32_t mask = (uint32_t)(g_sym_hash_cap - 1);
    uint32_t idx = asm_hash_str(name) & mask;
    while (g_sym_hash[idx] >= 0) {
        int slot = g_sym_hash[idx];
        if (strcmp(g_syms[slot].name, name) == 0) return slot;
        idx = (idx + 1) & mask;
    }
    return -1;
}
static int add_sym(const char* name) {
    if (!g_sym_hash) asm_sym_hash_reset();
    uint32_t mask = (uint32_t)(g_sym_hash_cap - 1);
    uint32_t idx = asm_hash_str(name) & mask;
    while (g_sym_hash[idx] >= 0) {
        int slot = g_sym_hash[idx];
        if (strcmp(g_syms[slot].name, name) == 0) return slot;
        idx = (idx + 1) & mask;
    }
    if (g_n_syms >= g_cap_syms) {
        g_cap_syms = g_cap_syms ? g_cap_syms * 2 : 512;
        g_syms = xrealloc(g_syms, sizeof(Sym) * (size_t)g_cap_syms);
    }
    int slot = g_n_syms++;
    Sym* s = &g_syms[slot];
    memset(s, 0, sizeof(*s));
    snprintf(s->name, sizeof(s->name), "%s", name);
    s->section = SEC_UND;
    s->defined = 0;
    if (g_n_syms * 2 >= g_sym_hash_cap) {
        asm_sym_hash_rebuild(g_sym_hash_cap * 2);
    } else {
        g_sym_hash[idx] = slot;
    }
    return slot;
}
static void add_reloc(int section, int offset, const char* sym, int type, long long addend) {
    add_sym(sym);   // 未定義シンボルは UND として登録しておく
    if (g_n_relocs >= g_cap_relocs) {
        g_cap_relocs = g_cap_relocs ? g_cap_relocs * 2 : 256;
        g_relocs = xrealloc(g_relocs, sizeof(Reloc) * (size_t)g_cap_relocs);
    }
    Reloc* r = &g_relocs[g_n_relocs++];
    r->section = section;
    r->offset = offset;
    size_t sl = strlen(sym);
    if (sl >= MAX_IDENT) sl = MAX_IDENT - 1;
    memcpy(r->sym, sym, sl);
    r->sym[sl] = '\0';
    r->type = type;
    r->addend = addend;
    r->resolved = 0;
    r->value = 0;
}
static void as_err(int line, const char* msg) {
    diag_error(line, 0, "assembler: %s", msg);
    g_asm_errors++;
}

enum { OP_NONE, OP_REG, OP_IMM, OP_MEM, OP_LABEL };
enum { RK_GP, RK_XMM, RK_ST, RK_SEG };

typedef struct {
    int kind;
    int reg;        // レジスタ番号
    int regclass;   // RK_*
    int size;       // 8/16/32/64 (GP), 32/64 (XMM は 128 だが要素幅で 4/8)
    long long imm;
    int base, index, scale;   // base/index = レジスタ番号 (GP), -1 = なし
    int disp;
    char sym[MAX_IDENT];      // シンボル (即値 / rip 相対 / ラベル)
    char modifier[16];        // @GOTPCREL / @PLT など
    int seg;                  // セグメントプレフィックス
    int rip;                  // RIP 相対
    int indirect;             // *%reg / *mem
} Operand;

static const char* gp64[] = { "rax","rcx","rdx","rbx","rsp","rbp","rsi","rdi",
                              "r8","r9","r10","r11","r12","r13","r14","r15" };
static const char* gp32[] = { "eax","ecx","edx","ebx","esp","ebp","esi","edi",
                              "r8d","r9d","r10d","r11d","r12d","r13d","r14d","r15d" };
static const char* gp16[] = { "ax","cx","dx","bx","sp","bp","si","di",
                              "r8w","r9w","r10w","r11w","r12w","r13w","r14w","r15w" };
static const char* gp8[]  = { "al","cl","dl","bl","spl","bpl","sil","dil",
                              "r8b","r9b","r10b","r11b","r12b","r13b","r14b","r15b" };
static const char* gp8h[] = { "ah","ch","dh","bh" };

static int reg_lookup(const char* name, int* size, int* cls) {
    char c0 = name[0];
    if (c0 == 'r') {
        char c1 = name[1];
        if (c1 == 'a' && name[2] == 'x' && !name[3]) { *size = 64; *cls = RK_GP; return 0; }
        if (c1 == 'c' && name[2] == 'x' && !name[3]) { *size = 64; *cls = RK_GP; return 1; }
        if (c1 == 'd') {
            if (name[2] == 'x' && !name[3]) { *size = 64; *cls = RK_GP; return 2; }
            if (name[2] == 'i' && !name[3]) { *size = 64; *cls = RK_GP; return 7; }
        }
        if (c1 == 'b') {
            if (name[2] == 'p' && !name[3]) { *size = 64; *cls = RK_GP; return 5; }
            if (name[2] == 'x' && !name[3]) { *size = 64; *cls = RK_GP; return 3; }
        }
        if (c1 == 's') {
            if (name[2] == 'p' && !name[3]) { *size = 64; *cls = RK_GP; return 4; }
            if (name[2] == 'i' && !name[3]) { *size = 64; *cls = RK_GP; return 6; }
        }
        if (c1 >= '8' && c1 <= '9') {
            int r = c1 - '0';
            if (!name[2]) { *size = 64; *cls = RK_GP; return r; }
            if (name[2] == 'd' && !name[3]) { *size = 32; *cls = RK_GP; return r; }
            if (name[2] == 'w' && !name[3]) { *size = 16; *cls = RK_GP; return r; }
            if (name[2] == 'b' && !name[3]) { *size = 8;  *cls = RK_GP; return r; }
        }
        if (c1 == '1' && name[2] >= '0' && name[2] <= '5') {
            int r = 10 + (name[2] - '0');
            if (!name[3]) { *size = 64; *cls = RK_GP; return r; }
            if (name[3] == 'd' && !name[4]) { *size = 32; *cls = RK_GP; return r; }
            if (name[3] == 'w' && !name[4]) { *size = 16; *cls = RK_GP; return r; }
            if (name[3] == 'b' && !name[4]) { *size = 8;  *cls = RK_GP; return r; }
        }
    } else if (c0 == 'e') {
        char c1 = name[1];
        if (c1 == 'a' && name[2] == 'x' && !name[3]) { *size = 32; *cls = RK_GP; return 0; }
        if (c1 == 'c' && name[2] == 'x' && !name[3]) { *size = 32; *cls = RK_GP; return 1; }
        if (c1 == 'd') {
            if (name[2] == 'x' && !name[3]) { *size = 32; *cls = RK_GP; return 2; }
            if (name[2] == 'i' && !name[3]) { *size = 32; *cls = RK_GP; return 7; }
        }
        if (c1 == 'b') {
            if (name[2] == 'p' && !name[3]) { *size = 32; *cls = RK_GP; return 5; }
            if (name[2] == 'x' && !name[3]) { *size = 32; *cls = RK_GP; return 3; }
        }
        if (c1 == 's') {
            if (name[2] == 'p' && !name[3]) { *size = 32; *cls = RK_GP; return 4; }
            if (name[2] == 'i' && !name[3]) { *size = 32; *cls = RK_GP; return 6; }
        }
    } else if (c0 == 'x' && name[1] == 'm' && name[2] == 'm') {
        int n = atoi(name + 3);
        if (n >= 0 && n < 16) { *size = 128; *cls = RK_XMM; return n; }
    }
    for (int i = 0; i < 16; i++) {
        if (strcmp(name, gp16[i]) == 0) { *size = 16; *cls = RK_GP; return i; }
        if (strcmp(name, gp8[i]) == 0)  { *size = 8;  *cls = RK_GP; return i; }
    }
    for (int i = 0; i < 4; i++)
        if (strcmp(name, gp8h[i]) == 0) { *size = 8; *cls = RK_GP; return 4 + i; }
    if (strcmp(name, "st") == 0) { *size = 80; *cls = RK_ST; return 0; }
    if (strncmp(name, "st(", 3) == 0) {
        int n = atoi(name + 3);
        if (n >= 0 && n < 8) { *size = 80; *cls = RK_ST; return n; }
    }
    return -1;
}

// 文字列をトップレベルのカンマで分割
static int split_operands(char* s, char** out, int max) {
    int n = 0, depth = 0;
    char* start = s;
    for (char* p = s;; p++) {
        char ch = *p;
        if (ch == '(' || ch == '[') depth++;
        else if (ch == ')' || ch == ']') depth--;
        else if ((ch == ',' && depth == 0) || ch == '\0') {
            char* q = start;
            char* e = p;
            while (q < e && (*q == ' ' || *q == '\t')) q++;
            while (e > q && (e[-1] == ' ' || e[-1] == '\t')) e--;
            *e = '\0';
            if (n < max) out[n++] = q;
            if (ch == '\0') break;
            start = p + 1;
        }
    }
    return n;
}

static long long parse_imm_str(const char* s, int* ok) {
    *ok = 1;
    int neg = 0;
    while (*s == ' ') s++;
    if (*s == '-') { neg = 1; s++; }
    else if (*s == '+') s++;
    unsigned long long v = 0;
    if (s[0] == '0' && (s[1] == 'x' || s[1] == 'X')) {
        s += 2;
        for (;;) {
            unsigned char c = (unsigned char)*s;
            if (c >= '0' && c <= '9') v = (v << 4) + (unsigned)(c - '0');
            else if (c >= 'a' && c <= 'f') v = (v << 4) + (unsigned)(c - 'a' + 10);
            else if (c >= 'A' && c <= 'F') v = (v << 4) + (unsigned)(c - 'A' + 10);
            else break;
            s++;
        }
    } else if (s[0] == '0' && s[1] >= '0' && s[1] <= '9') {
        s++;
        while (*s >= '0' && *s <= '7') { v = (v << 3) + (unsigned)(*s - '0'); s++; }
    } else {
        if (*s < '0' || *s > '9') { *ok = 0; return 0; }
        while (*s >= '0' && *s <= '9') { v = v * 10 + (unsigned)(*s - '0'); s++; }
    }
    while (*s == ' ') s++;
    if (*s != '\0') *ok = 0;
    return neg ? -(long long)v : (long long)v;
}

static void parse_operand(const char* text, Operand* o) {
    o->kind = OP_NONE;
    o->reg = 0; o->regclass = 0; o->size = 0; o->imm = 0;
    o->base = -1; o->index = -1; o->scale = 1; o->disp = 0;
    o->sym[0] = '\0'; o->modifier[0] = '\0';
    o->seg = 0; o->rip = 0; o->indirect = 0;
    const char* p = text;
    while (*p == ' ' || *p == '\t') p++;
    if (*p == '\0') return;

    if (*p == '*') { o->indirect = 1; p++; }

    if (*p == '%') {
        if ((p[1] == 'f' || p[1] == 'g') && p[2] == 's' && p[3] == ':') {
            o->seg = (p[1] == 'f') ? 0x64 : 0x65;
            p += 4;
            while (*p == ' ') p++;
            int ok = 0;
            long long disp = parse_imm_str(p, &ok);
            o->kind = OP_MEM;
            o->disp = ok ? (int)disp : 0;
            return;
        }
        char name[32];
        int n = 0;
        p++;
        while (*p && n < 30) {
            unsigned char ch = (unsigned char)*p;
            if ((ch >= 'a' && ch <= 'z') || (ch >= '0' && ch <= '9') || (ch >= 'A' && ch <= 'Z')) {
                name[n++] = (char)ch; p++;
            } else if (ch == '(') {
                name[n++] = *p++;
                while (*p != ')' && *p && n < 30) name[n++] = *p++;
                if (*p == ')' && n < 30) name[n++] = *p++;
                break;
            } else break;
        }
        name[n] = '\0';
        int sz, cls;
        int r = reg_lookup(name, &sz, &cls);
        if (r < 0) { o->kind = OP_NONE; return; }
        o->kind = OP_REG; o->reg = r; o->size = sz; o->regclass = cls;
        if (*p == '(') o->kind = OP_MEM;
        return;
    }

    if (*p == '$') {
        p++;
        int ok = 0;
        long long v = parse_imm_str(p, &ok);
        if (ok) { o->kind = OP_IMM; o->imm = v; return; }
        int n = 0;
        while (*p && *p != '+' && *p != '-' && *p != ' ' && *p != '\t' && n < MAX_IDENT - 1) o->sym[n++] = *p++;
        o->sym[n] = '\0';
        o->kind = OP_IMM;
        o->imm = 0;
        if (*p == '+' || *p == '-') { int ok2; o->imm = parse_imm_str(p, &ok2); }
        return;
    }

    unsigned char c0 = (unsigned char)*p;
    if ((c0 >= 'a' && c0 <= 'z') || (c0 >= 'A' && c0 <= 'Z') || c0 == '_' || c0 == '.') {
        int has_paren = 0;
        const char* q = p;
        while (*q && *q != ' ' && *q != '\t') { if (*q == '(') { has_paren = 1; break; } q++; }
        if (!has_paren) {
            int n = 0;
            while (*p && *p != ' ' && *p != '\t' && *p != '@' && n < MAX_IDENT - 1) o->sym[n++] = *p++;
            o->sym[n] = '\0';
            if (*p == '@') {   // __tls_get_addr@PLT など
                p++;
                int mn = 0;
                while (*p && (isalnum((unsigned char)*p) || *p == '_') && mn < 15) o->modifier[mn++] = *p++;
                o->modifier[mn] = '\0';
                while (*p == ' ' || *p == '\t') p++;
            }
            o->kind = OP_LABEL;
            return;
        }
    }

    // メモリ: [disp](base[,index[,scale]]) / sym(%rip)
    o->kind = OP_MEM;
    int ok = 0;
    long long disp = 0;
    if (*p == '-' || *p == '+' || (*p >= '0' && *p <= '9')) {
        disp = parse_imm_str(p, &ok);
        while (*p && *p != '(') p++;
    } else if (*p != '(') {
        int n = 0;
        while (*p && *p != '(' && *p != '+' && *p != '-' && *p != ' ' && *p != '@' && n < MAX_IDENT - 1) o->sym[n++] = *p++;
        o->sym[n] = '\0';
        if (*p == '@') {
            p++;
            int mn = 0;
            while (*p && (isalnum((unsigned char)*p) || *p == '_') && mn < 15) o->modifier[mn++] = *p++;
            o->modifier[mn] = '\0';
        }
        if (*p == '+' || *p == '-') disp = parse_imm_str(p, &ok);
        while (*p && *p != '(') p++;
    }
    o->disp = (int)disp;
    if (*p == '(') {
        p++;
        char rn[32]; int n = 0;
        while (*p && *p != ')' && *p != ',' && n < 31) rn[n++] = *p++;
        rn[n] = '\0';
        if (rn[0] == '%' && rn[1] == 'r' && rn[2] == 'i' && rn[3] == 'p' && !rn[4]) { o->rip = 1; }
        else {
            int sz, cls;
            int r = reg_lookup(rn[0] == '%' ? rn + 1 : rn, &sz, &cls);
            o->base = (r >= 0) ? r : -1;
        }
        if (*p == ',') {
            p++;
            n = 0;
            while (*p && *p != ')' && *p != ',' && n < 31) rn[n++] = *p++;
            rn[n] = '\0';
            int sz, cls;
            int r = reg_lookup(rn[0] == '%' ? rn + 1 : rn, &sz, &cls);
            o->index = (r >= 0) ? r : -1;
            if (*p == ',') {
                p++;
                int scv = 0;
                while (*p >= '0' && *p <= '9') { scv = scv * 10 + (*p - '0'); p++; }
                while (*p && *p != ')') p++;
                o->scale = scv ? scv : 1;
            }
        }
        if (*p == ')') p++;
    }
}

// 命令は「レガシープレフィックス」「REX」「本体」の順に組み立てる。
static int g_pass;   // 1 = サイズ計算, 2 = 出力

typedef struct {
    int body_off;
    char sym[MAX_IDENT];
    int type;
    long long addend;
} PendingReloc;

typedef struct {
    struct { char buf[16]; int len; } pre;
    struct { char buf[32]; int len; } body;
    int rex_w, rex_r, rex_x, rex_b, force_rex;
    PendingReloc prel[4];
    int n_prel;
    int seg;
} Inst;

static void inst_init(Inst* I) {
    I->pre.len = 0;
    I->body.len = 0;
    I->rex_w = I->rex_r = I->rex_x = I->rex_b = I->force_rex = 0;
    I->n_prel = 0;
    I->seg = 0;
}
static void inst_reloc(Inst* I, int body_off, const char* sym, int type, long long addend) {
    if (I->n_prel >= 4) return;
    PendingReloc* r = &I->prel[I->n_prel++];
    r->body_off = body_off;
    size_t sl = strlen(sym);
    if (sl >= MAX_IDENT) sl = MAX_IDENT - 1;
    memcpy(r->sym, sym, sl);
    r->sym[sl] = '\0';
    r->type = type;
    r->addend = addend;
}
static void i_pre(Inst* I, unsigned v) {
    if (I->pre.len < (int)sizeof(I->pre.buf)) I->pre.buf[I->pre.len++] = (char)(v & 0xff);
}
static void i_b(Inst* I, unsigned v) {
    if (I->body.len < (int)sizeof(I->body.buf)) I->body.buf[I->body.len++] = (char)(v & 0xff);
}
static void i_d32(Inst* I, uint32_t v) { for (int i = 0; i < 4; i++) i_b(I, (v >> (8 * i)) & 0xff); }
static void i_d64(Inst* I, uint64_t v) { for (int i = 0; i < 8; i++) i_b(I, (v >> (8 * i)) & 0xff); }

// reg_field は REX 拡張ビットを含むレジスタ番号。
static int modifier_reloc(const char* mod);

static void i_rm(Inst* I, int reg_field, Operand* m, int line, int sec, int sizing) {
    if (reg_field >= 8) I->rex_r = 1;
    if (m->kind == OP_REG) {
        if (m->reg >= 8) I->rex_b = 1;
        i_b(I, (unsigned)(0xC0 | ((reg_field & 7) << 3) | (m->reg & 7)));
        return;
    }
    if (m->kind != OP_MEM) {
        as_err(line, "expected register or memory operand");
        i_b(I, 0xC0);
        return;
    }
    if (m->index >= 8) I->rex_x = 1;
    if (m->base >= 8) I->rex_b = 1;
    if (m->rip) {
        i_b(I, (unsigned)(((reg_field & 7) << 3) | 5));
        int pos = I->body.len;
        i_d32(I, 0);
        if (!sizing) {
            int si = find_sym(m->sym);
            int mt = modifier_reloc(m->modifier);
            if (mt) {
                inst_reloc(I, pos, m->sym, mt, -4 + m->disp);
            } else if (m->modifier[0] && strcmp(m->modifier, "GOTPCREL") == 0) {
                inst_reloc(I, pos, m->sym, R_X86_64_GOTPCREL, -4 + m->disp);
            } else if (si >= 0 && g_syms[si].defined && g_syms[si].section == sec && g_pass == 2) {
                inst_reloc(I, pos, m->sym, 0xFFFF, m->disp);   // 同一セクション内で直接解決
            } else {
                inst_reloc(I, pos, m->sym, R_X86_64_PC32, -4 + m->disp);
            }
        }
        return;
    }
    if (m->sym[0] && m->base < 0 && m->index < 0) {   // 絶対アドレス (base/index なし)
        i_b(I, (unsigned)(((reg_field & 7) << 3) | 4));
        i_b(I, 0x25);
        int pos = I->body.len;
        i_d32(I, 0);
        if (!sizing) inst_reloc(I, pos, m->sym, R_X86_64_32S, m->disp);
        return;
    }
    if (m->base < 0 && m->index < 0) {
        i_b(I, (unsigned)(((reg_field & 7) << 3) | 4));
        i_b(I, 0x25);
        i_d32(I, (uint32_t)m->disp);
        return;
    }
    int tls_rel = modifier_reloc(m->modifier);
    int is_tpoff = (tls_rel == R_X86_64_TPOFF32 || tls_rel == R_X86_64_DTPOFF32);
    int mod = 0;
    if (is_tpoff) mod = 2;   // disp32 に再配置を置く
    else if (m->disp == 0 && (m->base >= 0) && (m->base & 7) != 5 && m->index < 0) mod = 0;
    else if (m->disp >= -128 && m->disp <= 127) mod = 1;
    else mod = 2;
    int need_sib = (m->index >= 0) || (m->base < 0) || ((m->base & 7) == 4);
    if (!need_sib) {
        i_b(I, (unsigned)((mod << 6) | ((reg_field & 7) << 3) | (m->base & 7)));
    } else {
        i_b(I, (unsigned)((mod << 6) | ((reg_field & 7) << 3) | 4));
        int ss = m->scale == 8 ? 3 : m->scale == 4 ? 2 : m->scale == 2 ? 1 : 0;
        int idx = (m->index >= 0) ? (m->index & 7) : 4;
        int bs = (m->base >= 0) ? (m->base & 7) : 5;
        i_b(I, (unsigned)((ss << 6) | (idx << 3) | bs));
    }
    if (mod == 1) i_b(I, (unsigned)(m->disp & 0xff));
    else if (mod == 2) {
        int pos = I->body.len;
        i_d32(I, (uint32_t)m->disp);
        if (is_tpoff && !sizing) inst_reloc(I, pos, m->sym, tls_rel, m->disp);
    }
}

// @tlsgd などのモディファイアを再配置型に変換する (0 = 対象外)
static int modifier_reloc(const char* mod) {
    if (!mod[0]) return 0;
    if (strcmp(mod, "tlsgd") == 0) return R_X86_64_TLSGD;
    if (strcmp(mod, "tlsld") == 0) return R_X86_64_TLSLD;
    if (strcmp(mod, "gottpoff") == 0) return R_X86_64_GOTTPOFF;
    if (strcmp(mod, "dtpoff") == 0 || strcmp(mod, "dtpoff32") == 0) return R_X86_64_DTPOFF32;
    if (strcmp(mod, "tpoff") == 0) return R_X86_64_TPOFF32;
    return 0;
}

static void i_emit(Inst* I, int sec, int sizing) {
    Buf* out = &g_sec[sec];
    int base = out->len;
    if (I->seg) buf_u8(out, (unsigned)I->seg);
    if (I->pre.len) buf_bytes(out, I->pre.buf, I->pre.len);
    int rex_len = (I->rex_w || I->rex_r || I->rex_x || I->rex_b || I->force_rex) ? 1 : 0;
    if (rex_len)
        buf_u8(out, (unsigned)(0x40 | (I->rex_w ? 8 : 0) | (I->rex_r ? 4 : 0) |
                               (I->rex_x ? 2 : 0) | (I->rex_b ? 1 : 0)));
    if (I->body.len) buf_bytes(out, I->body.buf, I->body.len);
    if (!sizing) {
        for (int i = 0; i < I->n_prel; i++) {
            int off = base + I->pre.len + rex_len + I->prel[i].body_off;
            if (I->prel[i].type == 0xFFFF) {   // 同一セクション内で直接解決
                int si = find_sym(I->prel[i].sym);
                if (si >= 0 && g_syms[si].defined) {
                    long long target = g_syms[si].offset + I->prel[i].addend;
                    int64_t v = target - (long long)(off + 4);
                    memcpy(out->buf + off, &v, 4);
                    continue;
                }
                add_reloc(sec, off, I->prel[i].sym, R_X86_64_PC32, -4 + I->prel[i].addend);
                continue;
            }
            add_reloc(sec, off, I->prel[i].sym, I->prel[i].type, I->prel[i].addend);
        }
    }
}

static int gp_rex(int r) { return r >= 8 ? 1 : 0; }

static void set_size_prefix(Inst* I, int osz, int is_sse_int) {
    if (osz == 16) i_pre(I, 0x66);
    (void)is_sse_int;
}

static int cc_of(const char* name) {
    static const char* ccnames[] = { "o","no","b","ae","e","ne","be","a","s","ns","p","np","l","ge","le","g" };
    for (int i = 0; i < 16; i++) if (strcmp(name, ccnames[i]) == 0) return i;
    if (!strcmp(name, "c")) return 2;    // jc = jb
    if (!strcmp(name, "nc")) return 3;   // jnc = jae
    if (!strcmp(name, "z")) return 4;    // jz = je
    if (!strcmp(name, "nz")) return 5;   // jnz = jne
    if (!strcmp(name, "nae")) return 2;
    if (!strcmp(name, "nb")) return 3;
    if (!strcmp(name, "na")) return 6;
    if (!strcmp(name, "nbe")) return 7;
    if (!strcmp(name, "pe")) return 10;
    if (!strcmp(name, "po")) return 11;
    if (!strcmp(name, "nge")) return 12;
    if (!strcmp(name, "nl")) return 13;
    if (!strcmp(name, "ng")) return 14;
    if (!strcmp(name, "nle")) return 15;
    return -1;
}

static void encode_insn(int sec, const char* mn, Operand* o, int n, int line, int sizing) {
    Inst I;
    inst_init(&I);
    if (mn[0] == 'c' && strcmp(mn, "callq") == 0) mn = "call";
    else if (mn[0] == 'j' && strcmp(mn, "jmpq") == 0) mn = "jmp";
    else if (mn[0] == 'r' && strcmp(mn, "retq") == 0) mn = "ret";
    for (int i = 0; i < n; i++) if (o[i].seg) I.seg = o[i].seg;

    if (mn[0] == 'j' && strcmp(mn, "jmp") != 0) {
        int cc = cc_of(mn + 1);
        if (cc >= 0) {
            i_b(&I, 0x0F); i_b(&I, (unsigned)(0x80 + cc));
            int pos = I.body.len;
            i_d32(&I, 0);
            if (!sizing && o[0].kind == OP_LABEL) {
                int si = find_sym(o[0].sym);
                if (si >= 0 && g_syms[si].defined && g_syms[si].section == sec && g_pass == 2)
                    inst_reloc(&I, pos, o[0].sym, 0xFFFF, 0);
                else inst_reloc(&I, pos, o[0].sym, R_X86_64_PC32, -4);
            }
            i_emit(&I, sec, sizing);
            return;
        }
    }
    if (strncmp(mn, "set", 3) == 0) {
        int cc = cc_of(mn + 3);
        if (cc >= 0) {
            i_b(&I, 0x0F); i_b(&I, (unsigned)(0x90 + cc));
            i_rm(&I, 0, &o[0], line, sec, sizing);
            i_emit(&I, sec, sizing);
            return;
        }
    }
    if (strcmp(mn, "jmp") == 0 || strcmp(mn, "call") == 0) {
        int is_call = (mn[0] == 'c');
        if (n > 0 && (o[0].kind != OP_LABEL || o[0].indirect)) {
            i_b(&I, 0xFF);
            i_rm(&I, is_call ? 2 : 4, &o[0], line, sec, sizing);
            i_emit(&I, sec, sizing);
            return;
        }
        i_b(&I, (unsigned)(is_call ? 0xE8 : 0xE9));
        int pos = I.body.len;
        i_d32(&I, 0);
        if (!sizing) {
            int si = find_sym(o[0].sym);
            if (si >= 0 && g_syms[si].defined && g_syms[si].section == sec && g_pass == 2)
                inst_reloc(&I, pos, o[0].sym, 0xFFFF, 0);
            else inst_reloc(&I, pos, o[0].sym, is_call ? R_X86_64_PLT32 : R_X86_64_PC32, -4);
        }
        i_emit(&I, sec, sizing);
        return;
    }

    int len = (int)strlen(mn);
    char suf = mn[len - 1];
    int osz = 0;
    if (suf == 'q') osz = 64;
    else if (suf == 'l') osz = 32;
    else if (suf == 'w') osz = 16;
    else if (suf == 'b' && len > 1 && strcmp(mn, "setb") != 0 &&
             strcmp(mn, "sub") != 0 && strcmp(mn, "sbb") != 0 &&
             strcmp(mn, "subb") != 0 && strcmp(mn, "sbbb") != 0) osz = 8;
    char base[32];
    if (osz) { memcpy(base, mn, (size_t)(len - 1)); base[len - 1] = '\0'; }
    else snprintf(base, sizeof(base), "%s", mn);
    if (!osz) {
        for (int i = 0; i < n; i++)
            if (o[i].kind == OP_REG && o[i].regclass == RK_GP) { osz = o[i].size; break; }
        if (!osz) osz = 32;
    }
    int w = (osz == 64), sz8 = (osz == 8), sz16 = (osz == 16);

    // Fast bypass past rare 0-operand / x87 / port-IO mnemonics for common instructions
    if (!(base[0] == 'm' && base[1] == 'o' && base[2] == 'v' &&
          (base[3] == '\0' || base[3] == 'a' || base[3] == 'z' || (base[3] == 's' && base[4] == 'l'))) &&
        !(base[0] == 'p' && (base[1] == 'u' || base[1] == 'o')) &&
        !(base[0] == 'l' && base[1] == 'e' && base[2] == 'a' && !base[3]) &&
        !(base[0] == 'a' && (base[1] == 'd' || base[1] == 'n')) &&
        !(base[0] == 's' && (base[1] == 'u' || base[1] == 'h' || base[1] == 'a' || base[1] == 'e')) &&
        !(base[0] == 'c' && (base[1] == 'm' || base[1] == 'a')) &&
        !(base[0] == 't' && base[1] == 'e') &&
        !(base[0] == 'j') &&
        !(base[0] == 'x' && base[1] == 'o')) {
    if (strcmp(base, "ret") == 0) { i_b(&I, 0xC3); i_emit(&I, sec, sizing); return; }
    if (strcmp(base, "leave") == 0) { i_b(&I, 0xC9); i_emit(&I, sec, sizing); return; }
    if (strcmp(base, "nop") == 0) { i_b(&I, 0x90); i_emit(&I, sec, sizing); return; }
    if (strcmp(base, "ud2") == 0) { i_b(&I, 0x0F); i_b(&I, 0x0B); i_emit(&I, sec, sizing); return; }
    if (strcmp(base, "cqto") == 0) { I.rex_w = 1; i_b(&I, 0x99); i_emit(&I, sec, sizing); return; }
    if (strcmp(base, "cltq") == 0 || strcmp(base, "cdqe") == 0) { I.rex_w = 1; i_b(&I, 0x98); i_emit(&I, sec, sizing); return; }
    if (strcmp(base, "cdq") == 0) { i_b(&I, 0x99); i_emit(&I, sec, sizing); return; }
    if (strcmp(base, "cwde") == 0) { i_b(&I, 0x98); i_emit(&I, sec, sizing); return; }
    if (strcmp(base, "cwtl") == 0) { i_b(&I, 0x98); i_emit(&I, sec, sizing); return; }
    if (strcmp(base, "mfence") == 0) { i_b(&I, 0x0F); i_b(&I, 0xAE); i_b(&I, 0xF0); i_emit(&I, sec, sizing); return; }
    if (strcmp(base, "lfence") == 0) { i_b(&I, 0x0F); i_b(&I, 0xAE); i_b(&I, 0xE8); i_emit(&I, sec, sizing); return; }
    if (strcmp(base, "sfence") == 0) { i_b(&I, 0x0F); i_b(&I, 0xAE); i_b(&I, 0xF8); i_emit(&I, sec, sizing); return; }
    if (strcmp(mn, "syscall") == 0) { i_b(&I, 0x0F); i_b(&I, 0x05); i_emit(&I, sec, sizing); return; }
    if (strcmp(mn, "hlt") == 0) { i_b(&I, 0xF4); i_emit(&I, sec, sizing); return; }
    if (strcmp(mn, "int3") == 0) { i_b(&I, 0xCC); i_emit(&I, sec, sizing); return; }
    if (strcmp(mn, "cli") == 0) { i_b(&I, 0xFA); i_emit(&I, sec, sizing); return; }
    if (strcmp(mn, "sti") == 0) { i_b(&I, 0xFB); i_emit(&I, sec, sizing); return; }
    if (strcmp(mn, "rdtsc") == 0) { i_b(&I, 0x0F); i_b(&I, 0x31); i_emit(&I, sec, sizing); return; }
    if (strcmp(mn, "cpuid") == 0) { i_b(&I, 0x0F); i_b(&I, 0xA2); i_emit(&I, sec, sizing); return; }
    if (strcmp(mn, "outb") == 0 || strcmp(mn, "outw") == 0 || strcmp(mn, "outl") == 0) {
        int w2 = (mn[3] == 'w'), l2 = (mn[3] == 'l');
        if (w2) i_pre(&I, 0x66);
        if (n >= 2 && o[1].kind == OP_REG) { i_b(&I, (unsigned)(0xEF - (l2 ? 0 : w2 ? 1 : 2))); }
        else if (n >= 2 && o[1].kind == OP_IMM) {
            i_b(&I, (unsigned)(0xE7 - (l2 ? 0 : w2 ? 1 : 2)));
            i_b(&I, (unsigned)(o[1].imm & 0xff));
        } else { i_b(&I, (unsigned)(0xEF - (l2 ? 0 : w2 ? 1 : 2))); }
        i_emit(&I, sec, sizing); return;
    }
    if (strcmp(mn, "inb") == 0 || strcmp(mn, "inw") == 0 || strcmp(mn, "inl") == 0) {
        int w2 = (mn[2] == 'w'), l2 = (mn[2] == 'l');
        if (w2) i_pre(&I, 0x66);
        if (n >= 1 && o[0].kind == OP_IMM) {
            i_b(&I, (unsigned)(0xE5 - (l2 ? 0 : w2 ? 1 : 2)));
            i_b(&I, (unsigned)(o[0].imm & 0xff));
        } else { i_b(&I, (unsigned)(0xED - (l2 ? 0 : w2 ? 1 : 2))); }
        i_emit(&I, sec, sizing); return;
    }
    if (strcmp(mn, "fprem") == 0) { i_b(&I, 0xD9); i_b(&I, 0xF5); i_emit(&I, sec, sizing); return; }
    if (strcmp(mn, "fnstsw") == 0) {
        if (n >= 1 && o[0].kind == OP_REG && (o[0].reg & 7) == 0) { i_b(&I, 0xDF); i_b(&I, 0xE0); }
        else { i_b(&I, 0xDD); i_rm(&I, 7, &o[0], line, sec, sizing); }
        i_emit(&I, sec, sizing); return;
    }
    if (strcmp(mn, "fnstcw") == 0) { i_b(&I, 0xD9); i_rm(&I, 7, &o[0], line, sec, sizing); i_emit(&I, sec, sizing); return; }
    if (strcmp(mn, "fldcw") == 0) { i_b(&I, 0xD9); i_rm(&I, 5, &o[0], line, sec, sizing); i_emit(&I, sec, sizing); return; }
    if (strcmp(mn, "fldenv") == 0) { i_b(&I, 0xD9); i_rm(&I, 4, &o[0], line, sec, sizing); i_emit(&I, sec, sizing); return; }
    if (strcmp(mn, "fnstenv") == 0) { i_b(&I, 0xD9); i_rm(&I, 6, &o[0], line, sec, sizing); i_emit(&I, sec, sizing); return; }
    if (strcmp(mn, "ffree") == 0) { i_b(&I, 0xDD); i_b(&I, (unsigned)(0xC0 + (n > 0 ? o[0].reg : 0))); i_emit(&I, sec, sizing); return; }
    if (strcmp(mn, "fprem1") == 0) { i_b(&I, 0xD9); i_b(&I, 0xF8); i_emit(&I, sec, sizing); return; }
    if (strcmp(mn, "fsqrt") == 0) { i_b(&I, 0xD9); i_b(&I, 0xFA); i_emit(&I, sec, sizing); return; }
    if (strcmp(mn, "frndint") == 0) { i_b(&I, 0xD9); i_b(&I, 0xFC); i_emit(&I, sec, sizing); return; }
    if (strcmp(mn, "fscale") == 0) { i_b(&I, 0xD9); i_b(&I, 0xFD); i_emit(&I, sec, sizing); return; }
    if (strcmp(mn, "f2xm1") == 0) { i_b(&I, 0xD9); i_b(&I, 0xF0); i_emit(&I, sec, sizing); return; }
    if (strcmp(mn, "fyl2x") == 0) { i_b(&I, 0xD9); i_b(&I, 0xF1); i_emit(&I, sec, sizing); return; }
    if (strcmp(mn, "fpatan") == 0) { i_b(&I, 0xD9); i_b(&I, 0xF3); i_emit(&I, sec, sizing); return; }
    if (strcmp(mn, "fistpll") == 0) { i_b(&I, 0xDF); i_rm(&I, 7, &o[0], line, sec, sizing); i_emit(&I, sec, sizing); return; }
    if (strcmp(mn, "stosb") == 0) { i_b(&I, 0xAA); i_emit(&I, sec, sizing); return; }
    if (strcmp(mn, "stosw") == 0) { i_pre(&I, 0x66); i_b(&I, 0xAB); i_emit(&I, sec, sizing); return; }
    if (strcmp(mn, "stosl") == 0) { i_b(&I, 0xAB); i_emit(&I, sec, sizing); return; }
    if (strcmp(mn, "stosq") == 0) { I.rex_w = 1; i_b(&I, 0xAB); i_emit(&I, sec, sizing); return; }
    if (strcmp(mn, "movsb") == 0) { i_b(&I, 0xA4); i_emit(&I, sec, sizing); return; }
    if (strcmp(mn, "movsq") == 0) { I.rex_w = 1; i_b(&I, 0xA5); i_emit(&I, sec, sizing); return; }
    if (strcmp(mn, "lodsb") == 0) { i_b(&I, 0xAC); i_emit(&I, sec, sizing); return; }
    if (strcmp(mn, "cld") == 0) { i_b(&I, 0xFC); i_emit(&I, sec, sizing); return; }
    if (strcmp(mn, "std") == 0) { i_b(&I, 0xFD); i_emit(&I, sec, sizing); return; }
    if (strcmp(mn, "cmc") == 0) { i_b(&I, 0xF5); i_emit(&I, sec, sizing); return; }
    if (strcmp(mn, "outsb") == 0) { i_b(&I, 0x6E); i_emit(&I, sec, sizing); return; }
    if (strcmp(mn, "outsw") == 0) { i_pre(&I, 0x66); i_b(&I, 0x6F); i_emit(&I, sec, sizing); return; }
    if (strcmp(mn, "outsl") == 0) { i_b(&I, 0x6F); i_emit(&I, sec, sizing); return; }
    if (strcmp(mn, "insb") == 0) { i_b(&I, 0x6C); i_emit(&I, sec, sizing); return; }
    if (strcmp(mn, "insw") == 0) { i_pre(&I, 0x66); i_b(&I, 0x6D); i_emit(&I, sec, sizing); return; }
    if (strcmp(mn, "insl") == 0) { i_b(&I, 0x6D); i_emit(&I, sec, sizing); return; }
    if (strcmp(mn, "rep") == 0) { i_b(&I, 0xF3); i_emit(&I, sec, sizing); return; }
    if (strcmp(mn, "repz") == 0 || strcmp(mn, "repe") == 0) { i_b(&I, 0xF3); i_emit(&I, sec, sizing); return; }
    if (strcmp(mn, "repnz") == 0 || strcmp(mn, "repne") == 0) { i_b(&I, 0xF2); i_emit(&I, sec, sizing); return; }
    if (strcmp(mn, "lock") == 0) { i_b(&I, 0xF0); i_emit(&I, sec, sizing); return; }
    if (strcmp(mn, "lodsq") == 0) { I.rex_w = 1; i_b(&I, 0xAD); i_emit(&I, sec, sizing); return; }
    if (strcmp(base, "pause") == 0) { i_b(&I, 0xF3); i_b(&I, 0x90); i_emit(&I, sec, sizing); return; }
    } /* end rare mnemonic block */

    if (strcmp(base, "push") == 0 || strcmp(base, "pop") == 0) {
        int is_push = (base[1] == 'u');
        if (o[0].kind == OP_REG) {
            if (gp_rex(o[0].reg)) I.rex_b = 1;
            i_b(&I, (unsigned)((is_push ? 0x50 : 0x58) + (o[0].reg & 7)));
        } else if (o[0].kind == OP_IMM) {
            i_b(&I, 0x68);
            i_d32(&I, (uint32_t)o[0].imm);
        } else if (o[0].kind != OP_NONE) {
            // メモリ形式: push m64 = FF /6, pop m64 = 8F /0
            if (is_push) { i_b(&I, 0xFF); i_rm(&I, 6, &o[0], line, sec, sizing); }
            else { i_b(&I, 0x8F); i_rm(&I, 0, &o[0], line, sec, sizing); }
        } else {
            as_err(line, "unsupported push/pop operand");
            i_emit(&I, sec, sizing);
            return;
        }
        i_emit(&I, sec, sizing);
        return;
    }

    if (strcmp(base, "lea") == 0) {
        if (w) I.rex_w = 1;
        i_b(&I, 0x8D);
        i_rm(&I, o[1].reg, &o[0], line, sec, sizing);
        i_emit(&I, sec, sizing);
        return;
    }

    if (strcmp(base, "mov") == 0 &&
        (o[0].regclass == RK_XMM || o[1].regclass == RK_XMM)) {
        int dst_xmm = (o[1].regclass == RK_XMM);
        int src_xmm = (o[0].regclass == RK_XMM);
        if (src_xmm && !dst_xmm && (o[1].kind == OP_MEM || o[1].regclass == RK_XMM)) {
            i_pre(&I, 0x66); i_b(&I, 0x0F); i_b(&I, 0xD6);       // xmm → xmm/m64
            i_rm(&I, o[0].reg, &o[1], line, sec, sizing);
        } else if (dst_xmm && o[0].kind == OP_MEM) {
            i_pre(&I, 0xF3); i_b(&I, 0x0F); i_b(&I, 0x7E);       // m64 → xmm
            i_rm(&I, o[1].reg, &o[0], line, sec, sizing);
        } else if (dst_xmm && src_xmm) {
            i_pre(&I, 0xF3); i_b(&I, 0x0F); i_b(&I, 0x7E);       // xmm → xmm
            i_rm(&I, o[1].reg, &o[0], line, sec, sizing);
        } else if (dst_xmm) {
            I.rex_w = 1; i_pre(&I, 0x66); i_b(&I, 0x0F); i_b(&I, 0x6E);   // r64 → xmm
            i_rm(&I, o[1].reg, &o[0], line, sec, sizing);
        } else {
            I.rex_w = 1; i_pre(&I, 0x66); i_b(&I, 0x0F); i_b(&I, 0x7E);   // xmm → r64
            i_rm(&I, o[0].reg, &o[1], line, sec, sizing);
        }
        i_emit(&I, sec, sizing);
        return;
    }

    if (strcmp(base, "mov") == 0 || strcmp(base, "movabs") == 0) {
        Operand* src = &o[0];
        Operand* dst = &o[1];
        if (src->kind == OP_IMM && dst->kind == OP_REG) {
            int r = dst->reg;
            if (gp_rex(r)) I.rex_b = 1;
            if (osz == 64) {
                I.rex_w = 1;
                i_b(&I, (unsigned)(0xB8 + (r & 7)));
                int pos = I.body.len;
                i_d64(&I, 0);
                if (src->sym[0]) {
                    if (!sizing) add_reloc(sec, g_sec[sec].len + I.pre.len + 1 + pos, src->sym, R_X86_64_64, src->imm);
                } else memcpy(I.body.buf + pos, &src->imm, 8);
            } else if (osz == 32) {
                i_b(&I, (unsigned)(0xB8 + (r & 7)));
                i_d32(&I, (uint32_t)src->imm);
            } else if (osz == 16) {
                i_pre(&I, 0x66);
                i_b(&I, (unsigned)(0xB8 + (r & 7)));
                i_b(&I, (unsigned)(src->imm & 0xff));
                i_b(&I, (unsigned)((src->imm >> 8) & 0xff));
            } else {
                i_b(&I, (unsigned)(0xB0 + (r & 7)));
                i_b(&I, (unsigned)(src->imm & 0xff));
            }
            i_emit(&I, sec, sizing);
            return;
        }
        if (src->kind == OP_IMM) {   // メモリへ即値
            if (w) I.rex_w = 1;
            if (sz16) i_pre(&I, 0x66);
            i_b(&I, sz8 ? 0xC6 : 0xC7);
            i_rm(&I, 0, dst, line, sec, sizing);
            if (sz8) i_b(&I, (unsigned)(src->imm & 0xff));
            else if (sz16) { i_b(&I, (unsigned)(src->imm & 0xff)); i_b(&I, (unsigned)((src->imm >> 8) & 0xff)); }
            else i_d32(&I, (uint32_t)src->imm);
            i_emit(&I, sec, sizing);
            return;
        }
        int to_reg = (dst->kind == OP_REG);
        int regf = to_reg ? dst->reg : src->reg;
        Operand* rm = to_reg ? src : dst;
        if (w) I.rex_w = 1;
        if (sz16) i_pre(&I, 0x66);
        if (sz8 && regf >= 4 && regf <= 7 && rm->kind == OP_REG) I.force_rex = 1;
        i_b(&I, (unsigned)(to_reg ? (sz8 ? 0x8A : 0x8B) : (sz8 ? 0x88 : 0x89)));
        i_rm(&I, regf, rm, line, sec, sizing);
        i_emit(&I, sec, sizing);
        return;
    }

    if ((strncmp(base, "movz", 4) == 0 || strncmp(base, "movs", 4) == 0) && strlen(base) == 5 &&
        (base[4] == 'b' || base[4] == 'w' || base[4] == 'l')) {
        char srcc = base[4];
        int srcsz = srcc == 'b' ? 8 : srcc == 'w' ? 16 : 32;
        int is_sx = (base[3] == 's');
        if (w) I.rex_w = 1;
        if (is_sx) {
            if (srcsz == 8) { i_b(&I, 0x0F); i_b(&I, 0xBE); }
            else if (srcsz == 16) { i_b(&I, 0x0F); i_b(&I, 0xBF); }
            else { i_b(&I, 0x63); }   // movslq = movsxd
        } else {
            i_b(&I, 0x0F);
            i_b(&I, srcsz == 8 ? 0xB6 : 0xB7);
        }
        i_rm(&I, o[1].reg, &o[0], line, sec, sizing);
        i_emit(&I, sec, sizing);
        return;
    }

    static const struct { const char* name; int idx; } alu[] = {
        {"add",0},{"or",1},{"adc",2},{"sbb",3},{"and",4},{"sub",5},{"xor",6},{"cmp",7}
    };
    int alu_idx = -1;
    for (int i = 0; i < 8; i++) if (strcmp(base, alu[i].name) == 0) alu_idx = alu[i].idx;
    if (alu_idx >= 0) {
        if (w) I.rex_w = 1;
        if (sz16) i_pre(&I, 0x66);
        if (o[0].kind == OP_IMM) {
            long long v = o[0].imm;
            if (sz8) { i_b(&I, 0x80); i_rm(&I, alu_idx, &o[1], line, sec, sizing); i_b(&I, (unsigned)(v & 0xff)); }
            else if (v >= -128 && v <= 127 && !o[0].sym[0]) {
                i_b(&I, 0x83); i_rm(&I, alu_idx, &o[1], line, sec, sizing); i_b(&I, (unsigned)(v & 0xff));
            } else {
                i_b(&I, 0x81); i_rm(&I, alu_idx, &o[1], line, sec, sizing); i_d32(&I, (uint32_t)v);
            }
        } else if (o[0].kind == OP_REG) {          // reg -> reg/mem : dst(r/m) ← src(reg)
            i_b(&I, (unsigned)((sz8 ? 0x00 : 0x01) + alu_idx * 8));
            i_rm(&I, o[0].reg, &o[1], line, sec, sizing);
        } else {                                    // mem -> reg : dst(reg) ← src(mem)
            i_b(&I, (unsigned)((sz8 ? 0x02 : 0x03) + alu_idx * 8));
            i_rm(&I, o[1].reg, &o[0], line, sec, sizing);
        }
        i_emit(&I, sec, sizing);
        return;
    }

    if (strcmp(base, "test") == 0) {
        if (w) I.rex_w = 1;
        if (sz16) i_pre(&I, 0x66);
        if (o[0].kind == OP_IMM) {
            i_b(&I, sz8 ? 0xF6 : 0xF7);
            i_rm(&I, 0, &o[1], line, sec, sizing);
            if (sz8) i_b(&I, (unsigned)(o[0].imm & 0xff));
            else i_d32(&I, (uint32_t)o[0].imm);
        } else {
            i_b(&I, sz8 ? 0x84 : 0x85);
            i_rm(&I, o[0].reg, &o[1], line, sec, sizing);
        }
        i_emit(&I, sec, sizing);
        return;
    }

    if (strcmp(mn, "imul") == 0 || strcmp(base, "imul") == 0) {
        if (w) I.rex_w = 1;
        if (sz16) i_pre(&I, 0x66);
        if (n == 1) { i_b(&I, sz8 ? 0xF6 : 0xF7); i_rm(&I, 5, &o[0], line, sec, sizing); }
        else if (o[0].kind == OP_IMM) {
            long long v = o[0].imm;
            if (v >= -128 && v <= 127) { i_b(&I, 0x6B); i_rm(&I, o[2].reg, &o[1], line, sec, sizing); i_b(&I, (unsigned)(v & 0xff)); }
            else { i_b(&I, 0x69); i_rm(&I, o[2].reg, &o[1], line, sec, sizing); i_d32(&I, (uint32_t)v); }
        } else { i_b(&I, 0x0F); i_b(&I, 0xAF); i_rm(&I, o[1].reg, &o[0], line, sec, sizing); }
        i_emit(&I, sec, sizing);
        return;
    }

    {
        static const struct { const char* name; int ext; } un[] = {
            {"mul",4},{"div",6},{"idiv",7},{"neg",3},{"not",2}
        };
        int e = -1;
        for (int i = 0; i < 5; i++) if (strcmp(mn, un[i].name) == 0 || strcmp(base, un[i].name) == 0) e = un[i].ext;
        if (e >= 0) {
            if (w) I.rex_w = 1;
            if (sz16) i_pre(&I, 0x66);
            i_b(&I, sz8 ? 0xF6 : 0xF7);
            i_rm(&I, e, &o[0], line, sec, sizing);
            i_emit(&I, sec, sizing);
            return;
        }
    }
    if (strcmp(base, "inc") == 0 || strcmp(base, "dec") == 0) {
        if (w) I.rex_w = 1;
        if (sz16) i_pre(&I, 0x66);
        i_b(&I, sz8 ? 0xFE : 0xFF);
        i_rm(&I, base[0] == 'i' ? 0 : 1, &o[0], line, sec, sizing);
        i_emit(&I, sec, sizing);
        return;
    }
    if (strcmp(base, "shl") == 0 || strcmp(base, "sal") == 0 || strcmp(base, "shr") == 0 || strcmp(base, "sar") == 0 ||
        strcmp(base, "sh") == 0 || strcmp(base, "sa") == 0) {
        int e = (base[1] == 'h' && base[2] == 'r') ? 5 : (base[1] == 'a' && base[2] == 'r') ? 7 : 4;
        if (w) I.rex_w = 1;
        if (sz16) i_pre(&I, 0x66);
        if (n == 1) { i_b(&I, sz8 ? 0xD0 : 0xD1); i_rm(&I, e, &o[0], line, sec, sizing); }
        else if (o[0].kind == OP_IMM && o[0].imm == 1) { i_b(&I, sz8 ? 0xD0 : 0xD1); i_rm(&I, e, &o[1], line, sec, sizing); }
        else if (o[0].kind == OP_REG) { i_b(&I, sz8 ? 0xD2 : 0xD3); i_rm(&I, e, &o[1], line, sec, sizing); }
        else { i_b(&I, sz8 ? 0xC0 : 0xC1); i_rm(&I, e, &o[1], line, sec, sizing); i_b(&I, (unsigned)(o[0].imm & 0xff)); }
        i_emit(&I, sec, sizing);
        return;
    }
    if (strcmp(base, "shld") == 0 || strcmp(base, "shrd") == 0) {
        int is_l = (base[2] == 'l');
        if (w) I.rex_w = 1;
        if (sz16) i_pre(&I, 0x66);
        if (o[0].kind == OP_IMM) {
            i_b(&I, 0x0F); i_b(&I, is_l ? 0xA4 : 0xAC);
            i_rm(&I, o[1].reg, &o[2], line, sec, sizing);
            i_b(&I, (unsigned)(o[0].imm & 0xff));
        } else {
            i_b(&I, 0x0F); i_b(&I, is_l ? 0xA5 : 0xAD);
            i_rm(&I, o[1].reg, &o[2], line, sec, sizing);
        }
        i_emit(&I, sec, sizing);
        return;
    }
    if (strcmp(base, "bts") == 0) {
        if (w) I.rex_w = 1;
        if (o[0].kind == OP_IMM) { i_b(&I, 0x0F); i_b(&I, 0xBA); i_rm(&I, 5, &o[1], line, sec, sizing); i_b(&I, (unsigned)(o[0].imm & 0xff)); }
        else { i_b(&I, 0x0F); i_b(&I, 0xAB); i_rm(&I, o[0].reg, &o[1], line, sec, sizing); }
        i_emit(&I, sec, sizing);
        return;
    }
    if (strcmp(base, "xchg") == 0) {
        if (w) I.rex_w = 1;
        if (sz16) i_pre(&I, 0x66);
        i_b(&I, sz8 ? 0x86 : 0x87);
        i_rm(&I, o[0].reg, &o[1], line, sec, sizing);
        i_emit(&I, sec, sizing);
        return;
    }
    if (strcmp(base, "xadd") == 0) {
        if (w) I.rex_w = 1;
        if (sz16) i_pre(&I, 0x66);
        i_b(&I, 0x0F); i_b(&I, sz8 ? 0xC0 : 0xC1);
        i_rm(&I, o[0].reg, &o[1], line, sec, sizing);
        i_emit(&I, sec, sizing);
        return;
    }
    if (strcmp(base, "cmpxchg") == 0) {
        if (w) I.rex_w = 1;
        if (sz16) i_pre(&I, 0x66);
        i_b(&I, 0x0F); i_b(&I, sz8 ? 0xB0 : 0xB1);
        i_rm(&I, o[0].reg, &o[1], line, sec, sizing);
        i_emit(&I, sec, sizing);
        return;
    }

    static const struct { const char* name; unsigned pfx; unsigned op; } sse2[] = {
        {"movsd",0xF2,0x10},{"movss",0xF3,0x10},
        {"addsd",0xF2,0x58},{"addss",0xF3,0x58},
        {"subsd",0xF2,0x5C},{"subss",0xF3,0x5C},
        {"mulsd",0xF2,0x59},{"mulss",0xF3,0x59},
        {"divsd",0xF2,0x5E},{"divss",0xF3,0x5E},
        {"sqrtsd",0xF2,0x51},{"sqrtss",0xF3,0x51},
        {"cvtsd2ss",0xF2,0x5A},{"cvtss2sd",0xF3,0x5A},
        {"cvtsi2sd",0xF2,0x2A},{"cvtsi2ss",0xF3,0x2A},
        {"cvttsd2si",0xF2,0x2C},{"cvttss2si",0xF3,0x2C},
        {"ucomisd",0x66,0x2E},{"ucomiss",0x00,0x2E},
        {"comisd",0x66,0x2F},{"comiss",0x00,0x2F},
        {"xorpd",0x66,0x57},{"xorps",0x00,0x57},
        {"andpd",0x66,0x54},{"andps",0x00,0x54},
        {"orpd",0x66,0x56},{"orps",0x00,0x56},
        {"movapd",0x66,0x28},{"movaps",0x00,0x28},
        {"pxor",0x66,0xEF},
        {"pcmpeqd",0x66,0x76},{"pcmpeqb",0x66,0x74},{"pcmpeqw",0x66,0x75},
        {"pslld",0x66,0x72},{"psrld",0x66,0x72},
        {"cvtsd2si",0xF2,0x2D},{"cvtss2si",0xF3,0x2D},
        {"pmovmskb",0x66,0xD7}
    };
    if (strcmp(mn, "psrlq") == 0 || strcmp(mn, "psllq") == 0 ||
        strcmp(mn, "psrld") == 0 || strcmp(mn, "pslld") == 0) {
        int ext = (mn[2] == 'r') ? 2 : 6;   // psrlq=2, psllq=6
        if (n >= 2 && o[0].kind == OP_IMM) {
            i_pre(&I, 0x66); i_b(&I, 0x0F); i_b(&I, 0x73);
            i_rm(&I, ext, &o[1], line, sec, sizing);
            i_b(&I, (unsigned)(o[0].imm & 0xff));
        } else {
            i_pre(&I, 0x66); i_b(&I, 0x0F); i_b(&I, (unsigned)((mn[2] == 'r') ? 0xD3 : 0xF3));
            i_rm(&I, o[1].reg, &o[0], line, sec, sizing);
        }
        i_emit(&I, sec, sizing);
        return;
    }
    for (int i = 0; i < (int)(sizeof(sse2)/sizeof(sse2[0])); i++) {
        if (strcmp(base, sse2[i].name) != 0) continue;
        int is_store = (strcmp(base, "movsd") == 0 || strcmp(base, "movss") == 0 ||
                        strcmp(base, "movapd") == 0 || strcmp(base, "movaps") == 0);
        if (sse2[i].pfx) i_pre(&I, sse2[i].pfx);
        if (w && strncmp(base, "cvtsi2s", 7) == 0) I.rex_w = 1;
        if (w && strncmp(base, "cvtt", 4) == 0) I.rex_w = 1;
        if (is_store && o[1].kind == OP_MEM) {   // メモリへ格納 (0x11/0x29)
            i_b(&I, 0x0F); i_b(&I, sse2[i].op + 1);
            i_rm(&I, o[0].reg, &o[1], line, sec, sizing);
        } else {                                  // レジスタへ読み込み
            i_b(&I, 0x0F); i_b(&I, sse2[i].op);
            i_rm(&I, o[1].reg, &o[0], line, sec, sizing);
        }
        i_emit(&I, sec, sizing);
        return;
    }
    if (strcmp(base, "movd") == 0) {
        if (w) I.rex_w = 1;
        i_pre(&I, 0x66);
        int to_xmm = (o[1].regclass == RK_XMM);
        i_b(&I, 0x0F); i_b(&I, to_xmm ? 0x6E : 0x7E);
        i_rm(&I, to_xmm ? o[1].reg : o[0].reg, to_xmm ? &o[0] : &o[1], line, sec, sizing);
        i_emit(&I, sec, sizing);
        return;
    }

    if (strncmp(base, "bswap", 5) == 0) {
        if (w) I.rex_w = 1;
        if (o[0].reg >= 8) I.rex_b = 1;
        i_b(&I, 0x0F); i_b(&I, (unsigned)(0xC8 + (o[0].reg & 7)));
        i_emit(&I, sec, sizing);
        return;
    }
    if (strncmp(base, "bsr", 3) == 0 || strncmp(base, "bsf", 3) == 0 || strncmp(base, "popcnt", 6) == 0) {
        if (w) I.rex_w = 1;
        if (sz16) i_pre(&I, 0x66);
        if (strncmp(base, "popcnt", 6) == 0) { i_pre(&I, 0xF3); i_b(&I, 0x0F); i_b(&I, 0xB8); }
        else { i_b(&I, 0x0F); i_b(&I, base[2] == 'r' ? 0xBD : 0xBC); }
        i_rm(&I, o[1].reg, &o[0], line, sec, sizing);
        i_emit(&I, sec, sizing);
        return;
    }

    if ((strcmp(mn, "fadd") == 0 || strcmp(mn, "fsub") == 0 || strcmp(mn, "fsubr") == 0 ||
         strcmp(mn, "fmul") == 0 || strcmp(mn, "fdiv") == 0 || strcmp(mn, "fdivr") == 0) &&
        n >= 1 && o[0].kind == OP_REG && o[0].regclass == RK_ST) {
        static const struct { const char* nm; int lo; int hi; } op[] = {
            {"fadd", 0xC0, 0xC0}, {"fmul", 0xC8, 0xC8},
            {"fsub", 0xE0, 0xE8}, {"fsubr", 0xE8, 0xE0},
            {"fdiv", 0xF0, 0xF8}, {"fdivr", 0xF8, 0xF0},
        };
        int lo = 0, hi = 0;
        for (int k = 0; k < 6; k++) if (strcmp(mn, op[k].nm) == 0) { lo = op[k].lo; hi = op[k].hi; }
        if (n == 1 || (o[1].kind == OP_REG && o[1].regclass == RK_ST && o[1].reg == 0)) {
            i_b(&I, 0xD8); i_b(&I, (unsigned)(lo + o[0].reg));
        } else {
            i_b(&I, 0xDC); i_b(&I, (unsigned)(hi + o[1].reg));
        }
        i_emit(&I, sec, sizing);
        return;
    }
    if ((strcmp(mn, "faddp") == 0 || strcmp(mn, "fsubp") == 0 || strcmp(mn, "fsubrp") == 0 ||
         strcmp(mn, "fmulp") == 0 || strcmp(mn, "fdivp") == 0 || strcmp(mn, "fdivrp") == 0)) {
        int r = 1;
        if (n >= 2 && o[1].kind == OP_REG && o[1].regclass == RK_ST) r = o[1].reg;
        else if (n >= 1 && o[0].kind == OP_REG && o[0].regclass == RK_ST) r = o[0].reg;
        int b2 = 0xC0;
        if (strcmp(mn, "fsubp") == 0) b2 = 0xE8;
        else if (strcmp(mn, "fsubrp") == 0) b2 = 0xE0;
        else if (strcmp(mn, "fdivp") == 0) b2 = 0xF8;
        else if (strcmp(mn, "fdivrp") == 0) b2 = 0xF0;
        else if (strcmp(mn, "fmulp") == 0) b2 = 0xC8;
        i_b(&I, 0xDE); i_b(&I, (unsigned)(b2 + r));
        i_emit(&I, sec, sizing);
        return;
    }
    if (strcmp(mn, "fxch") == 0) {
        int r = (n > 0 && o[0].kind == OP_REG) ? o[0].reg : 1;
        i_b(&I, 0xD9); i_b(&I, (unsigned)(0xC8 + r)); i_emit(&I, sec, sizing); return;
    }
    if (strcmp(mn, "fnclex") == 0) { i_b(&I, 0xDB); i_b(&I, 0xE2); i_emit(&I, sec, sizing); return; }
    if (strcmp(mn, "stmxcsr") == 0) { i_b(&I, 0x0F); i_b(&I, 0xAE); i_rm(&I, 3, &o[0], line, sec, sizing); i_emit(&I, sec, sizing); return; }
    if (strcmp(mn, "ldmxcsr") == 0) { i_b(&I, 0x0F); i_b(&I, 0xAE); i_rm(&I, 2, &o[0], line, sec, sizing); i_emit(&I, sec, sizing); return; }
    if (strcmp(mn, "fistl") == 0) { i_b(&I, 0xDB); i_rm(&I, 2, &o[0], line, sec, sizing); i_emit(&I, sec, sizing); return; }
    if (strcmp(mn, "fists") == 0) { i_b(&I, 0xDF); i_rm(&I, 2, &o[0], line, sec, sizing); i_emit(&I, sec, sizing); return; }
    if (strcmp(mn, "fildl") == 0) { i_b(&I, 0xDB); i_rm(&I, 0, &o[0], line, sec, sizing); i_emit(&I, sec, sizing); return; }
    if (strcmp(mn, "filds") == 0) { i_b(&I, 0xDF); i_rm(&I, 0, &o[0], line, sec, sizing); i_emit(&I, sec, sizing); return; }
    if (strcmp(mn, "fyl2xp1") == 0) { i_b(&I, 0xD9); i_b(&I, 0xF9); i_emit(&I, sec, sizing); return; }
    if (strcmp(mn, "fchs") == 0) { i_b(&I, 0xD9); i_b(&I, 0xE0); i_emit(&I, sec, sizing); return; }
    if (strcmp(mn, "fabs") == 0) { i_b(&I, 0xD9); i_b(&I, 0xE1); i_emit(&I, sec, sizing); return; }
    if (strcmp(mn, "fstcw") == 0) { i_b(&I, 0xD9); i_rm(&I, 7, &o[0], line, sec, sizing); i_emit(&I, sec, sizing); return; }
    if (strcmp(mn, "fsts") == 0) { i_b(&I, 0xD9); i_rm(&I, 2, &o[0], line, sec, sizing); i_emit(&I, sec, sizing); return; }
    if ((strcmp(mn, "popq") == 0 || strcmp(mn, "pop") == 0) && n == 1 && o[0].kind != OP_REG) {
        i_b(&I, 0x8F); i_rm(&I, 0, &o[0], line, sec, sizing); i_emit(&I, sec, sizing); return;
    }

    if (strcmp(mn, "fld") == 0) {
        if (n > 0 && o[0].kind == OP_REG) { i_b(&I, 0xD9); i_b(&I, (unsigned)(0xC0 + o[0].reg)); }
        else { i_b(&I, 0xDD); i_rm(&I, 0, &o[0], line, sec, sizing); }
        i_emit(&I, sec, sizing);
        return;
    }
    if (strcmp(mn, "flds") == 0) { i_b(&I, 0xD9); i_rm(&I, 0, &o[0], line, sec, sizing); i_emit(&I, sec, sizing); return; }
    if (strcmp(mn, "fldl") == 0) { i_b(&I, 0xDD); i_rm(&I, 0, &o[0], line, sec, sizing); i_emit(&I, sec, sizing); return; }
    if (strcmp(mn, "fldt") == 0) { i_b(&I, 0xDB); i_rm(&I, 5, &o[0], line, sec, sizing); i_emit(&I, sec, sizing); return; }
    if (strcmp(mn, "fldz") == 0) { i_b(&I, 0xD9); i_b(&I, 0xEE); i_emit(&I, sec, sizing); return; }
    if (strcmp(mn, "fld1") == 0) { i_b(&I, 0xD9); i_b(&I, 0xE8); i_emit(&I, sec, sizing); return; }
    if (strcmp(mn, "fldpi") == 0) { i_b(&I, 0xD9); i_b(&I, 0xEB); i_emit(&I, sec, sizing); return; }
    if (strcmp(mn, "fldl2e") == 0) { i_b(&I, 0xD9); i_b(&I, 0xEA); i_emit(&I, sec, sizing); return; }
    if (strcmp(mn, "fldl2t") == 0) { i_b(&I, 0xD9); i_b(&I, 0xE9); i_emit(&I, sec, sizing); return; }
    if (strcmp(mn, "fldlg2") == 0) { i_b(&I, 0xD9); i_b(&I, 0xEC); i_emit(&I, sec, sizing); return; }
    if (strcmp(mn, "fldln2") == 0) { i_b(&I, 0xD9); i_b(&I, 0xED); i_emit(&I, sec, sizing); return; }
    if (strcmp(mn, "fxam") == 0) { i_b(&I, 0xD9); i_b(&I, 0xE5); i_emit(&I, sec, sizing); return; }
    if (strcmp(mn, "ftst") == 0) { i_b(&I, 0xD9); i_b(&I, 0xE4); i_emit(&I, sec, sizing); return; }
    if (strcmp(mn, "fstp") == 0) {
        if (n > 0 && o[0].kind == OP_REG) { i_b(&I, 0xDD); i_b(&I, (unsigned)(0xD8 + o[0].reg)); }
        else { i_b(&I, 0xDD); i_rm(&I, 3, &o[0], line, sec, sizing); }
        i_emit(&I, sec, sizing);
        return;
    }
    if (strcmp(mn, "fstps") == 0) { i_b(&I, 0xD9); i_rm(&I, 3, &o[0], line, sec, sizing); i_emit(&I, sec, sizing); return; }
    if (strcmp(mn, "fstpl") == 0) { i_b(&I, 0xDD); i_rm(&I, 3, &o[0], line, sec, sizing); i_emit(&I, sec, sizing); return; }
    if (strcmp(mn, "fstpt") == 0) { i_b(&I, 0xDB); i_rm(&I, 7, &o[0], line, sec, sizing); i_emit(&I, sec, sizing); return; }
    if (strcmp(mn, "fst") == 0) {
        if (n > 0 && o[0].kind == OP_REG) { i_b(&I, 0xDD); i_b(&I, (unsigned)(0xD0 + o[0].reg)); }
        else { i_b(&I, 0xDD); i_rm(&I, 2, &o[0], line, sec, sizing); }
        i_emit(&I, sec, sizing);
        return;
    }
    if (strcmp(mn, "faddp") == 0) { i_b(&I, 0xDE); i_b(&I, (unsigned)(0xC0 + (n > 1 ? o[1].reg : 0))); i_emit(&I, sec, sizing); return; }
    if (strcmp(mn, "fmulp") == 0) { i_b(&I, 0xDE); i_b(&I, (unsigned)(0xC8 + (n > 1 ? o[1].reg : 0))); i_emit(&I, sec, sizing); return; }
    if (strcmp(mn, "fsubp") == 0) { i_b(&I, 0xDE); i_b(&I, (unsigned)(0xE0 + (n > 1 ? o[1].reg : 0))); i_emit(&I, sec, sizing); return; }
    if (strcmp(mn, "fsubrp") == 0) { i_b(&I, 0xDE); i_b(&I, (unsigned)(0xE8 + (n > 1 ? o[1].reg : 0))); i_emit(&I, sec, sizing); return; }
    if (strcmp(mn, "fdivp") == 0) { i_b(&I, 0xDE); i_b(&I, (unsigned)(0xF0 + (n > 1 ? o[1].reg : 0))); i_emit(&I, sec, sizing); return; }
    if (strcmp(mn, "fdivrp") == 0) { i_b(&I, 0xDE); i_b(&I, (unsigned)(0xF8 + (n > 1 ? o[1].reg : 0))); i_emit(&I, sec, sizing); return; }
    if (strcmp(mn, "fchs") == 0) { i_b(&I, 0xD9); i_b(&I, 0xE0); i_emit(&I, sec, sizing); return; }
    if (strcmp(mn, "fabs") == 0) { i_b(&I, 0xD9); i_b(&I, 0xE1); i_emit(&I, sec, sizing); return; }
    if (strcmp(mn, "fxch") == 0) { i_b(&I, 0xD9); i_b(&I, (unsigned)(0xC8 + (n > 0 ? o[0].reg : 1))); i_emit(&I, sec, sizing); return; }
    if (strcmp(mn, "fucomip") == 0) { i_b(&I, 0xDF); i_b(&I, (unsigned)(0xE8 + (n > 0 ? o[0].reg : 1))); i_emit(&I, sec, sizing); return; }
    if (strcmp(mn, "fucomi") == 0) { i_b(&I, 0xDB); i_b(&I, (unsigned)(0xE8 + (n > 0 ? o[0].reg : 1))); i_emit(&I, sec, sizing); return; }
    if (strcmp(mn, "fildl") == 0) { i_b(&I, 0xDB); i_rm(&I, 0, &o[0], line, sec, sizing); i_emit(&I, sec, sizing); return; }
    if (strcmp(mn, "fildq") == 0) { i_b(&I, 0xDF); i_rm(&I, 5, &o[0], line, sec, sizing); i_emit(&I, sec, sizing); return; }
    if (strcmp(mn, "fistpl") == 0) { i_b(&I, 0xDB); i_rm(&I, 3, &o[0], line, sec, sizing); i_emit(&I, sec, sizing); return; }
    if (strcmp(mn, "fistpq") == 0) { i_b(&I, 0xDF); i_rm(&I, 7, &o[0], line, sec, sizing); i_emit(&I, sec, sizing); return; }
    if (strcmp(mn, "fisttpl") == 0) { i_b(&I, 0xDB); i_rm(&I, 1, &o[0], line, sec, sizing); i_emit(&I, sec, sizing); return; }
    if (strcmp(mn, "fisttpq") == 0) { i_b(&I, 0xDD); i_rm(&I, 1, &o[0], line, sec, sizing); i_emit(&I, sec, sizing); return; }

    as_err(line, "unsupported instruction");
    i_emit(&I, sec, sizing);
}


static char* trim(char* s) {
    while (*s == ' ' || *s == '\t' || *s == '\r') s++;
    char* e = s + strlen(s);
    while (e > s && (e[-1] == ' ' || e[-1] == '\t' || e[-1] == '\r' || e[-1] == '\n')) *--e = '\0';
    return s;
}

typedef struct { int section; int offset; int lbl_id; } LocalFix;
static int* g_llbl_off;
static int* g_llbl_sec;
static int  g_llbl_cap;
static LocalFix* g_lfix;
static int  g_n_lfix, g_cap_lfix;

static int parse_local_lbl_id(const char* name) {
    if (name[0] != '.' || name[1] != 'L' || name[2] < '0' || name[2] > '9') return -1;
    int id = 0;
    for (const char* p = name + 2; *p; p++) {
        if (*p < '0' || *p > '9') return -1;
        id = id * 10 + (*p - '0');
    }
    return id;
}

static void llbl_ensure(int id) {
    if (id < g_llbl_cap) return;
    int ncap = g_llbl_cap ? g_llbl_cap : 1024;
    while (ncap <= id) ncap *= 2;
    g_llbl_off = xrealloc(g_llbl_off, sizeof(int) * (size_t)ncap);
    g_llbl_sec = xrealloc(g_llbl_sec, sizeof(int) * (size_t)ncap);
    for (int i = g_llbl_cap; i < ncap; i++) { g_llbl_sec[i] = -1; g_llbl_off[i] = 0; }
    g_llbl_cap = ncap;
}

static void define_label(const char* name, int line) {
    int lid = parse_local_lbl_id(name);
    if (lid >= 0) {
        llbl_ensure(lid);
        g_llbl_sec[lid] = g_cur_sec;
        g_llbl_off[lid] = (int)g_sec[g_cur_sec].len;
        (void)line;
        return;
    }
    int si = add_sym(name);
    if (g_syms[si].defined && g_syms[si].section != SEC_UND) {
        // 既に定義済み (両パスで同じ)
    }
    g_syms[si].section = g_cur_sec;
    g_syms[si].offset = g_sec[g_cur_sec].len;
    g_syms[si].defined = 1;
    (void)line;
}

static long long parse_size_expr(const char* s) {
    // ".-name" / 数値 に対応
    while (*s == ' ') s++;
    if (s[0] == '.' && s[1] == '-') {
        const char* nm = s + 2;
        int si = find_sym(nm);
        if (si >= 0 && g_syms[si].defined && g_syms[si].section == g_cur_sec)
            return g_sec[g_cur_sec].len - g_syms[si].offset;
        return 0;
    }
    int ok = 0;
    return parse_imm_str(s, &ok);
}

static int g_quiet;

static void parse_directive(char* text, int line) {
    char* p = text + 1;   // '.' を飛ばす
    char name[64];
    int n = 0;
    while ((isalnum((unsigned char)*p) || *p == '_' || *p == '.') && n < 63) name[n++] = *p++;
    name[n] = '\0';
    while (*p == ' ' || *p == '\t') p++;

    if (strcmp(name, "text") == 0) { g_cur_sec = SEC_TEXT; return; }
    if (strcmp(name, "data") == 0) { g_cur_sec = SEC_DATA; return; }
    if (strcmp(name, "bss") == 0) { g_cur_sec = SEC_BSS; return; }
    if (strcmp(name, "tdata") == 0) { g_cur_sec = SEC_TDATA; return; }
    if (strcmp(name, "tbss") == 0) { g_cur_sec = SEC_TBSS; return; }
    if (strcmp(name, "section") == 0 || strcmp(name, "pushsection") == 0) {
        char sec[64]; int k = 0;
        while (*p && *p != ',' && *p != ' ' && *p != '\t' && k < 63) sec[k++] = *p++;
        sec[k] = '\0';
        if (strcmp(sec, ".text") == 0) g_cur_sec = SEC_TEXT;
        else if (strcmp(sec, ".data") == 0) g_cur_sec = SEC_DATA;
        else if (strcmp(sec, ".rodata") == 0) g_cur_sec = SEC_RODATA;
        else if (strcmp(sec, ".bss") == 0) g_cur_sec = SEC_BSS;
        else if (strcmp(sec, ".tdata") == 0) g_cur_sec = SEC_TDATA;
        else if (strcmp(sec, ".tbss") == 0) g_cur_sec = SEC_TBSS;
        else if (strcmp(sec, ".init_array") == 0 || strcmp(sec, ".fini_array") == 0) g_cur_sec = SEC_DATA;
        else if (sec[0] == '.') g_cur_sec = SEC_RODATA;   // 未知の読み取り専用セクション
        else g_cur_sec = SEC_DATA;
        return;
    }
    if (strcmp(name, "popsection") == 0) { return; }
    if (strcmp(name, "file") == 0 || strcmp(name, "ident") == 0 || strcmp(name, "loc") == 0 ||
        strcmp(name, "cfi_startproc") == 0 || strcmp(name, "cfi_endproc") == 0) return;
    if (strcmp(name, "hidden") == 0 || strcmp(name, "protected") == 0 ||
        strcmp(name, "internal") == 0) {
        return;   // 可視性は静的リンクでは影響しない
    }
    if (strcmp(name, "weak") == 0) {   // 弱いシンボルはグローバルとして扱う
        char* name2 = trim(p);
        int si = add_sym(name2);
        g_syms[si].is_global = 1;
        return;
    }
    if (strcmp(name, "set") == 0 || strcmp(name, "equ") == 0) {
        // .set name, target  (シンボルの別名)
        char* p2 = trim(p);
        char* comma = strchr(p2, ',');
        if (!comma) { as_err(line, "expected ',' in .set"); return; }
        *comma = '\0';
        char* nm = trim(p2);
        char* tg = trim(comma + 1);
        if (g_nalias < 512) {
            snprintf(g_aliases[g_nalias].name, MAX_IDENT, "%s", nm);
            snprintf(g_aliases[g_nalias].target, MAX_IDENT, "%s", tg);
            g_nalias++;
            int si = add_sym(nm);
            g_syms[si].is_global = 1;
        }
        return;
    }
    if (strcmp(name, "globl") == 0 || strcmp(name, "global") == 0) {
        char* name2 = trim(p);
        int si = add_sym(name2);
        g_syms[si].is_global = 1;
        return;
    }
    if (strcmp(name, "local") == 0) {
        char* name2 = trim(p);
        int si = add_sym(name2);
        g_syms[si].is_global = 0;
        return;
    }
    if (strcmp(name, "type") == 0) {
        char* comma = strchr(p, ',');
        if (!comma) return;
        *comma = '\0';
        char* nm = trim(p);
        char* ty = trim(comma + 1);
        int si = add_sym(nm);
        if (strstr(ty, "function")) g_syms[si].is_func = 1;
        else g_syms[si].is_func = 0;
        return;
    }
    if (strcmp(name, "size") == 0) {
        char* comma = strchr(p, ',');
        if (!comma) return;
        *comma = '\0';
        char* nm = trim(p);
        long long v = parse_size_expr(comma + 1);
        int si = add_sym(nm);
        g_syms[si].size = v;
        return;
    }
    if (strcmp(name, "balign") == 0 || strcmp(name, "align") == 0 || strcmp(name, "p2align") == 0) {
        char* comma = strchr(p, ',');
        long long v = 0;
        if (comma) { *comma = '\0'; int ok = 0; v = parse_imm_str(p, &ok); }
        else { int ok = 0; v = parse_imm_str(p, &ok); }
        if (strcmp(name, "p2align") == 0) v = 1LL << v;
        if (v < 1) v = 1;
        unsigned fill = (g_cur_sec == SEC_TEXT) ? 0x90 : 0x00;
        if (comma) {
            char* f = trim(comma + 1);
            if (*f) { int ok = 0; fill = (unsigned)parse_imm_str(f, &ok) & 0xff; }
        }
        if (g_cur_sec == SEC_BSS || g_cur_sec == SEC_TBSS) {
            if (v > 1) g_sec[g_cur_sec].len = (g_sec[g_cur_sec].len + (size_t)v - 1) & ~((size_t)v - 1);
        } else {
            buf_pad(&g_sec[g_cur_sec], (size_t)v, fill);
        }
        if (v > g_sec_align[g_cur_sec]) g_sec_align[g_cur_sec] = (int)v;
        return;
    }
    if (strcmp(name, "zero") == 0) {
        int ok = 0;
        long long v = parse_imm_str(p, &ok);
        if (v < 0) v = 0;
        if (g_cur_sec == SEC_BSS || g_cur_sec == SEC_TBSS) g_sec[g_cur_sec].len += (size_t)v;
        else buf_zeros(&g_sec[g_cur_sec], (size_t)v);
        return;
    }
    if (strcmp(name, "byte") == 0 || strcmp(name, "word") == 0 ||
        strcmp(name, "long") == 0 || strcmp(name, "quad") == 0) {
        int sz = (name[0] == 'b') ? 1 : (name[0] == 'w') ? 2 : (name[0] == 'l') ? 4 : 8;
        char* items[256];
        int ni = split_operands(p, items, 256);
        for (int i = 0; i < ni; i++) {
            char* it = items[i];
            int ok = 0;
            long long v = parse_imm_str(it, &ok);
            if (ok) {
                for (int k = 0; k < sz; k++) buf_u8(&g_sec[g_cur_sec], (unsigned)((v >> (8 * k)) & 0xff));
            } else {
                // シンボル (+ オフセット)
                char nm[MAX_IDENT]; int k = 0;
                while (*it && *it != '+' && *it != '-' && *it != ' ' && k < MAX_IDENT - 1) nm[k++] = *it++;
                nm[k] = '\0';
                long long off = 0;
                if (*it == '+' || *it == '-') { int ok2 = 0; off = parse_imm_str(it, &ok2); }
                int pos = g_sec[g_cur_sec].len;
                for (int z = 0; z < sz; z++) buf_u8(&g_sec[g_cur_sec], 0);
                if (sz == 8) {
                    int si = find_sym(nm);
                    if (si >= 0 && g_syms[si].defined && g_syms[si].section == g_cur_sec && g_pass == 2) {
                        int64_t val = g_syms[si].offset + off;
                        memcpy(g_sec[g_cur_sec].buf + pos, &val, 8);
                    } else if (!g_quiet) {
                        add_reloc(g_cur_sec, pos, nm, R_X86_64_64, off);
                    }
                } else if (!g_quiet) {
                    as_err(line, "symbol initializer requires .quad");
                }
            }
        }
        return;
    }
    if (!g_quiet && strcmp(name, "string") != 0 && strcmp(name, "ascii") != 0 &&
        strcmp(name, "asciz") != 0 && strcmp(name, "comm") != 0 && strcmp(name, "note") != 0)
        as_err(line, "unsupported directive");
}

// GNU as の数値ローカルラベル (1:, 1f, 1b) を一意な名前に書き換える。
static void rewrite_numeric_labels(char** lines, int nlines) {
    int total[10] = {0};
    for (int i = 0; i < nlines; i++) {
        const char* t = lines[i];
        while (*t == ' ' || *t == '\t') t++;
        if (*t >= '0' && *t <= '9') {
            int d = *t - '0';
            const char* q = t + 1;
            while (*q == ' ' || *q == '\t') q++;
            if (*q == ':' && total[d] < 1000) total[d]++;
        }
    }
    int any_num = 0;
    for (int d = 0; d < 10; d++) any_num |= total[d];
    if (!any_num) return;
    int assigned[10] = {0};
    for (int i = 0; i < nlines; i++) {
        char buf[1024];
        int o = 0;
        const char* t = lines[i];
        while (*t == ' ' || *t == '\t') t++;
        if (*t >= '0' && *t <= '9') {
            int d = *t - '0';
            const char* q = t + 1;
            while (*q == ' ' || *q == '\t') q++;
            if (*q == ':') {
                assigned[d]++;
                // ラベルの後ろに同じ行の命令があれば残す
                snprintf(buf, sizeof(buf), ".Lnum%d_%d:%s", d, assigned[d], q + 1);
                lines[i] = strdup(buf);
                continue;
            }
        }
        int rewrote = 0;
        for (const char* q = lines[i]; *q && o < (int)sizeof(buf) - 32; ) {
            if (*q >= '0' && *q <= '9' && (q == lines[i] || !isalnum((unsigned char)q[-1])) &&
                (q[1] == 'f' || q[1] == 'b') && !isalnum((unsigned char)q[2]) && q[2] != '_') {
                int d = *q - '0';
                int k = (q[1] == 'f') ? assigned[d] + 1 : assigned[d];
                if (k < 1) k = 1;
                if (total[d] > 0 && k > total[d]) k = total[d];
                o += snprintf(buf + o, sizeof(buf) - (size_t)o, ".Lnum%d_%d", d, k);
                q += 2;
                rewrote = 1;
                continue;
            }
            buf[o++] = *q++;
        }
        if (rewrote) {
            buf[o] = '\0';
            lines[i] = strdup(buf);
        }
    }
}

static void emit_fast_disp_rbp(Buf* b, unsigned char rex, unsigned char op, int disp) {
    unsigned char tmp[8];
    int k = 0;
    if (rex) tmp[k++] = rex;
    tmp[k++] = op;
    if (disp >= -128 && disp <= 127) {
        tmp[k++] = 0x45;
        tmp[k++] = (unsigned char)(disp & 0xff);
    } else {
        tmp[k++] = 0x85;
        uint32_t d = (uint32_t)disp;
        tmp[k++] = (unsigned char)(d & 0xff);
        tmp[k++] = (unsigned char)((d >> 8) & 0xff);
        tmp[k++] = (unsigned char)((d >> 16) & 0xff);
        tmp[k++] = (unsigned char)((d >> 24) & 0xff);
    }
    buf_bytes(b, tmp, (size_t)k);
}

static void emit_fast_rel32(Buf* b, const char* sym, int rel_type) {
    int off = (int)b->len;
    int lid = parse_local_lbl_id(sym);
    if (lid >= 0) {
        if (lid < g_llbl_cap && g_llbl_sec[lid] == g_cur_sec) {
            int32_t v = (int32_t)(g_llbl_off[lid] - (off + 4));
            buf_bytes(b, &v, 4);
        } else {
            static const unsigned char z[4] = {0,0,0,0};
            buf_bytes(b, z, 4);
            if (g_n_lfix >= g_cap_lfix) {
                g_cap_lfix = g_cap_lfix ? g_cap_lfix * 2 : 1024;
                g_lfix = xrealloc(g_lfix, sizeof(LocalFix) * (size_t)g_cap_lfix);
            }
            g_lfix[g_n_lfix].section = g_cur_sec;
            g_lfix[g_n_lfix].offset = off;
            g_lfix[g_n_lfix].lbl_id = lid;
            g_n_lfix++;
        }
        return;
    }
    int si = find_sym(sym);
    if (si >= 0 && g_syms[si].defined && g_syms[si].section == g_cur_sec) {
        int32_t v = (int32_t)(g_syms[si].offset - (long long)(off + 4));
        buf_bytes(b, &v, 4);
    } else {
        static const unsigned char z[4] = {0,0,0,0};
        buf_bytes(b, z, 4);
        add_reloc(g_cur_sec, off, sym, rel_type, -4);
    }
}

static int parse_fast_rbp_disp(const char* p, int* disp_out, const char** rest_out) {
    int neg = 0;
    if (*p == '-') { neg = 1; p++; }
    if (*p < '0' || *p > '9') return 0;
    long long v = 0;
    while (*p >= '0' && *p <= '9') { v = v * 10 + (*p - '0'); p++; }
    if (p[0] != '(' || p[1] != '%' || p[2] != 'r' || p[3] != 'b' || p[4] != 'p' || p[5] != ')') return 0;
    *disp_out = (int)(neg ? -v : v);
    *rest_out = p + 6;
    return 1;
}

static int is_simple_sym(const char* s) {
    if (!*s) return 0;
    for (const char* p = s; *p; p++) {
        char c = *p;
        if (c == ' ' || c == '\t' || c == '(' || c == '*' || c == '@' || c == '+' || c == '-' || c == ',') return 0;
    }
    return 1;
}

static void parse_line(char* line, int lineno) {
    char* s = line;
    while (*s == ' ' || *s == '\t' || *s == '\r') s++;
    if (*s == '\0' || *s == '#') return;
    // 行末コメント・末尾空白を1パスで処理 (コメントなし・ラベルなしが95%)
    char* p = s;
    char* first_colon = NULL;
    while (*p) {
        if (*p == '#') { *p = '\0'; break; }
        if (*p == ':' && !first_colon) first_colon = p;
        p++;
    }
    while (p > s && (p[-1] == ' ' || p[-1] == '\t' || p[-1] == '\r' || p[-1] == '\n')) *--p = '\0';
    if (*s == '\0') return;

    // ラベル判定: 最初の ':' より前に空白・タブ・')'・'%' が無ければラベル
    if (first_colon && first_colon > s && first_colon[-1] != ')') {
        int is_lbl = 1;
        for (char* q = s; q < first_colon; q++) {
            if (*q == ' ' || *q == '\t' || *q == '%' || *q == ',') { is_lbl = 0; break; }
        }
        if (is_lbl) {
            *first_colon = '\0';
            define_label(s, lineno);
            s = first_colon + 1;
            while (*s == ' ' || *s == '\t') s++;
            if (*s == '\0') return;
        }
    }
    if (*s == '.') { parse_directive(s, lineno); return; }

    // Ultra-fast direct encoding for the most frequent instructions
    Buf* secb = &g_sec[g_cur_sec];
    switch (s[0]) {
    case 'm':
        if (s[1] == 'o' && s[2] == 'v') {
            if (s[3] == 'q' && s[4] == '\t') {
                const char* op = s + 5;
                if (op[0] == '%' && op[1] == 'r') {
                    if (strcmp(op, "%rdx, %rax") == 0) { static const unsigned char b[] = {0x48,0x89,0xd0}; buf_bytes(secb, b, 3); return; }
                    if (strcmp(op, "%rax, %rdx") == 0) { static const unsigned char b[] = {0x48,0x89,0xc2}; buf_bytes(secb, b, 3); return; }
                    if (strcmp(op, "%rax, %rcx") == 0) { static const unsigned char b[] = {0x48,0x89,0xc1}; buf_bytes(secb, b, 3); return; }
                    if (strcmp(op, "%rax, %rdi") == 0) { static const unsigned char b[] = {0x48,0x89,0xc7}; buf_bytes(secb, b, 3); return; }
                    if (strcmp(op, "%rax, %rsi") == 0) { static const unsigned char b[] = {0x48,0x89,0xc6}; buf_bytes(secb, b, 3); return; }
                    if (strcmp(op, "%rsp, %rbp") == 0) { static const unsigned char b[] = {0x48,0x89,0xe5}; buf_bytes(secb, b, 3); return; }
                    if (op[2] == 'a' && op[3] == 'x' && op[4] == ',' && op[5] == ' ') {
                        int disp; const char* rest;
                        if (parse_fast_rbp_disp(op + 6, &disp, &rest) && !*rest) {
                            emit_fast_disp_rbp(secb, 0x48, 0x89, disp); return;
                        }
                    }
                } else if (op[0] == '(' && op[1] == '%') {
                    if (strcmp(op, "(%rax), %rax") == 0) { static const unsigned char b[] = {0x48,0x8b,0x00}; buf_bytes(secb, b, 3); return; }
                    if (strcmp(op, "(%rax), %rdx") == 0) { static const unsigned char b[] = {0x48,0x8b,0x10}; buf_bytes(secb, b, 3); return; }
                } else if (op[0] == '-' || (op[0] >= '0' && op[0] <= '9')) {
                    int disp; const char* rest;
                    if (parse_fast_rbp_disp(op, &disp, &rest) && strcmp(rest, ", %rax") == 0) {
                        emit_fast_disp_rbp(secb, 0x48, 0x8b, disp); return;
                    }
                } else if (op[0] == '$') {
                    const char* p2 = op + 1;
                    int neg = 0; if (*p2 == '-') { neg = 1; p2++; }
                    if (*p2 >= '0' && *p2 <= '9') {
                        long long v = 0;
                        while (*p2 >= '0' && *p2 <= '9') { v = v * 10 + (*p2 - '0'); p2++; }
                        if (neg) v = -v;
                        if (v >= -2147483648LL && v <= 2147483647LL && p2[0] == ',' && p2[1] == ' ' && p2[2] == '%' && p2[3] == 'r') {
                            int reg = -1;
                            if (p2[4] == 'a' && p2[5] == 'x' && !p2[6]) reg = 0;
                            else if (p2[4] == 'c' && p2[5] == 'x' && !p2[6]) reg = 1;
                            else if (p2[4] == 's' && p2[5] == 'i' && !p2[6]) reg = 6;
                            if (reg >= 0) {
                                uint32_t imm = (uint32_t)(int32_t)v;
                                unsigned char b[7] = {0x48, 0xc7, (unsigned char)(0xc0 + reg),
                                    (unsigned char)(imm), (unsigned char)(imm>>8), (unsigned char)(imm>>16), (unsigned char)(imm>>24)};
                                buf_bytes(secb, b, 7); return;
                            }
                        }
                    }
                }
            } else if (s[3] == 'l' && s[4] == '\t') {
                const char* op = s + 5;
                if (strcmp(op, "$0, %eax") == 0) { static const unsigned char b[] = {0xb8,0x00,0x00,0x00,0x00}; buf_bytes(secb, b, 5); return; }
                if (op[0] == '%' && op[1] == 'e' && op[2] == 'a' && op[3] == 'x' && op[4] == ',' && op[5] == ' ') {
                    int disp; const char* rest;
                    if (parse_fast_rbp_disp(op + 6, &disp, &rest) && !*rest) {
                        emit_fast_disp_rbp(secb, 0, 0x89, disp); return;
                    }
                }
            } else if (s[3] == 's' && s[4] == 'l' && s[5] == 'q' && s[6] == '\t') {
                const char* op = s + 7;
                if (strcmp(op, "%eax, %rax") == 0) { static const unsigned char b[] = {0x48,0x63,0xc0}; buf_bytes(secb, b, 3); return; }
                if (strcmp(op, "(%rax), %rax") == 0) { static const unsigned char b[] = {0x48,0x63,0x00}; buf_bytes(secb, b, 3); return; }
                if (strcmp(op, "(%rax), %rdx") == 0) { static const unsigned char b[] = {0x48,0x63,0x10}; buf_bytes(secb, b, 3); return; }
                if (op[0] == '-' || (op[0] >= '0' && op[0] <= '9')) {
                    int disp; const char* rest;
                    if (parse_fast_rbp_disp(op, &disp, &rest) && strcmp(rest, ", %rax") == 0) {
                        emit_fast_disp_rbp(secb, 0x48, 0x63, disp); return;
                    }
                }
            }
        }
        break;
    case 'j':
        if (s[1] == 'm' && s[2] == 'p' && s[3] == '\t' && is_simple_sym(s + 4)) {
            buf_u8(secb, 0xe9); emit_fast_rel32(secb, s + 4, R_X86_64_PC32); return;
        }
        if (s[1] == 'e' && s[2] == '\t' && is_simple_sym(s + 3)) {
            static const unsigned char b[] = {0x0f, 0x84}; buf_bytes(secb, b, 2);
            emit_fast_rel32(secb, s + 3, R_X86_64_PC32); return;
        }
        if (s[1] == 'n' && s[2] == 'e' && s[3] == '\t' && is_simple_sym(s + 4)) {
            static const unsigned char b[] = {0x0f, 0x85}; buf_bytes(secb, b, 2);
            emit_fast_rel32(secb, s + 4, R_X86_64_PC32); return;
        }
        break;
    case 'c':
        if (s[1] == 'a' && s[2] == 'l' && s[3] == 'l' && s[4] == '\t' && is_simple_sym(s + 5)) {
            buf_u8(secb, 0xe8); emit_fast_rel32(secb, s + 5, R_X86_64_PLT32); return;
        }
        break;
    case 'p':
        if (s[1] == 'u' && strcmp(s, "pushq\t%rax") == 0) { buf_u8(secb, 0x50); return; }
        if (s[1] == 'u' && strcmp(s, "pushq\t%rbp") == 0) { buf_u8(secb, 0x55); return; }
        if (s[1] == 'o' && strcmp(s, "popq\t%rax") == 0)  { buf_u8(secb, 0x58); return; }
        if (s[1] == 'o' && strcmp(s, "popq\t%rbp") == 0)  { buf_u8(secb, 0x5d); return; }
        if (s[1] == 'o' && strcmp(s, "popq\t%rcx") == 0)  { buf_u8(secb, 0x59); return; }
        break;
    case 't':
        if (strcmp(s, "testq\t%rax, %rax") == 0) { static const unsigned char b[] = {0x48,0x85,0xc0}; buf_bytes(secb, b, 3); return; }
        break;
    case 'a':
        if (strcmp(s, "addq\t$8, %rsp") == 0)  { static const unsigned char b[] = {0x48,0x83,0xc4,0x08}; buf_bytes(secb, b, 4); return; }
        if (strcmp(s, "addq\t$16, %rsp") == 0) { static const unsigned char b[] = {0x48,0x83,0xc4,0x10}; buf_bytes(secb, b, 4); return; }
        break;
    case 's':
        if (strcmp(s, "subq\t$8, %rsp") == 0)  { static const unsigned char b[] = {0x48,0x83,0xec,0x08}; buf_bytes(secb, b, 4); return; }
        break;
    case 'x':
        if (strcmp(s, "xorl\t%eax, %eax") == 0) { static const unsigned char b[] = {0x31,0xc0}; buf_bytes(secb, b, 2); return; }
        break;
    case 'l':
        if (s[1] == 'e' && s[2] == 'a') {
            if (s[3] == 'v' && s[4] == 'e' && !s[5]) { buf_u8(secb, 0xc9); return; }
            if (s[3] == 'q' && s[4] == '\t') {
                const char* lp = strchr(s + 5, '(');
                if (lp && lp > s + 5 && strcmp(lp, "(%rip), %rax") == 0) {
                    char sym[MAX_IDENT];
                    size_t sl = (size_t)(lp - (s + 5));
                    if (sl < MAX_IDENT) {
                        memcpy(sym, s + 5, sl); sym[sl] = '\0';
                        if (is_simple_sym(sym)) {
                            static const unsigned char b[] = {0x48, 0x8d, 0x05}; buf_bytes(secb, b, 3);
                            emit_fast_rel32(secb, sym, R_X86_64_PC32); return;
                        }
                    }
                }
            }
        }
        break;
    case 'r':
        if (s[1] == 'e' && s[2] == 't' && !s[3]) { buf_u8(secb, 0xc3); return; }
        break;
    default:
        break;
    }

    // プレフィックス
    int lock = 0, rep = 0;
    if (*s == 'l' && strncmp(s, "lock ", 5) == 0) { lock = 1; s += 5; while (*s == ' ' || *s == '\t') s++; }
    else if (*s == 'r') {
        if (strncmp(s, "rep ", 4) == 0) { rep = 0xF3; s += 4; while (*s == ' ' || *s == '\t') s++; }
        else if (strncmp(s, "repz ", 5) == 0) { rep = 0xF3; s += 5; while (*s == ' ' || *s == '\t') s++; }
        else if (strncmp(s, "repnz ", 6) == 0) { rep = 0xF2; s += 6; while (*s == ' ' || *s == '\t') s++; }
    }

    char* mnem_end = s;
    while (*mnem_end && *mnem_end != ' ' && *mnem_end != '\t') mnem_end++;
    char mnem[32];
    int ml = (int)(mnem_end - s);
    if (ml > 31) ml = 31;
    memcpy(mnem, s, (size_t)ml); mnem[ml] = '\0';
    char* ops_text = mnem_end;
    while (*ops_text == ' ' || *ops_text == '\t') ops_text++;

    char* items[4];
    int ni = 0;
    if (*ops_text) ni = split_operands(ops_text, items, 4);
    Operand ops[4];
    for (int i = 0; i < ni; i++) parse_operand(items[i], &ops[i]);

    if (lock) buf_u8(&g_sec[g_cur_sec], 0xF0);
    if (rep) buf_u8(&g_sec[g_cur_sec], (unsigned)rep);
    encode_insn(g_cur_sec, mnem, ops, ni, lineno, 0);
}

typedef struct { char* data; int len, cap; } StrTab;
static void st_init(StrTab* t) { t->data = NULL; t->len = 0; t->cap = 0; }
static int st_add(StrTab* t, const char* s) {
    int off = t->len;
    int n = (int)strlen(s) + 1;
    if (t->len + n > t->cap) {
        t->cap = t->cap ? t->cap * 2 : 256;
        while (t->cap < t->len + n) t->cap *= 2;
        t->data = xrealloc(t->data, (size_t)t->cap);
    }
    memcpy(t->data + t->len, s, (size_t)n);
    t->len += n;
    return off;
}

static int count_relocs_in(int sec) {
    int c = 0;
    for (int i = 0; i < g_n_relocs; i++) if (g_relocs[i].section == sec) c++;
    return c;
}

static int write_object(const char* path) {
    StrTab strtab; st_init(&strtab);
    st_add(&strtab, "");           // インデックス 0
    int n_local = 0, n_global = 0;
    for (int i = 0; i < g_n_syms; i++) {
        if (g_syms[i].defined && !g_syms[i].is_global) n_local++;
        else n_global++;
    }
    int total = 1 + 6 + n_local + n_global;
    Elf64_Sym* syms = xcalloc((size_t)total, sizeof(Elf64_Sym));
    int* symidx = xcalloc((size_t)(g_n_syms > 0 ? g_n_syms : 1), sizeof(int));
    int idx = 1;
    // セクションシンボル
    static const char* secnames[7] = { "", ".text", ".data", ".rodata", ".bss", ".tdata", ".tbss" };
    for (int s = 1; s <= 6; s++) {
        syms[idx].st_name = (uint32_t)st_add(&strtab, secnames[s]);
        syms[idx].st_info = (unsigned char)((STB_LOCAL << 4) | STT_SECTION);
        syms[idx].st_shndx = (uint16_t)s;
        idx++;
    }
    int first_global = idx + n_local;
    for (int pass = 0; pass < 2; pass++) {
        for (int i = 0; i < g_n_syms; i++) {
            int is_local = g_syms[i].defined && !g_syms[i].is_global;
            if ((pass == 0) != (is_local != 0)) continue;
            symidx[i] = idx;
            syms[idx].st_name = (uint32_t)st_add(&strtab, g_syms[i].name);
            int bind = is_local ? STB_LOCAL : STB_GLOBAL;
            int type = g_syms[i].is_func ? STT_FUNC : (g_syms[i].defined ? STT_OBJECT : STT_NOTYPE);
            if (g_syms[i].section == SEC_TDATA || g_syms[i].section == SEC_TBSS) type = STT_TLS;
            if (strncmp(g_syms[i].name, ".L", 2) == 0) type = STT_NOTYPE;
            syms[idx].st_info = (unsigned char)((bind << 4) | type);
            syms[idx].st_shndx = g_syms[i].defined ? (uint16_t)g_syms[i].section : 0;
            syms[idx].st_value = g_syms[i].defined ? (uint64_t)g_syms[i].offset : 0;
            syms[idx].st_size = (uint64_t)g_syms[i].size;
            idx++;
        }
    }

    Buf rela[7];
    for (int s = 0; s < 7; s++) buf_init(&rela[s]);
    for (int s = 1; s <= SEC_TBSS; s++) {
        for (int i = 0; i < g_n_relocs; i++) {
            Reloc* r = &g_relocs[i];
            if (r->section != s) continue;
            int si = find_sym(r->sym);
            int sidx = (si >= 0) ? symidx[si] : 0;
            Elf64_Rela e;
            memset(&e, 0, sizeof(e));
            e.r_offset = (uint64_t)r->offset;
            e.r_info = ((uint64_t)(uint32_t)sidx << 32) | (uint32_t)r->type;
            e.r_addend = r->addend;
            buf_bytes(&rela[s], &e, (int)sizeof(e));
        }
    }

    StrTab shstr; st_init(&shstr);
    st_add(&shstr, "");
    int name_text = st_add(&shstr, ".text");
    int name_data = st_add(&shstr, ".data");
    int name_rodata = st_add(&shstr, ".rodata");
    int name_bss = st_add(&shstr, ".bss");
    int name_tdata = st_add(&shstr, ".tdata");
    int name_tbss = st_add(&shstr, ".tbss");
    int name_rtd = st_add(&shstr, ".rela.tdata");
    int name_rtb = st_add(&shstr, ".rela.tbss");
    int name_rt = st_add(&shstr, ".rela.text");
    int name_rd = st_add(&shstr, ".rela.data");
    int name_rr = st_add(&shstr, ".rela.rodata");
    int name_sym = st_add(&shstr, ".symtab");
    int name_str = st_add(&shstr, ".strtab");
    int name_shstr = st_add(&shstr, ".shstrtab");

    int n_sec = 15;   // null,text,data,rodata,bss,tdata,tbss,rela.*(5),symtab,strtab,shstrtab
    Elf64_Shdr* sh = xcalloc((size_t)n_sec, sizeof(Elf64_Shdr));

    Buf out; buf_init(&out);
    // ELF ヘッダ (後で埋める)
    Elf64_Ehdr eh;
    memset(&eh, 0, sizeof(eh));
    buf_bytes(&out, &eh, (int)sizeof(eh));

    // セクション内容を順に書く
    uint64_t off_text = (uint64_t)out.len;
    if (g_sec[SEC_TEXT].len) buf_bytes(&out, g_sec[SEC_TEXT].buf, g_sec[SEC_TEXT].len);
    while (out.len % 8) buf_u8(&out, 0);
    uint64_t off_data = (uint64_t)out.len;
    if (g_sec[SEC_DATA].len) buf_bytes(&out, g_sec[SEC_DATA].buf, g_sec[SEC_DATA].len);
    while (out.len % 8) buf_u8(&out, 0);
    uint64_t off_rodata = (uint64_t)out.len;
    if (g_sec[SEC_RODATA].len) buf_bytes(&out, g_sec[SEC_RODATA].buf, g_sec[SEC_RODATA].len);
    while (out.len % 8) buf_u8(&out, 0);
    uint64_t off_tdata = (uint64_t)out.len;
    if (g_sec[SEC_TDATA].len) buf_bytes(&out, g_sec[SEC_TDATA].buf, g_sec[SEC_TDATA].len);
    while (out.len % 8) buf_u8(&out, 0);
    uint64_t off_tbss = off_tdata;   // NOBITS はファイル内容を持たない
    uint64_t off_rela[7] = {0};
    for (int s = 1; s <= SEC_TBSS; s++) {
        off_rela[s] = (uint64_t)out.len;
        if (rela[s].len) buf_bytes(&out, rela[s].buf, rela[s].len);
    }
    uint64_t off_sym = (uint64_t)out.len;
    buf_bytes(&out, syms, total * (int)sizeof(Elf64_Sym));
    uint64_t off_str = (uint64_t)out.len;
    buf_bytes(&out, strtab.data, strtab.len);
    uint64_t off_shstr = (uint64_t)out.len;
    buf_bytes(&out, shstr.data, shstr.len);
    while (out.len % 8) buf_u8(&out, 0);
    uint64_t off_sh = (uint64_t)out.len;

    int ri = 7;
    struct { int sec; int name; } rela_map[5] = {
        {SEC_TEXT, name_rt}, {SEC_DATA, name_rd}, {SEC_RODATA, name_rr},
        {SEC_TDATA, name_rtd}, {SEC_TBSS, name_rtb}
    };
    for (int i = 0; i < 5; i++) {
        int s = rela_map[i].sec;
        sh[ri].sh_name = (uint32_t)rela_map[i].name;
        sh[ri].sh_type = SHT_RELA;
        sh[ri].sh_flags = 0;
        sh[ri].sh_offset = off_rela[s];
        sh[ri].sh_size = (uint64_t)rela[s].len;
        sh[ri].sh_link = 12;     // .symtab
        sh[ri].sh_info = (uint32_t)s;
        sh[ri].sh_addralign = 8;
        sh[ri].sh_entsize = sizeof(Elf64_Rela);
        ri++;
    }
    sh[1].sh_name = (uint32_t)name_text; sh[1].sh_type = SHT_PROGBITS;
    sh[1].sh_flags = SHF_ALLOC | SHF_EXECINSTR; sh[1].sh_offset = off_text;
    sh[1].sh_size = (uint64_t)g_sec[SEC_TEXT].len;
    sh[1].sh_addralign = (uint64_t)(g_sec_align[SEC_TEXT] > 16 ? g_sec_align[SEC_TEXT] : 16);
    sh[2].sh_name = (uint32_t)name_data; sh[2].sh_type = SHT_PROGBITS;
    sh[2].sh_flags = SHF_ALLOC | SHF_WRITE; sh[2].sh_offset = off_data;
    sh[2].sh_size = (uint64_t)g_sec[SEC_DATA].len;
    sh[2].sh_addralign = (uint64_t)(g_sec_align[SEC_DATA] > 8 ? g_sec_align[SEC_DATA] : 8);
    sh[3].sh_name = (uint32_t)name_rodata; sh[3].sh_type = SHT_PROGBITS;
    sh[3].sh_flags = SHF_ALLOC; sh[3].sh_offset = off_rodata;
    sh[3].sh_size = (uint64_t)g_sec[SEC_RODATA].len;
    sh[3].sh_addralign = (uint64_t)(g_sec_align[SEC_RODATA] > 8 ? g_sec_align[SEC_RODATA] : 8);
    sh[4].sh_name = (uint32_t)name_bss; sh[4].sh_type = SHT_NOBITS;
    sh[4].sh_flags = SHF_ALLOC | SHF_WRITE; sh[4].sh_offset = off_rodata;
    sh[4].sh_size = (uint64_t)g_sec[SEC_BSS].len;
    sh[4].sh_addralign = (uint64_t)(g_sec_align[SEC_BSS] > 8 ? g_sec_align[SEC_BSS] : 8);
    sh[5].sh_name = (uint32_t)name_tdata; sh[5].sh_type = SHT_PROGBITS;
    sh[5].sh_flags = SHF_ALLOC | SHF_WRITE | SHF_TLS; sh[5].sh_offset = off_tdata;
    sh[5].sh_size = (uint64_t)g_sec[SEC_TDATA].len;
    sh[5].sh_addralign = (uint64_t)(g_sec_align[SEC_TDATA] > 8 ? g_sec_align[SEC_TDATA] : 8);
    sh[6].sh_name = (uint32_t)name_tbss; sh[6].sh_type = SHT_NOBITS;
    sh[6].sh_flags = SHF_ALLOC | SHF_WRITE | SHF_TLS; sh[6].sh_offset = off_tbss;
    sh[6].sh_size = (uint64_t)g_sec[SEC_TBSS].len;
    sh[6].sh_addralign = (uint64_t)(g_sec_align[SEC_TBSS] > 8 ? g_sec_align[SEC_TBSS] : 8);
    sh[12].sh_name = (uint32_t)name_sym; sh[12].sh_type = SHT_SYMTAB;
    sh[12].sh_offset = off_sym; sh[12].sh_size = (uint64_t)(total * (int)sizeof(Elf64_Sym));
    sh[12].sh_link = 13; sh[12].sh_info = (uint32_t)first_global;
    sh[12].sh_addralign = 8; sh[12].sh_entsize = sizeof(Elf64_Sym);
    sh[13].sh_name = (uint32_t)name_str; sh[13].sh_type = SHT_STRTAB;
    sh[13].sh_offset = off_str; sh[13].sh_size = (uint64_t)strtab.len; sh[13].sh_addralign = 1;
    sh[14].sh_name = (uint32_t)name_shstr; sh[14].sh_type = SHT_STRTAB;
    sh[14].sh_offset = off_shstr; sh[14].sh_size = (uint64_t)shstr.len; sh[14].sh_addralign = 1;

    buf_bytes(&out, sh, n_sec * (int)sizeof(Elf64_Shdr));

    unsigned char ident[16] = { 0x7f, 'E', 'L', 'F', 2, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0 };
    memcpy(eh.e_ident, ident, 16);
    eh.e_type = 1;        // ET_REL
    eh.e_machine = 62;    // EM_X86_64
    eh.e_version = 1;
    eh.e_entry = 0;
    eh.e_phoff = 0;
    eh.e_shoff = off_sh;
    eh.e_flags = 0;
    eh.e_ehsize = (uint16_t)sizeof(Elf64_Ehdr);
    eh.e_phentsize = 0;
    eh.e_phnum = 0;
    eh.e_shentsize = (uint16_t)sizeof(Elf64_Shdr);
    eh.e_shnum = (uint16_t)n_sec;
    eh.e_shstrndx = 14;
    memcpy(out.buf, &eh, sizeof(eh));

    FILE* f = fopen(path, "wb");
    if (!f) { diag_error(0, 0, "cannot open output '%s'", path); return 1; }
    fwrite(out.buf, 1, (size_t)out.len, f);
    fclose(f);

    free(syms); free(symidx); free(sh);
    free(strtab.data); free(shstr.data); free(out.buf);
    for (int s = 0; s < 7; s++) free(rela[s].buf);
    return 0;
}

static void asm_resolve_and_patch(void) {
    // ローカル整数ラベル (.L<id>) の前方参照を解決する
    for (int i = 0; i < g_n_lfix; i++) {
        LocalFix* lf = &g_lfix[i];
        if (lf->lbl_id >= 0 && lf->lbl_id < g_llbl_cap && g_llbl_sec[lf->lbl_id] == lf->section) {
            int32_t v = (int32_t)(g_llbl_off[lf->lbl_id] - (lf->offset + 4));
            memcpy(g_sec[lf->section].buf + lf->offset, &v, 4);
        }
    }
    // .set の別名を解決する
    for (int i = 0; i < g_nalias; i++) {
        int ai = find_sym(g_aliases[i].name);
        int ti = find_sym(g_aliases[i].target);
        if (ai < 0 || ti < 0) continue;
        if (!g_syms[ti].defined) continue;
        g_syms[ai].defined = 1;
        g_syms[ai].section = g_syms[ti].section;
        g_syms[ai].offset = g_syms[ti].offset;
        g_syms[ai].is_func = g_syms[ti].is_func;
    }
    // 前方参照だった同一セクション内シンボル参照を直接解決して再配置から取り除く
    int out_r = 0;
    for (int i = 0; i < g_n_relocs; i++) {
        Reloc* r = &g_relocs[i];
        if (r->type == R_X86_64_PC32 || r->type == R_X86_64_PLT32) {
            int lid = parse_local_lbl_id(r->sym);
            if (lid >= 0 && lid < g_llbl_cap && g_llbl_sec[lid] == r->section) {
                int32_t v = (int32_t)((long long)g_llbl_off[lid] + r->addend - (long long)r->offset);
                memcpy(g_sec[r->section].buf + r->offset, &v, 4);
                continue;
            }
            int si = find_sym(r->sym);
            if (si >= 0 && g_syms[si].defined && g_syms[si].section == r->section) {
                int32_t v = (int32_t)(g_syms[si].offset + r->addend - (long long)r->offset);
                memcpy(g_sec[r->section].buf + r->offset, &v, 4);
                continue;
            }
        } else if (r->type == R_X86_64_64) {
            int si = find_sym(r->sym);
            if (si >= 0 && g_syms[si].defined && g_syms[si].section == r->section) {
                int64_t val = g_syms[si].offset + r->addend;
                memcpy(g_sec[r->section].buf + r->offset, &val, 8);
                continue;
            }
        }
        if (out_r != i) g_relocs[out_r] = *r;
        out_r++;
    }
    g_n_relocs = out_r;
}

void asm_stream_begin(void) {
    g_n_syms = 0; g_n_relocs = 0; g_cur_sec = SEC_TEXT; g_asm_errors = 0; g_nalias = 0;
    g_n_lfix = 0;
    for (int i = 0; i < g_llbl_cap; i++) g_llbl_sec[i] = -1;
    asm_sym_hash_reset();
    for (int i = 0; i < SEC_COUNT; i++) g_sec_align[i] = 1;
    for (int s = 0; s < SEC_COUNT; s++) { buf_init(&g_sec[s]); }
    g_pass = 2; g_quiet = 0;
}

void asm_stream_bytes(const void* data, size_t n) {
    buf_bytes(&g_sec[g_cur_sec], data, n);
}

void asm_stream_u8(unsigned b) {
    buf_u8(&g_sec[g_cur_sec], b);
}

void asm_stream_disp_rbp(unsigned char rex, unsigned char op, int disp) {
    emit_fast_disp_rbp(&g_sec[g_cur_sec], rex, op, disp);
}

void asm_stream_local_label(int id) {
    llbl_ensure(id);
    g_llbl_sec[id] = g_cur_sec;
    g_llbl_off[id] = (int)g_sec[g_cur_sec].len;
}

void asm_stream_jmp_local(unsigned char op1, unsigned char op2, int id) {
    Buf* b = &g_sec[g_cur_sec];
    if (op2) {
        unsigned char pfx[2] = { op1, op2 };
        buf_bytes(b, pfx, 2);
    } else {
        buf_u8(b, op1);
    }
    int off = (int)b->len;
    if (id < g_llbl_cap && g_llbl_sec[id] == g_cur_sec) {
        int32_t v = (int32_t)(g_llbl_off[id] - (off + 4));
        buf_bytes(b, &v, 4);
    } else {
        static const unsigned char z[4] = {0,0,0,0};
        buf_bytes(b, z, 4);
        if (g_n_lfix >= g_cap_lfix) {
            g_cap_lfix = g_cap_lfix ? g_cap_lfix * 2 : 1024;
            g_lfix = xrealloc(g_lfix, sizeof(LocalFix) * (size_t)g_cap_lfix);
        }
        g_lfix[g_n_lfix].section = g_cur_sec;
        g_lfix[g_n_lfix].offset = off;
        g_lfix[g_n_lfix].lbl_id = id;
        g_n_lfix++;
    }
}

void asm_stream_call_sym(const char* sym) {
    Buf* b = &g_sec[g_cur_sec];
    buf_u8(b, 0xe8);
    emit_fast_rel32(b, sym, R_X86_64_PLT32);
}

void asm_stream_mov_imm32_reg(int reg, int imm) {
    uint32_t u = (uint32_t)imm;
    unsigned char b[7] = { 0x48, 0xc7, (unsigned char)(0xc0 + reg),
        (unsigned char)(u), (unsigned char)(u >> 8), (unsigned char)(u >> 16), (unsigned char)(u >> 24) };
    buf_bytes(&g_sec[g_cur_sec], b, 7);
}

void asm_stream_cmp_imm32_rax(int imm) {
    Buf* b = &g_sec[g_cur_sec];
    if (imm >= -128 && imm <= 127) {
        unsigned char tmp[4] = { 0x48, 0x83, 0xf8, (unsigned char)(imm & 0xff) };
        buf_bytes(b, tmp, 4);
    } else {
        uint32_t u = (uint32_t)imm;
        unsigned char tmp[6] = { 0x48, 0x3d,
            (unsigned char)(u), (unsigned char)(u >> 8), (unsigned char)(u >> 16), (unsigned char)(u >> 24) };
        buf_bytes(b, tmp, 6);
    }
}

static void parse_line_semi(char* ln, int lineno) {
    if (!strchr(ln, ';')) { parse_line(ln, lineno); return; }
    char seg[1024];
    int si = 0;
    char pend[32] = {0};
    for (const char* q = ln;; q++) {
        if (*q == ';' || *q == '\0' || si >= (int)sizeof(seg) - 2) {
            seg[si] = '\0';
            const char* t2 = seg;
            while (*t2 == ' ' || *t2 == '\t') t2++;
            size_t tl = strlen(t2);
            while (tl > 0 && (t2[tl-1] == ' ' || t2[tl-1] == '\t')) tl--;
            int is_pfx = (tl > 0) && (
                (tl == 4 && strncmp(t2, "lock", 4) == 0) ||
                (tl == 3 && strncmp(t2, "rep", 3) == 0) ||
                (tl == 4 && strncmp(t2, "repz", 4) == 0) ||
                (tl == 5 && strncmp(t2, "repnz", 5) == 0) ||
                (tl == 6 && strncmp(t2, "data16", 6) == 0) ||
                (tl == 7 && strncmp(t2, "notrack", 7) == 0));
            if (is_pfx) {
                snprintf(pend, sizeof(pend), "%.*s", (int)tl, t2);
            } else if (tl > 0) {
                char joined[1088];
                snprintf(joined, sizeof(joined), "%s%s%s", pend, pend[0] ? " " : "", t2);
                parse_line(joined, lineno);
                pend[0] = '\0';
            }
            si = 0;
            if (*q == '\0') break;
            continue;
        }
        seg[si++] = *q;
    }
}

void asm_stream_text_line(char* line) {
    char* p = line;
    for (;;) {
        char* nl = strchr(p, '\n');
        if (!nl) { parse_line_semi(p, 0); break; }
        *nl = '\0';
        parse_line_semi(p, 0);
        p = nl + 1;
    }
}

int asm_stream_finish(const char* obj_path) {
    asm_resolve_and_patch();
    g_pass = 0;
    int rc = 0;
    if (g_asm_errors == 0 && diag_errors() == 0) rc = write_object(obj_path);
    for (int s = 0; s < SEC_COUNT; s++) free(g_sec[s].buf);
    free(g_syms); g_syms = NULL; g_cap_syms = 0;
    free(g_relocs); g_relocs = NULL; g_cap_relocs = 0;
    free(g_llbl_off); g_llbl_off = NULL;
    free(g_llbl_sec); g_llbl_sec = NULL; g_llbl_cap = 0;
    free(g_lfix); g_lfix = NULL; g_n_lfix = 0; g_cap_lfix = 0;
    return rc;
}

int assemble_memory(char* work, size_t got, const char* obj_path) {
    asm_stream_begin();

    int nlines = 0, cap = 4096;
    char** lines = xmalloc(sizeof(char*) * (size_t)cap);
    if (strstr(work, "/*") != NULL) {
        for (size_t i = 0; i + 1 < got; i++) {
            if (work[i] == '/' && work[i+1] == '*') {
                work[i] = ' '; work[i+1] = ' ';
                i += 2;
                while (i + 1 < got && !(work[i] == '*' && work[i+1] == '/')) {
                    if (work[i] != '\n') work[i] = ' ';
                    i++;
                }
                if (i + 1 < got) { work[i] = ' '; work[i+1] = ' '; i++; }
            }
        }
    }
    char* p = work;
    while (*p) {
        char* e = strchr(p, '\n');
        if (e) *e = '\0';
        if (nlines >= cap) { cap *= 2; lines = xrealloc(lines, sizeof(char*) * (size_t)cap); }
        lines[nlines++] = p;
        if (!e) break;
        p = e + 1;
    }

    rewrite_numeric_labels(lines, nlines);
    if (getenv("AS23_DEBUG")) {
        for (int i = 0; i < nlines; i++) fprintf(stderr, "ASM %d: %s\n", i + 1, lines[i]);
    }

    for (int i = 0; i < nlines; i++) parse_line_semi(lines[i], i + 1);
    free(lines);
    return asm_stream_finish(obj_path);
}

int assemble_file(const char* asm_path, const char* obj_path) {
    FILE* f = fopen(asm_path, "rb");
    if (!f) { diag_error(0, 0, "cannot open '%s'", asm_path); return 1; }
    fseek(f, 0, SEEK_END);
    long sz = ftell(f);
    fseek(f, 0, SEEK_SET);
    char* text = xmalloc((size_t)sz + 2);
    size_t got = fread(text, 1, (size_t)sz, f);
    text[got] = '\0';
    fclose(f);
    int rc = assemble_memory(text, got, obj_path);
    free(text);
    return rc;
}
