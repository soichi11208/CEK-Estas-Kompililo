project('cek', 'c',
  version: '0.1.0',
  default_options: ['c_std=c11', 'warning_level=2', 'werror=false'])

cek = executable('cek',
  ['src/main.c', 'src/lex.c', 'src/parse.c', 'src/sema.c',
   'src/codegen.c', 'src/diag.c', 'src/pp.c', 'src/common.c',
   'src/asm.c', 'src/link.c'],
  dependencies: meson.get_compiler('c').find_library('m'),
  install: true)

test('hello', cek,
  workdir: meson.current_source_dir(),
  args: ['-o', meson.current_build_dir() / 'hello', 'tests/hello.c'])
