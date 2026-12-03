cmake_minimum_required(VERSION 3.16)
project(cek VERSION 0.1.0 LANGUAGES C)

# cek-小規模C23コンパイラ
#   cmake -B build -G Ninja && cmake --build build
set(CMAKE_C_STANDARD 11)
set(CMAKE_C_STANDARD_REQUIRED ON)
set(CMAKE_C_EXTENSIONS OFF)

add_executable(cek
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
target_compile_options(cek PRIVATE -Wall -Wextra -Wno-unused-parameter)

target_link_libraries(cek PRIVATE m)

enable_testing()
add_test(NAME hello COMMAND cek -o "${CMAKE_CURRENT_BINARY_DIR}/hello" tests/hello.c)
set_tests_properties(hello PROPERTIES WORKING_DIRECTORY "${CMAKE_CURRENT_SOURCE_DIR}")
