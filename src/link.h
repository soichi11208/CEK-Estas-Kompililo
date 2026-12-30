#pragma once
/* cek 用リンカ: ELF64 オブジェクト + 共有ライブラリ → 動的実行ファイル */
int link_executable(char** objs, int n_objs, const char* out_path);
int link_add_library(const char* name);
void link_set_default_libraries(void);   /* libm / libgcc_s を検索対象に加える */
void link_set_pie(int on);
void link_set_shared(int on);
void link_set_prefer_static(int on);
void link_set_win64(int on);
int  link_preload_begin(int n_objs);
int  link_preload_object_at(int idx, const char* path);
void link_preload_abort(void);
