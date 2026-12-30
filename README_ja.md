# CEK (CEK Estas Kompililo)

[English](README.md) | 日本語

CEK は、C 言語で実装された自己ホスト可能な x86-64 向け C コンパイラです。
プリプロセッサ・アセンブラ・リンカをすべて内蔵しており、外部ツールに依存せずに C11 / C17 / C23 のソースコードから実行バイナリを生成できます。

- **対象ターゲット**: x86-64 Linux（ELF / PIE / 共有ライブラリ）および Windows x64（PE、`--target=win64`）
- **実績**: セルフホスティング（stage1 / stage2 バイト完全一致）、musl libc（x86-64）ビルド成功

---

## 主な特徴

- **フル内蔵ツールチェーン**
  - プリプロセッサ（`pp.c`）、レキサ（`lex.c`）、パーサ（`parse.c` / `parse_expr.c`）、意味解析（`sema.c`）、AST 最適化（`opt.c`）、コード生成（`codegen*.c`）、インメモリアセンブラ（`asm.c`）、リンカ（`link.c`）を単一バイナリに統合
  - `-O0` ではテキストアセンブリを経由せず直接バイナリを出力
  - 複数ソースの `fork()` 並列コンパイルと、`libc` / `libm` / `libgcc_s` の事前ロードによる高速リンク
- **内蔵アセンブラの AVX2 / VEX 対応**
  - 2/3 バイト VEX エンコーダと主要 AVX2 命令（`vmovdqu`, `vpbroadcastd`, `vpmulld`, `vpaddd`, `vpcmpeqb`, `vpmovmskb`, `vpxor`, `vzeroupper` など）をサポート
  - PIE 安全な PC 相対 `.long symA - symB` リロケーションに対応
- **最適化パイプライン（`-O0`〜`-O3` / `-Ofast`）**
  - `-O1`: 定数畳み込み・代数簡約・強度削減・到達不能コード除去・ピープホール最適化
  - `-O2` / `-Os`: レジスタ割当（最大 9 レジスタ / リーフ関数の caller-saved 優先・フレームレス化）、ベースケース早期リターンの shrink-wrapping、末尾再帰 & 結合的アキュムレータ TCO、ループ不変式移動（LICM）、ループ反転 + `.p2align 4`、密度に応じた `switch` ジャンプテーブル
  - `-O3` / `-Ofast`: AVX2 2x8-int 行列積ベクトル化（エイリアス検査付き）、AVX2 32B/iter バイトカウント（`vpcmpeqb` + `vpmovmskb` + `popcntl`）、バイト埋めループの `memset` 化、4x アンロールバイトストア、内積ループのポインタ強度削減

---

## ベンチマーク

測定環境: x86-64 Linux（AMD Ryzen 9 7900X、AVX2 対応 / `clang 21.0.0`）

### 実行速度（`-O3` 生成バイナリ、5 回測定の最小値）

| ベンチマーク | `cek -O3` | `clang -O0` | `clang -O3` | 対 `clang -O3` |
|---|---:|---:|---:|---|
| `matmul_ikj(256)` | **1.79 ms** | 22.82 ms | 2.26 ms | **1.26x 高速** |
| `sieve_D(5M)` | **3.21 ms** | 30.51 ms | 4.51 ms | **1.40x 高速** |
| `sieve_C(5M)` | **3.48 ms** | 23.34 ms | 5.81 ms | **1.67x 高速** |
| `matmul_ijk(256)` | **8.35 ms** | 24.02 ms | 9.27 ms | **1.11x 高速** |
| `fib(36)` | **27.65 ms** | 54.83 ms | 29.08 ms | **1.05x 高速** |
| `sieve_A(5M)` | 6.77 ms | 23.58 ms | 6.51 ms | 1.04x |

### セルフコンパイル速度（全 15 ファイル `src/*.c` → 実行バイナリ、10 回測定）

| 構成 | `-O0` (min / median) | `-O3` (min / median) |
|---|---:|---:|
| `cek -O3`（セルフビルド版） | **18.82 ms** / 20.06 ms | **25.37 ms** / 27.02 ms |
| `cek -O3`（`clang -O3` ビルド版） | 13.91 ms / 14.53 ms | 18.88 ms / 20.54 ms |

> **参考（`ggml` 純粋 C 4 ファイル / 13 カーネル、セルフホスト `cek -O3` vs `clang -O3`）**: ビルド速度 **104.3 ms vs 2,818.3 ms（27.0 倍高速）**、実行速度 約 8.10 s vs 約 0.48 s（スカラー / 浮動小数点主体では 16.7 倍低速、**13/13 ビット完全一致**）。

---

## ビルドと使い方

C コンパイラ、Meson、Ninja が必要です。

```sh
meson setup build-meson
meson compile -C build-meson

./build-meson/cek -std=c23 hello.c -o hello
./hello
```

### 主なオプション

| オプション | 説明 |
|---|---|
| `-O0`, `-O1`, `-O2`, `-Os`, `-O3`, `-Ofast` | 最適化レベル（`-Os` は `-O2`、`-Ofast` は `-O3` 相当） |
| `-std=c11 \| c17 \| c23` / `--std=...` | C 言語規格の指定 |
| `-c` / `-S` / `-E` | オブジェクト出力 / アセンブリ出力 / プリプロセスのみ |
| `-o OUT` | 出力ファイル名 |
| `-I DIR`, `-isystem DIR`, `-nostdinc` | インクルードパスの設定 |
| `-D NAME[=VAL]`, `-U NAME` | マクロの定義 / 解除 |
| `-l LIB`, `-L DIR`, `-Wl,...`, `-pthread` | リンカオプション |
| `-pie` / `-no-pie` / `-shared` | PIE / 非 PIE / 共有ライブラリの生成 |
| `--target=win64`（または `pe` / `linux`） | ターゲット OS の指定 |
| `--version`, `-h` / `--help` | バージョン表示 / ヘルプ |

---

## テスト

```sh
CCACHE_DISABLE=1 meson test -C build-meson
```

- stage0 / stage1 / stage2 の全コンパイラテストスイートと、全 15 ソースファイルの stage1 / stage2 アセンブリ完全一致を確認します（18/18 項目）。
- セルフホスト検証のみ実行する場合:

```sh
CCACHE_DISABLE=1 meson test -C build-meson --suite bootstrap
```

- 任意の `cek` バイナリに対するテストケース（187 項目）の実行:

```sh
sh tests/run_tests.sh ./build-meson/cek
```

---

## ディレクトリ構成

| パス | 役割 |
|---|---|
| `src/main.c` | ドライバ・オプション解析・並列ビルド制御 |
| `src/pp.c`, `src/pp.h` | プリプロセッサ |
| `src/lex.c`, `src/lex.h` | レキサ |
| `src/parse.c`, `src/parse_expr.c`, `src/parse*.h`, `src/ast.h` | パーサ・AST 定義 |
| `src/sema.c`, `src/sema.h` | 意味解析・型システム・シンボル管理 |
| `src/opt.c`, `src/opt.h` | AST 最適化（定数畳み込み・TCO・LICM など） |
| `src/codegen.c`, `src/codegen_*.c`, `src/codegen*.h` | x86-64 コード生成・レジスタ割当・ピープホール最適化 |
| `src/asm.c`, `src/asm.h` | 内蔵インメモリアセンブラ（x86-64 / AVX2） |
| `src/link.c`, `src/link.h` | 内蔵リンカ（ELF / Windows PE） |
| `include/` | 同梱ヘッダ |
| `tests/` | テストスイート（`cases/`, `reject/`, `c17/`, `run_tests.sh`） |

---

## ライセンス

Unlicense または MIT-0 を選択できます。詳細は [LICENSE](LICENSE) を参照してください。
