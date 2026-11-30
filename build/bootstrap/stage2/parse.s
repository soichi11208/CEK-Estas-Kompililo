	.file	"cc23"
	.data
	.balign	8
	.globl	g_program
g_program:
	.zero	64
	.data
	.balign	8
g_lx:
	.zero	24
	.data
	.balign	8
g_cur:
	.zero	544
	.data
	.balign	1
g_constexpr_mode:
	.zero	1
	.data
	.balign	8
g_current_func_name:
	.zero	8
	.data
	.balign	4
g_parse_switch_depth:
	.zero	4
	.data
	.balign	1
g_in_switch_top:
	.zero	1
	.data
	.balign	8
g_pending_cases:
	.zero	8
	.data
	.balign	4
g_n_pending_cases:
	.zero	4
	.data
	.balign	4
g_case_label_no:
	.zero	4
	.data
	.balign	8
g_ptvars:
	.zero	8
	.data
	.balign	4
g_n_ptvars:
	.zero	4
	.data
	.balign	4
g_anon_struct_no:
	.zero	4
	.data
	.balign	4
g_static_seq:
	.zero	4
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
	jmp	.Lepi_199
.Lepi_199:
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
	jmp	.Lepi_200
.Lepi_200:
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
	jmp	.Lepi_201
.Lepi_201:
	leave
	ret
	.size	tok_is, .-tok_is
	.text
	.type	program_init, @function
program_init:
	pushq	%rbp
	movq	%rsp, %rbp
	leaq	g_program(%rip), %rax
	pushq	%rax
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$64, %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	memset
	addq	$8, %rsp
	addq	$24, %rsp
.Lepi_242:
	leave
	ret
	.size	program_init, .-program_init
	.text
	.type	switch_pending_add, @function
switch_pending_add:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$16, %rsp
	movq	%rdi, %rax
	movq	%rax, -8(%rbp)
	leaq	g_pending_cases(%rip), %rax
	pushq	%rax
	movq	g_pending_cases(%rip), %rax
	pushq	%rax
	movq	$8, %rax
	pushq	%rax
	movslq	g_n_pending_cases(%rip), %rax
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
	leaq	g_n_pending_cases(%rip), %rax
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
	movq	g_pending_cases(%rip), %rax
	popq	%rcx
	addq	%rcx, %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
.Lepi_243:
	leave
	ret
	.size	switch_pending_add, .-switch_pending_add
	.text
	.type	type_fix, @function
type_fix:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$16, %rsp
	movq	%rdi, %rax
	movq	%rax, -8(%rbp)
	movq	-8(%rbp), %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movabsq	$1, %rdx
	cmpq	%rdx, %rax
	je	.L6
	movabsq	$2, %rdx
	cmpq	%rdx, %rax
	je	.L7
	movabsq	$3, %rdx
	cmpq	%rdx, %rax
	je	.L8
	movabsq	$5, %rdx
	cmpq	%rdx, %rax
	je	.L9
	movabsq	$4, %rdx
	cmpq	%rdx, %rax
	je	.L10
	movabsq	$8, %rdx
	cmpq	%rdx, %rax
	je	.L11
	movabsq	$9, %rdx
	cmpq	%rdx, %rax
	je	.L12
	movabsq	$6, %rdx
	cmpq	%rdx, %rax
	je	.L13
	movabsq	$7, %rdx
	cmpq	%rdx, %rax
	je	.L14
	movabsq	$10, %rdx
	cmpq	%rdx, %rax
	je	.L15
	movabsq	$11, %rdx
	cmpq	%rdx, %rax
	je	.L16
	movabsq	$12, %rdx
	cmpq	%rdx, %rax
	je	.L17
	movabsq	$13, %rdx
	cmpq	%rdx, %rax
	je	.L18
	movabsq	$14, %rdx
	cmpq	%rdx, %rax
	je	.L19
	movabsq	$15, %rdx
	cmpq	%rdx, %rax
	je	.L20
	movabsq	$16, %rdx
	cmpq	%rdx, %rax
	je	.L21
	movabsq	$17, %rdx
	cmpq	%rdx, %rax
	je	.L22
	movabsq	$19, %rdx
	cmpq	%rdx, %rax
	je	.L23
	movabsq	$21, %rdx
	cmpq	%rdx, %rax
	je	.L24
	movabsq	$22, %rdx
	cmpq	%rdx, %rax
	je	.L25
	movabsq	$23, %rdx
	cmpq	%rdx, %rax
	je	.L26
	jmp	.L27
.L6:
	movq	-8(%rbp), %rax
	addq	$4, %rax
	pushq	%rax
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	movq	-8(%rbp), %rax
	addq	$8, %rax
	pushq	%rax
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, %rdx
	popq	%rax
	movb	%dl, (%rax)
	movq	%rdx, %rax
	jmp	.L5
.L7:
	movq	-8(%rbp), %rax
	addq	$4, %rax
	pushq	%rax
	movq	$1, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	movq	-8(%rbp), %rax
	addq	$8, %rax
	pushq	%rax
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, %rdx
	popq	%rax
	movb	%dl, (%rax)
	movq	%rdx, %rax
	jmp	.L5
.L8:
.L9:
	movq	-8(%rbp), %rax
	addq	$4, %rax
	pushq	%rax
	movq	$1, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	movq	-8(%rbp), %rax
	addq	$8, %rax
	pushq	%rax
	movq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, %rdx
	popq	%rax
	movb	%dl, (%rax)
	movq	%rdx, %rax
	jmp	.L5
.L10:
	movq	-8(%rbp), %rax
	addq	$4, %rax
	pushq	%rax
	movq	$1, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	movq	-8(%rbp), %rax
	addq	$8, %rax
	pushq	%rax
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, %rdx
	popq	%rax
	movb	%dl, (%rax)
	movq	%rdx, %rax
	jmp	.L5
.L11:
	movq	-8(%rbp), %rax
	addq	$4, %rax
	pushq	%rax
	movq	$2, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	movq	-8(%rbp), %rax
	addq	$8, %rax
	pushq	%rax
	movq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, %rdx
	popq	%rax
	movb	%dl, (%rax)
	movq	%rdx, %rax
	jmp	.L5
.L12:
	movq	-8(%rbp), %rax
	addq	$4, %rax
	pushq	%rax
	movq	$2, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	movq	-8(%rbp), %rax
	addq	$8, %rax
	pushq	%rax
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, %rdx
	popq	%rax
	movb	%dl, (%rax)
	movq	%rdx, %rax
	jmp	.L5
.L13:
	movq	-8(%rbp), %rax
	addq	$4, %rax
	pushq	%rax
	movq	$4, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	movq	-8(%rbp), %rax
	addq	$8, %rax
	pushq	%rax
	movq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, %rdx
	popq	%rax
	movb	%dl, (%rax)
	movq	%rdx, %rax
	jmp	.L5
.L14:
	movq	-8(%rbp), %rax
	addq	$4, %rax
	pushq	%rax
	movq	$4, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	movq	-8(%rbp), %rax
	addq	$8, %rax
	pushq	%rax
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, %rdx
	popq	%rax
	movb	%dl, (%rax)
	movq	%rdx, %rax
	jmp	.L5
.L15:
	movq	-8(%rbp), %rax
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
	movq	-8(%rbp), %rax
	addq	$8, %rax
	pushq	%rax
	movq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, %rdx
	popq	%rax
	movb	%dl, (%rax)
	movq	%rdx, %rax
	jmp	.L5
.L16:
	movq	-8(%rbp), %rax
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
	movq	-8(%rbp), %rax
	addq	$8, %rax
	pushq	%rax
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, %rdx
	popq	%rax
	movb	%dl, (%rax)
	movq	%rdx, %rax
	jmp	.L5
.L17:
	movq	-8(%rbp), %rax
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
	movq	-8(%rbp), %rax
	addq	$8, %rax
	pushq	%rax
	movq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, %rdx
	popq	%rax
	movb	%dl, (%rax)
	movq	%rdx, %rax
	jmp	.L5
.L18:
	movq	-8(%rbp), %rax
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
	movq	-8(%rbp), %rax
	addq	$8, %rax
	pushq	%rax
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, %rdx
	popq	%rax
	movb	%dl, (%rax)
	movq	%rdx, %rax
	jmp	.L5
.L19:
	movq	-8(%rbp), %rax
	addq	$4, %rax
	pushq	%rax
	movq	$4, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	movq	-8(%rbp), %rax
	addq	$8, %rax
	pushq	%rax
	movq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, %rdx
	popq	%rax
	movb	%dl, (%rax)
	movq	%rdx, %rax
	jmp	.L5
.L20:
	movq	-8(%rbp), %rax
	addq	$4, %rax
	pushq	%rax
	movq	$2, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	movq	-8(%rbp), %rax
	addq	$8, %rax
	pushq	%rax
	movq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, %rdx
	popq	%rax
	movb	%dl, (%rax)
	movq	%rdx, %rax
	jmp	.L5
.L21:
	movq	-8(%rbp), %rax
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
	movq	-8(%rbp), %rax
	addq	$8, %rax
	pushq	%rax
	movq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, %rdx
	popq	%rax
	movb	%dl, (%rax)
	movq	%rdx, %rax
	jmp	.L5
.L22:
	movq	-8(%rbp), %rax
	addq	$4, %rax
	pushq	%rax
	movq	$16, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	movq	-8(%rbp), %rax
	addq	$8, %rax
	pushq	%rax
	movq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, %rdx
	popq	%rax
	movb	%dl, (%rax)
	movq	%rdx, %rax
	jmp	.L5
.L23:
	movq	-8(%rbp), %rax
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
	movq	-8(%rbp), %rax
	addq	$8, %rax
	pushq	%rax
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, %rdx
	popq	%rax
	movb	%dl, (%rax)
	movq	%rdx, %rax
	jmp	.L5
.L24:
.L25:
	movq	-8(%rbp), %rax
	addq	$4, %rax
	pushq	%rax
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	movq	-8(%rbp), %rax
	addq	$8, %rax
	pushq	%rax
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, %rdx
	popq	%rax
	movb	%dl, (%rax)
	movq	%rdx, %rax
	jmp	.L5
.L26:
	movq	-8(%rbp), %rax
	addq	$4, %rax
	pushq	%rax
	movq	$4, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	movq	-8(%rbp), %rax
	addq	$8, %rax
	pushq	%rax
	movq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, %rdx
	popq	%rax
	movb	%dl, (%rax)
	movq	%rdx, %rax
	jmp	.L5
.L27:
	movq	-8(%rbp), %rax
	addq	$4, %rax
	pushq	%rax
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	movq	-8(%rbp), %rax
	addq	$8, %rax
	pushq	%rax
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, %rdx
	popq	%rax
	movb	%dl, (%rax)
	movq	%rdx, %rax
	jmp	.L5
.L5:
.Lepi_247:
	leave
	ret
	.size	type_fix, .-type_fix
	.text
	.type	type_make, @function
type_make:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$16, %rsp
	movq	%rdi, %rax
	movq	%rax, -8(%rbp)
	movq	$1, %rax
	pushq	%rax
	movq	$312, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	xcalloc
	addq	$16, %rsp
	movq	%rax, -16(%rbp)
	movq	-16(%rbp), %rax
	pushq	%rax
	movslq	-8(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	movq	-16(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	type_fix
	addq	$8, %rsp
	addq	$8, %rsp
	movq	-16(%rbp), %rax
	jmp	.Lepi_248
.Lepi_248:
	leave
	ret
	.size	type_make, .-type_make
	.text
	.type	type_bitint, @function
type_bitint:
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
	movzbl	-16(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L31
	movq	$1, %rax
	jmp	.L32
.L31:
	movq	$2, %rax
.L32:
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
	jne	.L30
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	$64, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setg	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L30:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L29
	movslq	-24(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movslq	-32(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	leaq	.LC0(%rip), %rax
	pushq	%rax
	movzbl	-16(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L33
	movq	$1, %rax
	jmp	.L34
.L33:
	movq	$2, %rax
.L34:
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$64, %rax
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
	call	diag_error
	addq	$8, %rsp
	addq	$40, %rsp
	leaq	-8(%rbp), %rax
	pushq	%rax
	movq	$32, %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
.L29:
	movq	$26, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	type_make
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, -40(%rbp)
	movq	-40(%rbp), %rax
	addq	$8, %rax
	pushq	%rax
	movzbl	-16(%rbp), %eax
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
	movq	-40(%rbp), %rax
	addq	$36, %rax
	pushq	%rax
	movq	-8(%rbp), %rax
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
	movq	-40(%rbp), %rax
	addq	$4, %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	$8, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setle	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L35
	movq	$1, %rax
	jmp	.L36
.L35:
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	$16, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setle	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L37
	movq	$2, %rax
	jmp	.L38
.L37:
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	$32, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setle	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L39
	movq	$4, %rax
	jmp	.L40
.L39:
	movq	$8, %rax
.L40:
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
.L38:
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
.L36:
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
	movq	-40(%rbp), %rax
	jmp	.Lepi_249
.Lepi_249:
	leave
	ret
	.size	type_bitint, .-type_bitint
	.text
	.type	type_ptr, @function
type_ptr:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$16, %rsp
	movq	%rdi, %rax
	movq	%rax, -8(%rbp)
	movq	$19, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	type_make
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, -16(%rbp)
	movq	-16(%rbp), %rax
	addq	$16, %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	-16(%rbp), %rax
	jmp	.Lepi_250
.Lepi_250:
	leave
	ret
	.size	type_ptr, .-type_ptr
	.text
	.type	type_pointer_to, @function
type_pointer_to:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$16, %rsp
	movq	%rdi, %rax
	movq	%rax, -8(%rbp)
	movq	-8(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L43
	movq	-8(%rbp), %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$24, %rax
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
	movq	-8(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	type_ptr
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, -16(%rbp)
	movq	-16(%rbp), %rax
	addq	$24, %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	addq	$24, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	-16(%rbp), %rax
	jmp	.Lepi_251
.L42:
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	type_ptr
	addq	$8, %rsp
	addq	$8, %rsp
	jmp	.Lepi_251
.Lepi_251:
	leave
	ret
	.size	type_pointer_to, .-type_pointer_to
	.text
	.type	ptvar_add, @function
ptvar_add:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$32, %rsp
	movq	%rdi, %rax
	movq	%rax, -8(%rbp)
	movq	%rsi, %rax
	movq	%rax, -16(%rbp)
	movq	-8(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	xorq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L46
	movq	-16(%rbp), %rax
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
	jmp	.Lepi_252
.L45:
	leaq	g_ptvars(%rip), %rax
	pushq	%rax
	movq	g_ptvars(%rip), %rax
	pushq	%rax
	movq	$48, %rax
	pushq	%rax
	movslq	g_n_ptvars(%rip), %rax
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
	leaq	g_n_ptvars(%rip), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
	movq	%rax, %rcx
	imulq	$48, %rcx, %rcx
	pushq	%rcx
	movq	g_ptvars(%rip), %rax
	popq	%rcx
	addq	%rcx, %rax
	movq	%rax, -24(%rbp)
	movq	-24(%rbp), %rax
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
	movq	-24(%rbp), %rax
	addq	$8, %rax
	pushq	%rax
	movq	-16(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	-24(%rbp), %rax
	addq	$16, %rax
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
	addq	$24, %rax
	pushq	%rax
	movq	$0, %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	-24(%rbp), %rax
	addq	$32, %rax
	pushq	%rax
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, %rdx
	popq	%rax
	movb	%dl, (%rax)
	movq	%rdx, %rax
.Lepi_252:
	leave
	ret
	.size	ptvar_add, .-ptvar_add
	.text
	.type	ptvar_find, @function
ptvar_find:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$32, %rsp
	movq	%rdi, %rax
	movq	%rax, -8(%rbp)
	movq	%rsi, %rax
	movq	%rax, -16(%rbp)
	movslq	g_n_ptvars(%rip), %rax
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
	movq	%rax, -24(%rbp)
.L47:
	movslq	-24(%rbp), %rax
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
	je	.L48
	movslq	-24(%rbp), %rax
	movq	%rax, %rcx
	imulq	$48, %rcx, %rcx
	pushq	%rcx
	movq	g_ptvars(%rip), %rax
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
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movslq	-16(%rbp), %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L52
	movslq	-24(%rbp), %rax
	movq	%rax, %rcx
	imulq	$48, %rcx, %rcx
	pushq	%rcx
	movq	g_ptvars(%rip), %rax
	popq	%rcx
	addq	%rcx, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	pushq	%rax
	movslq	-16(%rbp), %rax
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
.L52:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L51
	movslq	-24(%rbp), %rax
	movq	%rax, %rcx
	imulq	$48, %rcx, %rcx
	pushq	%rcx
	movq	g_ptvars(%rip), %rax
	popq	%rcx
	addq	%rcx, %rax
	jmp	.Lepi_253
.L51:
.L49:
	leaq	-24(%rbp), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	subq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
	jmp	.L47
.L48:
	movq	$0, %rax
	jmp	.Lepi_253
.Lepi_253:
	leave
	ret
	.size	ptvar_find, .-ptvar_find
	.text
	.type	ptvar_lookup, @function
ptvar_lookup:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$32, %rsp
	movq	%rdi, %rax
	movq	%rax, -8(%rbp)
	movq	%rsi, %rax
	movq	%rax, -16(%rbp)
	movq	-8(%rbp), %rax
	pushq	%rax
	movslq	-16(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	ptvar_find
	addq	$16, %rsp
	movq	%rax, -24(%rbp)
	movq	-24(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L55
	movq	-24(%rbp), %rax
	addq	$16, %rax
	movzbl	(%rax), %edx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	xorq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L55:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L53
	movq	-24(%rbp), %rax
	addq	$8, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	jmp	.L54
.L53:
	movq	$0, %rax
.L54:
	jmp	.Lepi_254
.Lepi_254:
	leave
	ret
	.size	ptvar_lookup, .-ptvar_lookup
	.text
	.type	typedef_lookup, @function
typedef_lookup:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$32, %rsp
	movq	%rdi, %rax
	movq	%rax, -8(%rbp)
	movq	%rsi, %rax
	movq	%rax, -16(%rbp)
	movq	-8(%rbp), %rax
	pushq	%rax
	movslq	-16(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	ptvar_find
	addq	$16, %rsp
	movq	%rax, -24(%rbp)
	movq	-24(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L58
	movq	-24(%rbp), %rax
	addq	$16, %rax
	movzbl	(%rax), %edx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L58:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L56
	movq	-24(%rbp), %rax
	addq	$8, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	jmp	.L57
.L56:
	movq	$0, %rax
.L57:
	jmp	.Lepi_255
.Lepi_255:
	leave
	ret
	.size	typedef_lookup, .-typedef_lookup
	.text
	.type	typedef_reg, @function
typedef_reg:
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
	call	ptvar_add
	addq	$16, %rsp
	movslq	g_n_ptvars(%rip), %rax
	pushq	%rax
	movq	$1, %rax
	movq	%rax, %rcx
	popq	%rax
	subq	%rcx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rcx
	imulq	$48, %rcx, %rcx
	pushq	%rcx
	movq	g_ptvars(%rip), %rax
	popq	%rcx
	addq	%rcx, %rax
	addq	$16, %rax
	pushq	%rax
	movq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, %rdx
	popq	%rax
	movb	%dl, (%rax)
	movq	%rdx, %rax
.Lepi_256:
	leave
	ret
	.size	typedef_reg, .-typedef_reg
	.text
	.type	type_def_index, @function
type_def_index:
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
.L59:
	movslq	-24(%rbp), %rax
	pushq	%rax
	leaq	g_program(%rip), %rax
	addq	$56, %rax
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
	je	.L60
	movslq	-24(%rbp), %rax
	movq	%rax, %rcx
	imulq	$64, %rcx, %rcx
	pushq	%rcx
	leaq	g_program(%rip), %rax
	addq	$48, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	popq	%rcx
	addq	%rcx, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movslq	-16(%rbp), %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L65
	movslq	-24(%rbp), %rax
	movq	%rax, %rcx
	imulq	$64, %rcx, %rcx
	pushq	%rcx
	leaq	g_program(%rip), %rax
	addq	$48, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	popq	%rcx
	addq	%rcx, %rax
	addq	$8, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L65:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L64
	movslq	-24(%rbp), %rax
	movq	%rax, %rcx
	imulq	$64, %rcx, %rcx
	pushq	%rcx
	leaq	g_program(%rip), %rax
	addq	$48, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	popq	%rcx
	addq	%rcx, %rax
	addq	$8, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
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
.L64:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L63
	movslq	-24(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	jmp	.Lepi_257
.L63:
.L61:
	leaq	-24(%rbp), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
	jmp	.L59
.L60:
	movq	$1, %rax
	negq	%rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	jmp	.Lepi_257
.Lepi_257:
	leave
	ret
	.size	type_def_index, .-type_def_index
	.text
	.type	type_def_reserve, @function
type_def_reserve:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$96, %rsp
	movq	%rdi, %rax
	movq	%rax, -8(%rbp)
	movq	%rsi, %rax
	movq	%rax, -16(%rbp)
	movq	-8(%rbp), %rax
	pushq	%rax
	movslq	-16(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	type_def_index
	addq	$16, %rsp
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -24(%rbp)
	movslq	-24(%rbp), %rax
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
	je	.L67
	movslq	-24(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	jmp	.Lepi_258
.L67:
	leaq	-88(%rbp), %rax
	pushq	%rax
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$64, %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	memset
	addq	$8, %rsp
	addq	$24, %rsp
	leaq	-88(%rbp), %rax
	pushq	%rax
	movslq	-16(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	leaq	-88(%rbp), %rax
	addq	$8, %rax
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
	leaq	g_program(%rip), %rax
	addq	$48, %rax
	pushq	%rax
	leaq	g_program(%rip), %rax
	addq	$48, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$64, %rax
	pushq	%rax
	leaq	g_program(%rip), %rax
	addq	$56, %rax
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
	leaq	g_program(%rip), %rax
	addq	$56, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rcx
	imulq	$64, %rcx, %rcx
	pushq	%rcx
	leaq	g_program(%rip), %rax
	addq	$48, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	popq	%rcx
	addq	%rcx, %rax
	pushq	%rax
	leaq	-88(%rbp), %rax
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
	leaq	g_program(%rip), %rax
	addq	$56, %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	jmp	.Lepi_258
.Lepi_258:
	leave
	ret
	.size	type_def_reserve, .-type_def_reserve
	.text
	.type	next_token, @function
next_token:
	pushq	%rbp
	movq	%rsp, %rbp
	leaq	g_cur(%rip), %rax
	pushq	%rax
	subq	$544, %rsp
	leaq	g_lx(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	leaq	8(%rsp), %r10
	movl	$0, %eax
	call	lex_next
	addq	$8, %rsp
	movq	%rsp, %rax
	addq	$544, %rsp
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
	movq	72(%rsi), %rdx
	movq	%rdx, 72(%rax)
	movq	80(%rsi), %rdx
	movq	%rdx, 80(%rax)
	movq	88(%rsi), %rdx
	movq	%rdx, 88(%rax)
	movq	96(%rsi), %rdx
	movq	%rdx, 96(%rax)
	movq	104(%rsi), %rdx
	movq	%rdx, 104(%rax)
	movq	112(%rsi), %rdx
	movq	%rdx, 112(%rax)
	movq	120(%rsi), %rdx
	movq	%rdx, 120(%rax)
	movq	128(%rsi), %rdx
	movq	%rdx, 128(%rax)
	movq	136(%rsi), %rdx
	movq	%rdx, 136(%rax)
	movq	144(%rsi), %rdx
	movq	%rdx, 144(%rax)
	movq	152(%rsi), %rdx
	movq	%rdx, 152(%rax)
	movq	160(%rsi), %rdx
	movq	%rdx, 160(%rax)
	movq	168(%rsi), %rdx
	movq	%rdx, 168(%rax)
	movq	176(%rsi), %rdx
	movq	%rdx, 176(%rax)
	movq	184(%rsi), %rdx
	movq	%rdx, 184(%rax)
	movq	192(%rsi), %rdx
	movq	%rdx, 192(%rax)
	movq	200(%rsi), %rdx
	movq	%rdx, 200(%rax)
	movq	208(%rsi), %rdx
	movq	%rdx, 208(%rax)
	movq	216(%rsi), %rdx
	movq	%rdx, 216(%rax)
	movq	224(%rsi), %rdx
	movq	%rdx, 224(%rax)
	movq	232(%rsi), %rdx
	movq	%rdx, 232(%rax)
	movq	240(%rsi), %rdx
	movq	%rdx, 240(%rax)
	movq	248(%rsi), %rdx
	movq	%rdx, 248(%rax)
	movq	256(%rsi), %rdx
	movq	%rdx, 256(%rax)
	movq	264(%rsi), %rdx
	movq	%rdx, 264(%rax)
	movq	272(%rsi), %rdx
	movq	%rdx, 272(%rax)
	movq	280(%rsi), %rdx
	movq	%rdx, 280(%rax)
	movq	288(%rsi), %rdx
	movq	%rdx, 288(%rax)
	movq	296(%rsi), %rdx
	movq	%rdx, 296(%rax)
	movq	304(%rsi), %rdx
	movq	%rdx, 304(%rax)
	movq	312(%rsi), %rdx
	movq	%rdx, 312(%rax)
	movq	320(%rsi), %rdx
	movq	%rdx, 320(%rax)
	movq	328(%rsi), %rdx
	movq	%rdx, 328(%rax)
	movq	336(%rsi), %rdx
	movq	%rdx, 336(%rax)
	movq	344(%rsi), %rdx
	movq	%rdx, 344(%rax)
	movq	352(%rsi), %rdx
	movq	%rdx, 352(%rax)
	movq	360(%rsi), %rdx
	movq	%rdx, 360(%rax)
	movq	368(%rsi), %rdx
	movq	%rdx, 368(%rax)
	movq	376(%rsi), %rdx
	movq	%rdx, 376(%rax)
	movq	384(%rsi), %rdx
	movq	%rdx, 384(%rax)
	movq	392(%rsi), %rdx
	movq	%rdx, 392(%rax)
	movq	400(%rsi), %rdx
	movq	%rdx, 400(%rax)
	movq	408(%rsi), %rdx
	movq	%rdx, 408(%rax)
	movq	416(%rsi), %rdx
	movq	%rdx, 416(%rax)
	movq	424(%rsi), %rdx
	movq	%rdx, 424(%rax)
	movq	432(%rsi), %rdx
	movq	%rdx, 432(%rax)
	movq	440(%rsi), %rdx
	movq	%rdx, 440(%rax)
	movq	448(%rsi), %rdx
	movq	%rdx, 448(%rax)
	movq	456(%rsi), %rdx
	movq	%rdx, 456(%rax)
	movq	464(%rsi), %rdx
	movq	%rdx, 464(%rax)
	movq	472(%rsi), %rdx
	movq	%rdx, 472(%rax)
	movq	480(%rsi), %rdx
	movq	%rdx, 480(%rax)
	movq	488(%rsi), %rdx
	movq	%rdx, 488(%rax)
	movq	496(%rsi), %rdx
	movq	%rdx, 496(%rax)
	movq	504(%rsi), %rdx
	movq	%rdx, 504(%rax)
	movq	512(%rsi), %rdx
	movq	%rdx, 512(%rax)
	movq	520(%rsi), %rdx
	movq	%rdx, 520(%rax)
	movq	528(%rsi), %rdx
	movq	%rdx, 528(%rax)
	movq	536(%rsi), %rdx
	movq	%rdx, 536(%rax)
.Lepi_259:
	leave
	ret
	.size	next_token, .-next_token
	.text
	.type	check_punct, @function
check_punct:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$16, %rsp
	movq	%rdi, %rax
	movq	%rax, -8(%rbp)
	leaq	g_cur(%rip), %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$6, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L69
	leaq	g_cur(%rip), %rax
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
	movq	-8(%rbp), %rax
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
.L69:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L68
	leaq	g_cur(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	tok_text
	addq	$8, %rsp
	addq	$8, %rsp
	pushq	%rax
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	-8(%rbp), %rax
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
.L68:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_260
.Lepi_260:
	leave
	ret
	.size	check_punct, .-check_punct
	.text
	.type	check_kw, @function
check_kw:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$16, %rsp
	movq	%rdi, %rax
	movq	%rax, -8(%rbp)
	leaq	g_cur(%rip), %rax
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
	je	.L70
	leaq	g_cur(%rip), %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	tok_is
	addq	$16, %rsp
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L70:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_261
.Lepi_261:
	leave
	ret
	.size	check_kw, .-check_kw
	.text
	.type	accept_punct, @function
accept_punct:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$16, %rsp
	movq	%rdi, %rax
	movq	%rax, -8(%rbp)
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	check_punct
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
	je	.L72
	movl	$0, %eax
	call	next_token
	addq	$0, %rsp
	movq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_262
.L72:
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_262
.Lepi_262:
	leave
	ret
	.size	accept_punct, .-accept_punct
	.text
	.type	accept_kw, @function
accept_kw:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$16, %rsp
	movq	%rdi, %rax
	movq	%rax, -8(%rbp)
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	check_kw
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
	je	.L74
	movl	$0, %eax
	call	next_token
	addq	$0, %rsp
	movq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_263
.L74:
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_263
.Lepi_263:
	leave
	ret
	.size	accept_kw, .-accept_kw
	.text
	.type	expect_punct, @function
expect_punct:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$16, %rsp
	movq	%rdi, %rax
	movq	%rax, -8(%rbp)
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	check_punct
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
	je	.L75
	leaq	g_cur(%rip), %rax
	addq	$4, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	leaq	g_cur(%rip), %rax
	addq	$8, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	leaq	.LC1(%rip), %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	pushq	%rax
	leaq	g_cur(%rip), %rax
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
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	leaq	g_cur(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	movl	$0, %eax
	call	tok_text
	addq	$8, %rsp
	pushq	%rax
	movq	40(%rsp), %rdi
	movq	32(%rsp), %rsi
	movq	24(%rsp), %rdx
	movq	16(%rsp), %rcx
	movq	8(%rsp), %r8
	movq	0(%rsp), %r9
	movl	$0, %eax
	call	diag_error
	addq	$48, %rsp
	movl	$0, %eax
	call	next_token
	addq	$0, %rsp
	jmp	.L76
.L75:
	movl	$0, %eax
	call	next_token
	addq	$0, %rsp
.L76:
.Lepi_264:
	leave
	ret
	.size	expect_punct, .-expect_punct
	.text
	.type	eat_ident, @function
eat_ident:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$16, %rsp
	leaq	g_cur(%rip), %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$1, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L78
	leaq	g_cur(%rip), %rax
	addq	$4, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	leaq	g_cur(%rip), %rax
	addq	$8, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	leaq	.LC2(%rip), %rax
	pushq	%rax
	leaq	g_cur(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	movl	$0, %eax
	call	tok_len
	addq	$8, %rsp
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	leaq	g_cur(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	tok_text
	addq	$8, %rsp
	addq	$8, %rsp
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
	movl	$0, %eax
	call	next_token
	addq	$0, %rsp
	movq	$0, %rax
	jmp	.Lepi_265
.L78:
	leaq	g_cur(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	tok_text
	addq	$8, %rsp
	addq	$8, %rsp
	pushq	%rax
	leaq	g_cur(%rip), %rax
	addq	$24, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	strndup
	addq	$16, %rsp
	movq	%rax, -8(%rbp)
	movl	$0, %eax
	call	next_token
	addq	$0, %rsp
	movq	-8(%rbp), %rax
	jmp	.Lepi_265
.Lepi_265:
	leave
	ret
	.size	eat_ident, .-eat_ident
	.text
	.type	accept_ident_name, @function
accept_ident_name:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$16, %rsp
	movq	%rdi, %rax
	movq	%rax, -8(%rbp)
	movq	%rsi, %rax
	movq	%rax, -16(%rbp)
	leaq	g_cur(%rip), %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$1, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L80
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_266
.L80:
	leaq	g_cur(%rip), %rax
	addq	$24, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movslq	-16(%rbp), %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setge	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L82
	leaq	g_cur(%rip), %rax
	addq	$4, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	leaq	g_cur(%rip), %rax
	addq	$8, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	leaq	.LC3(%rip), %rax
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
	jmp	.Lepi_266
.L82:
	movq	-8(%rbp), %rax
	pushq	%rax
	leaq	g_cur(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	movl	$0, %eax
	call	tok_text
	addq	$8, %rsp
	pushq	%rax
	leaq	g_cur(%rip), %rax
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
	leaq	g_cur(%rip), %rax
	addq	$24, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rcx
	pushq	%rcx
	movq	-8(%rbp), %rax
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
	movl	$0, %eax
	call	next_token
	addq	$0, %rsp
	movq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_266
.Lepi_266:
	leave
	ret
	.size	accept_ident_name, .-accept_ident_name
	.text
	.type	mk_int, @function
mk_int:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$32, %rsp
	movq	%rdi, %rax
	movq	%rax, -8(%rbp)
	movq	%rsi, %rax
	movq	%rax, -16(%rbp)
	movq	%rdx, %rax
	movq	%rax, -24(%rbp)
	movq	$1, %rax
	pushq	%rax
	movq	$96, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	xcalloc
	addq	$16, %rsp
	movq	%rax, -32(%rbp)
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
	movq	-32(%rbp), %rax
	addq	$4, %rax
	pushq	%rax
	movslq	-16(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	movq	-32(%rbp), %rax
	addq	$8, %rax
	pushq	%rax
	movslq	-24(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	movq	-32(%rbp), %rax
	addq	$56, %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	-32(%rbp), %rax
	jmp	.Lepi_267
.Lepi_267:
	leave
	ret
	.size	mk_int, .-mk_int
	.text
	.type	mk_float, @function
mk_float:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$32, %rsp
	movsd	%xmm0, -8(%rbp)
	movq	%rdi, %rax
	movq	%rax, -16(%rbp)
	movq	%rsi, %rax
	movq	%rax, -24(%rbp)
	movq	$1, %rax
	pushq	%rax
	movq	$96, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	xcalloc
	addq	$16, %rsp
	movq	%rax, -32(%rbp)
	movq	-32(%rbp), %rax
	pushq	%rax
	movq	$1, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	movq	-32(%rbp), %rax
	addq	$4, %rax
	pushq	%rax
	movslq	-16(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	movq	-32(%rbp), %rax
	addq	$8, %rax
	pushq	%rax
	movslq	-24(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	movq	-32(%rbp), %rax
	addq	$56, %rax
	pushq	%rax
	leaq	-8(%rbp), %rax
	movsd	(%rax), %xmm0
	popq	%rax
	movsd	%xmm0, (%rax)
	movq	-32(%rbp), %rax
	jmp	.Lepi_268
.Lepi_268:
	leave
	ret
	.size	mk_float, .-mk_float
	.text
	.type	mk_char, @function
mk_char:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$32, %rsp
	movq	%rdi, %rax
	movq	%rax, -8(%rbp)
	movq	%rsi, %rax
	movq	%rax, -16(%rbp)
	movq	%rdx, %rax
	movq	%rax, -24(%rbp)
	movq	$1, %rax
	pushq	%rax
	movq	$96, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	xcalloc
	addq	$16, %rsp
	movq	%rax, -32(%rbp)
	movq	-32(%rbp), %rax
	pushq	%rax
	movq	$2, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	movq	-32(%rbp), %rax
	addq	$4, %rax
	pushq	%rax
	movslq	-16(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	movq	-32(%rbp), %rax
	addq	$8, %rax
	pushq	%rax
	movslq	-24(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	movq	-32(%rbp), %rax
	addq	$56, %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	-32(%rbp), %rax
	jmp	.Lepi_269
.Lepi_269:
	leave
	ret
	.size	mk_char, .-mk_char
	.text
	.type	mk_str, @function
mk_str:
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
	movq	$1, %rax
	pushq	%rax
	movq	$96, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	xcalloc
	addq	$16, %rsp
	movq	%rax, -40(%rbp)
	movq	-40(%rbp), %rax
	pushq	%rax
	movq	$3, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	movq	-40(%rbp), %rax
	addq	$4, %rax
	pushq	%rax
	movslq	-24(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	movq	-40(%rbp), %rax
	addq	$8, %rax
	pushq	%rax
	movslq	-32(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	movq	-40(%rbp), %rax
	addq	$56, %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	-40(%rbp), %rax
	addq	$56, %rax
	addq	$8, %rax
	pushq	%rax
	movslq	-16(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	movq	-40(%rbp), %rax
	jmp	.Lepi_270
.Lepi_270:
	leave
	ret
	.size	mk_str, .-mk_str
	.text
	.type	mk_ident, @function
mk_ident:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$32, %rsp
	movq	%rdi, %rax
	movq	%rax, -8(%rbp)
	movq	%rsi, %rax
	movq	%rax, -16(%rbp)
	movq	%rdx, %rax
	movq	%rax, -24(%rbp)
	movq	$1, %rax
	pushq	%rax
	movq	$96, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	xcalloc
	addq	$16, %rsp
	movq	%rax, -32(%rbp)
	movq	-32(%rbp), %rax
	pushq	%rax
	movq	$4, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	movq	-32(%rbp), %rax
	addq	$4, %rax
	pushq	%rax
	movslq	-16(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	movq	-32(%rbp), %rax
	addq	$8, %rax
	pushq	%rax
	movslq	-24(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	movq	-32(%rbp), %rax
	addq	$56, %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	-32(%rbp), %rax
	jmp	.Lepi_271
.Lepi_271:
	leave
	ret
	.size	mk_ident, .-mk_ident
	.text
	.type	mk_bin, @function
mk_bin:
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
	movq	$1, %rax
	pushq	%rax
	movq	$96, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	xcalloc
	addq	$16, %rsp
	movq	%rax, -48(%rbp)
	movq	-48(%rbp), %rax
	pushq	%rax
	movq	$6, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	movq	-48(%rbp), %rax
	addq	$4, %rax
	pushq	%rax
	movslq	-32(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	movq	-48(%rbp), %rax
	addq	$8, %rax
	pushq	%rax
	movslq	-40(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	movq	-48(%rbp), %rax
	addq	$56, %rax
	pushq	%rax
	movslq	-8(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	movq	-48(%rbp), %rax
	addq	$56, %rax
	addq	$8, %rax
	pushq	%rax
	movq	-16(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	-48(%rbp), %rax
	addq	$56, %rax
	addq	$16, %rax
	pushq	%rax
	movq	-24(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	-48(%rbp), %rax
	jmp	.Lepi_272
.Lepi_272:
	leave
	ret
	.size	mk_bin, .-mk_bin
	.text
	.type	mk_un, @function
mk_un:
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
	movq	$1, %rax
	pushq	%rax
	movq	$96, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	xcalloc
	addq	$16, %rsp
	movq	%rax, -40(%rbp)
	movq	-40(%rbp), %rax
	pushq	%rax
	movq	$7, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	movq	-40(%rbp), %rax
	addq	$4, %rax
	pushq	%rax
	movslq	-24(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	movq	-40(%rbp), %rax
	addq	$8, %rax
	pushq	%rax
	movslq	-32(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	movq	-40(%rbp), %rax
	addq	$56, %rax
	pushq	%rax
	movslq	-8(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	movq	-40(%rbp), %rax
	addq	$56, %rax
	addq	$8, %rax
	pushq	%rax
	movq	-16(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	-40(%rbp), %rax
	jmp	.Lepi_273
.Lepi_273:
	leave
	ret
	.size	mk_un, .-mk_un
	.text
	.type	mk_call, @function
mk_call:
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
	movq	$1, %rax
	pushq	%rax
	movq	$96, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	xcalloc
	addq	$16, %rsp
	movq	%rax, -48(%rbp)
	movq	-48(%rbp), %rax
	pushq	%rax
	movq	$9, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	movq	-48(%rbp), %rax
	addq	$4, %rax
	pushq	%rax
	movslq	-32(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	movq	-48(%rbp), %rax
	addq	$8, %rax
	pushq	%rax
	movslq	-40(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	movq	-48(%rbp), %rax
	addq	$56, %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	-48(%rbp), %rax
	addq	$56, %rax
	addq	$8, %rax
	pushq	%rax
	movq	-16(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	-48(%rbp), %rax
	addq	$56, %rax
	addq	$16, %rax
	pushq	%rax
	movslq	-24(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	movq	-48(%rbp), %rax
	jmp	.Lepi_274
.Lepi_274:
	leave
	ret
	.size	mk_call, .-mk_call
	.text
	.type	mk_index, @function
mk_index:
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
	movq	$1, %rax
	pushq	%rax
	movq	$96, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	xcalloc
	addq	$16, %rsp
	movq	%rax, -40(%rbp)
	movq	-40(%rbp), %rax
	pushq	%rax
	movq	$10, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	movq	-40(%rbp), %rax
	addq	$4, %rax
	pushq	%rax
	movslq	-24(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	movq	-40(%rbp), %rax
	addq	$8, %rax
	pushq	%rax
	movslq	-32(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	movq	-40(%rbp), %rax
	addq	$56, %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	-40(%rbp), %rax
	addq	$56, %rax
	addq	$8, %rax
	pushq	%rax
	movq	-16(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	-40(%rbp), %rax
	jmp	.Lepi_275
.Lepi_275:
	leave
	ret
	.size	mk_index, .-mk_index
	.text
	.type	mk_field, @function
mk_field:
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
	movq	$1, %rax
	pushq	%rax
	movq	$96, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	xcalloc
	addq	$16, %rsp
	movq	%rax, -40(%rbp)
	movq	-40(%rbp), %rax
	pushq	%rax
	movq	$11, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	movq	-40(%rbp), %rax
	addq	$4, %rax
	pushq	%rax
	movslq	-24(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	movq	-40(%rbp), %rax
	addq	$8, %rax
	pushq	%rax
	movslq	-32(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	movq	-40(%rbp), %rax
	addq	$56, %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	-40(%rbp), %rax
	addq	$56, %rax
	addq	$8, %rax
	pushq	%rax
	movq	-16(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	-40(%rbp), %rax
	jmp	.Lepi_276
.Lepi_276:
	leave
	ret
	.size	mk_field, .-mk_field
	.text
	.type	mk_cast, @function
mk_cast:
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
	movq	$1, %rax
	pushq	%rax
	movq	$96, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	xcalloc
	addq	$16, %rsp
	movq	%rax, -40(%rbp)
	movq	-40(%rbp), %rax
	pushq	%rax
	movq	$12, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	movq	-40(%rbp), %rax
	addq	$4, %rax
	pushq	%rax
	movslq	-24(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	movq	-40(%rbp), %rax
	addq	$8, %rax
	pushq	%rax
	movslq	-32(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	movq	-40(%rbp), %rax
	addq	$24, %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	-40(%rbp), %rax
	addq	$56, %rax
	pushq	%rax
	movq	-16(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	-40(%rbp), %rax
	jmp	.Lepi_277
.Lepi_277:
	leave
	ret
	.size	mk_cast, .-mk_cast
	.text
	.type	mk_sizeof_type, @function
mk_sizeof_type:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$32, %rsp
	movq	%rdi, %rax
	movq	%rax, -8(%rbp)
	movq	%rsi, %rax
	movq	%rax, -16(%rbp)
	movq	%rdx, %rax
	movq	%rax, -24(%rbp)
	movq	$1, %rax
	pushq	%rax
	movq	$96, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	xcalloc
	addq	$16, %rsp
	movq	%rax, -32(%rbp)
	movq	-32(%rbp), %rax
	pushq	%rax
	movq	$13, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	movq	-32(%rbp), %rax
	addq	$4, %rax
	pushq	%rax
	movslq	-16(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	movq	-32(%rbp), %rax
	addq	$8, %rax
	pushq	%rax
	movslq	-24(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	movq	-32(%rbp), %rax
	addq	$24, %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	-32(%rbp), %rax
	jmp	.Lepi_278
.Lepi_278:
	leave
	ret
	.size	mk_sizeof_type, .-mk_sizeof_type
	.text
	.type	mk_sizeof_expr, @function
mk_sizeof_expr:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$32, %rsp
	movq	%rdi, %rax
	movq	%rax, -8(%rbp)
	movq	%rsi, %rax
	movq	%rax, -16(%rbp)
	movq	%rdx, %rax
	movq	%rax, -24(%rbp)
	movq	$1, %rax
	pushq	%rax
	movq	$96, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	xcalloc
	addq	$16, %rsp
	movq	%rax, -32(%rbp)
	movq	-32(%rbp), %rax
	pushq	%rax
	movq	$13, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	movq	-32(%rbp), %rax
	addq	$4, %rax
	pushq	%rax
	movslq	-16(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	movq	-32(%rbp), %rax
	addq	$8, %rax
	pushq	%rax
	movslq	-24(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	movq	-32(%rbp), %rax
	addq	$56, %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	-32(%rbp), %rax
	jmp	.Lepi_279
.Lepi_279:
	leave
	ret
	.size	mk_sizeof_expr, .-mk_sizeof_expr
	.text
	.type	mk_ternary, @function
mk_ternary:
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
	movq	$1, %rax
	pushq	%rax
	movq	$96, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	xcalloc
	addq	$16, %rsp
	movq	%rax, -48(%rbp)
	movq	-48(%rbp), %rax
	pushq	%rax
	movq	$8, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	movq	-48(%rbp), %rax
	addq	$4, %rax
	pushq	%rax
	movslq	-32(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	movq	-48(%rbp), %rax
	addq	$8, %rax
	pushq	%rax
	movslq	-40(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	movq	-48(%rbp), %rax
	addq	$56, %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	-48(%rbp), %rax
	addq	$56, %rax
	addq	$8, %rax
	pushq	%rax
	movq	-16(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	-48(%rbp), %rax
	addq	$56, %rax
	addq	$16, %rax
	pushq	%rax
	movq	-24(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	-48(%rbp), %rax
	jmp	.Lepi_280
.Lepi_280:
	leave
	ret
	.size	mk_ternary, .-mk_ternary
	.text
	.type	parse_alignment_specifiers, @function
parse_alignment_specifiers:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$624, %rsp
	movq	%rdi, %rax
	movq	%rax, -8(%rbp)
	movl	$0, %eax
	call	skip_attributes
	addq	$0, %rsp
.L83:
	leaq	.LC4(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	check_kw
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
	jne	.L85
	leaq	.LC5(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	check_kw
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
.L85:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L84
	leaq	g_cur(%rip), %rax
	addq	$4, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -16(%rbp)
	leaq	g_cur(%rip), %rax
	addq	$8, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -24(%rbp)
	movl	$0, %eax
	call	next_token
	addq	$0, %rsp
	leaq	.LC6(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	expect_punct
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	g_lx(%rip), %rax
	movq	0(%rax), %rdx
	movq	%rdx, -48(%rbp)
	movq	8(%rax), %rdx
	movq	%rdx, -40(%rbp)
	movq	16(%rax), %rdx
	movq	%rdx, -32(%rbp)
	leaq	g_cur(%rip), %rax
	movq	0(%rax), %rdx
	movq	%rdx, -592(%rbp)
	movq	8(%rax), %rdx
	movq	%rdx, -584(%rbp)
	movq	16(%rax), %rdx
	movq	%rdx, -576(%rbp)
	movq	24(%rax), %rdx
	movq	%rdx, -568(%rbp)
	movq	32(%rax), %rdx
	movq	%rdx, -560(%rbp)
	movq	40(%rax), %rdx
	movq	%rdx, -552(%rbp)
	movq	48(%rax), %rdx
	movq	%rdx, -544(%rbp)
	movq	56(%rax), %rdx
	movq	%rdx, -536(%rbp)
	movq	64(%rax), %rdx
	movq	%rdx, -528(%rbp)
	movq	72(%rax), %rdx
	movq	%rdx, -520(%rbp)
	movq	80(%rax), %rdx
	movq	%rdx, -512(%rbp)
	movq	88(%rax), %rdx
	movq	%rdx, -504(%rbp)
	movq	96(%rax), %rdx
	movq	%rdx, -496(%rbp)
	movq	104(%rax), %rdx
	movq	%rdx, -488(%rbp)
	movq	112(%rax), %rdx
	movq	%rdx, -480(%rbp)
	movq	120(%rax), %rdx
	movq	%rdx, -472(%rbp)
	movq	128(%rax), %rdx
	movq	%rdx, -464(%rbp)
	movq	136(%rax), %rdx
	movq	%rdx, -456(%rbp)
	movq	144(%rax), %rdx
	movq	%rdx, -448(%rbp)
	movq	152(%rax), %rdx
	movq	%rdx, -440(%rbp)
	movq	160(%rax), %rdx
	movq	%rdx, -432(%rbp)
	movq	168(%rax), %rdx
	movq	%rdx, -424(%rbp)
	movq	176(%rax), %rdx
	movq	%rdx, -416(%rbp)
	movq	184(%rax), %rdx
	movq	%rdx, -408(%rbp)
	movq	192(%rax), %rdx
	movq	%rdx, -400(%rbp)
	movq	200(%rax), %rdx
	movq	%rdx, -392(%rbp)
	movq	208(%rax), %rdx
	movq	%rdx, -384(%rbp)
	movq	216(%rax), %rdx
	movq	%rdx, -376(%rbp)
	movq	224(%rax), %rdx
	movq	%rdx, -368(%rbp)
	movq	232(%rax), %rdx
	movq	%rdx, -360(%rbp)
	movq	240(%rax), %rdx
	movq	%rdx, -352(%rbp)
	movq	248(%rax), %rdx
	movq	%rdx, -344(%rbp)
	movq	256(%rax), %rdx
	movq	%rdx, -336(%rbp)
	movq	264(%rax), %rdx
	movq	%rdx, -328(%rbp)
	movq	272(%rax), %rdx
	movq	%rdx, -320(%rbp)
	movq	280(%rax), %rdx
	movq	%rdx, -312(%rbp)
	movq	288(%rax), %rdx
	movq	%rdx, -304(%rbp)
	movq	296(%rax), %rdx
	movq	%rdx, -296(%rbp)
	movq	304(%rax), %rdx
	movq	%rdx, -288(%rbp)
	movq	312(%rax), %rdx
	movq	%rdx, -280(%rbp)
	movq	320(%rax), %rdx
	movq	%rdx, -272(%rbp)
	movq	328(%rax), %rdx
	movq	%rdx, -264(%rbp)
	movq	336(%rax), %rdx
	movq	%rdx, -256(%rbp)
	movq	344(%rax), %rdx
	movq	%rdx, -248(%rbp)
	movq	352(%rax), %rdx
	movq	%rdx, -240(%rbp)
	movq	360(%rax), %rdx
	movq	%rdx, -232(%rbp)
	movq	368(%rax), %rdx
	movq	%rdx, -224(%rbp)
	movq	376(%rax), %rdx
	movq	%rdx, -216(%rbp)
	movq	384(%rax), %rdx
	movq	%rdx, -208(%rbp)
	movq	392(%rax), %rdx
	movq	%rdx, -200(%rbp)
	movq	400(%rax), %rdx
	movq	%rdx, -192(%rbp)
	movq	408(%rax), %rdx
	movq	%rdx, -184(%rbp)
	movq	416(%rax), %rdx
	movq	%rdx, -176(%rbp)
	movq	424(%rax), %rdx
	movq	%rdx, -168(%rbp)
	movq	432(%rax), %rdx
	movq	%rdx, -160(%rbp)
	movq	440(%rax), %rdx
	movq	%rdx, -152(%rbp)
	movq	448(%rax), %rdx
	movq	%rdx, -144(%rbp)
	movq	456(%rax), %rdx
	movq	%rdx, -136(%rbp)
	movq	464(%rax), %rdx
	movq	%rdx, -128(%rbp)
	movq	472(%rax), %rdx
	movq	%rdx, -120(%rbp)
	movq	480(%rax), %rdx
	movq	%rdx, -112(%rbp)
	movq	488(%rax), %rdx
	movq	%rdx, -104(%rbp)
	movq	496(%rax), %rdx
	movq	%rdx, -96(%rbp)
	movq	504(%rax), %rdx
	movq	%rdx, -88(%rbp)
	movq	512(%rax), %rdx
	movq	%rdx, -80(%rbp)
	movq	520(%rax), %rdx
	movq	%rdx, -72(%rbp)
	movq	528(%rax), %rdx
	movq	%rdx, -64(%rbp)
	movq	536(%rax), %rdx
	movq	%rdx, -56(%rbp)
	movl	$0, %eax
	call	parse_type_name
	addq	$0, %rsp
	movq	%rax, -600(%rbp)
	movq	$0, %rax
	movq	%rax, -608(%rbp)
	movq	-600(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L88
	leaq	.LC7(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	check_punct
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
.L88:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L86
	leaq	-608(%rbp), %rax
	pushq	%rax
	movq	-600(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	movl	$0, %eax
	call	object_type_alignment
	addq	$8, %rsp
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	-608(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	xorq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L90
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
	leaq	.LC8(%rip), %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	diag_error
	addq	$8, %rsp
	addq	$24, %rsp
.L90:
	jmp	.L87
.L86:
	leaq	g_lx(%rip), %rax
	pushq	%rax
	leaq	-48(%rbp), %rax
	movq	%rax, %rsi
	popq	%rax
	movq	0(%rsi), %rdx
	movq	%rdx, 0(%rax)
	movq	8(%rsi), %rdx
	movq	%rdx, 8(%rax)
	movq	16(%rsi), %rdx
	movq	%rdx, 16(%rax)
	leaq	g_cur(%rip), %rax
	pushq	%rax
	leaq	-592(%rbp), %rax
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
	movq	72(%rsi), %rdx
	movq	%rdx, 72(%rax)
	movq	80(%rsi), %rdx
	movq	%rdx, 80(%rax)
	movq	88(%rsi), %rdx
	movq	%rdx, 88(%rax)
	movq	96(%rsi), %rdx
	movq	%rdx, 96(%rax)
	movq	104(%rsi), %rdx
	movq	%rdx, 104(%rax)
	movq	112(%rsi), %rdx
	movq	%rdx, 112(%rax)
	movq	120(%rsi), %rdx
	movq	%rdx, 120(%rax)
	movq	128(%rsi), %rdx
	movq	%rdx, 128(%rax)
	movq	136(%rsi), %rdx
	movq	%rdx, 136(%rax)
	movq	144(%rsi), %rdx
	movq	%rdx, 144(%rax)
	movq	152(%rsi), %rdx
	movq	%rdx, 152(%rax)
	movq	160(%rsi), %rdx
	movq	%rdx, 160(%rax)
	movq	168(%rsi), %rdx
	movq	%rdx, 168(%rax)
	movq	176(%rsi), %rdx
	movq	%rdx, 176(%rax)
	movq	184(%rsi), %rdx
	movq	%rdx, 184(%rax)
	movq	192(%rsi), %rdx
	movq	%rdx, 192(%rax)
	movq	200(%rsi), %rdx
	movq	%rdx, 200(%rax)
	movq	208(%rsi), %rdx
	movq	%rdx, 208(%rax)
	movq	216(%rsi), %rdx
	movq	%rdx, 216(%rax)
	movq	224(%rsi), %rdx
	movq	%rdx, 224(%rax)
	movq	232(%rsi), %rdx
	movq	%rdx, 232(%rax)
	movq	240(%rsi), %rdx
	movq	%rdx, 240(%rax)
	movq	248(%rsi), %rdx
	movq	%rdx, 248(%rax)
	movq	256(%rsi), %rdx
	movq	%rdx, 256(%rax)
	movq	264(%rsi), %rdx
	movq	%rdx, 264(%rax)
	movq	272(%rsi), %rdx
	movq	%rdx, 272(%rax)
	movq	280(%rsi), %rdx
	movq	%rdx, 280(%rax)
	movq	288(%rsi), %rdx
	movq	%rdx, 288(%rax)
	movq	296(%rsi), %rdx
	movq	%rdx, 296(%rax)
	movq	304(%rsi), %rdx
	movq	%rdx, 304(%rax)
	movq	312(%rsi), %rdx
	movq	%rdx, 312(%rax)
	movq	320(%rsi), %rdx
	movq	%rdx, 320(%rax)
	movq	328(%rsi), %rdx
	movq	%rdx, 328(%rax)
	movq	336(%rsi), %rdx
	movq	%rdx, 336(%rax)
	movq	344(%rsi), %rdx
	movq	%rdx, 344(%rax)
	movq	352(%rsi), %rdx
	movq	%rdx, 352(%rax)
	movq	360(%rsi), %rdx
	movq	%rdx, 360(%rax)
	movq	368(%rsi), %rdx
	movq	%rdx, 368(%rax)
	movq	376(%rsi), %rdx
	movq	%rdx, 376(%rax)
	movq	384(%rsi), %rdx
	movq	%rdx, 384(%rax)
	movq	392(%rsi), %rdx
	movq	%rdx, 392(%rax)
	movq	400(%rsi), %rdx
	movq	%rdx, 400(%rax)
	movq	408(%rsi), %rdx
	movq	%rdx, 408(%rax)
	movq	416(%rsi), %rdx
	movq	%rdx, 416(%rax)
	movq	424(%rsi), %rdx
	movq	%rdx, 424(%rax)
	movq	432(%rsi), %rdx
	movq	%rdx, 432(%rax)
	movq	440(%rsi), %rdx
	movq	%rdx, 440(%rax)
	movq	448(%rsi), %rdx
	movq	%rdx, 448(%rax)
	movq	456(%rsi), %rdx
	movq	%rdx, 456(%rax)
	movq	464(%rsi), %rdx
	movq	%rdx, 464(%rax)
	movq	472(%rsi), %rdx
	movq	%rdx, 472(%rax)
	movq	480(%rsi), %rdx
	movq	%rdx, 480(%rax)
	movq	488(%rsi), %rdx
	movq	%rdx, 488(%rax)
	movq	496(%rsi), %rdx
	movq	%rdx, 496(%rax)
	movq	504(%rsi), %rdx
	movq	%rdx, 504(%rax)
	movq	512(%rsi), %rdx
	movq	%rdx, 512(%rax)
	movq	520(%rsi), %rdx
	movq	%rdx, 520(%rax)
	movq	528(%rsi), %rdx
	movq	%rdx, 528(%rax)
	movq	536(%rsi), %rdx
	movq	%rdx, 536(%rax)
	movl	$0, %eax
	call	parse_ternary
	addq	$0, %rsp
	movq	%rax, -616(%rbp)
	movq	-616(%rbp), %rax
	pushq	%rax
	leaq	-608(%rbp), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	eval_const_int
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
	je	.L92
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
	leaq	.LC9(%rip), %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	diag_error
	addq	$8, %rsp
	addq	$24, %rsp
.L92:
.L87:
	leaq	.LC7(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	expect_punct
	addq	$8, %rsp
	addq	$8, %rsp
	movq	-608(%rbp), %rax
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
	jne	.L96
	movq	-608(%rbp), %rax
	pushq	%rax
	movq	$4096, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setg	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L96:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L95
	movq	-608(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L97
	movq	-608(%rbp), %rax
	pushq	%rax
	movq	-608(%rbp), %rax
	pushq	%rax
	movq	$1, %rax
	movq	%rax, %rcx
	popq	%rax
	subq	%rcx, %rax
	movq	%rax, %rcx
	popq	%rax
	andq	%rcx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L97:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L95:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L93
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
	leaq	.LC10(%rip), %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	diag_error
	addq	$8, %rsp
	addq	$24, %rsp
	jmp	.L94
.L93:
	movq	-608(%rbp), %rax
	pushq	%rax
	movslq	-8(%rbp), %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setg	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L99
	leaq	-8(%rbp), %rax
	pushq	%rax
	movq	-608(%rbp), %rax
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
.L99:
.L94:
	movl	$0, %eax
	call	skip_attributes
	addq	$0, %rsp
	jmp	.L83
.L84:
	movslq	-8(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	jmp	.Lepi_293
.Lepi_293:
	leave
	ret
	.size	parse_alignment_specifiers, .-parse_alignment_specifiers
	.text
	.type	parse_pointer_qualifiers, @function
parse_pointer_qualifiers:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$16, %rsp
	movq	%rdi, %rax
	movq	%rax, -8(%rbp)
	movq	-8(%rbp), %rax
	addq	$12, %rax
	pushq	%rax
	subq	$8, %rsp
	movl	$0, %eax
	call	parse_cv_qualifiers
	addq	$8, %rsp
	addq	$0, %rsp
	movq	%rax, %rdx
	movl	%edx, %edx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movl	%edx, %edx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
.L100:
	leaq	.LC11(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	accept_kw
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
	je	.L101
	movq	-8(%rbp), %rax
	addq	$9, %rax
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
	addq	$12, %rax
	pushq	%rax
	movl	(%rax), %edx
	pushq	%rdx
	movl	$0, %eax
	call	parse_cv_qualifiers
	addq	$0, %rsp
	movq	%rax, %rdx
	movl	%edx, %edx
	movq	%rdx, %rax
	movq	%rax, %rcx
	popq	%rax
	movl	%eax, %eax
	movl	%ecx, %ecx
	orq	%rcx, %rax
	movq	%rax, %rdx
	movl	%edx, %edx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, %edx
	movl	%edx, (%rax)
	movq	%rdx, %rax
	jmp	.L100
.L101:
.Lepi_324:
	leave
	ret
	.size	parse_pointer_qualifiers, .-parse_pointer_qualifiers
	.text
	.type	parse_function_pointer_type, @function
parse_function_pointer_type:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$32, %rsp
	movq	%rdi, %rax
	movq	%rax, -8(%rbp)
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	type_ptr
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, -16(%rbp)
	leaq	g_cur(%rip), %rax
	addq	$4, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -24(%rbp)
	leaq	g_cur(%rip), %rax
	addq	$8, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -32(%rbp)
	leaq	.LC6(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	accept_punct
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
	je	.L103
	movq	-16(%rbp), %rax
	addq	$24, %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	$0, %rax
	pushq	%rax
	movslq	-24(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movslq	-32(%rbp), %rax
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
	call	parse_params_after_lparen
	addq	$8, %rsp
	addq	$32, %rsp
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
.L103:
	movq	-16(%rbp), %rax
	jmp	.Lepi_325
.Lepi_325:
	leave
	ret
	.size	parse_function_pointer_type, .-parse_function_pointer_type
	.text
	.type	check_punct_next_is_rparen, @function
check_punct_next_is_rparen:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$576, %rsp
	leaq	g_cur(%rip), %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$1, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L105
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_329
.L105:
	leaq	g_lx(%rip), %rax
	movq	0(%rax), %rdx
	movq	%rdx, -24(%rbp)
	movq	8(%rax), %rdx
	movq	%rdx, -16(%rbp)
	movq	16(%rax), %rdx
	movq	%rdx, -8(%rbp)
	leaq	g_cur(%rip), %rax
	movq	0(%rax), %rdx
	movq	%rdx, -568(%rbp)
	movq	8(%rax), %rdx
	movq	%rdx, -560(%rbp)
	movq	16(%rax), %rdx
	movq	%rdx, -552(%rbp)
	movq	24(%rax), %rdx
	movq	%rdx, -544(%rbp)
	movq	32(%rax), %rdx
	movq	%rdx, -536(%rbp)
	movq	40(%rax), %rdx
	movq	%rdx, -528(%rbp)
	movq	48(%rax), %rdx
	movq	%rdx, -520(%rbp)
	movq	56(%rax), %rdx
	movq	%rdx, -512(%rbp)
	movq	64(%rax), %rdx
	movq	%rdx, -504(%rbp)
	movq	72(%rax), %rdx
	movq	%rdx, -496(%rbp)
	movq	80(%rax), %rdx
	movq	%rdx, -488(%rbp)
	movq	88(%rax), %rdx
	movq	%rdx, -480(%rbp)
	movq	96(%rax), %rdx
	movq	%rdx, -472(%rbp)
	movq	104(%rax), %rdx
	movq	%rdx, -464(%rbp)
	movq	112(%rax), %rdx
	movq	%rdx, -456(%rbp)
	movq	120(%rax), %rdx
	movq	%rdx, -448(%rbp)
	movq	128(%rax), %rdx
	movq	%rdx, -440(%rbp)
	movq	136(%rax), %rdx
	movq	%rdx, -432(%rbp)
	movq	144(%rax), %rdx
	movq	%rdx, -424(%rbp)
	movq	152(%rax), %rdx
	movq	%rdx, -416(%rbp)
	movq	160(%rax), %rdx
	movq	%rdx, -408(%rbp)
	movq	168(%rax), %rdx
	movq	%rdx, -400(%rbp)
	movq	176(%rax), %rdx
	movq	%rdx, -392(%rbp)
	movq	184(%rax), %rdx
	movq	%rdx, -384(%rbp)
	movq	192(%rax), %rdx
	movq	%rdx, -376(%rbp)
	movq	200(%rax), %rdx
	movq	%rdx, -368(%rbp)
	movq	208(%rax), %rdx
	movq	%rdx, -360(%rbp)
	movq	216(%rax), %rdx
	movq	%rdx, -352(%rbp)
	movq	224(%rax), %rdx
	movq	%rdx, -344(%rbp)
	movq	232(%rax), %rdx
	movq	%rdx, -336(%rbp)
	movq	240(%rax), %rdx
	movq	%rdx, -328(%rbp)
	movq	248(%rax), %rdx
	movq	%rdx, -320(%rbp)
	movq	256(%rax), %rdx
	movq	%rdx, -312(%rbp)
	movq	264(%rax), %rdx
	movq	%rdx, -304(%rbp)
	movq	272(%rax), %rdx
	movq	%rdx, -296(%rbp)
	movq	280(%rax), %rdx
	movq	%rdx, -288(%rbp)
	movq	288(%rax), %rdx
	movq	%rdx, -280(%rbp)
	movq	296(%rax), %rdx
	movq	%rdx, -272(%rbp)
	movq	304(%rax), %rdx
	movq	%rdx, -264(%rbp)
	movq	312(%rax), %rdx
	movq	%rdx, -256(%rbp)
	movq	320(%rax), %rdx
	movq	%rdx, -248(%rbp)
	movq	328(%rax), %rdx
	movq	%rdx, -240(%rbp)
	movq	336(%rax), %rdx
	movq	%rdx, -232(%rbp)
	movq	344(%rax), %rdx
	movq	%rdx, -224(%rbp)
	movq	352(%rax), %rdx
	movq	%rdx, -216(%rbp)
	movq	360(%rax), %rdx
	movq	%rdx, -208(%rbp)
	movq	368(%rax), %rdx
	movq	%rdx, -200(%rbp)
	movq	376(%rax), %rdx
	movq	%rdx, -192(%rbp)
	movq	384(%rax), %rdx
	movq	%rdx, -184(%rbp)
	movq	392(%rax), %rdx
	movq	%rdx, -176(%rbp)
	movq	400(%rax), %rdx
	movq	%rdx, -168(%rbp)
	movq	408(%rax), %rdx
	movq	%rdx, -160(%rbp)
	movq	416(%rax), %rdx
	movq	%rdx, -152(%rbp)
	movq	424(%rax), %rdx
	movq	%rdx, -144(%rbp)
	movq	432(%rax), %rdx
	movq	%rdx, -136(%rbp)
	movq	440(%rax), %rdx
	movq	%rdx, -128(%rbp)
	movq	448(%rax), %rdx
	movq	%rdx, -120(%rbp)
	movq	456(%rax), %rdx
	movq	%rdx, -112(%rbp)
	movq	464(%rax), %rdx
	movq	%rdx, -104(%rbp)
	movq	472(%rax), %rdx
	movq	%rdx, -96(%rbp)
	movq	480(%rax), %rdx
	movq	%rdx, -88(%rbp)
	movq	488(%rax), %rdx
	movq	%rdx, -80(%rbp)
	movq	496(%rax), %rdx
	movq	%rdx, -72(%rbp)
	movq	504(%rax), %rdx
	movq	%rdx, -64(%rbp)
	movq	512(%rax), %rdx
	movq	%rdx, -56(%rbp)
	movq	520(%rax), %rdx
	movq	%rdx, -48(%rbp)
	movq	528(%rax), %rdx
	movq	%rdx, -40(%rbp)
	movq	536(%rax), %rdx
	movq	%rdx, -32(%rbp)
	movl	$0, %eax
	call	next_token
	addq	$0, %rsp
	leaq	.LC7(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	check_punct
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
	movq	%rax, -576(%rbp)
	leaq	g_cur(%rip), %rax
	pushq	%rax
	leaq	-568(%rbp), %rax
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
	movq	72(%rsi), %rdx
	movq	%rdx, 72(%rax)
	movq	80(%rsi), %rdx
	movq	%rdx, 80(%rax)
	movq	88(%rsi), %rdx
	movq	%rdx, 88(%rax)
	movq	96(%rsi), %rdx
	movq	%rdx, 96(%rax)
	movq	104(%rsi), %rdx
	movq	%rdx, 104(%rax)
	movq	112(%rsi), %rdx
	movq	%rdx, 112(%rax)
	movq	120(%rsi), %rdx
	movq	%rdx, 120(%rax)
	movq	128(%rsi), %rdx
	movq	%rdx, 128(%rax)
	movq	136(%rsi), %rdx
	movq	%rdx, 136(%rax)
	movq	144(%rsi), %rdx
	movq	%rdx, 144(%rax)
	movq	152(%rsi), %rdx
	movq	%rdx, 152(%rax)
	movq	160(%rsi), %rdx
	movq	%rdx, 160(%rax)
	movq	168(%rsi), %rdx
	movq	%rdx, 168(%rax)
	movq	176(%rsi), %rdx
	movq	%rdx, 176(%rax)
	movq	184(%rsi), %rdx
	movq	%rdx, 184(%rax)
	movq	192(%rsi), %rdx
	movq	%rdx, 192(%rax)
	movq	200(%rsi), %rdx
	movq	%rdx, 200(%rax)
	movq	208(%rsi), %rdx
	movq	%rdx, 208(%rax)
	movq	216(%rsi), %rdx
	movq	%rdx, 216(%rax)
	movq	224(%rsi), %rdx
	movq	%rdx, 224(%rax)
	movq	232(%rsi), %rdx
	movq	%rdx, 232(%rax)
	movq	240(%rsi), %rdx
	movq	%rdx, 240(%rax)
	movq	248(%rsi), %rdx
	movq	%rdx, 248(%rax)
	movq	256(%rsi), %rdx
	movq	%rdx, 256(%rax)
	movq	264(%rsi), %rdx
	movq	%rdx, 264(%rax)
	movq	272(%rsi), %rdx
	movq	%rdx, 272(%rax)
	movq	280(%rsi), %rdx
	movq	%rdx, 280(%rax)
	movq	288(%rsi), %rdx
	movq	%rdx, 288(%rax)
	movq	296(%rsi), %rdx
	movq	%rdx, 296(%rax)
	movq	304(%rsi), %rdx
	movq	%rdx, 304(%rax)
	movq	312(%rsi), %rdx
	movq	%rdx, 312(%rax)
	movq	320(%rsi), %rdx
	movq	%rdx, 320(%rax)
	movq	328(%rsi), %rdx
	movq	%rdx, 328(%rax)
	movq	336(%rsi), %rdx
	movq	%rdx, 336(%rax)
	movq	344(%rsi), %rdx
	movq	%rdx, 344(%rax)
	movq	352(%rsi), %rdx
	movq	%rdx, 352(%rax)
	movq	360(%rsi), %rdx
	movq	%rdx, 360(%rax)
	movq	368(%rsi), %rdx
	movq	%rdx, 368(%rax)
	movq	376(%rsi), %rdx
	movq	%rdx, 376(%rax)
	movq	384(%rsi), %rdx
	movq	%rdx, 384(%rax)
	movq	392(%rsi), %rdx
	movq	%rdx, 392(%rax)
	movq	400(%rsi), %rdx
	movq	%rdx, 400(%rax)
	movq	408(%rsi), %rdx
	movq	%rdx, 408(%rax)
	movq	416(%rsi), %rdx
	movq	%rdx, 416(%rax)
	movq	424(%rsi), %rdx
	movq	%rdx, 424(%rax)
	movq	432(%rsi), %rdx
	movq	%rdx, 432(%rax)
	movq	440(%rsi), %rdx
	movq	%rdx, 440(%rax)
	movq	448(%rsi), %rdx
	movq	%rdx, 448(%rax)
	movq	456(%rsi), %rdx
	movq	%rdx, 456(%rax)
	movq	464(%rsi), %rdx
	movq	%rdx, 464(%rax)
	movq	472(%rsi), %rdx
	movq	%rdx, 472(%rax)
	movq	480(%rsi), %rdx
	movq	%rdx, 480(%rax)
	movq	488(%rsi), %rdx
	movq	%rdx, 488(%rax)
	movq	496(%rsi), %rdx
	movq	%rdx, 496(%rax)
	movq	504(%rsi), %rdx
	movq	%rdx, 504(%rax)
	movq	512(%rsi), %rdx
	movq	%rdx, 512(%rax)
	movq	520(%rsi), %rdx
	movq	%rdx, 520(%rax)
	movq	528(%rsi), %rdx
	movq	%rdx, 528(%rax)
	movq	536(%rsi), %rdx
	movq	%rdx, 536(%rax)
	leaq	g_lx(%rip), %rax
	pushq	%rax
	leaq	-24(%rbp), %rax
	movq	%rax, %rsi
	popq	%rax
	movq	0(%rsi), %rdx
	movq	%rdx, 0(%rax)
	movq	8(%rsi), %rdx
	movq	%rdx, 8(%rax)
	movq	16(%rsi), %rdx
	movq	%rdx, 16(%rax)
	movzbl	-576(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_329
.Lepi_329:
	leave
	ret
	.size	check_punct_next_is_rparen, .-check_punct_next_is_rparen
	.text
	.type	encode_utf8, @function
encode_utf8:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$48, %rsp
	movq	%rdi, %rax
	movq	%rax, -8(%rbp)
	movq	%rsi, %rax
	movq	%rax, -16(%rbp)
	movl	-16(%rbp), %eax
	pushq	%rax
	movq	$127, %rax
	movq	%rax, %rcx
	popq	%rax
	movl	%eax, %eax
	movl	%ecx, %ecx
	cmpq	%rcx, %rax
	setbe	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L107
	movq	$0, %rax
	movq	%rax, %rcx
	pushq	%rcx
	movq	-8(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	pushq	%rax
	movl	-16(%rbp), %eax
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
	movq	$1, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	jmp	.Lepi_330
.L107:
	movl	-16(%rbp), %eax
	pushq	%rax
	movq	$2047, %rax
	movq	%rax, %rcx
	popq	%rax
	movl	%eax, %eax
	movl	%ecx, %ecx
	cmpq	%rcx, %rax
	setbe	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L108
	movq	$2, %rax
	jmp	.L109
.L108:
	movl	-16(%rbp), %eax
	pushq	%rax
	movq	$65535, %rax
	movq	%rax, %rcx
	popq	%rax
	movl	%eax, %eax
	movl	%ecx, %ecx
	cmpq	%rcx, %rax
	setbe	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L110
	movq	$3, %rax
	jmp	.L111
.L110:
	movq	$4, %rax
.L111:
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
.L109:
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -24(%rbp)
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
	movq	%rax, -32(%rbp)
.L112:
	movslq	-32(%rbp), %rax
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
	je	.L113
	movslq	-32(%rbp), %rax
	movq	%rax, %rcx
	pushq	%rcx
	movq	-8(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	pushq	%rax
	movq	$128, %rax
	pushq	%rax
	movl	-16(%rbp), %eax
	pushq	%rax
	movq	$63, %rax
	movq	%rax, %rcx
	popq	%rax
	movl	%eax, %eax
	movl	%ecx, %ecx
	andq	%rcx, %rax
	movq	%rax, %rdx
	movl	%edx, %edx
	movq	%rdx, %rax
	movq	%rax, %rcx
	popq	%rax
	movl	%eax, %eax
	movl	%ecx, %ecx
	orq	%rcx, %rax
	movq	%rax, %rdx
	movl	%edx, %edx
	movq	%rdx, %rax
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
	leaq	-16(%rbp), %rax
	pushq	%rax
	movl	(%rax), %edx
	pushq	%rdx
	movq	$6, %rax
	movq	%rax, %rcx
	popq	%rax
	movl	%eax, %eax
	shrq	%cl, %rax
	movq	%rax, %rdx
	movl	%edx, %edx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, %edx
	movl	%edx, (%rax)
	movq	%rdx, %rax
.L114:
	leaq	-32(%rbp), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	subq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
	jmp	.L112
.L113:
	movslq	-24(%rbp), %rax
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
	je	.L115
	movq	$192, %rax
	jmp	.L116
.L115:
	movslq	-24(%rbp), %rax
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
	je	.L117
	movq	$224, %rax
	jmp	.L118
.L117:
	movq	$240, %rax
.L118:
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
.L116:
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movl	%edx, %edx
	movq	%rdx, %rax
	movq	%rax, -40(%rbp)
	movq	$0, %rax
	movq	%rax, %rcx
	pushq	%rcx
	movq	-8(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	pushq	%rax
	movl	-40(%rbp), %eax
	pushq	%rax
	movl	-16(%rbp), %eax
	movq	%rax, %rcx
	popq	%rax
	movl	%eax, %eax
	movl	%ecx, %ecx
	orq	%rcx, %rax
	movq	%rax, %rdx
	movl	%edx, %edx
	movq	%rdx, %rax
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
	movslq	-24(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	jmp	.Lepi_330
.Lepi_330:
	leave
	ret
	.size	encode_utf8, .-encode_utf8
	.text
	.type	decode_wstring_token, @function
decode_wstring_token:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$96, %rsp
	movq	%rdi, %rax
	movq	%rax, -8(%rbp)
	movq	%rsi, %rax
	movq	%rax, -16(%rbp)
	movq	%rdx, %rax
	movq	%rax, -24(%rbp)
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	tok_text
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, -32(%rbp)
	movq	-32(%rbp), %rax
	pushq	%rax
	movq	-32(%rbp), %rax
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
	je	.L119
	movq	$1, %rax
	jmp	.L120
.L119:
	movq	$2, %rax
.L120:
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rcx
	popq	%rax
	addq	%rcx, %rax
	movq	%rax, -40(%rbp)
	movq	-32(%rbp), %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	movl	$0, %eax
	call	tok_len
	addq	$8, %rsp
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rcx
	popq	%rax
	addq	%rcx, %rax
	pushq	%rax
	movq	$1, %rax
	movq	%rax, %rcx
	popq	%rax
	subq	%rcx, %rax
	movq	%rax, -48(%rbp)
	movq	$4, %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	movl	$0, %eax
	call	tok_len
	addq	$8, %rsp
	movq	%rax, %rdx
	movslq	%edx, %rdx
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
	imulq	%rcx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	xmalloc
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, -56(%rbp)
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -64(%rbp)
.L121:
	movq	-40(%rbp), %rax
	pushq	%rax
	movq	-48(%rbp), %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setb	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L122
	movq	$1, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -72(%rbp)
	movq	$0, %rax
	movq	%rax, %rdx
	movl	%edx, %edx
	movq	%rdx, %rax
	movq	%rax, -80(%rbp)
	movq	-40(%rbp), %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$92, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L124
	movq	$1, %rax
	movq	%rax, %rcx
	pushq	%rcx
	movq	-40(%rbp), %rax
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
.L124:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L123
	movq	$1, %rax
	movq	%rax, %rcx
	pushq	%rcx
	movq	-40(%rbp), %rax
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
.L123:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, -88(%rbp)
	movq	-40(%rbp), %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$92, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L125
	leaq	-80(%rbp), %rax
	pushq	%rax
	movq	-40(%rbp), %rax
	pushq	%rax
	leaq	-72(%rbp), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	subq	$8, %rsp
	movl	$0, %eax
	call	decode_utf8
	addq	$8, %rsp
	addq	$16, %rsp
	movq	%rax, %rdx
	movl	%edx, %edx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movl	%edx, %edx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	jmp	.L126
.L125:
	movzbl	-88(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L127
	movq	-40(%rbp), %rax
	pushq	%rax
	movq	-48(%rbp), %rax
	pushq	%rax
	leaq	-80(%rbp), %rax
	pushq	%rax
	leaq	-72(%rbp), %rax
	pushq	%rax
	movq	24(%rsp), %rdi
	movq	16(%rsp), %rsi
	movq	8(%rsp), %rdx
	movq	0(%rsp), %rcx
	movl	$0, %eax
	call	decode_universal_character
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
	je	.L130
	movq	-8(%rbp), %rax
	addq	$4, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	addq	$8, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	leaq	.LC12(%rip), %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	diag_error
	addq	$8, %rsp
	addq	$24, %rsp
.L130:
	jmp	.L128
.L127:
	leaq	-80(%rbp), %rax
	pushq	%rax
	movq	-40(%rbp), %rax
	pushq	%rax
	leaq	-72(%rbp), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	subq	$8, %rsp
	movl	$0, %eax
	call	unescape_char
	addq	$8, %rsp
	addq	$16, %rsp
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movl	%edx, %edx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movl	%edx, %edx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
.L128:
.L126:
	movzbl	-16(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L133
	movl	-80(%rbp), %eax
	pushq	%rax
	movq	$65535, %rax
	movq	%rax, %rcx
	popq	%rax
	movl	%eax, %eax
	movl	%ecx, %ecx
	cmpq	%rcx, %rax
	seta	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L133:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L132
	movzbl	-88(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	xorq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L134
	movq	-8(%rbp), %rax
	addq	$4, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	addq	$8, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	leaq	.LC13(%rip), %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	diag_error
	addq	$8, %rsp
	addq	$24, %rsp
	leaq	-80(%rbp), %rax
	pushq	%rax
	movq	$0, %rax
	movq	%rax, %rdx
	movl	%edx, %edx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	jmp	.L135
.L134:
	leaq	-80(%rbp), %rax
	pushq	%rax
	movl	(%rax), %edx
	pushq	%rdx
	movq	$65536, %rax
	movq	%rax, %rcx
	popq	%rax
	movl	%eax, %eax
	movl	%ecx, %ecx
	subq	%rcx, %rax
	movq	%rax, %rdx
	movl	%edx, %edx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, %edx
	movl	%edx, (%rax)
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
	imulq	$4, %rcx, %rcx
	pushq	%rcx
	movq	-56(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	pushq	%rax
	movq	$55296, %rax
	pushq	%rax
	movl	-80(%rbp), %eax
	pushq	%rax
	movq	$10, %rax
	movq	%rax, %rcx
	popq	%rax
	movl	%eax, %eax
	shrq	%cl, %rax
	movq	%rax, %rdx
	movl	%edx, %edx
	movq	%rdx, %rax
	movq	%rax, %rcx
	popq	%rax
	movl	%eax, %eax
	movl	%ecx, %ecx
	orq	%rcx, %rax
	movq	%rax, %rdx
	movl	%edx, %edx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movl	%edx, %edx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	leaq	-80(%rbp), %rax
	pushq	%rax
	movq	$56320, %rax
	pushq	%rax
	movl	-80(%rbp), %eax
	pushq	%rax
	movq	$1023, %rax
	movq	%rax, %rcx
	popq	%rax
	movl	%eax, %eax
	movl	%ecx, %ecx
	andq	%rcx, %rax
	movq	%rax, %rdx
	movl	%edx, %edx
	movq	%rdx, %rax
	movq	%rax, %rcx
	popq	%rax
	movl	%eax, %eax
	movl	%ecx, %ecx
	orq	%rcx, %rax
	movq	%rax, %rdx
	movl	%edx, %edx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movl	%edx, %edx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
.L135:
.L132:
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
	imulq	$4, %rcx, %rcx
	pushq	%rcx
	movq	-56(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	pushq	%rax
	movl	-80(%rbp), %eax
	movq	%rax, %rdx
	movl	%edx, %edx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	leaq	-40(%rbp), %rax
	pushq	%rax
	movq	(%rax), %rdx
	pushq	%rdx
	movslq	-72(%rbp), %rax
	movq	%rax, %rcx
	popq	%rax
	addq	%rcx, %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	jmp	.L121
.L122:
	movslq	-64(%rbp), %rax
	movq	%rax, %rcx
	imulq	$4, %rcx, %rcx
	pushq	%rcx
	movq	-56(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	pushq	%rax
	movq	$0, %rax
	movq	%rax, %rdx
	movl	%edx, %edx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	movq	-24(%rbp), %rax
	pushq	%rax
	movslq	-64(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	movq	-56(%rbp), %rax
	jmp	.Lepi_331
.Lepi_331:
	leave
	ret
	.size	decode_wstring_token, .-decode_wstring_token
	.text
	.type	decode_string_token, @function
decode_string_token:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$96, %rsp
	movq	%rdi, %rax
	movq	%rax, -8(%rbp)
	movq	%rsi, %rax
	movq	%rax, -16(%rbp)
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	tok_text
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, -24(%rbp)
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
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -32(%rbp)
	movslq	-32(%rbp), %rax
	pushq	%rax
	movq	$2, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setl	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L137
	movq	-16(%rbp), %rax
	pushq	%rax
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	leaq	.LC14(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	strdup
	addq	$8, %rsp
	addq	$8, %rsp
	jmp	.Lepi_332
.L137:
	movslq	-32(%rbp), %rax
	pushq	%rax
	movq	$3, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setge	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L141
	movq	$0, %rax
	movq	%rax, %rcx
	pushq	%rcx
	movq	-24(%rbp), %rax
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
.L141:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L140
	movq	$1, %rax
	movq	%rax, %rcx
	pushq	%rcx
	movq	-24(%rbp), %rax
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
.L140:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L138
	leaq	-24(%rbp), %rax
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
	leaq	-32(%rbp), %rax
	pushq	%rax
	movslq	(%rax), %rdx
	pushq	%rdx
	movq	$2, %rax
	movq	%rax, %rcx
	popq	%rax
	subq	%rcx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%rdx, %rax
	jmp	.L139
.L138:
	movq	$0, %rax
	movq	%rax, %rcx
	pushq	%rcx
	movq	-24(%rbp), %rax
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
	jne	.L145
	movq	$0, %rax
	movq	%rax, %rcx
	pushq	%rcx
	movq	-24(%rbp), %rax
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
.L145:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L144
	movq	$0, %rax
	movq	%rax, %rcx
	pushq	%rcx
	movq	-24(%rbp), %rax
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
.L144:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L143
	movq	$1, %rax
	movq	%rax, %rcx
	pushq	%rcx
	movq	-24(%rbp), %rax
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
	jne	.L148
	movq	$1, %rax
	movq	%rax, %rcx
	pushq	%rcx
	movq	-24(%rbp), %rax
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
.L148:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L147
	leaq	-24(%rbp), %rax
	pushq	%rax
	movq	(%rax), %rdx
	pushq	%rdx
	movq	$1, %rax
	movq	%rax, %rcx
	popq	%rax
	addq	%rcx, %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	leaq	-32(%rbp), %rax
	pushq	%rax
	movslq	(%rax), %rdx
	pushq	%rdx
	movq	$1, %rax
	movq	%rax, %rcx
	popq	%rax
	subq	%rcx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%rdx, %rax
.L147:
.L143:
.L139:
	leaq	-24(%rbp), %rax
	movq	%rax, %rcx
	movq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movq	%rdx, (%rax)
	movq	%r8, %rax
	leaq	-32(%rbp), %rax
	pushq	%rax
	movslq	(%rax), %rdx
	pushq	%rdx
	movq	$2, %rax
	movq	%rax, %rcx
	popq	%rax
	subq	%rcx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%rdx, %rax
	movslq	-32(%rbp), %rax
	pushq	%rax
	movq	$2, %rax
	movq	%rax, %rcx
	popq	%rax
	imulq	%rcx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$2, %rax
	movq	%rax, %rcx
	popq	%rax
	addq	%rcx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -40(%rbp)
	movq	-40(%rbp), %rax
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
	movq	-24(%rbp), %rax
	movq	%rax, -64(%rbp)
	movq	-24(%rbp), %rax
	pushq	%rax
	movslq	-32(%rbp), %rax
	movq	%rax, %rcx
	popq	%rax
	addq	%rcx, %rax
	movq	%rax, -72(%rbp)
.L149:
	movq	-64(%rbp), %rax
	pushq	%rax
	movq	-72(%rbp), %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setb	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L150
	movq	-64(%rbp), %rax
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
	je	.L151
	movq	$1, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -80(%rbp)
	movq	$1, %rax
	movq	%rax, %rcx
	pushq	%rcx
	movq	-64(%rbp), %rax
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
	jne	.L155
	movq	$1, %rax
	movq	%rax, %rcx
	pushq	%rcx
	movq	-64(%rbp), %rax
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
.L155:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L153
	movq	$0, %rax
	movq	%rax, %rdx
	movl	%edx, %edx
	movq	%rdx, %rax
	movq	%rax, -88(%rbp)
	movq	-64(%rbp), %rax
	pushq	%rax
	movq	-72(%rbp), %rax
	pushq	%rax
	leaq	-88(%rbp), %rax
	pushq	%rax
	leaq	-80(%rbp), %rax
	pushq	%rax
	movq	24(%rsp), %rdi
	movq	16(%rsp), %rsi
	movq	8(%rsp), %rdx
	movq	0(%rsp), %rcx
	movl	$0, %eax
	call	decode_universal_character
	addq	$32, %rsp
	movq	%rax, %rdx
	testq	%rdx, %rdx
	setne	%dl
	movzbq	%dl, %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L156
	leaq	-56(%rbp), %rax
	pushq	%rax
	movslq	(%rax), %rdx
	pushq	%rdx
	movq	-48(%rbp), %rax
	pushq	%rax
	movslq	-56(%rbp), %rax
	movq	%rax, %rcx
	popq	%rax
	addq	%rcx, %rax
	pushq	%rax
	movl	-88(%rbp), %eax
	movq	%rax, %rdx
	movl	%edx, %edx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	encode_utf8
	addq	$16, %rsp
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rcx
	popq	%rax
	addq	%rcx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%rdx, %rax
	jmp	.L157
.L156:
	movq	-8(%rbp), %rax
	addq	$4, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	addq	$8, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	leaq	.LC12(%rip), %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	diag_error
	addq	$8, %rsp
	addq	$24, %rsp
.L157:
	jmp	.L154
.L153:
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
	pushq	%rcx
	movq	-48(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	pushq	%rax
	movq	-64(%rbp), %rax
	pushq	%rax
	leaq	-80(%rbp), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	subq	$8, %rsp
	movl	$0, %eax
	call	unescape_char
	addq	$8, %rsp
	addq	$16, %rsp
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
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
.L154:
	leaq	-64(%rbp), %rax
	pushq	%rax
	movq	(%rax), %rdx
	pushq	%rdx
	movslq	-80(%rbp), %rax
	movq	%rax, %rcx
	popq	%rax
	addq	%rcx, %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	jmp	.L152
.L151:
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
	pushq	%rcx
	movq	-48(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	pushq	%rax
	movq	-64(%rbp), %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movsbq	%dl, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movb	%dl, (%rax)
	movq	%rdx, %rax
	leaq	-64(%rbp), %rax
	movq	%rax, %rcx
	movq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movq	%rdx, (%rax)
	movq	%r8, %rax
.L152:
	movslq	-56(%rbp), %rax
	pushq	%rax
	movq	$2, %rax
	movq	%rax, %rcx
	popq	%rax
	addq	%rcx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-40(%rbp), %rax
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
	testq	%rax, %rax
	je	.L159
	leaq	-40(%rbp), %rax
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
	leaq	-48(%rbp), %rax
	pushq	%rax
	movq	-48(%rbp), %rax
	pushq	%rax
	movq	-40(%rbp), %rax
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
.L159:
	jmp	.L149
.L150:
	movslq	-56(%rbp), %rax
	movq	%rax, %rcx
	pushq	%rcx
	movq	-48(%rbp), %rax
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
	movq	-16(%rbp), %rax
	pushq	%rax
	movslq	-56(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	movq	-48(%rbp), %rax
	jmp	.Lepi_332
.Lepi_332:
	leave
	ret
	.size	decode_string_token, .-decode_string_token
	.text
	.type	parse_integer_literal, @function
parse_integer_literal:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$160, %rsp
	movq	%rdi, %rax
	movq	%rax, -8(%rbp)
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	tok_text
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, -16(%rbp)
	movq	-8(%rbp), %rax
	addq	$24, %rax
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
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	xmalloc
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, -24(%rbp)
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -32(%rbp)
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -40(%rbp)
.L160:
	movslq	-40(%rbp), %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	addq	$24, %rax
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
	je	.L161
	movslq	-40(%rbp), %rax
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
	testq	%rax, %rax
	je	.L165
	movslq	-40(%rbp), %rax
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
.L165:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L164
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
	pushq	%rcx
	movq	-24(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	pushq	%rax
	movslq	-40(%rbp), %rax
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
.L164:
.L162:
	leaq	-40(%rbp), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
	jmp	.L160
.L161:
	movslq	-32(%rbp), %rax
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
	movq	$0, %rax
	movq	%rax, %rcx
	pushq	%rcx
	movq	-24(%rbp), %rax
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
	je	.L166
	movq	$8, %rax
	jmp	.L167
.L166:
	movq	$10, %rax
.L167:
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -48(%rbp)
	movq	-24(%rbp), %rax
	movq	%rax, -56(%rbp)
	movslq	-48(%rbp), %rax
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
	je	.L169
	movq	$1, %rax
	movq	%rax, %rcx
	pushq	%rcx
	movq	-24(%rbp), %rax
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
	jne	.L172
	movq	$1, %rax
	movq	%rax, %rcx
	pushq	%rcx
	movq	-24(%rbp), %rax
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
.L172:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L170
	leaq	-48(%rbp), %rax
	pushq	%rax
	movq	$16, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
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
	jmp	.L171
.L170:
	movq	$1, %rax
	movq	%rax, %rcx
	pushq	%rcx
	movq	-24(%rbp), %rax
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
	jne	.L175
	movq	$1, %rax
	movq	%rax, %rcx
	pushq	%rcx
	movq	-24(%rbp), %rax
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
.L175:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L173
	leaq	-48(%rbp), %rax
	pushq	%rax
	movq	$2, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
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
	jmp	.L174
.L173:
	movq	$1, %rax
	movq	%rax, %rcx
	pushq	%rcx
	movq	-24(%rbp), %rax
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
	jne	.L178
	movq	$1, %rax
	movq	%rax, %rcx
	pushq	%rcx
	movq	-24(%rbp), %rax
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
.L178:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L177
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
.L177:
.L174:
.L171:
.L169:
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
	movq	%rax, -64(%rbp)
	movq	-56(%rbp), %rax
	pushq	%rax
	leaq	-64(%rbp), %rax
	pushq	%rax
	movslq	-48(%rbp), %rax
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
	movq	%rax, -72(%rbp)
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
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, -80(%rbp)
	movq	-64(%rbp), %rax
	pushq	%rax
	movq	-56(%rbp), %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, -88(%rbp)
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, -96(%rbp)
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -104(%rbp)
	movq	-64(%rbp), %rax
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
	jne	.L181
	movq	-64(%rbp), %rax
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
.L181:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L180
	leaq	-96(%rbp), %rax
	pushq	%rax
	movq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, %rdx
	popq	%rax
	movb	%dl, (%rax)
	movq	%rdx, %rax
	leaq	-64(%rbp), %rax
	movq	%rax, %rcx
	movq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movq	%rdx, (%rax)
	movq	%r8, %rax
.L180:
	movq	$0, %rax
	movq	%rax, %rcx
	pushq	%rcx
	movq	-64(%rbp), %rax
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
	je	.L185
	movq	$1, %rax
	movq	%rax, %rcx
	pushq	%rcx
	movq	-64(%rbp), %rax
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
.L185:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L184
	movq	$0, %rax
	movq	%rax, %rcx
	pushq	%rcx
	movq	-64(%rbp), %rax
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
	je	.L186
	movq	$1, %rax
	movq	%rax, %rcx
	pushq	%rcx
	movq	-64(%rbp), %rax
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
.L186:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L184:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L183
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
	movzbl	-96(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	xorq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L189
	movq	-64(%rbp), %rax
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
	jne	.L190
	movq	-64(%rbp), %rax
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
.L190:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L189:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L188
	leaq	-96(%rbp), %rax
	pushq	%rax
	movq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, %rdx
	popq	%rax
	movb	%dl, (%rax)
	movq	%rdx, %rax
	leaq	-64(%rbp), %rax
	movq	%rax, %rcx
	movq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movq	%rdx, (%rax)
	movq	%r8, %rax
.L188:
	movq	-64(%rbp), %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L194
	movzbl	-88(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L194:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L193
	movzbl	-80(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L193:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L192
	movq	-8(%rbp), %rax
	addq	$4, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	addq	$8, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	leaq	.LC15(%rip), %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	diag_error
	addq	$8, %rsp
	addq	$24, %rsp
.L192:
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -112(%rbp)
	movq	-72(%rbp), %rax
	movq	%rax, -120(%rbp)
.L195:
	movq	-120(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L196
	leaq	-112(%rbp), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
.L197:
	leaq	-120(%rbp), %rax
	pushq	%rax
	movq	(%rax), %rdx
	pushq	%rdx
	movq	$1, %rax
	movq	%rax, %rcx
	popq	%rax
	shrq	%cl, %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	jmp	.L195
.L196:
	movslq	-112(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	xorq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L199
	leaq	-112(%rbp), %rax
	pushq	%rax
	movq	$1, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
.L199:
	movq	-72(%rbp), %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	addq	$4, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	addq	$8, %rax
	movslq	(%rax), %rdx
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
	call	mk_int
	addq	$8, %rsp
	addq	$24, %rsp
	movq	%rax, -128(%rbp)
	movq	-128(%rbp), %rax
	addq	$16, %rax
	pushq	%rax
	movslq	-112(%rbp), %rax
	pushq	%rax
	movzbl	-96(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	xorq	$1, %rax
	movq	%rax, %rcx
	popq	%rax
	addq	%rcx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movzbl	-96(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	addq	$4, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	addq	$8, %rax
	movslq	(%rax), %rdx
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
	call	type_bitint
	addq	$8, %rsp
	addq	$32, %rsp
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	-24(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	free
	addq	$8, %rsp
	addq	$8, %rsp
	movq	-128(%rbp), %rax
	jmp	.Lepi_333
.L183:
	movq	-64(%rbp), %rax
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
	jne	.L202
	movq	-64(%rbp), %rax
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
.L202:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L201
	leaq	-64(%rbp), %rax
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
	movq	%rax, -136(%rbp)
	leaq	-104(%rbp), %rax
	pushq	%rax
	movq	$1, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	movq	-64(%rbp), %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movsbq	-136(%rbp), %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L204
	leaq	-104(%rbp), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
	leaq	-64(%rbp), %rax
	movq	%rax, %rcx
	movq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movq	%rdx, (%rax)
	movq	%r8, %rax
.L204:
.L201:
	movzbl	-96(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	xorq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L207
	movq	-64(%rbp), %rax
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
	jne	.L208
	movq	-64(%rbp), %rax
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
.L208:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L207:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L206
	leaq	-96(%rbp), %rax
	pushq	%rax
	movq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, %rdx
	popq	%rax
	movb	%dl, (%rax)
	movq	%rdx, %rax
	leaq	-64(%rbp), %rax
	movq	%rax, %rcx
	movq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movq	%rdx, (%rax)
	movq	%r8, %rax
.L206:
	movq	-64(%rbp), %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L212
	movzbl	-88(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L212:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L211
	movzbl	-80(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L211:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L210
	movq	-8(%rbp), %rax
	addq	$4, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	addq	$8, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	leaq	.LC16(%rip), %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	diag_error
	addq	$8, %rsp
	addq	$24, %rsp
.L210:
	movslq	-104(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	xorq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L216
	movzbl	-96(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	xorq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L216:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L215
	movq	-72(%rbp), %rax
	pushq	%rax
	movq	$2147483647, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setbe	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L215:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L213
	leaq	-144(%rbp), %rax
	pushq	%rax
	movq	$6, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	jmp	.L214
.L213:
	movslq	-104(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	xorq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L220
	movzbl	-96(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L221
	movslq	-48(%rbp), %rax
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
.L221:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L220:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L219
	movq	-72(%rbp), %rax
	pushq	%rax
	movq	$4294967295, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setbe	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L219:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L217
	leaq	-144(%rbp), %rax
	pushq	%rax
	movq	$7, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	jmp	.L218
.L217:
	movzbl	-96(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	xorq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L224
	movq	-72(%rbp), %rax
	pushq	%rax
	movq	$9223372036854775807, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setbe	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L224:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L222
	leaq	-144(%rbp), %rax
	pushq	%rax
	movslq	-104(%rbp), %rax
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
	je	.L225
	movq	$12, %rax
	jmp	.L226
.L225:
	movq	$10, %rax
.L226:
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
	jmp	.L223
.L222:
	movzbl	-96(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L229
	movslq	-48(%rbp), %rax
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
.L229:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L227
	leaq	-144(%rbp), %rax
	pushq	%rax
	movslq	-104(%rbp), %rax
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
	je	.L230
	movq	$13, %rax
	jmp	.L231
.L230:
	movq	$11, %rax
.L231:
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
	jmp	.L228
.L227:
	movq	-8(%rbp), %rax
	addq	$4, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	addq	$8, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	leaq	.LC17(%rip), %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	diag_error
	addq	$8, %rsp
	addq	$24, %rsp
	leaq	-144(%rbp), %rax
	pushq	%rax
	movq	$12, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
.L228:
.L223:
.L218:
.L214:
	movq	-24(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	free
	addq	$8, %rsp
	addq	$8, %rsp
	movq	-72(%rbp), %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	addq	$4, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	addq	$8, %rax
	movslq	(%rax), %rdx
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
	call	mk_int
	addq	$8, %rsp
	addq	$24, %rsp
	movq	%rax, -152(%rbp)
	movq	-152(%rbp), %rax
	addq	$16, %rax
	pushq	%rax
	movslq	-144(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	movl	$0, %eax
	call	type_make
	addq	$8, %rsp
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	-152(%rbp), %rax
	jmp	.Lepi_333
.Lepi_333:
	leave
	ret
	.size	parse_integer_literal, .-parse_integer_literal
	.text
	.type	eval_float_token, @function
eval_float_token:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$112, %rsp
	movq	%rdi, %rax
	movq	%rax, -8(%rbp)
	movq	%rsi, %rax
	movq	%rax, -16(%rbp)
	movq	%rdx, %rax
	movq	%rax, -24(%rbp)
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	tok_text
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, -32(%rbp)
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
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -40(%rbp)
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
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
	movslq	-40(%rbp), %rax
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
	je	.L234
	movslq	-40(%rbp), %rax
	pushq	%rax
	movq	$1, %rax
	movq	%rax, %rcx
	popq	%rax
	subq	%rcx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rcx
	pushq	%rcx
	movq	-32(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$105, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L235
	movslq	-40(%rbp), %rax
	pushq	%rax
	movq	$1, %rax
	movq	%rax, %rcx
	popq	%rax
	subq	%rcx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rcx
	pushq	%rcx
	movq	-32(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$73, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L235:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L234:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L233
	leaq	-48(%rbp), %rax
	pushq	%rax
	movq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, %rdx
	popq	%rax
	movb	%dl, (%rax)
	movq	%rdx, %rax
	leaq	-40(%rbp), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	subq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
.L233:
	movslq	-40(%rbp), %rax
	pushq	%rax
	movq	$3, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setge	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L240
	movslq	-40(%rbp), %rax
	pushq	%rax
	movq	$3, %rax
	movq	%rax, %rcx
	popq	%rax
	subq	%rcx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rcx
	pushq	%rcx
	movq	-32(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$102, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L241
	movslq	-40(%rbp), %rax
	pushq	%rax
	movq	$3, %rax
	movq	%rax, %rcx
	popq	%rax
	subq	%rcx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rcx
	pushq	%rcx
	movq	-32(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$70, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L241:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L240:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L239
	movslq	-40(%rbp), %rax
	pushq	%rax
	movq	$2, %rax
	movq	%rax, %rcx
	popq	%rax
	subq	%rcx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rcx
	pushq	%rcx
	movq	-32(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$49, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L239:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L238
	movslq	-40(%rbp), %rax
	pushq	%rax
	movq	$1, %rax
	movq	%rax, %rcx
	popq	%rax
	subq	%rcx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rcx
	pushq	%rcx
	movq	-32(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$54, %rax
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
	leaq	-40(%rbp), %rax
	pushq	%rax
	movslq	(%rax), %rdx
	pushq	%rdx
	movq	$3, %rax
	movq	%rax, %rcx
	popq	%rax
	subq	%rcx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%rdx, %rax
.L237:
	movslq	-40(%rbp), %rax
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
	je	.L244
	movslq	-40(%rbp), %rax
	pushq	%rax
	movq	$1, %rax
	movq	%rax, %rcx
	popq	%rax
	subq	%rcx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rcx
	pushq	%rcx
	movq	-32(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$102, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L245
	movslq	-40(%rbp), %rax
	pushq	%rax
	movq	$1, %rax
	movq	%rax, %rcx
	popq	%rax
	subq	%rcx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rcx
	pushq	%rcx
	movq	-32(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$70, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L245:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L244:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L242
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
	leaq	-40(%rbp), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	subq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
	jmp	.L243
.L242:
	movslq	-40(%rbp), %rax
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
	je	.L248
	movslq	-40(%rbp), %rax
	pushq	%rax
	movq	$1, %rax
	movq	%rax, %rcx
	popq	%rax
	subq	%rcx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rcx
	pushq	%rcx
	movq	-32(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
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
	jne	.L249
	movslq	-40(%rbp), %rax
	pushq	%rax
	movq	$1, %rax
	movq	%rax, %rcx
	popq	%rax
	subq	%rcx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rcx
	pushq	%rcx
	movq	-32(%rbp), %rax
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
.L249:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L248:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L247
	leaq	-40(%rbp), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	subq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
.L247:
.L243:
	movzbl	-48(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	xorq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L254
	movzbl	-56(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L254:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L253
	movslq	-40(%rbp), %rax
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
.L253:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L252
	movslq	-40(%rbp), %rax
	pushq	%rax
	movq	$1, %rax
	movq	%rax, %rcx
	popq	%rax
	subq	%rcx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rcx
	pushq	%rcx
	movq	-32(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$105, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L255
	movslq	-40(%rbp), %rax
	pushq	%rax
	movq	$1, %rax
	movq	%rax, %rcx
	popq	%rax
	subq	%rcx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rcx
	pushq	%rcx
	movq	-32(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$73, %rax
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
.L252:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L251
	leaq	-40(%rbp), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	subq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
.L251:
	movslq	-40(%rbp), %rax
	pushq	%rax
	movq	$1, %rax
	movq	%rax, %rcx
	popq	%rax
	addq	%rcx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	xmalloc
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, -72(%rbp)
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -80(%rbp)
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -88(%rbp)
.L256:
	movslq	-88(%rbp), %rax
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
	je	.L257
	movslq	-88(%rbp), %rax
	movq	%rax, %rcx
	pushq	%rcx
	movq	-32(%rbp), %rax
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
	je	.L261
	movslq	-88(%rbp), %rax
	movq	%rax, %rcx
	pushq	%rcx
	movq	-32(%rbp), %rax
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
.L261:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L260
	leaq	-80(%rbp), %rax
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
	movq	-72(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	pushq	%rax
	movslq	-88(%rbp), %rax
	movq	%rax, %rcx
	pushq	%rcx
	movq	-32(%rbp), %rax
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
.L260:
.L258:
	leaq	-88(%rbp), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
	jmp	.L256
.L257:
	movslq	-80(%rbp), %rax
	movq	%rax, %rcx
	pushq	%rcx
	movq	-72(%rbp), %rax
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
	movq	%rax, -96(%rbp)
	movq	-16(%rbp), %rax
	pushq	%rax
	movzbl	-56(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, %rdx
	popq	%rax
	movb	%dl, (%rax)
	movq	%rdx, %rax
	movq	-24(%rbp), %rax
	pushq	%rax
	movzbl	-64(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, %rdx
	popq	%rax
	movb	%dl, (%rax)
	movq	%rdx, %rax
	movzbl	-56(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L264
	movzbl	-64(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L264:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L262
	movq	-72(%rbp), %rax
	pushq	%rax
	leaq	-96(%rbp), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	strtof
	addq	$16, %rsp
	cvtss2sd	%xmm0, %xmm0
	cvtsd2ss	%xmm0, %xmm0
	cvtss2sd	%xmm0, %xmm0
	jmp	.L263
.L262:
	movq	-72(%rbp), %rax
	pushq	%rax
	leaq	-96(%rbp), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	strtod
	addq	$16, %rsp
.L263:
	leaq	-104(%rbp), %rax
	movsd	%xmm0, (%rax)
	movslq	-80(%rbp), %rax
	pushq	%rax
	movq	$2, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setge	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L266
	movq	$0, %rax
	movq	%rax, %rcx
	pushq	%rcx
	movq	-72(%rbp), %rax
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
.L266:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L265
	movq	$1, %rax
	movq	%rax, %rcx
	pushq	%rcx
	movq	-72(%rbp), %rax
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
	jne	.L267
	movq	$1, %rax
	movq	%rax, %rcx
	pushq	%rcx
	movq	-72(%rbp), %rax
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
.L267:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L265:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, -112(%rbp)
	movq	-96(%rbp), %rax
	pushq	%rax
	movq	-72(%rbp), %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L271
	movq	-96(%rbp), %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L271:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L270
	movzbl	-112(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L273
	movq	-72(%rbp), %rax
	pushq	%rax
	movq	$112, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	strchr
	addq	$16, %rsp
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	xorq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L273:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L272
	movq	-72(%rbp), %rax
	pushq	%rax
	movq	$80, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	strchr
	addq	$16, %rsp
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	xorq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L272:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L270:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L269
	movq	-8(%rbp), %rax
	addq	$4, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	addq	$8, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	leaq	.LC18(%rip), %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	diag_error
	addq	$8, %rsp
	addq	$24, %rsp
.L269:
	movq	-72(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	free
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	-104(%rbp), %rax
	movsd	(%rax), %xmm0
	jmp	.Lepi_334
.Lepi_334:
	leave
	ret
	.size	eval_float_token, .-eval_float_token
	.text
	.type	is_array_type, @function
is_array_type:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$16, %rsp
	movq	%rdi, %rax
	movq	%rax, -8(%rbp)
	movq	-8(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L274
	movq	-8(%rbp), %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$20, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L274:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_335
.Lepi_335:
	leave
	ret
	.size	is_array_type, .-is_array_type
	.text
	.type	field_align, @function
field_align:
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
	je	.L276
	movq	$1, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	jmp	.Lepi_336
.L276:
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	is_array_type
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
	je	.L278
	movq	-8(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	field_align
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	jmp	.Lepi_336
.L278:
	movq	-8(%rbp), %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movabsq	$1, %rdx
	cmpq	%rdx, %rax
	je	.L280
	movabsq	$2, %rdx
	cmpq	%rdx, %rax
	je	.L281
	movabsq	$3, %rdx
	cmpq	%rdx, %rax
	je	.L282
	movabsq	$5, %rdx
	cmpq	%rdx, %rax
	je	.L283
	movabsq	$4, %rdx
	cmpq	%rdx, %rax
	je	.L284
	movabsq	$8, %rdx
	cmpq	%rdx, %rax
	je	.L285
	movabsq	$9, %rdx
	cmpq	%rdx, %rax
	je	.L286
	movabsq	$6, %rdx
	cmpq	%rdx, %rax
	je	.L287
	movabsq	$7, %rdx
	cmpq	%rdx, %rax
	je	.L288
	movabsq	$23, %rdx
	cmpq	%rdx, %rax
	je	.L289
	movabsq	$26, %rdx
	cmpq	%rdx, %rax
	je	.L290
	movabsq	$10, %rdx
	cmpq	%rdx, %rax
	je	.L291
	movabsq	$11, %rdx
	cmpq	%rdx, %rax
	je	.L292
	movabsq	$12, %rdx
	cmpq	%rdx, %rax
	je	.L293
	movabsq	$13, %rdx
	cmpq	%rdx, %rax
	je	.L294
	movabsq	$16, %rdx
	cmpq	%rdx, %rax
	je	.L295
	movabsq	$19, %rdx
	cmpq	%rdx, %rax
	je	.L296
	movabsq	$14, %rdx
	cmpq	%rdx, %rax
	je	.L297
	movabsq	$15, %rdx
	cmpq	%rdx, %rax
	je	.L298
	movabsq	$17, %rdx
	cmpq	%rdx, %rax
	je	.L299
	movabsq	$18, %rdx
	cmpq	%rdx, %rax
	je	.L300
	movabsq	$21, %rdx
	cmpq	%rdx, %rax
	je	.L301
	movabsq	$22, %rdx
	cmpq	%rdx, %rax
	je	.L302
	jmp	.L303
.L280:
	movq	$1, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	jmp	.Lepi_336
.L281:
.L282:
.L283:
.L284:
	movq	$1, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	jmp	.Lepi_336
.L285:
.L286:
	movq	$2, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	jmp	.Lepi_336
.L287:
.L288:
	movq	$4, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	jmp	.Lepi_336
.L289:
	movq	-8(%rbp), %rax
	addq	$4, %rax
	movslq	(%rax), %rdx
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
	testq	%rax, %rax
	je	.L304
	movq	-8(%rbp), %rax
	addq	$4, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	jmp	.L305
.L304:
	movq	$4, %rax
.L305:
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	jmp	.Lepi_336
.L290:
	movq	-8(%rbp), %rax
	addq	$4, %rax
	movslq	(%rax), %rdx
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
	testq	%rax, %rax
	je	.L306
	movq	-8(%rbp), %rax
	addq	$4, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	jmp	.L307
.L306:
	movq	$4, %rax
.L307:
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	jmp	.Lepi_336
.L291:
.L292:
.L293:
.L294:
.L295:
.L296:
	movq	$8, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	jmp	.Lepi_336
.L297:
	movq	$4, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	jmp	.Lepi_336
.L298:
	movq	$2, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	jmp	.Lepi_336
.L299:
	movq	$16, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	jmp	.Lepi_336
.L300:
	movq	-8(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L308
	movq	-8(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	field_align
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	jmp	.L309
.L308:
	movq	$8, %rax
.L309:
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	jmp	.Lepi_336
.L301:
.L302:
	movq	-8(%rbp), %rax
	addq	$40, %rax
	movslq	(%rax), %rdx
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
	je	.L312
	movq	$0, %rax
	movq	%rax, %rcx
	pushq	%rcx
	movq	-8(%rbp), %rax
	addq	$44, %rax
	popq	%rcx
	addq	%rcx, %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L312:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L311
	leaq	-16(%rbp), %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	addq	$44, %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	subq	$8, %rsp
	movl	$0, %eax
	call	type_def_index
	addq	$8, %rsp
	addq	$16, %rsp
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
.L311:
	movslq	-16(%rbp), %rax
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
	je	.L315
	movslq	-16(%rbp), %rax
	pushq	%rax
	leaq	g_program(%rip), %rax
	addq	$56, %rax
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
.L315:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L314
	movslq	-16(%rbp), %rax
	movq	%rax, %rcx
	imulq	$64, %rcx, %rcx
	pushq	%rcx
	leaq	g_program(%rip), %rax
	addq	$48, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	popq	%rcx
	addq	%rcx, %rax
	addq	$44, %rax
	movslq	(%rax), %rdx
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
	testq	%rax, %rax
	je	.L316
	movslq	-16(%rbp), %rax
	movq	%rax, %rcx
	imulq	$64, %rcx, %rcx
	pushq	%rcx
	leaq	g_program(%rip), %rax
	addq	$48, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	popq	%rcx
	addq	%rcx, %rax
	addq	$44, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	jmp	.L317
.L316:
	movq	$4, %rax
.L317:
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	jmp	.Lepi_336
.L314:
	movq	$4, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	jmp	.Lepi_336
.L303:
	movq	$8, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	jmp	.Lepi_336
.L279:
.Lepi_336:
	leave
	ret
	.size	field_align, .-field_align
	.text
	.type	field_size, @function
field_size:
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
	je	.L319
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	jmp	.Lepi_337
.L319:
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	is_array_type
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
	je	.L321
	movq	-8(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	field_size
	addq	$8, %rsp
	addq	$8, %rsp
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
	setle	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L323
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	jmp	.Lepi_337
.L323:
	movslq	-16(%rbp), %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	addq	$32, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rcx
	popq	%rax
	imulq	%rcx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	jmp	.Lepi_337
.L321:
	movq	-8(%rbp), %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movabsq	$1, %rdx
	cmpq	%rdx, %rax
	je	.L325
	movabsq	$2, %rdx
	cmpq	%rdx, %rax
	je	.L326
	movabsq	$3, %rdx
	cmpq	%rdx, %rax
	je	.L327
	movabsq	$5, %rdx
	cmpq	%rdx, %rax
	je	.L328
	movabsq	$4, %rdx
	cmpq	%rdx, %rax
	je	.L329
	movabsq	$8, %rdx
	cmpq	%rdx, %rax
	je	.L330
	movabsq	$9, %rdx
	cmpq	%rdx, %rax
	je	.L331
	movabsq	$6, %rdx
	cmpq	%rdx, %rax
	je	.L332
	movabsq	$7, %rdx
	cmpq	%rdx, %rax
	je	.L333
	movabsq	$23, %rdx
	cmpq	%rdx, %rax
	je	.L334
	movabsq	$26, %rdx
	cmpq	%rdx, %rax
	je	.L335
	movabsq	$10, %rdx
	cmpq	%rdx, %rax
	je	.L336
	movabsq	$11, %rdx
	cmpq	%rdx, %rax
	je	.L337
	movabsq	$12, %rdx
	cmpq	%rdx, %rax
	je	.L338
	movabsq	$13, %rdx
	cmpq	%rdx, %rax
	je	.L339
	movabsq	$14, %rdx
	cmpq	%rdx, %rax
	je	.L340
	movabsq	$15, %rdx
	cmpq	%rdx, %rax
	je	.L341
	movabsq	$16, %rdx
	cmpq	%rdx, %rax
	je	.L342
	movabsq	$17, %rdx
	cmpq	%rdx, %rax
	je	.L343
	movabsq	$18, %rdx
	cmpq	%rdx, %rax
	je	.L344
	movabsq	$19, %rdx
	cmpq	%rdx, %rax
	je	.L345
	movabsq	$21, %rdx
	cmpq	%rdx, %rax
	je	.L346
	movabsq	$22, %rdx
	cmpq	%rdx, %rax
	je	.L347
	movabsq	$24, %rdx
	cmpq	%rdx, %rax
	je	.L348
	jmp	.L349
.L325:
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	jmp	.Lepi_337
.L326:
.L327:
.L328:
.L329:
	movq	$1, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	jmp	.Lepi_337
.L330:
.L331:
	movq	$2, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	jmp	.Lepi_337
.L332:
.L333:
	movq	$4, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	jmp	.Lepi_337
.L334:
	movq	-8(%rbp), %rax
	addq	$4, %rax
	movslq	(%rax), %rdx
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
	testq	%rax, %rax
	je	.L350
	movq	-8(%rbp), %rax
	addq	$4, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	jmp	.L351
.L350:
	movq	$4, %rax
.L351:
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	jmp	.Lepi_337
.L335:
	movq	-8(%rbp), %rax
	addq	$4, %rax
	movslq	(%rax), %rdx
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
	testq	%rax, %rax
	je	.L352
	movq	-8(%rbp), %rax
	addq	$4, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	jmp	.L353
.L352:
	movq	$4, %rax
.L353:
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	jmp	.Lepi_337
.L336:
.L337:
.L338:
.L339:
	movq	$8, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	jmp	.Lepi_337
.L340:
	movq	$4, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	jmp	.Lepi_337
.L341:
	movq	$2, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	jmp	.Lepi_337
.L342:
	movq	$8, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	jmp	.Lepi_337
.L343:
	movq	$16, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	jmp	.Lepi_337
.L344:
	movq	-8(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L354
	movq	$2, %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	movl	$0, %eax
	call	field_size
	addq	$8, %rsp
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rcx
	popq	%rax
	imulq	%rcx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	jmp	.L355
.L354:
	movq	$16, %rax
.L355:
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	jmp	.Lepi_337
.L345:
	movq	$8, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	jmp	.Lepi_337
.L346:
.L347:
	movq	-8(%rbp), %rax
	addq	$40, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -24(%rbp)
	movslq	-24(%rbp), %rax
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
	je	.L358
	movq	$0, %rax
	movq	%rax, %rcx
	pushq	%rcx
	movq	-8(%rbp), %rax
	addq	$44, %rax
	popq	%rcx
	addq	%rcx, %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L358:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L357
	leaq	-24(%rbp), %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	addq	$44, %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	subq	$8, %rsp
	movl	$0, %eax
	call	type_def_index
	addq	$8, %rsp
	addq	$16, %rsp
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
.L357:
	movslq	-24(%rbp), %rax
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
	je	.L361
	movslq	-24(%rbp), %rax
	pushq	%rax
	leaq	g_program(%rip), %rax
	addq	$56, %rax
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
.L361:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L360
	movslq	-24(%rbp), %rax
	movq	%rax, %rcx
	imulq	$64, %rcx, %rcx
	pushq	%rcx
	leaq	g_program(%rip), %rax
	addq	$48, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	popq	%rcx
	addq	%rcx, %rax
	addq	$40, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	jmp	.Lepi_337
.L360:
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	jmp	.Lepi_337
.L348:
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	jmp	.Lepi_337
.L349:
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	jmp	.Lepi_337
.L324:
.Lepi_337:
	leave
	ret
	.size	field_size, .-field_size
	.text
	.globl	object_type_alignment
	.type	object_type_alignment, @function
object_type_alignment:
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
	jne	.L364
	movq	-8(%rbp), %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$25, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L364:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L363
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	jmp	.Lepi_338
.L363:
	movq	-8(%rbp), %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$20, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L366
	movq	-8(%rbp), %rax
	addq	$32, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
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
	je	.L369
	movq	-8(%rbp), %rax
	addq	$304, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	xorq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L369:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L368
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	jmp	.Lepi_338
.L368:
	movq	-8(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	object_type_alignment
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	jmp	.Lepi_338
.L366:
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	field_size
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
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
	je	.L371
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	jmp	.Lepi_338
.L371:
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	field_align
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	jmp	.Lepi_338
.Lepi_338:
	leave
	ret
	.size	object_type_alignment, .-object_type_alignment
	.text
	.type	compute_struct_layout, @function
compute_struct_layout:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$144, %rsp
	movq	%rdi, %rax
	movq	%rax, -8(%rbp)
	movq	-8(%rbp), %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$22, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L373
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -16(%rbp)
	movq	$1, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -24(%rbp)
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -32(%rbp)
.L374:
	movslq	-32(%rbp), %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	addq	$24, %rax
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
	je	.L375
	movslq	-32(%rbp), %rax
	movq	%rax, %rcx
	imulq	$40, %rcx, %rcx
	pushq	%rcx
	movq	-8(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	popq	%rcx
	addq	%rcx, %rax
	addq	$8, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, -40(%rbp)
	movq	-40(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	field_align
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -48(%rbp)
	movslq	-32(%rbp), %rax
	movq	%rax, %rcx
	imulq	$40, %rcx, %rcx
	pushq	%rcx
	movq	-8(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	popq	%rcx
	addq	%rcx, %rax
	addq	$36, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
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
	je	.L378
	leaq	-48(%rbp), %rax
	pushq	%rax
	movslq	-32(%rbp), %rax
	movq	%rax, %rcx
	imulq	$40, %rcx, %rcx
	pushq	%rcx
	movq	-8(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	popq	%rcx
	addq	%rcx, %rax
	addq	$36, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
.L378:
	movq	-40(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	field_size
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -56(%rbp)
	movslq	-32(%rbp), %rax
	movq	%rax, %rcx
	imulq	$40, %rcx, %rcx
	pushq	%rcx
	movq	-8(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	popq	%rcx
	addq	%rcx, %rax
	addq	$16, %rax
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
	imulq	$40, %rcx, %rcx
	pushq	%rcx
	movq	-8(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	popq	%rcx
	addq	%rcx, %rax
	addq	$20, %rax
	pushq	%rax
	movslq	-56(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	movslq	-32(%rbp), %rax
	movq	%rax, %rcx
	imulq	$40, %rcx, %rcx
	pushq	%rcx
	movq	-8(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	popq	%rcx
	addq	%rcx, %rax
	addq	$32, %rax
	pushq	%rax
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	movslq	-56(%rbp), %rax
	pushq	%rax
	movslq	-16(%rbp), %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setg	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L380
	leaq	-16(%rbp), %rax
	pushq	%rax
	movslq	-56(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
.L380:
	movslq	-48(%rbp), %rax
	pushq	%rax
	movslq	-24(%rbp), %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setg	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L382
	leaq	-24(%rbp), %rax
	pushq	%rax
	movslq	-48(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
.L382:
.L376:
	leaq	-32(%rbp), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
	jmp	.L374
.L375:
	movq	-8(%rbp), %rax
	addq	$40, %rax
	pushq	%rax
	movslq	-16(%rbp), %rax
	pushq	%rax
	movslq	-24(%rbp), %rax
	movq	%rax, %rcx
	popq	%rax
	addq	%rcx, %rax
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
	notq	%rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rcx
	popq	%rax
	andq	%rcx, %rax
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
	addq	$44, %rax
	pushq	%rax
	movslq	-24(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	jmp	.Lepi_339
.L373:
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -64(%rbp)
	movq	$1, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -72(%rbp)
	movq	$1, %rax
	negq	%rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -80(%rbp)
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -88(%rbp)
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -96(%rbp)
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -104(%rbp)
.L383:
	movslq	-104(%rbp), %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	addq	$24, %rax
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
	je	.L384
	movslq	-104(%rbp), %rax
	movq	%rax, %rcx
	imulq	$40, %rcx, %rcx
	pushq	%rcx
	movq	-8(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	popq	%rcx
	addq	%rcx, %rax
	addq	$8, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, -112(%rbp)
	movslq	-104(%rbp), %rax
	movq	%rax, %rcx
	imulq	$40, %rcx, %rcx
	pushq	%rcx
	movq	-8(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	popq	%rcx
	addq	%rcx, %rax
	addq	$28, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -120(%rbp)
	movq	-112(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	field_align
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -128(%rbp)
	movslq	-104(%rbp), %rax
	movq	%rax, %rcx
	imulq	$40, %rcx, %rcx
	pushq	%rcx
	movq	-8(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	popq	%rcx
	addq	%rcx, %rax
	addq	$36, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movslq	-128(%rbp), %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setg	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L387
	leaq	-128(%rbp), %rax
	pushq	%rax
	movslq	-104(%rbp), %rax
	movq	%rax, %rcx
	imulq	$40, %rcx, %rcx
	pushq	%rcx
	movq	-8(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	popq	%rcx
	addq	%rcx, %rax
	addq	$36, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
.L387:
	movq	-112(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	field_size
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -136(%rbp)
	movslq	-128(%rbp), %rax
	pushq	%rax
	movq	$1, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setl	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L389
	leaq	-128(%rbp), %rax
	pushq	%rax
	movq	$1, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
.L389:
	movslq	-120(%rbp), %rax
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
	je	.L392
	movslq	-136(%rbp), %rax
	pushq	%rax
	movq	$1, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setl	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L392:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L391
	leaq	-136(%rbp), %rax
	pushq	%rax
	movq	$1, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
.L391:
	movslq	-128(%rbp), %rax
	pushq	%rax
	movslq	-72(%rbp), %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setg	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L394
	leaq	-72(%rbp), %rax
	pushq	%rax
	movslq	-128(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
.L394:
	movslq	-120(%rbp), %rax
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
	je	.L399
	movslq	-104(%rbp), %rax
	movq	%rax, %rcx
	imulq	$40, %rcx, %rcx
	pushq	%rcx
	movq	-8(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	popq	%rcx
	addq	%rcx, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L399:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L398
	movq	$0, %rax
	movq	%rax, %rcx
	pushq	%rcx
	movslq	-104(%rbp), %rax
	movq	%rax, %rcx
	imulq	$40, %rcx, %rcx
	pushq	%rcx
	movq	-8(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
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
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L398:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L397
	movq	-112(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L400
	movq	-112(%rbp), %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$21, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L401
	movq	-112(%rbp), %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$22, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L401:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L400:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	xorq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L397:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L396
	movslq	-80(%rbp), %rax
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
	je	.L402
	leaq	-80(%rbp), %rax
	pushq	%rax
	movq	$1, %rax
	negq	%rax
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
	leaq	-64(%rbp), %rax
	pushq	%rax
	movslq	-88(%rbp), %rax
	pushq	%rax
	movslq	-96(%rbp), %rax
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
	jmp	.L403
.L402:
	leaq	-64(%rbp), %rax
	pushq	%rax
	movslq	-64(%rbp), %rax
	pushq	%rax
	movslq	-128(%rbp), %rax
	movq	%rax, %rcx
	popq	%rax
	addq	%rcx, %rax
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
	pushq	%rax
	movslq	-128(%rbp), %rax
	pushq	%rax
	movq	$1, %rax
	movq	%rax, %rcx
	popq	%rax
	subq	%rcx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	notq	%rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rcx
	popq	%rax
	andq	%rcx, %rax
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
.L403:
	movslq	-104(%rbp), %rax
	movq	%rax, %rcx
	imulq	$40, %rcx, %rcx
	pushq	%rcx
	movq	-8(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	popq	%rcx
	addq	%rcx, %rax
	addq	$16, %rax
	pushq	%rax
	movslq	-64(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	movslq	-104(%rbp), %rax
	movq	%rax, %rcx
	imulq	$40, %rcx, %rcx
	pushq	%rcx
	movq	-8(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	popq	%rcx
	addq	%rcx, %rax
	addq	$20, %rax
	pushq	%rax
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	jmp	.L385
.L396:
	movslq	-120(%rbp), %rax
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
	je	.L405
	movslq	-80(%rbp), %rax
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
	jne	.L408
	movslq	-80(%rbp), %rax
	pushq	%rax
	movslq	-120(%rbp), %rax
	movq	%rax, %rcx
	popq	%rax
	addq	%rcx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movslq	-96(%rbp), %rax
	pushq	%rax
	movq	$8, %rax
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
.L408:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L407
	leaq	-88(%rbp), %rax
	pushq	%rax
	movslq	-64(%rbp), %rax
	pushq	%rax
	movslq	-128(%rbp), %rax
	movq	%rax, %rcx
	popq	%rax
	addq	%rcx, %rax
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
	pushq	%rax
	movslq	-128(%rbp), %rax
	pushq	%rax
	movq	$1, %rax
	movq	%rax, %rcx
	popq	%rax
	subq	%rcx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	notq	%rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rcx
	popq	%rax
	andq	%rcx, %rax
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
	leaq	-96(%rbp), %rax
	pushq	%rax
	movslq	-136(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	leaq	-80(%rbp), %rax
	pushq	%rax
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	leaq	-64(%rbp), %rax
	pushq	%rax
	movslq	-88(%rbp), %rax
	pushq	%rax
	movslq	-136(%rbp), %rax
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
.L407:
	movslq	-104(%rbp), %rax
	movq	%rax, %rcx
	imulq	$40, %rcx, %rcx
	pushq	%rcx
	movq	-8(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	popq	%rcx
	addq	%rcx, %rax
	addq	$16, %rax
	pushq	%rax
	movslq	-88(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	movslq	-104(%rbp), %rax
	movq	%rax, %rcx
	imulq	$40, %rcx, %rcx
	pushq	%rcx
	movq	-8(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	popq	%rcx
	addq	%rcx, %rax
	addq	$20, %rax
	pushq	%rax
	movslq	-96(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	movslq	-104(%rbp), %rax
	movq	%rax, %rcx
	imulq	$40, %rcx, %rcx
	pushq	%rcx
	movq	-8(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	popq	%rcx
	addq	%rcx, %rax
	addq	$32, %rax
	pushq	%rax
	movslq	-80(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	leaq	-80(%rbp), %rax
	pushq	%rax
	movslq	(%rax), %rdx
	pushq	%rdx
	movslq	-120(%rbp), %rax
	movq	%rax, %rcx
	popq	%rax
	addq	%rcx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%rdx, %rax
	jmp	.L385
.L405:
	leaq	-80(%rbp), %rax
	pushq	%rax
	movq	$1, %rax
	negq	%rax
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
	leaq	-64(%rbp), %rax
	pushq	%rax
	movslq	-64(%rbp), %rax
	pushq	%rax
	movslq	-128(%rbp), %rax
	movq	%rax, %rcx
	popq	%rax
	addq	%rcx, %rax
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
	pushq	%rax
	movslq	-128(%rbp), %rax
	pushq	%rax
	movq	$1, %rax
	movq	%rax, %rcx
	popq	%rax
	subq	%rcx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	notq	%rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rcx
	popq	%rax
	andq	%rcx, %rax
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
	movslq	-104(%rbp), %rax
	movq	%rax, %rcx
	imulq	$40, %rcx, %rcx
	pushq	%rcx
	movq	-8(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	popq	%rcx
	addq	%rcx, %rax
	addq	$16, %rax
	pushq	%rax
	movslq	-64(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	movslq	-104(%rbp), %rax
	movq	%rax, %rcx
	imulq	$40, %rcx, %rcx
	pushq	%rcx
	movq	-8(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	popq	%rcx
	addq	%rcx, %rax
	addq	$20, %rax
	pushq	%rax
	movslq	-136(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	leaq	-64(%rbp), %rax
	pushq	%rax
	movslq	(%rax), %rdx
	pushq	%rdx
	movslq	-136(%rbp), %rax
	movq	%rax, %rcx
	popq	%rax
	addq	%rcx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%rdx, %rax
.L385:
	leaq	-104(%rbp), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
	jmp	.L383
.L384:
	leaq	-64(%rbp), %rax
	pushq	%rax
	movslq	-64(%rbp), %rax
	pushq	%rax
	movslq	-72(%rbp), %rax
	movq	%rax, %rcx
	popq	%rax
	addq	%rcx, %rax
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
	pushq	%rax
	movslq	-72(%rbp), %rax
	pushq	%rax
	movq	$1, %rax
	movq	%rax, %rcx
	popq	%rax
	subq	%rcx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	notq	%rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rcx
	popq	%rax
	andq	%rcx, %rax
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
	addq	$40, %rax
	pushq	%rax
	movslq	-64(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	movq	-8(%rbp), %rax
	addq	$44, %rax
	pushq	%rax
	movslq	-72(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
.Lepi_339:
	leave
	ret
	.size	compute_struct_layout, .-compute_struct_layout
	.text
	.type	parse_struct_body, @function
parse_struct_body:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$1104, %rsp
	movq	%rdi, %rax
	movq	%rax, -8(%rbp)
	movq	%rsi, %rax
	movq	%rax, -16(%rbp)
	leaq	-80(%rbp), %rax
	pushq	%rax
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$64, %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	memset
	addq	$8, %rsp
	addq	$24, %rsp
	leaq	-80(%rbp), %rax
	pushq	%rax
	movslq	-8(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	leaq	-80(%rbp), %rax
	addq	$8, %rax
	pushq	%rax
	movq	-16(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	leaq	.LC19(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	expect_punct
	addq	$8, %rsp
	addq	$8, %rsp
.L409:
	leaq	.LC20(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	check_punct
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
	je	.L410
	leaq	g_cur(%rip), %rax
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
	je	.L412
	leaq	g_cur(%rip), %rax
	addq	$4, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	leaq	g_cur(%rip), %rax
	addq	$8, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	leaq	.LC21(%rip), %rax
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
	jmp	.Lepi_346
.L412:
	leaq	.LC22(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	accept_kw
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
	jne	.L415
	leaq	.LC23(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	accept_kw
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
.L415:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L414
	leaq	g_cur(%rip), %rax
	addq	$4, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	leaq	g_cur(%rip), %rax
	addq	$8, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	parse_static_assert_rest
	addq	$16, %rsp
	movq	%rax, -88(%rbp)
	movq	-88(%rbp), %rax
	addq	$32, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	leaq	-96(%rbp), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	eval_const_int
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
	je	.L416
	movq	-88(%rbp), %rax
	addq	$4, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-88(%rbp), %rax
	addq	$8, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	leaq	.LC24(%rip), %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	diag_warn
	addq	$8, %rsp
	addq	$24, %rsp
	jmp	.L417
.L416:
	movq	-96(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	xorq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L419
	movq	-88(%rbp), %rax
	addq	$4, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-88(%rbp), %rax
	addq	$8, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	leaq	.LC25(%rip), %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	diag_error
	addq	$8, %rsp
	addq	$24, %rsp
.L419:
.L417:
	jmp	.L409
.L414:
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	parse_alignment_specifiers
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -104(%rbp)
	movq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	parse_type
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, -112(%rbp)
	movq	-112(%rbp), %rax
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
	je	.L421
	leaq	g_cur(%rip), %rax
	addq	$4, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	leaq	g_cur(%rip), %rax
	addq	$8, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	leaq	.LC26(%rip), %rax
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
	jmp	.Lepi_346
.L421:
	leaq	-104(%rbp), %rax
	pushq	%rax
	movslq	-104(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	movl	$0, %eax
	call	parse_alignment_specifiers
	addq	$8, %rsp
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
	leaq	.LC27(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	check_punct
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
	je	.L423
	movl	$0, %eax
	call	next_token
	addq	$0, %rsp
	leaq	-80(%rbp), %rax
	addq	$16, %rax
	pushq	%rax
	leaq	-80(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$40, %rax
	pushq	%rax
	leaq	-80(%rbp), %rax
	addq	$24, %rax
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
	leaq	-80(%rbp), %rax
	addq	$24, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rcx
	imulq	$40, %rcx, %rcx
	pushq	%rcx
	leaq	-80(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	popq	%rcx
	addq	%rcx, %rax
	pushq	%rax
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$40, %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	memset
	addq	$8, %rsp
	addq	$24, %rsp
	leaq	-80(%rbp), %rax
	addq	$24, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rcx
	imulq	$40, %rcx, %rcx
	pushq	%rcx
	leaq	-80(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	popq	%rcx
	addq	%rcx, %rax
	pushq	%rax
	leaq	.LC14(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	movl	$0, %eax
	call	strdup
	addq	$8, %rsp
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	leaq	-80(%rbp), %rax
	addq	$24, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rcx
	imulq	$40, %rcx, %rcx
	pushq	%rcx
	leaq	-80(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	popq	%rcx
	addq	%rcx, %rax
	addq	$8, %rax
	pushq	%rax
	movq	-112(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	leaq	-80(%rbp), %rax
	addq	$24, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rcx
	imulq	$40, %rcx, %rcx
	pushq	%rcx
	leaq	-80(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	popq	%rcx
	addq	%rcx, %rax
	addq	$36, %rax
	pushq	%rax
	movslq	-104(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	leaq	-80(%rbp), %rax
	addq	$24, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rcx
	imulq	$40, %rcx, %rcx
	pushq	%rcx
	leaq	-80(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	popq	%rcx
	addq	%rcx, %rax
	addq	$24, %rax
	pushq	%rax
	leaq	-80(%rbp), %rax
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
	leaq	-80(%rbp), %rax
	addq	$24, %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
	movl	$0, %eax
	call	skip_attributes
	addq	$0, %rsp
	jmp	.L409
.L423:
.L424:
	movq	-112(%rbp), %rax
	movq	%rax, -120(%rbp)
	movq	$0, %rax
	movq	%rax, %rcx
	pushq	%rcx
	leaq	-376(%rbp), %rax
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
	movq	%rax, -384(%rbp)
.L427:
	leaq	.LC28(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	accept_punct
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
	je	.L428
	leaq	-120(%rbp), %rax
	pushq	%rax
	movq	-120(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	movl	$0, %eax
	call	type_pointer_to
	addq	$8, %rsp
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	-120(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	parse_pointer_qualifiers
	addq	$8, %rsp
	addq	$8, %rsp
	jmp	.L427
.L428:
	leaq	.LC6(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	check_punct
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
	je	.L430
	leaq	g_lx(%rip), %rax
	movq	0(%rax), %rdx
	movq	%rdx, -408(%rbp)
	movq	8(%rax), %rdx
	movq	%rdx, -400(%rbp)
	movq	16(%rax), %rdx
	movq	%rdx, -392(%rbp)
	leaq	g_cur(%rip), %rax
	movq	0(%rax), %rdx
	movq	%rdx, -952(%rbp)
	movq	8(%rax), %rdx
	movq	%rdx, -944(%rbp)
	movq	16(%rax), %rdx
	movq	%rdx, -936(%rbp)
	movq	24(%rax), %rdx
	movq	%rdx, -928(%rbp)
	movq	32(%rax), %rdx
	movq	%rdx, -920(%rbp)
	movq	40(%rax), %rdx
	movq	%rdx, -912(%rbp)
	movq	48(%rax), %rdx
	movq	%rdx, -904(%rbp)
	movq	56(%rax), %rdx
	movq	%rdx, -896(%rbp)
	movq	64(%rax), %rdx
	movq	%rdx, -888(%rbp)
	movq	72(%rax), %rdx
	movq	%rdx, -880(%rbp)
	movq	80(%rax), %rdx
	movq	%rdx, -872(%rbp)
	movq	88(%rax), %rdx
	movq	%rdx, -864(%rbp)
	movq	96(%rax), %rdx
	movq	%rdx, -856(%rbp)
	movq	104(%rax), %rdx
	movq	%rdx, -848(%rbp)
	movq	112(%rax), %rdx
	movq	%rdx, -840(%rbp)
	movq	120(%rax), %rdx
	movq	%rdx, -832(%rbp)
	movq	128(%rax), %rdx
	movq	%rdx, -824(%rbp)
	movq	136(%rax), %rdx
	movq	%rdx, -816(%rbp)
	movq	144(%rax), %rdx
	movq	%rdx, -808(%rbp)
	movq	152(%rax), %rdx
	movq	%rdx, -800(%rbp)
	movq	160(%rax), %rdx
	movq	%rdx, -792(%rbp)
	movq	168(%rax), %rdx
	movq	%rdx, -784(%rbp)
	movq	176(%rax), %rdx
	movq	%rdx, -776(%rbp)
	movq	184(%rax), %rdx
	movq	%rdx, -768(%rbp)
	movq	192(%rax), %rdx
	movq	%rdx, -760(%rbp)
	movq	200(%rax), %rdx
	movq	%rdx, -752(%rbp)
	movq	208(%rax), %rdx
	movq	%rdx, -744(%rbp)
	movq	216(%rax), %rdx
	movq	%rdx, -736(%rbp)
	movq	224(%rax), %rdx
	movq	%rdx, -728(%rbp)
	movq	232(%rax), %rdx
	movq	%rdx, -720(%rbp)
	movq	240(%rax), %rdx
	movq	%rdx, -712(%rbp)
	movq	248(%rax), %rdx
	movq	%rdx, -704(%rbp)
	movq	256(%rax), %rdx
	movq	%rdx, -696(%rbp)
	movq	264(%rax), %rdx
	movq	%rdx, -688(%rbp)
	movq	272(%rax), %rdx
	movq	%rdx, -680(%rbp)
	movq	280(%rax), %rdx
	movq	%rdx, -672(%rbp)
	movq	288(%rax), %rdx
	movq	%rdx, -664(%rbp)
	movq	296(%rax), %rdx
	movq	%rdx, -656(%rbp)
	movq	304(%rax), %rdx
	movq	%rdx, -648(%rbp)
	movq	312(%rax), %rdx
	movq	%rdx, -640(%rbp)
	movq	320(%rax), %rdx
	movq	%rdx, -632(%rbp)
	movq	328(%rax), %rdx
	movq	%rdx, -624(%rbp)
	movq	336(%rax), %rdx
	movq	%rdx, -616(%rbp)
	movq	344(%rax), %rdx
	movq	%rdx, -608(%rbp)
	movq	352(%rax), %rdx
	movq	%rdx, -600(%rbp)
	movq	360(%rax), %rdx
	movq	%rdx, -592(%rbp)
	movq	368(%rax), %rdx
	movq	%rdx, -584(%rbp)
	movq	376(%rax), %rdx
	movq	%rdx, -576(%rbp)
	movq	384(%rax), %rdx
	movq	%rdx, -568(%rbp)
	movq	392(%rax), %rdx
	movq	%rdx, -560(%rbp)
	movq	400(%rax), %rdx
	movq	%rdx, -552(%rbp)
	movq	408(%rax), %rdx
	movq	%rdx, -544(%rbp)
	movq	416(%rax), %rdx
	movq	%rdx, -536(%rbp)
	movq	424(%rax), %rdx
	movq	%rdx, -528(%rbp)
	movq	432(%rax), %rdx
	movq	%rdx, -520(%rbp)
	movq	440(%rax), %rdx
	movq	%rdx, -512(%rbp)
	movq	448(%rax), %rdx
	movq	%rdx, -504(%rbp)
	movq	456(%rax), %rdx
	movq	%rdx, -496(%rbp)
	movq	464(%rax), %rdx
	movq	%rdx, -488(%rbp)
	movq	472(%rax), %rdx
	movq	%rdx, -480(%rbp)
	movq	480(%rax), %rdx
	movq	%rdx, -472(%rbp)
	movq	488(%rax), %rdx
	movq	%rdx, -464(%rbp)
	movq	496(%rax), %rdx
	movq	%rdx, -456(%rbp)
	movq	504(%rax), %rdx
	movq	%rdx, -448(%rbp)
	movq	512(%rax), %rdx
	movq	%rdx, -440(%rbp)
	movq	520(%rax), %rdx
	movq	%rdx, -432(%rbp)
	movq	528(%rax), %rdx
	movq	%rdx, -424(%rbp)
	movq	536(%rax), %rdx
	movq	%rdx, -416(%rbp)
	movl	$0, %eax
	call	next_token
	addq	$0, %rsp
	leaq	.LC28(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	check_punct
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
	je	.L432
	movq	$0, %rax
	movq	%rax, -960(%rbp)
	leaq	-960(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	parse_grouped_pointer_chain
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, -968(%rbp)
	leaq	g_cur(%rip), %rax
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
	je	.L434
	leaq	-376(%rbp), %rax
	pushq	%rax
	movq	$256, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	accept_ident_name
	addq	$16, %rsp
	movq	%rax, %rdx
	testq	%rdx, %rdx
	setne	%dl
	movzbq	%dl, %rdx
	movq	%rdx, %rax
	leaq	.LC7(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	check_punct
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
	je	.L436
	movl	$0, %eax
	call	next_token
	addq	$0, %rsp
	movq	-960(%rbp), %rax
	pushq	%rax
	movq	-120(%rbp), %rax
	pushq	%rax
	movq	$0, %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	finish_grouped_pointer_type
	addq	$8, %rsp
	addq	$24, %rsp
	leaq	-120(%rbp), %rax
	pushq	%rax
	movq	-968(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	leaq	-384(%rbp), %rax
	pushq	%rax
	movq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, %rdx
	popq	%rax
	movb	%dl, (%rax)
	movq	%rdx, %rax
.L436:
.L434:
.L432:
	movzbl	-384(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	xorq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L438
	leaq	g_lx(%rip), %rax
	pushq	%rax
	leaq	-408(%rbp), %rax
	movq	%rax, %rsi
	popq	%rax
	movq	0(%rsi), %rdx
	movq	%rdx, 0(%rax)
	movq	8(%rsi), %rdx
	movq	%rdx, 8(%rax)
	movq	16(%rsi), %rdx
	movq	%rdx, 16(%rax)
	leaq	g_cur(%rip), %rax
	pushq	%rax
	leaq	-952(%rbp), %rax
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
	movq	72(%rsi), %rdx
	movq	%rdx, 72(%rax)
	movq	80(%rsi), %rdx
	movq	%rdx, 80(%rax)
	movq	88(%rsi), %rdx
	movq	%rdx, 88(%rax)
	movq	96(%rsi), %rdx
	movq	%rdx, 96(%rax)
	movq	104(%rsi), %rdx
	movq	%rdx, 104(%rax)
	movq	112(%rsi), %rdx
	movq	%rdx, 112(%rax)
	movq	120(%rsi), %rdx
	movq	%rdx, 120(%rax)
	movq	128(%rsi), %rdx
	movq	%rdx, 128(%rax)
	movq	136(%rsi), %rdx
	movq	%rdx, 136(%rax)
	movq	144(%rsi), %rdx
	movq	%rdx, 144(%rax)
	movq	152(%rsi), %rdx
	movq	%rdx, 152(%rax)
	movq	160(%rsi), %rdx
	movq	%rdx, 160(%rax)
	movq	168(%rsi), %rdx
	movq	%rdx, 168(%rax)
	movq	176(%rsi), %rdx
	movq	%rdx, 176(%rax)
	movq	184(%rsi), %rdx
	movq	%rdx, 184(%rax)
	movq	192(%rsi), %rdx
	movq	%rdx, 192(%rax)
	movq	200(%rsi), %rdx
	movq	%rdx, 200(%rax)
	movq	208(%rsi), %rdx
	movq	%rdx, 208(%rax)
	movq	216(%rsi), %rdx
	movq	%rdx, 216(%rax)
	movq	224(%rsi), %rdx
	movq	%rdx, 224(%rax)
	movq	232(%rsi), %rdx
	movq	%rdx, 232(%rax)
	movq	240(%rsi), %rdx
	movq	%rdx, 240(%rax)
	movq	248(%rsi), %rdx
	movq	%rdx, 248(%rax)
	movq	256(%rsi), %rdx
	movq	%rdx, 256(%rax)
	movq	264(%rsi), %rdx
	movq	%rdx, 264(%rax)
	movq	272(%rsi), %rdx
	movq	%rdx, 272(%rax)
	movq	280(%rsi), %rdx
	movq	%rdx, 280(%rax)
	movq	288(%rsi), %rdx
	movq	%rdx, 288(%rax)
	movq	296(%rsi), %rdx
	movq	%rdx, 296(%rax)
	movq	304(%rsi), %rdx
	movq	%rdx, 304(%rax)
	movq	312(%rsi), %rdx
	movq	%rdx, 312(%rax)
	movq	320(%rsi), %rdx
	movq	%rdx, 320(%rax)
	movq	328(%rsi), %rdx
	movq	%rdx, 328(%rax)
	movq	336(%rsi), %rdx
	movq	%rdx, 336(%rax)
	movq	344(%rsi), %rdx
	movq	%rdx, 344(%rax)
	movq	352(%rsi), %rdx
	movq	%rdx, 352(%rax)
	movq	360(%rsi), %rdx
	movq	%rdx, 360(%rax)
	movq	368(%rsi), %rdx
	movq	%rdx, 368(%rax)
	movq	376(%rsi), %rdx
	movq	%rdx, 376(%rax)
	movq	384(%rsi), %rdx
	movq	%rdx, 384(%rax)
	movq	392(%rsi), %rdx
	movq	%rdx, 392(%rax)
	movq	400(%rsi), %rdx
	movq	%rdx, 400(%rax)
	movq	408(%rsi), %rdx
	movq	%rdx, 408(%rax)
	movq	416(%rsi), %rdx
	movq	%rdx, 416(%rax)
	movq	424(%rsi), %rdx
	movq	%rdx, 424(%rax)
	movq	432(%rsi), %rdx
	movq	%rdx, 432(%rax)
	movq	440(%rsi), %rdx
	movq	%rdx, 440(%rax)
	movq	448(%rsi), %rdx
	movq	%rdx, 448(%rax)
	movq	456(%rsi), %rdx
	movq	%rdx, 456(%rax)
	movq	464(%rsi), %rdx
	movq	%rdx, 464(%rax)
	movq	472(%rsi), %rdx
	movq	%rdx, 472(%rax)
	movq	480(%rsi), %rdx
	movq	%rdx, 480(%rax)
	movq	488(%rsi), %rdx
	movq	%rdx, 488(%rax)
	movq	496(%rsi), %rdx
	movq	%rdx, 496(%rax)
	movq	504(%rsi), %rdx
	movq	%rdx, 504(%rax)
	movq	512(%rsi), %rdx
	movq	%rdx, 512(%rax)
	movq	520(%rsi), %rdx
	movq	%rdx, 520(%rax)
	movq	528(%rsi), %rdx
	movq	%rdx, 528(%rax)
	movq	536(%rsi), %rdx
	movq	%rdx, 536(%rax)
	movq	$0, %rax
	movq	%rax, %rcx
	pushq	%rcx
	leaq	-376(%rbp), %rax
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
.L438:
.L430:
	movzbl	-384(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	xorq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L440
	leaq	g_cur(%rip), %rax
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
	je	.L441
	leaq	-376(%rbp), %rax
	pushq	%rax
	movq	$256, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	accept_ident_name
	addq	$16, %rsp
	movq	%rax, %rdx
	testq	%rdx, %rdx
	setne	%dl
	movzbq	%dl, %rdx
	movq	%rdx, %rax
	jmp	.L442
.L441:
	leaq	.LC29(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	check_punct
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
	je	.L444
	leaq	g_cur(%rip), %rax
	addq	$4, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	leaq	g_cur(%rip), %rax
	addq	$8, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	leaq	.LC30(%rip), %rax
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
	jmp	.Lepi_346
.L444:
.L442:
.L440:
.L445:
	leaq	.LC31(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	accept_punct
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
	je	.L446
	movq	$0, %rax
	movq	%rax, -976(%rbp)
	leaq	.LC32(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	check_punct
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
	je	.L448
	movl	$0, %eax
	call	parse_ternary
	addq	$0, %rsp
	movq	%rax, -984(%rbp)
	movq	$0, %rax
	movq	%rax, -992(%rbp)
	movq	-984(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L451
	movq	-984(%rbp), %rax
	pushq	%rax
	leaq	-992(%rbp), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	eval_const_int
	addq	$16, %rsp
	movq	%rax, %rdx
	testq	%rdx, %rdx
	setne	%dl
	movzbq	%dl, %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L451:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L449
	leaq	-976(%rbp), %rax
	pushq	%rax
	movq	-992(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	jmp	.L450
.L449:
	movq	-984(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L454
	movq	-984(%rbp), %rax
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
.L454:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L453
	leaq	-976(%rbp), %rax
	pushq	%rax
	movq	-984(%rbp), %rax
	addq	$56, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
.L453:
.L450:
.L448:
	leaq	.LC32(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	expect_punct
	addq	$8, %rsp
	addq	$8, %rsp
	movq	-976(%rbp), %rax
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
	je	.L456
	leaq	g_cur(%rip), %rax
	addq	$4, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	leaq	g_cur(%rip), %rax
	addq	$8, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	leaq	.LC33(%rip), %rax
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
	jmp	.Lepi_346
.L456:
	movq	$20, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	type_make
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, -1000(%rbp)
	movq	-1000(%rbp), %rax
	addq	$16, %rax
	pushq	%rax
	movq	-120(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	-1000(%rbp), %rax
	addq	$32, %rax
	pushq	%rax
	movq	-976(%rbp), %rax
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
	leaq	-120(%rbp), %rax
	pushq	%rax
	movq	-1000(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	jmp	.L445
.L446:
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -1008(%rbp)
	leaq	.LC29(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	accept_punct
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
	je	.L458
	movslq	-104(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L460
	leaq	g_cur(%rip), %rax
	addq	$4, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	leaq	g_cur(%rip), %rax
	addq	$8, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	leaq	.LC34(%rip), %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	diag_error
	addq	$8, %rsp
	addq	$24, %rsp
.L460:
	movl	$0, %eax
	call	parse_ternary
	addq	$0, %rsp
	movq	%rax, -1016(%rbp)
	movq	-1016(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L463
	movq	-1016(%rbp), %rax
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
.L463:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L462
	leaq	-1008(%rbp), %rax
	pushq	%rax
	movq	-1016(%rbp), %rax
	addq	$56, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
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
.L462:
.L458:
	leaq	-80(%rbp), %rax
	addq	$16, %rax
	pushq	%rax
	leaq	-80(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$40, %rax
	pushq	%rax
	leaq	-80(%rbp), %rax
	addq	$24, %rax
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
	leaq	-80(%rbp), %rax
	addq	$24, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rcx
	imulq	$40, %rcx, %rcx
	pushq	%rcx
	leaq	-80(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	popq	%rcx
	addq	%rcx, %rax
	pushq	%rax
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$40, %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	memset
	addq	$8, %rsp
	addq	$24, %rsp
	leaq	-80(%rbp), %rax
	addq	$24, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rcx
	imulq	$40, %rcx, %rcx
	pushq	%rcx
	leaq	-80(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	popq	%rcx
	addq	%rcx, %rax
	pushq	%rax
	leaq	-376(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	movl	$0, %eax
	call	strdup
	addq	$8, %rsp
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movslq	-104(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L466
	movslq	-104(%rbp), %rax
	pushq	%rax
	movq	-120(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	movl	$0, %eax
	call	field_align
	addq	$8, %rsp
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
.L466:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L465
	leaq	g_cur(%rip), %rax
	addq	$4, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	leaq	g_cur(%rip), %rax
	addq	$8, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	leaq	.LC35(%rip), %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	diag_error
	addq	$8, %rsp
	addq	$24, %rsp
.L465:
	leaq	-80(%rbp), %rax
	addq	$24, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rcx
	imulq	$40, %rcx, %rcx
	pushq	%rcx
	leaq	-80(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	popq	%rcx
	addq	%rcx, %rax
	addq	$8, %rax
	pushq	%rax
	movq	-120(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	leaq	-80(%rbp), %rax
	addq	$24, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rcx
	imulq	$40, %rcx, %rcx
	pushq	%rcx
	leaq	-80(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	popq	%rcx
	addq	%rcx, %rax
	addq	$36, %rax
	pushq	%rax
	movslq	-104(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	leaq	-80(%rbp), %rax
	addq	$24, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rcx
	imulq	$40, %rcx, %rcx
	pushq	%rcx
	leaq	-80(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	popq	%rcx
	addq	%rcx, %rax
	addq	$24, %rax
	pushq	%rax
	leaq	-80(%rbp), %rax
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
	leaq	-80(%rbp), %rax
	addq	$24, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rcx
	imulq	$40, %rcx, %rcx
	pushq	%rcx
	leaq	-80(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	popq	%rcx
	addq	%rcx, %rax
	addq	$28, %rax
	pushq	%rax
	movslq	-1008(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	leaq	-80(%rbp), %rax
	addq	$24, %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
	leaq	.LC36(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	accept_punct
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
	je	.L468
	jmp	.L426
.L468:
	jmp	.L425
.L426:
	jmp	.L424
.L425:
	leaq	.LC27(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	expect_punct
	addq	$8, %rsp
	addq	$8, %rsp
	movl	$0, %eax
	call	skip_attributes
	addq	$0, %rsp
	jmp	.L409
.L410:
	leaq	.LC20(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	expect_punct
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	-80(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	compute_struct_layout
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	-80(%rbp), %rax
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
	je	.L470
	leaq	-1080(%rbp), %rax
	pushq	%rax
	movq	$64, %rax
	pushq	%rax
	leaq	.LC37(%rip), %rax
	pushq	%rax
	leaq	g_anon_struct_no(%rip), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	addq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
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
	leaq	-80(%rbp), %rax
	addq	$8, %rax
	pushq	%rax
	leaq	-1080(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	movl	$0, %eax
	call	strdup
	addq	$8, %rsp
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
.L470:
	leaq	-80(%rbp), %rax
	addq	$8, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movslq	-8(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	type_def_index
	addq	$16, %rsp
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -1088(%rbp)
	movslq	-1088(%rbp), %rax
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
	je	.L471
	movslq	-1088(%rbp), %rax
	movq	%rax, %rcx
	imulq	$64, %rcx, %rcx
	pushq	%rcx
	leaq	g_program(%rip), %rax
	addq	$48, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	popq	%rcx
	addq	%rcx, %rax
	pushq	%rax
	leaq	-80(%rbp), %rax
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
	jmp	.L472
.L471:
	leaq	g_program(%rip), %rax
	addq	$48, %rax
	pushq	%rax
	leaq	g_program(%rip), %rax
	addq	$48, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$64, %rax
	pushq	%rax
	leaq	g_program(%rip), %rax
	addq	$56, %rax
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
	leaq	g_program(%rip), %rax
	addq	$56, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rcx
	imulq	$64, %rcx, %rcx
	pushq	%rcx
	leaq	g_program(%rip), %rax
	addq	$48, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	popq	%rcx
	addq	%rcx, %rax
	pushq	%rax
	leaq	-80(%rbp), %rax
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
	leaq	g_program(%rip), %rax
	addq	$56, %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
.L472:
	movslq	-8(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	type_make
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, -1096(%rbp)
	movq	-1096(%rbp), %rax
	addq	$44, %rax
	pushq	%rax
	movq	$256, %rax
	pushq	%rax
	leaq	.LC38(%rip), %rax
	pushq	%rax
	leaq	-80(%rbp), %rax
	addq	$8, %rax
	movq	(%rax), %rdx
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
	movq	-1096(%rbp), %rax
	addq	$40, %rax
	pushq	%rax
	leaq	-80(%rbp), %rax
	addq	$8, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movslq	-8(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	subq	$8, %rsp
	movl	$0, %eax
	call	type_def_index
	addq	$8, %rsp
	addq	$16, %rsp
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
	movq	-1096(%rbp), %rax
	jmp	.Lepi_346
.Lepi_346:
	leave
	ret
	.size	parse_struct_body, .-parse_struct_body
	.text
	.type	skip_balanced_parens, @function
skip_balanced_parens:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$16, %rsp
	leaq	.LC6(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	check_punct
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
	je	.L474
	jmp	.Lepi_347
.L474:
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -8(%rbp)
.L475:
	leaq	g_cur(%rip), %rax
	movslq	(%rax), %rdx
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
	je	.L476
	leaq	.LC6(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	check_punct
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
	je	.L477
	leaq	-8(%rbp), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
	jmp	.L478
.L477:
	leaq	.LC7(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	check_punct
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
	je	.L480
	leaq	-8(%rbp), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	subq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
	movslq	-8(%rbp), %rax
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
	je	.L482
	movl	$0, %eax
	call	next_token
	addq	$0, %rsp
	jmp	.Lepi_347
.L482:
.L480:
.L478:
	movl	$0, %eax
	call	next_token
	addq	$0, %rsp
	jmp	.L475
.L476:
.Lepi_347:
	leave
	ret
	.size	skip_balanced_parens, .-skip_balanced_parens
	.text
	.type	skip_attributes, @function
skip_attributes:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$1152, %rsp
.L483:
	leaq	.LC39(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	check_kw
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
	jne	.L488
	leaq	.LC40(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	check_kw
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
.L488:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L487
	movl	$0, %eax
	call	next_token
	addq	$0, %rsp
	movl	$0, %eax
	call	skip_balanced_parens
	addq	$0, %rsp
	jmp	.L485
.L487:
	leaq	.LC31(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	check_punct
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
	je	.L490
	leaq	g_lx(%rip), %rax
	movq	0(%rax), %rdx
	movq	%rdx, -24(%rbp)
	movq	8(%rax), %rdx
	movq	%rdx, -16(%rbp)
	movq	16(%rax), %rdx
	movq	%rdx, -8(%rbp)
	leaq	g_cur(%rip), %rax
	movq	0(%rax), %rdx
	movq	%rdx, -568(%rbp)
	movq	8(%rax), %rdx
	movq	%rdx, -560(%rbp)
	movq	16(%rax), %rdx
	movq	%rdx, -552(%rbp)
	movq	24(%rax), %rdx
	movq	%rdx, -544(%rbp)
	movq	32(%rax), %rdx
	movq	%rdx, -536(%rbp)
	movq	40(%rax), %rdx
	movq	%rdx, -528(%rbp)
	movq	48(%rax), %rdx
	movq	%rdx, -520(%rbp)
	movq	56(%rax), %rdx
	movq	%rdx, -512(%rbp)
	movq	64(%rax), %rdx
	movq	%rdx, -504(%rbp)
	movq	72(%rax), %rdx
	movq	%rdx, -496(%rbp)
	movq	80(%rax), %rdx
	movq	%rdx, -488(%rbp)
	movq	88(%rax), %rdx
	movq	%rdx, -480(%rbp)
	movq	96(%rax), %rdx
	movq	%rdx, -472(%rbp)
	movq	104(%rax), %rdx
	movq	%rdx, -464(%rbp)
	movq	112(%rax), %rdx
	movq	%rdx, -456(%rbp)
	movq	120(%rax), %rdx
	movq	%rdx, -448(%rbp)
	movq	128(%rax), %rdx
	movq	%rdx, -440(%rbp)
	movq	136(%rax), %rdx
	movq	%rdx, -432(%rbp)
	movq	144(%rax), %rdx
	movq	%rdx, -424(%rbp)
	movq	152(%rax), %rdx
	movq	%rdx, -416(%rbp)
	movq	160(%rax), %rdx
	movq	%rdx, -408(%rbp)
	movq	168(%rax), %rdx
	movq	%rdx, -400(%rbp)
	movq	176(%rax), %rdx
	movq	%rdx, -392(%rbp)
	movq	184(%rax), %rdx
	movq	%rdx, -384(%rbp)
	movq	192(%rax), %rdx
	movq	%rdx, -376(%rbp)
	movq	200(%rax), %rdx
	movq	%rdx, -368(%rbp)
	movq	208(%rax), %rdx
	movq	%rdx, -360(%rbp)
	movq	216(%rax), %rdx
	movq	%rdx, -352(%rbp)
	movq	224(%rax), %rdx
	movq	%rdx, -344(%rbp)
	movq	232(%rax), %rdx
	movq	%rdx, -336(%rbp)
	movq	240(%rax), %rdx
	movq	%rdx, -328(%rbp)
	movq	248(%rax), %rdx
	movq	%rdx, -320(%rbp)
	movq	256(%rax), %rdx
	movq	%rdx, -312(%rbp)
	movq	264(%rax), %rdx
	movq	%rdx, -304(%rbp)
	movq	272(%rax), %rdx
	movq	%rdx, -296(%rbp)
	movq	280(%rax), %rdx
	movq	%rdx, -288(%rbp)
	movq	288(%rax), %rdx
	movq	%rdx, -280(%rbp)
	movq	296(%rax), %rdx
	movq	%rdx, -272(%rbp)
	movq	304(%rax), %rdx
	movq	%rdx, -264(%rbp)
	movq	312(%rax), %rdx
	movq	%rdx, -256(%rbp)
	movq	320(%rax), %rdx
	movq	%rdx, -248(%rbp)
	movq	328(%rax), %rdx
	movq	%rdx, -240(%rbp)
	movq	336(%rax), %rdx
	movq	%rdx, -232(%rbp)
	movq	344(%rax), %rdx
	movq	%rdx, -224(%rbp)
	movq	352(%rax), %rdx
	movq	%rdx, -216(%rbp)
	movq	360(%rax), %rdx
	movq	%rdx, -208(%rbp)
	movq	368(%rax), %rdx
	movq	%rdx, -200(%rbp)
	movq	376(%rax), %rdx
	movq	%rdx, -192(%rbp)
	movq	384(%rax), %rdx
	movq	%rdx, -184(%rbp)
	movq	392(%rax), %rdx
	movq	%rdx, -176(%rbp)
	movq	400(%rax), %rdx
	movq	%rdx, -168(%rbp)
	movq	408(%rax), %rdx
	movq	%rdx, -160(%rbp)
	movq	416(%rax), %rdx
	movq	%rdx, -152(%rbp)
	movq	424(%rax), %rdx
	movq	%rdx, -144(%rbp)
	movq	432(%rax), %rdx
	movq	%rdx, -136(%rbp)
	movq	440(%rax), %rdx
	movq	%rdx, -128(%rbp)
	movq	448(%rax), %rdx
	movq	%rdx, -120(%rbp)
	movq	456(%rax), %rdx
	movq	%rdx, -112(%rbp)
	movq	464(%rax), %rdx
	movq	%rdx, -104(%rbp)
	movq	472(%rax), %rdx
	movq	%rdx, -96(%rbp)
	movq	480(%rax), %rdx
	movq	%rdx, -88(%rbp)
	movq	488(%rax), %rdx
	movq	%rdx, -80(%rbp)
	movq	496(%rax), %rdx
	movq	%rdx, -72(%rbp)
	movq	504(%rax), %rdx
	movq	%rdx, -64(%rbp)
	movq	512(%rax), %rdx
	movq	%rdx, -56(%rbp)
	movq	520(%rax), %rdx
	movq	%rdx, -48(%rbp)
	movq	528(%rax), %rdx
	movq	%rdx, -40(%rbp)
	movq	536(%rax), %rdx
	movq	%rdx, -32(%rbp)
	movl	$0, %eax
	call	next_token
	addq	$0, %rsp
	leaq	.LC31(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	check_punct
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
	je	.L492
	movl	$0, %eax
	call	next_token
	addq	$0, %rsp
	movq	$2, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -576(%rbp)
.L493:
	leaq	g_cur(%rip), %rax
	movslq	(%rax), %rdx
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
	je	.L495
	movslq	-576(%rbp), %rax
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
.L495:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L494
	leaq	.LC31(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	check_punct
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
	je	.L496
	leaq	-576(%rbp), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
	jmp	.L497
.L496:
	leaq	.LC32(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	check_punct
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
	je	.L499
	leaq	-576(%rbp), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	subq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
.L499:
.L497:
	movslq	-576(%rbp), %rax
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
	je	.L501
	movl	$0, %eax
	call	next_token
	addq	$0, %rsp
	jmp	.L494
.L501:
	movl	$0, %eax
	call	next_token
	addq	$0, %rsp
	jmp	.L493
.L494:
	jmp	.L485
.L492:
	leaq	g_lx(%rip), %rax
	pushq	%rax
	leaq	-24(%rbp), %rax
	movq	%rax, %rsi
	popq	%rax
	movq	0(%rsi), %rdx
	movq	%rdx, 0(%rax)
	movq	8(%rsi), %rdx
	movq	%rdx, 8(%rax)
	movq	16(%rsi), %rdx
	movq	%rdx, 16(%rax)
	leaq	g_cur(%rip), %rax
	pushq	%rax
	leaq	-568(%rbp), %rax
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
	movq	72(%rsi), %rdx
	movq	%rdx, 72(%rax)
	movq	80(%rsi), %rdx
	movq	%rdx, 80(%rax)
	movq	88(%rsi), %rdx
	movq	%rdx, 88(%rax)
	movq	96(%rsi), %rdx
	movq	%rdx, 96(%rax)
	movq	104(%rsi), %rdx
	movq	%rdx, 104(%rax)
	movq	112(%rsi), %rdx
	movq	%rdx, 112(%rax)
	movq	120(%rsi), %rdx
	movq	%rdx, 120(%rax)
	movq	128(%rsi), %rdx
	movq	%rdx, 128(%rax)
	movq	136(%rsi), %rdx
	movq	%rdx, 136(%rax)
	movq	144(%rsi), %rdx
	movq	%rdx, 144(%rax)
	movq	152(%rsi), %rdx
	movq	%rdx, 152(%rax)
	movq	160(%rsi), %rdx
	movq	%rdx, 160(%rax)
	movq	168(%rsi), %rdx
	movq	%rdx, 168(%rax)
	movq	176(%rsi), %rdx
	movq	%rdx, 176(%rax)
	movq	184(%rsi), %rdx
	movq	%rdx, 184(%rax)
	movq	192(%rsi), %rdx
	movq	%rdx, 192(%rax)
	movq	200(%rsi), %rdx
	movq	%rdx, 200(%rax)
	movq	208(%rsi), %rdx
	movq	%rdx, 208(%rax)
	movq	216(%rsi), %rdx
	movq	%rdx, 216(%rax)
	movq	224(%rsi), %rdx
	movq	%rdx, 224(%rax)
	movq	232(%rsi), %rdx
	movq	%rdx, 232(%rax)
	movq	240(%rsi), %rdx
	movq	%rdx, 240(%rax)
	movq	248(%rsi), %rdx
	movq	%rdx, 248(%rax)
	movq	256(%rsi), %rdx
	movq	%rdx, 256(%rax)
	movq	264(%rsi), %rdx
	movq	%rdx, 264(%rax)
	movq	272(%rsi), %rdx
	movq	%rdx, 272(%rax)
	movq	280(%rsi), %rdx
	movq	%rdx, 280(%rax)
	movq	288(%rsi), %rdx
	movq	%rdx, 288(%rax)
	movq	296(%rsi), %rdx
	movq	%rdx, 296(%rax)
	movq	304(%rsi), %rdx
	movq	%rdx, 304(%rax)
	movq	312(%rsi), %rdx
	movq	%rdx, 312(%rax)
	movq	320(%rsi), %rdx
	movq	%rdx, 320(%rax)
	movq	328(%rsi), %rdx
	movq	%rdx, 328(%rax)
	movq	336(%rsi), %rdx
	movq	%rdx, 336(%rax)
	movq	344(%rsi), %rdx
	movq	%rdx, 344(%rax)
	movq	352(%rsi), %rdx
	movq	%rdx, 352(%rax)
	movq	360(%rsi), %rdx
	movq	%rdx, 360(%rax)
	movq	368(%rsi), %rdx
	movq	%rdx, 368(%rax)
	movq	376(%rsi), %rdx
	movq	%rdx, 376(%rax)
	movq	384(%rsi), %rdx
	movq	%rdx, 384(%rax)
	movq	392(%rsi), %rdx
	movq	%rdx, 392(%rax)
	movq	400(%rsi), %rdx
	movq	%rdx, 400(%rax)
	movq	408(%rsi), %rdx
	movq	%rdx, 408(%rax)
	movq	416(%rsi), %rdx
	movq	%rdx, 416(%rax)
	movq	424(%rsi), %rdx
	movq	%rdx, 424(%rax)
	movq	432(%rsi), %rdx
	movq	%rdx, 432(%rax)
	movq	440(%rsi), %rdx
	movq	%rdx, 440(%rax)
	movq	448(%rsi), %rdx
	movq	%rdx, 448(%rax)
	movq	456(%rsi), %rdx
	movq	%rdx, 456(%rax)
	movq	464(%rsi), %rdx
	movq	%rdx, 464(%rax)
	movq	472(%rsi), %rdx
	movq	%rdx, 472(%rax)
	movq	480(%rsi), %rdx
	movq	%rdx, 480(%rax)
	movq	488(%rsi), %rdx
	movq	%rdx, 488(%rax)
	movq	496(%rsi), %rdx
	movq	%rdx, 496(%rax)
	movq	504(%rsi), %rdx
	movq	%rdx, 504(%rax)
	movq	512(%rsi), %rdx
	movq	%rdx, 512(%rax)
	movq	520(%rsi), %rdx
	movq	%rdx, 520(%rax)
	movq	528(%rsi), %rdx
	movq	%rdx, 528(%rax)
	movq	536(%rsi), %rdx
	movq	%rdx, 536(%rax)
	jmp	.L484
.L490:
	leaq	.LC41(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	check_kw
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
	jne	.L504
	leaq	.LC42(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	check_kw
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
.L504:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L503
	movl	$0, %eax
	call	next_token
	addq	$0, %rsp
	movl	$0, %eax
	call	skip_balanced_parens
	addq	$0, %rsp
	jmp	.L485
.L503:
	leaq	.LC43(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	check_kw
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
	je	.L506
	movl	$0, %eax
	call	next_token
	addq	$0, %rsp
	movl	$0, %eax
	call	skip_balanced_parens
	addq	$0, %rsp
	jmp	.L485
.L506:
	leaq	.LC31(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	check_punct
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
	je	.L508
	leaq	g_lx(%rip), %rax
	movq	0(%rax), %rdx
	movq	%rdx, -600(%rbp)
	movq	8(%rax), %rdx
	movq	%rdx, -592(%rbp)
	movq	16(%rax), %rdx
	movq	%rdx, -584(%rbp)
	leaq	g_cur(%rip), %rax
	movq	0(%rax), %rdx
	movq	%rdx, -1144(%rbp)
	movq	8(%rax), %rdx
	movq	%rdx, -1136(%rbp)
	movq	16(%rax), %rdx
	movq	%rdx, -1128(%rbp)
	movq	24(%rax), %rdx
	movq	%rdx, -1120(%rbp)
	movq	32(%rax), %rdx
	movq	%rdx, -1112(%rbp)
	movq	40(%rax), %rdx
	movq	%rdx, -1104(%rbp)
	movq	48(%rax), %rdx
	movq	%rdx, -1096(%rbp)
	movq	56(%rax), %rdx
	movq	%rdx, -1088(%rbp)
	movq	64(%rax), %rdx
	movq	%rdx, -1080(%rbp)
	movq	72(%rax), %rdx
	movq	%rdx, -1072(%rbp)
	movq	80(%rax), %rdx
	movq	%rdx, -1064(%rbp)
	movq	88(%rax), %rdx
	movq	%rdx, -1056(%rbp)
	movq	96(%rax), %rdx
	movq	%rdx, -1048(%rbp)
	movq	104(%rax), %rdx
	movq	%rdx, -1040(%rbp)
	movq	112(%rax), %rdx
	movq	%rdx, -1032(%rbp)
	movq	120(%rax), %rdx
	movq	%rdx, -1024(%rbp)
	movq	128(%rax), %rdx
	movq	%rdx, -1016(%rbp)
	movq	136(%rax), %rdx
	movq	%rdx, -1008(%rbp)
	movq	144(%rax), %rdx
	movq	%rdx, -1000(%rbp)
	movq	152(%rax), %rdx
	movq	%rdx, -992(%rbp)
	movq	160(%rax), %rdx
	movq	%rdx, -984(%rbp)
	movq	168(%rax), %rdx
	movq	%rdx, -976(%rbp)
	movq	176(%rax), %rdx
	movq	%rdx, -968(%rbp)
	movq	184(%rax), %rdx
	movq	%rdx, -960(%rbp)
	movq	192(%rax), %rdx
	movq	%rdx, -952(%rbp)
	movq	200(%rax), %rdx
	movq	%rdx, -944(%rbp)
	movq	208(%rax), %rdx
	movq	%rdx, -936(%rbp)
	movq	216(%rax), %rdx
	movq	%rdx, -928(%rbp)
	movq	224(%rax), %rdx
	movq	%rdx, -920(%rbp)
	movq	232(%rax), %rdx
	movq	%rdx, -912(%rbp)
	movq	240(%rax), %rdx
	movq	%rdx, -904(%rbp)
	movq	248(%rax), %rdx
	movq	%rdx, -896(%rbp)
	movq	256(%rax), %rdx
	movq	%rdx, -888(%rbp)
	movq	264(%rax), %rdx
	movq	%rdx, -880(%rbp)
	movq	272(%rax), %rdx
	movq	%rdx, -872(%rbp)
	movq	280(%rax), %rdx
	movq	%rdx, -864(%rbp)
	movq	288(%rax), %rdx
	movq	%rdx, -856(%rbp)
	movq	296(%rax), %rdx
	movq	%rdx, -848(%rbp)
	movq	304(%rax), %rdx
	movq	%rdx, -840(%rbp)
	movq	312(%rax), %rdx
	movq	%rdx, -832(%rbp)
	movq	320(%rax), %rdx
	movq	%rdx, -824(%rbp)
	movq	328(%rax), %rdx
	movq	%rdx, -816(%rbp)
	movq	336(%rax), %rdx
	movq	%rdx, -808(%rbp)
	movq	344(%rax), %rdx
	movq	%rdx, -800(%rbp)
	movq	352(%rax), %rdx
	movq	%rdx, -792(%rbp)
	movq	360(%rax), %rdx
	movq	%rdx, -784(%rbp)
	movq	368(%rax), %rdx
	movq	%rdx, -776(%rbp)
	movq	376(%rax), %rdx
	movq	%rdx, -768(%rbp)
	movq	384(%rax), %rdx
	movq	%rdx, -760(%rbp)
	movq	392(%rax), %rdx
	movq	%rdx, -752(%rbp)
	movq	400(%rax), %rdx
	movq	%rdx, -744(%rbp)
	movq	408(%rax), %rdx
	movq	%rdx, -736(%rbp)
	movq	416(%rax), %rdx
	movq	%rdx, -728(%rbp)
	movq	424(%rax), %rdx
	movq	%rdx, -720(%rbp)
	movq	432(%rax), %rdx
	movq	%rdx, -712(%rbp)
	movq	440(%rax), %rdx
	movq	%rdx, -704(%rbp)
	movq	448(%rax), %rdx
	movq	%rdx, -696(%rbp)
	movq	456(%rax), %rdx
	movq	%rdx, -688(%rbp)
	movq	464(%rax), %rdx
	movq	%rdx, -680(%rbp)
	movq	472(%rax), %rdx
	movq	%rdx, -672(%rbp)
	movq	480(%rax), %rdx
	movq	%rdx, -664(%rbp)
	movq	488(%rax), %rdx
	movq	%rdx, -656(%rbp)
	movq	496(%rax), %rdx
	movq	%rdx, -648(%rbp)
	movq	504(%rax), %rdx
	movq	%rdx, -640(%rbp)
	movq	512(%rax), %rdx
	movq	%rdx, -632(%rbp)
	movq	520(%rax), %rdx
	movq	%rdx, -624(%rbp)
	movq	528(%rax), %rdx
	movq	%rdx, -616(%rbp)
	movq	536(%rax), %rdx
	movq	%rdx, -608(%rbp)
	movl	$0, %eax
	call	next_token
	addq	$0, %rsp
	leaq	.LC31(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	check_punct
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
	je	.L510
	leaq	g_lx(%rip), %rax
	pushq	%rax
	leaq	-600(%rbp), %rax
	movq	%rax, %rsi
	popq	%rax
	movq	0(%rsi), %rdx
	movq	%rdx, 0(%rax)
	movq	8(%rsi), %rdx
	movq	%rdx, 8(%rax)
	movq	16(%rsi), %rdx
	movq	%rdx, 16(%rax)
	leaq	g_cur(%rip), %rax
	pushq	%rax
	leaq	-1144(%rbp), %rax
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
	movq	72(%rsi), %rdx
	movq	%rdx, 72(%rax)
	movq	80(%rsi), %rdx
	movq	%rdx, 80(%rax)
	movq	88(%rsi), %rdx
	movq	%rdx, 88(%rax)
	movq	96(%rsi), %rdx
	movq	%rdx, 96(%rax)
	movq	104(%rsi), %rdx
	movq	%rdx, 104(%rax)
	movq	112(%rsi), %rdx
	movq	%rdx, 112(%rax)
	movq	120(%rsi), %rdx
	movq	%rdx, 120(%rax)
	movq	128(%rsi), %rdx
	movq	%rdx, 128(%rax)
	movq	136(%rsi), %rdx
	movq	%rdx, 136(%rax)
	movq	144(%rsi), %rdx
	movq	%rdx, 144(%rax)
	movq	152(%rsi), %rdx
	movq	%rdx, 152(%rax)
	movq	160(%rsi), %rdx
	movq	%rdx, 160(%rax)
	movq	168(%rsi), %rdx
	movq	%rdx, 168(%rax)
	movq	176(%rsi), %rdx
	movq	%rdx, 176(%rax)
	movq	184(%rsi), %rdx
	movq	%rdx, 184(%rax)
	movq	192(%rsi), %rdx
	movq	%rdx, 192(%rax)
	movq	200(%rsi), %rdx
	movq	%rdx, 200(%rax)
	movq	208(%rsi), %rdx
	movq	%rdx, 208(%rax)
	movq	216(%rsi), %rdx
	movq	%rdx, 216(%rax)
	movq	224(%rsi), %rdx
	movq	%rdx, 224(%rax)
	movq	232(%rsi), %rdx
	movq	%rdx, 232(%rax)
	movq	240(%rsi), %rdx
	movq	%rdx, 240(%rax)
	movq	248(%rsi), %rdx
	movq	%rdx, 248(%rax)
	movq	256(%rsi), %rdx
	movq	%rdx, 256(%rax)
	movq	264(%rsi), %rdx
	movq	%rdx, 264(%rax)
	movq	272(%rsi), %rdx
	movq	%rdx, 272(%rax)
	movq	280(%rsi), %rdx
	movq	%rdx, 280(%rax)
	movq	288(%rsi), %rdx
	movq	%rdx, 288(%rax)
	movq	296(%rsi), %rdx
	movq	%rdx, 296(%rax)
	movq	304(%rsi), %rdx
	movq	%rdx, 304(%rax)
	movq	312(%rsi), %rdx
	movq	%rdx, 312(%rax)
	movq	320(%rsi), %rdx
	movq	%rdx, 320(%rax)
	movq	328(%rsi), %rdx
	movq	%rdx, 328(%rax)
	movq	336(%rsi), %rdx
	movq	%rdx, 336(%rax)
	movq	344(%rsi), %rdx
	movq	%rdx, 344(%rax)
	movq	352(%rsi), %rdx
	movq	%rdx, 352(%rax)
	movq	360(%rsi), %rdx
	movq	%rdx, 360(%rax)
	movq	368(%rsi), %rdx
	movq	%rdx, 368(%rax)
	movq	376(%rsi), %rdx
	movq	%rdx, 376(%rax)
	movq	384(%rsi), %rdx
	movq	%rdx, 384(%rax)
	movq	392(%rsi), %rdx
	movq	%rdx, 392(%rax)
	movq	400(%rsi), %rdx
	movq	%rdx, 400(%rax)
	movq	408(%rsi), %rdx
	movq	%rdx, 408(%rax)
	movq	416(%rsi), %rdx
	movq	%rdx, 416(%rax)
	movq	424(%rsi), %rdx
	movq	%rdx, 424(%rax)
	movq	432(%rsi), %rdx
	movq	%rdx, 432(%rax)
	movq	440(%rsi), %rdx
	movq	%rdx, 440(%rax)
	movq	448(%rsi), %rdx
	movq	%rdx, 448(%rax)
	movq	456(%rsi), %rdx
	movq	%rdx, 456(%rax)
	movq	464(%rsi), %rdx
	movq	%rdx, 464(%rax)
	movq	472(%rsi), %rdx
	movq	%rdx, 472(%rax)
	movq	480(%rsi), %rdx
	movq	%rdx, 480(%rax)
	movq	488(%rsi), %rdx
	movq	%rdx, 488(%rax)
	movq	496(%rsi), %rdx
	movq	%rdx, 496(%rax)
	movq	504(%rsi), %rdx
	movq	%rdx, 504(%rax)
	movq	512(%rsi), %rdx
	movq	%rdx, 512(%rax)
	movq	520(%rsi), %rdx
	movq	%rdx, 520(%rax)
	movq	528(%rsi), %rdx
	movq	%rdx, 528(%rax)
	movq	536(%rsi), %rdx
	movq	%rdx, 536(%rax)
	jmp	.Lepi_348
.L510:
	movl	$0, %eax
	call	next_token
	addq	$0, %rsp
	movq	$1, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -1152(%rbp)
.L511:
	leaq	g_cur(%rip), %rax
	movslq	(%rax), %rdx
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
	je	.L512
	leaq	.LC31(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	check_punct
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
	je	.L513
	leaq	-1152(%rbp), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
	jmp	.L514
.L513:
	leaq	.LC32(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	check_punct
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
	je	.L516
	leaq	-1152(%rbp), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	subq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
	movslq	-1152(%rbp), %rax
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
	je	.L518
	movl	$0, %eax
	call	next_token
	addq	$0, %rsp
	leaq	.LC32(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	check_punct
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
	je	.L520
	movl	$0, %eax
	call	next_token
	addq	$0, %rsp
.L520:
	jmp	.Lepi_348
.L518:
.L516:
.L514:
	movl	$0, %eax
	call	next_token
	addq	$0, %rsp
	jmp	.L511
.L512:
	jmp	.Lepi_348
.L508:
	jmp	.Lepi_348
.L485:
	jmp	.L483
.L484:
.Lepi_348:
	leave
	ret
	.size	skip_attributes, .-skip_attributes
	.text
	.type	parse_struct_def, @function
parse_struct_def:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$32, %rsp
	movq	%rdi, %rax
	movq	%rax, -8(%rbp)
	movq	$0, %rax
	movq	%rax, -16(%rbp)
	leaq	g_cur(%rip), %rax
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
	je	.L522
	leaq	-16(%rbp), %rax
	pushq	%rax
	leaq	g_cur(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	movl	$0, %eax
	call	tok_text
	addq	$8, %rsp
	pushq	%rax
	leaq	g_cur(%rip), %rax
	addq	$24, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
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
	movl	$0, %eax
	call	next_token
	addq	$0, %rsp
.L522:
	movslq	-8(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-16(%rbp), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	parse_struct_body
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
	je	.L524
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_349
.L524:
	movl	$0, %eax
	call	skip_attributes
	addq	$0, %rsp
	leaq	.LC27(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	check_punct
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
	je	.L526
	movl	$0, %eax
	call	next_token
	addq	$0, %rsp
	movq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_349
.L526:
	movq	-24(%rbp), %rax
	pushq	%rax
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
	leaq	g_cur(%rip), %rax
	addq	$4, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	leaq	g_cur(%rip), %rax
	addq	$8, %rax
	movslq	(%rax), %rdx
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
	movq	40(%rsp), %rdi
	movq	32(%rsp), %rsi
	movq	24(%rsp), %rdx
	movq	16(%rsp), %rcx
	movq	8(%rsp), %r8
	movq	0(%rsp), %r9
	movl	$0, %eax
	call	parse_global_decl_after_type
	addq	$48, %rsp
	movq	%rax, %rdx
	testq	%rdx, %rdx
	setne	%dl
	movzbq	%dl, %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_349
.Lepi_349:
	leave
	ret
	.size	parse_struct_def, .-parse_struct_def
	.text
	.type	parse_struct_type, @function
parse_struct_type:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$32, %rsp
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
	call	type_make
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, -16(%rbp)
	movq	$0, %rax
	movq	%rax, %rcx
	pushq	%rcx
	movq	-16(%rbp), %rax
	addq	$44, %rax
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
	leaq	g_cur(%rip), %rax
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
	je	.L528
	leaq	g_cur(%rip), %rax
	addq	$24, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$256, %rax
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
	je	.L530
	movq	-16(%rbp), %rax
	addq	$44, %rax
	pushq	%rax
	leaq	g_cur(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	movl	$0, %eax
	call	tok_text
	addq	$8, %rsp
	pushq	%rax
	leaq	g_cur(%rip), %rax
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
	leaq	g_cur(%rip), %rax
	addq	$24, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rcx
	pushq	%rcx
	movq	-16(%rbp), %rax
	addq	$44, %rax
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
.L530:
	movl	$0, %eax
	call	next_token
	addq	$0, %rsp
	leaq	.LC19(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	check_punct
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
	je	.L532
	movslq	-8(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-16(%rbp), %rax
	addq	$44, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	movl	$0, %eax
	call	strdup
	addq	$8, %rsp
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	parse_struct_body
	addq	$16, %rsp
	movq	%rax, -24(%rbp)
	movq	-24(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L534
	movl	$0, %eax
	call	skip_attributes
	addq	$0, %rsp
	movq	-24(%rbp), %rax
	jmp	.Lepi_350
.L534:
	movq	-16(%rbp), %rax
	jmp	.Lepi_350
.L532:
	movq	-16(%rbp), %rax
	addq	$40, %rax
	pushq	%rax
	movq	-16(%rbp), %rax
	addq	$44, %rax
	pushq	%rax
	movslq	-8(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	subq	$8, %rsp
	movl	$0, %eax
	call	type_def_reserve
	addq	$8, %rsp
	addq	$16, %rsp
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
	movq	-16(%rbp), %rax
	jmp	.Lepi_350
.L528:
	leaq	.LC19(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	check_punct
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
	je	.L536
	movslq	-8(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$0, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	parse_struct_body
	addq	$16, %rsp
	movq	%rax, -32(%rbp)
	movq	-32(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L538
	movl	$0, %eax
	call	skip_attributes
	addq	$0, %rsp
	movq	-32(%rbp), %rax
	jmp	.Lepi_350
.L538:
	movq	-16(%rbp), %rax
	jmp	.Lepi_350
.L536:
	leaq	g_cur(%rip), %rax
	addq	$4, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	leaq	g_cur(%rip), %rax
	addq	$8, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	leaq	.LC44(%rip), %rax
	pushq	%rax
	leaq	g_cur(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	movl	$0, %eax
	call	tok_len
	addq	$8, %rsp
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	leaq	g_cur(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	tok_text
	addq	$8, %rsp
	addq	$8, %rsp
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
	movq	$0, %rax
	jmp	.Lepi_350
.Lepi_350:
	leave
	ret
	.size	parse_struct_type, .-parse_struct_type
	.text
	.type	enum_value_fits, @function
enum_value_fits:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$32, %rsp
	movq	%rdi, %rax
	movq	%rax, -8(%rbp)
	movq	%rsi, %rax
	movq	%rax, -16(%rbp)
	movq	%rdx, %rax
	movq	%rax, -24(%rbp)
	movq	-8(%rbp), %rax
	addq	$8, %rax
	movzbl	(%rax), %edx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L539
	movq	-16(%rbp), %rax
	addq	$8, %rax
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
	je	.L543
	movq	-24(%rbp), %rax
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
.L543:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L542
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_352
.L542:
	jmp	.L540
.L539:
	movq	-16(%rbp), %rax
	addq	$8, %rax
	movzbl	(%rax), %edx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L546
	movq	-24(%rbp), %rax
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
.L546:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L545
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_352
.L545:
.L540:
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	-24(%rbp), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	convert_integer_constant
	addq	$16, %rsp
	pushq	%rax
	movq	-24(%rbp), %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_352
.Lepi_352:
	leave
	ret
	.size	enum_value_fits, .-enum_value_fits
	.text
	.type	parse_enum_type, @function
parse_enum_type:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$832, %rsp
	movq	$0, %rax
	movq	%rax, %rcx
	pushq	%rcx
	leaq	-256(%rbp), %rax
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
	movq	%rax, -264(%rbp)
	leaq	g_cur(%rip), %rax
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
	je	.L548
	leaq	g_cur(%rip), %rax
	addq	$24, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$256, %rax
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
	je	.L550
	leaq	-256(%rbp), %rax
	pushq	%rax
	leaq	g_cur(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	movl	$0, %eax
	call	tok_text
	addq	$8, %rsp
	pushq	%rax
	leaq	g_cur(%rip), %rax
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
	leaq	g_cur(%rip), %rax
	addq	$24, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rcx
	pushq	%rcx
	leaq	-256(%rbp), %rax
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
.L550:
	movl	$0, %eax
	call	next_token
	addq	$0, %rsp
	leaq	-264(%rbp), %rax
	pushq	%rax
	movq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, %rdx
	popq	%rax
	movb	%dl, (%rax)
	movq	%rdx, %rax
.L548:
	movq	$23, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	type_make
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, -272(%rbp)
	movq	$0, %rax
	movq	%rax, -280(%rbp)
	leaq	.LC29(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	accept_punct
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
	je	.L552
	leaq	-280(%rbp), %rax
	pushq	%rax
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	movl	$0, %eax
	call	parse_type
	addq	$8, %rsp
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	-280(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	is_integer_type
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
	je	.L554
	leaq	g_cur(%rip), %rax
	addq	$4, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	leaq	g_cur(%rip), %rax
	addq	$8, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	leaq	.LC45(%rip), %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	diag_error
	addq	$8, %rsp
	addq	$24, %rsp
	leaq	-280(%rbp), %rax
	pushq	%rax
	movq	$6, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	movl	$0, %eax
	call	type_make
	addq	$8, %rsp
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
.L554:
	movq	-272(%rbp), %rax
	addq	$16, %rax
	pushq	%rax
	movq	-280(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	-272(%rbp), %rax
	addq	$4, %rax
	pushq	%rax
	movq	-280(%rbp), %rax
	addq	$4, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	movq	-272(%rbp), %rax
	addq	$8, %rax
	pushq	%rax
	movq	-280(%rbp), %rax
	addq	$8, %rax
	movzbl	(%rax), %edx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, %rdx
	popq	%rax
	movb	%dl, (%rax)
	movq	%rdx, %rax
.L552:
	leaq	.LC19(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	check_punct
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
	je	.L556
	movzbl	-264(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	xorq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L558
	leaq	g_cur(%rip), %rax
	addq	$4, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	leaq	g_cur(%rip), %rax
	addq	$8, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	leaq	.LC46(%rip), %rax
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
	jmp	.Lepi_353
.L558:
	movq	-272(%rbp), %rax
	addq	$44, %rax
	pushq	%rax
	movq	$256, %rax
	pushq	%rax
	leaq	.LC38(%rip), %rax
	pushq	%rax
	leaq	-256(%rbp), %rax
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
	movq	-272(%rbp), %rax
	addq	$40, %rax
	pushq	%rax
	leaq	-256(%rbp), %rax
	pushq	%rax
	movq	$23, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	subq	$8, %rsp
	movl	$0, %eax
	call	type_def_index
	addq	$8, %rsp
	addq	$16, %rsp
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
	movq	-272(%rbp), %rax
	addq	$40, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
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
	je	.L561
	movq	-272(%rbp), %rax
	addq	$40, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	leaq	g_program(%rip), %rax
	addq	$56, %rax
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
.L561:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L560
	movq	-272(%rbp), %rax
	addq	$40, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rcx
	imulq	$64, %rcx, %rcx
	pushq	%rcx
	leaq	g_program(%rip), %rax
	addq	$48, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	popq	%rcx
	addq	%rcx, %rax
	movq	%rax, -288(%rbp)
	movq	-288(%rbp), %rax
	addq	$40, %rax
	movslq	(%rax), %rdx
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
	testq	%rax, %rax
	je	.L563
	movq	-272(%rbp), %rax
	addq	$4, %rax
	pushq	%rax
	movq	-288(%rbp), %rax
	addq	$40, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
.L563:
	movq	-272(%rbp), %rax
	addq	$8, %rax
	pushq	%rax
	movq	-288(%rbp), %rax
	addq	$48, %rax
	movzbl	(%rax), %edx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, %rdx
	popq	%rax
	movb	%dl, (%rax)
	movq	%rdx, %rax
	movq	-272(%rbp), %rax
	addq	$16, %rax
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
	je	.L565
	movq	-272(%rbp), %rax
	addq	$16, %rax
	pushq	%rax
	movq	-288(%rbp), %rax
	addq	$32, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
.L565:
.L560:
	movq	-272(%rbp), %rax
	jmp	.Lepi_353
.L556:
	movl	$0, %eax
	call	next_token
	addq	$0, %rsp
	leaq	-352(%rbp), %rax
	pushq	%rax
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$64, %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	memset
	addq	$8, %rsp
	addq	$24, %rsp
	leaq	-352(%rbp), %rax
	pushq	%rax
	movq	$23, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	leaq	-352(%rbp), %rax
	addq	$8, %rax
	pushq	%rax
	movzbl	-264(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L566
	leaq	-256(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	movl	$0, %eax
	call	strdup
	addq	$8, %rsp
	jmp	.L567
.L566:
	movq	$0, %rax
.L567:
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movslq	g_n_ptvars(%rip), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -360(%rbp)
	movq	$0, %rax
	movq	%rax, -368(%rbp)
	movq	$0, %rax
	movq	%rax, -376(%rbp)
	movq	$0, %rax
	movq	%rax, -384(%rbp)
	movq	$6, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	type_make
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, -392(%rbp)
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, -400(%rbp)
.L568:
	leaq	.LC20(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	check_punct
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
	je	.L570
	leaq	g_cur(%rip), %rax
	movslq	(%rax), %rdx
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
.L570:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L569
	leaq	g_cur(%rip), %rax
	addq	$4, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -664(%rbp)
	leaq	g_cur(%rip), %rax
	addq	$8, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -672(%rbp)
	leaq	-656(%rbp), %rax
	pushq	%rax
	movq	$256, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	accept_ident_name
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
	je	.L572
	movslq	-664(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movslq	-672(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	leaq	.LC47(%rip), %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	diag_error
	addq	$8, %rsp
	addq	$24, %rsp
	jmp	.L569
.L572:
	movl	$0, %eax
	call	skip_attributes
	addq	$0, %rsp
	leaq	.LC48(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	accept_punct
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
	je	.L574
	movl	$0, %eax
	call	parse_ternary
	addq	$0, %rsp
	movq	%rax, -680(%rbp)
	movq	-680(%rbp), %rax
	pushq	%rax
	leaq	-384(%rbp), %rax
	pushq	%rax
	leaq	-392(%rbp), %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	eval_typed_const_int
	addq	$8, %rsp
	addq	$24, %rsp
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
	je	.L576
	movslq	-664(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movslq	-672(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	leaq	.LC49(%rip), %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	diag_error
	addq	$8, %rsp
	addq	$24, %rsp
	leaq	-384(%rbp), %rax
	pushq	%rax
	movq	$0, %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	leaq	-392(%rbp), %rax
	pushq	%rax
	movq	$6, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	movl	$0, %eax
	call	type_make
	addq	$8, %rsp
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
.L576:
	leaq	-400(%rbp), %rax
	pushq	%rax
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, %rdx
	popq	%rax
	movb	%dl, (%rax)
	movq	%rdx, %rax
.L574:
	movq	-280(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L579
	movzbl	-400(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L580
	movq	-280(%rbp), %rax
	pushq	%rax
	movq	-392(%rbp), %rax
	pushq	%rax
	movq	-384(%rbp), %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	enum_value_fits
	addq	$8, %rsp
	addq	$24, %rsp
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
.L580:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L579:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L578
	movslq	-664(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movslq	-672(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	leaq	.LC50(%rip), %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	diag_error
	addq	$8, %rsp
	addq	$24, %rsp
.L578:
	movq	-280(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	xorq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L583
	movzbl	-400(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L583:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L582
	movslq	-664(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movslq	-672(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	leaq	.LC51(%rip), %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	diag_error
	addq	$8, %rsp
	addq	$24, %rsp
.L582:
	movq	-392(%rbp), %rax
	addq	$8, %rax
	movzbl	(%rax), %edx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L586
	movq	-384(%rbp), %rax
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
.L586:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L584
	movq	-384(%rbp), %rax
	pushq	%rax
	movq	-368(%rbp), %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setl	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L588
	leaq	-368(%rbp), %rax
	pushq	%rax
	movq	-384(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
.L588:
	jmp	.L585
.L584:
	movq	-384(%rbp), %rax
	pushq	%rax
	movq	-376(%rbp), %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	seta	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L590
	leaq	-376(%rbp), %rax
	pushq	%rax
	movq	-384(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
.L590:
.L585:
	movq	-280(%rbp), %rax
	movq	%rax, -688(%rbp)
	movq	-688(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	xorq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L592
	movq	$6, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	type_make
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, -696(%rbp)
	leaq	-688(%rbp), %rax
	pushq	%rax
	movq	-696(%rbp), %rax
	pushq	%rax
	movq	-392(%rbp), %rax
	pushq	%rax
	movq	-384(%rbp), %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	movl	$0, %eax
	call	enum_value_fits
	addq	$24, %rsp
	movq	%rax, %rdx
	testq	%rdx, %rdx
	setne	%dl
	movzbq	%dl, %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L593
	movq	-696(%rbp), %rax
	jmp	.L594
.L593:
	movq	-392(%rbp), %rax
.L594:
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
.L592:
	leaq	-656(%rbp), %rax
	pushq	%rax
	movq	-688(%rbp), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	ptvar_add
	addq	$16, %rsp
	movslq	g_n_ptvars(%rip), %rax
	pushq	%rax
	movq	$1, %rax
	movq	%rax, %rcx
	popq	%rax
	subq	%rcx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rcx
	imulq	$48, %rcx, %rcx
	pushq	%rcx
	movq	g_ptvars(%rip), %rax
	popq	%rcx
	addq	%rcx, %rax
	movq	%rax, -704(%rbp)
	movq	-704(%rbp), %rax
	addq	$24, %rax
	pushq	%rax
	movq	-272(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	-704(%rbp), %rax
	addq	$32, %rax
	pushq	%rax
	movq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, %rdx
	popq	%rax
	movb	%dl, (%rax)
	movq	%rdx, %rax
	movq	-704(%rbp), %rax
	addq	$40, %rax
	pushq	%rax
	movq	-688(%rbp), %rax
	pushq	%rax
	movq	-384(%rbp), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	subq	$8, %rsp
	movl	$0, %eax
	call	convert_integer_constant
	addq	$8, %rsp
	addq	$16, %rsp
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	-280(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L596
	movq	-280(%rbp), %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$26, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L597
	movq	-280(%rbp), %rax
	addq	$36, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	jmp	.L598
.L597:
	movq	-280(%rbp), %rax
	addq	$4, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$8, %rax
	movq	%rax, %rcx
	popq	%rax
	imulq	%rcx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
.L598:
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -712(%rbp)
	movq	-280(%rbp), %rax
	addq	$8, %rax
	movzbl	(%rax), %edx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L599
	movslq	-712(%rbp), %rax
	pushq	%rax
	movq	$1, %rax
	movq	%rax, %rcx
	popq	%rax
	subq	%rcx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	jmp	.L600
.L599:
	movslq	-712(%rbp), %rax
.L600:
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -720(%rbp)
	movq	-280(%rbp), %rax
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
	je	.L601
	movq	$1, %rax
	jmp	.L602
.L601:
	movslq	-720(%rbp), %rax
	pushq	%rax
	movq	$64, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L603
	movq	$-1, %rax
	jmp	.L604
.L603:
	movq	$1, %rax
	pushq	%rax
	movslq	-720(%rbp), %rax
	movq	%rax, %rcx
	popq	%rax
	salq	%cl, %rax
	pushq	%rax
	movq	$1, %rax
	movq	%rax, %rcx
	popq	%rax
	subq	%rcx, %rax
.L604:
.L602:
	movq	%rax, -728(%rbp)
	leaq	-400(%rbp), %rax
	pushq	%rax
	movq	-384(%rbp), %rax
	pushq	%rax
	movq	-728(%rbp), %rax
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
	leaq	-392(%rbp), %rax
	pushq	%rax
	movq	-280(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
.L596:
	movq	-280(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	xorq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L606
	leaq	-392(%rbp), %rax
	pushq	%rax
	movq	-688(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	leaq	-400(%rbp), %rax
	pushq	%rax
	movq	-688(%rbp), %rax
	addq	$8, %rax
	movzbl	(%rax), %edx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L607
	movq	-384(%rbp), %rax
	pushq	%rax
	movq	$9223372036854775807, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	jmp	.L608
.L607:
	movq	-384(%rbp), %rax
	pushq	%rax
	movq	$-1, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
.L608:
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, %rdx
	popq	%rax
	movb	%dl, (%rax)
	movq	%rdx, %rax
	movq	-688(%rbp), %rax
	addq	$8, %rax
	movzbl	(%rax), %edx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L611
	movq	-384(%rbp), %rax
	pushq	%rax
	movq	$2147483647, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L611:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L610
	leaq	-392(%rbp), %rax
	pushq	%rax
	movq	$10, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	movl	$0, %eax
	call	type_make
	addq	$8, %rsp
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
.L610:
	movq	-688(%rbp), %rax
	addq	$8, %rax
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
	je	.L614
	movq	-384(%rbp), %rax
	pushq	%rax
	movq	$4294967295, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L614:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L613
	leaq	-392(%rbp), %rax
	pushq	%rax
	movq	$11, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	movl	$0, %eax
	call	type_make
	addq	$8, %rsp
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
.L613:
.L606:
	leaq	-384(%rbp), %rax
	pushq	%rax
	movq	-384(%rbp), %rax
	pushq	%rax
	movq	$1, %rax
	movq	%rax, %rcx
	popq	%rax
	addq	%rcx, %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	leaq	.LC36(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	accept_punct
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
	je	.L616
	jmp	.L569
.L616:
	jmp	.L568
.L569:
	leaq	.LC20(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	expect_punct
	addq	$8, %rsp
	addq	$8, %rsp
	movq	-280(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	xorq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L618
	movq	-368(%rbp), %rax
	pushq	%rax
	movq	$2147483647, %rax
	negq	%rax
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
	setge	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L619
	movq	-376(%rbp), %rax
	pushq	%rax
	movq	$2147483647, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setbe	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L619:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, -736(%rbp)
	movq	-368(%rbp), %rax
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
	je	.L622
	movq	-376(%rbp), %rax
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
.L622:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L621
	leaq	g_cur(%rip), %rax
	addq	$4, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	leaq	g_cur(%rip), %rax
	addq	$8, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	leaq	.LC52(%rip), %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	diag_error
	addq	$8, %rsp
	addq	$24, %rsp
.L621:
	movq	$6, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -744(%rbp)
	movzbl	-736(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	xorq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L624
	movq	-368(%rbp), %rax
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
	je	.L627
	movq	-376(%rbp), %rax
	pushq	%rax
	movq	$4294967295, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setbe	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L627:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L625
	leaq	-744(%rbp), %rax
	pushq	%rax
	movq	$7, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	jmp	.L626
.L625:
	movq	-376(%rbp), %rax
	pushq	%rax
	movq	$9223372036854775807, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setbe	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L630
	movq	-368(%rbp), %rax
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
.L630:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L628
	leaq	-744(%rbp), %rax
	pushq	%rax
	movq	$10, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	jmp	.L629
.L628:
	leaq	-744(%rbp), %rax
	pushq	%rax
	movq	$11, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
.L629:
.L626:
.L624:
	leaq	-280(%rbp), %rax
	pushq	%rax
	movslq	-744(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	movl	$0, %eax
	call	type_make
	addq	$8, %rsp
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	-272(%rbp), %rax
	addq	$16, %rax
	pushq	%rax
	movq	-280(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movzbl	-736(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	xorq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L632
	movslq	-360(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -752(%rbp)
.L633:
	movslq	-752(%rbp), %rax
	pushq	%rax
	movslq	g_n_ptvars(%rip), %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setl	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L634
	movslq	-752(%rbp), %rax
	movq	%rax, %rcx
	imulq	$48, %rcx, %rcx
	pushq	%rcx
	movq	g_ptvars(%rip), %rax
	popq	%rcx
	addq	%rcx, %rax
	addq	$24, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-272(%rbp), %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L637
	movslq	-752(%rbp), %rax
	movq	%rax, %rcx
	imulq	$48, %rcx, %rcx
	pushq	%rcx
	movq	g_ptvars(%rip), %rax
	popq	%rcx
	addq	%rcx, %rax
	addq	$8, %rax
	pushq	%rax
	movq	-280(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
.L637:
.L635:
	leaq	-752(%rbp), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
	jmp	.L633
.L634:
.L632:
.L618:
	leaq	-352(%rbp), %rax
	addq	$40, %rax
	pushq	%rax
	movq	-280(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L640
	movq	-280(%rbp), %rax
	addq	$4, %rax
	movslq	(%rax), %rdx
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
.L640:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L638
	movq	-280(%rbp), %rax
	addq	$4, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	jmp	.L639
.L638:
	movq	$4, %rax
.L639:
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
	leaq	-352(%rbp), %rax
	addq	$44, %rax
	pushq	%rax
	leaq	-352(%rbp), %rax
	addq	$40, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	leaq	-352(%rbp), %rax
	addq	$32, %rax
	pushq	%rax
	movq	-280(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	leaq	-352(%rbp), %rax
	addq	$48, %rax
	pushq	%rax
	movq	-280(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L641
	movq	-280(%rbp), %rax
	addq	$8, %rax
	movzbl	(%rax), %edx
	movq	%rdx, %rax
	jmp	.L642
.L641:
	movq	$1, %rax
.L642:
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, %rdx
	popq	%rax
	movb	%dl, (%rax)
	movq	%rdx, %rax
	movq	-280(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L645
	movq	-280(%rbp), %rax
	addq	$4, %rax
	movslq	(%rax), %rdx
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
.L645:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L644
	movq	-272(%rbp), %rax
	addq	$4, %rax
	pushq	%rax
	movq	-280(%rbp), %rax
	addq	$4, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	movq	-272(%rbp), %rax
	addq	$8, %rax
	pushq	%rax
	movq	-280(%rbp), %rax
	addq	$8, %rax
	movzbl	(%rax), %edx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, %rdx
	popq	%rax
	movb	%dl, (%rax)
	movq	%rdx, %rax
.L644:
	leaq	-352(%rbp), %rax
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
	je	.L647
	leaq	-816(%rbp), %rax
	pushq	%rax
	movq	$64, %rax
	pushq	%rax
	leaq	.LC53(%rip), %rax
	pushq	%rax
	leaq	g_anon_struct_no(%rip), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	addq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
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
	leaq	-352(%rbp), %rax
	addq	$8, %rax
	pushq	%rax
	leaq	-816(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	movl	$0, %eax
	call	strdup
	addq	$8, %rsp
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
.L647:
	leaq	-352(%rbp), %rax
	addq	$8, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$23, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	type_def_index
	addq	$16, %rsp
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -824(%rbp)
	movslq	-824(%rbp), %rax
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
	je	.L648
	movslq	-824(%rbp), %rax
	movq	%rax, %rcx
	imulq	$64, %rcx, %rcx
	pushq	%rcx
	leaq	g_program(%rip), %rax
	addq	$48, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	popq	%rcx
	addq	%rcx, %rax
	pushq	%rax
	leaq	-352(%rbp), %rax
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
	jmp	.L649
.L648:
	leaq	g_program(%rip), %rax
	addq	$48, %rax
	pushq	%rax
	leaq	g_program(%rip), %rax
	addq	$48, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$64, %rax
	pushq	%rax
	leaq	g_program(%rip), %rax
	addq	$56, %rax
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
	leaq	g_program(%rip), %rax
	addq	$56, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rcx
	imulq	$64, %rcx, %rcx
	pushq	%rcx
	leaq	g_program(%rip), %rax
	addq	$48, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	popq	%rcx
	addq	%rcx, %rax
	pushq	%rax
	leaq	-352(%rbp), %rax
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
	leaq	g_program(%rip), %rax
	addq	$56, %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
.L649:
	movq	-272(%rbp), %rax
	addq	$44, %rax
	pushq	%rax
	movq	$256, %rax
	pushq	%rax
	leaq	.LC38(%rip), %rax
	pushq	%rax
	leaq	-352(%rbp), %rax
	addq	$8, %rax
	movq	(%rax), %rdx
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
	movq	-272(%rbp), %rax
	addq	$40, %rax
	pushq	%rax
	leaq	-352(%rbp), %rax
	addq	$8, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$23, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	subq	$8, %rsp
	movl	$0, %eax
	call	type_def_index
	addq	$8, %rsp
	addq	$16, %rsp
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
	movl	$0, %eax
	call	skip_attributes
	addq	$0, %rsp
	movq	-272(%rbp), %rax
	jmp	.Lepi_353
.Lepi_353:
	leave
	ret
	.size	parse_enum_type, .-parse_enum_type
	.text
	.type	parse_enum_def, @function
parse_enum_def:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$16, %rsp
	movl	$0, %eax
	call	parse_enum_type
	addq	$0, %rsp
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
	je	.L651
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_354
.L651:
	leaq	.LC27(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	check_punct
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
	je	.L653
	movl	$0, %eax
	call	next_token
	addq	$0, %rsp
	movq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_354
.L653:
	movq	-8(%rbp), %rax
	pushq	%rax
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
	leaq	g_cur(%rip), %rax
	addq	$4, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	leaq	g_cur(%rip), %rax
	addq	$8, %rax
	movslq	(%rax), %rdx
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
	movq	40(%rsp), %rdi
	movq	32(%rsp), %rsi
	movq	24(%rsp), %rdx
	movq	16(%rsp), %rcx
	movq	8(%rsp), %r8
	movq	0(%rsp), %r9
	movl	$0, %eax
	call	parse_global_decl_after_type
	addq	$48, %rsp
	movq	%rax, %rdx
	testq	%rdx, %rdx
	setne	%dl
	movzbq	%dl, %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_354
.Lepi_354:
	leave
	ret
	.size	parse_enum_def, .-parse_enum_def
	.text
	.type	finish_typedef, @function
finish_typedef:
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
	movq	%r8, %rax
	movq	%rax, -40(%rbp)
	movq	-16(%rbp), %rax
	pushq	%rax
	movq	-24(%rbp), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	typedef_reg
	addq	$16, %rsp
	movq	-24(%rbp), %rax
	movq	%rax, -48(%rbp)
.L654:
	movq	-48(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L658
	movq	-48(%rbp), %rax
	addq	$24, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	xorq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L658:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L657
	movq	-48(%rbp), %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$20, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L659
	movq	-48(%rbp), %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$19, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L659:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L657:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L655
	movq	-48(%rbp), %rax
	addq	$304, %rax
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
	je	.L661
	jmp	.L656
.L661:
	movq	-8(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	xorq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L663
	movslq	-32(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movslq	-40(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	leaq	.LC54(%rip), %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	diag_error
	addq	$8, %rsp
	addq	$24, %rsp
	jmp	.Lepi_356
.L663:
	movq	$1, %rax
	pushq	%rax
	movq	$96, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	xcalloc
	addq	$16, %rsp
	movq	%rax, -56(%rbp)
	movq	-56(%rbp), %rax
	pushq	%rax
	movq	$15, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	movq	-56(%rbp), %rax
	addq	$4, %rax
	pushq	%rax
	movslq	-32(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	movq	-56(%rbp), %rax
	addq	$8, %rax
	pushq	%rax
	movslq	-40(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	movq	-56(%rbp), %rax
	addq	$32, %rax
	pushq	%rax
	movq	-24(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	-56(%rbp), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	block_add
	addq	$16, %rsp
	jmp	.Lepi_356
.L656:
	leaq	-48(%rbp), %rax
	pushq	%rax
	movq	-48(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	jmp	.L654
.L655:
.Lepi_356:
	leave
	ret
	.size	finish_typedef, .-finish_typedef
	.text
	.type	parse_typedef, @function
parse_typedef:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$1280, %rsp
	movq	%rdi, %rax
	movq	%rax, -8(%rbp)
	leaq	g_cur(%rip), %rax
	addq	$4, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -16(%rbp)
	leaq	g_cur(%rip), %rax
	addq	$8, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -24(%rbp)
	movl	$0, %eax
	call	skip_attributes
	addq	$0, %rsp
	movq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	parse_type
	addq	$8, %rsp
	addq	$8, %rsp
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
	je	.L665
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
	leaq	.LC55(%rip), %rax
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
	jmp	.Lepi_357
.L665:
	movl	$0, %eax
	call	skip_attributes
	addq	$0, %rsp
	leaq	.LC27(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	check_punct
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
	je	.L667
	movl	$0, %eax
	call	next_token
	addq	$0, %rsp
	movq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_357
.L667:
.L668:
	movq	-32(%rbp), %rax
	movq	%rax, -40(%rbp)
.L671:
	leaq	.LC28(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	accept_punct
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
	je	.L672
	leaq	-40(%rbp), %rax
	pushq	%rax
	movq	-40(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	movl	$0, %eax
	call	type_pointer_to
	addq	$8, %rsp
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	-40(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	parse_pointer_qualifiers
	addq	$8, %rsp
	addq	$8, %rsp
	jmp	.L671
.L672:
	leaq	.LC6(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	check_punct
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
	je	.L674
	leaq	g_lx(%rip), %rax
	movq	0(%rax), %rdx
	movq	%rdx, -64(%rbp)
	movq	8(%rax), %rdx
	movq	%rdx, -56(%rbp)
	movq	16(%rax), %rdx
	movq	%rdx, -48(%rbp)
	leaq	g_cur(%rip), %rax
	movq	0(%rax), %rdx
	movq	%rdx, -608(%rbp)
	movq	8(%rax), %rdx
	movq	%rdx, -600(%rbp)
	movq	16(%rax), %rdx
	movq	%rdx, -592(%rbp)
	movq	24(%rax), %rdx
	movq	%rdx, -584(%rbp)
	movq	32(%rax), %rdx
	movq	%rdx, -576(%rbp)
	movq	40(%rax), %rdx
	movq	%rdx, -568(%rbp)
	movq	48(%rax), %rdx
	movq	%rdx, -560(%rbp)
	movq	56(%rax), %rdx
	movq	%rdx, -552(%rbp)
	movq	64(%rax), %rdx
	movq	%rdx, -544(%rbp)
	movq	72(%rax), %rdx
	movq	%rdx, -536(%rbp)
	movq	80(%rax), %rdx
	movq	%rdx, -528(%rbp)
	movq	88(%rax), %rdx
	movq	%rdx, -520(%rbp)
	movq	96(%rax), %rdx
	movq	%rdx, -512(%rbp)
	movq	104(%rax), %rdx
	movq	%rdx, -504(%rbp)
	movq	112(%rax), %rdx
	movq	%rdx, -496(%rbp)
	movq	120(%rax), %rdx
	movq	%rdx, -488(%rbp)
	movq	128(%rax), %rdx
	movq	%rdx, -480(%rbp)
	movq	136(%rax), %rdx
	movq	%rdx, -472(%rbp)
	movq	144(%rax), %rdx
	movq	%rdx, -464(%rbp)
	movq	152(%rax), %rdx
	movq	%rdx, -456(%rbp)
	movq	160(%rax), %rdx
	movq	%rdx, -448(%rbp)
	movq	168(%rax), %rdx
	movq	%rdx, -440(%rbp)
	movq	176(%rax), %rdx
	movq	%rdx, -432(%rbp)
	movq	184(%rax), %rdx
	movq	%rdx, -424(%rbp)
	movq	192(%rax), %rdx
	movq	%rdx, -416(%rbp)
	movq	200(%rax), %rdx
	movq	%rdx, -408(%rbp)
	movq	208(%rax), %rdx
	movq	%rdx, -400(%rbp)
	movq	216(%rax), %rdx
	movq	%rdx, -392(%rbp)
	movq	224(%rax), %rdx
	movq	%rdx, -384(%rbp)
	movq	232(%rax), %rdx
	movq	%rdx, -376(%rbp)
	movq	240(%rax), %rdx
	movq	%rdx, -368(%rbp)
	movq	248(%rax), %rdx
	movq	%rdx, -360(%rbp)
	movq	256(%rax), %rdx
	movq	%rdx, -352(%rbp)
	movq	264(%rax), %rdx
	movq	%rdx, -344(%rbp)
	movq	272(%rax), %rdx
	movq	%rdx, -336(%rbp)
	movq	280(%rax), %rdx
	movq	%rdx, -328(%rbp)
	movq	288(%rax), %rdx
	movq	%rdx, -320(%rbp)
	movq	296(%rax), %rdx
	movq	%rdx, -312(%rbp)
	movq	304(%rax), %rdx
	movq	%rdx, -304(%rbp)
	movq	312(%rax), %rdx
	movq	%rdx, -296(%rbp)
	movq	320(%rax), %rdx
	movq	%rdx, -288(%rbp)
	movq	328(%rax), %rdx
	movq	%rdx, -280(%rbp)
	movq	336(%rax), %rdx
	movq	%rdx, -272(%rbp)
	movq	344(%rax), %rdx
	movq	%rdx, -264(%rbp)
	movq	352(%rax), %rdx
	movq	%rdx, -256(%rbp)
	movq	360(%rax), %rdx
	movq	%rdx, -248(%rbp)
	movq	368(%rax), %rdx
	movq	%rdx, -240(%rbp)
	movq	376(%rax), %rdx
	movq	%rdx, -232(%rbp)
	movq	384(%rax), %rdx
	movq	%rdx, -224(%rbp)
	movq	392(%rax), %rdx
	movq	%rdx, -216(%rbp)
	movq	400(%rax), %rdx
	movq	%rdx, -208(%rbp)
	movq	408(%rax), %rdx
	movq	%rdx, -200(%rbp)
	movq	416(%rax), %rdx
	movq	%rdx, -192(%rbp)
	movq	424(%rax), %rdx
	movq	%rdx, -184(%rbp)
	movq	432(%rax), %rdx
	movq	%rdx, -176(%rbp)
	movq	440(%rax), %rdx
	movq	%rdx, -168(%rbp)
	movq	448(%rax), %rdx
	movq	%rdx, -160(%rbp)
	movq	456(%rax), %rdx
	movq	%rdx, -152(%rbp)
	movq	464(%rax), %rdx
	movq	%rdx, -144(%rbp)
	movq	472(%rax), %rdx
	movq	%rdx, -136(%rbp)
	movq	480(%rax), %rdx
	movq	%rdx, -128(%rbp)
	movq	488(%rax), %rdx
	movq	%rdx, -120(%rbp)
	movq	496(%rax), %rdx
	movq	%rdx, -112(%rbp)
	movq	504(%rax), %rdx
	movq	%rdx, -104(%rbp)
	movq	512(%rax), %rdx
	movq	%rdx, -96(%rbp)
	movq	520(%rax), %rdx
	movq	%rdx, -88(%rbp)
	movq	528(%rax), %rdx
	movq	%rdx, -80(%rbp)
	movq	536(%rax), %rdx
	movq	%rdx, -72(%rbp)
	movl	$0, %eax
	call	next_token
	addq	$0, %rsp
	leaq	.LC28(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	check_punct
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
	je	.L676
	movq	$0, %rax
	movq	%rax, -616(%rbp)
	leaq	-616(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	parse_grouped_pointer_chain
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, -624(%rbp)
	leaq	g_cur(%rip), %rax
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
	je	.L678
	leaq	g_cur(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	tok_text
	addq	$8, %rsp
	addq	$8, %rsp
	pushq	%rax
	leaq	g_cur(%rip), %rax
	addq	$24, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	strndup
	addq	$16, %rsp
	movq	%rax, -632(%rbp)
	movl	$0, %eax
	call	next_token
	addq	$0, %rsp
	leaq	.LC7(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	check_punct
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
	je	.L680
	movl	$0, %eax
	call	next_token
	addq	$0, %rsp
	movq	-616(%rbp), %rax
	pushq	%rax
	movq	-40(%rbp), %rax
	pushq	%rax
	movq	$0, %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	finish_grouped_pointer_type
	addq	$8, %rsp
	addq	$24, %rsp
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	-632(%rbp), %rax
	pushq	%rax
	movq	-624(%rbp), %rax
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
	call	finish_typedef
	addq	$8, %rsp
	addq	$40, %rsp
	leaq	.LC36(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	accept_punct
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
	je	.L682
	jmp	.L670
.L682:
	jmp	.L669
.L680:
.L678:
.L676:
	leaq	g_cur(%rip), %rax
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
	je	.L684
	leaq	g_lx(%rip), %rax
	movq	0(%rax), %rdx
	movq	%rdx, -656(%rbp)
	movq	8(%rax), %rdx
	movq	%rdx, -648(%rbp)
	movq	16(%rax), %rdx
	movq	%rdx, -640(%rbp)
	leaq	g_cur(%rip), %rax
	movq	0(%rax), %rdx
	movq	%rdx, -1200(%rbp)
	movq	8(%rax), %rdx
	movq	%rdx, -1192(%rbp)
	movq	16(%rax), %rdx
	movq	%rdx, -1184(%rbp)
	movq	24(%rax), %rdx
	movq	%rdx, -1176(%rbp)
	movq	32(%rax), %rdx
	movq	%rdx, -1168(%rbp)
	movq	40(%rax), %rdx
	movq	%rdx, -1160(%rbp)
	movq	48(%rax), %rdx
	movq	%rdx, -1152(%rbp)
	movq	56(%rax), %rdx
	movq	%rdx, -1144(%rbp)
	movq	64(%rax), %rdx
	movq	%rdx, -1136(%rbp)
	movq	72(%rax), %rdx
	movq	%rdx, -1128(%rbp)
	movq	80(%rax), %rdx
	movq	%rdx, -1120(%rbp)
	movq	88(%rax), %rdx
	movq	%rdx, -1112(%rbp)
	movq	96(%rax), %rdx
	movq	%rdx, -1104(%rbp)
	movq	104(%rax), %rdx
	movq	%rdx, -1096(%rbp)
	movq	112(%rax), %rdx
	movq	%rdx, -1088(%rbp)
	movq	120(%rax), %rdx
	movq	%rdx, -1080(%rbp)
	movq	128(%rax), %rdx
	movq	%rdx, -1072(%rbp)
	movq	136(%rax), %rdx
	movq	%rdx, -1064(%rbp)
	movq	144(%rax), %rdx
	movq	%rdx, -1056(%rbp)
	movq	152(%rax), %rdx
	movq	%rdx, -1048(%rbp)
	movq	160(%rax), %rdx
	movq	%rdx, -1040(%rbp)
	movq	168(%rax), %rdx
	movq	%rdx, -1032(%rbp)
	movq	176(%rax), %rdx
	movq	%rdx, -1024(%rbp)
	movq	184(%rax), %rdx
	movq	%rdx, -1016(%rbp)
	movq	192(%rax), %rdx
	movq	%rdx, -1008(%rbp)
	movq	200(%rax), %rdx
	movq	%rdx, -1000(%rbp)
	movq	208(%rax), %rdx
	movq	%rdx, -992(%rbp)
	movq	216(%rax), %rdx
	movq	%rdx, -984(%rbp)
	movq	224(%rax), %rdx
	movq	%rdx, -976(%rbp)
	movq	232(%rax), %rdx
	movq	%rdx, -968(%rbp)
	movq	240(%rax), %rdx
	movq	%rdx, -960(%rbp)
	movq	248(%rax), %rdx
	movq	%rdx, -952(%rbp)
	movq	256(%rax), %rdx
	movq	%rdx, -944(%rbp)
	movq	264(%rax), %rdx
	movq	%rdx, -936(%rbp)
	movq	272(%rax), %rdx
	movq	%rdx, -928(%rbp)
	movq	280(%rax), %rdx
	movq	%rdx, -920(%rbp)
	movq	288(%rax), %rdx
	movq	%rdx, -912(%rbp)
	movq	296(%rax), %rdx
	movq	%rdx, -904(%rbp)
	movq	304(%rax), %rdx
	movq	%rdx, -896(%rbp)
	movq	312(%rax), %rdx
	movq	%rdx, -888(%rbp)
	movq	320(%rax), %rdx
	movq	%rdx, -880(%rbp)
	movq	328(%rax), %rdx
	movq	%rdx, -872(%rbp)
	movq	336(%rax), %rdx
	movq	%rdx, -864(%rbp)
	movq	344(%rax), %rdx
	movq	%rdx, -856(%rbp)
	movq	352(%rax), %rdx
	movq	%rdx, -848(%rbp)
	movq	360(%rax), %rdx
	movq	%rdx, -840(%rbp)
	movq	368(%rax), %rdx
	movq	%rdx, -832(%rbp)
	movq	376(%rax), %rdx
	movq	%rdx, -824(%rbp)
	movq	384(%rax), %rdx
	movq	%rdx, -816(%rbp)
	movq	392(%rax), %rdx
	movq	%rdx, -808(%rbp)
	movq	400(%rax), %rdx
	movq	%rdx, -800(%rbp)
	movq	408(%rax), %rdx
	movq	%rdx, -792(%rbp)
	movq	416(%rax), %rdx
	movq	%rdx, -784(%rbp)
	movq	424(%rax), %rdx
	movq	%rdx, -776(%rbp)
	movq	432(%rax), %rdx
	movq	%rdx, -768(%rbp)
	movq	440(%rax), %rdx
	movq	%rdx, -760(%rbp)
	movq	448(%rax), %rdx
	movq	%rdx, -752(%rbp)
	movq	456(%rax), %rdx
	movq	%rdx, -744(%rbp)
	movq	464(%rax), %rdx
	movq	%rdx, -736(%rbp)
	movq	472(%rax), %rdx
	movq	%rdx, -728(%rbp)
	movq	480(%rax), %rdx
	movq	%rdx, -720(%rbp)
	movq	488(%rax), %rdx
	movq	%rdx, -712(%rbp)
	movq	496(%rax), %rdx
	movq	%rdx, -704(%rbp)
	movq	504(%rax), %rdx
	movq	%rdx, -696(%rbp)
	movq	512(%rax), %rdx
	movq	%rdx, -688(%rbp)
	movq	520(%rax), %rdx
	movq	%rdx, -680(%rbp)
	movq	528(%rax), %rdx
	movq	%rdx, -672(%rbp)
	movq	536(%rax), %rdx
	movq	%rdx, -664(%rbp)
	movl	$0, %eax
	call	next_token
	addq	$0, %rsp
	leaq	.LC7(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	check_punct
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
	movq	%rax, -1208(%rbp)
	leaq	g_lx(%rip), %rax
	pushq	%rax
	leaq	-656(%rbp), %rax
	movq	%rax, %rsi
	popq	%rax
	movq	0(%rsi), %rdx
	movq	%rdx, 0(%rax)
	movq	8(%rsi), %rdx
	movq	%rdx, 8(%rax)
	movq	16(%rsi), %rdx
	movq	%rdx, 16(%rax)
	leaq	g_cur(%rip), %rax
	pushq	%rax
	leaq	-1200(%rbp), %rax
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
	movq	72(%rsi), %rdx
	movq	%rdx, 72(%rax)
	movq	80(%rsi), %rdx
	movq	%rdx, 80(%rax)
	movq	88(%rsi), %rdx
	movq	%rdx, 88(%rax)
	movq	96(%rsi), %rdx
	movq	%rdx, 96(%rax)
	movq	104(%rsi), %rdx
	movq	%rdx, 104(%rax)
	movq	112(%rsi), %rdx
	movq	%rdx, 112(%rax)
	movq	120(%rsi), %rdx
	movq	%rdx, 120(%rax)
	movq	128(%rsi), %rdx
	movq	%rdx, 128(%rax)
	movq	136(%rsi), %rdx
	movq	%rdx, 136(%rax)
	movq	144(%rsi), %rdx
	movq	%rdx, 144(%rax)
	movq	152(%rsi), %rdx
	movq	%rdx, 152(%rax)
	movq	160(%rsi), %rdx
	movq	%rdx, 160(%rax)
	movq	168(%rsi), %rdx
	movq	%rdx, 168(%rax)
	movq	176(%rsi), %rdx
	movq	%rdx, 176(%rax)
	movq	184(%rsi), %rdx
	movq	%rdx, 184(%rax)
	movq	192(%rsi), %rdx
	movq	%rdx, 192(%rax)
	movq	200(%rsi), %rdx
	movq	%rdx, 200(%rax)
	movq	208(%rsi), %rdx
	movq	%rdx, 208(%rax)
	movq	216(%rsi), %rdx
	movq	%rdx, 216(%rax)
	movq	224(%rsi), %rdx
	movq	%rdx, 224(%rax)
	movq	232(%rsi), %rdx
	movq	%rdx, 232(%rax)
	movq	240(%rsi), %rdx
	movq	%rdx, 240(%rax)
	movq	248(%rsi), %rdx
	movq	%rdx, 248(%rax)
	movq	256(%rsi), %rdx
	movq	%rdx, 256(%rax)
	movq	264(%rsi), %rdx
	movq	%rdx, 264(%rax)
	movq	272(%rsi), %rdx
	movq	%rdx, 272(%rax)
	movq	280(%rsi), %rdx
	movq	%rdx, 280(%rax)
	movq	288(%rsi), %rdx
	movq	%rdx, 288(%rax)
	movq	296(%rsi), %rdx
	movq	%rdx, 296(%rax)
	movq	304(%rsi), %rdx
	movq	%rdx, 304(%rax)
	movq	312(%rsi), %rdx
	movq	%rdx, 312(%rax)
	movq	320(%rsi), %rdx
	movq	%rdx, 320(%rax)
	movq	328(%rsi), %rdx
	movq	%rdx, 328(%rax)
	movq	336(%rsi), %rdx
	movq	%rdx, 336(%rax)
	movq	344(%rsi), %rdx
	movq	%rdx, 344(%rax)
	movq	352(%rsi), %rdx
	movq	%rdx, 352(%rax)
	movq	360(%rsi), %rdx
	movq	%rdx, 360(%rax)
	movq	368(%rsi), %rdx
	movq	%rdx, 368(%rax)
	movq	376(%rsi), %rdx
	movq	%rdx, 376(%rax)
	movq	384(%rsi), %rdx
	movq	%rdx, 384(%rax)
	movq	392(%rsi), %rdx
	movq	%rdx, 392(%rax)
	movq	400(%rsi), %rdx
	movq	%rdx, 400(%rax)
	movq	408(%rsi), %rdx
	movq	%rdx, 408(%rax)
	movq	416(%rsi), %rdx
	movq	%rdx, 416(%rax)
	movq	424(%rsi), %rdx
	movq	%rdx, 424(%rax)
	movq	432(%rsi), %rdx
	movq	%rdx, 432(%rax)
	movq	440(%rsi), %rdx
	movq	%rdx, 440(%rax)
	movq	448(%rsi), %rdx
	movq	%rdx, 448(%rax)
	movq	456(%rsi), %rdx
	movq	%rdx, 456(%rax)
	movq	464(%rsi), %rdx
	movq	%rdx, 464(%rax)
	movq	472(%rsi), %rdx
	movq	%rdx, 472(%rax)
	movq	480(%rsi), %rdx
	movq	%rdx, 480(%rax)
	movq	488(%rsi), %rdx
	movq	%rdx, 488(%rax)
	movq	496(%rsi), %rdx
	movq	%rdx, 496(%rax)
	movq	504(%rsi), %rdx
	movq	%rdx, 504(%rax)
	movq	512(%rsi), %rdx
	movq	%rdx, 512(%rax)
	movq	520(%rsi), %rdx
	movq	%rdx, 520(%rax)
	movq	528(%rsi), %rdx
	movq	%rdx, 528(%rax)
	movq	536(%rsi), %rdx
	movq	%rdx, 536(%rax)
	movzbl	-1208(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L686
	leaq	g_cur(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	tok_text
	addq	$8, %rsp
	addq	$8, %rsp
	pushq	%rax
	leaq	g_cur(%rip), %rax
	addq	$24, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	strndup
	addq	$16, %rsp
	movq	%rax, -1216(%rbp)
	movl	$0, %eax
	call	next_token
	addq	$0, %rsp
	movl	$0, %eax
	call	next_token
	addq	$0, %rsp
	movq	$24, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	type_make
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, -1224(%rbp)
	movq	-1224(%rbp), %rax
	addq	$16, %rax
	pushq	%rax
	movq	-40(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	leaq	.LC6(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	check_punct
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
	je	.L688
	leaq	g_cur(%rip), %rax
	addq	$4, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -1232(%rbp)
	leaq	g_cur(%rip), %rax
	addq	$8, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -1240(%rbp)
	movl	$0, %eax
	call	next_token
	addq	$0, %rsp
	movq	-1224(%rbp), %rax
	addq	$24, %rax
	pushq	%rax
	movq	-40(%rbp), %rax
	pushq	%rax
	movq	-1216(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	strdup
	addq	$8, %rsp
	addq	$8, %rsp
	pushq	%rax
	movslq	-1232(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movslq	-1240(%rbp), %rax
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
	call	parse_params_after_lparen
	addq	$8, %rsp
	addq	$32, %rsp
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
.L688:
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	-1216(%rbp), %rax
	pushq	%rax
	movq	-1224(%rbp), %rax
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
	call	finish_typedef
	addq	$8, %rsp
	addq	$40, %rsp
	leaq	.LC36(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	accept_punct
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
	jmp	.L670
.L690:
	jmp	.L669
.L686:
.L684:
	leaq	g_lx(%rip), %rax
	pushq	%rax
	leaq	-64(%rbp), %rax
	movq	%rax, %rsi
	popq	%rax
	movq	0(%rsi), %rdx
	movq	%rdx, 0(%rax)
	movq	8(%rsi), %rdx
	movq	%rdx, 8(%rax)
	movq	16(%rsi), %rdx
	movq	%rdx, 16(%rax)
	leaq	g_cur(%rip), %rax
	pushq	%rax
	leaq	-608(%rbp), %rax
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
	movq	72(%rsi), %rdx
	movq	%rdx, 72(%rax)
	movq	80(%rsi), %rdx
	movq	%rdx, 80(%rax)
	movq	88(%rsi), %rdx
	movq	%rdx, 88(%rax)
	movq	96(%rsi), %rdx
	movq	%rdx, 96(%rax)
	movq	104(%rsi), %rdx
	movq	%rdx, 104(%rax)
	movq	112(%rsi), %rdx
	movq	%rdx, 112(%rax)
	movq	120(%rsi), %rdx
	movq	%rdx, 120(%rax)
	movq	128(%rsi), %rdx
	movq	%rdx, 128(%rax)
	movq	136(%rsi), %rdx
	movq	%rdx, 136(%rax)
	movq	144(%rsi), %rdx
	movq	%rdx, 144(%rax)
	movq	152(%rsi), %rdx
	movq	%rdx, 152(%rax)
	movq	160(%rsi), %rdx
	movq	%rdx, 160(%rax)
	movq	168(%rsi), %rdx
	movq	%rdx, 168(%rax)
	movq	176(%rsi), %rdx
	movq	%rdx, 176(%rax)
	movq	184(%rsi), %rdx
	movq	%rdx, 184(%rax)
	movq	192(%rsi), %rdx
	movq	%rdx, 192(%rax)
	movq	200(%rsi), %rdx
	movq	%rdx, 200(%rax)
	movq	208(%rsi), %rdx
	movq	%rdx, 208(%rax)
	movq	216(%rsi), %rdx
	movq	%rdx, 216(%rax)
	movq	224(%rsi), %rdx
	movq	%rdx, 224(%rax)
	movq	232(%rsi), %rdx
	movq	%rdx, 232(%rax)
	movq	240(%rsi), %rdx
	movq	%rdx, 240(%rax)
	movq	248(%rsi), %rdx
	movq	%rdx, 248(%rax)
	movq	256(%rsi), %rdx
	movq	%rdx, 256(%rax)
	movq	264(%rsi), %rdx
	movq	%rdx, 264(%rax)
	movq	272(%rsi), %rdx
	movq	%rdx, 272(%rax)
	movq	280(%rsi), %rdx
	movq	%rdx, 280(%rax)
	movq	288(%rsi), %rdx
	movq	%rdx, 288(%rax)
	movq	296(%rsi), %rdx
	movq	%rdx, 296(%rax)
	movq	304(%rsi), %rdx
	movq	%rdx, 304(%rax)
	movq	312(%rsi), %rdx
	movq	%rdx, 312(%rax)
	movq	320(%rsi), %rdx
	movq	%rdx, 320(%rax)
	movq	328(%rsi), %rdx
	movq	%rdx, 328(%rax)
	movq	336(%rsi), %rdx
	movq	%rdx, 336(%rax)
	movq	344(%rsi), %rdx
	movq	%rdx, 344(%rax)
	movq	352(%rsi), %rdx
	movq	%rdx, 352(%rax)
	movq	360(%rsi), %rdx
	movq	%rdx, 360(%rax)
	movq	368(%rsi), %rdx
	movq	%rdx, 368(%rax)
	movq	376(%rsi), %rdx
	movq	%rdx, 376(%rax)
	movq	384(%rsi), %rdx
	movq	%rdx, 384(%rax)
	movq	392(%rsi), %rdx
	movq	%rdx, 392(%rax)
	movq	400(%rsi), %rdx
	movq	%rdx, 400(%rax)
	movq	408(%rsi), %rdx
	movq	%rdx, 408(%rax)
	movq	416(%rsi), %rdx
	movq	%rdx, 416(%rax)
	movq	424(%rsi), %rdx
	movq	%rdx, 424(%rax)
	movq	432(%rsi), %rdx
	movq	%rdx, 432(%rax)
	movq	440(%rsi), %rdx
	movq	%rdx, 440(%rax)
	movq	448(%rsi), %rdx
	movq	%rdx, 448(%rax)
	movq	456(%rsi), %rdx
	movq	%rdx, 456(%rax)
	movq	464(%rsi), %rdx
	movq	%rdx, 464(%rax)
	movq	472(%rsi), %rdx
	movq	%rdx, 472(%rax)
	movq	480(%rsi), %rdx
	movq	%rdx, 480(%rax)
	movq	488(%rsi), %rdx
	movq	%rdx, 488(%rax)
	movq	496(%rsi), %rdx
	movq	%rdx, 496(%rax)
	movq	504(%rsi), %rdx
	movq	%rdx, 504(%rax)
	movq	512(%rsi), %rdx
	movq	%rdx, 512(%rax)
	movq	520(%rsi), %rdx
	movq	%rdx, 520(%rax)
	movq	528(%rsi), %rdx
	movq	%rdx, 528(%rax)
	movq	536(%rsi), %rdx
	movq	%rdx, 536(%rax)
.L674:
	leaq	g_cur(%rip), %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$1, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L692
	leaq	g_cur(%rip), %rax
	addq	$4, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	leaq	g_cur(%rip), %rax
	addq	$8, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	leaq	.LC56(%rip), %rax
	pushq	%rax
	leaq	g_cur(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	movl	$0, %eax
	call	tok_len
	addq	$8, %rsp
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	leaq	g_cur(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	tok_text
	addq	$8, %rsp
	addq	$8, %rsp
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
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_357
.L692:
	leaq	g_cur(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	tok_text
	addq	$8, %rsp
	addq	$8, %rsp
	pushq	%rax
	leaq	g_cur(%rip), %rax
	addq	$24, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	strndup
	addq	$16, %rsp
	movq	%rax, -1248(%rbp)
	movl	$0, %eax
	call	next_token
	addq	$0, %rsp
	movl	$0, %eax
	call	skip_attributes
	addq	$0, %rsp
	movq	-40(%rbp), %rax
	pushq	%rax
	movq	$0, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	parse_abstract_array_suffix
	addq	$16, %rsp
	movq	%rax, -1256(%rbp)
	leaq	.LC6(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	check_punct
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
	je	.L694
	leaq	g_cur(%rip), %rax
	addq	$4, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -1264(%rbp)
	leaq	g_cur(%rip), %rax
	addq	$8, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -1272(%rbp)
	movl	$0, %eax
	call	next_token
	addq	$0, %rsp
	movq	$24, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	type_make
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, -1280(%rbp)
	movq	-1280(%rbp), %rax
	addq	$16, %rax
	pushq	%rax
	movq	-1256(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	-1280(%rbp), %rax
	addq	$24, %rax
	pushq	%rax
	movq	-1256(%rbp), %rax
	pushq	%rax
	movq	-1248(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	strdup
	addq	$8, %rsp
	addq	$8, %rsp
	pushq	%rax
	movslq	-1264(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movslq	-1272(%rbp), %rax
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
	call	parse_params_after_lparen
	addq	$8, %rsp
	addq	$32, %rsp
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	leaq	-1256(%rbp), %rax
	pushq	%rax
	movq	-1280(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
.L694:
	movl	$0, %eax
	call	skip_attributes
	addq	$0, %rsp
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	-1248(%rbp), %rax
	pushq	%rax
	movq	-1256(%rbp), %rax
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
	call	finish_typedef
	addq	$8, %rsp
	addq	$40, %rsp
	leaq	.LC36(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	accept_punct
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
	je	.L696
	jmp	.L670
.L696:
	jmp	.L669
.L670:
	jmp	.L668
.L669:
	leaq	.LC27(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	expect_punct
	addq	$8, %rsp
	addq	$8, %rsp
	movq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_357
.Lepi_357:
	leave
	ret
	.size	parse_typedef, .-parse_typedef
	.text
	.type	parse_cv_qualifiers, @function
parse_cv_qualifiers:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$16, %rsp
	movq	$0, %rax
	movq	%rax, %rdx
	movl	%edx, %edx
	movq	%rdx, %rax
	movq	%rax, -8(%rbp)
.L697:
	leaq	.LC57(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	accept_kw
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
	jne	.L703
	leaq	.LC58(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	accept_kw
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
.L703:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L702
	leaq	.LC59(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	accept_kw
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
.L702:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L700
	leaq	-8(%rbp), %rax
	pushq	%rax
	movl	(%rax), %edx
	pushq	%rdx
	movq	$1, %rax
	movq	%rax, %rcx
	popq	%rax
	movl	%eax, %eax
	movl	%ecx, %ecx
	orq	%rcx, %rax
	movq	%rax, %rdx
	movl	%edx, %edx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, %edx
	movl	%edx, (%rax)
	movq	%rdx, %rax
	jmp	.L701
.L700:
	leaq	.LC60(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	accept_kw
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
	jne	.L707
	leaq	.LC61(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	accept_kw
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
.L707:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L706
	leaq	.LC62(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	accept_kw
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
.L706:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L704
	leaq	-8(%rbp), %rax
	pushq	%rax
	movl	(%rax), %edx
	pushq	%rdx
	movq	$2, %rax
	movq	%rax, %rcx
	popq	%rax
	movl	%eax, %eax
	movl	%ecx, %ecx
	orq	%rcx, %rax
	movq	%rax, %rdx
	movl	%edx, %edx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, %edx
	movl	%edx, (%rax)
	movq	%rdx, %rax
	jmp	.L705
.L704:
	leaq	.LC63(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	accept_kw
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
	jne	.L711
	leaq	.LC64(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	accept_kw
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
.L711:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L710
	leaq	.LC65(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	accept_kw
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
.L710:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L708
	leaq	-8(%rbp), %rax
	pushq	%rax
	movl	(%rax), %edx
	pushq	%rdx
	movq	$4, %rax
	movq	%rax, %rcx
	popq	%rax
	movl	%eax, %eax
	movl	%ecx, %ecx
	orq	%rcx, %rax
	movq	%rax, %rdx
	movl	%edx, %edx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, %edx
	movl	%edx, (%rax)
	movq	%rdx, %rax
	jmp	.L709
.L708:
	movl	-8(%rbp), %eax
	movq	%rax, %rdx
	movl	%edx, %edx
	movq	%rdx, %rax
	jmp	.Lepi_359
.L709:
.L705:
.L701:
.L699:
	jmp	.L697
.L698:
.Lepi_359:
	leave
	ret
	.size	parse_cv_qualifiers, .-parse_cv_qualifiers
	.text
	.type	parse_type, @function
parse_type:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$64, %rsp
	movq	%rdi, %rax
	movq	%rax, -8(%rbp)
	movl	$0, %eax
	call	parse_cv_qualifiers
	addq	$0, %rsp
	movq	%rax, %rdx
	movl	%edx, %edx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movl	%edx, %edx
	movq	%rdx, %rax
	movq	%rax, -16(%rbp)
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, -24(%rbp)
.L712:
	leaq	.LC11(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	accept_kw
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
	je	.L713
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
	leaq	.LC6(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	accept_punct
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
	je	.L715
	movl	$0, %eax
	call	parse_type_name
	addq	$0, %rsp
	movq	%rax, -32(%rbp)
	leaq	.LC7(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	expect_punct
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	-16(%rbp), %rax
	pushq	%rax
	movl	(%rax), %edx
	pushq	%rdx
	movl	$0, %eax
	call	parse_cv_qualifiers
	addq	$0, %rsp
	movq	%rax, %rdx
	movl	%edx, %edx
	movq	%rdx, %rax
	movq	%rax, %rcx
	popq	%rax
	movl	%eax, %eax
	movl	%ecx, %ecx
	orq	%rcx, %rax
	movq	%rax, %rdx
	movl	%edx, %edx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, %edx
	movl	%edx, (%rax)
	movq	%rdx, %rax
	movq	-32(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	xorq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L717
	movq	$0, %rax
	jmp	.Lepi_360
.L717:
	movq	$312, %rax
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
	movq	-32(%rbp), %rax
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
	movq	72(%rsi), %rdx
	movq	%rdx, 72(%rax)
	movq	80(%rsi), %rdx
	movq	%rdx, 80(%rax)
	movq	88(%rsi), %rdx
	movq	%rdx, 88(%rax)
	movq	96(%rsi), %rdx
	movq	%rdx, 96(%rax)
	movq	104(%rsi), %rdx
	movq	%rdx, 104(%rax)
	movq	112(%rsi), %rdx
	movq	%rdx, 112(%rax)
	movq	120(%rsi), %rdx
	movq	%rdx, 120(%rax)
	movq	128(%rsi), %rdx
	movq	%rdx, 128(%rax)
	movq	136(%rsi), %rdx
	movq	%rdx, 136(%rax)
	movq	144(%rsi), %rdx
	movq	%rdx, 144(%rax)
	movq	152(%rsi), %rdx
	movq	%rdx, 152(%rax)
	movq	160(%rsi), %rdx
	movq	%rdx, 160(%rax)
	movq	168(%rsi), %rdx
	movq	%rdx, 168(%rax)
	movq	176(%rsi), %rdx
	movq	%rdx, 176(%rax)
	movq	184(%rsi), %rdx
	movq	%rdx, 184(%rax)
	movq	192(%rsi), %rdx
	movq	%rdx, 192(%rax)
	movq	200(%rsi), %rdx
	movq	%rdx, 200(%rax)
	movq	208(%rsi), %rdx
	movq	%rdx, 208(%rax)
	movq	216(%rsi), %rdx
	movq	%rdx, 216(%rax)
	movq	224(%rsi), %rdx
	movq	%rdx, 224(%rax)
	movq	232(%rsi), %rdx
	movq	%rdx, 232(%rax)
	movq	240(%rsi), %rdx
	movq	%rdx, 240(%rax)
	movq	248(%rsi), %rdx
	movq	%rdx, 248(%rax)
	movq	256(%rsi), %rdx
	movq	%rdx, 256(%rax)
	movq	264(%rsi), %rdx
	movq	%rdx, 264(%rax)
	movq	272(%rsi), %rdx
	movq	%rdx, 272(%rax)
	movq	280(%rsi), %rdx
	movq	%rdx, 280(%rax)
	movq	288(%rsi), %rdx
	movq	%rdx, 288(%rax)
	movq	296(%rsi), %rdx
	movq	%rdx, 296(%rax)
	movq	304(%rsi), %rdx
	movq	%rdx, 304(%rax)
	movq	-40(%rbp), %rax
	addq	$9, %rax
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
	pushq	%rax
	movl	-16(%rbp), %eax
	movq	%rax, %rdx
	movl	%edx, %edx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	type_add_qualifiers
	addq	$16, %rsp
	jmp	.Lepi_360
.L715:
	leaq	-16(%rbp), %rax
	pushq	%rax
	movl	(%rax), %edx
	pushq	%rdx
	movl	$0, %eax
	call	parse_cv_qualifiers
	addq	$0, %rsp
	movq	%rax, %rdx
	movl	%edx, %edx
	movq	%rdx, %rax
	movq	%rax, %rcx
	popq	%rax
	movl	%eax, %eax
	movl	%ecx, %ecx
	orq	%rcx, %rax
	movq	%rax, %rdx
	movl	%edx, %edx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, %edx
	movl	%edx, (%rax)
	movq	%rdx, %rax
	jmp	.L712
.L713:
	movzbl	-8(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	parse_type_inner
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, -48(%rbp)
	movq	-48(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	xorq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L719
	movq	$0, %rax
	jmp	.Lepi_360
.L719:
	leaq	-16(%rbp), %rax
	pushq	%rax
	movl	(%rax), %edx
	pushq	%rdx
	movl	$0, %eax
	call	parse_cv_qualifiers
	addq	$0, %rsp
	movq	%rax, %rdx
	movl	%edx, %edx
	movq	%rdx, %rax
	movq	%rax, %rcx
	popq	%rax
	movl	%eax, %eax
	movl	%ecx, %ecx
	orq	%rcx, %rax
	movq	%rax, %rdx
	movl	%edx, %edx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, %edx
	movl	%edx, (%rax)
	movq	%rdx, %rax
	movzbl	-24(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L722
	movq	-48(%rbp), %rax
	addq	$9, %rax
	movzbl	(%rax), %edx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	xorq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L722:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L721
	movq	$312, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	xmalloc
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, -56(%rbp)
	movq	-56(%rbp), %rax
	pushq	%rax
	movq	-48(%rbp), %rax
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
	movq	72(%rsi), %rdx
	movq	%rdx, 72(%rax)
	movq	80(%rsi), %rdx
	movq	%rdx, 80(%rax)
	movq	88(%rsi), %rdx
	movq	%rdx, 88(%rax)
	movq	96(%rsi), %rdx
	movq	%rdx, 96(%rax)
	movq	104(%rsi), %rdx
	movq	%rdx, 104(%rax)
	movq	112(%rsi), %rdx
	movq	%rdx, 112(%rax)
	movq	120(%rsi), %rdx
	movq	%rdx, 120(%rax)
	movq	128(%rsi), %rdx
	movq	%rdx, 128(%rax)
	movq	136(%rsi), %rdx
	movq	%rdx, 136(%rax)
	movq	144(%rsi), %rdx
	movq	%rdx, 144(%rax)
	movq	152(%rsi), %rdx
	movq	%rdx, 152(%rax)
	movq	160(%rsi), %rdx
	movq	%rdx, 160(%rax)
	movq	168(%rsi), %rdx
	movq	%rdx, 168(%rax)
	movq	176(%rsi), %rdx
	movq	%rdx, 176(%rax)
	movq	184(%rsi), %rdx
	movq	%rdx, 184(%rax)
	movq	192(%rsi), %rdx
	movq	%rdx, 192(%rax)
	movq	200(%rsi), %rdx
	movq	%rdx, 200(%rax)
	movq	208(%rsi), %rdx
	movq	%rdx, 208(%rax)
	movq	216(%rsi), %rdx
	movq	%rdx, 216(%rax)
	movq	224(%rsi), %rdx
	movq	%rdx, 224(%rax)
	movq	232(%rsi), %rdx
	movq	%rdx, 232(%rax)
	movq	240(%rsi), %rdx
	movq	%rdx, 240(%rax)
	movq	248(%rsi), %rdx
	movq	%rdx, 248(%rax)
	movq	256(%rsi), %rdx
	movq	%rdx, 256(%rax)
	movq	264(%rsi), %rdx
	movq	%rdx, 264(%rax)
	movq	272(%rsi), %rdx
	movq	%rdx, 272(%rax)
	movq	280(%rsi), %rdx
	movq	%rdx, 280(%rax)
	movq	288(%rsi), %rdx
	movq	%rdx, 288(%rax)
	movq	296(%rsi), %rdx
	movq	%rdx, 296(%rax)
	movq	304(%rsi), %rdx
	movq	%rdx, 304(%rax)
	movq	-56(%rbp), %rax
	addq	$9, %rax
	pushq	%rax
	movq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, %rdx
	popq	%rax
	movb	%dl, (%rax)
	movq	%rdx, %rax
	leaq	-48(%rbp), %rax
	pushq	%rax
	movq	-56(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
.L721:
	movq	-48(%rbp), %rax
	pushq	%rax
	movl	-16(%rbp), %eax
	movq	%rax, %rdx
	movl	%edx, %edx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	type_add_qualifiers
	addq	$16, %rsp
	jmp	.Lepi_360
.Lepi_360:
	leave
	ret
	.size	parse_type, .-parse_type
	.text
	.type	unqualified_type, @function
unqualified_type:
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
	jne	.L725
	movq	-8(%rbp), %rax
	addq	$12, %rax
	movl	(%rax), %edx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	xorq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L727
	movq	-8(%rbp), %rax
	addq	$9, %rax
	movzbl	(%rax), %edx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	xorq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L727:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L726
	movq	-8(%rbp), %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$20, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L726:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L725:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L724
	movq	-8(%rbp), %rax
	jmp	.Lepi_361
.L724:
	movq	$312, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	xmalloc
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, -16(%rbp)
	movq	-16(%rbp), %rax
	pushq	%rax
	movq	-8(%rbp), %rax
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
	movq	72(%rsi), %rdx
	movq	%rdx, 72(%rax)
	movq	80(%rsi), %rdx
	movq	%rdx, 80(%rax)
	movq	88(%rsi), %rdx
	movq	%rdx, 88(%rax)
	movq	96(%rsi), %rdx
	movq	%rdx, 96(%rax)
	movq	104(%rsi), %rdx
	movq	%rdx, 104(%rax)
	movq	112(%rsi), %rdx
	movq	%rdx, 112(%rax)
	movq	120(%rsi), %rdx
	movq	%rdx, 120(%rax)
	movq	128(%rsi), %rdx
	movq	%rdx, 128(%rax)
	movq	136(%rsi), %rdx
	movq	%rdx, 136(%rax)
	movq	144(%rsi), %rdx
	movq	%rdx, 144(%rax)
	movq	152(%rsi), %rdx
	movq	%rdx, 152(%rax)
	movq	160(%rsi), %rdx
	movq	%rdx, 160(%rax)
	movq	168(%rsi), %rdx
	movq	%rdx, 168(%rax)
	movq	176(%rsi), %rdx
	movq	%rdx, 176(%rax)
	movq	184(%rsi), %rdx
	movq	%rdx, 184(%rax)
	movq	192(%rsi), %rdx
	movq	%rdx, 192(%rax)
	movq	200(%rsi), %rdx
	movq	%rdx, 200(%rax)
	movq	208(%rsi), %rdx
	movq	%rdx, 208(%rax)
	movq	216(%rsi), %rdx
	movq	%rdx, 216(%rax)
	movq	224(%rsi), %rdx
	movq	%rdx, 224(%rax)
	movq	232(%rsi), %rdx
	movq	%rdx, 232(%rax)
	movq	240(%rsi), %rdx
	movq	%rdx, 240(%rax)
	movq	248(%rsi), %rdx
	movq	%rdx, 248(%rax)
	movq	256(%rsi), %rdx
	movq	%rdx, 256(%rax)
	movq	264(%rsi), %rdx
	movq	%rdx, 264(%rax)
	movq	272(%rsi), %rdx
	movq	%rdx, 272(%rax)
	movq	280(%rsi), %rdx
	movq	%rdx, 280(%rax)
	movq	288(%rsi), %rdx
	movq	%rdx, 288(%rax)
	movq	296(%rsi), %rdx
	movq	%rdx, 296(%rax)
	movq	304(%rsi), %rdx
	movq	%rdx, 304(%rax)
	movq	-16(%rbp), %rax
	addq	$12, %rax
	pushq	%rax
	movq	$0, %rax
	movq	%rax, %rdx
	movl	%edx, %edx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	movq	-16(%rbp), %rax
	addq	$9, %rax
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
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$20, %rax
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
	movq	-16(%rbp), %rax
	addq	$16, %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	movl	$0, %eax
	call	unqualified_type
	addq	$8, %rsp
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
.L729:
	movq	-16(%rbp), %rax
	jmp	.Lepi_361
.Lepi_361:
	leave
	ret
	.size	unqualified_type, .-unqualified_type
	.text
	.type	parse_type_inner, @function
parse_type_inner:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$1280, %rsp
	movq	%rdi, %rax
	movq	%rax, -8(%rbp)
	leaq	.LC66(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	accept_kw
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
	je	.L731
	leaq	g_lx(%rip), %rax
	movq	0(%rax), %rdx
	movq	%rdx, -32(%rbp)
	movq	8(%rax), %rdx
	movq	%rdx, -24(%rbp)
	movq	16(%rax), %rdx
	movq	%rdx, -16(%rbp)
	leaq	g_cur(%rip), %rax
	movq	0(%rax), %rdx
	movq	%rdx, -576(%rbp)
	movq	8(%rax), %rdx
	movq	%rdx, -568(%rbp)
	movq	16(%rax), %rdx
	movq	%rdx, -560(%rbp)
	movq	24(%rax), %rdx
	movq	%rdx, -552(%rbp)
	movq	32(%rax), %rdx
	movq	%rdx, -544(%rbp)
	movq	40(%rax), %rdx
	movq	%rdx, -536(%rbp)
	movq	48(%rax), %rdx
	movq	%rdx, -528(%rbp)
	movq	56(%rax), %rdx
	movq	%rdx, -520(%rbp)
	movq	64(%rax), %rdx
	movq	%rdx, -512(%rbp)
	movq	72(%rax), %rdx
	movq	%rdx, -504(%rbp)
	movq	80(%rax), %rdx
	movq	%rdx, -496(%rbp)
	movq	88(%rax), %rdx
	movq	%rdx, -488(%rbp)
	movq	96(%rax), %rdx
	movq	%rdx, -480(%rbp)
	movq	104(%rax), %rdx
	movq	%rdx, -472(%rbp)
	movq	112(%rax), %rdx
	movq	%rdx, -464(%rbp)
	movq	120(%rax), %rdx
	movq	%rdx, -456(%rbp)
	movq	128(%rax), %rdx
	movq	%rdx, -448(%rbp)
	movq	136(%rax), %rdx
	movq	%rdx, -440(%rbp)
	movq	144(%rax), %rdx
	movq	%rdx, -432(%rbp)
	movq	152(%rax), %rdx
	movq	%rdx, -424(%rbp)
	movq	160(%rax), %rdx
	movq	%rdx, -416(%rbp)
	movq	168(%rax), %rdx
	movq	%rdx, -408(%rbp)
	movq	176(%rax), %rdx
	movq	%rdx, -400(%rbp)
	movq	184(%rax), %rdx
	movq	%rdx, -392(%rbp)
	movq	192(%rax), %rdx
	movq	%rdx, -384(%rbp)
	movq	200(%rax), %rdx
	movq	%rdx, -376(%rbp)
	movq	208(%rax), %rdx
	movq	%rdx, -368(%rbp)
	movq	216(%rax), %rdx
	movq	%rdx, -360(%rbp)
	movq	224(%rax), %rdx
	movq	%rdx, -352(%rbp)
	movq	232(%rax), %rdx
	movq	%rdx, -344(%rbp)
	movq	240(%rax), %rdx
	movq	%rdx, -336(%rbp)
	movq	248(%rax), %rdx
	movq	%rdx, -328(%rbp)
	movq	256(%rax), %rdx
	movq	%rdx, -320(%rbp)
	movq	264(%rax), %rdx
	movq	%rdx, -312(%rbp)
	movq	272(%rax), %rdx
	movq	%rdx, -304(%rbp)
	movq	280(%rax), %rdx
	movq	%rdx, -296(%rbp)
	movq	288(%rax), %rdx
	movq	%rdx, -288(%rbp)
	movq	296(%rax), %rdx
	movq	%rdx, -280(%rbp)
	movq	304(%rax), %rdx
	movq	%rdx, -272(%rbp)
	movq	312(%rax), %rdx
	movq	%rdx, -264(%rbp)
	movq	320(%rax), %rdx
	movq	%rdx, -256(%rbp)
	movq	328(%rax), %rdx
	movq	%rdx, -248(%rbp)
	movq	336(%rax), %rdx
	movq	%rdx, -240(%rbp)
	movq	344(%rax), %rdx
	movq	%rdx, -232(%rbp)
	movq	352(%rax), %rdx
	movq	%rdx, -224(%rbp)
	movq	360(%rax), %rdx
	movq	%rdx, -216(%rbp)
	movq	368(%rax), %rdx
	movq	%rdx, -208(%rbp)
	movq	376(%rax), %rdx
	movq	%rdx, -200(%rbp)
	movq	384(%rax), %rdx
	movq	%rdx, -192(%rbp)
	movq	392(%rax), %rdx
	movq	%rdx, -184(%rbp)
	movq	400(%rax), %rdx
	movq	%rdx, -176(%rbp)
	movq	408(%rax), %rdx
	movq	%rdx, -168(%rbp)
	movq	416(%rax), %rdx
	movq	%rdx, -160(%rbp)
	movq	424(%rax), %rdx
	movq	%rdx, -152(%rbp)
	movq	432(%rax), %rdx
	movq	%rdx, -144(%rbp)
	movq	440(%rax), %rdx
	movq	%rdx, -136(%rbp)
	movq	448(%rax), %rdx
	movq	%rdx, -128(%rbp)
	movq	456(%rax), %rdx
	movq	%rdx, -120(%rbp)
	movq	464(%rax), %rdx
	movq	%rdx, -112(%rbp)
	movq	472(%rax), %rdx
	movq	%rdx, -104(%rbp)
	movq	480(%rax), %rdx
	movq	%rdx, -96(%rbp)
	movq	488(%rax), %rdx
	movq	%rdx, -88(%rbp)
	movq	496(%rax), %rdx
	movq	%rdx, -80(%rbp)
	movq	504(%rax), %rdx
	movq	%rdx, -72(%rbp)
	movq	512(%rax), %rdx
	movq	%rdx, -64(%rbp)
	movq	520(%rax), %rdx
	movq	%rdx, -56(%rbp)
	movq	528(%rax), %rdx
	movq	%rdx, -48(%rbp)
	movq	536(%rax), %rdx
	movq	%rdx, -40(%rbp)
	movzbl	-8(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	parse_type
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, -584(%rbp)
	movq	-584(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L733
	movq	-584(%rbp), %rax
	jmp	.Lepi_362
.L733:
	leaq	g_lx(%rip), %rax
	pushq	%rax
	leaq	-32(%rbp), %rax
	movq	%rax, %rsi
	popq	%rax
	movq	0(%rsi), %rdx
	movq	%rdx, 0(%rax)
	movq	8(%rsi), %rdx
	movq	%rdx, 8(%rax)
	movq	16(%rsi), %rdx
	movq	%rdx, 16(%rax)
	leaq	g_cur(%rip), %rax
	pushq	%rax
	leaq	-576(%rbp), %rax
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
	movq	72(%rsi), %rdx
	movq	%rdx, 72(%rax)
	movq	80(%rsi), %rdx
	movq	%rdx, 80(%rax)
	movq	88(%rsi), %rdx
	movq	%rdx, 88(%rax)
	movq	96(%rsi), %rdx
	movq	%rdx, 96(%rax)
	movq	104(%rsi), %rdx
	movq	%rdx, 104(%rax)
	movq	112(%rsi), %rdx
	movq	%rdx, 112(%rax)
	movq	120(%rsi), %rdx
	movq	%rdx, 120(%rax)
	movq	128(%rsi), %rdx
	movq	%rdx, 128(%rax)
	movq	136(%rsi), %rdx
	movq	%rdx, 136(%rax)
	movq	144(%rsi), %rdx
	movq	%rdx, 144(%rax)
	movq	152(%rsi), %rdx
	movq	%rdx, 152(%rax)
	movq	160(%rsi), %rdx
	movq	%rdx, 160(%rax)
	movq	168(%rsi), %rdx
	movq	%rdx, 168(%rax)
	movq	176(%rsi), %rdx
	movq	%rdx, 176(%rax)
	movq	184(%rsi), %rdx
	movq	%rdx, 184(%rax)
	movq	192(%rsi), %rdx
	movq	%rdx, 192(%rax)
	movq	200(%rsi), %rdx
	movq	%rdx, 200(%rax)
	movq	208(%rsi), %rdx
	movq	%rdx, 208(%rax)
	movq	216(%rsi), %rdx
	movq	%rdx, 216(%rax)
	movq	224(%rsi), %rdx
	movq	%rdx, 224(%rax)
	movq	232(%rsi), %rdx
	movq	%rdx, 232(%rax)
	movq	240(%rsi), %rdx
	movq	%rdx, 240(%rax)
	movq	248(%rsi), %rdx
	movq	%rdx, 248(%rax)
	movq	256(%rsi), %rdx
	movq	%rdx, 256(%rax)
	movq	264(%rsi), %rdx
	movq	%rdx, 264(%rax)
	movq	272(%rsi), %rdx
	movq	%rdx, 272(%rax)
	movq	280(%rsi), %rdx
	movq	%rdx, 280(%rax)
	movq	288(%rsi), %rdx
	movq	%rdx, 288(%rax)
	movq	296(%rsi), %rdx
	movq	%rdx, 296(%rax)
	movq	304(%rsi), %rdx
	movq	%rdx, 304(%rax)
	movq	312(%rsi), %rdx
	movq	%rdx, 312(%rax)
	movq	320(%rsi), %rdx
	movq	%rdx, 320(%rax)
	movq	328(%rsi), %rdx
	movq	%rdx, 328(%rax)
	movq	336(%rsi), %rdx
	movq	%rdx, 336(%rax)
	movq	344(%rsi), %rdx
	movq	%rdx, 344(%rax)
	movq	352(%rsi), %rdx
	movq	%rdx, 352(%rax)
	movq	360(%rsi), %rdx
	movq	%rdx, 360(%rax)
	movq	368(%rsi), %rdx
	movq	%rdx, 368(%rax)
	movq	376(%rsi), %rdx
	movq	%rdx, 376(%rax)
	movq	384(%rsi), %rdx
	movq	%rdx, 384(%rax)
	movq	392(%rsi), %rdx
	movq	%rdx, 392(%rax)
	movq	400(%rsi), %rdx
	movq	%rdx, 400(%rax)
	movq	408(%rsi), %rdx
	movq	%rdx, 408(%rax)
	movq	416(%rsi), %rdx
	movq	%rdx, 416(%rax)
	movq	424(%rsi), %rdx
	movq	%rdx, 424(%rax)
	movq	432(%rsi), %rdx
	movq	%rdx, 432(%rax)
	movq	440(%rsi), %rdx
	movq	%rdx, 440(%rax)
	movq	448(%rsi), %rdx
	movq	%rdx, 448(%rax)
	movq	456(%rsi), %rdx
	movq	%rdx, 456(%rax)
	movq	464(%rsi), %rdx
	movq	%rdx, 464(%rax)
	movq	472(%rsi), %rdx
	movq	%rdx, 472(%rax)
	movq	480(%rsi), %rdx
	movq	%rdx, 480(%rax)
	movq	488(%rsi), %rdx
	movq	%rdx, 488(%rax)
	movq	496(%rsi), %rdx
	movq	%rdx, 496(%rax)
	movq	504(%rsi), %rdx
	movq	%rdx, 504(%rax)
	movq	512(%rsi), %rdx
	movq	%rdx, 512(%rax)
	movq	520(%rsi), %rdx
	movq	%rdx, 520(%rax)
	movq	528(%rsi), %rdx
	movq	%rdx, 528(%rax)
	movq	536(%rsi), %rdx
	movq	%rdx, 536(%rax)
	movq	$25, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	type_make
	addq	$8, %rsp
	addq	$8, %rsp
	jmp	.Lepi_362
.L731:
	leaq	.LC67(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	accept_kw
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
	je	.L735
	movq	$21, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	parse_struct_type
	addq	$8, %rsp
	addq	$8, %rsp
	jmp	.Lepi_362
.L735:
	leaq	.LC68(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	accept_kw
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
	je	.L737
	movq	$22, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	parse_struct_type
	addq	$8, %rsp
	addq	$8, %rsp
	jmp	.Lepi_362
.L737:
	leaq	.LC69(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	accept_kw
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
	je	.L739
	movl	$0, %eax
	call	parse_enum_type
	addq	$0, %rsp
	jmp	.Lepi_362
.L739:
	leaq	.LC70(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	accept_kw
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
	je	.L741
	movzbl	-8(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	xorq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L743
	movq	$0, %rax
	jmp	.Lepi_362
.L743:
	movq	$1, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	type_make
	addq	$8, %rsp
	addq	$8, %rsp
	jmp	.Lepi_362
.L741:
	leaq	.LC71(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	check_kw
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
	jne	.L746
	leaq	.LC72(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	check_kw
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
.L746:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L745
	leaq	.LC71(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	accept_kw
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
	movq	%rax, -592(%rbp)
	movzbl	-592(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	xorq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L748
	leaq	.LC72(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	accept_kw
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, %rdx
	testq	%rdx, %rdx
	setne	%dl
	movzbq	%dl, %rdx
	movq	%rdx, %rax
.L748:
	leaq	.LC73(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	accept_kw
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
	je	.L750
	movq	$1, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -600(%rbp)
.L751:
	leaq	.LC73(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	accept_kw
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
	je	.L752
	leaq	-600(%rbp), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
	jmp	.L751
.L752:
	leaq	.LC74(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	accept_kw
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
	je	.L754
	movq	$17, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	type_make
	addq	$8, %rsp
	addq	$8, %rsp
	jmp	.Lepi_362
.L754:
	leaq	.LC75(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	accept_kw
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, %rdx
	testq	%rdx, %rdx
	setne	%dl
	movzbq	%dl, %rdx
	movq	%rdx, %rax
	movslq	-600(%rbp), %rax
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
	je	.L756
	movzbl	-592(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L757
	movq	$11, %rax
	jmp	.L758
.L757:
	movq	$10, %rax
.L758:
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
	call	type_make
	addq	$8, %rsp
	addq	$8, %rsp
	jmp	.Lepi_362
.L756:
	movslq	-600(%rbp), %rax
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
	je	.L760
	movzbl	-592(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L761
	movq	$13, %rax
	jmp	.L762
.L761:
	movq	$12, %rax
.L762:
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
	call	type_make
	addq	$8, %rsp
	addq	$8, %rsp
	jmp	.Lepi_362
.L760:
	leaq	g_cur(%rip), %rax
	addq	$4, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	leaq	g_cur(%rip), %rax
	addq	$8, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	leaq	.LC76(%rip), %rax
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
	jmp	.Lepi_362
.L750:
	leaq	.LC77(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	accept_kw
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
	je	.L764
	leaq	.LC75(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	accept_kw
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, %rdx
	testq	%rdx, %rdx
	setne	%dl
	movzbq	%dl, %rdx
	movq	%rdx, %rax
	movzbl	-592(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L765
	movq	$9, %rax
	jmp	.L766
.L765:
	movq	$8, %rax
.L766:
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
	call	type_make
	addq	$8, %rsp
	addq	$8, %rsp
	jmp	.Lepi_362
.L764:
	leaq	.LC78(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	accept_kw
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
	jne	.L769
	leaq	.LC79(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	accept_kw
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
.L769:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L768
	movzbl	-592(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L770
	movq	$4, %rax
	jmp	.L771
.L770:
	movq	$5, %rax
.L771:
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
	call	type_make
	addq	$8, %rsp
	addq	$8, %rsp
	jmp	.Lepi_362
.L768:
	leaq	.LC80(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	accept_kw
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
	leaq	.LC6(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	expect_punct
	addq	$8, %rsp
	addq	$8, %rsp
	movl	$0, %eax
	call	parse_ternary
	addq	$0, %rsp
	movq	%rax, -608(%rbp)
	leaq	.LC7(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	expect_punct
	addq	$8, %rsp
	addq	$8, %rsp
	movq	$32, %rax
	movq	%rax, -616(%rbp)
	movq	-608(%rbp), %rax
	pushq	%rax
	leaq	-616(%rbp), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	eval_const_int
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
	je	.L775
	leaq	g_cur(%rip), %rax
	addq	$4, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	leaq	g_cur(%rip), %rax
	addq	$8, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	leaq	.LC81(%rip), %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	diag_error
	addq	$8, %rsp
	addq	$24, %rsp
.L775:
	movq	-616(%rbp), %rax
	pushq	%rax
	movzbl	-592(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	pushq	%rax
	leaq	g_cur(%rip), %rax
	addq	$4, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	leaq	g_cur(%rip), %rax
	addq	$8, %rax
	movslq	(%rax), %rdx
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
	call	type_bitint
	addq	$32, %rsp
	jmp	.Lepi_362
.L773:
	leaq	.LC75(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	accept_kw
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, %rdx
	testq	%rdx, %rdx
	setne	%dl
	movzbq	%dl, %rdx
	movq	%rdx, %rax
	movzbl	-592(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L776
	movq	$7, %rax
	jmp	.L777
.L776:
	movq	$6, %rax
.L777:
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
	call	type_make
	addq	$8, %rsp
	addq	$8, %rsp
	jmp	.Lepi_362
.L745:
	leaq	.LC77(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	accept_kw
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
	je	.L779
	leaq	.LC75(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	accept_kw
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, %rdx
	testq	%rdx, %rdx
	setne	%dl
	movzbq	%dl, %rdx
	movq	%rdx, %rax
	movq	$8, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	type_make
	addq	$8, %rsp
	addq	$8, %rsp
	jmp	.Lepi_362
.L779:
	leaq	.LC73(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	accept_kw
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
	je	.L781
	leaq	.LC74(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	accept_kw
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
	je	.L783
	movq	$17, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	type_make
	addq	$8, %rsp
	addq	$8, %rsp
	jmp	.Lepi_362
.L783:
	leaq	.LC73(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	accept_kw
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
	je	.L785
	leaq	.LC75(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	accept_kw
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, %rdx
	testq	%rdx, %rdx
	setne	%dl
	movzbq	%dl, %rdx
	movq	%rdx, %rax
	movq	$12, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	type_make
	addq	$8, %rsp
	addq	$8, %rsp
	jmp	.Lepi_362
.L785:
	leaq	.LC75(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	accept_kw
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
	je	.L787
	movq	$10, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	type_make
	addq	$8, %rsp
	addq	$8, %rsp
	jmp	.Lepi_362
.L787:
	leaq	.LC74(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	accept_kw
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
	je	.L789
	movq	$17, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	type_make
	addq	$8, %rsp
	addq	$8, %rsp
	jmp	.Lepi_362
.L789:
	movq	$10, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	type_make
	addq	$8, %rsp
	addq	$8, %rsp
	jmp	.Lepi_362
.L781:
	leaq	.LC75(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	accept_kw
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
	je	.L791
	movq	$6, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	type_make
	addq	$8, %rsp
	addq	$8, %rsp
	jmp	.Lepi_362
.L791:
	leaq	.LC78(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	accept_kw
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
	je	.L793
	movq	$3, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	type_make
	addq	$8, %rsp
	addq	$8, %rsp
	jmp	.Lepi_362
.L793:
	leaq	.LC82(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	accept_kw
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
	je	.L795
	movq	$15, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	type_make
	addq	$8, %rsp
	addq	$8, %rsp
	jmp	.Lepi_362
.L795:
	leaq	.LC83(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	accept_kw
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
	je	.L797
	movq	$14, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	type_make
	addq	$8, %rsp
	addq	$8, %rsp
	jmp	.Lepi_362
.L797:
	leaq	.LC84(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	accept_kw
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
	je	.L799
	movq	$16, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	type_make
	addq	$8, %rsp
	addq	$8, %rsp
	jmp	.Lepi_362
.L799:
	leaq	.LC85(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	accept_kw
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
	je	.L801
	leaq	.LC86(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	accept_kw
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
	je	.L803
	movq	$18, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	type_make
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, -624(%rbp)
	movq	-624(%rbp), %rax
	addq	$16, %rax
	pushq	%rax
	movq	$14, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	movl	$0, %eax
	call	type_make
	addq	$8, %rsp
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	-624(%rbp), %rax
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
	movq	-624(%rbp), %rax
	addq	$8, %rax
	pushq	%rax
	movq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, %rdx
	popq	%rax
	movb	%dl, (%rax)
	movq	%rdx, %rax
	movq	-624(%rbp), %rax
	jmp	.Lepi_362
.L803:
	movq	$14, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	type_make
	addq	$8, %rsp
	addq	$8, %rsp
	jmp	.Lepi_362
.L801:
	leaq	.LC74(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	accept_kw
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
	je	.L805
	leaq	.LC86(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	accept_kw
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
	je	.L807
	movq	$18, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	type_make
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, -632(%rbp)
	movq	-632(%rbp), %rax
	addq	$16, %rax
	pushq	%rax
	movq	$16, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	movl	$0, %eax
	call	type_make
	addq	$8, %rsp
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	-632(%rbp), %rax
	addq	$4, %rax
	pushq	%rax
	movq	$16, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	movq	-632(%rbp), %rax
	addq	$8, %rax
	pushq	%rax
	movq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, %rdx
	popq	%rax
	movb	%dl, (%rax)
	movq	%rdx, %rax
	movq	-632(%rbp), %rax
	jmp	.Lepi_362
.L807:
	movq	$16, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	type_make
	addq	$8, %rsp
	addq	$8, %rsp
	jmp	.Lepi_362
.L805:
	leaq	.LC87(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	accept_kw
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
	jne	.L810
	leaq	.LC88(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	accept_kw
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
.L810:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L809
	movq	$2, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	type_make
	addq	$8, %rsp
	addq	$8, %rsp
	jmp	.Lepi_362
.L809:
	leaq	.LC79(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	accept_kw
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
	je	.L812
	movq	$4, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	type_make
	addq	$8, %rsp
	addq	$8, %rsp
	jmp	.Lepi_362
.L812:
	leaq	.LC80(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	accept_kw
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
	je	.L814
	leaq	.LC6(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	expect_punct
	addq	$8, %rsp
	addq	$8, %rsp
	movl	$0, %eax
	call	parse_ternary
	addq	$0, %rsp
	movq	%rax, -640(%rbp)
	leaq	.LC7(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	expect_punct
	addq	$8, %rsp
	addq	$8, %rsp
	movq	$32, %rax
	movq	%rax, -648(%rbp)
	movq	-640(%rbp), %rax
	pushq	%rax
	leaq	-648(%rbp), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	eval_const_int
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
	je	.L816
	leaq	g_cur(%rip), %rax
	addq	$4, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	leaq	g_cur(%rip), %rax
	addq	$8, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	leaq	.LC81(%rip), %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	diag_error
	addq	$8, %rsp
	addq	$24, %rsp
.L816:
	movq	-648(%rbp), %rax
	pushq	%rax
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	pushq	%rax
	leaq	g_cur(%rip), %rax
	addq	$4, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	leaq	g_cur(%rip), %rax
	addq	$8, %rax
	movslq	(%rax), %rdx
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
	call	type_bitint
	addq	$32, %rsp
	jmp	.Lepi_362
.L814:
	leaq	.LC86(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	accept_kw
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
	jne	.L819
	leaq	.LC89(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	accept_kw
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
.L819:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L818
	leaq	.LC73(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	accept_kw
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
	je	.L820
	leaq	.LC74(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	accept_kw
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, %rdx
	testq	%rdx, %rdx
	setne	%dl
	movzbq	%dl, %rdx
	movq	%rdx, %rax
	leaq	-656(%rbp), %rax
	pushq	%rax
	movq	$17, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	movl	$0, %eax
	call	type_make
	addq	$8, %rsp
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	jmp	.L821
.L820:
	leaq	.LC74(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	accept_kw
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
	je	.L822
	leaq	-656(%rbp), %rax
	pushq	%rax
	movq	$16, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	movl	$0, %eax
	call	type_make
	addq	$8, %rsp
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	jmp	.L823
.L822:
	leaq	.LC85(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	accept_kw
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
	je	.L824
	leaq	-656(%rbp), %rax
	pushq	%rax
	movq	$14, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	movl	$0, %eax
	call	type_make
	addq	$8, %rsp
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	jmp	.L825
.L824:
	leaq	-656(%rbp), %rax
	pushq	%rax
	movq	$16, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	movl	$0, %eax
	call	type_make
	addq	$8, %rsp
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
.L825:
.L823:
.L821:
	movq	$18, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	type_make
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, -664(%rbp)
	movq	-664(%rbp), %rax
	addq	$16, %rax
	pushq	%rax
	movq	-656(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	-664(%rbp), %rax
	addq	$4, %rax
	pushq	%rax
	movq	$16, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	movq	-664(%rbp), %rax
	addq	$8, %rax
	pushq	%rax
	movq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, %rdx
	popq	%rax
	movb	%dl, (%rax)
	movq	%rdx, %rax
	movq	-664(%rbp), %rax
	jmp	.Lepi_362
.L818:
	leaq	.LC90(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	check_kw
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
	jne	.L830
	leaq	.LC91(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	check_kw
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
.L830:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L829
	leaq	.LC92(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	check_kw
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
.L829:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L828
	leaq	.LC93(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	check_kw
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
.L828:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L827
	leaq	.LC91(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	check_kw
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
	movq	%rax, -672(%rbp)
	movl	$0, %eax
	call	next_token
	addq	$0, %rsp
	leaq	.LC6(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	check_punct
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
	je	.L832
	leaq	g_cur(%rip), %rax
	addq	$4, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	leaq	g_cur(%rip), %rax
	addq	$8, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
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
	movq	$0, %rax
	jmp	.Lepi_362
.L832:
	movl	$0, %eax
	call	next_token
	addq	$0, %rsp
	leaq	g_lx(%rip), %rax
	movq	0(%rax), %rdx
	movq	%rdx, -696(%rbp)
	movq	8(%rax), %rdx
	movq	%rdx, -688(%rbp)
	movq	16(%rax), %rdx
	movq	%rdx, -680(%rbp)
	leaq	g_cur(%rip), %rax
	movq	0(%rax), %rdx
	movq	%rdx, -1240(%rbp)
	movq	8(%rax), %rdx
	movq	%rdx, -1232(%rbp)
	movq	16(%rax), %rdx
	movq	%rdx, -1224(%rbp)
	movq	24(%rax), %rdx
	movq	%rdx, -1216(%rbp)
	movq	32(%rax), %rdx
	movq	%rdx, -1208(%rbp)
	movq	40(%rax), %rdx
	movq	%rdx, -1200(%rbp)
	movq	48(%rax), %rdx
	movq	%rdx, -1192(%rbp)
	movq	56(%rax), %rdx
	movq	%rdx, -1184(%rbp)
	movq	64(%rax), %rdx
	movq	%rdx, -1176(%rbp)
	movq	72(%rax), %rdx
	movq	%rdx, -1168(%rbp)
	movq	80(%rax), %rdx
	movq	%rdx, -1160(%rbp)
	movq	88(%rax), %rdx
	movq	%rdx, -1152(%rbp)
	movq	96(%rax), %rdx
	movq	%rdx, -1144(%rbp)
	movq	104(%rax), %rdx
	movq	%rdx, -1136(%rbp)
	movq	112(%rax), %rdx
	movq	%rdx, -1128(%rbp)
	movq	120(%rax), %rdx
	movq	%rdx, -1120(%rbp)
	movq	128(%rax), %rdx
	movq	%rdx, -1112(%rbp)
	movq	136(%rax), %rdx
	movq	%rdx, -1104(%rbp)
	movq	144(%rax), %rdx
	movq	%rdx, -1096(%rbp)
	movq	152(%rax), %rdx
	movq	%rdx, -1088(%rbp)
	movq	160(%rax), %rdx
	movq	%rdx, -1080(%rbp)
	movq	168(%rax), %rdx
	movq	%rdx, -1072(%rbp)
	movq	176(%rax), %rdx
	movq	%rdx, -1064(%rbp)
	movq	184(%rax), %rdx
	movq	%rdx, -1056(%rbp)
	movq	192(%rax), %rdx
	movq	%rdx, -1048(%rbp)
	movq	200(%rax), %rdx
	movq	%rdx, -1040(%rbp)
	movq	208(%rax), %rdx
	movq	%rdx, -1032(%rbp)
	movq	216(%rax), %rdx
	movq	%rdx, -1024(%rbp)
	movq	224(%rax), %rdx
	movq	%rdx, -1016(%rbp)
	movq	232(%rax), %rdx
	movq	%rdx, -1008(%rbp)
	movq	240(%rax), %rdx
	movq	%rdx, -1000(%rbp)
	movq	248(%rax), %rdx
	movq	%rdx, -992(%rbp)
	movq	256(%rax), %rdx
	movq	%rdx, -984(%rbp)
	movq	264(%rax), %rdx
	movq	%rdx, -976(%rbp)
	movq	272(%rax), %rdx
	movq	%rdx, -968(%rbp)
	movq	280(%rax), %rdx
	movq	%rdx, -960(%rbp)
	movq	288(%rax), %rdx
	movq	%rdx, -952(%rbp)
	movq	296(%rax), %rdx
	movq	%rdx, -944(%rbp)
	movq	304(%rax), %rdx
	movq	%rdx, -936(%rbp)
	movq	312(%rax), %rdx
	movq	%rdx, -928(%rbp)
	movq	320(%rax), %rdx
	movq	%rdx, -920(%rbp)
	movq	328(%rax), %rdx
	movq	%rdx, -912(%rbp)
	movq	336(%rax), %rdx
	movq	%rdx, -904(%rbp)
	movq	344(%rax), %rdx
	movq	%rdx, -896(%rbp)
	movq	352(%rax), %rdx
	movq	%rdx, -888(%rbp)
	movq	360(%rax), %rdx
	movq	%rdx, -880(%rbp)
	movq	368(%rax), %rdx
	movq	%rdx, -872(%rbp)
	movq	376(%rax), %rdx
	movq	%rdx, -864(%rbp)
	movq	384(%rax), %rdx
	movq	%rdx, -856(%rbp)
	movq	392(%rax), %rdx
	movq	%rdx, -848(%rbp)
	movq	400(%rax), %rdx
	movq	%rdx, -840(%rbp)
	movq	408(%rax), %rdx
	movq	%rdx, -832(%rbp)
	movq	416(%rax), %rdx
	movq	%rdx, -824(%rbp)
	movq	424(%rax), %rdx
	movq	%rdx, -816(%rbp)
	movq	432(%rax), %rdx
	movq	%rdx, -808(%rbp)
	movq	440(%rax), %rdx
	movq	%rdx, -800(%rbp)
	movq	448(%rax), %rdx
	movq	%rdx, -792(%rbp)
	movq	456(%rax), %rdx
	movq	%rdx, -784(%rbp)
	movq	464(%rax), %rdx
	movq	%rdx, -776(%rbp)
	movq	472(%rax), %rdx
	movq	%rdx, -768(%rbp)
	movq	480(%rax), %rdx
	movq	%rdx, -760(%rbp)
	movq	488(%rax), %rdx
	movq	%rdx, -752(%rbp)
	movq	496(%rax), %rdx
	movq	%rdx, -744(%rbp)
	movq	504(%rax), %rdx
	movq	%rdx, -736(%rbp)
	movq	512(%rax), %rdx
	movq	%rdx, -728(%rbp)
	movq	520(%rax), %rdx
	movq	%rdx, -720(%rbp)
	movq	528(%rax), %rdx
	movq	%rdx, -712(%rbp)
	movq	536(%rax), %rdx
	movq	%rdx, -704(%rbp)
	movl	$0, %eax
	call	parse_type_name
	addq	$0, %rsp
	movq	%rax, -1248(%rbp)
	movq	-1248(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L835
	leaq	.LC7(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	check_punct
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
.L835:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L834
	movl	$0, %eax
	call	next_token
	addq	$0, %rsp
	movzbl	-672(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L836
	movq	-1248(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	unqualified_type
	addq	$8, %rsp
	addq	$8, %rsp
	jmp	.L837
.L836:
	movq	-1248(%rbp), %rax
.L837:
	jmp	.Lepi_362
.L834:
	leaq	g_lx(%rip), %rax
	pushq	%rax
	leaq	-696(%rbp), %rax
	movq	%rax, %rsi
	popq	%rax
	movq	0(%rsi), %rdx
	movq	%rdx, 0(%rax)
	movq	8(%rsi), %rdx
	movq	%rdx, 8(%rax)
	movq	16(%rsi), %rdx
	movq	%rdx, 16(%rax)
	leaq	g_cur(%rip), %rax
	pushq	%rax
	leaq	-1240(%rbp), %rax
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
	movq	72(%rsi), %rdx
	movq	%rdx, 72(%rax)
	movq	80(%rsi), %rdx
	movq	%rdx, 80(%rax)
	movq	88(%rsi), %rdx
	movq	%rdx, 88(%rax)
	movq	96(%rsi), %rdx
	movq	%rdx, 96(%rax)
	movq	104(%rsi), %rdx
	movq	%rdx, 104(%rax)
	movq	112(%rsi), %rdx
	movq	%rdx, 112(%rax)
	movq	120(%rsi), %rdx
	movq	%rdx, 120(%rax)
	movq	128(%rsi), %rdx
	movq	%rdx, 128(%rax)
	movq	136(%rsi), %rdx
	movq	%rdx, 136(%rax)
	movq	144(%rsi), %rdx
	movq	%rdx, 144(%rax)
	movq	152(%rsi), %rdx
	movq	%rdx, 152(%rax)
	movq	160(%rsi), %rdx
	movq	%rdx, 160(%rax)
	movq	168(%rsi), %rdx
	movq	%rdx, 168(%rax)
	movq	176(%rsi), %rdx
	movq	%rdx, 176(%rax)
	movq	184(%rsi), %rdx
	movq	%rdx, 184(%rax)
	movq	192(%rsi), %rdx
	movq	%rdx, 192(%rax)
	movq	200(%rsi), %rdx
	movq	%rdx, 200(%rax)
	movq	208(%rsi), %rdx
	movq	%rdx, 208(%rax)
	movq	216(%rsi), %rdx
	movq	%rdx, 216(%rax)
	movq	224(%rsi), %rdx
	movq	%rdx, 224(%rax)
	movq	232(%rsi), %rdx
	movq	%rdx, 232(%rax)
	movq	240(%rsi), %rdx
	movq	%rdx, 240(%rax)
	movq	248(%rsi), %rdx
	movq	%rdx, 248(%rax)
	movq	256(%rsi), %rdx
	movq	%rdx, 256(%rax)
	movq	264(%rsi), %rdx
	movq	%rdx, 264(%rax)
	movq	272(%rsi), %rdx
	movq	%rdx, 272(%rax)
	movq	280(%rsi), %rdx
	movq	%rdx, 280(%rax)
	movq	288(%rsi), %rdx
	movq	%rdx, 288(%rax)
	movq	296(%rsi), %rdx
	movq	%rdx, 296(%rax)
	movq	304(%rsi), %rdx
	movq	%rdx, 304(%rax)
	movq	312(%rsi), %rdx
	movq	%rdx, 312(%rax)
	movq	320(%rsi), %rdx
	movq	%rdx, 320(%rax)
	movq	328(%rsi), %rdx
	movq	%rdx, 328(%rax)
	movq	336(%rsi), %rdx
	movq	%rdx, 336(%rax)
	movq	344(%rsi), %rdx
	movq	%rdx, 344(%rax)
	movq	352(%rsi), %rdx
	movq	%rdx, 352(%rax)
	movq	360(%rsi), %rdx
	movq	%rdx, 360(%rax)
	movq	368(%rsi), %rdx
	movq	%rdx, 368(%rax)
	movq	376(%rsi), %rdx
	movq	%rdx, 376(%rax)
	movq	384(%rsi), %rdx
	movq	%rdx, 384(%rax)
	movq	392(%rsi), %rdx
	movq	%rdx, 392(%rax)
	movq	400(%rsi), %rdx
	movq	%rdx, 400(%rax)
	movq	408(%rsi), %rdx
	movq	%rdx, 408(%rax)
	movq	416(%rsi), %rdx
	movq	%rdx, 416(%rax)
	movq	424(%rsi), %rdx
	movq	%rdx, 424(%rax)
	movq	432(%rsi), %rdx
	movq	%rdx, 432(%rax)
	movq	440(%rsi), %rdx
	movq	%rdx, 440(%rax)
	movq	448(%rsi), %rdx
	movq	%rdx, 448(%rax)
	movq	456(%rsi), %rdx
	movq	%rdx, 456(%rax)
	movq	464(%rsi), %rdx
	movq	%rdx, 464(%rax)
	movq	472(%rsi), %rdx
	movq	%rdx, 472(%rax)
	movq	480(%rsi), %rdx
	movq	%rdx, 480(%rax)
	movq	488(%rsi), %rdx
	movq	%rdx, 488(%rax)
	movq	496(%rsi), %rdx
	movq	%rdx, 496(%rax)
	movq	504(%rsi), %rdx
	movq	%rdx, 504(%rax)
	movq	512(%rsi), %rdx
	movq	%rdx, 512(%rax)
	movq	520(%rsi), %rdx
	movq	%rdx, 520(%rax)
	movq	528(%rsi), %rdx
	movq	%rdx, 528(%rax)
	movq	536(%rsi), %rdx
	movq	%rdx, 536(%rax)
	movl	$0, %eax
	call	parse_assignment
	addq	$0, %rsp
	movq	%rax, -1256(%rbp)
	leaq	.LC7(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	expect_punct
	addq	$8, %rsp
	addq	$8, %rsp
	movq	-1256(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L840
	movq	-1256(%rbp), %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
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
.L840:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L839
	movq	-1256(%rbp), %rax
	addq	$56, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-1256(%rbp), %rax
	addq	$56, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	movl	$0, %eax
	call	strlen
	addq	$8, %rsp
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
	call	ptvar_lookup
	addq	$16, %rsp
	movq	%rax, -1264(%rbp)
	movq	-1264(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L842
	movzbl	-672(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L843
	movq	-1264(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	unqualified_type
	addq	$8, %rsp
	addq	$8, %rsp
	jmp	.L844
.L843:
	movq	-1264(%rbp), %rax
.L844:
	jmp	.Lepi_362
.L842:
.L839:
	movq	-1256(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L847
	movq	-1256(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L847:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L846
	movzbl	-672(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L848
	movq	-1256(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	unqualified_type
	addq	$8, %rsp
	addq	$8, %rsp
	jmp	.L849
.L848:
	movq	-1256(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
.L849:
	jmp	.Lepi_362
.L846:
	movq	-1256(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L851
	movq	-1256(%rbp), %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movabsq	$0, %rdx
	cmpq	%rdx, %rax
	je	.L853
	movabsq	$2, %rdx
	cmpq	%rdx, %rax
	je	.L854
	movabsq	$1, %rdx
	cmpq	%rdx, %rax
	je	.L855
	movabsq	$3, %rdx
	cmpq	%rdx, %rax
	je	.L856
	movabsq	$19, %rdx
	cmpq	%rdx, %rax
	je	.L857
	jmp	.L858
.L853:
	movq	$6, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	type_make
	addq	$8, %rsp
	addq	$8, %rsp
	jmp	.Lepi_362
.L854:
	movq	$6, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	type_make
	addq	$8, %rsp
	addq	$8, %rsp
	jmp	.Lepi_362
.L855:
	movq	$16, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	type_make
	addq	$8, %rsp
	addq	$8, %rsp
	jmp	.Lepi_362
.L856:
	movq	$3, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	type_make
	addq	$8, %rsp
	addq	$8, %rsp
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	type_ptr
	addq	$8, %rsp
	addq	$8, %rsp
	jmp	.Lepi_362
.L857:
	movq	$1, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	type_make
	addq	$8, %rsp
	addq	$8, %rsp
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	type_ptr
	addq	$8, %rsp
	addq	$8, %rsp
	jmp	.Lepi_362
.L858:
	jmp	.L852
.L852:
.L851:
	leaq	g_cur(%rip), %rax
	addq	$4, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	leaq	g_cur(%rip), %rax
	addq	$8, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	leaq	.LC95(%rip), %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	diag_warn
	addq	$8, %rsp
	addq	$24, %rsp
	movq	$10, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	type_make
	addq	$8, %rsp
	addq	$8, %rsp
	jmp	.Lepi_362
.L827:
	leaq	g_cur(%rip), %rax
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
	je	.L860
	leaq	g_cur(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	tok_text
	addq	$8, %rsp
	addq	$8, %rsp
	pushq	%rax
	leaq	g_cur(%rip), %rax
	addq	$24, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	typedef_lookup
	addq	$16, %rsp
	movq	%rax, -1272(%rbp)
	movq	-1272(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L862
	movl	$0, %eax
	call	next_token
	addq	$0, %rsp
	movq	-1272(%rbp), %rax
	jmp	.Lepi_362
.L862:
.L860:
	movq	$0, %rax
	jmp	.Lepi_362
.Lepi_362:
	leave
	ret
	.size	parse_type_inner, .-parse_type_inner
	.text
	.type	mk_init_list, @function
mk_init_list:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$32, %rsp
	movq	%rdi, %rax
	movq	%rax, -8(%rbp)
	movq	%rsi, %rax
	movq	%rax, -16(%rbp)
	movq	$1, %rax
	pushq	%rax
	movq	$96, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	xcalloc
	addq	$16, %rsp
	movq	%rax, -24(%rbp)
	movq	-24(%rbp), %rax
	pushq	%rax
	movq	$16, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	movq	-24(%rbp), %rax
	addq	$4, %rax
	pushq	%rax
	movslq	-8(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	movq	-24(%rbp), %rax
	addq	$8, %rax
	pushq	%rax
	movslq	-16(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	movq	-24(%rbp), %rax
	jmp	.Lepi_363
.Lepi_363:
	leave
	ret
	.size	mk_init_list, .-mk_init_list
	.text
	.type	parse_initializer, @function
parse_initializer:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$64, %rsp
	leaq	g_cur(%rip), %rax
	addq	$4, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -8(%rbp)
	leaq	g_cur(%rip), %rax
	addq	$8, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -16(%rbp)
	leaq	.LC19(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	check_punct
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
	je	.L864
	movl	$0, %eax
	call	next_token
	addq	$0, %rsp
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
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	mk_init_list
	addq	$16, %rsp
	movq	%rax, -24(%rbp)
.L865:
	leaq	.LC20(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	check_punct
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
	je	.L867
	leaq	g_cur(%rip), %rax
	movslq	(%rax), %rdx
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
.L867:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L866
	movq	$0, %rax
	movq	%rax, -32(%rbp)
	movq	$1, %rax
	negq	%rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -40(%rbp)
	leaq	.LC96(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	accept_punct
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
	je	.L868
	leaq	-32(%rbp), %rax
	pushq	%rax
	subq	$8, %rsp
	movl	$0, %eax
	call	eat_ident
	addq	$8, %rsp
	addq	$0, %rsp
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	jmp	.L869
.L868:
	leaq	.LC31(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	accept_punct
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
	je	.L871
	movl	$0, %eax
	call	parse_ternary
	addq	$0, %rsp
	movq	%rax, -48(%rbp)
	movq	-48(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L874
	movq	-48(%rbp), %rax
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
.L874:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L873
	leaq	-40(%rbp), %rax
	pushq	%rax
	movq	-48(%rbp), %rax
	addq	$56, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
.L873:
	leaq	.LC32(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	expect_punct
	addq	$8, %rsp
	addq	$8, %rsp
.L871:
.L869:
	movq	-32(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L877
	movq	-40(%rbp), %rax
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
.L877:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L876
	leaq	.LC48(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	accept_punct
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, %rdx
	testq	%rdx, %rdx
	setne	%dl
	movzbq	%dl, %rdx
	movq	%rdx, %rax
.L876:
	movl	$0, %eax
	call	parse_initializer
	addq	$0, %rsp
	movq	%rax, -56(%rbp)
	movq	-24(%rbp), %rax
	addq	$56, %rax
	pushq	%rax
	movq	-24(%rbp), %rax
	addq	$56, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$24, %rax
	pushq	%rax
	movq	-24(%rbp), %rax
	addq	$56, %rax
	addq	$8, %rax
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
	movq	-24(%rbp), %rax
	addq	$56, %rax
	addq	$8, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rcx
	imulq	$24, %rcx, %rcx
	pushq	%rcx
	movq	-24(%rbp), %rax
	addq	$56, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	popq	%rcx
	addq	%rcx, %rax
	pushq	%rax
	movq	-32(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	-24(%rbp), %rax
	addq	$56, %rax
	addq	$8, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rcx
	imulq	$24, %rcx, %rcx
	pushq	%rcx
	movq	-24(%rbp), %rax
	addq	$56, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	popq	%rcx
	addq	%rcx, %rax
	addq	$8, %rax
	pushq	%rax
	movq	-40(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	-24(%rbp), %rax
	addq	$56, %rax
	addq	$8, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rcx
	imulq	$24, %rcx, %rcx
	pushq	%rcx
	movq	-24(%rbp), %rax
	addq	$56, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	popq	%rcx
	addq	%rcx, %rax
	addq	$16, %rax
	pushq	%rax
	movq	-56(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	-24(%rbp), %rax
	addq	$56, %rax
	addq	$8, %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
	leaq	.LC36(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	accept_punct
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
	je	.L879
	jmp	.L866
.L879:
	jmp	.L865
.L866:
	leaq	.LC20(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	expect_punct
	addq	$8, %rsp
	addq	$8, %rsp
	movq	-24(%rbp), %rax
	jmp	.Lepi_364
.L864:
	movl	$0, %eax
	call	parse_assignment
	addq	$0, %rsp
	jmp	.Lepi_364
.Lepi_364:
	leave
	ret
	.size	parse_initializer, .-parse_initializer
	.text
	.type	fix_unsized_array, @function
fix_unsized_array:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$48, %rsp
	movq	%rdi, %rax
	movq	%rax, -8(%rbp)
	movq	%rsi, %rax
	movq	%rax, -16(%rbp)
	movq	-8(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	xorq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L884
	movq	-8(%rbp), %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$20, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L884:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L883
	movq	-8(%rbp), %rax
	addq	$32, %rax
	movslq	(%rax), %rdx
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
.L883:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L882
	movq	-16(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	xorq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L882:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L881
	jmp	.Lepi_365
.L881:
	movq	-16(%rbp), %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$16, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L885
	movq	$0, %rax
	movq	%rax, -24(%rbp)
	movq	$1, %rax
	negq	%rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -32(%rbp)
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -40(%rbp)
.L887:
	movslq	-40(%rbp), %rax
	pushq	%rax
	movq	-16(%rbp), %rax
	addq	$56, %rax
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
	je	.L888
	movslq	-40(%rbp), %rax
	movq	%rax, %rcx
	imulq	$24, %rcx, %rcx
	pushq	%rcx
	movq	-16(%rbp), %rax
	addq	$56, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	popq	%rcx
	addq	%rcx, %rax
	addq	$8, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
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
	je	.L890
	movslq	-40(%rbp), %rax
	movq	%rax, %rcx
	imulq	$24, %rcx, %rcx
	pushq	%rcx
	movq	-16(%rbp), %rax
	addq	$56, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	popq	%rcx
	addq	%rcx, %rax
	addq	$8, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	jmp	.L891
.L890:
	movq	-24(%rbp), %rax
.L891:
	movq	%rax, -48(%rbp)
	movq	-48(%rbp), %rax
	pushq	%rax
	movq	-32(%rbp), %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setg	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L893
	leaq	-32(%rbp), %rax
	pushq	%rax
	movq	-48(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
.L893:
	leaq	-24(%rbp), %rax
	pushq	%rax
	movq	-48(%rbp), %rax
	pushq	%rax
	movq	$1, %rax
	movq	%rax, %rcx
	popq	%rax
	addq	%rcx, %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movslq	-40(%rbp), %rax
	movq	%rax, %rcx
	imulq	$24, %rcx, %rcx
	pushq	%rcx
	movq	-16(%rbp), %rax
	addq	$56, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	popq	%rcx
	addq	%rcx, %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L896
	movslq	-40(%rbp), %rax
	movq	%rax, %rcx
	imulq	$24, %rcx, %rcx
	pushq	%rcx
	movq	-16(%rbp), %rax
	addq	$56, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	popq	%rcx
	addq	%rcx, %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$16, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L896:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L895
	movq	-8(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movslq	-40(%rbp), %rax
	movq	%rax, %rcx
	imulq	$24, %rcx, %rcx
	pushq	%rcx
	movq	-16(%rbp), %rax
	addq	$56, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	popq	%rcx
	addq	%rcx, %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	fix_unsized_array
	addq	$16, %rsp
.L895:
.L889:
	leaq	-40(%rbp), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
	jmp	.L887
.L888:
	movq	-8(%rbp), %rax
	addq	$32, %rax
	pushq	%rax
	movq	-32(%rbp), %rax
	pushq	%rax
	movq	$1, %rax
	movq	%rax, %rcx
	popq	%rax
	addq	%rcx, %rax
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
	je	.L897
	movq	-32(%rbp), %rax
	pushq	%rax
	movq	$1, %rax
	movq	%rax, %rcx
	popq	%rax
	addq	%rcx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	jmp	.L898
.L897:
	movq	$1, %rax
.L898:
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
	jmp	.L886
.L885:
	movq	-16(%rbp), %rax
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
	je	.L899
	movq	-8(%rbp), %rax
	addq	$32, %rax
	pushq	%rax
	movq	-16(%rbp), %rax
	addq	$56, %rax
	addq	$8, %rax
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
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	jmp	.L900
.L899:
	movq	-16(%rbp), %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$25, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L901
	movq	-8(%rbp), %rax
	addq	$32, %rax
	pushq	%rax
	movq	-16(%rbp), %rax
	addq	$56, %rax
	addq	$8, %rax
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
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	jmp	.L902
.L901:
	movq	-8(%rbp), %rax
	addq	$32, %rax
	pushq	%rax
	movq	$1, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
.L902:
.L900:
.L886:
	movq	-8(%rbp), %rax
	addq	$4, %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	movl	$0, %eax
	call	field_size
	addq	$8, %rsp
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
.Lepi_365:
	leave
	ret
	.size	fix_unsized_array, .-fix_unsized_array
	.text
	.type	parse_declarator, @function
parse_declarator:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$2816, %rsp
	movq	%r10, -2816(%rbp)
	movq	%rdi, %rax
	movq	%rax, -8(%rbp)
	movq	$0, -40(%rbp)
	movq	$0, -32(%rbp)
	movq	$0, -24(%rbp)
	movq	$0, -16(%rbp)
	movq	$0, %rax
	movq	%rax, %rdx
	leaq	-40(%rbp), %rax
	movq	%rdx, (%rax)
	movq	-8(%rbp), %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$25, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L904
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -48(%rbp)
.L905:
	leaq	.LC6(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	accept_punct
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
	je	.L906
	leaq	-48(%rbp), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
	jmp	.L905
.L906:
	leaq	-40(%rbp), %rax
	addq	$8, %rax
	pushq	%rax
	subq	$8, %rsp
	movl	$0, %eax
	call	eat_ident
	addq	$8, %rsp
	addq	$0, %rsp
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movl	$0, %eax
	call	skip_attributes
	addq	$0, %rsp
.L907:
	leaq	-48(%rbp), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	subq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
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
	je	.L908
	leaq	.LC7(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	expect_punct
	addq	$8, %rsp
	addq	$8, %rsp
	jmp	.L907
.L908:
	movl	$0, %eax
	call	skip_attributes
	addq	$0, %rsp
	leaq	-40(%rbp), %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	leaq	.LC48(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	expect_punct
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	-40(%rbp), %rax
	addq	$16, %rax
	pushq	%rax
	subq	$8, %rsp
	movl	$0, %eax
	call	parse_assignment
	addq	$8, %rsp
	addq	$0, %rsp
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	leaq	-40(%rbp), %rax
	addq	$8, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	ptvar_add
	addq	$16, %rsp
	leaq	-40(%rbp), %rax
	movq	%rax, %rsi
	movq	-2816(%rbp), %r11
	xorl	%ecx, %ecx
.L909:
	cmpq	$32, %rcx
	jae	.L910
	movzbl	(%rsi,%rcx), %edx
	movb	%dl, (%r11,%rcx)
	incq	%rcx
	jmp	.L909
.L910:
	movq	%r11, %rax
	jmp	.Lepi_366
.L904:
	movq	-8(%rbp), %rax
	movq	%rax, -56(%rbp)
.L911:
	leaq	.LC28(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	accept_punct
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
	je	.L912
	leaq	-56(%rbp), %rax
	pushq	%rax
	movq	-56(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	movl	$0, %eax
	call	type_pointer_to
	addq	$8, %rsp
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	-56(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	parse_pointer_qualifiers
	addq	$8, %rsp
	addq	$8, %rsp
	jmp	.L911
.L912:
	leaq	.LC6(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	check_punct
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
	je	.L914
	leaq	g_lx(%rip), %rax
	movq	0(%rax), %rdx
	movq	%rdx, -80(%rbp)
	movq	8(%rax), %rdx
	movq	%rdx, -72(%rbp)
	movq	16(%rax), %rdx
	movq	%rdx, -64(%rbp)
	leaq	g_cur(%rip), %rax
	movq	0(%rax), %rdx
	movq	%rdx, -624(%rbp)
	movq	8(%rax), %rdx
	movq	%rdx, -616(%rbp)
	movq	16(%rax), %rdx
	movq	%rdx, -608(%rbp)
	movq	24(%rax), %rdx
	movq	%rdx, -600(%rbp)
	movq	32(%rax), %rdx
	movq	%rdx, -592(%rbp)
	movq	40(%rax), %rdx
	movq	%rdx, -584(%rbp)
	movq	48(%rax), %rdx
	movq	%rdx, -576(%rbp)
	movq	56(%rax), %rdx
	movq	%rdx, -568(%rbp)
	movq	64(%rax), %rdx
	movq	%rdx, -560(%rbp)
	movq	72(%rax), %rdx
	movq	%rdx, -552(%rbp)
	movq	80(%rax), %rdx
	movq	%rdx, -544(%rbp)
	movq	88(%rax), %rdx
	movq	%rdx, -536(%rbp)
	movq	96(%rax), %rdx
	movq	%rdx, -528(%rbp)
	movq	104(%rax), %rdx
	movq	%rdx, -520(%rbp)
	movq	112(%rax), %rdx
	movq	%rdx, -512(%rbp)
	movq	120(%rax), %rdx
	movq	%rdx, -504(%rbp)
	movq	128(%rax), %rdx
	movq	%rdx, -496(%rbp)
	movq	136(%rax), %rdx
	movq	%rdx, -488(%rbp)
	movq	144(%rax), %rdx
	movq	%rdx, -480(%rbp)
	movq	152(%rax), %rdx
	movq	%rdx, -472(%rbp)
	movq	160(%rax), %rdx
	movq	%rdx, -464(%rbp)
	movq	168(%rax), %rdx
	movq	%rdx, -456(%rbp)
	movq	176(%rax), %rdx
	movq	%rdx, -448(%rbp)
	movq	184(%rax), %rdx
	movq	%rdx, -440(%rbp)
	movq	192(%rax), %rdx
	movq	%rdx, -432(%rbp)
	movq	200(%rax), %rdx
	movq	%rdx, -424(%rbp)
	movq	208(%rax), %rdx
	movq	%rdx, -416(%rbp)
	movq	216(%rax), %rdx
	movq	%rdx, -408(%rbp)
	movq	224(%rax), %rdx
	movq	%rdx, -400(%rbp)
	movq	232(%rax), %rdx
	movq	%rdx, -392(%rbp)
	movq	240(%rax), %rdx
	movq	%rdx, -384(%rbp)
	movq	248(%rax), %rdx
	movq	%rdx, -376(%rbp)
	movq	256(%rax), %rdx
	movq	%rdx, -368(%rbp)
	movq	264(%rax), %rdx
	movq	%rdx, -360(%rbp)
	movq	272(%rax), %rdx
	movq	%rdx, -352(%rbp)
	movq	280(%rax), %rdx
	movq	%rdx, -344(%rbp)
	movq	288(%rax), %rdx
	movq	%rdx, -336(%rbp)
	movq	296(%rax), %rdx
	movq	%rdx, -328(%rbp)
	movq	304(%rax), %rdx
	movq	%rdx, -320(%rbp)
	movq	312(%rax), %rdx
	movq	%rdx, -312(%rbp)
	movq	320(%rax), %rdx
	movq	%rdx, -304(%rbp)
	movq	328(%rax), %rdx
	movq	%rdx, -296(%rbp)
	movq	336(%rax), %rdx
	movq	%rdx, -288(%rbp)
	movq	344(%rax), %rdx
	movq	%rdx, -280(%rbp)
	movq	352(%rax), %rdx
	movq	%rdx, -272(%rbp)
	movq	360(%rax), %rdx
	movq	%rdx, -264(%rbp)
	movq	368(%rax), %rdx
	movq	%rdx, -256(%rbp)
	movq	376(%rax), %rdx
	movq	%rdx, -248(%rbp)
	movq	384(%rax), %rdx
	movq	%rdx, -240(%rbp)
	movq	392(%rax), %rdx
	movq	%rdx, -232(%rbp)
	movq	400(%rax), %rdx
	movq	%rdx, -224(%rbp)
	movq	408(%rax), %rdx
	movq	%rdx, -216(%rbp)
	movq	416(%rax), %rdx
	movq	%rdx, -208(%rbp)
	movq	424(%rax), %rdx
	movq	%rdx, -200(%rbp)
	movq	432(%rax), %rdx
	movq	%rdx, -192(%rbp)
	movq	440(%rax), %rdx
	movq	%rdx, -184(%rbp)
	movq	448(%rax), %rdx
	movq	%rdx, -176(%rbp)
	movq	456(%rax), %rdx
	movq	%rdx, -168(%rbp)
	movq	464(%rax), %rdx
	movq	%rdx, -160(%rbp)
	movq	472(%rax), %rdx
	movq	%rdx, -152(%rbp)
	movq	480(%rax), %rdx
	movq	%rdx, -144(%rbp)
	movq	488(%rax), %rdx
	movq	%rdx, -136(%rbp)
	movq	496(%rax), %rdx
	movq	%rdx, -128(%rbp)
	movq	504(%rax), %rdx
	movq	%rdx, -120(%rbp)
	movq	512(%rax), %rdx
	movq	%rdx, -112(%rbp)
	movq	520(%rax), %rdx
	movq	%rdx, -104(%rbp)
	movq	528(%rax), %rdx
	movq	%rdx, -96(%rbp)
	movq	536(%rax), %rdx
	movq	%rdx, -88(%rbp)
	movl	$0, %eax
	call	next_token
	addq	$0, %rsp
	leaq	.LC28(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	check_punct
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
	je	.L916
	movq	$0, %rax
	movq	%rax, -632(%rbp)
	leaq	-632(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	parse_grouped_pointer_chain
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, -640(%rbp)
	movl	$0, %eax
	call	check_punct_next_is_rparen
	addq	$0, %rsp
	movq	%rax, %rdx
	testq	%rdx, %rdx
	setne	%dl
	movzbq	%dl, %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, -648(%rbp)
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, -656(%rbp)
	movzbl	-648(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	xorq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L919
	leaq	g_cur(%rip), %rax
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
.L919:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L918
	leaq	g_lx(%rip), %rax
	movq	0(%rax), %rdx
	movq	%rdx, -680(%rbp)
	movq	8(%rax), %rdx
	movq	%rdx, -672(%rbp)
	movq	16(%rax), %rdx
	movq	%rdx, -664(%rbp)
	leaq	g_cur(%rip), %rax
	movq	0(%rax), %rdx
	movq	%rdx, -1224(%rbp)
	movq	8(%rax), %rdx
	movq	%rdx, -1216(%rbp)
	movq	16(%rax), %rdx
	movq	%rdx, -1208(%rbp)
	movq	24(%rax), %rdx
	movq	%rdx, -1200(%rbp)
	movq	32(%rax), %rdx
	movq	%rdx, -1192(%rbp)
	movq	40(%rax), %rdx
	movq	%rdx, -1184(%rbp)
	movq	48(%rax), %rdx
	movq	%rdx, -1176(%rbp)
	movq	56(%rax), %rdx
	movq	%rdx, -1168(%rbp)
	movq	64(%rax), %rdx
	movq	%rdx, -1160(%rbp)
	movq	72(%rax), %rdx
	movq	%rdx, -1152(%rbp)
	movq	80(%rax), %rdx
	movq	%rdx, -1144(%rbp)
	movq	88(%rax), %rdx
	movq	%rdx, -1136(%rbp)
	movq	96(%rax), %rdx
	movq	%rdx, -1128(%rbp)
	movq	104(%rax), %rdx
	movq	%rdx, -1120(%rbp)
	movq	112(%rax), %rdx
	movq	%rdx, -1112(%rbp)
	movq	120(%rax), %rdx
	movq	%rdx, -1104(%rbp)
	movq	128(%rax), %rdx
	movq	%rdx, -1096(%rbp)
	movq	136(%rax), %rdx
	movq	%rdx, -1088(%rbp)
	movq	144(%rax), %rdx
	movq	%rdx, -1080(%rbp)
	movq	152(%rax), %rdx
	movq	%rdx, -1072(%rbp)
	movq	160(%rax), %rdx
	movq	%rdx, -1064(%rbp)
	movq	168(%rax), %rdx
	movq	%rdx, -1056(%rbp)
	movq	176(%rax), %rdx
	movq	%rdx, -1048(%rbp)
	movq	184(%rax), %rdx
	movq	%rdx, -1040(%rbp)
	movq	192(%rax), %rdx
	movq	%rdx, -1032(%rbp)
	movq	200(%rax), %rdx
	movq	%rdx, -1024(%rbp)
	movq	208(%rax), %rdx
	movq	%rdx, -1016(%rbp)
	movq	216(%rax), %rdx
	movq	%rdx, -1008(%rbp)
	movq	224(%rax), %rdx
	movq	%rdx, -1000(%rbp)
	movq	232(%rax), %rdx
	movq	%rdx, -992(%rbp)
	movq	240(%rax), %rdx
	movq	%rdx, -984(%rbp)
	movq	248(%rax), %rdx
	movq	%rdx, -976(%rbp)
	movq	256(%rax), %rdx
	movq	%rdx, -968(%rbp)
	movq	264(%rax), %rdx
	movq	%rdx, -960(%rbp)
	movq	272(%rax), %rdx
	movq	%rdx, -952(%rbp)
	movq	280(%rax), %rdx
	movq	%rdx, -944(%rbp)
	movq	288(%rax), %rdx
	movq	%rdx, -936(%rbp)
	movq	296(%rax), %rdx
	movq	%rdx, -928(%rbp)
	movq	304(%rax), %rdx
	movq	%rdx, -920(%rbp)
	movq	312(%rax), %rdx
	movq	%rdx, -912(%rbp)
	movq	320(%rax), %rdx
	movq	%rdx, -904(%rbp)
	movq	328(%rax), %rdx
	movq	%rdx, -896(%rbp)
	movq	336(%rax), %rdx
	movq	%rdx, -888(%rbp)
	movq	344(%rax), %rdx
	movq	%rdx, -880(%rbp)
	movq	352(%rax), %rdx
	movq	%rdx, -872(%rbp)
	movq	360(%rax), %rdx
	movq	%rdx, -864(%rbp)
	movq	368(%rax), %rdx
	movq	%rdx, -856(%rbp)
	movq	376(%rax), %rdx
	movq	%rdx, -848(%rbp)
	movq	384(%rax), %rdx
	movq	%rdx, -840(%rbp)
	movq	392(%rax), %rdx
	movq	%rdx, -832(%rbp)
	movq	400(%rax), %rdx
	movq	%rdx, -824(%rbp)
	movq	408(%rax), %rdx
	movq	%rdx, -816(%rbp)
	movq	416(%rax), %rdx
	movq	%rdx, -808(%rbp)
	movq	424(%rax), %rdx
	movq	%rdx, -800(%rbp)
	movq	432(%rax), %rdx
	movq	%rdx, -792(%rbp)
	movq	440(%rax), %rdx
	movq	%rdx, -784(%rbp)
	movq	448(%rax), %rdx
	movq	%rdx, -776(%rbp)
	movq	456(%rax), %rdx
	movq	%rdx, -768(%rbp)
	movq	464(%rax), %rdx
	movq	%rdx, -760(%rbp)
	movq	472(%rax), %rdx
	movq	%rdx, -752(%rbp)
	movq	480(%rax), %rdx
	movq	%rdx, -744(%rbp)
	movq	488(%rax), %rdx
	movq	%rdx, -736(%rbp)
	movq	496(%rax), %rdx
	movq	%rdx, -728(%rbp)
	movq	504(%rax), %rdx
	movq	%rdx, -720(%rbp)
	movq	512(%rax), %rdx
	movq	%rdx, -712(%rbp)
	movq	520(%rax), %rdx
	movq	%rdx, -704(%rbp)
	movq	528(%rax), %rdx
	movq	%rdx, -696(%rbp)
	movq	536(%rax), %rdx
	movq	%rdx, -688(%rbp)
	movl	$0, %eax
	call	next_token
	addq	$0, %rsp
	leaq	-656(%rbp), %rax
	pushq	%rax
	leaq	.LC31(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	movl	$0, %eax
	call	check_punct
	addq	$8, %rsp
	movq	%rax, %rdx
	testq	%rdx, %rdx
	setne	%dl
	movzbq	%dl, %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, %rdx
	popq	%rax
	movb	%dl, (%rax)
	movq	%rdx, %rax
	leaq	g_lx(%rip), %rax
	pushq	%rax
	leaq	-680(%rbp), %rax
	movq	%rax, %rsi
	popq	%rax
	movq	0(%rsi), %rdx
	movq	%rdx, 0(%rax)
	movq	8(%rsi), %rdx
	movq	%rdx, 8(%rax)
	movq	16(%rsi), %rdx
	movq	%rdx, 16(%rax)
	leaq	g_cur(%rip), %rax
	pushq	%rax
	leaq	-1224(%rbp), %rax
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
	movq	72(%rsi), %rdx
	movq	%rdx, 72(%rax)
	movq	80(%rsi), %rdx
	movq	%rdx, 80(%rax)
	movq	88(%rsi), %rdx
	movq	%rdx, 88(%rax)
	movq	96(%rsi), %rdx
	movq	%rdx, 96(%rax)
	movq	104(%rsi), %rdx
	movq	%rdx, 104(%rax)
	movq	112(%rsi), %rdx
	movq	%rdx, 112(%rax)
	movq	120(%rsi), %rdx
	movq	%rdx, 120(%rax)
	movq	128(%rsi), %rdx
	movq	%rdx, 128(%rax)
	movq	136(%rsi), %rdx
	movq	%rdx, 136(%rax)
	movq	144(%rsi), %rdx
	movq	%rdx, 144(%rax)
	movq	152(%rsi), %rdx
	movq	%rdx, 152(%rax)
	movq	160(%rsi), %rdx
	movq	%rdx, 160(%rax)
	movq	168(%rsi), %rdx
	movq	%rdx, 168(%rax)
	movq	176(%rsi), %rdx
	movq	%rdx, 176(%rax)
	movq	184(%rsi), %rdx
	movq	%rdx, 184(%rax)
	movq	192(%rsi), %rdx
	movq	%rdx, 192(%rax)
	movq	200(%rsi), %rdx
	movq	%rdx, 200(%rax)
	movq	208(%rsi), %rdx
	movq	%rdx, 208(%rax)
	movq	216(%rsi), %rdx
	movq	%rdx, 216(%rax)
	movq	224(%rsi), %rdx
	movq	%rdx, 224(%rax)
	movq	232(%rsi), %rdx
	movq	%rdx, 232(%rax)
	movq	240(%rsi), %rdx
	movq	%rdx, 240(%rax)
	movq	248(%rsi), %rdx
	movq	%rdx, 248(%rax)
	movq	256(%rsi), %rdx
	movq	%rdx, 256(%rax)
	movq	264(%rsi), %rdx
	movq	%rdx, 264(%rax)
	movq	272(%rsi), %rdx
	movq	%rdx, 272(%rax)
	movq	280(%rsi), %rdx
	movq	%rdx, 280(%rax)
	movq	288(%rsi), %rdx
	movq	%rdx, 288(%rax)
	movq	296(%rsi), %rdx
	movq	%rdx, 296(%rax)
	movq	304(%rsi), %rdx
	movq	%rdx, 304(%rax)
	movq	312(%rsi), %rdx
	movq	%rdx, 312(%rax)
	movq	320(%rsi), %rdx
	movq	%rdx, 320(%rax)
	movq	328(%rsi), %rdx
	movq	%rdx, 328(%rax)
	movq	336(%rsi), %rdx
	movq	%rdx, 336(%rax)
	movq	344(%rsi), %rdx
	movq	%rdx, 344(%rax)
	movq	352(%rsi), %rdx
	movq	%rdx, 352(%rax)
	movq	360(%rsi), %rdx
	movq	%rdx, 360(%rax)
	movq	368(%rsi), %rdx
	movq	%rdx, 368(%rax)
	movq	376(%rsi), %rdx
	movq	%rdx, 376(%rax)
	movq	384(%rsi), %rdx
	movq	%rdx, 384(%rax)
	movq	392(%rsi), %rdx
	movq	%rdx, 392(%rax)
	movq	400(%rsi), %rdx
	movq	%rdx, 400(%rax)
	movq	408(%rsi), %rdx
	movq	%rdx, 408(%rax)
	movq	416(%rsi), %rdx
	movq	%rdx, 416(%rax)
	movq	424(%rsi), %rdx
	movq	%rdx, 424(%rax)
	movq	432(%rsi), %rdx
	movq	%rdx, 432(%rax)
	movq	440(%rsi), %rdx
	movq	%rdx, 440(%rax)
	movq	448(%rsi), %rdx
	movq	%rdx, 448(%rax)
	movq	456(%rsi), %rdx
	movq	%rdx, 456(%rax)
	movq	464(%rsi), %rdx
	movq	%rdx, 464(%rax)
	movq	472(%rsi), %rdx
	movq	%rdx, 472(%rax)
	movq	480(%rsi), %rdx
	movq	%rdx, 480(%rax)
	movq	488(%rsi), %rdx
	movq	%rdx, 488(%rax)
	movq	496(%rsi), %rdx
	movq	%rdx, 496(%rax)
	movq	504(%rsi), %rdx
	movq	%rdx, 504(%rax)
	movq	512(%rsi), %rdx
	movq	%rdx, 512(%rax)
	movq	520(%rsi), %rdx
	movq	%rdx, 520(%rax)
	movq	528(%rsi), %rdx
	movq	%rdx, 528(%rax)
	movq	536(%rsi), %rdx
	movq	%rdx, 536(%rax)
.L918:
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, -1232(%rbp)
	movzbl	-648(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	xorq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L923
	movzbl	-656(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	xorq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L923:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L922
	leaq	g_cur(%rip), %rax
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
.L922:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L921
	leaq	g_lx(%rip), %rax
	movq	0(%rax), %rdx
	movq	%rdx, -1256(%rbp)
	movq	8(%rax), %rdx
	movq	%rdx, -1248(%rbp)
	movq	16(%rax), %rdx
	movq	%rdx, -1240(%rbp)
	leaq	g_cur(%rip), %rax
	movq	0(%rax), %rdx
	movq	%rdx, -1800(%rbp)
	movq	8(%rax), %rdx
	movq	%rdx, -1792(%rbp)
	movq	16(%rax), %rdx
	movq	%rdx, -1784(%rbp)
	movq	24(%rax), %rdx
	movq	%rdx, -1776(%rbp)
	movq	32(%rax), %rdx
	movq	%rdx, -1768(%rbp)
	movq	40(%rax), %rdx
	movq	%rdx, -1760(%rbp)
	movq	48(%rax), %rdx
	movq	%rdx, -1752(%rbp)
	movq	56(%rax), %rdx
	movq	%rdx, -1744(%rbp)
	movq	64(%rax), %rdx
	movq	%rdx, -1736(%rbp)
	movq	72(%rax), %rdx
	movq	%rdx, -1728(%rbp)
	movq	80(%rax), %rdx
	movq	%rdx, -1720(%rbp)
	movq	88(%rax), %rdx
	movq	%rdx, -1712(%rbp)
	movq	96(%rax), %rdx
	movq	%rdx, -1704(%rbp)
	movq	104(%rax), %rdx
	movq	%rdx, -1696(%rbp)
	movq	112(%rax), %rdx
	movq	%rdx, -1688(%rbp)
	movq	120(%rax), %rdx
	movq	%rdx, -1680(%rbp)
	movq	128(%rax), %rdx
	movq	%rdx, -1672(%rbp)
	movq	136(%rax), %rdx
	movq	%rdx, -1664(%rbp)
	movq	144(%rax), %rdx
	movq	%rdx, -1656(%rbp)
	movq	152(%rax), %rdx
	movq	%rdx, -1648(%rbp)
	movq	160(%rax), %rdx
	movq	%rdx, -1640(%rbp)
	movq	168(%rax), %rdx
	movq	%rdx, -1632(%rbp)
	movq	176(%rax), %rdx
	movq	%rdx, -1624(%rbp)
	movq	184(%rax), %rdx
	movq	%rdx, -1616(%rbp)
	movq	192(%rax), %rdx
	movq	%rdx, -1608(%rbp)
	movq	200(%rax), %rdx
	movq	%rdx, -1600(%rbp)
	movq	208(%rax), %rdx
	movq	%rdx, -1592(%rbp)
	movq	216(%rax), %rdx
	movq	%rdx, -1584(%rbp)
	movq	224(%rax), %rdx
	movq	%rdx, -1576(%rbp)
	movq	232(%rax), %rdx
	movq	%rdx, -1568(%rbp)
	movq	240(%rax), %rdx
	movq	%rdx, -1560(%rbp)
	movq	248(%rax), %rdx
	movq	%rdx, -1552(%rbp)
	movq	256(%rax), %rdx
	movq	%rdx, -1544(%rbp)
	movq	264(%rax), %rdx
	movq	%rdx, -1536(%rbp)
	movq	272(%rax), %rdx
	movq	%rdx, -1528(%rbp)
	movq	280(%rax), %rdx
	movq	%rdx, -1520(%rbp)
	movq	288(%rax), %rdx
	movq	%rdx, -1512(%rbp)
	movq	296(%rax), %rdx
	movq	%rdx, -1504(%rbp)
	movq	304(%rax), %rdx
	movq	%rdx, -1496(%rbp)
	movq	312(%rax), %rdx
	movq	%rdx, -1488(%rbp)
	movq	320(%rax), %rdx
	movq	%rdx, -1480(%rbp)
	movq	328(%rax), %rdx
	movq	%rdx, -1472(%rbp)
	movq	336(%rax), %rdx
	movq	%rdx, -1464(%rbp)
	movq	344(%rax), %rdx
	movq	%rdx, -1456(%rbp)
	movq	352(%rax), %rdx
	movq	%rdx, -1448(%rbp)
	movq	360(%rax), %rdx
	movq	%rdx, -1440(%rbp)
	movq	368(%rax), %rdx
	movq	%rdx, -1432(%rbp)
	movq	376(%rax), %rdx
	movq	%rdx, -1424(%rbp)
	movq	384(%rax), %rdx
	movq	%rdx, -1416(%rbp)
	movq	392(%rax), %rdx
	movq	%rdx, -1408(%rbp)
	movq	400(%rax), %rdx
	movq	%rdx, -1400(%rbp)
	movq	408(%rax), %rdx
	movq	%rdx, -1392(%rbp)
	movq	416(%rax), %rdx
	movq	%rdx, -1384(%rbp)
	movq	424(%rax), %rdx
	movq	%rdx, -1376(%rbp)
	movq	432(%rax), %rdx
	movq	%rdx, -1368(%rbp)
	movq	440(%rax), %rdx
	movq	%rdx, -1360(%rbp)
	movq	448(%rax), %rdx
	movq	%rdx, -1352(%rbp)
	movq	456(%rax), %rdx
	movq	%rdx, -1344(%rbp)
	movq	464(%rax), %rdx
	movq	%rdx, -1336(%rbp)
	movq	472(%rax), %rdx
	movq	%rdx, -1328(%rbp)
	movq	480(%rax), %rdx
	movq	%rdx, -1320(%rbp)
	movq	488(%rax), %rdx
	movq	%rdx, -1312(%rbp)
	movq	496(%rax), %rdx
	movq	%rdx, -1304(%rbp)
	movq	504(%rax), %rdx
	movq	%rdx, -1296(%rbp)
	movq	512(%rax), %rdx
	movq	%rdx, -1288(%rbp)
	movq	520(%rax), %rdx
	movq	%rdx, -1280(%rbp)
	movq	528(%rax), %rdx
	movq	%rdx, -1272(%rbp)
	movq	536(%rax), %rdx
	movq	%rdx, -1264(%rbp)
	movl	$0, %eax
	call	next_token
	addq	$0, %rsp
	leaq	-1232(%rbp), %rax
	pushq	%rax
	leaq	.LC6(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	movl	$0, %eax
	call	check_punct
	addq	$8, %rsp
	movq	%rax, %rdx
	testq	%rdx, %rdx
	setne	%dl
	movzbq	%dl, %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, %rdx
	popq	%rax
	movb	%dl, (%rax)
	movq	%rdx, %rax
	leaq	g_lx(%rip), %rax
	pushq	%rax
	leaq	-1256(%rbp), %rax
	movq	%rax, %rsi
	popq	%rax
	movq	0(%rsi), %rdx
	movq	%rdx, 0(%rax)
	movq	8(%rsi), %rdx
	movq	%rdx, 8(%rax)
	movq	16(%rsi), %rdx
	movq	%rdx, 16(%rax)
	leaq	g_cur(%rip), %rax
	pushq	%rax
	leaq	-1800(%rbp), %rax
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
	movq	72(%rsi), %rdx
	movq	%rdx, 72(%rax)
	movq	80(%rsi), %rdx
	movq	%rdx, 80(%rax)
	movq	88(%rsi), %rdx
	movq	%rdx, 88(%rax)
	movq	96(%rsi), %rdx
	movq	%rdx, 96(%rax)
	movq	104(%rsi), %rdx
	movq	%rdx, 104(%rax)
	movq	112(%rsi), %rdx
	movq	%rdx, 112(%rax)
	movq	120(%rsi), %rdx
	movq	%rdx, 120(%rax)
	movq	128(%rsi), %rdx
	movq	%rdx, 128(%rax)
	movq	136(%rsi), %rdx
	movq	%rdx, 136(%rax)
	movq	144(%rsi), %rdx
	movq	%rdx, 144(%rax)
	movq	152(%rsi), %rdx
	movq	%rdx, 152(%rax)
	movq	160(%rsi), %rdx
	movq	%rdx, 160(%rax)
	movq	168(%rsi), %rdx
	movq	%rdx, 168(%rax)
	movq	176(%rsi), %rdx
	movq	%rdx, 176(%rax)
	movq	184(%rsi), %rdx
	movq	%rdx, 184(%rax)
	movq	192(%rsi), %rdx
	movq	%rdx, 192(%rax)
	movq	200(%rsi), %rdx
	movq	%rdx, 200(%rax)
	movq	208(%rsi), %rdx
	movq	%rdx, 208(%rax)
	movq	216(%rsi), %rdx
	movq	%rdx, 216(%rax)
	movq	224(%rsi), %rdx
	movq	%rdx, 224(%rax)
	movq	232(%rsi), %rdx
	movq	%rdx, 232(%rax)
	movq	240(%rsi), %rdx
	movq	%rdx, 240(%rax)
	movq	248(%rsi), %rdx
	movq	%rdx, 248(%rax)
	movq	256(%rsi), %rdx
	movq	%rdx, 256(%rax)
	movq	264(%rsi), %rdx
	movq	%rdx, 264(%rax)
	movq	272(%rsi), %rdx
	movq	%rdx, 272(%rax)
	movq	280(%rsi), %rdx
	movq	%rdx, 280(%rax)
	movq	288(%rsi), %rdx
	movq	%rdx, 288(%rax)
	movq	296(%rsi), %rdx
	movq	%rdx, 296(%rax)
	movq	304(%rsi), %rdx
	movq	%rdx, 304(%rax)
	movq	312(%rsi), %rdx
	movq	%rdx, 312(%rax)
	movq	320(%rsi), %rdx
	movq	%rdx, 320(%rax)
	movq	328(%rsi), %rdx
	movq	%rdx, 328(%rax)
	movq	336(%rsi), %rdx
	movq	%rdx, 336(%rax)
	movq	344(%rsi), %rdx
	movq	%rdx, 344(%rax)
	movq	352(%rsi), %rdx
	movq	%rdx, 352(%rax)
	movq	360(%rsi), %rdx
	movq	%rdx, 360(%rax)
	movq	368(%rsi), %rdx
	movq	%rdx, 368(%rax)
	movq	376(%rsi), %rdx
	movq	%rdx, 376(%rax)
	movq	384(%rsi), %rdx
	movq	%rdx, 384(%rax)
	movq	392(%rsi), %rdx
	movq	%rdx, 392(%rax)
	movq	400(%rsi), %rdx
	movq	%rdx, 400(%rax)
	movq	408(%rsi), %rdx
	movq	%rdx, 408(%rax)
	movq	416(%rsi), %rdx
	movq	%rdx, 416(%rax)
	movq	424(%rsi), %rdx
	movq	%rdx, 424(%rax)
	movq	432(%rsi), %rdx
	movq	%rdx, 432(%rax)
	movq	440(%rsi), %rdx
	movq	%rdx, 440(%rax)
	movq	448(%rsi), %rdx
	movq	%rdx, 448(%rax)
	movq	456(%rsi), %rdx
	movq	%rdx, 456(%rax)
	movq	464(%rsi), %rdx
	movq	%rdx, 464(%rax)
	movq	472(%rsi), %rdx
	movq	%rdx, 472(%rax)
	movq	480(%rsi), %rdx
	movq	%rdx, 480(%rax)
	movq	488(%rsi), %rdx
	movq	%rdx, 488(%rax)
	movq	496(%rsi), %rdx
	movq	%rdx, 496(%rax)
	movq	504(%rsi), %rdx
	movq	%rdx, 504(%rax)
	movq	512(%rsi), %rdx
	movq	%rdx, 512(%rax)
	movq	520(%rsi), %rdx
	movq	%rdx, 520(%rax)
	movq	528(%rsi), %rdx
	movq	%rdx, 528(%rax)
	movq	536(%rsi), %rdx
	movq	%rdx, 536(%rax)
.L921:
	leaq	g_cur(%rip), %rax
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
	je	.L926
	movzbl	-1232(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L926:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L925
	leaq	-40(%rbp), %rax
	addq	$8, %rax
	pushq	%rax
	leaq	g_cur(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	movl	$0, %eax
	call	tok_text
	addq	$8, %rsp
	pushq	%rax
	leaq	g_cur(%rip), %rax
	addq	$24, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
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
	movl	$0, %eax
	call	next_token
	addq	$0, %rsp
	leaq	g_cur(%rip), %rax
	addq	$4, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -1808(%rbp)
	leaq	g_cur(%rip), %rax
	addq	$8, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -1816(%rbp)
	movl	$0, %eax
	call	next_token
	addq	$0, %rsp
	movq	$6, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	type_make
	addq	$8, %rsp
	addq	$8, %rsp
	pushq	%rax
	leaq	-40(%rbp), %rax
	addq	$8, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	movl	$0, %eax
	call	strdup
	addq	$8, %rsp
	pushq	%rax
	movslq	-1808(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movslq	-1816(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	24(%rsp), %rdi
	movq	16(%rsp), %rsi
	movq	8(%rsp), %rdx
	movq	0(%rsp), %rcx
	movl	$0, %eax
	call	parse_params_after_lparen
	addq	$32, %rsp
	movq	%rax, -1824(%rbp)
	leaq	.LC7(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	expect_punct
	addq	$8, %rsp
	addq	$8, %rsp
	movq	-56(%rbp), %rax
	movq	%rax, -1832(%rbp)
.L927:
	leaq	.LC6(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	accept_punct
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
	je	.L928
	movq	-1832(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	type_ptr
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, -1840(%rbp)
	movq	-1840(%rbp), %rax
	addq	$24, %rax
	pushq	%rax
	movq	-1832(%rbp), %rax
	pushq	%rax
	movq	$0, %rax
	pushq	%rax
	leaq	g_cur(%rip), %rax
	addq	$4, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	leaq	g_cur(%rip), %rax
	addq	$8, %rax
	movslq	(%rax), %rdx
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
	call	parse_params_after_lparen
	addq	$8, %rsp
	addq	$32, %rsp
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	-1840(%rbp), %rax
	addq	$16, %rax
	pushq	%rax
	movq	-1832(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	leaq	-1832(%rbp), %rax
	pushq	%rax
	movq	-1840(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	jmp	.L927
.L928:
	movq	-1824(%rbp), %rax
	pushq	%rax
	movq	-1832(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	leaq	-40(%rbp), %rax
	pushq	%rax
	movq	-1832(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	leaq	-40(%rbp), %rax
	addq	$24, %rax
	pushq	%rax
	movq	-1824(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	leaq	-40(%rbp), %rax
	movq	%rax, %rsi
	movq	-2816(%rbp), %r11
	xorl	%ecx, %ecx
.L929:
	cmpq	$32, %rcx
	jae	.L930
	movzbl	(%rsi,%rcx), %edx
	movb	%dl, (%r11,%rcx)
	incq	%rcx
	jmp	.L929
.L930:
	movq	%r11, %rax
	jmp	.Lepi_366
.L925:
	leaq	g_cur(%rip), %rax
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
	je	.L933
	movzbl	-648(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L934
	movzbl	-656(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L934:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L933:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L932
	leaq	-40(%rbp), %rax
	addq	$8, %rax
	pushq	%rax
	leaq	g_cur(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	movl	$0, %eax
	call	tok_text
	addq	$8, %rsp
	pushq	%rax
	leaq	g_cur(%rip), %rax
	addq	$24, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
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
	movl	$0, %eax
	call	next_token
	addq	$0, %rsp
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -1880(%rbp)
.L935:
	leaq	.LC31(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	accept_punct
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
	je	.L936
	movq	$0, %rax
	movq	%rax, -1888(%rbp)
	leaq	.LC32(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	check_punct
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
	je	.L938
	movl	$0, %eax
	call	parse_ternary
	addq	$0, %rsp
	movq	%rax, -1896(%rbp)
	movq	$0, %rax
	movq	%rax, -1904(%rbp)
	movq	-1896(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L941
	movq	-1896(%rbp), %rax
	pushq	%rax
	leaq	-1904(%rbp), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	eval_const_int
	addq	$16, %rsp
	movq	%rax, %rdx
	testq	%rdx, %rdx
	setne	%dl
	movzbq	%dl, %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L941:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L940
	leaq	-1888(%rbp), %rax
	pushq	%rax
	movq	-1904(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
.L940:
.L938:
	leaq	.LC32(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	expect_punct
	addq	$8, %rsp
	addq	$8, %rsp
	movslq	-1880(%rbp), %rax
	pushq	%rax
	movq	$8, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setl	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L943
	leaq	-1880(%rbp), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
	movq	%rax, %rcx
	imulq	$4, %rcx, %rcx
	pushq	%rcx
	leaq	-1872(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	pushq	%rax
	movq	-1888(%rbp), %rax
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
.L943:
	jmp	.L935
.L936:
	leaq	.LC7(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	expect_punct
	addq	$8, %rsp
	addq	$8, %rsp
	movq	-632(%rbp), %rax
	pushq	%rax
	movq	-56(%rbp), %rax
	pushq	%rax
	movq	$0, %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	finish_grouped_pointer_type
	addq	$8, %rsp
	addq	$24, %rsp
	movq	-640(%rbp), %rax
	movq	%rax, -1912(%rbp)
	movslq	-1880(%rbp), %rax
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
	movq	%rax, -1920(%rbp)
.L944:
	movslq	-1920(%rbp), %rax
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
	je	.L945
	movq	$20, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	type_make
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, -1928(%rbp)
	movq	-1928(%rbp), %rax
	addq	$16, %rax
	pushq	%rax
	movq	-1912(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	-1928(%rbp), %rax
	addq	$32, %rax
	pushq	%rax
	movslq	-1920(%rbp), %rax
	movq	%rax, %rcx
	imulq	$4, %rcx, %rcx
	pushq	%rcx
	leaq	-1872(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	leaq	-1912(%rbp), %rax
	pushq	%rax
	movq	-1928(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
.L946:
	leaq	-1920(%rbp), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	subq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
	jmp	.L944
.L945:
	leaq	-40(%rbp), %rax
	pushq	%rax
	movq	-1912(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	leaq	-40(%rbp), %rax
	addq	$8, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	leaq	-40(%rbp), %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	ptvar_add
	addq	$16, %rsp
	leaq	.LC48(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	accept_punct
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
	je	.L948
	leaq	-40(%rbp), %rax
	addq	$16, %rax
	pushq	%rax
	subq	$8, %rsp
	movl	$0, %eax
	call	parse_initializer
	addq	$8, %rsp
	addq	$0, %rsp
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
.L948:
	leaq	-40(%rbp), %rax
	movq	%rax, %rsi
	movq	-2816(%rbp), %r11
	xorl	%ecx, %ecx
.L949:
	cmpq	$32, %rcx
	jae	.L950
	movzbl	(%rsi,%rcx), %edx
	movb	%dl, (%r11,%rcx)
	incq	%rcx
	jmp	.L949
.L950:
	movq	%r11, %rax
	jmp	.Lepi_366
.L932:
.L916:
	leaq	g_cur(%rip), %rax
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
	je	.L952
	leaq	g_lx(%rip), %rax
	movq	0(%rax), %rdx
	movq	%rdx, -1952(%rbp)
	movq	8(%rax), %rdx
	movq	%rdx, -1944(%rbp)
	movq	16(%rax), %rdx
	movq	%rdx, -1936(%rbp)
	leaq	g_cur(%rip), %rax
	movq	0(%rax), %rdx
	movq	%rdx, -2496(%rbp)
	movq	8(%rax), %rdx
	movq	%rdx, -2488(%rbp)
	movq	16(%rax), %rdx
	movq	%rdx, -2480(%rbp)
	movq	24(%rax), %rdx
	movq	%rdx, -2472(%rbp)
	movq	32(%rax), %rdx
	movq	%rdx, -2464(%rbp)
	movq	40(%rax), %rdx
	movq	%rdx, -2456(%rbp)
	movq	48(%rax), %rdx
	movq	%rdx, -2448(%rbp)
	movq	56(%rax), %rdx
	movq	%rdx, -2440(%rbp)
	movq	64(%rax), %rdx
	movq	%rdx, -2432(%rbp)
	movq	72(%rax), %rdx
	movq	%rdx, -2424(%rbp)
	movq	80(%rax), %rdx
	movq	%rdx, -2416(%rbp)
	movq	88(%rax), %rdx
	movq	%rdx, -2408(%rbp)
	movq	96(%rax), %rdx
	movq	%rdx, -2400(%rbp)
	movq	104(%rax), %rdx
	movq	%rdx, -2392(%rbp)
	movq	112(%rax), %rdx
	movq	%rdx, -2384(%rbp)
	movq	120(%rax), %rdx
	movq	%rdx, -2376(%rbp)
	movq	128(%rax), %rdx
	movq	%rdx, -2368(%rbp)
	movq	136(%rax), %rdx
	movq	%rdx, -2360(%rbp)
	movq	144(%rax), %rdx
	movq	%rdx, -2352(%rbp)
	movq	152(%rax), %rdx
	movq	%rdx, -2344(%rbp)
	movq	160(%rax), %rdx
	movq	%rdx, -2336(%rbp)
	movq	168(%rax), %rdx
	movq	%rdx, -2328(%rbp)
	movq	176(%rax), %rdx
	movq	%rdx, -2320(%rbp)
	movq	184(%rax), %rdx
	movq	%rdx, -2312(%rbp)
	movq	192(%rax), %rdx
	movq	%rdx, -2304(%rbp)
	movq	200(%rax), %rdx
	movq	%rdx, -2296(%rbp)
	movq	208(%rax), %rdx
	movq	%rdx, -2288(%rbp)
	movq	216(%rax), %rdx
	movq	%rdx, -2280(%rbp)
	movq	224(%rax), %rdx
	movq	%rdx, -2272(%rbp)
	movq	232(%rax), %rdx
	movq	%rdx, -2264(%rbp)
	movq	240(%rax), %rdx
	movq	%rdx, -2256(%rbp)
	movq	248(%rax), %rdx
	movq	%rdx, -2248(%rbp)
	movq	256(%rax), %rdx
	movq	%rdx, -2240(%rbp)
	movq	264(%rax), %rdx
	movq	%rdx, -2232(%rbp)
	movq	272(%rax), %rdx
	movq	%rdx, -2224(%rbp)
	movq	280(%rax), %rdx
	movq	%rdx, -2216(%rbp)
	movq	288(%rax), %rdx
	movq	%rdx, -2208(%rbp)
	movq	296(%rax), %rdx
	movq	%rdx, -2200(%rbp)
	movq	304(%rax), %rdx
	movq	%rdx, -2192(%rbp)
	movq	312(%rax), %rdx
	movq	%rdx, -2184(%rbp)
	movq	320(%rax), %rdx
	movq	%rdx, -2176(%rbp)
	movq	328(%rax), %rdx
	movq	%rdx, -2168(%rbp)
	movq	336(%rax), %rdx
	movq	%rdx, -2160(%rbp)
	movq	344(%rax), %rdx
	movq	%rdx, -2152(%rbp)
	movq	352(%rax), %rdx
	movq	%rdx, -2144(%rbp)
	movq	360(%rax), %rdx
	movq	%rdx, -2136(%rbp)
	movq	368(%rax), %rdx
	movq	%rdx, -2128(%rbp)
	movq	376(%rax), %rdx
	movq	%rdx, -2120(%rbp)
	movq	384(%rax), %rdx
	movq	%rdx, -2112(%rbp)
	movq	392(%rax), %rdx
	movq	%rdx, -2104(%rbp)
	movq	400(%rax), %rdx
	movq	%rdx, -2096(%rbp)
	movq	408(%rax), %rdx
	movq	%rdx, -2088(%rbp)
	movq	416(%rax), %rdx
	movq	%rdx, -2080(%rbp)
	movq	424(%rax), %rdx
	movq	%rdx, -2072(%rbp)
	movq	432(%rax), %rdx
	movq	%rdx, -2064(%rbp)
	movq	440(%rax), %rdx
	movq	%rdx, -2056(%rbp)
	movq	448(%rax), %rdx
	movq	%rdx, -2048(%rbp)
	movq	456(%rax), %rdx
	movq	%rdx, -2040(%rbp)
	movq	464(%rax), %rdx
	movq	%rdx, -2032(%rbp)
	movq	472(%rax), %rdx
	movq	%rdx, -2024(%rbp)
	movq	480(%rax), %rdx
	movq	%rdx, -2016(%rbp)
	movq	488(%rax), %rdx
	movq	%rdx, -2008(%rbp)
	movq	496(%rax), %rdx
	movq	%rdx, -2000(%rbp)
	movq	504(%rax), %rdx
	movq	%rdx, -1992(%rbp)
	movq	512(%rax), %rdx
	movq	%rdx, -1984(%rbp)
	movq	520(%rax), %rdx
	movq	%rdx, -1976(%rbp)
	movq	528(%rax), %rdx
	movq	%rdx, -1968(%rbp)
	movq	536(%rax), %rdx
	movq	%rdx, -1960(%rbp)
	movl	$0, %eax
	call	next_token
	addq	$0, %rsp
	leaq	.LC7(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	check_punct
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
	movq	%rax, -2504(%rbp)
	leaq	g_lx(%rip), %rax
	pushq	%rax
	leaq	-1952(%rbp), %rax
	movq	%rax, %rsi
	popq	%rax
	movq	0(%rsi), %rdx
	movq	%rdx, 0(%rax)
	movq	8(%rsi), %rdx
	movq	%rdx, 8(%rax)
	movq	16(%rsi), %rdx
	movq	%rdx, 16(%rax)
	leaq	g_cur(%rip), %rax
	pushq	%rax
	leaq	-2496(%rbp), %rax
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
	movq	72(%rsi), %rdx
	movq	%rdx, 72(%rax)
	movq	80(%rsi), %rdx
	movq	%rdx, 80(%rax)
	movq	88(%rsi), %rdx
	movq	%rdx, 88(%rax)
	movq	96(%rsi), %rdx
	movq	%rdx, 96(%rax)
	movq	104(%rsi), %rdx
	movq	%rdx, 104(%rax)
	movq	112(%rsi), %rdx
	movq	%rdx, 112(%rax)
	movq	120(%rsi), %rdx
	movq	%rdx, 120(%rax)
	movq	128(%rsi), %rdx
	movq	%rdx, 128(%rax)
	movq	136(%rsi), %rdx
	movq	%rdx, 136(%rax)
	movq	144(%rsi), %rdx
	movq	%rdx, 144(%rax)
	movq	152(%rsi), %rdx
	movq	%rdx, 152(%rax)
	movq	160(%rsi), %rdx
	movq	%rdx, 160(%rax)
	movq	168(%rsi), %rdx
	movq	%rdx, 168(%rax)
	movq	176(%rsi), %rdx
	movq	%rdx, 176(%rax)
	movq	184(%rsi), %rdx
	movq	%rdx, 184(%rax)
	movq	192(%rsi), %rdx
	movq	%rdx, 192(%rax)
	movq	200(%rsi), %rdx
	movq	%rdx, 200(%rax)
	movq	208(%rsi), %rdx
	movq	%rdx, 208(%rax)
	movq	216(%rsi), %rdx
	movq	%rdx, 216(%rax)
	movq	224(%rsi), %rdx
	movq	%rdx, 224(%rax)
	movq	232(%rsi), %rdx
	movq	%rdx, 232(%rax)
	movq	240(%rsi), %rdx
	movq	%rdx, 240(%rax)
	movq	248(%rsi), %rdx
	movq	%rdx, 248(%rax)
	movq	256(%rsi), %rdx
	movq	%rdx, 256(%rax)
	movq	264(%rsi), %rdx
	movq	%rdx, 264(%rax)
	movq	272(%rsi), %rdx
	movq	%rdx, 272(%rax)
	movq	280(%rsi), %rdx
	movq	%rdx, 280(%rax)
	movq	288(%rsi), %rdx
	movq	%rdx, 288(%rax)
	movq	296(%rsi), %rdx
	movq	%rdx, 296(%rax)
	movq	304(%rsi), %rdx
	movq	%rdx, 304(%rax)
	movq	312(%rsi), %rdx
	movq	%rdx, 312(%rax)
	movq	320(%rsi), %rdx
	movq	%rdx, 320(%rax)
	movq	328(%rsi), %rdx
	movq	%rdx, 328(%rax)
	movq	336(%rsi), %rdx
	movq	%rdx, 336(%rax)
	movq	344(%rsi), %rdx
	movq	%rdx, 344(%rax)
	movq	352(%rsi), %rdx
	movq	%rdx, 352(%rax)
	movq	360(%rsi), %rdx
	movq	%rdx, 360(%rax)
	movq	368(%rsi), %rdx
	movq	%rdx, 368(%rax)
	movq	376(%rsi), %rdx
	movq	%rdx, 376(%rax)
	movq	384(%rsi), %rdx
	movq	%rdx, 384(%rax)
	movq	392(%rsi), %rdx
	movq	%rdx, 392(%rax)
	movq	400(%rsi), %rdx
	movq	%rdx, 400(%rax)
	movq	408(%rsi), %rdx
	movq	%rdx, 408(%rax)
	movq	416(%rsi), %rdx
	movq	%rdx, 416(%rax)
	movq	424(%rsi), %rdx
	movq	%rdx, 424(%rax)
	movq	432(%rsi), %rdx
	movq	%rdx, 432(%rax)
	movq	440(%rsi), %rdx
	movq	%rdx, 440(%rax)
	movq	448(%rsi), %rdx
	movq	%rdx, 448(%rax)
	movq	456(%rsi), %rdx
	movq	%rdx, 456(%rax)
	movq	464(%rsi), %rdx
	movq	%rdx, 464(%rax)
	movq	472(%rsi), %rdx
	movq	%rdx, 472(%rax)
	movq	480(%rsi), %rdx
	movq	%rdx, 480(%rax)
	movq	488(%rsi), %rdx
	movq	%rdx, 488(%rax)
	movq	496(%rsi), %rdx
	movq	%rdx, 496(%rax)
	movq	504(%rsi), %rdx
	movq	%rdx, 504(%rax)
	movq	512(%rsi), %rdx
	movq	%rdx, 512(%rax)
	movq	520(%rsi), %rdx
	movq	%rdx, 520(%rax)
	movq	528(%rsi), %rdx
	movq	%rdx, 528(%rax)
	movq	536(%rsi), %rdx
	movq	%rdx, 536(%rax)
	movzbl	-2504(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L954
	leaq	-40(%rbp), %rax
	addq	$8, %rax
	pushq	%rax
	leaq	g_cur(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	movl	$0, %eax
	call	tok_text
	addq	$8, %rsp
	pushq	%rax
	leaq	g_cur(%rip), %rax
	addq	$24, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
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
	movl	$0, %eax
	call	next_token
	addq	$0, %rsp
	movl	$0, %eax
	call	next_token
	addq	$0, %rsp
	leaq	-40(%rbp), %rax
	pushq	%rax
	movq	-56(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	jmp	.Luser_366_1
.L954:
.L952:
	leaq	g_lx(%rip), %rax
	pushq	%rax
	leaq	-80(%rbp), %rax
	movq	%rax, %rsi
	popq	%rax
	movq	0(%rsi), %rdx
	movq	%rdx, 0(%rax)
	movq	8(%rsi), %rdx
	movq	%rdx, 8(%rax)
	movq	16(%rsi), %rdx
	movq	%rdx, 16(%rax)
	leaq	g_cur(%rip), %rax
	pushq	%rax
	leaq	-624(%rbp), %rax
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
	movq	72(%rsi), %rdx
	movq	%rdx, 72(%rax)
	movq	80(%rsi), %rdx
	movq	%rdx, 80(%rax)
	movq	88(%rsi), %rdx
	movq	%rdx, 88(%rax)
	movq	96(%rsi), %rdx
	movq	%rdx, 96(%rax)
	movq	104(%rsi), %rdx
	movq	%rdx, 104(%rax)
	movq	112(%rsi), %rdx
	movq	%rdx, 112(%rax)
	movq	120(%rsi), %rdx
	movq	%rdx, 120(%rax)
	movq	128(%rsi), %rdx
	movq	%rdx, 128(%rax)
	movq	136(%rsi), %rdx
	movq	%rdx, 136(%rax)
	movq	144(%rsi), %rdx
	movq	%rdx, 144(%rax)
	movq	152(%rsi), %rdx
	movq	%rdx, 152(%rax)
	movq	160(%rsi), %rdx
	movq	%rdx, 160(%rax)
	movq	168(%rsi), %rdx
	movq	%rdx, 168(%rax)
	movq	176(%rsi), %rdx
	movq	%rdx, 176(%rax)
	movq	184(%rsi), %rdx
	movq	%rdx, 184(%rax)
	movq	192(%rsi), %rdx
	movq	%rdx, 192(%rax)
	movq	200(%rsi), %rdx
	movq	%rdx, 200(%rax)
	movq	208(%rsi), %rdx
	movq	%rdx, 208(%rax)
	movq	216(%rsi), %rdx
	movq	%rdx, 216(%rax)
	movq	224(%rsi), %rdx
	movq	%rdx, 224(%rax)
	movq	232(%rsi), %rdx
	movq	%rdx, 232(%rax)
	movq	240(%rsi), %rdx
	movq	%rdx, 240(%rax)
	movq	248(%rsi), %rdx
	movq	%rdx, 248(%rax)
	movq	256(%rsi), %rdx
	movq	%rdx, 256(%rax)
	movq	264(%rsi), %rdx
	movq	%rdx, 264(%rax)
	movq	272(%rsi), %rdx
	movq	%rdx, 272(%rax)
	movq	280(%rsi), %rdx
	movq	%rdx, 280(%rax)
	movq	288(%rsi), %rdx
	movq	%rdx, 288(%rax)
	movq	296(%rsi), %rdx
	movq	%rdx, 296(%rax)
	movq	304(%rsi), %rdx
	movq	%rdx, 304(%rax)
	movq	312(%rsi), %rdx
	movq	%rdx, 312(%rax)
	movq	320(%rsi), %rdx
	movq	%rdx, 320(%rax)
	movq	328(%rsi), %rdx
	movq	%rdx, 328(%rax)
	movq	336(%rsi), %rdx
	movq	%rdx, 336(%rax)
	movq	344(%rsi), %rdx
	movq	%rdx, 344(%rax)
	movq	352(%rsi), %rdx
	movq	%rdx, 352(%rax)
	movq	360(%rsi), %rdx
	movq	%rdx, 360(%rax)
	movq	368(%rsi), %rdx
	movq	%rdx, 368(%rax)
	movq	376(%rsi), %rdx
	movq	%rdx, 376(%rax)
	movq	384(%rsi), %rdx
	movq	%rdx, 384(%rax)
	movq	392(%rsi), %rdx
	movq	%rdx, 392(%rax)
	movq	400(%rsi), %rdx
	movq	%rdx, 400(%rax)
	movq	408(%rsi), %rdx
	movq	%rdx, 408(%rax)
	movq	416(%rsi), %rdx
	movq	%rdx, 416(%rax)
	movq	424(%rsi), %rdx
	movq	%rdx, 424(%rax)
	movq	432(%rsi), %rdx
	movq	%rdx, 432(%rax)
	movq	440(%rsi), %rdx
	movq	%rdx, 440(%rax)
	movq	448(%rsi), %rdx
	movq	%rdx, 448(%rax)
	movq	456(%rsi), %rdx
	movq	%rdx, 456(%rax)
	movq	464(%rsi), %rdx
	movq	%rdx, 464(%rax)
	movq	472(%rsi), %rdx
	movq	%rdx, 472(%rax)
	movq	480(%rsi), %rdx
	movq	%rdx, 480(%rax)
	movq	488(%rsi), %rdx
	movq	%rdx, 488(%rax)
	movq	496(%rsi), %rdx
	movq	%rdx, 496(%rax)
	movq	504(%rsi), %rdx
	movq	%rdx, 504(%rax)
	movq	512(%rsi), %rdx
	movq	%rdx, 512(%rax)
	movq	520(%rsi), %rdx
	movq	%rdx, 520(%rax)
	movq	528(%rsi), %rdx
	movq	%rdx, 528(%rax)
	movq	536(%rsi), %rdx
	movq	%rdx, 536(%rax)
.L914:
	leaq	g_cur(%rip), %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$1, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L956
	leaq	g_cur(%rip), %rax
	addq	$4, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	leaq	g_cur(%rip), %rax
	addq	$8, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	leaq	.LC97(%rip), %rax
	pushq	%rax
	leaq	g_cur(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	movl	$0, %eax
	call	tok_len
	addq	$8, %rsp
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	leaq	g_cur(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	tok_text
	addq	$8, %rsp
	addq	$8, %rsp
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
	leaq	-40(%rbp), %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	leaq	-40(%rbp), %rax
	movq	%rax, %rsi
	movq	-2816(%rbp), %r11
	xorl	%ecx, %ecx
.L957:
	cmpq	$32, %rcx
	jae	.L958
	movzbl	(%rsi,%rcx), %edx
	movb	%dl, (%r11,%rcx)
	incq	%rcx
	jmp	.L957
.L958:
	movq	%r11, %rax
	jmp	.Lepi_366
.L956:
	leaq	-40(%rbp), %rax
	addq	$8, %rax
	pushq	%rax
	leaq	g_cur(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	movl	$0, %eax
	call	tok_text
	addq	$8, %rsp
	pushq	%rax
	leaq	g_cur(%rip), %rax
	addq	$24, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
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
	movl	$0, %eax
	call	next_token
	addq	$0, %rsp
	leaq	.LC6(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	check_punct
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
	je	.L960
	movl	$0, %eax
	call	next_token
	addq	$0, %rsp
	movq	-56(%rbp), %rax
	pushq	%rax
	leaq	-40(%rbp), %rax
	addq	$8, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	movl	$0, %eax
	call	strdup
	addq	$8, %rsp
	pushq	%rax
	leaq	g_cur(%rip), %rax
	addq	$4, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	leaq	g_cur(%rip), %rax
	addq	$8, %rax
	movslq	(%rax), %rdx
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
	call	parse_params_after_lparen
	addq	$32, %rsp
	movq	%rax, -2512(%rbp)
	leaq	-40(%rbp), %rax
	pushq	%rax
	movq	-56(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	leaq	-40(%rbp), %rax
	addq	$16, %rax
	pushq	%rax
	movq	$0, %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	leaq	-40(%rbp), %rax
	addq	$24, %rax
	pushq	%rax
	movq	-2512(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	leaq	-40(%rbp), %rax
	movq	%rax, %rsi
	movq	-2816(%rbp), %r11
	xorl	%ecx, %ecx
.L961:
	cmpq	$32, %rcx
	jae	.L962
	movzbl	(%rsi,%rcx), %edx
	movb	%dl, (%r11,%rcx)
	incq	%rcx
	jmp	.L961
.L962:
	movq	%r11, %rax
	jmp	.Lepi_366
.L960:
	leaq	-40(%rbp), %rax
	pushq	%rax
	movq	-56(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
.Luser_366_1:
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -2584(%rbp)
	movq	$1, %rax
	negq	%rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -2592(%rbp)
	movq	$0, -2720(%rbp)
	movq	$0, -2712(%rbp)
	movq	$0, -2704(%rbp)
	movq	$0, -2696(%rbp)
	movq	$0, -2688(%rbp)
	movq	$0, -2680(%rbp)
	movq	$0, -2672(%rbp)
	movq	$0, -2664(%rbp)
	movq	$0, -2656(%rbp)
	movq	$0, -2648(%rbp)
	movq	$0, -2640(%rbp)
	movq	$0, -2632(%rbp)
	movq	$0, -2624(%rbp)
	movq	$0, -2616(%rbp)
	movq	$0, -2608(%rbp)
	movq	$0, -2600(%rbp)
	movq	$0, %rax
	movq	%rax, %rdx
	leaq	-2720(%rbp), %rax
	movq	%rdx, (%rax)
.L963:
	leaq	.LC31(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	accept_punct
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
	je	.L967
	jmp	.L964
.L967:
	movq	$0, %rax
	movq	%rax, -2728(%rbp)
	leaq	.LC32(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	check_punct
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
	je	.L968
	leaq	-2728(%rbp), %rax
	pushq	%rax
	movq	$0, %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movslq	-2592(%rbp), %rax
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
	je	.L971
	leaq	-2592(%rbp), %rax
	pushq	%rax
	movslq	-2584(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
.L971:
	jmp	.L969
.L968:
	movl	$0, %eax
	call	parse_ternary
	addq	$0, %rsp
	movq	%rax, -2736(%rbp)
	movq	$0, %rax
	movq	%rax, -2744(%rbp)
	movq	-2736(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L974
	movq	-2736(%rbp), %rax
	pushq	%rax
	leaq	-2744(%rbp), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	eval_const_int
	addq	$16, %rsp
	movq	%rax, %rdx
	testq	%rdx, %rdx
	setne	%dl
	movzbq	%dl, %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L974:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L972
	leaq	-2728(%rbp), %rax
	pushq	%rax
	movq	-2744(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	jmp	.L973
.L972:
	movq	-2736(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L977
	movq	-2736(%rbp), %rax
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
.L977:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L975
	leaq	-2728(%rbp), %rax
	pushq	%rax
	movq	-2736(%rbp), %rax
	addq	$56, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	jmp	.L976
.L975:
	leaq	-2728(%rbp), %rax
	pushq	%rax
	movq	$0, %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movslq	-2584(%rbp), %rax
	pushq	%rax
	movq	$16, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setl	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L979
	movslq	-2584(%rbp), %rax
	movq	%rax, %rcx
	imulq	$8, %rcx, %rcx
	pushq	%rcx
	leaq	-2720(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	pushq	%rax
	movq	-2736(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
.L979:
.L976:
.L973:
.L969:
	leaq	.LC32(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	expect_punct
	addq	$8, %rsp
	addq	$8, %rsp
	movslq	-2584(%rbp), %rax
	pushq	%rax
	movq	$16, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setl	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L981
	leaq	-2584(%rbp), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
	movq	%rax, %rcx
	imulq	$4, %rcx, %rcx
	pushq	%rcx
	leaq	-2576(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	pushq	%rax
	movq	-2728(%rbp), %rax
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
.L981:
.L965:
	jmp	.L963
.L964:
	movslq	-2584(%rbp), %rax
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
	je	.L983
	leaq	-40(%rbp), %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, -2752(%rbp)
	movslq	-2584(%rbp), %rax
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
	movq	%rax, -2760(%rbp)
.L984:
	movslq	-2760(%rbp), %rax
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
	je	.L985
	movq	$20, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	type_make
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, -2768(%rbp)
	movq	-2768(%rbp), %rax
	addq	$16, %rax
	pushq	%rax
	movq	-2752(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	-2768(%rbp), %rax
	addq	$32, %rax
	pushq	%rax
	movslq	-2760(%rbp), %rax
	movq	%rax, %rcx
	imulq	$4, %rcx, %rcx
	pushq	%rcx
	leaq	-2576(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	leaq	-2752(%rbp), %rax
	pushq	%rax
	movq	-2768(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
.L986:
	leaq	-2760(%rbp), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	subq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
	jmp	.L984
.L985:
	leaq	-40(%rbp), %rax
	pushq	%rax
	movq	-2752(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	leaq	-40(%rbp), %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, -2776(%rbp)
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -2784(%rbp)
.L987:
	movslq	-2784(%rbp), %rax
	pushq	%rax
	movslq	-2584(%rbp), %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setl	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L990
	movq	-2776(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L990:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L988
	movslq	-2784(%rbp), %rax
	movq	%rax, %rcx
	imulq	$8, %rcx, %rcx
	pushq	%rcx
	leaq	-2720(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L992
	movq	-2776(%rbp), %rax
	addq	$304, %rax
	pushq	%rax
	movslq	-2784(%rbp), %rax
	movq	%rax, %rcx
	imulq	$8, %rcx, %rcx
	pushq	%rcx
	leaq	-2720(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
.L992:
	leaq	-2776(%rbp), %rax
	pushq	%rax
	movq	-2776(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
.L989:
	leaq	-2784(%rbp), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
	jmp	.L987
.L988:
.L983:
	movzbl	g_constexpr_mode(%rip), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L994
	leaq	-40(%rbp), %rax
	pushq	%rax
	leaq	-40(%rbp), %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$1, %rax
	movq	%rax, %rdx
	movl	%edx, %edx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	subq	$8, %rsp
	movl	$0, %eax
	call	type_add_qualifiers
	addq	$8, %rsp
	addq	$16, %rsp
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
.L994:
	leaq	-40(%rbp), %rax
	addq	$8, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	leaq	-40(%rbp), %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	ptvar_add
	addq	$16, %rsp
	movslq	g_n_ptvars(%rip), %rax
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
	movq	%rax, -2792(%rbp)
	leaq	.LC48(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	accept_punct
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
	je	.L996
	leaq	-40(%rbp), %rax
	addq	$16, %rax
	pushq	%rax
	subq	$8, %rsp
	movl	$0, %eax
	call	parse_initializer
	addq	$8, %rsp
	addq	$0, %rsp
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	leaq	-40(%rbp), %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	leaq	-40(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	fix_unsized_array
	addq	$16, %rsp
	movzbl	g_constexpr_mode(%rip), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1000
	leaq	-40(%rbp), %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	is_integer_type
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
.L1000:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L999
	leaq	-40(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	leaq	-2800(%rbp), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	eval_const_int
	addq	$16, %rsp
	movq	%rax, %rdx
	testq	%rdx, %rdx
	setne	%dl
	movzbq	%dl, %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L999:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L998
	movslq	-2792(%rbp), %rax
	movq	%rax, %rcx
	imulq	$48, %rcx, %rcx
	pushq	%rcx
	movq	g_ptvars(%rip), %rax
	popq	%rcx
	addq	%rcx, %rax
	addq	$32, %rax
	pushq	%rax
	movq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, %rdx
	popq	%rax
	movb	%dl, (%rax)
	movq	%rdx, %rax
	movslq	-2792(%rbp), %rax
	movq	%rax, %rcx
	imulq	$48, %rcx, %rcx
	pushq	%rcx
	movq	g_ptvars(%rip), %rax
	popq	%rcx
	addq	%rcx, %rax
	addq	$40, %rax
	pushq	%rax
	leaq	-40(%rbp), %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-2800(%rbp), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	subq	$8, %rsp
	movl	$0, %eax
	call	convert_integer_constant
	addq	$8, %rsp
	addq	$16, %rsp
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
.L998:
.L996:
	leaq	-40(%rbp), %rax
	movq	%rax, %rsi
	movq	-2816(%rbp), %r11
	xorl	%ecx, %ecx
.L1001:
	cmpq	$32, %rcx
	jae	.L1002
	movzbl	(%rsi,%rcx), %edx
	movb	%dl, (%r11,%rcx)
	incq	%rcx
	jmp	.L1001
.L1002:
	movq	%r11, %rax
	jmp	.Lepi_366
.Lepi_366:
	leave
	ret
	.size	parse_declarator, .-parse_declarator
	.text
	.type	parse_assignment, @function
parse_assignment:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$64, %rsp
	movl	$0, %eax
	call	parse_ternary
	addq	$0, %rsp
	movq	%rax, -8(%rbp)
	leaq	g_cur(%rip), %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$6, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1004
	leaq	g_cur(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	tok_text
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, -16(%rbp)
	leaq	g_cur(%rip), %rax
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
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -24(%rbp)
	movslq	-24(%rbp), %rax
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
	je	.L1007
	movslq	-24(%rbp), %rax
	pushq	%rax
	movq	$3, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setle	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L1007:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1006
	movq	$0, -32(%rbp)
	movq	$0, %rax
	movq	%rax, %rdx
	movsbq	%dl, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	leaq	-32(%rbp), %rax
	movb	%dl, (%rax)
	leaq	-32(%rbp), %rax
	pushq	%rax
	movq	-16(%rbp), %rax
	pushq	%rax
	movslq	-24(%rbp), %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	memcpy
	addq	$8, %rsp
	addq	$24, %rsp
	movslq	-24(%rbp), %rax
	movq	%rax, %rcx
	pushq	%rcx
	leaq	-32(%rbp), %rax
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
	testq	%rax, %rax
	jne	.L1019
	leaq	-32(%rbp), %rax
	pushq	%rax
	leaq	.LC98(%rip), %rax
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
.L1019:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L1018
	leaq	-32(%rbp), %rax
	pushq	%rax
	leaq	.LC99(%rip), %rax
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
.L1018:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L1017
	leaq	-32(%rbp), %rax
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
.L1017:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L1016
	leaq	-32(%rbp), %rax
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
.L1016:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L1015
	leaq	-32(%rbp), %rax
	pushq	%rax
	leaq	.LC102(%rip), %rax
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
.L1015:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L1014
	leaq	-32(%rbp), %rax
	pushq	%rax
	leaq	.LC103(%rip), %rax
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
.L1014:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L1013
	leaq	-32(%rbp), %rax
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
.L1013:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L1012
	leaq	-32(%rbp), %rax
	pushq	%rax
	leaq	.LC105(%rip), %rax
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
.L1012:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L1011
	leaq	-32(%rbp), %rax
	pushq	%rax
	leaq	.LC106(%rip), %rax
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
.L1011:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L1010
	leaq	-32(%rbp), %rax
	pushq	%rax
	leaq	.LC107(%rip), %rax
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
.L1010:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1009
	leaq	-32(%rbp), %rax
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
	testq	%rax, %rax
	je	.L1020
	leaq	-40(%rbp), %rax
	pushq	%rax
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	jmp	.L1021
.L1020:
	leaq	-32(%rbp), %rax
	pushq	%rax
	leaq	.LC98(%rip), %rax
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
	je	.L1022
	leaq	-40(%rbp), %rax
	pushq	%rax
	movq	$1, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	jmp	.L1023
.L1022:
	leaq	-32(%rbp), %rax
	pushq	%rax
	leaq	.LC99(%rip), %rax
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
	je	.L1024
	leaq	-40(%rbp), %rax
	pushq	%rax
	movq	$2, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	jmp	.L1025
.L1024:
	leaq	-32(%rbp), %rax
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
	je	.L1026
	leaq	-40(%rbp), %rax
	pushq	%rax
	movq	$3, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	jmp	.L1027
.L1026:
	leaq	-32(%rbp), %rax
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
	je	.L1028
	leaq	-40(%rbp), %rax
	pushq	%rax
	movq	$4, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	jmp	.L1029
.L1028:
	leaq	-32(%rbp), %rax
	pushq	%rax
	leaq	.LC102(%rip), %rax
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
	je	.L1030
	leaq	-40(%rbp), %rax
	pushq	%rax
	movq	$5, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	jmp	.L1031
.L1030:
	leaq	-32(%rbp), %rax
	pushq	%rax
	leaq	.LC103(%rip), %rax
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
	je	.L1032
	leaq	-40(%rbp), %rax
	pushq	%rax
	movq	$6, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	jmp	.L1033
.L1032:
	leaq	-32(%rbp), %rax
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
	je	.L1034
	leaq	-40(%rbp), %rax
	pushq	%rax
	movq	$7, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	jmp	.L1035
.L1034:
	leaq	-32(%rbp), %rax
	pushq	%rax
	leaq	.LC105(%rip), %rax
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
	je	.L1036
	leaq	-40(%rbp), %rax
	pushq	%rax
	movq	$8, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	jmp	.L1037
.L1036:
	leaq	-32(%rbp), %rax
	pushq	%rax
	leaq	.LC106(%rip), %rax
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
	je	.L1038
	leaq	-40(%rbp), %rax
	pushq	%rax
	movq	$10, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	jmp	.L1039
.L1038:
	leaq	-40(%rbp), %rax
	pushq	%rax
	movq	$9, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
.L1039:
.L1037:
.L1035:
.L1033:
.L1031:
.L1029:
.L1027:
.L1025:
.L1023:
.L1021:
	leaq	g_cur(%rip), %rax
	addq	$4, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -48(%rbp)
	leaq	g_cur(%rip), %rax
	addq	$8, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -56(%rbp)
	movl	$0, %eax
	call	next_token
	addq	$0, %rsp
	movl	$0, %eax
	call	parse_assignment
	addq	$0, %rsp
	movq	%rax, -64(%rbp)
	movslq	-40(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	-64(%rbp), %rax
	pushq	%rax
	movslq	-48(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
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
	call	mk_bin
	addq	$8, %rsp
	addq	$40, %rsp
	jmp	.Lepi_383
.L1009:
.L1006:
.L1004:
	movq	-8(%rbp), %rax
	jmp	.Lepi_383
.Lepi_383:
	leave
	ret
	.size	parse_assignment, .-parse_assignment
	.text
	.type	parse_ternary, @function
parse_ternary:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$48, %rsp
	movl	$0, %eax
	call	parse_log_or
	addq	$0, %rsp
	movq	%rax, -8(%rbp)
	leaq	.LC108(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	check_punct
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
	je	.L1041
	leaq	g_cur(%rip), %rax
	addq	$4, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -16(%rbp)
	leaq	g_cur(%rip), %rax
	addq	$8, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -24(%rbp)
	movl	$0, %eax
	call	next_token
	addq	$0, %rsp
	movl	$0, %eax
	call	parse_expr
	addq	$0, %rsp
	movq	%rax, -32(%rbp)
	leaq	.LC29(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	expect_punct
	addq	$8, %rsp
	addq	$8, %rsp
	movl	$0, %eax
	call	parse_ternary
	addq	$0, %rsp
	movq	%rax, -40(%rbp)
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	-32(%rbp), %rax
	pushq	%rax
	movq	-40(%rbp), %rax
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
	call	mk_ternary
	addq	$8, %rsp
	addq	$40, %rsp
	jmp	.Lepi_384
.L1041:
	movq	-8(%rbp), %rax
	jmp	.Lepi_384
.Lepi_384:
	leave
	ret
	.size	parse_ternary, .-parse_ternary
	.text
	.type	parse_log_or, @function
parse_log_or:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$32, %rsp
	movl	$0, %eax
	call	parse_log_and
	addq	$0, %rsp
	movq	%rax, -8(%rbp)
.L1042:
	leaq	.LC109(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	accept_punct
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
	je	.L1043
	leaq	g_cur(%rip), %rax
	addq	$4, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -16(%rbp)
	leaq	g_cur(%rip), %rax
	addq	$8, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -24(%rbp)
	movl	$0, %eax
	call	parse_log_and
	addq	$0, %rsp
	movq	%rax, -32(%rbp)
	leaq	-8(%rbp), %rax
	pushq	%rax
	movq	$28, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	-32(%rbp), %rax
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
	movl	$0, %eax
	call	mk_bin
	addq	$40, %rsp
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	jmp	.L1042
.L1043:
	movq	-8(%rbp), %rax
	jmp	.Lepi_385
.Lepi_385:
	leave
	ret
	.size	parse_log_or, .-parse_log_or
	.text
	.type	parse_log_and, @function
parse_log_and:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$32, %rsp
	movl	$0, %eax
	call	parse_bit_or
	addq	$0, %rsp
	movq	%rax, -8(%rbp)
.L1044:
	leaq	.LC110(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	accept_punct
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
	je	.L1045
	leaq	g_cur(%rip), %rax
	addq	$4, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -16(%rbp)
	leaq	g_cur(%rip), %rax
	addq	$8, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -24(%rbp)
	movl	$0, %eax
	call	parse_bit_or
	addq	$0, %rsp
	movq	%rax, -32(%rbp)
	leaq	-8(%rbp), %rax
	pushq	%rax
	movq	$27, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	-32(%rbp), %rax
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
	movl	$0, %eax
	call	mk_bin
	addq	$40, %rsp
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	jmp	.L1044
.L1045:
	movq	-8(%rbp), %rax
	jmp	.Lepi_386
.Lepi_386:
	leave
	ret
	.size	parse_log_and, .-parse_log_and
	.text
	.type	parse_bit_or, @function
parse_bit_or:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$32, %rsp
	movl	$0, %eax
	call	parse_bit_xor
	addq	$0, %rsp
	movq	%rax, -8(%rbp)
.L1046:
	leaq	.LC111(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	accept_punct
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
	je	.L1047
	leaq	g_cur(%rip), %rax
	addq	$4, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -16(%rbp)
	leaq	g_cur(%rip), %rax
	addq	$8, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -24(%rbp)
	movl	$0, %eax
	call	parse_bit_xor
	addq	$0, %rsp
	movq	%rax, -32(%rbp)
	leaq	-8(%rbp), %rax
	pushq	%rax
	movq	$25, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	-32(%rbp), %rax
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
	movl	$0, %eax
	call	mk_bin
	addq	$40, %rsp
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	jmp	.L1046
.L1047:
	movq	-8(%rbp), %rax
	jmp	.Lepi_387
.Lepi_387:
	leave
	ret
	.size	parse_bit_or, .-parse_bit_or
	.text
	.type	parse_bit_xor, @function
parse_bit_xor:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$32, %rsp
	movl	$0, %eax
	call	parse_bit_and
	addq	$0, %rsp
	movq	%rax, -8(%rbp)
.L1048:
	leaq	.LC112(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	accept_punct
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
	je	.L1049
	leaq	g_cur(%rip), %rax
	addq	$4, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -16(%rbp)
	leaq	g_cur(%rip), %rax
	addq	$8, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -24(%rbp)
	movl	$0, %eax
	call	parse_bit_and
	addq	$0, %rsp
	movq	%rax, -32(%rbp)
	leaq	-8(%rbp), %rax
	pushq	%rax
	movq	$26, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	-32(%rbp), %rax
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
	movl	$0, %eax
	call	mk_bin
	addq	$40, %rsp
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	jmp	.L1048
.L1049:
	movq	-8(%rbp), %rax
	jmp	.Lepi_388
.Lepi_388:
	leave
	ret
	.size	parse_bit_xor, .-parse_bit_xor
	.text
	.type	parse_bit_and, @function
parse_bit_and:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$32, %rsp
	movl	$0, %eax
	call	parse_equality
	addq	$0, %rsp
	movq	%rax, -8(%rbp)
.L1050:
	leaq	.LC113(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	accept_punct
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
	je	.L1051
	leaq	g_cur(%rip), %rax
	addq	$4, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -16(%rbp)
	leaq	g_cur(%rip), %rax
	addq	$8, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -24(%rbp)
	movl	$0, %eax
	call	parse_equality
	addq	$0, %rsp
	movq	%rax, -32(%rbp)
	leaq	-8(%rbp), %rax
	pushq	%rax
	movq	$24, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	-32(%rbp), %rax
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
	movl	$0, %eax
	call	mk_bin
	addq	$40, %rsp
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	jmp	.L1050
.L1051:
	movq	-8(%rbp), %rax
	jmp	.Lepi_389
.Lepi_389:
	leave
	ret
	.size	parse_bit_and, .-parse_bit_and
	.text
	.type	parse_equality, @function
parse_equality:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$48, %rsp
	movl	$0, %eax
	call	parse_relational
	addq	$0, %rsp
	movq	%rax, -8(%rbp)
.L1052:
	leaq	.LC114(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	check_punct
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
	jne	.L1057
	leaq	.LC115(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	check_punct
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
.L1057:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1055
	leaq	g_cur(%rip), %rax
	addq	$4, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -16(%rbp)
	leaq	g_cur(%rip), %rax
	addq	$8, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -24(%rbp)
	leaq	.LC114(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	check_punct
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
	je	.L1058
	movq	$22, %rax
	jmp	.L1059
.L1058:
	movq	$23, %rax
.L1059:
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -32(%rbp)
	movl	$0, %eax
	call	next_token
	addq	$0, %rsp
	movl	$0, %eax
	call	parse_relational
	addq	$0, %rsp
	movq	%rax, -40(%rbp)
	leaq	-8(%rbp), %rax
	pushq	%rax
	movslq	-32(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	-40(%rbp), %rax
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
	movl	$0, %eax
	call	mk_bin
	addq	$40, %rsp
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	jmp	.L1056
.L1055:
	jmp	.L1053
.L1056:
.L1054:
	jmp	.L1052
.L1053:
	movq	-8(%rbp), %rax
	jmp	.Lepi_390
.Lepi_390:
	leave
	ret
	.size	parse_equality, .-parse_equality
	.text
	.type	parse_relational, @function
parse_relational:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$48, %rsp
	movl	$0, %eax
	call	parse_shift
	addq	$0, %rsp
	movq	%rax, -8(%rbp)
.L1060:
	leaq	.LC116(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	check_punct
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
	jne	.L1067
	leaq	.LC117(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	check_punct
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
.L1067:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L1066
	leaq	.LC118(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	check_punct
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
.L1066:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L1065
	leaq	.LC119(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	check_punct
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
.L1065:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1063
	leaq	g_cur(%rip), %rax
	addq	$4, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -16(%rbp)
	leaq	g_cur(%rip), %rax
	addq	$8, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -24(%rbp)
	leaq	.LC116(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	check_punct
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
	je	.L1068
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
	jmp	.L1069
.L1068:
	leaq	.LC117(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	check_punct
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
	je	.L1070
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
	jmp	.L1071
.L1070:
	leaq	.LC118(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	check_punct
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
	je	.L1072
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
	jmp	.L1073
.L1072:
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
.L1073:
.L1071:
.L1069:
	movl	$0, %eax
	call	next_token
	addq	$0, %rsp
	movl	$0, %eax
	call	parse_shift
	addq	$0, %rsp
	movq	%rax, -40(%rbp)
	leaq	-8(%rbp), %rax
	pushq	%rax
	movslq	-32(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	-40(%rbp), %rax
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
	movl	$0, %eax
	call	mk_bin
	addq	$40, %rsp
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	jmp	.L1064
.L1063:
	jmp	.L1061
.L1064:
.L1062:
	jmp	.L1060
.L1061:
	movq	-8(%rbp), %rax
	jmp	.Lepi_391
.Lepi_391:
	leave
	ret
	.size	parse_relational, .-parse_relational
	.text
	.type	parse_shift, @function
parse_shift:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$48, %rsp
	movl	$0, %eax
	call	parse_additive
	addq	$0, %rsp
	movq	%rax, -8(%rbp)
.L1074:
	leaq	.LC120(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	check_punct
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
	jne	.L1079
	leaq	.LC121(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	check_punct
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
.L1079:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1077
	leaq	g_cur(%rip), %rax
	addq	$4, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -16(%rbp)
	leaq	g_cur(%rip), %rax
	addq	$8, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -24(%rbp)
	leaq	.LC120(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	check_punct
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
	je	.L1080
	movq	$16, %rax
	jmp	.L1081
.L1080:
	movq	$17, %rax
.L1081:
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -32(%rbp)
	movl	$0, %eax
	call	next_token
	addq	$0, %rsp
	movl	$0, %eax
	call	parse_additive
	addq	$0, %rsp
	movq	%rax, -40(%rbp)
	leaq	-8(%rbp), %rax
	pushq	%rax
	movslq	-32(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	-40(%rbp), %rax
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
	movl	$0, %eax
	call	mk_bin
	addq	$40, %rsp
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	jmp	.L1078
.L1077:
	jmp	.L1075
.L1078:
.L1076:
	jmp	.L1074
.L1075:
	movq	-8(%rbp), %rax
	jmp	.Lepi_392
.Lepi_392:
	leave
	ret
	.size	parse_shift, .-parse_shift
	.text
	.type	parse_additive, @function
parse_additive:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$48, %rsp
	movl	$0, %eax
	call	parse_multiplicative
	addq	$0, %rsp
	movq	%rax, -8(%rbp)
.L1082:
	leaq	.LC122(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	check_punct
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
	jne	.L1087
	leaq	.LC123(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	check_punct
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
.L1087:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1085
	leaq	g_cur(%rip), %rax
	addq	$4, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -16(%rbp)
	leaq	g_cur(%rip), %rax
	addq	$8, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -24(%rbp)
	leaq	.LC122(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	check_punct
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
	je	.L1088
	movq	$11, %rax
	jmp	.L1089
.L1088:
	movq	$12, %rax
.L1089:
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -32(%rbp)
	movl	$0, %eax
	call	next_token
	addq	$0, %rsp
	movl	$0, %eax
	call	parse_multiplicative
	addq	$0, %rsp
	movq	%rax, -40(%rbp)
	leaq	-8(%rbp), %rax
	pushq	%rax
	movslq	-32(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	-40(%rbp), %rax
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
	movl	$0, %eax
	call	mk_bin
	addq	$40, %rsp
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	jmp	.L1086
.L1085:
	jmp	.L1083
.L1086:
.L1084:
	jmp	.L1082
.L1083:
	movq	-8(%rbp), %rax
	jmp	.Lepi_393
.Lepi_393:
	leave
	ret
	.size	parse_additive, .-parse_additive
	.text
	.type	parse_multiplicative, @function
parse_multiplicative:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$48, %rsp
	movl	$0, %eax
	call	parse_unary
	addq	$0, %rsp
	movq	%rax, -8(%rbp)
.L1090:
	leaq	.LC28(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	check_punct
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
	jne	.L1096
	leaq	.LC124(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	check_punct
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
.L1096:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L1095
	leaq	.LC125(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	check_punct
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
.L1095:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1093
	leaq	g_cur(%rip), %rax
	addq	$4, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -16(%rbp)
	leaq	g_cur(%rip), %rax
	addq	$8, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -24(%rbp)
	leaq	.LC28(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	check_punct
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
	je	.L1097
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
	jmp	.L1098
.L1097:
	leaq	.LC124(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	check_punct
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
	je	.L1099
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
	jmp	.L1100
.L1099:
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
.L1100:
.L1098:
	movl	$0, %eax
	call	next_token
	addq	$0, %rsp
	movl	$0, %eax
	call	parse_unary
	addq	$0, %rsp
	movq	%rax, -40(%rbp)
	leaq	-8(%rbp), %rax
	pushq	%rax
	movslq	-32(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	-40(%rbp), %rax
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
	movl	$0, %eax
	call	mk_bin
	addq	$40, %rsp
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	jmp	.L1094
.L1093:
	jmp	.L1091
.L1094:
.L1092:
	jmp	.L1090
.L1091:
	movq	-8(%rbp), %rax
	jmp	.Lepi_394
.Lepi_394:
	leave
	ret
	.size	parse_multiplicative, .-parse_multiplicative
	.text
	.type	accept_array_star, @function
accept_array_star:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$576, %rsp
	leaq	.LC28(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	check_punct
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
	je	.L1102
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_395
.L1102:
	leaq	g_lx(%rip), %rax
	movq	0(%rax), %rdx
	movq	%rdx, -24(%rbp)
	movq	8(%rax), %rdx
	movq	%rdx, -16(%rbp)
	movq	16(%rax), %rdx
	movq	%rdx, -8(%rbp)
	leaq	g_cur(%rip), %rax
	movq	0(%rax), %rdx
	movq	%rdx, -568(%rbp)
	movq	8(%rax), %rdx
	movq	%rdx, -560(%rbp)
	movq	16(%rax), %rdx
	movq	%rdx, -552(%rbp)
	movq	24(%rax), %rdx
	movq	%rdx, -544(%rbp)
	movq	32(%rax), %rdx
	movq	%rdx, -536(%rbp)
	movq	40(%rax), %rdx
	movq	%rdx, -528(%rbp)
	movq	48(%rax), %rdx
	movq	%rdx, -520(%rbp)
	movq	56(%rax), %rdx
	movq	%rdx, -512(%rbp)
	movq	64(%rax), %rdx
	movq	%rdx, -504(%rbp)
	movq	72(%rax), %rdx
	movq	%rdx, -496(%rbp)
	movq	80(%rax), %rdx
	movq	%rdx, -488(%rbp)
	movq	88(%rax), %rdx
	movq	%rdx, -480(%rbp)
	movq	96(%rax), %rdx
	movq	%rdx, -472(%rbp)
	movq	104(%rax), %rdx
	movq	%rdx, -464(%rbp)
	movq	112(%rax), %rdx
	movq	%rdx, -456(%rbp)
	movq	120(%rax), %rdx
	movq	%rdx, -448(%rbp)
	movq	128(%rax), %rdx
	movq	%rdx, -440(%rbp)
	movq	136(%rax), %rdx
	movq	%rdx, -432(%rbp)
	movq	144(%rax), %rdx
	movq	%rdx, -424(%rbp)
	movq	152(%rax), %rdx
	movq	%rdx, -416(%rbp)
	movq	160(%rax), %rdx
	movq	%rdx, -408(%rbp)
	movq	168(%rax), %rdx
	movq	%rdx, -400(%rbp)
	movq	176(%rax), %rdx
	movq	%rdx, -392(%rbp)
	movq	184(%rax), %rdx
	movq	%rdx, -384(%rbp)
	movq	192(%rax), %rdx
	movq	%rdx, -376(%rbp)
	movq	200(%rax), %rdx
	movq	%rdx, -368(%rbp)
	movq	208(%rax), %rdx
	movq	%rdx, -360(%rbp)
	movq	216(%rax), %rdx
	movq	%rdx, -352(%rbp)
	movq	224(%rax), %rdx
	movq	%rdx, -344(%rbp)
	movq	232(%rax), %rdx
	movq	%rdx, -336(%rbp)
	movq	240(%rax), %rdx
	movq	%rdx, -328(%rbp)
	movq	248(%rax), %rdx
	movq	%rdx, -320(%rbp)
	movq	256(%rax), %rdx
	movq	%rdx, -312(%rbp)
	movq	264(%rax), %rdx
	movq	%rdx, -304(%rbp)
	movq	272(%rax), %rdx
	movq	%rdx, -296(%rbp)
	movq	280(%rax), %rdx
	movq	%rdx, -288(%rbp)
	movq	288(%rax), %rdx
	movq	%rdx, -280(%rbp)
	movq	296(%rax), %rdx
	movq	%rdx, -272(%rbp)
	movq	304(%rax), %rdx
	movq	%rdx, -264(%rbp)
	movq	312(%rax), %rdx
	movq	%rdx, -256(%rbp)
	movq	320(%rax), %rdx
	movq	%rdx, -248(%rbp)
	movq	328(%rax), %rdx
	movq	%rdx, -240(%rbp)
	movq	336(%rax), %rdx
	movq	%rdx, -232(%rbp)
	movq	344(%rax), %rdx
	movq	%rdx, -224(%rbp)
	movq	352(%rax), %rdx
	movq	%rdx, -216(%rbp)
	movq	360(%rax), %rdx
	movq	%rdx, -208(%rbp)
	movq	368(%rax), %rdx
	movq	%rdx, -200(%rbp)
	movq	376(%rax), %rdx
	movq	%rdx, -192(%rbp)
	movq	384(%rax), %rdx
	movq	%rdx, -184(%rbp)
	movq	392(%rax), %rdx
	movq	%rdx, -176(%rbp)
	movq	400(%rax), %rdx
	movq	%rdx, -168(%rbp)
	movq	408(%rax), %rdx
	movq	%rdx, -160(%rbp)
	movq	416(%rax), %rdx
	movq	%rdx, -152(%rbp)
	movq	424(%rax), %rdx
	movq	%rdx, -144(%rbp)
	movq	432(%rax), %rdx
	movq	%rdx, -136(%rbp)
	movq	440(%rax), %rdx
	movq	%rdx, -128(%rbp)
	movq	448(%rax), %rdx
	movq	%rdx, -120(%rbp)
	movq	456(%rax), %rdx
	movq	%rdx, -112(%rbp)
	movq	464(%rax), %rdx
	movq	%rdx, -104(%rbp)
	movq	472(%rax), %rdx
	movq	%rdx, -96(%rbp)
	movq	480(%rax), %rdx
	movq	%rdx, -88(%rbp)
	movq	488(%rax), %rdx
	movq	%rdx, -80(%rbp)
	movq	496(%rax), %rdx
	movq	%rdx, -72(%rbp)
	movq	504(%rax), %rdx
	movq	%rdx, -64(%rbp)
	movq	512(%rax), %rdx
	movq	%rdx, -56(%rbp)
	movq	520(%rax), %rdx
	movq	%rdx, -48(%rbp)
	movq	528(%rax), %rdx
	movq	%rdx, -40(%rbp)
	movq	536(%rax), %rdx
	movq	%rdx, -32(%rbp)
	movl	$0, %eax
	call	next_token
	addq	$0, %rsp
	leaq	.LC32(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	check_punct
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
	je	.L1104
	movq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_395
.L1104:
	leaq	g_lx(%rip), %rax
	pushq	%rax
	leaq	-24(%rbp), %rax
	movq	%rax, %rsi
	popq	%rax
	movq	0(%rsi), %rdx
	movq	%rdx, 0(%rax)
	movq	8(%rsi), %rdx
	movq	%rdx, 8(%rax)
	movq	16(%rsi), %rdx
	movq	%rdx, 16(%rax)
	leaq	g_cur(%rip), %rax
	pushq	%rax
	leaq	-568(%rbp), %rax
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
	movq	72(%rsi), %rdx
	movq	%rdx, 72(%rax)
	movq	80(%rsi), %rdx
	movq	%rdx, 80(%rax)
	movq	88(%rsi), %rdx
	movq	%rdx, 88(%rax)
	movq	96(%rsi), %rdx
	movq	%rdx, 96(%rax)
	movq	104(%rsi), %rdx
	movq	%rdx, 104(%rax)
	movq	112(%rsi), %rdx
	movq	%rdx, 112(%rax)
	movq	120(%rsi), %rdx
	movq	%rdx, 120(%rax)
	movq	128(%rsi), %rdx
	movq	%rdx, 128(%rax)
	movq	136(%rsi), %rdx
	movq	%rdx, 136(%rax)
	movq	144(%rsi), %rdx
	movq	%rdx, 144(%rax)
	movq	152(%rsi), %rdx
	movq	%rdx, 152(%rax)
	movq	160(%rsi), %rdx
	movq	%rdx, 160(%rax)
	movq	168(%rsi), %rdx
	movq	%rdx, 168(%rax)
	movq	176(%rsi), %rdx
	movq	%rdx, 176(%rax)
	movq	184(%rsi), %rdx
	movq	%rdx, 184(%rax)
	movq	192(%rsi), %rdx
	movq	%rdx, 192(%rax)
	movq	200(%rsi), %rdx
	movq	%rdx, 200(%rax)
	movq	208(%rsi), %rdx
	movq	%rdx, 208(%rax)
	movq	216(%rsi), %rdx
	movq	%rdx, 216(%rax)
	movq	224(%rsi), %rdx
	movq	%rdx, 224(%rax)
	movq	232(%rsi), %rdx
	movq	%rdx, 232(%rax)
	movq	240(%rsi), %rdx
	movq	%rdx, 240(%rax)
	movq	248(%rsi), %rdx
	movq	%rdx, 248(%rax)
	movq	256(%rsi), %rdx
	movq	%rdx, 256(%rax)
	movq	264(%rsi), %rdx
	movq	%rdx, 264(%rax)
	movq	272(%rsi), %rdx
	movq	%rdx, 272(%rax)
	movq	280(%rsi), %rdx
	movq	%rdx, 280(%rax)
	movq	288(%rsi), %rdx
	movq	%rdx, 288(%rax)
	movq	296(%rsi), %rdx
	movq	%rdx, 296(%rax)
	movq	304(%rsi), %rdx
	movq	%rdx, 304(%rax)
	movq	312(%rsi), %rdx
	movq	%rdx, 312(%rax)
	movq	320(%rsi), %rdx
	movq	%rdx, 320(%rax)
	movq	328(%rsi), %rdx
	movq	%rdx, 328(%rax)
	movq	336(%rsi), %rdx
	movq	%rdx, 336(%rax)
	movq	344(%rsi), %rdx
	movq	%rdx, 344(%rax)
	movq	352(%rsi), %rdx
	movq	%rdx, 352(%rax)
	movq	360(%rsi), %rdx
	movq	%rdx, 360(%rax)
	movq	368(%rsi), %rdx
	movq	%rdx, 368(%rax)
	movq	376(%rsi), %rdx
	movq	%rdx, 376(%rax)
	movq	384(%rsi), %rdx
	movq	%rdx, 384(%rax)
	movq	392(%rsi), %rdx
	movq	%rdx, 392(%rax)
	movq	400(%rsi), %rdx
	movq	%rdx, 400(%rax)
	movq	408(%rsi), %rdx
	movq	%rdx, 408(%rax)
	movq	416(%rsi), %rdx
	movq	%rdx, 416(%rax)
	movq	424(%rsi), %rdx
	movq	%rdx, 424(%rax)
	movq	432(%rsi), %rdx
	movq	%rdx, 432(%rax)
	movq	440(%rsi), %rdx
	movq	%rdx, 440(%rax)
	movq	448(%rsi), %rdx
	movq	%rdx, 448(%rax)
	movq	456(%rsi), %rdx
	movq	%rdx, 456(%rax)
	movq	464(%rsi), %rdx
	movq	%rdx, 464(%rax)
	movq	472(%rsi), %rdx
	movq	%rdx, 472(%rax)
	movq	480(%rsi), %rdx
	movq	%rdx, 480(%rax)
	movq	488(%rsi), %rdx
	movq	%rdx, 488(%rax)
	movq	496(%rsi), %rdx
	movq	%rdx, 496(%rax)
	movq	504(%rsi), %rdx
	movq	%rdx, 504(%rax)
	movq	512(%rsi), %rdx
	movq	%rdx, 512(%rax)
	movq	520(%rsi), %rdx
	movq	%rdx, 520(%rax)
	movq	528(%rsi), %rdx
	movq	%rdx, 528(%rax)
	movq	536(%rsi), %rdx
	movq	%rdx, 536(%rax)
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_395
.Lepi_395:
	leave
	ret
	.size	accept_array_star, .-accept_array_star
	.text
	.type	parse_abstract_array_suffix, @function
parse_abstract_array_suffix:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$160, %rsp
	movq	%rdi, %rax
	movq	%rax, -8(%rbp)
	movq	%rsi, %rax
	movq	%rax, -16(%rbp)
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
	leaq	-112(%rbp), %rax
	movq	%rdx, (%rax)
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -120(%rbp)
.L1105:
	leaq	.LC31(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	accept_punct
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
	je	.L1106
	movq	$0, %rax
	movq	%rax, -128(%rbp)
	movq	$0, %rax
	movq	%rax, -136(%rbp)
	movq	-16(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1109
	movl	$0, %eax
	call	accept_array_star
	addq	$0, %rsp
	movq	%rax, %rdx
	testq	%rdx, %rdx
	setne	%dl
	movzbq	%dl, %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L1109:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1107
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
	jmp	.L1108
.L1107:
	leaq	.LC32(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	check_punct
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
	je	.L1111
	movl	$0, %eax
	call	parse_assignment
	addq	$0, %rsp
	movq	%rax, -144(%rbp)
	movq	-144(%rbp), %rax
	pushq	%rax
	leaq	-128(%rbp), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	eval_const_int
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
	je	.L1113
	leaq	-136(%rbp), %rax
	pushq	%rax
	movq	-144(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
.L1113:
.L1111:
.L1108:
	leaq	.LC32(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	expect_punct
	addq	$8, %rsp
	addq	$8, %rsp
	movslq	-120(%rbp), %rax
	pushq	%rax
	movq	$8, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setl	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1115
	movslq	-120(%rbp), %rax
	movq	%rax, %rcx
	imulq	$4, %rcx, %rcx
	pushq	%rcx
	leaq	-48(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	pushq	%rax
	movq	-128(%rbp), %rax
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
	leaq	-120(%rbp), %rax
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
	leaq	-112(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	pushq	%rax
	movq	-136(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
.L1115:
	jmp	.L1105
.L1106:
	movslq	-120(%rbp), %rax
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
	movq	%rax, -152(%rbp)
.L1116:
	movslq	-152(%rbp), %rax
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
	je	.L1117
	movq	$20, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	type_make
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, -160(%rbp)
	movq	-160(%rbp), %rax
	addq	$16, %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	-160(%rbp), %rax
	addq	$32, %rax
	pushq	%rax
	movslq	-152(%rbp), %rax
	movq	%rax, %rcx
	imulq	$4, %rcx, %rcx
	pushq	%rcx
	leaq	-48(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	movq	-160(%rbp), %rax
	addq	$304, %rax
	pushq	%rax
	movslq	-152(%rbp), %rax
	movq	%rax, %rcx
	imulq	$8, %rcx, %rcx
	pushq	%rcx
	leaq	-112(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	leaq	-8(%rbp), %rax
	pushq	%rax
	movq	-160(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
.L1118:
	leaq	-152(%rbp), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	subq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
	jmp	.L1116
.L1117:
	movq	-8(%rbp), %rax
	jmp	.Lepi_396
.Lepi_396:
	leave
	ret
	.size	parse_abstract_array_suffix, .-parse_abstract_array_suffix
	.text
	.type	parse_grouped_pointer_chain, @function
parse_grouped_pointer_chain:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$16, %rsp
	movq	%rdi, %rax
	movq	%rax, -8(%rbp)
	movq	$0, %rax
	movq	%rax, -16(%rbp)
.L1119:
	leaq	.LC28(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	accept_punct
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
	je	.L1120
	leaq	-16(%rbp), %rax
	pushq	%rax
	movq	-16(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	movl	$0, %eax
	call	type_ptr
	addq	$8, %rsp
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	-16(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	parse_pointer_qualifiers
	addq	$8, %rsp
	addq	$8, %rsp
	movq	-8(%rbp), %rax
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
	je	.L1122
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	-16(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
.L1122:
	jmp	.L1119
.L1120:
	movq	-16(%rbp), %rax
	jmp	.Lepi_397
.Lepi_397:
	leave
	ret
	.size	parse_grouped_pointer_chain, .-parse_grouped_pointer_chain
	.text
	.type	finish_grouped_pointer_type, @function
finish_grouped_pointer_type:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$48, %rsp
	movq	%rdi, %rax
	movq	%rax, -8(%rbp)
	movq	%rsi, %rax
	movq	%rax, -16(%rbp)
	movq	%rdx, %rax
	movq	%rax, -24(%rbp)
	leaq	g_cur(%rip), %rax
	addq	$4, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -32(%rbp)
	leaq	g_cur(%rip), %rax
	addq	$8, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -40(%rbp)
	leaq	.LC6(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	accept_punct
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
	je	.L1123
	movq	-8(%rbp), %rax
	addq	$16, %rax
	pushq	%rax
	movq	-16(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	-8(%rbp), %rax
	addq	$24, %rax
	pushq	%rax
	movq	-16(%rbp), %rax
	pushq	%rax
	movq	$0, %rax
	pushq	%rax
	movslq	-32(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movslq	-40(%rbp), %rax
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
	call	parse_params_after_lparen
	addq	$8, %rsp
	addq	$32, %rsp
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	jmp	.L1124
.L1123:
	movq	-8(%rbp), %rax
	addq	$16, %rax
	pushq	%rax
	movq	-16(%rbp), %rax
	pushq	%rax
	movq	-24(%rbp), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	subq	$8, %rsp
	movl	$0, %eax
	call	parse_abstract_array_suffix
	addq	$8, %rsp
	addq	$16, %rsp
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
.L1124:
.Lepi_398:
	leave
	ret
	.size	finish_grouped_pointer_type, .-finish_grouped_pointer_type
	.text
	.type	parse_type_name, @function
parse_type_name:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$592, %rsp
	movq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	parse_type
	addq	$8, %rsp
	addq	$8, %rsp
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
	je	.L1126
	movq	$0, %rax
	jmp	.Lepi_399
.L1126:
.L1127:
	leaq	.LC28(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	accept_punct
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
	je	.L1128
	leaq	-8(%rbp), %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	movl	$0, %eax
	call	type_ptr
	addq	$8, %rsp
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	parse_pointer_qualifiers
	addq	$8, %rsp
	addq	$8, %rsp
	jmp	.L1127
.L1128:
	leaq	.LC6(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	check_punct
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
	je	.L1130
	leaq	g_lx(%rip), %rax
	movq	0(%rax), %rdx
	movq	%rdx, -32(%rbp)
	movq	8(%rax), %rdx
	movq	%rdx, -24(%rbp)
	movq	16(%rax), %rdx
	movq	%rdx, -16(%rbp)
	leaq	g_cur(%rip), %rax
	movq	0(%rax), %rdx
	movq	%rdx, -576(%rbp)
	movq	8(%rax), %rdx
	movq	%rdx, -568(%rbp)
	movq	16(%rax), %rdx
	movq	%rdx, -560(%rbp)
	movq	24(%rax), %rdx
	movq	%rdx, -552(%rbp)
	movq	32(%rax), %rdx
	movq	%rdx, -544(%rbp)
	movq	40(%rax), %rdx
	movq	%rdx, -536(%rbp)
	movq	48(%rax), %rdx
	movq	%rdx, -528(%rbp)
	movq	56(%rax), %rdx
	movq	%rdx, -520(%rbp)
	movq	64(%rax), %rdx
	movq	%rdx, -512(%rbp)
	movq	72(%rax), %rdx
	movq	%rdx, -504(%rbp)
	movq	80(%rax), %rdx
	movq	%rdx, -496(%rbp)
	movq	88(%rax), %rdx
	movq	%rdx, -488(%rbp)
	movq	96(%rax), %rdx
	movq	%rdx, -480(%rbp)
	movq	104(%rax), %rdx
	movq	%rdx, -472(%rbp)
	movq	112(%rax), %rdx
	movq	%rdx, -464(%rbp)
	movq	120(%rax), %rdx
	movq	%rdx, -456(%rbp)
	movq	128(%rax), %rdx
	movq	%rdx, -448(%rbp)
	movq	136(%rax), %rdx
	movq	%rdx, -440(%rbp)
	movq	144(%rax), %rdx
	movq	%rdx, -432(%rbp)
	movq	152(%rax), %rdx
	movq	%rdx, -424(%rbp)
	movq	160(%rax), %rdx
	movq	%rdx, -416(%rbp)
	movq	168(%rax), %rdx
	movq	%rdx, -408(%rbp)
	movq	176(%rax), %rdx
	movq	%rdx, -400(%rbp)
	movq	184(%rax), %rdx
	movq	%rdx, -392(%rbp)
	movq	192(%rax), %rdx
	movq	%rdx, -384(%rbp)
	movq	200(%rax), %rdx
	movq	%rdx, -376(%rbp)
	movq	208(%rax), %rdx
	movq	%rdx, -368(%rbp)
	movq	216(%rax), %rdx
	movq	%rdx, -360(%rbp)
	movq	224(%rax), %rdx
	movq	%rdx, -352(%rbp)
	movq	232(%rax), %rdx
	movq	%rdx, -344(%rbp)
	movq	240(%rax), %rdx
	movq	%rdx, -336(%rbp)
	movq	248(%rax), %rdx
	movq	%rdx, -328(%rbp)
	movq	256(%rax), %rdx
	movq	%rdx, -320(%rbp)
	movq	264(%rax), %rdx
	movq	%rdx, -312(%rbp)
	movq	272(%rax), %rdx
	movq	%rdx, -304(%rbp)
	movq	280(%rax), %rdx
	movq	%rdx, -296(%rbp)
	movq	288(%rax), %rdx
	movq	%rdx, -288(%rbp)
	movq	296(%rax), %rdx
	movq	%rdx, -280(%rbp)
	movq	304(%rax), %rdx
	movq	%rdx, -272(%rbp)
	movq	312(%rax), %rdx
	movq	%rdx, -264(%rbp)
	movq	320(%rax), %rdx
	movq	%rdx, -256(%rbp)
	movq	328(%rax), %rdx
	movq	%rdx, -248(%rbp)
	movq	336(%rax), %rdx
	movq	%rdx, -240(%rbp)
	movq	344(%rax), %rdx
	movq	%rdx, -232(%rbp)
	movq	352(%rax), %rdx
	movq	%rdx, -224(%rbp)
	movq	360(%rax), %rdx
	movq	%rdx, -216(%rbp)
	movq	368(%rax), %rdx
	movq	%rdx, -208(%rbp)
	movq	376(%rax), %rdx
	movq	%rdx, -200(%rbp)
	movq	384(%rax), %rdx
	movq	%rdx, -192(%rbp)
	movq	392(%rax), %rdx
	movq	%rdx, -184(%rbp)
	movq	400(%rax), %rdx
	movq	%rdx, -176(%rbp)
	movq	408(%rax), %rdx
	movq	%rdx, -168(%rbp)
	movq	416(%rax), %rdx
	movq	%rdx, -160(%rbp)
	movq	424(%rax), %rdx
	movq	%rdx, -152(%rbp)
	movq	432(%rax), %rdx
	movq	%rdx, -144(%rbp)
	movq	440(%rax), %rdx
	movq	%rdx, -136(%rbp)
	movq	448(%rax), %rdx
	movq	%rdx, -128(%rbp)
	movq	456(%rax), %rdx
	movq	%rdx, -120(%rbp)
	movq	464(%rax), %rdx
	movq	%rdx, -112(%rbp)
	movq	472(%rax), %rdx
	movq	%rdx, -104(%rbp)
	movq	480(%rax), %rdx
	movq	%rdx, -96(%rbp)
	movq	488(%rax), %rdx
	movq	%rdx, -88(%rbp)
	movq	496(%rax), %rdx
	movq	%rdx, -80(%rbp)
	movq	504(%rax), %rdx
	movq	%rdx, -72(%rbp)
	movq	512(%rax), %rdx
	movq	%rdx, -64(%rbp)
	movq	520(%rax), %rdx
	movq	%rdx, -56(%rbp)
	movq	528(%rax), %rdx
	movq	%rdx, -48(%rbp)
	movq	536(%rax), %rdx
	movq	%rdx, -40(%rbp)
	movl	$0, %eax
	call	next_token
	addq	$0, %rsp
	leaq	.LC28(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	check_punct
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
	je	.L1132
	movq	$0, %rax
	movq	%rax, -584(%rbp)
	leaq	-584(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	parse_grouped_pointer_chain
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, -592(%rbp)
	leaq	.LC7(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	expect_punct
	addq	$8, %rsp
	addq	$8, %rsp
	movq	-584(%rbp), %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	$0, %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	finish_grouped_pointer_type
	addq	$8, %rsp
	addq	$24, %rsp
	movq	-592(%rbp), %rax
	jmp	.Lepi_399
.L1132:
	leaq	g_lx(%rip), %rax
	pushq	%rax
	leaq	-32(%rbp), %rax
	movq	%rax, %rsi
	popq	%rax
	movq	0(%rsi), %rdx
	movq	%rdx, 0(%rax)
	movq	8(%rsi), %rdx
	movq	%rdx, 8(%rax)
	movq	16(%rsi), %rdx
	movq	%rdx, 16(%rax)
	leaq	g_cur(%rip), %rax
	pushq	%rax
	leaq	-576(%rbp), %rax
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
	movq	72(%rsi), %rdx
	movq	%rdx, 72(%rax)
	movq	80(%rsi), %rdx
	movq	%rdx, 80(%rax)
	movq	88(%rsi), %rdx
	movq	%rdx, 88(%rax)
	movq	96(%rsi), %rdx
	movq	%rdx, 96(%rax)
	movq	104(%rsi), %rdx
	movq	%rdx, 104(%rax)
	movq	112(%rsi), %rdx
	movq	%rdx, 112(%rax)
	movq	120(%rsi), %rdx
	movq	%rdx, 120(%rax)
	movq	128(%rsi), %rdx
	movq	%rdx, 128(%rax)
	movq	136(%rsi), %rdx
	movq	%rdx, 136(%rax)
	movq	144(%rsi), %rdx
	movq	%rdx, 144(%rax)
	movq	152(%rsi), %rdx
	movq	%rdx, 152(%rax)
	movq	160(%rsi), %rdx
	movq	%rdx, 160(%rax)
	movq	168(%rsi), %rdx
	movq	%rdx, 168(%rax)
	movq	176(%rsi), %rdx
	movq	%rdx, 176(%rax)
	movq	184(%rsi), %rdx
	movq	%rdx, 184(%rax)
	movq	192(%rsi), %rdx
	movq	%rdx, 192(%rax)
	movq	200(%rsi), %rdx
	movq	%rdx, 200(%rax)
	movq	208(%rsi), %rdx
	movq	%rdx, 208(%rax)
	movq	216(%rsi), %rdx
	movq	%rdx, 216(%rax)
	movq	224(%rsi), %rdx
	movq	%rdx, 224(%rax)
	movq	232(%rsi), %rdx
	movq	%rdx, 232(%rax)
	movq	240(%rsi), %rdx
	movq	%rdx, 240(%rax)
	movq	248(%rsi), %rdx
	movq	%rdx, 248(%rax)
	movq	256(%rsi), %rdx
	movq	%rdx, 256(%rax)
	movq	264(%rsi), %rdx
	movq	%rdx, 264(%rax)
	movq	272(%rsi), %rdx
	movq	%rdx, 272(%rax)
	movq	280(%rsi), %rdx
	movq	%rdx, 280(%rax)
	movq	288(%rsi), %rdx
	movq	%rdx, 288(%rax)
	movq	296(%rsi), %rdx
	movq	%rdx, 296(%rax)
	movq	304(%rsi), %rdx
	movq	%rdx, 304(%rax)
	movq	312(%rsi), %rdx
	movq	%rdx, 312(%rax)
	movq	320(%rsi), %rdx
	movq	%rdx, 320(%rax)
	movq	328(%rsi), %rdx
	movq	%rdx, 328(%rax)
	movq	336(%rsi), %rdx
	movq	%rdx, 336(%rax)
	movq	344(%rsi), %rdx
	movq	%rdx, 344(%rax)
	movq	352(%rsi), %rdx
	movq	%rdx, 352(%rax)
	movq	360(%rsi), %rdx
	movq	%rdx, 360(%rax)
	movq	368(%rsi), %rdx
	movq	%rdx, 368(%rax)
	movq	376(%rsi), %rdx
	movq	%rdx, 376(%rax)
	movq	384(%rsi), %rdx
	movq	%rdx, 384(%rax)
	movq	392(%rsi), %rdx
	movq	%rdx, 392(%rax)
	movq	400(%rsi), %rdx
	movq	%rdx, 400(%rax)
	movq	408(%rsi), %rdx
	movq	%rdx, 408(%rax)
	movq	416(%rsi), %rdx
	movq	%rdx, 416(%rax)
	movq	424(%rsi), %rdx
	movq	%rdx, 424(%rax)
	movq	432(%rsi), %rdx
	movq	%rdx, 432(%rax)
	movq	440(%rsi), %rdx
	movq	%rdx, 440(%rax)
	movq	448(%rsi), %rdx
	movq	%rdx, 448(%rax)
	movq	456(%rsi), %rdx
	movq	%rdx, 456(%rax)
	movq	464(%rsi), %rdx
	movq	%rdx, 464(%rax)
	movq	472(%rsi), %rdx
	movq	%rdx, 472(%rax)
	movq	480(%rsi), %rdx
	movq	%rdx, 480(%rax)
	movq	488(%rsi), %rdx
	movq	%rdx, 488(%rax)
	movq	496(%rsi), %rdx
	movq	%rdx, 496(%rax)
	movq	504(%rsi), %rdx
	movq	%rdx, 504(%rax)
	movq	512(%rsi), %rdx
	movq	%rdx, 512(%rax)
	movq	520(%rsi), %rdx
	movq	%rdx, 520(%rax)
	movq	528(%rsi), %rdx
	movq	%rdx, 528(%rax)
	movq	536(%rsi), %rdx
	movq	%rdx, 536(%rax)
.L1130:
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	$0, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	parse_abstract_array_suffix
	addq	$16, %rsp
	jmp	.Lepi_399
.Lepi_399:
	leave
	ret
	.size	parse_type_name, .-parse_type_name
	.text
	.type	parse_sizeof_expr, @function
parse_sizeof_expr:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$608, %rsp
	leaq	g_cur(%rip), %rax
	addq	$4, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -8(%rbp)
	leaq	g_cur(%rip), %rax
	addq	$8, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -16(%rbp)
	movl	$0, %eax
	call	next_token
	addq	$0, %rsp
	leaq	.LC6(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	accept_punct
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
	je	.L1134
	leaq	g_lx(%rip), %rax
	movq	0(%rax), %rdx
	movq	%rdx, -40(%rbp)
	movq	8(%rax), %rdx
	movq	%rdx, -32(%rbp)
	movq	16(%rax), %rdx
	movq	%rdx, -24(%rbp)
	leaq	g_cur(%rip), %rax
	movq	0(%rax), %rdx
	movq	%rdx, -584(%rbp)
	movq	8(%rax), %rdx
	movq	%rdx, -576(%rbp)
	movq	16(%rax), %rdx
	movq	%rdx, -568(%rbp)
	movq	24(%rax), %rdx
	movq	%rdx, -560(%rbp)
	movq	32(%rax), %rdx
	movq	%rdx, -552(%rbp)
	movq	40(%rax), %rdx
	movq	%rdx, -544(%rbp)
	movq	48(%rax), %rdx
	movq	%rdx, -536(%rbp)
	movq	56(%rax), %rdx
	movq	%rdx, -528(%rbp)
	movq	64(%rax), %rdx
	movq	%rdx, -520(%rbp)
	movq	72(%rax), %rdx
	movq	%rdx, -512(%rbp)
	movq	80(%rax), %rdx
	movq	%rdx, -504(%rbp)
	movq	88(%rax), %rdx
	movq	%rdx, -496(%rbp)
	movq	96(%rax), %rdx
	movq	%rdx, -488(%rbp)
	movq	104(%rax), %rdx
	movq	%rdx, -480(%rbp)
	movq	112(%rax), %rdx
	movq	%rdx, -472(%rbp)
	movq	120(%rax), %rdx
	movq	%rdx, -464(%rbp)
	movq	128(%rax), %rdx
	movq	%rdx, -456(%rbp)
	movq	136(%rax), %rdx
	movq	%rdx, -448(%rbp)
	movq	144(%rax), %rdx
	movq	%rdx, -440(%rbp)
	movq	152(%rax), %rdx
	movq	%rdx, -432(%rbp)
	movq	160(%rax), %rdx
	movq	%rdx, -424(%rbp)
	movq	168(%rax), %rdx
	movq	%rdx, -416(%rbp)
	movq	176(%rax), %rdx
	movq	%rdx, -408(%rbp)
	movq	184(%rax), %rdx
	movq	%rdx, -400(%rbp)
	movq	192(%rax), %rdx
	movq	%rdx, -392(%rbp)
	movq	200(%rax), %rdx
	movq	%rdx, -384(%rbp)
	movq	208(%rax), %rdx
	movq	%rdx, -376(%rbp)
	movq	216(%rax), %rdx
	movq	%rdx, -368(%rbp)
	movq	224(%rax), %rdx
	movq	%rdx, -360(%rbp)
	movq	232(%rax), %rdx
	movq	%rdx, -352(%rbp)
	movq	240(%rax), %rdx
	movq	%rdx, -344(%rbp)
	movq	248(%rax), %rdx
	movq	%rdx, -336(%rbp)
	movq	256(%rax), %rdx
	movq	%rdx, -328(%rbp)
	movq	264(%rax), %rdx
	movq	%rdx, -320(%rbp)
	movq	272(%rax), %rdx
	movq	%rdx, -312(%rbp)
	movq	280(%rax), %rdx
	movq	%rdx, -304(%rbp)
	movq	288(%rax), %rdx
	movq	%rdx, -296(%rbp)
	movq	296(%rax), %rdx
	movq	%rdx, -288(%rbp)
	movq	304(%rax), %rdx
	movq	%rdx, -280(%rbp)
	movq	312(%rax), %rdx
	movq	%rdx, -272(%rbp)
	movq	320(%rax), %rdx
	movq	%rdx, -264(%rbp)
	movq	328(%rax), %rdx
	movq	%rdx, -256(%rbp)
	movq	336(%rax), %rdx
	movq	%rdx, -248(%rbp)
	movq	344(%rax), %rdx
	movq	%rdx, -240(%rbp)
	movq	352(%rax), %rdx
	movq	%rdx, -232(%rbp)
	movq	360(%rax), %rdx
	movq	%rdx, -224(%rbp)
	movq	368(%rax), %rdx
	movq	%rdx, -216(%rbp)
	movq	376(%rax), %rdx
	movq	%rdx, -208(%rbp)
	movq	384(%rax), %rdx
	movq	%rdx, -200(%rbp)
	movq	392(%rax), %rdx
	movq	%rdx, -192(%rbp)
	movq	400(%rax), %rdx
	movq	%rdx, -184(%rbp)
	movq	408(%rax), %rdx
	movq	%rdx, -176(%rbp)
	movq	416(%rax), %rdx
	movq	%rdx, -168(%rbp)
	movq	424(%rax), %rdx
	movq	%rdx, -160(%rbp)
	movq	432(%rax), %rdx
	movq	%rdx, -152(%rbp)
	movq	440(%rax), %rdx
	movq	%rdx, -144(%rbp)
	movq	448(%rax), %rdx
	movq	%rdx, -136(%rbp)
	movq	456(%rax), %rdx
	movq	%rdx, -128(%rbp)
	movq	464(%rax), %rdx
	movq	%rdx, -120(%rbp)
	movq	472(%rax), %rdx
	movq	%rdx, -112(%rbp)
	movq	480(%rax), %rdx
	movq	%rdx, -104(%rbp)
	movq	488(%rax), %rdx
	movq	%rdx, -96(%rbp)
	movq	496(%rax), %rdx
	movq	%rdx, -88(%rbp)
	movq	504(%rax), %rdx
	movq	%rdx, -80(%rbp)
	movq	512(%rax), %rdx
	movq	%rdx, -72(%rbp)
	movq	520(%rax), %rdx
	movq	%rdx, -64(%rbp)
	movq	528(%rax), %rdx
	movq	%rdx, -56(%rbp)
	movq	536(%rax), %rdx
	movq	%rdx, -48(%rbp)
	movl	$0, %eax
	call	parse_type_name
	addq	$0, %rsp
	movq	%rax, -592(%rbp)
	movq	-592(%rbp), %rax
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
	je	.L1137
	leaq	.LC7(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	check_punct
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
.L1137:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1136
	movl	$0, %eax
	call	next_token
	addq	$0, %rsp
	movq	-592(%rbp), %rax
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
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	mk_sizeof_type
	addq	$8, %rsp
	addq	$24, %rsp
	jmp	.Lepi_400
.L1136:
	leaq	g_lx(%rip), %rax
	pushq	%rax
	leaq	-40(%rbp), %rax
	movq	%rax, %rsi
	popq	%rax
	movq	0(%rsi), %rdx
	movq	%rdx, 0(%rax)
	movq	8(%rsi), %rdx
	movq	%rdx, 8(%rax)
	movq	16(%rsi), %rdx
	movq	%rdx, 16(%rax)
	leaq	g_cur(%rip), %rax
	pushq	%rax
	leaq	-584(%rbp), %rax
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
	movq	72(%rsi), %rdx
	movq	%rdx, 72(%rax)
	movq	80(%rsi), %rdx
	movq	%rdx, 80(%rax)
	movq	88(%rsi), %rdx
	movq	%rdx, 88(%rax)
	movq	96(%rsi), %rdx
	movq	%rdx, 96(%rax)
	movq	104(%rsi), %rdx
	movq	%rdx, 104(%rax)
	movq	112(%rsi), %rdx
	movq	%rdx, 112(%rax)
	movq	120(%rsi), %rdx
	movq	%rdx, 120(%rax)
	movq	128(%rsi), %rdx
	movq	%rdx, 128(%rax)
	movq	136(%rsi), %rdx
	movq	%rdx, 136(%rax)
	movq	144(%rsi), %rdx
	movq	%rdx, 144(%rax)
	movq	152(%rsi), %rdx
	movq	%rdx, 152(%rax)
	movq	160(%rsi), %rdx
	movq	%rdx, 160(%rax)
	movq	168(%rsi), %rdx
	movq	%rdx, 168(%rax)
	movq	176(%rsi), %rdx
	movq	%rdx, 176(%rax)
	movq	184(%rsi), %rdx
	movq	%rdx, 184(%rax)
	movq	192(%rsi), %rdx
	movq	%rdx, 192(%rax)
	movq	200(%rsi), %rdx
	movq	%rdx, 200(%rax)
	movq	208(%rsi), %rdx
	movq	%rdx, 208(%rax)
	movq	216(%rsi), %rdx
	movq	%rdx, 216(%rax)
	movq	224(%rsi), %rdx
	movq	%rdx, 224(%rax)
	movq	232(%rsi), %rdx
	movq	%rdx, 232(%rax)
	movq	240(%rsi), %rdx
	movq	%rdx, 240(%rax)
	movq	248(%rsi), %rdx
	movq	%rdx, 248(%rax)
	movq	256(%rsi), %rdx
	movq	%rdx, 256(%rax)
	movq	264(%rsi), %rdx
	movq	%rdx, 264(%rax)
	movq	272(%rsi), %rdx
	movq	%rdx, 272(%rax)
	movq	280(%rsi), %rdx
	movq	%rdx, 280(%rax)
	movq	288(%rsi), %rdx
	movq	%rdx, 288(%rax)
	movq	296(%rsi), %rdx
	movq	%rdx, 296(%rax)
	movq	304(%rsi), %rdx
	movq	%rdx, 304(%rax)
	movq	312(%rsi), %rdx
	movq	%rdx, 312(%rax)
	movq	320(%rsi), %rdx
	movq	%rdx, 320(%rax)
	movq	328(%rsi), %rdx
	movq	%rdx, 328(%rax)
	movq	336(%rsi), %rdx
	movq	%rdx, 336(%rax)
	movq	344(%rsi), %rdx
	movq	%rdx, 344(%rax)
	movq	352(%rsi), %rdx
	movq	%rdx, 352(%rax)
	movq	360(%rsi), %rdx
	movq	%rdx, 360(%rax)
	movq	368(%rsi), %rdx
	movq	%rdx, 368(%rax)
	movq	376(%rsi), %rdx
	movq	%rdx, 376(%rax)
	movq	384(%rsi), %rdx
	movq	%rdx, 384(%rax)
	movq	392(%rsi), %rdx
	movq	%rdx, 392(%rax)
	movq	400(%rsi), %rdx
	movq	%rdx, 400(%rax)
	movq	408(%rsi), %rdx
	movq	%rdx, 408(%rax)
	movq	416(%rsi), %rdx
	movq	%rdx, 416(%rax)
	movq	424(%rsi), %rdx
	movq	%rdx, 424(%rax)
	movq	432(%rsi), %rdx
	movq	%rdx, 432(%rax)
	movq	440(%rsi), %rdx
	movq	%rdx, 440(%rax)
	movq	448(%rsi), %rdx
	movq	%rdx, 448(%rax)
	movq	456(%rsi), %rdx
	movq	%rdx, 456(%rax)
	movq	464(%rsi), %rdx
	movq	%rdx, 464(%rax)
	movq	472(%rsi), %rdx
	movq	%rdx, 472(%rax)
	movq	480(%rsi), %rdx
	movq	%rdx, 480(%rax)
	movq	488(%rsi), %rdx
	movq	%rdx, 488(%rax)
	movq	496(%rsi), %rdx
	movq	%rdx, 496(%rax)
	movq	504(%rsi), %rdx
	movq	%rdx, 504(%rax)
	movq	512(%rsi), %rdx
	movq	%rdx, 512(%rax)
	movq	520(%rsi), %rdx
	movq	%rdx, 520(%rax)
	movq	528(%rsi), %rdx
	movq	%rdx, 528(%rax)
	movq	536(%rsi), %rdx
	movq	%rdx, 536(%rax)
	movl	$0, %eax
	call	parse_expr
	addq	$0, %rsp
	movq	%rax, -600(%rbp)
	leaq	.LC7(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	expect_punct
	addq	$8, %rsp
	addq	$8, %rsp
	movq	-600(%rbp), %rax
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
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	mk_sizeof_expr
	addq	$8, %rsp
	addq	$24, %rsp
	jmp	.Lepi_400
.L1134:
	movl	$0, %eax
	call	parse_unary
	addq	$0, %rsp
	movq	%rax, -608(%rbp)
	movq	-608(%rbp), %rax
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
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	mk_sizeof_expr
	addq	$8, %rsp
	addq	$24, %rsp
	jmp	.Lepi_400
.Lepi_400:
	leave
	ret
	.size	parse_sizeof_expr, .-parse_sizeof_expr
	.text
	.type	parse_alignof, @function
parse_alignof:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$48, %rsp
	leaq	g_cur(%rip), %rax
	addq	$4, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -8(%rbp)
	leaq	g_cur(%rip), %rax
	addq	$8, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -16(%rbp)
	movl	$0, %eax
	call	next_token
	addq	$0, %rsp
	leaq	.LC6(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	expect_punct
	addq	$8, %rsp
	addq	$8, %rsp
	movl	$0, %eax
	call	parse_type_name
	addq	$0, %rsp
	movq	%rax, -24(%rbp)
	leaq	.LC7(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	expect_punct
	addq	$8, %rsp
	addq	$8, %rsp
	movq	-24(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1140
	movq	-24(%rbp), %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$25, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L1140:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1139
	movq	$1, %rax
	pushq	%rax
	movq	$96, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	xcalloc
	addq	$16, %rsp
	movq	%rax, -32(%rbp)
	movq	-32(%rbp), %rax
	pushq	%rax
	movq	$14, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	movq	-32(%rbp), %rax
	addq	$4, %rax
	pushq	%rax
	movslq	-8(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	movq	-32(%rbp), %rax
	addq	$8, %rax
	pushq	%rax
	movslq	-16(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	movq	-32(%rbp), %rax
	addq	$24, %rax
	pushq	%rax
	movq	-24(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	-32(%rbp), %rax
	jmp	.Lepi_401
.L1139:
	movq	-24(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	object_type_alignment
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -40(%rbp)
	movslq	-40(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	xorq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1142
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
	leaq	.LC126(%rip), %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	diag_error
	addq	$8, %rsp
	addq	$24, %rsp
.L1142:
	movslq	-40(%rbp), %rax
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
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	mk_int
	addq	$8, %rsp
	addq	$24, %rsp
	movq	%rax, -48(%rbp)
	movq	-48(%rbp), %rax
	addq	$16, %rax
	pushq	%rax
	movq	$11, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	movl	$0, %eax
	call	type_make
	addq	$8, %rsp
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	-48(%rbp), %rax
	jmp	.Lepi_401
.Lepi_401:
	leave
	ret
	.size	parse_alignof, .-parse_alignof
	.text
	.type	parse_unary, @function
parse_unary:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$832, %rsp
	leaq	.LC127(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	check_kw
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
	je	.L1144
	movl	$0, %eax
	call	parse_sizeof_expr
	addq	$0, %rsp
	jmp	.Lepi_402
.L1144:
	leaq	.LC128(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	check_kw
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
	jne	.L1147
	leaq	.LC129(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	check_kw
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
.L1147:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1146
	movl	$0, %eax
	call	parse_alignof
	addq	$0, %rsp
	jmp	.Lepi_402
.L1146:
	leaq	.LC130(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	check_kw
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
	jne	.L1150
	leaq	.LC131(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	check_kw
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
.L1150:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1149
	leaq	.LC130(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	check_kw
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
	movq	%rax, -8(%rbp)
	leaq	g_cur(%rip), %rax
	addq	$4, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -16(%rbp)
	leaq	g_cur(%rip), %rax
	addq	$8, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -24(%rbp)
	movl	$0, %eax
	call	next_token
	addq	$0, %rsp
	movl	$0, %eax
	call	parse_unary
	addq	$0, %rsp
	movq	%rax, -32(%rbp)
	movq	$1, %rax
	pushq	%rax
	movq	$96, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	xcalloc
	addq	$16, %rsp
	movq	%rax, -40(%rbp)
	movq	-40(%rbp), %rax
	pushq	%rax
	movzbl	-8(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1151
	movq	$23, %rax
	jmp	.L1152
.L1151:
	movq	$24, %rax
.L1152:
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
	movq	-40(%rbp), %rax
	addq	$4, %rax
	pushq	%rax
	movslq	-16(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	movq	-40(%rbp), %rax
	addq	$8, %rax
	pushq	%rax
	movslq	-24(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	movq	-40(%rbp), %rax
	addq	$56, %rax
	pushq	%rax
	movq	-32(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	-40(%rbp), %rax
	jmp	.Lepi_402
.L1149:
	leaq	.LC132(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	check_punct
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
	jne	.L1155
	leaq	.LC133(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	check_punct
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
.L1155:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1154
	leaq	g_cur(%rip), %rax
	addq	$4, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -48(%rbp)
	leaq	g_cur(%rip), %rax
	addq	$8, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -56(%rbp)
	leaq	.LC132(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	check_punct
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
	je	.L1156
	movq	$33, %rax
	jmp	.L1157
.L1156:
	movq	$34, %rax
.L1157:
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -64(%rbp)
	movl	$0, %eax
	call	next_token
	addq	$0, %rsp
	movl	$0, %eax
	call	parse_unary
	addq	$0, %rsp
	movq	%rax, -72(%rbp)
	movslq	-64(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-72(%rbp), %rax
	pushq	%rax
	movslq	-48(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movslq	-56(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	24(%rsp), %rdi
	movq	16(%rsp), %rsi
	movq	8(%rsp), %rdx
	movq	0(%rsp), %rcx
	movl	$0, %eax
	call	mk_un
	addq	$32, %rsp
	jmp	.Lepi_402
.L1154:
	leaq	.LC134(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	check_punct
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
	je	.L1159
	leaq	g_cur(%rip), %rax
	addq	$4, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -80(%rbp)
	leaq	g_cur(%rip), %rax
	addq	$8, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -88(%rbp)
	movl	$0, %eax
	call	next_token
	addq	$0, %rsp
	movl	$0, %eax
	call	parse_unary
	addq	$0, %rsp
	movq	%rax, -96(%rbp)
	movq	$31, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-96(%rbp), %rax
	pushq	%rax
	movslq	-80(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movslq	-88(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	24(%rsp), %rdi
	movq	16(%rsp), %rsi
	movq	8(%rsp), %rdx
	movq	0(%rsp), %rcx
	movl	$0, %eax
	call	mk_un
	addq	$32, %rsp
	jmp	.Lepi_402
.L1159:
	leaq	.LC135(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	check_punct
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
	je	.L1161
	leaq	g_cur(%rip), %rax
	addq	$4, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -104(%rbp)
	leaq	g_cur(%rip), %rax
	addq	$8, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -112(%rbp)
	movl	$0, %eax
	call	next_token
	addq	$0, %rsp
	movl	$0, %eax
	call	parse_unary
	addq	$0, %rsp
	movq	%rax, -120(%rbp)
	movq	$32, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-120(%rbp), %rax
	pushq	%rax
	movslq	-104(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movslq	-112(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	24(%rsp), %rdi
	movq	16(%rsp), %rsi
	movq	8(%rsp), %rdx
	movq	0(%rsp), %rcx
	movl	$0, %eax
	call	mk_un
	addq	$32, %rsp
	jmp	.Lepi_402
.L1161:
	leaq	.LC123(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	check_punct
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
	je	.L1163
	leaq	g_cur(%rip), %rax
	addq	$4, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -128(%rbp)
	leaq	g_cur(%rip), %rax
	addq	$8, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -136(%rbp)
	movl	$0, %eax
	call	next_token
	addq	$0, %rsp
	movl	$0, %eax
	call	parse_unary
	addq	$0, %rsp
	movq	%rax, -144(%rbp)
	movq	$29, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-144(%rbp), %rax
	pushq	%rax
	movslq	-128(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movslq	-136(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	24(%rsp), %rdi
	movq	16(%rsp), %rsi
	movq	8(%rsp), %rdx
	movq	0(%rsp), %rcx
	movl	$0, %eax
	call	mk_un
	addq	$32, %rsp
	jmp	.Lepi_402
.L1163:
	leaq	.LC122(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	check_punct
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
	je	.L1165
	leaq	g_cur(%rip), %rax
	addq	$4, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -152(%rbp)
	leaq	g_cur(%rip), %rax
	addq	$8, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -160(%rbp)
	movl	$0, %eax
	call	next_token
	addq	$0, %rsp
	movl	$0, %eax
	call	parse_unary
	addq	$0, %rsp
	movq	%rax, -168(%rbp)
	movq	$30, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-168(%rbp), %rax
	pushq	%rax
	movslq	-152(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movslq	-160(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	24(%rsp), %rdi
	movq	16(%rsp), %rsi
	movq	8(%rsp), %rdx
	movq	0(%rsp), %rcx
	movl	$0, %eax
	call	mk_un
	addq	$32, %rsp
	jmp	.Lepi_402
.L1165:
	leaq	.LC113(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	check_punct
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
	je	.L1168
	leaq	.LC110(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	check_punct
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
.L1168:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1167
	leaq	g_cur(%rip), %rax
	addq	$4, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -176(%rbp)
	leaq	g_cur(%rip), %rax
	addq	$8, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -184(%rbp)
	movl	$0, %eax
	call	next_token
	addq	$0, %rsp
	movl	$0, %eax
	call	parse_unary
	addq	$0, %rsp
	movq	%rax, -192(%rbp)
	movq	$35, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-192(%rbp), %rax
	pushq	%rax
	movslq	-176(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movslq	-184(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	24(%rsp), %rdi
	movq	16(%rsp), %rsi
	movq	8(%rsp), %rdx
	movq	0(%rsp), %rcx
	movl	$0, %eax
	call	mk_un
	addq	$32, %rsp
	jmp	.Lepi_402
.L1167:
	leaq	.LC28(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	check_punct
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
	je	.L1170
	leaq	g_cur(%rip), %rax
	addq	$4, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -200(%rbp)
	leaq	g_cur(%rip), %rax
	addq	$8, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -208(%rbp)
	movl	$0, %eax
	call	next_token
	addq	$0, %rsp
	movl	$0, %eax
	call	parse_unary
	addq	$0, %rsp
	movq	%rax, -216(%rbp)
	movq	$36, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-216(%rbp), %rax
	pushq	%rax
	movslq	-200(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movslq	-208(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	24(%rsp), %rdi
	movq	16(%rsp), %rsi
	movq	8(%rsp), %rdx
	movq	0(%rsp), %rcx
	movl	$0, %eax
	call	mk_un
	addq	$32, %rsp
	jmp	.Lepi_402
.L1170:
	leaq	.LC6(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	check_punct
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
	je	.L1172
	leaq	g_cur(%rip), %rax
	addq	$4, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -224(%rbp)
	leaq	g_cur(%rip), %rax
	addq	$8, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -232(%rbp)
	leaq	g_lx(%rip), %rax
	movq	0(%rax), %rdx
	movq	%rdx, -256(%rbp)
	movq	8(%rax), %rdx
	movq	%rdx, -248(%rbp)
	movq	16(%rax), %rdx
	movq	%rdx, -240(%rbp)
	leaq	g_cur(%rip), %rax
	movq	0(%rax), %rdx
	movq	%rdx, -800(%rbp)
	movq	8(%rax), %rdx
	movq	%rdx, -792(%rbp)
	movq	16(%rax), %rdx
	movq	%rdx, -784(%rbp)
	movq	24(%rax), %rdx
	movq	%rdx, -776(%rbp)
	movq	32(%rax), %rdx
	movq	%rdx, -768(%rbp)
	movq	40(%rax), %rdx
	movq	%rdx, -760(%rbp)
	movq	48(%rax), %rdx
	movq	%rdx, -752(%rbp)
	movq	56(%rax), %rdx
	movq	%rdx, -744(%rbp)
	movq	64(%rax), %rdx
	movq	%rdx, -736(%rbp)
	movq	72(%rax), %rdx
	movq	%rdx, -728(%rbp)
	movq	80(%rax), %rdx
	movq	%rdx, -720(%rbp)
	movq	88(%rax), %rdx
	movq	%rdx, -712(%rbp)
	movq	96(%rax), %rdx
	movq	%rdx, -704(%rbp)
	movq	104(%rax), %rdx
	movq	%rdx, -696(%rbp)
	movq	112(%rax), %rdx
	movq	%rdx, -688(%rbp)
	movq	120(%rax), %rdx
	movq	%rdx, -680(%rbp)
	movq	128(%rax), %rdx
	movq	%rdx, -672(%rbp)
	movq	136(%rax), %rdx
	movq	%rdx, -664(%rbp)
	movq	144(%rax), %rdx
	movq	%rdx, -656(%rbp)
	movq	152(%rax), %rdx
	movq	%rdx, -648(%rbp)
	movq	160(%rax), %rdx
	movq	%rdx, -640(%rbp)
	movq	168(%rax), %rdx
	movq	%rdx, -632(%rbp)
	movq	176(%rax), %rdx
	movq	%rdx, -624(%rbp)
	movq	184(%rax), %rdx
	movq	%rdx, -616(%rbp)
	movq	192(%rax), %rdx
	movq	%rdx, -608(%rbp)
	movq	200(%rax), %rdx
	movq	%rdx, -600(%rbp)
	movq	208(%rax), %rdx
	movq	%rdx, -592(%rbp)
	movq	216(%rax), %rdx
	movq	%rdx, -584(%rbp)
	movq	224(%rax), %rdx
	movq	%rdx, -576(%rbp)
	movq	232(%rax), %rdx
	movq	%rdx, -568(%rbp)
	movq	240(%rax), %rdx
	movq	%rdx, -560(%rbp)
	movq	248(%rax), %rdx
	movq	%rdx, -552(%rbp)
	movq	256(%rax), %rdx
	movq	%rdx, -544(%rbp)
	movq	264(%rax), %rdx
	movq	%rdx, -536(%rbp)
	movq	272(%rax), %rdx
	movq	%rdx, -528(%rbp)
	movq	280(%rax), %rdx
	movq	%rdx, -520(%rbp)
	movq	288(%rax), %rdx
	movq	%rdx, -512(%rbp)
	movq	296(%rax), %rdx
	movq	%rdx, -504(%rbp)
	movq	304(%rax), %rdx
	movq	%rdx, -496(%rbp)
	movq	312(%rax), %rdx
	movq	%rdx, -488(%rbp)
	movq	320(%rax), %rdx
	movq	%rdx, -480(%rbp)
	movq	328(%rax), %rdx
	movq	%rdx, -472(%rbp)
	movq	336(%rax), %rdx
	movq	%rdx, -464(%rbp)
	movq	344(%rax), %rdx
	movq	%rdx, -456(%rbp)
	movq	352(%rax), %rdx
	movq	%rdx, -448(%rbp)
	movq	360(%rax), %rdx
	movq	%rdx, -440(%rbp)
	movq	368(%rax), %rdx
	movq	%rdx, -432(%rbp)
	movq	376(%rax), %rdx
	movq	%rdx, -424(%rbp)
	movq	384(%rax), %rdx
	movq	%rdx, -416(%rbp)
	movq	392(%rax), %rdx
	movq	%rdx, -408(%rbp)
	movq	400(%rax), %rdx
	movq	%rdx, -400(%rbp)
	movq	408(%rax), %rdx
	movq	%rdx, -392(%rbp)
	movq	416(%rax), %rdx
	movq	%rdx, -384(%rbp)
	movq	424(%rax), %rdx
	movq	%rdx, -376(%rbp)
	movq	432(%rax), %rdx
	movq	%rdx, -368(%rbp)
	movq	440(%rax), %rdx
	movq	%rdx, -360(%rbp)
	movq	448(%rax), %rdx
	movq	%rdx, -352(%rbp)
	movq	456(%rax), %rdx
	movq	%rdx, -344(%rbp)
	movq	464(%rax), %rdx
	movq	%rdx, -336(%rbp)
	movq	472(%rax), %rdx
	movq	%rdx, -328(%rbp)
	movq	480(%rax), %rdx
	movq	%rdx, -320(%rbp)
	movq	488(%rax), %rdx
	movq	%rdx, -312(%rbp)
	movq	496(%rax), %rdx
	movq	%rdx, -304(%rbp)
	movq	504(%rax), %rdx
	movq	%rdx, -296(%rbp)
	movq	512(%rax), %rdx
	movq	%rdx, -288(%rbp)
	movq	520(%rax), %rdx
	movq	%rdx, -280(%rbp)
	movq	528(%rax), %rdx
	movq	%rdx, -272(%rbp)
	movq	536(%rax), %rdx
	movq	%rdx, -264(%rbp)
	movl	$0, %eax
	call	next_token
	addq	$0, %rsp
	movl	$0, %eax
	call	parse_type_name
	addq	$0, %rsp
	movq	%rax, -808(%rbp)
	movq	-808(%rbp), %rax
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
	je	.L1175
	leaq	.LC7(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	check_punct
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
.L1175:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1174
	movl	$0, %eax
	call	next_token
	addq	$0, %rsp
	leaq	.LC19(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	check_punct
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
	je	.L1177
	movq	$1, %rax
	pushq	%rax
	movq	$96, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	xcalloc
	addq	$16, %rsp
	movq	%rax, -816(%rbp)
	movq	-816(%rbp), %rax
	pushq	%rax
	movq	$18, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	movq	-816(%rbp), %rax
	addq	$4, %rax
	pushq	%rax
	movslq	-224(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	movq	-816(%rbp), %rax
	addq	$8, %rax
	pushq	%rax
	movslq	-232(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	movq	-816(%rbp), %rax
	addq	$24, %rax
	pushq	%rax
	movq	-808(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	-816(%rbp), %rax
	addq	$56, %rax
	pushq	%rax
	subq	$8, %rsp
	movl	$0, %eax
	call	parse_initializer
	addq	$8, %rsp
	addq	$0, %rsp
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	-808(%rbp), %rax
	pushq	%rax
	movq	-816(%rbp), %rax
	addq	$56, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	fix_unsized_array
	addq	$16, %rsp
	movq	-816(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	parse_postfix
	addq	$8, %rsp
	addq	$8, %rsp
	jmp	.Lepi_402
.L1177:
	movl	$0, %eax
	call	parse_unary
	addq	$0, %rsp
	movq	%rax, -824(%rbp)
	movq	-808(%rbp), %rax
	pushq	%rax
	movq	-824(%rbp), %rax
	pushq	%rax
	movslq	-224(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movslq	-232(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	24(%rsp), %rdi
	movq	16(%rsp), %rsi
	movq	8(%rsp), %rdx
	movq	0(%rsp), %rcx
	movl	$0, %eax
	call	mk_cast
	addq	$32, %rsp
	jmp	.Lepi_402
.L1174:
	leaq	g_lx(%rip), %rax
	pushq	%rax
	leaq	-256(%rbp), %rax
	movq	%rax, %rsi
	popq	%rax
	movq	0(%rsi), %rdx
	movq	%rdx, 0(%rax)
	movq	8(%rsi), %rdx
	movq	%rdx, 8(%rax)
	movq	16(%rsi), %rdx
	movq	%rdx, 16(%rax)
	leaq	g_cur(%rip), %rax
	pushq	%rax
	leaq	-800(%rbp), %rax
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
	movq	72(%rsi), %rdx
	movq	%rdx, 72(%rax)
	movq	80(%rsi), %rdx
	movq	%rdx, 80(%rax)
	movq	88(%rsi), %rdx
	movq	%rdx, 88(%rax)
	movq	96(%rsi), %rdx
	movq	%rdx, 96(%rax)
	movq	104(%rsi), %rdx
	movq	%rdx, 104(%rax)
	movq	112(%rsi), %rdx
	movq	%rdx, 112(%rax)
	movq	120(%rsi), %rdx
	movq	%rdx, 120(%rax)
	movq	128(%rsi), %rdx
	movq	%rdx, 128(%rax)
	movq	136(%rsi), %rdx
	movq	%rdx, 136(%rax)
	movq	144(%rsi), %rdx
	movq	%rdx, 144(%rax)
	movq	152(%rsi), %rdx
	movq	%rdx, 152(%rax)
	movq	160(%rsi), %rdx
	movq	%rdx, 160(%rax)
	movq	168(%rsi), %rdx
	movq	%rdx, 168(%rax)
	movq	176(%rsi), %rdx
	movq	%rdx, 176(%rax)
	movq	184(%rsi), %rdx
	movq	%rdx, 184(%rax)
	movq	192(%rsi), %rdx
	movq	%rdx, 192(%rax)
	movq	200(%rsi), %rdx
	movq	%rdx, 200(%rax)
	movq	208(%rsi), %rdx
	movq	%rdx, 208(%rax)
	movq	216(%rsi), %rdx
	movq	%rdx, 216(%rax)
	movq	224(%rsi), %rdx
	movq	%rdx, 224(%rax)
	movq	232(%rsi), %rdx
	movq	%rdx, 232(%rax)
	movq	240(%rsi), %rdx
	movq	%rdx, 240(%rax)
	movq	248(%rsi), %rdx
	movq	%rdx, 248(%rax)
	movq	256(%rsi), %rdx
	movq	%rdx, 256(%rax)
	movq	264(%rsi), %rdx
	movq	%rdx, 264(%rax)
	movq	272(%rsi), %rdx
	movq	%rdx, 272(%rax)
	movq	280(%rsi), %rdx
	movq	%rdx, 280(%rax)
	movq	288(%rsi), %rdx
	movq	%rdx, 288(%rax)
	movq	296(%rsi), %rdx
	movq	%rdx, 296(%rax)
	movq	304(%rsi), %rdx
	movq	%rdx, 304(%rax)
	movq	312(%rsi), %rdx
	movq	%rdx, 312(%rax)
	movq	320(%rsi), %rdx
	movq	%rdx, 320(%rax)
	movq	328(%rsi), %rdx
	movq	%rdx, 328(%rax)
	movq	336(%rsi), %rdx
	movq	%rdx, 336(%rax)
	movq	344(%rsi), %rdx
	movq	%rdx, 344(%rax)
	movq	352(%rsi), %rdx
	movq	%rdx, 352(%rax)
	movq	360(%rsi), %rdx
	movq	%rdx, 360(%rax)
	movq	368(%rsi), %rdx
	movq	%rdx, 368(%rax)
	movq	376(%rsi), %rdx
	movq	%rdx, 376(%rax)
	movq	384(%rsi), %rdx
	movq	%rdx, 384(%rax)
	movq	392(%rsi), %rdx
	movq	%rdx, 392(%rax)
	movq	400(%rsi), %rdx
	movq	%rdx, 400(%rax)
	movq	408(%rsi), %rdx
	movq	%rdx, 408(%rax)
	movq	416(%rsi), %rdx
	movq	%rdx, 416(%rax)
	movq	424(%rsi), %rdx
	movq	%rdx, 424(%rax)
	movq	432(%rsi), %rdx
	movq	%rdx, 432(%rax)
	movq	440(%rsi), %rdx
	movq	%rdx, 440(%rax)
	movq	448(%rsi), %rdx
	movq	%rdx, 448(%rax)
	movq	456(%rsi), %rdx
	movq	%rdx, 456(%rax)
	movq	464(%rsi), %rdx
	movq	%rdx, 464(%rax)
	movq	472(%rsi), %rdx
	movq	%rdx, 472(%rax)
	movq	480(%rsi), %rdx
	movq	%rdx, 480(%rax)
	movq	488(%rsi), %rdx
	movq	%rdx, 488(%rax)
	movq	496(%rsi), %rdx
	movq	%rdx, 496(%rax)
	movq	504(%rsi), %rdx
	movq	%rdx, 504(%rax)
	movq	512(%rsi), %rdx
	movq	%rdx, 512(%rax)
	movq	520(%rsi), %rdx
	movq	%rdx, 520(%rax)
	movq	528(%rsi), %rdx
	movq	%rdx, 528(%rax)
	movq	536(%rsi), %rdx
	movq	%rdx, 536(%rax)
	movl	$0, %eax
	call	next_token
	addq	$0, %rsp
	movl	$0, %eax
	call	parse_expr
	addq	$0, %rsp
	movq	%rax, -832(%rbp)
	leaq	.LC7(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	expect_punct
	addq	$8, %rsp
	addq	$8, %rsp
	movq	-832(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	parse_postfix
	addq	$8, %rsp
	addq	$8, %rsp
	jmp	.Lepi_402
.L1172:
	movl	$0, %eax
	call	parse_primary
	addq	$0, %rsp
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	parse_postfix
	addq	$8, %rsp
	addq	$8, %rsp
	jmp	.Lepi_402
.Lepi_402:
	leave
	ret
	.size	parse_unary, .-parse_unary
	.text
	.type	parse_postfix, @function
parse_postfix:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$80, %rsp
	movq	%rdi, %rax
	movq	%rax, -8(%rbp)
.L1178:
	leaq	g_cur(%rip), %rax
	addq	$4, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -16(%rbp)
	leaq	g_cur(%rip), %rax
	addq	$8, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -24(%rbp)
	leaq	.LC96(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	check_punct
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
	je	.L1182
	movl	$0, %eax
	call	next_token
	addq	$0, %rsp
	movl	$0, %eax
	call	eat_ident
	addq	$0, %rsp
	movq	%rax, -32(%rbp)
	movq	-32(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1184
	leaq	-8(%rbp), %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	-32(%rbp), %rax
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
	movq	24(%rsp), %rdi
	movq	16(%rsp), %rsi
	movq	8(%rsp), %rdx
	movq	0(%rsp), %rcx
	subq	$8, %rsp
	movl	$0, %eax
	call	mk_field
	addq	$8, %rsp
	addq	$32, %rsp
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
.L1184:
	jmp	.L1180
.L1182:
	leaq	.LC136(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	check_punct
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
	je	.L1186
	movl	$0, %eax
	call	next_token
	addq	$0, %rsp
	movl	$0, %eax
	call	eat_ident
	addq	$0, %rsp
	movq	%rax, -40(%rbp)
	movq	-40(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1188
	leaq	-8(%rbp), %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	-40(%rbp), %rax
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
	movq	24(%rsp), %rdi
	movq	16(%rsp), %rsi
	movq	8(%rsp), %rdx
	movq	0(%rsp), %rcx
	subq	$8, %rsp
	movl	$0, %eax
	call	mk_field
	addq	$8, %rsp
	addq	$32, %rsp
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
.L1188:
	jmp	.L1180
.L1186:
	leaq	.LC6(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	check_punct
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
	je	.L1190
	movl	$0, %eax
	call	next_token
	addq	$0, %rsp
	movq	$0, %rax
	movq	%rax, -48(%rbp)
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -56(%rbp)
	leaq	.LC7(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	check_punct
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
	je	.L1192
.L1193:
	movl	$0, %eax
	call	parse_assignment
	addq	$0, %rsp
	movq	%rax, -64(%rbp)
	leaq	-48(%rbp), %rax
	pushq	%rax
	movq	-48(%rbp), %rax
	pushq	%rax
	movq	$8, %rax
	pushq	%rax
	movslq	-56(%rbp), %rax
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
	movq	-64(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	leaq	.LC36(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	accept_punct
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
	je	.L1197
	jmp	.L1195
.L1197:
	jmp	.L1194
.L1195:
	jmp	.L1193
.L1194:
.L1192:
	leaq	.LC7(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	expect_punct
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	-8(%rbp), %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	-48(%rbp), %rax
	pushq	%rax
	movslq	-56(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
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
	movl	$0, %eax
	call	mk_call
	addq	$40, %rsp
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	jmp	.L1180
.L1190:
	leaq	.LC31(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	check_punct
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
	je	.L1199
	movl	$0, %eax
	call	next_token
	addq	$0, %rsp
	movl	$0, %eax
	call	parse_assignment
	addq	$0, %rsp
	movq	%rax, -72(%rbp)
	leaq	.LC32(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	expect_punct
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	-8(%rbp), %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	-72(%rbp), %rax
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
	movq	24(%rsp), %rdi
	movq	16(%rsp), %rsi
	movq	8(%rsp), %rdx
	movq	0(%rsp), %rcx
	subq	$8, %rsp
	movl	$0, %eax
	call	mk_index
	addq	$8, %rsp
	addq	$32, %rsp
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	jmp	.L1180
.L1199:
	leaq	.LC132(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	check_punct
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
	je	.L1201
	movl	$0, %eax
	call	next_token
	addq	$0, %rsp
	leaq	-8(%rbp), %rax
	pushq	%rax
	movq	$37, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-8(%rbp), %rax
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
	movq	24(%rsp), %rdi
	movq	16(%rsp), %rsi
	movq	8(%rsp), %rdx
	movq	0(%rsp), %rcx
	subq	$8, %rsp
	movl	$0, %eax
	call	mk_un
	addq	$8, %rsp
	addq	$32, %rsp
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	jmp	.L1180
.L1201:
	leaq	.LC133(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	check_punct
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
	je	.L1203
	movl	$0, %eax
	call	next_token
	addq	$0, %rsp
	leaq	-8(%rbp), %rax
	pushq	%rax
	movq	$38, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-8(%rbp), %rax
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
	movq	24(%rsp), %rdi
	movq	16(%rsp), %rsi
	movq	8(%rsp), %rdx
	movq	0(%rsp), %rcx
	subq	$8, %rsp
	movl	$0, %eax
	call	mk_un
	addq	$8, %rsp
	addq	$32, %rsp
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	jmp	.L1180
.L1203:
	jmp	.L1179
.L1180:
	jmp	.L1178
.L1179:
	movq	-8(%rbp), %rax
	jmp	.Lepi_403
.Lepi_403:
	leave
	ret
	.size	parse_postfix, .-parse_postfix
	.text
	.type	offsetof_member, @function
offsetof_member:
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
	movq	-8(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	xorq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L1206
	movq	-8(%rbp), %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$21, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1207
	movq	-8(%rbp), %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$22, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L1207:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L1206:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1205
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_404
.L1205:
	movq	-8(%rbp), %rax
	addq	$40, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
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
	jne	.L1210
	movq	-8(%rbp), %rax
	addq	$40, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	leaq	g_program(%rip), %rax
	addq	$56, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setge	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L1210:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1209
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_404
.L1209:
	movq	-8(%rbp), %rax
	addq	$40, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rcx
	imulq	$64, %rcx, %rcx
	pushq	%rcx
	leaq	g_program(%rip), %rax
	addq	$48, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	popq	%rcx
	addq	%rcx, %rax
	movq	%rax, -40(%rbp)
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -48(%rbp)
.L1211:
	movslq	-48(%rbp), %rax
	pushq	%rax
	movq	-40(%rbp), %rax
	addq	$24, %rax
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
	je	.L1212
	movslq	-48(%rbp), %rax
	movq	%rax, %rcx
	imulq	$40, %rcx, %rcx
	pushq	%rcx
	movq	-40(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	popq	%rcx
	addq	%rcx, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1216
	movslq	-48(%rbp), %rax
	movq	%rax, %rcx
	imulq	$40, %rcx, %rcx
	pushq	%rcx
	movq	-40(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	popq	%rcx
	addq	%rcx, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-16(%rbp), %rax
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
.L1216:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1215
	movq	-24(%rbp), %rax
	pushq	%rax
	movq	(%rax), %rdx
	pushq	%rdx
	movslq	-48(%rbp), %rax
	movq	%rax, %rcx
	imulq	$40, %rcx, %rcx
	pushq	%rcx
	movq	-40(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	popq	%rcx
	addq	%rcx, %rax
	addq	$16, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rcx
	popq	%rax
	addq	%rcx, %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	-32(%rbp), %rax
	pushq	%rax
	movslq	-48(%rbp), %rax
	movq	%rax, %rcx
	imulq	$40, %rcx, %rcx
	pushq	%rcx
	movq	-40(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	popq	%rcx
	addq	%rcx, %rax
	addq	$8, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_404
.L1215:
.L1213:
	leaq	-48(%rbp), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
	jmp	.L1211
.L1212:
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -56(%rbp)
.L1217:
	movslq	-56(%rbp), %rax
	pushq	%rax
	movq	-40(%rbp), %rax
	addq	$24, %rax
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
	je	.L1218
	movslq	-56(%rbp), %rax
	movq	%rax, %rcx
	imulq	$40, %rcx, %rcx
	pushq	%rcx
	movq	-40(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	popq	%rcx
	addq	%rcx, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1222
	movq	$0, %rax
	movq	%rax, %rcx
	pushq	%rcx
	movslq	-56(%rbp), %rax
	movq	%rax, %rcx
	imulq	$40, %rcx, %rcx
	pushq	%rcx
	movq	-40(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	popq	%rcx
	addq	%rcx, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	popq	%rcx
	addq	%rcx, %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L1222:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1221
	jmp	.L1219
.L1221:
	movslq	-56(%rbp), %rax
	movq	%rax, %rcx
	imulq	$40, %rcx, %rcx
	pushq	%rcx
	movq	-40(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	popq	%rcx
	addq	%rcx, %rax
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
	je	.L1224
	jmp	.L1219
.L1224:
	movq	$0, %rax
	movq	%rax, -64(%rbp)
	movq	$0, %rax
	movq	%rax, -72(%rbp)
	movslq	-56(%rbp), %rax
	movq	%rax, %rcx
	imulq	$40, %rcx, %rcx
	pushq	%rcx
	movq	-40(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	popq	%rcx
	addq	%rcx, %rax
	addq	$8, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-16(%rbp), %rax
	pushq	%rax
	leaq	-64(%rbp), %rax
	pushq	%rax
	leaq	-72(%rbp), %rax
	pushq	%rax
	movq	24(%rsp), %rdi
	movq	16(%rsp), %rsi
	movq	8(%rsp), %rdx
	movq	0(%rsp), %rcx
	movl	$0, %eax
	call	offsetof_member
	addq	$32, %rsp
	movq	%rax, %rdx
	testq	%rdx, %rdx
	setne	%dl
	movzbq	%dl, %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1226
	movq	-24(%rbp), %rax
	pushq	%rax
	movq	(%rax), %rdx
	pushq	%rdx
	movslq	-56(%rbp), %rax
	movq	%rax, %rcx
	imulq	$40, %rcx, %rcx
	pushq	%rcx
	movq	-40(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	popq	%rcx
	addq	%rcx, %rax
	addq	$16, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-64(%rbp), %rax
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
	movq	-32(%rbp), %rax
	pushq	%rax
	movq	-72(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_404
.L1226:
.L1219:
	leaq	-56(%rbp), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
	jmp	.L1217
.L1218:
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_404
.Lepi_404:
	leave
	ret
	.size	offsetof_member, .-offsetof_member
	.text
	.type	parse_primary, @function
parse_primary:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$1296, %rsp
	leaq	g_cur(%rip), %rax
	addq	$4, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -8(%rbp)
	leaq	g_cur(%rip), %rax
	addq	$8, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -16(%rbp)
	leaq	g_cur(%rip), %rax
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
	je	.L1229
	leaq	g_cur(%rip), %rax
	pushq	%rax
	leaq	.LC137(%rip), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	tok_is
	addq	$16, %rsp
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L1230
	leaq	g_cur(%rip), %rax
	pushq	%rax
	leaq	.LC138(%rip), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	tok_is
	addq	$16, %rsp
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L1230:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L1229:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1228
	leaq	g_cur(%rip), %rax
	addq	$4, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -24(%rbp)
	leaq	g_cur(%rip), %rax
	addq	$8, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -32(%rbp)
	movq	g_current_func_name(%rip), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1231
	movq	g_current_func_name(%rip), %rax
	jmp	.L1232
.L1231:
	leaq	.LC14(%rip), %rax
.L1232:
	movq	%rax, -40(%rbp)
	movq	-40(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	strdup
	addq	$8, %rsp
	addq	$8, %rsp
	pushq	%rax
	movq	-40(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	movl	$0, %eax
	call	strlen
	addq	$8, %rsp
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movslq	-24(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movslq	-32(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	24(%rsp), %rdi
	movq	16(%rsp), %rsi
	movq	8(%rsp), %rdx
	movq	0(%rsp), %rcx
	movl	$0, %eax
	call	mk_str
	addq	$32, %rsp
	movq	%rax, -48(%rbp)
	movl	$0, %eax
	call	next_token
	addq	$0, %rsp
	movq	-48(%rbp), %rax
	jmp	.Lepi_405
.L1228:
	leaq	g_cur(%rip), %rax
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
	je	.L1234
	leaq	g_cur(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	parse_integer_literal
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, -56(%rbp)
	movl	$0, %eax
	call	next_token
	addq	$0, %rsp
	movq	-56(%rbp), %rax
	jmp	.Lepi_405
.L1234:
	leaq	g_cur(%rip), %rax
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
	je	.L1236
	leaq	g_cur(%rip), %rax
	pushq	%rax
	leaq	-64(%rbp), %rax
	pushq	%rax
	leaq	-72(%rbp), %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	eval_float_token
	addq	$8, %rsp
	addq	$24, %rsp
	leaq	-80(%rbp), %rax
	movsd	%xmm0, (%rax)
	leaq	g_cur(%rip), %rax
	addq	$4, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -88(%rbp)
	leaq	g_cur(%rip), %rax
	addq	$8, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -96(%rbp)
	leaq	g_cur(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	tok_text
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, -104(%rbp)
	leaq	g_cur(%rip), %rax
	addq	$24, %rax
	movslq	(%rax), %rdx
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
	je	.L1237
	movslq	-112(%rbp), %rax
	pushq	%rax
	movq	$40, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setle	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L1237:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, -120(%rbp)
	movzbl	-120(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1239
	movslq	-112(%rbp), %rax
	pushq	%rax
	movq	$1, %rax
	movq	%rax, %rcx
	popq	%rax
	subq	%rcx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rcx
	pushq	%rcx
	movq	-104(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movsbq	%dl, %rdx
	movq	%rdx, %rax
	movq	%rax, -128(%rbp)
	movslq	-112(%rbp), %rax
	pushq	%rax
	movq	$2, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setge	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1240
	movslq	-112(%rbp), %rax
	pushq	%rax
	movq	$2, %rax
	movq	%rax, %rcx
	popq	%rax
	subq	%rcx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rcx
	pushq	%rcx
	movq	-104(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	jmp	.L1241
.L1240:
	movq	$0, %rax
.L1241:
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movsbq	%dl, %rdx
	movq	%rdx, %rax
	movq	%rax, -136(%rbp)
	movsbq	-128(%rbp), %rax
	pushq	%rax
	movq	$105, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L1244
	movsbq	-128(%rbp), %rax
	pushq	%rax
	movq	$73, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L1244:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L1243
	movsbq	-128(%rbp), %rax
	pushq	%rax
	movq	$106, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L1243:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L1242
	movsbq	-128(%rbp), %rax
	pushq	%rax
	movq	$74, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L1242:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, -144(%rbp)
	movsbq	-136(%rbp), %rax
	pushq	%rax
	movq	$105, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L1247
	movsbq	-136(%rbp), %rax
	pushq	%rax
	movq	$73, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L1247:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L1246
	movsbq	-136(%rbp), %rax
	pushq	%rax
	movq	$106, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L1246:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L1245
	movsbq	-136(%rbp), %rax
	pushq	%rax
	movq	$74, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L1245:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, -152(%rbp)
	leaq	-120(%rbp), %rax
	pushq	%rax
	movzbl	-144(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L1248
	movzbl	-152(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1249
	movsbq	-128(%rbp), %rax
	pushq	%rax
	movq	$102, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L1250
	movsbq	-128(%rbp), %rax
	pushq	%rax
	movq	$70, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L1250:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L1249:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L1248:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, %rdx
	popq	%rax
	movb	%dl, (%rax)
	movq	%rdx, %rax
.L1239:
	movzbl	-120(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1252
	movl	$0, %eax
	call	next_token
	addq	$0, %rsp
	movq	$1, %rax
	pushq	%rax
	movq	$96, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	xcalloc
	addq	$16, %rsp
	movq	%rax, -160(%rbp)
	movq	-160(%rbp), %rax
	pushq	%rax
	movq	$22, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	movq	-160(%rbp), %rax
	addq	$4, %rax
	pushq	%rax
	movslq	-88(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	movq	-160(%rbp), %rax
	addq	$8, %rax
	pushq	%rax
	movslq	-96(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	movq	-160(%rbp), %rax
	addq	$56, %rax
	pushq	%rax
	.section .rodata
.LF1253:
	.quad	0x0000000000000000
	.text
	movsd	.LF1253(%rip), %xmm0
	popq	%rax
	movsd	%xmm0, (%rax)
	movq	-160(%rbp), %rax
	addq	$56, %rax
	addq	$8, %rax
	pushq	%rax
	leaq	-80(%rbp), %rax
	movsd	(%rax), %xmm0
	popq	%rax
	movsd	%xmm0, (%rax)
	movq	-160(%rbp), %rax
	jmp	.Lepi_405
.L1252:
	movl	$0, %eax
	call	next_token
	addq	$0, %rsp
	leaq	-80(%rbp), %rax
	movsd	(%rax), %xmm0
	subq	$8, %rsp
	movq	%xmm0, (%rsp)
	movslq	-88(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movslq	-96(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	16(%rsp), %xmm0
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	subq	$8, %rsp
	movl	$1, %eax
	call	mk_float
	addq	$8, %rsp
	addq	$24, %rsp
	movq	%rax, -168(%rbp)
	movzbl	-72(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1254
	movq	-168(%rbp), %rax
	addq	$16, %rax
	pushq	%rax
	movq	$15, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	movl	$0, %eax
	call	type_make
	addq	$8, %rsp
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	jmp	.L1255
.L1254:
	movzbl	-64(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1257
	movq	-168(%rbp), %rax
	addq	$16, %rax
	pushq	%rax
	movq	$14, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	movl	$0, %eax
	call	type_make
	addq	$8, %rsp
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
.L1257:
.L1255:
	movq	-168(%rbp), %rax
	jmp	.Lepi_405
.L1236:
	leaq	g_cur(%rip), %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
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
	je	.L1259
	movq	$0, %rax
	movq	%rax, -176(%rbp)
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, -184(%rbp)
	leaq	g_cur(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	tok_text
	addq	$8, %rsp
	addq	$8, %rsp
	pushq	%rax
	leaq	g_cur(%rip), %rax
	addq	$24, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	leaq	-176(%rbp), %rax
	pushq	%rax
	leaq	-184(%rbp), %rax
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
	je	.L1261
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
	leaq	.LC139(%rip), %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	diag_error
	addq	$8, %rsp
	addq	$24, %rsp
.L1261:
	leaq	g_cur(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	tok_text
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, -192(%rbp)
	movq	$6, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -200(%rbp)
	movzbl	-184(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1263
	leaq	-200(%rbp), %rax
	pushq	%rax
	movq	$0, %rax
	movq	%rax, %rcx
	pushq	%rcx
	movq	-192(%rbp), %rax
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
	testq	%rax, %rax
	je	.L1264
	movq	$7, %rax
	jmp	.L1265
.L1264:
	movq	$1, %rax
	movq	%rax, %rcx
	pushq	%rcx
	movq	-192(%rbp), %rax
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
	testq	%rax, %rax
	je	.L1266
	movq	$4, %rax
	jmp	.L1267
.L1266:
	movq	$9, %rax
.L1267:
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
.L1265:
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
.L1263:
	movq	-176(%rbp), %rax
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
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	mk_char
	addq	$8, %rsp
	addq	$24, %rsp
	movq	%rax, -208(%rbp)
	movq	-208(%rbp), %rax
	addq	$16, %rax
	pushq	%rax
	movslq	-200(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	movl	$0, %eax
	call	type_make
	addq	$8, %rsp
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movl	$0, %eax
	call	next_token
	addq	$0, %rsp
	movq	-208(%rbp), %rax
	jmp	.Lepi_405
.L1259:
	leaq	g_cur(%rip), %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$5, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1269
	leaq	g_cur(%rip), %rax
	addq	$4, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -216(%rbp)
	leaq	g_cur(%rip), %rax
	addq	$8, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -224(%rbp)
	leaq	g_lx(%rip), %rax
	movq	0(%rax), %rdx
	movq	%rdx, -248(%rbp)
	movq	8(%rax), %rdx
	movq	%rdx, -240(%rbp)
	movq	16(%rax), %rdx
	movq	%rdx, -232(%rbp)
	leaq	g_cur(%rip), %rax
	movq	0(%rax), %rdx
	movq	%rdx, -792(%rbp)
	movq	8(%rax), %rdx
	movq	%rdx, -784(%rbp)
	movq	16(%rax), %rdx
	movq	%rdx, -776(%rbp)
	movq	24(%rax), %rdx
	movq	%rdx, -768(%rbp)
	movq	32(%rax), %rdx
	movq	%rdx, -760(%rbp)
	movq	40(%rax), %rdx
	movq	%rdx, -752(%rbp)
	movq	48(%rax), %rdx
	movq	%rdx, -744(%rbp)
	movq	56(%rax), %rdx
	movq	%rdx, -736(%rbp)
	movq	64(%rax), %rdx
	movq	%rdx, -728(%rbp)
	movq	72(%rax), %rdx
	movq	%rdx, -720(%rbp)
	movq	80(%rax), %rdx
	movq	%rdx, -712(%rbp)
	movq	88(%rax), %rdx
	movq	%rdx, -704(%rbp)
	movq	96(%rax), %rdx
	movq	%rdx, -696(%rbp)
	movq	104(%rax), %rdx
	movq	%rdx, -688(%rbp)
	movq	112(%rax), %rdx
	movq	%rdx, -680(%rbp)
	movq	120(%rax), %rdx
	movq	%rdx, -672(%rbp)
	movq	128(%rax), %rdx
	movq	%rdx, -664(%rbp)
	movq	136(%rax), %rdx
	movq	%rdx, -656(%rbp)
	movq	144(%rax), %rdx
	movq	%rdx, -648(%rbp)
	movq	152(%rax), %rdx
	movq	%rdx, -640(%rbp)
	movq	160(%rax), %rdx
	movq	%rdx, -632(%rbp)
	movq	168(%rax), %rdx
	movq	%rdx, -624(%rbp)
	movq	176(%rax), %rdx
	movq	%rdx, -616(%rbp)
	movq	184(%rax), %rdx
	movq	%rdx, -608(%rbp)
	movq	192(%rax), %rdx
	movq	%rdx, -600(%rbp)
	movq	200(%rax), %rdx
	movq	%rdx, -592(%rbp)
	movq	208(%rax), %rdx
	movq	%rdx, -584(%rbp)
	movq	216(%rax), %rdx
	movq	%rdx, -576(%rbp)
	movq	224(%rax), %rdx
	movq	%rdx, -568(%rbp)
	movq	232(%rax), %rdx
	movq	%rdx, -560(%rbp)
	movq	240(%rax), %rdx
	movq	%rdx, -552(%rbp)
	movq	248(%rax), %rdx
	movq	%rdx, -544(%rbp)
	movq	256(%rax), %rdx
	movq	%rdx, -536(%rbp)
	movq	264(%rax), %rdx
	movq	%rdx, -528(%rbp)
	movq	272(%rax), %rdx
	movq	%rdx, -520(%rbp)
	movq	280(%rax), %rdx
	movq	%rdx, -512(%rbp)
	movq	288(%rax), %rdx
	movq	%rdx, -504(%rbp)
	movq	296(%rax), %rdx
	movq	%rdx, -496(%rbp)
	movq	304(%rax), %rdx
	movq	%rdx, -488(%rbp)
	movq	312(%rax), %rdx
	movq	%rdx, -480(%rbp)
	movq	320(%rax), %rdx
	movq	%rdx, -472(%rbp)
	movq	328(%rax), %rdx
	movq	%rdx, -464(%rbp)
	movq	336(%rax), %rdx
	movq	%rdx, -456(%rbp)
	movq	344(%rax), %rdx
	movq	%rdx, -448(%rbp)
	movq	352(%rax), %rdx
	movq	%rdx, -440(%rbp)
	movq	360(%rax), %rdx
	movq	%rdx, -432(%rbp)
	movq	368(%rax), %rdx
	movq	%rdx, -424(%rbp)
	movq	376(%rax), %rdx
	movq	%rdx, -416(%rbp)
	movq	384(%rax), %rdx
	movq	%rdx, -408(%rbp)
	movq	392(%rax), %rdx
	movq	%rdx, -400(%rbp)
	movq	400(%rax), %rdx
	movq	%rdx, -392(%rbp)
	movq	408(%rax), %rdx
	movq	%rdx, -384(%rbp)
	movq	416(%rax), %rdx
	movq	%rdx, -376(%rbp)
	movq	424(%rax), %rdx
	movq	%rdx, -368(%rbp)
	movq	432(%rax), %rdx
	movq	%rdx, -360(%rbp)
	movq	440(%rax), %rdx
	movq	%rdx, -352(%rbp)
	movq	448(%rax), %rdx
	movq	%rdx, -344(%rbp)
	movq	456(%rax), %rdx
	movq	%rdx, -336(%rbp)
	movq	464(%rax), %rdx
	movq	%rdx, -328(%rbp)
	movq	472(%rax), %rdx
	movq	%rdx, -320(%rbp)
	movq	480(%rax), %rdx
	movq	%rdx, -312(%rbp)
	movq	488(%rax), %rdx
	movq	%rdx, -304(%rbp)
	movq	496(%rax), %rdx
	movq	%rdx, -296(%rbp)
	movq	504(%rax), %rdx
	movq	%rdx, -288(%rbp)
	movq	512(%rax), %rdx
	movq	%rdx, -280(%rbp)
	movq	520(%rax), %rdx
	movq	%rdx, -272(%rbp)
	movq	528(%rax), %rdx
	movq	%rdx, -264(%rbp)
	movq	536(%rax), %rdx
	movq	%rdx, -256(%rbp)
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -800(%rbp)
.L1270:
	leaq	g_cur(%rip), %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$5, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1271
	leaq	g_cur(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	tok_text
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, -808(%rbp)
	movq	-808(%rbp), %rax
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
	je	.L1272
	movq	$0, %rax
	jmp	.L1273
.L1272:
	movq	-808(%rbp), %rax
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
	je	.L1276
	movq	$1, %rax
	movq	%rax, %rcx
	pushq	%rcx
	movq	-808(%rbp), %rax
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
.L1276:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1274
	movq	$56, %rax
	jmp	.L1275
.L1274:
	movq	-808(%rbp), %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
.L1275:
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
.L1273:
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -816(%rbp)
	movslq	-816(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1278
	movslq	-800(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1281
	movslq	-800(%rbp), %rax
	pushq	%rax
	movslq	-816(%rbp), %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L1281:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1279
	leaq	g_cur(%rip), %rax
	addq	$4, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	leaq	g_cur(%rip), %rax
	addq	$8, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	leaq	.LC140(%rip), %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	diag_error
	addq	$8, %rsp
	addq	$24, %rsp
	jmp	.L1280
.L1279:
	leaq	-800(%rbp), %rax
	pushq	%rax
	movslq	-816(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
.L1280:
.L1278:
	movl	$0, %eax
	call	next_token
	addq	$0, %rsp
	jmp	.L1270
.L1271:
	leaq	g_lx(%rip), %rax
	pushq	%rax
	leaq	-248(%rbp), %rax
	movq	%rax, %rsi
	popq	%rax
	movq	0(%rsi), %rdx
	movq	%rdx, 0(%rax)
	movq	8(%rsi), %rdx
	movq	%rdx, 8(%rax)
	movq	16(%rsi), %rdx
	movq	%rdx, 16(%rax)
	leaq	g_cur(%rip), %rax
	pushq	%rax
	leaq	-792(%rbp), %rax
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
	movq	72(%rsi), %rdx
	movq	%rdx, 72(%rax)
	movq	80(%rsi), %rdx
	movq	%rdx, 80(%rax)
	movq	88(%rsi), %rdx
	movq	%rdx, 88(%rax)
	movq	96(%rsi), %rdx
	movq	%rdx, 96(%rax)
	movq	104(%rsi), %rdx
	movq	%rdx, 104(%rax)
	movq	112(%rsi), %rdx
	movq	%rdx, 112(%rax)
	movq	120(%rsi), %rdx
	movq	%rdx, 120(%rax)
	movq	128(%rsi), %rdx
	movq	%rdx, 128(%rax)
	movq	136(%rsi), %rdx
	movq	%rdx, 136(%rax)
	movq	144(%rsi), %rdx
	movq	%rdx, 144(%rax)
	movq	152(%rsi), %rdx
	movq	%rdx, 152(%rax)
	movq	160(%rsi), %rdx
	movq	%rdx, 160(%rax)
	movq	168(%rsi), %rdx
	movq	%rdx, 168(%rax)
	movq	176(%rsi), %rdx
	movq	%rdx, 176(%rax)
	movq	184(%rsi), %rdx
	movq	%rdx, 184(%rax)
	movq	192(%rsi), %rdx
	movq	%rdx, 192(%rax)
	movq	200(%rsi), %rdx
	movq	%rdx, 200(%rax)
	movq	208(%rsi), %rdx
	movq	%rdx, 208(%rax)
	movq	216(%rsi), %rdx
	movq	%rdx, 216(%rax)
	movq	224(%rsi), %rdx
	movq	%rdx, 224(%rax)
	movq	232(%rsi), %rdx
	movq	%rdx, 232(%rax)
	movq	240(%rsi), %rdx
	movq	%rdx, 240(%rax)
	movq	248(%rsi), %rdx
	movq	%rdx, 248(%rax)
	movq	256(%rsi), %rdx
	movq	%rdx, 256(%rax)
	movq	264(%rsi), %rdx
	movq	%rdx, 264(%rax)
	movq	272(%rsi), %rdx
	movq	%rdx, 272(%rax)
	movq	280(%rsi), %rdx
	movq	%rdx, 280(%rax)
	movq	288(%rsi), %rdx
	movq	%rdx, 288(%rax)
	movq	296(%rsi), %rdx
	movq	%rdx, 296(%rax)
	movq	304(%rsi), %rdx
	movq	%rdx, 304(%rax)
	movq	312(%rsi), %rdx
	movq	%rdx, 312(%rax)
	movq	320(%rsi), %rdx
	movq	%rdx, 320(%rax)
	movq	328(%rsi), %rdx
	movq	%rdx, 328(%rax)
	movq	336(%rsi), %rdx
	movq	%rdx, 336(%rax)
	movq	344(%rsi), %rdx
	movq	%rdx, 344(%rax)
	movq	352(%rsi), %rdx
	movq	%rdx, 352(%rax)
	movq	360(%rsi), %rdx
	movq	%rdx, 360(%rax)
	movq	368(%rsi), %rdx
	movq	%rdx, 368(%rax)
	movq	376(%rsi), %rdx
	movq	%rdx, 376(%rax)
	movq	384(%rsi), %rdx
	movq	%rdx, 384(%rax)
	movq	392(%rsi), %rdx
	movq	%rdx, 392(%rax)
	movq	400(%rsi), %rdx
	movq	%rdx, 400(%rax)
	movq	408(%rsi), %rdx
	movq	%rdx, 408(%rax)
	movq	416(%rsi), %rdx
	movq	%rdx, 416(%rax)
	movq	424(%rsi), %rdx
	movq	%rdx, 424(%rax)
	movq	432(%rsi), %rdx
	movq	%rdx, 432(%rax)
	movq	440(%rsi), %rdx
	movq	%rdx, 440(%rax)
	movq	448(%rsi), %rdx
	movq	%rdx, 448(%rax)
	movq	456(%rsi), %rdx
	movq	%rdx, 456(%rax)
	movq	464(%rsi), %rdx
	movq	%rdx, 464(%rax)
	movq	472(%rsi), %rdx
	movq	%rdx, 472(%rax)
	movq	480(%rsi), %rdx
	movq	%rdx, 480(%rax)
	movq	488(%rsi), %rdx
	movq	%rdx, 488(%rax)
	movq	496(%rsi), %rdx
	movq	%rdx, 496(%rax)
	movq	504(%rsi), %rdx
	movq	%rdx, 504(%rax)
	movq	512(%rsi), %rdx
	movq	%rdx, 512(%rax)
	movq	520(%rsi), %rdx
	movq	%rdx, 520(%rax)
	movq	528(%rsi), %rdx
	movq	%rdx, 528(%rax)
	movq	536(%rsi), %rdx
	movq	%rdx, 536(%rax)
	movslq	-800(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1284
	movslq	-800(%rbp), %rax
	pushq	%rax
	movq	$56, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L1284:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1283
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -824(%rbp)
	movq	$0, %rax
	movq	%rax, -832(%rbp)
.L1285:
	leaq	g_cur(%rip), %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$5, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1286
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -840(%rbp)
	leaq	g_cur(%rip), %rax
	pushq	%rax
	movslq	-800(%rbp), %rax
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
	pushq	%rax
	leaq	-840(%rbp), %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	decode_wstring_token
	addq	$8, %rsp
	addq	$24, %rsp
	movq	%rax, -848(%rbp)
	leaq	-832(%rbp), %rax
	pushq	%rax
	movq	-832(%rbp), %rax
	pushq	%rax
	movq	$4, %rax
	pushq	%rax
	movslq	-824(%rbp), %rax
	pushq	%rax
	movslq	-840(%rbp), %rax
	movq	%rax, %rcx
	popq	%rax
	addq	%rcx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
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
	movq	-832(%rbp), %rax
	pushq	%rax
	movslq	-824(%rbp), %rax
	movq	%rax, %rcx
	popq	%rax
	imulq	$4, %rcx, %rcx
	addq	%rcx, %rax
	pushq	%rax
	movq	-848(%rbp), %rax
	pushq	%rax
	movq	$4, %rax
	pushq	%rax
	movslq	-840(%rbp), %rax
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
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	memcpy
	addq	$8, %rsp
	addq	$24, %rsp
	leaq	-824(%rbp), %rax
	pushq	%rax
	movslq	(%rax), %rdx
	pushq	%rdx
	movslq	-840(%rbp), %rax
	movq	%rax, %rcx
	popq	%rax
	addq	%rcx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%rdx, %rax
	movq	-848(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	free
	addq	$8, %rsp
	addq	$8, %rsp
	movl	$0, %eax
	call	next_token
	addq	$0, %rsp
	jmp	.L1285
.L1286:
	movq	$1, %rax
	pushq	%rax
	movq	$96, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	xcalloc
	addq	$16, %rsp
	movq	%rax, -856(%rbp)
	movq	-856(%rbp), %rax
	pushq	%rax
	movq	$25, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	movq	-856(%rbp), %rax
	addq	$4, %rax
	pushq	%rax
	movslq	-216(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	movq	-856(%rbp), %rax
	addq	$8, %rax
	pushq	%rax
	movslq	-224(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	movq	-856(%rbp), %rax
	addq	$56, %rax
	pushq	%rax
	movq	-832(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	-856(%rbp), %rax
	addq	$56, %rax
	addq	$8, %rax
	pushq	%rax
	movslq	-824(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	movslq	-800(%rbp), %rax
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
	je	.L1287
	movq	$9, %rax
	jmp	.L1288
.L1287:
	movslq	-800(%rbp), %rax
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
	testq	%rax, %rax
	je	.L1289
	movq	$7, %rax
	jmp	.L1290
.L1289:
	movq	$6, %rax
.L1290:
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
.L1288:
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -864(%rbp)
	movq	-856(%rbp), %rax
	addq	$16, %rax
	pushq	%rax
	movq	$20, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	movl	$0, %eax
	call	type_make
	addq	$8, %rsp
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	-856(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	addq	$16, %rax
	pushq	%rax
	movslq	-864(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	movl	$0, %eax
	call	type_make
	addq	$8, %rsp
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	-856(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	addq	$32, %rax
	pushq	%rax
	movslq	-824(%rbp), %rax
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
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	movq	-856(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	addq	$4, %rax
	pushq	%rax
	movq	-856(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	movl	$0, %eax
	call	field_size
	addq	$8, %rsp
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
	movq	-856(%rbp), %rax
	jmp	.Lepi_405
.L1283:
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -872(%rbp)
	movq	$0, %rax
	movq	%rax, -880(%rbp)
.L1291:
	leaq	g_cur(%rip), %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$5, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1292
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -888(%rbp)
	leaq	g_cur(%rip), %rax
	pushq	%rax
	leaq	-888(%rbp), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	decode_string_token
	addq	$16, %rsp
	movq	%rax, -896(%rbp)
	leaq	-880(%rbp), %rax
	pushq	%rax
	movq	-880(%rbp), %rax
	pushq	%rax
	movslq	-872(%rbp), %rax
	pushq	%rax
	movslq	-888(%rbp), %rax
	movq	%rax, %rcx
	popq	%rax
	addq	%rcx, %rax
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
	call	xrealloc
	addq	$8, %rsp
	addq	$16, %rsp
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	-880(%rbp), %rax
	pushq	%rax
	movslq	-872(%rbp), %rax
	movq	%rax, %rcx
	popq	%rax
	addq	%rcx, %rax
	pushq	%rax
	movq	-896(%rbp), %rax
	pushq	%rax
	movslq	-888(%rbp), %rax
	pushq	%rax
	movq	$1, %rax
	movq	%rax, %rcx
	popq	%rax
	addq	%rcx, %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	memcpy
	addq	$8, %rsp
	addq	$24, %rsp
	leaq	-872(%rbp), %rax
	pushq	%rax
	movslq	(%rax), %rdx
	pushq	%rdx
	movslq	-888(%rbp), %rax
	movq	%rax, %rcx
	popq	%rax
	addq	%rcx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%rdx, %rax
	movq	-896(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	free
	addq	$8, %rsp
	addq	$8, %rsp
	movl	$0, %eax
	call	next_token
	addq	$0, %rsp
	jmp	.L1291
.L1292:
	movq	-880(%rbp), %rax
	pushq	%rax
	movslq	-872(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movslq	-216(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movslq	-224(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	24(%rsp), %rdi
	movq	16(%rsp), %rsi
	movq	8(%rsp), %rdx
	movq	0(%rsp), %rcx
	movl	$0, %eax
	call	mk_str
	addq	$32, %rsp
	movq	%rax, -904(%rbp)
	movslq	-800(%rbp), %rax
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
	testq	%rax, %rax
	je	.L1294
	movq	-904(%rbp), %rax
	addq	$16, %rax
	pushq	%rax
	movq	$20, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	movl	$0, %eax
	call	type_make
	addq	$8, %rsp
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	-904(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	addq	$16, %rax
	pushq	%rax
	movq	$4, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	movl	$0, %eax
	call	type_make
	addq	$8, %rsp
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	-904(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	addq	$32, %rax
	pushq	%rax
	movslq	-872(%rbp), %rax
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
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	movq	-904(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	addq	$4, %rax
	pushq	%rax
	movslq	-872(%rbp), %rax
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
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
.L1294:
	movq	-904(%rbp), %rax
	jmp	.Lepi_405
.L1269:
	leaq	.LC141(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	check_kw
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
	je	.L1296
	movl	$0, %eax
	call	next_token
	addq	$0, %rsp
	leaq	.LC6(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	expect_punct
	addq	$8, %rsp
	addq	$8, %rsp
	movl	$0, %eax
	call	parse_assignment
	addq	$0, %rsp
	movq	%rax, -912(%rbp)
	leaq	.LC36(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	accept_punct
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
	je	.L1298
	movl	$0, %eax
	call	parse_assignment
	addq	$0, %rsp
	movq	%rax, -920(%rbp)
	movq	-920(%rbp), %rax
.L1298:
	leaq	.LC7(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	expect_punct
	addq	$8, %rsp
	addq	$8, %rsp
	movq	-912(%rbp), %rax
	jmp	.Lepi_405
.L1296:
	leaq	.LC142(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	check_kw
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
	je	.L1300
	movl	$0, %eax
	call	next_token
	addq	$0, %rsp
	leaq	.LC6(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	expect_punct
	addq	$8, %rsp
	addq	$8, %rsp
	movl	$0, %eax
	call	parse_assignment
	addq	$0, %rsp
	movq	%rax, -928(%rbp)
	leaq	.LC7(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	expect_punct
	addq	$8, %rsp
	addq	$8, %rsp
	movq	$0, %rax
	movq	%rax, -936(%rbp)
	movq	-928(%rbp), %rax
	pushq	%rax
	leaq	-936(%rbp), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	eval_const_int
	addq	$16, %rsp
	movq	%rax, %rdx
	testq	%rdx, %rdx
	setne	%dl
	movzbq	%dl, %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, -944(%rbp)
	movzbl	-944(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1301
	movq	$1, %rax
	jmp	.L1302
.L1301:
	movq	$0, %rax
.L1302:
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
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
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	mk_int
	addq	$8, %rsp
	addq	$24, %rsp
	jmp	.Lepi_405
.L1300:
	leaq	.LC143(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	check_kw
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
	je	.L1304
	movl	$0, %eax
	call	next_token
	addq	$0, %rsp
	leaq	.LC6(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	expect_punct
	addq	$8, %rsp
	addq	$8, %rsp
	movl	$0, %eax
	call	parse_type_name
	addq	$0, %rsp
	movq	%rax, -952(%rbp)
	leaq	.LC36(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	expect_punct
	addq	$8, %rsp
	addq	$8, %rsp
	movl	$0, %eax
	call	parse_type_name
	addq	$0, %rsp
	movq	%rax, -960(%rbp)
	leaq	.LC7(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	expect_punct
	addq	$8, %rsp
	addq	$8, %rsp
	movq	-952(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1306
	movq	-960(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L1306:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1305
	movq	-952(%rbp), %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-960(%rbp), %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L1305:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, -968(%rbp)
	movzbl	-968(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1309
	movq	-952(%rbp), %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$19, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L1309:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1308
	leaq	-968(%rbp), %rax
	pushq	%rax
	movq	-952(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1311
	movq	-960(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L1311:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1310
	movq	-952(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-960(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L1310:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, %rdx
	popq	%rax
	movb	%dl, (%rax)
	movq	%rdx, %rax
.L1308:
	movzbl	-968(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1314
	movq	-952(%rbp), %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$21, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L1315
	movq	-952(%rbp), %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$22, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L1315:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L1314:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1313
	leaq	-968(%rbp), %rax
	pushq	%rax
	movq	-952(%rbp), %rax
	addq	$40, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-960(%rbp), %rax
	addq	$40, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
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
.L1313:
	movzbl	-968(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1316
	movq	$1, %rax
	jmp	.L1317
.L1316:
	movq	$0, %rax
.L1317:
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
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
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	mk_int
	addq	$8, %rsp
	addq	$24, %rsp
	jmp	.Lepi_405
.L1304:
	leaq	.LC144(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	check_kw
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
	je	.L1319
	movl	$0, %eax
	call	next_token
	addq	$0, %rsp
	leaq	.LC6(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	expect_punct
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	.LC7(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	expect_punct
	addq	$8, %rsp
	addq	$8, %rsp
	movq	$0, %rax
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
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	mk_int
	addq	$8, %rsp
	addq	$24, %rsp
	jmp	.Lepi_405
.L1319:
	leaq	.LC145(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	accept_kw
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
	je	.L1321
	leaq	.LC6(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	expect_punct
	addq	$8, %rsp
	addq	$8, %rsp
	movl	$0, %eax
	call	parse_assignment
	addq	$0, %rsp
	movq	%rax, -976(%rbp)
	leaq	.LC7(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	expect_punct
	addq	$8, %rsp
	addq	$8, %rsp
	movq	$1, %rax
	pushq	%rax
	movq	$96, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	xcalloc
	addq	$16, %rsp
	movq	%rax, -984(%rbp)
	movq	-984(%rbp), %rax
	pushq	%rax
	movq	$28, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	movq	-984(%rbp), %rax
	addq	$4, %rax
	pushq	%rax
	movslq	-8(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	movq	-984(%rbp), %rax
	addq	$8, %rax
	pushq	%rax
	movslq	-16(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	movq	-984(%rbp), %rax
	addq	$56, %rax
	pushq	%rax
	movq	-976(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	-984(%rbp), %rax
	jmp	.Lepi_405
.L1321:
	leaq	.LC146(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	check_kw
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
	jne	.L1324
	leaq	.LC147(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	check_kw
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
.L1324:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1323
	leaq	.LC147(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	check_kw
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
	movq	%rax, -992(%rbp)
	movl	$0, %eax
	call	next_token
	addq	$0, %rsp
	leaq	.LC6(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	expect_punct
	addq	$8, %rsp
	addq	$8, %rsp
	movl	$0, %eax
	call	parse_assignment
	addq	$0, %rsp
	movq	%rax, -1000(%rbp)
	leaq	.LC7(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	expect_punct
	addq	$8, %rsp
	addq	$8, %rsp
	movq	$1, %rax
	pushq	%rax
	movq	$96, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	xcalloc
	addq	$16, %rsp
	movq	%rax, -1008(%rbp)
	movq	-1008(%rbp), %rax
	pushq	%rax
	movq	$27, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	movq	-1008(%rbp), %rax
	addq	$4, %rax
	pushq	%rax
	movslq	-8(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	movq	-1008(%rbp), %rax
	addq	$8, %rax
	pushq	%rax
	movslq	-16(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	movq	-1008(%rbp), %rax
	addq	$56, %rax
	pushq	%rax
	movq	-1000(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	-1008(%rbp), %rax
	addq	$56, %rax
	addq	$8, %rax
	pushq	%rax
	movzbl	-992(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, %rdx
	popq	%rax
	movb	%dl, (%rax)
	movq	%rdx, %rax
	movq	-1008(%rbp), %rax
	jmp	.Lepi_405
.L1323:
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -1016(%rbp)
	leaq	.LC148(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	check_kw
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
	jne	.L1327
	leaq	.LC149(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	check_kw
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
.L1327:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1325
	leaq	-1016(%rbp), %rax
	pushq	%rax
	movq	$11, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	jmp	.L1326
.L1325:
	leaq	.LC150(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	check_kw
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
	jne	.L1330
	leaq	.LC151(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	check_kw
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
.L1330:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1328
	leaq	-1016(%rbp), %rax
	pushq	%rax
	movq	$12, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	jmp	.L1329
.L1328:
	leaq	.LC152(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	check_kw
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
	je	.L1331
	leaq	-1016(%rbp), %rax
	pushq	%rax
	movq	$24, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	jmp	.L1332
.L1331:
	leaq	.LC153(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	check_kw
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
	je	.L1333
	leaq	-1016(%rbp), %rax
	pushq	%rax
	movq	$25, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	jmp	.L1334
.L1333:
	leaq	.LC154(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	check_kw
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
	je	.L1336
	leaq	-1016(%rbp), %rax
	pushq	%rax
	movq	$26, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
.L1336:
.L1334:
.L1332:
.L1329:
.L1326:
	movslq	-1016(%rbp), %rax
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
	jne	.L1340
	leaq	.LC155(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	check_kw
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
.L1340:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L1339
	leaq	.LC156(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	check_kw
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
.L1339:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1338
	leaq	.LC155(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	check_kw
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
	movq	%rax, -1024(%rbp)
	movzbl	-1024(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L1341
	leaq	.LC156(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	check_kw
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
.L1341:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, -1032(%rbp)
	leaq	g_cur(%rip), %rax
	addq	$4, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -1040(%rbp)
	leaq	g_cur(%rip), %rax
	addq	$8, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -1048(%rbp)
	movl	$0, %eax
	call	next_token
	addq	$0, %rsp
	leaq	.LC6(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	expect_punct
	addq	$8, %rsp
	addq	$8, %rsp
	movl	$0, %eax
	call	parse_assignment
	addq	$0, %rsp
	movq	%rax, -1056(%rbp)
	leaq	.LC36(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	expect_punct
	addq	$8, %rsp
	addq	$8, %rsp
	movzbl	-1024(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1342
	movl	$0, %eax
	call	parse_assignment
	addq	$0, %rsp
	jmp	.L1343
.L1342:
	movq	$0, %rax
.L1343:
	movq	%rax, -1064(%rbp)
	movzbl	-1024(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1345
	leaq	.LC36(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	expect_punct
	addq	$8, %rsp
	addq	$8, %rsp
.L1345:
	movl	$0, %eax
	call	parse_assignment
	addq	$0, %rsp
	movq	%rax, -1072(%rbp)
	leaq	.LC7(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	expect_punct
	addq	$8, %rsp
	addq	$8, %rsp
	movq	$1, %rax
	pushq	%rax
	movq	$96, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	xcalloc
	addq	$16, %rsp
	movq	%rax, -1080(%rbp)
	movq	-1080(%rbp), %rax
	pushq	%rax
	movq	$26, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	movq	-1080(%rbp), %rax
	addq	$4, %rax
	pushq	%rax
	movslq	-1040(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	movq	-1080(%rbp), %rax
	addq	$8, %rax
	pushq	%rax
	movslq	-1048(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	movq	-1080(%rbp), %rax
	addq	$56, %rax
	pushq	%rax
	movq	-1056(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	-1080(%rbp), %rax
	addq	$56, %rax
	addq	$8, %rax
	pushq	%rax
	movq	-1072(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	-1080(%rbp), %rax
	addq	$56, %rax
	addq	$16, %rax
	pushq	%rax
	movq	-1064(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	-1080(%rbp), %rax
	addq	$56, %rax
	addq	$24, %rax
	pushq	%rax
	movslq	-1016(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	movq	-1080(%rbp), %rax
	addq	$56, %rax
	addq	$28, %rax
	pushq	%rax
	movzbl	-1032(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, %rdx
	popq	%rax
	movb	%dl, (%rax)
	movq	%rdx, %rax
	movq	-1080(%rbp), %rax
	jmp	.Lepi_405
.L1338:
	leaq	.LC157(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	check_kw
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
	je	.L1347
	movl	$0, %eax
	call	next_token
	addq	$0, %rsp
	leaq	.LC6(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	expect_punct
	addq	$8, %rsp
	addq	$8, %rsp
	movl	$0, %eax
	call	parse_assignment
	addq	$0, %rsp
	movq	%rax, -1088(%rbp)
	leaq	.LC7(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	expect_punct
	addq	$8, %rsp
	addq	$8, %rsp
	movq	$1, %rax
	pushq	%rax
	movq	$96, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	xcalloc
	addq	$16, %rsp
	movq	%rax, -1096(%rbp)
	movq	-1096(%rbp), %rax
	pushq	%rax
	movq	$20, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	movq	-1096(%rbp), %rax
	addq	$4, %rax
	pushq	%rax
	movslq	-8(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	movq	-1096(%rbp), %rax
	addq	$8, %rax
	pushq	%rax
	movslq	-16(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	movq	-1096(%rbp), %rax
	addq	$56, %rax
	pushq	%rax
	movq	-1088(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	-1096(%rbp), %rax
	jmp	.Lepi_405
.L1347:
	leaq	.LC158(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	check_kw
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
	je	.L1349
	movl	$0, %eax
	call	next_token
	addq	$0, %rsp
	leaq	.LC6(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	expect_punct
	addq	$8, %rsp
	addq	$8, %rsp
	movl	$0, %eax
	call	parse_assignment
	addq	$0, %rsp
	movq	%rax, -1104(%rbp)
	leaq	.LC36(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	expect_punct
	addq	$8, %rsp
	addq	$8, %rsp
	movl	$0, %eax
	call	parse_type_name
	addq	$0, %rsp
	movq	%rax, -1112(%rbp)
	leaq	.LC7(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	expect_punct
	addq	$8, %rsp
	addq	$8, %rsp
	movq	$1, %rax
	pushq	%rax
	movq	$96, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	xcalloc
	addq	$16, %rsp
	movq	%rax, -1120(%rbp)
	movq	-1120(%rbp), %rax
	pushq	%rax
	movq	$21, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	movq	-1120(%rbp), %rax
	addq	$4, %rax
	pushq	%rax
	movslq	-8(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	movq	-1120(%rbp), %rax
	addq	$8, %rax
	pushq	%rax
	movslq	-16(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	movq	-1120(%rbp), %rax
	addq	$56, %rax
	pushq	%rax
	movq	-1104(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	-1120(%rbp), %rax
	addq	$24, %rax
	pushq	%rax
	movq	-1112(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	-1120(%rbp), %rax
	jmp	.Lepi_405
.L1349:
	leaq	.LC159(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	check_kw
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
	jne	.L1352
	leaq	.LC160(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	check_kw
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
.L1352:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1351
	movl	$0, %eax
	call	next_token
	addq	$0, %rsp
	leaq	.LC6(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	expect_punct
	addq	$8, %rsp
	addq	$8, %rsp
	movl	$0, %eax
	call	parse_type_name
	addq	$0, %rsp
	movq	%rax, -1128(%rbp)
	leaq	.LC36(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	expect_punct
	addq	$8, %rsp
	addq	$8, %rsp
	movq	$0, %rax
	movq	%rax, -1136(%rbp)
	movq	-1128(%rbp), %rax
	movq	%rax, -1144(%rbp)
.L1353:
	leaq	g_cur(%rip), %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$1, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1357
	jmp	.L1354
.L1357:
	leaq	g_cur(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	tok_text
	addq	$8, %rsp
	addq	$8, %rsp
	pushq	%rax
	leaq	g_cur(%rip), %rax
	addq	$24, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	strndup
	addq	$16, %rsp
	movq	%rax, -1152(%rbp)
	movl	$0, %eax
	call	next_token
	addq	$0, %rsp
	movq	-1144(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1360
	movq	-1144(%rbp), %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$21, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L1361
	movq	-1144(%rbp), %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$22, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L1361:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L1360:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1359
	movq	-1144(%rbp), %rax
	addq	$40, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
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
	jne	.L1364
	movq	-1144(%rbp), %rax
	addq	$40, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	leaq	g_program(%rip), %rax
	addq	$56, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setge	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L1364:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1363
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
	leaq	.LC161(%rip), %rax
	pushq	%rax
	movq	-1144(%rbp), %rax
	addq	$44, %rax
	pushq	%rax
	movq	24(%rsp), %rdi
	movq	16(%rsp), %rsi
	movq	8(%rsp), %rdx
	movq	0(%rsp), %rcx
	movl	$0, %eax
	call	diag_error
	addq	$32, %rsp
	jmp	.L1354
.L1363:
	movq	$0, %rax
	movq	%rax, -1160(%rbp)
	movq	-1144(%rbp), %rax
	pushq	%rax
	movq	-1152(%rbp), %rax
	pushq	%rax
	leaq	-1136(%rbp), %rax
	pushq	%rax
	leaq	-1160(%rbp), %rax
	pushq	%rax
	movq	24(%rsp), %rdi
	movq	16(%rsp), %rsi
	movq	8(%rsp), %rdx
	movq	0(%rsp), %rcx
	movl	$0, %eax
	call	offsetof_member
	addq	$32, %rsp
	movq	%rax, %rdx
	testq	%rdx, %rdx
	setne	%dl
	movzbq	%dl, %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1365
	leaq	-1144(%rbp), %rax
	pushq	%rax
	movq	-1160(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	jmp	.L1366
.L1365:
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
	leaq	.LC162(%rip), %rax
	pushq	%rax
	movq	-1152(%rbp), %rax
	pushq	%rax
	movq	24(%rsp), %rdi
	movq	16(%rsp), %rsi
	movq	8(%rsp), %rdx
	movq	0(%rsp), %rcx
	movl	$0, %eax
	call	diag_error
	addq	$32, %rsp
	jmp	.L1354
.L1366:
.L1359:
.L1367:
	leaq	.LC31(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	accept_punct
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
	je	.L1368
	movl	$0, %eax
	call	parse_ternary
	addq	$0, %rsp
	movq	%rax, -1168(%rbp)
	movq	$0, %rax
	movq	%rax, -1176(%rbp)
	movq	-1168(%rbp), %rax
	pushq	%rax
	leaq	-1176(%rbp), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	eval_const_int
	addq	$16, %rsp
	movq	%rax, %rdx
	testq	%rdx, %rdx
	setne	%dl
	movzbq	%dl, %rdx
	movq	%rdx, %rax
	leaq	.LC32(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	expect_punct
	addq	$8, %rsp
	addq	$8, %rsp
	movq	-1144(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1371
	movq	-1144(%rbp), %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$20, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L1371:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1369
	leaq	-1136(%rbp), %rax
	pushq	%rax
	movq	(%rax), %rdx
	pushq	%rdx
	movq	-1176(%rbp), %rax
	pushq	%rax
	movq	-1144(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	movl	$0, %eax
	call	field_size
	addq	$8, %rsp
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rcx
	popq	%rax
	imulq	%rcx, %rax
	movq	%rax, %rcx
	popq	%rax
	addq	%rcx, %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	leaq	-1144(%rbp), %rax
	pushq	%rax
	movq	-1144(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	jmp	.L1370
.L1369:
	movq	-1144(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1374
	movq	-1144(%rbp), %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$19, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L1374:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1373
	leaq	-1136(%rbp), %rax
	pushq	%rax
	movq	(%rax), %rdx
	pushq	%rdx
	movq	-1176(%rbp), %rax
	pushq	%rax
	movq	-1144(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	movl	$0, %eax
	call	field_size
	addq	$8, %rsp
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rcx
	popq	%rax
	imulq	%rcx, %rax
	movq	%rax, %rcx
	popq	%rax
	addq	%rcx, %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	leaq	-1144(%rbp), %rax
	pushq	%rax
	movq	-1144(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
.L1373:
.L1370:
	jmp	.L1367
.L1368:
	leaq	.LC96(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	accept_punct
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
	je	.L1376
	jmp	.L1354
.L1376:
.L1355:
	jmp	.L1353
.L1354:
	leaq	.LC7(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	expect_punct
	addq	$8, %rsp
	addq	$8, %rsp
	movq	-1136(%rbp), %rax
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
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	mk_int
	addq	$8, %rsp
	addq	$24, %rsp
	jmp	.Lepi_405
.L1351:
	leaq	.LC163(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	check_kw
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
	jne	.L1379
	leaq	.LC164(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	check_kw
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
.L1379:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1378
	leaq	.LC163(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	check_kw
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
	movq	%rax, -1184(%rbp)
	movl	$0, %eax
	call	next_token
	addq	$0, %rsp
	movzbl	-1184(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1380
	movq	$1, %rax
	jmp	.L1381
.L1380:
	movq	$0, %rax
.L1381:
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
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
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	mk_int
	addq	$8, %rsp
	addq	$24, %rsp
	movq	%rax, -1192(%rbp)
	movq	-1192(%rbp), %rax
	addq	$16, %rax
	pushq	%rax
	movq	$2, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	movl	$0, %eax
	call	type_make
	addq	$8, %rsp
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	-1192(%rbp), %rax
	jmp	.Lepi_405
.L1378:
	leaq	.LC165(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	check_kw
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
	je	.L1383
	movl	$0, %eax
	call	next_token
	addq	$0, %rsp
	movq	$1, %rax
	pushq	%rax
	movq	$96, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	xcalloc
	addq	$16, %rsp
	movq	%rax, -1200(%rbp)
	movq	-1200(%rbp), %rax
	pushq	%rax
	movq	$19, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	movq	-1200(%rbp), %rax
	addq	$4, %rax
	pushq	%rax
	movslq	-8(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	movq	-1200(%rbp), %rax
	addq	$8, %rax
	pushq	%rax
	movslq	-16(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	movq	-1200(%rbp), %rax
	jmp	.Lepi_405
.L1383:
	leaq	.LC166(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	check_kw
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
	je	.L1385
	movl	$0, %eax
	call	next_token
	addq	$0, %rsp
	leaq	.LC6(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	expect_punct
	addq	$8, %rsp
	addq	$8, %rsp
	movl	$0, %eax
	call	parse_assignment
	addq	$0, %rsp
	movq	%rax, -1208(%rbp)
	leaq	.LC36(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	expect_punct
	addq	$8, %rsp
	addq	$8, %rsp
	movq	$1, %rax
	pushq	%rax
	movq	$96, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	xcalloc
	addq	$16, %rsp
	movq	%rax, -1216(%rbp)
	movq	-1216(%rbp), %rax
	pushq	%rax
	movq	$17, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	movq	-1216(%rbp), %rax
	addq	$4, %rax
	pushq	%rax
	movslq	-8(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	movq	-1216(%rbp), %rax
	addq	$8, %rax
	pushq	%rax
	movslq	-16(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	movq	-1216(%rbp), %rax
	addq	$56, %rax
	pushq	%rax
	movq	-1208(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	-1216(%rbp), %rax
	addq	$56, %rax
	addq	$28, %rax
	pushq	%rax
	movq	$1, %rax
	negq	%rax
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
.L1386:
	leaq	.LC7(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	check_punct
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
	je	.L1388
	leaq	g_cur(%rip), %rax
	movslq	(%rax), %rdx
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
.L1388:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1387
	leaq	.LC167(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	accept_kw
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
	je	.L1389
	leaq	.LC29(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	expect_punct
	addq	$8, %rsp
	addq	$8, %rsp
	movl	$0, %eax
	call	parse_assignment
	addq	$0, %rsp
	movq	%rax, -1224(%rbp)
	movq	-1216(%rbp), %rax
	addq	$56, %rax
	addq	$16, %rax
	pushq	%rax
	movq	-1216(%rbp), %rax
	addq	$56, %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$8, %rax
	pushq	%rax
	movq	-1216(%rbp), %rax
	addq	$56, %rax
	addq	$24, %rax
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
	movq	-1216(%rbp), %rax
	addq	$56, %rax
	addq	$8, %rax
	pushq	%rax
	movq	-1216(%rbp), %rax
	addq	$56, %rax
	addq	$8, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$8, %rax
	pushq	%rax
	movq	-1216(%rbp), %rax
	addq	$56, %rax
	addq	$24, %rax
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
	movq	-1216(%rbp), %rax
	addq	$56, %rax
	addq	$24, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rcx
	imulq	$8, %rcx, %rcx
	pushq	%rcx
	movq	-1216(%rbp), %rax
	addq	$56, %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	popq	%rcx
	addq	%rcx, %rax
	pushq	%rax
	movq	-1224(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	-1216(%rbp), %rax
	addq	$56, %rax
	addq	$24, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rcx
	imulq	$8, %rcx, %rcx
	pushq	%rcx
	movq	-1216(%rbp), %rax
	addq	$56, %rax
	addq	$8, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	popq	%rcx
	addq	%rcx, %rax
	pushq	%rax
	movq	$0, %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	-1216(%rbp), %rax
	addq	$56, %rax
	addq	$28, %rax
	pushq	%rax
	movq	-1216(%rbp), %rax
	addq	$56, %rax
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
	movq	-1216(%rbp), %rax
	addq	$56, %rax
	addq	$24, %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
	jmp	.L1390
.L1389:
	movl	$0, %eax
	call	parse_type_name
	addq	$0, %rsp
	movq	%rax, -1232(%rbp)
	leaq	.LC29(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	expect_punct
	addq	$8, %rsp
	addq	$8, %rsp
	movl	$0, %eax
	call	parse_assignment
	addq	$0, %rsp
	movq	%rax, -1240(%rbp)
	movq	-1216(%rbp), %rax
	addq	$56, %rax
	addq	$16, %rax
	pushq	%rax
	movq	-1216(%rbp), %rax
	addq	$56, %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$8, %rax
	pushq	%rax
	movq	-1216(%rbp), %rax
	addq	$56, %rax
	addq	$24, %rax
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
	movq	-1216(%rbp), %rax
	addq	$56, %rax
	addq	$8, %rax
	pushq	%rax
	movq	-1216(%rbp), %rax
	addq	$56, %rax
	addq	$8, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$8, %rax
	pushq	%rax
	movq	-1216(%rbp), %rax
	addq	$56, %rax
	addq	$24, %rax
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
	movq	-1216(%rbp), %rax
	addq	$56, %rax
	addq	$24, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rcx
	imulq	$8, %rcx, %rcx
	pushq	%rcx
	movq	-1216(%rbp), %rax
	addq	$56, %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	popq	%rcx
	addq	%rcx, %rax
	pushq	%rax
	movq	-1240(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	-1216(%rbp), %rax
	addq	$56, %rax
	addq	$24, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rcx
	imulq	$8, %rcx, %rcx
	pushq	%rcx
	movq	-1216(%rbp), %rax
	addq	$56, %rax
	addq	$8, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	popq	%rcx
	addq	%rcx, %rax
	pushq	%rax
	movq	-1232(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	-1216(%rbp), %rax
	addq	$56, %rax
	addq	$24, %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
.L1390:
	leaq	.LC36(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	accept_punct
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
	je	.L1392
	jmp	.L1387
.L1392:
	jmp	.L1386
.L1387:
	leaq	.LC7(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	expect_punct
	addq	$8, %rsp
	addq	$8, %rsp
	movq	-1216(%rbp), %rax
	jmp	.Lepi_405
.L1385:
	leaq	g_cur(%rip), %rax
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
	je	.L1394
	leaq	g_cur(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	tok_text
	addq	$8, %rsp
	addq	$8, %rsp
	pushq	%rax
	leaq	g_cur(%rip), %rax
	addq	$24, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	strndup
	addq	$16, %rsp
	movq	%rax, -1248(%rbp)
	leaq	g_cur(%rip), %rax
	addq	$4, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -1256(%rbp)
	leaq	g_cur(%rip), %rax
	addq	$8, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -1264(%rbp)
	movq	-1248(%rbp), %rax
	pushq	%rax
	leaq	g_cur(%rip), %rax
	addq	$24, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	ptvar_find
	addq	$16, %rsp
	movq	%rax, -1272(%rbp)
	movq	-1272(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1397
	movq	-1272(%rbp), %rax
	addq	$16, %rax
	movzbl	(%rax), %edx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L1397:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1396
	movslq	-1256(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movslq	-1264(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	leaq	.LC168(%rip), %rax
	pushq	%rax
	movq	-1248(%rbp), %rax
	pushq	%rax
	movq	24(%rsp), %rdi
	movq	16(%rsp), %rsi
	movq	8(%rsp), %rdx
	movq	0(%rsp), %rcx
	movl	$0, %eax
	call	diag_error
	addq	$32, %rsp
.L1396:
	movl	$0, %eax
	call	next_token
	addq	$0, %rsp
	movq	-1272(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1400
	movq	-1272(%rbp), %rax
	addq	$24, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L1400:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1399
	movq	-1272(%rbp), %rax
	addq	$40, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movslq	-1256(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movslq	-1264(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	mk_int
	addq	$8, %rsp
	addq	$24, %rsp
	movq	%rax, -1280(%rbp)
	movq	-1280(%rbp), %rax
	addq	$16, %rax
	pushq	%rax
	movq	-1272(%rbp), %rax
	addq	$8, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	-1280(%rbp), %rax
	jmp	.Lepi_405
.L1399:
	movq	-1248(%rbp), %rax
	pushq	%rax
	movslq	-1256(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movslq	-1264(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	mk_ident
	addq	$8, %rsp
	addq	$24, %rsp
	movq	%rax, -1288(%rbp)
	movq	-1288(%rbp), %rax
	jmp	.Lepi_405
.L1394:
	leaq	.LC6(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	check_punct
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
	je	.L1402
	movl	$0, %eax
	call	next_token
	addq	$0, %rsp
	movl	$0, %eax
	call	parse_expr
	addq	$0, %rsp
	movq	%rax, -1296(%rbp)
	leaq	.LC7(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	expect_punct
	addq	$8, %rsp
	addq	$8, %rsp
	movq	-1296(%rbp), %rax
	jmp	.Lepi_405
.L1402:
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
	leaq	.LC169(%rip), %rax
	pushq	%rax
	leaq	g_cur(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	movl	$0, %eax
	call	tok_len
	addq	$8, %rsp
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	leaq	g_cur(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	tok_text
	addq	$8, %rsp
	addq	$8, %rsp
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
	movl	$0, %eax
	call	next_token
	addq	$0, %rsp
	movq	$0, %rax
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
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	mk_int
	addq	$8, %rsp
	addq	$24, %rsp
	jmp	.Lepi_405
.Lepi_405:
	leave
	ret
	.size	parse_primary, .-parse_primary
	.text
	.type	parse_expr, @function
parse_expr:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$32, %rsp
	movl	$0, %eax
	call	parse_assignment
	addq	$0, %rsp
	movq	%rax, -8(%rbp)
.L1403:
	leaq	.LC36(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	check_punct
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
	je	.L1404
	leaq	g_cur(%rip), %rax
	addq	$4, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -16(%rbp)
	leaq	g_cur(%rip), %rax
	addq	$8, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -24(%rbp)
	movl	$0, %eax
	call	next_token
	addq	$0, %rsp
	movl	$0, %eax
	call	parse_assignment
	addq	$0, %rsp
	movq	%rax, -32(%rbp)
	leaq	-8(%rbp), %rax
	pushq	%rax
	movq	$40, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	-32(%rbp), %rax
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
	movl	$0, %eax
	call	mk_bin
	addq	$40, %rsp
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	jmp	.L1403
.L1404:
	movq	-8(%rbp), %rax
	jmp	.Lepi_406
.Lepi_406:
	leave
	ret
	.size	parse_expr, .-parse_expr
	.text
	.type	mk_block, @function
mk_block:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$16, %rsp
	movq	$1, %rax
	pushq	%rax
	movq	$96, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	xcalloc
	addq	$16, %rsp
	movq	%rax, -8(%rbp)
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	$2, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	movq	-8(%rbp), %rax
	addq	$32, %rax
	pushq	%rax
	movq	$0, %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	-8(%rbp), %rax
	addq	$32, %rax
	addq	$8, %rax
	pushq	%rax
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	movq	-8(%rbp), %rax
	jmp	.Lepi_407
.Lepi_407:
	leave
	ret
	.size	mk_block, .-mk_block
	.text
	.type	block_add, @function
block_add:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$32, %rsp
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
	je	.L1406
	jmp	.Lepi_408
.L1406:
	movq	-16(%rbp), %rax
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
	je	.L1409
	movq	-16(%rbp), %rax
	addq	$24, %rax
	movzbl	(%rax), %edx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L1409:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1408
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -24(%rbp)
.L1410:
	movslq	-24(%rbp), %rax
	pushq	%rax
	movq	-16(%rbp), %rax
	addq	$32, %rax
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
	je	.L1411
	movq	-8(%rbp), %rax
	pushq	%rax
	movslq	-24(%rbp), %rax
	movq	%rax, %rcx
	imulq	$8, %rcx, %rcx
	pushq	%rcx
	movq	-16(%rbp), %rax
	addq	$32, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	popq	%rcx
	addq	%rcx, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	block_add
	addq	$16, %rsp
.L1412:
	leaq	-24(%rbp), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
	jmp	.L1410
.L1411:
	jmp	.Lepi_408
.L1408:
	movq	-8(%rbp), %rax
	addq	$32, %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	addq	$32, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$8, %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	addq	$32, %rax
	addq	$8, %rax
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
	movq	-8(%rbp), %rax
	addq	$32, %rax
	addq	$8, %rax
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
	movq	-8(%rbp), %rax
	addq	$32, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	popq	%rcx
	addq	%rcx, %rax
	pushq	%rax
	movq	-16(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
.Lepi_408:
	leave
	ret
	.size	block_add, .-block_add
	.text
	.type	check_punct_next_is_colon, @function
check_punct_next_is_colon:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$576, %rsp
	leaq	g_cur(%rip), %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$1, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1414
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_409
.L1414:
	leaq	g_lx(%rip), %rax
	movq	0(%rax), %rdx
	movq	%rdx, -24(%rbp)
	movq	8(%rax), %rdx
	movq	%rdx, -16(%rbp)
	movq	16(%rax), %rdx
	movq	%rdx, -8(%rbp)
	leaq	g_cur(%rip), %rax
	movq	0(%rax), %rdx
	movq	%rdx, -568(%rbp)
	movq	8(%rax), %rdx
	movq	%rdx, -560(%rbp)
	movq	16(%rax), %rdx
	movq	%rdx, -552(%rbp)
	movq	24(%rax), %rdx
	movq	%rdx, -544(%rbp)
	movq	32(%rax), %rdx
	movq	%rdx, -536(%rbp)
	movq	40(%rax), %rdx
	movq	%rdx, -528(%rbp)
	movq	48(%rax), %rdx
	movq	%rdx, -520(%rbp)
	movq	56(%rax), %rdx
	movq	%rdx, -512(%rbp)
	movq	64(%rax), %rdx
	movq	%rdx, -504(%rbp)
	movq	72(%rax), %rdx
	movq	%rdx, -496(%rbp)
	movq	80(%rax), %rdx
	movq	%rdx, -488(%rbp)
	movq	88(%rax), %rdx
	movq	%rdx, -480(%rbp)
	movq	96(%rax), %rdx
	movq	%rdx, -472(%rbp)
	movq	104(%rax), %rdx
	movq	%rdx, -464(%rbp)
	movq	112(%rax), %rdx
	movq	%rdx, -456(%rbp)
	movq	120(%rax), %rdx
	movq	%rdx, -448(%rbp)
	movq	128(%rax), %rdx
	movq	%rdx, -440(%rbp)
	movq	136(%rax), %rdx
	movq	%rdx, -432(%rbp)
	movq	144(%rax), %rdx
	movq	%rdx, -424(%rbp)
	movq	152(%rax), %rdx
	movq	%rdx, -416(%rbp)
	movq	160(%rax), %rdx
	movq	%rdx, -408(%rbp)
	movq	168(%rax), %rdx
	movq	%rdx, -400(%rbp)
	movq	176(%rax), %rdx
	movq	%rdx, -392(%rbp)
	movq	184(%rax), %rdx
	movq	%rdx, -384(%rbp)
	movq	192(%rax), %rdx
	movq	%rdx, -376(%rbp)
	movq	200(%rax), %rdx
	movq	%rdx, -368(%rbp)
	movq	208(%rax), %rdx
	movq	%rdx, -360(%rbp)
	movq	216(%rax), %rdx
	movq	%rdx, -352(%rbp)
	movq	224(%rax), %rdx
	movq	%rdx, -344(%rbp)
	movq	232(%rax), %rdx
	movq	%rdx, -336(%rbp)
	movq	240(%rax), %rdx
	movq	%rdx, -328(%rbp)
	movq	248(%rax), %rdx
	movq	%rdx, -320(%rbp)
	movq	256(%rax), %rdx
	movq	%rdx, -312(%rbp)
	movq	264(%rax), %rdx
	movq	%rdx, -304(%rbp)
	movq	272(%rax), %rdx
	movq	%rdx, -296(%rbp)
	movq	280(%rax), %rdx
	movq	%rdx, -288(%rbp)
	movq	288(%rax), %rdx
	movq	%rdx, -280(%rbp)
	movq	296(%rax), %rdx
	movq	%rdx, -272(%rbp)
	movq	304(%rax), %rdx
	movq	%rdx, -264(%rbp)
	movq	312(%rax), %rdx
	movq	%rdx, -256(%rbp)
	movq	320(%rax), %rdx
	movq	%rdx, -248(%rbp)
	movq	328(%rax), %rdx
	movq	%rdx, -240(%rbp)
	movq	336(%rax), %rdx
	movq	%rdx, -232(%rbp)
	movq	344(%rax), %rdx
	movq	%rdx, -224(%rbp)
	movq	352(%rax), %rdx
	movq	%rdx, -216(%rbp)
	movq	360(%rax), %rdx
	movq	%rdx, -208(%rbp)
	movq	368(%rax), %rdx
	movq	%rdx, -200(%rbp)
	movq	376(%rax), %rdx
	movq	%rdx, -192(%rbp)
	movq	384(%rax), %rdx
	movq	%rdx, -184(%rbp)
	movq	392(%rax), %rdx
	movq	%rdx, -176(%rbp)
	movq	400(%rax), %rdx
	movq	%rdx, -168(%rbp)
	movq	408(%rax), %rdx
	movq	%rdx, -160(%rbp)
	movq	416(%rax), %rdx
	movq	%rdx, -152(%rbp)
	movq	424(%rax), %rdx
	movq	%rdx, -144(%rbp)
	movq	432(%rax), %rdx
	movq	%rdx, -136(%rbp)
	movq	440(%rax), %rdx
	movq	%rdx, -128(%rbp)
	movq	448(%rax), %rdx
	movq	%rdx, -120(%rbp)
	movq	456(%rax), %rdx
	movq	%rdx, -112(%rbp)
	movq	464(%rax), %rdx
	movq	%rdx, -104(%rbp)
	movq	472(%rax), %rdx
	movq	%rdx, -96(%rbp)
	movq	480(%rax), %rdx
	movq	%rdx, -88(%rbp)
	movq	488(%rax), %rdx
	movq	%rdx, -80(%rbp)
	movq	496(%rax), %rdx
	movq	%rdx, -72(%rbp)
	movq	504(%rax), %rdx
	movq	%rdx, -64(%rbp)
	movq	512(%rax), %rdx
	movq	%rdx, -56(%rbp)
	movq	520(%rax), %rdx
	movq	%rdx, -48(%rbp)
	movq	528(%rax), %rdx
	movq	%rdx, -40(%rbp)
	movq	536(%rax), %rdx
	movq	%rdx, -32(%rbp)
	movl	$0, %eax
	call	next_token
	addq	$0, %rsp
	leaq	.LC29(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	check_punct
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
	movq	%rax, -576(%rbp)
	leaq	g_cur(%rip), %rax
	pushq	%rax
	leaq	-568(%rbp), %rax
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
	movq	72(%rsi), %rdx
	movq	%rdx, 72(%rax)
	movq	80(%rsi), %rdx
	movq	%rdx, 80(%rax)
	movq	88(%rsi), %rdx
	movq	%rdx, 88(%rax)
	movq	96(%rsi), %rdx
	movq	%rdx, 96(%rax)
	movq	104(%rsi), %rdx
	movq	%rdx, 104(%rax)
	movq	112(%rsi), %rdx
	movq	%rdx, 112(%rax)
	movq	120(%rsi), %rdx
	movq	%rdx, 120(%rax)
	movq	128(%rsi), %rdx
	movq	%rdx, 128(%rax)
	movq	136(%rsi), %rdx
	movq	%rdx, 136(%rax)
	movq	144(%rsi), %rdx
	movq	%rdx, 144(%rax)
	movq	152(%rsi), %rdx
	movq	%rdx, 152(%rax)
	movq	160(%rsi), %rdx
	movq	%rdx, 160(%rax)
	movq	168(%rsi), %rdx
	movq	%rdx, 168(%rax)
	movq	176(%rsi), %rdx
	movq	%rdx, 176(%rax)
	movq	184(%rsi), %rdx
	movq	%rdx, 184(%rax)
	movq	192(%rsi), %rdx
	movq	%rdx, 192(%rax)
	movq	200(%rsi), %rdx
	movq	%rdx, 200(%rax)
	movq	208(%rsi), %rdx
	movq	%rdx, 208(%rax)
	movq	216(%rsi), %rdx
	movq	%rdx, 216(%rax)
	movq	224(%rsi), %rdx
	movq	%rdx, 224(%rax)
	movq	232(%rsi), %rdx
	movq	%rdx, 232(%rax)
	movq	240(%rsi), %rdx
	movq	%rdx, 240(%rax)
	movq	248(%rsi), %rdx
	movq	%rdx, 248(%rax)
	movq	256(%rsi), %rdx
	movq	%rdx, 256(%rax)
	movq	264(%rsi), %rdx
	movq	%rdx, 264(%rax)
	movq	272(%rsi), %rdx
	movq	%rdx, 272(%rax)
	movq	280(%rsi), %rdx
	movq	%rdx, 280(%rax)
	movq	288(%rsi), %rdx
	movq	%rdx, 288(%rax)
	movq	296(%rsi), %rdx
	movq	%rdx, 296(%rax)
	movq	304(%rsi), %rdx
	movq	%rdx, 304(%rax)
	movq	312(%rsi), %rdx
	movq	%rdx, 312(%rax)
	movq	320(%rsi), %rdx
	movq	%rdx, 320(%rax)
	movq	328(%rsi), %rdx
	movq	%rdx, 328(%rax)
	movq	336(%rsi), %rdx
	movq	%rdx, 336(%rax)
	movq	344(%rsi), %rdx
	movq	%rdx, 344(%rax)
	movq	352(%rsi), %rdx
	movq	%rdx, 352(%rax)
	movq	360(%rsi), %rdx
	movq	%rdx, 360(%rax)
	movq	368(%rsi), %rdx
	movq	%rdx, 368(%rax)
	movq	376(%rsi), %rdx
	movq	%rdx, 376(%rax)
	movq	384(%rsi), %rdx
	movq	%rdx, 384(%rax)
	movq	392(%rsi), %rdx
	movq	%rdx, 392(%rax)
	movq	400(%rsi), %rdx
	movq	%rdx, 400(%rax)
	movq	408(%rsi), %rdx
	movq	%rdx, 408(%rax)
	movq	416(%rsi), %rdx
	movq	%rdx, 416(%rax)
	movq	424(%rsi), %rdx
	movq	%rdx, 424(%rax)
	movq	432(%rsi), %rdx
	movq	%rdx, 432(%rax)
	movq	440(%rsi), %rdx
	movq	%rdx, 440(%rax)
	movq	448(%rsi), %rdx
	movq	%rdx, 448(%rax)
	movq	456(%rsi), %rdx
	movq	%rdx, 456(%rax)
	movq	464(%rsi), %rdx
	movq	%rdx, 464(%rax)
	movq	472(%rsi), %rdx
	movq	%rdx, 472(%rax)
	movq	480(%rsi), %rdx
	movq	%rdx, 480(%rax)
	movq	488(%rsi), %rdx
	movq	%rdx, 488(%rax)
	movq	496(%rsi), %rdx
	movq	%rdx, 496(%rax)
	movq	504(%rsi), %rdx
	movq	%rdx, 504(%rax)
	movq	512(%rsi), %rdx
	movq	%rdx, 512(%rax)
	movq	520(%rsi), %rdx
	movq	%rdx, 520(%rax)
	movq	528(%rsi), %rdx
	movq	%rdx, 528(%rax)
	movq	536(%rsi), %rdx
	movq	%rdx, 536(%rax)
	leaq	g_lx(%rip), %rax
	pushq	%rax
	leaq	-24(%rbp), %rax
	movq	%rax, %rsi
	popq	%rax
	movq	0(%rsi), %rdx
	movq	%rdx, 0(%rax)
	movq	8(%rsi), %rdx
	movq	%rdx, 8(%rax)
	movq	16(%rsi), %rdx
	movq	%rdx, 16(%rax)
	movzbl	-576(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_409
.Lepi_409:
	leave
	ret
	.size	check_punct_next_is_colon, .-check_punct_next_is_colon
	.text
	.type	parse_block_body, @function
parse_block_body:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$32, %rsp
	movslq	g_n_ptvars(%rip), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -8(%rbp)
	movl	$0, %eax
	call	mk_block
	addq	$0, %rsp
	movq	%rax, -16(%rbp)
.L1415:
	leaq	.LC20(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	check_punct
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
	je	.L1416
	leaq	g_cur(%rip), %rax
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
	je	.L1418
	leaq	g_cur(%rip), %rax
	addq	$4, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	leaq	g_cur(%rip), %rax
	addq	$8, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	leaq	.LC170(%rip), %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	diag_error
	addq	$8, %rsp
	addq	$24, %rsp
	jmp	.L1416
.L1418:
	movl	$0, %eax
	call	parse_stmt
	addq	$0, %rsp
	movq	%rax, -24(%rbp)
	movq	-24(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1420
	movq	-16(%rbp), %rax
	pushq	%rax
	movq	-24(%rbp), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	block_add
	addq	$16, %rsp
.L1420:
	jmp	.L1415
.L1416:
	leaq	.LC20(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	expect_punct
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	g_n_ptvars(%rip), %rax
	pushq	%rax
	movslq	-8(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	movq	-16(%rbp), %rax
	jmp	.Lepi_410
.Lepi_410:
	leave
	ret
	.size	parse_block_body, .-parse_block_body
	.text
	.type	parse_block, @function
parse_block:
	pushq	%rbp
	movq	%rsp, %rbp
	leaq	.LC19(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	expect_punct
	addq	$8, %rsp
	addq	$8, %rsp
	movl	$0, %eax
	call	parse_block_body
	addq	$0, %rsp
	jmp	.Lepi_411
.Lepi_411:
	leave
	ret
	.size	parse_block, .-parse_block
	.text
	.type	parse_decl_or_block_of_decls, @function
parse_decl_or_block_of_decls:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$448, %rsp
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
	movq	$0, %rax
	movq	%rax, -56(%rbp)
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, -64(%rbp)
.L1421:
	subq	$32, %rsp
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	leaq	16(%rsp), %r10
	movl	$0, %eax
	call	parse_declarator
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rsp, %rax
	addq	$32, %rsp
	movq	0(%rax), %rdx
	movq	%rdx, -96(%rbp)
	movq	8(%rax), %rdx
	movq	%rdx, -88(%rbp)
	movq	16(%rax), %rdx
	movq	%rdx, -80(%rbp)
	movq	24(%rax), %rdx
	movq	%rdx, -72(%rbp)
	movl	$0, %eax
	call	skip_attributes
	addq	$0, %rsp
	leaq	-96(%rbp), %rax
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
	je	.L1425
	jmp	.L1422
.L1425:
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
	movq	$1, %rax
	pushq	%rax
	movq	$96, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	xcalloc
	addq	$16, %rsp
	movq	%rax, -104(%rbp)
	movq	-104(%rbp), %rax
	pushq	%rax
	movq	$1, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	movq	-104(%rbp), %rax
	addq	$4, %rax
	pushq	%rax
	movslq	-16(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	movq	-104(%rbp), %rax
	addq	$8, %rax
	pushq	%rax
	movslq	-24(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	movq	-104(%rbp), %rax
	addq	$32, %rax
	pushq	%rax
	leaq	-96(%rbp), %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	-104(%rbp), %rax
	addq	$32, %rax
	addq	$8, %rax
	pushq	%rax
	leaq	-96(%rbp), %rax
	addq	$8, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	-104(%rbp), %rax
	addq	$32, %rax
	addq	$16, %rax
	pushq	%rax
	leaq	-96(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	-104(%rbp), %rax
	addq	$32, %rax
	addq	$24, %rax
	pushq	%rax
	leaq	-96(%rbp), %rax
	addq	$24, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	-104(%rbp), %rax
	addq	$32, %rax
	addq	$36, %rax
	pushq	%rax
	movzbl	-32(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, %rdx
	popq	%rax
	movb	%dl, (%rax)
	movq	%rdx, %rax
	movq	-104(%rbp), %rax
	addq	$32, %rax
	addq	$37, %rax
	pushq	%rax
	movzbl	-40(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, %rdx
	popq	%rax
	movb	%dl, (%rax)
	movq	%rdx, %rax
	movq	-104(%rbp), %rax
	addq	$32, %rax
	addq	$38, %rax
	pushq	%rax
	movzbl	g_constexpr_mode(%rip), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, %rdx
	popq	%rax
	movb	%dl, (%rax)
	movq	%rdx, %rax
	movq	-104(%rbp), %rax
	addq	$32, %rax
	addq	$56, %rax
	pushq	%rax
	movslq	-48(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	leaq	-96(%rbp), %rax
	addq	$24, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1428
	movslq	-48(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L1428:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1427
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
	leaq	.LC171(%rip), %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	diag_error
	addq	$8, %rsp
	addq	$24, %rsp
.L1427:
	leaq	-96(%rbp), %rax
	addq	$24, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1431
	movzbl	-32(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L1431:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1430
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
	leaq	.LC172(%rip), %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	diag_error
	addq	$8, %rsp
	addq	$24, %rsp
.L1430:
	movzbl	-32(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1434
	leaq	-96(%rbp), %rax
	addq	$24, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	xorq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L1434:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1433
	leaq	-392(%rbp), %rax
	pushq	%rax
	movq	$288, %rax
	pushq	%rax
	leaq	.LC173(%rip), %rax
	pushq	%rax
	leaq	g_static_seq(%rip), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	leaq	-96(%rbp), %rax
	addq	$8, %rax
	movq	(%rax), %rdx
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
	movq	-104(%rbp), %rax
	addq	$32, %rax
	addq	$40, %rax
	pushq	%rax
	leaq	-392(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	movl	$0, %eax
	call	strdup
	addq	$8, %rsp
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	$0, -440(%rbp)
	movq	$0, -432(%rbp)
	movq	$0, -424(%rbp)
	movq	$0, -416(%rbp)
	movq	$0, -408(%rbp)
	movq	$0, -400(%rbp)
	movq	$0, %rax
	movq	%rax, %rdx
	leaq	-440(%rbp), %rax
	movq	%rdx, (%rax)
	leaq	-440(%rbp), %rax
	pushq	%rax
	leaq	-96(%rbp), %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	leaq	-440(%rbp), %rax
	addq	$8, %rax
	pushq	%rax
	movq	-104(%rbp), %rax
	addq	$32, %rax
	addq	$40, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	leaq	-440(%rbp), %rax
	addq	$16, %rax
	pushq	%rax
	leaq	-96(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	leaq	-440(%rbp), %rax
	addq	$28, %rax
	pushq	%rax
	movslq	-48(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	leaq	-440(%rbp), %rax
	addq	$33, %rax
	pushq	%rax
	movq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, %rdx
	popq	%rax
	movb	%dl, (%rax)
	movq	%rdx, %rax
	leaq	-440(%rbp), %rax
	addq	$34, %rax
	pushq	%rax
	movq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, %rdx
	popq	%rax
	movb	%dl, (%rax)
	movq	%rdx, %rax
	leaq	-440(%rbp), %rax
	addq	$24, %rax
	pushq	%rax
	movzbl	g_constexpr_mode(%rip), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, %rdx
	popq	%rax
	movb	%dl, (%rax)
	movq	%rdx, %rax
	leaq	-440(%rbp), %rax
	addq	$36, %rax
	pushq	%rax
	movslq	-16(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	leaq	-440(%rbp), %rax
	addq	$40, %rax
	pushq	%rax
	movslq	-24(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	leaq	g_program(%rip), %rax
	addq	$16, %rax
	pushq	%rax
	leaq	g_program(%rip), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$48, %rax
	pushq	%rax
	leaq	g_program(%rip), %rax
	addq	$24, %rax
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
	leaq	g_program(%rip), %rax
	addq	$24, %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
	movq	%rax, %rcx
	imulq	$48, %rcx, %rcx
	pushq	%rcx
	leaq	g_program(%rip), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	popq	%rcx
	addq	%rcx, %rax
	pushq	%rax
	leaq	-440(%rbp), %rax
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
.L1433:
	movq	-56(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	xorq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1436
	leaq	-56(%rbp), %rax
	pushq	%rax
	subq	$8, %rsp
	movl	$0, %eax
	call	mk_block
	addq	$8, %rsp
	addq	$0, %rsp
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
.L1436:
	movq	-56(%rbp), %rax
	pushq	%rax
	movq	-104(%rbp), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	block_add
	addq	$16, %rsp
	movq	-8(%rbp), %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$25, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1439
	leaq	.LC36(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	accept_punct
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
.L1439:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1438
	jmp	.L1423
.L1438:
	jmp	.L1422
.L1423:
	jmp	.L1421
.L1422:
	leaq	.LC27(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	expect_punct
	addq	$8, %rsp
	addq	$8, %rsp
	movzbl	-64(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	xorq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1441
	movq	$0, %rax
	jmp	.Lepi_412
.L1441:
	movq	-56(%rbp), %rax
	addq	$32, %rax
	addq	$8, %rax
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
	je	.L1443
	movq	$0, %rax
	movq	%rax, %rcx
	imulq	$8, %rcx, %rcx
	pushq	%rcx
	movq	-56(%rbp), %rax
	addq	$32, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	popq	%rcx
	addq	%rcx, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, -448(%rbp)
	movq	-56(%rbp), %rax
	addq	$32, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	free
	addq	$8, %rsp
	addq	$8, %rsp
	movq	-56(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	free
	addq	$8, %rsp
	addq	$8, %rsp
	movq	-448(%rbp), %rax
	jmp	.Lepi_412
.L1443:
	movq	-56(%rbp), %rax
	addq	$24, %rax
	pushq	%rax
	movq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, %rdx
	popq	%rax
	movb	%dl, (%rax)
	movq	%rdx, %rax
	movq	-56(%rbp), %rax
	jmp	.Lepi_412
.Lepi_412:
	leave
	ret
	.size	parse_decl_or_block_of_decls, .-parse_decl_or_block_of_decls
	.text
	.type	const_expr_operand_type, @function
const_expr_operand_type:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$48, %rsp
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
	je	.L1445
	movq	$0, %rax
	jmp	.Lepi_413
.L1445:
	movq	-8(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1447
	movq	-8(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	jmp	.Lepi_413
.L1447:
	movq	-8(%rbp), %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movabsq	$4, %rdx
	cmpq	%rdx, %rax
	je	.L1449
	movabsq	$10, %rdx
	cmpq	%rdx, %rax
	je	.L1450
	movabsq	$7, %rdx
	cmpq	%rdx, %rax
	je	.L1451
	movabsq	$11, %rdx
	cmpq	%rdx, %rax
	je	.L1452
	jmp	.L1453
.L1449:
	movq	-8(%rbp), %rax
	addq	$56, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	addq	$56, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	movl	$0, %eax
	call	strlen
	addq	$8, %rsp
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
	call	ptvar_lookup
	addq	$16, %rsp
	jmp	.Lepi_413
.L1450:
	movq	-8(%rbp), %rax
	addq	$56, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	const_expr_operand_type
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, -16(%rbp)
	movq	-16(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1456
	movq	-16(%rbp), %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$20, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L1457
	movq	-16(%rbp), %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$19, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L1457:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L1456:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1454
	movq	-16(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	jmp	.L1455
.L1454:
	movq	$0, %rax
.L1455:
	jmp	.Lepi_413
.L1451:
	movq	-8(%rbp), %rax
	addq	$56, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$36, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1459
	movq	$0, %rax
	jmp	.Lepi_413
.L1459:
	movq	-8(%rbp), %rax
	addq	$56, %rax
	addq	$8, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	const_expr_operand_type
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, -24(%rbp)
	movq	-24(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1462
	movq	-24(%rbp), %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$19, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L1462:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1460
	movq	-24(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	jmp	.L1461
.L1460:
	movq	$0, %rax
.L1461:
	jmp	.Lepi_413
.L1452:
	movq	-8(%rbp), %rax
	addq	$56, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	const_expr_operand_type
	addq	$8, %rsp
	addq	$8, %rsp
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
	jne	.L1465
	movq	-32(%rbp), %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$21, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1466
	movq	-32(%rbp), %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$22, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L1466:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L1465:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1464
	movq	$0, %rax
	jmp	.Lepi_413
.L1464:
	movq	-32(%rbp), %rax
	addq	$40, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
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
	jne	.L1469
	movq	-32(%rbp), %rax
	addq	$40, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	leaq	g_program(%rip), %rax
	addq	$56, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setge	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L1469:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1468
	movq	$0, %rax
	jmp	.Lepi_413
.L1468:
	movq	-32(%rbp), %rax
	addq	$40, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rcx
	imulq	$64, %rcx, %rcx
	pushq	%rcx
	leaq	g_program(%rip), %rax
	addq	$48, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	popq	%rcx
	addq	%rcx, %rax
	movq	%rax, -40(%rbp)
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -48(%rbp)
.L1470:
	movslq	-48(%rbp), %rax
	pushq	%rax
	movq	-40(%rbp), %rax
	addq	$24, %rax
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
	je	.L1471
	movslq	-48(%rbp), %rax
	movq	%rax, %rcx
	imulq	$40, %rcx, %rcx
	pushq	%rcx
	movq	-40(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	popq	%rcx
	addq	%rcx, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1475
	movslq	-48(%rbp), %rax
	movq	%rax, %rcx
	imulq	$40, %rcx, %rcx
	pushq	%rcx
	movq	-40(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	popq	%rcx
	addq	%rcx, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	addq	$56, %rax
	addq	$8, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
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
.L1475:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1474
	movslq	-48(%rbp), %rax
	movq	%rax, %rcx
	imulq	$40, %rcx, %rcx
	pushq	%rcx
	movq	-40(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	popq	%rcx
	addq	%rcx, %rax
	addq	$8, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	jmp	.Lepi_413
.L1474:
.L1472:
	leaq	-48(%rbp), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
	jmp	.L1470
.L1471:
	movq	$0, %rax
	jmp	.Lepi_413
.L1453:
	movq	$0, %rax
	jmp	.Lepi_413
.L1448:
.Lepi_413:
	leave
	ret
	.size	const_expr_operand_type, .-const_expr_operand_type
	.text
	.type	eval_typed_const_int, @function
eval_typed_const_int:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$176, %rsp
	movq	%rdi, %rax
	movq	%rax, -8(%rbp)
	movq	%rsi, %rax
	movq	%rax, -16(%rbp)
	movq	%rdx, %rax
	movq	%rax, -24(%rbp)
	movq	-8(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	xorq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1477
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_414
.L1477:
	movq	-8(%rbp), %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movabsq	$0, %rdx
	cmpq	%rdx, %rax
	je	.L1479
	movabsq	$2, %rdx
	cmpq	%rdx, %rax
	je	.L1480
	movabsq	$5, %rdx
	cmpq	%rdx, %rax
	je	.L1481
	movabsq	$13, %rdx
	cmpq	%rdx, %rax
	je	.L1482
	movabsq	$12, %rdx
	cmpq	%rdx, %rax
	je	.L1483
	movabsq	$4, %rdx
	cmpq	%rdx, %rax
	je	.L1484
	movabsq	$7, %rdx
	cmpq	%rdx, %rax
	je	.L1485
	movabsq	$6, %rdx
	cmpq	%rdx, %rax
	je	.L1486
	movabsq	$17, %rdx
	cmpq	%rdx, %rax
	je	.L1487
	movabsq	$8, %rdx
	cmpq	%rdx, %rax
	je	.L1488
	jmp	.L1489
.L1479:
	movq	-24(%rbp), %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1490
	movq	-8(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	jmp	.L1491
.L1490:
	movq	$6, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	movl	$0, %eax
	call	type_make
	addq	$8, %rsp
.L1491:
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	-24(%rbp), %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	is_integer_type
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
	je	.L1493
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_414
.L1493:
	movq	-16(%rbp), %rax
	pushq	%rax
	movq	-24(%rbp), %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	addq	$56, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	subq	$8, %rsp
	movl	$0, %eax
	call	convert_integer_constant
	addq	$8, %rsp
	addq	$16, %rsp
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_414
.L1480:
.L1481:
	movq	-24(%rbp), %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1494
	movq	-8(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	jmp	.L1495
.L1494:
	movq	-8(%rbp), %rax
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
	je	.L1496
	movq	$6, %rax
	jmp	.L1497
.L1496:
	movq	$2, %rax
.L1497:
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	movl	$0, %eax
	call	type_make
	addq	$8, %rsp
.L1495:
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	-16(%rbp), %rax
	pushq	%rax
	movq	-8(%rbp), %rax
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
	je	.L1498
	movq	-8(%rbp), %rax
	addq	$56, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	jmp	.L1499
.L1498:
	movq	$1, %rax
.L1499:
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_414
.L1482:
	movq	-8(%rbp), %rax
	addq	$56, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, -32(%rbp)
	movq	-8(%rbp), %rax
	addq	$24, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, -40(%rbp)
	movq	-40(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	xorq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1502
	movq	-32(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L1502:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1501
	leaq	-40(%rbp), %rax
	pushq	%rax
	movq	-32(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	-40(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	xorq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1505
	movq	-32(%rbp), %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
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
.L1505:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1504
	leaq	-40(%rbp), %rax
	pushq	%rax
	movq	-32(%rbp), %rax
	addq	$56, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-32(%rbp), %rax
	addq	$56, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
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
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	subq	$8, %rsp
	movl	$0, %eax
	call	ptvar_lookup
	addq	$8, %rsp
	addq	$16, %rsp
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
.L1504:
	movq	-40(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	xorq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1507
	movq	-32(%rbp), %rax
	pushq	%rax
	leaq	-48(%rbp), %rax
	pushq	%rax
	leaq	-40(%rbp), %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	eval_typed_const_int
	addq	$8, %rsp
	addq	$24, %rsp
	movq	%rax, %rdx
	testq	%rdx, %rdx
	setne	%dl
	movzbq	%dl, %rdx
	movq	%rdx, %rax
.L1507:
	movq	-40(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	xorq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1509
	leaq	-40(%rbp), %rax
	pushq	%rax
	movq	-32(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	movl	$0, %eax
	call	const_expr_operand_type
	addq	$8, %rsp
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
.L1509:
.L1501:
	movq	-40(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1512
	movq	-40(%rbp), %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$25, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L1512:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1511
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_414
.L1511:
	movq	-40(%rbp), %rax
	movq	%rax, -56(%rbp)
.L1513:
	movq	-56(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1516
	movq	-56(%rbp), %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$20, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L1516:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1514
	movq	-56(%rbp), %rax
	addq	$304, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1518
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_414
.L1518:
.L1515:
	leaq	-56(%rbp), %rax
	pushq	%rax
	movq	-56(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	jmp	.L1513
.L1514:
	movq	-24(%rbp), %rax
	pushq	%rax
	movq	$11, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	movl	$0, %eax
	call	type_make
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
	je	.L1519
	movq	-16(%rbp), %rax
	pushq	%rax
	movq	-40(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	movl	$0, %eax
	call	field_size
	addq	$8, %rsp
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	jmp	.L1520
.L1519:
	movq	-32(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1523
	movq	-32(%rbp), %rax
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
.L1523:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1521
	movq	-16(%rbp), %rax
	pushq	%rax
	movq	-32(%rbp), %rax
	addq	$56, %rax
	addq	$8, %rax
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
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	jmp	.L1522
.L1521:
	movq	-16(%rbp), %rax
	pushq	%rax
	movq	$8, %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
.L1522:
.L1520:
	movq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_414
.L1483:
	movq	-8(%rbp), %rax
	addq	$24, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	is_integer_type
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
	jne	.L1526
	movq	-8(%rbp), %rax
	addq	$56, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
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
	call	eval_typed_const_int
	addq	$8, %rsp
	addq	$24, %rsp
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
.L1526:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1525
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_414
.L1525:
	movq	-24(%rbp), %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	addq	$24, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	-16(%rbp), %rax
	pushq	%rax
	movq	-24(%rbp), %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-16(%rbp), %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	subq	$8, %rsp
	movl	$0, %eax
	call	convert_integer_constant
	addq	$8, %rsp
	addq	$16, %rsp
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_414
.L1484:
	movq	-8(%rbp), %rax
	addq	$48, %rax
	movslq	(%rax), %rdx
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
	testq	%rax, %rax
	je	.L1528
	movq	-8(%rbp), %rax
	addq	$48, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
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
	call	sema_var_at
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
	jne	.L1531
	movq	-64(%rbp), %rax
	addq	$24, %rax
	movzbl	(%rax), %edx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	xorq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L1531:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1530
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_414
.L1530:
	movq	-24(%rbp), %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	-16(%rbp), %rax
	pushq	%rax
	movq	-64(%rbp), %rax
	addq	$32, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_414
.L1528:
	movq	-8(%rbp), %rax
	addq	$56, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	addq	$56, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	movl	$0, %eax
	call	strlen
	addq	$8, %rsp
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
	call	ptvar_find
	addq	$16, %rsp
	movq	%rax, -72(%rbp)
	movq	-72(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1533
	movq	-72(%rbp), %rax
	addq	$32, %rax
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
	je	.L1535
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_414
.L1535:
	movq	-24(%rbp), %rax
	pushq	%rax
	movq	-72(%rbp), %rax
	addq	$8, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	-16(%rbp), %rax
	pushq	%rax
	movq	-72(%rbp), %rax
	addq	$40, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_414
.L1533:
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_414
.L1485:
	movq	-8(%rbp), %rax
	addq	$56, %rax
	addq	$8, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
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
	call	eval_typed_const_int
	addq	$8, %rsp
	addq	$24, %rsp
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
	je	.L1537
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_414
.L1537:
	movq	-8(%rbp), %rax
	addq	$56, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -80(%rbp)
	movslq	-80(%rbp), %rax
	pushq	%rax
	movq	$31, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1539
	movq	-24(%rbp), %rax
	pushq	%rax
	movq	$6, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	movl	$0, %eax
	call	type_make
	addq	$8, %rsp
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	-16(%rbp), %rax
	pushq	%rax
	movq	-16(%rbp), %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	xorq	$1, %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_414
.L1539:
	movq	-24(%rbp), %rax
	pushq	%rax
	movq	-24(%rbp), %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	movl	$0, %eax
	call	integer_promote
	addq	$8, %rsp
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movslq	-80(%rbp), %rax
	pushq	%rax
	movq	$29, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1540
	movq	-16(%rbp), %rax
	pushq	%rax
	movq	$0, %rax
	pushq	%rax
	movq	-16(%rbp), %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rcx
	popq	%rax
	subq	%rcx, %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	jmp	.L1541
.L1540:
	movslq	-80(%rbp), %rax
	pushq	%rax
	movq	$30, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1542
	jmp	.L1543
.L1542:
	movslq	-80(%rbp), %rax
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
	je	.L1544
	movq	-16(%rbp), %rax
	pushq	%rax
	movq	-16(%rbp), %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	notq	%rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	jmp	.L1545
.L1544:
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_414
.L1545:
.L1543:
.L1541:
	movq	-16(%rbp), %rax
	pushq	%rax
	movq	-24(%rbp), %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-16(%rbp), %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	subq	$8, %rsp
	movl	$0, %eax
	call	convert_integer_constant
	addq	$8, %rsp
	addq	$16, %rsp
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_414
.L1486:
	movq	-8(%rbp), %rax
	addq	$56, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -120(%rbp)
	movq	-8(%rbp), %rax
	addq	$56, %rax
	addq	$8, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	leaq	-88(%rbp), %rax
	pushq	%rax
	leaq	-104(%rbp), %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	eval_typed_const_int
	addq	$8, %rsp
	addq	$24, %rsp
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
	je	.L1547
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_414
.L1547:
	movslq	-120(%rbp), %rax
	pushq	%rax
	movq	$27, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1551
	movq	-88(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	xorq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L1551:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L1550
	movslq	-120(%rbp), %rax
	pushq	%rax
	movq	$28, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1552
	movq	-88(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L1552:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L1550:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1549
	movq	-24(%rbp), %rax
	pushq	%rax
	movq	$6, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	movl	$0, %eax
	call	type_make
	addq	$8, %rsp
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	-16(%rbp), %rax
	pushq	%rax
	movslq	-120(%rbp), %rax
	pushq	%rax
	movq	$28, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_414
.L1549:
	movq	-8(%rbp), %rax
	addq	$56, %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	leaq	-96(%rbp), %rax
	pushq	%rax
	leaq	-112(%rbp), %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	eval_typed_const_int
	addq	$8, %rsp
	addq	$24, %rsp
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
	je	.L1554
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_414
.L1554:
	movq	$0, %rax
	movq	%rax, -128(%rbp)
	movslq	-120(%rbp), %rax
	pushq	%rax
	movq	$16, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L1557
	movslq	-120(%rbp), %rax
	pushq	%rax
	movq	$17, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L1557:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1555
	leaq	-128(%rbp), %rax
	pushq	%rax
	movq	-104(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	movl	$0, %eax
	call	integer_promote
	addq	$8, %rsp
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	jmp	.L1556
.L1555:
	movslq	-120(%rbp), %rax
	pushq	%rax
	movq	$27, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1560
	movslq	-120(%rbp), %rax
	pushq	%rax
	movq	$28, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L1560:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1559
	leaq	-128(%rbp), %rax
	pushq	%rax
	movq	-104(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	movl	$0, %eax
	call	integer_promote
	addq	$8, %rsp
	pushq	%rax
	movq	-112(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	integer_promote
	addq	$8, %rsp
	addq	$8, %rsp
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	subq	$8, %rsp
	movl	$0, %eax
	call	usual_arith
	addq	$8, %rsp
	addq	$16, %rsp
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
.L1559:
.L1556:
	movslq	-120(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-128(%rbp), %rax
	pushq	%rax
	movq	-88(%rbp), %rax
	pushq	%rax
	movq	-96(%rbp), %rax
	pushq	%rax
	movq	-16(%rbp), %rax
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
	je	.L1562
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_414
.L1562:
	movslq	-120(%rbp), %rax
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
	je	.L1567
	movslq	-120(%rbp), %rax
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
.L1567:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L1566
	movslq	-120(%rbp), %rax
	pushq	%rax
	movq	$27, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L1566:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L1565
	movslq	-120(%rbp), %rax
	pushq	%rax
	movq	$28, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L1565:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1563
	movq	-24(%rbp), %rax
	pushq	%rax
	movq	$6, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	movl	$0, %eax
	call	type_make
	addq	$8, %rsp
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	jmp	.L1564
.L1563:
	movq	-24(%rbp), %rax
	pushq	%rax
	movq	-128(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
.L1564:
	movq	-16(%rbp), %rax
	pushq	%rax
	movq	-24(%rbp), %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-16(%rbp), %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	subq	$8, %rsp
	movl	$0, %eax
	call	convert_integer_constant
	addq	$8, %rsp
	addq	$16, %rsp
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_414
.L1487:
	movq	-8(%rbp), %rax
	addq	$16, %rax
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
	jne	.L1570
	movq	-8(%rbp), %rax
	addq	$56, %rax
	addq	$32, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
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
.L1570:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1569
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_414
.L1569:
	movq	-8(%rbp), %rax
	addq	$56, %rax
	addq	$32, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rcx
	imulq	$8, %rcx, %rcx
	pushq	%rcx
	movq	-8(%rbp), %rax
	addq	$56, %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	popq	%rcx
	addq	%rcx, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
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
	call	eval_typed_const_int
	addq	$8, %rsp
	addq	$24, %rsp
	movq	%rax, %rdx
	testq	%rdx, %rdx
	setne	%dl
	movzbq	%dl, %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_414
.L1488:
	movq	-8(%rbp), %rax
	addq	$56, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	leaq	-136(%rbp), %rax
	pushq	%rax
	leaq	-160(%rbp), %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	eval_typed_const_int
	addq	$8, %rsp
	addq	$24, %rsp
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
	jne	.L1574
	movq	-8(%rbp), %rax
	addq	$56, %rax
	addq	$8, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	leaq	-144(%rbp), %rax
	pushq	%rax
	leaq	-168(%rbp), %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	eval_typed_const_int
	addq	$8, %rsp
	addq	$24, %rsp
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
.L1574:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L1573
	movq	-8(%rbp), %rax
	addq	$56, %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	leaq	-152(%rbp), %rax
	pushq	%rax
	leaq	-176(%rbp), %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	eval_typed_const_int
	addq	$8, %rsp
	addq	$24, %rsp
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
.L1573:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1572
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_414
.L1572:
	movq	-24(%rbp), %rax
	pushq	%rax
	movq	-168(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	movl	$0, %eax
	call	integer_promote
	addq	$8, %rsp
	pushq	%rax
	movq	-176(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	integer_promote
	addq	$8, %rsp
	addq	$8, %rsp
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	subq	$8, %rsp
	movl	$0, %eax
	call	usual_arith
	addq	$8, %rsp
	addq	$16, %rsp
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	-16(%rbp), %rax
	pushq	%rax
	movq	-24(%rbp), %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-136(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1575
	movq	-144(%rbp), %rax
	jmp	.L1576
.L1575:
	movq	-152(%rbp), %rax
.L1576:
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	subq	$8, %rsp
	movl	$0, %eax
	call	convert_integer_constant
	addq	$8, %rsp
	addq	$16, %rsp
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_414
.L1489:
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_414
.L1478:
.Lepi_414:
	leave
	ret
	.size	eval_typed_const_int, .-eval_typed_const_int
	.text
	.globl	eval_const_int
	.type	eval_const_int, @function
eval_const_int:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$32, %rsp
	movq	%rdi, %rax
	movq	%rax, -8(%rbp)
	movq	%rsi, %rax
	movq	%rax, -16(%rbp)
	movq	$0, %rax
	movq	%rax, -32(%rbp)
	movq	-8(%rbp), %rax
	pushq	%rax
	leaq	-24(%rbp), %rax
	pushq	%rax
	leaq	-32(%rbp), %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	eval_typed_const_int
	addq	$8, %rsp
	addq	$24, %rsp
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
	je	.L1578
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_415
.L1578:
	movq	-16(%rbp), %rax
	pushq	%rax
	movq	-24(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_415
.Lepi_415:
	leave
	ret
	.size	eval_const_int, .-eval_const_int
	.text
	.type	parse_static_assert_rest, @function
parse_static_assert_rest:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$32, %rsp
	movq	%rdi, %rax
	movq	%rax, -8(%rbp)
	movq	%rsi, %rax
	movq	%rax, -16(%rbp)
	leaq	.LC6(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	expect_punct
	addq	$8, %rsp
	addq	$8, %rsp
	movl	$0, %eax
	call	parse_assignment
	addq	$0, %rsp
	movq	%rax, -24(%rbp)
	leaq	.LC36(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	accept_punct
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
	je	.L1580
	leaq	g_cur(%rip), %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$5, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1582
	leaq	g_cur(%rip), %rax
	addq	$4, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	leaq	g_cur(%rip), %rax
	addq	$8, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	leaq	.LC174(%rip), %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	diag_error
	addq	$8, %rsp
	addq	$24, %rsp
.L1582:
.L1583:
	leaq	g_cur(%rip), %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$5, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1584
	movl	$0, %eax
	call	next_token
	addq	$0, %rsp
	jmp	.L1583
.L1584:
.L1580:
	leaq	.LC7(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	expect_punct
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	.LC27(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	expect_punct
	addq	$8, %rsp
	addq	$8, %rsp
	movq	$1, %rax
	pushq	%rax
	movq	$96, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	xcalloc
	addq	$16, %rsp
	movq	%rax, -32(%rbp)
	movq	-32(%rbp), %rax
	pushq	%rax
	movq	$14, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	movq	-32(%rbp), %rax
	addq	$4, %rax
	pushq	%rax
	movslq	-8(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	movq	-32(%rbp), %rax
	addq	$8, %rax
	pushq	%rax
	movslq	-16(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	movq	-32(%rbp), %rax
	addq	$32, %rax
	pushq	%rax
	movq	-24(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	-32(%rbp), %rax
	jmp	.Lepi_416
.Lepi_416:
	leave
	ret
	.size	parse_static_assert_rest, .-parse_static_assert_rest
	.text
	.type	parse_substatement, @function
parse_substatement:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$16, %rsp
	movl	$0, %eax
	call	parse_stmt
	addq	$0, %rsp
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
	jne	.L1587
	movq	-8(%rbp), %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$11, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L1587:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1586
	movq	-8(%rbp), %rax
	jmp	.Lepi_417
.L1586:
	movl	$0, %eax
	call	mk_block
	addq	$0, %rsp
	movq	%rax, -16(%rbp)
	movq	-16(%rbp), %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	block_add
	addq	$16, %rsp
.L1588:
	movq	-8(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1590
	movq	-8(%rbp), %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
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
.L1590:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1589
	leaq	-8(%rbp), %rax
	pushq	%rax
	subq	$8, %rsp
	movl	$0, %eax
	call	parse_stmt
	addq	$8, %rsp
	addq	$0, %rsp
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	-8(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1592
	movq	-16(%rbp), %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	block_add
	addq	$16, %rsp
.L1592:
	jmp	.L1588
.L1589:
	movq	-16(%rbp), %rax
	jmp	.Lepi_417
.Lepi_417:
	leave
	ret
	.size	parse_substatement, .-parse_substatement
	.text
	.type	parse_stmt, @function
parse_stmt:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$1632, %rsp
	leaq	g_cur(%rip), %rax
	addq	$4, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -8(%rbp)
	leaq	g_cur(%rip), %rax
	addq	$8, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -16(%rbp)
	movl	$0, %eax
	call	skip_attributes
	addq	$0, %rsp
	leaq	.LC175(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	check_kw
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
	jne	.L1597
	leaq	.LC167(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	check_kw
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
.L1597:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1596
	movslq	g_parse_switch_depth(%rip), %rax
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
.L1596:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1595
	movzbl	g_in_switch_top(%rip), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	xorq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L1595:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1594
	leaq	g_cur(%rip), %rax
	addq	$4, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -24(%rbp)
	leaq	g_cur(%rip), %rax
	addq	$8, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -32(%rbp)
	leaq	.LC167(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	check_kw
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
	movq	%rax, -40(%rbp)
	movl	$0, %eax
	call	next_token
	addq	$0, %rsp
	movq	$0, %rax
	movq	%rax, -48(%rbp)
	movzbl	-40(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	xorq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1599
	movl	$0, %eax
	call	parse_assignment
	addq	$0, %rsp
	movq	%rax, -56(%rbp)
	movq	-56(%rbp), %rax
	pushq	%rax
	leaq	-48(%rbp), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	eval_const_int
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
	je	.L1601
	movslq	-24(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movslq	-32(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	leaq	.LC176(%rip), %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	diag_error
	addq	$8, %rsp
	addq	$24, %rsp
.L1601:
.L1599:
	leaq	.LC29(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	expect_punct
	addq	$8, %rsp
	addq	$8, %rsp
	movq	$1, %rax
	pushq	%rax
	movq	$96, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	xcalloc
	addq	$16, %rsp
	movq	%rax, -64(%rbp)
	movq	-64(%rbp), %rax
	pushq	%rax
	movq	$13, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	movq	-64(%rbp), %rax
	addq	$4, %rax
	pushq	%rax
	movslq	-24(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	movq	-64(%rbp), %rax
	addq	$8, %rax
	pushq	%rax
	movslq	-32(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	movq	-64(%rbp), %rax
	addq	$32, %rax
	addq	$8, %rax
	pushq	%rax
	movzbl	-40(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, %rdx
	popq	%rax
	movb	%dl, (%rax)
	movq	%rdx, %rax
	movq	-64(%rbp), %rax
	addq	$32, %rax
	pushq	%rax
	movq	-48(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	-64(%rbp), %rax
	addq	$32, %rax
	addq	$28, %rax
	pushq	%rax
	movq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, %rdx
	popq	%rax
	movb	%dl, (%rax)
	movq	%rdx, %rax
	movq	-64(%rbp), %rax
	addq	$32, %rax
	addq	$32, %rax
	pushq	%rax
	leaq	g_case_label_no(%rip), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	movq	-64(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	switch_pending_add
	addq	$8, %rsp
	addq	$8, %rsp
	movl	$0, %eax
	call	parse_stmt
	addq	$0, %rsp
	movq	%rax, -72(%rbp)
	movq	-72(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1603
	movq	-64(%rbp), %rax
	addq	$32, %rax
	addq	$16, %rax
	pushq	%rax
	movq	-64(%rbp), %rax
	addq	$32, %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$8, %rax
	pushq	%rax
	movq	-64(%rbp), %rax
	addq	$32, %rax
	addq	$24, %rax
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
	movq	-64(%rbp), %rax
	addq	$32, %rax
	addq	$24, %rax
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
	movq	-64(%rbp), %rax
	addq	$32, %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	popq	%rcx
	addq	%rcx, %rax
	pushq	%rax
	movq	-72(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
.L1603:
	movq	-64(%rbp), %rax
	jmp	.Lepi_418
.L1594:
	leaq	.LC27(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	check_punct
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
	je	.L1605
	movl	$0, %eax
	call	next_token
	addq	$0, %rsp
	movq	$1, %rax
	pushq	%rax
	movq	$96, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	xcalloc
	addq	$16, %rsp
	movq	%rax, -80(%rbp)
	movq	-80(%rbp), %rax
	pushq	%rax
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	movq	-80(%rbp), %rax
	addq	$4, %rax
	pushq	%rax
	movslq	-8(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	movq	-80(%rbp), %rax
	addq	$8, %rax
	pushq	%rax
	movslq	-16(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	movq	-80(%rbp), %rax
	addq	$32, %rax
	pushq	%rax
	movq	$0, %rax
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
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	movl	$0, %eax
	call	mk_int
	addq	$24, %rsp
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	-80(%rbp), %rax
	jmp	.Lepi_418
.L1605:
	leaq	.LC19(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	check_punct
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
	je	.L1607
	movl	$0, %eax
	call	parse_block
	addq	$0, %rsp
	jmp	.Lepi_418
.L1607:
	leaq	.LC177(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	accept_kw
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
	je	.L1609
	movl	$0, %eax
	call	mk_block
	addq	$0, %rsp
	movq	%rax, -88(%rbp)
	movq	-88(%rbp), %rax
	addq	$24, %rax
	pushq	%rax
	movq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, %rdx
	popq	%rax
	movb	%dl, (%rax)
	movq	%rdx, %rax
	movq	-88(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	parse_typedef
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, %rdx
	testq	%rdx, %rdx
	setne	%dl
	movzbq	%dl, %rdx
	movq	%rdx, %rax
	movq	-88(%rbp), %rax
	jmp	.Lepi_418
.L1609:
	leaq	.LC22(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	accept_kw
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
	jne	.L1612
	leaq	.LC23(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	accept_kw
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
.L1612:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1611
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
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	parse_static_assert_rest
	addq	$16, %rsp
	jmp	.Lepi_418
.L1611:
	leaq	.LC178(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	accept_kw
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
	je	.L1614
	movq	$1, %rax
	pushq	%rax
	movq	$96, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	xcalloc
	addq	$16, %rsp
	movq	%rax, -96(%rbp)
	movq	-96(%rbp), %rax
	pushq	%rax
	movq	$7, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	movq	-96(%rbp), %rax
	addq	$4, %rax
	pushq	%rax
	movslq	-8(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	movq	-96(%rbp), %rax
	addq	$8, %rax
	pushq	%rax
	movslq	-16(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	leaq	.LC27(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	check_punct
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
	je	.L1615
	movl	$0, %eax
	call	next_token
	addq	$0, %rsp
	jmp	.L1616
.L1615:
	movq	-96(%rbp), %rax
	addq	$32, %rax
	pushq	%rax
	subq	$8, %rsp
	movl	$0, %eax
	call	parse_expr
	addq	$8, %rsp
	addq	$0, %rsp
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	leaq	.LC27(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	expect_punct
	addq	$8, %rsp
	addq	$8, %rsp
.L1616:
	movq	-96(%rbp), %rax
	jmp	.Lepi_418
.L1614:
	leaq	.LC179(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	accept_kw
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
	je	.L1618
	leaq	.LC27(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	expect_punct
	addq	$8, %rsp
	addq	$8, %rsp
	movq	$1, %rax
	pushq	%rax
	movq	$96, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	xcalloc
	addq	$16, %rsp
	movq	%rax, -104(%rbp)
	movq	-104(%rbp), %rax
	pushq	%rax
	movq	$8, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	movq	-104(%rbp), %rax
	addq	$4, %rax
	pushq	%rax
	movslq	-8(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	movq	-104(%rbp), %rax
	addq	$8, %rax
	pushq	%rax
	movslq	-16(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	movq	-104(%rbp), %rax
	jmp	.Lepi_418
.L1618:
	leaq	.LC180(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	accept_kw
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
	je	.L1620
	leaq	.LC27(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	expect_punct
	addq	$8, %rsp
	addq	$8, %rsp
	movq	$1, %rax
	pushq	%rax
	movq	$96, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	xcalloc
	addq	$16, %rsp
	movq	%rax, -112(%rbp)
	movq	-112(%rbp), %rax
	pushq	%rax
	movq	$9, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	movq	-112(%rbp), %rax
	addq	$4, %rax
	pushq	%rax
	movslq	-8(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	movq	-112(%rbp), %rax
	addq	$8, %rax
	pushq	%rax
	movslq	-16(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	movq	-112(%rbp), %rax
	jmp	.Lepi_418
.L1620:
	leaq	.LC181(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	accept_kw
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
	je	.L1622
	movl	$0, %eax
	call	eat_ident
	addq	$0, %rsp
	movq	%rax, -120(%rbp)
	leaq	.LC27(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	expect_punct
	addq	$8, %rsp
	addq	$8, %rsp
	movq	$1, %rax
	pushq	%rax
	movq	$96, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	xcalloc
	addq	$16, %rsp
	movq	%rax, -128(%rbp)
	movq	-128(%rbp), %rax
	pushq	%rax
	movq	$10, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	movq	-128(%rbp), %rax
	addq	$4, %rax
	pushq	%rax
	movslq	-8(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	movq	-128(%rbp), %rax
	addq	$8, %rax
	pushq	%rax
	movslq	-16(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	movq	-128(%rbp), %rax
	addq	$32, %rax
	pushq	%rax
	movq	-120(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	-128(%rbp), %rax
	jmp	.Lepi_418
.L1622:
	leaq	.LC182(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	accept_kw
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
	je	.L1624
	leaq	.LC6(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	expect_punct
	addq	$8, %rsp
	addq	$8, %rsp
	movl	$0, %eax
	call	parse_expr
	addq	$0, %rsp
	movq	%rax, -136(%rbp)
	leaq	.LC7(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	expect_punct
	addq	$8, %rsp
	addq	$8, %rsp
	movl	$0, %eax
	call	parse_substatement
	addq	$0, %rsp
	movq	%rax, -144(%rbp)
	movq	$0, %rax
	movq	%rax, -152(%rbp)
	leaq	.LC183(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	accept_kw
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
	je	.L1626
	leaq	-152(%rbp), %rax
	pushq	%rax
	subq	$8, %rsp
	movl	$0, %eax
	call	parse_substatement
	addq	$8, %rsp
	addq	$0, %rsp
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
.L1626:
	movq	$1, %rax
	pushq	%rax
	movq	$96, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	xcalloc
	addq	$16, %rsp
	movq	%rax, -160(%rbp)
	movq	-160(%rbp), %rax
	pushq	%rax
	movq	$3, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	movq	-160(%rbp), %rax
	addq	$4, %rax
	pushq	%rax
	movslq	-8(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	movq	-160(%rbp), %rax
	addq	$8, %rax
	pushq	%rax
	movslq	-16(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	movq	-160(%rbp), %rax
	addq	$32, %rax
	pushq	%rax
	movq	-136(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	-160(%rbp), %rax
	addq	$32, %rax
	addq	$8, %rax
	pushq	%rax
	movq	-144(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	-160(%rbp), %rax
	addq	$32, %rax
	addq	$16, %rax
	pushq	%rax
	movq	-152(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	-160(%rbp), %rax
	jmp	.Lepi_418
.L1624:
	leaq	.LC184(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	accept_kw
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
	je	.L1628
	leaq	.LC6(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	expect_punct
	addq	$8, %rsp
	addq	$8, %rsp
	movl	$0, %eax
	call	parse_expr
	addq	$0, %rsp
	movq	%rax, -168(%rbp)
	leaq	.LC7(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	expect_punct
	addq	$8, %rsp
	addq	$8, %rsp
	movl	$0, %eax
	call	parse_substatement
	addq	$0, %rsp
	movq	%rax, -176(%rbp)
	movq	$1, %rax
	pushq	%rax
	movq	$96, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	xcalloc
	addq	$16, %rsp
	movq	%rax, -184(%rbp)
	movq	-184(%rbp), %rax
	pushq	%rax
	movq	$4, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	movq	-184(%rbp), %rax
	addq	$4, %rax
	pushq	%rax
	movslq	-8(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	movq	-184(%rbp), %rax
	addq	$8, %rax
	pushq	%rax
	movslq	-16(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	movq	-184(%rbp), %rax
	addq	$32, %rax
	pushq	%rax
	movq	-168(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	-184(%rbp), %rax
	addq	$32, %rax
	addq	$8, %rax
	pushq	%rax
	movq	-176(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	-184(%rbp), %rax
	jmp	.Lepi_418
.L1628:
	leaq	.LC185(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	accept_kw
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
	je	.L1630
	movl	$0, %eax
	call	parse_substatement
	addq	$0, %rsp
	movq	%rax, -192(%rbp)
	leaq	.LC184(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	accept_kw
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
	je	.L1632
	leaq	g_cur(%rip), %rax
	addq	$4, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	leaq	g_cur(%rip), %rax
	addq	$8, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	leaq	.LC186(%rip), %rax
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
	jmp	.Lepi_418
.L1632:
	leaq	.LC6(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	expect_punct
	addq	$8, %rsp
	addq	$8, %rsp
	movl	$0, %eax
	call	parse_expr
	addq	$0, %rsp
	movq	%rax, -200(%rbp)
	leaq	.LC7(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	expect_punct
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	.LC27(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	expect_punct
	addq	$8, %rsp
	addq	$8, %rsp
	movq	$1, %rax
	pushq	%rax
	movq	$96, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	xcalloc
	addq	$16, %rsp
	movq	%rax, -208(%rbp)
	movq	-208(%rbp), %rax
	pushq	%rax
	movq	$6, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	movq	-208(%rbp), %rax
	addq	$4, %rax
	pushq	%rax
	movslq	-8(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	movq	-208(%rbp), %rax
	addq	$8, %rax
	pushq	%rax
	movslq	-16(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	movq	-208(%rbp), %rax
	addq	$32, %rax
	pushq	%rax
	movq	-200(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	-208(%rbp), %rax
	addq	$32, %rax
	addq	$8, %rax
	pushq	%rax
	movq	-192(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	-208(%rbp), %rax
	jmp	.Lepi_418
.L1630:
	leaq	.LC187(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	accept_kw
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
	je	.L1634
	movslq	g_n_ptvars(%rip), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -216(%rbp)
	leaq	.LC6(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	expect_punct
	addq	$8, %rsp
	addq	$8, %rsp
	movq	$0, %rax
	movq	%rax, -224(%rbp)
	movq	$0, %rax
	movq	%rax, -232(%rbp)
	movq	$0, %rax
	movq	%rax, -240(%rbp)
	leaq	.LC27(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	accept_punct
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
	je	.L1635
	leaq	-224(%rbp), %rax
	pushq	%rax
	movq	$0, %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	jmp	.L1636
.L1635:
	leaq	g_lx(%rip), %rax
	movq	0(%rax), %rdx
	movq	%rdx, -264(%rbp)
	movq	8(%rax), %rdx
	movq	%rdx, -256(%rbp)
	movq	16(%rax), %rdx
	movq	%rdx, -248(%rbp)
	leaq	g_cur(%rip), %rax
	movq	0(%rax), %rdx
	movq	%rdx, -808(%rbp)
	movq	8(%rax), %rdx
	movq	%rdx, -800(%rbp)
	movq	16(%rax), %rdx
	movq	%rdx, -792(%rbp)
	movq	24(%rax), %rdx
	movq	%rdx, -784(%rbp)
	movq	32(%rax), %rdx
	movq	%rdx, -776(%rbp)
	movq	40(%rax), %rdx
	movq	%rdx, -768(%rbp)
	movq	48(%rax), %rdx
	movq	%rdx, -760(%rbp)
	movq	56(%rax), %rdx
	movq	%rdx, -752(%rbp)
	movq	64(%rax), %rdx
	movq	%rdx, -744(%rbp)
	movq	72(%rax), %rdx
	movq	%rdx, -736(%rbp)
	movq	80(%rax), %rdx
	movq	%rdx, -728(%rbp)
	movq	88(%rax), %rdx
	movq	%rdx, -720(%rbp)
	movq	96(%rax), %rdx
	movq	%rdx, -712(%rbp)
	movq	104(%rax), %rdx
	movq	%rdx, -704(%rbp)
	movq	112(%rax), %rdx
	movq	%rdx, -696(%rbp)
	movq	120(%rax), %rdx
	movq	%rdx, -688(%rbp)
	movq	128(%rax), %rdx
	movq	%rdx, -680(%rbp)
	movq	136(%rax), %rdx
	movq	%rdx, -672(%rbp)
	movq	144(%rax), %rdx
	movq	%rdx, -664(%rbp)
	movq	152(%rax), %rdx
	movq	%rdx, -656(%rbp)
	movq	160(%rax), %rdx
	movq	%rdx, -648(%rbp)
	movq	168(%rax), %rdx
	movq	%rdx, -640(%rbp)
	movq	176(%rax), %rdx
	movq	%rdx, -632(%rbp)
	movq	184(%rax), %rdx
	movq	%rdx, -624(%rbp)
	movq	192(%rax), %rdx
	movq	%rdx, -616(%rbp)
	movq	200(%rax), %rdx
	movq	%rdx, -608(%rbp)
	movq	208(%rax), %rdx
	movq	%rdx, -600(%rbp)
	movq	216(%rax), %rdx
	movq	%rdx, -592(%rbp)
	movq	224(%rax), %rdx
	movq	%rdx, -584(%rbp)
	movq	232(%rax), %rdx
	movq	%rdx, -576(%rbp)
	movq	240(%rax), %rdx
	movq	%rdx, -568(%rbp)
	movq	248(%rax), %rdx
	movq	%rdx, -560(%rbp)
	movq	256(%rax), %rdx
	movq	%rdx, -552(%rbp)
	movq	264(%rax), %rdx
	movq	%rdx, -544(%rbp)
	movq	272(%rax), %rdx
	movq	%rdx, -536(%rbp)
	movq	280(%rax), %rdx
	movq	%rdx, -528(%rbp)
	movq	288(%rax), %rdx
	movq	%rdx, -520(%rbp)
	movq	296(%rax), %rdx
	movq	%rdx, -512(%rbp)
	movq	304(%rax), %rdx
	movq	%rdx, -504(%rbp)
	movq	312(%rax), %rdx
	movq	%rdx, -496(%rbp)
	movq	320(%rax), %rdx
	movq	%rdx, -488(%rbp)
	movq	328(%rax), %rdx
	movq	%rdx, -480(%rbp)
	movq	336(%rax), %rdx
	movq	%rdx, -472(%rbp)
	movq	344(%rax), %rdx
	movq	%rdx, -464(%rbp)
	movq	352(%rax), %rdx
	movq	%rdx, -456(%rbp)
	movq	360(%rax), %rdx
	movq	%rdx, -448(%rbp)
	movq	368(%rax), %rdx
	movq	%rdx, -440(%rbp)
	movq	376(%rax), %rdx
	movq	%rdx, -432(%rbp)
	movq	384(%rax), %rdx
	movq	%rdx, -424(%rbp)
	movq	392(%rax), %rdx
	movq	%rdx, -416(%rbp)
	movq	400(%rax), %rdx
	movq	%rdx, -408(%rbp)
	movq	408(%rax), %rdx
	movq	%rdx, -400(%rbp)
	movq	416(%rax), %rdx
	movq	%rdx, -392(%rbp)
	movq	424(%rax), %rdx
	movq	%rdx, -384(%rbp)
	movq	432(%rax), %rdx
	movq	%rdx, -376(%rbp)
	movq	440(%rax), %rdx
	movq	%rdx, -368(%rbp)
	movq	448(%rax), %rdx
	movq	%rdx, -360(%rbp)
	movq	456(%rax), %rdx
	movq	%rdx, -352(%rbp)
	movq	464(%rax), %rdx
	movq	%rdx, -344(%rbp)
	movq	472(%rax), %rdx
	movq	%rdx, -336(%rbp)
	movq	480(%rax), %rdx
	movq	%rdx, -328(%rbp)
	movq	488(%rax), %rdx
	movq	%rdx, -320(%rbp)
	movq	496(%rax), %rdx
	movq	%rdx, -312(%rbp)
	movq	504(%rax), %rdx
	movq	%rdx, -304(%rbp)
	movq	512(%rax), %rdx
	movq	%rdx, -296(%rbp)
	movq	520(%rax), %rdx
	movq	%rdx, -288(%rbp)
	movq	528(%rax), %rdx
	movq	%rdx, -280(%rbp)
	movq	536(%rax), %rdx
	movq	%rdx, -272(%rbp)
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	parse_alignment_specifiers
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -816(%rbp)
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	parse_type
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, -824(%rbp)
	movq	-824(%rbp), %rax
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
	je	.L1637
	leaq	-224(%rbp), %rax
	pushq	%rax
	movq	-824(%rbp), %rax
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
	movslq	-816(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	parse_alignment_specifiers
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	40(%rsp), %rdi
	movq	32(%rsp), %rsi
	movq	24(%rsp), %rdx
	movq	16(%rsp), %rcx
	movq	8(%rsp), %r8
	movq	0(%rsp), %r9
	subq	$8, %rsp
	movl	$0, %eax
	call	parse_decl_or_block_of_decls
	addq	$8, %rsp
	addq	$48, %rsp
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	-224(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	xorq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1640
	leaq	g_lx(%rip), %rax
	pushq	%rax
	leaq	-264(%rbp), %rax
	movq	%rax, %rsi
	popq	%rax
	movq	0(%rsi), %rdx
	movq	%rdx, 0(%rax)
	movq	8(%rsi), %rdx
	movq	%rdx, 8(%rax)
	movq	16(%rsi), %rdx
	movq	%rdx, 16(%rax)
	leaq	g_cur(%rip), %rax
	pushq	%rax
	leaq	-808(%rbp), %rax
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
	movq	72(%rsi), %rdx
	movq	%rdx, 72(%rax)
	movq	80(%rsi), %rdx
	movq	%rdx, 80(%rax)
	movq	88(%rsi), %rdx
	movq	%rdx, 88(%rax)
	movq	96(%rsi), %rdx
	movq	%rdx, 96(%rax)
	movq	104(%rsi), %rdx
	movq	%rdx, 104(%rax)
	movq	112(%rsi), %rdx
	movq	%rdx, 112(%rax)
	movq	120(%rsi), %rdx
	movq	%rdx, 120(%rax)
	movq	128(%rsi), %rdx
	movq	%rdx, 128(%rax)
	movq	136(%rsi), %rdx
	movq	%rdx, 136(%rax)
	movq	144(%rsi), %rdx
	movq	%rdx, 144(%rax)
	movq	152(%rsi), %rdx
	movq	%rdx, 152(%rax)
	movq	160(%rsi), %rdx
	movq	%rdx, 160(%rax)
	movq	168(%rsi), %rdx
	movq	%rdx, 168(%rax)
	movq	176(%rsi), %rdx
	movq	%rdx, 176(%rax)
	movq	184(%rsi), %rdx
	movq	%rdx, 184(%rax)
	movq	192(%rsi), %rdx
	movq	%rdx, 192(%rax)
	movq	200(%rsi), %rdx
	movq	%rdx, 200(%rax)
	movq	208(%rsi), %rdx
	movq	%rdx, 208(%rax)
	movq	216(%rsi), %rdx
	movq	%rdx, 216(%rax)
	movq	224(%rsi), %rdx
	movq	%rdx, 224(%rax)
	movq	232(%rsi), %rdx
	movq	%rdx, 232(%rax)
	movq	240(%rsi), %rdx
	movq	%rdx, 240(%rax)
	movq	248(%rsi), %rdx
	movq	%rdx, 248(%rax)
	movq	256(%rsi), %rdx
	movq	%rdx, 256(%rax)
	movq	264(%rsi), %rdx
	movq	%rdx, 264(%rax)
	movq	272(%rsi), %rdx
	movq	%rdx, 272(%rax)
	movq	280(%rsi), %rdx
	movq	%rdx, 280(%rax)
	movq	288(%rsi), %rdx
	movq	%rdx, 288(%rax)
	movq	296(%rsi), %rdx
	movq	%rdx, 296(%rax)
	movq	304(%rsi), %rdx
	movq	%rdx, 304(%rax)
	movq	312(%rsi), %rdx
	movq	%rdx, 312(%rax)
	movq	320(%rsi), %rdx
	movq	%rdx, 320(%rax)
	movq	328(%rsi), %rdx
	movq	%rdx, 328(%rax)
	movq	336(%rsi), %rdx
	movq	%rdx, 336(%rax)
	movq	344(%rsi), %rdx
	movq	%rdx, 344(%rax)
	movq	352(%rsi), %rdx
	movq	%rdx, 352(%rax)
	movq	360(%rsi), %rdx
	movq	%rdx, 360(%rax)
	movq	368(%rsi), %rdx
	movq	%rdx, 368(%rax)
	movq	376(%rsi), %rdx
	movq	%rdx, 376(%rax)
	movq	384(%rsi), %rdx
	movq	%rdx, 384(%rax)
	movq	392(%rsi), %rdx
	movq	%rdx, 392(%rax)
	movq	400(%rsi), %rdx
	movq	%rdx, 400(%rax)
	movq	408(%rsi), %rdx
	movq	%rdx, 408(%rax)
	movq	416(%rsi), %rdx
	movq	%rdx, 416(%rax)
	movq	424(%rsi), %rdx
	movq	%rdx, 424(%rax)
	movq	432(%rsi), %rdx
	movq	%rdx, 432(%rax)
	movq	440(%rsi), %rdx
	movq	%rdx, 440(%rax)
	movq	448(%rsi), %rdx
	movq	%rdx, 448(%rax)
	movq	456(%rsi), %rdx
	movq	%rdx, 456(%rax)
	movq	464(%rsi), %rdx
	movq	%rdx, 464(%rax)
	movq	472(%rsi), %rdx
	movq	%rdx, 472(%rax)
	movq	480(%rsi), %rdx
	movq	%rdx, 480(%rax)
	movq	488(%rsi), %rdx
	movq	%rdx, 488(%rax)
	movq	496(%rsi), %rdx
	movq	%rdx, 496(%rax)
	movq	504(%rsi), %rdx
	movq	%rdx, 504(%rax)
	movq	512(%rsi), %rdx
	movq	%rdx, 512(%rax)
	movq	520(%rsi), %rdx
	movq	%rdx, 520(%rax)
	movq	528(%rsi), %rdx
	movq	%rdx, 528(%rax)
	movq	536(%rsi), %rdx
	movq	%rdx, 536(%rax)
	leaq	-224(%rbp), %rax
	pushq	%rax
	movq	$1, %rax
	pushq	%rax
	movq	$96, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	subq	$8, %rsp
	movl	$0, %eax
	call	xcalloc
	addq	$8, %rsp
	addq	$16, %rsp
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	-224(%rbp), %rax
	pushq	%rax
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	movq	-224(%rbp), %rax
	addq	$4, %rax
	pushq	%rax
	movslq	-8(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	movq	-224(%rbp), %rax
	addq	$8, %rax
	pushq	%rax
	movslq	-16(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	movq	-224(%rbp), %rax
	addq	$32, %rax
	pushq	%rax
	subq	$8, %rsp
	movl	$0, %eax
	call	parse_expr
	addq	$8, %rsp
	addq	$0, %rsp
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	leaq	.LC27(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	expect_punct
	addq	$8, %rsp
	addq	$8, %rsp
.L1640:
	jmp	.L1638
.L1637:
	leaq	g_lx(%rip), %rax
	pushq	%rax
	leaq	-264(%rbp), %rax
	movq	%rax, %rsi
	popq	%rax
	movq	0(%rsi), %rdx
	movq	%rdx, 0(%rax)
	movq	8(%rsi), %rdx
	movq	%rdx, 8(%rax)
	movq	16(%rsi), %rdx
	movq	%rdx, 16(%rax)
	leaq	g_cur(%rip), %rax
	pushq	%rax
	leaq	-808(%rbp), %rax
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
	movq	72(%rsi), %rdx
	movq	%rdx, 72(%rax)
	movq	80(%rsi), %rdx
	movq	%rdx, 80(%rax)
	movq	88(%rsi), %rdx
	movq	%rdx, 88(%rax)
	movq	96(%rsi), %rdx
	movq	%rdx, 96(%rax)
	movq	104(%rsi), %rdx
	movq	%rdx, 104(%rax)
	movq	112(%rsi), %rdx
	movq	%rdx, 112(%rax)
	movq	120(%rsi), %rdx
	movq	%rdx, 120(%rax)
	movq	128(%rsi), %rdx
	movq	%rdx, 128(%rax)
	movq	136(%rsi), %rdx
	movq	%rdx, 136(%rax)
	movq	144(%rsi), %rdx
	movq	%rdx, 144(%rax)
	movq	152(%rsi), %rdx
	movq	%rdx, 152(%rax)
	movq	160(%rsi), %rdx
	movq	%rdx, 160(%rax)
	movq	168(%rsi), %rdx
	movq	%rdx, 168(%rax)
	movq	176(%rsi), %rdx
	movq	%rdx, 176(%rax)
	movq	184(%rsi), %rdx
	movq	%rdx, 184(%rax)
	movq	192(%rsi), %rdx
	movq	%rdx, 192(%rax)
	movq	200(%rsi), %rdx
	movq	%rdx, 200(%rax)
	movq	208(%rsi), %rdx
	movq	%rdx, 208(%rax)
	movq	216(%rsi), %rdx
	movq	%rdx, 216(%rax)
	movq	224(%rsi), %rdx
	movq	%rdx, 224(%rax)
	movq	232(%rsi), %rdx
	movq	%rdx, 232(%rax)
	movq	240(%rsi), %rdx
	movq	%rdx, 240(%rax)
	movq	248(%rsi), %rdx
	movq	%rdx, 248(%rax)
	movq	256(%rsi), %rdx
	movq	%rdx, 256(%rax)
	movq	264(%rsi), %rdx
	movq	%rdx, 264(%rax)
	movq	272(%rsi), %rdx
	movq	%rdx, 272(%rax)
	movq	280(%rsi), %rdx
	movq	%rdx, 280(%rax)
	movq	288(%rsi), %rdx
	movq	%rdx, 288(%rax)
	movq	296(%rsi), %rdx
	movq	%rdx, 296(%rax)
	movq	304(%rsi), %rdx
	movq	%rdx, 304(%rax)
	movq	312(%rsi), %rdx
	movq	%rdx, 312(%rax)
	movq	320(%rsi), %rdx
	movq	%rdx, 320(%rax)
	movq	328(%rsi), %rdx
	movq	%rdx, 328(%rax)
	movq	336(%rsi), %rdx
	movq	%rdx, 336(%rax)
	movq	344(%rsi), %rdx
	movq	%rdx, 344(%rax)
	movq	352(%rsi), %rdx
	movq	%rdx, 352(%rax)
	movq	360(%rsi), %rdx
	movq	%rdx, 360(%rax)
	movq	368(%rsi), %rdx
	movq	%rdx, 368(%rax)
	movq	376(%rsi), %rdx
	movq	%rdx, 376(%rax)
	movq	384(%rsi), %rdx
	movq	%rdx, 384(%rax)
	movq	392(%rsi), %rdx
	movq	%rdx, 392(%rax)
	movq	400(%rsi), %rdx
	movq	%rdx, 400(%rax)
	movq	408(%rsi), %rdx
	movq	%rdx, 408(%rax)
	movq	416(%rsi), %rdx
	movq	%rdx, 416(%rax)
	movq	424(%rsi), %rdx
	movq	%rdx, 424(%rax)
	movq	432(%rsi), %rdx
	movq	%rdx, 432(%rax)
	movq	440(%rsi), %rdx
	movq	%rdx, 440(%rax)
	movq	448(%rsi), %rdx
	movq	%rdx, 448(%rax)
	movq	456(%rsi), %rdx
	movq	%rdx, 456(%rax)
	movq	464(%rsi), %rdx
	movq	%rdx, 464(%rax)
	movq	472(%rsi), %rdx
	movq	%rdx, 472(%rax)
	movq	480(%rsi), %rdx
	movq	%rdx, 480(%rax)
	movq	488(%rsi), %rdx
	movq	%rdx, 488(%rax)
	movq	496(%rsi), %rdx
	movq	%rdx, 496(%rax)
	movq	504(%rsi), %rdx
	movq	%rdx, 504(%rax)
	movq	512(%rsi), %rdx
	movq	%rdx, 512(%rax)
	movq	520(%rsi), %rdx
	movq	%rdx, 520(%rax)
	movq	528(%rsi), %rdx
	movq	%rdx, 528(%rax)
	movq	536(%rsi), %rdx
	movq	%rdx, 536(%rax)
	leaq	-224(%rbp), %rax
	pushq	%rax
	movq	$1, %rax
	pushq	%rax
	movq	$96, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	subq	$8, %rsp
	movl	$0, %eax
	call	xcalloc
	addq	$8, %rsp
	addq	$16, %rsp
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	-224(%rbp), %rax
	pushq	%rax
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	movq	-224(%rbp), %rax
	addq	$4, %rax
	pushq	%rax
	movslq	-8(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	movq	-224(%rbp), %rax
	addq	$8, %rax
	pushq	%rax
	movslq	-16(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	movq	-224(%rbp), %rax
	addq	$32, %rax
	pushq	%rax
	subq	$8, %rsp
	movl	$0, %eax
	call	parse_expr
	addq	$8, %rsp
	addq	$0, %rsp
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	leaq	.LC27(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	expect_punct
	addq	$8, %rsp
	addq	$8, %rsp
.L1638:
.L1636:
	leaq	.LC27(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	accept_punct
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
	je	.L1641
	leaq	-232(%rbp), %rax
	pushq	%rax
	movq	$0, %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	jmp	.L1642
.L1641:
	leaq	.LC7(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	check_punct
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
	je	.L1644
	leaq	-232(%rbp), %rax
	pushq	%rax
	subq	$8, %rsp
	movl	$0, %eax
	call	parse_expr
	addq	$8, %rsp
	addq	$0, %rsp
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	leaq	.LC27(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	expect_punct
	addq	$8, %rsp
	addq	$8, %rsp
.L1644:
.L1642:
	leaq	.LC7(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	accept_punct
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
	je	.L1646
	leaq	-240(%rbp), %rax
	pushq	%rax
	subq	$8, %rsp
	movl	$0, %eax
	call	parse_expr
	addq	$8, %rsp
	addq	$0, %rsp
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	leaq	.LC7(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	expect_punct
	addq	$8, %rsp
	addq	$8, %rsp
.L1646:
	movl	$0, %eax
	call	parse_substatement
	addq	$0, %rsp
	movq	%rax, -832(%rbp)
	movq	$1, %rax
	pushq	%rax
	movq	$96, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	xcalloc
	addq	$16, %rsp
	movq	%rax, -840(%rbp)
	movq	-840(%rbp), %rax
	pushq	%rax
	movq	$5, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	movq	-840(%rbp), %rax
	addq	$4, %rax
	pushq	%rax
	movslq	-8(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	movq	-840(%rbp), %rax
	addq	$8, %rax
	pushq	%rax
	movslq	-16(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	movq	-840(%rbp), %rax
	addq	$32, %rax
	pushq	%rax
	movq	-224(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	-840(%rbp), %rax
	addq	$32, %rax
	addq	$8, %rax
	pushq	%rax
	movq	-232(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	-840(%rbp), %rax
	addq	$32, %rax
	addq	$16, %rax
	pushq	%rax
	movq	-240(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	-840(%rbp), %rax
	addq	$32, %rax
	addq	$24, %rax
	pushq	%rax
	movq	-832(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	leaq	g_n_ptvars(%rip), %rax
	pushq	%rax
	movslq	-216(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	movq	-840(%rbp), %rax
	jmp	.Lepi_418
.L1634:
	leaq	.LC188(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	accept_kw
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
	je	.L1648
	movslq	g_n_ptvars(%rip), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -848(%rbp)
	leaq	.LC6(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	expect_punct
	addq	$8, %rsp
	addq	$8, %rsp
	movl	$0, %eax
	call	parse_expr
	addq	$0, %rsp
	movq	%rax, -856(%rbp)
	leaq	.LC7(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	expect_punct
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	.LC19(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	expect_punct
	addq	$8, %rsp
	addq	$8, %rsp
	movslq	g_n_pending_cases(%rip), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -864(%rbp)
	movzbl	g_in_switch_top(%rip), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, -872(%rbp)
	leaq	g_parse_switch_depth(%rip), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
	movl	$0, %eax
	call	mk_block
	addq	$0, %rsp
	movq	%rax, -880(%rbp)
.L1649:
	leaq	.LC20(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	check_punct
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
	je	.L1650
	leaq	g_cur(%rip), %rax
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
	je	.L1652
	leaq	g_cur(%rip), %rax
	addq	$4, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	leaq	g_cur(%rip), %rax
	addq	$8, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	leaq	.LC189(%rip), %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	diag_error
	addq	$8, %rsp
	addq	$24, %rsp
	jmp	.L1650
.L1652:
	leaq	.LC175(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	check_kw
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
	jne	.L1655
	leaq	.LC167(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	check_kw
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
.L1655:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1654
	leaq	g_cur(%rip), %rax
	addq	$4, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -888(%rbp)
	leaq	g_cur(%rip), %rax
	addq	$8, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -896(%rbp)
	leaq	.LC167(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	check_kw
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
	movq	%rax, -904(%rbp)
	movl	$0, %eax
	call	next_token
	addq	$0, %rsp
	movq	$0, %rax
	movq	%rax, -912(%rbp)
	movzbl	-904(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	xorq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1657
	leaq	-912(%rbp), %rax
	pushq	%rax
	subq	$8, %rsp
	movl	$0, %eax
	call	parse_assignment
	addq	$8, %rsp
	addq	$0, %rsp
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
.L1657:
	leaq	.LC29(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	expect_punct
	addq	$8, %rsp
	addq	$8, %rsp
	movq	$1, %rax
	pushq	%rax
	movq	$96, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	xcalloc
	addq	$16, %rsp
	movq	%rax, -920(%rbp)
	movq	-920(%rbp), %rax
	pushq	%rax
	movq	$13, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	movq	-920(%rbp), %rax
	addq	$4, %rax
	pushq	%rax
	movslq	-888(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	movq	-920(%rbp), %rax
	addq	$8, %rax
	pushq	%rax
	movslq	-896(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	movq	$0, %rax
	movq	%rax, -928(%rbp)
	movzbl	-904(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	xorq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1660
	movq	-912(%rbp), %rax
	pushq	%rax
	leaq	-928(%rbp), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	eval_const_int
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
.L1660:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1659
	movq	-920(%rbp), %rax
	addq	$4, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-920(%rbp), %rax
	addq	$8, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	leaq	.LC176(%rip), %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	diag_error
	addq	$8, %rsp
	addq	$24, %rsp
.L1659:
	movq	-920(%rbp), %rax
	addq	$32, %rax
	addq	$8, %rax
	pushq	%rax
	movzbl	-904(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, %rdx
	popq	%rax
	movb	%dl, (%rax)
	movq	%rdx, %rax
	movq	-920(%rbp), %rax
	addq	$32, %rax
	pushq	%rax
	movq	-928(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	leaq	g_in_switch_top(%rip), %rax
	pushq	%rax
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, %rdx
	popq	%rax
	movb	%dl, (%rax)
	movq	%rdx, %rax
.L1661:
	leaq	.LC175(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	check_kw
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
	je	.L1665
	leaq	.LC167(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	check_kw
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
.L1665:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1664
	leaq	.LC20(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	check_punct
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
.L1664:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1663
	leaq	g_cur(%rip), %rax
	movslq	(%rax), %rdx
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
.L1663:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1662
	movl	$0, %eax
	call	parse_stmt
	addq	$0, %rsp
	movq	%rax, -936(%rbp)
	movq	-936(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1667
	movq	-920(%rbp), %rax
	addq	$32, %rax
	addq	$16, %rax
	pushq	%rax
	movq	-920(%rbp), %rax
	addq	$32, %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$8, %rax
	pushq	%rax
	movq	-920(%rbp), %rax
	addq	$32, %rax
	addq	$24, %rax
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
	movq	-920(%rbp), %rax
	addq	$32, %rax
	addq	$24, %rax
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
	movq	-920(%rbp), %rax
	addq	$32, %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	popq	%rcx
	addq	%rcx, %rax
	pushq	%rax
	movq	-936(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
.L1667:
	jmp	.L1661
.L1662:
	leaq	g_in_switch_top(%rip), %rax
	pushq	%rax
	movzbl	-872(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, %rdx
	popq	%rax
	movb	%dl, (%rax)
	movq	%rdx, %rax
	movq	-880(%rbp), %rax
	pushq	%rax
	movq	-920(%rbp), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	block_add
	addq	$16, %rsp
	jmp	.L1649
.L1654:
	leaq	g_in_switch_top(%rip), %rax
	pushq	%rax
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, %rdx
	popq	%rax
	movb	%dl, (%rax)
	movq	%rdx, %rax
	movl	$0, %eax
	call	parse_stmt
	addq	$0, %rsp
	movq	%rax, -944(%rbp)
	leaq	g_in_switch_top(%rip), %rax
	pushq	%rax
	movzbl	-872(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, %rdx
	popq	%rax
	movb	%dl, (%rax)
	movq	%rdx, %rax
	movq	-944(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1669
	movq	-880(%rbp), %rax
	pushq	%rax
	movq	-944(%rbp), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	block_add
	addq	$16, %rsp
.L1669:
	jmp	.L1649
.L1650:
	leaq	.LC20(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	expect_punct
	addq	$8, %rsp
	addq	$8, %rsp
	movslq	-864(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -952(%rbp)
.L1670:
	movslq	-952(%rbp), %rax
	pushq	%rax
	movslq	g_n_pending_cases(%rip), %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setl	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1671
	movq	$1, %rax
	pushq	%rax
	movq	$96, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	xcalloc
	addq	$16, %rsp
	movq	%rax, -960(%rbp)
	movq	-960(%rbp), %rax
	pushq	%rax
	movslq	-952(%rbp), %rax
	movq	%rax, %rcx
	imulq	$8, %rcx, %rcx
	pushq	%rcx
	movq	g_pending_cases(%rip), %rax
	popq	%rcx
	addq	%rcx, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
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
	movq	72(%rsi), %rdx
	movq	%rdx, 72(%rax)
	movq	80(%rsi), %rdx
	movq	%rdx, 80(%rax)
	movq	88(%rsi), %rdx
	movq	%rdx, 88(%rax)
	movq	-960(%rbp), %rax
	addq	$32, %rax
	addq	$16, %rax
	pushq	%rax
	movq	$0, %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	-960(%rbp), %rax
	addq	$32, %rax
	addq	$24, %rax
	pushq	%rax
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	movq	-880(%rbp), %rax
	pushq	%rax
	movq	-960(%rbp), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	block_add
	addq	$16, %rsp
.L1672:
	leaq	-952(%rbp), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
	jmp	.L1670
.L1671:
	leaq	g_n_pending_cases(%rip), %rax
	pushq	%rax
	movslq	-864(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	leaq	g_parse_switch_depth(%rip), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	subq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
	movq	$1, %rax
	pushq	%rax
	movq	$96, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	xcalloc
	addq	$16, %rsp
	movq	%rax, -968(%rbp)
	movq	-968(%rbp), %rax
	pushq	%rax
	movq	$12, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	movq	-968(%rbp), %rax
	addq	$4, %rax
	pushq	%rax
	movslq	-8(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	movq	-968(%rbp), %rax
	addq	$8, %rax
	pushq	%rax
	movslq	-16(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	movq	-968(%rbp), %rax
	addq	$32, %rax
	pushq	%rax
	movq	-856(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	-968(%rbp), %rax
	addq	$32, %rax
	addq	$8, %rax
	pushq	%rax
	movq	-880(%rbp), %rax
	addq	$32, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	-968(%rbp), %rax
	addq	$32, %rax
	addq	$16, %rax
	pushq	%rax
	movq	-880(%rbp), %rax
	addq	$32, %rax
	addq	$8, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	leaq	g_n_ptvars(%rip), %rax
	pushq	%rax
	movslq	-848(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	movq	-968(%rbp), %rax
	jmp	.Lepi_418
.L1648:
	movl	$0, %eax
	call	check_punct_next_is_colon
	addq	$0, %rsp
	movq	%rax, %rdx
	testq	%rdx, %rdx
	setne	%dl
	movzbq	%dl, %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1674
	movl	$0, %eax
	call	eat_ident
	addq	$0, %rsp
	movq	%rax, -976(%rbp)
	leaq	.LC29(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	expect_punct
	addq	$8, %rsp
	addq	$8, %rsp
	movq	$1, %rax
	pushq	%rax
	movq	$96, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	xcalloc
	addq	$16, %rsp
	movq	%rax, -984(%rbp)
	movq	-984(%rbp), %rax
	pushq	%rax
	movq	$11, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	movq	-984(%rbp), %rax
	addq	$4, %rax
	pushq	%rax
	movslq	-8(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	movq	-984(%rbp), %rax
	addq	$8, %rax
	pushq	%rax
	movslq	-16(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	movq	-984(%rbp), %rax
	addq	$32, %rax
	pushq	%rax
	movq	-976(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	-984(%rbp), %rax
	jmp	.Lepi_418
.L1674:
	leaq	g_lx(%rip), %rax
	movq	0(%rax), %rdx
	movq	%rdx, -1008(%rbp)
	movq	8(%rax), %rdx
	movq	%rdx, -1000(%rbp)
	movq	16(%rax), %rdx
	movq	%rdx, -992(%rbp)
	leaq	g_cur(%rip), %rax
	movq	0(%rax), %rdx
	movq	%rdx, -1552(%rbp)
	movq	8(%rax), %rdx
	movq	%rdx, -1544(%rbp)
	movq	16(%rax), %rdx
	movq	%rdx, -1536(%rbp)
	movq	24(%rax), %rdx
	movq	%rdx, -1528(%rbp)
	movq	32(%rax), %rdx
	movq	%rdx, -1520(%rbp)
	movq	40(%rax), %rdx
	movq	%rdx, -1512(%rbp)
	movq	48(%rax), %rdx
	movq	%rdx, -1504(%rbp)
	movq	56(%rax), %rdx
	movq	%rdx, -1496(%rbp)
	movq	64(%rax), %rdx
	movq	%rdx, -1488(%rbp)
	movq	72(%rax), %rdx
	movq	%rdx, -1480(%rbp)
	movq	80(%rax), %rdx
	movq	%rdx, -1472(%rbp)
	movq	88(%rax), %rdx
	movq	%rdx, -1464(%rbp)
	movq	96(%rax), %rdx
	movq	%rdx, -1456(%rbp)
	movq	104(%rax), %rdx
	movq	%rdx, -1448(%rbp)
	movq	112(%rax), %rdx
	movq	%rdx, -1440(%rbp)
	movq	120(%rax), %rdx
	movq	%rdx, -1432(%rbp)
	movq	128(%rax), %rdx
	movq	%rdx, -1424(%rbp)
	movq	136(%rax), %rdx
	movq	%rdx, -1416(%rbp)
	movq	144(%rax), %rdx
	movq	%rdx, -1408(%rbp)
	movq	152(%rax), %rdx
	movq	%rdx, -1400(%rbp)
	movq	160(%rax), %rdx
	movq	%rdx, -1392(%rbp)
	movq	168(%rax), %rdx
	movq	%rdx, -1384(%rbp)
	movq	176(%rax), %rdx
	movq	%rdx, -1376(%rbp)
	movq	184(%rax), %rdx
	movq	%rdx, -1368(%rbp)
	movq	192(%rax), %rdx
	movq	%rdx, -1360(%rbp)
	movq	200(%rax), %rdx
	movq	%rdx, -1352(%rbp)
	movq	208(%rax), %rdx
	movq	%rdx, -1344(%rbp)
	movq	216(%rax), %rdx
	movq	%rdx, -1336(%rbp)
	movq	224(%rax), %rdx
	movq	%rdx, -1328(%rbp)
	movq	232(%rax), %rdx
	movq	%rdx, -1320(%rbp)
	movq	240(%rax), %rdx
	movq	%rdx, -1312(%rbp)
	movq	248(%rax), %rdx
	movq	%rdx, -1304(%rbp)
	movq	256(%rax), %rdx
	movq	%rdx, -1296(%rbp)
	movq	264(%rax), %rdx
	movq	%rdx, -1288(%rbp)
	movq	272(%rax), %rdx
	movq	%rdx, -1280(%rbp)
	movq	280(%rax), %rdx
	movq	%rdx, -1272(%rbp)
	movq	288(%rax), %rdx
	movq	%rdx, -1264(%rbp)
	movq	296(%rax), %rdx
	movq	%rdx, -1256(%rbp)
	movq	304(%rax), %rdx
	movq	%rdx, -1248(%rbp)
	movq	312(%rax), %rdx
	movq	%rdx, -1240(%rbp)
	movq	320(%rax), %rdx
	movq	%rdx, -1232(%rbp)
	movq	328(%rax), %rdx
	movq	%rdx, -1224(%rbp)
	movq	336(%rax), %rdx
	movq	%rdx, -1216(%rbp)
	movq	344(%rax), %rdx
	movq	%rdx, -1208(%rbp)
	movq	352(%rax), %rdx
	movq	%rdx, -1200(%rbp)
	movq	360(%rax), %rdx
	movq	%rdx, -1192(%rbp)
	movq	368(%rax), %rdx
	movq	%rdx, -1184(%rbp)
	movq	376(%rax), %rdx
	movq	%rdx, -1176(%rbp)
	movq	384(%rax), %rdx
	movq	%rdx, -1168(%rbp)
	movq	392(%rax), %rdx
	movq	%rdx, -1160(%rbp)
	movq	400(%rax), %rdx
	movq	%rdx, -1152(%rbp)
	movq	408(%rax), %rdx
	movq	%rdx, -1144(%rbp)
	movq	416(%rax), %rdx
	movq	%rdx, -1136(%rbp)
	movq	424(%rax), %rdx
	movq	%rdx, -1128(%rbp)
	movq	432(%rax), %rdx
	movq	%rdx, -1120(%rbp)
	movq	440(%rax), %rdx
	movq	%rdx, -1112(%rbp)
	movq	448(%rax), %rdx
	movq	%rdx, -1104(%rbp)
	movq	456(%rax), %rdx
	movq	%rdx, -1096(%rbp)
	movq	464(%rax), %rdx
	movq	%rdx, -1088(%rbp)
	movq	472(%rax), %rdx
	movq	%rdx, -1080(%rbp)
	movq	480(%rax), %rdx
	movq	%rdx, -1072(%rbp)
	movq	488(%rax), %rdx
	movq	%rdx, -1064(%rbp)
	movq	496(%rax), %rdx
	movq	%rdx, -1056(%rbp)
	movq	504(%rax), %rdx
	movq	%rdx, -1048(%rbp)
	movq	512(%rax), %rdx
	movq	%rdx, -1040(%rbp)
	movq	520(%rax), %rdx
	movq	%rdx, -1032(%rbp)
	movq	528(%rax), %rdx
	movq	%rdx, -1024(%rbp)
	movq	536(%rax), %rdx
	movq	%rdx, -1016(%rbp)
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	parse_alignment_specifiers
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -1560(%rbp)
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, -1568(%rbp)
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, -1576(%rbp)
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, -1584(%rbp)
.L1675:
	leaq	-1560(%rbp), %rax
	pushq	%rax
	movslq	-1560(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	movl	$0, %eax
	call	parse_alignment_specifiers
	addq	$8, %rsp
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
	leaq	.LC190(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	accept_kw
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
	je	.L1679
	leaq	-1568(%rbp), %rax
	pushq	%rax
	movq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, %rdx
	popq	%rax
	movb	%dl, (%rax)
	movq	%rdx, %rax
	jmp	.L1677
.L1679:
	leaq	.LC191(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	check_kw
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
	je	.L1681
	movl	$0, %eax
	call	next_token
	addq	$0, %rsp
	leaq	-1576(%rbp), %rax
	pushq	%rax
	movq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, %rdx
	popq	%rax
	movb	%dl, (%rax)
	movq	%rdx, %rax
	jmp	.L1677
.L1681:
	leaq	.LC192(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	check_kw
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
	jne	.L1685
	leaq	.LC193(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	check_kw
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
.L1685:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L1684
	leaq	.LC194(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	check_kw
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
.L1684:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1683
	leaq	-1584(%rbp), %rax
	pushq	%rax
	movzbl	-1584(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L1686
	leaq	.LC192(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	movl	$0, %eax
	call	check_kw
	addq	$8, %rsp
	movq	%rax, %rdx
	testq	%rdx, %rdx
	setne	%dl
	movzbq	%dl, %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L1686:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, %rdx
	popq	%rax
	movb	%dl, (%rax)
	movq	%rdx, %rax
	movl	$0, %eax
	call	next_token
	addq	$0, %rsp
	jmp	.L1677
.L1683:
	jmp	.L1676
.L1677:
	jmp	.L1675
.L1676:
	movq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	parse_type
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, -1592(%rbp)
	movq	-1592(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1688
	leaq	-1560(%rbp), %rax
	pushq	%rax
	movslq	-1560(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	movl	$0, %eax
	call	parse_alignment_specifiers
	addq	$8, %rsp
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
.L1688:
	movq	-1592(%rbp), %rax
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
	je	.L1691
	leaq	.LC27(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	check_punct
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
.L1691:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1690
	movl	$0, %eax
	call	next_token
	addq	$0, %rsp
	movq	$1, %rax
	pushq	%rax
	movq	$96, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	xcalloc
	addq	$16, %rsp
	movq	%rax, -1600(%rbp)
	movq	-1600(%rbp), %rax
	pushq	%rax
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	movq	-1600(%rbp), %rax
	addq	$4, %rax
	pushq	%rax
	movslq	-8(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	movq	-1600(%rbp), %rax
	addq	$8, %rax
	pushq	%rax
	movslq	-16(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	movq	-1600(%rbp), %rax
	addq	$32, %rax
	pushq	%rax
	movq	$0, %rax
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
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	movl	$0, %eax
	call	mk_int
	addq	$24, %rsp
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	leaq	g_constexpr_mode(%rip), %rax
	pushq	%rax
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, %rdx
	popq	%rax
	movb	%dl, (%rax)
	movq	%rdx, %rax
	movq	-1600(%rbp), %rax
	jmp	.Lepi_418
.L1690:
	movq	-1592(%rbp), %rax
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
	je	.L1692
	leaq	g_constexpr_mode(%rip), %rax
	pushq	%rax
	movzbl	-1568(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, %rdx
	popq	%rax
	movb	%dl, (%rax)
	movq	%rdx, %rax
	movq	-1592(%rbp), %rax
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
	movzbl	-1576(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	pushq	%rax
	movzbl	-1584(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	pushq	%rax
	movslq	-1560(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	40(%rsp), %rdi
	movq	32(%rsp), %rsi
	movq	24(%rsp), %rdx
	movq	16(%rsp), %rcx
	movq	8(%rsp), %r8
	movq	0(%rsp), %r9
	movl	$0, %eax
	call	parse_decl_or_block_of_decls
	addq	$48, %rsp
	movq	%rax, -1608(%rbp)
	leaq	g_constexpr_mode(%rip), %rax
	pushq	%rax
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, %rdx
	popq	%rax
	movb	%dl, (%rax)
	movq	%rdx, %rax
	movq	-1608(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1695
	movq	-1608(%rbp), %rax
	jmp	.Lepi_418
.L1695:
	leaq	g_lx(%rip), %rax
	pushq	%rax
	leaq	-1008(%rbp), %rax
	movq	%rax, %rsi
	popq	%rax
	movq	0(%rsi), %rdx
	movq	%rdx, 0(%rax)
	movq	8(%rsi), %rdx
	movq	%rdx, 8(%rax)
	movq	16(%rsi), %rdx
	movq	%rdx, 16(%rax)
	leaq	g_cur(%rip), %rax
	pushq	%rax
	leaq	-1552(%rbp), %rax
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
	movq	72(%rsi), %rdx
	movq	%rdx, 72(%rax)
	movq	80(%rsi), %rdx
	movq	%rdx, 80(%rax)
	movq	88(%rsi), %rdx
	movq	%rdx, 88(%rax)
	movq	96(%rsi), %rdx
	movq	%rdx, 96(%rax)
	movq	104(%rsi), %rdx
	movq	%rdx, 104(%rax)
	movq	112(%rsi), %rdx
	movq	%rdx, 112(%rax)
	movq	120(%rsi), %rdx
	movq	%rdx, 120(%rax)
	movq	128(%rsi), %rdx
	movq	%rdx, 128(%rax)
	movq	136(%rsi), %rdx
	movq	%rdx, 136(%rax)
	movq	144(%rsi), %rdx
	movq	%rdx, 144(%rax)
	movq	152(%rsi), %rdx
	movq	%rdx, 152(%rax)
	movq	160(%rsi), %rdx
	movq	%rdx, 160(%rax)
	movq	168(%rsi), %rdx
	movq	%rdx, 168(%rax)
	movq	176(%rsi), %rdx
	movq	%rdx, 176(%rax)
	movq	184(%rsi), %rdx
	movq	%rdx, 184(%rax)
	movq	192(%rsi), %rdx
	movq	%rdx, 192(%rax)
	movq	200(%rsi), %rdx
	movq	%rdx, 200(%rax)
	movq	208(%rsi), %rdx
	movq	%rdx, 208(%rax)
	movq	216(%rsi), %rdx
	movq	%rdx, 216(%rax)
	movq	224(%rsi), %rdx
	movq	%rdx, 224(%rax)
	movq	232(%rsi), %rdx
	movq	%rdx, 232(%rax)
	movq	240(%rsi), %rdx
	movq	%rdx, 240(%rax)
	movq	248(%rsi), %rdx
	movq	%rdx, 248(%rax)
	movq	256(%rsi), %rdx
	movq	%rdx, 256(%rax)
	movq	264(%rsi), %rdx
	movq	%rdx, 264(%rax)
	movq	272(%rsi), %rdx
	movq	%rdx, 272(%rax)
	movq	280(%rsi), %rdx
	movq	%rdx, 280(%rax)
	movq	288(%rsi), %rdx
	movq	%rdx, 288(%rax)
	movq	296(%rsi), %rdx
	movq	%rdx, 296(%rax)
	movq	304(%rsi), %rdx
	movq	%rdx, 304(%rax)
	movq	312(%rsi), %rdx
	movq	%rdx, 312(%rax)
	movq	320(%rsi), %rdx
	movq	%rdx, 320(%rax)
	movq	328(%rsi), %rdx
	movq	%rdx, 328(%rax)
	movq	336(%rsi), %rdx
	movq	%rdx, 336(%rax)
	movq	344(%rsi), %rdx
	movq	%rdx, 344(%rax)
	movq	352(%rsi), %rdx
	movq	%rdx, 352(%rax)
	movq	360(%rsi), %rdx
	movq	%rdx, 360(%rax)
	movq	368(%rsi), %rdx
	movq	%rdx, 368(%rax)
	movq	376(%rsi), %rdx
	movq	%rdx, 376(%rax)
	movq	384(%rsi), %rdx
	movq	%rdx, 384(%rax)
	movq	392(%rsi), %rdx
	movq	%rdx, 392(%rax)
	movq	400(%rsi), %rdx
	movq	%rdx, 400(%rax)
	movq	408(%rsi), %rdx
	movq	%rdx, 408(%rax)
	movq	416(%rsi), %rdx
	movq	%rdx, 416(%rax)
	movq	424(%rsi), %rdx
	movq	%rdx, 424(%rax)
	movq	432(%rsi), %rdx
	movq	%rdx, 432(%rax)
	movq	440(%rsi), %rdx
	movq	%rdx, 440(%rax)
	movq	448(%rsi), %rdx
	movq	%rdx, 448(%rax)
	movq	456(%rsi), %rdx
	movq	%rdx, 456(%rax)
	movq	464(%rsi), %rdx
	movq	%rdx, 464(%rax)
	movq	472(%rsi), %rdx
	movq	%rdx, 472(%rax)
	movq	480(%rsi), %rdx
	movq	%rdx, 480(%rax)
	movq	488(%rsi), %rdx
	movq	%rdx, 488(%rax)
	movq	496(%rsi), %rdx
	movq	%rdx, 496(%rax)
	movq	504(%rsi), %rdx
	movq	%rdx, 504(%rax)
	movq	512(%rsi), %rdx
	movq	%rdx, 512(%rax)
	movq	520(%rsi), %rdx
	movq	%rdx, 520(%rax)
	movq	528(%rsi), %rdx
	movq	%rdx, 528(%rax)
	movq	536(%rsi), %rdx
	movq	%rdx, 536(%rax)
	jmp	.L1693
.L1692:
	leaq	g_lx(%rip), %rax
	pushq	%rax
	leaq	-1008(%rbp), %rax
	movq	%rax, %rsi
	popq	%rax
	movq	0(%rsi), %rdx
	movq	%rdx, 0(%rax)
	movq	8(%rsi), %rdx
	movq	%rdx, 8(%rax)
	movq	16(%rsi), %rdx
	movq	%rdx, 16(%rax)
	leaq	g_cur(%rip), %rax
	pushq	%rax
	leaq	-1552(%rbp), %rax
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
	movq	72(%rsi), %rdx
	movq	%rdx, 72(%rax)
	movq	80(%rsi), %rdx
	movq	%rdx, 80(%rax)
	movq	88(%rsi), %rdx
	movq	%rdx, 88(%rax)
	movq	96(%rsi), %rdx
	movq	%rdx, 96(%rax)
	movq	104(%rsi), %rdx
	movq	%rdx, 104(%rax)
	movq	112(%rsi), %rdx
	movq	%rdx, 112(%rax)
	movq	120(%rsi), %rdx
	movq	%rdx, 120(%rax)
	movq	128(%rsi), %rdx
	movq	%rdx, 128(%rax)
	movq	136(%rsi), %rdx
	movq	%rdx, 136(%rax)
	movq	144(%rsi), %rdx
	movq	%rdx, 144(%rax)
	movq	152(%rsi), %rdx
	movq	%rdx, 152(%rax)
	movq	160(%rsi), %rdx
	movq	%rdx, 160(%rax)
	movq	168(%rsi), %rdx
	movq	%rdx, 168(%rax)
	movq	176(%rsi), %rdx
	movq	%rdx, 176(%rax)
	movq	184(%rsi), %rdx
	movq	%rdx, 184(%rax)
	movq	192(%rsi), %rdx
	movq	%rdx, 192(%rax)
	movq	200(%rsi), %rdx
	movq	%rdx, 200(%rax)
	movq	208(%rsi), %rdx
	movq	%rdx, 208(%rax)
	movq	216(%rsi), %rdx
	movq	%rdx, 216(%rax)
	movq	224(%rsi), %rdx
	movq	%rdx, 224(%rax)
	movq	232(%rsi), %rdx
	movq	%rdx, 232(%rax)
	movq	240(%rsi), %rdx
	movq	%rdx, 240(%rax)
	movq	248(%rsi), %rdx
	movq	%rdx, 248(%rax)
	movq	256(%rsi), %rdx
	movq	%rdx, 256(%rax)
	movq	264(%rsi), %rdx
	movq	%rdx, 264(%rax)
	movq	272(%rsi), %rdx
	movq	%rdx, 272(%rax)
	movq	280(%rsi), %rdx
	movq	%rdx, 280(%rax)
	movq	288(%rsi), %rdx
	movq	%rdx, 288(%rax)
	movq	296(%rsi), %rdx
	movq	%rdx, 296(%rax)
	movq	304(%rsi), %rdx
	movq	%rdx, 304(%rax)
	movq	312(%rsi), %rdx
	movq	%rdx, 312(%rax)
	movq	320(%rsi), %rdx
	movq	%rdx, 320(%rax)
	movq	328(%rsi), %rdx
	movq	%rdx, 328(%rax)
	movq	336(%rsi), %rdx
	movq	%rdx, 336(%rax)
	movq	344(%rsi), %rdx
	movq	%rdx, 344(%rax)
	movq	352(%rsi), %rdx
	movq	%rdx, 352(%rax)
	movq	360(%rsi), %rdx
	movq	%rdx, 360(%rax)
	movq	368(%rsi), %rdx
	movq	%rdx, 368(%rax)
	movq	376(%rsi), %rdx
	movq	%rdx, 376(%rax)
	movq	384(%rsi), %rdx
	movq	%rdx, 384(%rax)
	movq	392(%rsi), %rdx
	movq	%rdx, 392(%rax)
	movq	400(%rsi), %rdx
	movq	%rdx, 400(%rax)
	movq	408(%rsi), %rdx
	movq	%rdx, 408(%rax)
	movq	416(%rsi), %rdx
	movq	%rdx, 416(%rax)
	movq	424(%rsi), %rdx
	movq	%rdx, 424(%rax)
	movq	432(%rsi), %rdx
	movq	%rdx, 432(%rax)
	movq	440(%rsi), %rdx
	movq	%rdx, 440(%rax)
	movq	448(%rsi), %rdx
	movq	%rdx, 448(%rax)
	movq	456(%rsi), %rdx
	movq	%rdx, 456(%rax)
	movq	464(%rsi), %rdx
	movq	%rdx, 464(%rax)
	movq	472(%rsi), %rdx
	movq	%rdx, 472(%rax)
	movq	480(%rsi), %rdx
	movq	%rdx, 480(%rax)
	movq	488(%rsi), %rdx
	movq	%rdx, 488(%rax)
	movq	496(%rsi), %rdx
	movq	%rdx, 496(%rax)
	movq	504(%rsi), %rdx
	movq	%rdx, 504(%rax)
	movq	512(%rsi), %rdx
	movq	%rdx, 512(%rax)
	movq	520(%rsi), %rdx
	movq	%rdx, 520(%rax)
	movq	528(%rsi), %rdx
	movq	%rdx, 528(%rax)
	movq	536(%rsi), %rdx
	movq	%rdx, 536(%rax)
.L1693:
	movl	$0, %eax
	call	parse_expr
	addq	$0, %rsp
	movq	%rax, -1616(%rbp)
	leaq	.LC27(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	expect_punct
	addq	$8, %rsp
	addq	$8, %rsp
	movq	$1, %rax
	pushq	%rax
	movq	$96, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	xcalloc
	addq	$16, %rsp
	movq	%rax, -1624(%rbp)
	movq	-1624(%rbp), %rax
	pushq	%rax
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	movq	-1624(%rbp), %rax
	addq	$4, %rax
	pushq	%rax
	movslq	-8(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	movq	-1624(%rbp), %rax
	addq	$8, %rax
	pushq	%rax
	movslq	-16(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	movq	-1624(%rbp), %rax
	addq	$32, %rax
	pushq	%rax
	movq	-1616(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	-1624(%rbp), %rax
	jmp	.Lepi_418
.Lepi_418:
	leave
	ret
	.size	parse_stmt, .-parse_stmt
	.text
	.type	parse_params_after_lparen, @function
parse_params_after_lparen:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$1264, %rsp
	movq	%rdi, %rax
	movq	%rax, -8(%rbp)
	movq	%rsi, %rax
	movq	%rax, -16(%rbp)
	movq	%rdx, %rax
	movq	%rax, -24(%rbp)
	movq	%rcx, %rax
	movq	%rax, -32(%rbp)
	movslq	g_n_ptvars(%rip), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -40(%rbp)
	movq	$1, %rax
	pushq	%rax
	movq	$88, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	xcalloc
	addq	$16, %rsp
	movq	%rax, -48(%rbp)
	movq	-48(%rbp), %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	-48(%rbp), %rax
	addq	$8, %rax
	pushq	%rax
	movq	-16(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	-48(%rbp), %rax
	addq	$76, %rax
	pushq	%rax
	movslq	-24(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	movq	-48(%rbp), %rax
	addq	$80, %rax
	pushq	%rax
	movslq	-32(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	leaq	.LC7(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	check_punct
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
	je	.L1697
.L1698:
	movl	$0, %eax
	call	skip_attributes
	addq	$0, %rsp
	leaq	.LC195(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	check_punct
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
	je	.L1702
	movl	$0, %eax
	call	next_token
	addq	$0, %rsp
	movq	-48(%rbp), %rax
	addq	$60, %rax
	pushq	%rax
	movq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, %rdx
	popq	%rax
	movb	%dl, (%rax)
	movq	%rdx, %rax
	jmp	.L1699
.L1702:
	leaq	.LC70(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	check_kw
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
	je	.L1704
	leaq	g_lx(%rip), %rax
	movq	0(%rax), %rdx
	movq	%rdx, -72(%rbp)
	movq	8(%rax), %rdx
	movq	%rdx, -64(%rbp)
	movq	16(%rax), %rdx
	movq	%rdx, -56(%rbp)
	leaq	g_cur(%rip), %rax
	movq	0(%rax), %rdx
	movq	%rdx, -616(%rbp)
	movq	8(%rax), %rdx
	movq	%rdx, -608(%rbp)
	movq	16(%rax), %rdx
	movq	%rdx, -600(%rbp)
	movq	24(%rax), %rdx
	movq	%rdx, -592(%rbp)
	movq	32(%rax), %rdx
	movq	%rdx, -584(%rbp)
	movq	40(%rax), %rdx
	movq	%rdx, -576(%rbp)
	movq	48(%rax), %rdx
	movq	%rdx, -568(%rbp)
	movq	56(%rax), %rdx
	movq	%rdx, -560(%rbp)
	movq	64(%rax), %rdx
	movq	%rdx, -552(%rbp)
	movq	72(%rax), %rdx
	movq	%rdx, -544(%rbp)
	movq	80(%rax), %rdx
	movq	%rdx, -536(%rbp)
	movq	88(%rax), %rdx
	movq	%rdx, -528(%rbp)
	movq	96(%rax), %rdx
	movq	%rdx, -520(%rbp)
	movq	104(%rax), %rdx
	movq	%rdx, -512(%rbp)
	movq	112(%rax), %rdx
	movq	%rdx, -504(%rbp)
	movq	120(%rax), %rdx
	movq	%rdx, -496(%rbp)
	movq	128(%rax), %rdx
	movq	%rdx, -488(%rbp)
	movq	136(%rax), %rdx
	movq	%rdx, -480(%rbp)
	movq	144(%rax), %rdx
	movq	%rdx, -472(%rbp)
	movq	152(%rax), %rdx
	movq	%rdx, -464(%rbp)
	movq	160(%rax), %rdx
	movq	%rdx, -456(%rbp)
	movq	168(%rax), %rdx
	movq	%rdx, -448(%rbp)
	movq	176(%rax), %rdx
	movq	%rdx, -440(%rbp)
	movq	184(%rax), %rdx
	movq	%rdx, -432(%rbp)
	movq	192(%rax), %rdx
	movq	%rdx, -424(%rbp)
	movq	200(%rax), %rdx
	movq	%rdx, -416(%rbp)
	movq	208(%rax), %rdx
	movq	%rdx, -408(%rbp)
	movq	216(%rax), %rdx
	movq	%rdx, -400(%rbp)
	movq	224(%rax), %rdx
	movq	%rdx, -392(%rbp)
	movq	232(%rax), %rdx
	movq	%rdx, -384(%rbp)
	movq	240(%rax), %rdx
	movq	%rdx, -376(%rbp)
	movq	248(%rax), %rdx
	movq	%rdx, -368(%rbp)
	movq	256(%rax), %rdx
	movq	%rdx, -360(%rbp)
	movq	264(%rax), %rdx
	movq	%rdx, -352(%rbp)
	movq	272(%rax), %rdx
	movq	%rdx, -344(%rbp)
	movq	280(%rax), %rdx
	movq	%rdx, -336(%rbp)
	movq	288(%rax), %rdx
	movq	%rdx, -328(%rbp)
	movq	296(%rax), %rdx
	movq	%rdx, -320(%rbp)
	movq	304(%rax), %rdx
	movq	%rdx, -312(%rbp)
	movq	312(%rax), %rdx
	movq	%rdx, -304(%rbp)
	movq	320(%rax), %rdx
	movq	%rdx, -296(%rbp)
	movq	328(%rax), %rdx
	movq	%rdx, -288(%rbp)
	movq	336(%rax), %rdx
	movq	%rdx, -280(%rbp)
	movq	344(%rax), %rdx
	movq	%rdx, -272(%rbp)
	movq	352(%rax), %rdx
	movq	%rdx, -264(%rbp)
	movq	360(%rax), %rdx
	movq	%rdx, -256(%rbp)
	movq	368(%rax), %rdx
	movq	%rdx, -248(%rbp)
	movq	376(%rax), %rdx
	movq	%rdx, -240(%rbp)
	movq	384(%rax), %rdx
	movq	%rdx, -232(%rbp)
	movq	392(%rax), %rdx
	movq	%rdx, -224(%rbp)
	movq	400(%rax), %rdx
	movq	%rdx, -216(%rbp)
	movq	408(%rax), %rdx
	movq	%rdx, -208(%rbp)
	movq	416(%rax), %rdx
	movq	%rdx, -200(%rbp)
	movq	424(%rax), %rdx
	movq	%rdx, -192(%rbp)
	movq	432(%rax), %rdx
	movq	%rdx, -184(%rbp)
	movq	440(%rax), %rdx
	movq	%rdx, -176(%rbp)
	movq	448(%rax), %rdx
	movq	%rdx, -168(%rbp)
	movq	456(%rax), %rdx
	movq	%rdx, -160(%rbp)
	movq	464(%rax), %rdx
	movq	%rdx, -152(%rbp)
	movq	472(%rax), %rdx
	movq	%rdx, -144(%rbp)
	movq	480(%rax), %rdx
	movq	%rdx, -136(%rbp)
	movq	488(%rax), %rdx
	movq	%rdx, -128(%rbp)
	movq	496(%rax), %rdx
	movq	%rdx, -120(%rbp)
	movq	504(%rax), %rdx
	movq	%rdx, -112(%rbp)
	movq	512(%rax), %rdx
	movq	%rdx, -104(%rbp)
	movq	520(%rax), %rdx
	movq	%rdx, -96(%rbp)
	movq	528(%rax), %rdx
	movq	%rdx, -88(%rbp)
	movq	536(%rax), %rdx
	movq	%rdx, -80(%rbp)
	movl	$0, %eax
	call	next_token
	addq	$0, %rsp
	leaq	.LC7(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	check_punct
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
	je	.L1706
	jmp	.L1699
.L1706:
	leaq	g_lx(%rip), %rax
	pushq	%rax
	leaq	-72(%rbp), %rax
	movq	%rax, %rsi
	popq	%rax
	movq	0(%rsi), %rdx
	movq	%rdx, 0(%rax)
	movq	8(%rsi), %rdx
	movq	%rdx, 8(%rax)
	movq	16(%rsi), %rdx
	movq	%rdx, 16(%rax)
	leaq	g_cur(%rip), %rax
	pushq	%rax
	leaq	-616(%rbp), %rax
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
	movq	72(%rsi), %rdx
	movq	%rdx, 72(%rax)
	movq	80(%rsi), %rdx
	movq	%rdx, 80(%rax)
	movq	88(%rsi), %rdx
	movq	%rdx, 88(%rax)
	movq	96(%rsi), %rdx
	movq	%rdx, 96(%rax)
	movq	104(%rsi), %rdx
	movq	%rdx, 104(%rax)
	movq	112(%rsi), %rdx
	movq	%rdx, 112(%rax)
	movq	120(%rsi), %rdx
	movq	%rdx, 120(%rax)
	movq	128(%rsi), %rdx
	movq	%rdx, 128(%rax)
	movq	136(%rsi), %rdx
	movq	%rdx, 136(%rax)
	movq	144(%rsi), %rdx
	movq	%rdx, 144(%rax)
	movq	152(%rsi), %rdx
	movq	%rdx, 152(%rax)
	movq	160(%rsi), %rdx
	movq	%rdx, 160(%rax)
	movq	168(%rsi), %rdx
	movq	%rdx, 168(%rax)
	movq	176(%rsi), %rdx
	movq	%rdx, 176(%rax)
	movq	184(%rsi), %rdx
	movq	%rdx, 184(%rax)
	movq	192(%rsi), %rdx
	movq	%rdx, 192(%rax)
	movq	200(%rsi), %rdx
	movq	%rdx, 200(%rax)
	movq	208(%rsi), %rdx
	movq	%rdx, 208(%rax)
	movq	216(%rsi), %rdx
	movq	%rdx, 216(%rax)
	movq	224(%rsi), %rdx
	movq	%rdx, 224(%rax)
	movq	232(%rsi), %rdx
	movq	%rdx, 232(%rax)
	movq	240(%rsi), %rdx
	movq	%rdx, 240(%rax)
	movq	248(%rsi), %rdx
	movq	%rdx, 248(%rax)
	movq	256(%rsi), %rdx
	movq	%rdx, 256(%rax)
	movq	264(%rsi), %rdx
	movq	%rdx, 264(%rax)
	movq	272(%rsi), %rdx
	movq	%rdx, 272(%rax)
	movq	280(%rsi), %rdx
	movq	%rdx, 280(%rax)
	movq	288(%rsi), %rdx
	movq	%rdx, 288(%rax)
	movq	296(%rsi), %rdx
	movq	%rdx, 296(%rax)
	movq	304(%rsi), %rdx
	movq	%rdx, 304(%rax)
	movq	312(%rsi), %rdx
	movq	%rdx, 312(%rax)
	movq	320(%rsi), %rdx
	movq	%rdx, 320(%rax)
	movq	328(%rsi), %rdx
	movq	%rdx, 328(%rax)
	movq	336(%rsi), %rdx
	movq	%rdx, 336(%rax)
	movq	344(%rsi), %rdx
	movq	%rdx, 344(%rax)
	movq	352(%rsi), %rdx
	movq	%rdx, 352(%rax)
	movq	360(%rsi), %rdx
	movq	%rdx, 360(%rax)
	movq	368(%rsi), %rdx
	movq	%rdx, 368(%rax)
	movq	376(%rsi), %rdx
	movq	%rdx, 376(%rax)
	movq	384(%rsi), %rdx
	movq	%rdx, 384(%rax)
	movq	392(%rsi), %rdx
	movq	%rdx, 392(%rax)
	movq	400(%rsi), %rdx
	movq	%rdx, 400(%rax)
	movq	408(%rsi), %rdx
	movq	%rdx, 408(%rax)
	movq	416(%rsi), %rdx
	movq	%rdx, 416(%rax)
	movq	424(%rsi), %rdx
	movq	%rdx, 424(%rax)
	movq	432(%rsi), %rdx
	movq	%rdx, 432(%rax)
	movq	440(%rsi), %rdx
	movq	%rdx, 440(%rax)
	movq	448(%rsi), %rdx
	movq	%rdx, 448(%rax)
	movq	456(%rsi), %rdx
	movq	%rdx, 456(%rax)
	movq	464(%rsi), %rdx
	movq	%rdx, 464(%rax)
	movq	472(%rsi), %rdx
	movq	%rdx, 472(%rax)
	movq	480(%rsi), %rdx
	movq	%rdx, 480(%rax)
	movq	488(%rsi), %rdx
	movq	%rdx, 488(%rax)
	movq	496(%rsi), %rdx
	movq	%rdx, 496(%rax)
	movq	504(%rsi), %rdx
	movq	%rdx, 504(%rax)
	movq	512(%rsi), %rdx
	movq	%rdx, 512(%rax)
	movq	520(%rsi), %rdx
	movq	%rdx, 520(%rax)
	movq	528(%rsi), %rdx
	movq	%rdx, 528(%rax)
	movq	536(%rsi), %rdx
	movq	%rdx, 536(%rax)
.L1704:
	movq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	parse_type
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, -624(%rbp)
	movq	-624(%rbp), %rax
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
	je	.L1708
	leaq	g_cur(%rip), %rax
	addq	$4, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	leaq	g_cur(%rip), %rax
	addq	$8, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	leaq	.LC196(%rip), %rax
	pushq	%rax
	leaq	g_cur(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	movl	$0, %eax
	call	tok_len
	addq	$8, %rsp
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	leaq	g_cur(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	tok_text
	addq	$8, %rsp
	addq	$8, %rsp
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
.L1709:
	leaq	g_cur(%rip), %rax
	movslq	(%rax), %rdx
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
	je	.L1711
	leaq	.LC7(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	check_punct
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
.L1711:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1710
	movl	$0, %eax
	call	next_token
	addq	$0, %rsp
	jmp	.L1709
.L1710:
	jmp	.L1699
.L1708:
.L1712:
	leaq	.LC28(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	accept_punct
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
	je	.L1713
	leaq	-624(%rbp), %rax
	pushq	%rax
	movq	-624(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	movl	$0, %eax
	call	type_pointer_to
	addq	$8, %rsp
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	-624(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	parse_pointer_qualifiers
	addq	$8, %rsp
	addq	$8, %rsp
	jmp	.L1712
.L1713:
	movq	$0, %rax
	movq	%rax, -632(%rbp)
	movq	$0, %rax
	movq	%rax, -640(%rbp)
	movq	$0, %rax
	movq	%rax, -648(%rbp)
	leaq	.LC6(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	check_punct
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
	je	.L1715
	leaq	g_lx(%rip), %rax
	movq	0(%rax), %rdx
	movq	%rdx, -672(%rbp)
	movq	8(%rax), %rdx
	movq	%rdx, -664(%rbp)
	movq	16(%rax), %rdx
	movq	%rdx, -656(%rbp)
	leaq	g_cur(%rip), %rax
	movq	0(%rax), %rdx
	movq	%rdx, -1216(%rbp)
	movq	8(%rax), %rdx
	movq	%rdx, -1208(%rbp)
	movq	16(%rax), %rdx
	movq	%rdx, -1200(%rbp)
	movq	24(%rax), %rdx
	movq	%rdx, -1192(%rbp)
	movq	32(%rax), %rdx
	movq	%rdx, -1184(%rbp)
	movq	40(%rax), %rdx
	movq	%rdx, -1176(%rbp)
	movq	48(%rax), %rdx
	movq	%rdx, -1168(%rbp)
	movq	56(%rax), %rdx
	movq	%rdx, -1160(%rbp)
	movq	64(%rax), %rdx
	movq	%rdx, -1152(%rbp)
	movq	72(%rax), %rdx
	movq	%rdx, -1144(%rbp)
	movq	80(%rax), %rdx
	movq	%rdx, -1136(%rbp)
	movq	88(%rax), %rdx
	movq	%rdx, -1128(%rbp)
	movq	96(%rax), %rdx
	movq	%rdx, -1120(%rbp)
	movq	104(%rax), %rdx
	movq	%rdx, -1112(%rbp)
	movq	112(%rax), %rdx
	movq	%rdx, -1104(%rbp)
	movq	120(%rax), %rdx
	movq	%rdx, -1096(%rbp)
	movq	128(%rax), %rdx
	movq	%rdx, -1088(%rbp)
	movq	136(%rax), %rdx
	movq	%rdx, -1080(%rbp)
	movq	144(%rax), %rdx
	movq	%rdx, -1072(%rbp)
	movq	152(%rax), %rdx
	movq	%rdx, -1064(%rbp)
	movq	160(%rax), %rdx
	movq	%rdx, -1056(%rbp)
	movq	168(%rax), %rdx
	movq	%rdx, -1048(%rbp)
	movq	176(%rax), %rdx
	movq	%rdx, -1040(%rbp)
	movq	184(%rax), %rdx
	movq	%rdx, -1032(%rbp)
	movq	192(%rax), %rdx
	movq	%rdx, -1024(%rbp)
	movq	200(%rax), %rdx
	movq	%rdx, -1016(%rbp)
	movq	208(%rax), %rdx
	movq	%rdx, -1008(%rbp)
	movq	216(%rax), %rdx
	movq	%rdx, -1000(%rbp)
	movq	224(%rax), %rdx
	movq	%rdx, -992(%rbp)
	movq	232(%rax), %rdx
	movq	%rdx, -984(%rbp)
	movq	240(%rax), %rdx
	movq	%rdx, -976(%rbp)
	movq	248(%rax), %rdx
	movq	%rdx, -968(%rbp)
	movq	256(%rax), %rdx
	movq	%rdx, -960(%rbp)
	movq	264(%rax), %rdx
	movq	%rdx, -952(%rbp)
	movq	272(%rax), %rdx
	movq	%rdx, -944(%rbp)
	movq	280(%rax), %rdx
	movq	%rdx, -936(%rbp)
	movq	288(%rax), %rdx
	movq	%rdx, -928(%rbp)
	movq	296(%rax), %rdx
	movq	%rdx, -920(%rbp)
	movq	304(%rax), %rdx
	movq	%rdx, -912(%rbp)
	movq	312(%rax), %rdx
	movq	%rdx, -904(%rbp)
	movq	320(%rax), %rdx
	movq	%rdx, -896(%rbp)
	movq	328(%rax), %rdx
	movq	%rdx, -888(%rbp)
	movq	336(%rax), %rdx
	movq	%rdx, -880(%rbp)
	movq	344(%rax), %rdx
	movq	%rdx, -872(%rbp)
	movq	352(%rax), %rdx
	movq	%rdx, -864(%rbp)
	movq	360(%rax), %rdx
	movq	%rdx, -856(%rbp)
	movq	368(%rax), %rdx
	movq	%rdx, -848(%rbp)
	movq	376(%rax), %rdx
	movq	%rdx, -840(%rbp)
	movq	384(%rax), %rdx
	movq	%rdx, -832(%rbp)
	movq	392(%rax), %rdx
	movq	%rdx, -824(%rbp)
	movq	400(%rax), %rdx
	movq	%rdx, -816(%rbp)
	movq	408(%rax), %rdx
	movq	%rdx, -808(%rbp)
	movq	416(%rax), %rdx
	movq	%rdx, -800(%rbp)
	movq	424(%rax), %rdx
	movq	%rdx, -792(%rbp)
	movq	432(%rax), %rdx
	movq	%rdx, -784(%rbp)
	movq	440(%rax), %rdx
	movq	%rdx, -776(%rbp)
	movq	448(%rax), %rdx
	movq	%rdx, -768(%rbp)
	movq	456(%rax), %rdx
	movq	%rdx, -760(%rbp)
	movq	464(%rax), %rdx
	movq	%rdx, -752(%rbp)
	movq	472(%rax), %rdx
	movq	%rdx, -744(%rbp)
	movq	480(%rax), %rdx
	movq	%rdx, -736(%rbp)
	movq	488(%rax), %rdx
	movq	%rdx, -728(%rbp)
	movq	496(%rax), %rdx
	movq	%rdx, -720(%rbp)
	movq	504(%rax), %rdx
	movq	%rdx, -712(%rbp)
	movq	512(%rax), %rdx
	movq	%rdx, -704(%rbp)
	movq	520(%rax), %rdx
	movq	%rdx, -696(%rbp)
	movq	528(%rax), %rdx
	movq	%rdx, -688(%rbp)
	movq	536(%rax), %rdx
	movq	%rdx, -680(%rbp)
	movl	$0, %eax
	call	next_token
	addq	$0, %rsp
	leaq	.LC28(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	check_punct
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
	je	.L1716
	leaq	-648(%rbp), %rax
	pushq	%rax
	leaq	-640(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	movl	$0, %eax
	call	parse_grouped_pointer_chain
	addq	$8, %rsp
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	jmp	.L1717
.L1716:
	leaq	g_lx(%rip), %rax
	pushq	%rax
	leaq	-672(%rbp), %rax
	movq	%rax, %rsi
	popq	%rax
	movq	0(%rsi), %rdx
	movq	%rdx, 0(%rax)
	movq	8(%rsi), %rdx
	movq	%rdx, 8(%rax)
	movq	16(%rsi), %rdx
	movq	%rdx, 16(%rax)
	leaq	g_cur(%rip), %rax
	pushq	%rax
	leaq	-1216(%rbp), %rax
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
	movq	72(%rsi), %rdx
	movq	%rdx, 72(%rax)
	movq	80(%rsi), %rdx
	movq	%rdx, 80(%rax)
	movq	88(%rsi), %rdx
	movq	%rdx, 88(%rax)
	movq	96(%rsi), %rdx
	movq	%rdx, 96(%rax)
	movq	104(%rsi), %rdx
	movq	%rdx, 104(%rax)
	movq	112(%rsi), %rdx
	movq	%rdx, 112(%rax)
	movq	120(%rsi), %rdx
	movq	%rdx, 120(%rax)
	movq	128(%rsi), %rdx
	movq	%rdx, 128(%rax)
	movq	136(%rsi), %rdx
	movq	%rdx, 136(%rax)
	movq	144(%rsi), %rdx
	movq	%rdx, 144(%rax)
	movq	152(%rsi), %rdx
	movq	%rdx, 152(%rax)
	movq	160(%rsi), %rdx
	movq	%rdx, 160(%rax)
	movq	168(%rsi), %rdx
	movq	%rdx, 168(%rax)
	movq	176(%rsi), %rdx
	movq	%rdx, 176(%rax)
	movq	184(%rsi), %rdx
	movq	%rdx, 184(%rax)
	movq	192(%rsi), %rdx
	movq	%rdx, 192(%rax)
	movq	200(%rsi), %rdx
	movq	%rdx, 200(%rax)
	movq	208(%rsi), %rdx
	movq	%rdx, 208(%rax)
	movq	216(%rsi), %rdx
	movq	%rdx, 216(%rax)
	movq	224(%rsi), %rdx
	movq	%rdx, 224(%rax)
	movq	232(%rsi), %rdx
	movq	%rdx, 232(%rax)
	movq	240(%rsi), %rdx
	movq	%rdx, 240(%rax)
	movq	248(%rsi), %rdx
	movq	%rdx, 248(%rax)
	movq	256(%rsi), %rdx
	movq	%rdx, 256(%rax)
	movq	264(%rsi), %rdx
	movq	%rdx, 264(%rax)
	movq	272(%rsi), %rdx
	movq	%rdx, 272(%rax)
	movq	280(%rsi), %rdx
	movq	%rdx, 280(%rax)
	movq	288(%rsi), %rdx
	movq	%rdx, 288(%rax)
	movq	296(%rsi), %rdx
	movq	%rdx, 296(%rax)
	movq	304(%rsi), %rdx
	movq	%rdx, 304(%rax)
	movq	312(%rsi), %rdx
	movq	%rdx, 312(%rax)
	movq	320(%rsi), %rdx
	movq	%rdx, 320(%rax)
	movq	328(%rsi), %rdx
	movq	%rdx, 328(%rax)
	movq	336(%rsi), %rdx
	movq	%rdx, 336(%rax)
	movq	344(%rsi), %rdx
	movq	%rdx, 344(%rax)
	movq	352(%rsi), %rdx
	movq	%rdx, 352(%rax)
	movq	360(%rsi), %rdx
	movq	%rdx, 360(%rax)
	movq	368(%rsi), %rdx
	movq	%rdx, 368(%rax)
	movq	376(%rsi), %rdx
	movq	%rdx, 376(%rax)
	movq	384(%rsi), %rdx
	movq	%rdx, 384(%rax)
	movq	392(%rsi), %rdx
	movq	%rdx, 392(%rax)
	movq	400(%rsi), %rdx
	movq	%rdx, 400(%rax)
	movq	408(%rsi), %rdx
	movq	%rdx, 408(%rax)
	movq	416(%rsi), %rdx
	movq	%rdx, 416(%rax)
	movq	424(%rsi), %rdx
	movq	%rdx, 424(%rax)
	movq	432(%rsi), %rdx
	movq	%rdx, 432(%rax)
	movq	440(%rsi), %rdx
	movq	%rdx, 440(%rax)
	movq	448(%rsi), %rdx
	movq	%rdx, 448(%rax)
	movq	456(%rsi), %rdx
	movq	%rdx, 456(%rax)
	movq	464(%rsi), %rdx
	movq	%rdx, 464(%rax)
	movq	472(%rsi), %rdx
	movq	%rdx, 472(%rax)
	movq	480(%rsi), %rdx
	movq	%rdx, 480(%rax)
	movq	488(%rsi), %rdx
	movq	%rdx, 488(%rax)
	movq	496(%rsi), %rdx
	movq	%rdx, 496(%rax)
	movq	504(%rsi), %rdx
	movq	%rdx, 504(%rax)
	movq	512(%rsi), %rdx
	movq	%rdx, 512(%rax)
	movq	520(%rsi), %rdx
	movq	%rdx, 520(%rax)
	movq	528(%rsi), %rdx
	movq	%rdx, 528(%rax)
	movq	536(%rsi), %rdx
	movq	%rdx, 536(%rax)
.L1717:
.L1715:
	leaq	g_cur(%rip), %rax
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
	je	.L1719
	leaq	-632(%rbp), %rax
	pushq	%rax
	leaq	g_cur(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	movl	$0, %eax
	call	tok_text
	addq	$8, %rsp
	pushq	%rax
	leaq	g_cur(%rip), %rax
	addq	$24, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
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
	movl	$0, %eax
	call	next_token
	addq	$0, %rsp
.L1719:
	movq	-648(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1721
	leaq	.LC7(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	expect_punct
	addq	$8, %rsp
	addq	$8, %rsp
	movq	-640(%rbp), %rax
	pushq	%rax
	movq	-624(%rbp), %rax
	pushq	%rax
	movq	-48(%rbp), %rax
	addq	$61, %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	finish_grouped_pointer_type
	addq	$8, %rsp
	addq	$24, %rsp
	leaq	-624(%rbp), %rax
	pushq	%rax
	movq	-648(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
.L1721:
	movq	$0, %rax
	movq	%rax, -1224(%rbp)
	leaq	.LC31(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	accept_punct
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
	je	.L1722
	leaq	g_cur(%rip), %rax
	addq	$4, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -1232(%rbp)
	leaq	g_cur(%rip), %rax
	addq	$8, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -1240(%rbp)
	leaq	.LC191(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	accept_kw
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
	movq	%rax, -1248(%rbp)
	movl	$0, %eax
	call	parse_cv_qualifiers
	addq	$0, %rsp
	movq	%rax, %rdx
	movl	%edx, %edx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movl	%edx, %edx
	movq	%rdx, %rax
	movq	%rax, -1256(%rbp)
	movzbl	-1248(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	xorq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1725
	leaq	-1248(%rbp), %rax
	pushq	%rax
	leaq	.LC191(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	movl	$0, %eax
	call	accept_kw
	addq	$8, %rsp
	movq	%rax, %rdx
	testq	%rdx, %rdx
	setne	%dl
	movzbq	%dl, %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, %rdx
	popq	%rax
	movb	%dl, (%rax)
	movq	%rdx, %rax
.L1725:
	movl	$0, %eax
	call	accept_array_star
	addq	$0, %rsp
	movq	%rax, %rdx
	testq	%rdx, %rdx
	setne	%dl
	movzbq	%dl, %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1726
	movq	-48(%rbp), %rax
	addq	$61, %rax
	pushq	%rax
	movq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, %rdx
	popq	%rax
	movb	%dl, (%rax)
	movq	%rdx, %rax
	movzbl	-1248(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1729
	movslq	-1232(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movslq	-1240(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	leaq	.LC197(%rip), %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	diag_error
	addq	$8, %rsp
	addq	$24, %rsp
.L1729:
	jmp	.L1727
.L1726:
	leaq	.LC32(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	check_punct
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
	je	.L1730
	leaq	-1224(%rbp), %rax
	pushq	%rax
	subq	$8, %rsp
	movl	$0, %eax
	call	parse_assignment
	addq	$8, %rsp
	addq	$0, %rsp
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	-1224(%rbp), %rax
	pushq	%rax
	leaq	-1264(%rbp), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	eval_const_int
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
	je	.L1734
	movq	-1264(%rbp), %rax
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
.L1734:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1733
	movslq	-1232(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movslq	-1240(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	leaq	.LC198(%rip), %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	diag_error
	addq	$8, %rsp
	addq	$24, %rsp
.L1733:
	jmp	.L1731
.L1730:
	movzbl	-1248(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1736
	movslq	-1232(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movslq	-1240(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	leaq	.LC199(%rip), %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	diag_error
	addq	$8, %rsp
	addq	$24, %rsp
.L1736:
.L1731:
.L1727:
	leaq	.LC32(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	expect_punct
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	-624(%rbp), %rax
	pushq	%rax
	movq	-624(%rbp), %rax
	pushq	%rax
	movq	-48(%rbp), %rax
	addq	$61, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	subq	$8, %rsp
	movl	$0, %eax
	call	parse_abstract_array_suffix
	addq	$8, %rsp
	addq	$16, %rsp
	pushq	%rax
	movq	0(%rsp), %rdi
	movl	$0, %eax
	call	type_ptr
	addq	$8, %rsp
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	-624(%rbp), %rax
	addq	$12, %rax
	pushq	%rax
	movl	-1256(%rbp), %eax
	movq	%rax, %rdx
	movl	%edx, %edx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	jmp	.L1723
.L1722:
	movq	-624(%rbp), %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$20, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1738
	leaq	-624(%rbp), %rax
	pushq	%rax
	movq	-624(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	movl	$0, %eax
	call	type_ptr
	addq	$8, %rsp
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
.L1738:
.L1723:
	movq	-632(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1740
	movq	-632(%rbp), %rax
	pushq	%rax
	movq	-624(%rbp), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	ptvar_add
	addq	$16, %rsp
.L1740:
	movq	-48(%rbp), %rax
	addq	$16, %rax
	pushq	%rax
	movq	-48(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$8, %rax
	pushq	%rax
	movq	-48(%rbp), %rax
	addq	$56, %rax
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
	movq	-48(%rbp), %rax
	addq	$56, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rcx
	imulq	$8, %rcx, %rcx
	pushq	%rcx
	movq	-48(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	popq	%rcx
	addq	%rcx, %rax
	pushq	%rax
	movq	-624(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	-48(%rbp), %rax
	addq	$24, %rax
	pushq	%rax
	movq	-48(%rbp), %rax
	addq	$24, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$8, %rax
	pushq	%rax
	movq	-48(%rbp), %rax
	addq	$56, %rax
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
	movq	-48(%rbp), %rax
	addq	$56, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rcx
	imulq	$8, %rcx, %rcx
	pushq	%rcx
	movq	-48(%rbp), %rax
	addq	$24, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	popq	%rcx
	addq	%rcx, %rax
	pushq	%rax
	movq	-632(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1741
	movq	-632(%rbp), %rax
	jmp	.L1742
.L1741:
	leaq	.LC14(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	movl	$0, %eax
	call	strdup
	addq	$8, %rsp
.L1742:
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	-48(%rbp), %rax
	addq	$32, %rax
	pushq	%rax
	movq	-48(%rbp), %rax
	addq	$32, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$8, %rax
	pushq	%rax
	movq	-48(%rbp), %rax
	addq	$56, %rax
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
	movq	-48(%rbp), %rax
	addq	$56, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rcx
	imulq	$8, %rcx, %rcx
	pushq	%rcx
	movq	-48(%rbp), %rax
	addq	$32, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	popq	%rcx
	addq	%rcx, %rax
	pushq	%rax
	movq	-1224(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	-48(%rbp), %rax
	addq	$56, %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
	leaq	.LC36(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	accept_punct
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
	je	.L1744
	jmp	.L1700
.L1744:
	jmp	.L1699
.L1700:
	jmp	.L1698
.L1699:
.L1697:
	leaq	.LC7(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	expect_punct
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	g_n_ptvars(%rip), %rax
	pushq	%rax
	movslq	-40(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	movq	-48(%rbp), %rax
	jmp	.Lepi_419
.Lepi_419:
	leave
	ret
	.size	parse_params_after_lparen, .-parse_params_after_lparen
	.text
	.type	parse_global_decl_after_type, @function
parse_global_decl_after_type:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$1376, %rsp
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
	movzbl	-16(%rbp), %eax
	movslq	-32(%rbp), %rax
	movslq	-40(%rbp), %rax
	movl	$0, %eax
	call	skip_attributes
	addq	$0, %rsp
	movq	-8(%rbp), %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$25, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1747
	leaq	.LC27(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	check_punct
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
.L1747:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1746
	movslq	-48(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1749
	movslq	-32(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movslq	-40(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	leaq	.LC200(%rip), %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	diag_error
	addq	$8, %rsp
	addq	$24, %rsp
.L1749:
	movl	$0, %eax
	call	next_token
	addq	$0, %rsp
	movq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_420
.L1746:
	leaq	g_lx(%rip), %rax
	movq	0(%rax), %rdx
	movq	%rdx, -72(%rbp)
	movq	8(%rax), %rdx
	movq	%rdx, -64(%rbp)
	movq	16(%rax), %rdx
	movq	%rdx, -56(%rbp)
	leaq	g_cur(%rip), %rax
	movq	0(%rax), %rdx
	movq	%rdx, -616(%rbp)
	movq	8(%rax), %rdx
	movq	%rdx, -608(%rbp)
	movq	16(%rax), %rdx
	movq	%rdx, -600(%rbp)
	movq	24(%rax), %rdx
	movq	%rdx, -592(%rbp)
	movq	32(%rax), %rdx
	movq	%rdx, -584(%rbp)
	movq	40(%rax), %rdx
	movq	%rdx, -576(%rbp)
	movq	48(%rax), %rdx
	movq	%rdx, -568(%rbp)
	movq	56(%rax), %rdx
	movq	%rdx, -560(%rbp)
	movq	64(%rax), %rdx
	movq	%rdx, -552(%rbp)
	movq	72(%rax), %rdx
	movq	%rdx, -544(%rbp)
	movq	80(%rax), %rdx
	movq	%rdx, -536(%rbp)
	movq	88(%rax), %rdx
	movq	%rdx, -528(%rbp)
	movq	96(%rax), %rdx
	movq	%rdx, -520(%rbp)
	movq	104(%rax), %rdx
	movq	%rdx, -512(%rbp)
	movq	112(%rax), %rdx
	movq	%rdx, -504(%rbp)
	movq	120(%rax), %rdx
	movq	%rdx, -496(%rbp)
	movq	128(%rax), %rdx
	movq	%rdx, -488(%rbp)
	movq	136(%rax), %rdx
	movq	%rdx, -480(%rbp)
	movq	144(%rax), %rdx
	movq	%rdx, -472(%rbp)
	movq	152(%rax), %rdx
	movq	%rdx, -464(%rbp)
	movq	160(%rax), %rdx
	movq	%rdx, -456(%rbp)
	movq	168(%rax), %rdx
	movq	%rdx, -448(%rbp)
	movq	176(%rax), %rdx
	movq	%rdx, -440(%rbp)
	movq	184(%rax), %rdx
	movq	%rdx, -432(%rbp)
	movq	192(%rax), %rdx
	movq	%rdx, -424(%rbp)
	movq	200(%rax), %rdx
	movq	%rdx, -416(%rbp)
	movq	208(%rax), %rdx
	movq	%rdx, -408(%rbp)
	movq	216(%rax), %rdx
	movq	%rdx, -400(%rbp)
	movq	224(%rax), %rdx
	movq	%rdx, -392(%rbp)
	movq	232(%rax), %rdx
	movq	%rdx, -384(%rbp)
	movq	240(%rax), %rdx
	movq	%rdx, -376(%rbp)
	movq	248(%rax), %rdx
	movq	%rdx, -368(%rbp)
	movq	256(%rax), %rdx
	movq	%rdx, -360(%rbp)
	movq	264(%rax), %rdx
	movq	%rdx, -352(%rbp)
	movq	272(%rax), %rdx
	movq	%rdx, -344(%rbp)
	movq	280(%rax), %rdx
	movq	%rdx, -336(%rbp)
	movq	288(%rax), %rdx
	movq	%rdx, -328(%rbp)
	movq	296(%rax), %rdx
	movq	%rdx, -320(%rbp)
	movq	304(%rax), %rdx
	movq	%rdx, -312(%rbp)
	movq	312(%rax), %rdx
	movq	%rdx, -304(%rbp)
	movq	320(%rax), %rdx
	movq	%rdx, -296(%rbp)
	movq	328(%rax), %rdx
	movq	%rdx, -288(%rbp)
	movq	336(%rax), %rdx
	movq	%rdx, -280(%rbp)
	movq	344(%rax), %rdx
	movq	%rdx, -272(%rbp)
	movq	352(%rax), %rdx
	movq	%rdx, -264(%rbp)
	movq	360(%rax), %rdx
	movq	%rdx, -256(%rbp)
	movq	368(%rax), %rdx
	movq	%rdx, -248(%rbp)
	movq	376(%rax), %rdx
	movq	%rdx, -240(%rbp)
	movq	384(%rax), %rdx
	movq	%rdx, -232(%rbp)
	movq	392(%rax), %rdx
	movq	%rdx, -224(%rbp)
	movq	400(%rax), %rdx
	movq	%rdx, -216(%rbp)
	movq	408(%rax), %rdx
	movq	%rdx, -208(%rbp)
	movq	416(%rax), %rdx
	movq	%rdx, -200(%rbp)
	movq	424(%rax), %rdx
	movq	%rdx, -192(%rbp)
	movq	432(%rax), %rdx
	movq	%rdx, -184(%rbp)
	movq	440(%rax), %rdx
	movq	%rdx, -176(%rbp)
	movq	448(%rax), %rdx
	movq	%rdx, -168(%rbp)
	movq	456(%rax), %rdx
	movq	%rdx, -160(%rbp)
	movq	464(%rax), %rdx
	movq	%rdx, -152(%rbp)
	movq	472(%rax), %rdx
	movq	%rdx, -144(%rbp)
	movq	480(%rax), %rdx
	movq	%rdx, -136(%rbp)
	movq	488(%rax), %rdx
	movq	%rdx, -128(%rbp)
	movq	496(%rax), %rdx
	movq	%rdx, -120(%rbp)
	movq	504(%rax), %rdx
	movq	%rdx, -112(%rbp)
	movq	512(%rax), %rdx
	movq	%rdx, -104(%rbp)
	movq	520(%rax), %rdx
	movq	%rdx, -96(%rbp)
	movq	528(%rax), %rdx
	movq	%rdx, -88(%rbp)
	movq	536(%rax), %rdx
	movq	%rdx, -80(%rbp)
	movq	-8(%rbp), %rax
	movq	%rax, -624(%rbp)
.L1750:
	leaq	.LC28(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	accept_punct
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
	je	.L1751
	leaq	-624(%rbp), %rax
	pushq	%rax
	movq	-624(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	movl	$0, %eax
	call	type_pointer_to
	addq	$8, %rsp
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	-624(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	parse_pointer_qualifiers
	addq	$8, %rsp
	addq	$8, %rsp
	jmp	.L1750
.L1751:
	movq	-8(%rbp), %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$25, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1754
	leaq	g_cur(%rip), %rax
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
.L1754:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1753
	leaq	g_lx(%rip), %rax
	movq	0(%rax), %rdx
	movq	%rdx, -648(%rbp)
	movq	8(%rax), %rdx
	movq	%rdx, -640(%rbp)
	movq	16(%rax), %rdx
	movq	%rdx, -632(%rbp)
	leaq	g_cur(%rip), %rax
	movq	0(%rax), %rdx
	movq	%rdx, -1192(%rbp)
	movq	8(%rax), %rdx
	movq	%rdx, -1184(%rbp)
	movq	16(%rax), %rdx
	movq	%rdx, -1176(%rbp)
	movq	24(%rax), %rdx
	movq	%rdx, -1168(%rbp)
	movq	32(%rax), %rdx
	movq	%rdx, -1160(%rbp)
	movq	40(%rax), %rdx
	movq	%rdx, -1152(%rbp)
	movq	48(%rax), %rdx
	movq	%rdx, -1144(%rbp)
	movq	56(%rax), %rdx
	movq	%rdx, -1136(%rbp)
	movq	64(%rax), %rdx
	movq	%rdx, -1128(%rbp)
	movq	72(%rax), %rdx
	movq	%rdx, -1120(%rbp)
	movq	80(%rax), %rdx
	movq	%rdx, -1112(%rbp)
	movq	88(%rax), %rdx
	movq	%rdx, -1104(%rbp)
	movq	96(%rax), %rdx
	movq	%rdx, -1096(%rbp)
	movq	104(%rax), %rdx
	movq	%rdx, -1088(%rbp)
	movq	112(%rax), %rdx
	movq	%rdx, -1080(%rbp)
	movq	120(%rax), %rdx
	movq	%rdx, -1072(%rbp)
	movq	128(%rax), %rdx
	movq	%rdx, -1064(%rbp)
	movq	136(%rax), %rdx
	movq	%rdx, -1056(%rbp)
	movq	144(%rax), %rdx
	movq	%rdx, -1048(%rbp)
	movq	152(%rax), %rdx
	movq	%rdx, -1040(%rbp)
	movq	160(%rax), %rdx
	movq	%rdx, -1032(%rbp)
	movq	168(%rax), %rdx
	movq	%rdx, -1024(%rbp)
	movq	176(%rax), %rdx
	movq	%rdx, -1016(%rbp)
	movq	184(%rax), %rdx
	movq	%rdx, -1008(%rbp)
	movq	192(%rax), %rdx
	movq	%rdx, -1000(%rbp)
	movq	200(%rax), %rdx
	movq	%rdx, -992(%rbp)
	movq	208(%rax), %rdx
	movq	%rdx, -984(%rbp)
	movq	216(%rax), %rdx
	movq	%rdx, -976(%rbp)
	movq	224(%rax), %rdx
	movq	%rdx, -968(%rbp)
	movq	232(%rax), %rdx
	movq	%rdx, -960(%rbp)
	movq	240(%rax), %rdx
	movq	%rdx, -952(%rbp)
	movq	248(%rax), %rdx
	movq	%rdx, -944(%rbp)
	movq	256(%rax), %rdx
	movq	%rdx, -936(%rbp)
	movq	264(%rax), %rdx
	movq	%rdx, -928(%rbp)
	movq	272(%rax), %rdx
	movq	%rdx, -920(%rbp)
	movq	280(%rax), %rdx
	movq	%rdx, -912(%rbp)
	movq	288(%rax), %rdx
	movq	%rdx, -904(%rbp)
	movq	296(%rax), %rdx
	movq	%rdx, -896(%rbp)
	movq	304(%rax), %rdx
	movq	%rdx, -888(%rbp)
	movq	312(%rax), %rdx
	movq	%rdx, -880(%rbp)
	movq	320(%rax), %rdx
	movq	%rdx, -872(%rbp)
	movq	328(%rax), %rdx
	movq	%rdx, -864(%rbp)
	movq	336(%rax), %rdx
	movq	%rdx, -856(%rbp)
	movq	344(%rax), %rdx
	movq	%rdx, -848(%rbp)
	movq	352(%rax), %rdx
	movq	%rdx, -840(%rbp)
	movq	360(%rax), %rdx
	movq	%rdx, -832(%rbp)
	movq	368(%rax), %rdx
	movq	%rdx, -824(%rbp)
	movq	376(%rax), %rdx
	movq	%rdx, -816(%rbp)
	movq	384(%rax), %rdx
	movq	%rdx, -808(%rbp)
	movq	392(%rax), %rdx
	movq	%rdx, -800(%rbp)
	movq	400(%rax), %rdx
	movq	%rdx, -792(%rbp)
	movq	408(%rax), %rdx
	movq	%rdx, -784(%rbp)
	movq	416(%rax), %rdx
	movq	%rdx, -776(%rbp)
	movq	424(%rax), %rdx
	movq	%rdx, -768(%rbp)
	movq	432(%rax), %rdx
	movq	%rdx, -760(%rbp)
	movq	440(%rax), %rdx
	movq	%rdx, -752(%rbp)
	movq	448(%rax), %rdx
	movq	%rdx, -744(%rbp)
	movq	456(%rax), %rdx
	movq	%rdx, -736(%rbp)
	movq	464(%rax), %rdx
	movq	%rdx, -728(%rbp)
	movq	472(%rax), %rdx
	movq	%rdx, -720(%rbp)
	movq	480(%rax), %rdx
	movq	%rdx, -712(%rbp)
	movq	488(%rax), %rdx
	movq	%rdx, -704(%rbp)
	movq	496(%rax), %rdx
	movq	%rdx, -696(%rbp)
	movq	504(%rax), %rdx
	movq	%rdx, -688(%rbp)
	movq	512(%rax), %rdx
	movq	%rdx, -680(%rbp)
	movq	520(%rax), %rdx
	movq	%rdx, -672(%rbp)
	movq	528(%rax), %rdx
	movq	%rdx, -664(%rbp)
	movq	536(%rax), %rdx
	movq	%rdx, -656(%rbp)
	leaq	g_cur(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	tok_text
	addq	$8, %rsp
	addq	$8, %rsp
	pushq	%rax
	leaq	g_cur(%rip), %rax
	addq	$24, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	strndup
	addq	$16, %rsp
	movq	%rax, -1200(%rbp)
	movl	$0, %eax
	call	next_token
	addq	$0, %rsp
	leaq	.LC6(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	check_punct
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
	je	.L1756
	leaq	-1192(%rbp), %rax
	addq	$4, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -1208(%rbp)
	leaq	-1192(%rbp), %rax
	addq	$8, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -1216(%rbp)
	movslq	-48(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1758
	movslq	-1208(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movslq	-1216(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	leaq	.LC171(%rip), %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	diag_error
	addq	$8, %rsp
	addq	$24, %rsp
.L1758:
	movl	$0, %eax
	call	next_token
	addq	$0, %rsp
	movq	-624(%rbp), %rax
	pushq	%rax
	movq	-1200(%rbp), %rax
	pushq	%rax
	movslq	-1208(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movslq	-1216(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	24(%rsp), %rdi
	movq	16(%rsp), %rsi
	movq	8(%rsp), %rdx
	movq	0(%rsp), %rcx
	movl	$0, %eax
	call	parse_params_after_lparen
	addq	$32, %rsp
	movq	%rax, -1224(%rbp)
	movq	-1224(%rbp), %rax
	addq	$73, %rax
	pushq	%rax
	movzbl	-16(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, %rdx
	popq	%rax
	movb	%dl, (%rax)
	movq	%rdx, %rax
	movl	$0, %eax
	call	skip_attributes
	addq	$0, %rsp
	leaq	.LC27(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	check_punct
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
	je	.L1759
	movl	$0, %eax
	call	next_token
	addq	$0, %rsp
	movq	-1224(%rbp), %rax
	addq	$72, %rax
	pushq	%rax
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, %rdx
	popq	%rax
	movb	%dl, (%rax)
	movq	%rdx, %rax
	movq	-1224(%rbp), %rax
	addq	$64, %rax
	pushq	%rax
	movq	$0, %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	jmp	.L1760
.L1759:
	leaq	.LC19(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	check_punct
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
	je	.L1761
	movq	-1224(%rbp), %rax
	addq	$61, %rax
	movzbl	(%rax), %edx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1764
	movslq	-1208(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movslq	-1216(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	leaq	.LC201(%rip), %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	diag_error
	addq	$8, %rsp
	addq	$24, %rsp
.L1764:
	movl	$0, %eax
	call	next_token
	addq	$0, %rsp
	movslq	g_n_ptvars(%rip), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -1232(%rbp)
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -1240(%rbp)
.L1765:
	movslq	-1240(%rbp), %rax
	pushq	%rax
	movq	-1224(%rbp), %rax
	addq	$56, %rax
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
	je	.L1766
	movq	$0, %rax
	movq	%rax, %rcx
	pushq	%rcx
	movslq	-1240(%rbp), %rax
	movq	%rax, %rcx
	imulq	$8, %rcx, %rcx
	pushq	%rcx
	movq	-1224(%rbp), %rax
	addq	$24, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	popq	%rcx
	addq	%rcx, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	popq	%rcx
	addq	%rcx, %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1769
	movslq	-1240(%rbp), %rax
	movq	%rax, %rcx
	imulq	$8, %rcx, %rcx
	pushq	%rcx
	movq	-1224(%rbp), %rax
	addq	$24, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	popq	%rcx
	addq	%rcx, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movslq	-1240(%rbp), %rax
	movq	%rax, %rcx
	imulq	$8, %rcx, %rcx
	pushq	%rcx
	movq	-1224(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	popq	%rcx
	addq	%rcx, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	ptvar_add
	addq	$16, %rsp
.L1769:
.L1767:
	leaq	-1240(%rbp), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
	jmp	.L1765
.L1766:
	movq	g_current_func_name(%rip), %rax
	movq	%rax, -1248(%rbp)
	leaq	g_current_func_name(%rip), %rax
	pushq	%rax
	movq	-1224(%rbp), %rax
	addq	$8, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	-1224(%rbp), %rax
	addq	$64, %rax
	pushq	%rax
	subq	$8, %rsp
	movl	$0, %eax
	call	parse_block_body
	addq	$8, %rsp
	addq	$0, %rsp
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	leaq	g_current_func_name(%rip), %rax
	pushq	%rax
	movq	-1248(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	leaq	g_n_ptvars(%rip), %rax
	pushq	%rax
	movslq	-1232(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	movq	-1224(%rbp), %rax
	addq	$72, %rax
	pushq	%rax
	movq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, %rdx
	popq	%rax
	movb	%dl, (%rax)
	movq	%rdx, %rax
	jmp	.L1762
.L1761:
	leaq	g_cur(%rip), %rax
	addq	$4, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	leaq	g_cur(%rip), %rax
	addq	$8, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	leaq	.LC202(%rip), %rax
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
	jmp	.Lepi_420
.L1762:
.L1760:
	leaq	g_program(%rip), %rax
	pushq	%rax
	leaq	g_program(%rip), %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$8, %rax
	pushq	%rax
	leaq	g_program(%rip), %rax
	addq	$8, %rax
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
	leaq	g_program(%rip), %rax
	addq	$8, %rax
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
	leaq	g_program(%rip), %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	popq	%rcx
	addq	%rcx, %rax
	pushq	%rax
	movq	-1224(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_420
.L1756:
	leaq	g_lx(%rip), %rax
	pushq	%rax
	leaq	-72(%rbp), %rax
	movq	%rax, %rsi
	popq	%rax
	movq	0(%rsi), %rdx
	movq	%rdx, 0(%rax)
	movq	8(%rsi), %rdx
	movq	%rdx, 8(%rax)
	movq	16(%rsi), %rdx
	movq	%rdx, 16(%rax)
	leaq	g_cur(%rip), %rax
	pushq	%rax
	leaq	-616(%rbp), %rax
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
	movq	72(%rsi), %rdx
	movq	%rdx, 72(%rax)
	movq	80(%rsi), %rdx
	movq	%rdx, 80(%rax)
	movq	88(%rsi), %rdx
	movq	%rdx, 88(%rax)
	movq	96(%rsi), %rdx
	movq	%rdx, 96(%rax)
	movq	104(%rsi), %rdx
	movq	%rdx, 104(%rax)
	movq	112(%rsi), %rdx
	movq	%rdx, 112(%rax)
	movq	120(%rsi), %rdx
	movq	%rdx, 120(%rax)
	movq	128(%rsi), %rdx
	movq	%rdx, 128(%rax)
	movq	136(%rsi), %rdx
	movq	%rdx, 136(%rax)
	movq	144(%rsi), %rdx
	movq	%rdx, 144(%rax)
	movq	152(%rsi), %rdx
	movq	%rdx, 152(%rax)
	movq	160(%rsi), %rdx
	movq	%rdx, 160(%rax)
	movq	168(%rsi), %rdx
	movq	%rdx, 168(%rax)
	movq	176(%rsi), %rdx
	movq	%rdx, 176(%rax)
	movq	184(%rsi), %rdx
	movq	%rdx, 184(%rax)
	movq	192(%rsi), %rdx
	movq	%rdx, 192(%rax)
	movq	200(%rsi), %rdx
	movq	%rdx, 200(%rax)
	movq	208(%rsi), %rdx
	movq	%rdx, 208(%rax)
	movq	216(%rsi), %rdx
	movq	%rdx, 216(%rax)
	movq	224(%rsi), %rdx
	movq	%rdx, 224(%rax)
	movq	232(%rsi), %rdx
	movq	%rdx, 232(%rax)
	movq	240(%rsi), %rdx
	movq	%rdx, 240(%rax)
	movq	248(%rsi), %rdx
	movq	%rdx, 248(%rax)
	movq	256(%rsi), %rdx
	movq	%rdx, 256(%rax)
	movq	264(%rsi), %rdx
	movq	%rdx, 264(%rax)
	movq	272(%rsi), %rdx
	movq	%rdx, 272(%rax)
	movq	280(%rsi), %rdx
	movq	%rdx, 280(%rax)
	movq	288(%rsi), %rdx
	movq	%rdx, 288(%rax)
	movq	296(%rsi), %rdx
	movq	%rdx, 296(%rax)
	movq	304(%rsi), %rdx
	movq	%rdx, 304(%rax)
	movq	312(%rsi), %rdx
	movq	%rdx, 312(%rax)
	movq	320(%rsi), %rdx
	movq	%rdx, 320(%rax)
	movq	328(%rsi), %rdx
	movq	%rdx, 328(%rax)
	movq	336(%rsi), %rdx
	movq	%rdx, 336(%rax)
	movq	344(%rsi), %rdx
	movq	%rdx, 344(%rax)
	movq	352(%rsi), %rdx
	movq	%rdx, 352(%rax)
	movq	360(%rsi), %rdx
	movq	%rdx, 360(%rax)
	movq	368(%rsi), %rdx
	movq	%rdx, 368(%rax)
	movq	376(%rsi), %rdx
	movq	%rdx, 376(%rax)
	movq	384(%rsi), %rdx
	movq	%rdx, 384(%rax)
	movq	392(%rsi), %rdx
	movq	%rdx, 392(%rax)
	movq	400(%rsi), %rdx
	movq	%rdx, 400(%rax)
	movq	408(%rsi), %rdx
	movq	%rdx, 408(%rax)
	movq	416(%rsi), %rdx
	movq	%rdx, 416(%rax)
	movq	424(%rsi), %rdx
	movq	%rdx, 424(%rax)
	movq	432(%rsi), %rdx
	movq	%rdx, 432(%rax)
	movq	440(%rsi), %rdx
	movq	%rdx, 440(%rax)
	movq	448(%rsi), %rdx
	movq	%rdx, 448(%rax)
	movq	456(%rsi), %rdx
	movq	%rdx, 456(%rax)
	movq	464(%rsi), %rdx
	movq	%rdx, 464(%rax)
	movq	472(%rsi), %rdx
	movq	%rdx, 472(%rax)
	movq	480(%rsi), %rdx
	movq	%rdx, 480(%rax)
	movq	488(%rsi), %rdx
	movq	%rdx, 488(%rax)
	movq	496(%rsi), %rdx
	movq	%rdx, 496(%rax)
	movq	504(%rsi), %rdx
	movq	%rdx, 504(%rax)
	movq	512(%rsi), %rdx
	movq	%rdx, 512(%rax)
	movq	520(%rsi), %rdx
	movq	%rdx, 520(%rax)
	movq	528(%rsi), %rdx
	movq	%rdx, 528(%rax)
	movq	536(%rsi), %rdx
	movq	%rdx, 536(%rax)
.L1753:
	leaq	g_lx(%rip), %rax
	pushq	%rax
	leaq	-72(%rbp), %rax
	movq	%rax, %rsi
	popq	%rax
	movq	0(%rsi), %rdx
	movq	%rdx, 0(%rax)
	movq	8(%rsi), %rdx
	movq	%rdx, 8(%rax)
	movq	16(%rsi), %rdx
	movq	%rdx, 16(%rax)
	leaq	g_cur(%rip), %rax
	pushq	%rax
	leaq	-616(%rbp), %rax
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
	movq	72(%rsi), %rdx
	movq	%rdx, 72(%rax)
	movq	80(%rsi), %rdx
	movq	%rdx, 80(%rax)
	movq	88(%rsi), %rdx
	movq	%rdx, 88(%rax)
	movq	96(%rsi), %rdx
	movq	%rdx, 96(%rax)
	movq	104(%rsi), %rdx
	movq	%rdx, 104(%rax)
	movq	112(%rsi), %rdx
	movq	%rdx, 112(%rax)
	movq	120(%rsi), %rdx
	movq	%rdx, 120(%rax)
	movq	128(%rsi), %rdx
	movq	%rdx, 128(%rax)
	movq	136(%rsi), %rdx
	movq	%rdx, 136(%rax)
	movq	144(%rsi), %rdx
	movq	%rdx, 144(%rax)
	movq	152(%rsi), %rdx
	movq	%rdx, 152(%rax)
	movq	160(%rsi), %rdx
	movq	%rdx, 160(%rax)
	movq	168(%rsi), %rdx
	movq	%rdx, 168(%rax)
	movq	176(%rsi), %rdx
	movq	%rdx, 176(%rax)
	movq	184(%rsi), %rdx
	movq	%rdx, 184(%rax)
	movq	192(%rsi), %rdx
	movq	%rdx, 192(%rax)
	movq	200(%rsi), %rdx
	movq	%rdx, 200(%rax)
	movq	208(%rsi), %rdx
	movq	%rdx, 208(%rax)
	movq	216(%rsi), %rdx
	movq	%rdx, 216(%rax)
	movq	224(%rsi), %rdx
	movq	%rdx, 224(%rax)
	movq	232(%rsi), %rdx
	movq	%rdx, 232(%rax)
	movq	240(%rsi), %rdx
	movq	%rdx, 240(%rax)
	movq	248(%rsi), %rdx
	movq	%rdx, 248(%rax)
	movq	256(%rsi), %rdx
	movq	%rdx, 256(%rax)
	movq	264(%rsi), %rdx
	movq	%rdx, 264(%rax)
	movq	272(%rsi), %rdx
	movq	%rdx, 272(%rax)
	movq	280(%rsi), %rdx
	movq	%rdx, 280(%rax)
	movq	288(%rsi), %rdx
	movq	%rdx, 288(%rax)
	movq	296(%rsi), %rdx
	movq	%rdx, 296(%rax)
	movq	304(%rsi), %rdx
	movq	%rdx, 304(%rax)
	movq	312(%rsi), %rdx
	movq	%rdx, 312(%rax)
	movq	320(%rsi), %rdx
	movq	%rdx, 320(%rax)
	movq	328(%rsi), %rdx
	movq	%rdx, 328(%rax)
	movq	336(%rsi), %rdx
	movq	%rdx, 336(%rax)
	movq	344(%rsi), %rdx
	movq	%rdx, 344(%rax)
	movq	352(%rsi), %rdx
	movq	%rdx, 352(%rax)
	movq	360(%rsi), %rdx
	movq	%rdx, 360(%rax)
	movq	368(%rsi), %rdx
	movq	%rdx, 368(%rax)
	movq	376(%rsi), %rdx
	movq	%rdx, 376(%rax)
	movq	384(%rsi), %rdx
	movq	%rdx, 384(%rax)
	movq	392(%rsi), %rdx
	movq	%rdx, 392(%rax)
	movq	400(%rsi), %rdx
	movq	%rdx, 400(%rax)
	movq	408(%rsi), %rdx
	movq	%rdx, 408(%rax)
	movq	416(%rsi), %rdx
	movq	%rdx, 416(%rax)
	movq	424(%rsi), %rdx
	movq	%rdx, 424(%rax)
	movq	432(%rsi), %rdx
	movq	%rdx, 432(%rax)
	movq	440(%rsi), %rdx
	movq	%rdx, 440(%rax)
	movq	448(%rsi), %rdx
	movq	%rdx, 448(%rax)
	movq	456(%rsi), %rdx
	movq	%rdx, 456(%rax)
	movq	464(%rsi), %rdx
	movq	%rdx, 464(%rax)
	movq	472(%rsi), %rdx
	movq	%rdx, 472(%rax)
	movq	480(%rsi), %rdx
	movq	%rdx, 480(%rax)
	movq	488(%rsi), %rdx
	movq	%rdx, 488(%rax)
	movq	496(%rsi), %rdx
	movq	%rdx, 496(%rax)
	movq	504(%rsi), %rdx
	movq	%rdx, 504(%rax)
	movq	512(%rsi), %rdx
	movq	%rdx, 512(%rax)
	movq	520(%rsi), %rdx
	movq	%rdx, 520(%rax)
	movq	528(%rsi), %rdx
	movq	%rdx, 528(%rax)
	movq	536(%rsi), %rdx
	movq	%rdx, 536(%rax)
.L1770:
	leaq	g_cur(%rip), %rax
	addq	$4, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -1256(%rbp)
	leaq	g_cur(%rip), %rax
	addq	$8, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -1264(%rbp)
	subq	$32, %rsp
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	leaq	16(%rsp), %r10
	movl	$0, %eax
	call	parse_declarator
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rsp, %rax
	addq	$32, %rsp
	movq	0(%rax), %rdx
	movq	%rdx, -1296(%rbp)
	movq	8(%rax), %rdx
	movq	%rdx, -1288(%rbp)
	movq	16(%rax), %rdx
	movq	%rdx, -1280(%rbp)
	movq	24(%rax), %rdx
	movq	%rdx, -1272(%rbp)
	movl	$0, %eax
	call	skip_attributes
	addq	$0, %rsp
	leaq	-1296(%rbp), %rax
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
	je	.L1774
	leaq	g_cur(%rip), %rax
	addq	$4, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	leaq	g_cur(%rip), %rax
	addq	$8, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	leaq	.LC203(%rip), %rax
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
	jmp	.Lepi_420
.L1774:
	leaq	-1296(%rbp), %rax
	addq	$24, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1776
	leaq	-1296(%rbp), %rax
	addq	$24, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	addq	$73, %rax
	pushq	%rax
	movzbl	-16(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, %rdx
	popq	%rax
	movb	%dl, (%rax)
	movq	%rdx, %rax
	movl	$0, %eax
	call	skip_attributes
	addq	$0, %rsp
	leaq	.LC19(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	check_punct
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
	je	.L1777
	movl	$0, %eax
	call	next_token
	addq	$0, %rsp
	movslq	g_n_ptvars(%rip), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -1304(%rbp)
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -1312(%rbp)
.L1779:
	movslq	-1312(%rbp), %rax
	pushq	%rax
	leaq	-1296(%rbp), %rax
	addq	$24, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	addq	$56, %rax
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
	je	.L1780
	movq	$0, %rax
	movq	%rax, %rcx
	pushq	%rcx
	movslq	-1312(%rbp), %rax
	movq	%rax, %rcx
	imulq	$8, %rcx, %rcx
	pushq	%rcx
	leaq	-1296(%rbp), %rax
	addq	$24, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	addq	$24, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	popq	%rcx
	addq	%rcx, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	popq	%rcx
	addq	%rcx, %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1783
	movslq	-1312(%rbp), %rax
	movq	%rax, %rcx
	imulq	$8, %rcx, %rcx
	pushq	%rcx
	leaq	-1296(%rbp), %rax
	addq	$24, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	addq	$24, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	popq	%rcx
	addq	%rcx, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movslq	-1312(%rbp), %rax
	movq	%rax, %rcx
	imulq	$8, %rcx, %rcx
	pushq	%rcx
	leaq	-1296(%rbp), %rax
	addq	$24, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	popq	%rcx
	addq	%rcx, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	ptvar_add
	addq	$16, %rsp
.L1783:
.L1781:
	leaq	-1312(%rbp), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
	jmp	.L1779
.L1780:
	movq	g_current_func_name(%rip), %rax
	movq	%rax, -1320(%rbp)
	leaq	g_current_func_name(%rip), %rax
	pushq	%rax
	leaq	-1296(%rbp), %rax
	addq	$24, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	addq	$8, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	leaq	-1296(%rbp), %rax
	addq	$24, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	addq	$64, %rax
	pushq	%rax
	subq	$8, %rsp
	movl	$0, %eax
	call	parse_block_body
	addq	$8, %rsp
	addq	$0, %rsp
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	leaq	g_current_func_name(%rip), %rax
	pushq	%rax
	movq	-1320(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	leaq	g_n_ptvars(%rip), %rax
	pushq	%rax
	movslq	-1304(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	leaq	-1296(%rbp), %rax
	addq	$24, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	addq	$72, %rax
	pushq	%rax
	movq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, %rdx
	popq	%rax
	movb	%dl, (%rax)
	movq	%rdx, %rax
	jmp	.L1778
.L1777:
	leaq	-1296(%rbp), %rax
	addq	$24, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	addq	$72, %rax
	pushq	%rax
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, %rdx
	popq	%rax
	movb	%dl, (%rax)
	movq	%rdx, %rax
.L1778:
	leaq	g_program(%rip), %rax
	pushq	%rax
	leaq	g_program(%rip), %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$8, %rax
	pushq	%rax
	leaq	g_program(%rip), %rax
	addq	$8, %rax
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
	leaq	g_program(%rip), %rax
	addq	$8, %rax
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
	leaq	g_program(%rip), %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	popq	%rcx
	addq	%rcx, %rax
	pushq	%rax
	leaq	-1296(%rbp), %rax
	addq	$24, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	-8(%rbp), %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$25, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1786
	leaq	.LC36(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	accept_punct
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
.L1786:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1785
	jmp	.L1772
.L1785:
	jmp	.L1771
.L1776:
	movq	$0, -1368(%rbp)
	movq	$0, -1360(%rbp)
	movq	$0, -1352(%rbp)
	movq	$0, -1344(%rbp)
	movq	$0, -1336(%rbp)
	movq	$0, -1328(%rbp)
	movq	$0, %rax
	movq	%rax, %rdx
	leaq	-1368(%rbp), %rax
	movq	%rdx, (%rax)
	leaq	-1368(%rbp), %rax
	pushq	%rax
	leaq	-1296(%rbp), %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	leaq	-1368(%rbp), %rax
	addq	$8, %rax
	pushq	%rax
	leaq	-1296(%rbp), %rax
	addq	$8, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	leaq	-1368(%rbp), %rax
	addq	$16, %rax
	pushq	%rax
	leaq	-1296(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	leaq	-1368(%rbp), %rax
	addq	$24, %rax
	pushq	%rax
	movzbl	g_constexpr_mode(%rip), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, %rdx
	popq	%rax
	movb	%dl, (%rax)
	movq	%rdx, %rax
	leaq	-1368(%rbp), %rax
	addq	$32, %rax
	pushq	%rax
	movzbl	-24(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, %rdx
	popq	%rax
	movb	%dl, (%rax)
	movq	%rdx, %rax
	leaq	-1368(%rbp), %rax
	addq	$33, %rax
	pushq	%rax
	movzbl	-16(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L1787
	leaq	-1368(%rbp), %rax
	addq	$24, %rax
	movzbl	(%rax), %edx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L1787:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, %rdx
	popq	%rax
	movb	%dl, (%rax)
	movq	%rdx, %rax
	leaq	-1368(%rbp), %rax
	addq	$28, %rax
	pushq	%rax
	movslq	-48(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	leaq	-1368(%rbp), %rax
	addq	$36, %rax
	pushq	%rax
	movslq	-1256(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	leaq	-1368(%rbp), %rax
	addq	$40, %rax
	pushq	%rax
	movslq	-1264(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	leaq	g_program(%rip), %rax
	addq	$16, %rax
	pushq	%rax
	leaq	g_program(%rip), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$48, %rax
	pushq	%rax
	leaq	g_program(%rip), %rax
	addq	$24, %rax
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
	leaq	g_program(%rip), %rax
	addq	$24, %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
	movq	%rax, %rcx
	imulq	$48, %rcx, %rcx
	pushq	%rcx
	leaq	g_program(%rip), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	popq	%rcx
	addq	%rcx, %rax
	pushq	%rax
	leaq	-1368(%rbp), %rax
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
	movq	-8(%rbp), %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$25, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1790
	leaq	.LC36(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	accept_punct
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
.L1790:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1789
	jmp	.L1772
.L1789:
	jmp	.L1771
.L1772:
	jmp	.L1770
.L1771:
	leaq	.LC27(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	expect_punct
	addq	$8, %rsp
	addq	$8, %rsp
	movq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_420
.Lepi_420:
	leave
	ret
	.size	parse_global_decl_after_type, .-parse_global_decl_after_type
	.text
	.type	parse_top_level, @function
parse_top_level:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$80, %rsp
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	parse_alignment_specifiers
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -8(%rbp)
	leaq	.LC177(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	accept_kw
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
	je	.L1792
	movq	$0, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	parse_typedef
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
	jmp	.Lepi_421
.L1792:
	leaq	.LC22(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	accept_kw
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
	jne	.L1795
	leaq	.LC23(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	accept_kw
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
.L1795:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1794
	leaq	g_cur(%rip), %rax
	addq	$4, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	leaq	g_cur(%rip), %rax
	addq	$8, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	parse_static_assert_rest
	addq	$16, %rsp
	movq	%rax, -16(%rbp)
	leaq	g_program(%rip), %rax
	addq	$40, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -24(%rbp)
	leaq	g_program(%rip), %rax
	addq	$32, %rax
	pushq	%rax
	leaq	g_program(%rip), %rax
	addq	$32, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$8, %rax
	pushq	%rax
	movslq	-24(%rbp), %rax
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
	movslq	-24(%rbp), %rax
	movq	%rax, %rcx
	imulq	$8, %rcx, %rcx
	pushq	%rcx
	leaq	g_program(%rip), %rax
	addq	$32, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	popq	%rcx
	addq	%rcx, %rax
	pushq	%rax
	movq	-16(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	leaq	g_program(%rip), %rax
	addq	$40, %rax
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
	jmp	.Lepi_421
.L1794:
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, -32(%rbp)
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, -40(%rbp)
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, -48(%rbp)
.L1796:
	leaq	-8(%rbp), %rax
	pushq	%rax
	movslq	-8(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	movl	$0, %eax
	call	parse_alignment_specifiers
	addq	$8, %rsp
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
	leaq	.LC190(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	accept_kw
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
	je	.L1800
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
	jmp	.L1798
.L1800:
	leaq	.LC191(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	accept_kw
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
	je	.L1802
	leaq	-40(%rbp), %rax
	pushq	%rax
	movq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, %rdx
	popq	%rax
	movb	%dl, (%rax)
	movq	%rdx, %rax
	jmp	.L1798
.L1802:
	leaq	.LC192(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	accept_kw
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
	je	.L1804
	leaq	-48(%rbp), %rax
	pushq	%rax
	movq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, %rdx
	popq	%rax
	movb	%dl, (%rax)
	movq	%rdx, %rax
	jmp	.L1798
.L1804:
	leaq	.LC194(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	check_kw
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
	jne	.L1811
	leaq	.LC204(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	check_kw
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
.L1811:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L1810
	leaq	.LC205(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	check_kw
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
.L1810:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L1809
	leaq	.LC206(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	check_kw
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
.L1809:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L1808
	leaq	.LC207(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	check_kw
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
.L1808:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L1807
	leaq	.LC208(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	check_kw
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
.L1807:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1806
	movl	$0, %eax
	call	next_token
	addq	$0, %rsp
	jmp	.L1798
.L1806:
	jmp	.L1797
.L1798:
	jmp	.L1796
.L1797:
	leaq	g_constexpr_mode(%rip), %rax
	pushq	%rax
	movzbl	-32(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, %rdx
	popq	%rax
	movb	%dl, (%rax)
	movq	%rdx, %rax
	leaq	-8(%rbp), %rax
	pushq	%rax
	movslq	-8(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	movl	$0, %eax
	call	parse_alignment_specifiers
	addq	$8, %rsp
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
	leaq	g_cur(%rip), %rax
	addq	$4, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -56(%rbp)
	leaq	g_cur(%rip), %rax
	addq	$8, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -64(%rbp)
	movq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	parse_type
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, -72(%rbp)
	movq	-72(%rbp), %rax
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
	je	.L1813
	leaq	.LC27(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	check_punct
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
	je	.L1815
	movl	$0, %eax
	call	next_token
	addq	$0, %rsp
	movq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_421
.L1815:
	movslq	-56(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movslq	-64(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	leaq	.LC209(%rip), %rax
	pushq	%rax
	leaq	g_cur(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	movl	$0, %eax
	call	tok_len
	addq	$8, %rsp
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	leaq	g_cur(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	tok_text
	addq	$8, %rsp
	addq	$8, %rsp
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
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_421
.L1813:
	movq	-72(%rbp), %rax
	pushq	%rax
	movzbl	-40(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	pushq	%rax
	movzbl	-48(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	pushq	%rax
	movslq	-56(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movslq	-64(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movslq	-8(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	movl	$0, %eax
	call	parse_alignment_specifiers
	addq	$8, %rsp
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	40(%rsp), %rdi
	movq	32(%rsp), %rsi
	movq	24(%rsp), %rdx
	movq	16(%rsp), %rcx
	movq	8(%rsp), %r8
	movq	0(%rsp), %r9
	movl	$0, %eax
	call	parse_global_decl_after_type
	addq	$48, %rsp
	movq	%rax, %rdx
	testq	%rdx, %rdx
	setne	%dl
	movzbq	%dl, %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_421
.Lepi_421:
	leave
	ret
	.size	parse_top_level, .-parse_top_level
	.text
	.globl	parse_program
	.type	parse_program, @function
parse_program:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$32, %rsp
	movq	%rdi, %rax
	movq	%rax, -8(%rbp)
	movq	%rsi, %rax
	movq	%rax, -16(%rbp)
	movq	%rdx, %rax
	movq	%rax, -24(%rbp)
	movq	-8(%rbp), %rax
	movl	$0, %eax
	call	program_init
	addq	$0, %rsp
	leaq	g_n_ptvars(%rip), %rax
	pushq	%rax
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	leaq	g_lx(%rip), %rax
	pushq	%rax
	movq	-16(%rbp), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	lex_init
	addq	$16, %rsp
	movl	$0, %eax
	call	next_token
	addq	$0, %rsp
.L1816:
	leaq	g_cur(%rip), %rax
	movslq	(%rax), %rdx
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
	je	.L1817
	movl	$0, %eax
	call	parse_top_level
	addq	$0, %rsp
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
	je	.L1819
.L1820:
	leaq	g_cur(%rip), %rax
	movslq	(%rax), %rdx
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
	je	.L1822
	leaq	.LC27(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	check_punct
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
.L1822:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1821
	movl	$0, %eax
	call	next_token
	addq	$0, %rsp
	jmp	.L1820
.L1821:
	leaq	.LC27(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	check_punct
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
	je	.L1824
	movl	$0, %eax
	call	next_token
	addq	$0, %rsp
.L1824:
.L1819:
	jmp	.L1816
.L1817:
	movq	-24(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1826
	movq	-24(%rbp), %rax
	pushq	%rax
	subq	$8, %rsp
	movl	$0, %eax
	call	diag_errors
	addq	$8, %rsp
	addq	$0, %rsp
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
.L1826:
	leaq	g_program(%rip), %rax
	jmp	.Lepi_422
.Lepi_422:
	leave
	ret
	.size	parse_program, .-parse_program
	.text
	.globl	field_size_public
	.type	field_size_public, @function
field_size_public:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$16, %rsp
	movq	%rdi, %rax
	movq	%rax, -8(%rbp)
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	field_size
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	jmp	.Lepi_423
.Lepi_423:
	leave
	ret
	.size	field_size_public, .-field_size_public
	.text
	.globl	field_align_public
	.type	field_align_public, @function
field_align_public:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$16, %rsp
	movq	%rdi, %rax
	movq	%rax, -8(%rbp)
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	field_align
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	jmp	.Lepi_424
.Lepi_424:
	leave
	ret
	.size	field_align_public, .-field_align_public
	.section .note.GNU-stack,"",@progbits
	.section .rodata
.LC0:
	.byte	95,66,105,116,73,110,116,32,119,105,100,116,104,32,109,117
	.byte	115,116,32,98,101,32,98,101,116,119,101,101,110,32,37,100
	.byte	32,97,110,100,32,37,100
	.byte	0
	.section .rodata
.LC1:
	.byte	101,120,112,101,99,116,101,100,32,39,37,115,39,44,32,103
	.byte	111,116,32,39,37,46,42,115,39
	.byte	0
	.section .rodata
.LC2:
	.byte	101,120,112,101,99,116,101,100,32,105,100,101,110,116,105,102
	.byte	105,101,114,44,32,103,111,116,32,39,37,46,42,115,39
	.byte	0
	.section .rodata
.LC3:
	.byte	105,100,101,110,116,105,102,105,101,114,32,116,111,111,32,108
	.byte	111,110,103
	.byte	0
	.section .rodata
.LC4:
	.byte	97,108,105,103,110,97,115
	.byte	0
	.section .rodata
.LC5:
	.byte	95,65,108,105,103,110,97,115
	.byte	0
	.section .rodata
.LC6:
	.byte	40
	.byte	0
	.section .rodata
.LC7:
	.byte	41
	.byte	0
	.section .rodata
.LC8:
	.byte	39,97,108,105,103,110,97,115,39,32,114,101,113,117,105,114
	.byte	101,115,32,97,32,99,111,109,112,108,101,116,101,32,111,98
	.byte	106,101,99,116,32,116,121,112,101
	.byte	0
	.section .rodata
.LC9:
	.byte	39,97,108,105,103,110,97,115,39,32,114,101,113,117,105,114
	.byte	101,115,32,97,110,32,105,110,116,101,103,101,114,32,99,111
	.byte	110,115,116,97,110,116,32,101,120,112,114,101,115,115,105,111
	.byte	110
	.byte	0
	.section .rodata
.LC10:
	.byte	117,110,115,117,112,112,111,114,116,101,100,32,97,108,105,103
	.byte	110,109,101,110,116,32,40,101,120,112,101,99,116,101,100,32
	.byte	122,101,114,111,32,111,114,32,97,32,112,111,119,101,114,32
	.byte	111,102,32,116,119,111,32,117,112,32,116,111,32,52,48,57
	.byte	54,41
	.byte	0
	.section .rodata
.LC11:
	.byte	95,65,116,111,109,105,99
	.byte	0
	.section .rodata
.LC12:
	.byte	105,110,118,97,108,105,100,32,117,110,105,118,101,114,115,97
	.byte	108,32,99,104,97,114,97,99,116,101,114,32,110,97,109,101
	.byte	32,105,110,32,115,116,114,105,110,103
	.byte	0
	.section .rodata
.LC13:
	.byte	101,115,99,97,112,101,32,100,111,101,115,32,110,111,116,32
	.byte	102,105,116,32,105,110,32,97,32,85,84,70,45,49,54,32
	.byte	99,111,100,101,32,117,110,105,116
	.byte	0
	.section .rodata
.LC14:
	.byte	0
	.section .rodata
.LC15:
	.byte	105,110,118,97,108,105,100,32,111,114,32,111,117,116,45,111
	.byte	102,45,114,97,110,103,101,32,98,105,116,45,112,114,101,99
	.byte	105,115,101,32,105,110,116,101,103,101,114,32,108,105,116,101
	.byte	114,97,108
	.byte	0
	.section .rodata
.LC16:
	.byte	105,110,118,97,108,105,100,32,111,114,32,111,117,116,45,111
	.byte	102,45,114,97,110,103,101,32,105,110,116,101,103,101,114,32
	.byte	108,105,116,101,114,97,108
	.byte	0
	.section .rodata
.LC17:
	.byte	100,101,99,105,109,97,108,32,105,110,116,101,103,101,114,32
	.byte	108,105,116,101,114,97,108,32,105,115,32,116,111,111,32,108
	.byte	97,114,103,101,32,102,111,114,32,97,32,115,105,103,110,101
	.byte	100,32,116,121,112,101
	.byte	0
	.section .rodata
.LC18:
	.byte	105,110,118,97,108,105,100,32,102,108,111,97,116,105,110,103
	.byte	32,108,105,116,101,114,97,108
	.byte	0
	.section .rodata
.LC19:
	.byte	123
	.byte	0
	.section .rodata
.LC20:
	.byte	125
	.byte	0
	.section .rodata
.LC21:
	.byte	117,110,101,120,112,101,99,116,101,100,32,101,110,100,32,111
	.byte	102,32,102,105,108,101,32,105,110,32,115,116,114,117,99,116
	.byte	32,100,101,102,105,110,105,116,105,111,110
	.byte	0
	.section .rodata
.LC22:
	.byte	95,83,116,97,116,105,99,95,97,115,115,101,114,116
	.byte	0
	.section .rodata
.LC23:
	.byte	115,116,97,116,105,99,95,97,115,115,101,114,116
	.byte	0
	.section .rodata
.LC24:
	.byte	115,116,97,116,105,99,32,97,115,115,101,114,116,105,111,110
	.byte	32,105,115,32,110,111,116,32,97,110,32,105,110,116,101,103
	.byte	101,114,32,99,111,110,115,116,97,110,116,32,101,120,112,114
	.byte	101,115,115,105,111,110
	.byte	0
	.section .rodata
.LC25:
	.byte	115,116,97,116,105,99,32,97,115,115,101,114,116,105,111,110
	.byte	32,102,97,105,108,101,100
	.byte	0
	.section .rodata
.LC26:
	.byte	101,120,112,101,99,116,101,100,32,102,105,101,108,100,32,116
	.byte	121,112,101,32,105,110,32,115,116,114,117,99,116
	.byte	0
	.section .rodata
.LC27:
	.byte	59
	.byte	0
	.section .rodata
.LC28:
	.byte	42
	.byte	0
	.section .rodata
.LC29:
	.byte	58
	.byte	0
	.section .rodata
.LC30:
	.byte	101,120,112,101,99,116,101,100,32,102,105,101,108,100,32,110
	.byte	97,109,101
	.byte	0
	.section .rodata
.LC31:
	.byte	91
	.byte	0
	.section .rodata
.LC32:
	.byte	93
	.byte	0
	.section .rodata
.LC33:
	.byte	97,114,114,97,121,32,115,105,122,101,32,109,117,115,116,32
	.byte	98,101,32,97,32,112,111,115,105,116,105,118,101,32,99,111
	.byte	110,115,116,97,110,116
	.byte	0
	.section .rodata
.LC34:
	.byte	97,108,105,103,110,109,101,110,116,32,111,110,32,97,32,98
	.byte	105,116,45,102,105,101,108,100
	.byte	0
	.section .rodata
.LC35:
	.byte	97,108,105,103,110,109,101,110,116,32,105,115,32,119,101,97
	.byte	107,101,114,32,116,104,97,110,32,116,104,101,32,109,101,109
	.byte	98,101,114,32,116,121,112,101,32,114,101,113,117,105,114,101
	.byte	115
	.byte	0
	.section .rodata
.LC36:
	.byte	44
	.byte	0
	.section .rodata
.LC37:
	.byte	97,110,111,110,36,37,100
	.byte	0
	.section .rodata
.LC38:
	.byte	37,115
	.byte	0
	.section .rodata
.LC39:
	.byte	95,95,97,116,116,114,105,98,117,116,101,95,95
	.byte	0
	.section .rodata
.LC40:
	.byte	95,95,97,116,116,114,105,98,117,116,101
	.byte	0
	.section .rodata
.LC41:
	.byte	95,95,97,115,109,95,95
	.byte	0
	.section .rodata
.LC42:
	.byte	95,95,97,115,109
	.byte	0
	.section .rodata
.LC43:
	.byte	95,95,100,101,99,108,115,112,101,99
	.byte	0
	.section .rodata
.LC44:
	.byte	101,120,112,101,99,116,101,100,32,115,116,114,117,99,116,47
	.byte	117,110,105,111,110,32,110,97,109,101,44,32,103,111,116,32
	.byte	39,37,46,42,115,39
	.byte	0
	.section .rodata
.LC45:
	.byte	101,110,117,109,32,117,110,100,101,114,108,121,105,110,103,32
	.byte	116,121,112,101,32,109,117,115,116,32,98,101,32,97,110,32
	.byte	105,110,116,101,103,101,114,32,116,121,112,101
	.byte	0
	.section .rodata
.LC46:
	.byte	101,120,112,101,99,116,101,100,32,101,110,117,109,32,110,97
	.byte	109,101,32,111,114,32,98,111,100,121
	.byte	0
	.section .rodata
.LC47:
	.byte	101,120,112,101,99,116,101,100,32,101,110,117,109,101,114,97
	.byte	116,111,114,32,110,97,109,101
	.byte	0
	.section .rodata
.LC48:
	.byte	61
	.byte	0
	.section .rodata
.LC49:
	.byte	101,110,117,109,101,114,97,116,111,114,32,118,97,108,117,101
	.byte	32,109,117,115,116,32,98,101,32,97,110,32,105,110,116,101
	.byte	103,101,114,32,99,111,110,115,116,97,110,116,32,101,120,112
	.byte	114,101,115,115,105,111,110
	.byte	0
	.section .rodata
.LC50:
	.byte	101,110,117,109,101,114,97,116,111,114,32,118,97,108,117,101
	.byte	32,105,115,32,111,117,116,32,111,102,32,114,97,110,103,101
	.byte	32,102,111,114,32,105,116,115,32,117,110,100,101,114,108,121
	.byte	105,110,103,32,116,121,112,101
	.byte	0
	.section .rodata
.LC51:
	.byte	105,109,112,108,105,99,105,116,32,101,110,117,109,101,114,97
	.byte	116,111,114,32,118,97,108,117,101,32,101,120,99,101,101,100
	.byte	115,32,115,117,112,112,111,114,116,101,100,32,105,110,116,101
	.byte	103,101,114,32,114,97,110,103,101
	.byte	0
	.section .rodata
.LC52:
	.byte	110,111,32,115,117,112,112,111,114,116,101,100,32,105,110,116
	.byte	101,103,101,114,32,116,121,112,101,32,114,101,112,114,101,115
	.byte	101,110,116,115,32,97,108,108,32,101,110,117,109,101,114,97
	.byte	116,111,114,115
	.byte	0
	.section .rodata
.LC53:
	.byte	97,110,111,110,101,110,117,109,36,37,100
	.byte	0
	.section .rodata
.LC54:
	.byte	118,97,114,105,97,98,108,121,32,109,111,100,105,102,105,101
	.byte	100,32,116,121,112,101,100,101,102,32,114,101,113,117,105,114
	.byte	101,115,32,98,108,111,99,107,32,115,99,111,112,101
	.byte	0
	.section .rodata
.LC55:
	.byte	101,120,112,101,99,116,101,100,32,116,121,112,101,32,105,110
	.byte	32,116,121,112,101,100,101,102
	.byte	0
	.section .rodata
.LC56:
	.byte	101,120,112,101,99,116,101,100,32,116,121,112,101,100,101,102
	.byte	32,110,97,109,101,44,32,103,111,116,32,39,37,46,42,115
	.byte	39
	.byte	0
	.section .rodata
.LC57:
	.byte	99,111,110,115,116
	.byte	0
	.section .rodata
.LC58:
	.byte	95,95,99,111,110,115,116
	.byte	0
	.section .rodata
.LC59:
	.byte	95,95,99,111,110,115,116,95,95
	.byte	0
	.section .rodata
.LC60:
	.byte	118,111,108,97,116,105,108,101
	.byte	0
	.section .rodata
.LC61:
	.byte	95,95,118,111,108,97,116,105,108,101
	.byte	0
	.section .rodata
.LC62:
	.byte	95,95,118,111,108,97,116,105,108,101,95,95
	.byte	0
	.section .rodata
.LC63:
	.byte	114,101,115,116,114,105,99,116
	.byte	0
	.section .rodata
.LC64:
	.byte	95,95,114,101,115,116,114,105,99,116
	.byte	0
	.section .rodata
.LC65:
	.byte	95,95,114,101,115,116,114,105,99,116,95,95
	.byte	0
	.section .rodata
.LC66:
	.byte	97,117,116,111
	.byte	0
	.section .rodata
.LC67:
	.byte	115,116,114,117,99,116
	.byte	0
	.section .rodata
.LC68:
	.byte	117,110,105,111,110
	.byte	0
	.section .rodata
.LC69:
	.byte	101,110,117,109
	.byte	0
	.section .rodata
.LC70:
	.byte	118,111,105,100
	.byte	0
	.section .rodata
.LC71:
	.byte	117,110,115,105,103,110,101,100
	.byte	0
	.section .rodata
.LC72:
	.byte	115,105,103,110,101,100
	.byte	0
	.section .rodata
.LC73:
	.byte	108,111,110,103
	.byte	0
	.section .rodata
.LC74:
	.byte	100,111,117,98,108,101
	.byte	0
	.section .rodata
.LC75:
	.byte	105,110,116
	.byte	0
	.section .rodata
.LC76:
	.byte	116,111,111,32,109,97,110,121,32,39,108,111,110,103,39,115
	.byte	0
	.section .rodata
.LC77:
	.byte	115,104,111,114,116
	.byte	0
	.section .rodata
.LC78:
	.byte	99,104,97,114
	.byte	0
	.section .rodata
.LC79:
	.byte	99,104,97,114,56,95,116
	.byte	0
	.section .rodata
.LC80:
	.byte	95,66,105,116,73,110,116
	.byte	0
	.section .rodata
.LC81:
	.byte	95,66,105,116,73,110,116,32,119,105,100,116,104,32,109,117
	.byte	115,116,32,98,101,32,97,110,32,105,110,116,101,103,101,114
	.byte	32,99,111,110,115,116,97,110,116,32,101,120,112,114,101,115
	.byte	115,105,111,110
	.byte	0
	.section .rodata
.LC82:
	.byte	95,70,108,111,97,116,49,54
	.byte	0
	.section .rodata
.LC83:
	.byte	95,70,108,111,97,116,51,50
	.byte	0
	.section .rodata
.LC84:
	.byte	95,70,108,111,97,116,54,52
	.byte	0
	.section .rodata
.LC85:
	.byte	102,108,111,97,116
	.byte	0
	.section .rodata
.LC86:
	.byte	95,67,111,109,112,108,101,120
	.byte	0
	.section .rodata
.LC87:
	.byte	95,66,111,111,108
	.byte	0
	.section .rodata
.LC88:
	.byte	98,111,111,108
	.byte	0
	.section .rodata
.LC89:
	.byte	95,73,109,97,103,105,110,97,114,121
	.byte	0
	.section .rodata
.LC90:
	.byte	116,121,112,101,111,102
	.byte	0
	.section .rodata
.LC91:
	.byte	116,121,112,101,111,102,95,117,110,113,117,97,108
	.byte	0
	.section .rodata
.LC92:
	.byte	95,95,116,121,112,101,111,102,95,95
	.byte	0
	.section .rodata
.LC93:
	.byte	95,95,116,121,112,101,111,102
	.byte	0
	.section .rodata
.LC94:
	.byte	101,120,112,101,99,116,101,100,32,39,40,39,32,97,102,116
	.byte	101,114,32,116,121,112,101,111,102
	.byte	0
	.section .rodata
.LC95:
	.byte	116,121,112,101,111,102,32,111,102,32,117,110,115,117,112,112
	.byte	111,114,116,101,100,32,101,120,112,114,101,115,115,105,111,110
	.byte	59,32,97,115,115,117,109,105,110,103,32,108,111,110,103
	.byte	0
	.section .rodata
.LC96:
	.byte	46
	.byte	0
	.section .rodata
.LC97:
	.byte	101,120,112,101,99,116,101,100,32,105,100,101,110,116,105,102
	.byte	105,101,114,32,105,110,32,100,101,99,108,97,114,97,116,111
	.byte	114,44,32,103,111,116,32,39,37,46,42,115,39
	.byte	0
	.section .rodata
.LC98:
	.byte	43,61
	.byte	0
	.section .rodata
.LC99:
	.byte	45,61
	.byte	0
	.section .rodata
.LC100:
	.byte	42,61
	.byte	0
	.section .rodata
.LC101:
	.byte	47,61
	.byte	0
	.section .rodata
.LC102:
	.byte	37,61
	.byte	0
	.section .rodata
.LC103:
	.byte	60,60,61
	.byte	0
	.section .rodata
.LC104:
	.byte	62,62,61
	.byte	0
	.section .rodata
.LC105:
	.byte	38,61
	.byte	0
	.section .rodata
.LC106:
	.byte	94,61
	.byte	0
	.section .rodata
.LC107:
	.byte	124,61
	.byte	0
	.section .rodata
.LC108:
	.byte	63
	.byte	0
	.section .rodata
.LC109:
	.byte	124,124
	.byte	0
	.section .rodata
.LC110:
	.byte	38,38
	.byte	0
	.section .rodata
.LC111:
	.byte	124
	.byte	0
	.section .rodata
.LC112:
	.byte	94
	.byte	0
	.section .rodata
.LC113:
	.byte	38
	.byte	0
	.section .rodata
.LC114:
	.byte	61,61
	.byte	0
	.section .rodata
.LC115:
	.byte	33,61
	.byte	0
	.section .rodata
.LC116:
	.byte	60
	.byte	0
	.section .rodata
.LC117:
	.byte	60,61
	.byte	0
	.section .rodata
.LC118:
	.byte	62
	.byte	0
	.section .rodata
.LC119:
	.byte	62,61
	.byte	0
	.section .rodata
.LC120:
	.byte	60,60
	.byte	0
	.section .rodata
.LC121:
	.byte	62,62
	.byte	0
	.section .rodata
.LC122:
	.byte	43
	.byte	0
	.section .rodata
.LC123:
	.byte	45
	.byte	0
	.section .rodata
.LC124:
	.byte	47
	.byte	0
	.section .rodata
.LC125:
	.byte	37
	.byte	0
	.section .rodata
.LC126:
	.byte	39,97,108,105,103,110,111,102,39,32,114,101,113,117,105,114
	.byte	101,115,32,97,32,99,111,109,112,108,101,116,101,32,111,98
	.byte	106,101,99,116,32,116,121,112,101
	.byte	0
	.section .rodata
.LC127:
	.byte	115,105,122,101,111,102
	.byte	0
	.section .rodata
.LC128:
	.byte	97,108,105,103,110,111,102
	.byte	0
	.section .rodata
.LC129:
	.byte	95,65,108,105,103,110,111,102
	.byte	0
	.section .rodata
.LC130:
	.byte	95,95,114,101,97,108,95,95
	.byte	0
	.section .rodata
.LC131:
	.byte	95,95,105,109,97,103,95,95
	.byte	0
	.section .rodata
.LC132:
	.byte	43,43
	.byte	0
	.section .rodata
.LC133:
	.byte	45,45
	.byte	0
	.section .rodata
.LC134:
	.byte	33
	.byte	0
	.section .rodata
.LC135:
	.byte	126
	.byte	0
	.section .rodata
.LC136:
	.byte	45,62
	.byte	0
	.section .rodata
.LC137:
	.byte	95,95,102,117,110,99,95,95
	.byte	0
	.section .rodata
.LC138:
	.byte	95,95,70,85,78,67,84,73,79,78,95,95
	.byte	0
	.section .rodata
.LC139:
	.byte	105,110,118,97,108,105,100,32,99,104,97,114,97,99,116,101
	.byte	114,32,99,111,110,115,116,97,110,116
	.byte	0
	.section .rodata
.LC140:
	.byte	105,110,99,111,109,112,97,116,105,98,108,101,32,115,116,114
	.byte	105,110,103,32,108,105,116,101,114,97,108,32,112,114,101,102
	.byte	105,120,101,115
	.byte	0
	.section .rodata
.LC141:
	.byte	95,95,98,117,105,108,116,105,110,95,101,120,112,101,99,116
	.byte	0
	.section .rodata
.LC142:
	.byte	95,95,98,117,105,108,116,105,110,95,99,111,110,115,116,97
	.byte	110,116,95,112
	.byte	0
	.section .rodata
.LC143:
	.byte	95,95,98,117,105,108,116,105,110,95,116,121,112,101,115,95
	.byte	99,111,109,112,97,116,105,98,108,101,95,112
	.byte	0
	.section .rodata
.LC144:
	.byte	95,95,98,117,105,108,116,105,110,95,117,110,114,101,97,99
	.byte	104,97,98,108,101
	.byte	0
	.section .rodata
.LC145:
	.byte	95,95,99,99,50,51,95,97,116,111,109,105,99,95,105,115
	.byte	95,108,111,99,107,95,102,114,101,101
	.byte	0
	.section .rodata
.LC146:
	.byte	95,95,99,99,50,51,95,97,116,111,109,105,99,95,116,104
	.byte	114,101,97,100,95,102,101,110,99,101
	.byte	0
	.section .rodata
.LC147:
	.byte	95,95,99,99,50,51,95,97,116,111,109,105,99,95,115,105
	.byte	103,110,97,108,95,102,101,110,99,101
	.byte	0
	.section .rodata
.LC148:
	.byte	95,95,97,116,111,109,105,99,95,102,101,116,99,104,95,97
	.byte	100,100
	.byte	0
	.section .rodata
.LC149:
	.byte	95,95,98,117,105,108,116,105,110,95,97,116,111,109,105,99
	.byte	95,102,101,116,99,104,95,97,100,100
	.byte	0
	.section .rodata
.LC150:
	.byte	95,95,97,116,111,109,105,99,95,102,101,116,99,104,95,115
	.byte	117,98
	.byte	0
	.section .rodata
.LC151:
	.byte	95,95,98,117,105,108,116,105,110,95,97,116,111,109,105,99
	.byte	95,102,101,116,99,104,95,115,117,98
	.byte	0
	.section .rodata
.LC152:
	.byte	95,95,99,99,50,51,95,97,116,111,109,105,99,95,102,101
	.byte	116,99,104,95,97,110,100
	.byte	0
	.section .rodata
.LC153:
	.byte	95,95,99,99,50,51,95,97,116,111,109,105,99,95,102,101
	.byte	116,99,104,95,111,114
	.byte	0
	.section .rodata
.LC154:
	.byte	95,95,99,99,50,51,95,97,116,111,109,105,99,95,102,101
	.byte	116,99,104,95,120,111,114
	.byte	0
	.section .rodata
.LC155:
	.byte	95,95,99,99,50,51,95,97,116,111,109,105,99,95,99,111
	.byte	109,112,97,114,101,95,101,120,99,104,97,110,103,101
	.byte	0
	.section .rodata
.LC156:
	.byte	95,95,99,99,50,51,95,97,116,111,109,105,99,95,101,120
	.byte	99,104,97,110,103,101
	.byte	0
	.section .rodata
.LC157:
	.byte	95,95,98,117,105,108,116,105,110,95,118,97,95,115,116,97
	.byte	114,116
	.byte	0
	.section .rodata
.LC158:
	.byte	95,95,98,117,105,108,116,105,110,95,118,97,95,97,114,103
	.byte	0
	.section .rodata
.LC159:
	.byte	95,95,98,117,105,108,116,105,110,95,111,102,102,115,101,116
	.byte	111,102
	.byte	0
	.section .rodata
.LC160:
	.byte	111,102,102,115,101,116,111,102
	.byte	0
	.section .rodata
.LC161:
	.byte	111,102,102,115,101,116,111,102,32,111,102,32,105,110,99,111
	.byte	109,112,108,101,116,101,32,116,121,112,101,32,39,37,115,39
	.byte	0
	.section .rodata
.LC162:
	.byte	110,111,32,109,101,109,98,101,114,32,110,97,109,101,100,32
	.byte	39,37,115,39,32,105,110,32,111,102,102,115,101,116,111,102
	.byte	0
	.section .rodata
.LC163:
	.byte	116,114,117,101
	.byte	0
	.section .rodata
.LC164:
	.byte	102,97,108,115,101
	.byte	0
	.section .rodata
.LC165:
	.byte	110,117,108,108,112,116,114
	.byte	0
	.section .rodata
.LC166:
	.byte	95,71,101,110,101,114,105,99
	.byte	0
	.section .rodata
.LC167:
	.byte	100,101,102,97,117,108,116
	.byte	0
	.section .rodata
.LC168:
	.byte	116,121,112,101,100,101,102,32,110,97,109,101,32,39,37,115
	.byte	39,32,99,97,110,110,111,116,32,98,101,32,117,115,101,100
	.byte	32,97,115,32,97,110,32,101,120,112,114,101,115,115,105,111
	.byte	110
	.byte	0
	.section .rodata
.LC169:
	.byte	101,120,112,101,99,116,101,100,32,101,120,112,114,101,115,115
	.byte	105,111,110,44,32,103,111,116,32,39,37,46,42,115,39
	.byte	0
	.section .rodata
.LC170:
	.byte	117,110,101,120,112,101,99,116,101,100,32,101,110,100,32,111
	.byte	102,32,102,105,108,101,32,105,110,32,98,108,111,99,107
	.byte	0
	.section .rodata
.LC171:
	.byte	97,108,105,103,110,109,101,110,116,32,111,110,32,97,32,102
	.byte	117,110,99,116,105,111,110
	.byte	0
	.section .rodata
.LC172:
	.byte	98,108,111,99,107,45,115,99,111,112,101,32,102,117,110,99
	.byte	116,105,111,110,32,100,101,99,108,97,114,97,116,105,111,110
	.byte	32,99,97,110,110,111,116,32,98,101,32,115,116,97,116,105
	.byte	99
	.byte	0
	.section .rodata
.LC173:
	.byte	95,95,115,116,95,37,100,95,37,115
	.byte	0
	.section .rodata
.LC174:
	.byte	101,120,112,101,99,116,101,100,32,97,32,115,116,114,105,110
	.byte	103,32,108,105,116,101,114,97,108,32,105,110,32,115,116,97
	.byte	116,105,99,32,97,115,115,101,114,116,105,111,110
	.byte	0
	.section .rodata
.LC175:
	.byte	99,97,115,101
	.byte	0
	.section .rodata
.LC176:
	.byte	99,97,115,101,32,108,97,98,101,108,32,105,115,32,110,111
	.byte	116,32,97,110,32,105,110,116,101,103,101,114,32,99,111,110
	.byte	115,116,97,110,116,32,101,120,112,114,101,115,115,105,111,110
	.byte	0
	.section .rodata
.LC177:
	.byte	116,121,112,101,100,101,102
	.byte	0
	.section .rodata
.LC178:
	.byte	114,101,116,117,114,110
	.byte	0
	.section .rodata
.LC179:
	.byte	98,114,101,97,107
	.byte	0
	.section .rodata
.LC180:
	.byte	99,111,110,116,105,110,117,101
	.byte	0
	.section .rodata
.LC181:
	.byte	103,111,116,111
	.byte	0
	.section .rodata
.LC182:
	.byte	105,102
	.byte	0
	.section .rodata
.LC183:
	.byte	101,108,115,101
	.byte	0
	.section .rodata
.LC184:
	.byte	119,104,105,108,101
	.byte	0
	.section .rodata
.LC185:
	.byte	100,111
	.byte	0
	.section .rodata
.LC186:
	.byte	101,120,112,101,99,116,101,100,32,39,119,104,105,108,101,39
	.byte	32,105,110,32,100,111,45,119,104,105,108,101
	.byte	0
	.section .rodata
.LC187:
	.byte	102,111,114
	.byte	0
	.section .rodata
.LC188:
	.byte	115,119,105,116,99,104
	.byte	0
	.section .rodata
.LC189:
	.byte	117,110,101,120,112,101,99,116,101,100,32,101,110,100,32,111
	.byte	102,32,102,105,108,101,32,105,110,32,115,119,105,116,99,104
	.byte	0
	.section .rodata
.LC190:
	.byte	99,111,110,115,116,101,120,112,114
	.byte	0
	.section .rodata
.LC191:
	.byte	115,116,97,116,105,99
	.byte	0
	.section .rodata
.LC192:
	.byte	101,120,116,101,114,110
	.byte	0
	.section .rodata
.LC193:
	.byte	114,101,103,105,115,116,101,114
	.byte	0
	.section .rodata
.LC194:
	.byte	95,84,104,114,101,97,100,95,108,111,99,97,108
	.byte	0
	.section .rodata
.LC195:
	.byte	46,46,46
	.byte	0
	.section .rodata
.LC196:
	.byte	101,120,112,101,99,116,101,100,32,112,97,114,97,109,101,116
	.byte	101,114,32,116,121,112,101,44,32,103,111,116,32,39,37,46
	.byte	42,115,39
	.byte	0
	.section .rodata
.LC197:
	.byte	115,116,97,116,105,99,32,97,114,114,97,121,32,112,97,114
	.byte	97,109,101,116,101,114,32,114,101,113,117,105,114,101,115,32
	.byte	97,110,32,101,120,112,114,101,115,115,105,111,110,32,98,111
	.byte	117,110,100
	.byte	0
	.section .rodata
.LC198:
	.byte	97,114,114,97,121,32,112,97,114,97,109,101,116,101,114,32
	.byte	98,111,117,110,100,32,109,117,115,116,32,98,101,32,112,111
	.byte	115,105,116,105,118,101
	.byte	0
	.section .rodata
.LC199:
	.byte	115,116,97,116,105,99,32,97,114,114,97,121,32,112,97,114
	.byte	97,109,101,116,101,114,32,114,101,113,117,105,114,101,115,32
	.byte	97,32,98,111,117,110,100
	.byte	0
	.section .rodata
.LC200:
	.byte	97,108,105,103,110,109,101,110,116,32,114,101,113,117,105,114
	.byte	101,115,32,97,110,32,111,98,106,101,99,116,32,100,101,99
	.byte	108,97,114,97,116,105,111,110
	.byte	0
	.section .rodata
.LC201:
	.byte	97,114,114,97,121,32,98,111,117,110,100,32,39,42,39,32
	.byte	114,101,113,117,105,114,101,115,32,102,117,110,99,116,105,111
	.byte	110,32,112,114,111,116,111,116,121,112,101,32,115,99,111,112
	.byte	101
	.byte	0
	.section .rodata
.LC202:
	.byte	101,120,112,101,99,116,101,100,32,39,123,39,32,111,114,32
	.byte	39,59,39,32,97,102,116,101,114,32,102,117,110,99,116,105
	.byte	111,110,32,115,105,103,110,97,116,117,114,101
	.byte	0
	.section .rodata
.LC203:
	.byte	101,120,112,101,99,116,101,100,32,118,97,114,105,97,98,108
	.byte	101,32,110,97,109,101,32,105,110,32,103,108,111,98,97,108
	.byte	32,100,101,99,108,97,114,97,116,105,111,110
	.byte	0
	.section .rodata
.LC204:
	.byte	105,110,108,105,110,101
	.byte	0
	.section .rodata
.LC205:
	.byte	95,78,111,114,101,116,117,114,110
	.byte	0
	.section .rodata
.LC206:
	.byte	95,95,105,110,108,105,110,101
	.byte	0
	.section .rodata
.LC207:
	.byte	95,95,105,110,108,105,110,101,95,95
	.byte	0
	.section .rodata
.LC208:
	.byte	95,95,102,111,114,99,101,105,110,108,105,110,101
	.byte	0
	.section .rodata
.LC209:
	.byte	101,120,112,101,99,116,101,100,32,100,101,99,108,97,114,97
	.byte	116,105,111,110,44,32,103,111,116,32,39,37,46,42,115,39
	.byte	0
