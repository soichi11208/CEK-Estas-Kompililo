#include "link_internal.h"
#include <string.h>
#include <stdlib.h>
#include <sys/stat.h>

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

int link_pe_executable(char** objs, int n_objs, const char* out_path) {
    g_nobj = 0; g_nsym = 0;
    memset(g_sym_hash, -1, sizeof(g_sym_hash));
    g_nlgot = 0;
    if (n_objs > MAX_OBJ) { diag_error(0, 0, "too many object files"); return 1; }
    for (int i = 0; i < n_objs; i++) {
        if (link_load_object(objs[i], &g_obj[g_nobj]) != 0) return 1;
        g_nobj++;
    }

    long t = 0, r = 0, d = 0, b = 0;
    for (int oi = 0; oi < g_nobj; oi++) {
        Obj* o = &g_obj[oi];
        long at = o->align_text > 0 ? o->align_text : 16;
        long ar = o->align_rodata > 0 ? o->align_rodata : 16;
        long ad = o->align_data > 0 ? o->align_data : 16;
        long ab = o->align_bss > 0 ? o->align_bss : 16;
        t = (long)link_align_up((uint64_t)t, (uint64_t)at); o->out_text = t; t += o->size_text;
        r = (long)link_align_up((uint64_t)r, (uint64_t)ar); o->out_rodata = r; r += o->size_rodata;
        d = (long)link_align_up((uint64_t)d, (uint64_t)ad); o->out_data = d; d += o->size_data;
        b = (long)link_align_up((uint64_t)b, (uint64_t)ab); o->out_bss = b; b += o->size_bss;
    }
    long text_body_size = t, rodata_size = r, data_size = d, bss_size = b;

    for (int oi = 0; oi < g_nobj; oi++) {
        Obj* o = &g_obj[oi];
        for (int k = 1; k < o->nsyms; k++) {
            Sym* s = &o->syms[k];
            int bind = s->st_info >> 4;
            if (bind != STB_GLOBAL && bind != STB_WEAK) continue;
            if (s->st_shndx == SHN_UNDEF || s->st_shndx >= o->nsh) continue;
            Gsym* g = link_sym_get(o->strtab + s->st_name);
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
    Gsym* g_getmain = link_sym_get("__getmainargs");
    Gsym* g_exitproc = link_sym_get("ExitProcess");
    if (g_getmain && !g_getmain->defined) g_getmain->lib = 1;   // msvcrt.dll
    if (g_exitproc && !g_exitproc->defined) g_exitproc->lib = 0; // kernel32.dll

    for (int oi = 0; oi < g_nobj; oi++) {
        Obj* o = &g_obj[oi];
        for (int si = 1; si < o->nsh; si++) {
            Shdr* rs = &o->sh[si];
            if (rs->sh_type != SHT_RELA) continue;
            Rela* rl = link_rp(o->data, o->size, (size_t)rs->sh_offset, (size_t)rs->sh_size);
            if (!rl) continue;
            int n = (int)(rs->sh_size / sizeof(Rela));
            for (int k = 0; k < n; k++) {
                int symi = (int)(rl[k].r_info >> 32);
                int type = (int)(rl[k].r_info & 0xffffffff);
                if (symi <= 0 || symi >= o->nsyms) continue;
                Sym* ls = &o->syms[symi];
                int bind = ls->st_info >> 4;
                if (ls->st_shndx == SHN_UNDEF && (bind == STB_GLOBAL || bind == STB_WEAK)) {
                    Gsym* g = link_sym_get(o->strtab + ls->st_name);
                    if (g && !g->defined && g->lib < 0)
                        g->lib = is_kernel32_sym(g->name) ? 0 : 1;
                } else if (type == R_X86_64_GOTPCREL) {
                    Gsym* g = link_sym_find(o->strtab + ls->st_name);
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
    long stub_off = (long)link_align_up((uint64_t)(text_code_off + text_body_size), 16);
    long text_vsize = stub_off + nimp * 8;
    long text_fsize = (long)link_align_up((uint64_t)text_vsize, 0x200);

    uint64_t ImageBase = 0x400000ULL;
    uint32_t text_rva = 0x1000;
    uint32_t rdata_rva = (uint32_t)link_align_up((uint64_t)text_rva + (uint64_t)text_vsize, 0x1000);

    // .rdata: rodata | got (ngot*8) | ImportDir (3*20) | ILT_k32 | ILT_msv | IAT_k32 | IAT_msv | HintNames + DLL names
    long rodata_off = 0;
    long got_off = (long)link_align_up((uint64_t)rodata_size, 8);
    long idata_off = (long)link_align_up((uint64_t)(got_off + ngot * 8), 8);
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
    long rdata_fsize = (long)link_align_up((uint64_t)rdata_vsize, 0x200);

    uint32_t data_rva = (uint32_t)link_align_up((uint64_t)rdata_rva + (uint64_t)rdata_vsize, 0x1000);
    long data_off = 0;
    long bss_off = (long)link_align_up((uint64_t)data_size, 16);
    long data_vsize = bss_off + bss_size;
    if (data_vsize == 0) data_vsize = 16;
    long data_fsize = (long)link_align_up((uint64_t)data_size, 0x200);
    uint32_t size_of_image = (uint32_t)link_align_up((uint64_t)data_rva + (uint64_t)data_vsize, 0x1000);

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
        Gsym* gm = link_sym_find("main");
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
        Gsym* ia = link_sym_find("__cek_init_array_start");
        Gsym* ib = link_sym_find("__cek_init_array_end");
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
        Gsym* fa = link_sym_find("__cek_fini_array_start");
        Gsym* fb = link_sym_find("__cek_fini_array_end");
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
            Rela* rl = link_rp(o->data, o->size, (size_t)rs->sh_offset, (size_t)rs->sh_size);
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
                Gsym* g = link_sym_find(nm);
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
