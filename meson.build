project('cek', 'c',
  version: '0.1.0',
  default_options: ['c_std=c11', 'warning_level=2', 'werror=false'])

sources = files(
  'src/main.c', 'src/lex.c', 'src/parse.c', 'src/parse_expr.c', 'src/sema.c',
  'src/opt.c', 'src/codegen.c', 'src/codegen_const.c', 'src/codegen_ext.c', 'src/codegen_loop.c', 'src/codegen_stmt.c',
  'src/diag.c', 'src/pp.c', 'src/common.c',
  'src/asm.c', 'src/asm_write.c', 'src/link.c', 'src/link_pe.c',
)
libm = meson.get_compiler('c').find_library('m')
cek = executable('cek', sources, dependencies: libm, install: true)

sh = find_program('sh')
cmp = find_program('cmp')
fs = import('fs')
test_runner = files('tests/run_tests.sh')
test('compiler', sh,
  args: test_runner + [cek],
  workdir: meson.current_source_dir(),
  timeout: 120,
)

bootstrap_headers = files(
  'include/ctype.h', 'include/errno.h', 'include/inttypes.h',
  'include/limits.h', 'include/math.h', 'include/stdarg.h',
  'include/stdbool.h', 'include/stddef.h', 'include/stdint.h',
  'include/stdio.h', 'include/stdlib.h', 'include/string.h',
  'include/time.h', 'include/unistd.h', 'include/sys/wait.h',
)
previous_compiler = cek
previous_assembly = []
foreach stage : ['stage1', 'stage2']
  assembly = []
  foreach source : sources
    assembly += [custom_target(
      input: source,
      output: stage + '-@BASENAME@.s',
      command: [previous_compiler, '-S', '-I', meson.current_source_dir() / 'include',
                '-o', '@OUTPUT@', '@INPUT@'],
      depend_files: bootstrap_headers,
    )]
  endforeach

  stage_compiler = executable('cek-' + stage, assembly,
    link_language: 'c',
    dependencies: libm,
    build_by_default: false,
  )
  test('compiler-' + stage, sh,
    args: test_runner + [stage_compiler],
    workdir: meson.current_source_dir(),
    suite: 'bootstrap',
    timeout: 120,
  )

  if stage == 'stage2'
    foreach i : range(assembly.length())
      test('assembly-' + fs.stem(sources[i]), cmp,
        args: [previous_assembly[i], assembly[i]],
        suite: 'bootstrap',
      )
    endforeach
  endif
  previous_compiler = stage_compiler
  previous_assembly = assembly
endforeach
