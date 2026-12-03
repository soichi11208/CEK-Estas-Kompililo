cmake_minimum_required(VERSION 3.16)
project(cc23 VERSION 0.1.0 LANGUAGES C)

# cc23-小規模C23コンパイラ
#   cmake -B build -G Ninja && cmake --build build
set(CMAKE_C_STANDARD 11)
set(CMAKE_C_STANDARD_REQUIRED ON)
set(CMAKE_C_EXTENSIONS OFF)

add_executable(cc23
  src/main.c
  src/lex.c
  src/parse.c
  src/sema.c
  src/codegen.c
  src/diag.c
  src/pp.c
  src/common.c
  src/asm.c
  src/link.c
)
target_compile_options(cc23 PRIVATE -Wall -Wextra -Wno-unused-parameter)

enable_testing()
add_test(NAME hello COMMAND cc23 -o build/hello tests/hello.c)
