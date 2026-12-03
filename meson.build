project('cc23', 'c',
  version: '0.1.0',
  default_options: ['c_std=c11', 'warning_level=2', 'werror=false'])

cc23 = executable('cc23',
  ['src/main.c', 'src/lex.c', 'src/parse.c', 'src/sema.c',
   'src/codegen.c', 'src/diag.c', 'src/pp.c', 'src/common.c',
   'src/asm.c', 'src/link.c'],
  install: true)

test('hello', cc23,
  args: ['-o', meson.current_build_dir() / 'hello', 'tests/hello.c'])
