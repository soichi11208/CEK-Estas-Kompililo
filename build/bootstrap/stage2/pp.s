	.file	"cc23"
	.data
	.balign	8
g_macros:
	.zero	294912
	.data
	.balign	4
g_n_macros:
	.zero	4
	.data
	.balign	8
g_source_file:
	.zero	8
	.data
	.balign	8
g_source_line:
	.zero	8
	.data
	.balign	1
g_c23_mode:
	.zero	1
	.data
	.balign	8
k_punct:
	.quad	.LC0
	.quad	.LC1
	.quad	.LC2
	.quad	.LC3
	.quad	.LC4
	.quad	.LC5
	.quad	.LC6
	.quad	.LC7
	.quad	.LC8
	.quad	.LC9
	.quad	.LC10
	.quad	.LC11
	.quad	.LC12
	.quad	.LC13
	.quad	.LC14
	.quad	.LC15
	.quad	.LC16
	.quad	.LC17
	.quad	.LC18
	.quad	.LC19
	.quad	.LC20
	.quad	.LC21
	.quad	.LC22
	.quad	.LC23
	.quad	.LC24
	.quad	.LC25
	.quad	.LC26
	.quad	.LC27
	.quad	.LC28
	.quad	.LC29
	.quad	.LC30
	.quad	.LC31
	.quad	.LC32
	.quad	.LC33
	.data
	.balign	8
g_builtin_dirs:
	.zero	8
	.data
	.balign	4
g_n_builtin_dirs:
	.zero	4
	.data
	.balign	8
g_system_dirs:
	.zero	8
	.data
	.balign	4
g_n_system_dirs:
	.zero	4
	.data
	.balign	8
g_user_dirs:
	.zero	8
	.data
	.balign	4
g_n_user_dirs:
	.zero	4
	.data
	.balign	8
g_user_defines:
	.zero	8
	.data
	.balign	4
g_n_user_defines:
	.zero	4
	.data
	.balign	8
__st_0_sys_dirs:
	.quad	.LC34
	.quad	.LC35
	.quad	.LC36
	.data
	.balign	8
__st_1_keywords:
	.quad	.LC37
	.quad	.LC38
	.quad	.LC39
	.quad	.LC40
	.data
	.balign	8
g_once_files:
	.zero	4096
	.data
	.balign	4
g_n_once_files:
	.zero	4
	.data
	.balign	1
g_frames:
	.zero	768
	.data
	.balign	4
g_n_frames:
	.zero	4
	.data
	.balign	8
g_main_filename:
	.zero	8
	.data
	.balign	8
g_main_source:
	.zero	8
	.section .rodata
	.balign	8
.LCneg:
	.quad	0x8000000000000000
	.quad	0
	.text
	.type	tok_text, @function
tok_text:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$16, %rsp
	movq	%rdi, %rax
	movq	%rax, -8(%rbp)
	movq	-8(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L0
	movq	-8(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	jmp	.L1
.L0:
	movq	-8(%rbp), %rax
	addq	$28, %rax
.L1:
	jmp	.Lepi_189
.Lepi_189:
	leave
	ret
	.size	tok_text, .-tok_text
	.text
	.type	tok_len, @function
tok_len:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$16, %rsp
	movq	%rdi, %rax
	movq	%rax, -8(%rbp)
	movq	-8(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L2
	movq	-8(%rbp), %rax
	addq	$24, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	jmp	.L3
.L2:
	movq	-8(%rbp), %rax
	addq	$28, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	strlen
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
.L3:
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	jmp	.Lepi_190
.Lepi_190:
	leave
	ret
	.size	tok_len, .-tok_len
	.text
	.type	tok_is, @function
tok_is:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$16, %rsp
	movq	%rdi, %rax
	movq	%rax, -8(%rbp)
	movq	%rsi, %rax
	movq	%rax, -16(%rbp)
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	tok_len
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-16(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	movl	$0, %eax
	call	strlen
	addq	$8, %rsp
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L4
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	tok_text
	addq	$8, %rsp
	addq	$8, %rsp
	pushq	%rax
	movq	-16(%rbp), %rax
	pushq	%rax
	movq	-16(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	strlen
	addq	$8, %rsp
	addq	$8, %rsp
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	memcmp
	addq	$8, %rsp
	addq	$24, %rsp
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$0, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L4:
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	jmp	.Lepi_191
.Lepi_191:
	leave
	ret
	.size	tok_is, .-tok_is
	.text
	.type	buf_init, @function
buf_init:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$16, %rsp
	movq	%rdi, %rax
	movq	%rax, -8(%rbp)
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	$0, %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	-8(%rbp), %rax
	addq	$8, %rax
	pushq	%rax
	movq	$0, %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	-8(%rbp), %rax
	addq	$16, %rax
	pushq	%rax
	movq	$0, %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
.Lepi_270:
	leave
	ret
	.size	buf_init, .-buf_init
	.text
	.type	buf_ensure, @function
buf_ensure:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$32, %rsp
	movq	%rdi, %rax
	movq	%rax, -8(%rbp)
	movq	%rsi, %rax
	movq	%rax, -16(%rbp)
	movq	-8(%rbp), %rax
	addq	$8, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-16(%rbp), %rax
	movq	%rax, %rcx
	popq	%rax
	addq	%rcx, %rax
	pushq	%rax
	movq	$2, %rax
	movq	%rax, %rcx
	popq	%rax
	addq	%rcx, %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	seta	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L6
	movq	-8(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L7
	movq	-8(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$2, %rax
	movq	%rax, %rcx
	popq	%rax
	imulq	%rcx, %rax
	jmp	.L8
.L7:
	movq	$4096, %rax
.L8:
	movq	%rax, -24(%rbp)
.L9:
	movq	-24(%rbp), %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	addq	$8, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-16(%rbp), %rax
	movq	%rax, %rcx
	popq	%rax
	addq	%rcx, %rax
	pushq	%rax
	movq	$2, %rax
	movq	%rax, %rcx
	popq	%rax
	addq	%rcx, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setb	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L10
	leaq	-24(%rbp), %rax
	pushq	%rax
	movq	(%rax), %rdx
	pushq	%rdx
	movq	$2, %rax
	movq	%rax, %rcx
	popq	%rax
	imulq	%rcx, %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	jmp	.L9
.L10:
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-24(%rbp), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	subq	$8, %rsp
	movl	$0, %eax
	call	xrealloc
	addq	$8, %rsp
	addq	$16, %rsp
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	-8(%rbp), %rax
	addq	$16, %rax
	pushq	%rax
	movq	-24(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
.L6:
.Lepi_271:
	leave
	ret
	.size	buf_ensure, .-buf_ensure
	.text
	.type	buf_putc, @function
buf_putc:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$16, %rsp
	movq	%rdi, %rax
	movq	%rax, -8(%rbp)
	movq	%rsi, %rax
	movq	%rax, -16(%rbp)
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	$2, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	buf_ensure
	addq	$16, %rsp
	movq	-8(%rbp), %rax
	addq	$8, %rax
	movq	%rax, %rcx
	movq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movq	%rdx, (%rax)
	movq	%r8, %rax
	movq	%rax, %rcx
	pushq	%rcx
	movq	-8(%rbp), %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	popq	%rcx
	addq	%rcx, %rax
	pushq	%rax
	movslq	-16(%rbp), %rax
	movq	%rax, %rdx
	movsbq	%dl, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movsbq	%dl, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movb	%dl, (%rax)
	movq	%rdx, %rax
	movq	-8(%rbp), %rax
	addq	$8, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rcx
	pushq	%rcx
	movq	-8(%rbp), %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	popq	%rcx
	addq	%rcx, %rax
	pushq	%rax
	movq	$0, %rax
	movq	%rax, %rdx
	movsbq	%dl, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movb	%dl, (%rax)
	movq	%rdx, %rax
.Lepi_272:
	leave
	ret
	.size	buf_putc, .-buf_putc
	.text
	.type	buf_putn, @function
buf_putn:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$32, %rsp
	movq	%rdi, %rax
	movq	%rax, -8(%rbp)
	movq	%rsi, %rax
	movq	%rax, -16(%rbp)
	movq	%rdx, %rax
	movq	%rax, -24(%rbp)
	movq	-24(%rbp), %rax
	pushq	%rax
	movq	$0, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L12
	jmp	.Lepi_273
.L12:
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	-24(%rbp), %rax
	pushq	%rax
	movq	$2, %rax
	movq	%rax, %rcx
	popq	%rax
	addq	%rcx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	buf_ensure
	addq	$16, %rsp
	movq	-8(%rbp), %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	addq	$8, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rcx
	popq	%rax
	addq	%rcx, %rax
	pushq	%rax
	movq	-16(%rbp), %rax
	pushq	%rax
	movq	-24(%rbp), %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	memcpy
	addq	$8, %rsp
	addq	$24, %rsp
	movq	-8(%rbp), %rax
	addq	$8, %rax
	pushq	%rax
	movq	(%rax), %rdx
	pushq	%rdx
	movq	-24(%rbp), %rax
	movq	%rax, %rcx
	popq	%rax
	addq	%rcx, %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	-8(%rbp), %rax
	addq	$8, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rcx
	pushq	%rcx
	movq	-8(%rbp), %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	popq	%rcx
	addq	%rcx, %rax
	pushq	%rax
	movq	$0, %rax
	movq	%rax, %rdx
	movsbq	%dl, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movb	%dl, (%rax)
	movq	%rdx, %rax
.Lepi_273:
	leave
	ret
	.size	buf_putn, .-buf_putn
	.text
	.type	buf_puts, @function
buf_puts:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$16, %rsp
	movq	%rdi, %rax
	movq	%rax, -8(%rbp)
	movq	%rsi, %rax
	movq	%rax, -16(%rbp)
	movq	-16(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	xorq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L14
	jmp	.Lepi_274
.L14:
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	-16(%rbp), %rax
	pushq	%rax
	movq	-16(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	strlen
	addq	$8, %rsp
	addq	$8, %rsp
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	buf_putn
	addq	$8, %rsp
	addq	$24, %rsp
.Lepi_274:
	leave
	ret
	.size	buf_puts, .-buf_puts
	.text
	.type	macro_lookup, @function
macro_lookup:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$32, %rsp
	movq	%rdi, %rax
	movq	%rax, -8(%rbp)
	movq	%rsi, %rax
	movq	%rax, -16(%rbp)
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -24(%rbp)
.L15:
	movslq	-24(%rbp), %rax
	pushq	%rax
	movslq	g_n_macros(%rip), %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setl	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L16
	movslq	-24(%rbp), %rax
	movq	%rax, %rcx
	imulq	$288, %rcx, %rcx
	pushq	%rcx
	leaq	g_macros(%rip), %rax
	popq	%rcx
	addq	%rcx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	strlen
	addq	$8, %rsp
	addq	$8, %rsp
	pushq	%rax
	movq	-16(%rbp), %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L20
	movslq	-24(%rbp), %rax
	movq	%rax, %rcx
	imulq	$288, %rcx, %rcx
	pushq	%rcx
	leaq	g_macros(%rip), %rax
	popq	%rcx
	addq	%rcx, %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	-16(%rbp), %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	memcmp
	addq	$8, %rsp
	addq	$24, %rsp
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$0, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L20:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L19
	movslq	-24(%rbp), %rax
	movq	%rax, %rcx
	imulq	$288, %rcx, %rcx
	pushq	%rcx
	leaq	g_macros(%rip), %rax
	popq	%rcx
	addq	%rcx, %rax
	jmp	.Lepi_275
.L19:
.L17:
	leaq	-24(%rbp), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
	jmp	.L15
.L16:
	movq	$0, %rax
	jmp	.Lepi_275
.Lepi_275:
	leave
	ret
	.size	macro_lookup, .-macro_lookup
	.text
	.type	macro_defined, @function
macro_defined:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$16, %rsp
	movq	%rdi, %rax
	movq	%rax, -8(%rbp)
	movq	-8(%rbp), %rax
	pushq	%rax
	leaq	.LC41(%rip), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	strcmp
	addq	$16, %rsp
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$0, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L22
	movq	-8(%rbp), %rax
	pushq	%rax
	leaq	.LC42(%rip), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	strcmp
	addq	$16, %rsp
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$0, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L22:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L21
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	movl	$0, %eax
	call	strlen
	addq	$8, %rsp
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	macro_lookup
	addq	$16, %rsp
	pushq	%rax
	movq	$0, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L21:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_276
.Lepi_276:
	leave
	ret
	.size	macro_defined, .-macro_defined
	.text
	.type	macro_undef, @function
macro_undef:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$16, %rsp
	movq	%rdi, %rax
	movq	%rax, -8(%rbp)
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -16(%rbp)
.L23:
	movslq	-16(%rbp), %rax
	pushq	%rax
	movslq	g_n_macros(%rip), %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setl	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L24
	movslq	-16(%rbp), %rax
	movq	%rax, %rcx
	imulq	$288, %rcx, %rcx
	pushq	%rcx
	leaq	g_macros(%rip), %rax
	popq	%rcx
	addq	%rcx, %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	strcmp
	addq	$16, %rsp
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$0, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L27
	movslq	-16(%rbp), %rax
	movq	%rax, %rcx
	imulq	$288, %rcx, %rcx
	pushq	%rcx
	leaq	g_macros(%rip), %rax
	popq	%rcx
	addq	%rcx, %rax
	addq	$264, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	free
	addq	$8, %rsp
	addq	$8, %rsp
	movslq	-16(%rbp), %rax
	movq	%rax, %rcx
	imulq	$288, %rcx, %rcx
	pushq	%rcx
	leaq	g_macros(%rip), %rax
	popq	%rcx
	addq	%rcx, %rax
	addq	$272, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	free
	addq	$8, %rsp
	addq	$8, %rsp
	movslq	-16(%rbp), %rax
	movq	%rax, %rcx
	imulq	$288, %rcx, %rcx
	pushq	%rcx
	leaq	g_macros(%rip), %rax
	popq	%rcx
	addq	%rcx, %rax
	pushq	%rax
	movslq	-16(%rbp), %rax
	pushq	%rax
	movq	$1, %rax
	movq	%rax, %rcx
	popq	%rax
	addq	%rcx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rcx
	imulq	$288, %rcx, %rcx
	pushq	%rcx
	leaq	g_macros(%rip), %rax
	popq	%rcx
	addq	%rcx, %rax
	pushq	%rax
	movq	$288, %rax
	pushq	%rax
	movslq	g_n_macros(%rip), %rax
	pushq	%rax
	movslq	-16(%rbp), %rax
	movq	%rax, %rcx
	popq	%rax
	subq	%rcx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$1, %rax
	movq	%rax, %rcx
	popq	%rax
	subq	%rcx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rcx
	popq	%rax
	imulq	%rcx, %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	memmove
	addq	$8, %rsp
	addq	$24, %rsp
	leaq	g_n_macros(%rip), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	subq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
	jmp	.Lepi_277
.L27:
.L25:
	leaq	-16(%rbp), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
	jmp	.L23
.L24:
.Lepi_277:
	leave
	ret
	.size	macro_undef, .-macro_undef
	.text
	.type	macro_define, @function
macro_define:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$48, %rsp
	movq	%rdi, %rax
	movq	%rax, -8(%rbp)
	movq	%rsi, %rax
	movq	%rax, -16(%rbp)
	movq	%rdx, %rax
	movq	%rax, -24(%rbp)
	movq	%rcx, %rax
	movq	%rax, -32(%rbp)
	movq	%r8, %rax
	movq	%rax, -40(%rbp)
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	macro_undef
	addq	$8, %rsp
	addq	$8, %rsp
	movslq	g_n_macros(%rip), %rax
	pushq	%rax
	movq	$1024, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setge	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L29
	movslq	-40(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	leaq	.LC43(%rip), %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	diag_error
	addq	$8, %rsp
	addq	$24, %rsp
	movq	-24(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	free
	addq	$8, %rsp
	addq	$8, %rsp
	movq	-32(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	free
	addq	$8, %rsp
	addq	$8, %rsp
	jmp	.Lepi_278
.L29:
	leaq	g_n_macros(%rip), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
	movq	%rax, %rcx
	imulq	$288, %rcx, %rcx
	pushq	%rcx
	leaq	g_macros(%rip), %rax
	popq	%rcx
	addq	%rcx, %rax
	movq	%rax, -48(%rbp)
	movq	-48(%rbp), %rax
	pushq	%rax
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$288, %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	memset
	addq	$8, %rsp
	addq	$24, %rsp
	movq	-48(%rbp), %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	$256, %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	strlcpy
	addq	$8, %rsp
	addq	$24, %rsp
	movq	-48(%rbp), %rax
	addq	$256, %rax
	pushq	%rax
	movzbl	-16(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, %rdx
	popq	%rax
	movb	%dl, (%rax)
	movq	%rdx, %rax
	movq	-48(%rbp), %rax
	addq	$264, %rax
	pushq	%rax
	movq	-24(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	-48(%rbp), %rax
	addq	$272, %rax
	pushq	%rax
	movq	-32(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	-48(%rbp), %rax
	addq	$280, %rax
	pushq	%rax
	movslq	-40(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
.Lepi_278:
	leave
	ret
	.size	macro_define, .-macro_define
	.text
	.type	skip_ws_comment, @function
skip_ws_comment:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$16, %rsp
	movq	%rdi, %rax
	movq	%rax, -8(%rbp)
.L30:
.L33:
	movq	-8(%rbp), %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movzbq	%dl, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	isspace
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L34
	leaq	-8(%rbp), %rax
	movq	%rax, %rcx
	movq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movq	%rdx, (%rax)
	movq	%r8, %rax
	jmp	.L33
.L34:
	movq	$0, %rax
	movq	%rax, %rcx
	pushq	%rcx
	movq	-8(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$47, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L37
	movq	$1, %rax
	movq	%rax, %rcx
	pushq	%rcx
	movq	-8(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$47, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L37:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L36
.L38:
	movq	-8(%rbp), %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L40
	movq	-8(%rbp), %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$10, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L40:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L39
	leaq	-8(%rbp), %rax
	movq	%rax, %rcx
	movq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movq	%rdx, (%rax)
	movq	%r8, %rax
	jmp	.L38
.L39:
	jmp	.L32
.L36:
	movq	$0, %rax
	movq	%rax, %rcx
	pushq	%rcx
	movq	-8(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$47, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L43
	movq	$1, %rax
	movq	%rax, %rcx
	pushq	%rcx
	movq	-8(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$42, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L43:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L42
	leaq	-8(%rbp), %rax
	pushq	%rax
	movq	(%rax), %rdx
	pushq	%rdx
	movq	$2, %rax
	movq	%rax, %rcx
	popq	%rax
	addq	%rcx, %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
.L44:
	movq	-8(%rbp), %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L46
	movq	-8(%rbp), %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$42, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L47
	movq	$1, %rax
	movq	%rax, %rcx
	pushq	%rcx
	movq	-8(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$47, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L47:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	xorq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L46:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L45
	leaq	-8(%rbp), %rax
	movq	%rax, %rcx
	movq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movq	%rdx, (%rax)
	movq	%r8, %rax
	jmp	.L44
.L45:
	movq	-8(%rbp), %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$42, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L50
	movq	$1, %rax
	movq	%rax, %rcx
	pushq	%rcx
	movq	-8(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$47, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L50:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L49
	leaq	-8(%rbp), %rax
	pushq	%rax
	movq	(%rax), %rdx
	pushq	%rdx
	movq	$2, %rax
	movq	%rax, %rcx
	popq	%rax
	addq	%rcx, %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
.L49:
	jmp	.L32
.L42:
	jmp	.L31
.L32:
	jmp	.L30
.L31:
	movq	-8(%rbp), %rax
	jmp	.Lepi_279
.Lepi_279:
	leave
	ret
	.size	skip_ws_comment, .-skip_ws_comment
	.text
	.type	pp_number_end, @function
pp_number_end:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$16, %rsp
	movq	%rdi, %rax
	movq	%rax, -8(%rbp)
	movq	-8(%rbp), %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movzbq	%dl, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	isdigit
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	xorq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L53
	movq	-8(%rbp), %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$46, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L54
	movq	$1, %rax
	movq	%rax, %rcx
	pushq	%rcx
	movq	-8(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movzbq	%dl, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	isdigit
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L54:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	xorq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L53:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L52
	movq	-8(%rbp), %rax
	jmp	.Lepi_280
.L52:
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	$1, %rax
	movq	%rax, %rcx
	popq	%rax
	addq	%rcx, %rax
	movq	%rax, -16(%rbp)
.L55:
	movq	-16(%rbp), %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L56
	movq	-16(%rbp), %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movzbq	%dl, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	isalnum
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L60
	movq	-16(%rbp), %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$95, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L60:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L59
	movq	-16(%rbp), %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$46, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L59:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L57
	leaq	-16(%rbp), %rax
	movq	%rax, %rcx
	movq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movq	%rdx, (%rax)
	movq	%r8, %rax
	jmp	.L58
.L57:
	movq	-16(%rbp), %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$39, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L63
	movq	$1, %rax
	movq	%rax, %rcx
	pushq	%rcx
	movq	-16(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movzbq	%dl, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	isalnum
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L64
	movq	$1, %rax
	movq	%rax, %rcx
	pushq	%rcx
	movq	-16(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$95, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L64:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L63:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L61
	leaq	-16(%rbp), %rax
	pushq	%rax
	movq	(%rax), %rdx
	pushq	%rdx
	movq	$2, %rax
	movq	%rax, %rcx
	popq	%rax
	addq	%rcx, %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	jmp	.L62
.L61:
	movq	-16(%rbp), %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$43, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L68
	movq	-16(%rbp), %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$45, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L68:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L67
	movq	$1, %rax
	negq	%rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rcx
	pushq	%rcx
	movq	-16(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$101, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L71
	movq	$1, %rax
	negq	%rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rcx
	pushq	%rcx
	movq	-16(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$69, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L71:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L70
	movq	$1, %rax
	negq	%rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rcx
	pushq	%rcx
	movq	-16(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$112, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L70:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L69
	movq	$1, %rax
	negq	%rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rcx
	pushq	%rcx
	movq	-16(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$80, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L69:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L67:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L65
	leaq	-16(%rbp), %rax
	movq	%rax, %rcx
	movq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movq	%rdx, (%rax)
	movq	%r8, %rax
	jmp	.L66
.L65:
	jmp	.L56
.L66:
.L62:
.L58:
	jmp	.L55
.L56:
	movq	-16(%rbp), %rax
	jmp	.Lepi_280
.Lepi_280:
	leave
	ret
	.size	pp_number_end, .-pp_number_end
	.text
	.type	pp_literal_quote, @function
pp_literal_quote:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$16, %rsp
	movq	%rdi, %rax
	movq	%rax, -8(%rbp)
	movq	$0, %rax
	movq	%rax, %rcx
	pushq	%rcx
	movq	-8(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$117, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L75
	movq	$1, %rax
	movq	%rax, %rcx
	pushq	%rcx
	movq	-8(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$56, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L75:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L74
	movq	$2, %rax
	movq	%rax, %rcx
	pushq	%rcx
	movq	-8(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$34, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L76
	movq	$2, %rax
	movq	%rax, %rcx
	pushq	%rcx
	movq	-8(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$39, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L76:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L74:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L73
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	$2, %rax
	movq	%rax, %rcx
	popq	%rax
	addq	%rcx, %rax
	jmp	.Lepi_281
.L73:
	movq	$0, %rax
	movq	%rax, %rcx
	pushq	%rcx
	movq	-8(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$117, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L81
	movq	$0, %rax
	movq	%rax, %rcx
	pushq	%rcx
	movq	-8(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$85, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L81:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L80
	movq	$0, %rax
	movq	%rax, %rcx
	pushq	%rcx
	movq	-8(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$76, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L80:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L79
	movq	$1, %rax
	movq	%rax, %rcx
	pushq	%rcx
	movq	-8(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$34, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L82
	movq	$1, %rax
	movq	%rax, %rcx
	pushq	%rcx
	movq	-8(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$39, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L82:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L79:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L78
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	$1, %rax
	movq	%rax, %rcx
	popq	%rax
	addq	%rcx, %rax
	jmp	.Lepi_281
.L78:
	movq	-8(%rbp), %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$34, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L85
	movq	-8(%rbp), %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$39, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L85:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L84
	movq	-8(%rbp), %rax
	jmp	.Lepi_281
.L84:
	movq	$0, %rax
	jmp	.Lepi_281
.Lepi_281:
	leave
	ret
	.size	pp_literal_quote, .-pp_literal_quote
	.text
	.type	copy_literal, @function
copy_literal:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$32, %rsp
	movq	%rdi, %rax
	movq	%rax, -8(%rbp)
	movq	%rsi, %rax
	movq	%rax, -16(%rbp)
	leaq	-16(%rbp), %rax
	movq	%rax, %rcx
	movq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movq	%rdx, (%rax)
	movq	%r8, %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movsbq	%dl, %rdx
	movq	%rdx, %rax
	movq	%rax, -24(%rbp)
	movq	-8(%rbp), %rax
	pushq	%rax
	movsbq	-24(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	buf_putc
	addq	$16, %rsp
.L86:
	movq	-16(%rbp), %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L87
	movq	-16(%rbp), %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$92, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L90
	movq	$1, %rax
	movq	%rax, %rcx
	pushq	%rcx
	movq	-16(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L90:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L89
	movq	-8(%rbp), %rax
	pushq	%rax
	leaq	-16(%rbp), %rax
	movq	%rax, %rcx
	movq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movq	%rdx, (%rax)
	movq	%r8, %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	buf_putc
	addq	$16, %rsp
	movq	-8(%rbp), %rax
	pushq	%rax
	leaq	-16(%rbp), %rax
	movq	%rax, %rcx
	movq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movq	%rdx, (%rax)
	movq	%r8, %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	buf_putc
	addq	$16, %rsp
	jmp	.L86
.L89:
	movq	-16(%rbp), %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movsbq	-24(%rbp), %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L92
	movq	-8(%rbp), %rax
	pushq	%rax
	leaq	-16(%rbp), %rax
	movq	%rax, %rcx
	movq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movq	%rdx, (%rax)
	movq	%r8, %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	buf_putc
	addq	$16, %rsp
	movq	-16(%rbp), %rax
	jmp	.Lepi_282
.L92:
	movq	-8(%rbp), %rax
	pushq	%rax
	leaq	-16(%rbp), %rax
	movq	%rax, %rcx
	movq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movq	%rdx, (%rax)
	movq	%r8, %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	buf_putc
	addq	$16, %rsp
	jmp	.L86
.L87:
	movq	-16(%rbp), %rax
	jmp	.Lepi_282
.Lepi_282:
	leave
	ret
	.size	copy_literal, .-copy_literal
	.text
	.type	find_close_paren, @function
find_close_paren:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$48, %rsp
	movq	%rdi, %rax
	movq	%rax, -8(%rbp)
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -16(%rbp)
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, -24(%rbp)
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, -32(%rbp)
	movq	-8(%rbp), %rax
	movq	%rax, -40(%rbp)
.L93:
	movq	-40(%rbp), %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L94
	movzbl	-24(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L97
	movq	-40(%rbp), %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$92, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L99
	leaq	-40(%rbp), %rax
	movq	%rax, %rcx
	movq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movq	%rdx, (%rax)
	movq	%r8, %rax
	jmp	.L95
.L99:
	movq	-40(%rbp), %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$34, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L101
	leaq	-24(%rbp), %rax
	pushq	%rax
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, %rdx
	popq	%rax
	movb	%dl, (%rax)
	movq	%rdx, %rax
.L101:
	jmp	.L95
.L97:
	movzbl	-32(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L103
	movq	-40(%rbp), %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$92, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L105
	leaq	-40(%rbp), %rax
	movq	%rax, %rcx
	movq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movq	%rdx, (%rax)
	movq	%r8, %rax
	jmp	.L95
.L105:
	movq	-40(%rbp), %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$39, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L107
	leaq	-32(%rbp), %rax
	pushq	%rax
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, %rdx
	popq	%rax
	movb	%dl, (%rax)
	movq	%rdx, %rax
.L107:
	jmp	.L95
.L103:
	movq	-40(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	pp_number_end
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, -48(%rbp)
	movq	-48(%rbp), %rax
	pushq	%rax
	movq	-40(%rbp), %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L109
	leaq	-40(%rbp), %rax
	pushq	%rax
	movq	-48(%rbp), %rax
	pushq	%rax
	movq	$1, %rax
	movq	%rax, %rcx
	popq	%rax
	subq	%rcx, %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	jmp	.L95
.L109:
	movq	-40(%rbp), %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$34, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L111
	leaq	-24(%rbp), %rax
	pushq	%rax
	movq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, %rdx
	popq	%rax
	movb	%dl, (%rax)
	movq	%rdx, %rax
	jmp	.L95
.L111:
	movq	-40(%rbp), %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$39, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L113
	leaq	-32(%rbp), %rax
	pushq	%rax
	movq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, %rdx
	popq	%rax
	movb	%dl, (%rax)
	movq	%rdx, %rax
	jmp	.L95
.L113:
	movq	-40(%rbp), %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$47, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L116
	movq	$1, %rax
	movq	%rax, %rcx
	pushq	%rcx
	movq	-40(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$47, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L116:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L115
.L117:
	movq	-40(%rbp), %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L119
	movq	-40(%rbp), %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$10, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L119:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L118
	leaq	-40(%rbp), %rax
	movq	%rax, %rcx
	movq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movq	%rdx, (%rax)
	movq	%r8, %rax
	jmp	.L117
.L118:
	jmp	.L95
.L115:
	movq	-40(%rbp), %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$47, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L122
	movq	$1, %rax
	movq	%rax, %rcx
	pushq	%rcx
	movq	-40(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$42, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L122:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L121
	leaq	-40(%rbp), %rax
	pushq	%rax
	movq	(%rax), %rdx
	pushq	%rdx
	movq	$2, %rax
	movq	%rax, %rcx
	popq	%rax
	addq	%rcx, %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
.L123:
	movq	-40(%rbp), %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L125
	movq	-40(%rbp), %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$42, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L126
	movq	$1, %rax
	movq	%rax, %rcx
	pushq	%rcx
	movq	-40(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$47, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L126:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	xorq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L125:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L124
	leaq	-40(%rbp), %rax
	movq	%rax, %rcx
	movq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movq	%rdx, (%rax)
	movq	%r8, %rax
	jmp	.L123
.L124:
	movq	-40(%rbp), %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$42, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L129
	movq	$1, %rax
	movq	%rax, %rcx
	pushq	%rcx
	movq	-40(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$47, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L129:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L128
	leaq	-40(%rbp), %rax
	movq	%rax, %rcx
	movq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movq	%rdx, (%rax)
	movq	%r8, %rax
.L128:
	jmp	.L95
.L121:
	movq	-40(%rbp), %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$40, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L130
	leaq	-16(%rbp), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
	jmp	.L131
.L130:
	movq	-40(%rbp), %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$41, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L133
	leaq	-16(%rbp), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	subq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
	movslq	-16(%rbp), %rax
	pushq	%rax
	movq	$0, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L135
	movq	-40(%rbp), %rax
	jmp	.Lepi_283
.L135:
.L133:
.L131:
.L95:
	leaq	-40(%rbp), %rax
	movq	%rax, %rcx
	movq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movq	%rdx, (%rax)
	movq	%r8, %rax
	jmp	.L93
.L94:
	movq	$0, %rax
	jmp	.Lepi_283
.Lepi_283:
	leave
	ret
	.size	find_close_paren, .-find_close_paren
	.text
	.type	split_top_level, @function
split_top_level:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$176, %rsp
	movq	%rdi, %rax
	movq	%rax, -8(%rbp)
	movq	%rsi, %rax
	movq	%rax, -16(%rbp)
	movq	%rdx, %rax
	movq	%rax, -24(%rbp)
	movq	%rcx, %rax
	movq	%rax, -32(%rbp)
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -40(%rbp)
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -48(%rbp)
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, -56(%rbp)
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, -64(%rbp)
	movq	$0, %rax
	movq	%rax, -72(%rbp)
	movq	$0, %rax
	movq	%rax, -80(%rbp)
.L136:
	movq	-80(%rbp), %rax
	movq	%rax, %rcx
	pushq	%rcx
	movq	-8(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L137
	movzbl	-56(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L140
	movq	-80(%rbp), %rax
	movq	%rax, %rcx
	pushq	%rcx
	movq	-8(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$92, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L142
	leaq	-80(%rbp), %rax
	movq	%rax, %rcx
	movq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movq	%rdx, (%rax)
	movq	%r8, %rax
	jmp	.L138
.L142:
	movq	-80(%rbp), %rax
	movq	%rax, %rcx
	pushq	%rcx
	movq	-8(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$34, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L144
	leaq	-56(%rbp), %rax
	pushq	%rax
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, %rdx
	popq	%rax
	movb	%dl, (%rax)
	movq	%rdx, %rax
.L144:
	jmp	.L138
.L140:
	movzbl	-64(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L146
	movq	-80(%rbp), %rax
	movq	%rax, %rcx
	pushq	%rcx
	movq	-8(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$92, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L148
	leaq	-80(%rbp), %rax
	movq	%rax, %rcx
	movq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movq	%rdx, (%rax)
	movq	%r8, %rax
	jmp	.L138
.L148:
	movq	-80(%rbp), %rax
	movq	%rax, %rcx
	pushq	%rcx
	movq	-8(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$39, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L150
	leaq	-64(%rbp), %rax
	pushq	%rax
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, %rdx
	popq	%rax
	movb	%dl, (%rax)
	movq	%rdx, %rax
.L150:
	jmp	.L138
.L146:
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	-80(%rbp), %rax
	movq	%rax, %rcx
	popq	%rax
	addq	%rcx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	pp_number_end
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, -88(%rbp)
	movq	-88(%rbp), %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	-80(%rbp), %rax
	movq	%rax, %rcx
	popq	%rax
	addq	%rcx, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L152
	leaq	-80(%rbp), %rax
	pushq	%rax
	movq	-88(%rbp), %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	movq	%rax, %rcx
	popq	%rax
	subq	%rcx, %rax
	pushq	%rax
	movq	$1, %rax
	movq	%rax, %rcx
	popq	%rax
	subq	%rcx, %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	jmp	.L138
.L152:
	movq	-80(%rbp), %rax
	movq	%rax, %rcx
	pushq	%rcx
	movq	-8(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$34, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L154
	leaq	-56(%rbp), %rax
	pushq	%rax
	movq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, %rdx
	popq	%rax
	movb	%dl, (%rax)
	movq	%rdx, %rax
	jmp	.L138
.L154:
	movq	-80(%rbp), %rax
	movq	%rax, %rcx
	pushq	%rcx
	movq	-8(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$39, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L156
	leaq	-64(%rbp), %rax
	pushq	%rax
	movq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, %rdx
	popq	%rax
	movb	%dl, (%rax)
	movq	%rdx, %rax
	jmp	.L138
.L156:
	movq	-80(%rbp), %rax
	movq	%rax, %rcx
	pushq	%rcx
	movq	-8(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$47, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L159
	movq	-80(%rbp), %rax
	pushq	%rax
	movq	$1, %rax
	movq	%rax, %rcx
	popq	%rax
	addq	%rcx, %rax
	movq	%rax, %rcx
	pushq	%rcx
	movq	-8(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$47, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L159:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L158
.L160:
	movq	-80(%rbp), %rax
	movq	%rax, %rcx
	pushq	%rcx
	movq	-8(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L162
	movq	-80(%rbp), %rax
	movq	%rax, %rcx
	pushq	%rcx
	movq	-8(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$10, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L162:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L161
	leaq	-80(%rbp), %rax
	movq	%rax, %rcx
	movq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movq	%rdx, (%rax)
	movq	%r8, %rax
	jmp	.L160
.L161:
	jmp	.L138
.L158:
	movq	-80(%rbp), %rax
	movq	%rax, %rcx
	pushq	%rcx
	movq	-8(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$47, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L165
	movq	-80(%rbp), %rax
	pushq	%rax
	movq	$1, %rax
	movq	%rax, %rcx
	popq	%rax
	addq	%rcx, %rax
	movq	%rax, %rcx
	pushq	%rcx
	movq	-8(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$42, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L165:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L164
	leaq	-80(%rbp), %rax
	pushq	%rax
	movq	(%rax), %rdx
	pushq	%rdx
	movq	$2, %rax
	movq	%rax, %rcx
	popq	%rax
	addq	%rcx, %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
.L166:
	movq	-80(%rbp), %rax
	movq	%rax, %rcx
	pushq	%rcx
	movq	-8(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L168
	movq	-80(%rbp), %rax
	movq	%rax, %rcx
	pushq	%rcx
	movq	-8(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$42, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L169
	movq	-80(%rbp), %rax
	pushq	%rax
	movq	$1, %rax
	movq	%rax, %rcx
	popq	%rax
	addq	%rcx, %rax
	movq	%rax, %rcx
	pushq	%rcx
	movq	-8(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$47, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L169:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	xorq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L168:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L167
	leaq	-80(%rbp), %rax
	movq	%rax, %rcx
	movq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movq	%rdx, (%rax)
	movq	%r8, %rax
	jmp	.L166
.L167:
	movq	-80(%rbp), %rax
	movq	%rax, %rcx
	pushq	%rcx
	movq	-8(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L171
	leaq	-80(%rbp), %rax
	movq	%rax, %rcx
	movq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movq	%rdx, (%rax)
	movq	%r8, %rax
.L171:
	jmp	.L138
.L164:
	movq	-80(%rbp), %rax
	movq	%rax, %rcx
	pushq	%rcx
	movq	-8(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$40, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L175
	movq	-80(%rbp), %rax
	movq	%rax, %rcx
	pushq	%rcx
	movq	-8(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$91, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L175:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L174
	movq	-80(%rbp), %rax
	movq	%rax, %rcx
	pushq	%rcx
	movq	-8(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$123, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L174:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L172
	leaq	-48(%rbp), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
	jmp	.L173
.L172:
	movq	-80(%rbp), %rax
	movq	%rax, %rcx
	pushq	%rcx
	movq	-8(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$41, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L179
	movq	-80(%rbp), %rax
	movq	%rax, %rcx
	pushq	%rcx
	movq	-8(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$93, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L179:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L178
	movq	-80(%rbp), %rax
	movq	%rax, %rcx
	pushq	%rcx
	movq	-8(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$125, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L178:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L176
	leaq	-48(%rbp), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	subq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
	jmp	.L177
.L176:
	movq	-80(%rbp), %rax
	movq	%rax, %rcx
	pushq	%rcx
	movq	-8(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$44, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L182
	movslq	-48(%rbp), %rax
	pushq	%rax
	movq	$0, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L182:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L181
	movq	-80(%rbp), %rax
	pushq	%rax
	movq	-72(%rbp), %rax
	movq	%rax, %rcx
	popq	%rax
	subq	%rcx, %rax
	movq	%rax, -96(%rbp)
	movq	-96(%rbp), %rax
	pushq	%rax
	movq	$1, %rax
	movq	%rax, %rcx
	popq	%rax
	addq	%rcx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	xmalloc
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, -104(%rbp)
	movq	-104(%rbp), %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	-72(%rbp), %rax
	movq	%rax, %rcx
	popq	%rax
	addq	%rcx, %rax
	pushq	%rax
	movq	-96(%rbp), %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	memcpy
	addq	$8, %rsp
	addq	$24, %rsp
	movq	-96(%rbp), %rax
	movq	%rax, %rcx
	pushq	%rcx
	movq	-104(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	pushq	%rax
	movq	$0, %rax
	movq	%rax, %rdx
	movsbq	%dl, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movb	%dl, (%rax)
	movq	%rdx, %rax
	movq	-104(%rbp), %rax
	movq	%rax, -112(%rbp)
.L183:
	movq	-112(%rbp), %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$32, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L187
	movq	-112(%rbp), %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$9, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L187:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L186
	movq	-112(%rbp), %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$13, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L186:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L185
	movq	-112(%rbp), %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$10, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L185:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L184
	leaq	-112(%rbp), %rax
	movq	%rax, %rcx
	movq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movq	%rdx, (%rax)
	movq	%r8, %rax
	jmp	.L183
.L184:
	movq	-112(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	strlen
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, -120(%rbp)
.L188:
	movq	-120(%rbp), %rax
	pushq	%rax
	movq	$0, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	seta	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L190
	movq	-120(%rbp), %rax
	pushq	%rax
	movq	$1, %rax
	movq	%rax, %rcx
	popq	%rax
	subq	%rcx, %rax
	movq	%rax, %rcx
	pushq	%rcx
	movq	-112(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$32, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L193
	movq	-120(%rbp), %rax
	pushq	%rax
	movq	$1, %rax
	movq	%rax, %rcx
	popq	%rax
	subq	%rcx, %rax
	movq	%rax, %rcx
	pushq	%rcx
	movq	-112(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$9, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L193:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L192
	movq	-120(%rbp), %rax
	pushq	%rax
	movq	$1, %rax
	movq	%rax, %rcx
	popq	%rax
	subq	%rcx, %rax
	movq	%rax, %rcx
	pushq	%rcx
	movq	-112(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$13, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L192:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L191
	movq	-120(%rbp), %rax
	pushq	%rax
	movq	$1, %rax
	movq	%rax, %rcx
	popq	%rax
	subq	%rcx, %rax
	movq	%rax, %rcx
	pushq	%rcx
	movq	-112(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$10, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L191:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L190:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L189
	leaq	-120(%rbp), %rax
	movq	%rax, %rcx
	movq	(%rax), %rdx
	movq	%rdx, %r8
	subq	$1, %rdx
	movq	%rcx, %rax
	movq	%rdx, (%rax)
	movq	%r8, %rax
	jmp	.L188
.L189:
	movq	-120(%rbp), %rax
	pushq	%rax
	movq	$1, %rax
	movq	%rax, %rcx
	popq	%rax
	addq	%rcx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	xmalloc
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, -128(%rbp)
	movq	-128(%rbp), %rax
	pushq	%rax
	movq	-112(%rbp), %rax
	pushq	%rax
	movq	-120(%rbp), %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	memcpy
	addq	$8, %rsp
	addq	$24, %rsp
	movq	-120(%rbp), %rax
	movq	%rax, %rcx
	pushq	%rcx
	movq	-128(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	pushq	%rax
	movq	$0, %rax
	movq	%rax, %rdx
	movsbq	%dl, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movb	%dl, (%rax)
	movq	%rdx, %rax
	movslq	-40(%rbp), %rax
	pushq	%rax
	movslq	-24(%rbp), %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setl	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L194
	movq	-32(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L197
	movslq	-40(%rbp), %rax
	movq	%rax, %rcx
	imulq	$8, %rcx, %rcx
	pushq	%rcx
	movq	-32(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	pushq	%rax
	movq	-72(%rbp), %rax
	pushq	%rax
	movq	-112(%rbp), %rax
	pushq	%rax
	movq	-104(%rbp), %rax
	movq	%rax, %rcx
	popq	%rax
	subq	%rcx, %rax
	movq	%rax, %rcx
	popq	%rax
	addq	%rcx, %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
.L197:
	leaq	-40(%rbp), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
	movq	%rax, %rcx
	imulq	$8, %rcx, %rcx
	pushq	%rcx
	movq	-16(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	pushq	%rax
	movq	-128(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	jmp	.L195
.L194:
	movq	-128(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	free
	addq	$8, %rsp
	addq	$8, %rsp
.L195:
	movq	-104(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	free
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	-72(%rbp), %rax
	pushq	%rax
	movq	-80(%rbp), %rax
	pushq	%rax
	movq	$1, %rax
	movq	%rax, %rcx
	popq	%rax
	addq	%rcx, %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
.L181:
.L177:
.L173:
.L138:
	leaq	-80(%rbp), %rax
	movq	%rax, %rcx
	movq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movq	%rdx, (%rax)
	movq	%r8, %rax
	jmp	.L136
.L137:
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	-72(%rbp), %rax
	movq	%rax, %rcx
	popq	%rax
	addq	%rcx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	strlen
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, -136(%rbp)
	movq	-136(%rbp), %rax
	pushq	%rax
	movq	$1, %rax
	movq	%rax, %rcx
	popq	%rax
	addq	%rcx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	xmalloc
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, -144(%rbp)
	movq	-144(%rbp), %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	-72(%rbp), %rax
	movq	%rax, %rcx
	popq	%rax
	addq	%rcx, %rax
	pushq	%rax
	movq	-136(%rbp), %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	memcpy
	addq	$8, %rsp
	addq	$24, %rsp
	movq	-136(%rbp), %rax
	movq	%rax, %rcx
	pushq	%rcx
	movq	-144(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	pushq	%rax
	movq	$0, %rax
	movq	%rax, %rdx
	movsbq	%dl, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movb	%dl, (%rax)
	movq	%rdx, %rax
	movq	-144(%rbp), %rax
	movq	%rax, -152(%rbp)
.L198:
	movq	-152(%rbp), %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$32, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L202
	movq	-152(%rbp), %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$9, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L202:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L201
	movq	-152(%rbp), %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$13, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L201:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L200
	movq	-152(%rbp), %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$10, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L200:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L199
	leaq	-152(%rbp), %rax
	movq	%rax, %rcx
	movq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movq	%rdx, (%rax)
	movq	%r8, %rax
	jmp	.L198
.L199:
	movq	-152(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	strlen
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, -160(%rbp)
.L203:
	movq	-160(%rbp), %rax
	pushq	%rax
	movq	$0, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	seta	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L205
	movq	-160(%rbp), %rax
	pushq	%rax
	movq	$1, %rax
	movq	%rax, %rcx
	popq	%rax
	subq	%rcx, %rax
	movq	%rax, %rcx
	pushq	%rcx
	movq	-152(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$32, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L208
	movq	-160(%rbp), %rax
	pushq	%rax
	movq	$1, %rax
	movq	%rax, %rcx
	popq	%rax
	subq	%rcx, %rax
	movq	%rax, %rcx
	pushq	%rcx
	movq	-152(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$9, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L208:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L207
	movq	-160(%rbp), %rax
	pushq	%rax
	movq	$1, %rax
	movq	%rax, %rcx
	popq	%rax
	subq	%rcx, %rax
	movq	%rax, %rcx
	pushq	%rcx
	movq	-152(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$13, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L207:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L206
	movq	-160(%rbp), %rax
	pushq	%rax
	movq	$1, %rax
	movq	%rax, %rcx
	popq	%rax
	subq	%rcx, %rax
	movq	%rax, %rcx
	pushq	%rcx
	movq	-152(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$10, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L206:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L205:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L204
	leaq	-160(%rbp), %rax
	movq	%rax, %rcx
	movq	(%rax), %rdx
	movq	%rdx, %r8
	subq	$1, %rdx
	movq	%rcx, %rax
	movq	%rdx, (%rax)
	movq	%r8, %rax
	jmp	.L203
.L204:
	movq	-160(%rbp), %rax
	pushq	%rax
	movq	$1, %rax
	movq	%rax, %rcx
	popq	%rax
	addq	%rcx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	xmalloc
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, -168(%rbp)
	movq	-168(%rbp), %rax
	pushq	%rax
	movq	-152(%rbp), %rax
	pushq	%rax
	movq	-160(%rbp), %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	memcpy
	addq	$8, %rsp
	addq	$24, %rsp
	movq	-160(%rbp), %rax
	movq	%rax, %rcx
	pushq	%rcx
	movq	-168(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	pushq	%rax
	movq	$0, %rax
	movq	%rax, %rdx
	movsbq	%dl, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movb	%dl, (%rax)
	movq	%rdx, %rax
	movslq	-40(%rbp), %rax
	pushq	%rax
	movslq	-24(%rbp), %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setl	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L209
	movq	-32(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L212
	movslq	-40(%rbp), %rax
	movq	%rax, %rcx
	imulq	$8, %rcx, %rcx
	pushq	%rcx
	movq	-32(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	pushq	%rax
	movq	-72(%rbp), %rax
	pushq	%rax
	movq	-152(%rbp), %rax
	pushq	%rax
	movq	-144(%rbp), %rax
	movq	%rax, %rcx
	popq	%rax
	subq	%rcx, %rax
	movq	%rax, %rcx
	popq	%rax
	addq	%rcx, %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
.L212:
	leaq	-40(%rbp), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
	movq	%rax, %rcx
	imulq	$8, %rcx, %rcx
	pushq	%rcx
	movq	-16(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	pushq	%rax
	movq	-168(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	jmp	.L210
.L209:
	movq	-168(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	free
	addq	$8, %rsp
	addq	$8, %rsp
.L210:
	movq	-144(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	free
	addq	$8, %rsp
	addq	$8, %rsp
	movslq	-40(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	jmp	.Lepi_284
.Lepi_284:
	leave
	ret
	.size	split_top_level, .-split_top_level
	.text
	.type	stringify_argument, @function
stringify_argument:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$48, %rsp
	movq	%rdi, %rax
	movq	%rax, -8(%rbp)
	movq	%rsi, %rax
	movq	%rax, -16(%rbp)
	movq	-16(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	skip_ws_comment
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, -24(%rbp)
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	$34, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	buf_putc
	addq	$16, %rsp
.L213:
	movq	-24(%rbp), %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L214
	movq	-24(%rbp), %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movzbq	%dl, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	isspace
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L216
	leaq	-24(%rbp), %rax
	pushq	%rax
	movq	-24(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	movl	$0, %eax
	call	skip_ws_comment
	addq	$8, %rsp
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	-24(%rbp), %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L218
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	$32, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	buf_putc
	addq	$16, %rsp
.L218:
	jmp	.L213
.L216:
	movq	-24(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	pp_number_end
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, -32(%rbp)
	movq	-32(%rbp), %rax
	pushq	%rax
	movq	-24(%rbp), %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L220
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	-24(%rbp), %rax
	pushq	%rax
	movq	-32(%rbp), %rax
	pushq	%rax
	movq	-24(%rbp), %rax
	movq	%rax, %rcx
	popq	%rax
	subq	%rcx, %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	buf_putn
	addq	$8, %rsp
	addq	$24, %rsp
	leaq	-24(%rbp), %rax
	pushq	%rax
	movq	-32(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	jmp	.L213
.L220:
	movq	-24(%rbp), %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$34, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L223
	movq	-24(%rbp), %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$39, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L223:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L222
	movq	-24(%rbp), %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movsbq	%dl, %rdx
	movq	%rdx, %rax
	movq	%rax, -40(%rbp)
	movsbq	-40(%rbp), %rax
	pushq	%rax
	movq	$34, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L225
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	$92, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	buf_putc
	addq	$16, %rsp
.L225:
	movq	-8(%rbp), %rax
	pushq	%rax
	leaq	-24(%rbp), %rax
	movq	%rax, %rcx
	movq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movq	%rdx, (%rax)
	movq	%r8, %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	buf_putc
	addq	$16, %rsp
.L226:
	movq	-24(%rbp), %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L227
	leaq	-24(%rbp), %rax
	movq	%rax, %rcx
	movq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movq	%rdx, (%rax)
	movq	%r8, %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movsbq	%dl, %rdx
	movq	%rdx, %rax
	movq	%rax, -48(%rbp)
	movsbq	-48(%rbp), %rax
	pushq	%rax
	movq	$34, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L230
	movsbq	-48(%rbp), %rax
	pushq	%rax
	movq	$92, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L230:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L229
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	$92, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	buf_putc
	addq	$16, %rsp
.L229:
	movq	-8(%rbp), %rax
	pushq	%rax
	movsbq	-48(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	buf_putc
	addq	$16, %rsp
	movsbq	-48(%rbp), %rax
	pushq	%rax
	movsbq	-40(%rbp), %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L232
	jmp	.L227
.L232:
	movsbq	-48(%rbp), %rax
	pushq	%rax
	movq	$92, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L235
	movq	-24(%rbp), %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L235:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L234
	movq	-24(%rbp), %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$34, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L238
	movq	-24(%rbp), %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$92, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L238:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L237
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	$92, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	buf_putc
	addq	$16, %rsp
.L237:
	movq	-8(%rbp), %rax
	pushq	%rax
	leaq	-24(%rbp), %rax
	movq	%rax, %rcx
	movq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movq	%rdx, (%rax)
	movq	%r8, %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	buf_putc
	addq	$16, %rsp
.L234:
	jmp	.L226
.L227:
	jmp	.L213
.L222:
	movq	-8(%rbp), %rax
	pushq	%rax
	leaq	-24(%rbp), %rax
	movq	%rax, %rcx
	movq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movq	%rdx, (%rax)
	movq	%r8, %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	buf_putc
	addq	$16, %rsp
	jmp	.L213
.L214:
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	$34, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	buf_putc
	addq	$16, %rsp
.Lepi_285:
	leave
	ret
	.size	stringify_argument, .-stringify_argument
	.text
	.type	substitute_args, @function
substitute_args:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$272, %rsp
	movq	%rdi, %rax
	movq	%rax, -8(%rbp)
	movq	%rsi, %rax
	movq	%rax, -16(%rbp)
	movq	%rdx, %rax
	movq	%rax, -24(%rbp)
	movq	%rcx, %rax
	movq	%rax, -32(%rbp)
	movq	%r8, %rax
	movq	%rax, -40(%rbp)
	movq	%r9, %rax
	movq	%rax, -48(%rbp)
	movq	16(%rbp), %rax
	movq	%rax, -56(%rbp)
	movq	$1, %rax
	negq	%rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -64(%rbp)
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -72(%rbp)
.L239:
	movslq	-72(%rbp), %rax
	pushq	%rax
	movslq	-32(%rbp), %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setl	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L240
	movslq	-72(%rbp), %rax
	movq	%rax, %rcx
	imulq	$8, %rcx, %rcx
	pushq	%rcx
	movq	-24(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	leaq	.LC44(%rip), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	strcmp
	addq	$16, %rsp
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$0, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L244
	movslq	-72(%rbp), %rax
	movq	%rax, %rcx
	imulq	$8, %rcx, %rcx
	pushq	%rcx
	movq	-24(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	leaq	.LC45(%rip), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	strcmp
	addq	$16, %rsp
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$0, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L244:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L243
	leaq	-64(%rbp), %rax
	pushq	%rax
	movslq	-72(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
.L243:
.L241:
	leaq	-72(%rbp), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
	jmp	.L239
.L240:
	movq	-16(%rbp), %rax
	movq	%rax, -80(%rbp)
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, -88(%rbp)
.L245:
	movq	-80(%rbp), %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L246
	movzbl	-88(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, -96(%rbp)
	leaq	-88(%rbp), %rax
	pushq	%rax
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, %rdx
	popq	%rax
	movb	%dl, (%rax)
	movq	%rdx, %rax
	movq	$0, %rax
	movq	%rax, %rcx
	pushq	%rcx
	movq	-80(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$47, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L249
	movq	$1, %rax
	movq	%rax, %rcx
	pushq	%rcx
	movq	-80(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$47, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L249:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L248
.L250:
	movq	-80(%rbp), %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L252
	movq	-80(%rbp), %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$10, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L252:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L251
	leaq	-80(%rbp), %rax
	movq	%rax, %rcx
	movq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movq	%rdx, (%rax)
	movq	%r8, %rax
	jmp	.L250
.L251:
	jmp	.L245
.L248:
	movq	$0, %rax
	movq	%rax, %rcx
	pushq	%rcx
	movq	-80(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$47, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L255
	movq	$1, %rax
	movq	%rax, %rcx
	pushq	%rcx
	movq	-80(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$42, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L255:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L254
	leaq	-80(%rbp), %rax
	pushq	%rax
	movq	(%rax), %rdx
	pushq	%rdx
	movq	$2, %rax
	movq	%rax, %rcx
	popq	%rax
	addq	%rcx, %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
.L256:
	movq	-80(%rbp), %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L258
	movq	$0, %rax
	movq	%rax, %rcx
	pushq	%rcx
	movq	-80(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$42, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L259
	movq	$1, %rax
	movq	%rax, %rcx
	pushq	%rcx
	movq	-80(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$47, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L259:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	xorq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L258:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L257
	leaq	-80(%rbp), %rax
	movq	%rax, %rcx
	movq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movq	%rdx, (%rax)
	movq	%r8, %rax
	jmp	.L256
.L257:
	movq	$0, %rax
	movq	%rax, %rcx
	pushq	%rcx
	movq	-80(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$42, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L262
	movq	$1, %rax
	movq	%rax, %rcx
	pushq	%rcx
	movq	-80(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$47, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L262:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L261
	leaq	-80(%rbp), %rax
	pushq	%rax
	movq	(%rax), %rdx
	pushq	%rdx
	movq	$2, %rax
	movq	%rax, %rcx
	popq	%rax
	addq	%rcx, %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
.L261:
	jmp	.L245
.L254:
	movq	-80(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	pp_number_end
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, -104(%rbp)
	movq	-104(%rbp), %rax
	pushq	%rax
	movq	-80(%rbp), %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L264
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	-80(%rbp), %rax
	pushq	%rax
	movq	-104(%rbp), %rax
	pushq	%rax
	movq	-80(%rbp), %rax
	movq	%rax, %rcx
	popq	%rax
	subq	%rcx, %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	buf_putn
	addq	$8, %rsp
	addq	$24, %rsp
	leaq	-80(%rbp), %rax
	pushq	%rax
	movq	-104(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	jmp	.L245
.L264:
	movq	-80(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	pp_literal_quote
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, -112(%rbp)
	movq	-112(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L266
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	-80(%rbp), %rax
	pushq	%rax
	movq	-112(%rbp), %rax
	pushq	%rax
	movq	-80(%rbp), %rax
	movq	%rax, %rcx
	popq	%rax
	subq	%rcx, %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	buf_putn
	addq	$8, %rsp
	addq	$24, %rsp
	leaq	-80(%rbp), %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	-112(%rbp), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	subq	$8, %rsp
	movl	$0, %eax
	call	copy_literal
	addq	$8, %rsp
	addq	$16, %rsp
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	jmp	.L245
.L266:
	movq	$0, %rax
	movq	%rax, %rcx
	pushq	%rcx
	movq	-80(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$35, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L269
	movq	$1, %rax
	movq	%rax, %rcx
	pushq	%rcx
	movq	-80(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$35, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L269:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L268
.L270:
	movq	-8(%rbp), %rax
	addq	$8, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$0, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	seta	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L272
	movq	-8(%rbp), %rax
	addq	$8, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$1, %rax
	movq	%rax, %rcx
	popq	%rax
	subq	%rcx, %rax
	movq	%rax, %rcx
	pushq	%rcx
	movq	-8(%rbp), %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	popq	%rcx
	addq	%rcx, %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$32, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L273
	movq	-8(%rbp), %rax
	addq	$8, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$1, %rax
	movq	%rax, %rcx
	popq	%rax
	subq	%rcx, %rax
	movq	%rax, %rcx
	pushq	%rcx
	movq	-8(%rbp), %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	popq	%rcx
	addq	%rcx, %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$9, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L273:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L272:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L271
	movq	-8(%rbp), %rax
	addq	$8, %rax
	movq	%rax, %rcx
	movq	(%rax), %rdx
	movq	%rdx, %r8
	subq	$1, %rdx
	movq	%rcx, %rax
	movq	%rdx, (%rax)
	movq	%r8, %rax
	jmp	.L270
.L271:
	movq	-8(%rbp), %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L275
	movq	-8(%rbp), %rax
	addq	$8, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rcx
	pushq	%rcx
	movq	-8(%rbp), %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	popq	%rcx
	addq	%rcx, %rax
	pushq	%rax
	movq	$0, %rax
	movq	%rax, %rdx
	movsbq	%dl, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movb	%dl, (%rax)
	movq	%rdx, %rax
.L275:
	leaq	-80(%rbp), %rax
	pushq	%rax
	movq	(%rax), %rdx
	pushq	%rdx
	movq	$2, %rax
	movq	%rax, %rcx
	popq	%rax
	addq	%rcx, %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
.L276:
	movq	-80(%rbp), %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$32, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L278
	movq	-80(%rbp), %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$9, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L278:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L277
	leaq	-80(%rbp), %rax
	movq	%rax, %rcx
	movq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movq	%rdx, (%rax)
	movq	%r8, %rax
	jmp	.L276
.L277:
	leaq	-88(%rbp), %rax
	pushq	%rax
	movq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, %rdx
	popq	%rax
	movb	%dl, (%rax)
	movq	%rdx, %rax
	jmp	.L245
.L268:
	movq	$0, %rax
	movq	%rax, %rcx
	pushq	%rcx
	movq	-80(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$35, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L281
	movq	$1, %rax
	movq	%rax, %rcx
	pushq	%rcx
	movq	-80(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$35, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L281:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L280
	movq	-80(%rbp), %rax
	pushq	%rax
	movq	$1, %rax
	movq	%rax, %rcx
	popq	%rax
	addq	%rcx, %rax
	movq	%rax, -120(%rbp)
.L282:
	movq	-120(%rbp), %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$32, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L284
	movq	-120(%rbp), %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$9, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L284:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L283
	leaq	-120(%rbp), %rax
	movq	%rax, %rcx
	movq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movq	%rdx, (%rax)
	movq	%r8, %rax
	jmp	.L282
.L283:
	movq	-120(%rbp), %rax
	movq	%rax, -128(%rbp)
	movq	-120(%rbp), %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movzbq	%dl, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	isalpha
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L287
	movq	-120(%rbp), %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$95, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L287:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L286
.L288:
	movq	-120(%rbp), %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movzbq	%dl, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	isalnum
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L290
	movq	-120(%rbp), %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$95, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L290:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L289
	leaq	-120(%rbp), %rax
	movq	%rax, %rcx
	movq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movq	%rdx, (%rax)
	movq	%r8, %rax
	jmp	.L288
.L289:
	movq	-120(%rbp), %rax
	pushq	%rax
	movq	-128(%rbp), %rax
	movq	%rax, %rcx
	popq	%rax
	subq	%rcx, %rax
	movq	%rax, -136(%rbp)
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -144(%rbp)
.L291:
	movslq	-144(%rbp), %rax
	pushq	%rax
	movslq	-32(%rbp), %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setl	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L292
	movslq	-144(%rbp), %rax
	movq	%rax, %rcx
	imulq	$8, %rcx, %rcx
	pushq	%rcx
	movq	-24(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	strlen
	addq	$8, %rsp
	addq	$8, %rsp
	pushq	%rax
	movq	-136(%rbp), %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L296
	movslq	-144(%rbp), %rax
	movq	%rax, %rcx
	imulq	$8, %rcx, %rcx
	pushq	%rcx
	movq	-24(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-128(%rbp), %rax
	pushq	%rax
	movq	-136(%rbp), %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	memcmp
	addq	$8, %rsp
	addq	$24, %rsp
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$0, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L296:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L295
	movslq	-144(%rbp), %rax
	pushq	%rax
	movslq	-56(%rbp), %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setl	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L297
	movslq	-144(%rbp), %rax
	movq	%rax, %rcx
	imulq	$8, %rcx, %rcx
	pushq	%rcx
	movq	-40(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	jmp	.L298
.L297:
	leaq	.LC46(%rip), %rax
.L298:
	movq	%rax, -152(%rbp)
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	-152(%rbp), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	stringify_argument
	addq	$16, %rsp
	leaq	-80(%rbp), %rax
	pushq	%rax
	movq	-120(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	jmp	.Luser_286_1
.L295:
.L293:
	leaq	-144(%rbp), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
	jmp	.L291
.L292:
.L286:
.L280:
	movq	-80(%rbp), %rax
	pushq	%rax
	leaq	.LC47(%rip), %rax
	pushq	%rax
	movq	$10, %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	strncmp
	addq	$8, %rsp
	addq	$24, %rsp
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$0, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L301
	movq	$10, %rax
	movq	%rax, %rcx
	pushq	%rcx
	movq	-80(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$40, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L301:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L300
	movq	-80(%rbp), %rax
	pushq	%rax
	movq	$10, %rax
	movq	%rax, %rcx
	popq	%rax
	addq	%rcx, %rax
	movq	%rax, -160(%rbp)
	movq	-160(%rbp), %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$40, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L303
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -168(%rbp)
	movq	-160(%rbp), %rax
	pushq	%rax
	movq	$1, %rax
	movq	%rax, %rcx
	popq	%rax
	addq	%rcx, %rax
	movq	%rax, -176(%rbp)
	movq	-176(%rbp), %rax
	movq	%rax, -184(%rbp)
.L304:
	movq	-184(%rbp), %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L305
	movq	-184(%rbp), %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$40, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L306
	leaq	-168(%rbp), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
	jmp	.L307
.L306:
	movq	-184(%rbp), %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$41, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L309
	movslq	-168(%rbp), %rax
	pushq	%rax
	movq	$0, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L311
	jmp	.L305
.L311:
	leaq	-168(%rbp), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	subq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
.L309:
.L307:
	leaq	-184(%rbp), %rax
	movq	%rax, %rcx
	movq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movq	%rdx, (%rax)
	movq	%r8, %rax
	jmp	.L304
.L305:
	movslq	-64(%rbp), %rax
	pushq	%rax
	movq	$0, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setge	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L312
	movslq	-56(%rbp), %rax
	pushq	%rax
	movslq	-64(%rbp), %rax
	pushq	%rax
	movq	$1, %rax
	movq	%rax, %rcx
	popq	%rax
	addq	%rcx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setg	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L313
	movslq	-56(%rbp), %rax
	pushq	%rax
	movslq	-64(%rbp), %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setg	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L314
	movslq	-64(%rbp), %rax
	movq	%rax, %rcx
	imulq	$8, %rcx, %rcx
	pushq	%rcx
	movq	-48(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	skip_ws_comment
	addq	$8, %rsp
	addq	$8, %rsp
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L314:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L313:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L312:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, -192(%rbp)
	movzbl	-192(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L316
	movq	-176(%rbp), %rax
	pushq	%rax
	movq	-184(%rbp), %rax
	pushq	%rax
	movq	-176(%rbp), %rax
	movq	%rax, %rcx
	popq	%rax
	subq	%rcx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	strndup
	addq	$16, %rsp
	movq	%rax, -200(%rbp)
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	-200(%rbp), %rax
	pushq	%rax
	movq	-24(%rbp), %rax
	pushq	%rax
	movslq	-32(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-40(%rbp), %rax
	pushq	%rax
	movq	-48(%rbp), %rax
	pushq	%rax
	movslq	-56(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	48(%rsp), %rdi
	movq	40(%rsp), %rsi
	movq	32(%rsp), %rdx
	movq	24(%rsp), %rcx
	movq	16(%rsp), %r8
	movq	8(%rsp), %r9
	subq	$8, %rsp
	movq	8(%rsp), %rax
	movq	%rax, 0(%rsp)
	movl	$0, %eax
	call	substitute_args
	addq	$8, %rsp
	addq	$56, %rsp
	movq	-200(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	free
	addq	$8, %rsp
	addq	$8, %rsp
.L316:
	leaq	-80(%rbp), %rax
	pushq	%rax
	movq	-184(%rbp), %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$41, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L317
	movq	-184(%rbp), %rax
	pushq	%rax
	movq	$1, %rax
	movq	%rax, %rcx
	popq	%rax
	addq	%rcx, %rax
	jmp	.L318
.L317:
	movq	-184(%rbp), %rax
.L318:
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	jmp	.L245
.L303:
.L300:
	movq	-80(%rbp), %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movzbq	%dl, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	isalpha
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L321
	movq	-80(%rbp), %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$95, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L321:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L320
	movq	-80(%rbp), %rax
	movq	%rax, -208(%rbp)
.L322:
	movq	-80(%rbp), %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movzbq	%dl, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	isalnum
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L324
	movq	-80(%rbp), %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$95, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L324:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L323
	leaq	-80(%rbp), %rax
	movq	%rax, %rcx
	movq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movq	%rdx, (%rax)
	movq	%r8, %rax
	jmp	.L322
.L323:
	movq	-80(%rbp), %rax
	pushq	%rax
	movq	-208(%rbp), %rax
	movq	%rax, %rcx
	popq	%rax
	subq	%rcx, %rax
	movq	%rax, -216(%rbp)
	movq	-80(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	skip_ws_comment
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, -224(%rbp)
	movq	$0, %rax
	movq	%rax, %rcx
	pushq	%rcx
	movq	-224(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$35, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L325
	movq	$1, %rax
	movq	%rax, %rcx
	pushq	%rcx
	movq	-224(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$35, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L325:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, -232(%rbp)
	movzbl	-96(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L328
	movzbl	-232(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L328:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L326
	movq	-40(%rbp), %rax
	jmp	.L327
.L326:
	movq	-48(%rbp), %rax
.L327:
	movq	%rax, -240(%rbp)
	movq	-216(%rbp), %rax
	pushq	%rax
	movq	$11, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L332
	movq	-208(%rbp), %rax
	pushq	%rax
	leaq	.LC45(%rip), %rax
	pushq	%rax
	movq	$11, %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	memcmp
	addq	$8, %rsp
	addq	$24, %rsp
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$0, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L332:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L331
	movslq	-64(%rbp), %rax
	pushq	%rax
	movq	$0, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setge	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L331:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L330
	movslq	-64(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -248(%rbp)
.L333:
	movslq	-248(%rbp), %rax
	pushq	%rax
	movslq	-56(%rbp), %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setl	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L334
	movslq	-248(%rbp), %rax
	pushq	%rax
	movslq	-64(%rbp), %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setg	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L337
	movq	-8(%rbp), %rax
	pushq	%rax
	leaq	.LC48(%rip), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	buf_puts
	addq	$16, %rsp
.L337:
	movq	-8(%rbp), %rax
	pushq	%rax
	movslq	-248(%rbp), %rax
	movq	%rax, %rcx
	imulq	$8, %rcx, %rcx
	pushq	%rcx
	movq	-240(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	buf_puts
	addq	$16, %rsp
.L335:
	leaq	-248(%rbp), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
	jmp	.L333
.L334:
	jmp	.L245
.L330:
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, -256(%rbp)
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -264(%rbp)
.L338:
	movslq	-264(%rbp), %rax
	pushq	%rax
	movslq	-32(%rbp), %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setl	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L339
	movslq	-264(%rbp), %rax
	movq	%rax, %rcx
	imulq	$8, %rcx, %rcx
	pushq	%rcx
	movq	-24(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	strlen
	addq	$8, %rsp
	addq	$8, %rsp
	pushq	%rax
	movq	-216(%rbp), %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L343
	movslq	-264(%rbp), %rax
	movq	%rax, %rcx
	imulq	$8, %rcx, %rcx
	pushq	%rcx
	movq	-24(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-208(%rbp), %rax
	pushq	%rax
	movq	-216(%rbp), %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	memcmp
	addq	$8, %rsp
	addq	$24, %rsp
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$0, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L343:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L342
	movslq	-264(%rbp), %rax
	pushq	%rax
	movslq	-56(%rbp), %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setl	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L345
	movq	-8(%rbp), %rax
	pushq	%rax
	movslq	-264(%rbp), %rax
	movq	%rax, %rcx
	imulq	$8, %rcx, %rcx
	pushq	%rcx
	movq	-240(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	buf_puts
	addq	$16, %rsp
.L345:
	leaq	-256(%rbp), %rax
	pushq	%rax
	movq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, %rdx
	popq	%rax
	movb	%dl, (%rax)
	movq	%rdx, %rax
	jmp	.L339
.L342:
.L340:
	leaq	-264(%rbp), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
	jmp	.L338
.L339:
	movzbl	-256(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	xorq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L347
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	-208(%rbp), %rax
	pushq	%rax
	movq	-216(%rbp), %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	buf_putn
	addq	$8, %rsp
	addq	$24, %rsp
.L347:
	jmp	.L245
.L320:
	movq	-8(%rbp), %rax
	pushq	%rax
	leaq	-80(%rbp), %rax
	movq	%rax, %rcx
	movq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movq	%rdx, (%rax)
	movq	%r8, %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	buf_putc
	addq	$16, %rsp
.Luser_286_1:
	movq	$0, %rax
	jmp	.L245
.L246:
.Lepi_286:
	leave
	ret
	.size	substitute_args, .-substitute_args
	.text
	.type	expansion_line, @function
expansion_line:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$16, %rsp
	movq	%rdi, %rax
	movq	%rax, -8(%rbp)
	movq	%rsi, %rax
	movq	%rax, -16(%rbp)
	movq	-8(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-16(%rbp), %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rcx
	popq	%rax
	subq	%rcx, %rax
	movq	%rax, %rcx
	imulq	$4, %rcx, %rcx
	pushq	%rcx
	movq	-8(%rbp), %rax
	addq	$8, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	popq	%rcx
	addq	%rcx, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rcx
	popq	%rax
	addq	%rcx, %rax
	jmp	.Lepi_287
.Lepi_287:
	leave
	ret
	.size	expansion_line, .-expansion_line
	.text
	.type	read_macro_arguments, @function
read_macro_arguments:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$96, %rsp
	movq	%rdi, %rax
	movq	%rax, -8(%rbp)
	movq	%rsi, %rax
	movq	%rax, -16(%rbp)
	movq	%rdx, %rax
	movq	%rax, -24(%rbp)
.L348:
	movq	-8(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L350
	movq	-8(%rbp), %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	skip_ws_comment
	addq	$8, %rsp
	addq	$8, %rsp
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	xorq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L350:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L349
	leaq	-8(%rbp), %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	addq	$8, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	jmp	.L348
.L349:
	movq	-8(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L351
	movq	-8(%rbp), %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	skip_ws_comment
	addq	$8, %rsp
	addq	$8, %rsp
	jmp	.L352
.L351:
	movq	$0, %rax
.L352:
	movq	%rax, -32(%rbp)
	movq	-32(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	xorq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L355
	movq	-32(%rbp), %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$40, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L355:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L354
	movq	$0, %rax
	jmp	.Lepi_288
.L354:
	movq	-32(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	find_close_paren
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, -40(%rbp)
	movq	-40(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L357
	movq	-8(%rbp), %rax
	addq	$24, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L359
	movq	-16(%rbp), %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	addq	$24, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-32(%rbp), %rax
	pushq	%rax
	movq	$1, %rax
	movq	%rax, %rcx
	popq	%rax
	addq	%rcx, %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rcx
	popq	%rax
	subq	%rcx, %rax
	movq	%rax, %rcx
	popq	%rax
	addq	%rcx, %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	-24(%rbp), %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	addq	$24, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-40(%rbp), %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rcx
	popq	%rax
	subq	%rcx, %rax
	movq	%rax, %rcx
	popq	%rax
	addq	%rcx, %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
.L359:
	movq	-8(%rbp), %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-40(%rbp), %rax
	pushq	%rax
	movq	$1, %rax
	movq	%rax, %rcx
	popq	%rax
	addq	%rcx, %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	-32(%rbp), %rax
	pushq	%rax
	movq	$1, %rax
	movq	%rax, %rcx
	popq	%rax
	addq	%rcx, %rax
	pushq	%rax
	movq	-40(%rbp), %rax
	pushq	%rax
	movq	-32(%rbp), %rax
	movq	%rax, %rcx
	popq	%rax
	subq	%rcx, %rax
	pushq	%rax
	movq	$1, %rax
	movq	%rax, %rcx
	popq	%rax
	subq	%rcx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	strndup
	addq	$16, %rsp
	jmp	.Lepi_288
.L357:
	movq	-8(%rbp), %rax
	addq	$8, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	xorq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L361
	movq	$0, %rax
	jmp	.Lepi_288
.L361:
	leaq	-64(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	buf_init
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	-64(%rbp), %rax
	pushq	%rax
	movq	-32(%rbp), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	buf_puts
	addq	$16, %rsp
	movq	-8(%rbp), %rax
	addq	$8, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, -72(%rbp)
.L362:
	movq	-72(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L363
	leaq	-64(%rbp), %rax
	addq	$8, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$1, %rax
	movq	%rax, %rcx
	popq	%rax
	addq	%rcx, %rax
	movq	%rax, -80(%rbp)
	leaq	-64(%rbp), %rax
	pushq	%rax
	movq	$32, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	buf_putc
	addq	$16, %rsp
	leaq	-64(%rbp), %rax
	pushq	%rax
	movq	-72(%rbp), %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	buf_puts
	addq	$16, %rsp
	leaq	-40(%rbp), %rax
	pushq	%rax
	leaq	-64(%rbp), %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	movl	$0, %eax
	call	find_close_paren
	addq	$8, %rsp
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	-40(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L366
	leaq	-64(%rbp), %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$1, %rax
	movq	%rax, %rcx
	popq	%rax
	addq	%rcx, %rax
	pushq	%rax
	movq	-40(%rbp), %rax
	pushq	%rax
	leaq	-64(%rbp), %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rcx
	popq	%rax
	subq	%rcx, %rax
	pushq	%rax
	movq	$1, %rax
	movq	%rax, %rcx
	popq	%rax
	subq	%rcx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	strndup
	addq	$16, %rsp
	movq	%rax, -88(%rbp)
.L367:
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	-72(%rbp), %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L368
	movq	-8(%rbp), %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	(%rax), %rdx
	pushq	%rdx
	movq	-8(%rbp), %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	strlen
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, %rcx
	popq	%rax
	addq	%rcx, %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
.L369:
	leaq	-8(%rbp), %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	addq	$8, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	jmp	.L367
.L368:
	movq	-40(%rbp), %rax
	pushq	%rax
	leaq	-64(%rbp), %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rcx
	popq	%rax
	subq	%rcx, %rax
	pushq	%rax
	movq	-80(%rbp), %rax
	movq	%rax, %rcx
	popq	%rax
	subq	%rcx, %rax
	movq	%rax, -96(%rbp)
	movq	-72(%rbp), %rax
	addq	$24, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L371
	movq	-24(%rbp), %rax
	pushq	%rax
	movq	-72(%rbp), %rax
	addq	$24, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-72(%rbp), %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-72(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rcx
	popq	%rax
	subq	%rcx, %rax
	movq	%rax, %rcx
	popq	%rax
	addq	%rcx, %rax
	pushq	%rax
	movq	-96(%rbp), %rax
	movq	%rax, %rcx
	popq	%rax
	addq	%rcx, %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
.L371:
	movq	-72(%rbp), %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	(%rax), %rdx
	pushq	%rdx
	movq	-96(%rbp), %rax
	pushq	%rax
	movq	$1, %rax
	movq	%rax, %rcx
	popq	%rax
	addq	%rcx, %rax
	movq	%rax, %rcx
	popq	%rax
	addq	%rcx, %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	leaq	-64(%rbp), %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	free
	addq	$8, %rsp
	addq	$8, %rsp
	movq	-88(%rbp), %rax
	jmp	.Lepi_288
.L366:
.L364:
	leaq	-72(%rbp), %rax
	pushq	%rax
	movq	-72(%rbp), %rax
	addq	$8, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	jmp	.L362
.L363:
	leaq	-64(%rbp), %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	free
	addq	$8, %rsp
	addq	$8, %rsp
	movq	$0, %rax
	jmp	.Lepi_288
.Lepi_288:
	leave
	ret
	.size	read_macro_arguments, .-read_macro_arguments
	.text
	.type	expand_into, @function
expand_into:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$1312, %rsp
	movq	%rdi, %rax
	movq	%rax, -8(%rbp)
	movq	%rsi, %rax
	movq	%rax, -16(%rbp)
	movq	%rdx, %rax
	movq	%rax, -24(%rbp)
	movq	%rcx, %rax
	movq	%rax, -32(%rbp)
	movq	%r8, %rax
	movq	%rax, -40(%rbp)
	movq	%r9, %rax
	movq	%rax, -48(%rbp)
	movslq	-24(%rbp), %rax
	pushq	%rax
	movq	$0, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setle	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L374
	movq	-16(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	xorq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L374:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L373
	movq	-16(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L376
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	-16(%rbp), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	buf_puts
	addq	$16, %rsp
.L376:
	jmp	.Lepi_290
.L373:
	movq	-16(%rbp), %rax
	movq	%rax, -56(%rbp)
.L377:
	movq	-56(%rbp), %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L378
	movq	-48(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L380
	leaq	g_source_line(%rip), %rax
	pushq	%rax
	movq	-40(%rbp), %rax
	pushq	%rax
	movq	-48(%rbp), %rax
	pushq	%rax
	movq	-56(%rbp), %rax
	pushq	%rax
	movq	-16(%rbp), %rax
	movq	%rax, %rcx
	popq	%rax
	subq	%rcx, %rax
	movq	%rax, %rcx
	popq	%rax
	addq	%rcx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	subq	$8, %rsp
	movl	$0, %eax
	call	expansion_line
	addq	$8, %rsp
	addq	$16, %rsp
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
.L380:
	movq	$0, %rax
	movq	%rax, %rcx
	pushq	%rcx
	movq	-56(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$47, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L383
	movq	$1, %rax
	movq	%rax, %rcx
	pushq	%rcx
	movq	-56(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$47, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L383:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L382
.L384:
	movq	-56(%rbp), %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L386
	movq	-56(%rbp), %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$10, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L386:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L385
	leaq	-56(%rbp), %rax
	movq	%rax, %rcx
	movq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movq	%rdx, (%rax)
	movq	%r8, %rax
	jmp	.L384
.L385:
	jmp	.L377
.L382:
	movq	$0, %rax
	movq	%rax, %rcx
	pushq	%rcx
	movq	-56(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$47, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L389
	movq	$1, %rax
	movq	%rax, %rcx
	pushq	%rcx
	movq	-56(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$42, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L389:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L388
	leaq	-56(%rbp), %rax
	pushq	%rax
	movq	(%rax), %rdx
	pushq	%rdx
	movq	$2, %rax
	movq	%rax, %rcx
	popq	%rax
	addq	%rcx, %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
.L390:
	movq	-56(%rbp), %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L392
	movq	$0, %rax
	movq	%rax, %rcx
	pushq	%rcx
	movq	-56(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$42, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L393
	movq	$1, %rax
	movq	%rax, %rcx
	pushq	%rcx
	movq	-56(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$47, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L393:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	xorq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L392:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L391
	leaq	-56(%rbp), %rax
	movq	%rax, %rcx
	movq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movq	%rdx, (%rax)
	movq	%r8, %rax
	jmp	.L390
.L391:
	movq	$0, %rax
	movq	%rax, %rcx
	pushq	%rcx
	movq	-56(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$42, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L396
	movq	$1, %rax
	movq	%rax, %rcx
	pushq	%rcx
	movq	-56(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$47, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L396:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L395
	leaq	-56(%rbp), %rax
	pushq	%rax
	movq	(%rax), %rdx
	pushq	%rdx
	movq	$2, %rax
	movq	%rax, %rcx
	popq	%rax
	addq	%rcx, %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
.L395:
	jmp	.L377
.L388:
	movq	-56(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	pp_number_end
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, -64(%rbp)
	movq	-64(%rbp), %rax
	pushq	%rax
	movq	-56(%rbp), %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L398
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	-56(%rbp), %rax
	pushq	%rax
	movq	-64(%rbp), %rax
	pushq	%rax
	movq	-56(%rbp), %rax
	movq	%rax, %rcx
	popq	%rax
	subq	%rcx, %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	buf_putn
	addq	$8, %rsp
	addq	$24, %rsp
	leaq	-56(%rbp), %rax
	pushq	%rax
	movq	-64(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	jmp	.L377
.L398:
	movq	-56(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	pp_literal_quote
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, -72(%rbp)
	movq	-72(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L400
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	-56(%rbp), %rax
	pushq	%rax
	movq	-72(%rbp), %rax
	pushq	%rax
	movq	-56(%rbp), %rax
	movq	%rax, %rcx
	popq	%rax
	subq	%rcx, %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	buf_putn
	addq	$8, %rsp
	addq	$24, %rsp
	leaq	-56(%rbp), %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	-72(%rbp), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	subq	$8, %rsp
	movl	$0, %eax
	call	copy_literal
	addq	$8, %rsp
	addq	$16, %rsp
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	jmp	.L377
.L400:
	movq	-56(%rbp), %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movzbq	%dl, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	isalpha
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L403
	movq	-56(%rbp), %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$95, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L403:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L402
	movq	-56(%rbp), %rax
	movq	%rax, -80(%rbp)
.L404:
	movq	-56(%rbp), %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movzbq	%dl, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	isalnum
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L406
	movq	-56(%rbp), %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$95, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L406:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L405
	leaq	-56(%rbp), %rax
	movq	%rax, %rcx
	movq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movq	%rdx, (%rax)
	movq	%r8, %rax
	jmp	.L404
.L405:
	movq	-56(%rbp), %rax
	pushq	%rax
	movq	-80(%rbp), %rax
	movq	%rax, %rcx
	popq	%rax
	subq	%rcx, %rax
	movq	%rax, -88(%rbp)
	movq	-88(%rbp), %rax
	pushq	%rax
	movq	$8, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L409
	movq	-80(%rbp), %rax
	pushq	%rax
	leaq	.LC41(%rip), %rax
	pushq	%rax
	movq	$8, %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	memcmp
	addq	$8, %rsp
	addq	$24, %rsp
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$0, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L409:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L408
	leaq	-120(%rbp), %rax
	pushq	%rax
	movq	$32, %rax
	pushq	%rax
	leaq	.LC49(%rip), %rax
	pushq	%rax
	movq	g_source_line(%rip), %rax
	pushq	%rax
	movq	24(%rsp), %rdi
	movq	16(%rsp), %rsi
	movq	8(%rsp), %rdx
	movq	0(%rsp), %rcx
	movl	$0, %eax
	call	snprintf
	addq	$32, %rsp
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	-8(%rbp), %rax
	pushq	%rax
	leaq	-120(%rbp), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	buf_puts
	addq	$16, %rsp
	jmp	.L377
.L408:
	movq	-88(%rbp), %rax
	pushq	%rax
	movq	$8, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L412
	movq	-80(%rbp), %rax
	pushq	%rax
	leaq	.LC42(%rip), %rax
	pushq	%rax
	movq	$8, %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	memcmp
	addq	$8, %rsp
	addq	$24, %rsp
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$0, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L412:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L411
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	g_source_file(%rip), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	buf_puts
	addq	$16, %rsp
	jmp	.L377
.L411:
	movq	-80(%rbp), %rax
	pushq	%rax
	movq	-88(%rbp), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	macro_lookup
	addq	$16, %rsp
	movq	%rax, -128(%rbp)
	movq	-128(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L415
	movq	-128(%rbp), %rax
	addq	$257, %rax
	movzbl	(%rax), %edx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	xorq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L415:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L414
	movq	g_source_line(%rip), %rax
	movq	%rax, -136(%rbp)
	movq	$0, -168(%rbp)
	movq	$0, -160(%rbp)
	movq	$0, -152(%rbp)
	movq	$0, -144(%rbp)
	leaq	-56(%rbp), %rax
	movq	%rax, %rdx
	leaq	-168(%rbp), %rax
	movq	%rdx, (%rax)
	movq	-32(%rbp), %rax
	movq	%rax, %rdx
	leaq	-160(%rbp), %rax
	movq	%rdx, (%rax)
	movq	-16(%rbp), %rax
	movq	%rax, %rdx
	leaq	-152(%rbp), %rax
	movq	%rdx, (%rax)
	movq	-48(%rbp), %rax
	movq	%rax, %rdx
	leaq	-144(%rbp), %rax
	movq	%rdx, (%rax)
	movq	-128(%rbp), %rax
	addq	$256, %rax
	movzbl	(%rax), %edx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L416
	movq	$0, %rax
	movq	%rax, -176(%rbp)
	movq	$0, %rax
	movq	%rax, -184(%rbp)
	leaq	-168(%rbp), %rax
	pushq	%rax
	leaq	-176(%rbp), %rax
	pushq	%rax
	leaq	-184(%rbp), %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	read_macro_arguments
	addq	$8, %rsp
	addq	$24, %rsp
	movq	%rax, -192(%rbp)
	movq	-192(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	xorq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L419
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	-80(%rbp), %rax
	pushq	%rax
	movq	-88(%rbp), %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	buf_putn
	addq	$8, %rsp
	addq	$24, %rsp
	jmp	.L377
.L419:
	movq	$0, -448(%rbp)
	movq	$0, -440(%rbp)
	movq	$0, -432(%rbp)
	movq	$0, -424(%rbp)
	movq	$0, -416(%rbp)
	movq	$0, -408(%rbp)
	movq	$0, -400(%rbp)
	movq	$0, -392(%rbp)
	movq	$0, -384(%rbp)
	movq	$0, -376(%rbp)
	movq	$0, -368(%rbp)
	movq	$0, -360(%rbp)
	movq	$0, -352(%rbp)
	movq	$0, -344(%rbp)
	movq	$0, -336(%rbp)
	movq	$0, -328(%rbp)
	movq	$0, -320(%rbp)
	movq	$0, -312(%rbp)
	movq	$0, -304(%rbp)
	movq	$0, -296(%rbp)
	movq	$0, -288(%rbp)
	movq	$0, -280(%rbp)
	movq	$0, -272(%rbp)
	movq	$0, -264(%rbp)
	movq	$0, -256(%rbp)
	movq	$0, -248(%rbp)
	movq	$0, -240(%rbp)
	movq	$0, -232(%rbp)
	movq	$0, -224(%rbp)
	movq	$0, -216(%rbp)
	movq	$0, -208(%rbp)
	movq	$0, -200(%rbp)
	movq	$0, %rax
	movq	%rax, %rdx
	leaq	-448(%rbp), %rax
	movq	%rdx, (%rax)
	movq	$0, -704(%rbp)
	movq	$0, -696(%rbp)
	movq	$0, -688(%rbp)
	movq	$0, -680(%rbp)
	movq	$0, -672(%rbp)
	movq	$0, -664(%rbp)
	movq	$0, -656(%rbp)
	movq	$0, -648(%rbp)
	movq	$0, -640(%rbp)
	movq	$0, -632(%rbp)
	movq	$0, -624(%rbp)
	movq	$0, -616(%rbp)
	movq	$0, -608(%rbp)
	movq	$0, -600(%rbp)
	movq	$0, -592(%rbp)
	movq	$0, -584(%rbp)
	movq	$0, -576(%rbp)
	movq	$0, -568(%rbp)
	movq	$0, -560(%rbp)
	movq	$0, -552(%rbp)
	movq	$0, -544(%rbp)
	movq	$0, -536(%rbp)
	movq	$0, -528(%rbp)
	movq	$0, -520(%rbp)
	movq	$0, -512(%rbp)
	movq	$0, -504(%rbp)
	movq	$0, -496(%rbp)
	movq	$0, -488(%rbp)
	movq	$0, -480(%rbp)
	movq	$0, -472(%rbp)
	movq	$0, -464(%rbp)
	movq	$0, -456(%rbp)
	movq	$0, %rax
	movq	%rax, %rdx
	leaq	-704(%rbp), %rax
	movq	%rdx, (%rax)
	movq	$0, -960(%rbp)
	movq	$0, -952(%rbp)
	movq	$0, -944(%rbp)
	movq	$0, -936(%rbp)
	movq	$0, -928(%rbp)
	movq	$0, -920(%rbp)
	movq	$0, -912(%rbp)
	movq	$0, -904(%rbp)
	movq	$0, -896(%rbp)
	movq	$0, -888(%rbp)
	movq	$0, -880(%rbp)
	movq	$0, -872(%rbp)
	movq	$0, -864(%rbp)
	movq	$0, -856(%rbp)
	movq	$0, -848(%rbp)
	movq	$0, -840(%rbp)
	movq	$0, -832(%rbp)
	movq	$0, -824(%rbp)
	movq	$0, -816(%rbp)
	movq	$0, -808(%rbp)
	movq	$0, -800(%rbp)
	movq	$0, -792(%rbp)
	movq	$0, -784(%rbp)
	movq	$0, -776(%rbp)
	movq	$0, -768(%rbp)
	movq	$0, -760(%rbp)
	movq	$0, -752(%rbp)
	movq	$0, -744(%rbp)
	movq	$0, -736(%rbp)
	movq	$0, -728(%rbp)
	movq	$0, -720(%rbp)
	movq	$0, -712(%rbp)
	movq	$0, %rax
	movq	%rax, %rdx
	leaq	-960(%rbp), %rax
	movq	%rdx, (%rax)
	movq	$0, -1216(%rbp)
	movq	$0, -1208(%rbp)
	movq	$0, -1200(%rbp)
	movq	$0, -1192(%rbp)
	movq	$0, -1184(%rbp)
	movq	$0, -1176(%rbp)
	movq	$0, -1168(%rbp)
	movq	$0, -1160(%rbp)
	movq	$0, -1152(%rbp)
	movq	$0, -1144(%rbp)
	movq	$0, -1136(%rbp)
	movq	$0, -1128(%rbp)
	movq	$0, -1120(%rbp)
	movq	$0, -1112(%rbp)
	movq	$0, -1104(%rbp)
	movq	$0, -1096(%rbp)
	movq	$0, -1088(%rbp)
	movq	$0, -1080(%rbp)
	movq	$0, -1072(%rbp)
	movq	$0, -1064(%rbp)
	movq	$0, -1056(%rbp)
	movq	$0, -1048(%rbp)
	movq	$0, -1040(%rbp)
	movq	$0, -1032(%rbp)
	movq	$0, -1024(%rbp)
	movq	$0, -1016(%rbp)
	movq	$0, -1008(%rbp)
	movq	$0, -1000(%rbp)
	movq	$0, -992(%rbp)
	movq	$0, -984(%rbp)
	movq	$0, -976(%rbp)
	movq	$0, -968(%rbp)
	movq	$0, %rax
	movq	%rax, %rdx
	leaq	-1216(%rbp), %rax
	movq	%rdx, (%rax)
	movq	-192(%rbp), %rax
	pushq	%rax
	leaq	-448(%rbp), %rax
	pushq	%rax
	movq	$32, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	leaq	-1216(%rbp), %rax
	pushq	%rax
	movq	24(%rsp), %rdi
	movq	16(%rsp), %rsi
	movq	8(%rsp), %rdx
	movq	0(%rsp), %rcx
	movl	$0, %eax
	call	split_top_level
	addq	$32, %rsp
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -1224(%rbp)
	movq	-128(%rbp), %rax
	addq	$264, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L420
	movq	-128(%rbp), %rax
	addq	$264, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	leaq	-960(%rbp), %rax
	pushq	%rax
	movq	$32, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$0, %rax
	pushq	%rax
	movq	24(%rsp), %rdi
	movq	16(%rsp), %rsi
	movq	8(%rsp), %rdx
	movq	0(%rsp), %rcx
	movl	$0, %eax
	call	split_top_level
	addq	$32, %rsp
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	jmp	.L421
.L420:
	movq	$0, %rax
.L421:
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -1232(%rbp)
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -1240(%rbp)
.L422:
	movslq	-1240(%rbp), %rax
	pushq	%rax
	movslq	-1224(%rbp), %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setl	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L423
	leaq	-1264(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	buf_init
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	g_source_line(%rip), %rax
	pushq	%rax
	movq	-136(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	-176(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L425
	movq	-176(%rbp), %rax
	pushq	%rax
	movslq	-1240(%rbp), %rax
	movq	%rax, %rcx
	imulq	$8, %rcx, %rcx
	pushq	%rcx
	leaq	-1216(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rcx
	popq	%rax
	addq	%rcx, %rax
	jmp	.L426
.L425:
	movq	$0, %rax
.L426:
	movq	%rax, -1272(%rbp)
	leaq	-1264(%rbp), %rax
	pushq	%rax
	movslq	-1240(%rbp), %rax
	movq	%rax, %rcx
	imulq	$8, %rcx, %rcx
	pushq	%rcx
	leaq	-448(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movslq	-24(%rbp), %rax
	pushq	%rax
	movq	$1, %rax
	movq	%rax, %rcx
	popq	%rax
	subq	%rcx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$0, %rax
	pushq	%rax
	movq	-40(%rbp), %rax
	pushq	%rax
	movq	-1272(%rbp), %rax
	pushq	%rax
	movq	40(%rsp), %rdi
	movq	32(%rsp), %rsi
	movq	24(%rsp), %rdx
	movq	16(%rsp), %rcx
	movq	8(%rsp), %r8
	movq	0(%rsp), %r9
	movl	$0, %eax
	call	expand_into
	addq	$48, %rsp
	movslq	-1240(%rbp), %rax
	movq	%rax, %rcx
	imulq	$8, %rcx, %rcx
	pushq	%rcx
	leaq	-704(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	pushq	%rax
	leaq	-1264(%rbp), %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L427
	leaq	-1264(%rbp), %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	jmp	.L428
.L427:
	leaq	.LC46(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	movl	$0, %eax
	call	strdup
	addq	$8, %rsp
.L428:
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
.L424:
	leaq	-1240(%rbp), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
	jmp	.L422
.L423:
	leaq	-1296(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	buf_init
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	-1296(%rbp), %rax
	pushq	%rax
	movq	-128(%rbp), %rax
	addq	$272, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	leaq	-960(%rbp), %rax
	pushq	%rax
	movslq	-1232(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	leaq	-448(%rbp), %rax
	pushq	%rax
	leaq	-704(%rbp), %rax
	pushq	%rax
	movslq	-1224(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	48(%rsp), %rdi
	movq	40(%rsp), %rsi
	movq	32(%rsp), %rdx
	movq	24(%rsp), %rcx
	movq	16(%rsp), %r8
	movq	8(%rsp), %r9
	subq	$8, %rsp
	movq	8(%rsp), %rax
	movq	%rax, 0(%rsp)
	movl	$0, %eax
	call	substitute_args
	addq	$8, %rsp
	addq	$56, %rsp
	leaq	g_source_line(%rip), %rax
	pushq	%rax
	movq	-184(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L429
	movq	-40(%rbp), %rax
	pushq	%rax
	movq	-184(%rbp), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	subq	$8, %rsp
	movl	$0, %eax
	call	expansion_line
	addq	$8, %rsp
	addq	$16, %rsp
	jmp	.L430
.L429:
	movq	-136(%rbp), %rax
.L430:
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	-128(%rbp), %rax
	addq	$257, %rax
	pushq	%rax
	movq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, %rdx
	popq	%rax
	movb	%dl, (%rax)
	movq	%rdx, %rax
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	$32, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	buf_putc
	addq	$16, %rsp
	movq	-8(%rbp), %rax
	pushq	%rax
	leaq	-1296(%rbp), %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movslq	-24(%rbp), %rax
	pushq	%rax
	movq	$1, %rax
	movq	%rax, %rcx
	popq	%rax
	subq	%rcx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	leaq	-168(%rbp), %rax
	pushq	%rax
	movq	-40(%rbp), %rax
	pushq	%rax
	movq	$0, %rax
	pushq	%rax
	movq	40(%rsp), %rdi
	movq	32(%rsp), %rsi
	movq	24(%rsp), %rdx
	movq	16(%rsp), %rcx
	movq	8(%rsp), %r8
	movq	0(%rsp), %r9
	movl	$0, %eax
	call	expand_into
	addq	$48, %rsp
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	$32, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	buf_putc
	addq	$16, %rsp
	movq	-128(%rbp), %rax
	addq	$257, %rax
	pushq	%rax
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, %rdx
	popq	%rax
	movb	%dl, (%rax)
	movq	%rdx, %rax
	leaq	-1296(%rbp), %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	free
	addq	$8, %rsp
	addq	$8, %rsp
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -1304(%rbp)
.L431:
	movslq	-1304(%rbp), %rax
	pushq	%rax
	movslq	-1224(%rbp), %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setl	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L432
	movslq	-1304(%rbp), %rax
	movq	%rax, %rcx
	imulq	$8, %rcx, %rcx
	pushq	%rcx
	leaq	-448(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	free
	addq	$8, %rsp
	addq	$8, %rsp
	movslq	-1304(%rbp), %rax
	movq	%rax, %rcx
	imulq	$8, %rcx, %rcx
	pushq	%rcx
	leaq	-704(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	free
	addq	$8, %rsp
	addq	$8, %rsp
.L433:
	leaq	-1304(%rbp), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
	jmp	.L431
.L432:
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -1312(%rbp)
.L434:
	movslq	-1312(%rbp), %rax
	pushq	%rax
	movslq	-1232(%rbp), %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setl	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L435
	movslq	-1312(%rbp), %rax
	movq	%rax, %rcx
	imulq	$8, %rcx, %rcx
	pushq	%rcx
	leaq	-960(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	free
	addq	$8, %rsp
	addq	$8, %rsp
.L436:
	leaq	-1312(%rbp), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
	jmp	.L434
.L435:
	movq	-192(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	free
	addq	$8, %rsp
	addq	$8, %rsp
	jmp	.L417
.L416:
	movq	-128(%rbp), %rax
	addq	$257, %rax
	pushq	%rax
	movq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, %rdx
	popq	%rax
	movb	%dl, (%rax)
	movq	%rdx, %rax
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	$32, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	buf_putc
	addq	$16, %rsp
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	-128(%rbp), %rax
	addq	$272, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movslq	-24(%rbp), %rax
	pushq	%rax
	movq	$1, %rax
	movq	%rax, %rcx
	popq	%rax
	subq	%rcx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	leaq	-168(%rbp), %rax
	pushq	%rax
	movq	-40(%rbp), %rax
	pushq	%rax
	movq	$0, %rax
	pushq	%rax
	movq	40(%rsp), %rdi
	movq	32(%rsp), %rsi
	movq	24(%rsp), %rdx
	movq	16(%rsp), %rcx
	movq	8(%rsp), %r8
	movq	0(%rsp), %r9
	movl	$0, %eax
	call	expand_into
	addq	$48, %rsp
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	$32, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	buf_putc
	addq	$16, %rsp
	movq	-128(%rbp), %rax
	addq	$257, %rax
	pushq	%rax
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, %rdx
	popq	%rax
	movb	%dl, (%rax)
	movq	%rdx, %rax
.L417:
	leaq	g_source_line(%rip), %rax
	pushq	%rax
	movq	-48(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L437
	movq	-40(%rbp), %rax
	pushq	%rax
	movq	-48(%rbp), %rax
	pushq	%rax
	movq	-56(%rbp), %rax
	pushq	%rax
	movq	-16(%rbp), %rax
	movq	%rax, %rcx
	popq	%rax
	subq	%rcx, %rax
	movq	%rax, %rcx
	popq	%rax
	addq	%rcx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	subq	$8, %rsp
	movl	$0, %eax
	call	expansion_line
	addq	$8, %rsp
	addq	$16, %rsp
	jmp	.L438
.L437:
	movq	-136(%rbp), %rax
.L438:
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	jmp	.L377
.L414:
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	-80(%rbp), %rax
	pushq	%rax
	movq	-88(%rbp), %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	buf_putn
	addq	$8, %rsp
	addq	$24, %rsp
	jmp	.L377
.L402:
	movq	-8(%rbp), %rax
	pushq	%rax
	leaq	-56(%rbp), %rax
	movq	%rax, %rcx
	movq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movq	%rdx, (%rax)
	movq	%r8, %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	buf_putc
	addq	$16, %rsp
	jmp	.L377
.L378:
.Lepi_290:
	leave
	ret
	.size	expand_into, .-expand_into
	.text
	.type	expand_string, @function
expand_string:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$48, %rsp
	movq	%rdi, %rax
	movq	%rax, -8(%rbp)
	movq	%rsi, %rax
	movq	%rax, -16(%rbp)
	leaq	-40(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	buf_init
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	-40(%rbp), %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	pushq	%rax
	movslq	-16(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$0, %rax
	pushq	%rax
	movq	$0, %rax
	pushq	%rax
	movq	$0, %rax
	pushq	%rax
	movq	40(%rsp), %rdi
	movq	32(%rsp), %rsi
	movq	24(%rsp), %rdx
	movq	16(%rsp), %rcx
	movq	8(%rsp), %r8
	movq	0(%rsp), %r9
	movl	$0, %eax
	call	expand_into
	addq	$48, %rsp
	leaq	-40(%rbp), %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L439
	leaq	-40(%rbp), %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	jmp	.L440
.L439:
	leaq	.LC46(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	strdup
	addq	$8, %rsp
	addq	$8, %rsp
.L440:
	jmp	.Lepi_291
.Lepi_291:
	leave
	ret
	.size	expand_string, .-expand_string
	.text
	.type	e_tokenize, @function
e_tokenize:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$672, %rsp
	movq	%rdi, %rax
	movq	%rax, -8(%rbp)
	movq	%rsi, %rax
	movq	%rax, -16(%rbp)
	movq	%rdx, %rax
	movq	%rax, -24(%rbp)
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -32(%rbp)
	movq	-8(%rbp), %rax
	movq	%rax, -40(%rbp)
.L441:
	movq	-40(%rbp), %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L443
	movslq	-32(%rbp), %rax
	pushq	%rax
	movslq	-24(%rbp), %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setl	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L443:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L442
	movq	-40(%rbp), %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$32, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L448
	movq	-40(%rbp), %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$9, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L448:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L447
	movq	-40(%rbp), %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$13, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L447:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L446
	movq	-40(%rbp), %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$10, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L446:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L445
	leaq	-40(%rbp), %rax
	movq	%rax, %rcx
	movq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movq	%rdx, (%rax)
	movq	%r8, %rax
	jmp	.L441
.L445:
	movq	-40(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	pp_number_end
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, -48(%rbp)
	movq	-48(%rbp), %rax
	pushq	%rax
	movq	-40(%rbp), %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L450
	movq	-48(%rbp), %rax
	pushq	%rax
	movq	-40(%rbp), %rax
	movq	%rax, %rcx
	popq	%rax
	subq	%rcx, %rax
	movq	%rax, -56(%rbp)
	movq	-56(%rbp), %rax
	pushq	%rax
	movq	$64, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setae	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L452
	movq	$1, %rax
	negq	%rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	jmp	.Lepi_292
.L452:
	movslq	-32(%rbp), %rax
	movq	%rax, %rcx
	imulq	$72, %rcx, %rcx
	pushq	%rcx
	movq	-16(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	pushq	%rax
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	movslq	-32(%rbp), %rax
	movq	%rax, %rcx
	imulq	$72, %rcx, %rcx
	pushq	%rcx
	movq	-16(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	addq	$4, %rax
	pushq	%rax
	movq	-40(%rbp), %rax
	pushq	%rax
	movq	-56(%rbp), %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	memcpy
	addq	$8, %rsp
	addq	$24, %rsp
	movq	-56(%rbp), %rax
	movq	%rax, %rcx
	pushq	%rcx
	movslq	-32(%rbp), %rax
	movq	%rax, %rcx
	imulq	$72, %rcx, %rcx
	pushq	%rcx
	movq	-16(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	addq	$4, %rax
	popq	%rcx
	addq	%rcx, %rax
	pushq	%rax
	movq	$0, %rax
	movq	%rax, %rdx
	movsbq	%dl, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movb	%dl, (%rax)
	movq	%rdx, %rax
	leaq	-32(%rbp), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
	movq	%rax, %rcx
	imulq	$72, %rcx, %rcx
	pushq	%rcx
	movq	-16(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	addq	$68, %rax
	pushq	%rax
	movq	-56(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	leaq	-40(%rbp), %rax
	pushq	%rax
	movq	-48(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	jmp	.L441
.L450:
	movq	-40(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	pp_literal_quote
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, -64(%rbp)
	movq	-64(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L455
	movq	-64(%rbp), %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$39, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L455:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L454
	leaq	-88(%rbp), %rax
	pushq	%rax
	movq	-40(%rbp), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	lex_init
	addq	$16, %rsp
	subq	$544, %rsp
	leaq	-88(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	leaq	16(%rsp), %r10
	movl	$0, %eax
	call	lex_next
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rsp, %rax
	addq	$544, %rsp
	movq	0(%rax), %rdx
	movq	%rdx, -632(%rbp)
	movq	8(%rax), %rdx
	movq	%rdx, -624(%rbp)
	movq	16(%rax), %rdx
	movq	%rdx, -616(%rbp)
	movq	24(%rax), %rdx
	movq	%rdx, -608(%rbp)
	movq	32(%rax), %rdx
	movq	%rdx, -600(%rbp)
	movq	40(%rax), %rdx
	movq	%rdx, -592(%rbp)
	movq	48(%rax), %rdx
	movq	%rdx, -584(%rbp)
	movq	56(%rax), %rdx
	movq	%rdx, -576(%rbp)
	movq	64(%rax), %rdx
	movq	%rdx, -568(%rbp)
	movq	72(%rax), %rdx
	movq	%rdx, -560(%rbp)
	movq	80(%rax), %rdx
	movq	%rdx, -552(%rbp)
	movq	88(%rax), %rdx
	movq	%rdx, -544(%rbp)
	movq	96(%rax), %rdx
	movq	%rdx, -536(%rbp)
	movq	104(%rax), %rdx
	movq	%rdx, -528(%rbp)
	movq	112(%rax), %rdx
	movq	%rdx, -520(%rbp)
	movq	120(%rax), %rdx
	movq	%rdx, -512(%rbp)
	movq	128(%rax), %rdx
	movq	%rdx, -504(%rbp)
	movq	136(%rax), %rdx
	movq	%rdx, -496(%rbp)
	movq	144(%rax), %rdx
	movq	%rdx, -488(%rbp)
	movq	152(%rax), %rdx
	movq	%rdx, -480(%rbp)
	movq	160(%rax), %rdx
	movq	%rdx, -472(%rbp)
	movq	168(%rax), %rdx
	movq	%rdx, -464(%rbp)
	movq	176(%rax), %rdx
	movq	%rdx, -456(%rbp)
	movq	184(%rax), %rdx
	movq	%rdx, -448(%rbp)
	movq	192(%rax), %rdx
	movq	%rdx, -440(%rbp)
	movq	200(%rax), %rdx
	movq	%rdx, -432(%rbp)
	movq	208(%rax), %rdx
	movq	%rdx, -424(%rbp)
	movq	216(%rax), %rdx
	movq	%rdx, -416(%rbp)
	movq	224(%rax), %rdx
	movq	%rdx, -408(%rbp)
	movq	232(%rax), %rdx
	movq	%rdx, -400(%rbp)
	movq	240(%rax), %rdx
	movq	%rdx, -392(%rbp)
	movq	248(%rax), %rdx
	movq	%rdx, -384(%rbp)
	movq	256(%rax), %rdx
	movq	%rdx, -376(%rbp)
	movq	264(%rax), %rdx
	movq	%rdx, -368(%rbp)
	movq	272(%rax), %rdx
	movq	%rdx, -360(%rbp)
	movq	280(%rax), %rdx
	movq	%rdx, -352(%rbp)
	movq	288(%rax), %rdx
	movq	%rdx, -344(%rbp)
	movq	296(%rax), %rdx
	movq	%rdx, -336(%rbp)
	movq	304(%rax), %rdx
	movq	%rdx, -328(%rbp)
	movq	312(%rax), %rdx
	movq	%rdx, -320(%rbp)
	movq	320(%rax), %rdx
	movq	%rdx, -312(%rbp)
	movq	328(%rax), %rdx
	movq	%rdx, -304(%rbp)
	movq	336(%rax), %rdx
	movq	%rdx, -296(%rbp)
	movq	344(%rax), %rdx
	movq	%rdx, -288(%rbp)
	movq	352(%rax), %rdx
	movq	%rdx, -280(%rbp)
	movq	360(%rax), %rdx
	movq	%rdx, -272(%rbp)
	movq	368(%rax), %rdx
	movq	%rdx, -264(%rbp)
	movq	376(%rax), %rdx
	movq	%rdx, -256(%rbp)
	movq	384(%rax), %rdx
	movq	%rdx, -248(%rbp)
	movq	392(%rax), %rdx
	movq	%rdx, -240(%rbp)
	movq	400(%rax), %rdx
	movq	%rdx, -232(%rbp)
	movq	408(%rax), %rdx
	movq	%rdx, -224(%rbp)
	movq	416(%rax), %rdx
	movq	%rdx, -216(%rbp)
	movq	424(%rax), %rdx
	movq	%rdx, -208(%rbp)
	movq	432(%rax), %rdx
	movq	%rdx, -200(%rbp)
	movq	440(%rax), %rdx
	movq	%rdx, -192(%rbp)
	movq	448(%rax), %rdx
	movq	%rdx, -184(%rbp)
	movq	456(%rax), %rdx
	movq	%rdx, -176(%rbp)
	movq	464(%rax), %rdx
	movq	%rdx, -168(%rbp)
	movq	472(%rax), %rdx
	movq	%rdx, -160(%rbp)
	movq	480(%rax), %rdx
	movq	%rdx, -152(%rbp)
	movq	488(%rax), %rdx
	movq	%rdx, -144(%rbp)
	movq	496(%rax), %rdx
	movq	%rdx, -136(%rbp)
	movq	504(%rax), %rdx
	movq	%rdx, -128(%rbp)
	movq	512(%rax), %rdx
	movq	%rdx, -120(%rbp)
	movq	520(%rax), %rdx
	movq	%rdx, -112(%rbp)
	movq	528(%rax), %rdx
	movq	%rdx, -104(%rbp)
	movq	536(%rax), %rdx
	movq	%rdx, -96(%rbp)
	leaq	-632(%rbp), %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$4, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L458
	leaq	-632(%rbp), %rax
	addq	$24, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$64, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setge	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L458:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L457
	movq	$1, %rax
	negq	%rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	jmp	.Lepi_292
.L457:
	movslq	-32(%rbp), %rax
	movq	%rax, %rcx
	imulq	$72, %rcx, %rcx
	pushq	%rcx
	movq	-16(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	pushq	%rax
	movq	$1, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	movslq	-32(%rbp), %rax
	movq	%rax, %rcx
	imulq	$72, %rcx, %rcx
	pushq	%rcx
	movq	-16(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	addq	$4, %rax
	pushq	%rax
	movq	-40(%rbp), %rax
	pushq	%rax
	leaq	-632(%rbp), %rax
	addq	$24, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	memcpy
	addq	$8, %rsp
	addq	$24, %rsp
	leaq	-632(%rbp), %rax
	addq	$24, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rcx
	pushq	%rcx
	movslq	-32(%rbp), %rax
	movq	%rax, %rcx
	imulq	$72, %rcx, %rcx
	pushq	%rcx
	movq	-16(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	addq	$4, %rax
	popq	%rcx
	addq	%rcx, %rax
	pushq	%rax
	movq	$0, %rax
	movq	%rax, %rdx
	movsbq	%dl, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movb	%dl, (%rax)
	movq	%rdx, %rax
	leaq	-32(%rbp), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
	movq	%rax, %rcx
	imulq	$72, %rcx, %rcx
	pushq	%rcx
	movq	-16(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	addq	$68, %rax
	pushq	%rax
	leaq	-632(%rbp), %rax
	addq	$24, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	leaq	-40(%rbp), %rax
	pushq	%rax
	movq	(%rax), %rdx
	pushq	%rdx
	leaq	-632(%rbp), %rax
	addq	$24, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rcx
	popq	%rax
	addq	%rcx, %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	jmp	.L441
.L454:
	movq	-40(%rbp), %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movzbq	%dl, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	isalpha
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L461
	movq	-40(%rbp), %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$95, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L461:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L460
	movq	-40(%rbp), %rax
	movq	%rax, -640(%rbp)
.L462:
	movq	-40(%rbp), %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movzbq	%dl, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	isalnum
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L464
	movq	-40(%rbp), %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$95, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L464:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L463
	leaq	-40(%rbp), %rax
	movq	%rax, %rcx
	movq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movq	%rdx, (%rax)
	movq	%r8, %rax
	jmp	.L462
.L463:
	movq	-40(%rbp), %rax
	pushq	%rax
	movq	-640(%rbp), %rax
	movq	%rax, %rcx
	popq	%rax
	subq	%rcx, %rax
	movq	%rax, -648(%rbp)
	movq	-648(%rbp), %rax
	pushq	%rax
	movq	$64, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setae	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L466
	movq	$1, %rax
	negq	%rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	jmp	.Lepi_292
.L466:
	movslq	-32(%rbp), %rax
	movq	%rax, %rcx
	imulq	$72, %rcx, %rcx
	pushq	%rcx
	movq	-16(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	pushq	%rax
	movq	$2, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	movslq	-32(%rbp), %rax
	movq	%rax, %rcx
	imulq	$72, %rcx, %rcx
	pushq	%rcx
	movq	-16(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	addq	$4, %rax
	pushq	%rax
	movq	-640(%rbp), %rax
	pushq	%rax
	movq	-648(%rbp), %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	memcpy
	addq	$8, %rsp
	addq	$24, %rsp
	movq	-648(%rbp), %rax
	movq	%rax, %rcx
	pushq	%rcx
	movslq	-32(%rbp), %rax
	movq	%rax, %rcx
	imulq	$72, %rcx, %rcx
	pushq	%rcx
	movq	-16(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	addq	$4, %rax
	popq	%rcx
	addq	%rcx, %rax
	pushq	%rax
	movq	$0, %rax
	movq	%rax, %rdx
	movsbq	%dl, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movb	%dl, (%rax)
	movq	%rdx, %rax
	movslq	-32(%rbp), %rax
	movq	%rax, %rcx
	imulq	$72, %rcx, %rcx
	pushq	%rcx
	movq	-16(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	addq	$68, %rax
	pushq	%rax
	movq	-648(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	leaq	-32(%rbp), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
	jmp	.L441
.L460:
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, -656(%rbp)
	movq	$0, %rax
	movq	%rax, -664(%rbp)
.L467:
	movq	-664(%rbp), %rax
	pushq	%rax
	movq	$272, %rax
	pushq	%rax
	movq	$8, %rax
	movq	%rax, %rcx
	popq	%rax
	xorl	%edx, %edx
	divq	%rcx
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setb	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L468
	movq	-664(%rbp), %rax
	movq	%rax, %rcx
	imulq	$8, %rcx, %rcx
	pushq	%rcx
	leaq	k_punct(%rip), %rax
	popq	%rcx
	addq	%rcx, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	strlen
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, -672(%rbp)
	movq	-40(%rbp), %rax
	pushq	%rax
	movq	-664(%rbp), %rax
	movq	%rax, %rcx
	imulq	$8, %rcx, %rcx
	pushq	%rcx
	leaq	k_punct(%rip), %rax
	popq	%rcx
	addq	%rcx, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-672(%rbp), %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	strncmp
	addq	$8, %rsp
	addq	$24, %rsp
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$0, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L471
	movslq	-32(%rbp), %rax
	movq	%rax, %rcx
	imulq	$72, %rcx, %rcx
	pushq	%rcx
	movq	-16(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	pushq	%rax
	movq	$3, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	movslq	-32(%rbp), %rax
	movq	%rax, %rcx
	imulq	$72, %rcx, %rcx
	pushq	%rcx
	movq	-16(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	addq	$4, %rax
	pushq	%rax
	movq	-664(%rbp), %rax
	movq	%rax, %rcx
	imulq	$8, %rcx, %rcx
	pushq	%rcx
	leaq	k_punct(%rip), %rax
	popq	%rcx
	addq	%rcx, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-672(%rbp), %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	memcpy
	addq	$8, %rsp
	addq	$24, %rsp
	movslq	-32(%rbp), %rax
	movq	%rax, %rcx
	imulq	$72, %rcx, %rcx
	pushq	%rcx
	movq	-16(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	addq	$68, %rax
	pushq	%rax
	movq	-672(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	leaq	-40(%rbp), %rax
	pushq	%rax
	movq	(%rax), %rdx
	pushq	%rdx
	movq	-672(%rbp), %rax
	movq	%rax, %rcx
	popq	%rax
	addq	%rcx, %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	leaq	-32(%rbp), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
	leaq	-656(%rbp), %rax
	pushq	%rax
	movq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, %rdx
	popq	%rax
	movb	%dl, (%rax)
	movq	%rdx, %rax
	jmp	.L468
.L471:
.L469:
	leaq	-664(%rbp), %rax
	movq	%rax, %rcx
	movq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movq	%rdx, (%rax)
	movq	%r8, %rax
	jmp	.L467
.L468:
	movzbl	-656(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L473
	jmp	.L441
.L473:
	movq	$1, %rax
	negq	%rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	jmp	.Lepi_292
	jmp	.L441
.L442:
	movq	-40(%rbp), %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L474
	movq	$1, %rax
	negq	%rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	jmp	.L475
.L474:
	movslq	-32(%rbp), %rax
.L475:
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	jmp	.Lepi_292
.Lepi_292:
	leave
	ret
	.size	e_tokenize, .-e_tokenize
	.text
	.type	ecur, @function
ecur:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$16, %rsp
	movq	%rdi, %rax
	movq	%rax, -8(%rbp)
	movq	-8(%rbp), %rax
	addq	$12, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	addq	$8, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setl	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L476
	movq	-8(%rbp), %rax
	addq	$12, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rcx
	imulq	$72, %rcx, %rcx
	pushq	%rcx
	movq	-8(%rbp), %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	popq	%rcx
	addq	%rcx, %rax
	jmp	.L477
.L476:
	movq	$0, %rax
.L477:
	jmp	.Lepi_293
.Lepi_293:
	leave
	ret
	.size	ecur, .-ecur
	.text
	.type	epick, @function
epick:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$16, %rsp
	movq	%rdi, %rax
	movq	%rax, -8(%rbp)
	movq	-8(%rbp), %rax
	addq	$12, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	addq	$8, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setl	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L478
	movq	-8(%rbp), %rax
	addq	$12, %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
	movq	%rax, %rcx
	imulq	$72, %rcx, %rcx
	pushq	%rcx
	movq	-8(%rbp), %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	popq	%rcx
	addq	%rcx, %rax
	jmp	.L479
.L478:
	movq	$0, %rax
.L479:
	jmp	.Lepi_294
.Lepi_294:
	leave
	ret
	.size	epick, .-epick
	.text
	.type	echeck_punct, @function
echeck_punct:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$32, %rsp
	movq	%rdi, %rax
	movq	%rax, -8(%rbp)
	movq	%rsi, %rax
	movq	%rax, -16(%rbp)
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	ecur
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, -24(%rbp)
	movq	-24(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	xorq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L482
	movq	-24(%rbp), %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$3, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L482:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L481
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_295
.L481:
	movq	-16(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	strlen
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, -32(%rbp)
	movq	-24(%rbp), %rax
	addq	$68, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-32(%rbp), %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L483
	movq	-24(%rbp), %rax
	addq	$4, %rax
	pushq	%rax
	movq	-16(%rbp), %rax
	pushq	%rax
	movq	-32(%rbp), %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	memcmp
	addq	$8, %rsp
	addq	$24, %rsp
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$0, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L483:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_295
.Lepi_295:
	leave
	ret
	.size	echeck_punct, .-echeck_punct
	.text
	.type	eaccept_punct, @function
eaccept_punct:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$16, %rsp
	movq	%rdi, %rax
	movq	%rax, -8(%rbp)
	movq	%rsi, %rax
	movq	%rax, -16(%rbp)
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	-16(%rbp), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	echeck_punct
	addq	$16, %rsp
	movq	%rax, %rdx
	testq	%rdx, %rdx
	setne	%dl
	movzbq	%dl, %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L485
	movq	-8(%rbp), %rax
	addq	$12, %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
	movq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_296
.L485:
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_296
.Lepi_296:
	leave
	ret
	.size	eaccept_punct, .-eaccept_punct
	.text
	.type	echeck_ident, @function
echeck_ident:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$32, %rsp
	movq	%rdi, %rax
	movq	%rax, -8(%rbp)
	movq	%rsi, %rax
	movq	%rax, -16(%rbp)
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	ecur
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, -24(%rbp)
	movq	-24(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	xorq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L488
	movq	-24(%rbp), %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$2, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L488:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L487
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_297
.L487:
	movq	-24(%rbp), %rax
	addq	$68, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-16(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	movl	$0, %eax
	call	strlen
	addq	$8, %rsp
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L489
	movq	-24(%rbp), %rax
	addq	$4, %rax
	pushq	%rax
	movq	-16(%rbp), %rax
	pushq	%rax
	movq	-16(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	strlen
	addq	$8, %rsp
	addq	$8, %rsp
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	memcmp
	addq	$8, %rsp
	addq	$24, %rsp
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$0, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L489:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_297
.Lepi_297:
	leave
	ret
	.size	echeck_ident, .-echeck_ident
	.text
	.type	e_eval_number, @function
e_eval_number:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$192, %rsp
	movq	%rdi, %rax
	movq	%rax, -8(%rbp)
	movq	%rsi, %rax
	movq	%rax, -16(%rbp)
	movq	%rdx, %rax
	movq	%rax, -24(%rbp)
	movq	%rcx, %rax
	movq	%rax, -32(%rbp)
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -112(%rbp)
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -120(%rbp)
.L490:
	movslq	-120(%rbp), %rax
	pushq	%rax
	movslq	-24(%rbp), %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setl	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L491
	movslq	-120(%rbp), %rax
	movq	%rax, %rcx
	pushq	%rcx
	movq	-16(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$95, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L495
	movslq	-120(%rbp), %rax
	movq	%rax, %rcx
	pushq	%rcx
	movq	-16(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$39, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L495:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L494
	leaq	-112(%rbp), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
	movq	%rax, %rcx
	pushq	%rcx
	leaq	-104(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	pushq	%rax
	movslq	-120(%rbp), %rax
	movq	%rax, %rcx
	pushq	%rcx
	movq	-16(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movsbq	%dl, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movb	%dl, (%rax)
	movq	%rdx, %rax
.L494:
.L492:
	leaq	-120(%rbp), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
	jmp	.L490
.L491:
	movslq	-112(%rbp), %rax
	movq	%rax, %rcx
	pushq	%rcx
	leaq	-104(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	pushq	%rax
	movq	$0, %rax
	movq	%rax, %rdx
	movsbq	%dl, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movb	%dl, (%rax)
	movq	%rdx, %rax
	movq	$0, %rax
	movq	%rax, %rcx
	pushq	%rcx
	leaq	-104(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$48, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L496
	movq	$8, %rax
	jmp	.L497
.L496:
	movq	$10, %rax
.L497:
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -128(%rbp)
	leaq	-104(%rbp), %rax
	movq	%rax, -136(%rbp)
	movslq	-128(%rbp), %rax
	pushq	%rax
	movq	$8, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L499
	movq	$1, %rax
	movq	%rax, %rcx
	pushq	%rcx
	leaq	-104(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$120, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L502
	movq	$1, %rax
	movq	%rax, %rcx
	pushq	%rcx
	leaq	-104(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$88, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L502:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L500
	leaq	-128(%rbp), %rax
	pushq	%rax
	movq	$16, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	leaq	-136(%rbp), %rax
	pushq	%rax
	movq	(%rax), %rdx
	pushq	%rdx
	movq	$2, %rax
	movq	%rax, %rcx
	popq	%rax
	addq	%rcx, %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	jmp	.L501
.L500:
	movq	$1, %rax
	movq	%rax, %rcx
	pushq	%rcx
	leaq	-104(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$98, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L505
	movq	$1, %rax
	movq	%rax, %rcx
	pushq	%rcx
	leaq	-104(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$66, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L505:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L503
	leaq	-128(%rbp), %rax
	pushq	%rax
	movq	$2, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	leaq	-136(%rbp), %rax
	pushq	%rax
	movq	(%rax), %rdx
	pushq	%rdx
	movq	$2, %rax
	movq	%rax, %rcx
	popq	%rax
	addq	%rcx, %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	jmp	.L504
.L503:
	movq	$1, %rax
	movq	%rax, %rcx
	pushq	%rcx
	leaq	-104(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$111, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L508
	movq	$1, %rax
	movq	%rax, %rcx
	pushq	%rcx
	leaq	-104(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$79, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L508:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L507
	leaq	-136(%rbp), %rax
	pushq	%rax
	movq	(%rax), %rdx
	pushq	%rdx
	movq	$2, %rax
	movq	%rax, %rcx
	popq	%rax
	addq	%rcx, %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
.L507:
.L504:
.L501:
.L499:
	movl	$0, %eax
	call	__errno_location
	addq	$0, %rsp
	pushq	%rax
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	movq	$0, %rax
	movq	%rax, -144(%rbp)
	movq	-136(%rbp), %rax
	pushq	%rax
	leaq	-144(%rbp), %rax
	pushq	%rax
	movslq	-128(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	__isoc23_strtoull
	addq	$8, %rsp
	addq	$24, %rsp
	movq	%rax, -152(%rbp)
	movq	-144(%rbp), %rax
	pushq	%rax
	movq	-136(%rbp), %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L509
	movl	$0, %eax
	call	__errno_location
	addq	$0, %rsp
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$34, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L509:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, -160(%rbp)
	movq	-144(%rbp), %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$117, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L510
	movq	-144(%rbp), %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$85, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L510:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, -168(%rbp)
	movzbl	-168(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L512
	leaq	-144(%rbp), %rax
	movq	%rax, %rcx
	movq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movq	%rdx, (%rax)
	movq	%r8, %rax
.L512:
	movzbl	g_c23_mode(%rip), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L513
	movq	$0, %rax
	movq	%rax, %rcx
	pushq	%rcx
	movq	-144(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$119, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L515
	movq	$1, %rax
	movq	%rax, %rcx
	pushq	%rcx
	movq	-144(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$98, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L515:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L514
	movq	$0, %rax
	movq	%rax, %rcx
	pushq	%rcx
	movq	-144(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$87, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L516
	movq	$1, %rax
	movq	%rax, %rcx
	pushq	%rcx
	movq	-144(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$66, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L516:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L514:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L513:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, -176(%rbp)
	movzbl	-176(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L517
	leaq	-144(%rbp), %rax
	pushq	%rax
	movq	(%rax), %rdx
	pushq	%rdx
	movq	$2, %rax
	movq	%rax, %rcx
	popq	%rax
	addq	%rcx, %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	jmp	.L518
.L517:
	movq	-144(%rbp), %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$108, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L521
	movq	-144(%rbp), %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$76, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L521:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L520
	leaq	-144(%rbp), %rax
	movq	%rax, %rcx
	movq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movq	%rdx, (%rax)
	movq	%r8, %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movsbq	%dl, %rdx
	movq	%rdx, %rax
	movq	%rax, -184(%rbp)
	movq	-144(%rbp), %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movsbq	-184(%rbp), %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L523
	leaq	-144(%rbp), %rax
	movq	%rax, %rcx
	movq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movq	%rdx, (%rax)
	movq	%r8, %rax
.L523:
.L520:
.L518:
	movzbl	-168(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	xorq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L526
	movq	-144(%rbp), %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$117, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L527
	movq	-144(%rbp), %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$85, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L527:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L526:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L525
	leaq	-168(%rbp), %rax
	pushq	%rax
	movq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, %rdx
	popq	%rax
	movb	%dl, (%rax)
	movq	%rdx, %rax
	leaq	-144(%rbp), %rax
	movq	%rax, %rcx
	movq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movq	%rdx, (%rax)
	movq	%r8, %rax
.L525:
	movq	-144(%rbp), %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L531
	movzbl	-160(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	xorq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L531:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L530
	movzbl	-168(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	xorq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L533
	movslq	-128(%rbp), %rax
	pushq	%rax
	movq	$10, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L534
	movzbl	-176(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L534:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L533:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L532
	movq	-152(%rbp), %rax
	pushq	%rax
	movq	$9223372036854775807, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	seta	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L532:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L530:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L529
	movq	-32(%rbp), %rax
	pushq	%rax
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, %rdx
	popq	%rax
	movb	%dl, (%rax)
	movq	%rdx, %rax
	movq	$0, %rax
	jmp	.Lepi_311
.L529:
	movq	-8(%rbp), %rax
	addq	$17, %rax
	pushq	%rax
	movzbl	-168(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L535
	movq	-152(%rbp), %rax
	pushq	%rax
	movq	$9223372036854775807, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	seta	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L535:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, %rdx
	popq	%rax
	movb	%dl, (%rax)
	movq	%rdx, %rax
	movq	-152(%rbp), %rax
	jmp	.Lepi_311
.Lepi_311:
	leave
	ret
	.size	e_eval_number, .-e_eval_number
	.text
	.type	e_eval_primary, @function
e_eval_primary:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$336, %rsp
	movq	%rdi, %rax
	movq	%rax, -8(%rbp)
	movq	%rsi, %rax
	movq	%rax, -16(%rbp)
	movq	-8(%rbp), %rax
	addq	$17, %rax
	pushq	%rax
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, %rdx
	popq	%rax
	movb	%dl, (%rax)
	movq	%rdx, %rax
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	ecur
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, -24(%rbp)
	movq	-24(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	xorq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L537
	movq	-16(%rbp), %rax
	pushq	%rax
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, %rdx
	popq	%rax
	movb	%dl, (%rax)
	movq	%rdx, %rax
	movq	$0, %rax
	jmp	.Lepi_312
.L537:
	movq	-24(%rbp), %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$0, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L539
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	epick
	addq	$8, %rsp
	addq	$8, %rsp
	movq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, -32(%rbp)
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	-24(%rbp), %rax
	addq	$4, %rax
	pushq	%rax
	movq	-24(%rbp), %rax
	addq	$68, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	leaq	-32(%rbp), %rax
	pushq	%rax
	movq	24(%rsp), %rdi
	movq	16(%rsp), %rsi
	movq	8(%rsp), %rdx
	movq	0(%rsp), %rcx
	movl	$0, %eax
	call	e_eval_number
	addq	$32, %rsp
	movq	%rax, -40(%rbp)
	movzbl	-32(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	xorq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L541
	movq	-16(%rbp), %rax
	pushq	%rax
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, %rdx
	popq	%rax
	movb	%dl, (%rax)
	movq	%rdx, %rax
	movq	$0, %rax
	jmp	.Lepi_312
.L541:
	movq	-40(%rbp), %rax
	jmp	.Lepi_312
.L539:
	movq	-24(%rbp), %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$1, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L543
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	epick
	addq	$8, %rsp
	addq	$8, %rsp
	movq	$0, %rax
	movq	%rax, -48(%rbp)
	movq	-24(%rbp), %rax
	addq	$4, %rax
	pushq	%rax
	movq	-24(%rbp), %rax
	addq	$68, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	leaq	-48(%rbp), %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	addq	$17, %rax
	pushq	%rax
	movq	24(%rsp), %rdi
	movq	16(%rsp), %rsi
	movq	8(%rsp), %rdx
	movq	0(%rsp), %rcx
	movl	$0, %eax
	call	decode_character_constant
	addq	$32, %rsp
	movq	%rax, %rdx
	testq	%rdx, %rdx
	setne	%dl
	movzbq	%dl, %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	xorq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L545
	movq	-16(%rbp), %rax
	pushq	%rax
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, %rdx
	popq	%rax
	movb	%dl, (%rax)
	movq	%rdx, %rax
.L545:
	movq	-48(%rbp), %rax
	jmp	.Lepi_312
.L543:
	movq	-24(%rbp), %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$2, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L547
	movq	-24(%rbp), %rax
	addq	$4, %rax
	pushq	%rax
	leaq	.LC50(%rip), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	strcmp
	addq	$16, %rsp
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$0, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L549
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	epick
	addq	$8, %rsp
	addq	$8, %rsp
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, -56(%rbp)
	movq	-8(%rbp), %rax
	pushq	%rax
	leaq	.LC30(%rip), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	echeck_punct
	addq	$16, %rsp
	movq	%rax, %rdx
	testq	%rdx, %rdx
	setne	%dl
	movzbq	%dl, %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L551
	movq	-8(%rbp), %rax
	addq	$12, %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
	leaq	-56(%rbp), %rax
	pushq	%rax
	movq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, %rdx
	popq	%rax
	movb	%dl, (%rax)
	movq	%rdx, %rax
.L551:
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	ecur
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, -64(%rbp)
	movq	-64(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	xorq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L554
	movq	-64(%rbp), %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$2, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L554:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L553
	movq	-16(%rbp), %rax
	pushq	%rax
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, %rdx
	popq	%rax
	movb	%dl, (%rax)
	movq	%rdx, %rax
	movq	$0, %rax
	jmp	.Lepi_312
.L553:
	movq	-64(%rbp), %rax
	addq	$68, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$256, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$1, %rax
	movq	%rax, %rcx
	popq	%rax
	subq	%rcx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setl	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L555
	movq	-64(%rbp), %rax
	addq	$68, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	jmp	.L556
.L555:
	movq	$256, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$1, %rax
	movq	%rax, %rcx
	popq	%rax
	subq	%rcx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
.L556:
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -328(%rbp)
	leaq	-320(%rbp), %rax
	pushq	%rax
	movq	-64(%rbp), %rax
	addq	$4, %rax
	pushq	%rax
	movslq	-328(%rbp), %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	memcpy
	addq	$8, %rsp
	addq	$24, %rsp
	movslq	-328(%rbp), %rax
	movq	%rax, %rcx
	pushq	%rcx
	leaq	-320(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	pushq	%rax
	movq	$0, %rax
	movq	%rax, %rdx
	movsbq	%dl, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movb	%dl, (%rax)
	movq	%rdx, %rax
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	epick
	addq	$8, %rsp
	addq	$8, %rsp
	movzbl	-56(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L559
	movq	-8(%rbp), %rax
	pushq	%rax
	leaq	.LC31(%rip), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	eaccept_punct
	addq	$16, %rsp
	movq	%rax, %rdx
	testq	%rdx, %rdx
	setne	%dl
	movzbq	%dl, %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	xorq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L559:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L558
	movq	-16(%rbp), %rax
	pushq	%rax
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, %rdx
	popq	%rax
	movb	%dl, (%rax)
	movq	%rdx, %rax
	movq	$0, %rax
	jmp	.Lepi_312
.L558:
	leaq	-320(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	macro_defined
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, %rdx
	testq	%rdx, %rdx
	setne	%dl
	movzbq	%dl, %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L560
	movq	$1, %rax
	jmp	.L561
.L560:
	movq	$0, %rax
.L561:
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	jmp	.Lepi_312
.L549:
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	epick
	addq	$8, %rsp
	addq	$8, %rsp
	movzbl	g_c23_mode(%rip), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L562
	movq	-24(%rbp), %rax
	addq	$4, %rax
	pushq	%rax
	leaq	.LC51(%rip), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	strcmp
	addq	$16, %rsp
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$0, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L562:
	jmp	.Lepi_312
.L547:
	movq	-8(%rbp), %rax
	pushq	%rax
	leaq	.LC30(%rip), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	eaccept_punct
	addq	$16, %rsp
	movq	%rax, %rdx
	testq	%rdx, %rdx
	setne	%dl
	movzbq	%dl, %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L564
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	-16(%rbp), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	e_parse_ternary
	addq	$16, %rsp
	movq	%rax, -336(%rbp)
	movq	-8(%rbp), %rax
	pushq	%rax
	leaq	.LC31(%rip), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	eaccept_punct
	addq	$16, %rsp
	movq	%rax, %rdx
	testq	%rdx, %rdx
	setne	%dl
	movzbq	%dl, %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	xorq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L566
	movq	-16(%rbp), %rax
	pushq	%rax
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, %rdx
	popq	%rax
	movb	%dl, (%rax)
	movq	%rdx, %rax
	movq	$0, %rax
	jmp	.Lepi_312
.L566:
	movq	-336(%rbp), %rax
	jmp	.Lepi_312
.L564:
	movq	-16(%rbp), %rax
	pushq	%rax
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, %rdx
	popq	%rax
	movb	%dl, (%rax)
	movq	%rdx, %rax
	movq	$0, %rax
	jmp	.Lepi_312
.Lepi_312:
	leave
	ret
	.size	e_eval_primary, .-e_eval_primary
	.text
	.type	e_parse_unary, @function
e_parse_unary:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$32, %rsp
	movq	%rdi, %rax
	movq	%rax, -8(%rbp)
	movq	%rsi, %rax
	movq	%rax, -16(%rbp)
	movq	-8(%rbp), %rax
	pushq	%rax
	leaq	.LC18(%rip), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	echeck_punct
	addq	$16, %rsp
	movq	%rax, %rdx
	testq	%rdx, %rdx
	setne	%dl
	movzbq	%dl, %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L568
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	epick
	addq	$8, %rsp
	addq	$8, %rsp
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	-16(%rbp), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	e_parse_unary
	addq	$16, %rsp
	movq	%rax, -24(%rbp)
	movq	-8(%rbp), %rax
	addq	$17, %rax
	pushq	%rax
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, %rdx
	popq	%rax
	movb	%dl, (%rax)
	movq	%rdx, %rax
	movq	-24(%rbp), %rax
	pushq	%rax
	movq	$0, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L569
	movq	$1, %rax
	jmp	.L570
.L569:
	movq	$0, %rax
.L570:
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	jmp	.Lepi_313
.L568:
	movq	-8(%rbp), %rax
	pushq	%rax
	leaq	.LC24(%rip), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	echeck_punct
	addq	$16, %rsp
	movq	%rax, %rdx
	testq	%rdx, %rdx
	setne	%dl
	movzbq	%dl, %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L572
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	epick
	addq	$8, %rsp
	addq	$8, %rsp
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	-16(%rbp), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	e_parse_unary
	addq	$16, %rsp
	notq	%rax
	jmp	.Lepi_313
.L572:
	movq	-8(%rbp), %rax
	pushq	%rax
	leaq	.LC26(%rip), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	echeck_punct
	addq	$16, %rsp
	movq	%rax, %rdx
	testq	%rdx, %rdx
	setne	%dl
	movzbq	%dl, %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L574
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	epick
	addq	$8, %rsp
	addq	$8, %rsp
	movq	$0, %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	-16(%rbp), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	subq	$8, %rsp
	movl	$0, %eax
	call	e_parse_unary
	addq	$8, %rsp
	addq	$16, %rsp
	movq	%rax, %rcx
	popq	%rax
	subq	%rcx, %rax
	jmp	.Lepi_313
.L574:
	movq	-8(%rbp), %rax
	pushq	%rax
	leaq	.LC25(%rip), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	echeck_punct
	addq	$16, %rsp
	movq	%rax, %rdx
	testq	%rdx, %rdx
	setne	%dl
	movzbq	%dl, %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L576
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	epick
	addq	$8, %rsp
	addq	$8, %rsp
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	-16(%rbp), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	e_parse_unary
	addq	$16, %rsp
	jmp	.Lepi_313
.L576:
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	-16(%rbp), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	e_eval_primary
	addq	$16, %rsp
	jmp	.Lepi_313
.Lepi_313:
	leave
	ret
	.size	e_parse_unary, .-e_parse_unary
	.text
	.type	pp_fold, @function
pp_fold:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$368, %rsp
	movq	%rdi, %rax
	movq	%rax, -8(%rbp)
	movq	%rsi, %rax
	movq	%rax, -16(%rbp)
	movq	%rdx, %rax
	movq	%rax, -24(%rbp)
	movq	%rcx, %rax
	movq	%rax, -32(%rbp)
	movq	%r8, %rax
	movq	%rax, -40(%rbp)
	movq	%r9, %rax
	movq	%rax, -48(%rbp)
	movq	-8(%rbp), %rax
	addq	$17, %rax
	pushq	%rax
	movzbl	-40(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L577
	movslq	-16(%rbp), %rax
	pushq	%rax
	movq	$18, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setge	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L578
	movslq	-16(%rbp), %rax
	pushq	%rax
	movq	$23, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setle	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L578:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	xorq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L577:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, %rdx
	popq	%rax
	movb	%dl, (%rax)
	movq	%rdx, %rax
	movq	-8(%rbp), %rax
	addq	$16, %rax
	movzbl	(%rax), %edx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L580
	movq	$0, %rax
	jmp	.Lepi_314
.L580:
	movq	$0, -360(%rbp)
	movq	$0, -352(%rbp)
	movq	$0, -344(%rbp)
	movq	$0, -336(%rbp)
	movq	$0, -328(%rbp)
	movq	$0, -320(%rbp)
	movq	$0, -312(%rbp)
	movq	$0, -304(%rbp)
	movq	$0, -296(%rbp)
	movq	$0, -288(%rbp)
	movq	$0, -280(%rbp)
	movq	$0, -272(%rbp)
	movq	$0, -264(%rbp)
	movq	$0, -256(%rbp)
	movq	$0, -248(%rbp)
	movq	$0, -240(%rbp)
	movq	$0, -232(%rbp)
	movq	$0, -224(%rbp)
	movq	$0, -216(%rbp)
	movq	$0, -208(%rbp)
	movq	$0, -200(%rbp)
	movq	$0, -192(%rbp)
	movq	$0, -184(%rbp)
	movq	$0, -176(%rbp)
	movq	$0, -168(%rbp)
	movq	$0, -160(%rbp)
	movq	$0, -152(%rbp)
	movq	$0, -144(%rbp)
	movq	$0, -136(%rbp)
	movq	$0, -128(%rbp)
	movq	$0, -120(%rbp)
	movq	$0, -112(%rbp)
	movq	$0, -104(%rbp)
	movq	$0, -96(%rbp)
	movq	$0, -88(%rbp)
	movq	$0, -80(%rbp)
	movq	$0, -72(%rbp)
	movq	$0, -64(%rbp)
	movq	$0, -56(%rbp)
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	leaq	-360(%rbp), %rax
	movl	%edx, (%rax)
	leaq	-360(%rbp), %rax
	pushq	%rax
	movq	$13, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	leaq	-360(%rbp), %rax
	addq	$4, %rax
	pushq	%rax
	movq	$8, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	movslq	-16(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movzbl	-40(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L583
	leaq	-360(%rbp), %rax
	jmp	.L584
.L583:
	movq	$0, %rax
.L584:
	pushq	%rax
	movq	-24(%rbp), %rax
	pushq	%rax
	movq	-32(%rbp), %rax
	pushq	%rax
	leaq	-368(%rbp), %rax
	pushq	%rax
	movq	32(%rsp), %rdi
	movq	24(%rsp), %rsi
	movq	16(%rsp), %rdx
	movq	8(%rsp), %rcx
	movq	0(%rsp), %r8
	subq	$8, %rsp
	movl	$0, %eax
	call	fold_integer_binary
	addq	$8, %rsp
	addq	$40, %rsp
	movq	%rax, %rdx
	testq	%rdx, %rdx
	setne	%dl
	movzbq	%dl, %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	xorq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L582
	movq	-48(%rbp), %rax
	pushq	%rax
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, %rdx
	popq	%rax
	movb	%dl, (%rax)
	movq	%rdx, %rax
	movq	$0, %rax
	jmp	.Lepi_314
.L582:
	movq	-368(%rbp), %rax
	jmp	.Lepi_314
.Lepi_314:
	leave
	ret
	.size	pp_fold, .-pp_fold
	.text
	.type	e_parse_multiplicative, @function
e_parse_multiplicative:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$48, %rsp
	movq	%rdi, %rax
	movq	%rax, -8(%rbp)
	movq	%rsi, %rax
	movq	%rax, -16(%rbp)
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	-16(%rbp), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	e_parse_unary
	addq	$16, %rsp
	movq	%rax, -24(%rbp)
.L585:
	movq	-8(%rbp), %rax
	pushq	%rax
	leaq	.LC27(%rip), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	eaccept_punct
	addq	$16, %rsp
	movq	%rax, %rdx
	testq	%rdx, %rdx
	setne	%dl
	movzbq	%dl, %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L588
	leaq	-32(%rbp), %rax
	pushq	%rax
	movq	$13, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	jmp	.L589
.L588:
	movq	-8(%rbp), %rax
	pushq	%rax
	leaq	.LC28(%rip), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	eaccept_punct
	addq	$16, %rsp
	movq	%rax, %rdx
	testq	%rdx, %rdx
	setne	%dl
	movzbq	%dl, %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L590
	leaq	-32(%rbp), %rax
	pushq	%rax
	movq	$14, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	jmp	.L591
.L590:
	movq	-8(%rbp), %rax
	pushq	%rax
	leaq	.LC29(%rip), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	eaccept_punct
	addq	$16, %rsp
	movq	%rax, %rdx
	testq	%rdx, %rdx
	setne	%dl
	movzbq	%dl, %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L592
	leaq	-32(%rbp), %rax
	pushq	%rax
	movq	$15, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	jmp	.L593
.L592:
	movq	-24(%rbp), %rax
	jmp	.Lepi_315
.L593:
.L591:
.L589:
	movq	-8(%rbp), %rax
	addq	$17, %rax
	movzbl	(%rax), %edx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, -40(%rbp)
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	-16(%rbp), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	e_parse_unary
	addq	$16, %rsp
	movq	%rax, -48(%rbp)
	leaq	-24(%rbp), %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	pushq	%rax
	movslq	-32(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-24(%rbp), %rax
	pushq	%rax
	movq	-48(%rbp), %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	addq	$17, %rax
	movzbl	(%rax), %edx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L594
	movzbl	-40(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L594:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	pushq	%rax
	movq	-16(%rbp), %rax
	pushq	%rax
	movq	40(%rsp), %rdi
	movq	32(%rsp), %rsi
	movq	24(%rsp), %rdx
	movq	16(%rsp), %rcx
	movq	8(%rsp), %r8
	movq	0(%rsp), %r9
	subq	$8, %rsp
	movl	$0, %eax
	call	pp_fold
	addq	$8, %rsp
	addq	$48, %rsp
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
.L587:
	jmp	.L585
.L586:
.Lepi_315:
	leave
	ret
	.size	e_parse_multiplicative, .-e_parse_multiplicative
	.text
	.type	e_parse_additive, @function
e_parse_additive:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$48, %rsp
	movq	%rdi, %rax
	movq	%rax, -8(%rbp)
	movq	%rsi, %rax
	movq	%rax, -16(%rbp)
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	-16(%rbp), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	e_parse_multiplicative
	addq	$16, %rsp
	movq	%rax, -24(%rbp)
.L595:
	movq	-8(%rbp), %rax
	pushq	%rax
	leaq	.LC25(%rip), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	eaccept_punct
	addq	$16, %rsp
	movq	%rax, %rdx
	testq	%rdx, %rdx
	setne	%dl
	movzbq	%dl, %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L598
	leaq	-32(%rbp), %rax
	pushq	%rax
	movq	$11, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	jmp	.L599
.L598:
	movq	-8(%rbp), %rax
	pushq	%rax
	leaq	.LC26(%rip), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	eaccept_punct
	addq	$16, %rsp
	movq	%rax, %rdx
	testq	%rdx, %rdx
	setne	%dl
	movzbq	%dl, %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L600
	leaq	-32(%rbp), %rax
	pushq	%rax
	movq	$12, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	jmp	.L601
.L600:
	movq	-24(%rbp), %rax
	jmp	.Lepi_316
.L601:
.L599:
	movq	-8(%rbp), %rax
	addq	$17, %rax
	movzbl	(%rax), %edx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, -40(%rbp)
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	-16(%rbp), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	e_parse_multiplicative
	addq	$16, %rsp
	movq	%rax, -48(%rbp)
	leaq	-24(%rbp), %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	pushq	%rax
	movslq	-32(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-24(%rbp), %rax
	pushq	%rax
	movq	-48(%rbp), %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	addq	$17, %rax
	movzbl	(%rax), %edx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L602
	movzbl	-40(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L602:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	pushq	%rax
	movq	-16(%rbp), %rax
	pushq	%rax
	movq	40(%rsp), %rdi
	movq	32(%rsp), %rsi
	movq	24(%rsp), %rdx
	movq	16(%rsp), %rcx
	movq	8(%rsp), %r8
	movq	0(%rsp), %r9
	subq	$8, %rsp
	movl	$0, %eax
	call	pp_fold
	addq	$8, %rsp
	addq	$48, %rsp
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
.L597:
	jmp	.L595
.L596:
.Lepi_316:
	leave
	ret
	.size	e_parse_additive, .-e_parse_additive
	.text
	.type	e_parse_shift, @function
e_parse_shift:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$48, %rsp
	movq	%rdi, %rax
	movq	%rax, -8(%rbp)
	movq	%rsi, %rax
	movq	%rax, -16(%rbp)
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	-16(%rbp), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	e_parse_additive
	addq	$16, %rsp
	movq	%rax, -24(%rbp)
.L603:
	movq	-8(%rbp), %rax
	pushq	%rax
	leaq	.LC8(%rip), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	eaccept_punct
	addq	$16, %rsp
	movq	%rax, %rdx
	testq	%rdx, %rdx
	setne	%dl
	movzbq	%dl, %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L606
	leaq	-32(%rbp), %rax
	pushq	%rax
	movq	$16, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	jmp	.L607
.L606:
	movq	-8(%rbp), %rax
	pushq	%rax
	leaq	.LC9(%rip), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	eaccept_punct
	addq	$16, %rsp
	movq	%rax, %rdx
	testq	%rdx, %rdx
	setne	%dl
	movzbq	%dl, %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L608
	leaq	-32(%rbp), %rax
	pushq	%rax
	movq	$17, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	jmp	.L609
.L608:
	movq	-24(%rbp), %rax
	jmp	.Lepi_317
.L609:
.L607:
	movq	-8(%rbp), %rax
	addq	$17, %rax
	movzbl	(%rax), %edx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, -40(%rbp)
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	-16(%rbp), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	e_parse_additive
	addq	$16, %rsp
	movq	%rax, -48(%rbp)
	leaq	-24(%rbp), %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	pushq	%rax
	movslq	-32(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-24(%rbp), %rax
	pushq	%rax
	movq	-48(%rbp), %rax
	pushq	%rax
	movzbl	-40(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	pushq	%rax
	movq	-16(%rbp), %rax
	pushq	%rax
	movq	40(%rsp), %rdi
	movq	32(%rsp), %rsi
	movq	24(%rsp), %rdx
	movq	16(%rsp), %rcx
	movq	8(%rsp), %r8
	movq	0(%rsp), %r9
	subq	$8, %rsp
	movl	$0, %eax
	call	pp_fold
	addq	$8, %rsp
	addq	$48, %rsp
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
.L605:
	jmp	.L603
.L604:
.Lepi_317:
	leave
	ret
	.size	e_parse_shift, .-e_parse_shift
	.text
	.type	e_parse_relational, @function
e_parse_relational:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$48, %rsp
	movq	%rdi, %rax
	movq	%rax, -8(%rbp)
	movq	%rsi, %rax
	movq	%rax, -16(%rbp)
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	-16(%rbp), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	e_parse_shift
	addq	$16, %rsp
	movq	%rax, -24(%rbp)
.L610:
	movq	-8(%rbp), %rax
	pushq	%rax
	leaq	.LC4(%rip), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	eaccept_punct
	addq	$16, %rsp
	movq	%rax, %rdx
	testq	%rdx, %rdx
	setne	%dl
	movzbq	%dl, %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L613
	leaq	-32(%rbp), %rax
	pushq	%rax
	movq	$19, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	jmp	.L614
.L613:
	movq	-8(%rbp), %rax
	pushq	%rax
	leaq	.LC5(%rip), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	eaccept_punct
	addq	$16, %rsp
	movq	%rax, %rdx
	testq	%rdx, %rdx
	setne	%dl
	movzbq	%dl, %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L615
	leaq	-32(%rbp), %rax
	pushq	%rax
	movq	$21, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	jmp	.L616
.L615:
	movq	-8(%rbp), %rax
	pushq	%rax
	leaq	.LC19(%rip), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	eaccept_punct
	addq	$16, %rsp
	movq	%rax, %rdx
	testq	%rdx, %rdx
	setne	%dl
	movzbq	%dl, %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L617
	leaq	-32(%rbp), %rax
	pushq	%rax
	movq	$18, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	jmp	.L618
.L617:
	movq	-8(%rbp), %rax
	pushq	%rax
	leaq	.LC20(%rip), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	eaccept_punct
	addq	$16, %rsp
	movq	%rax, %rdx
	testq	%rdx, %rdx
	setne	%dl
	movzbq	%dl, %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L619
	leaq	-32(%rbp), %rax
	pushq	%rax
	movq	$20, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	jmp	.L620
.L619:
	movq	-24(%rbp), %rax
	jmp	.Lepi_318
.L620:
.L618:
.L616:
.L614:
	movq	-8(%rbp), %rax
	addq	$17, %rax
	movzbl	(%rax), %edx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, -40(%rbp)
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	-16(%rbp), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	e_parse_shift
	addq	$16, %rsp
	movq	%rax, -48(%rbp)
	leaq	-24(%rbp), %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	pushq	%rax
	movslq	-32(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-24(%rbp), %rax
	pushq	%rax
	movq	-48(%rbp), %rax
	pushq	%rax
	movzbl	-40(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L621
	movq	-8(%rbp), %rax
	addq	$17, %rax
	movzbl	(%rax), %edx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L621:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	pushq	%rax
	movq	-16(%rbp), %rax
	pushq	%rax
	movq	40(%rsp), %rdi
	movq	32(%rsp), %rsi
	movq	24(%rsp), %rdx
	movq	16(%rsp), %rcx
	movq	8(%rsp), %r8
	movq	0(%rsp), %r9
	subq	$8, %rsp
	movl	$0, %eax
	call	pp_fold
	addq	$8, %rsp
	addq	$48, %rsp
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
.L612:
	jmp	.L610
.L611:
.Lepi_318:
	leave
	ret
	.size	e_parse_relational, .-e_parse_relational
	.text
	.type	e_parse_equality, @function
e_parse_equality:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$48, %rsp
	movq	%rdi, %rax
	movq	%rax, -8(%rbp)
	movq	%rsi, %rax
	movq	%rax, -16(%rbp)
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	-16(%rbp), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	e_parse_relational
	addq	$16, %rsp
	movq	%rax, -24(%rbp)
.L622:
	movq	-8(%rbp), %rax
	pushq	%rax
	leaq	.LC2(%rip), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	eaccept_punct
	addq	$16, %rsp
	movq	%rax, %rdx
	testq	%rdx, %rdx
	setne	%dl
	movzbq	%dl, %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L625
	leaq	-32(%rbp), %rax
	pushq	%rax
	movq	$22, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	jmp	.L626
.L625:
	movq	-8(%rbp), %rax
	pushq	%rax
	leaq	.LC3(%rip), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	eaccept_punct
	addq	$16, %rsp
	movq	%rax, %rdx
	testq	%rdx, %rdx
	setne	%dl
	movzbq	%dl, %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L627
	leaq	-32(%rbp), %rax
	pushq	%rax
	movq	$23, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	jmp	.L628
.L627:
	movq	-24(%rbp), %rax
	jmp	.Lepi_319
.L628:
.L626:
	movq	-8(%rbp), %rax
	addq	$17, %rax
	movzbl	(%rax), %edx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, -40(%rbp)
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	-16(%rbp), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	e_parse_relational
	addq	$16, %rsp
	movq	%rax, -48(%rbp)
	leaq	-24(%rbp), %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	pushq	%rax
	movslq	-32(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-24(%rbp), %rax
	pushq	%rax
	movq	-48(%rbp), %rax
	pushq	%rax
	movzbl	-40(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L629
	movq	-8(%rbp), %rax
	addq	$17, %rax
	movzbl	(%rax), %edx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L629:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	pushq	%rax
	movq	-16(%rbp), %rax
	pushq	%rax
	movq	40(%rsp), %rdi
	movq	32(%rsp), %rsi
	movq	24(%rsp), %rdx
	movq	16(%rsp), %rcx
	movq	8(%rsp), %r8
	movq	0(%rsp), %r9
	subq	$8, %rsp
	movl	$0, %eax
	call	pp_fold
	addq	$8, %rsp
	addq	$48, %rsp
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
.L624:
	jmp	.L622
.L623:
.Lepi_319:
	leave
	ret
	.size	e_parse_equality, .-e_parse_equality
	.text
	.type	e_parse_bitand, @function
e_parse_bitand:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$48, %rsp
	movq	%rdi, %rax
	movq	%rax, -8(%rbp)
	movq	%rsi, %rax
	movq	%rax, -16(%rbp)
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	-16(%rbp), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	e_parse_equality
	addq	$16, %rsp
	movq	%rax, -24(%rbp)
.L630:
	movq	-8(%rbp), %rax
	pushq	%rax
	leaq	.LC21(%rip), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	eaccept_punct
	addq	$16, %rsp
	movq	%rax, %rdx
	testq	%rdx, %rdx
	setne	%dl
	movzbq	%dl, %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L633
	leaq	-32(%rbp), %rax
	pushq	%rax
	movq	$24, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	jmp	.L634
.L633:
	movq	-24(%rbp), %rax
	jmp	.Lepi_320
.L634:
	movq	-8(%rbp), %rax
	addq	$17, %rax
	movzbl	(%rax), %edx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, -40(%rbp)
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	-16(%rbp), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	e_parse_equality
	addq	$16, %rsp
	movq	%rax, -48(%rbp)
	leaq	-24(%rbp), %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	pushq	%rax
	movslq	-32(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-24(%rbp), %rax
	pushq	%rax
	movq	-48(%rbp), %rax
	pushq	%rax
	movzbl	-40(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L635
	movq	-8(%rbp), %rax
	addq	$17, %rax
	movzbl	(%rax), %edx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L635:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	pushq	%rax
	movq	-16(%rbp), %rax
	pushq	%rax
	movq	40(%rsp), %rdi
	movq	32(%rsp), %rsi
	movq	24(%rsp), %rdx
	movq	16(%rsp), %rcx
	movq	8(%rsp), %r8
	movq	0(%rsp), %r9
	subq	$8, %rsp
	movl	$0, %eax
	call	pp_fold
	addq	$8, %rsp
	addq	$48, %rsp
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
.L632:
	jmp	.L630
.L631:
.Lepi_320:
	leave
	ret
	.size	e_parse_bitand, .-e_parse_bitand
	.text
	.type	e_parse_bitxor, @function
e_parse_bitxor:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$48, %rsp
	movq	%rdi, %rax
	movq	%rax, -8(%rbp)
	movq	%rsi, %rax
	movq	%rax, -16(%rbp)
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	-16(%rbp), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	e_parse_bitand
	addq	$16, %rsp
	movq	%rax, -24(%rbp)
.L636:
	movq	-8(%rbp), %rax
	pushq	%rax
	leaq	.LC23(%rip), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	eaccept_punct
	addq	$16, %rsp
	movq	%rax, %rdx
	testq	%rdx, %rdx
	setne	%dl
	movzbq	%dl, %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L639
	leaq	-32(%rbp), %rax
	pushq	%rax
	movq	$26, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	jmp	.L640
.L639:
	movq	-24(%rbp), %rax
	jmp	.Lepi_321
.L640:
	movq	-8(%rbp), %rax
	addq	$17, %rax
	movzbl	(%rax), %edx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, -40(%rbp)
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	-16(%rbp), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	e_parse_bitand
	addq	$16, %rsp
	movq	%rax, -48(%rbp)
	leaq	-24(%rbp), %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	pushq	%rax
	movslq	-32(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-24(%rbp), %rax
	pushq	%rax
	movq	-48(%rbp), %rax
	pushq	%rax
	movzbl	-40(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L641
	movq	-8(%rbp), %rax
	addq	$17, %rax
	movzbl	(%rax), %edx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L641:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	pushq	%rax
	movq	-16(%rbp), %rax
	pushq	%rax
	movq	40(%rsp), %rdi
	movq	32(%rsp), %rsi
	movq	24(%rsp), %rdx
	movq	16(%rsp), %rcx
	movq	8(%rsp), %r8
	movq	0(%rsp), %r9
	subq	$8, %rsp
	movl	$0, %eax
	call	pp_fold
	addq	$8, %rsp
	addq	$48, %rsp
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
.L638:
	jmp	.L636
.L637:
.Lepi_321:
	leave
	ret
	.size	e_parse_bitxor, .-e_parse_bitxor
	.text
	.type	e_parse_bitor, @function
e_parse_bitor:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$48, %rsp
	movq	%rdi, %rax
	movq	%rax, -8(%rbp)
	movq	%rsi, %rax
	movq	%rax, -16(%rbp)
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	-16(%rbp), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	e_parse_bitxor
	addq	$16, %rsp
	movq	%rax, -24(%rbp)
.L642:
	movq	-8(%rbp), %rax
	pushq	%rax
	leaq	.LC22(%rip), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	eaccept_punct
	addq	$16, %rsp
	movq	%rax, %rdx
	testq	%rdx, %rdx
	setne	%dl
	movzbq	%dl, %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L645
	leaq	-32(%rbp), %rax
	pushq	%rax
	movq	$25, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	jmp	.L646
.L645:
	movq	-24(%rbp), %rax
	jmp	.Lepi_322
.L646:
	movq	-8(%rbp), %rax
	addq	$17, %rax
	movzbl	(%rax), %edx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, -40(%rbp)
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	-16(%rbp), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	e_parse_bitxor
	addq	$16, %rsp
	movq	%rax, -48(%rbp)
	leaq	-24(%rbp), %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	pushq	%rax
	movslq	-32(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-24(%rbp), %rax
	pushq	%rax
	movq	-48(%rbp), %rax
	pushq	%rax
	movzbl	-40(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L647
	movq	-8(%rbp), %rax
	addq	$17, %rax
	movzbl	(%rax), %edx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L647:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	pushq	%rax
	movq	-16(%rbp), %rax
	pushq	%rax
	movq	40(%rsp), %rdi
	movq	32(%rsp), %rsi
	movq	24(%rsp), %rdx
	movq	16(%rsp), %rcx
	movq	8(%rsp), %r8
	movq	0(%rsp), %r9
	subq	$8, %rsp
	movl	$0, %eax
	call	pp_fold
	addq	$8, %rsp
	addq	$48, %rsp
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
.L644:
	jmp	.L642
.L643:
.Lepi_322:
	leave
	ret
	.size	e_parse_bitor, .-e_parse_bitor
	.text
	.type	e_parse_logand, @function
e_parse_logand:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$48, %rsp
	movq	%rdi, %rax
	movq	%rax, -8(%rbp)
	movq	%rsi, %rax
	movq	%rax, -16(%rbp)
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	-16(%rbp), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	e_parse_bitor
	addq	$16, %rsp
	movq	%rax, -24(%rbp)
.L648:
	movq	-8(%rbp), %rax
	pushq	%rax
	leaq	.LC6(%rip), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	eaccept_punct
	addq	$16, %rsp
	movq	%rax, %rdx
	testq	%rdx, %rdx
	setne	%dl
	movzbq	%dl, %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L651
	movq	-8(%rbp), %rax
	addq	$16, %rax
	movzbl	(%rax), %edx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, -32(%rbp)
	movq	-8(%rbp), %rax
	addq	$16, %rax
	pushq	%rax
	movzbl	-32(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L653
	movq	-24(%rbp), %rax
	pushq	%rax
	movq	$0, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L653:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, %rdx
	popq	%rax
	movb	%dl, (%rax)
	movq	%rdx, %rax
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	-16(%rbp), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	e_parse_bitor
	addq	$16, %rsp
	movq	%rax, -40(%rbp)
	movq	-8(%rbp), %rax
	addq	$16, %rax
	pushq	%rax
	movzbl	-32(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, %rdx
	popq	%rax
	movb	%dl, (%rax)
	movq	%rdx, %rax
	movq	-8(%rbp), %rax
	addq	$17, %rax
	pushq	%rax
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, %rdx
	popq	%rax
	movb	%dl, (%rax)
	movq	%rdx, %rax
	leaq	-24(%rbp), %rax
	pushq	%rax
	movq	-24(%rbp), %rax
	pushq	%rax
	movq	$0, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L656
	movq	-40(%rbp), %rax
	pushq	%rax
	movq	$0, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L656:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L654
	movq	$1, %rax
	jmp	.L655
.L654:
	movq	$0, %rax
.L655:
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	jmp	.L652
.L651:
	movq	-24(%rbp), %rax
	jmp	.Lepi_323
.L652:
.L650:
	jmp	.L648
.L649:
.Lepi_323:
	leave
	ret
	.size	e_parse_logand, .-e_parse_logand
	.text
	.type	e_parse_logor, @function
e_parse_logor:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$48, %rsp
	movq	%rdi, %rax
	movq	%rax, -8(%rbp)
	movq	%rsi, %rax
	movq	%rax, -16(%rbp)
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	-16(%rbp), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	e_parse_logand
	addq	$16, %rsp
	movq	%rax, -24(%rbp)
.L657:
	movq	-8(%rbp), %rax
	pushq	%rax
	leaq	.LC7(%rip), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	eaccept_punct
	addq	$16, %rsp
	movq	%rax, %rdx
	testq	%rdx, %rdx
	setne	%dl
	movzbq	%dl, %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L660
	movq	-8(%rbp), %rax
	addq	$16, %rax
	movzbl	(%rax), %edx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, -32(%rbp)
	movq	-8(%rbp), %rax
	addq	$16, %rax
	pushq	%rax
	movzbl	-32(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L662
	movq	-24(%rbp), %rax
	pushq	%rax
	movq	$0, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L662:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, %rdx
	popq	%rax
	movb	%dl, (%rax)
	movq	%rdx, %rax
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	-16(%rbp), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	e_parse_logand
	addq	$16, %rsp
	movq	%rax, -40(%rbp)
	movq	-8(%rbp), %rax
	addq	$16, %rax
	pushq	%rax
	movzbl	-32(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, %rdx
	popq	%rax
	movb	%dl, (%rax)
	movq	%rdx, %rax
	movq	-8(%rbp), %rax
	addq	$17, %rax
	pushq	%rax
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, %rdx
	popq	%rax
	movb	%dl, (%rax)
	movq	%rdx, %rax
	leaq	-24(%rbp), %rax
	pushq	%rax
	movq	-24(%rbp), %rax
	pushq	%rax
	movq	$0, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L665
	movq	-40(%rbp), %rax
	pushq	%rax
	movq	$0, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L665:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L663
	movq	$1, %rax
	jmp	.L664
.L663:
	movq	$0, %rax
.L664:
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	jmp	.L661
.L660:
	movq	-24(%rbp), %rax
	jmp	.Lepi_324
.L661:
.L659:
	jmp	.L657
.L658:
.Lepi_324:
	leave
	ret
	.size	e_parse_logor, .-e_parse_logor
	.text
	.type	e_parse_ternary, @function
e_parse_ternary:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$64, %rsp
	movq	%rdi, %rax
	movq	%rax, -8(%rbp)
	movq	%rsi, %rax
	movq	%rax, -16(%rbp)
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	-16(%rbp), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	e_parse_logor
	addq	$16, %rsp
	movq	%rax, -24(%rbp)
	movq	-8(%rbp), %rax
	pushq	%rax
	leaq	.LC32(%rip), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	eaccept_punct
	addq	$16, %rsp
	movq	%rax, %rdx
	testq	%rdx, %rdx
	setne	%dl
	movzbq	%dl, %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L667
	movq	-8(%rbp), %rax
	addq	$16, %rax
	movzbl	(%rax), %edx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, -32(%rbp)
	movq	-8(%rbp), %rax
	addq	$16, %rax
	pushq	%rax
	movzbl	-32(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L668
	movq	-24(%rbp), %rax
	pushq	%rax
	movq	$0, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L668:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, %rdx
	popq	%rax
	movb	%dl, (%rax)
	movq	%rdx, %rax
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	-16(%rbp), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	e_parse_ternary
	addq	$16, %rsp
	movq	%rax, -40(%rbp)
	movq	-8(%rbp), %rax
	addq	$17, %rax
	movzbl	(%rax), %edx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, -48(%rbp)
	movq	-8(%rbp), %rax
	addq	$16, %rax
	pushq	%rax
	movzbl	-32(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, %rdx
	popq	%rax
	movb	%dl, (%rax)
	movq	%rdx, %rax
	movq	-8(%rbp), %rax
	pushq	%rax
	leaq	.LC33(%rip), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	eaccept_punct
	addq	$16, %rsp
	movq	%rax, %rdx
	testq	%rdx, %rdx
	setne	%dl
	movzbq	%dl, %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	xorq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L670
	movq	-16(%rbp), %rax
	pushq	%rax
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, %rdx
	popq	%rax
	movb	%dl, (%rax)
	movq	%rdx, %rax
	movq	$0, %rax
	jmp	.Lepi_325
.L670:
	movq	-8(%rbp), %rax
	addq	$16, %rax
	pushq	%rax
	movzbl	-32(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L671
	movq	-24(%rbp), %rax
	pushq	%rax
	movq	$0, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L671:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, %rdx
	popq	%rax
	movb	%dl, (%rax)
	movq	%rdx, %rax
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	-16(%rbp), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	e_parse_ternary
	addq	$16, %rsp
	movq	%rax, -56(%rbp)
	movq	-8(%rbp), %rax
	addq	$16, %rax
	pushq	%rax
	movzbl	-32(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, %rdx
	popq	%rax
	movb	%dl, (%rax)
	movq	%rdx, %rax
	movq	-8(%rbp), %rax
	addq	$17, %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	addq	$17, %rax
	movzbl	(%rax), %edx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L672
	movzbl	-48(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L672:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, %rdx
	popq	%rax
	movb	%dl, (%rax)
	movq	%rdx, %rax
	movq	-24(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L673
	movq	-40(%rbp), %rax
	jmp	.L674
.L673:
	movq	-56(%rbp), %rax
.L674:
	jmp	.Lepi_325
.L667:
	movq	-24(%rbp), %rax
	jmp	.Lepi_325
.Lepi_325:
	leave
	ret
	.size	e_parse_ternary, .-e_parse_ternary
	.text
	.type	pp_is_ident_start, @function
pp_is_ident_start:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$16, %rsp
	movq	%rdi, %rax
	movq	%rax, -8(%rbp)
	movslq	-8(%rbp), %rax
	pushq	%rax
	movq	$97, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setge	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L677
	movslq	-8(%rbp), %rax
	pushq	%rax
	movq	$122, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setle	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L677:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L676
	movslq	-8(%rbp), %rax
	pushq	%rax
	movq	$65, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setge	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L678
	movslq	-8(%rbp), %rax
	pushq	%rax
	movq	$90, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setle	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L678:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L676:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L675
	movslq	-8(%rbp), %rax
	pushq	%rax
	movq	$95, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L675:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_326
.Lepi_326:
	leave
	ret
	.size	pp_is_ident_start, .-pp_is_ident_start
	.text
	.type	pp_is_ident_char, @function
pp_is_ident_char:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$16, %rsp
	movq	%rdi, %rax
	movq	%rax, -8(%rbp)
	movslq	-8(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	pp_is_ident_start
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, %rdx
	testq	%rdx, %rdx
	setne	%dl
	movzbq	%dl, %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L679
	movslq	-8(%rbp), %rax
	pushq	%rax
	movq	$48, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setge	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L680
	movslq	-8(%rbp), %rax
	pushq	%rax
	movq	$57, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setle	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L680:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L679:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_327
.Lepi_327:
	leave
	ret
	.size	pp_is_ident_char, .-pp_is_ident_char
	.text
	.type	pp_file_exists_probe, @function
pp_file_exists_probe:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$16, %rsp
	movq	%rdi, %rax
	movq	%rax, -8(%rbp)
	movq	-8(%rbp), %rax
	pushq	%rax
	leaq	.LC52(%rip), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	fopen
	addq	$16, %rsp
	movq	%rax, -16(%rbp)
	movq	-16(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	xorq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L682
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_329
.L682:
	movq	-16(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	fclose
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_329
.Lepi_329:
	leave
	ret
	.size	pp_file_exists_probe, .-pp_file_exists_probe
	.text
	.type	pp_include_exists, @function
pp_include_exists:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$12336, %rsp
	movq	%rdi, %rax
	movq	%rax, -8(%rbp)
	movq	%rsi, %rax
	movq	%rax, -16(%rbp)
	movq	%rdx, %rax
	movq	%rax, -24(%rbp)
	movq	-8(%rbp), %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$47, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L684
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	pp_file_exists_probe
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, %rdx
	testq	%rdx, %rdx
	setne	%dl
	movzbq	%dl, %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_330
.L684:
	movzbl	-16(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L688
	movq	-24(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L688:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L687
	movq	-8(%rbp), %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L687:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L686
	leaq	-4120(%rbp), %rax
	pushq	%rax
	movq	$4096, %rax
	pushq	%rax
	leaq	.LC53(%rip), %rax
	pushq	%rax
	movq	-24(%rbp), %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	32(%rsp), %rdi
	movq	24(%rsp), %rsi
	movq	16(%rsp), %rdx
	movq	8(%rsp), %rcx
	movq	0(%rsp), %r8
	subq	$8, %rsp
	movl	$0, %eax
	call	snprintf
	addq	$8, %rsp
	addq	$40, %rsp
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	leaq	-4120(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	pp_file_exists_probe
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, %rdx
	testq	%rdx, %rdx
	setne	%dl
	movzbq	%dl, %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L690
	movq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_330
.L690:
.L686:
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -4128(%rbp)
.L691:
	movslq	-4128(%rbp), %rax
	pushq	%rax
	movslq	g_n_builtin_dirs(%rip), %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setl	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L692
	leaq	-8224(%rbp), %rax
	pushq	%rax
	movq	$4096, %rax
	pushq	%rax
	leaq	.LC53(%rip), %rax
	pushq	%rax
	movslq	-4128(%rbp), %rax
	movq	%rax, %rcx
	imulq	$8, %rcx, %rcx
	pushq	%rcx
	movq	g_builtin_dirs(%rip), %rax
	popq	%rcx
	addq	%rcx, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	32(%rsp), %rdi
	movq	24(%rsp), %rsi
	movq	16(%rsp), %rdx
	movq	8(%rsp), %rcx
	movq	0(%rsp), %r8
	subq	$8, %rsp
	movl	$0, %eax
	call	snprintf
	addq	$8, %rsp
	addq	$40, %rsp
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	leaq	-8224(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	pp_file_exists_probe
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, %rdx
	testq	%rdx, %rdx
	setne	%dl
	movzbq	%dl, %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L695
	movq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_330
.L695:
.L693:
	leaq	-4128(%rbp), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
	jmp	.L691
.L692:
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -8232(%rbp)
.L696:
	movslq	-8232(%rbp), %rax
	pushq	%rax
	movslq	g_n_system_dirs(%rip), %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setl	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L697
	leaq	-12328(%rbp), %rax
	pushq	%rax
	movq	$4096, %rax
	pushq	%rax
	leaq	.LC53(%rip), %rax
	pushq	%rax
	movslq	-8232(%rbp), %rax
	movq	%rax, %rcx
	imulq	$8, %rcx, %rcx
	pushq	%rcx
	movq	g_system_dirs(%rip), %rax
	popq	%rcx
	addq	%rcx, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	32(%rsp), %rdi
	movq	24(%rsp), %rsi
	movq	16(%rsp), %rdx
	movq	8(%rsp), %rcx
	movq	0(%rsp), %r8
	subq	$8, %rsp
	movl	$0, %eax
	call	snprintf
	addq	$8, %rsp
	addq	$40, %rsp
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	leaq	-12328(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	pp_file_exists_probe
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, %rdx
	testq	%rdx, %rdx
	setne	%dl
	movzbq	%dl, %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L700
	movq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_330
.L700:
.L698:
	leaq	-8232(%rbp), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
	jmp	.L696
.L697:
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_330
.Lepi_330:
	leave
	ret
	.size	pp_include_exists, .-pp_include_exists
	.text
	.type	parse_header_name, @function
parse_header_name:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$48, %rsp
	movq	%rdi, %rax
	movq	%rax, -8(%rbp)
	movq	%rsi, %rax
	movq	%rax, -16(%rbp)
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	skip_ws_comment
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, -24(%rbp)
	movq	$0, %rax
	movq	%rax, -32(%rbp)
	movq	-24(%rbp), %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$34, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L703
	movq	-24(%rbp), %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$60, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L703:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L702
	leaq	-32(%rbp), %rax
	pushq	%rax
	movq	-24(%rbp), %rax
	pushq	%rax
	movq	$48, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	subq	$8, %rsp
	movl	$0, %eax
	call	expand_string
	addq	$8, %rsp
	addq	$16, %rsp
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	leaq	-24(%rbp), %rax
	pushq	%rax
	movq	-32(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	movl	$0, %eax
	call	skip_ws_comment
	addq	$8, %rsp
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
.L702:
	movq	-16(%rbp), %rax
	pushq	%rax
	movq	-24(%rbp), %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$34, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, %rdx
	popq	%rax
	movb	%dl, (%rax)
	movq	%rdx, %rax
	movq	$0, %rax
	movq	%rax, -40(%rbp)
	movq	-16(%rbp), %rax
	movzbl	(%rax), %edx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L706
	movq	-24(%rbp), %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$60, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L706:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L705
	movq	-24(%rbp), %rax
	pushq	%rax
	movq	$1, %rax
	movq	%rax, %rcx
	popq	%rax
	addq	%rcx, %rax
	pushq	%rax
	movq	-16(%rbp), %rax
	movzbl	(%rax), %edx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L707
	movq	$34, %rax
	jmp	.L708
.L707:
	movq	$62, %rax
.L708:
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	strchr
	addq	$16, %rsp
	movq	%rax, -48(%rbp)
	movq	-48(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L712
	movq	-48(%rbp), %rax
	pushq	%rax
	movq	-24(%rbp), %rax
	pushq	%rax
	movq	$1, %rax
	movq	%rax, %rcx
	popq	%rax
	addq	%rcx, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L712:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L711
	movq	-48(%rbp), %rax
	pushq	%rax
	movq	$1, %rax
	movq	%rax, %rcx
	popq	%rax
	addq	%rcx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	skip_ws_comment
	addq	$8, %rsp
	addq	$8, %rsp
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	xorq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L711:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L710
	leaq	-40(%rbp), %rax
	pushq	%rax
	movq	-24(%rbp), %rax
	pushq	%rax
	movq	$1, %rax
	movq	%rax, %rcx
	popq	%rax
	addq	%rcx, %rax
	pushq	%rax
	movq	-48(%rbp), %rax
	pushq	%rax
	movq	-24(%rbp), %rax
	movq	%rax, %rcx
	popq	%rax
	subq	%rcx, %rax
	pushq	%rax
	movq	$1, %rax
	movq	%rax, %rcx
	popq	%rax
	subq	%rcx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	subq	$8, %rsp
	movl	$0, %eax
	call	strndup
	addq	$8, %rsp
	addq	$16, %rsp
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
.L710:
.L705:
	movq	-32(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	free
	addq	$8, %rsp
	addq	$8, %rsp
	movq	-40(%rbp), %rax
	jmp	.Lepi_331
.Lepi_331:
	leave
	ret
	.size	parse_header_name, .-parse_header_name
	.text
	.type	write_pp_condition, @function
write_pp_condition:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$48, %rsp
	movq	%rdi, %rax
	movq	%rax, -8(%rbp)
	movq	%rsi, %rax
	movq	%rax, -16(%rbp)
	movq	%rdx, %rax
	movq	%rax, -24(%rbp)
	movq	%rcx, %rax
	movq	%rax, -32(%rbp)
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	$48, %rax
	pushq	%rax
	movslq	-16(%rbp), %rax
	movq	%rax, %rcx
	popq	%rax
	addq	%rcx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	buf_putc
	addq	$16, %rsp
	movq	-24(%rbp), %rax
	pushq	%rax
	movq	$1, %rax
	movq	%rax, %rcx
	popq	%rax
	addq	%rcx, %rax
	movq	%rax, -40(%rbp)
.L713:
	movq	-40(%rbp), %rax
	pushq	%rax
	movq	-32(%rbp), %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setb	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L714
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	$32, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	buf_putc
	addq	$16, %rsp
.L715:
	leaq	-40(%rbp), %rax
	movq	%rax, %rcx
	movq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movq	%rdx, (%rax)
	movq	%r8, %rax
	jmp	.L713
.L714:
.Lepi_333:
	leave
	ret
	.size	write_pp_condition, .-write_pp_condition
	.text
	.type	pp_subst_defined, @function
pp_subst_defined:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$448, %rsp
	movq	%rdi, %rax
	movq	%rax, -8(%rbp)
	movq	%rsi, %rax
	movq	%rax, -16(%rbp)
	leaq	-40(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	buf_init
	addq	$8, %rsp
	addq	$8, %rsp
	movq	-8(%rbp), %rax
	movq	%rax, -48(%rbp)
.L716:
	movq	-48(%rbp), %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L717
	movq	-48(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	pp_number_end
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, -56(%rbp)
	movq	-56(%rbp), %rax
	pushq	%rax
	movq	-48(%rbp), %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L719
	leaq	-40(%rbp), %rax
	pushq	%rax
	movq	-48(%rbp), %rax
	pushq	%rax
	movq	-56(%rbp), %rax
	pushq	%rax
	movq	-48(%rbp), %rax
	movq	%rax, %rcx
	popq	%rax
	subq	%rcx, %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	buf_putn
	addq	$8, %rsp
	addq	$24, %rsp
	leaq	-48(%rbp), %rax
	pushq	%rax
	movq	-56(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	jmp	.L716
.L719:
	movq	-48(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	pp_literal_quote
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, -64(%rbp)
	movq	-64(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L721
	leaq	-40(%rbp), %rax
	pushq	%rax
	movq	-48(%rbp), %rax
	pushq	%rax
	movq	-64(%rbp), %rax
	pushq	%rax
	movq	-48(%rbp), %rax
	movq	%rax, %rcx
	popq	%rax
	subq	%rcx, %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	buf_putn
	addq	$8, %rsp
	addq	$24, %rsp
	leaq	-48(%rbp), %rax
	pushq	%rax
	leaq	-40(%rbp), %rax
	pushq	%rax
	movq	-64(%rbp), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	subq	$8, %rsp
	movl	$0, %eax
	call	copy_literal
	addq	$8, %rsp
	addq	$16, %rsp
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	jmp	.L716
.L721:
	movq	-48(%rbp), %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movzbq	%dl, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	pp_is_ident_start
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, %rdx
	testq	%rdx, %rdx
	setne	%dl
	movzbq	%dl, %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L723
	movq	-48(%rbp), %rax
	movq	%rax, -72(%rbp)
.L724:
	movq	-72(%rbp), %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movzbq	%dl, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	pp_is_ident_char
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, %rdx
	testq	%rdx, %rdx
	setne	%dl
	movzbq	%dl, %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L725
	leaq	-72(%rbp), %rax
	movq	%rax, %rcx
	movq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movq	%rdx, (%rax)
	movq	%r8, %rax
	jmp	.L724
.L725:
	movq	-72(%rbp), %rax
	pushq	%rax
	movq	-48(%rbp), %rax
	movq	%rax, %rcx
	popq	%rax
	subq	%rcx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -80(%rbp)
	movslq	-80(%rbp), %rax
	pushq	%rax
	movq	$11, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L728
	movq	-48(%rbp), %rax
	pushq	%rax
	leaq	.LC54(%rip), %rax
	pushq	%rax
	movq	$11, %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	memcmp
	addq	$8, %rsp
	addq	$24, %rsp
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$0, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L728:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L727
	movq	-72(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	skip_ws_comment
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, -88(%rbp)
	movq	-88(%rbp), %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$40, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L729
	movq	-88(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	find_close_paren
	addq	$8, %rsp
	addq	$8, %rsp
	jmp	.L730
.L729:
	movq	$0, %rax
.L730:
	movq	%rax, -96(%rbp)
	movq	-96(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L732
	movq	-88(%rbp), %rax
	pushq	%rax
	movq	$1, %rax
	movq	%rax, %rcx
	popq	%rax
	addq	%rcx, %rax
	pushq	%rax
	movq	-96(%rbp), %rax
	pushq	%rax
	movq	-88(%rbp), %rax
	movq	%rax, %rcx
	popq	%rax
	subq	%rcx, %rax
	pushq	%rax
	movq	$1, %rax
	movq	%rax, %rcx
	popq	%rax
	subq	%rcx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	strndup
	addq	$16, %rsp
	movq	%rax, -104(%rbp)
	movq	$0, %rax
	pushq	%rax
	movq	-104(%rbp), %rax
	pushq	%rax
	movq	-16(%rbp), %rax
	pushq	%rax
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	24(%rsp), %rdi
	movq	16(%rsp), %rsi
	movq	8(%rsp), %rdx
	movq	0(%rsp), %rcx
	movl	$0, %eax
	call	process_embed
	addq	$32, %rsp
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -112(%rbp)
	movq	-104(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	free
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	-40(%rbp), %rax
	pushq	%rax
	movslq	-112(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-48(%rbp), %rax
	pushq	%rax
	movq	-96(%rbp), %rax
	pushq	%rax
	movq	$1, %rax
	movq	%rax, %rcx
	popq	%rax
	addq	%rcx, %rax
	pushq	%rax
	movq	24(%rsp), %rdi
	movq	16(%rsp), %rsi
	movq	8(%rsp), %rdx
	movq	0(%rsp), %rcx
	movl	$0, %eax
	call	write_pp_condition
	addq	$32, %rsp
	leaq	-48(%rbp), %rax
	pushq	%rax
	movq	-96(%rbp), %rax
	pushq	%rax
	movq	$1, %rax
	movq	%rax, %rcx
	popq	%rax
	addq	%rcx, %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	jmp	.L716
.L732:
.L727:
	movslq	-80(%rbp), %rax
	pushq	%rax
	movq	$13, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L735
	movq	-48(%rbp), %rax
	pushq	%rax
	leaq	.LC55(%rip), %rax
	pushq	%rax
	movq	$13, %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	memcmp
	addq	$8, %rsp
	addq	$24, %rsp
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$0, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L735:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L734
	movq	-72(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	skip_ws_comment
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, -120(%rbp)
	movq	-120(%rbp), %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$40, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L736
	movq	-120(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	find_close_paren
	addq	$8, %rsp
	addq	$8, %rsp
	jmp	.L737
.L736:
	movq	$0, %rax
.L737:
	movq	%rax, -128(%rbp)
	movq	-128(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L739
	movq	-120(%rbp), %rax
	pushq	%rax
	movq	$1, %rax
	movq	%rax, %rcx
	popq	%rax
	addq	%rcx, %rax
	pushq	%rax
	movq	-128(%rbp), %rax
	pushq	%rax
	movq	-120(%rbp), %rax
	movq	%rax, %rcx
	popq	%rax
	subq	%rcx, %rax
	pushq	%rax
	movq	$1, %rax
	movq	%rax, %rcx
	popq	%rax
	subq	%rcx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	strndup
	addq	$16, %rsp
	movq	%rax, -136(%rbp)
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, -144(%rbp)
	movq	-136(%rbp), %rax
	pushq	%rax
	leaq	-144(%rbp), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	parse_header_name
	addq	$16, %rsp
	movq	%rax, -152(%rbp)
	movq	-152(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L741
	leaq	-40(%rbp), %rax
	pushq	%rax
	movq	-152(%rbp), %rax
	pushq	%rax
	movzbl	-144(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	pushq	%rax
	movq	-16(%rbp), %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	movl	$0, %eax
	call	pp_include_exists
	addq	$24, %rsp
	movq	%rax, %rdx
	testq	%rdx, %rdx
	setne	%dl
	movzbq	%dl, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-48(%rbp), %rax
	pushq	%rax
	movq	-128(%rbp), %rax
	pushq	%rax
	movq	$1, %rax
	movq	%rax, %rcx
	popq	%rax
	addq	%rcx, %rax
	pushq	%rax
	movq	24(%rsp), %rdi
	movq	16(%rsp), %rsi
	movq	8(%rsp), %rdx
	movq	0(%rsp), %rcx
	movl	$0, %eax
	call	write_pp_condition
	addq	$32, %rsp
	movq	-152(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	free
	addq	$8, %rsp
	addq	$8, %rsp
	movq	-136(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	free
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	-48(%rbp), %rax
	pushq	%rax
	movq	-128(%rbp), %rax
	pushq	%rax
	movq	$1, %rax
	movq	%rax, %rcx
	popq	%rax
	addq	%rcx, %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	jmp	.L716
.L741:
	movq	-136(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	free
	addq	$8, %rsp
	addq	$8, %rsp
.L739:
.L734:
	movslq	-80(%rbp), %rax
	pushq	%rax
	movq	$18, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L745
	movq	-48(%rbp), %rax
	pushq	%rax
	leaq	.LC56(%rip), %rax
	pushq	%rax
	movq	$18, %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	memcmp
	addq	$8, %rsp
	addq	$24, %rsp
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$0, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L745:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L744
	movslq	-80(%rbp), %rax
	pushq	%rax
	movq	$15, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L746
	movq	-48(%rbp), %rax
	pushq	%rax
	leaq	.LC57(%rip), %rax
	pushq	%rax
	movq	$15, %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	memcmp
	addq	$8, %rsp
	addq	$24, %rsp
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$0, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L746:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L744:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L743
	movq	-72(%rbp), %rax
	movq	%rax, -160(%rbp)
.L747:
	movq	-160(%rbp), %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$32, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L749
	movq	-160(%rbp), %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$9, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L749:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L748
	leaq	-160(%rbp), %rax
	movq	%rax, %rcx
	movq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movq	%rdx, (%rax)
	movq	%r8, %rax
	jmp	.L747
.L748:
	movq	-160(%rbp), %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$40, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L751
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -168(%rbp)
.L752:
	movq	-160(%rbp), %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L753
	movq	-160(%rbp), %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$40, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L754
	leaq	-168(%rbp), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
	jmp	.L755
.L754:
	movq	-160(%rbp), %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$41, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L757
	leaq	-168(%rbp), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	subq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
	movslq	-168(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	xorq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L759
	leaq	-160(%rbp), %rax
	movq	%rax, %rcx
	movq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movq	%rdx, (%rax)
	movq	%r8, %rax
	jmp	.L753
.L759:
.L757:
.L755:
	leaq	-160(%rbp), %rax
	movq	%rax, %rcx
	movq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movq	%rdx, (%rax)
	movq	%r8, %rax
	jmp	.L752
.L753:
.L751:
	leaq	-40(%rbp), %rax
	pushq	%rax
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-48(%rbp), %rax
	pushq	%rax
	movq	-160(%rbp), %rax
	pushq	%rax
	movq	24(%rsp), %rdi
	movq	16(%rsp), %rsi
	movq	8(%rsp), %rdx
	movq	0(%rsp), %rcx
	movl	$0, %eax
	call	write_pp_condition
	addq	$32, %rsp
	leaq	-48(%rbp), %rax
	pushq	%rax
	movq	-160(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	jmp	.L716
.L743:
	movslq	-80(%rbp), %rax
	pushq	%rax
	movq	$7, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L762
	movq	-48(%rbp), %rax
	pushq	%rax
	leaq	.LC50(%rip), %rax
	pushq	%rax
	movq	$7, %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	memcmp
	addq	$8, %rsp
	addq	$24, %rsp
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$0, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L762:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L761
	movq	-72(%rbp), %rax
	movq	%rax, -176(%rbp)
.L763:
	movq	-176(%rbp), %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$32, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L765
	movq	-176(%rbp), %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$9, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L765:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L764
	leaq	-176(%rbp), %rax
	movq	%rax, %rcx
	movq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movq	%rdx, (%rax)
	movq	%r8, %rax
	jmp	.L763
.L764:
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, -184(%rbp)
	movq	-176(%rbp), %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$40, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L767
	leaq	-184(%rbp), %rax
	pushq	%rax
	movq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, %rdx
	popq	%rax
	movb	%dl, (%rax)
	movq	%rdx, %rax
	leaq	-176(%rbp), %rax
	movq	%rax, %rcx
	movq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movq	%rdx, (%rax)
	movq	%r8, %rax
.L768:
	movq	-176(%rbp), %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$32, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L770
	movq	-176(%rbp), %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$9, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L770:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L769
	leaq	-176(%rbp), %rax
	movq	%rax, %rcx
	movq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movq	%rdx, (%rax)
	movq	%r8, %rax
	jmp	.L768
.L769:
.L767:
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -448(%rbp)
.L771:
	movq	-176(%rbp), %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movzbq	%dl, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	pp_is_ident_char
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, %rdx
	testq	%rdx, %rdx
	setne	%dl
	movzbq	%dl, %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L773
	movslq	-448(%rbp), %rax
	pushq	%rax
	movq	$256, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$1, %rax
	movq	%rax, %rcx
	popq	%rax
	subq	%rcx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setl	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L773:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L772
	leaq	-448(%rbp), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
	movq	%rax, %rcx
	pushq	%rcx
	leaq	-440(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	pushq	%rax
	leaq	-176(%rbp), %rax
	movq	%rax, %rcx
	movq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movq	%rdx, (%rax)
	movq	%r8, %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movsbq	%dl, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movb	%dl, (%rax)
	movq	%rdx, %rax
	jmp	.L771
.L772:
	movslq	-448(%rbp), %rax
	movq	%rax, %rcx
	pushq	%rcx
	leaq	-440(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	pushq	%rax
	movq	$0, %rax
	movq	%rax, %rdx
	movsbq	%dl, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movb	%dl, (%rax)
	movq	%rdx, %rax
	movzbl	-184(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L775
.L776:
	movq	-176(%rbp), %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$32, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L778
	movq	-176(%rbp), %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$9, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L778:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L777
	leaq	-176(%rbp), %rax
	movq	%rax, %rcx
	movq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movq	%rdx, (%rax)
	movq	%r8, %rax
	jmp	.L776
.L777:
	movq	-176(%rbp), %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$41, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L780
	leaq	-176(%rbp), %rax
	movq	%rax, %rcx
	movq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movq	%rdx, (%rax)
	movq	%r8, %rax
.L780:
.L775:
	leaq	-40(%rbp), %rax
	pushq	%rax
	movslq	-448(%rbp), %rax
	pushq	%rax
	movq	$0, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setg	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L781
	leaq	-440(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	movl	$0, %eax
	call	macro_defined
	addq	$8, %rsp
	movq	%rax, %rdx
	testq	%rdx, %rdx
	setne	%dl
	movzbq	%dl, %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L781:
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-48(%rbp), %rax
	pushq	%rax
	movq	-176(%rbp), %rax
	pushq	%rax
	movq	24(%rsp), %rdi
	movq	16(%rsp), %rsi
	movq	8(%rsp), %rdx
	movq	0(%rsp), %rcx
	movl	$0, %eax
	call	write_pp_condition
	addq	$32, %rsp
	leaq	-48(%rbp), %rax
	pushq	%rax
	movq	-176(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	jmp	.L716
.L761:
	leaq	-40(%rbp), %rax
	pushq	%rax
	movq	-48(%rbp), %rax
	pushq	%rax
	movslq	-80(%rbp), %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	buf_putn
	addq	$8, %rsp
	addq	$24, %rsp
	leaq	-48(%rbp), %rax
	pushq	%rax
	movq	-72(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	jmp	.L716
.L723:
	leaq	-40(%rbp), %rax
	pushq	%rax
	leaq	-48(%rbp), %rax
	movq	%rax, %rcx
	movq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movq	%rdx, (%rax)
	movq	%r8, %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	buf_putc
	addq	$16, %rsp
	jmp	.L716
.L717:
	leaq	-40(%rbp), %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L782
	leaq	-40(%rbp), %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	jmp	.L783
.L782:
	leaq	.LC46(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	strdup
	addq	$8, %rsp
	addq	$8, %rsp
.L783:
	jmp	.Lepi_334
.Lepi_334:
	leave
	ret
	.size	pp_subst_defined, .-pp_subst_defined
	.text
	.type	eval_if_expr, @function
eval_if_expr:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$147552, %rsp
	movq	%rdi, %rax
	movq	%rax, -8(%rbp)
	movq	%rsi, %rax
	movq	%rax, -16(%rbp)
	movq	%rdx, %rax
	movq	%rax, -24(%rbp)
	movq	-8(%rbp), %rax
	pushq	%rax
	leaq	-147480(%rbp), %rax
	pushq	%rax
	movq	$2048, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	e_tokenize
	addq	$8, %rsp
	addq	$24, %rsp
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -147488(%rbp)
	movslq	-147488(%rbp), %rax
	pushq	%rax
	movq	$0, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setl	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L785
	movq	-16(%rbp), %rax
	pushq	%rax
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, %rdx
	popq	%rax
	movb	%dl, (%rax)
	movq	%rdx, %rax
	movq	$0, %rax
	jmp	.Lepi_335
.L785:
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -147496(%rbp)
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -147504(%rbp)
.L786:
	movslq	-147504(%rbp), %rax
	pushq	%rax
	movslq	-147488(%rbp), %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setl	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L787
	movslq	-147504(%rbp), %rax
	movq	%rax, %rcx
	imulq	$72, %rcx, %rcx
	pushq	%rcx
	leaq	-147480(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$3, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L791
	movslq	-147504(%rbp), %rax
	movq	%rax, %rcx
	imulq	$72, %rcx, %rcx
	pushq	%rcx
	leaq	-147480(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	addq	$68, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$0, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L791:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L790
	jmp	.L788
.L790:
	leaq	-147496(%rbp), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
	movq	%rax, %rcx
	imulq	$72, %rcx, %rcx
	pushq	%rcx
	leaq	-147480(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	pushq	%rax
	movslq	-147504(%rbp), %rax
	movq	%rax, %rcx
	imulq	$72, %rcx, %rcx
	pushq	%rcx
	leaq	-147480(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movq	%rax, %rsi
	popq	%rax
	movq	0(%rsi), %rdx
	movq	%rdx, 0(%rax)
	movq	8(%rsi), %rdx
	movq	%rdx, 8(%rax)
	movq	16(%rsi), %rdx
	movq	%rdx, 16(%rax)
	movq	24(%rsi), %rdx
	movq	%rdx, 24(%rax)
	movq	32(%rsi), %rdx
	movq	%rdx, 32(%rax)
	movq	40(%rsi), %rdx
	movq	%rdx, 40(%rax)
	movq	48(%rsi), %rdx
	movq	%rdx, 48(%rax)
	movq	56(%rsi), %rdx
	movq	%rdx, 56(%rax)
	movq	64(%rsi), %rdx
	movq	%rdx, 64(%rax)
.L788:
	leaq	-147504(%rbp), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
	jmp	.L786
.L787:
	movq	$0, -147528(%rbp)
	movq	$0, -147520(%rbp)
	movq	$0, -147512(%rbp)
	leaq	-147480(%rbp), %rax
	movq	%rax, %rdx
	leaq	-147528(%rbp), %rax
	movq	%rdx, (%rax)
	movslq	-147496(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	leaq	-147520(%rbp), %rax
	movl	%edx, (%rax)
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	leaq	-147516(%rbp), %rax
	movl	%edx, (%rax)
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, %rdx
	leaq	-147512(%rbp), %rax
	movb	%dl, (%rax)
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, %rdx
	leaq	-147511(%rbp), %rax
	movb	%dl, (%rax)
	movq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, -147536(%rbp)
	leaq	-147528(%rbp), %rax
	pushq	%rax
	leaq	-147536(%rbp), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	e_parse_ternary
	addq	$16, %rsp
	movq	%rax, -147544(%rbp)
	movzbl	-147536(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L792
	leaq	-147528(%rbp), %rax
	addq	$12, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movslq	-147496(%rbp), %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L792:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, -147552(%rbp)
	movq	-16(%rbp), %rax
	pushq	%rax
	movzbl	-147552(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, %rdx
	popq	%rax
	movb	%dl, (%rax)
	movq	%rdx, %rax
	movq	-24(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L794
	movq	-24(%rbp), %rax
	pushq	%rax
	leaq	-147528(%rbp), %rax
	addq	$17, %rax
	movzbl	(%rax), %edx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, %rdx
	popq	%rax
	movb	%dl, (%rax)
	movq	%rdx, %rax
.L794:
	movq	-147544(%rbp), %rax
	jmp	.Lepi_335
.Lepi_335:
	leave
	ret
	.size	eval_if_expr, .-eval_if_expr
	.text
	.type	file_exists, @function
file_exists:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$16, %rsp
	movq	%rdi, %rax
	movq	%rax, -8(%rbp)
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	access
	addq	$16, %rsp
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$0, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_336
.Lepi_336:
	leave
	ret
	.size	file_exists, .-file_exists
	.text
	.type	exe_dir, @function
exe_dir:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$4112, %rsp
	leaq	.LC58(%rip), %rax
	pushq	%rax
	leaq	-4096(%rbp), %rax
	pushq	%rax
	movq	$4096, %rax
	pushq	%rax
	movq	$1, %rax
	movq	%rax, %rcx
	popq	%rax
	subq	%rcx, %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	readlink
	addq	$8, %rsp
	addq	$24, %rsp
	movq	%rax, -4104(%rbp)
	movq	-4104(%rbp), %rax
	pushq	%rax
	movq	$0, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setl	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L796
	movq	$0, %rax
	jmp	.Lepi_337
.L796:
	movq	-4104(%rbp), %rax
	movq	%rax, %rcx
	pushq	%rcx
	leaq	-4096(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	pushq	%rax
	movq	$0, %rax
	movq	%rax, %rdx
	movsbq	%dl, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movb	%dl, (%rax)
	movq	%rdx, %rax
	leaq	-4096(%rbp), %rax
	pushq	%rax
	movq	$47, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	strrchr
	addq	$16, %rsp
	movq	%rax, -4112(%rbp)
	movq	-4112(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	xorq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L798
	movq	$0, %rax
	jmp	.Lepi_337
.L798:
	movq	-4112(%rbp), %rax
	pushq	%rax
	movq	$0, %rax
	movq	%rax, %rdx
	movsbq	%dl, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movb	%dl, (%rax)
	movq	%rdx, %rax
	leaq	-4096(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	strdup
	addq	$8, %rsp
	addq	$8, %rsp
	jmp	.Lepi_337
.Lepi_337:
	leave
	ret
	.size	exe_dir, .-exe_dir
	.text
	.globl	pp_add_include_dir
	.type	pp_add_include_dir, @function
pp_add_include_dir:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$16, %rsp
	movq	%rdi, %rax
	movq	%rax, -8(%rbp)
	movq	-8(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	xorq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L800
	jmp	.Lepi_338
.L800:
	leaq	g_user_dirs(%rip), %rax
	pushq	%rax
	movq	g_user_dirs(%rip), %rax
	pushq	%rax
	movq	$8, %rax
	pushq	%rax
	movslq	g_n_user_dirs(%rip), %rax
	pushq	%rax
	movq	$1, %rax
	movq	%rax, %rcx
	popq	%rax
	addq	%rcx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rcx
	popq	%rax
	imulq	%rcx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	subq	$8, %rsp
	movl	$0, %eax
	call	xrealloc
	addq	$8, %rsp
	addq	$16, %rsp
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	leaq	g_n_user_dirs(%rip), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
	movq	%rax, %rcx
	imulq	$8, %rcx, %rcx
	pushq	%rcx
	movq	g_user_dirs(%rip), %rax
	popq	%rcx
	addq	%rcx, %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	movl	$0, %eax
	call	strdup
	addq	$8, %rsp
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
.Lepi_338:
	leave
	ret
	.size	pp_add_include_dir, .-pp_add_include_dir
	.text
	.globl	pp_add_define
	.type	pp_add_define, @function
pp_add_define:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$16, %rsp
	movq	%rdi, %rax
	movq	%rax, -8(%rbp)
	movq	-8(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	xorq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L802
	jmp	.Lepi_339
.L802:
	leaq	g_user_defines(%rip), %rax
	pushq	%rax
	movq	g_user_defines(%rip), %rax
	pushq	%rax
	movq	$8, %rax
	pushq	%rax
	movslq	g_n_user_defines(%rip), %rax
	pushq	%rax
	movq	$1, %rax
	movq	%rax, %rcx
	popq	%rax
	addq	%rcx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rcx
	popq	%rax
	imulq	%rcx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	subq	$8, %rsp
	movl	$0, %eax
	call	xrealloc
	addq	$8, %rsp
	addq	$16, %rsp
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	leaq	g_n_user_defines(%rip), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
	movq	%rax, %rcx
	imulq	$8, %rcx, %rcx
	pushq	%rcx
	movq	g_user_defines(%rip), %rax
	popq	%rcx
	addq	%rcx, %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	movl	$0, %eax
	call	strdup
	addq	$8, %rsp
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
.Lepi_339:
	leave
	ret
	.size	pp_add_define, .-pp_add_define
	.text
	.type	init_include_dirs, @function
init_include_dirs:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$4128, %rsp
	movl	$0, %eax
	call	exe_dir
	addq	$0, %rsp
	movq	%rax, -8(%rbp)
	movq	-8(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L804
	leaq	-4104(%rbp), %rax
	pushq	%rax
	movq	$4096, %rax
	pushq	%rax
	leaq	.LC59(%rip), %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	24(%rsp), %rdi
	movq	16(%rsp), %rsi
	movq	8(%rsp), %rdx
	movq	0(%rsp), %rcx
	movl	$0, %eax
	call	snprintf
	addq	$32, %rsp
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	leaq	-4104(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	file_exists
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, %rdx
	testq	%rdx, %rdx
	setne	%dl
	movzbq	%dl, %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L806
	leaq	g_builtin_dirs(%rip), %rax
	pushq	%rax
	movq	g_builtin_dirs(%rip), %rax
	pushq	%rax
	movq	$8, %rax
	pushq	%rax
	movslq	g_n_builtin_dirs(%rip), %rax
	pushq	%rax
	movq	$1, %rax
	movq	%rax, %rcx
	popq	%rax
	addq	%rcx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rcx
	popq	%rax
	imulq	%rcx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	subq	$8, %rsp
	movl	$0, %eax
	call	xrealloc
	addq	$8, %rsp
	addq	$16, %rsp
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	leaq	g_n_builtin_dirs(%rip), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
	movq	%rax, %rcx
	imulq	$8, %rcx, %rcx
	pushq	%rcx
	movq	g_builtin_dirs(%rip), %rax
	popq	%rcx
	addq	%rcx, %rax
	pushq	%rax
	leaq	-4104(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	movl	$0, %eax
	call	strdup
	addq	$8, %rsp
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
.L806:
	leaq	-4104(%rbp), %rax
	pushq	%rax
	movq	$4096, %rax
	pushq	%rax
	leaq	.LC60(%rip), %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	24(%rsp), %rdi
	movq	16(%rsp), %rsi
	movq	8(%rsp), %rdx
	movq	0(%rsp), %rcx
	movl	$0, %eax
	call	snprintf
	addq	$32, %rsp
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	leaq	-4104(%rbp), %rax
	pushq	%rax
	movq	$0, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	realpath
	addq	$16, %rsp
	movq	%rax, -4112(%rbp)
	movq	-4112(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L809
	movq	-4112(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	file_exists
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, %rdx
	testq	%rdx, %rdx
	setne	%dl
	movzbq	%dl, %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L809:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L807
	leaq	g_builtin_dirs(%rip), %rax
	pushq	%rax
	movq	g_builtin_dirs(%rip), %rax
	pushq	%rax
	movq	$8, %rax
	pushq	%rax
	movslq	g_n_builtin_dirs(%rip), %rax
	pushq	%rax
	movq	$1, %rax
	movq	%rax, %rcx
	popq	%rax
	addq	%rcx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rcx
	popq	%rax
	imulq	%rcx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	subq	$8, %rsp
	movl	$0, %eax
	call	xrealloc
	addq	$8, %rsp
	addq	$16, %rsp
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	leaq	g_n_builtin_dirs(%rip), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
	movq	%rax, %rcx
	imulq	$8, %rcx, %rcx
	pushq	%rcx
	movq	g_builtin_dirs(%rip), %rax
	popq	%rcx
	addq	%rcx, %rax
	pushq	%rax
	movq	-4112(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	movl	$0, %eax
	call	strdup
	addq	$8, %rsp
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	-4112(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	free
	addq	$8, %rsp
	addq	$8, %rsp
	jmp	.L808
.L807:
	movq	-4112(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	free
	addq	$8, %rsp
	addq	$8, %rsp
.L808:
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	free
	addq	$8, %rsp
	addq	$8, %rsp
.L804:
	leaq	.LC61(%rip), %rax
	movq	%rax, -4120(%rbp)
	movq	-4120(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	file_exists
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, %rdx
	testq	%rdx, %rdx
	setne	%dl
	movzbq	%dl, %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L811
	leaq	g_builtin_dirs(%rip), %rax
	pushq	%rax
	movq	g_builtin_dirs(%rip), %rax
	pushq	%rax
	movq	$8, %rax
	pushq	%rax
	movslq	g_n_builtin_dirs(%rip), %rax
	pushq	%rax
	movq	$1, %rax
	movq	%rax, %rcx
	popq	%rax
	addq	%rcx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rcx
	popq	%rax
	imulq	%rcx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	subq	$8, %rsp
	movl	$0, %eax
	call	xrealloc
	addq	$8, %rsp
	addq	$16, %rsp
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	leaq	g_n_builtin_dirs(%rip), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
	movq	%rax, %rcx
	imulq	$8, %rcx, %rcx
	pushq	%rcx
	movq	g_builtin_dirs(%rip), %rax
	popq	%rcx
	addq	%rcx, %rax
	pushq	%rax
	movq	-4120(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	movl	$0, %eax
	call	strdup
	addq	$8, %rsp
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
.L811:
	movq	$0, %rax
	movq	%rax, -4128(%rbp)
.L812:
	movq	-4128(%rbp), %rax
	pushq	%rax
	movq	$24, %rax
	pushq	%rax
	movq	$8, %rax
	movq	%rax, %rcx
	popq	%rax
	xorl	%edx, %edx
	divq	%rcx
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setb	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L813
	movq	-4128(%rbp), %rax
	movq	%rax, %rcx
	imulq	$8, %rcx, %rcx
	pushq	%rcx
	leaq	__st_0_sys_dirs(%rip), %rax
	popq	%rcx
	addq	%rcx, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	file_exists
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, %rdx
	testq	%rdx, %rdx
	setne	%dl
	movzbq	%dl, %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L816
	leaq	g_system_dirs(%rip), %rax
	pushq	%rax
	movq	g_system_dirs(%rip), %rax
	pushq	%rax
	movq	$8, %rax
	pushq	%rax
	movslq	g_n_system_dirs(%rip), %rax
	pushq	%rax
	movq	$1, %rax
	movq	%rax, %rcx
	popq	%rax
	addq	%rcx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rcx
	popq	%rax
	imulq	%rcx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	subq	$8, %rsp
	movl	$0, %eax
	call	xrealloc
	addq	$8, %rsp
	addq	$16, %rsp
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	leaq	g_n_system_dirs(%rip), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
	movq	%rax, %rcx
	imulq	$8, %rcx, %rcx
	pushq	%rcx
	movq	g_system_dirs(%rip), %rax
	popq	%rcx
	addq	%rcx, %rax
	pushq	%rax
	movq	-4128(%rbp), %rax
	movq	%rax, %rcx
	imulq	$8, %rcx, %rcx
	pushq	%rcx
	leaq	__st_0_sys_dirs(%rip), %rax
	popq	%rcx
	addq	%rcx, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	movl	$0, %eax
	call	strdup
	addq	$8, %rsp
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
.L816:
.L814:
	leaq	-4128(%rbp), %rax
	movq	%rax, %rcx
	movq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movq	%rdx, (%rax)
	movq	%r8, %rax
	jmp	.L812
.L813:
.Lepi_340:
	leave
	ret
	.size	init_include_dirs, .-init_include_dirs
	.text
	.type	cur_dir_of, @function
cur_dir_of:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$32, %rsp
	movq	%rdi, %rax
	movq	%rax, -8(%rbp)
	movq	-8(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	xorq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L818
	leaq	.LC62(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	strdup
	addq	$8, %rsp
	addq	$8, %rsp
	jmp	.Lepi_341
.L818:
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	$47, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	strrchr
	addq	$16, %rsp
	movq	%rax, -16(%rbp)
	movq	-16(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	xorq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L820
	leaq	.LC62(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	strdup
	addq	$8, %rsp
	addq	$8, %rsp
	jmp	.Lepi_341
.L820:
	movq	-16(%rbp), %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	movq	%rax, %rcx
	popq	%rax
	subq	%rcx, %rax
	movq	%rax, -24(%rbp)
	movq	-24(%rbp), %rax
	pushq	%rax
	movq	$0, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L822
	leaq	.LC28(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	strdup
	addq	$8, %rsp
	addq	$8, %rsp
	jmp	.Lepi_341
.L822:
	movq	-24(%rbp), %rax
	pushq	%rax
	movq	$1, %rax
	movq	%rax, %rcx
	popq	%rax
	addq	%rcx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	xmalloc
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, -32(%rbp)
	movq	-32(%rbp), %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	-24(%rbp), %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	memcpy
	addq	$8, %rsp
	addq	$24, %rsp
	movq	-24(%rbp), %rax
	movq	%rax, %rcx
	pushq	%rcx
	movq	-32(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	pushq	%rax
	movq	$0, %rax
	movq	%rax, %rdx
	movsbq	%dl, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movb	%dl, (%rax)
	movq	%rdx, %rax
	movq	-32(%rbp), %rax
	jmp	.Lepi_341
.Lepi_341:
	leave
	ret
	.size	cur_dir_of, .-cur_dir_of
	.text
	.type	resolve_include, @function
resolve_include:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$12336, %rsp
	movq	%rdi, %rax
	movq	%rax, -8(%rbp)
	movq	%rsi, %rax
	movq	%rax, -16(%rbp)
	movq	%rdx, %rax
	movq	%rax, -24(%rbp)
	movq	%rcx, %rax
	movq	%rax, -32(%rbp)
	movq	-8(%rbp), %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$47, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L825
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	file_exists
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, %rdx
	testq	%rdx, %rdx
	setne	%dl
	movzbq	%dl, %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L825:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L824
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	strdup
	addq	$8, %rsp
	addq	$8, %rsp
	jmp	.Lepi_342
.L824:
	movzbl	-24(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L828
	movq	-16(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L828:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L827
	leaq	-4128(%rbp), %rax
	pushq	%rax
	movq	$4096, %rax
	pushq	%rax
	leaq	.LC53(%rip), %rax
	pushq	%rax
	movq	-16(%rbp), %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	32(%rsp), %rdi
	movq	24(%rsp), %rsi
	movq	16(%rsp), %rdx
	movq	8(%rsp), %rcx
	movq	0(%rsp), %r8
	subq	$8, %rsp
	movl	$0, %eax
	call	snprintf
	addq	$8, %rsp
	addq	$40, %rsp
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	leaq	-4128(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	file_exists
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, %rdx
	testq	%rdx, %rdx
	setne	%dl
	movzbq	%dl, %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L830
	leaq	-4128(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	strdup
	addq	$8, %rsp
	addq	$8, %rsp
	jmp	.Lepi_342
.L830:
.L827:
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -4136(%rbp)
.L831:
	movslq	-4136(%rbp), %rax
	pushq	%rax
	movslq	g_n_builtin_dirs(%rip), %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setl	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L832
	leaq	-8232(%rbp), %rax
	pushq	%rax
	movq	$4096, %rax
	pushq	%rax
	leaq	.LC53(%rip), %rax
	pushq	%rax
	movslq	-4136(%rbp), %rax
	movq	%rax, %rcx
	imulq	$8, %rcx, %rcx
	pushq	%rcx
	movq	g_builtin_dirs(%rip), %rax
	popq	%rcx
	addq	%rcx, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	32(%rsp), %rdi
	movq	24(%rsp), %rsi
	movq	16(%rsp), %rdx
	movq	8(%rsp), %rcx
	movq	0(%rsp), %r8
	subq	$8, %rsp
	movl	$0, %eax
	call	snprintf
	addq	$8, %rsp
	addq	$40, %rsp
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	leaq	-8232(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	file_exists
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, %rdx
	testq	%rdx, %rdx
	setne	%dl
	movzbq	%dl, %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L835
	leaq	-8232(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	strdup
	addq	$8, %rsp
	addq	$8, %rsp
	jmp	.Lepi_342
.L835:
.L833:
	leaq	-4136(%rbp), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
	jmp	.L831
.L832:
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -8240(%rbp)
.L836:
	movslq	-8240(%rbp), %rax
	pushq	%rax
	movslq	g_n_system_dirs(%rip), %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setl	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L837
	leaq	-12336(%rbp), %rax
	pushq	%rax
	movq	$4096, %rax
	pushq	%rax
	leaq	.LC53(%rip), %rax
	pushq	%rax
	movslq	-8240(%rbp), %rax
	movq	%rax, %rcx
	imulq	$8, %rcx, %rcx
	pushq	%rcx
	movq	g_system_dirs(%rip), %rax
	popq	%rcx
	addq	%rcx, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	32(%rsp), %rdi
	movq	24(%rsp), %rsi
	movq	16(%rsp), %rdx
	movq	8(%rsp), %rcx
	movq	0(%rsp), %r8
	subq	$8, %rsp
	movl	$0, %eax
	call	snprintf
	addq	$8, %rsp
	addq	$40, %rsp
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	leaq	-12336(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	file_exists
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, %rdx
	testq	%rdx, %rdx
	setne	%dl
	movzbq	%dl, %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L840
	leaq	-12336(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	strdup
	addq	$8, %rsp
	addq	$8, %rsp
	jmp	.Lepi_342
.L840:
.L838:
	leaq	-8240(%rbp), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
	jmp	.L836
.L837:
	movslq	-32(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L842
	movslq	-32(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	leaq	.LC63(%rip), %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	24(%rsp), %rdi
	movq	16(%rsp), %rsi
	movq	8(%rsp), %rdx
	movq	0(%rsp), %rcx
	movl	$0, %eax
	call	diag_error
	addq	$32, %rsp
.L842:
	movq	$0, %rax
	jmp	.Lepi_342
.Lepi_342:
	leave
	ret
	.size	resolve_include, .-resolve_include
	.text
	.type	process_embed, @function
process_embed:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$4368, %rsp
	movq	%rdi, %rax
	movq	%rax, -8(%rbp)
	movq	%rsi, %rax
	movq	%rax, -16(%rbp)
	movq	%rdx, %rax
	movq	%rax, -24(%rbp)
	movq	%rcx, %rax
	movq	%rax, -32(%rbp)
	movq	-16(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	skip_ws_comment
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, -40(%rbp)
	movq	$0, %rax
	movq	%rax, -48(%rbp)
	movq	-40(%rbp), %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$34, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L845
	movq	-40(%rbp), %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$60, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L845:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L844
	leaq	-48(%rbp), %rax
	pushq	%rax
	movq	-40(%rbp), %rax
	pushq	%rax
	movq	$48, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	subq	$8, %rsp
	movl	$0, %eax
	call	expand_string
	addq	$8, %rsp
	addq	$16, %rsp
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	leaq	-40(%rbp), %rax
	pushq	%rax
	movq	-48(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	movl	$0, %eax
	call	skip_ws_comment
	addq	$8, %rsp
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
.L844:
	movq	-40(%rbp), %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$34, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, -56(%rbp)
	movq	$0, %rax
	movq	%rax, -64(%rbp)
	movzbl	-56(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L848
	movq	-40(%rbp), %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$60, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L848:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L847
	leaq	-64(%rbp), %rax
	pushq	%rax
	movq	-40(%rbp), %rax
	pushq	%rax
	movq	$1, %rax
	movq	%rax, %rcx
	popq	%rax
	addq	%rcx, %rax
	pushq	%rax
	movzbl	-56(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L849
	movq	$34, %rax
	jmp	.L850
.L849:
	movq	$62, %rax
.L850:
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	subq	$8, %rsp
	movl	$0, %eax
	call	strchr
	addq	$8, %rsp
	addq	$16, %rsp
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
.L847:
	movq	-64(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	xorq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L853
	movq	-64(%rbp), %rax
	pushq	%rax
	movq	-40(%rbp), %rax
	pushq	%rax
	movq	$1, %rax
	movq	%rax, %rcx
	popq	%rax
	addq	%rcx, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L853:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L852
	movq	-8(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L855
	movslq	-32(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	leaq	.LC64(%rip), %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	diag_error
	addq	$8, %rsp
	addq	$24, %rsp
.L855:
	movq	-48(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	free
	addq	$8, %rsp
	addq	$8, %rsp
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	jmp	.Lepi_343
.L852:
	movq	-40(%rbp), %rax
	pushq	%rax
	movq	$1, %rax
	movq	%rax, %rcx
	popq	%rax
	addq	%rcx, %rax
	pushq	%rax
	movq	-64(%rbp), %rax
	pushq	%rax
	movq	-40(%rbp), %rax
	movq	%rax, %rcx
	popq	%rax
	subq	%rcx, %rax
	pushq	%rax
	movq	$1, %rax
	movq	%rax, %rcx
	popq	%rax
	subq	%rcx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	strndup
	addq	$16, %rsp
	movq	%rax, -72(%rbp)
	movq	-64(%rbp), %rax
	pushq	%rax
	movq	$1, %rax
	movq	%rax, %rcx
	popq	%rax
	addq	%rcx, %rax
	pushq	%rax
	movq	$48, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	expand_string
	addq	$16, %rsp
	movq	%rax, -80(%rbp)
	movq	-48(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	free
	addq	$8, %rsp
	addq	$8, %rsp
	movq	$0, -112(%rbp)
	movq	$0, -104(%rbp)
	movq	$0, -96(%rbp)
	movq	$0, -88(%rbp)
	movq	$0, %rax
	movq	%rax, %rdx
	leaq	-112(%rbp), %rax
	movq	%rdx, (%rax)
	movq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, -120(%rbp)
	leaq	-40(%rbp), %rax
	pushq	%rax
	movq	-80(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	movl	$0, %eax
	call	skip_ws_comment
	addq	$8, %rsp
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
.L856:
	movq	-40(%rbp), %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L857
	movq	-40(%rbp), %rax
	movq	%rax, -128(%rbp)
.L859:
	movq	-128(%rbp), %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movzbq	%dl, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	pp_is_ident_char
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, %rdx
	testq	%rdx, %rdx
	setne	%dl
	movzbq	%dl, %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L860
	leaq	-128(%rbp), %rax
	movq	%rax, %rcx
	movq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movq	%rdx, (%rax)
	movq	%r8, %rax
	jmp	.L859
.L860:
	movq	-128(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	skip_ws_comment
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, -136(%rbp)
	movq	-40(%rbp), %rax
	movq	%rax, -144(%rbp)
	movq	-128(%rbp), %rax
	pushq	%rax
	movq	-40(%rbp), %rax
	movq	%rax, %rcx
	popq	%rax
	subq	%rcx, %rax
	movq	%rax, -152(%rbp)
	movq	-152(%rbp), %rax
	pushq	%rax
	movq	$4, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	seta	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L866
	movq	$0, %rax
	movq	%rax, %rcx
	pushq	%rcx
	movq	-40(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$95, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L866:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L865
	movq	$1, %rax
	movq	%rax, %rcx
	pushq	%rcx
	movq	-40(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$95, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L865:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L864
	movq	$1, %rax
	negq	%rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rcx
	pushq	%rcx
	movq	-128(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$95, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L864:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L863
	movq	$2, %rax
	negq	%rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rcx
	pushq	%rcx
	movq	-128(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$95, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L863:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L862
	leaq	-144(%rbp), %rax
	pushq	%rax
	movq	(%rax), %rdx
	pushq	%rdx
	movq	$2, %rax
	movq	%rax, %rcx
	popq	%rax
	addq	%rcx, %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	leaq	-152(%rbp), %rax
	pushq	%rax
	movq	(%rax), %rdx
	pushq	%rdx
	movq	$4, %rax
	movq	%rax, %rcx
	popq	%rax
	subq	%rcx, %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
.L862:
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -160(%rbp)
.L867:
	movslq	-160(%rbp), %rax
	pushq	%rax
	movq	$4, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setl	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L868
	movslq	-160(%rbp), %rax
	movq	%rax, %rcx
	imulq	$8, %rcx, %rcx
	pushq	%rcx
	leaq	__st_1_keywords(%rip), %rax
	popq	%rcx
	addq	%rcx, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	strlen
	addq	$8, %rsp
	addq	$8, %rsp
	pushq	%rax
	movq	-152(%rbp), %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L872
	movq	-144(%rbp), %rax
	pushq	%rax
	movslq	-160(%rbp), %rax
	movq	%rax, %rcx
	imulq	$8, %rcx, %rcx
	pushq	%rcx
	leaq	__st_1_keywords(%rip), %rax
	popq	%rcx
	addq	%rcx, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-152(%rbp), %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	memcmp
	addq	$8, %rsp
	addq	$24, %rsp
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$0, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L872:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L871
	jmp	.L868
.L871:
.L869:
	leaq	-160(%rbp), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
	jmp	.L867
.L868:
	leaq	-64(%rbp), %rax
	pushq	%rax
	movq	-136(%rbp), %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$40, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L873
	movq	-136(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	movl	$0, %eax
	call	find_close_paren
	addq	$8, %rsp
	jmp	.L874
.L873:
	movq	$0, %rax
.L874:
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movslq	-160(%rbp), %rax
	pushq	%rax
	movq	$4, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L878
	movq	-64(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	xorq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L878:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L877
	movslq	-160(%rbp), %rax
	movq	%rax, %rcx
	imulq	$8, %rcx, %rcx
	pushq	%rcx
	leaq	-112(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L877:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L876
	leaq	-120(%rbp), %rax
	pushq	%rax
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, %rdx
	popq	%rax
	movb	%dl, (%rax)
	movq	%rdx, %rax
	jmp	.L857
.L876:
	movslq	-160(%rbp), %rax
	movq	%rax, %rcx
	imulq	$8, %rcx, %rcx
	pushq	%rcx
	leaq	-112(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	pushq	%rax
	movq	-136(%rbp), %rax
	pushq	%rax
	movq	$1, %rax
	movq	%rax, %rcx
	popq	%rax
	addq	%rcx, %rax
	pushq	%rax
	movq	-64(%rbp), %rax
	pushq	%rax
	movq	-136(%rbp), %rax
	movq	%rax, %rcx
	popq	%rax
	subq	%rcx, %rax
	pushq	%rax
	movq	$1, %rax
	movq	%rax, %rcx
	popq	%rax
	subq	%rcx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	subq	$8, %rsp
	movl	$0, %eax
	call	strndup
	addq	$8, %rsp
	addq	$16, %rsp
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
.L858:
	leaq	-40(%rbp), %rax
	pushq	%rax
	movq	-64(%rbp), %rax
	pushq	%rax
	movq	$1, %rax
	movq	%rax, %rcx
	popq	%rax
	addq	%rcx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	movl	$0, %eax
	call	skip_ws_comment
	addq	$8, %rsp
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	jmp	.L856
.L857:
	movq	$-1, %rax
	movq	%rax, -168(%rbp)
	movzbl	-120(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L881
	movq	$0, %rax
	movq	%rax, %rcx
	imulq	$8, %rcx, %rcx
	pushq	%rcx
	leaq	-112(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L881:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L880
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, -176(%rbp)
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, -184(%rbp)
	movq	$0, %rax
	movq	%rax, %rcx
	imulq	$8, %rcx, %rcx
	pushq	%rcx
	leaq	-112(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	leaq	-176(%rbp), %rax
	pushq	%rax
	leaq	-184(%rbp), %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	eval_if_expr
	addq	$8, %rsp
	addq	$24, %rsp
	movq	%rax, -192(%rbp)
	leaq	-120(%rbp), %rax
	pushq	%rax
	movzbl	-176(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L882
	movzbl	-184(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L883
	movq	-192(%rbp), %rax
	pushq	%rax
	movq	$0, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setge	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L883:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L882:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, %rdx
	popq	%rax
	movb	%dl, (%rax)
	movq	%rdx, %rax
	movzbl	-120(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L885
	leaq	-168(%rbp), %rax
	pushq	%rax
	movq	-192(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
.L885:
.L880:
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -200(%rbp)
	movzbl	-120(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L886
	movq	-72(%rbp), %rax
	pushq	%rax
	movq	-24(%rbp), %rax
	pushq	%rax
	movzbl	-56(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	pushq	%rax
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	24(%rsp), %rdi
	movq	16(%rsp), %rsi
	movq	8(%rsp), %rdx
	movq	0(%rsp), %rcx
	movl	$0, %eax
	call	resolve_include
	addq	$32, %rsp
	movq	%rax, -208(%rbp)
	movq	-208(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L888
	movq	-208(%rbp), %rax
	pushq	%rax
	leaq	.LC52(%rip), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	fopen
	addq	$16, %rsp
	jmp	.L889
.L888:
	movq	$0, %rax
.L889:
	movq	%rax, -216(%rbp)
	movq	-208(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	free
	addq	$8, %rsp
	addq	$8, %rsp
	movq	-216(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L891
	movq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, -4320(%rbp)
.L892:
	movq	-168(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L893
	movq	$4096, %rax
	movq	%rax, -4328(%rbp)
	movq	-168(%rbp), %rax
	pushq	%rax
	movq	-4328(%rbp), %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setb	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L895
	leaq	-4328(%rbp), %rax
	pushq	%rax
	movq	-168(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
.L895:
	movq	-8(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	xorq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L897
	leaq	-4328(%rbp), %rax
	pushq	%rax
	movq	$1, %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
.L897:
	leaq	-4312(%rbp), %rax
	pushq	%rax
	movq	$1, %rax
	pushq	%rax
	movq	-4328(%rbp), %rax
	pushq	%rax
	movq	-216(%rbp), %rax
	pushq	%rax
	movq	24(%rsp), %rdi
	movq	16(%rsp), %rsi
	movq	8(%rsp), %rdx
	movq	0(%rsp), %rcx
	movl	$0, %eax
	call	fread
	addq	$32, %rsp
	movq	%rax, -4336(%rbp)
	movq	-4336(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	xorq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L899
	jmp	.L893
.L899:
	movq	-8(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	xorq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L901
	leaq	-4320(%rbp), %rax
	pushq	%rax
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, %rdx
	popq	%rax
	movb	%dl, (%rax)
	movq	%rdx, %rax
	jmp	.L893
.L901:
	movzbl	-4320(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L904
	movq	$1, %rax
	movq	%rax, %rcx
	imulq	$8, %rcx, %rcx
	pushq	%rcx
	leaq	-112(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L904:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L903
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	$1, %rax
	movq	%rax, %rcx
	imulq	$8, %rcx, %rcx
	pushq	%rcx
	leaq	-112(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	buf_puts
	addq	$16, %rsp
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	$32, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	buf_putc
	addq	$16, %rsp
.L903:
	movq	$0, %rax
	movq	%rax, -4344(%rbp)
.L905:
	movq	-4344(%rbp), %rax
	pushq	%rax
	movq	-4336(%rbp), %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setb	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L906
	movzbl	-4320(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	xorq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L909
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	$44, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	buf_putc
	addq	$16, %rsp
.L909:
	leaq	-4352(%rbp), %rax
	pushq	%rax
	movq	$8, %rax
	pushq	%rax
	leaq	.LC65(%rip), %rax
	pushq	%rax
	movq	-4344(%rbp), %rax
	movq	%rax, %rcx
	pushq	%rcx
	leaq	-4312(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movzbl	(%rax), %edx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movl	%edx, %edx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movl	%edx, %edx
	movq	%rdx, %rax
	pushq	%rax
	movq	24(%rsp), %rdi
	movq	16(%rsp), %rsi
	movq	8(%rsp), %rdx
	movq	0(%rsp), %rcx
	movl	$0, %eax
	call	snprintf
	addq	$32, %rsp
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	-8(%rbp), %rax
	pushq	%rax
	leaq	-4352(%rbp), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	buf_puts
	addq	$16, %rsp
	leaq	-4320(%rbp), %rax
	pushq	%rax
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, %rdx
	popq	%rax
	movb	%dl, (%rax)
	movq	%rdx, %rax
.L907:
	leaq	-4344(%rbp), %rax
	movq	%rax, %rcx
	movq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movq	%rdx, (%rax)
	movq	%r8, %rax
	jmp	.L905
.L906:
	leaq	-168(%rbp), %rax
	pushq	%rax
	movq	(%rax), %rdx
	pushq	%rdx
	movq	-4336(%rbp), %rax
	movq	%rax, %rcx
	popq	%rax
	subq	%rcx, %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	jmp	.L892
.L893:
	movq	-216(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	ferror
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	xorq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L911
	leaq	-200(%rbp), %rax
	pushq	%rax
	movzbl	-4320(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L912
	movq	$2, %rax
	jmp	.L913
.L912:
	movq	$1, %rax
.L913:
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	movq	-8(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L917
	movzbl	-4320(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L917:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L916
	movq	$3, %rax
	movq	%rax, %rcx
	imulq	$8, %rcx, %rcx
	pushq	%rcx
	leaq	-112(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L916:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L915
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	$3, %rax
	movq	%rax, %rcx
	imulq	$8, %rcx, %rcx
	pushq	%rcx
	leaq	-112(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	buf_puts
	addq	$16, %rsp
.L915:
	movq	-8(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L921
	movzbl	-4320(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	xorq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L921:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L920
	movq	$2, %rax
	movq	%rax, %rcx
	imulq	$8, %rcx, %rcx
	pushq	%rcx
	leaq	-112(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L920:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L919
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	$32, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	buf_putc
	addq	$16, %rsp
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	$2, %rax
	movq	%rax, %rcx
	imulq	$8, %rcx, %rcx
	pushq	%rcx
	leaq	-112(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	buf_puts
	addq	$16, %rsp
.L919:
.L911:
	movq	-216(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	fclose
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
.L891:
	movslq	-200(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	xorq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L924
	movq	-8(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L924:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L923
	movslq	-32(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	leaq	.LC66(%rip), %rax
	pushq	%rax
	movq	-72(%rbp), %rax
	pushq	%rax
	movq	24(%rsp), %rdi
	movq	16(%rsp), %rsi
	movq	8(%rsp), %rdx
	movq	0(%rsp), %rcx
	movl	$0, %eax
	call	diag_error
	addq	$32, %rsp
.L923:
	jmp	.L887
.L886:
	movq	-8(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L926
	movslq	-32(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	leaq	.LC67(%rip), %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	diag_error
	addq	$8, %rsp
	addq	$24, %rsp
.L926:
.L887:
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -4360(%rbp)
.L927:
	movslq	-4360(%rbp), %rax
	pushq	%rax
	movq	$4, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setl	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L928
	movslq	-4360(%rbp), %rax
	movq	%rax, %rcx
	imulq	$8, %rcx, %rcx
	pushq	%rcx
	leaq	-112(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	free
	addq	$8, %rsp
	addq	$8, %rsp
.L929:
	leaq	-4360(%rbp), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
	jmp	.L927
.L928:
	movq	-80(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	free
	addq	$8, %rsp
	addq	$8, %rsp
	movq	-72(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	free
	addq	$8, %rsp
	addq	$8, %rsp
	movslq	-200(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	jmp	.Lepi_343
.Lepi_343:
	leave
	ret
	.size	process_embed, .-process_embed
	.text
	.type	once_add, @function
once_add:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$32, %rsp
	movq	%rdi, %rax
	movq	%rax, -8(%rbp)
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	$0, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	realpath
	addq	$16, %rsp
	movq	%rax, -16(%rbp)
	movq	-16(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L930
	movq	-16(%rbp), %rax
	jmp	.L931
.L930:
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	strdup
	addq	$8, %rsp
	addq	$8, %rsp
.L931:
	movq	%rax, -24(%rbp)
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -32(%rbp)
.L932:
	movslq	-32(%rbp), %rax
	pushq	%rax
	movslq	g_n_once_files(%rip), %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setl	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L933
	movslq	-32(%rbp), %rax
	movq	%rax, %rcx
	imulq	$8, %rcx, %rcx
	pushq	%rcx
	leaq	g_once_files(%rip), %rax
	popq	%rcx
	addq	%rcx, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-24(%rbp), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	strcmp
	addq	$16, %rsp
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$0, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L936
	movq	-24(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	free
	addq	$8, %rsp
	addq	$8, %rsp
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_344
.L936:
.L934:
	leaq	-32(%rbp), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
	jmp	.L932
.L933:
	movslq	g_n_once_files(%rip), %rax
	pushq	%rax
	movq	$512, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setl	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L937
	leaq	g_n_once_files(%rip), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
	movq	%rax, %rcx
	imulq	$8, %rcx, %rcx
	pushq	%rcx
	leaq	g_once_files(%rip), %rax
	popq	%rcx
	addq	%rcx, %rax
	pushq	%rax
	movq	-24(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	jmp	.L938
.L937:
	movq	-24(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	free
	addq	$8, %rsp
	addq	$8, %rsp
.L938:
	movq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_344
.Lepi_344:
	leave
	ret
	.size	once_add, .-once_add
	.text
	.type	once_seen, @function
once_seen:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$48, %rsp
	movq	%rdi, %rax
	movq	%rax, -8(%rbp)
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	$0, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	realpath
	addq	$16, %rsp
	movq	%rax, -16(%rbp)
	movq	-16(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L939
	movq	-16(%rbp), %rax
	jmp	.L940
.L939:
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	strdup
	addq	$8, %rsp
	addq	$8, %rsp
.L940:
	movq	%rax, -24(%rbp)
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, -32(%rbp)
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -40(%rbp)
.L941:
	movslq	-40(%rbp), %rax
	pushq	%rax
	movslq	g_n_once_files(%rip), %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setl	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L942
	movslq	-40(%rbp), %rax
	movq	%rax, %rcx
	imulq	$8, %rcx, %rcx
	pushq	%rcx
	leaq	g_once_files(%rip), %rax
	popq	%rcx
	addq	%rcx, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-24(%rbp), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	strcmp
	addq	$16, %rsp
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$0, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L945
	leaq	-32(%rbp), %rax
	pushq	%rax
	movq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, %rdx
	popq	%rax
	movb	%dl, (%rax)
	movq	%rdx, %rax
	jmp	.L942
.L945:
.L943:
	leaq	-40(%rbp), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
	jmp	.L941
.L942:
	movq	-24(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	free
	addq	$8, %rsp
	addq	$8, %rsp
	movzbl	-32(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_345
.Lepi_345:
	leave
	ret
	.size	once_seen, .-once_seen
	.text
	.type	frames_emit, @function
frames_emit:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$16, %rsp
	movq	%rdi, %rax
	movq	%rax, -8(%rbp)
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -16(%rbp)
.L946:
	movslq	-16(%rbp), %rax
	pushq	%rax
	movslq	-8(%rbp), %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setl	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L947
	movslq	-16(%rbp), %rax
	movq	%rax, %rcx
	imulq	$3, %rcx, %rcx
	pushq	%rcx
	leaq	g_frames(%rip), %rax
	popq	%rcx
	addq	%rcx, %rax
	movzbl	(%rax), %edx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	xorq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L950
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_346
.L950:
.L948:
	leaq	-16(%rbp), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
	jmp	.L946
.L947:
	movq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_346
.Lepi_346:
	leave
	ret
	.size	frames_emit, .-frames_emit
	.text
	.type	push_frame, @function
push_frame:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$16, %rsp
	movq	%rdi, %rax
	movq	%rax, -8(%rbp)
	movq	%rsi, %rax
	movq	%rax, -16(%rbp)
	movslq	g_n_frames(%rip), %rax
	pushq	%rax
	movq	$256, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setge	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L952
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	leaq	.LC68(%rip), %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	diag_error
	addq	$8, %rsp
	addq	$24, %rsp
	jmp	.Lepi_347
.L952:
	movslq	g_n_frames(%rip), %rax
	movq	%rax, %rcx
	imulq	$3, %rcx, %rcx
	pushq	%rcx
	leaq	g_frames(%rip), %rax
	popq	%rcx
	addq	%rcx, %rax
	pushq	%rax
	movzbl	-8(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, %rdx
	popq	%rax
	movb	%dl, (%rax)
	movq	%rdx, %rax
	movslq	g_n_frames(%rip), %rax
	movq	%rax, %rcx
	imulq	$3, %rcx, %rcx
	pushq	%rcx
	leaq	g_frames(%rip), %rax
	popq	%rcx
	addq	%rcx, %rax
	addq	$1, %rax
	pushq	%rax
	movzbl	-16(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, %rdx
	popq	%rax
	movb	%dl, (%rax)
	movq	%rdx, %rax
	movslq	g_n_frames(%rip), %rax
	movq	%rax, %rcx
	imulq	$3, %rcx, %rcx
	pushq	%rcx
	leaq	g_frames(%rip), %rax
	popq	%rcx
	addq	%rcx, %rax
	addq	$2, %rax
	pushq	%rax
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, %rdx
	popq	%rax
	movb	%dl, (%rax)
	movq	%rdx, %rax
	leaq	g_n_frames(%rip), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
.Lepi_347:
	leave
	ret
	.size	push_frame, .-push_frame
	.text
	.type	pop_frame, @function
pop_frame:
	pushq	%rbp
	movq	%rsp, %rbp
	movslq	g_n_frames(%rip), %rax
	pushq	%rax
	movq	$0, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setg	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L954
	leaq	g_n_frames(%rip), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	subq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
.L954:
.Lepi_348:
	leave
	ret
	.size	pop_frame, .-pop_frame
	.text
	.type	top_frame, @function
top_frame:
	pushq	%rbp
	movq	%rsp, %rbp
	movslq	g_n_frames(%rip), %rax
	pushq	%rax
	movq	$0, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setle	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L956
	movq	$0, %rax
	jmp	.Lepi_349
.L956:
	movslq	g_n_frames(%rip), %rax
	pushq	%rax
	movq	$1, %rax
	movq	%rax, %rcx
	popq	%rax
	subq	%rcx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rcx
	imulq	$3, %rcx, %rcx
	pushq	%rcx
	leaq	g_frames(%rip), %rax
	popq	%rcx
	addq	%rcx, %rax
	jmp	.Lepi_349
.Lepi_349:
	leave
	ret
	.size	top_frame, .-top_frame
	.text
	.type	load_file_text, @function
load_file_text:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$48, %rsp
	movq	%rdi, %rax
	movq	%rax, -8(%rbp)
	movq	%rsi, %rax
	movq	%rax, -16(%rbp)
	movq	-8(%rbp), %rax
	pushq	%rax
	leaq	.LC52(%rip), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	fopen
	addq	$16, %rsp
	movq	%rax, -24(%rbp)
	movq	-24(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	xorq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L958
	movq	-16(%rbp), %rax
	pushq	%rax
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, %rdx
	popq	%rax
	movb	%dl, (%rax)
	movq	%rdx, %rax
	movq	$0, %rax
	jmp	.Lepi_350
.L958:
	movq	-24(%rbp), %rax
	pushq	%rax
	movq	$0, %rax
	pushq	%rax
	movq	$2, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	fseek
	addq	$8, %rsp
	addq	$24, %rsp
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	-24(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	ftell
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, -32(%rbp)
	movq	-24(%rbp), %rax
	pushq	%rax
	movq	$0, %rax
	pushq	%rax
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	fseek
	addq	$8, %rsp
	addq	$24, %rsp
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	-32(%rbp), %rax
	pushq	%rax
	movq	$0, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setl	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L961
	movq	-32(%rbp), %rax
	pushq	%rax
	movq	$64, %rax
	pushq	%rax
	movq	$1024, %rax
	movq	%rax, %rcx
	popq	%rax
	imulq	%rcx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$1024, %rax
	movq	%rax, %rcx
	popq	%rax
	imulq	%rcx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setg	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L961:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L960
	movq	-24(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	fclose
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	-16(%rbp), %rax
	pushq	%rax
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, %rdx
	popq	%rax
	movb	%dl, (%rax)
	movq	%rdx, %rax
	movq	$0, %rax
	jmp	.Lepi_350
.L960:
	movq	-32(%rbp), %rax
	pushq	%rax
	movq	$1, %rax
	movq	%rax, %rcx
	popq	%rax
	addq	%rcx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	xmalloc
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, -40(%rbp)
	movq	-40(%rbp), %rax
	pushq	%rax
	movq	$1, %rax
	pushq	%rax
	movq	-32(%rbp), %rax
	pushq	%rax
	movq	-24(%rbp), %rax
	pushq	%rax
	movq	24(%rsp), %rdi
	movq	16(%rsp), %rsi
	movq	8(%rsp), %rdx
	movq	0(%rsp), %rcx
	movl	$0, %eax
	call	fread
	addq	$32, %rsp
	pushq	%rax
	movq	-32(%rbp), %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L963
	movq	-40(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	free
	addq	$8, %rsp
	addq	$8, %rsp
	movq	-24(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	fclose
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	-16(%rbp), %rax
	pushq	%rax
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, %rdx
	popq	%rax
	movb	%dl, (%rax)
	movq	%rdx, %rax
	movq	$0, %rax
	jmp	.Lepi_350
.L963:
	movq	-32(%rbp), %rax
	movq	%rax, %rcx
	pushq	%rcx
	movq	-40(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	pushq	%rax
	movq	$0, %rax
	movq	%rax, %rdx
	movsbq	%dl, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movb	%dl, (%rax)
	movq	%rdx, %rax
	movq	-24(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	fclose
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	-16(%rbp), %rax
	pushq	%rax
	movq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, %rdx
	popq	%rax
	movb	%dl, (%rax)
	movq	%rdx, %rax
	movq	-40(%rbp), %rax
	jmp	.Lepi_350
.Lepi_350:
	leave
	ret
	.size	load_file_text, .-load_file_text
	.text
	.type	strip_comments, @function
strip_comments:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$64, %rsp
	movq	%rdi, %rax
	movq	%rax, -8(%rbp)
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	strlen
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, -16(%rbp)
	movq	-16(%rbp), %rax
	pushq	%rax
	movq	$1, %rax
	movq	%rax, %rcx
	popq	%rax
	addq	%rcx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	xmalloc
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, -24(%rbp)
	movq	$0, %rax
	movq	%rax, -32(%rbp)
	movq	$0, %rax
	movq	%rax, -40(%rbp)
.L964:
	movq	-40(%rbp), %rax
	pushq	%rax
	movq	-16(%rbp), %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setb	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L965
	movq	-40(%rbp), %rax
	movq	%rax, %rcx
	pushq	%rcx
	movq	-8(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$47, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L968
	movq	-40(%rbp), %rax
	pushq	%rax
	movq	$1, %rax
	movq	%rax, %rcx
	popq	%rax
	addq	%rcx, %rax
	movq	%rax, %rcx
	pushq	%rcx
	movq	-8(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$47, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L968:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L967
.L969:
	movq	-40(%rbp), %rax
	pushq	%rax
	movq	-16(%rbp), %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setb	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L971
	movq	-40(%rbp), %rax
	movq	%rax, %rcx
	pushq	%rcx
	movq	-8(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$10, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L971:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L970
	leaq	-32(%rbp), %rax
	movq	%rax, %rcx
	movq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movq	%rdx, (%rax)
	movq	%r8, %rax
	movq	%rax, %rcx
	pushq	%rcx
	movq	-24(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	pushq	%rax
	movq	$32, %rax
	movq	%rax, %rdx
	movsbq	%dl, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movb	%dl, (%rax)
	movq	%rdx, %rax
	leaq	-40(%rbp), %rax
	movq	%rax, %rcx
	movq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movq	%rdx, (%rax)
	movq	%r8, %rax
	jmp	.L969
.L970:
	jmp	.L964
.L967:
	movq	-40(%rbp), %rax
	movq	%rax, %rcx
	pushq	%rcx
	movq	-8(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$47, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L974
	movq	-40(%rbp), %rax
	pushq	%rax
	movq	$1, %rax
	movq	%rax, %rcx
	popq	%rax
	addq	%rcx, %rax
	movq	%rax, %rcx
	pushq	%rcx
	movq	-8(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$42, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L974:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L973
	leaq	-32(%rbp), %rax
	movq	%rax, %rcx
	movq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movq	%rdx, (%rax)
	movq	%r8, %rax
	movq	%rax, %rcx
	pushq	%rcx
	movq	-24(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	pushq	%rax
	movq	$32, %rax
	movq	%rax, %rdx
	movsbq	%dl, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movb	%dl, (%rax)
	movq	%rdx, %rax
	leaq	-32(%rbp), %rax
	movq	%rax, %rcx
	movq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movq	%rdx, (%rax)
	movq	%r8, %rax
	movq	%rax, %rcx
	pushq	%rcx
	movq	-24(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	pushq	%rax
	movq	$32, %rax
	movq	%rax, %rdx
	movsbq	%dl, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movb	%dl, (%rax)
	movq	%rdx, %rax
	leaq	-40(%rbp), %rax
	pushq	%rax
	movq	(%rax), %rdx
	pushq	%rdx
	movq	$2, %rax
	movq	%rax, %rcx
	popq	%rax
	addq	%rcx, %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
.L975:
	movq	-40(%rbp), %rax
	pushq	%rax
	movq	-16(%rbp), %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setb	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L977
	movq	-40(%rbp), %rax
	movq	%rax, %rcx
	pushq	%rcx
	movq	-8(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$42, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L978
	movq	-40(%rbp), %rax
	pushq	%rax
	movq	$1, %rax
	movq	%rax, %rcx
	popq	%rax
	addq	%rcx, %rax
	movq	%rax, %rcx
	pushq	%rcx
	movq	-8(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$47, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L978:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	xorq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L977:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L976
	movq	-40(%rbp), %rax
	movq	%rax, %rcx
	pushq	%rcx
	movq	-8(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$10, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L979
	leaq	-32(%rbp), %rax
	movq	%rax, %rcx
	movq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movq	%rdx, (%rax)
	movq	%r8, %rax
	movq	%rax, %rcx
	pushq	%rcx
	movq	-24(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	pushq	%rax
	movq	$10, %rax
	movq	%rax, %rdx
	movsbq	%dl, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movb	%dl, (%rax)
	movq	%rdx, %rax
	jmp	.L980
.L979:
	leaq	-32(%rbp), %rax
	movq	%rax, %rcx
	movq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movq	%rdx, (%rax)
	movq	%r8, %rax
	movq	%rax, %rcx
	pushq	%rcx
	movq	-24(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	pushq	%rax
	movq	$32, %rax
	movq	%rax, %rdx
	movsbq	%dl, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movb	%dl, (%rax)
	movq	%rdx, %rax
.L980:
	leaq	-40(%rbp), %rax
	movq	%rax, %rcx
	movq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movq	%rdx, (%rax)
	movq	%r8, %rax
	jmp	.L975
.L976:
	movq	-40(%rbp), %rax
	pushq	%rax
	movq	-16(%rbp), %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setb	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L982
	leaq	-32(%rbp), %rax
	movq	%rax, %rcx
	movq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movq	%rdx, (%rax)
	movq	%r8, %rax
	movq	%rax, %rcx
	pushq	%rcx
	movq	-24(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	pushq	%rax
	movq	$32, %rax
	movq	%rax, %rdx
	movsbq	%dl, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movb	%dl, (%rax)
	movq	%rdx, %rax
	leaq	-32(%rbp), %rax
	movq	%rax, %rcx
	movq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movq	%rdx, (%rax)
	movq	%r8, %rax
	movq	%rax, %rcx
	pushq	%rcx
	movq	-24(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	pushq	%rax
	movq	$32, %rax
	movq	%rax, %rdx
	movsbq	%dl, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movb	%dl, (%rax)
	movq	%rdx, %rax
	leaq	-40(%rbp), %rax
	pushq	%rax
	movq	(%rax), %rdx
	pushq	%rdx
	movq	$2, %rax
	movq	%rax, %rcx
	popq	%rax
	addq	%rcx, %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
.L982:
	jmp	.L964
.L973:
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	-40(%rbp), %rax
	movq	%rax, %rcx
	popq	%rax
	addq	%rcx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	pp_number_end
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, -48(%rbp)
	movq	-48(%rbp), %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	-40(%rbp), %rax
	movq	%rax, %rcx
	popq	%rax
	addq	%rcx, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L984
	movq	-48(%rbp), %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	-40(%rbp), %rax
	movq	%rax, %rcx
	popq	%rax
	addq	%rcx, %rax
	movq	%rax, %rcx
	popq	%rax
	subq	%rcx, %rax
	movq	%rax, -56(%rbp)
	movq	-24(%rbp), %rax
	pushq	%rax
	movq	-32(%rbp), %rax
	movq	%rax, %rcx
	popq	%rax
	addq	%rcx, %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	-40(%rbp), %rax
	movq	%rax, %rcx
	popq	%rax
	addq	%rcx, %rax
	pushq	%rax
	movq	-56(%rbp), %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	memcpy
	addq	$8, %rsp
	addq	$24, %rsp
	leaq	-40(%rbp), %rax
	pushq	%rax
	movq	(%rax), %rdx
	pushq	%rdx
	movq	-56(%rbp), %rax
	movq	%rax, %rcx
	popq	%rax
	addq	%rcx, %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	leaq	-32(%rbp), %rax
	pushq	%rax
	movq	(%rax), %rdx
	pushq	%rdx
	movq	-56(%rbp), %rax
	movq	%rax, %rcx
	popq	%rax
	addq	%rcx, %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	jmp	.L964
.L984:
	movq	-40(%rbp), %rax
	movq	%rax, %rcx
	pushq	%rcx
	movq	-8(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$34, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L987
	movq	-40(%rbp), %rax
	movq	%rax, %rcx
	pushq	%rcx
	movq	-8(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$39, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L987:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L986
	leaq	-40(%rbp), %rax
	movq	%rax, %rcx
	movq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movq	%rdx, (%rax)
	movq	%r8, %rax
	movq	%rax, %rcx
	pushq	%rcx
	movq	-8(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movsbq	%dl, %rdx
	movq	%rdx, %rax
	movq	%rax, -64(%rbp)
	leaq	-32(%rbp), %rax
	movq	%rax, %rcx
	movq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movq	%rdx, (%rax)
	movq	%r8, %rax
	movq	%rax, %rcx
	pushq	%rcx
	movq	-24(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	pushq	%rax
	movsbq	-64(%rbp), %rax
	movq	%rax, %rdx
	movsbq	%dl, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movb	%dl, (%rax)
	movq	%rdx, %rax
.L988:
	movq	-40(%rbp), %rax
	pushq	%rax
	movq	-16(%rbp), %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setb	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L989
	movq	-40(%rbp), %rax
	movq	%rax, %rcx
	pushq	%rcx
	movq	-8(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$92, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L992
	movq	-40(%rbp), %rax
	pushq	%rax
	movq	$1, %rax
	movq	%rax, %rcx
	popq	%rax
	addq	%rcx, %rax
	pushq	%rax
	movq	-16(%rbp), %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setb	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L992:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L991
	leaq	-32(%rbp), %rax
	movq	%rax, %rcx
	movq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movq	%rdx, (%rax)
	movq	%r8, %rax
	movq	%rax, %rcx
	pushq	%rcx
	movq	-24(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	pushq	%rax
	leaq	-40(%rbp), %rax
	movq	%rax, %rcx
	movq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movq	%rdx, (%rax)
	movq	%r8, %rax
	movq	%rax, %rcx
	pushq	%rcx
	movq	-8(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movsbq	%dl, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movb	%dl, (%rax)
	movq	%rdx, %rax
	leaq	-32(%rbp), %rax
	movq	%rax, %rcx
	movq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movq	%rdx, (%rax)
	movq	%r8, %rax
	movq	%rax, %rcx
	pushq	%rcx
	movq	-24(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	pushq	%rax
	leaq	-40(%rbp), %rax
	movq	%rax, %rcx
	movq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movq	%rdx, (%rax)
	movq	%r8, %rax
	movq	%rax, %rcx
	pushq	%rcx
	movq	-8(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movsbq	%dl, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movb	%dl, (%rax)
	movq	%rdx, %rax
	jmp	.L988
.L991:
	movq	-40(%rbp), %rax
	movq	%rax, %rcx
	pushq	%rcx
	movq	-8(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movsbq	-64(%rbp), %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L994
	leaq	-32(%rbp), %rax
	movq	%rax, %rcx
	movq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movq	%rdx, (%rax)
	movq	%r8, %rax
	movq	%rax, %rcx
	pushq	%rcx
	movq	-24(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	pushq	%rax
	leaq	-40(%rbp), %rax
	movq	%rax, %rcx
	movq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movq	%rdx, (%rax)
	movq	%r8, %rax
	movq	%rax, %rcx
	pushq	%rcx
	movq	-8(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movsbq	%dl, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movb	%dl, (%rax)
	movq	%rdx, %rax
	jmp	.L989
.L994:
	movq	-40(%rbp), %rax
	movq	%rax, %rcx
	pushq	%rcx
	movq	-8(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$10, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L996
	leaq	-32(%rbp), %rax
	movq	%rax, %rcx
	movq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movq	%rdx, (%rax)
	movq	%r8, %rax
	movq	%rax, %rcx
	pushq	%rcx
	movq	-24(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	pushq	%rax
	movq	$10, %rax
	movq	%rax, %rdx
	movsbq	%dl, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movb	%dl, (%rax)
	movq	%rdx, %rax
	leaq	-40(%rbp), %rax
	movq	%rax, %rcx
	movq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movq	%rdx, (%rax)
	movq	%r8, %rax
	jmp	.L989
.L996:
	leaq	-32(%rbp), %rax
	movq	%rax, %rcx
	movq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movq	%rdx, (%rax)
	movq	%r8, %rax
	movq	%rax, %rcx
	pushq	%rcx
	movq	-24(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	pushq	%rax
	leaq	-40(%rbp), %rax
	movq	%rax, %rcx
	movq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movq	%rdx, (%rax)
	movq	%r8, %rax
	movq	%rax, %rcx
	pushq	%rcx
	movq	-8(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movsbq	%dl, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movb	%dl, (%rax)
	movq	%rdx, %rax
	jmp	.L988
.L989:
	jmp	.L964
.L986:
	leaq	-32(%rbp), %rax
	movq	%rax, %rcx
	movq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movq	%rdx, (%rax)
	movq	%r8, %rax
	movq	%rax, %rcx
	pushq	%rcx
	movq	-24(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	pushq	%rax
	leaq	-40(%rbp), %rax
	movq	%rax, %rcx
	movq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movq	%rdx, (%rax)
	movq	%r8, %rax
	movq	%rax, %rcx
	pushq	%rcx
	movq	-8(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movsbq	%dl, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movb	%dl, (%rax)
	movq	%rdx, %rax
	jmp	.L964
.L965:
	movq	-32(%rbp), %rax
	movq	%rax, %rcx
	pushq	%rcx
	movq	-24(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	pushq	%rax
	movq	$0, %rax
	movq	%rax, %rdx
	movsbq	%dl, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movb	%dl, (%rax)
	movq	%rdx, %rax
	movq	-24(%rbp), %rax
	jmp	.Lepi_351
.Lepi_351:
	leave
	ret
	.size	strip_comments, .-strip_comments
	.text
	.type	join_continuations, @function
join_continuations:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$80, %rsp
	movq	%rdi, %rax
	movq	%rax, -8(%rbp)
	movq	%rsi, %rax
	movq	%rax, -16(%rbp)
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	strlen
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, -24(%rbp)
	movq	-24(%rbp), %rax
	pushq	%rax
	movq	$1, %rax
	movq	%rax, %rcx
	popq	%rax
	addq	%rcx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	xmalloc
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, -32(%rbp)
	movq	-24(%rbp), %rax
	pushq	%rax
	movq	$2, %rax
	movq	%rax, %rcx
	popq	%rax
	addq	%rcx, %rax
	pushq	%rax
	movq	$4, %rax
	movq	%rax, %rcx
	popq	%rax
	imulq	%rcx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	xmalloc
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, -40(%rbp)
	movq	$1, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -48(%rbp)
	movq	$0, %rax
	movq	%rax, -56(%rbp)
	movq	$0, %rax
	movq	%rax, -64(%rbp)
.L997:
	movq	-64(%rbp), %rax
	pushq	%rax
	movq	-24(%rbp), %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setb	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L998
	movq	-64(%rbp), %rax
	movq	%rax, %rcx
	pushq	%rcx
	movq	-8(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$92, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1001
	movq	-64(%rbp), %rax
	pushq	%rax
	movq	$1, %rax
	movq	%rax, %rcx
	popq	%rax
	addq	%rcx, %rax
	movq	%rax, %rcx
	pushq	%rcx
	movq	-8(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$10, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L1001:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1000
	leaq	-64(%rbp), %rax
	pushq	%rax
	movq	(%rax), %rdx
	pushq	%rdx
	movq	$2, %rax
	movq	%rax, %rcx
	popq	%rax
	addq	%rcx, %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	leaq	-48(%rbp), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
	jmp	.L997
.L1000:
	movq	-64(%rbp), %rax
	movq	%rax, %rcx
	pushq	%rcx
	movq	-8(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$92, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1005
	movq	-64(%rbp), %rax
	pushq	%rax
	movq	$1, %rax
	movq	%rax, %rcx
	popq	%rax
	addq	%rcx, %rax
	movq	%rax, %rcx
	pushq	%rcx
	movq	-8(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$13, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L1005:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1004
	movq	-64(%rbp), %rax
	pushq	%rax
	movq	$2, %rax
	movq	%rax, %rcx
	popq	%rax
	addq	%rcx, %rax
	movq	%rax, %rcx
	pushq	%rcx
	movq	-8(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$10, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L1004:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1003
	leaq	-64(%rbp), %rax
	pushq	%rax
	movq	(%rax), %rdx
	pushq	%rdx
	movq	$3, %rax
	movq	%rax, %rcx
	popq	%rax
	addq	%rcx, %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	leaq	-48(%rbp), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
	jmp	.L997
.L1003:
	leaq	-64(%rbp), %rax
	movq	%rax, %rcx
	movq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movq	%rdx, (%rax)
	movq	%r8, %rax
	movq	%rax, %rcx
	pushq	%rcx
	movq	-8(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movsbq	%dl, %rdx
	movq	%rdx, %rax
	movq	%rax, -72(%rbp)
	movq	-56(%rbp), %rax
	movq	%rax, %rcx
	imulq	$4, %rcx, %rcx
	pushq	%rcx
	movq	-40(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	pushq	%rax
	movslq	-48(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	leaq	-56(%rbp), %rax
	movq	%rax, %rcx
	movq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movq	%rdx, (%rax)
	movq	%r8, %rax
	movq	%rax, %rcx
	pushq	%rcx
	movq	-32(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	pushq	%rax
	movsbq	-72(%rbp), %rax
	movq	%rax, %rdx
	movsbq	%dl, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movb	%dl, (%rax)
	movq	%rdx, %rax
	movsbq	-72(%rbp), %rax
	pushq	%rax
	movq	$10, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1007
	leaq	-48(%rbp), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
.L1007:
	jmp	.L997
.L998:
	movq	-56(%rbp), %rax
	movq	%rax, %rcx
	pushq	%rcx
	movq	-32(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	pushq	%rax
	movq	$0, %rax
	movq	%rax, %rdx
	movsbq	%dl, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movb	%dl, (%rax)
	movq	%rdx, %rax
	movq	-56(%rbp), %rax
	movq	%rax, %rcx
	imulq	$4, %rcx, %rcx
	pushq	%rcx
	movq	-40(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	pushq	%rax
	movslq	-48(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	movq	-56(%rbp), %rax
	pushq	%rax
	movq	$1, %rax
	movq	%rax, %rcx
	popq	%rax
	addq	%rcx, %rax
	movq	%rax, %rcx
	imulq	$4, %rcx, %rcx
	pushq	%rcx
	movq	-40(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	pushq	%rax
	movslq	-48(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	movq	-16(%rbp), %rax
	pushq	%rax
	movq	-40(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	-32(%rbp), %rax
	jmp	.Lepi_352
.Lepi_352:
	leave
	ret
	.size	join_continuations, .-join_continuations
	.text
	.type	split_lines, @function
split_lines:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$96, %rsp
	movq	%rdi, %rax
	movq	%rax, -8(%rbp)
	movq	%rsi, %rax
	movq	%rax, -16(%rbp)
	movq	%rdx, %rax
	movq	%rax, -24(%rbp)
	movq	$1, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -32(%rbp)
	movq	-8(%rbp), %rax
	movq	%rax, -40(%rbp)
.L1008:
	movq	-40(%rbp), %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1009
	movq	-40(%rbp), %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$10, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1012
	leaq	-32(%rbp), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
.L1012:
.L1010:
	leaq	-40(%rbp), %rax
	movq	%rax, %rcx
	movq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movq	%rdx, (%rax)
	movq	%r8, %rax
	jmp	.L1008
.L1009:
	movslq	-32(%rbp), %rax
	pushq	%rax
	movq	$8, %rax
	movq	%rax, %rcx
	popq	%rax
	imulq	%rcx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	xmalloc
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, -48(%rbp)
	movq	-8(%rbp), %rax
	movq	%rax, -56(%rbp)
	movq	-24(%rbp), %rax
	pushq	%rax
	movslq	-32(%rbp), %rax
	pushq	%rax
	movq	$8, %rax
	movq	%rax, %rcx
	popq	%rax
	imulq	%rcx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	movl	$0, %eax
	call	xmalloc
	addq	$8, %rsp
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -64(%rbp)
.L1013:
	movq	-56(%rbp), %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1014
	movq	-56(%rbp), %rax
	pushq	%rax
	movq	$10, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	strchr
	addq	$16, %rsp
	movq	%rax, -72(%rbp)
	movq	-72(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1015
	leaq	-80(%rbp), %rax
	pushq	%rax
	movq	-72(%rbp), %rax
	pushq	%rax
	movq	-56(%rbp), %rax
	movq	%rax, %rcx
	popq	%rax
	subq	%rcx, %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	jmp	.L1016
.L1015:
	leaq	-80(%rbp), %rax
	pushq	%rax
	movq	-56(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	movl	$0, %eax
	call	strlen
	addq	$8, %rsp
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
.L1016:
	movq	-80(%rbp), %rax
	pushq	%rax
	movq	$1, %rax
	movq	%rax, %rcx
	popq	%rax
	addq	%rcx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	xmalloc
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, -88(%rbp)
	movq	-88(%rbp), %rax
	pushq	%rax
	movq	-56(%rbp), %rax
	pushq	%rax
	movq	-80(%rbp), %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	memcpy
	addq	$8, %rsp
	addq	$24, %rsp
	movq	-80(%rbp), %rax
	movq	%rax, %rcx
	pushq	%rcx
	movq	-88(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	pushq	%rax
	movq	$0, %rax
	movq	%rax, %rdx
	movsbq	%dl, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movb	%dl, (%rax)
	movq	%rdx, %rax
	movq	-80(%rbp), %rax
	pushq	%rax
	movq	$0, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	seta	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1019
	movq	-80(%rbp), %rax
	pushq	%rax
	movq	$1, %rax
	movq	%rax, %rcx
	popq	%rax
	subq	%rcx, %rax
	movq	%rax, %rcx
	pushq	%rcx
	movq	-88(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$13, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L1019:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1018
	movq	-80(%rbp), %rax
	pushq	%rax
	movq	$1, %rax
	movq	%rax, %rcx
	popq	%rax
	subq	%rcx, %rax
	movq	%rax, %rcx
	pushq	%rcx
	movq	-88(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	pushq	%rax
	movq	$32, %rax
	movq	%rax, %rdx
	movsbq	%dl, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movb	%dl, (%rax)
	movq	%rdx, %rax
.L1018:
	movslq	-64(%rbp), %rax
	movq	%rax, %rcx
	imulq	$8, %rcx, %rcx
	pushq	%rcx
	movq	-24(%rbp), %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	popq	%rcx
	addq	%rcx, %rax
	pushq	%rax
	movq	-56(%rbp), %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	movq	%rax, %rcx
	popq	%rax
	subq	%rcx, %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	leaq	-64(%rbp), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
	movq	%rax, %rcx
	imulq	$8, %rcx, %rcx
	pushq	%rcx
	movq	-48(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	pushq	%rax
	movq	-88(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	-72(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	xorq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1021
	jmp	.L1014
.L1021:
	leaq	-56(%rbp), %rax
	pushq	%rax
	movq	-72(%rbp), %rax
	pushq	%rax
	movq	$1, %rax
	movq	%rax, %rcx
	popq	%rax
	addq	%rcx, %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	jmp	.L1013
.L1014:
	movq	-16(%rbp), %rax
	pushq	%rax
	movslq	-64(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	movq	-48(%rbp), %rax
	jmp	.Lepi_353
.Lepi_353:
	leave
	ret
	.size	split_lines, .-split_lines
	.text
	.type	free_lines, @function
free_lines:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$32, %rsp
	movq	%rdi, %rax
	movq	%rax, -8(%rbp)
	movq	%rsi, %rax
	movq	%rax, -16(%rbp)
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -24(%rbp)
.L1022:
	movslq	-24(%rbp), %rax
	pushq	%rax
	movslq	-16(%rbp), %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setl	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1023
	movslq	-24(%rbp), %rax
	movq	%rax, %rcx
	imulq	$8, %rcx, %rcx
	pushq	%rcx
	movq	-8(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	free
	addq	$8, %rsp
	addq	$8, %rsp
.L1024:
	leaq	-24(%rbp), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
	jmp	.L1022
.L1023:
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	free
	addq	$8, %rsp
	addq	$8, %rsp
.Lepi_354:
	leave
	ret
	.size	free_lines, .-free_lines
	.text
	.type	parse_directive, @function
parse_directive:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$96, %rsp
	movq	%rdi, %rax
	movq	%rax, -8(%rbp)
	movq	%rsi, %rax
	movq	%rax, -16(%rbp)
	movq	%rdx, %rax
	movq	%rax, -24(%rbp)
	movq	%rcx, %rax
	movq	%rax, -32(%rbp)
	movq	%r8, %rax
	movq	%rax, -40(%rbp)
	movq	%r9, %rax
	movq	%rax, -48(%rbp)
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	skip_ws_comment
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, -56(%rbp)
	movq	-56(%rbp), %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$35, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1026
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_355
.L1026:
	leaq	-56(%rbp), %rax
	movq	%rax, %rcx
	movq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movq	%rdx, (%rax)
	movq	%r8, %rax
	leaq	-56(%rbp), %rax
	pushq	%rax
	movq	-56(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	movl	$0, %eax
	call	skip_ws_comment
	addq	$8, %rsp
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	-56(%rbp), %rax
	movq	%rax, -64(%rbp)
.L1027:
	movq	-56(%rbp), %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movzbq	%dl, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	pp_is_ident_char
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, %rdx
	testq	%rdx, %rdx
	setne	%dl
	movzbq	%dl, %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1028
	leaq	-56(%rbp), %rax
	movq	%rax, %rcx
	movq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movq	%rdx, (%rax)
	movq	%r8, %rax
	jmp	.L1027
.L1028:
	movq	-56(%rbp), %rax
	pushq	%rax
	movq	-64(%rbp), %rax
	movq	%rax, %rcx
	popq	%rax
	subq	%rcx, %rax
	movq	%rax, -72(%rbp)
	movq	-72(%rbp), %rax
	pushq	%rax
	movq	-24(%rbp), %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setae	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1030
	leaq	-72(%rbp), %rax
	pushq	%rax
	movq	-24(%rbp), %rax
	pushq	%rax
	movq	$1, %rax
	movq	%rax, %rcx
	popq	%rax
	subq	%rcx, %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
.L1030:
	movq	-16(%rbp), %rax
	pushq	%rax
	movq	-64(%rbp), %rax
	pushq	%rax
	movq	-72(%rbp), %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	memcpy
	addq	$8, %rsp
	addq	$24, %rsp
	movq	-72(%rbp), %rax
	movq	%rax, %rcx
	pushq	%rcx
	movq	-16(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	pushq	%rax
	movq	$0, %rax
	movq	%rax, %rdx
	movsbq	%dl, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movb	%dl, (%rax)
	movq	%rdx, %rax
	movq	-56(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	skip_ws_comment
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, -80(%rbp)
	movq	-48(%rbp), %rax
	pushq	%rax
	movq	-80(%rbp), %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	movq	%rax, %rcx
	popq	%rax
	subq	%rcx, %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	-80(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	strlen
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, -88(%rbp)
.L1031:
	movq	-88(%rbp), %rax
	pushq	%rax
	movq	$0, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	seta	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1033
	movq	-88(%rbp), %rax
	pushq	%rax
	movq	$1, %rax
	movq	%rax, %rcx
	popq	%rax
	subq	%rcx, %rax
	movq	%rax, %rcx
	pushq	%rcx
	movq	-80(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$32, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L1036
	movq	-88(%rbp), %rax
	pushq	%rax
	movq	$1, %rax
	movq	%rax, %rcx
	popq	%rax
	subq	%rcx, %rax
	movq	%rax, %rcx
	pushq	%rcx
	movq	-80(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$9, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L1036:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L1035
	movq	-88(%rbp), %rax
	pushq	%rax
	movq	$1, %rax
	movq	%rax, %rcx
	popq	%rax
	subq	%rcx, %rax
	movq	%rax, %rcx
	pushq	%rcx
	movq	-80(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$13, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L1035:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L1034
	movq	-88(%rbp), %rax
	pushq	%rax
	movq	$1, %rax
	movq	%rax, %rcx
	popq	%rax
	subq	%rcx, %rax
	movq	%rax, %rcx
	pushq	%rcx
	movq	-80(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$10, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L1034:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L1033:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1032
	leaq	-88(%rbp), %rax
	movq	%rax, %rcx
	movq	(%rax), %rdx
	movq	%rdx, %r8
	subq	$1, %rdx
	movq	%rcx, %rax
	movq	%rdx, (%rax)
	movq	%r8, %rax
	jmp	.L1031
.L1032:
	movq	-88(%rbp), %rax
	pushq	%rax
	movq	-40(%rbp), %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setae	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1038
	leaq	-88(%rbp), %rax
	pushq	%rax
	movq	-40(%rbp), %rax
	pushq	%rax
	movq	$1, %rax
	movq	%rax, %rcx
	popq	%rax
	subq	%rcx, %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
.L1038:
	movq	-32(%rbp), %rax
	pushq	%rax
	movq	-80(%rbp), %rax
	pushq	%rax
	movq	-88(%rbp), %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	memcpy
	addq	$8, %rsp
	addq	$24, %rsp
	movq	-88(%rbp), %rax
	movq	%rax, %rcx
	pushq	%rcx
	movq	-32(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	pushq	%rax
	movq	$0, %rax
	movq	%rax, %rdx
	movsbq	%dl, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movb	%dl, (%rax)
	movq	%rdx, %rax
	movq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_355
.Lepi_355:
	leave
	ret
	.size	parse_directive, .-parse_directive
	.text
	.type	do_define, @function
do_define:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$17072, %rsp
	movq	%rdi, %rax
	movq	%rax, -8(%rbp)
	movq	%rsi, %rax
	movq	%rax, -16(%rbp)
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	strlen
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, -16408(%rbp)
	movq	-16408(%rbp), %rax
	pushq	%rax
	movq	$16384, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setae	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1040
	movslq	-16(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	leaq	.LC69(%rip), %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	diag_error
	addq	$8, %rsp
	addq	$24, %rsp
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_356
.L1040:
	leaq	-16400(%rbp), %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	-16408(%rbp), %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	memcpy
	addq	$8, %rsp
	addq	$24, %rsp
	movq	-16408(%rbp), %rax
	movq	%rax, %rcx
	pushq	%rcx
	leaq	-16400(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	pushq	%rax
	movq	$0, %rax
	movq	%rax, %rdx
	movsbq	%dl, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movb	%dl, (%rax)
	movq	%rdx, %rax
.L1041:
	movq	-16408(%rbp), %rax
	pushq	%rax
	movq	$0, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	seta	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1043
	movq	-16408(%rbp), %rax
	pushq	%rax
	movq	$1, %rax
	movq	%rax, %rcx
	popq	%rax
	subq	%rcx, %rax
	movq	%rax, %rcx
	pushq	%rcx
	leaq	-16400(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$32, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L1046
	movq	-16408(%rbp), %rax
	pushq	%rax
	movq	$1, %rax
	movq	%rax, %rcx
	popq	%rax
	subq	%rcx, %rax
	movq	%rax, %rcx
	pushq	%rcx
	leaq	-16400(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$9, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L1046:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L1045
	movq	-16408(%rbp), %rax
	pushq	%rax
	movq	$1, %rax
	movq	%rax, %rcx
	popq	%rax
	subq	%rcx, %rax
	movq	%rax, %rcx
	pushq	%rcx
	leaq	-16400(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$13, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L1045:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L1044
	movq	-16408(%rbp), %rax
	pushq	%rax
	movq	$1, %rax
	movq	%rax, %rcx
	popq	%rax
	subq	%rcx, %rax
	movq	%rax, %rcx
	pushq	%rcx
	leaq	-16400(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$10, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L1044:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L1043:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1042
	leaq	-16408(%rbp), %rax
	movq	%rax, %rcx
	movq	(%rax), %rdx
	movq	%rdx, %r8
	subq	$1, %rdx
	movq	%rcx, %rax
	movq	%rdx, (%rax)
	movq	%r8, %rax
	movq	-16408(%rbp), %rax
	movq	%rax, %rcx
	pushq	%rcx
	leaq	-16400(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	pushq	%rax
	movq	$0, %rax
	movq	%rax, %rdx
	movsbq	%dl, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movb	%dl, (%rax)
	movq	%rdx, %rax
	jmp	.L1041
.L1042:
	leaq	-16400(%rbp), %rax
	movq	%rax, -16416(%rbp)
.L1047:
	movq	-16416(%rbp), %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$32, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L1049
	movq	-16416(%rbp), %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$9, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L1049:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1048
	leaq	-16416(%rbp), %rax
	movq	%rax, %rcx
	movq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movq	%rdx, (%rax)
	movq	%r8, %rax
	jmp	.L1047
.L1048:
	movq	-16416(%rbp), %rax
	movq	%rax, -16424(%rbp)
.L1050:
	movq	-16416(%rbp), %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movzbq	%dl, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	isalnum
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L1052
	movq	-16416(%rbp), %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$95, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L1052:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1051
	leaq	-16416(%rbp), %rax
	movq	%rax, %rcx
	movq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movq	%rdx, (%rax)
	movq	%r8, %rax
	jmp	.L1050
.L1051:
	movq	-16416(%rbp), %rax
	pushq	%rax
	movq	-16424(%rbp), %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1054
	movslq	-16(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	leaq	.LC70(%rip), %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	diag_error
	addq	$8, %rsp
	addq	$24, %rsp
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_356
.L1054:
	movq	-16416(%rbp), %rax
	pushq	%rax
	movq	-16424(%rbp), %rax
	movq	%rax, %rcx
	popq	%rax
	subq	%rcx, %rax
	movq	%rax, -16432(%rbp)
	movq	-16432(%rbp), %rax
	pushq	%rax
	movq	$256, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setae	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1056
	leaq	-16432(%rbp), %rax
	pushq	%rax
	movq	$256, %rax
	pushq	%rax
	movq	$1, %rax
	movq	%rax, %rcx
	popq	%rax
	subq	%rcx, %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
.L1056:
	leaq	-16688(%rbp), %rax
	pushq	%rax
	movq	-16424(%rbp), %rax
	pushq	%rax
	movq	-16432(%rbp), %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	memcpy
	addq	$8, %rsp
	addq	$24, %rsp
	movq	-16432(%rbp), %rax
	movq	%rax, %rcx
	pushq	%rcx
	leaq	-16688(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	pushq	%rax
	movq	$0, %rax
	movq	%rax, %rdx
	movsbq	%dl, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movb	%dl, (%rax)
	movq	%rdx, %rax
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, -16696(%rbp)
	movq	$0, %rax
	movq	%rax, -16704(%rbp)
	movq	-16416(%rbp), %rax
	movq	%rax, -16712(%rbp)
	movq	-16712(%rbp), %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$40, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1058
	leaq	-16696(%rbp), %rax
	pushq	%rax
	movq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, %rdx
	popq	%rax
	movb	%dl, (%rax)
	movq	%rdx, %rax
	movq	-16712(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	find_close_paren
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, -16720(%rbp)
	movq	-16720(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	xorq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1060
	movslq	-16(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	leaq	.LC71(%rip), %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	diag_error
	addq	$8, %rsp
	addq	$24, %rsp
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_356
.L1060:
	movq	-16720(%rbp), %rax
	pushq	%rax
	movq	-16712(%rbp), %rax
	movq	%rax, %rcx
	popq	%rax
	subq	%rcx, %rax
	pushq	%rax
	movq	$1, %rax
	movq	%rax, %rcx
	popq	%rax
	subq	%rcx, %rax
	movq	%rax, -16728(%rbp)
	movq	-16728(%rbp), %rax
	pushq	%rax
	movq	$1, %rax
	movq	%rax, %rcx
	popq	%rax
	addq	%rcx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	xmalloc
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, -16736(%rbp)
	movq	-16736(%rbp), %rax
	pushq	%rax
	movq	-16712(%rbp), %rax
	pushq	%rax
	movq	$1, %rax
	movq	%rax, %rcx
	popq	%rax
	addq	%rcx, %rax
	pushq	%rax
	movq	-16728(%rbp), %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	memcpy
	addq	$8, %rsp
	addq	$24, %rsp
	movq	-16728(%rbp), %rax
	movq	%rax, %rcx
	pushq	%rcx
	movq	-16736(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	pushq	%rax
	movq	$0, %rax
	movq	%rax, %rdx
	movsbq	%dl, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movb	%dl, (%rax)
	movq	%rdx, %rax
	movq	$0, -16992(%rbp)
	movq	$0, -16984(%rbp)
	movq	$0, -16976(%rbp)
	movq	$0, -16968(%rbp)
	movq	$0, -16960(%rbp)
	movq	$0, -16952(%rbp)
	movq	$0, -16944(%rbp)
	movq	$0, -16936(%rbp)
	movq	$0, -16928(%rbp)
	movq	$0, -16920(%rbp)
	movq	$0, -16912(%rbp)
	movq	$0, -16904(%rbp)
	movq	$0, -16896(%rbp)
	movq	$0, -16888(%rbp)
	movq	$0, -16880(%rbp)
	movq	$0, -16872(%rbp)
	movq	$0, -16864(%rbp)
	movq	$0, -16856(%rbp)
	movq	$0, -16848(%rbp)
	movq	$0, -16840(%rbp)
	movq	$0, -16832(%rbp)
	movq	$0, -16824(%rbp)
	movq	$0, -16816(%rbp)
	movq	$0, -16808(%rbp)
	movq	$0, -16800(%rbp)
	movq	$0, -16792(%rbp)
	movq	$0, -16784(%rbp)
	movq	$0, -16776(%rbp)
	movq	$0, -16768(%rbp)
	movq	$0, -16760(%rbp)
	movq	$0, -16752(%rbp)
	movq	$0, -16744(%rbp)
	movq	$0, %rax
	movq	%rax, %rdx
	leaq	-16992(%rbp), %rax
	movq	%rdx, (%rax)
	movq	-16736(%rbp), %rax
	pushq	%rax
	leaq	-16992(%rbp), %rax
	pushq	%rax
	movq	$32, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$0, %rax
	pushq	%rax
	movq	24(%rsp), %rdi
	movq	16(%rsp), %rsi
	movq	8(%rsp), %rdx
	movq	0(%rsp), %rcx
	movl	$0, %eax
	call	split_top_level
	addq	$32, %rsp
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -17000(%rbp)
	leaq	-17024(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	buf_init
	addq	$8, %rsp
	addq	$8, %rsp
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -17032(%rbp)
.L1061:
	movslq	-17032(%rbp), %rax
	pushq	%rax
	movslq	-17000(%rbp), %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setl	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1062
	movslq	-17032(%rbp), %rax
	pushq	%rax
	movq	$0, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setg	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1065
	leaq	-17024(%rbp), %rax
	pushq	%rax
	leaq	.LC48(%rip), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	buf_puts
	addq	$16, %rsp
.L1065:
	leaq	-17024(%rbp), %rax
	pushq	%rax
	movslq	-17032(%rbp), %rax
	movq	%rax, %rcx
	imulq	$8, %rcx, %rcx
	pushq	%rcx
	leaq	-16992(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	buf_puts
	addq	$16, %rsp
.L1063:
	leaq	-17032(%rbp), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
	jmp	.L1061
.L1062:
	leaq	-16704(%rbp), %rax
	pushq	%rax
	leaq	-17024(%rbp), %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1066
	leaq	-17024(%rbp), %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	movl	$0, %eax
	call	strdup
	addq	$8, %rsp
	jmp	.L1067
.L1066:
	leaq	.LC46(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	movl	$0, %eax
	call	strdup
	addq	$8, %rsp
.L1067:
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	leaq	-17024(%rbp), %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	free
	addq	$8, %rsp
	addq	$8, %rsp
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -17040(%rbp)
.L1068:
	movslq	-17040(%rbp), %rax
	pushq	%rax
	movslq	-17000(%rbp), %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setl	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1069
	movslq	-17040(%rbp), %rax
	movq	%rax, %rcx
	imulq	$8, %rcx, %rcx
	pushq	%rcx
	leaq	-16992(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	free
	addq	$8, %rsp
	addq	$8, %rsp
.L1070:
	leaq	-17040(%rbp), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
	jmp	.L1068
.L1069:
	movq	-16736(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	free
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	-16712(%rbp), %rax
	pushq	%rax
	movq	-16720(%rbp), %rax
	pushq	%rax
	movq	$1, %rax
	movq	%rax, %rcx
	popq	%rax
	addq	%rcx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	movl	$0, %eax
	call	skip_ws_comment
	addq	$8, %rsp
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
.L1058:
	movq	-16712(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	skip_ws_comment
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, -17048(%rbp)
	movq	-17048(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	strlen
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, -17056(%rbp)
.L1071:
	movq	-17056(%rbp), %rax
	pushq	%rax
	movq	$0, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	seta	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1073
	movq	-17056(%rbp), %rax
	pushq	%rax
	movq	$1, %rax
	movq	%rax, %rcx
	popq	%rax
	subq	%rcx, %rax
	movq	%rax, %rcx
	pushq	%rcx
	movq	-17048(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$32, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L1076
	movq	-17056(%rbp), %rax
	pushq	%rax
	movq	$1, %rax
	movq	%rax, %rcx
	popq	%rax
	subq	%rcx, %rax
	movq	%rax, %rcx
	pushq	%rcx
	movq	-17048(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$9, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L1076:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L1075
	movq	-17056(%rbp), %rax
	pushq	%rax
	movq	$1, %rax
	movq	%rax, %rcx
	popq	%rax
	subq	%rcx, %rax
	movq	%rax, %rcx
	pushq	%rcx
	movq	-17048(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$13, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L1075:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L1074
	movq	-17056(%rbp), %rax
	pushq	%rax
	movq	$1, %rax
	movq	%rax, %rcx
	popq	%rax
	subq	%rcx, %rax
	movq	%rax, %rcx
	pushq	%rcx
	movq	-17048(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$10, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L1074:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L1073:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1072
	leaq	-17056(%rbp), %rax
	movq	%rax, %rcx
	movq	(%rax), %rdx
	movq	%rdx, %r8
	subq	$1, %rdx
	movq	%rcx, %rax
	movq	%rdx, (%rax)
	movq	%r8, %rax
	jmp	.L1071
.L1072:
	movq	-17056(%rbp), %rax
	pushq	%rax
	movq	$1, %rax
	movq	%rax, %rcx
	popq	%rax
	addq	%rcx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	xmalloc
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, -17064(%rbp)
	movq	-17064(%rbp), %rax
	pushq	%rax
	movq	-17048(%rbp), %rax
	pushq	%rax
	movq	-17056(%rbp), %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	memcpy
	addq	$8, %rsp
	addq	$24, %rsp
	movq	-17056(%rbp), %rax
	movq	%rax, %rcx
	pushq	%rcx
	movq	-17064(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	pushq	%rax
	movq	$0, %rax
	movq	%rax, %rdx
	movsbq	%dl, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movb	%dl, (%rax)
	movq	%rdx, %rax
	leaq	-16688(%rbp), %rax
	pushq	%rax
	movzbl	-16696(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	pushq	%rax
	movq	-16704(%rbp), %rax
	pushq	%rax
	movq	-17064(%rbp), %rax
	pushq	%rax
	movslq	-16(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	32(%rsp), %rdi
	movq	24(%rsp), %rsi
	movq	16(%rsp), %rdx
	movq	8(%rsp), %rcx
	movq	0(%rsp), %r8
	subq	$8, %rsp
	movl	$0, %eax
	call	macro_define
	addq	$8, %rsp
	addq	$40, %rsp
	movq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_356
.Lepi_356:
	leave
	ret
	.size	do_define, .-do_define
	.text
	.type	quote_filename, @function
quote_filename:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$48, %rsp
	movq	%rdi, %rax
	movq	%rax, -8(%rbp)
	leaq	-32(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	buf_init
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	-32(%rbp), %rax
	pushq	%rax
	movq	$34, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	buf_putc
	addq	$16, %rsp
	movq	-8(%rbp), %rax
	movq	%rax, -40(%rbp)
.L1077:
	movq	-40(%rbp), %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1078
	movq	-40(%rbp), %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$92, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L1082
	movq	-40(%rbp), %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$34, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L1082:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1081
	leaq	-32(%rbp), %rax
	pushq	%rax
	movq	$92, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	buf_putc
	addq	$16, %rsp
.L1081:
	movq	-40(%rbp), %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$10, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1083
	leaq	-32(%rbp), %rax
	pushq	%rax
	leaq	.LC72(%rip), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	buf_puts
	addq	$16, %rsp
	jmp	.L1084
.L1083:
	movq	-40(%rbp), %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$13, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1085
	leaq	-32(%rbp), %rax
	pushq	%rax
	leaq	.LC73(%rip), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	buf_puts
	addq	$16, %rsp
	jmp	.L1086
.L1085:
	leaq	-32(%rbp), %rax
	pushq	%rax
	movq	-40(%rbp), %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	buf_putc
	addq	$16, %rsp
.L1086:
.L1084:
.L1079:
	leaq	-40(%rbp), %rax
	movq	%rax, %rcx
	movq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movq	%rdx, (%rax)
	movq	%r8, %rax
	jmp	.L1077
.L1078:
	leaq	-32(%rbp), %rax
	pushq	%rax
	movq	$34, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	buf_putc
	addq	$16, %rsp
	leaq	-32(%rbp), %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	jmp	.Lepi_357
.Lepi_357:
	leave
	ret
	.size	quote_filename, .-quote_filename
	.text
	.type	parse_line_directive, @function
parse_line_directive:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$80, %rsp
	movq	%rdi, %rax
	movq	%rax, -8(%rbp)
	movq	%rsi, %rax
	movq	%rax, -16(%rbp)
	movq	%rdx, %rax
	movq	%rax, -24(%rbp)
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	$48, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	expand_string
	addq	$16, %rsp
	movq	%rax, -32(%rbp)
	movq	-32(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	skip_ws_comment
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, -40(%rbp)
	movq	-40(%rbp), %rax
	movq	%rax, -48(%rbp)
	movq	$0, %rax
	movq	%rax, -56(%rbp)
.L1087:
	movq	-40(%rbp), %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movzbq	%dl, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	isdigit
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1088
	movq	-56(%rbp), %rax
	pushq	%rax
	movq	$2147483647, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setle	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1090
	leaq	-56(%rbp), %rax
	pushq	%rax
	movq	-56(%rbp), %rax
	pushq	%rax
	movq	$10, %rax
	movq	%rax, %rcx
	popq	%rax
	imulq	%rcx, %rax
	pushq	%rax
	movq	-40(%rbp), %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$48, %rax
	movq	%rax, %rcx
	popq	%rax
	subq	%rcx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rcx
	popq	%rax
	addq	%rcx, %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
.L1090:
	leaq	-40(%rbp), %rax
	movq	%rax, %rcx
	movq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movq	%rdx, (%rax)
	movq	%r8, %rax
	jmp	.L1087
.L1088:
	movq	-40(%rbp), %rax
	pushq	%rax
	movq	-48(%rbp), %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1092
	movq	-56(%rbp), %rax
	pushq	%rax
	movq	$0, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setg	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L1092:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1091
	movq	-56(%rbp), %rax
	pushq	%rax
	movq	$2147483647, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setle	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L1091:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, -64(%rbp)
	movq	-40(%rbp), %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1095
	movq	-40(%rbp), %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movzbq	%dl, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	isspace
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	xorq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L1095:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1094
	leaq	-64(%rbp), %rax
	pushq	%rax
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, %rdx
	popq	%rax
	movb	%dl, (%rax)
	movq	%rdx, %rax
.L1094:
	leaq	-40(%rbp), %rax
	pushq	%rax
	movq	-40(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	movl	$0, %eax
	call	skip_ws_comment
	addq	$8, %rsp
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	$0, %rax
	movq	%rax, -72(%rbp)
	movq	-40(%rbp), %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$34, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1097
	movq	-40(%rbp), %rax
	pushq	%rax
	movq	$1, %rax
	movq	%rax, %rcx
	popq	%rax
	addq	%rcx, %rax
	movq	%rax, -80(%rbp)
.L1098:
	movq	-80(%rbp), %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1100
	movq	-80(%rbp), %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$34, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L1100:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1099
	movq	-80(%rbp), %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$92, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1103
	movq	$1, %rax
	movq	%rax, %rcx
	pushq	%rcx
	movq	-80(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L1103:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1102
	leaq	-80(%rbp), %rax
	movq	%rax, %rcx
	movq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movq	%rdx, (%rax)
	movq	%r8, %rax
.L1102:
	leaq	-80(%rbp), %rax
	movq	%rax, %rcx
	movq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movq	%rdx, (%rax)
	movq	%r8, %rax
	jmp	.L1098
.L1099:
	movq	-80(%rbp), %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$34, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1105
	leaq	-72(%rbp), %rax
	pushq	%rax
	movq	-40(%rbp), %rax
	pushq	%rax
	movq	-80(%rbp), %rax
	pushq	%rax
	movq	-40(%rbp), %rax
	movq	%rax, %rcx
	popq	%rax
	subq	%rcx, %rax
	pushq	%rax
	movq	$1, %rax
	movq	%rax, %rcx
	popq	%rax
	addq	%rcx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	subq	$8, %rsp
	movl	$0, %eax
	call	strndup
	addq	$8, %rsp
	addq	$16, %rsp
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	leaq	-40(%rbp), %rax
	pushq	%rax
	movq	-80(%rbp), %rax
	pushq	%rax
	movq	$1, %rax
	movq	%rax, %rcx
	popq	%rax
	addq	%rcx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	movl	$0, %eax
	call	skip_ws_comment
	addq	$8, %rsp
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
.L1105:
.L1097:
	movzbl	-64(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	xorq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L1108
	movq	-40(%rbp), %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L1108:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1106
	movslq	-24(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	leaq	.LC74(%rip), %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	24(%rsp), %rdi
	movq	16(%rsp), %rsi
	movq	8(%rsp), %rdx
	movq	0(%rsp), %rcx
	movl	$0, %eax
	call	diag_error
	addq	$32, %rsp
	movq	-72(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	free
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	-56(%rbp), %rax
	pushq	%rax
	movq	$0, %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	jmp	.L1107
.L1106:
	movq	-72(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1110
	movq	-16(%rbp), %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	free
	addq	$8, %rsp
	addq	$8, %rsp
	movq	-16(%rbp), %rax
	pushq	%rax
	movq	-72(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
.L1110:
.L1107:
	movq	-32(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	free
	addq	$8, %rsp
	addq	$8, %rsp
	movq	-56(%rbp), %rax
	jmp	.Lepi_358
.Lepi_358:
	leave
	ret
	.size	parse_line_directive, .-parse_line_directive
	.text
	.type	process_lines, @function
process_lines:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$17904, %rsp
	movq	%rdi, %rax
	movq	%rax, -8(%rbp)
	movq	%rsi, %rax
	movq	%rax, -16(%rbp)
	movq	%rdx, %rax
	movq	%rax, -24(%rbp)
	movq	%rcx, %rax
	movq	%rax, -32(%rbp)
	movq	%r8, %rax
	movq	%rax, -40(%rbp)
	movslq	-32(%rbp), %rax
	pushq	%rax
	movq	$64, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setge	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1112
	movq	$1, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	leaq	.LC75(%rip), %rax
	pushq	%rax
	movq	-16(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1113
	movq	-16(%rbp), %rax
	jmp	.L1114
.L1113:
	leaq	.LC76(%rip), %rax
.L1114:
	pushq	%rax
	movq	24(%rsp), %rdi
	movq	16(%rsp), %rsi
	movq	8(%rsp), %rdx
	movq	0(%rsp), %rcx
	movl	$0, %eax
	call	diag_error
	addq	$32, %rsp
	movq	-40(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1116
	movq	-40(%rbp), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
.L1116:
	jmp	.Lepi_360
.L1112:
	movslq	g_n_frames(%rip), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -48(%rbp)
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, -56(%rbp)
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, -64(%rbp)
	movq	$0, %rax
	movq	%rax, -72(%rbp)
	movq	-16(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1117
	leaq	-72(%rbp), %rax
	pushq	%rax
	movq	-16(%rbp), %rax
	pushq	%rax
	leaq	-56(%rbp), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	subq	$8, %rsp
	movl	$0, %eax
	call	load_file_text
	addq	$8, %rsp
	addq	$16, %rsp
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	leaq	-64(%rbp), %rax
	pushq	%rax
	movq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, %rdx
	popq	%rax
	movb	%dl, (%rax)
	movq	%rdx, %rax
	jmp	.L1118
.L1117:
	leaq	-72(%rbp), %rax
	pushq	%rax
	movq	g_main_source(%rip), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1119
	movq	g_main_source(%rip), %rax
	jmp	.L1120
.L1119:
	leaq	.LC46(%rip), %rax
.L1120:
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	leaq	-56(%rbp), %rax
	pushq	%rax
	movq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, %rdx
	popq	%rax
	movb	%dl, (%rax)
	movq	%rdx, %rax
.L1118:
	movzbl	-56(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	xorq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L1123
	movq	-72(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	xorq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L1123:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1122
	movq	$1, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	leaq	.LC77(%rip), %rax
	pushq	%rax
	movq	-16(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1124
	movq	-16(%rbp), %rax
	jmp	.L1125
.L1124:
	leaq	.LC76(%rip), %rax
.L1125:
	pushq	%rax
	movq	24(%rsp), %rdi
	movq	16(%rsp), %rsi
	movq	8(%rsp), %rdx
	movq	0(%rsp), %rcx
	movl	$0, %eax
	call	diag_error
	addq	$32, %rsp
	movq	-40(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1127
	movq	-40(%rbp), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
.L1127:
	movzbl	-64(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1129
	movq	-72(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	free
	addq	$8, %rsp
	addq	$8, %rsp
.L1129:
	jmp	.Lepi_360
.L1122:
	movq	$0, %rax
	movq	%rax, -80(%rbp)
	movq	-72(%rbp), %rax
	pushq	%rax
	leaq	-80(%rbp), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	join_continuations
	addq	$16, %rsp
	movq	%rax, -88(%rbp)
	movzbl	-64(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1131
	movq	-72(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	free
	addq	$8, %rsp
	addq	$8, %rsp
.L1131:
	movq	-88(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	strip_comments
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, -96(%rbp)
	movq	-88(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	free
	addq	$8, %rsp
	addq	$8, %rsp
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -104(%rbp)
	movq	$0, %rax
	movq	%rax, -112(%rbp)
	movq	-96(%rbp), %rax
	pushq	%rax
	leaq	-104(%rbp), %rax
	pushq	%rax
	leaq	-112(%rbp), %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	split_lines
	addq	$8, %rsp
	addq	$24, %rsp
	movq	%rax, -120(%rbp)
	movq	-96(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	free
	addq	$8, %rsp
	addq	$8, %rsp
	movq	-16(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1132
	movq	-16(%rbp), %rax
	jmp	.L1133
.L1132:
	movq	g_main_filename(%rip), %rax
.L1133:
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	quote_filename
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, -128(%rbp)
	movq	$0, %rax
	movq	%rax, -136(%rbp)
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -144(%rbp)
.L1134:
	movslq	-144(%rbp), %rax
	pushq	%rax
	movslq	-104(%rbp), %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setl	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1135
	leaq	g_source_file(%rip), %rax
	pushq	%rax
	movq	-128(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	leaq	g_source_line(%rip), %rax
	pushq	%rax
	movq	-136(%rbp), %rax
	pushq	%rax
	movslq	-144(%rbp), %rax
	movq	%rax, %rcx
	imulq	$8, %rcx, %rcx
	pushq	%rcx
	movq	-112(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rcx
	imulq	$4, %rcx, %rcx
	pushq	%rcx
	movq	-80(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rcx
	popq	%rax
	addq	%rcx, %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movslq	-144(%rbp), %rax
	movq	%rax, %rcx
	imulq	$8, %rcx, %rcx
	pushq	%rcx
	movq	-120(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, -152(%rbp)
	movq	-152(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	skip_ws_comment
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, -160(%rbp)
	movq	-160(%rbp), %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$0, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1138
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	$10, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	buf_putc
	addq	$16, %rsp
	jmp	.L1136
.L1138:
	movslq	g_n_frames(%rip), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	frames_emit
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, %rdx
	testq	%rdx, %rdx
	setne	%dl
	movzbq	%dl, %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, -168(%rbp)
	movq	-160(%rbp), %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$35, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1140
	movq	$0, %rax
	movq	%rax, -16592(%rbp)
	movq	-152(%rbp), %rax
	pushq	%rax
	leaq	-200(%rbp), %rax
	pushq	%rax
	movq	$32, %rax
	pushq	%rax
	leaq	-16584(%rbp), %rax
	pushq	%rax
	movq	$16384, %rax
	pushq	%rax
	leaq	-16592(%rbp), %rax
	pushq	%rax
	movq	40(%rsp), %rdi
	movq	32(%rsp), %rsi
	movq	24(%rsp), %rdx
	movq	16(%rsp), %rcx
	movq	8(%rsp), %r8
	movq	0(%rsp), %r9
	movl	$0, %eax
	call	parse_directive
	addq	$48, %rsp
	movq	%rax, %rdx
	testq	%rdx, %rdx
	setne	%dl
	movzbq	%dl, %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	xorq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1142
	movslq	-144(%rbp), %rax
	pushq	%rax
	movq	$1, %rax
	movq	%rax, %rcx
	popq	%rax
	addq	%rcx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	leaq	.LC78(%rip), %rax
	pushq	%rax
	movq	-160(%rbp), %rax
	pushq	%rax
	movq	24(%rsp), %rdi
	movq	16(%rsp), %rsi
	movq	8(%rsp), %rdx
	movq	0(%rsp), %rcx
	movl	$0, %eax
	call	diag_error
	addq	$32, %rsp
	movq	-40(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1144
	movq	-40(%rbp), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
.L1144:
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	$10, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	buf_putc
	addq	$16, %rsp
	jmp	.L1136
.L1142:
	leaq	-200(%rbp), %rax
	pushq	%rax
	leaq	.LC79(%rip), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	strcmp
	addq	$16, %rsp
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$0, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1146
	leaq	-16584(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	skip_ws_comment
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, -16600(%rbp)
	movzbl	-168(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1150
	movq	-16600(%rbp), %rax
	pushq	%rax
	leaq	.LC80(%rip), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	strcmp
	addq	$16, %rsp
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$0, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L1150:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1149
	movq	-16(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L1149:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1148
	movq	-16(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	once_add
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, %rdx
	testq	%rdx, %rdx
	setne	%dl
	movzbq	%dl, %rdx
	movq	%rdx, %rax
.L1148:
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	$10, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	buf_putc
	addq	$16, %rsp
	jmp	.L1136
.L1146:
	leaq	-200(%rbp), %rax
	pushq	%rax
	leaq	.LC81(%rip), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	strcmp
	addq	$16, %rsp
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$0, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1152
	movzbl	-168(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1156
	leaq	-16584(%rbp), %rax
	pushq	%rax
	movslq	-144(%rbp), %rax
	pushq	%rax
	movq	$1, %rax
	movq	%rax, %rcx
	popq	%rax
	addq	%rcx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	do_define
	addq	$16, %rsp
	movq	%rax, %rdx
	testq	%rdx, %rdx
	setne	%dl
	movzbq	%dl, %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	xorq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L1156:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1155
	movq	-40(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L1155:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1154
	movq	-40(%rbp), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
.L1154:
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	$10, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	buf_putc
	addq	$16, %rsp
	jmp	.L1136
.L1152:
	leaq	-200(%rbp), %rax
	pushq	%rax
	leaq	.LC82(%rip), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	strcmp
	addq	$16, %rsp
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$0, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1158
	movzbl	-168(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1160
	leaq	-16584(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	strlen
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, -16864(%rbp)
	movq	-16864(%rbp), %rax
	pushq	%rax
	movq	$256, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setae	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1162
	leaq	-16864(%rbp), %rax
	pushq	%rax
	movq	$256, %rax
	pushq	%rax
	movq	$1, %rax
	movq	%rax, %rcx
	popq	%rax
	subq	%rcx, %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
.L1162:
	leaq	-16856(%rbp), %rax
	pushq	%rax
	leaq	-16584(%rbp), %rax
	pushq	%rax
	movq	-16864(%rbp), %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	memcpy
	addq	$8, %rsp
	addq	$24, %rsp
	movq	-16864(%rbp), %rax
	movq	%rax, %rcx
	pushq	%rcx
	leaq	-16856(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	pushq	%rax
	movq	$0, %rax
	movq	%rax, %rdx
	movsbq	%dl, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movb	%dl, (%rax)
	movq	%rdx, %rax
	leaq	-16856(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	macro_undef
	addq	$8, %rsp
	addq	$8, %rsp
.L1160:
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	$10, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	buf_putc
	addq	$16, %rsp
	jmp	.L1136
.L1158:
	leaq	-200(%rbp), %rax
	pushq	%rax
	leaq	.LC61(%rip), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	strcmp
	addq	$16, %rsp
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$0, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1164
	movzbl	-168(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	xorq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1166
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	$10, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	buf_putc
	addq	$16, %rsp
	jmp	.L1136
.L1166:
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, -16872(%rbp)
	leaq	-16584(%rbp), %rax
	pushq	%rax
	leaq	-16872(%rbp), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	parse_header_name
	addq	$16, %rsp
	movq	%rax, -16880(%rbp)
	movq	$0, %rax
	movq	%rax, -16888(%rbp)
	movq	-16880(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1167
	leaq	-16888(%rbp), %rax
	pushq	%rax
	movq	-16880(%rbp), %rax
	pushq	%rax
	movq	-24(%rbp), %rax
	pushq	%rax
	movzbl	-16872(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	pushq	%rax
	movslq	-144(%rbp), %rax
	pushq	%rax
	movq	$1, %rax
	movq	%rax, %rcx
	popq	%rax
	addq	%rcx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	24(%rsp), %rdi
	movq	16(%rsp), %rsi
	movq	8(%rsp), %rdx
	movq	0(%rsp), %rcx
	subq	$8, %rsp
	movl	$0, %eax
	call	resolve_include
	addq	$8, %rsp
	addq	$32, %rsp
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	-16880(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	free
	addq	$8, %rsp
	addq	$8, %rsp
	jmp	.L1168
.L1167:
	movslq	-144(%rbp), %rax
	pushq	%rax
	movq	$1, %rax
	movq	%rax, %rcx
	popq	%rax
	addq	%rcx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	leaq	.LC83(%rip), %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	diag_error
	addq	$8, %rsp
	addq	$24, %rsp
.L1168:
	movq	-16888(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	xorq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1170
	movq	-40(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1172
	movq	-40(%rbp), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
.L1172:
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	$10, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	buf_putc
	addq	$16, %rsp
	jmp	.L1136
.L1170:
	movq	-16888(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	once_seen
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, %rdx
	testq	%rdx, %rdx
	setne	%dl
	movzbq	%dl, %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	xorq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1174
	movq	-16888(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	cur_dir_of
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, -16896(%rbp)
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	-16888(%rbp), %rax
	pushq	%rax
	movq	-16896(%rbp), %rax
	pushq	%rax
	movslq	-32(%rbp), %rax
	pushq	%rax
	movq	$1, %rax
	movq	%rax, %rcx
	popq	%rax
	addq	%rcx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-40(%rbp), %rax
	pushq	%rax
	movq	32(%rsp), %rdi
	movq	24(%rsp), %rsi
	movq	16(%rsp), %rdx
	movq	8(%rsp), %rcx
	movq	0(%rsp), %r8
	subq	$8, %rsp
	movl	$0, %eax
	call	process_lines
	addq	$8, %rsp
	addq	$40, %rsp
	movq	-16896(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	free
	addq	$8, %rsp
	addq	$8, %rsp
.L1174:
	movq	-16888(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	free
	addq	$8, %rsp
	addq	$8, %rsp
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	$10, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	buf_putc
	addq	$16, %rsp
	jmp	.L1136
.L1164:
	leaq	-200(%rbp), %rax
	pushq	%rax
	leaq	.LC84(%rip), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	strcmp
	addq	$16, %rsp
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$0, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1176
	movzbl	-168(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	xorq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1178
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	$10, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	buf_putc
	addq	$16, %rsp
	jmp	.L1136
.L1178:
	movslq	-144(%rbp), %rax
	pushq	%rax
	movq	$1, %rax
	movq	%rax, %rcx
	popq	%rax
	addq	%rcx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	leaq	.LC85(%rip), %rax
	pushq	%rax
	leaq	-16584(%rbp), %rax
	pushq	%rax
	movq	24(%rsp), %rdi
	movq	16(%rsp), %rsi
	movq	8(%rsp), %rdx
	movq	0(%rsp), %rcx
	movl	$0, %eax
	call	diag_error
	addq	$32, %rsp
	movq	-40(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1180
	movq	-40(%rbp), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
.L1180:
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	$10, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	buf_putc
	addq	$16, %rsp
	jmp	.L1136
.L1176:
	leaq	-200(%rbp), %rax
	pushq	%rax
	leaq	.LC86(%rip), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	strcmp
	addq	$16, %rsp
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$0, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1182
	movzbl	-168(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	xorq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1184
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	$10, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	buf_putc
	addq	$16, %rsp
	jmp	.L1136
.L1184:
	movslq	-144(%rbp), %rax
	pushq	%rax
	movq	$1, %rax
	movq	%rax, %rcx
	popq	%rax
	addq	%rcx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	leaq	.LC87(%rip), %rax
	pushq	%rax
	leaq	-16584(%rbp), %rax
	pushq	%rax
	movq	24(%rsp), %rdi
	movq	16(%rsp), %rsi
	movq	8(%rsp), %rdx
	movq	0(%rsp), %rcx
	movl	$0, %eax
	call	diag_warn
	addq	$32, %rsp
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	$10, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	buf_putc
	addq	$16, %rsp
	jmp	.L1136
.L1182:
	leaq	-200(%rbp), %rax
	pushq	%rax
	leaq	.LC88(%rip), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	strcmp
	addq	$16, %rsp
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$0, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1186
	movzbl	-168(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1188
	leaq	-16584(%rbp), %rax
	pushq	%rax
	leaq	-128(%rbp), %rax
	pushq	%rax
	movslq	-144(%rbp), %rax
	pushq	%rax
	movq	$1, %rax
	movq	%rax, %rcx
	popq	%rax
	addq	%rcx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	parse_line_directive
	addq	$8, %rsp
	addq	$24, %rsp
	movq	%rax, -16904(%rbp)
	movq	-16904(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	xorq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1189
	movq	-40(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1192
	movq	-40(%rbp), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
.L1192:
	jmp	.L1190
.L1189:
	movslq	-144(%rbp), %rax
	pushq	%rax
	movq	$1, %rax
	movq	%rax, %rcx
	popq	%rax
	addq	%rcx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movslq	-104(%rbp), %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setl	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1194
	leaq	-136(%rbp), %rax
	pushq	%rax
	movq	-16904(%rbp), %rax
	pushq	%rax
	movslq	-144(%rbp), %rax
	pushq	%rax
	movq	$1, %rax
	movq	%rax, %rcx
	popq	%rax
	addq	%rcx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rcx
	imulq	$8, %rcx, %rcx
	pushq	%rcx
	movq	-112(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$1, %rax
	movq	%rax, %rcx
	popq	%rax
	subq	%rcx, %rax
	movq	%rax, %rcx
	imulq	$4, %rcx, %rcx
	pushq	%rcx
	movq	-80(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$1, %rax
	movq	%rax, %rcx
	popq	%rax
	addq	%rcx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rcx
	popq	%rax
	subq	%rcx, %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
.L1194:
.L1190:
.L1188:
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	$10, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	buf_putc
	addq	$16, %rsp
	jmp	.L1136
.L1186:
	leaq	-200(%rbp), %rax
	pushq	%rax
	leaq	.LC89(%rip), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	strcmp
	addq	$16, %rsp
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$0, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1196
	leaq	-16584(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	strlen
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, -17168(%rbp)
	movq	-17168(%rbp), %rax
	pushq	%rax
	movq	$256, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setae	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1198
	leaq	-17168(%rbp), %rax
	pushq	%rax
	movq	$256, %rax
	pushq	%rax
	movq	$1, %rax
	movq	%rax, %rcx
	popq	%rax
	subq	%rcx, %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
.L1198:
	leaq	-17160(%rbp), %rax
	pushq	%rax
	leaq	-16584(%rbp), %rax
	pushq	%rax
	movq	-17168(%rbp), %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	memcpy
	addq	$8, %rsp
	addq	$24, %rsp
	movq	-17168(%rbp), %rax
	movq	%rax, %rcx
	pushq	%rcx
	leaq	-17160(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	pushq	%rax
	movq	$0, %rax
	movq	%rax, %rdx
	movsbq	%dl, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movb	%dl, (%rax)
	movq	%rdx, %rax
	leaq	-17160(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	macro_defined
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, %rdx
	testq	%rdx, %rdx
	setne	%dl
	movzbq	%dl, %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, -17176(%rbp)
	movzbl	-168(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1199
	movzbl	-17176(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	pushq	%rax
	movzbl	-17176(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	push_frame
	addq	$16, %rsp
	jmp	.L1200
.L1199:
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	pushq	%rax
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	push_frame
	addq	$16, %rsp
.L1200:
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	$10, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	buf_putc
	addq	$16, %rsp
	jmp	.L1136
.L1196:
	leaq	-200(%rbp), %rax
	pushq	%rax
	leaq	.LC90(%rip), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	strcmp
	addq	$16, %rsp
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$0, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1202
	leaq	-16584(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	strlen
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, -17440(%rbp)
	movq	-17440(%rbp), %rax
	pushq	%rax
	movq	$256, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setae	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1204
	leaq	-17440(%rbp), %rax
	pushq	%rax
	movq	$256, %rax
	pushq	%rax
	movq	$1, %rax
	movq	%rax, %rcx
	popq	%rax
	subq	%rcx, %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
.L1204:
	leaq	-17432(%rbp), %rax
	pushq	%rax
	leaq	-16584(%rbp), %rax
	pushq	%rax
	movq	-17440(%rbp), %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	memcpy
	addq	$8, %rsp
	addq	$24, %rsp
	movq	-17440(%rbp), %rax
	movq	%rax, %rcx
	pushq	%rcx
	leaq	-17432(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	pushq	%rax
	movq	$0, %rax
	movq	%rax, %rdx
	movsbq	%dl, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movb	%dl, (%rax)
	movq	%rdx, %rax
	leaq	-17432(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	macro_defined
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, %rdx
	testq	%rdx, %rdx
	setne	%dl
	movzbq	%dl, %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	xorq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, -17448(%rbp)
	movzbl	-168(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1205
	movzbl	-17448(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	pushq	%rax
	movzbl	-17448(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	push_frame
	addq	$16, %rsp
	jmp	.L1206
.L1205:
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	pushq	%rax
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	push_frame
	addq	$16, %rsp
.L1206:
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	$10, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	buf_putc
	addq	$16, %rsp
	jmp	.L1136
.L1202:
	leaq	-200(%rbp), %rax
	pushq	%rax
	leaq	.LC91(%rip), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	strcmp
	addq	$16, %rsp
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$0, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L1209
	leaq	-200(%rbp), %rax
	pushq	%rax
	leaq	.LC92(%rip), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	strcmp
	addq	$16, %rsp
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$0, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L1209:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1208
	leaq	-200(%rbp), %rax
	pushq	%rax
	leaq	.LC92(%rip), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	strcmp
	addq	$16, %rsp
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$0, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, -17456(%rbp)
	movslq	g_n_frames(%rip), %rax
	pushq	%rax
	movslq	-48(%rbp), %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setg	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1210
	movl	$0, %eax
	call	top_frame
	addq	$0, %rsp
	jmp	.L1211
.L1210:
	movq	$0, %rax
.L1211:
	movq	%rax, -17464(%rbp)
	movzbl	-17456(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1214
	movq	-17464(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	xorq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L1214:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1213
	movslq	-144(%rbp), %rax
	pushq	%rax
	movq	$1, %rax
	movq	%rax, %rcx
	popq	%rax
	addq	%rcx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	leaq	.LC93(%rip), %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	diag_error
	addq	$8, %rsp
	addq	$24, %rsp
	movq	-40(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1216
	movq	-40(%rbp), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
.L1216:
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	$10, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	buf_putc
	addq	$16, %rsp
	jmp	.L1136
.L1213:
	movzbl	-17456(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1219
	movq	-17464(%rbp), %rax
	addq	$2, %rax
	movzbl	(%rax), %edx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L1219:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1218
	movslq	-144(%rbp), %rax
	pushq	%rax
	movq	$1, %rax
	movq	%rax, %rcx
	popq	%rax
	addq	%rcx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	leaq	.LC94(%rip), %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	diag_error
	addq	$8, %rsp
	addq	$24, %rsp
	movq	-40(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1221
	movq	-40(%rbp), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
.L1221:
	movq	-17464(%rbp), %rax
	pushq	%rax
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, %rdx
	popq	%rax
	movb	%dl, (%rax)
	movq	%rdx, %rax
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	$10, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	buf_putc
	addq	$16, %rsp
	jmp	.L1136
.L1218:
	movzbl	-17456(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1222
	movq	-17464(%rbp), %rax
	addq	$1, %rax
	movzbl	(%rax), %edx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	xorq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1224
	movslq	g_n_frames(%rip), %rax
	pushq	%rax
	movq	$1, %rax
	movq	%rax, %rcx
	popq	%rax
	subq	%rcx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	frames_emit
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, %rdx
	testq	%rdx, %rdx
	setne	%dl
	movzbq	%dl, %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L1224:
	jmp	.L1223
.L1222:
	movzbl	-168(%rbp), %eax
.L1223:
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, -17472(%rbp)
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, -17480(%rbp)
	movzbl	-17472(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1226
	leaq	-16584(%rbp), %rax
	pushq	%rax
	movq	-24(%rbp), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	pp_subst_defined
	addq	$16, %rsp
	movq	%rax, -17488(%rbp)
	movq	$0, -17512(%rbp)
	movq	$0, -17504(%rbp)
	movq	$0, -17496(%rbp)
	movq	-17488(%rbp), %rax
	movq	%rax, %rdx
	leaq	-17512(%rbp), %rax
	movq	%rdx, (%rax)
	movq	-80(%rbp), %rax
	pushq	%rax
	movslq	-144(%rbp), %rax
	movq	%rax, %rcx
	imulq	$8, %rcx, %rcx
	pushq	%rcx
	movq	-112(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rcx
	popq	%rax
	imulq	$4, %rcx, %rcx
	addq	%rcx, %rax
	pushq	%rax
	movq	-16592(%rbp), %rax
	movq	%rax, %rcx
	popq	%rax
	imulq	$4, %rcx, %rcx
	addq	%rcx, %rax
	movq	%rax, %rdx
	leaq	-17504(%rbp), %rax
	movq	%rdx, (%rax)
	movq	-136(%rbp), %rax
	movq	%rax, %rdx
	leaq	-17496(%rbp), %rax
	movq	%rdx, (%rax)
	leaq	-17536(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	buf_init
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	-17536(%rbp), %rax
	pushq	%rax
	movq	-17488(%rbp), %rax
	pushq	%rax
	movq	$48, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$0, %rax
	pushq	%rax
	leaq	-17512(%rbp), %rax
	pushq	%rax
	movq	-17488(%rbp), %rax
	pushq	%rax
	movq	40(%rsp), %rdi
	movq	32(%rsp), %rsi
	movq	24(%rsp), %rdx
	movq	16(%rsp), %rcx
	movq	8(%rsp), %r8
	movq	0(%rsp), %r9
	movl	$0, %eax
	call	expand_into
	addq	$48, %rsp
	movq	-17488(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	free
	addq	$8, %rsp
	addq	$8, %rsp
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, -17544(%rbp)
	leaq	-17536(%rbp), %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1227
	leaq	-17536(%rbp), %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	jmp	.L1228
.L1227:
	leaq	.LC46(%rip), %rax
.L1228:
	pushq	%rax
	leaq	-17544(%rbp), %rax
	pushq	%rax
	movq	$0, %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	eval_if_expr
	addq	$8, %rsp
	addq	$24, %rsp
	movq	%rax, -17552(%rbp)
	leaq	-17536(%rbp), %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	free
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	-17480(%rbp), %rax
	pushq	%rax
	movzbl	-17544(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1229
	movq	-17552(%rbp), %rax
	pushq	%rax
	movq	$0, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L1229:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, %rdx
	popq	%rax
	movb	%dl, (%rax)
	movq	%rdx, %rax
	movzbl	-17544(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	xorq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1231
	movslq	-144(%rbp), %rax
	pushq	%rax
	movq	$1, %rax
	movq	%rax, %rcx
	popq	%rax
	addq	%rcx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	leaq	.LC95(%rip), %rax
	pushq	%rax
	leaq	-200(%rbp), %rax
	pushq	%rax
	leaq	-16584(%rbp), %rax
	pushq	%rax
	movq	32(%rsp), %rdi
	movq	24(%rsp), %rsi
	movq	16(%rsp), %rdx
	movq	8(%rsp), %rcx
	movq	0(%rsp), %r8
	subq	$8, %rsp
	movl	$0, %eax
	call	diag_error
	addq	$8, %rsp
	addq	$40, %rsp
	movq	-40(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1233
	movq	-40(%rbp), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
.L1233:
.L1231:
.L1226:
	movzbl	-17456(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1234
	movq	-17464(%rbp), %rax
	pushq	%rax
	movzbl	-17480(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, %rdx
	popq	%rax
	movb	%dl, (%rax)
	movq	%rdx, %rax
	movzbl	-17480(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1237
	movq	-17464(%rbp), %rax
	addq	$1, %rax
	pushq	%rax
	movq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, %rdx
	popq	%rax
	movb	%dl, (%rax)
	movq	%rdx, %rax
.L1237:
	jmp	.L1235
.L1234:
	movzbl	-17480(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	pushq	%rax
	movzbl	-17480(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	push_frame
	addq	$16, %rsp
.L1235:
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	$10, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	buf_putc
	addq	$16, %rsp
	jmp	.L1136
.L1208:
	leaq	-200(%rbp), %rax
	pushq	%rax
	leaq	.LC96(%rip), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	strcmp
	addq	$16, %rsp
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$0, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L1240
	leaq	-200(%rbp), %rax
	pushq	%rax
	leaq	.LC97(%rip), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	strcmp
	addq	$16, %rsp
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$0, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L1240:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1239
	movslq	g_n_frames(%rip), %rax
	pushq	%rax
	movslq	-48(%rbp), %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setg	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1241
	movl	$0, %eax
	call	top_frame
	addq	$0, %rsp
	jmp	.L1242
.L1241:
	movq	$0, %rax
.L1242:
	movq	%rax, -17560(%rbp)
	movq	-17560(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	xorq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1244
	movslq	-144(%rbp), %rax
	pushq	%rax
	movq	$1, %rax
	movq	%rax, %rcx
	popq	%rax
	addq	%rcx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	leaq	.LC98(%rip), %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	diag_error
	addq	$8, %rsp
	addq	$24, %rsp
	movq	-40(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1246
	movq	-40(%rbp), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
.L1246:
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	$10, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	buf_putc
	addq	$16, %rsp
	jmp	.L1136
.L1244:
	movq	-17560(%rbp), %rax
	addq	$2, %rax
	movzbl	(%rax), %edx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1248
	movslq	-144(%rbp), %rax
	pushq	%rax
	movq	$1, %rax
	movq	%rax, %rcx
	popq	%rax
	addq	%rcx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	leaq	.LC99(%rip), %rax
	pushq	%rax
	leaq	-200(%rbp), %rax
	pushq	%rax
	movq	24(%rsp), %rdi
	movq	16(%rsp), %rsi
	movq	8(%rsp), %rdx
	movq	0(%rsp), %rcx
	movl	$0, %eax
	call	diag_error
	addq	$32, %rsp
	movq	-40(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1250
	movq	-40(%rbp), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
.L1250:
	movq	-17560(%rbp), %rax
	pushq	%rax
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, %rdx
	popq	%rax
	movb	%dl, (%rax)
	movq	%rdx, %rax
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	$10, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	buf_putc
	addq	$16, %rsp
	jmp	.L1136
.L1248:
	movq	-17560(%rbp), %rax
	addq	$1, %rax
	movzbl	(%rax), %edx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	xorq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1251
	leaq	-16584(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	strlen
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, -17824(%rbp)
	movq	-17824(%rbp), %rax
	pushq	%rax
	movq	$256, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setae	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1254
	leaq	-17824(%rbp), %rax
	pushq	%rax
	movq	$256, %rax
	pushq	%rax
	movq	$1, %rax
	movq	%rax, %rcx
	popq	%rax
	subq	%rcx, %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
.L1254:
	leaq	-17816(%rbp), %rax
	pushq	%rax
	leaq	-16584(%rbp), %rax
	pushq	%rax
	movq	-17824(%rbp), %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	memcpy
	addq	$8, %rsp
	addq	$24, %rsp
	movq	-17824(%rbp), %rax
	movq	%rax, %rcx
	pushq	%rcx
	leaq	-17816(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	pushq	%rax
	movq	$0, %rax
	movq	%rax, %rdx
	movsbq	%dl, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movb	%dl, (%rax)
	movq	%rdx, %rax
	leaq	-17816(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	macro_defined
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, %rdx
	testq	%rdx, %rdx
	setne	%dl
	movzbq	%dl, %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, -17832(%rbp)
	leaq	-200(%rbp), %rax
	pushq	%rax
	leaq	.LC97(%rip), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	strcmp
	addq	$16, %rsp
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$0, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1256
	leaq	-17832(%rbp), %rax
	pushq	%rax
	movzbl	-17832(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	xorq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, %rdx
	popq	%rax
	movb	%dl, (%rax)
	movq	%rdx, %rax
.L1256:
	movq	-17560(%rbp), %rax
	addq	$1, %rax
	pushq	%rax
	movzbl	-17832(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, %rdx
	popq	%rax
	movb	%dl, (%rax)
	movq	%rdx, %rax
	movq	-17560(%rbp), %rax
	pushq	%rax
	movzbl	-17832(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, %rdx
	popq	%rax
	movb	%dl, (%rax)
	movq	%rdx, %rax
	jmp	.L1252
.L1251:
	movq	-17560(%rbp), %rax
	pushq	%rax
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, %rdx
	popq	%rax
	movb	%dl, (%rax)
	movq	%rdx, %rax
.L1252:
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	$10, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	buf_putc
	addq	$16, %rsp
	jmp	.L1136
.L1239:
	leaq	-200(%rbp), %rax
	pushq	%rax
	leaq	.LC100(%rip), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	strcmp
	addq	$16, %rsp
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$0, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1258
	movzbl	-168(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1262
	movq	-8(%rbp), %rax
	pushq	%rax
	leaq	-16584(%rbp), %rax
	pushq	%rax
	movq	-24(%rbp), %rax
	pushq	%rax
	movslq	-144(%rbp), %rax
	pushq	%rax
	movq	$1, %rax
	movq	%rax, %rcx
	popq	%rax
	addq	%rcx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	24(%rsp), %rdi
	movq	16(%rsp), %rsi
	movq	8(%rsp), %rdx
	movq	0(%rsp), %rcx
	movl	$0, %eax
	call	process_embed
	addq	$32, %rsp
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	xorq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L1262:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1261
	movq	-40(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L1261:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1260
	movq	-40(%rbp), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
.L1260:
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	$10, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	buf_putc
	addq	$16, %rsp
	jmp	.L1136
.L1258:
	leaq	-200(%rbp), %rax
	pushq	%rax
	leaq	.LC101(%rip), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	strcmp
	addq	$16, %rsp
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$0, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1264
	movslq	g_n_frames(%rip), %rax
	pushq	%rax
	movslq	-48(%rbp), %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setg	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1265
	movl	$0, %eax
	call	top_frame
	addq	$0, %rsp
	jmp	.L1266
.L1265:
	movq	$0, %rax
.L1266:
	movq	%rax, -17840(%rbp)
	movq	-17840(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	xorq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1268
	movslq	-144(%rbp), %rax
	pushq	%rax
	movq	$1, %rax
	movq	%rax, %rcx
	popq	%rax
	addq	%rcx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	leaq	.LC102(%rip), %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	diag_error
	addq	$8, %rsp
	addq	$24, %rsp
	movq	-40(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1270
	movq	-40(%rbp), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
.L1270:
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	$10, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	buf_putc
	addq	$16, %rsp
	jmp	.L1136
.L1268:
	movq	-17840(%rbp), %rax
	addq	$2, %rax
	movzbl	(%rax), %edx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1272
	movslq	-144(%rbp), %rax
	pushq	%rax
	movq	$1, %rax
	movq	%rax, %rcx
	popq	%rax
	addq	%rcx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	leaq	.LC103(%rip), %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	diag_error
	addq	$8, %rsp
	addq	$24, %rsp
	movq	-40(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1274
	movq	-40(%rbp), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
.L1274:
.L1272:
	movq	-17840(%rbp), %rax
	addq	$2, %rax
	pushq	%rax
	movq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, %rdx
	popq	%rax
	movb	%dl, (%rax)
	movq	%rdx, %rax
	movq	-17840(%rbp), %rax
	addq	$1, %rax
	movzbl	(%rax), %edx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	xorq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1275
	movq	-17840(%rbp), %rax
	addq	$1, %rax
	pushq	%rax
	movq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, %rdx
	popq	%rax
	movb	%dl, (%rax)
	movq	%rdx, %rax
	movq	-17840(%rbp), %rax
	pushq	%rax
	movq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, %rdx
	popq	%rax
	movb	%dl, (%rax)
	movq	%rdx, %rax
	jmp	.L1276
.L1275:
	movq	-17840(%rbp), %rax
	pushq	%rax
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, %rdx
	popq	%rax
	movb	%dl, (%rax)
	movq	%rdx, %rax
.L1276:
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	$10, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	buf_putc
	addq	$16, %rsp
	jmp	.L1136
.L1264:
	leaq	-200(%rbp), %rax
	pushq	%rax
	leaq	.LC104(%rip), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	strcmp
	addq	$16, %rsp
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$0, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1278
	movslq	g_n_frames(%rip), %rax
	pushq	%rax
	movslq	-48(%rbp), %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1280
	movslq	-144(%rbp), %rax
	pushq	%rax
	movq	$1, %rax
	movq	%rax, %rcx
	popq	%rax
	addq	%rcx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	leaq	.LC105(%rip), %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	diag_error
	addq	$8, %rsp
	addq	$24, %rsp
	movq	-40(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1282
	movq	-40(%rbp), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
.L1282:
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	$10, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	buf_putc
	addq	$16, %rsp
	jmp	.L1136
.L1280:
	movl	$0, %eax
	call	pop_frame
	addq	$0, %rsp
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	$10, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	buf_putc
	addq	$16, %rsp
	jmp	.L1136
.L1278:
	movzbl	-168(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1285
	leaq	-200(%rbp), %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L1286
	leaq	-16584(%rbp), %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L1286:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L1285:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1284
	movslq	-144(%rbp), %rax
	pushq	%rax
	movq	$1, %rax
	movq	%rax, %rcx
	popq	%rax
	addq	%rcx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	leaq	.LC106(%rip), %rax
	pushq	%rax
	leaq	-200(%rbp), %rax
	pushq	%rax
	movq	24(%rsp), %rdi
	movq	16(%rsp), %rsi
	movq	8(%rsp), %rdx
	movq	0(%rsp), %rcx
	movl	$0, %eax
	call	diag_warn
	addq	$32, %rsp
.L1284:
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	$10, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	buf_putc
	addq	$16, %rsp
	jmp	.L1136
.L1140:
	movzbl	-168(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1287
	movslq	-144(%rbp), %rax
	pushq	%rax
	movq	$1, %rax
	movq	%rax, %rcx
	popq	%rax
	addq	%rcx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -17848(%rbp)
.L1289:
	movslq	-17848(%rbp), %rax
	pushq	%rax
	movslq	-104(%rbp), %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setl	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1291
	movslq	-17848(%rbp), %rax
	movq	%rax, %rcx
	imulq	$8, %rcx, %rcx
	pushq	%rcx
	movq	-120(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	skip_ws_comment
	addq	$8, %rsp
	addq	$8, %rsp
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$35, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L1291:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1290
	leaq	-17848(%rbp), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
	jmp	.L1289
.L1290:
	leaq	-17872(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	buf_init
	addq	$8, %rsp
	addq	$8, %rsp
	movslq	-144(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -17880(%rbp)
.L1292:
	movslq	-17880(%rbp), %rax
	pushq	%rax
	movslq	-17848(%rbp), %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setl	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1293
	leaq	-17872(%rbp), %rax
	pushq	%rax
	movslq	-17880(%rbp), %rax
	movq	%rax, %rcx
	imulq	$8, %rcx, %rcx
	pushq	%rcx
	movq	-120(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	buf_puts
	addq	$16, %rsp
	leaq	-17872(%rbp), %rax
	pushq	%rax
	movq	$10, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	buf_putc
	addq	$16, %rsp
.L1294:
	leaq	-17880(%rbp), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
	jmp	.L1292
.L1293:
	movq	$0, -17904(%rbp)
	movq	$0, -17896(%rbp)
	movq	$0, -17888(%rbp)
	leaq	-17872(%rbp), %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	leaq	-17904(%rbp), %rax
	movq	%rdx, (%rax)
	movq	-80(%rbp), %rax
	pushq	%rax
	movslq	-144(%rbp), %rax
	movq	%rax, %rcx
	imulq	$8, %rcx, %rcx
	pushq	%rcx
	movq	-112(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rcx
	popq	%rax
	imulq	$4, %rcx, %rcx
	addq	%rcx, %rax
	movq	%rax, %rdx
	leaq	-17896(%rbp), %rax
	movq	%rdx, (%rax)
	movq	-136(%rbp), %rax
	movq	%rax, %rdx
	leaq	-17888(%rbp), %rax
	movq	%rdx, (%rax)
	movq	-8(%rbp), %rax
	pushq	%rax
	leaq	-17872(%rbp), %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$48, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$0, %rax
	pushq	%rax
	leaq	-17904(%rbp), %rax
	pushq	%rax
	leaq	-17872(%rbp), %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	40(%rsp), %rdi
	movq	32(%rsp), %rsi
	movq	24(%rsp), %rdx
	movq	16(%rsp), %rcx
	movq	8(%rsp), %r8
	movq	0(%rsp), %r9
	movl	$0, %eax
	call	expand_into
	addq	$48, %rsp
	leaq	-17872(%rbp), %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	free
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	-144(%rbp), %rax
	pushq	%rax
	movslq	-17848(%rbp), %rax
	pushq	%rax
	movq	$1, %rax
	movq	%rax, %rcx
	popq	%rax
	subq	%rcx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	jmp	.L1288
.L1287:
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	$10, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	buf_putc
	addq	$16, %rsp
.L1288:
.L1136:
	leaq	-144(%rbp), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
	jmp	.L1134
.L1135:
	movq	-128(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	free
	addq	$8, %rsp
	addq	$8, %rsp
	movq	-80(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	free
	addq	$8, %rsp
	addq	$8, %rsp
	movq	-112(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	free
	addq	$8, %rsp
	addq	$8, %rsp
	movq	-120(%rbp), %rax
	pushq	%rax
	movslq	-104(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	free_lines
	addq	$16, %rsp
	movslq	g_n_frames(%rip), %rax
	pushq	%rax
	movslq	-48(%rbp), %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1296
	movslq	-104(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	leaq	.LC107(%rip), %rax
	pushq	%rax
	movq	-16(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1297
	movq	-16(%rbp), %rax
	jmp	.L1298
.L1297:
	movq	g_main_filename(%rip), %rax
.L1298:
	pushq	%rax
	movq	24(%rsp), %rdi
	movq	16(%rsp), %rsi
	movq	8(%rsp), %rdx
	movq	0(%rsp), %rcx
	movl	$0, %eax
	call	diag_error
	addq	$32, %rsp
	movq	-40(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1300
	movq	-40(%rbp), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
.L1300:
	leaq	g_n_frames(%rip), %rax
	pushq	%rax
	movslq	-48(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
.L1296:
.Lepi_360:
	leave
	ret
	.size	process_lines, .-process_lines
	.text
	.globl	preprocess
	.type	preprocess, @function
preprocess:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$224, %rsp
	movq	%rdi, %rax
	movq	%rax, -8(%rbp)
	movq	%rsi, %rax
	movq	%rax, -16(%rbp)
	movq	%rdx, %rax
	movq	%rax, -24(%rbp)
	movq	%rcx, %rax
	movq	%rax, -32(%rbp)
	movq	-32(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1302
	movq	-32(%rbp), %rax
	pushq	%rax
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
.L1302:
	leaq	g_n_macros(%rip), %rax
	pushq	%rax
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	leaq	g_n_frames(%rip), %rax
	pushq	%rax
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	leaq	g_n_once_files(%rip), %rax
	pushq	%rax
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -40(%rbp)
.L1303:
	movslq	-40(%rbp), %rax
	pushq	%rax
	movslq	g_n_builtin_dirs(%rip), %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setl	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1304
	movslq	-40(%rbp), %rax
	movq	%rax, %rcx
	imulq	$8, %rcx, %rcx
	pushq	%rcx
	movq	g_builtin_dirs(%rip), %rax
	popq	%rcx
	addq	%rcx, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	free
	addq	$8, %rsp
	addq	$8, %rsp
.L1305:
	leaq	-40(%rbp), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
	jmp	.L1303
.L1304:
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -48(%rbp)
.L1306:
	movslq	-48(%rbp), %rax
	pushq	%rax
	movslq	g_n_system_dirs(%rip), %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setl	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1307
	movslq	-48(%rbp), %rax
	movq	%rax, %rcx
	imulq	$8, %rcx, %rcx
	pushq	%rcx
	movq	g_system_dirs(%rip), %rax
	popq	%rcx
	addq	%rcx, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	free
	addq	$8, %rsp
	addq	$8, %rsp
.L1308:
	leaq	-48(%rbp), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
	jmp	.L1306
.L1307:
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -56(%rbp)
.L1309:
	movslq	-56(%rbp), %rax
	pushq	%rax
	movslq	g_n_once_files(%rip), %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setl	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1310
	movslq	-56(%rbp), %rax
	movq	%rax, %rcx
	imulq	$8, %rcx, %rcx
	pushq	%rcx
	leaq	g_once_files(%rip), %rax
	popq	%rcx
	addq	%rcx, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	free
	addq	$8, %rsp
	addq	$8, %rsp
.L1311:
	leaq	-56(%rbp), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
	jmp	.L1309
.L1310:
	leaq	g_n_once_files(%rip), %rax
	pushq	%rax
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	movq	g_builtin_dirs(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	free
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	g_builtin_dirs(%rip), %rax
	pushq	%rax
	movq	$0, %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	g_system_dirs(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	free
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	g_system_dirs(%rip), %rax
	pushq	%rax
	movq	$0, %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	leaq	g_n_builtin_dirs(%rip), %rax
	pushq	%rax
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	leaq	g_n_system_dirs(%rip), %rax
	pushq	%rax
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	movl	$0, %eax
	call	init_include_dirs
	addq	$0, %rsp
	movslq	g_n_user_dirs(%rip), %rax
	pushq	%rax
	movq	$0, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setg	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1313
	movslq	g_n_builtin_dirs(%rip), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -64(%rbp)
	leaq	g_builtin_dirs(%rip), %rax
	pushq	%rax
	movq	g_builtin_dirs(%rip), %rax
	pushq	%rax
	movq	$8, %rax
	pushq	%rax
	movslq	-64(%rbp), %rax
	pushq	%rax
	movslq	g_n_user_dirs(%rip), %rax
	movq	%rax, %rcx
	popq	%rax
	addq	%rcx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rcx
	popq	%rax
	imulq	%rcx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	subq	$8, %rsp
	movl	$0, %eax
	call	xrealloc
	addq	$8, %rsp
	addq	$16, %rsp
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	g_builtin_dirs(%rip), %rax
	pushq	%rax
	movslq	g_n_user_dirs(%rip), %rax
	movq	%rax, %rcx
	popq	%rax
	imulq	$8, %rcx, %rcx
	addq	%rcx, %rax
	pushq	%rax
	movq	g_builtin_dirs(%rip), %rax
	pushq	%rax
	movq	$8, %rax
	pushq	%rax
	movslq	-64(%rbp), %rax
	movq	%rax, %rcx
	popq	%rax
	imulq	%rcx, %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	memmove
	addq	$8, %rsp
	addq	$24, %rsp
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -72(%rbp)
.L1314:
	movslq	-72(%rbp), %rax
	pushq	%rax
	movslq	g_n_user_dirs(%rip), %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setl	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1315
	movslq	-72(%rbp), %rax
	movq	%rax, %rcx
	imulq	$8, %rcx, %rcx
	pushq	%rcx
	movq	g_builtin_dirs(%rip), %rax
	popq	%rcx
	addq	%rcx, %rax
	pushq	%rax
	movslq	-72(%rbp), %rax
	movq	%rax, %rcx
	imulq	$8, %rcx, %rcx
	pushq	%rcx
	movq	g_user_dirs(%rip), %rax
	popq	%rcx
	addq	%rcx, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	movl	$0, %eax
	call	strdup
	addq	$8, %rsp
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
.L1316:
	leaq	-72(%rbp), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
	jmp	.L1314
.L1315:
	leaq	g_n_builtin_dirs(%rip), %rax
	pushq	%rax
	movslq	-64(%rbp), %rax
	pushq	%rax
	movslq	g_n_user_dirs(%rip), %rax
	movq	%rax, %rcx
	popq	%rax
	addq	%rcx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
.L1313:
	leaq	.LC108(%rip), %rax
	pushq	%rax
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	pushq	%rax
	movq	$0, %rax
	pushq	%rax
	leaq	.LC109(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	movl	$0, %eax
	call	strdup
	addq	$8, %rsp
	pushq	%rax
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	32(%rsp), %rdi
	movq	24(%rsp), %rsi
	movq	16(%rsp), %rdx
	movq	8(%rsp), %rcx
	movq	0(%rsp), %r8
	subq	$8, %rsp
	movl	$0, %eax
	call	macro_define
	addq	$8, %rsp
	addq	$40, %rsp
	leaq	.LC110(%rip), %rax
	pushq	%rax
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	pushq	%rax
	movq	$0, %rax
	pushq	%rax
	leaq	.LC109(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	movl	$0, %eax
	call	strdup
	addq	$8, %rsp
	pushq	%rax
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	32(%rsp), %rdi
	movq	24(%rsp), %rsi
	movq	16(%rsp), %rdx
	movq	8(%rsp), %rcx
	movq	0(%rsp), %r8
	subq	$8, %rsp
	movl	$0, %eax
	call	macro_define
	addq	$8, %rsp
	addq	$40, %rsp
	leaq	.LC111(%rip), %rax
	pushq	%rax
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	pushq	%rax
	movq	$0, %rax
	pushq	%rax
	leaq	.LC109(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	movl	$0, %eax
	call	strdup
	addq	$8, %rsp
	pushq	%rax
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	32(%rsp), %rdi
	movq	24(%rsp), %rsi
	movq	16(%rsp), %rdx
	movq	8(%rsp), %rcx
	movq	0(%rsp), %r8
	subq	$8, %rsp
	movl	$0, %eax
	call	macro_define
	addq	$8, %rsp
	addq	$40, %rsp
	leaq	.LC112(%rip), %rax
	pushq	%rax
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	pushq	%rax
	movq	$0, %rax
	pushq	%rax
	leaq	.LC109(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	movl	$0, %eax
	call	strdup
	addq	$8, %rsp
	pushq	%rax
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	32(%rsp), %rdi
	movq	24(%rsp), %rsi
	movq	16(%rsp), %rdx
	movq	8(%rsp), %rcx
	movq	0(%rsp), %r8
	subq	$8, %rsp
	movl	$0, %eax
	call	macro_define
	addq	$8, %rsp
	addq	$40, %rsp
	leaq	.LC113(%rip), %rax
	pushq	%rax
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	pushq	%rax
	movq	$0, %rax
	pushq	%rax
	movq	-24(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	movl	$0, %eax
	call	strdup
	addq	$8, %rsp
	pushq	%rax
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	32(%rsp), %rdi
	movq	24(%rsp), %rsi
	movq	16(%rsp), %rdx
	movq	8(%rsp), %rcx
	movq	0(%rsp), %r8
	subq	$8, %rsp
	movl	$0, %eax
	call	macro_define
	addq	$8, %rsp
	addq	$40, %rsp
	leaq	.LC114(%rip), %rax
	pushq	%rax
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	pushq	%rax
	movq	$0, %rax
	pushq	%rax
	leaq	.LC109(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	movl	$0, %eax
	call	strdup
	addq	$8, %rsp
	pushq	%rax
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	32(%rsp), %rdi
	movq	24(%rsp), %rsi
	movq	16(%rsp), %rdx
	movq	8(%rsp), %rcx
	movq	0(%rsp), %r8
	subq	$8, %rsp
	movl	$0, %eax
	call	macro_define
	addq	$8, %rsp
	addq	$40, %rsp
	leaq	.LC115(%rip), %rax
	pushq	%rax
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	pushq	%rax
	movq	$0, %rax
	pushq	%rax
	leaq	.LC109(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	movl	$0, %eax
	call	strdup
	addq	$8, %rsp
	pushq	%rax
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	32(%rsp), %rdi
	movq	24(%rsp), %rsi
	movq	16(%rsp), %rdx
	movq	8(%rsp), %rcx
	movq	0(%rsp), %r8
	subq	$8, %rsp
	movl	$0, %eax
	call	macro_define
	addq	$8, %rsp
	addq	$40, %rsp
	leaq	.LC116(%rip), %rax
	pushq	%rax
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	pushq	%rax
	movq	$0, %rax
	pushq	%rax
	leaq	.LC109(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	movl	$0, %eax
	call	strdup
	addq	$8, %rsp
	pushq	%rax
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	32(%rsp), %rdi
	movq	24(%rsp), %rsi
	movq	16(%rsp), %rdx
	movq	8(%rsp), %rcx
	movq	0(%rsp), %r8
	subq	$8, %rsp
	movl	$0, %eax
	call	macro_define
	addq	$8, %rsp
	addq	$40, %rsp
	leaq	.LC117(%rip), %rax
	pushq	%rax
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	pushq	%rax
	movq	$0, %rax
	pushq	%rax
	leaq	.LC109(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	movl	$0, %eax
	call	strdup
	addq	$8, %rsp
	pushq	%rax
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	32(%rsp), %rdi
	movq	24(%rsp), %rsi
	movq	16(%rsp), %rdx
	movq	8(%rsp), %rcx
	movq	0(%rsp), %r8
	subq	$8, %rsp
	movl	$0, %eax
	call	macro_define
	addq	$8, %rsp
	addq	$40, %rsp
	leaq	.LC118(%rip), %rax
	pushq	%rax
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	pushq	%rax
	movq	$0, %rax
	pushq	%rax
	leaq	.LC109(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	movl	$0, %eax
	call	strdup
	addq	$8, %rsp
	pushq	%rax
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	32(%rsp), %rdi
	movq	24(%rsp), %rsi
	movq	16(%rsp), %rdx
	movq	8(%rsp), %rcx
	movq	0(%rsp), %r8
	subq	$8, %rsp
	movl	$0, %eax
	call	macro_define
	addq	$8, %rsp
	addq	$40, %rsp
	leaq	.LC119(%rip), %rax
	pushq	%rax
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	pushq	%rax
	movq	$0, %rax
	pushq	%rax
	leaq	.LC109(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	movl	$0, %eax
	call	strdup
	addq	$8, %rsp
	pushq	%rax
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	32(%rsp), %rdi
	movq	24(%rsp), %rsi
	movq	16(%rsp), %rdx
	movq	8(%rsp), %rcx
	movq	0(%rsp), %r8
	subq	$8, %rsp
	movl	$0, %eax
	call	macro_define
	addq	$8, %rsp
	addq	$40, %rsp
	leaq	.LC120(%rip), %rax
	pushq	%rax
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	pushq	%rax
	movq	$0, %rax
	pushq	%rax
	leaq	.LC109(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	movl	$0, %eax
	call	strdup
	addq	$8, %rsp
	pushq	%rax
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	32(%rsp), %rdi
	movq	24(%rsp), %rsi
	movq	16(%rsp), %rdx
	movq	8(%rsp), %rcx
	movq	0(%rsp), %r8
	subq	$8, %rsp
	movl	$0, %eax
	call	macro_define
	addq	$8, %rsp
	addq	$40, %rsp
	leaq	.LC121(%rip), %rax
	pushq	%rax
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	pushq	%rax
	movq	$0, %rax
	pushq	%rax
	leaq	.LC109(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	movl	$0, %eax
	call	strdup
	addq	$8, %rsp
	pushq	%rax
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	32(%rsp), %rdi
	movq	24(%rsp), %rsi
	movq	16(%rsp), %rdx
	movq	8(%rsp), %rcx
	movq	0(%rsp), %r8
	subq	$8, %rsp
	movl	$0, %eax
	call	macro_define
	addq	$8, %rsp
	addq	$40, %rsp
	leaq	.LC122(%rip), %rax
	pushq	%rax
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	pushq	%rax
	movq	$0, %rax
	pushq	%rax
	leaq	.LC109(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	movl	$0, %eax
	call	strdup
	addq	$8, %rsp
	pushq	%rax
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	32(%rsp), %rdi
	movq	24(%rsp), %rsi
	movq	16(%rsp), %rdx
	movq	8(%rsp), %rcx
	movq	0(%rsp), %r8
	subq	$8, %rsp
	movl	$0, %eax
	call	macro_define
	addq	$8, %rsp
	addq	$40, %rsp
	leaq	.LC123(%rip), %rax
	pushq	%rax
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	pushq	%rax
	movq	$0, %rax
	pushq	%rax
	leaq	.LC109(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	movl	$0, %eax
	call	strdup
	addq	$8, %rsp
	pushq	%rax
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	32(%rsp), %rdi
	movq	24(%rsp), %rsi
	movq	16(%rsp), %rdx
	movq	8(%rsp), %rcx
	movq	0(%rsp), %r8
	subq	$8, %rsp
	movl	$0, %eax
	call	macro_define
	addq	$8, %rsp
	addq	$40, %rsp
	leaq	.LC124(%rip), %rax
	pushq	%rax
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	pushq	%rax
	movq	$0, %rax
	pushq	%rax
	leaq	.LC109(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	movl	$0, %eax
	call	strdup
	addq	$8, %rsp
	pushq	%rax
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	32(%rsp), %rdi
	movq	24(%rsp), %rsi
	movq	16(%rsp), %rdx
	movq	8(%rsp), %rcx
	movq	0(%rsp), %r8
	subq	$8, %rsp
	movl	$0, %eax
	call	macro_define
	addq	$8, %rsp
	addq	$40, %rsp
	leaq	.LC125(%rip), %rax
	pushq	%rax
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	pushq	%rax
	movq	$0, %rax
	pushq	%rax
	leaq	.LC109(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	movl	$0, %eax
	call	strdup
	addq	$8, %rsp
	pushq	%rax
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	32(%rsp), %rdi
	movq	24(%rsp), %rsi
	movq	16(%rsp), %rdx
	movq	8(%rsp), %rcx
	movq	0(%rsp), %r8
	subq	$8, %rsp
	movl	$0, %eax
	call	macro_define
	addq	$8, %rsp
	addq	$40, %rsp
	leaq	.LC126(%rip), %rax
	pushq	%rax
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	pushq	%rax
	movq	$0, %rax
	pushq	%rax
	leaq	.LC127(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	movl	$0, %eax
	call	strdup
	addq	$8, %rsp
	pushq	%rax
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	32(%rsp), %rdi
	movq	24(%rsp), %rsi
	movq	16(%rsp), %rdx
	movq	8(%rsp), %rcx
	movq	0(%rsp), %r8
	subq	$8, %rsp
	movl	$0, %eax
	call	macro_define
	addq	$8, %rsp
	addq	$40, %rsp
	leaq	.LC128(%rip), %rax
	pushq	%rax
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	pushq	%rax
	movq	$0, %rax
	pushq	%rax
	leaq	.LC129(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	movl	$0, %eax
	call	strdup
	addq	$8, %rsp
	pushq	%rax
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	32(%rsp), %rdi
	movq	24(%rsp), %rsi
	movq	16(%rsp), %rdx
	movq	8(%rsp), %rcx
	movq	0(%rsp), %r8
	subq	$8, %rsp
	movl	$0, %eax
	call	macro_define
	addq	$8, %rsp
	addq	$40, %rsp
	leaq	.LC130(%rip), %rax
	pushq	%rax
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	pushq	%rax
	movq	$0, %rax
	pushq	%rax
	leaq	.LC131(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	movl	$0, %eax
	call	strdup
	addq	$8, %rsp
	pushq	%rax
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	32(%rsp), %rdi
	movq	24(%rsp), %rsi
	movq	16(%rsp), %rdx
	movq	8(%rsp), %rcx
	movq	0(%rsp), %r8
	subq	$8, %rsp
	movl	$0, %eax
	call	macro_define
	addq	$8, %rsp
	addq	$40, %rsp
	leaq	.LC132(%rip), %rax
	pushq	%rax
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	pushq	%rax
	movq	$0, %rax
	pushq	%rax
	leaq	.LC109(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	movl	$0, %eax
	call	strdup
	addq	$8, %rsp
	pushq	%rax
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	32(%rsp), %rdi
	movq	24(%rsp), %rsi
	movq	16(%rsp), %rdx
	movq	8(%rsp), %rcx
	movq	0(%rsp), %r8
	subq	$8, %rsp
	movl	$0, %eax
	call	macro_define
	addq	$8, %rsp
	addq	$40, %rsp
	leaq	.LC133(%rip), %rax
	pushq	%rax
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	pushq	%rax
	movq	$0, %rax
	pushq	%rax
	leaq	.LC134(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	movl	$0, %eax
	call	strdup
	addq	$8, %rsp
	pushq	%rax
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	32(%rsp), %rdi
	movq	24(%rsp), %rsi
	movq	16(%rsp), %rdx
	movq	8(%rsp), %rcx
	movq	0(%rsp), %r8
	subq	$8, %rsp
	movl	$0, %eax
	call	macro_define
	addq	$8, %rsp
	addq	$40, %rsp
	leaq	g_c23_mode(%rip), %rax
	pushq	%rax
	movq	-24(%rbp), %rax
	pushq	%rax
	leaq	.LC135(%rip), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	subq	$8, %rsp
	movl	$0, %eax
	call	strcmp
	addq	$8, %rsp
	addq	$16, %rsp
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$0, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, %rdx
	popq	%rax
	movb	%dl, (%rax)
	movq	%rdx, %rax
	movzbl	g_c23_mode(%rip), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1318
	leaq	.LC136(%rip), %rax
	pushq	%rax
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	pushq	%rax
	movq	$0, %rax
	pushq	%rax
	leaq	.LC131(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	movl	$0, %eax
	call	strdup
	addq	$8, %rsp
	pushq	%rax
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	32(%rsp), %rdi
	movq	24(%rsp), %rsi
	movq	16(%rsp), %rdx
	movq	8(%rsp), %rcx
	movq	0(%rsp), %r8
	subq	$8, %rsp
	movl	$0, %eax
	call	macro_define
	addq	$8, %rsp
	addq	$40, %rsp
	leaq	.LC137(%rip), %rax
	pushq	%rax
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	pushq	%rax
	movq	$0, %rax
	pushq	%rax
	leaq	.LC109(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	movl	$0, %eax
	call	strdup
	addq	$8, %rsp
	pushq	%rax
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	32(%rsp), %rdi
	movq	24(%rsp), %rsi
	movq	16(%rsp), %rdx
	movq	8(%rsp), %rcx
	movq	0(%rsp), %r8
	subq	$8, %rsp
	movl	$0, %eax
	call	macro_define
	addq	$8, %rsp
	addq	$40, %rsp
	leaq	.LC138(%rip), %rax
	pushq	%rax
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	pushq	%rax
	movq	$0, %rax
	pushq	%rax
	leaq	.LC129(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	movl	$0, %eax
	call	strdup
	addq	$8, %rsp
	pushq	%rax
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	32(%rsp), %rdi
	movq	24(%rsp), %rsi
	movq	16(%rsp), %rdx
	movq	8(%rsp), %rcx
	movq	0(%rsp), %r8
	subq	$8, %rsp
	movl	$0, %eax
	call	macro_define
	addq	$8, %rsp
	addq	$40, %rsp
.L1318:
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -80(%rbp)
.L1319:
	movslq	-80(%rbp), %rax
	pushq	%rax
	movslq	g_n_user_defines(%rip), %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setl	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1320
	movslq	-80(%rbp), %rax
	movq	%rax, %rcx
	imulq	$8, %rcx, %rcx
	pushq	%rcx
	movq	g_user_defines(%rip), %rax
	popq	%rcx
	addq	%rcx, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, -88(%rbp)
	movq	-88(%rbp), %rax
	pushq	%rax
	movq	$61, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	strchr
	addq	$16, %rsp
	movq	%rax, -96(%rbp)
	movq	-96(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1322
	movq	-88(%rbp), %rax
	pushq	%rax
	movq	-96(%rbp), %rax
	pushq	%rax
	movq	-88(%rbp), %rax
	movq	%rax, %rcx
	popq	%rax
	subq	%rcx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	strndup
	addq	$16, %rsp
	jmp	.L1323
.L1322:
	movq	-88(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	strdup
	addq	$8, %rsp
	addq	$8, %rsp
.L1323:
	movq	%rax, -104(%rbp)
	movq	-104(%rbp), %rax
	pushq	%rax
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	pushq	%rax
	movq	$0, %rax
	pushq	%rax
	movq	-96(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1324
	movq	-96(%rbp), %rax
	pushq	%rax
	movq	$1, %rax
	movq	%rax, %rcx
	popq	%rax
	addq	%rcx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	movl	$0, %eax
	call	strdup
	addq	$8, %rsp
	jmp	.L1325
.L1324:
	leaq	.LC109(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	movl	$0, %eax
	call	strdup
	addq	$8, %rsp
.L1325:
	pushq	%rax
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	32(%rsp), %rdi
	movq	24(%rsp), %rsi
	movq	16(%rsp), %rdx
	movq	8(%rsp), %rcx
	movq	0(%rsp), %r8
	subq	$8, %rsp
	movl	$0, %eax
	call	macro_define
	addq	$8, %rsp
	addq	$40, %rsp
	movq	-104(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	free
	addq	$8, %rsp
	addq	$8, %rsp
.L1321:
	leaq	-80(%rbp), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
	jmp	.L1319
.L1320:
	movq	$0, -136(%rbp)
	movq	$0, -128(%rbp)
	movq	$0, -120(%rbp)
	movq	$0, -112(%rbp)
	movb	$34, -136(%rbp)
	movb	$74, -135(%rbp)
	movb	$97, -134(%rbp)
	movb	$110, -133(%rbp)
	movb	$32, -132(%rbp)
	movb	$32, -131(%rbp)
	movb	$49, -130(%rbp)
	movb	$32, -129(%rbp)
	movb	$49, -128(%rbp)
	movb	$57, -127(%rbp)
	movb	$55, -126(%rbp)
	movb	$48, -125(%rbp)
	movb	$34, -124(%rbp)
	movb	$0, -123(%rbp)
	movq	$0, -168(%rbp)
	movq	$0, -160(%rbp)
	movq	$0, -152(%rbp)
	movq	$0, -144(%rbp)
	movb	$34, -168(%rbp)
	movb	$48, -167(%rbp)
	movb	$48, -166(%rbp)
	movb	$58, -165(%rbp)
	movb	$48, -164(%rbp)
	movb	$48, -163(%rbp)
	movb	$58, -162(%rbp)
	movb	$48, -161(%rbp)
	movb	$48, -160(%rbp)
	movb	$34, -159(%rbp)
	movb	$0, -158(%rbp)
	movq	$0, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	time
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, -176(%rbp)
	movq	-176(%rbp), %rax
	pushq	%rax
	movq	$1, %rax
	negq	%rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1326
	leaq	-176(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	localtime
	addq	$8, %rsp
	addq	$8, %rsp
	jmp	.L1327
.L1326:
	movq	$0, %rax
.L1327:
	movq	%rax, -184(%rbp)
	movq	-184(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1329
	leaq	-136(%rbp), %rax
	pushq	%rax
	movq	$32, %rax
	pushq	%rax
	leaq	.LC139(%rip), %rax
	pushq	%rax
	movq	-184(%rbp), %rax
	pushq	%rax
	movq	24(%rsp), %rdi
	movq	16(%rsp), %rsi
	movq	8(%rsp), %rdx
	movq	0(%rsp), %rcx
	movl	$0, %eax
	call	strftime
	addq	$32, %rsp
	leaq	-168(%rbp), %rax
	pushq	%rax
	movq	$32, %rax
	pushq	%rax
	leaq	.LC140(%rip), %rax
	pushq	%rax
	movq	-184(%rbp), %rax
	pushq	%rax
	movq	24(%rsp), %rdi
	movq	16(%rsp), %rsi
	movq	8(%rsp), %rdx
	movq	0(%rsp), %rcx
	movl	$0, %eax
	call	strftime
	addq	$32, %rsp
.L1329:
	leaq	.LC141(%rip), %rax
	pushq	%rax
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	pushq	%rax
	movq	$0, %rax
	pushq	%rax
	leaq	-136(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	movl	$0, %eax
	call	strdup
	addq	$8, %rsp
	pushq	%rax
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	32(%rsp), %rdi
	movq	24(%rsp), %rsi
	movq	16(%rsp), %rdx
	movq	8(%rsp), %rcx
	movq	0(%rsp), %r8
	subq	$8, %rsp
	movl	$0, %eax
	call	macro_define
	addq	$8, %rsp
	addq	$40, %rsp
	leaq	.LC142(%rip), %rax
	pushq	%rax
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	pushq	%rax
	movq	$0, %rax
	pushq	%rax
	leaq	-168(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	movl	$0, %eax
	call	strdup
	addq	$8, %rsp
	pushq	%rax
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	32(%rsp), %rdi
	movq	24(%rsp), %rsi
	movq	16(%rsp), %rdx
	movq	8(%rsp), %rcx
	movq	0(%rsp), %r8
	subq	$8, %rsp
	movl	$0, %eax
	call	macro_define
	addq	$8, %rsp
	addq	$40, %rsp
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -192(%rbp)
	leaq	-216(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	buf_init
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	g_main_filename(%rip), %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	leaq	g_main_source(%rip), %rax
	pushq	%rax
	movq	-16(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	cur_dir_of
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, -224(%rbp)
	leaq	-216(%rbp), %rax
	pushq	%rax
	movq	$0, %rax
	pushq	%rax
	movq	-224(%rbp), %rax
	pushq	%rax
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	leaq	-192(%rbp), %rax
	pushq	%rax
	movq	32(%rsp), %rdi
	movq	24(%rsp), %rsi
	movq	16(%rsp), %rdx
	movq	8(%rsp), %rcx
	movq	0(%rsp), %r8
	subq	$8, %rsp
	movl	$0, %eax
	call	process_lines
	addq	$8, %rsp
	addq	$40, %rsp
	leaq	g_main_source(%rip), %rax
	pushq	%rax
	movq	$0, %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	-224(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	free
	addq	$8, %rsp
	addq	$8, %rsp
	movq	-32(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1331
	movq	-32(%rbp), %rax
	pushq	%rax
	movslq	-192(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
.L1331:
	leaq	-216(%rbp), %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1332
	leaq	-216(%rbp), %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	jmp	.L1333
.L1332:
	leaq	.LC46(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	strdup
	addq	$8, %rsp
	addq	$8, %rsp
.L1333:
	jmp	.Lepi_361
.Lepi_361:
	leave
	ret
	.size	preprocess, .-preprocess
	.text
	.globl	pp_cleanup
	.type	pp_cleanup, @function
pp_cleanup:
	pushq	%rbp
	movq	%rsp, %rbp
.Lepi_362:
	leave
	ret
	.size	pp_cleanup, .-pp_cleanup
	.section .note.GNU-stack,"",@progbits
	.section .rodata
.LC0:
	.byte	60,60,61
	.byte	0
	.section .rodata
.LC1:
	.byte	62,62,61
	.byte	0
	.section .rodata
.LC2:
	.byte	61,61
	.byte	0
	.section .rodata
.LC3:
	.byte	33,61
	.byte	0
	.section .rodata
.LC4:
	.byte	60,61
	.byte	0
	.section .rodata
.LC5:
	.byte	62,61
	.byte	0
	.section .rodata
.LC6:
	.byte	38,38
	.byte	0
	.section .rodata
.LC7:
	.byte	124,124
	.byte	0
	.section .rodata
.LC8:
	.byte	60,60
	.byte	0
	.section .rodata
.LC9:
	.byte	62,62
	.byte	0
	.section .rodata
.LC10:
	.byte	43,61
	.byte	0
	.section .rodata
.LC11:
	.byte	45,61
	.byte	0
	.section .rodata
.LC12:
	.byte	42,61
	.byte	0
	.section .rodata
.LC13:
	.byte	47,61
	.byte	0
	.section .rodata
.LC14:
	.byte	37,61
	.byte	0
	.section .rodata
.LC15:
	.byte	38,61
	.byte	0
	.section .rodata
.LC16:
	.byte	124,61
	.byte	0
	.section .rodata
.LC17:
	.byte	94,61
	.byte	0
	.section .rodata
.LC18:
	.byte	33
	.byte	0
	.section .rodata
.LC19:
	.byte	60
	.byte	0
	.section .rodata
.LC20:
	.byte	62
	.byte	0
	.section .rodata
.LC21:
	.byte	38
	.byte	0
	.section .rodata
.LC22:
	.byte	124
	.byte	0
	.section .rodata
.LC23:
	.byte	94
	.byte	0
	.section .rodata
.LC24:
	.byte	126
	.byte	0
	.section .rodata
.LC25:
	.byte	43
	.byte	0
	.section .rodata
.LC26:
	.byte	45
	.byte	0
	.section .rodata
.LC27:
	.byte	42
	.byte	0
	.section .rodata
.LC28:
	.byte	47
	.byte	0
	.section .rodata
.LC29:
	.byte	37
	.byte	0
	.section .rodata
.LC30:
	.byte	40
	.byte	0
	.section .rodata
.LC31:
	.byte	41
	.byte	0
	.section .rodata
.LC32:
	.byte	63
	.byte	0
	.section .rodata
.LC33:
	.byte	58
	.byte	0
	.section .rodata
.LC34:
	.byte	47,117,115,114,47,105,110,99,108,117,100,101
	.byte	0
	.section .rodata
.LC35:
	.byte	47,117,115,114,47,108,111,99,97,108,47,105,110,99,108,117
	.byte	100,101
	.byte	0
	.section .rodata
.LC36:
	.byte	47,117,115,114,47,105,110,99,108,117,100,101,47,120,56,54
	.byte	95,54,52,45,108,105,110,117,120,45,103,110,117
	.byte	0
	.section .rodata
.LC37:
	.byte	108,105,109,105,116
	.byte	0
	.section .rodata
.LC38:
	.byte	112,114,101,102,105,120
	.byte	0
	.section .rodata
.LC39:
	.byte	115,117,102,102,105,120
	.byte	0
	.section .rodata
.LC40:
	.byte	105,102,95,101,109,112,116,121
	.byte	0
	.section .rodata
.LC41:
	.byte	95,95,76,73,78,69,95,95
	.byte	0
	.section .rodata
.LC42:
	.byte	95,95,70,73,76,69,95,95
	.byte	0
	.section .rodata
.LC43:
	.byte	112,114,101,112,114,111,99,101,115,115,111,114,58,32,116,111
	.byte	111,32,109,97,110,121,32,109,97,99,114,111,115,32,100,101
	.byte	102,105,110,101,100
	.byte	0
	.section .rodata
.LC44:
	.byte	46,46,46
	.byte	0
	.section .rodata
.LC45:
	.byte	95,95,86,65,95,65,82,71,83,95,95
	.byte	0
	.section .rodata
.LC46:
	.byte	0
	.section .rodata
.LC47:
	.byte	95,95,86,65,95,79,80,84,95,95
	.byte	0
	.section .rodata
.LC48:
	.byte	44,32
	.byte	0
	.section .rodata
.LC49:
	.byte	37,108,108,100
	.byte	0
	.section .rodata
.LC50:
	.byte	100,101,102,105,110,101,100
	.byte	0
	.section .rodata
.LC51:
	.byte	116,114,117,101
	.byte	0
	.section .rodata
.LC52:
	.byte	114,98
	.byte	0
	.section .rodata
.LC53:
	.byte	37,115,47,37,115
	.byte	0
	.section .rodata
.LC54:
	.byte	95,95,104,97,115,95,101,109,98,101,100
	.byte	0
	.section .rodata
.LC55:
	.byte	95,95,104,97,115,95,105,110,99,108,117,100,101
	.byte	0
	.section .rodata
.LC56:
	.byte	95,95,104,97,115,95,99,95,97,116,116,114,105,98,117,116
	.byte	101
	.byte	0
	.section .rodata
.LC57:
	.byte	95,95,104,97,115,95,97,116,116,114,105,98,117,116,101
	.byte	0
	.section .rodata
.LC58:
	.byte	47,112,114,111,99,47,115,101,108,102,47,101,120,101
	.byte	0
	.section .rodata
.LC59:
	.byte	37,115,47,105,110,99,108,117,100,101
	.byte	0
	.section .rodata
.LC60:
	.byte	37,115,47,46,46,47,105,110,99,108,117,100,101
	.byte	0
	.section .rodata
.LC61:
	.byte	105,110,99,108,117,100,101
	.byte	0
	.section .rodata
.LC62:
	.byte	46
	.byte	0
	.section .rodata
.LC63:
	.byte	99,97,110,110,111,116,32,102,105,110,100,32,105,110,99,108
	.byte	117,100,101,100,32,102,105,108,101,32,39,37,115,39
	.byte	0
	.section .rodata
.LC64:
	.byte	112,114,101,112,114,111,99,101,115,115,111,114,58,32,101,120
	.byte	112,101,99,116,101,100,32,114,101,115,111,117,114,99,101,32
	.byte	110,97,109,101,32,105,110,32,35,101,109,98,101,100
	.byte	0
	.section .rodata
.LC65:
	.byte	37,117
	.byte	0
	.section .rodata
.LC66:
	.byte	112,114,101,112,114,111,99,101,115,115,111,114,58,32,99,97
	.byte	110,110,111,116,32,114,101,97,100,32,101,109,98,101,100,100
	.byte	101,100,32,114,101,115,111,117,114,99,101,32,39,37,115,39
	.byte	0
	.section .rodata
.LC67:
	.byte	112,114,101,112,114,111,99,101,115,115,111,114,58,32,105,110
	.byte	118,97,108,105,100,32,111,114,32,117,110,115,117,112,112,111
	.byte	114,116,101,100,32,35,101,109,98,101,100,32,112,97,114,97
	.byte	109,101,116,101,114
	.byte	0
	.section .rodata
.LC68:
	.byte	112,114,101,112,114,111,99,101,115,115,111,114,58,32,116,111
	.byte	111,32,109,97,110,121,32,110,101,115,116,101,100,32,99,111
	.byte	110,100,105,116,105,111,110,97,108,115
	.byte	0
	.section .rodata
.LC69:
	.byte	108,105,110,101,32,116,111,111,32,108,111,110,103,32,105,110
	.byte	32,35,100,101,102,105,110,101
	.byte	0
	.section .rodata
.LC70:
	.byte	101,120,112,101,99,116,101,100,32,105,100,101,110,116,105,102
	.byte	105,101,114,32,97,102,116,101,114,32,35,100,101,102,105,110
	.byte	101
	.byte	0
	.section .rodata
.LC71:
	.byte	117,110,98,97,108,97,110,99,101,100,32,39,40,39,32,105
	.byte	110,32,35,100,101,102,105,110,101
	.byte	0
	.section .rodata
.LC72:
	.byte	92,110
	.byte	0
	.section .rodata
.LC73:
	.byte	92,114
	.byte	0
	.section .rodata
.LC74:
	.byte	112,114,101,112,114,111,99,101,115,115,111,114,58,32,105,110
	.byte	118,97,108,105,100,32,35,108,105,110,101,32,100,105,114,101
	.byte	99,116,105,118,101,32,39,37,115,39
	.byte	0
	.section .rodata
.LC75:
	.byte	112,114,101,112,114,111,99,101,115,115,111,114,58,32,105,110
	.byte	99,108,117,100,101,32,100,101,112,116,104,32,101,120,99,101
	.byte	101,100,101,100,32,97,116,32,39,37,115,39
	.byte	0
	.section .rodata
.LC76:
	.byte	60,109,97,105,110,62
	.byte	0
	.section .rodata
.LC77:
	.byte	112,114,101,112,114,111,99,101,115,115,111,114,58,32,99,97
	.byte	110,110,111,116,32,114,101,97,100,32,102,105,108,101,32,39
	.byte	37,115,39
	.byte	0
	.section .rodata
.LC78:
	.byte	112,114,101,112,114,111,99,101,115,115,111,114,58,32,109,97
	.byte	108,102,111,114,109,101,100,32,100,105,114,101,99,116,105,118
	.byte	101,32,39,37,46,49,48,48,115,39
	.byte	0
	.section .rodata
.LC79:
	.byte	112,114,97,103,109,97
	.byte	0
	.section .rodata
.LC80:
	.byte	111,110,99,101
	.byte	0
	.section .rodata
.LC81:
	.byte	100,101,102,105,110,101
	.byte	0
	.section .rodata
.LC82:
	.byte	117,110,100,101,102
	.byte	0
	.section .rodata
.LC83:
	.byte	112,114,101,112,114,111,99,101,115,115,111,114,58,32,101,120
	.byte	112,101,99,116,101,100,32,104,101,97,100,101,114,32,110,97
	.byte	109,101,32,105,110,32,35,105,110,99,108,117,100,101
	.byte	0
	.section .rodata
.LC84:
	.byte	101,114,114,111,114
	.byte	0
	.section .rodata
.LC85:
	.byte	35,101,114,114,111,114,58,32,37,115
	.byte	0
	.section .rodata
.LC86:
	.byte	119,97,114,110,105,110,103
	.byte	0
	.section .rodata
.LC87:
	.byte	35,119,97,114,110,105,110,103,58,32,37,115
	.byte	0
	.section .rodata
.LC88:
	.byte	108,105,110,101
	.byte	0
	.section .rodata
.LC89:
	.byte	105,102,100,101,102
	.byte	0
	.section .rodata
.LC90:
	.byte	105,102,110,100,101,102
	.byte	0
	.section .rodata
.LC91:
	.byte	105,102
	.byte	0
	.section .rodata
.LC92:
	.byte	101,108,105,102
	.byte	0
	.section .rodata
.LC93:
	.byte	112,114,101,112,114,111,99,101,115,115,111,114,58,32,35,101
	.byte	108,105,102,32,119,105,116,104,111,117,116,32,109,97,116,99
	.byte	104,105,110,103,32,35,105,102
	.byte	0
	.section .rodata
.LC94:
	.byte	112,114,101,112,114,111,99,101,115,115,111,114,58,32,35,101
	.byte	108,105,102,32,97,102,116,101,114,32,35,101,108,115,101
	.byte	0
	.section .rodata
.LC95:
	.byte	112,114,101,112,114,111,99,101,115,115,111,114,58,32,105,110
	.byte	118,97,108,105,100,32,35,37,115,32,101,120,112,114,101,115
	.byte	115,105,111,110,32,39,37,115,39
	.byte	0
	.section .rodata
.LC96:
	.byte	101,108,105,102,100,101,102
	.byte	0
	.section .rodata
.LC97:
	.byte	101,108,105,102,110,100,101,102
	.byte	0
	.section .rodata
.LC98:
	.byte	112,114,101,112,114,111,99,101,115,115,111,114,58,32,35,101
	.byte	108,105,102,100,101,102,32,119,105,116,104,111,117,116,32,109
	.byte	97,116,99,104,105,110,103,32,35,105,102
	.byte	0
	.section .rodata
.LC99:
	.byte	112,114,101,112,114,111,99,101,115,115,111,114,58,32,35,37
	.byte	115,32,97,102,116,101,114,32,35,101,108,115,101
	.byte	0
	.section .rodata
.LC100:
	.byte	101,109,98,101,100
	.byte	0
	.section .rodata
.LC101:
	.byte	101,108,115,101
	.byte	0
	.section .rodata
.LC102:
	.byte	112,114,101,112,114,111,99,101,115,115,111,114,58,32,35,101
	.byte	108,115,101,32,119,105,116,104,111,117,116,32,109,97,116,99
	.byte	104,105,110,103,32,35,105,102
	.byte	0
	.section .rodata
.LC103:
	.byte	112,114,101,112,114,111,99,101,115,115,111,114,58,32,100,117
	.byte	112,108,105,99,97,116,101,32,35,101,108,115,101
	.byte	0
	.section .rodata
.LC104:
	.byte	101,110,100,105,102
	.byte	0
	.section .rodata
.LC105:
	.byte	112,114,101,112,114,111,99,101,115,115,111,114,58,32,35,101
	.byte	110,100,105,102,32,119,105,116,104,111,117,116,32,109,97,116
	.byte	99,104,105,110,103,32,35,105,102
	.byte	0
	.section .rodata
.LC106:
	.byte	112,114,101,112,114,111,99,101,115,115,111,114,58,32,105,103
	.byte	110,111,114,105,110,103,32,117,110,115,117,112,112,111,114,116
	.byte	101,100,32,100,105,114,101,99,116,105,118,101,32,39,35,37
	.byte	115,39
	.byte	0
	.section .rodata
.LC107:
	.byte	112,114,101,112,114,111,99,101,115,115,111,114,58,32,117,110
	.byte	116,101,114,109,105,110,97,116,101,100,32,99,111,110,100,105
	.byte	116,105,111,110,97,108,32,105,110,32,39,37,115,39
	.byte	0
	.section .rodata
.LC108:
	.byte	95,95,83,84,68,67,95,95
	.byte	0
	.section .rodata
.LC109:
	.byte	49
	.byte	0
	.section .rodata
.LC110:
	.byte	95,95,83,84,68,67,95,72,79,83,84,69,68,95,95
	.byte	0
	.section .rodata
.LC111:
	.byte	95,95,83,84,68,67,95,85,84,70,95,49,54,95,95
	.byte	0
	.section .rodata
.LC112:
	.byte	95,95,83,84,68,67,95,85,84,70,95,51,50,95,95
	.byte	0
	.section .rodata
.LC113:
	.byte	95,95,83,84,68,67,95,86,69,82,83,73,79,78,95,95
	.byte	0
	.section .rodata
.LC114:
	.byte	95,95,120,56,54,95,54,52,95,95
	.byte	0
	.section .rodata
.LC115:
	.byte	95,95,120,56,54,95,54,52
	.byte	0
	.section .rodata
.LC116:
	.byte	95,95,97,109,100,54,52,95,95
	.byte	0
	.section .rodata
.LC117:
	.byte	95,95,97,109,100,54,52
	.byte	0
	.section .rodata
.LC118:
	.byte	95,95,76,80,54,52,95,95
	.byte	0
	.section .rodata
.LC119:
	.byte	95,76,80,54,52
	.byte	0
	.section .rodata
.LC120:
	.byte	95,95,108,105,110,117,120,95,95
	.byte	0
	.section .rodata
.LC121:
	.byte	95,95,108,105,110,117,120
	.byte	0
	.section .rodata
.LC122:
	.byte	95,95,117,110,105,120,95,95
	.byte	0
	.section .rodata
.LC123:
	.byte	95,95,117,110,105,120
	.byte	0
	.section .rodata
.LC124:
	.byte	95,95,103,110,117,95,108,105,110,117,120,95,95
	.byte	0
	.section .rodata
.LC125:
	.byte	95,95,69,76,70,95,95
	.byte	0
	.section .rodata
.LC126:
	.byte	95,95,71,78,85,67,95,95
	.byte	0
	.section .rodata
.LC127:
	.byte	49,51
	.byte	0
	.section .rodata
.LC128:
	.byte	95,95,71,78,85,67,95,77,73,78,79,82,95,95
	.byte	0
	.section .rodata
.LC129:
	.byte	50
	.byte	0
	.section .rodata
.LC130:
	.byte	95,95,71,78,85,67,95,80,65,84,67,72,76,69,86,69
	.byte	76,95,95
	.byte	0
	.section .rodata
.LC131:
	.byte	48
	.byte	0
	.section .rodata
.LC132:
	.byte	95,95,71,78,85,67,95,83,84,68,67,95,73,78,76,73
	.byte	78,69,95,95
	.byte	0
	.section .rodata
.LC133:
	.byte	95,95,86,69,82,83,73,79,78,95,95
	.byte	0
	.section .rodata
.LC134:
	.byte	34,99,99,50,51,32,48,46,49,46,48,34
	.byte	0
	.section .rodata
.LC135:
	.byte	50,48,50,51,49,49,76
	.byte	0
	.section .rodata
.LC136:
	.byte	95,95,83,84,68,67,95,69,77,66,69,68,95,78,79,84
	.byte	95,70,79,85,78,68,95,95
	.byte	0
	.section .rodata
.LC137:
	.byte	95,95,83,84,68,67,95,69,77,66,69,68,95,70,79,85
	.byte	78,68,95,95
	.byte	0
	.section .rodata
.LC138:
	.byte	95,95,83,84,68,67,95,69,77,66,69,68,95,69,77,80
	.byte	84,89,95,95
	.byte	0
	.section .rodata
.LC139:
	.byte	34,37,98,32,37,101,32,37,89,34
	.byte	0
	.section .rodata
.LC140:
	.byte	34,37,72,58,37,77,58,37,83,34
	.byte	0
	.section .rodata
.LC141:
	.byte	95,95,68,65,84,69,95,95
	.byte	0
	.section .rodata
.LC142:
	.byte	95,95,84,73,77,69,95,95
	.byte	0
