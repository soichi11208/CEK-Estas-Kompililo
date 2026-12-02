	.file	"cc23"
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
	.type	read_file, @function
read_file:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$48, %rsp
	movq	%rdi, %rax
	movq	%rax, -8(%rbp)
	movq	%rsi, %rax
	movq	%rax, -16(%rbp)
	movq	-8(%rbp), %rax
	pushq	%rax
	leaq	.LC0(%rip), %rax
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
	je	.L6
	movq	$0, %rax
	jmp	.Lepi_368
.L6:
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
	jne	.L9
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
.L9:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L8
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
	movq	$0, %rax
	jmp	.Lepi_368
.L8:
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
	je	.L11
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
	movq	-40(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	free
	addq	$8, %rsp
	addq	$8, %rsp
	movq	$0, %rax
	jmp	.Lepi_368
.L11:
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
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L13
	movq	-16(%rbp), %rax
	pushq	%rax
	movq	-32(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
.L13:
	movq	-40(%rbp), %rax
	jmp	.Lepi_368
.Lepi_368:
	leave
	ret
	.size	read_file, .-read_file
	.text
	.type	run_cmd, @function
run_cmd:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$32, %rsp
	movq	%rdi, %rax
	movq	%rax, -8(%rbp)
	movl	$0, %eax
	call	fork
	addq	$0, %rsp
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -16(%rbp)
	movslq	-16(%rbp), %rax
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
	je	.L15
	movq	$1, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	jmp	.Lepi_369
.L15:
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
	je	.L17
	movq	$0, %rax
	movq	%rax, %rcx
	imulq	$8, %rcx, %rcx
	pushq	%rcx
	movq	-8(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	execvp
	addq	$16, %rsp
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	$127, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	_exit
	addq	$8, %rsp
	addq	$8, %rsp
.L17:
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -24(%rbp)
	movslq	-16(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	leaq	-24(%rbp), %rax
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
	call	waitpid
	addq	$8, %rsp
	addq	$24, %rsp
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movslq	-24(%rbp), %rax
	pushq	%rax
	movq	$127, %rax
	movq	%rax, %rcx
	popq	%rax
	andq	%rcx, %rax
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
	je	.L18
	movslq	-24(%rbp), %rax
	pushq	%rax
	movq	$8, %rax
	movq	%rax, %rcx
	popq	%rax
	sarq	%cl, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$255, %rax
	movq	%rax, %rcx
	popq	%rax
	andq	%rcx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	jmp	.L19
.L18:
	movq	$1, %rax
.L19:
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	jmp	.Lepi_369
.Lepi_369:
	leave
	ret
	.size	run_cmd, .-run_cmd
	.text
	.type	run_cc, @function
run_cc:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$80, %rsp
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
	movq	$8, %rax
	pushq	%rax
	movslq	-40(%rbp), %rax
	pushq	%rax
	movq	$8, %rax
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
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	xmalloc
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, -48(%rbp)
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -56(%rbp)
	leaq	-56(%rbp), %rax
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
	leaq	.LC1(%rip), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movzbl	-24(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L21
	leaq	-56(%rbp), %rax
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
	leaq	.LC2(%rip), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
.L21:
	leaq	-56(%rbp), %rax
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
	leaq	.LC3(%rip), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	leaq	-56(%rbp), %rax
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
	movq	-16(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	leaq	-56(%rbp), %rax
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
	movq	-8(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -64(%rbp)
.L22:
	movslq	-64(%rbp), %rax
	pushq	%rax
	movslq	-40(%rbp), %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setl	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L23
	leaq	-56(%rbp), %rax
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
	movslq	-64(%rbp), %rax
	movq	%rax, %rcx
	imulq	$8, %rcx, %rcx
	pushq	%rcx
	movq	-32(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
.L24:
	leaq	-64(%rbp), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
	jmp	.L22
.L23:
	movzbl	-24(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	xorq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L26
	leaq	-56(%rbp), %rax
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
	leaq	.LC4(%rip), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
.L26:
	movslq	-56(%rbp), %rax
	movq	%rax, %rcx
	imulq	$8, %rcx, %rcx
	pushq	%rcx
	movq	-48(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	pushq	%rax
	movq	$0, %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	-48(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	run_cmd
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -72(%rbp)
	movq	-48(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	free
	addq	$8, %rsp
	addq	$8, %rsp
	movslq	-72(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	jmp	.Lepi_370
.Lepi_370:
	leave
	ret
	.size	run_cc, .-run_cc
	.text
	.type	run_link, @function
run_link:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$64, %rsp
	movq	%rdi, %rax
	movq	%rax, -8(%rbp)
	movq	%rsi, %rax
	movq	%rax, -16(%rbp)
	movq	%rdx, %rax
	movq	%rax, -24(%rbp)
	movq	$8, %rax
	pushq	%rax
	movslq	-24(%rbp), %rax
	pushq	%rax
	movq	$6, %rax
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
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	xmalloc
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, -32(%rbp)
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -40(%rbp)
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
	movq	-32(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	pushq	%rax
	leaq	.LC1(%rip), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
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
	movq	-32(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	pushq	%rax
	leaq	.LC3(%rip), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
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
	movq	-32(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -48(%rbp)
.L27:
	movslq	-48(%rbp), %rax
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
	je	.L28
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
	movq	-32(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	pushq	%rax
	movslq	-48(%rbp), %rax
	movq	%rax, %rcx
	imulq	$8, %rcx, %rcx
	pushq	%rcx
	movq	-16(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
.L29:
	leaq	-48(%rbp), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
	jmp	.L27
.L28:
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
	movq	-32(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	pushq	%rax
	leaq	.LC4(%rip), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movslq	-40(%rbp), %rax
	movq	%rax, %rcx
	imulq	$8, %rcx, %rcx
	pushq	%rcx
	movq	-32(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	pushq	%rax
	movq	$0, %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	-32(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	run_cmd
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -56(%rbp)
	movq	-32(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	free
	addq	$8, %rsp
	addq	$8, %rsp
	movslq	-56(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	jmp	.Lepi_371
.Lepi_371:
	leave
	ret
	.size	run_link, .-run_link
	.text
	.type	default_out_name, @function
default_out_name:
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
	movq	%rax, -40(%rbp)
	movq	-40(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L30
	movq	-40(%rbp), %rax
	pushq	%rax
	movq	$1, %rax
	movq	%rax, %rcx
	popq	%rax
	addq	%rcx, %rax
	jmp	.L31
.L30:
	movq	-8(%rbp), %rax
.L31:
	movq	%rax, -48(%rbp)
	movq	-48(%rbp), %rax
	pushq	%rax
	movq	$46, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	strrchr
	addq	$16, %rsp
	movq	%rax, -56(%rbp)
	movq	-56(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L32
	movq	-56(%rbp), %rax
	pushq	%rax
	movq	-48(%rbp), %rax
	movq	%rax, %rcx
	popq	%rax
	subq	%rcx, %rax
	jmp	.L33
.L32:
	movq	-48(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	strlen
	addq	$8, %rsp
	addq	$8, %rsp
.L33:
	movq	%rax, -64(%rbp)
	movq	-64(%rbp), %rax
	pushq	%rax
	movq	-16(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	movl	$0, %eax
	call	strlen
	addq	$8, %rsp
	movq	%rax, %rcx
	popq	%rax
	addq	%rcx, %rax
	pushq	%rax
	movq	$1, %rax
	movq	%rax, %rcx
	popq	%rax
	addq	%rcx, %rax
	pushq	%rax
	movq	-32(%rbp), %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	seta	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L35
	leaq	-64(%rbp), %rax
	pushq	%rax
	movq	-32(%rbp), %rax
	pushq	%rax
	movq	-16(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	strlen
	addq	$8, %rsp
	addq	$8, %rsp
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
.L35:
	movq	-24(%rbp), %rax
	pushq	%rax
	movq	-48(%rbp), %rax
	pushq	%rax
	movq	-64(%rbp), %rax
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
	pushq	%rax
	movq	-64(%rbp), %rax
	movq	%rax, %rcx
	popq	%rax
	addq	%rcx, %rax
	pushq	%rax
	movq	-16(%rbp), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	strcpy
	addq	$16, %rsp
.Lepi_372:
	leave
	ret
	.size	default_out_name, .-default_out_name
	.text
	.type	compile_one, @function
compile_one:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$1152, %rsp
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
	movq	$0, %rax
	movq	%rax, -64(%rbp)
	movq	-8(%rbp), %rax
	pushq	%rax
	leaq	-64(%rbp), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	read_file
	addq	$16, %rsp
	movq	%rax, -72(%rbp)
	movq	-72(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	xorq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L37
	movq	stderr(%rip), %rax
	pushq	%rax
	leaq	.LC5(%rip), %rax
	pushq	%rax
	movq	-8(%rbp), %rax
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
	jmp	.Lepi_373
.L37:
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	-72(%rbp), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	diag_init
	addq	$16, %rsp
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -80(%rbp)
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	-72(%rbp), %rax
	pushq	%rax
	movq	-40(%rbp), %rax
	pushq	%rax
	leaq	-80(%rbp), %rax
	pushq	%rax
	movq	24(%rsp), %rdi
	movq	16(%rsp), %rsi
	movq	8(%rsp), %rdx
	movq	0(%rsp), %rcx
	movl	$0, %eax
	call	preprocess
	addq	$32, %rsp
	movq	%rax, -88(%rbp)
	movq	-72(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	free
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	.LC6(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	getenv
	addq	$8, %rsp
	addq	$8, %rsp
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L39
	movq	-88(%rbp), %rax
	pushq	%rax
	movq	stderr(%rip), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	fputs
	addq	$16, %rsp
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
.L39:
	movslq	-80(%rbp), %rax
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
	je	.L41
	movq	stderr(%rip), %rax
	pushq	%rax
	leaq	.LC7(%rip), %rax
	pushq	%rax
	movslq	-80(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movslq	-80(%rbp), %rax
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
	je	.L42
	leaq	.LC8(%rip), %rax
	jmp	.L43
.L42:
	leaq	.LC9(%rip), %rax
.L43:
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
	movq	-88(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	free
	addq	$8, %rsp
	addq	$8, %rsp
	movq	$1, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	jmp	.Lepi_373
.L41:
	movq	-40(%rbp), %rax
	pushq	%rax
	leaq	.LC10(%rip), %rax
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
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	parse_set_std
	addq	$8, %rsp
	addq	$8, %rsp
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	-88(%rbp), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	diag_init
	addq	$16, %rsp
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -96(%rbp)
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	-88(%rbp), %rax
	pushq	%rax
	leaq	-96(%rbp), %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	parse_program
	addq	$8, %rsp
	addq	$24, %rsp
	movq	%rax, -104(%rbp)
	movslq	-96(%rbp), %rax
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
	jne	.L46
	movl	$0, %eax
	call	diag_errors
	addq	$0, %rsp
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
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
.L46:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L45
	movq	stderr(%rip), %rax
	pushq	%rax
	leaq	.LC11(%rip), %rax
	pushq	%rax
	movl	$0, %eax
	call	diag_errors
	addq	$0, %rsp
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	subq	$8, %rsp
	movl	$0, %eax
	call	diag_errors
	addq	$8, %rsp
	addq	$0, %rsp
	movq	%rax, %rdx
	movslq	%edx, %rdx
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
	je	.L47
	leaq	.LC8(%rip), %rax
	jmp	.L48
.L47:
	leaq	.LC9(%rip), %rax
.L48:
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
	movq	-88(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	free
	addq	$8, %rsp
	addq	$8, %rsp
	movq	$1, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	jmp	.Lepi_373
.L45:
	movq	-104(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	sema_program
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -112(%rbp)
	movslq	-112(%rbp), %rax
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
	je	.L50
	movq	stderr(%rip), %rax
	pushq	%rax
	leaq	.LC11(%rip), %rax
	pushq	%rax
	movslq	-112(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movslq	-112(%rbp), %rax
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
	je	.L51
	leaq	.LC8(%rip), %rax
	jmp	.L52
.L51:
	leaq	.LC9(%rip), %rax
.L52:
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
	movq	$1, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	jmp	.Lepi_373
.L50:
	movzbl	-24(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L53
	leaq	-1136(%rbp), %rax
	pushq	%rax
	movq	$1024, %rax
	pushq	%rax
	leaq	.LC12(%rip), %rax
	pushq	%rax
	movq	-16(%rbp), %rax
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
	jmp	.L54
.L53:
	leaq	-1136(%rbp), %rax
	pushq	%rax
	movq	$1024, %rax
	pushq	%rax
	leaq	.LC13(%rip), %rax
	pushq	%rax
	subq	$8, %rsp
	movl	$0, %eax
	call	getpid
	addq	$8, %rsp
	addq	$0, %rsp
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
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
	call	snprintf
	addq	$32, %rsp
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
.L54:
	movq	-104(%rbp), %rax
	pushq	%rax
	leaq	-1136(%rbp), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	codegen_emit
	addq	$16, %rsp
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -1144(%rbp)
	movq	-88(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	free
	addq	$8, %rsp
	addq	$8, %rsp
	movslq	-1144(%rbp), %rax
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
	je	.L56
	movq	$1, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	jmp	.Lepi_373
.L56:
	movzbl	-24(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L58
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	jmp	.Lepi_373
.L58:
	leaq	-1136(%rbp), %rax
	pushq	%rax
	movq	-16(%rbp), %rax
	pushq	%rax
	movzbl	-32(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	pushq	%rax
	movq	-48(%rbp), %rax
	pushq	%rax
	movslq	-56(%rbp), %rax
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
	call	run_cc
	addq	$8, %rsp
	addq	$40, %rsp
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -1152(%rbp)
	leaq	-1136(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	unlink
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movslq	-1152(%rbp), %rax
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
	je	.L60
	movq	stderr(%rip), %rax
	pushq	%rax
	leaq	.LC14(%rip), %rax
	pushq	%rax
	movzbl	-32(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L61
	leaq	.LC15(%rip), %rax
	jmp	.L62
.L61:
	leaq	.LC16(%rip), %rax
.L62:
	pushq	%rax
	movslq	-1152(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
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
	movslq	-1152(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	jmp	.Lepi_373
.L60:
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	jmp	.Lepi_373
.Lepi_373:
	leave
	ret
	.size	compile_one, .-compile_one
	.text
	.type	is_source_file, @function
is_source_file:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$16, %rsp
	movq	%rdi, %rax
	movq	%rax, -8(%rbp)
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	$46, %rax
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
	je	.L64
	movq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_374
.L64:
	movq	-16(%rbp), %rax
	pushq	%rax
	leaq	.LC17(%rip), %rax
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
	jne	.L65
	movq	-16(%rbp), %rax
	pushq	%rax
	leaq	.LC18(%rip), %rax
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
.L65:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_374
.Lepi_374:
	leave
	ret
	.size	is_source_file, .-is_source_file
	.text
	.globl	main
	.type	main, @function
main:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$139504, %rsp
	movq	%rdi, %rax
	movq	%rax, -8(%rbp)
	movq	%rsi, %rax
	movq	%rax, -16(%rbp)
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -1048(%rbp)
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -3104(%rbp)
	movq	$0, %rax
	movq	%rax, -3112(%rbp)
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, -3120(%rbp)
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, -3128(%rbp)
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, -3136(%rbp)
	leaq	.LC19(%rip), %rax
	movq	%rax, -3144(%rbp)
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, -3152(%rbp)
	movq	$1, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -3160(%rbp)
.L66:
	movslq	-3160(%rbp), %rax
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
	je	.L67
	movslq	-3160(%rbp), %rax
	movq	%rax, %rcx
	imulq	$8, %rcx, %rcx
	pushq	%rcx
	movq	-16(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	leaq	.LC20(%rip), %rax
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
	je	.L70
	leaq	-3152(%rbp), %rax
	pushq	%rax
	movq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, %rdx
	popq	%rax
	movb	%dl, (%rax)
	movq	%rdx, %rax
.L70:
.L68:
	leaq	-3160(%rbp), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
	jmp	.L66
.L67:
	movzbl	-3152(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L72
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	diag_set_warnings
	addq	$8, %rsp
	addq	$8, %rsp
.L72:
	movq	$1, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -3168(%rbp)
.L73:
	movslq	-3168(%rbp), %rax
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
	je	.L74
	movslq	-3168(%rbp), %rax
	movq	%rax, %rcx
	imulq	$8, %rcx, %rcx
	pushq	%rcx
	movq	-16(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	leaq	.LC3(%rip), %rax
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
	je	.L78
	movslq	-3168(%rbp), %rax
	pushq	%rax
	movq	$1, %rax
	movq	%rax, %rcx
	popq	%rax
	addq	%rcx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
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
.L78:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L76
	leaq	-3112(%rbp), %rax
	pushq	%rax
	leaq	-3168(%rbp), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	addq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%rdx, %rax
	movq	%rax, %rcx
	imulq	$8, %rcx, %rcx
	pushq	%rcx
	movq	-16(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	jmp	.L77
.L76:
	movslq	-3168(%rbp), %rax
	movq	%rax, %rcx
	imulq	$8, %rcx, %rcx
	pushq	%rcx
	movq	-16(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	leaq	.LC21(%rip), %rax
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
	je	.L79
	leaq	-3120(%rbp), %rax
	pushq	%rax
	movq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, %rdx
	popq	%rax
	movb	%dl, (%rax)
	movq	%rdx, %rax
	jmp	.L80
.L79:
	movslq	-3168(%rbp), %rax
	movq	%rax, %rcx
	imulq	$8, %rcx, %rcx
	pushq	%rcx
	movq	-16(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	leaq	.LC2(%rip), %rax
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
	je	.L81
	leaq	-3128(%rbp), %rax
	pushq	%rax
	movq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, %rdx
	popq	%rax
	movb	%dl, (%rax)
	movq	%rdx, %rax
	jmp	.L82
.L81:
	movslq	-3168(%rbp), %rax
	movq	%rax, %rcx
	imulq	$8, %rcx, %rcx
	pushq	%rcx
	movq	-16(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	leaq	.LC22(%rip), %rax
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
	je	.L83
	leaq	-3136(%rbp), %rax
	pushq	%rax
	movq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, %rdx
	popq	%rax
	movb	%dl, (%rax)
	movq	%rdx, %rax
	jmp	.L84
.L83:
	movslq	-3168(%rbp), %rax
	movq	%rax, %rcx
	imulq	$8, %rcx, %rcx
	pushq	%rcx
	movq	-16(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	leaq	.LC20(%rip), %rax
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
	je	.L85
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	diag_set_warnings
	addq	$8, %rsp
	addq	$8, %rsp
	jmp	.L86
.L85:
	movslq	-3168(%rbp), %rax
	movq	%rax, %rcx
	imulq	$8, %rcx, %rcx
	pushq	%rcx
	movq	-16(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	leaq	.LC23(%rip), %rax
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
	jne	.L95
	movslq	-3168(%rbp), %rax
	movq	%rax, %rcx
	imulq	$8, %rcx, %rcx
	pushq	%rcx
	movq	-16(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	leaq	.LC24(%rip), %rax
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
.L95:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L94
	movslq	-3168(%rbp), %rax
	movq	%rax, %rcx
	imulq	$8, %rcx, %rcx
	pushq	%rcx
	movq	-16(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	leaq	.LC25(%rip), %rax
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
.L94:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L93
	movslq	-3168(%rbp), %rax
	movq	%rax, %rcx
	imulq	$8, %rcx, %rcx
	pushq	%rcx
	movq	-16(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	leaq	.LC26(%rip), %rax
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
.L93:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L92
	movslq	-3168(%rbp), %rax
	movq	%rax, %rcx
	imulq	$8, %rcx, %rcx
	pushq	%rcx
	movq	-16(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	leaq	.LC27(%rip), %rax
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
.L92:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L91
	movslq	-3168(%rbp), %rax
	movq	%rax, %rcx
	imulq	$8, %rcx, %rcx
	pushq	%rcx
	movq	-16(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	leaq	.LC28(%rip), %rax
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
.L91:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L90
	movslq	-3168(%rbp), %rax
	movq	%rax, %rcx
	imulq	$8, %rcx, %rcx
	pushq	%rcx
	movq	-16(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	leaq	.LC29(%rip), %rax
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
.L90:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L89
	movslq	-3168(%rbp), %rax
	movq	%rax, %rcx
	imulq	$8, %rcx, %rcx
	pushq	%rcx
	movq	-16(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	leaq	.LC30(%rip), %rax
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
.L89:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L87
	jmp	.L88
.L87:
	movslq	-3168(%rbp), %rax
	movq	%rax, %rcx
	imulq	$8, %rcx, %rcx
	pushq	%rcx
	movq	-16(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	leaq	.LC31(%rip), %rax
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
	je	.L96
	jmp	.L97
.L96:
	movslq	-3168(%rbp), %rax
	movq	%rax, %rcx
	imulq	$8, %rcx, %rcx
	pushq	%rcx
	movq	-16(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	leaq	.LC32(%rip), %rax
	pushq	%rax
	movq	$5, %rax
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
	jne	.L101
	movslq	-3168(%rbp), %rax
	movq	%rax, %rcx
	imulq	$8, %rcx, %rcx
	pushq	%rcx
	movq	-16(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	leaq	.LC33(%rip), %rax
	pushq	%rax
	movq	$6, %rax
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
.L101:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L100
	movslq	-3168(%rbp), %rax
	movq	%rax, %rcx
	imulq	$8, %rcx, %rcx
	pushq	%rcx
	movq	-16(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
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
.L100:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L98
	leaq	-3144(%rbp), %rax
	pushq	%rax
	movslq	-3168(%rbp), %rax
	movq	%rax, %rcx
	imulq	$8, %rcx, %rcx
	pushq	%rcx
	movq	-16(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$61, %rax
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
	pushq	%rax
	movq	$1, %rax
	movq	%rax, %rcx
	popq	%rax
	addq	%rcx, %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	jmp	.L99
.L98:
	movslq	-3168(%rbp), %rax
	movq	%rax, %rcx
	imulq	$8, %rcx, %rcx
	pushq	%rcx
	movq	-16(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	leaq	.LC34(%rip), %rax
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
	jne	.L104
	movslq	-3168(%rbp), %rax
	movq	%rax, %rcx
	imulq	$8, %rcx, %rcx
	pushq	%rcx
	movq	-16(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	leaq	.LC35(%rip), %rax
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
.L104:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L102
	movslq	-3168(%rbp), %rax
	pushq	%rax
	movq	$1, %rax
	movq	%rax, %rcx
	popq	%rax
	addq	%rcx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movslq	-8(%rbp), %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setge	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L106
	movq	stderr(%rip), %rax
	pushq	%rax
	leaq	.LC36(%rip), %rax
	pushq	%rax
	movslq	-3168(%rbp), %rax
	movq	%rax, %rcx
	imulq	$8, %rcx, %rcx
	pushq	%rcx
	movq	-16(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movq	(%rax), %rdx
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
	movq	$1, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	jmp	.Lepi_375
.L106:
	leaq	-3144(%rbp), %rax
	pushq	%rax
	leaq	-3168(%rbp), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	addq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%rdx, %rax
	movq	%rax, %rcx
	imulq	$8, %rcx, %rcx
	pushq	%rcx
	movq	-16(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	jmp	.L103
.L102:
	movslq	-3168(%rbp), %rax
	movq	%rax, %rcx
	imulq	$8, %rcx, %rcx
	pushq	%rcx
	movq	-16(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	leaq	.LC37(%rip), %rax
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
	je	.L107
	leaq	.LC38(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	printf
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	jmp	.Lepi_375
	jmp	.L108
.L107:
	movslq	-3168(%rbp), %rax
	movq	%rax, %rcx
	imulq	$8, %rcx, %rcx
	pushq	%rcx
	movq	-16(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	leaq	.LC39(%rip), %rax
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
	jne	.L111
	movslq	-3168(%rbp), %rax
	movq	%rax, %rcx
	imulq	$8, %rcx, %rcx
	pushq	%rcx
	movq	-16(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	leaq	.LC40(%rip), %rax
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
.L111:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L109
	leaq	.LC41(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	printf
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	jmp	.Lepi_375
	jmp	.L110
.L109:
	movslq	-3168(%rbp), %rax
	movq	%rax, %rcx
	imulq	$8, %rcx, %rcx
	pushq	%rcx
	movq	-16(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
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
	testq	%rax, %rax
	je	.L114
	movslq	-3168(%rbp), %rax
	pushq	%rax
	movq	$1, %rax
	movq	%rax, %rcx
	popq	%rax
	addq	%rcx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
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
.L114:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L112
	leaq	-3168(%rbp), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	addq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%rdx, %rax
	movq	%rax, %rcx
	imulq	$8, %rcx, %rcx
	pushq	%rcx
	movq	-16(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	pp_add_include_dir
	addq	$8, %rsp
	addq	$8, %rsp
	jmp	.L113
.L112:
	movslq	-3168(%rbp), %rax
	movq	%rax, %rcx
	imulq	$8, %rcx, %rcx
	pushq	%rcx
	movq	-16(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	leaq	.LC42(%rip), %rax
	pushq	%rax
	movq	$2, %rax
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
	je	.L117
	movq	$2, %rax
	movq	%rax, %rcx
	pushq	%rcx
	movslq	-3168(%rbp), %rax
	movq	%rax, %rcx
	imulq	$8, %rcx, %rcx
	pushq	%rcx
	movq	-16(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	popq	%rcx
	addq	%rcx, %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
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
.L117:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L115
	movslq	-3168(%rbp), %rax
	movq	%rax, %rcx
	imulq	$8, %rcx, %rcx
	pushq	%rcx
	movq	-16(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$2, %rax
	movq	%rax, %rcx
	popq	%rax
	addq	%rcx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	pp_add_include_dir
	addq	$8, %rsp
	addq	$8, %rsp
	jmp	.L116
.L115:
	movslq	-3168(%rbp), %rax
	movq	%rax, %rcx
	imulq	$8, %rcx, %rcx
	pushq	%rcx
	movq	-16(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	leaq	.LC43(%rip), %rax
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
	je	.L120
	movslq	-3168(%rbp), %rax
	pushq	%rax
	movq	$1, %rax
	movq	%rax, %rcx
	popq	%rax
	addq	%rcx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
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
.L120:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L118
	leaq	-3168(%rbp), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	addq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%rdx, %rax
	movq	%rax, %rcx
	imulq	$8, %rcx, %rcx
	pushq	%rcx
	movq	-16(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	pp_add_define
	addq	$8, %rsp
	addq	$8, %rsp
	jmp	.L119
.L118:
	movslq	-3168(%rbp), %rax
	movq	%rax, %rcx
	imulq	$8, %rcx, %rcx
	pushq	%rcx
	movq	-16(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	leaq	.LC43(%rip), %rax
	pushq	%rax
	movq	$2, %rax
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
	je	.L123
	movq	$2, %rax
	movq	%rax, %rcx
	pushq	%rcx
	movslq	-3168(%rbp), %rax
	movq	%rax, %rcx
	imulq	$8, %rcx, %rcx
	pushq	%rcx
	movq	-16(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	popq	%rcx
	addq	%rcx, %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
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
.L123:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L121
	movslq	-3168(%rbp), %rax
	movq	%rax, %rcx
	imulq	$8, %rcx, %rcx
	pushq	%rcx
	movq	-16(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$2, %rax
	movq	%rax, %rcx
	popq	%rax
	addq	%rcx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	pp_add_define
	addq	$8, %rsp
	addq	$8, %rsp
	jmp	.L122
.L121:
	movslq	-3168(%rbp), %rax
	movq	%rax, %rcx
	imulq	$8, %rcx, %rcx
	pushq	%rcx
	movq	-16(%rbp), %rax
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
	je	.L126
	movslq	-3168(%rbp), %rax
	pushq	%rax
	movq	$1, %rax
	movq	%rax, %rcx
	popq	%rax
	addq	%rcx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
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
.L126:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L124
	leaq	-3168(%rbp), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	addq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%rdx, %rax
	movq	%rax, %rcx
	imulq	$8, %rcx, %rcx
	pushq	%rcx
	movq	-16(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	pp_undefine
	addq	$8, %rsp
	addq	$8, %rsp
	jmp	.L125
.L124:
	movslq	-3168(%rbp), %rax
	movq	%rax, %rcx
	imulq	$8, %rcx, %rcx
	pushq	%rcx
	movq	-16(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	leaq	.LC44(%rip), %rax
	pushq	%rax
	movq	$2, %rax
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
	je	.L129
	movq	$2, %rax
	movq	%rax, %rcx
	pushq	%rcx
	movslq	-3168(%rbp), %rax
	movq	%rax, %rcx
	imulq	$8, %rcx, %rcx
	pushq	%rcx
	movq	-16(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	popq	%rcx
	addq	%rcx, %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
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
.L129:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L127
	movslq	-3168(%rbp), %rax
	movq	%rax, %rcx
	imulq	$8, %rcx, %rcx
	pushq	%rcx
	movq	-16(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$2, %rax
	movq	%rax, %rcx
	popq	%rax
	addq	%rcx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	pp_undefine
	addq	$8, %rsp
	addq	$8, %rsp
	jmp	.L128
.L127:
	movslq	-3168(%rbp), %rax
	movq	%rax, %rcx
	imulq	$8, %rcx, %rcx
	pushq	%rcx
	movq	-16(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	leaq	.LC45(%rip), %rax
	pushq	%rax
	movq	$2, %rax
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
	jne	.L138
	movslq	-3168(%rbp), %rax
	movq	%rax, %rcx
	imulq	$8, %rcx, %rcx
	pushq	%rcx
	movq	-16(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	leaq	.LC46(%rip), %rax
	pushq	%rax
	movq	$2, %rax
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
.L138:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L137
	movslq	-3168(%rbp), %rax
	movq	%rax, %rcx
	imulq	$8, %rcx, %rcx
	pushq	%rcx
	movq	-16(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	leaq	.LC47(%rip), %rax
	pushq	%rax
	movq	$4, %rax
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
.L137:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L136
	movslq	-3168(%rbp), %rax
	movq	%rax, %rcx
	imulq	$8, %rcx, %rcx
	pushq	%rcx
	movq	-16(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	leaq	.LC48(%rip), %rax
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
.L136:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L135
	movslq	-3168(%rbp), %rax
	movq	%rax, %rcx
	imulq	$8, %rcx, %rcx
	pushq	%rcx
	movq	-16(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	leaq	.LC49(%rip), %rax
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
.L135:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L134
	movslq	-3168(%rbp), %rax
	movq	%rax, %rcx
	imulq	$8, %rcx, %rcx
	pushq	%rcx
	movq	-16(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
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
.L134:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L133
	movslq	-3168(%rbp), %rax
	movq	%rax, %rcx
	imulq	$8, %rcx, %rcx
	pushq	%rcx
	movq	-16(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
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
.L133:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L132
	movslq	-3168(%rbp), %rax
	movq	%rax, %rcx
	imulq	$8, %rcx, %rcx
	pushq	%rcx
	movq	-16(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	leaq	.LC52(%rip), %rax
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
.L132:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L130
	movslq	-3104(%rbp), %rax
	pushq	%rax
	movq	$256, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setl	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L140
	leaq	-3104(%rbp), %rax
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
	leaq	-3096(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	pushq	%rax
	movslq	-3168(%rbp), %rax
	movq	%rax, %rcx
	imulq	$8, %rcx, %rcx
	pushq	%rcx
	movq	-16(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
.L140:
	jmp	.L131
.L130:
	movslq	-3168(%rbp), %rax
	movq	%rax, %rcx
	imulq	$8, %rcx, %rcx
	pushq	%rcx
	movq	-16(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	leaq	.LC53(%rip), %rax
	pushq	%rax
	movq	$2, %rax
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
	jne	.L148
	movslq	-3168(%rbp), %rax
	movq	%rax, %rcx
	imulq	$8, %rcx, %rcx
	pushq	%rcx
	movq	-16(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	leaq	.LC54(%rip), %rax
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
.L148:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L147
	movslq	-3168(%rbp), %rax
	movq	%rax, %rcx
	imulq	$8, %rcx, %rcx
	pushq	%rcx
	movq	-16(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	leaq	.LC54(%rip), %rax
	pushq	%rax
	movq	$2, %rax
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
.L147:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L146
	movslq	-3168(%rbp), %rax
	movq	%rax, %rcx
	imulq	$8, %rcx, %rcx
	pushq	%rcx
	movq	-16(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	leaq	.LC55(%rip), %rax
	pushq	%rax
	movq	$2, %rax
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
.L146:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L145
	movslq	-3168(%rbp), %rax
	movq	%rax, %rcx
	imulq	$8, %rcx, %rcx
	pushq	%rcx
	movq	-16(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	leaq	.LC56(%rip), %rax
	pushq	%rax
	movq	$2, %rax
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
.L145:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L144
	movslq	-3168(%rbp), %rax
	movq	%rax, %rcx
	imulq	$8, %rcx, %rcx
	pushq	%rcx
	movq	-16(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	leaq	.LC57(%rip), %rax
	pushq	%rax
	movq	$2, %rax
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
.L144:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L143
	movslq	-3168(%rbp), %rax
	movq	%rax, %rcx
	imulq	$8, %rcx, %rcx
	pushq	%rcx
	movq	-16(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	leaq	.LC58(%rip), %rax
	pushq	%rax
	movq	$7, %rax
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
.L143:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L141
	jmp	.L142
.L141:
	movq	$0, %rax
	movq	%rax, %rcx
	pushq	%rcx
	movslq	-3168(%rbp), %rax
	movq	%rax, %rcx
	imulq	$8, %rcx, %rcx
	pushq	%rcx
	movq	-16(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	popq	%rcx
	addq	%rcx, %rax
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
	testq	%rax, %rax
	je	.L149
	movzbl	-3152(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	xorq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L153
	movslq	-3168(%rbp), %rax
	movq	%rax, %rcx
	imulq	$8, %rcx, %rcx
	pushq	%rcx
	movq	-16(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	leaq	.LC59(%rip), %rax
	pushq	%rax
	movq	$2, %rax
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
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L153:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L152
	movq	stderr(%rip), %rax
	pushq	%rax
	leaq	.LC60(%rip), %rax
	pushq	%rax
	movslq	-3168(%rbp), %rax
	movq	%rax, %rcx
	imulq	$8, %rcx, %rcx
	pushq	%rcx
	movq	-16(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movq	(%rax), %rdx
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
.L152:
	jmp	.L150
.L149:
	movslq	-3168(%rbp), %rax
	movq	%rax, %rcx
	imulq	$8, %rcx, %rcx
	pushq	%rcx
	movq	-16(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	is_source_file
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
	je	.L154
	movslq	-1048(%rbp), %rax
	pushq	%rax
	movq	$128, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setl	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L157
	leaq	-1048(%rbp), %rax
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
	leaq	-1040(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	pushq	%rax
	movslq	-3168(%rbp), %rax
	movq	%rax, %rcx
	imulq	$8, %rcx, %rcx
	pushq	%rcx
	movq	-16(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
.L157:
	jmp	.L155
.L154:
	movslq	-3104(%rbp), %rax
	pushq	%rax
	movq	$256, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setl	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L159
	leaq	-3104(%rbp), %rax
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
	leaq	-3096(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	pushq	%rax
	movslq	-3168(%rbp), %rax
	movq	%rax, %rcx
	imulq	$8, %rcx, %rcx
	pushq	%rcx
	movq	-16(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
.L159:
.L155:
.L150:
.L142:
.L131:
.L128:
.L125:
.L122:
.L119:
.L116:
.L113:
.L110:
.L108:
.L103:
.L99:
.L97:
.L88:
.L86:
.L84:
.L82:
.L80:
.L77:
.L75:
	leaq	-3168(%rbp), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
	jmp	.L73
.L74:
	movslq	-1048(%rbp), %rax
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
	je	.L162
	movslq	-3104(%rbp), %rax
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
.L162:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L161
	movq	stderr(%rip), %rax
	pushq	%rax
	leaq	.LC61(%rip), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	fprintf
	addq	$16, %rsp
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	$1, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	jmp	.Lepi_375
.L161:
	movq	-3144(%rbp), %rax
	pushq	%rax
	leaq	.LC19(%rip), %rax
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
	je	.L163
	leaq	-3176(%rbp), %rax
	pushq	%rax
	leaq	.LC10(%rip), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	jmp	.L164
.L163:
	movq	-3144(%rbp), %rax
	pushq	%rax
	leaq	.LC62(%rip), %rax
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
	je	.L165
	leaq	-3176(%rbp), %rax
	pushq	%rax
	leaq	.LC63(%rip), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	jmp	.L166
.L165:
	movq	-3144(%rbp), %rax
	pushq	%rax
	leaq	.LC64(%rip), %rax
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
	je	.L167
	leaq	-3176(%rbp), %rax
	pushq	%rax
	leaq	.LC65(%rip), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	jmp	.L168
.L167:
	movq	stderr(%rip), %rax
	pushq	%rax
	leaq	.LC66(%rip), %rax
	pushq	%rax
	movq	-3144(%rbp), %rax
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
	jmp	.Lepi_375
.L168:
.L166:
.L164:
	movzbl	-3136(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L170
	movslq	-1048(%rbp), %rax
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
	je	.L172
	movq	stderr(%rip), %rax
	pushq	%rax
	leaq	.LC67(%rip), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	fprintf
	addq	$16, %rsp
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	$1, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	jmp	.Lepi_375
.L172:
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -3184(%rbp)
.L173:
	movslq	-3184(%rbp), %rax
	pushq	%rax
	movslq	-1048(%rbp), %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setl	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L174
	movq	$0, %rax
	movq	%rax, -3192(%rbp)
	movslq	-3184(%rbp), %rax
	movq	%rax, %rcx
	imulq	$8, %rcx, %rcx
	pushq	%rcx
	leaq	-1040(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	leaq	-3192(%rbp), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	read_file
	addq	$16, %rsp
	movq	%rax, -3200(%rbp)
	movq	-3200(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	xorq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L177
	movq	stderr(%rip), %rax
	pushq	%rax
	leaq	.LC5(%rip), %rax
	pushq	%rax
	movslq	-3184(%rbp), %rax
	movq	%rax, %rcx
	imulq	$8, %rcx, %rcx
	pushq	%rcx
	leaq	-1040(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movq	(%rax), %rdx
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
	movq	$1, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	jmp	.Lepi_375
.L177:
	movslq	-3184(%rbp), %rax
	movq	%rax, %rcx
	imulq	$8, %rcx, %rcx
	pushq	%rcx
	leaq	-1040(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-3200(%rbp), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	diag_init
	addq	$16, %rsp
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -3208(%rbp)
	movslq	-3184(%rbp), %rax
	movq	%rax, %rcx
	imulq	$8, %rcx, %rcx
	pushq	%rcx
	leaq	-1040(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-3200(%rbp), %rax
	pushq	%rax
	movq	-3176(%rbp), %rax
	pushq	%rax
	leaq	-3208(%rbp), %rax
	pushq	%rax
	movq	24(%rsp), %rdi
	movq	16(%rsp), %rsi
	movq	8(%rsp), %rdx
	movq	0(%rsp), %rcx
	movl	$0, %eax
	call	preprocess
	addq	$32, %rsp
	movq	%rax, -3216(%rbp)
	movq	-3200(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	free
	addq	$8, %rsp
	addq	$8, %rsp
	movq	-3216(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L179
	movq	-3216(%rbp), %rax
	pushq	%rax
	movq	stdout(%rip), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	fputs
	addq	$16, %rsp
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
.L179:
	movslq	-3208(%rbp), %rax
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
	je	.L181
	movq	$1, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	jmp	.Lepi_375
.L181:
.L175:
	leaq	-3184(%rbp), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
	jmp	.L173
.L174:
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	jmp	.Lepi_375
.L170:
	movslq	-1048(%rbp), %rax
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
	je	.L183
	movq	-3112(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	xorq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L185
	leaq	-3112(%rbp), %rax
	pushq	%rax
	leaq	.LC68(%rip), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
.L185:
	movq	-3112(%rbp), %rax
	pushq	%rax
	leaq	-3096(%rbp), %rax
	pushq	%rax
	movslq	-3104(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	run_link
	addq	$8, %rsp
	addq	$24, %rsp
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -3224(%rbp)
	movslq	-3224(%rbp), %rax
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
	je	.L187
	movq	stderr(%rip), %rax
	pushq	%rax
	leaq	.LC69(%rip), %rax
	pushq	%rax
	movslq	-3224(%rbp), %rax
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
.L187:
	movslq	-3224(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	jmp	.Lepi_375
.L183:
	movslq	-1048(%rbp), %rax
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
	je	.L190
	movzbl	-3120(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L191
	movzbl	-3128(%rbp), %eax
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
	movq	-3112(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	xorq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L193
	movq	$0, %rax
	movq	%rax, %rcx
	imulq	$8, %rcx, %rcx
	pushq	%rcx
	leaq	-1040(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movzbl	-3120(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L194
	leaq	.LC70(%rip), %rax
	jmp	.L195
.L194:
	leaq	.LC71(%rip), %rax
.L195:
	pushq	%rax
	leaq	-4248(%rbp), %rax
	pushq	%rax
	movq	$1024, %rax
	pushq	%rax
	movq	24(%rsp), %rdi
	movq	16(%rsp), %rsi
	movq	8(%rsp), %rdx
	movq	0(%rsp), %rcx
	movl	$0, %eax
	call	default_out_name
	addq	$32, %rsp
	leaq	-3112(%rbp), %rax
	pushq	%rax
	leaq	-4248(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
.L193:
	movq	$0, %rax
	movq	%rax, %rcx
	imulq	$8, %rcx, %rcx
	pushq	%rcx
	leaq	-1040(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-3112(%rbp), %rax
	pushq	%rax
	movzbl	-3120(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	pushq	%rax
	movzbl	-3128(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	pushq	%rax
	movq	-3176(%rbp), %rax
	pushq	%rax
	movq	$0, %rax
	pushq	%rax
	movq	$0, %rax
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
	subq	$16, %rsp
	movq	24(%rsp), %rax
	movq	%rax, 0(%rsp)
	movl	$0, %eax
	call	compile_one
	addq	$8, %rsp
	addq	$16, %rsp
	addq	$56, %rsp
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	jmp	.Lepi_375
.L189:
	movzbl	-3128(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L197
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -4256(%rbp)
.L198:
	movslq	-4256(%rbp), %rax
	pushq	%rax
	movslq	-1048(%rbp), %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setl	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L199
	movslq	-4256(%rbp), %rax
	movq	%rax, %rcx
	imulq	$8, %rcx, %rcx
	pushq	%rcx
	leaq	-1040(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	leaq	.LC71(%rip), %rax
	pushq	%rax
	leaq	-5280(%rbp), %rax
	pushq	%rax
	movq	$1024, %rax
	pushq	%rax
	movq	24(%rsp), %rdi
	movq	16(%rsp), %rsi
	movq	8(%rsp), %rdx
	movq	0(%rsp), %rcx
	movl	$0, %eax
	call	default_out_name
	addq	$32, %rsp
	movslq	-4256(%rbp), %rax
	movq	%rax, %rcx
	imulq	$8, %rcx, %rcx
	pushq	%rcx
	leaq	-1040(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	leaq	-5280(%rbp), %rax
	pushq	%rax
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	pushq	%rax
	movq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	pushq	%rax
	movq	-3176(%rbp), %rax
	pushq	%rax
	movq	$0, %rax
	pushq	%rax
	movq	$0, %rax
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
	subq	$16, %rsp
	movq	24(%rsp), %rax
	movq	%rax, 0(%rsp)
	movl	$0, %eax
	call	compile_one
	addq	$8, %rsp
	addq	$16, %rsp
	addq	$56, %rsp
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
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
	je	.L202
	movq	$1, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	jmp	.Lepi_375
.L202:
.L200:
	leaq	-4256(%rbp), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
	jmp	.L198
.L199:
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	jmp	.Lepi_375
.L197:
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -139448(%rbp)
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -139456(%rbp)
.L203:
	movslq	-139456(%rbp), %rax
	pushq	%rax
	movslq	-1048(%rbp), %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setl	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L204
	movslq	-139456(%rbp), %rax
	movq	%rax, %rcx
	imulq	$1024, %rcx, %rcx
	pushq	%rcx
	leaq	-136352(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	pushq	%rax
	movq	$1024, %rax
	pushq	%rax
	leaq	.LC72(%rip), %rax
	pushq	%rax
	subq	$8, %rsp
	movl	$0, %eax
	call	getpid
	addq	$8, %rsp
	addq	$0, %rsp
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movslq	-139456(%rbp), %rax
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
	call	snprintf
	addq	$8, %rsp
	addq	$40, %rsp
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movl	$0, %eax
	call	fork
	addq	$0, %rsp
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -139464(%rbp)
	movslq	-139464(%rbp), %rax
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
	je	.L207
	movq	$1, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	jmp	.Lepi_375
.L207:
	movslq	-139464(%rbp), %rax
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
	je	.L209
	movslq	-139456(%rbp), %rax
	movq	%rax, %rcx
	imulq	$8, %rcx, %rcx
	pushq	%rcx
	leaq	-1040(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movslq	-139456(%rbp), %rax
	movq	%rax, %rcx
	imulq	$1024, %rcx, %rcx
	pushq	%rcx
	leaq	-136352(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	pushq	%rax
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	pushq	%rax
	movq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	pushq	%rax
	movq	-3176(%rbp), %rax
	pushq	%rax
	movq	$0, %rax
	pushq	%rax
	movq	$0, %rax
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
	subq	$16, %rsp
	movq	24(%rsp), %rax
	movq	%rax, 0(%rsp)
	movl	$0, %eax
	call	compile_one
	addq	$8, %rsp
	addq	$16, %rsp
	addq	$56, %rsp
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
	call	_exit
	addq	$8, %rsp
	addq	$8, %rsp
.L209:
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -139472(%rbp)
	movslq	-139464(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	leaq	-139472(%rbp), %rax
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
	call	waitpid
	addq	$8, %rsp
	addq	$24, %rsp
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movslq	-139472(%rbp), %rax
	pushq	%rax
	movq	$127, %rax
	movq	%rax, %rcx
	popq	%rax
	andq	%rcx, %rax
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
	je	.L212
	movslq	-139472(%rbp), %rax
	pushq	%rax
	movq	$8, %rax
	movq	%rax, %rcx
	popq	%rax
	sarq	%cl, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$255, %rax
	movq	%rax, %rcx
	popq	%rax
	andq	%rcx, %rax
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
.L212:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	xorq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L211
	movq	$1, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	jmp	.Lepi_375
.L211:
	leaq	-139448(%rbp), %rax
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
	leaq	-139440(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	pushq	%rax
	movslq	-139456(%rbp), %rax
	movq	%rax, %rcx
	imulq	$1024, %rcx, %rcx
	pushq	%rcx
	leaq	-136352(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
.L205:
	leaq	-139456(%rbp), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
	jmp	.L203
.L204:
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -139480(%rbp)
.L213:
	movslq	-139480(%rbp), %rax
	pushq	%rax
	movslq	-3104(%rbp), %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setl	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L214
	leaq	-139448(%rbp), %rax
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
	leaq	-139440(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	pushq	%rax
	movslq	-139480(%rbp), %rax
	movq	%rax, %rcx
	imulq	$8, %rcx, %rcx
	pushq	%rcx
	leaq	-3096(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
.L215:
	leaq	-139480(%rbp), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
	jmp	.L213
.L214:
	movslq	-139448(%rbp), %rax
	movq	%rax, %rcx
	imulq	$8, %rcx, %rcx
	pushq	%rcx
	leaq	-139440(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	pushq	%rax
	movq	$0, %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	-3112(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	xorq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L217
	leaq	-3112(%rbp), %rax
	pushq	%rax
	leaq	.LC68(%rip), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
.L217:
	movq	-3112(%rbp), %rax
	pushq	%rax
	leaq	-139440(%rbp), %rax
	pushq	%rax
	movslq	-139448(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	run_link
	addq	$8, %rsp
	addq	$24, %rsp
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -139488(%rbp)
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -139496(%rbp)
.L218:
	movslq	-139496(%rbp), %rax
	pushq	%rax
	movslq	-1048(%rbp), %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setl	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L219
	movslq	-139496(%rbp), %rax
	movq	%rax, %rcx
	imulq	$1024, %rcx, %rcx
	pushq	%rcx
	leaq	-136352(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	unlink
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
.L220:
	leaq	-139496(%rbp), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
	jmp	.L218
.L219:
	movslq	-139488(%rbp), %rax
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
	je	.L222
	movq	stderr(%rip), %rax
	pushq	%rax
	leaq	.LC69(%rip), %rax
	pushq	%rax
	movslq	-139488(%rbp), %rax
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
.L222:
	movslq	-139488(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	jmp	.Lepi_375
	xorl	%eax, %eax
.Lepi_375:
	leave
	ret
	.size	main, .-main
	.section .note.GNU-stack,"",@progbits
	.section .rodata
.LC0:
	.byte	114,98
	.byte	0
	.section .rodata
.LC1:
	.byte	99,99
	.byte	0
	.section .rodata
.LC2:
	.byte	45,99
	.byte	0
	.section .rodata
.LC3:
	.byte	45,111
	.byte	0
	.section .rodata
.LC4:
	.byte	45,108,109
	.byte	0
	.section .rodata
.LC5:
	.byte	99,99,50,51,58,32,101,114,114,111,114,58,32,99,97,110
	.byte	110,111,116,32,114,101,97,100,32,105,110,112,117,116,32,102
	.byte	105,108,101,32,39,37,115,39,10
	.byte	0
	.section .rodata
.LC6:
	.byte	67,67,50,51,95,80,80,95,68,85,77,80
	.byte	0
	.section .rodata
.LC7:
	.byte	37,100,32,112,114,101,112,114,111,99,101,115,115,111,114,32
	.byte	101,114,114,111,114,37,115,32,103,101,110,101,114,97,116,101
	.byte	100,46,10
	.byte	0
	.section .rodata
.LC8:
	.byte	0
	.section .rodata
.LC9:
	.byte	115
	.byte	0
	.section .rodata
.LC10:
	.byte	50,48,50,51,49,49,76
	.byte	0
	.section .rodata
.LC11:
	.byte	37,100,32,101,114,114,111,114,37,115,32,103,101,110,101,114
	.byte	97,116,101,100,46,10
	.byte	0
	.section .rodata
.LC12:
	.byte	37,115
	.byte	0
	.section .rodata
.LC13:
	.byte	47,116,109,112,47,99,99,50,51,45,37,100,46,115
	.byte	0
	.section .rodata
.LC14:
	.byte	99,99,50,51,58,32,101,114,114,111,114,58,32,37,115,32
	.byte	102,97,105,108,101,100,32,40,101,120,105,116,32,37,100,41
	.byte	10
	.byte	0
	.section .rodata
.LC15:
	.byte	97,115,115,101,109,98,108,101,114
	.byte	0
	.section .rodata
.LC16:
	.byte	108,105,110,107,101,114
	.byte	0
	.section .rodata
.LC17:
	.byte	46,99
	.byte	0
	.section .rodata
.LC18:
	.byte	46,105
	.byte	0
	.section .rodata
.LC19:
	.byte	99,50,51
	.byte	0
	.section .rodata
.LC20:
	.byte	45,119
	.byte	0
	.section .rodata
.LC21:
	.byte	45,83
	.byte	0
	.section .rodata
.LC22:
	.byte	45,69
	.byte	0
	.section .rodata
.LC23:
	.byte	45,77,68
	.byte	0
	.section .rodata
.LC24:
	.byte	45,77,77,68
	.byte	0
	.section .rodata
.LC25:
	.byte	45,77,80
	.byte	0
	.section .rodata
.LC26:
	.byte	45,77
	.byte	0
	.section .rodata
.LC27:
	.byte	45,77,77
	.byte	0
	.section .rodata
.LC28:
	.byte	45,102,112,105,99
	.byte	0
	.section .rodata
.LC29:
	.byte	45,102,80,73,67
	.byte	0
	.section .rodata
.LC30:
	.byte	45,112,105,112,101
	.byte	0
	.section .rodata
.LC31:
	.byte	45,87,101,114,114,111,114
	.byte	0
	.section .rodata
.LC32:
	.byte	45,115,116,100,61
	.byte	0
	.section .rodata
.LC33:
	.byte	45,45,115,116,100,61
	.byte	0
	.section .rodata
.LC34:
	.byte	45,115,116,100
	.byte	0
	.section .rodata
.LC35:
	.byte	45,45,115,116,100
	.byte	0
	.section .rodata
.LC36:
	.byte	99,99,50,51,58,32,101,114,114,111,114,58,32,109,105,115
	.byte	115,105,110,103,32,115,116,97,110,100,97,114,100,32,97,102
	.byte	116,101,114,32,39,37,115,39,10
	.byte	0
	.section .rodata
.LC37:
	.byte	45,45,118,101,114,115,105,111,110
	.byte	0
	.section .rodata
.LC38:
	.byte	99,99,50,51,32,48,46,49,46,48,32,40,115,101,108,102
	.byte	45,109,97,100,101,32,67,32,99,111,109,112,105,108,101,114
	.byte	44,32,116,97,114,103,101,116,58,32,120,56,54,45,54,52
	.byte	32,76,105,110,117,120,41,10
	.byte	0
	.section .rodata
.LC39:
	.byte	45,104
	.byte	0
	.section .rodata
.LC40:
	.byte	45,45,104,101,108,112
	.byte	0
	.section .rodata
.LC41:
	.byte	117,115,97,103,101,58,32,99,99,50,51,32,91,45,99,32
	.byte	124,32,45,83,32,124,32,45,69,93,32,91,45,111,32,79
	.byte	85,84,93,32,91,45,45,115,116,100,61,99,49,49,124,99
	.byte	49,55,124,99,50,51,93,32,73,78,80,85,84,46,99,32
	.byte	46,46,46,32,91,76,73,66,83,93,10
	.byte	0
	.section .rodata
.LC42:
	.byte	45,73
	.byte	0
	.section .rodata
.LC43:
	.byte	45,68
	.byte	0
	.section .rodata
.LC44:
	.byte	45,85
	.byte	0
	.section .rodata
.LC45:
	.byte	45,108
	.byte	0
	.section .rodata
.LC46:
	.byte	45,76
	.byte	0
	.section .rodata
.LC47:
	.byte	45,87,108,44
	.byte	0
	.section .rodata
.LC48:
	.byte	45,112,116,104,114,101,97,100
	.byte	0
	.section .rodata
.LC49:
	.byte	45,102,114,97,109,101,119,111,114,107
	.byte	0
	.section .rodata
.LC50:
	.byte	45,115,116,97,116,105,99
	.byte	0
	.section .rodata
.LC51:
	.byte	45,115,104,97,114,101,100
	.byte	0
	.section .rodata
.LC52:
	.byte	45,114,100,121,110,97,109,105,99
	.byte	0
	.section .rodata
.LC53:
	.byte	45,79
	.byte	0
	.section .rodata
.LC54:
	.byte	45,103
	.byte	0
	.section .rodata
.LC55:
	.byte	45,102
	.byte	0
	.section .rodata
.LC56:
	.byte	45,109
	.byte	0
	.section .rodata
.LC57:
	.byte	45,66
	.byte	0
	.section .rodata
.LC58:
	.byte	45,45,112,97,114,97,109
	.byte	0
	.section .rodata
.LC59:
	.byte	45,87
	.byte	0
	.section .rodata
.LC60:
	.byte	99,99,50,51,58,32,119,97,114,110,105,110,103,58,32,105
	.byte	103,110,111,114,105,110,103,32,117,110,107,110,111,119,110,32
	.byte	111,112,116,105,111,110,32,39,37,115,39,10
	.byte	0
	.section .rodata
.LC61:
	.byte	99,99,50,51,58,32,101,114,114,111,114,58,32,110,111,32
	.byte	105,110,112,117,116,32,102,105,108,101,10
	.byte	0
	.section .rodata
.LC62:
	.byte	99,49,55
	.byte	0
	.section .rodata
.LC63:
	.byte	50,48,49,55,49,48,76
	.byte	0
	.section .rodata
.LC64:
	.byte	99,49,49
	.byte	0
	.section .rodata
.LC65:
	.byte	50,48,49,49,49,50,76
	.byte	0
	.section .rodata
.LC66:
	.byte	99,99,50,51,58,32,101,114,114,111,114,58,32,117,110,115
	.byte	117,112,112,111,114,116,101,100,32,115,116,97,110,100,97,114
	.byte	100,32,39,37,115,39,32,40,117,115,101,32,99,49,49,44
	.byte	32,99,49,55,32,111,114,32,99,50,51,41,10
	.byte	0
	.section .rodata
.LC67:
	.byte	99,99,50,51,58,32,101,114,114,111,114,58,32,45,69,32
	.byte	110,101,101,100,115,32,97,32,115,111,117,114,99,101,32,102
	.byte	105,108,101,10
	.byte	0
	.section .rodata
.LC68:
	.byte	97,46,111,117,116
	.byte	0
	.section .rodata
.LC69:
	.byte	99,99,50,51,58,32,101,114,114,111,114,58,32,108,105,110
	.byte	107,101,114,32,102,97,105,108,101,100,32,40,101,120,105,116
	.byte	32,37,100,41,10
	.byte	0
	.section .rodata
.LC70:
	.byte	46,115
	.byte	0
	.section .rodata
.LC71:
	.byte	46,111
	.byte	0
	.section .rodata
.LC72:
	.byte	47,116,109,112,47,99,99,50,51,45,37,100,45,37,100,46
	.byte	111
	.byte	0
