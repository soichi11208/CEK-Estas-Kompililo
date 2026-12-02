	.file	"cc23"
	.data
	.balign	8
g_file:
	.quad	.LC0
	.data
	.balign	8
g_src:
	.quad	0
	.data
	.balign	4
g_errors:
	.zero	4
	.data
	.balign	1
g_warnings_enabled:
	.byte	1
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
	jmp	.Lepi_290
.Lepi_290:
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
	jmp	.Lepi_291
.Lepi_291:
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
	jmp	.Lepi_292
.Lepi_292:
	leave
	ret
	.size	tok_is, .-tok_is
	.text
	.type	line_of, @function
line_of:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$48, %rsp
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
	movq	g_src(%rip), %rax
	movq	%rax, -40(%rbp)
.L5:
	movq	-40(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L7
	movq	-40(%rbp), %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L7:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L6
	movslq	-32(%rbp), %rax
	pushq	%rax
	movslq	-8(%rbp), %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L9
	jmp	.L6
.L9:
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
	je	.L11
	leaq	-32(%rbp), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
.L11:
	leaq	-40(%rbp), %rax
	movq	%rax, %rcx
	movq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movq	%rdx, (%rax)
	movq	%r8, %rax
	jmp	.L5
.L6:
	movq	-40(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	xorq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L14
	movq	-40(%rbp), %rax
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
.L14:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L13
	movq	-16(%rbp), %rax
	pushq	%rax
	leaq	.LC1(%rip), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	-24(%rbp), %rax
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
	jmp	.Lepi_307
.L13:
	movq	-16(%rbp), %rax
	pushq	%rax
	movq	-40(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	-40(%rbp), %rax
	movq	%rax, -48(%rbp)
.L15:
	movq	-48(%rbp), %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L17
	movq	-48(%rbp), %rax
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
.L17:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L16
	leaq	-48(%rbp), %rax
	movq	%rax, %rcx
	movq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movq	%rdx, (%rax)
	movq	%r8, %rax
	jmp	.L15
.L16:
	movq	-24(%rbp), %rax
	pushq	%rax
	movq	-48(%rbp), %rax
	pushq	%rax
	movq	-40(%rbp), %rax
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
	movq	$1, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	jmp	.Lepi_307
.Lepi_307:
	leave
	ret
	.size	line_of, .-line_of
	.text
	.type	emit, @function
emit:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$64, %rsp
	movq	%rdi, %rax
	movq	%rax, -8(%rbp)
	movq	%rsi, %rax
	movq	%rax, -16(%rbp)
	movq	%rdx, %rax
	movq	%rax, -24(%rbp)
	movq	%rcx, %rax
	movq	%rax, -32(%rbp)
	movq	stderr(%rip), %rax
	pushq	%rax
	leaq	.LC2(%rip), %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	-32(%rbp), %rax
	pushq	%rax
	movq	24(%rsp), %rdi
	movq	16(%rsp), %rsi
	movq	8(%rsp), %rdx
	movq	0(%rsp), %rcx
	movl	$0, %eax
	call	fprintf
	addq	$32, %rsp
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	stderr(%rip), %rax
	pushq	%rax
	leaq	.LC3(%rip), %rax
	pushq	%rax
	movq	g_file(%rip), %rax
	pushq	%rax
	movslq	-16(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movslq	-24(%rbp), %rax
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
	call	fprintf
	addq	$8, %rsp
	addq	$40, %rsp
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	leaq	.LC1(%rip), %rax
	movq	%rax, -40(%rbp)
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -48(%rbp)
	movslq	-16(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	leaq	-40(%rbp), %rax
	pushq	%rax
	leaq	-48(%rbp), %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	line_of
	addq	$8, %rsp
	addq	$24, %rsp
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L19
	movq	stderr(%rip), %rax
	pushq	%rax
	leaq	.LC4(%rip), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	fprintf
	addq	$16, %rsp
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	stderr(%rip), %rax
	pushq	%rax
	leaq	.LC5(%rip), %rax
	pushq	%rax
	movslq	-16(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	fprintf
	addq	$8, %rsp
	addq	$24, %rsp
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	-40(%rbp), %rax
	pushq	%rax
	movq	$1, %rax
	pushq	%rax
	movslq	-48(%rbp), %rax
	pushq	%rax
	movq	stderr(%rip), %rax
	pushq	%rax
	movq	24(%rsp), %rdi
	movq	16(%rsp), %rsi
	movq	8(%rsp), %rdx
	movq	0(%rsp), %rcx
	movl	$0, %eax
	call	fwrite
	addq	$32, %rsp
	movq	$10, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	stderr(%rip), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	fputc
	addq	$16, %rsp
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	stderr(%rip), %rax
	pushq	%rax
	leaq	.LC6(%rip), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	fprintf
	addq	$16, %rsp
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -56(%rbp)
.L20:
	movslq	-56(%rbp), %rax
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
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setl	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L21
	movq	$32, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	stderr(%rip), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	fputc
	addq	$16, %rsp
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
.L22:
	leaq	-56(%rbp), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
	jmp	.L20
.L21:
	movq	stderr(%rip), %rax
	pushq	%rax
	leaq	.LC7(%rip), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	fprintf
	addq	$16, %rsp
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
.L19:
.Lepi_308:
	leave
	ret
	.size	emit, .-emit
	.text
	.globl	diag_init
	.type	diag_init, @function
diag_init:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$16, %rsp
	movq	%rdi, %rax
	movq	%rax, -8(%rbp)
	movq	%rsi, %rax
	movq	%rax, -16(%rbp)
	leaq	g_file(%rip), %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	leaq	g_src(%rip), %rax
	pushq	%rax
	movq	-16(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	leaq	g_errors(%rip), %rax
	pushq	%rax
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
.Lepi_309:
	leave
	ret
	.size	diag_init, .-diag_init
	.text
	.globl	diag_error
	.type	diag_error, @function
diag_error:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$1248, %rsp
	movq	%rdi, -1248(%rbp)
	movq	%rsi, -1240(%rbp)
	movq	%rdx, -1232(%rbp)
	movq	%rcx, -1224(%rbp)
	movq	%r8, -1216(%rbp)
	movq	%r9, -1208(%rbp)
	movsd	%xmm0, -1200(%rbp)
	movsd	%xmm1, -1184(%rbp)
	movsd	%xmm2, -1168(%rbp)
	movsd	%xmm3, -1152(%rbp)
	movsd	%xmm4, -1136(%rbp)
	movsd	%xmm5, -1120(%rbp)
	movsd	%xmm6, -1104(%rbp)
	movsd	%xmm7, -1088(%rbp)
	movq	%rdi, %rax
	movq	%rax, -8(%rbp)
	movq	%rsi, %rax
	movq	%rax, -16(%rbp)
	movq	%rdx, %rax
	movq	%rax, -24(%rbp)
	leaq	-48(%rbp), %rax
	movl	$24, (%rax)
	movl	$48, 4(%rax)
	leaq	16(%rbp), %rcx
	movq	%rcx, 8(%rax)
	leaq	-1248(%rbp), %rcx
	movq	%rcx, 16(%rax)
	leaq	-1072(%rbp), %rax
	pushq	%rax
	movq	$1024, %rax
	pushq	%rax
	movq	-24(%rbp), %rax
	pushq	%rax
	leaq	-48(%rbp), %rax
	pushq	%rax
	movq	24(%rsp), %rdi
	movq	16(%rsp), %rsi
	movq	8(%rsp), %rdx
	movq	0(%rsp), %rcx
	movl	$0, %eax
	call	vsnprintf
	addq	$32, %rsp
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	leaq	-48(%rbp), %rax
	leaq	g_errors(%rip), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
	movslq	g_errors(%rip), %rax
	pushq	%rax
	movq	$50, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setg	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L24
	jmp	.Lepi_310
.L24:
	leaq	.LC8(%rip), %rax
	pushq	%rax
	movslq	-8(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movslq	-16(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	leaq	-1072(%rbp), %rax
	pushq	%rax
	movq	24(%rsp), %rdi
	movq	16(%rsp), %rsi
	movq	8(%rsp), %rdx
	movq	0(%rsp), %rcx
	movl	$0, %eax
	call	emit
	addq	$32, %rsp
.Lepi_310:
	leave
	ret
	.size	diag_error, .-diag_error
	.text
	.globl	diag_set_warnings
	.type	diag_set_warnings, @function
diag_set_warnings:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$16, %rsp
	movq	%rdi, %rax
	movq	%rax, -8(%rbp)
	leaq	g_warnings_enabled(%rip), %rax
	pushq	%rax
	movzbl	-8(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, %rdx
	popq	%rax
	movb	%dl, (%rax)
	movq	%rdx, %rax
.Lepi_311:
	leave
	ret
	.size	diag_set_warnings, .-diag_set_warnings
	.text
	.globl	diag_warn
	.type	diag_warn, @function
diag_warn:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$1248, %rsp
	movq	%rdi, -1248(%rbp)
	movq	%rsi, -1240(%rbp)
	movq	%rdx, -1232(%rbp)
	movq	%rcx, -1224(%rbp)
	movq	%r8, -1216(%rbp)
	movq	%r9, -1208(%rbp)
	movsd	%xmm0, -1200(%rbp)
	movsd	%xmm1, -1184(%rbp)
	movsd	%xmm2, -1168(%rbp)
	movsd	%xmm3, -1152(%rbp)
	movsd	%xmm4, -1136(%rbp)
	movsd	%xmm5, -1120(%rbp)
	movsd	%xmm6, -1104(%rbp)
	movsd	%xmm7, -1088(%rbp)
	movq	%rdi, %rax
	movq	%rax, -8(%rbp)
	movq	%rsi, %rax
	movq	%rax, -16(%rbp)
	movq	%rdx, %rax
	movq	%rax, -24(%rbp)
	movzbl	g_warnings_enabled(%rip), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	xorq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L26
	jmp	.Lepi_312
.L26:
	leaq	-48(%rbp), %rax
	movl	$24, (%rax)
	movl	$48, 4(%rax)
	leaq	16(%rbp), %rcx
	movq	%rcx, 8(%rax)
	leaq	-1248(%rbp), %rcx
	movq	%rcx, 16(%rax)
	leaq	-1072(%rbp), %rax
	pushq	%rax
	movq	$1024, %rax
	pushq	%rax
	movq	-24(%rbp), %rax
	pushq	%rax
	leaq	-48(%rbp), %rax
	pushq	%rax
	movq	24(%rsp), %rdi
	movq	16(%rsp), %rsi
	movq	8(%rsp), %rdx
	movq	0(%rsp), %rcx
	movl	$0, %eax
	call	vsnprintf
	addq	$32, %rsp
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	leaq	-48(%rbp), %rax
	leaq	.LC9(%rip), %rax
	pushq	%rax
	movslq	-8(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movslq	-16(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	leaq	-1072(%rbp), %rax
	pushq	%rax
	movq	24(%rsp), %rdi
	movq	16(%rsp), %rsi
	movq	8(%rsp), %rdx
	movq	0(%rsp), %rcx
	movl	$0, %eax
	call	emit
	addq	$32, %rsp
.Lepi_312:
	leave
	ret
	.size	diag_warn, .-diag_warn
	.text
	.globl	diag_fatal
	.type	diag_fatal, @function
diag_fatal:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$1232, %rsp
	movq	%rdi, -1232(%rbp)
	movq	%rsi, -1224(%rbp)
	movq	%rdx, -1216(%rbp)
	movq	%rcx, -1208(%rbp)
	movq	%r8, -1200(%rbp)
	movq	%r9, -1192(%rbp)
	movsd	%xmm0, -1184(%rbp)
	movsd	%xmm1, -1168(%rbp)
	movsd	%xmm2, -1152(%rbp)
	movsd	%xmm3, -1136(%rbp)
	movsd	%xmm4, -1120(%rbp)
	movsd	%xmm5, -1104(%rbp)
	movsd	%xmm6, -1088(%rbp)
	movsd	%xmm7, -1072(%rbp)
	movq	%rdi, %rax
	movq	%rax, -8(%rbp)
	leaq	-32(%rbp), %rax
	movl	$8, (%rax)
	movl	$48, 4(%rax)
	leaq	16(%rbp), %rcx
	movq	%rcx, 8(%rax)
	leaq	-1232(%rbp), %rcx
	movq	%rcx, 16(%rax)
	leaq	-1056(%rbp), %rax
	pushq	%rax
	movq	$1024, %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	pushq	%rax
	leaq	-32(%rbp), %rax
	pushq	%rax
	movq	24(%rsp), %rdi
	movq	16(%rsp), %rsi
	movq	8(%rsp), %rdx
	movq	0(%rsp), %rcx
	movl	$0, %eax
	call	vsnprintf
	addq	$32, %rsp
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	leaq	-32(%rbp), %rax
	movq	stderr(%rip), %rax
	pushq	%rax
	leaq	.LC10(%rip), %rax
	pushq	%rax
	leaq	-1056(%rbp), %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	fprintf
	addq	$8, %rsp
	addq	$24, %rsp
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	$1, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	exit
	addq	$8, %rsp
	addq	$8, %rsp
.Lepi_313:
	leave
	ret
	.size	diag_fatal, .-diag_fatal
	.text
	.globl	diag_errors
	.type	diag_errors, @function
diag_errors:
	pushq	%rbp
	movq	%rsp, %rbp
	movslq	g_errors(%rip), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	jmp	.Lepi_314
.Lepi_314:
	leave
	ret
	.size	diag_errors, .-diag_errors
	.section .note.GNU-stack,"",@progbits
	.section .rodata
.LC0:
	.byte	60,105,110,112,117,116,62
	.byte	0
	.section .rodata
.LC1:
	.byte	0
	.section .rodata
.LC2:
	.byte	37,115,58,32,37,115,10
	.byte	0
	.section .rodata
.LC3:
	.byte	32,32,45,45,62,32,37,115,58,37,100,58,37,100,10
	.byte	0
	.section .rodata
.LC4:
	.byte	32,32,32,124,10
	.byte	0
	.section .rodata
.LC5:
	.byte	37,51,100,32,124,32
	.byte	0
	.section .rodata
.LC6:
	.byte	32,32,32,124,32
	.byte	0
	.section .rodata
.LC7:
	.byte	94,10
	.byte	0
	.section .rodata
.LC8:
	.byte	101,114,114,111,114
	.byte	0
	.section .rodata
.LC9:
	.byte	119,97,114,110,105,110,103
	.byte	0
	.section .rodata
.LC10:
	.byte	101,114,114,111,114,58,32,37,115,10
	.byte	0
