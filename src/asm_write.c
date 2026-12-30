#include "asm_internal.h"
#include <stdlib.h>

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

int asm_write_object(const char* path) {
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
            int si = asm_find_sym(r->sym);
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
