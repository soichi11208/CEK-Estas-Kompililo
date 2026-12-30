# CEK (CEK Estas Kompililo)

English | [日本語](README_ja.md)

CEK is a self-hosting x86-64 C compiler written in C.
It includes a built-in preprocessor, assembler, and linker, allowing it to compile C11 / C17 / C23 source files directly into executables without external tools.

- **Targets**: x86-64 Linux (ELF / PIE / shared libraries) and Windows x64 (PE, `--target=win64`)
- **Status**: Self-hosting (byte-identical stage1 / stage2 builds), successfully builds musl libc (x86-64)

---

## Key Features

- **Fully Built-in Toolchain**
  - Integrates preprocessor (`pp.c`), lexer (`lex.c`), parser (`parse.c` / `parse_expr.c`), semantic analyzer (`sema.c`), AST optimizer (`opt.c`), code generator (`codegen*.c`), in-memory assembler (`asm.c`), and linker (`link.c`) into a single binary
  - At `-O0`, emits binary machine code directly without going through text assembly
  - Parallel `fork()`-based multi-file compilation with preloading of `libc` / `libm` / `libgcc_s` for fast linking
- **AVX2 / VEX Support in the Built-in Assembler**
  - 2/3-byte VEX encoder supporting core AVX2 instructions (`vmovdqu`, `vpbroadcastd`, `vpmulld`, `vpaddd`, `vpcmpeqb`, `vpmovmskb`, `vpxor`, `vzeroupper`, etc.)
  - Supports PIE-safe PC-relative `.long symA - symB` relocations
- **Optimization Pipeline (`-O0`–`-O3` / `-Ofast`)**
  - `-O1`: Constant folding, algebraic simplification, strength reduction, dead code elimination, peephole optimization
  - `-O2` / `-Os`: Register allocation (up to 9 registers, preferring caller-saved registers and frameless prologues in leaf functions), base-case early-return shrink-wrapping, tail-recursion & associative-accumulator TCO, loop-invariant code motion (LICM), loop inversion + `.p2align 4`, density-based `switch` jump tables
  - `-O3` / `-Ofast`: AVX2 2x8-int matrix multiplication vectorization (with runtime alias checks), AVX2 32B/iter byte counting (`vpcmpeqb` + `vpmovmskb` + `popcntl`), byte-fill loop lowering to `memset`, 4x unrolled byte-store loops, pointer strength reduction for dot-product loops

---

## Benchmarks

Environment: x86-64 Linux (AMD Ryzen 9 7900X with AVX2 / `clang 21.0.0`)

### Runtime Performance (`-O3` generated binaries, min of 5 runs)

| Benchmark | `cek -O3` | `clang -O0` | `clang -O3` | vs `clang -O3` |
|---|---:|---:|---:|---|
| `matmul_ikj(256)` | **1.79 ms** | 22.82 ms | 2.26 ms | **1.26x faster** |
| `sieve_D(5M)` | **3.21 ms** | 30.51 ms | 4.51 ms | **1.40x faster** |
| `sieve_C(5M)` | **3.48 ms** | 23.34 ms | 5.81 ms | **1.67x faster** |
| `matmul_ijk(256)` | **8.35 ms** | 24.02 ms | 9.27 ms | **1.11x faster** |
| `fib(36)` | **27.65 ms** | 54.83 ms | 29.08 ms | **1.05x faster** |
| `sieve_A(5M)` | 6.77 ms | 23.58 ms | 6.51 ms | 1.04x |

### Self-Compilation Speed (all 15 `src/*.c` files → linked executable, 10 runs)

| Compiler Build | `-O0` (min / median) | `-O3` (min / median) |
|---|---:|---:|
| `cek -O3` (self-hosted build) | **18.82 ms** / 20.06 ms | **25.37 ms** / 27.02 ms |
| `cek -O3` (`clang -O3` build) | 13.91 ms / 14.53 ms | 18.88 ms / 20.54 ms |

> **Real-world note (`ggml` pure-C subset, 4 files / 13 quant·dequant·dot kernels, self-hosted `cek -O3` vs `clang -O3`)**: Build speed **104.3 ms vs 2,818.3 ms (27.0× faster)**; runtime speed ~8.10 s vs ~0.48 s (16.7× slower on unvectorized scalar/FP code, **13/13 bit-exact**).

---

## Build and Usage

Requires a C compiler, Meson, and Ninja.

```sh
meson setup build-meson
meson compile -C build-meson

./build-meson/cek -std=c23 hello.c -o hello
./hello
```

### Common Options

| Option | Description |
|---|---|
| `-O0`, `-O1`, `-O2`, `-Os`, `-O3`, `-Ofast` | Optimization level (`-Os` maps to `-O2`, `-Ofast` maps to `-O3`) |
| `-std=c11 \| c17 \| c23` / `--std=...` | C language standard |
| `-c` / `-S` / `-E` | Emit object file / emit assembly / preprocess only |
| `-o OUT` | Output file path |
| `-I DIR`, `-isystem DIR`, `-nostdinc` | Include search path options |
| `-D NAME[=VAL]`, `-U NAME` | Define / undefine macros |
| `-l LIB`, `-L DIR`, `-Wl,...`, `-pthread` | Linker options |
| `-pie` / `-no-pie` / `-shared` | Generate PIE / non-PIE / shared library |
| `--target=win64` (or `pe` / `linux`) | Target OS |
| `--version`, `-h` / `--help` | Show version / help |

---

## Tests

```sh
CCACHE_DISABLE=1 meson test -C build-meson
```

- Runs the full compiler test suites across stage0 / stage1 / stage2 and verifies identical stage1 / stage2 assembly output for all 15 source files (18/18 tests).
- To run only bootstrap verification:

```sh
CCACHE_DISABLE=1 meson test -C build-meson --suite bootstrap
```

- To run the 187-case test suite against any `cek` binary:

```sh
sh tests/run_tests.sh ./build-meson/cek
```

---

## Directory Structure

| Path | Purpose |
|---|---|
| `src/main.c` | Driver, option parsing, and parallel build control |
| `src/pp.c`, `src/pp.h` | Preprocessor |
| `src/lex.c`, `src/lex.h` | Lexer |
| `src/parse.c`, `src/parse_expr.c`, `src/parse*.h`, `src/ast.h` | Parser and AST definitions |
| `src/sema.c`, `src/sema.h` | Semantic analysis, type system, and symbol management |
| `src/opt.c`, `src/opt.h` | AST optimizations (constant folding, TCO, LICM, etc.) |
| `src/codegen.c`, `src/codegen_*.c`, `src/codegen*.h` | x86-64 code generation, register allocation, and peephole optimizer |
| `src/asm.c`, `src/asm.h` | Built-in in-memory assembler (x86-64 / AVX2) |
| `src/link.c`, `src/link.h` | Built-in linker (ELF / Windows PE) |
| `include/` | Bundled headers |
| `tests/` | Test suite (`cases/`, `reject/`, `c17/`, `run_tests.sh`) |

---

## License

Dual-licensed under your choice of the Unlicense or MIT-0. See [LICENSE](LICENSE) for details.
