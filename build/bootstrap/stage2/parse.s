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
	.balign	1
g_std_c23:
	.byte	1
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
	.balign	8
__st_0_sync_kws:
	.quad	.LC0
	.quad	.LC1
	.quad	.LC2
	.quad	.LC3
	.quad	.LC4
	.quad	0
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
.Lepi_335:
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
.Lepi_336:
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
.Lepi_340:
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
	jmp	.Lepi_341
.Lepi_341:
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
	leaq	.LC5(%rip), %rax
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
	jmp	.Lepi_342
.Lepi_342:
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
	jmp	.Lepi_343
.Lepi_343:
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
	jmp	.Lepi_344
.L42:
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	type_ptr
	addq	$8, %rsp
	addq	$8, %rsp
	jmp	.Lepi_344
.Lepi_344:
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
	jmp	.Lepi_345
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
.Lepi_345:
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
	jmp	.Lepi_346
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
	jmp	.Lepi_346
.Lepi_346:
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
	jmp	.Lepi_347
.Lepi_347:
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
	jmp	.Lepi_348
.Lepi_348:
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
.Lepi_349:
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
	jmp	.Lepi_350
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
	jmp	.Lepi_350
.Lepi_350:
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
	jmp	.Lepi_351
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
	jmp	.Lepi_351
.Lepi_351:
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
.Lepi_352:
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
	jmp	.Lepi_353
.Lepi_353:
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
	jmp	.Lepi_354
.Lepi_354:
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
	jmp	.Lepi_355
.L72:
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_355
.Lepi_355:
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
	jmp	.Lepi_356
.L74:
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_356
.Lepi_356:
	leave
	ret
	.size	accept_kw, .-accept_kw
	.text
	.type	is_sync_token, @function
is_sync_token:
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
	testq	%rax, %rax
	jne	.L77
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
.L77:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L76
	movq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_357
.L76:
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
	je	.L79
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_357
.L79:
	leaq	__st_0_sync_kws(%rip), %rax
	movq	%rax, -8(%rbp)
.L80:
	movq	-8(%rbp), %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L81
	movq	-8(%rbp), %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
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
	je	.L84
	movq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_357
.L84:
.L82:
	leaq	-8(%rbp), %rax
	movq	%rax, %rcx
	movq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$8, %rdx
	movq	%rcx, %rax
	movq	%rdx, (%rax)
	movq	%r8, %rax
	jmp	.L80
.L81:
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_357
.Lepi_357:
	leave
	ret
	.size	is_sync_token, .-is_sync_token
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
	je	.L85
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
	leaq	.LC8(%rip), %rax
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
.L87:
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
	je	.L89
	movl	$0, %eax
	call	is_sync_token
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
.L89:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L88
	movl	$0, %eax
	call	next_token
	addq	$0, %rsp
	jmp	.L87
.L88:
	jmp	.L86
.L85:
	movl	$0, %eax
	call	next_token
	addq	$0, %rsp
.L86:
.Lepi_358:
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
	je	.L91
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
	leaq	.LC9(%rip), %rax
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
	jmp	.Lepi_359
.L91:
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
	jmp	.Lepi_359
.Lepi_359:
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
	je	.L93
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_360
.L93:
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
	je	.L95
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
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_360
.L95:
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
	jmp	.Lepi_360
.Lepi_360:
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
	movq	$112, %rax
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
	jmp	.Lepi_361
.Lepi_361:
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
	movq	$112, %rax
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
	jmp	.Lepi_362
.Lepi_362:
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
	movq	$112, %rax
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
	jmp	.Lepi_363
.Lepi_363:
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
	movq	$112, %rax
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
	jmp	.Lepi_364
.Lepi_364:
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
	movq	$112, %rax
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
	jmp	.Lepi_365
.Lepi_365:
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
	movq	$112, %rax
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
	jmp	.Lepi_366
.Lepi_366:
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
	movq	$112, %rax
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
	jmp	.Lepi_367
.Lepi_367:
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
	movq	$112, %rax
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
	jmp	.Lepi_368
.Lepi_368:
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
	movq	$112, %rax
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
	jmp	.Lepi_369
.Lepi_369:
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
	movq	$112, %rax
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
	jmp	.Lepi_370
.Lepi_370:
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
	movq	$112, %rax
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
	jmp	.Lepi_371
.Lepi_371:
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
	movq	$112, %rax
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
	jmp	.Lepi_372
.Lepi_372:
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
	movq	$112, %rax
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
	jmp	.Lepi_373
.Lepi_373:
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
	movq	$112, %rax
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
	jmp	.Lepi_374
.Lepi_374:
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
.L96:
	leaq	.LC11(%rip), %rax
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
	jne	.L98
	leaq	.LC12(%rip), %rax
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
.L98:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L97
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
	leaq	.LC13(%rip), %rax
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
	je	.L101
	leaq	.LC14(%rip), %rax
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
.L101:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L99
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
	je	.L103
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
.L103:
	jmp	.L100
.L99:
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
	je	.L105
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
.L105:
.L100:
	leaq	.LC14(%rip), %rax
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
	jne	.L109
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
.L109:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L108
	movq	-608(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L110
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
.L110:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L108:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L106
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
	jmp	.L107
.L106:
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
	je	.L112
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
.L112:
.L107:
	movl	$0, %eax
	call	skip_attributes
	addq	$0, %rsp
	jmp	.L96
.L97:
	movslq	-8(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	jmp	.Lepi_387
.Lepi_387:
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
.L113:
	leaq	.LC18(%rip), %rax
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
	je	.L114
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
	jmp	.L113
.L114:
.Lepi_418:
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
	leaq	.LC13(%rip), %rax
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
	je	.L116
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
.L116:
	movq	-16(%rbp), %rax
	jmp	.Lepi_419
.Lepi_419:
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
	je	.L118
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_423
.L118:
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
	leaq	.LC14(%rip), %rax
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
	jmp	.Lepi_423
.Lepi_423:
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
	je	.L120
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
	jmp	.Lepi_424
.L120:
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
	je	.L121
	movq	$2, %rax
	jmp	.L122
.L121:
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
	je	.L123
	movq	$3, %rax
	jmp	.L124
.L123:
	movq	$4, %rax
.L124:
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
.L122:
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
.L125:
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
	je	.L126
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
.L127:
	leaq	-32(%rbp), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	subq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
	jmp	.L125
.L126:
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
	je	.L128
	movq	$192, %rax
	jmp	.L129
.L128:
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
	je	.L130
	movq	$224, %rax
	jmp	.L131
.L130:
	movq	$240, %rax
.L131:
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
.L129:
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
	jmp	.Lepi_424
.Lepi_424:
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
	je	.L132
	movq	$1, %rax
	jmp	.L133
.L132:
	movq	$2, %rax
.L133:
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
.L134:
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
	je	.L135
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
	jne	.L137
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
.L137:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L136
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
.L136:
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
	je	.L138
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
	jmp	.L139
.L138:
	movzbl	-88(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L140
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
	je	.L143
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
	leaq	.LC19(%rip), %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	diag_error
	addq	$8, %rsp
	addq	$24, %rsp
.L143:
	jmp	.L141
.L140:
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
.L141:
.L139:
	movzbl	-16(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L146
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
.L146:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L145
	movzbl	-88(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	xorq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L147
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
	leaq	.LC20(%rip), %rax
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
	jmp	.L148
.L147:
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
.L148:
.L145:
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
	jmp	.L134
.L135:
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
	jmp	.Lepi_425
.Lepi_425:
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
	je	.L150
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
	leaq	.LC21(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	strdup
	addq	$8, %rsp
	addq	$8, %rsp
	jmp	.Lepi_426
.L150:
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
	je	.L154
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
.L154:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L153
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
.L153:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L151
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
	jmp	.L152
.L151:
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
	jne	.L158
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
.L158:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L157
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
.L157:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L156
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
	jne	.L161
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
.L161:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L160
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
.L160:
.L156:
.L152:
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
.L162:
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
	je	.L163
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
	je	.L164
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
	jne	.L168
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
.L168:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L166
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
	je	.L169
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
	jmp	.L170
.L169:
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
	leaq	.LC19(%rip), %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	diag_error
	addq	$8, %rsp
	addq	$24, %rsp
.L170:
	jmp	.L167
.L166:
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
.L167:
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
	jmp	.L165
.L164:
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
.L165:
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
	je	.L172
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
.L172:
	jmp	.L162
.L163:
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
	jmp	.Lepi_426
.Lepi_426:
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
.L173:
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
	je	.L174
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
	je	.L178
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
.L178:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L177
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
.L177:
.L175:
	leaq	-40(%rbp), %rax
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
	je	.L179
	movq	$8, %rax
	jmp	.L180
.L179:
	movq	$10, %rax
.L180:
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
	je	.L182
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
	jne	.L185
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
.L185:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L183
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
	jmp	.L184
.L183:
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
	jne	.L188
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
.L188:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L186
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
	jmp	.L187
.L186:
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
	jne	.L191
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
.L191:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L190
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
.L190:
.L187:
.L184:
.L182:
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
	jne	.L194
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
.L194:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L193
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
.L193:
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
	je	.L198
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
.L198:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L197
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
	je	.L199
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
.L199:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L197:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L196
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
	je	.L202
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
	jne	.L203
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
.L203:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L202:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L201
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
.L201:
	movq	-64(%rbp), %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L207
	movzbl	-88(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L207:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L206
	movzbl	-80(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L206:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L205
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
	leaq	.LC22(%rip), %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	diag_error
	addq	$8, %rsp
	addq	$24, %rsp
.L205:
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -112(%rbp)
	movq	-72(%rbp), %rax
	movq	%rax, -120(%rbp)
.L208:
	movq	-120(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L209
	leaq	-112(%rbp), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
.L210:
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
	jmp	.L208
.L209:
	movslq	-112(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	xorq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L212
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
.L212:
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
	jmp	.Lepi_427
.L196:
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
	jne	.L215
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
.L215:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L214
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
	je	.L217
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
.L217:
.L214:
	movzbl	-96(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	xorq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L220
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
	jne	.L221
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
.L219:
	movq	-64(%rbp), %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L225
	movzbl	-88(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L225:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L224
	movzbl	-80(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L224:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L223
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
	leaq	.LC23(%rip), %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	diag_error
	addq	$8, %rsp
	addq	$24, %rsp
.L223:
	movslq	-104(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	xorq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L229
	movzbl	-96(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	xorq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L229:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L228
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
.L228:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L226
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
	jmp	.L227
.L226:
	movslq	-104(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	xorq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L233
	movzbl	-96(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L234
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
.L234:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L233:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L232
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
.L232:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L230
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
	jmp	.L231
.L230:
	movzbl	-96(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	xorq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L237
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
.L237:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L235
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
	je	.L238
	movq	$12, %rax
	jmp	.L239
.L238:
	movq	$10, %rax
.L239:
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
	jmp	.L236
.L235:
	movzbl	-96(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L242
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
.L242:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L240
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
	je	.L243
	movq	$13, %rax
	jmp	.L244
.L243:
	movq	$11, %rax
.L244:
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
	jmp	.L241
.L240:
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
	leaq	.LC24(%rip), %rax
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
.L241:
.L236:
.L231:
.L227:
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
	jmp	.Lepi_427
.Lepi_427:
	leave
	ret
	.size	parse_integer_literal, .-parse_integer_literal
	.text
	.type	eval_float_token, @function
eval_float_token:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$160, %rsp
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
	call	tok_text
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, -48(%rbp)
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
	movq	%rax, -56(%rbp)
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, -64(%rbp)
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, -72(%rbp)
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, -80(%rbp)
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, -88(%rbp)
	movslq	-56(%rbp), %rax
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
	je	.L247
	movslq	-56(%rbp), %rax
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
	movq	-48(%rbp), %rax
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
	jne	.L248
	movslq	-56(%rbp), %rax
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
	movq	-48(%rbp), %rax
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
.L248:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L247:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L246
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
	leaq	-56(%rbp), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	subq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
.L246:
	movslq	-56(%rbp), %rax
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
	je	.L253
	movslq	-56(%rbp), %rax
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
	movq	-48(%rbp), %rax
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
	jne	.L254
	movslq	-56(%rbp), %rax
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
	movq	-48(%rbp), %rax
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
.L254:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L253:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L252
	movslq	-56(%rbp), %rax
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
	movq	-48(%rbp), %rax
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
.L252:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L251
	movslq	-56(%rbp), %rax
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
	movq	-48(%rbp), %rax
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
.L251:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L250
	leaq	-80(%rbp), %rax
	pushq	%rax
	movq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, %rdx
	popq	%rax
	movb	%dl, (%rax)
	movq	%rdx, %rax
	leaq	-56(%rbp), %rax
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
.L250:
	movslq	-56(%rbp), %rax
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
	je	.L257
	movslq	-56(%rbp), %rax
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
	movq	-48(%rbp), %rax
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
	jne	.L258
	movslq	-56(%rbp), %rax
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
	movq	-48(%rbp), %rax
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
.L258:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L257:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L255
	leaq	-72(%rbp), %rax
	pushq	%rax
	movq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, %rdx
	popq	%rax
	movb	%dl, (%rax)
	movq	%rdx, %rax
	leaq	-56(%rbp), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	subq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
	jmp	.L256
.L255:
	movslq	-56(%rbp), %rax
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
	je	.L261
	movslq	-56(%rbp), %rax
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
	movq	-48(%rbp), %rax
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
	jne	.L262
	movslq	-56(%rbp), %rax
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
	movq	-48(%rbp), %rax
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
.L262:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L261:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L260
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
	leaq	-56(%rbp), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	subq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
.L260:
.L256:
	movzbl	-64(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	xorq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L267
	movzbl	-72(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L267:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L266
	movslq	-56(%rbp), %rax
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
.L266:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L265
	movslq	-56(%rbp), %rax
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
	movq	-48(%rbp), %rax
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
	jne	.L268
	movslq	-56(%rbp), %rax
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
	movq	-48(%rbp), %rax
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
.L268:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L265:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L264
	leaq	-56(%rbp), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	subq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
.L264:
	movslq	-56(%rbp), %rax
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
	movq	%rax, -96(%rbp)
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -104(%rbp)
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -112(%rbp)
.L269:
	movslq	-112(%rbp), %rax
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
	je	.L270
	movslq	-112(%rbp), %rax
	movq	%rax, %rcx
	pushq	%rcx
	movq	-48(%rbp), %rax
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
	je	.L274
	movslq	-112(%rbp), %rax
	movq	%rax, %rcx
	pushq	%rcx
	movq	-48(%rbp), %rax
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
.L274:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L273
	leaq	-104(%rbp), %rax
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
	movq	-96(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	pushq	%rax
	movslq	-112(%rbp), %rax
	movq	%rax, %rcx
	pushq	%rcx
	movq	-48(%rbp), %rax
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
.L273:
.L271:
	leaq	-112(%rbp), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
	jmp	.L269
.L270:
	movslq	-104(%rbp), %rax
	movq	%rax, %rcx
	pushq	%rcx
	movq	-96(%rbp), %rax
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
	movq	%rax, -120(%rbp)
	movq	-16(%rbp), %rax
	pushq	%rax
	movzbl	-72(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, %rdx
	popq	%rax
	movb	%dl, (%rax)
	movq	%rdx, %rax
	movq	-24(%rbp), %rax
	pushq	%rax
	movzbl	-80(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, %rdx
	popq	%rax
	movb	%dl, (%rax)
	movq	%rdx, %rax
	movq	-32(%rbp), %rax
	pushq	%rax
	movzbl	-88(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, %rdx
	popq	%rax
	movb	%dl, (%rax)
	movq	%rdx, %rax
	.section .rodata
.LT275:
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.text
	fldt	.LT275(%rip)
	fstpt	-144(%rbp)
	movzbl	-88(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L276
	leaq	-144(%rbp), %rax
	pushq	%rax
	movq	-96(%rbp), %rax
	pushq	%rax
	leaq	-120(%rbp), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	subq	$8, %rsp
	movl	$0, %eax
	call	strtold
	addq	$8, %rsp
	addq	$16, %rsp
	popq	%rax
	fld	%st(0)
	fstpt	(%rax)
	fstp	%st(0)
	leaq	-152(%rbp), %rax
	pushq	%rax
	leaq	-144(%rbp), %rax
	fldt	(%rax)
	fstpl	-8(%rsp)
	movsd	-8(%rsp), %xmm0
	popq	%rax
	movsd	%xmm0, (%rax)
	jmp	.L277
.L276:
	leaq	-152(%rbp), %rax
	pushq	%rax
	movzbl	-72(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L280
	movzbl	-80(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L280:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L278
	movq	-96(%rbp), %rax
	pushq	%rax
	leaq	-120(%rbp), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	subq	$8, %rsp
	movl	$0, %eax
	call	strtof
	addq	$8, %rsp
	addq	$16, %rsp
	cvtss2sd	%xmm0, %xmm0
	cvtsd2ss	%xmm0, %xmm0
	cvtss2sd	%xmm0, %xmm0
	jmp	.L279
.L278:
	movq	-96(%rbp), %rax
	pushq	%rax
	leaq	-120(%rbp), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	subq	$8, %rsp
	movl	$0, %eax
	call	strtod
	addq	$8, %rsp
	addq	$16, %rsp
.L279:
	popq	%rax
	movsd	%xmm0, (%rax)
	leaq	-144(%rbp), %rax
	pushq	%rax
	leaq	-152(%rbp), %rax
	movsd	(%rax), %xmm0
	movsd	%xmm0, -8(%rsp)
	fldl	-8(%rsp)
	popq	%rax
	fld	%st(0)
	fstpt	(%rax)
	fstp	%st(0)
.L277:
	movq	-40(%rbp), %rax
	pushq	%rax
	leaq	-144(%rbp), %rax
	fldt	(%rax)
	popq	%rax
	fld	%st(0)
	fstpt	(%rax)
	fstp	%st(0)
	movslq	-104(%rbp), %rax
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
	je	.L282
	movq	$0, %rax
	movq	%rax, %rcx
	pushq	%rcx
	movq	-96(%rbp), %rax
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
.L282:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L281
	movq	$1, %rax
	movq	%rax, %rcx
	pushq	%rcx
	movq	-96(%rbp), %rax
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
	jne	.L283
	movq	$1, %rax
	movq	%rax, %rcx
	pushq	%rcx
	movq	-96(%rbp), %rax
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
.L283:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L281:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, -160(%rbp)
	movq	-120(%rbp), %rax
	pushq	%rax
	movq	-96(%rbp), %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L287
	movq	-120(%rbp), %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L287:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L286
	movzbl	-160(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L289
	movq	-96(%rbp), %rax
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
.L289:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L288
	movq	-96(%rbp), %rax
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
.L288:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L286:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L285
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
.L285:
	movq	-96(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	free
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	-152(%rbp), %rax
	movsd	(%rax), %xmm0
	jmp	.Lepi_428
.Lepi_428:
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
	je	.L290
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
.L290:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_429
.Lepi_429:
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
	je	.L292
	movq	$1, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	jmp	.Lepi_430
.L292:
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
	je	.L294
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
	jmp	.Lepi_430
.L294:
	movq	-8(%rbp), %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movabsq	$1, %rdx
	cmpq	%rdx, %rax
	je	.L296
	movabsq	$2, %rdx
	cmpq	%rdx, %rax
	je	.L297
	movabsq	$3, %rdx
	cmpq	%rdx, %rax
	je	.L298
	movabsq	$5, %rdx
	cmpq	%rdx, %rax
	je	.L299
	movabsq	$4, %rdx
	cmpq	%rdx, %rax
	je	.L300
	movabsq	$8, %rdx
	cmpq	%rdx, %rax
	je	.L301
	movabsq	$9, %rdx
	cmpq	%rdx, %rax
	je	.L302
	movabsq	$6, %rdx
	cmpq	%rdx, %rax
	je	.L303
	movabsq	$7, %rdx
	cmpq	%rdx, %rax
	je	.L304
	movabsq	$23, %rdx
	cmpq	%rdx, %rax
	je	.L305
	movabsq	$26, %rdx
	cmpq	%rdx, %rax
	je	.L306
	movabsq	$10, %rdx
	cmpq	%rdx, %rax
	je	.L307
	movabsq	$11, %rdx
	cmpq	%rdx, %rax
	je	.L308
	movabsq	$12, %rdx
	cmpq	%rdx, %rax
	je	.L309
	movabsq	$13, %rdx
	cmpq	%rdx, %rax
	je	.L310
	movabsq	$16, %rdx
	cmpq	%rdx, %rax
	je	.L311
	movabsq	$19, %rdx
	cmpq	%rdx, %rax
	je	.L312
	movabsq	$14, %rdx
	cmpq	%rdx, %rax
	je	.L313
	movabsq	$15, %rdx
	cmpq	%rdx, %rax
	je	.L314
	movabsq	$17, %rdx
	cmpq	%rdx, %rax
	je	.L315
	movabsq	$18, %rdx
	cmpq	%rdx, %rax
	je	.L316
	movabsq	$21, %rdx
	cmpq	%rdx, %rax
	je	.L317
	movabsq	$22, %rdx
	cmpq	%rdx, %rax
	je	.L318
	jmp	.L319
.L296:
	movq	$1, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	jmp	.Lepi_430
.L297:
.L298:
.L299:
.L300:
	movq	$1, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	jmp	.Lepi_430
.L301:
.L302:
	movq	$2, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	jmp	.Lepi_430
.L303:
.L304:
	movq	$4, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	jmp	.Lepi_430
.L305:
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
	je	.L320
	movq	-8(%rbp), %rax
	addq	$4, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	jmp	.L321
.L320:
	movq	$4, %rax
.L321:
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	jmp	.Lepi_430
.L306:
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
	je	.L322
	movq	-8(%rbp), %rax
	addq	$4, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	jmp	.L323
.L322:
	movq	$4, %rax
.L323:
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	jmp	.Lepi_430
.L307:
.L308:
.L309:
.L310:
.L311:
.L312:
	movq	$8, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	jmp	.Lepi_430
.L313:
	movq	$4, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	jmp	.Lepi_430
.L314:
	movq	$2, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	jmp	.Lepi_430
.L315:
	movq	$16, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	jmp	.Lepi_430
.L316:
	movq	-8(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L324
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
	jmp	.L325
.L324:
	movq	$8, %rax
.L325:
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	jmp	.Lepi_430
.L317:
.L318:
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
	je	.L328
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
.L328:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L327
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
.L327:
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
	je	.L331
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
.L331:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L330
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
	je	.L332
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
	jmp	.L333
.L332:
	movq	$4, %rax
.L333:
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	jmp	.Lepi_430
.L330:
	movq	$4, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	jmp	.Lepi_430
.L319:
	movq	$8, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	jmp	.Lepi_430
.L295:
.Lepi_430:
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
	je	.L335
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	jmp	.Lepi_431
.L335:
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
	je	.L337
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
	je	.L339
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	jmp	.Lepi_431
.L339:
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
	jmp	.Lepi_431
.L337:
	movq	-8(%rbp), %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movabsq	$1, %rdx
	cmpq	%rdx, %rax
	je	.L341
	movabsq	$2, %rdx
	cmpq	%rdx, %rax
	je	.L342
	movabsq	$3, %rdx
	cmpq	%rdx, %rax
	je	.L343
	movabsq	$5, %rdx
	cmpq	%rdx, %rax
	je	.L344
	movabsq	$4, %rdx
	cmpq	%rdx, %rax
	je	.L345
	movabsq	$8, %rdx
	cmpq	%rdx, %rax
	je	.L346
	movabsq	$9, %rdx
	cmpq	%rdx, %rax
	je	.L347
	movabsq	$6, %rdx
	cmpq	%rdx, %rax
	je	.L348
	movabsq	$7, %rdx
	cmpq	%rdx, %rax
	je	.L349
	movabsq	$23, %rdx
	cmpq	%rdx, %rax
	je	.L350
	movabsq	$26, %rdx
	cmpq	%rdx, %rax
	je	.L351
	movabsq	$10, %rdx
	cmpq	%rdx, %rax
	je	.L352
	movabsq	$11, %rdx
	cmpq	%rdx, %rax
	je	.L353
	movabsq	$12, %rdx
	cmpq	%rdx, %rax
	je	.L354
	movabsq	$13, %rdx
	cmpq	%rdx, %rax
	je	.L355
	movabsq	$14, %rdx
	cmpq	%rdx, %rax
	je	.L356
	movabsq	$15, %rdx
	cmpq	%rdx, %rax
	je	.L357
	movabsq	$16, %rdx
	cmpq	%rdx, %rax
	je	.L358
	movabsq	$17, %rdx
	cmpq	%rdx, %rax
	je	.L359
	movabsq	$18, %rdx
	cmpq	%rdx, %rax
	je	.L360
	movabsq	$19, %rdx
	cmpq	%rdx, %rax
	je	.L361
	movabsq	$21, %rdx
	cmpq	%rdx, %rax
	je	.L362
	movabsq	$22, %rdx
	cmpq	%rdx, %rax
	je	.L363
	movabsq	$24, %rdx
	cmpq	%rdx, %rax
	je	.L364
	jmp	.L365
.L341:
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	jmp	.Lepi_431
.L342:
.L343:
.L344:
.L345:
	movq	$1, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	jmp	.Lepi_431
.L346:
.L347:
	movq	$2, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	jmp	.Lepi_431
.L348:
.L349:
	movq	$4, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	jmp	.Lepi_431
.L350:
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
	je	.L366
	movq	-8(%rbp), %rax
	addq	$4, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	jmp	.L367
.L366:
	movq	$4, %rax
.L367:
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	jmp	.Lepi_431
.L351:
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
	je	.L368
	movq	-8(%rbp), %rax
	addq	$4, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	jmp	.L369
.L368:
	movq	$4, %rax
.L369:
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	jmp	.Lepi_431
.L352:
.L353:
.L354:
.L355:
	movq	$8, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	jmp	.Lepi_431
.L356:
	movq	$4, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	jmp	.Lepi_431
.L357:
	movq	$2, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	jmp	.Lepi_431
.L358:
	movq	$8, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	jmp	.Lepi_431
.L359:
	movq	$16, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	jmp	.Lepi_431
.L360:
	movq	-8(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L370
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
	jmp	.L371
.L370:
	movq	$16, %rax
.L371:
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	jmp	.Lepi_431
.L361:
	movq	$8, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	jmp	.Lepi_431
.L362:
.L363:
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
	je	.L374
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
.L374:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L373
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
.L373:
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
	je	.L377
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
.L377:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L376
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
	jmp	.Lepi_431
.L376:
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	jmp	.Lepi_431
.L364:
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	jmp	.Lepi_431
.L365:
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	jmp	.Lepi_431
.L340:
.Lepi_431:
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
	jne	.L380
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
.L380:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L379
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	jmp	.Lepi_432
.L379:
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
	je	.L382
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
	je	.L385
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
.L385:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L384
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	jmp	.Lepi_432
.L384:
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
	jmp	.Lepi_432
.L382:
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
	je	.L387
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	jmp	.Lepi_432
.L387:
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
	jmp	.Lepi_432
.Lepi_432:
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
	je	.L389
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
.L390:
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
	je	.L391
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
	je	.L394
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
.L394:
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
	je	.L396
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
.L396:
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
	je	.L398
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
.L398:
.L392:
	leaq	-32(%rbp), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
	jmp	.L390
.L391:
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
	jmp	.Lepi_433
.L389:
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
.L399:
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
	je	.L400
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
	je	.L403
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
.L403:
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
	je	.L405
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
.L405:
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
	je	.L408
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
.L408:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L407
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
.L407:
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
	je	.L410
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
.L410:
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
	je	.L415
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
.L415:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L414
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
.L414:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L413
	movq	-112(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L416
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
	jne	.L417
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
.L417:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L416:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	xorq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L413:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L412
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
	je	.L418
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
	jmp	.L419
.L418:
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
.L419:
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
	jmp	.L401
.L412:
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
	je	.L421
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
	jne	.L424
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
.L424:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L423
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
.L423:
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
	jmp	.L401
.L421:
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
.L401:
	leaq	-104(%rbp), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
	jmp	.L399
.L400:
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
.Lepi_433:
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
	leaq	.LC26(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	expect_punct
	addq	$8, %rsp
	addq	$8, %rsp
.L425:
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
	je	.L426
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
	je	.L428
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
	leaq	.LC27(%rip), %rax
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
	jmp	.Lepi_440
.L428:
	leaq	.LC28(%rip), %rax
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
	jne	.L431
	leaq	.LC29(%rip), %rax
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
.L431:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L430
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
	je	.L432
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
	leaq	.LC30(%rip), %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	diag_warn
	addq	$8, %rsp
	addq	$24, %rsp
	jmp	.L433
.L432:
	movq	-96(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	xorq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L435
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
	leaq	.LC31(%rip), %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	diag_error
	addq	$8, %rsp
	addq	$24, %rsp
.L435:
.L433:
	jmp	.L425
.L430:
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
	je	.L437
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
	leaq	.LC32(%rip), %rax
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
	jmp	.Lepi_440
.L437:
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
	je	.L439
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
	leaq	.LC21(%rip), %rax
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
	jmp	.L425
.L439:
.L440:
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
.L443:
	leaq	.LC33(%rip), %rax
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
	je	.L444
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
	jmp	.L443
.L444:
	leaq	.LC13(%rip), %rax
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
	je	.L446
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
	leaq	.LC33(%rip), %rax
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
	je	.L448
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
	je	.L450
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
	leaq	.LC14(%rip), %rax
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
	je	.L452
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
.L452:
.L450:
.L448:
	movzbl	-384(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	xorq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L454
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
.L454:
.L446:
	movzbl	-384(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	xorq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L456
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
	je	.L457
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
	jmp	.L458
.L457:
	leaq	.LC34(%rip), %rax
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
	movq	$0, %rax
	jmp	.Lepi_440
.L460:
.L458:
.L456:
.L461:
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
	je	.L462
	movq	$0, %rax
	movq	%rax, -976(%rbp)
	leaq	.LC37(%rip), %rax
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
	je	.L464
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
	je	.L467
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
.L467:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L465
	leaq	-976(%rbp), %rax
	pushq	%rax
	movq	-992(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	jmp	.L466
.L465:
	movq	-984(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L470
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
.L470:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L469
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
.L469:
.L466:
.L464:
	leaq	.LC37(%rip), %rax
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
	je	.L472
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
	leaq	.LC38(%rip), %rax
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
	jmp	.Lepi_440
.L472:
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
	jmp	.L461
.L462:
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -1008(%rbp)
	leaq	.LC34(%rip), %rax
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
	je	.L474
	movslq	-104(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L476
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
	leaq	.LC39(%rip), %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	diag_error
	addq	$8, %rsp
	addq	$24, %rsp
.L476:
	movl	$0, %eax
	call	parse_ternary
	addq	$0, %rsp
	movq	%rax, -1016(%rbp)
	movq	-1016(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L479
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
.L479:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L478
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
.L478:
.L474:
	movl	$0, %eax
	call	skip_attributes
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
	je	.L482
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
.L482:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L481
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
	leaq	.LC40(%rip), %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	diag_error
	addq	$8, %rsp
	addq	$24, %rsp
.L481:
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
	leaq	.LC41(%rip), %rax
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
	je	.L484
	jmp	.L442
.L484:
	jmp	.L441
.L442:
	jmp	.L440
.L441:
	leaq	.LC6(%rip), %rax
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
	jmp	.L425
.L426:
	leaq	.LC7(%rip), %rax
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
	je	.L486
	leaq	-1080(%rbp), %rax
	pushq	%rax
	movq	$64, %rax
	pushq	%rax
	leaq	.LC42(%rip), %rax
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
.L486:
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
	je	.L487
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
	jmp	.L488
.L487:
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
.L488:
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
	leaq	.LC43(%rip), %rax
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
	jmp	.Lepi_440
.Lepi_440:
	leave
	ret
	.size	parse_struct_body, .-parse_struct_body
	.text
	.type	skip_balanced_parens, @function
skip_balanced_parens:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$16, %rsp
	leaq	.LC13(%rip), %rax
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
	je	.L490
	jmp	.Lepi_441
.L490:
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -8(%rbp)
.L491:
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
	je	.L492
	leaq	.LC13(%rip), %rax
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
	je	.L493
	leaq	-8(%rbp), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
	jmp	.L494
.L493:
	leaq	.LC14(%rip), %rax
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
	je	.L498
	movl	$0, %eax
	call	next_token
	addq	$0, %rsp
	jmp	.Lepi_441
.L498:
.L496:
.L494:
	movl	$0, %eax
	call	next_token
	addq	$0, %rsp
	jmp	.L491
.L492:
.Lepi_441:
	leave
	ret
	.size	skip_balanced_parens, .-skip_balanced_parens
	.text
	.type	skip_attributes, @function
skip_attributes:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$1152, %rsp
.L499:
	leaq	.LC44(%rip), %rax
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
	leaq	.LC45(%rip), %rax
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
	jmp	.L501
.L503:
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
	je	.L507
	movzbl	g_std_c23(%rip), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L507:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L506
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
	je	.L509
	movl	$0, %eax
	call	next_token
	addq	$0, %rsp
	movq	$2, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -576(%rbp)
.L510:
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
.L512:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L511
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
	je	.L513
	leaq	-576(%rbp), %rax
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
	leaq	.LC37(%rip), %rax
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
	leaq	-576(%rbp), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	subq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
.L516:
.L514:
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
	je	.L518
	movl	$0, %eax
	call	next_token
	addq	$0, %rsp
	jmp	.L511
.L518:
	movl	$0, %eax
	call	next_token
	addq	$0, %rsp
	jmp	.L510
.L511:
	jmp	.L501
.L509:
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
	jmp	.L500
.L506:
	leaq	.LC46(%rip), %rax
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
	jne	.L521
	leaq	.LC47(%rip), %rax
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
.L521:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L520
	movl	$0, %eax
	call	next_token
	addq	$0, %rsp
	movl	$0, %eax
	call	skip_balanced_parens
	addq	$0, %rsp
	jmp	.L501
.L520:
	leaq	.LC48(%rip), %rax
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
	je	.L523
	movl	$0, %eax
	call	next_token
	addq	$0, %rsp
	movl	$0, %eax
	call	skip_balanced_parens
	addq	$0, %rsp
	jmp	.L501
.L523:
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
	je	.L526
	movzbl	g_std_c23(%rip), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L526:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L525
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
	xorq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L528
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
	jmp	.Lepi_442
.L528:
	movl	$0, %eax
	call	next_token
	addq	$0, %rsp
	movq	$1, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -1152(%rbp)
.L529:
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
	je	.L530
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
	je	.L531
	leaq	-1152(%rbp), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
	jmp	.L532
.L531:
	leaq	.LC37(%rip), %rax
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
	je	.L534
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
	je	.L536
	movl	$0, %eax
	call	next_token
	addq	$0, %rsp
	leaq	.LC37(%rip), %rax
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
	je	.L538
	movl	$0, %eax
	call	next_token
	addq	$0, %rsp
.L538:
	jmp	.Lepi_442
.L536:
.L534:
.L532:
	movl	$0, %eax
	call	next_token
	addq	$0, %rsp
	jmp	.L529
.L530:
	jmp	.Lepi_442
.L525:
	jmp	.Lepi_442
.L501:
	jmp	.L499
.L500:
.Lepi_442:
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
	je	.L540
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
.L540:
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
	je	.L542
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_443
.L542:
	movl	$0, %eax
	call	skip_attributes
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
	je	.L544
	movl	$0, %eax
	call	next_token
	addq	$0, %rsp
	movq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_443
.L544:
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
	jmp	.Lepi_443
.Lepi_443:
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
	movl	$0, %eax
	call	skip_attributes
	addq	$0, %rsp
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
	je	.L546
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
	je	.L548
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
.L548:
	movl	$0, %eax
	call	next_token
	addq	$0, %rsp
	leaq	.LC26(%rip), %rax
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
	je	.L550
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
	je	.L552
	movl	$0, %eax
	call	skip_attributes
	addq	$0, %rsp
	movq	-24(%rbp), %rax
	jmp	.Lepi_444
.L552:
	movq	-16(%rbp), %rax
	jmp	.Lepi_444
.L550:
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
	jmp	.Lepi_444
.L546:
	leaq	.LC26(%rip), %rax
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
	je	.L554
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
	je	.L556
	movl	$0, %eax
	call	skip_attributes
	addq	$0, %rsp
	movq	-32(%rbp), %rax
	jmp	.Lepi_444
.L556:
	movq	-16(%rbp), %rax
	jmp	.Lepi_444
.L554:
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
	leaq	.LC49(%rip), %rax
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
	jmp	.Lepi_444
.Lepi_444:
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
	je	.L557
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
	je	.L561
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
.L561:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L560
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_446
.L560:
	jmp	.L558
.L557:
	movq	-16(%rbp), %rax
	addq	$8, %rax
	movzbl	(%rax), %edx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L564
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
.L564:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L563
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_446
.L563:
.L558:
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
	jmp	.Lepi_446
.Lepi_446:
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
	je	.L566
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
	je	.L568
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
.L568:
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
.L566:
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
	leaq	.LC34(%rip), %rax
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
	je	.L570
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
	je	.L572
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
.L572:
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
.L570:
	leaq	.LC26(%rip), %rax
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
	je	.L574
	movzbl	-264(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	xorq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L576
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
	movq	$0, %rax
	jmp	.Lepi_447
.L576:
	movq	-272(%rbp), %rax
	addq	$44, %rax
	pushq	%rax
	movq	$256, %rax
	pushq	%rax
	leaq	.LC43(%rip), %rax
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
	je	.L579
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
.L579:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L578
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
	je	.L581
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
.L581:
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
	je	.L583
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
.L583:
.L578:
	movq	-272(%rbp), %rax
	jmp	.Lepi_447
.L574:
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
	je	.L584
	leaq	-256(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	movl	$0, %eax
	call	strdup
	addq	$8, %rsp
	jmp	.L585
.L584:
	movq	$0, %rax
.L585:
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
.L586:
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
	je	.L588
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
.L588:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L587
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
	je	.L590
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
	jmp	.L587
.L590:
	movl	$0, %eax
	call	skip_attributes
	addq	$0, %rsp
	leaq	.LC53(%rip), %rax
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
	je	.L592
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
	je	.L594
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
.L594:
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
.L592:
	movq	-280(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L597
	movzbl	-400(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L598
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
.L598:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L597:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L596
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
	je	.L601
	movzbl	-400(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L601:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L600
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
	leaq	.LC56(%rip), %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	diag_error
	addq	$8, %rsp
	addq	$24, %rsp
.L600:
	movq	-392(%rbp), %rax
	addq	$8, %rax
	movzbl	(%rax), %edx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L604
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
.L604:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L602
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
	je	.L606
	leaq	-368(%rbp), %rax
	pushq	%rax
	movq	-384(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
.L606:
	jmp	.L603
.L602:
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
	je	.L608
	leaq	-376(%rbp), %rax
	pushq	%rax
	movq	-384(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
.L608:
.L603:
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
	je	.L610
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
	je	.L611
	movq	-696(%rbp), %rax
	jmp	.L612
.L611:
	movq	-392(%rbp), %rax
.L612:
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
.L610:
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
	je	.L614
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
	je	.L615
	movq	-280(%rbp), %rax
	addq	$36, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	jmp	.L616
.L615:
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
.L616:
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
	je	.L617
	movslq	-712(%rbp), %rax
	pushq	%rax
	movq	$1, %rax
	movq	%rax, %rcx
	popq	%rax
	subq	%rcx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	jmp	.L618
.L617:
	movslq	-712(%rbp), %rax
.L618:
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
	je	.L619
	movq	$1, %rax
	jmp	.L620
.L619:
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
	je	.L621
	movq	$-1, %rax
	jmp	.L622
.L621:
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
.L622:
.L620:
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
.L614:
	movq	-280(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	xorq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L624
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
	je	.L625
	movq	-384(%rbp), %rax
	pushq	%rax
	movq	$9223372036854775807, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	jmp	.L626
.L625:
	movq	-384(%rbp), %rax
	pushq	%rax
	movq	$-1, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
.L626:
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
	je	.L629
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
.L629:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L628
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
.L628:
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
	je	.L632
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
.L632:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L631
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
.L631:
.L624:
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
	leaq	.LC41(%rip), %rax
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
	je	.L634
	jmp	.L587
.L634:
	jmp	.L586
.L587:
	leaq	.LC7(%rip), %rax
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
	je	.L636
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
	je	.L637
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
.L637:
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
	je	.L640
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
.L640:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L639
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
	leaq	.LC57(%rip), %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	diag_error
	addq	$8, %rsp
	addq	$24, %rsp
.L639:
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
	je	.L642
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
	je	.L645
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
.L645:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L643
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
	jmp	.L644
.L643:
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
	jne	.L648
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
.L648:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L646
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
	jmp	.L647
.L646:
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
.L647:
.L644:
.L642:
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
	je	.L650
	movslq	-360(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -752(%rbp)
.L651:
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
	je	.L652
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
	je	.L655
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
.L655:
.L653:
	leaq	-752(%rbp), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
	jmp	.L651
.L652:
.L650:
.L636:
	leaq	-352(%rbp), %rax
	addq	$40, %rax
	pushq	%rax
	movq	-280(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L658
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
.L658:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L656
	movq	-280(%rbp), %rax
	addq	$4, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	jmp	.L657
.L656:
	movq	$4, %rax
.L657:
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
	je	.L659
	movq	-280(%rbp), %rax
	addq	$8, %rax
	movzbl	(%rax), %edx
	movq	%rdx, %rax
	jmp	.L660
.L659:
	movq	$1, %rax
.L660:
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
	je	.L663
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
.L663:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L662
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
.L662:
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
	je	.L665
	leaq	-816(%rbp), %rax
	pushq	%rax
	movq	$64, %rax
	pushq	%rax
	leaq	.LC58(%rip), %rax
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
.L665:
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
	je	.L666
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
	jmp	.L667
.L666:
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
.L667:
	movq	-272(%rbp), %rax
	addq	$44, %rax
	pushq	%rax
	movq	$256, %rax
	pushq	%rax
	leaq	.LC43(%rip), %rax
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
	jmp	.Lepi_447
.Lepi_447:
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
	je	.L669
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_448
.L669:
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
	je	.L671
	movl	$0, %eax
	call	next_token
	addq	$0, %rsp
	movq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_448
.L671:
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
	jmp	.Lepi_448
.Lepi_448:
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
.L672:
	movq	-48(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L676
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
.L676:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L675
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
	jne	.L677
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
.L677:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L675:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L673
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
	je	.L679
	jmp	.L674
.L679:
	movq	-8(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	xorq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L681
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
	leaq	.LC59(%rip), %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	diag_error
	addq	$8, %rsp
	addq	$24, %rsp
	jmp	.Lepi_450
.L681:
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
	jmp	.Lepi_450
.L674:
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
	jmp	.L672
.L673:
.Lepi_450:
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
	je	.L683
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
	leaq	.LC60(%rip), %rax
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
	jmp	.Lepi_451
.L683:
	movl	$0, %eax
	call	skip_attributes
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
	je	.L685
	movl	$0, %eax
	call	next_token
	addq	$0, %rsp
	movq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_451
.L685:
.L686:
	movq	-32(%rbp), %rax
	movq	%rax, -40(%rbp)
.L689:
	leaq	.LC33(%rip), %rax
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
	jmp	.L689
.L690:
	leaq	.LC13(%rip), %rax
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
	je	.L692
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
	leaq	.LC33(%rip), %rax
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
	je	.L696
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
	leaq	.LC14(%rip), %rax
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
	je	.L698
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
	leaq	.LC41(%rip), %rax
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
	je	.L700
	jmp	.L688
.L700:
	jmp	.L687
.L698:
.L696:
.L694:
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
	je	.L702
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
	leaq	.LC14(%rip), %rax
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
	je	.L704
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
	leaq	.LC13(%rip), %rax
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
	je	.L706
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
.L706:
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
	leaq	.LC41(%rip), %rax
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
	je	.L708
	jmp	.L688
.L708:
	jmp	.L687
.L704:
.L702:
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
.L692:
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
	je	.L710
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
	leaq	.LC61(%rip), %rax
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
	jmp	.Lepi_451
.L710:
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
	leaq	.LC13(%rip), %rax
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
	je	.L712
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
.L712:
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
	leaq	.LC41(%rip), %rax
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
	je	.L714
	jmp	.L688
.L714:
	jmp	.L687
.L688:
	jmp	.L686
.L687:
	leaq	.LC6(%rip), %rax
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
	jmp	.Lepi_451
.Lepi_451:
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
.L715:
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
	testq	%rax, %rax
	jne	.L721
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
.L721:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L720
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
.L720:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L718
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
	jmp	.L719
.L718:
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
	testq	%rax, %rax
	jne	.L725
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
.L725:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L724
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
.L724:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L722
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
	jmp	.L723
.L722:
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
	jne	.L729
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
.L729:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L728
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
.L728:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L726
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
	jmp	.L727
.L726:
	movl	-8(%rbp), %eax
	movq	%rax, %rdx
	movl	%edx, %edx
	movq	%rdx, %rax
	jmp	.Lepi_453
.L727:
.L723:
.L719:
.L717:
	jmp	.L715
.L716:
.Lepi_453:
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
.L730:
	leaq	.LC18(%rip), %rax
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
	leaq	.LC13(%rip), %rax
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
	je	.L733
	movl	$0, %eax
	call	parse_type_name
	addq	$0, %rsp
	movq	%rax, -32(%rbp)
	leaq	.LC14(%rip), %rax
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
	je	.L735
	movq	$0, %rax
	jmp	.Lepi_454
.L735:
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
	jmp	.Lepi_454
.L733:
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
	jmp	.L730
.L731:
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
	je	.L737
	movq	$0, %rax
	jmp	.Lepi_454
.L737:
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
	je	.L740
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
.L740:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L739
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
.L739:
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
	jmp	.Lepi_454
.Lepi_454:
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
	jne	.L743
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
	je	.L745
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
.L745:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L744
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
.L744:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L743:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L742
	movq	-8(%rbp), %rax
	jmp	.Lepi_455
.L742:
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
	je	.L747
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
.L747:
	movq	-16(%rbp), %rax
	jmp	.Lepi_455
.Lepi_455:
	leave
	ret
	.size	unqualified_type, .-unqualified_type
	.text
	.type	parse_type_inner, @function
parse_type_inner:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$1296, %rsp
	movq	%rdi, %rax
	movq	%rax, -8(%rbp)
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
	je	.L749
	movzbl	g_std_c23(%rip), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	xorq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L751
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
	leaq	.LC72(%rip), %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	diag_error
	addq	$8, %rsp
	addq	$24, %rsp
.L751:
	movl	$0, %eax
	call	next_token
	addq	$0, %rsp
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
	je	.L753
	movq	-584(%rbp), %rax
	jmp	.Lepi_456
.L753:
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
	jmp	.Lepi_456
.L749:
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
	je	.L755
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
	jmp	.Lepi_456
.L755:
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
	je	.L757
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
	jmp	.Lepi_456
.L757:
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
	je	.L759
	movl	$0, %eax
	call	parse_enum_type
	addq	$0, %rsp
	jmp	.Lepi_456
.L759:
	leaq	.LC76(%rip), %rax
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
	je	.L761
	movzbl	-8(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	xorq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L763
	movq	$0, %rax
	jmp	.Lepi_456
.L763:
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
	jmp	.Lepi_456
.L761:
	leaq	.LC77(%rip), %rax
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
	jne	.L768
	leaq	.LC78(%rip), %rax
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
.L768:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L767
	leaq	.LC79(%rip), %rax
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
.L767:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L766
	leaq	.LC80(%rip), %rax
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
.L766:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L765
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
	je	.L770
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
	xorq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L772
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
	jne	.L773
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
.L773:
.L772:
.L770:
	leaq	.LC81(%rip), %rax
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
	je	.L775
	movq	$1, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -600(%rbp)
.L776:
	leaq	.LC81(%rip), %rax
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
	je	.L777
	leaq	-600(%rbp), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
	jmp	.L776
.L777:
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
	je	.L779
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
	jmp	.Lepi_456
.L779:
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
	je	.L781
	movzbl	-592(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L782
	movq	$11, %rax
	jmp	.L783
.L782:
	movq	$10, %rax
.L783:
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
	jmp	.Lepi_456
.L781:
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
	je	.L785
	movzbl	-592(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L786
	movq	$13, %rax
	jmp	.L787
.L786:
	movq	$12, %rax
.L787:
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
	jmp	.Lepi_456
.L785:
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
	leaq	.LC84(%rip), %rax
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
	jmp	.Lepi_456
.L775:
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
	je	.L789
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
	movzbl	-592(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L790
	movq	$9, %rax
	jmp	.L791
.L790:
	movq	$8, %rax
.L791:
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
	jmp	.Lepi_456
.L789:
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
	jne	.L794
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
.L794:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L793
	movzbl	-592(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L795
	movq	$4, %rax
	jmp	.L796
.L795:
	movq	$5, %rax
.L796:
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
	jmp	.Lepi_456
.L793:
	leaq	.LC88(%rip), %rax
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
	je	.L798
	movzbl	g_std_c23(%rip), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	xorq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L800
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
	leaq	.LC89(%rip), %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	diag_error
	addq	$8, %rsp
	addq	$24, %rsp
.L800:
	movl	$0, %eax
	call	next_token
	addq	$0, %rsp
	leaq	.LC13(%rip), %rax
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
	leaq	.LC14(%rip), %rax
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
	je	.L802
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
	leaq	.LC90(%rip), %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	diag_error
	addq	$8, %rsp
	addq	$24, %rsp
.L802:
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
	jmp	.Lepi_456
.L798:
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
	movzbl	-592(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L803
	movq	$7, %rax
	jmp	.L804
.L803:
	movq	$6, %rax
.L804:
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
	jmp	.Lepi_456
.L765:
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
	je	.L806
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
	movq	%rax, -624(%rbp)
	movzbl	-624(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	xorq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L808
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
	jne	.L812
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
.L812:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L811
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
.L811:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L810
	leaq	-624(%rbp), %rax
	pushq	%rax
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, %rdx
	popq	%rax
	movb	%dl, (%rax)
	movq	%rdx, %rax
.L810:
.L808:
	leaq	.LC81(%rip), %rax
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
.L815:
	leaq	.LC81(%rip), %rax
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
	je	.L816
	movq	$0, %rax
	jmp	.L815
.L816:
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
	movzbl	-624(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L817
	movq	$11, %rax
	jmp	.L818
.L817:
	movq	$10, %rax
.L818:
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
	jmp	.Lepi_456
.L814:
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
	movzbl	-624(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L819
	movq	$9, %rax
	jmp	.L820
.L819:
	movq	$8, %rax
.L820:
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
	jmp	.Lepi_456
.L806:
	leaq	.LC81(%rip), %rax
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
	movq	$1, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -632(%rbp)
.L823:
	leaq	.LC81(%rip), %rax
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
	leaq	-632(%rbp), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
	jmp	.L823
.L824:
	movslq	-632(%rbp), %rax
	pushq	%rax
	movq	$2, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setg	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L826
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
	leaq	.LC84(%rip), %rax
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
	jmp	.Lepi_456
.L826:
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
	movq	%rax, -640(%rbp)
	movzbl	-640(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	xorq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L828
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
	jne	.L832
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
.L832:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L831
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
.L831:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L830
	leaq	-640(%rbp), %rax
	pushq	%rax
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, %rdx
	popq	%rax
	movb	%dl, (%rax)
	movq	%rdx, %rax
.L830:
.L828:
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
	je	.L834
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
	jmp	.Lepi_456
.L834:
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
	movslq	-632(%rbp), %rax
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
	je	.L836
	movzbl	-640(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L837
	movq	$11, %rax
	jmp	.L838
.L837:
	movq	$10, %rax
.L838:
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
	jmp	.Lepi_456
.L836:
	movzbl	-640(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L839
	movq	$13, %rax
	jmp	.L840
.L839:
	movq	$12, %rax
.L840:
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
	jmp	.Lepi_456
.L822:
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
	je	.L842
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
	jmp	.Lepi_456
.L842:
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
	je	.L844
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
	jmp	.Lepi_456
.L844:
	leaq	.LC91(%rip), %rax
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
	je	.L846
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
	jmp	.Lepi_456
.L846:
	leaq	.LC92(%rip), %rax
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
	je	.L848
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
	jmp	.Lepi_456
.L848:
	leaq	.LC93(%rip), %rax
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
	je	.L850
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
	jmp	.Lepi_456
.L850:
	leaq	.LC94(%rip), %rax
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
	je	.L852
	leaq	.LC95(%rip), %rax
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
	je	.L854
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
	movq	%rax, -648(%rbp)
	movq	-648(%rbp), %rax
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
	movq	-648(%rbp), %rax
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
	movq	-648(%rbp), %rax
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
	movq	-648(%rbp), %rax
	jmp	.Lepi_456
.L854:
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
	jmp	.Lepi_456
.L852:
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
	je	.L856
	leaq	.LC95(%rip), %rax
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
	je	.L858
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
	movq	%rax, -656(%rbp)
	movq	-656(%rbp), %rax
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
	movq	-656(%rbp), %rax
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
	movq	-656(%rbp), %rax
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
	movq	-656(%rbp), %rax
	jmp	.Lepi_456
.L858:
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
	jmp	.Lepi_456
.L856:
	leaq	.LC96(%rip), %rax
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
	jne	.L861
	movzbl	g_std_c23(%rip), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L862
	leaq	.LC97(%rip), %rax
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
.L862:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L861:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L860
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
	jmp	.Lepi_456
.L860:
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
	je	.L864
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
	jmp	.Lepi_456
.L864:
	leaq	.LC88(%rip), %rax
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
	je	.L866
	movzbl	g_std_c23(%rip), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	xorq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L868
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
	leaq	.LC89(%rip), %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	diag_error
	addq	$8, %rsp
	addq	$24, %rsp
.L868:
	movl	$0, %eax
	call	next_token
	addq	$0, %rsp
	leaq	.LC13(%rip), %rax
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
	movq	%rax, -664(%rbp)
	leaq	.LC14(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	expect_punct
	addq	$8, %rsp
	addq	$8, %rsp
	movq	$32, %rax
	movq	%rax, -672(%rbp)
	movq	-664(%rbp), %rax
	pushq	%rax
	leaq	-672(%rbp), %rax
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
	je	.L870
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
	leaq	.LC90(%rip), %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	diag_error
	addq	$8, %rsp
	addq	$24, %rsp
.L870:
	movq	-672(%rbp), %rax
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
	jmp	.Lepi_456
.L866:
	leaq	.LC95(%rip), %rax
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
	jne	.L873
	leaq	.LC98(%rip), %rax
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
.L873:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L872
	leaq	.LC81(%rip), %rax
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
	je	.L874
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
	leaq	-680(%rbp), %rax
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
	jmp	.L875
.L874:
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
	je	.L876
	leaq	-680(%rbp), %rax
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
	jmp	.L877
.L876:
	leaq	.LC94(%rip), %rax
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
	je	.L878
	leaq	-680(%rbp), %rax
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
	jmp	.L879
.L878:
	leaq	-680(%rbp), %rax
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
.L879:
.L877:
.L875:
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
	movq	%rax, -688(%rbp)
	movq	-688(%rbp), %rax
	addq	$16, %rax
	pushq	%rax
	movq	-680(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	-688(%rbp), %rax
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
	movq	-688(%rbp), %rax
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
	movq	-688(%rbp), %rax
	jmp	.Lepi_456
.L872:
	leaq	.LC99(%rip), %rax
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
	jne	.L884
	leaq	.LC100(%rip), %rax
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
.L884:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L883
	leaq	.LC101(%rip), %rax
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
.L883:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L882
	leaq	.LC102(%rip), %rax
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
.L882:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L881
	leaq	.LC100(%rip), %rax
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
	movq	%rax, -696(%rbp)
	movl	$0, %eax
	call	next_token
	addq	$0, %rsp
	leaq	.LC13(%rip), %rax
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
	je	.L886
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
	movq	$0, %rax
	jmp	.Lepi_456
.L886:
	movl	$0, %eax
	call	next_token
	addq	$0, %rsp
	leaq	g_lx(%rip), %rax
	movq	0(%rax), %rdx
	movq	%rdx, -720(%rbp)
	movq	8(%rax), %rdx
	movq	%rdx, -712(%rbp)
	movq	16(%rax), %rdx
	movq	%rdx, -704(%rbp)
	leaq	g_cur(%rip), %rax
	movq	0(%rax), %rdx
	movq	%rdx, -1264(%rbp)
	movq	8(%rax), %rdx
	movq	%rdx, -1256(%rbp)
	movq	16(%rax), %rdx
	movq	%rdx, -1248(%rbp)
	movq	24(%rax), %rdx
	movq	%rdx, -1240(%rbp)
	movq	32(%rax), %rdx
	movq	%rdx, -1232(%rbp)
	movq	40(%rax), %rdx
	movq	%rdx, -1224(%rbp)
	movq	48(%rax), %rdx
	movq	%rdx, -1216(%rbp)
	movq	56(%rax), %rdx
	movq	%rdx, -1208(%rbp)
	movq	64(%rax), %rdx
	movq	%rdx, -1200(%rbp)
	movq	72(%rax), %rdx
	movq	%rdx, -1192(%rbp)
	movq	80(%rax), %rdx
	movq	%rdx, -1184(%rbp)
	movq	88(%rax), %rdx
	movq	%rdx, -1176(%rbp)
	movq	96(%rax), %rdx
	movq	%rdx, -1168(%rbp)
	movq	104(%rax), %rdx
	movq	%rdx, -1160(%rbp)
	movq	112(%rax), %rdx
	movq	%rdx, -1152(%rbp)
	movq	120(%rax), %rdx
	movq	%rdx, -1144(%rbp)
	movq	128(%rax), %rdx
	movq	%rdx, -1136(%rbp)
	movq	136(%rax), %rdx
	movq	%rdx, -1128(%rbp)
	movq	144(%rax), %rdx
	movq	%rdx, -1120(%rbp)
	movq	152(%rax), %rdx
	movq	%rdx, -1112(%rbp)
	movq	160(%rax), %rdx
	movq	%rdx, -1104(%rbp)
	movq	168(%rax), %rdx
	movq	%rdx, -1096(%rbp)
	movq	176(%rax), %rdx
	movq	%rdx, -1088(%rbp)
	movq	184(%rax), %rdx
	movq	%rdx, -1080(%rbp)
	movq	192(%rax), %rdx
	movq	%rdx, -1072(%rbp)
	movq	200(%rax), %rdx
	movq	%rdx, -1064(%rbp)
	movq	208(%rax), %rdx
	movq	%rdx, -1056(%rbp)
	movq	216(%rax), %rdx
	movq	%rdx, -1048(%rbp)
	movq	224(%rax), %rdx
	movq	%rdx, -1040(%rbp)
	movq	232(%rax), %rdx
	movq	%rdx, -1032(%rbp)
	movq	240(%rax), %rdx
	movq	%rdx, -1024(%rbp)
	movq	248(%rax), %rdx
	movq	%rdx, -1016(%rbp)
	movq	256(%rax), %rdx
	movq	%rdx, -1008(%rbp)
	movq	264(%rax), %rdx
	movq	%rdx, -1000(%rbp)
	movq	272(%rax), %rdx
	movq	%rdx, -992(%rbp)
	movq	280(%rax), %rdx
	movq	%rdx, -984(%rbp)
	movq	288(%rax), %rdx
	movq	%rdx, -976(%rbp)
	movq	296(%rax), %rdx
	movq	%rdx, -968(%rbp)
	movq	304(%rax), %rdx
	movq	%rdx, -960(%rbp)
	movq	312(%rax), %rdx
	movq	%rdx, -952(%rbp)
	movq	320(%rax), %rdx
	movq	%rdx, -944(%rbp)
	movq	328(%rax), %rdx
	movq	%rdx, -936(%rbp)
	movq	336(%rax), %rdx
	movq	%rdx, -928(%rbp)
	movq	344(%rax), %rdx
	movq	%rdx, -920(%rbp)
	movq	352(%rax), %rdx
	movq	%rdx, -912(%rbp)
	movq	360(%rax), %rdx
	movq	%rdx, -904(%rbp)
	movq	368(%rax), %rdx
	movq	%rdx, -896(%rbp)
	movq	376(%rax), %rdx
	movq	%rdx, -888(%rbp)
	movq	384(%rax), %rdx
	movq	%rdx, -880(%rbp)
	movq	392(%rax), %rdx
	movq	%rdx, -872(%rbp)
	movq	400(%rax), %rdx
	movq	%rdx, -864(%rbp)
	movq	408(%rax), %rdx
	movq	%rdx, -856(%rbp)
	movq	416(%rax), %rdx
	movq	%rdx, -848(%rbp)
	movq	424(%rax), %rdx
	movq	%rdx, -840(%rbp)
	movq	432(%rax), %rdx
	movq	%rdx, -832(%rbp)
	movq	440(%rax), %rdx
	movq	%rdx, -824(%rbp)
	movq	448(%rax), %rdx
	movq	%rdx, -816(%rbp)
	movq	456(%rax), %rdx
	movq	%rdx, -808(%rbp)
	movq	464(%rax), %rdx
	movq	%rdx, -800(%rbp)
	movq	472(%rax), %rdx
	movq	%rdx, -792(%rbp)
	movq	480(%rax), %rdx
	movq	%rdx, -784(%rbp)
	movq	488(%rax), %rdx
	movq	%rdx, -776(%rbp)
	movq	496(%rax), %rdx
	movq	%rdx, -768(%rbp)
	movq	504(%rax), %rdx
	movq	%rdx, -760(%rbp)
	movq	512(%rax), %rdx
	movq	%rdx, -752(%rbp)
	movq	520(%rax), %rdx
	movq	%rdx, -744(%rbp)
	movq	528(%rax), %rdx
	movq	%rdx, -736(%rbp)
	movq	536(%rax), %rdx
	movq	%rdx, -728(%rbp)
	movl	$0, %eax
	call	parse_type_name
	addq	$0, %rsp
	movq	%rax, -1272(%rbp)
	movq	-1272(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L889
	leaq	.LC14(%rip), %rax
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
.L889:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L888
	movl	$0, %eax
	call	next_token
	addq	$0, %rsp
	movzbl	-696(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L890
	movq	-1272(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	unqualified_type
	addq	$8, %rsp
	addq	$8, %rsp
	jmp	.L891
.L890:
	movq	-1272(%rbp), %rax
.L891:
	jmp	.Lepi_456
.L888:
	leaq	g_lx(%rip), %rax
	pushq	%rax
	leaq	-720(%rbp), %rax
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
	leaq	-1264(%rbp), %rax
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
	movq	%rax, -1280(%rbp)
	leaq	.LC14(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	expect_punct
	addq	$8, %rsp
	addq	$8, %rsp
	movq	-1280(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L894
	movq	-1280(%rbp), %rax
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
.L894:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L893
	movq	-1280(%rbp), %rax
	addq	$56, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-1280(%rbp), %rax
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
	movq	%rax, -1288(%rbp)
	movq	-1288(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L896
	movzbl	-696(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L897
	movq	-1288(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	unqualified_type
	addq	$8, %rsp
	addq	$8, %rsp
	jmp	.L898
.L897:
	movq	-1288(%rbp), %rax
.L898:
	jmp	.Lepi_456
.L896:
.L893:
	movq	-1280(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L901
	movq	-1280(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L901:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L900
	movzbl	-696(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L902
	movq	-1280(%rbp), %rax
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
	jmp	.L903
.L902:
	movq	-1280(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
.L903:
	jmp	.Lepi_456
.L900:
	movq	-1280(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L905
	movq	-1280(%rbp), %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movabsq	$0, %rdx
	cmpq	%rdx, %rax
	je	.L907
	movabsq	$2, %rdx
	cmpq	%rdx, %rax
	je	.L908
	movabsq	$1, %rdx
	cmpq	%rdx, %rax
	je	.L909
	movabsq	$3, %rdx
	cmpq	%rdx, %rax
	je	.L910
	movabsq	$19, %rdx
	cmpq	%rdx, %rax
	je	.L911
	jmp	.L912
.L907:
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
	jmp	.Lepi_456
.L908:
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
	jmp	.Lepi_456
.L909:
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
	jmp	.Lepi_456
.L910:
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
	jmp	.Lepi_456
.L911:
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
	jmp	.Lepi_456
.L912:
	jmp	.L906
.L906:
.L905:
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
	leaq	.LC104(%rip), %rax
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
	jmp	.Lepi_456
.L881:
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
	je	.L914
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
	movq	%rax, -1296(%rbp)
	movq	-1296(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L916
	movl	$0, %eax
	call	next_token
	addq	$0, %rsp
	movq	-1296(%rbp), %rax
	jmp	.Lepi_456
.L916:
.L914:
	movq	$0, %rax
	jmp	.Lepi_456
.Lepi_456:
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
	movq	$112, %rax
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
	jmp	.Lepi_457
.Lepi_457:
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
	leaq	.LC26(%rip), %rax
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
	je	.L918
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
.L919:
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
	je	.L921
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
.L921:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L920
	movq	$0, %rax
	movq	%rax, -32(%rbp)
	movq	$1, %rax
	negq	%rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -40(%rbp)
	leaq	.LC105(%rip), %rax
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
	je	.L922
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
	jmp	.L923
.L922:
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
	je	.L925
	movl	$0, %eax
	call	parse_ternary
	addq	$0, %rsp
	movq	%rax, -48(%rbp)
	movq	-48(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L928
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
.L928:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L927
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
.L927:
	leaq	.LC37(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	expect_punct
	addq	$8, %rsp
	addq	$8, %rsp
.L925:
.L923:
	movq	-32(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L931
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
.L931:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L930
	leaq	.LC53(%rip), %rax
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
.L930:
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
	leaq	.LC41(%rip), %rax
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
	je	.L933
	jmp	.L920
.L933:
	jmp	.L919
.L920:
	leaq	.LC7(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	expect_punct
	addq	$8, %rsp
	addq	$8, %rsp
	movq	-24(%rbp), %rax
	jmp	.Lepi_458
.L918:
	movl	$0, %eax
	call	parse_assignment
	addq	$0, %rsp
	jmp	.Lepi_458
.Lepi_458:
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
	jne	.L938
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
.L938:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L937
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
.L937:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L936
	movq	-16(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	xorq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L936:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L935
	jmp	.Lepi_459
.L935:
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
	je	.L939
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
.L941:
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
	je	.L942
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
	je	.L944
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
	jmp	.L945
.L944:
	movq	-24(%rbp), %rax
.L945:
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
	je	.L947
	leaq	-32(%rbp), %rax
	pushq	%rax
	movq	-48(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
.L947:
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
	je	.L950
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
.L950:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L949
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
.L949:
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
	je	.L951
	movq	-32(%rbp), %rax
	pushq	%rax
	movq	$1, %rax
	movq	%rax, %rcx
	popq	%rax
	addq	%rcx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	jmp	.L952
.L951:
	movq	$1, %rax
.L952:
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
	jmp	.L940
.L939:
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
	je	.L953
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
	jmp	.L954
.L953:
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
	je	.L955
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
	jmp	.L956
.L955:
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
.L956:
.L954:
.L940:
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
.Lepi_459:
	leave
	ret
	.size	fix_unsized_array, .-fix_unsized_array
	.text
	.type	parse_declarator, @function
parse_declarator:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$2864, %rsp
	movq	%r10, -2864(%rbp)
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
	je	.L958
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -48(%rbp)
.L959:
	leaq	.LC13(%rip), %rax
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
	je	.L960
	leaq	-48(%rbp), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
	jmp	.L959
.L960:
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
.L961:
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
	je	.L962
	leaq	.LC14(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	expect_punct
	addq	$8, %rsp
	addq	$8, %rsp
	jmp	.L961
.L962:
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
	leaq	.LC53(%rip), %rax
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
	movq	-2864(%rbp), %r11
	xorl	%ecx, %ecx
.L963:
	cmpq	$32, %rcx
	jae	.L964
	movzbl	(%rsi,%rcx), %edx
	movb	%dl, (%r11,%rcx)
	incq	%rcx
	jmp	.L963
.L964:
	movq	%r11, %rax
	jmp	.Lepi_460
.L958:
	movq	-8(%rbp), %rax
	movq	%rax, -56(%rbp)
.L965:
	leaq	.LC33(%rip), %rax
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
	je	.L966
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
	jmp	.L965
.L966:
	leaq	.LC13(%rip), %rax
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
	leaq	.LC33(%rip), %rax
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
	je	.L970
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
	je	.L973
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
.L973:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L972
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
	leaq	.LC36(%rip), %rax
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
.L972:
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
	je	.L977
	movzbl	-656(%rbp), %eax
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
.L976:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L975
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
	leaq	.LC13(%rip), %rax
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
.L975:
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
	je	.L980
	movzbl	-1232(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L980:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L979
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
	leaq	.LC14(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	expect_punct
	addq	$8, %rsp
	addq	$8, %rsp
	movq	-56(%rbp), %rax
	movq	%rax, -1832(%rbp)
.L981:
	leaq	.LC13(%rip), %rax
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
	je	.L982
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
	jmp	.L981
.L982:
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
	movq	-2864(%rbp), %r11
	xorl	%ecx, %ecx
.L983:
	cmpq	$32, %rcx
	jae	.L984
	movzbl	(%rsi,%rcx), %edx
	movb	%dl, (%r11,%rcx)
	incq	%rcx
	jmp	.L983
.L984:
	movq	%r11, %rax
	jmp	.Lepi_460
.L979:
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
	je	.L987
	movzbl	-648(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L988
	movzbl	-656(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L988:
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
.L989:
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
	je	.L990
	movq	$0, %rax
	movq	%rax, -1888(%rbp)
	leaq	.LC37(%rip), %rax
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
	je	.L992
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
	je	.L995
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
.L995:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L994
	leaq	-1888(%rbp), %rax
	pushq	%rax
	movq	-1904(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
.L994:
.L992:
	leaq	.LC37(%rip), %rax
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
	je	.L997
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
.L997:
	jmp	.L989
.L990:
	leaq	.LC14(%rip), %rax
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
.L998:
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
	je	.L999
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
.L1000:
	leaq	-1920(%rbp), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	subq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
	jmp	.L998
.L999:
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
	leaq	.LC53(%rip), %rax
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
	je	.L1002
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
.L1002:
	leaq	-40(%rbp), %rax
	movq	%rax, %rsi
	movq	-2864(%rbp), %r11
	xorl	%ecx, %ecx
.L1003:
	cmpq	$32, %rcx
	jae	.L1004
	movzbl	(%rsi,%rcx), %edx
	movb	%dl, (%r11,%rcx)
	incq	%rcx
	jmp	.L1003
.L1004:
	movq	%r11, %rax
	jmp	.Lepi_460
.L986:
.L970:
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
	je	.L1006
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
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, -2504(%rbp)
.L1007:
	leaq	.LC14(%rip), %rax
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
	je	.L1011
	leaq	-2504(%rbp), %rax
	pushq	%rax
	movq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, %rdx
	popq	%rax
	movb	%dl, (%rax)
	movq	%rdx, %rax
	jmp	.L1008
.L1011:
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
	xorq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1013
	jmp	.L1008
.L1013:
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -2512(%rbp)
.L1014:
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
	je	.L1015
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
	je	.L1016
	leaq	-2512(%rbp), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
	jmp	.L1017
.L1016:
	leaq	.LC37(%rip), %rax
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
	je	.L1019
	leaq	-2512(%rbp), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	subq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
	movslq	-2512(%rbp), %rax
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
	je	.L1021
	movl	$0, %eax
	call	next_token
	addq	$0, %rsp
	jmp	.L1015
.L1021:
.L1019:
.L1017:
	movl	$0, %eax
	call	next_token
	addq	$0, %rsp
	jmp	.L1014
.L1015:
.L1009:
	jmp	.L1007
.L1008:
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
	je	.L1023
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
.L1024:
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
	je	.L1028
	jmp	.L1025
.L1028:
	movq	$0, %rax
	movq	%rax, -2520(%rbp)
	leaq	.LC37(%rip), %rax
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
	je	.L1030
	movl	$0, %eax
	call	parse_ternary
	addq	$0, %rsp
	movq	%rax, -2528(%rbp)
	movq	$0, %rax
	movq	%rax, -2536(%rbp)
	movq	-2528(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1033
	movq	-2528(%rbp), %rax
	pushq	%rax
	leaq	-2536(%rbp), %rax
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
.L1033:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1031
	leaq	-2520(%rbp), %rax
	pushq	%rax
	movq	-2536(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	jmp	.L1032
.L1031:
	movq	-2528(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1036
	movq	-2528(%rbp), %rax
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
.L1036:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1035
	leaq	-2520(%rbp), %rax
	pushq	%rax
	movq	-2528(%rbp), %rax
	addq	$56, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
.L1035:
.L1032:
.L1030:
	leaq	.LC37(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	expect_punct
	addq	$8, %rsp
	addq	$8, %rsp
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
	movq	%rax, -2544(%rbp)
	movq	-2544(%rbp), %rax
	addq	$16, %rax
	pushq	%rax
	movq	-56(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	-2544(%rbp), %rax
	addq	$32, %rax
	pushq	%rax
	movq	-2520(%rbp), %rax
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
	leaq	-56(%rbp), %rax
	pushq	%rax
	movq	-2544(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
.L1026:
	jmp	.L1024
.L1025:
	leaq	.LC14(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	expect_punct
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	-40(%rbp), %rax
	pushq	%rax
	movq	-56(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	jmp	.Luser_460_1
.L1023:
.L1006:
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
.L968:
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
	je	.L1038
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
	leaq	.LC106(%rip), %rax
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
	movq	-2864(%rbp), %r11
	xorl	%ecx, %ecx
.L1039:
	cmpq	$32, %rcx
	jae	.L1040
	movzbl	(%rsi,%rcx), %edx
	movb	%dl, (%r11,%rcx)
	incq	%rcx
	jmp	.L1039
.L1040:
	movq	%r11, %rax
	jmp	.Lepi_460
.L1038:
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
	leaq	.LC13(%rip), %rax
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
	je	.L1042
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
	movq	%rax, -2552(%rbp)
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
	movq	-2552(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	leaq	-40(%rbp), %rax
	movq	%rax, %rsi
	movq	-2864(%rbp), %r11
	xorl	%ecx, %ecx
.L1043:
	cmpq	$32, %rcx
	jae	.L1044
	movzbl	(%rsi,%rcx), %edx
	movb	%dl, (%r11,%rcx)
	incq	%rcx
	jmp	.L1043
.L1044:
	movq	%r11, %rax
	jmp	.Lepi_460
.L1042:
	leaq	-40(%rbp), %rax
	pushq	%rax
	movq	-56(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
.Luser_460_1:
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -2624(%rbp)
	movq	$1, %rax
	negq	%rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -2632(%rbp)
	movq	$0, -2760(%rbp)
	movq	$0, -2752(%rbp)
	movq	$0, -2744(%rbp)
	movq	$0, -2736(%rbp)
	movq	$0, -2728(%rbp)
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
	movq	$0, %rax
	movq	%rax, %rdx
	leaq	-2760(%rbp), %rax
	movq	%rdx, (%rax)
.L1045:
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
	je	.L1049
	jmp	.L1046
.L1049:
	movq	$0, %rax
	movq	%rax, -2768(%rbp)
	leaq	.LC37(%rip), %rax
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
	je	.L1050
	leaq	-2768(%rbp), %rax
	pushq	%rax
	movq	$0, %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movslq	-2632(%rbp), %rax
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
	je	.L1053
	leaq	-2632(%rbp), %rax
	pushq	%rax
	movslq	-2624(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
.L1053:
	jmp	.L1051
.L1050:
	movl	$0, %eax
	call	parse_ternary
	addq	$0, %rsp
	movq	%rax, -2776(%rbp)
	movq	$0, %rax
	movq	%rax, -2784(%rbp)
	movq	-2776(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1056
	movq	-2776(%rbp), %rax
	pushq	%rax
	leaq	-2784(%rbp), %rax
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
.L1056:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1054
	leaq	-2768(%rbp), %rax
	pushq	%rax
	movq	-2784(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	jmp	.L1055
.L1054:
	movq	-2776(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1059
	movq	-2776(%rbp), %rax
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
.L1059:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1057
	leaq	-2768(%rbp), %rax
	pushq	%rax
	movq	-2776(%rbp), %rax
	addq	$56, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	jmp	.L1058
.L1057:
	leaq	-2768(%rbp), %rax
	pushq	%rax
	movq	$0, %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movslq	-2624(%rbp), %rax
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
	je	.L1061
	movslq	-2624(%rbp), %rax
	movq	%rax, %rcx
	imulq	$8, %rcx, %rcx
	pushq	%rcx
	leaq	-2760(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	pushq	%rax
	movq	-2776(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
.L1061:
.L1058:
.L1055:
.L1051:
	leaq	.LC37(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	expect_punct
	addq	$8, %rsp
	addq	$8, %rsp
	movslq	-2624(%rbp), %rax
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
	je	.L1063
	leaq	-2624(%rbp), %rax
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
	leaq	-2616(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	pushq	%rax
	movq	-2768(%rbp), %rax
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
.L1063:
.L1047:
	jmp	.L1045
.L1046:
	movslq	-2624(%rbp), %rax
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
	leaq	-40(%rbp), %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, -2792(%rbp)
	movslq	-2624(%rbp), %rax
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
	movq	%rax, -2800(%rbp)
.L1066:
	movslq	-2800(%rbp), %rax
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
	je	.L1067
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
	movq	%rax, -2808(%rbp)
	movq	-2808(%rbp), %rax
	addq	$16, %rax
	pushq	%rax
	movq	-2792(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	-2808(%rbp), %rax
	addq	$32, %rax
	pushq	%rax
	movslq	-2800(%rbp), %rax
	movq	%rax, %rcx
	imulq	$4, %rcx, %rcx
	pushq	%rcx
	leaq	-2616(%rbp), %rax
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
	leaq	-2792(%rbp), %rax
	pushq	%rax
	movq	-2808(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
.L1068:
	leaq	-2800(%rbp), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	subq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
	jmp	.L1066
.L1067:
	leaq	-40(%rbp), %rax
	pushq	%rax
	movq	-2792(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	leaq	-40(%rbp), %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, -2816(%rbp)
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -2824(%rbp)
.L1069:
	movslq	-2824(%rbp), %rax
	pushq	%rax
	movslq	-2624(%rbp), %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setl	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1072
	movq	-2816(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L1072:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1070
	movslq	-2824(%rbp), %rax
	movq	%rax, %rcx
	imulq	$8, %rcx, %rcx
	pushq	%rcx
	leaq	-2760(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1074
	movq	-2816(%rbp), %rax
	addq	$304, %rax
	pushq	%rax
	movslq	-2824(%rbp), %rax
	movq	%rax, %rcx
	imulq	$8, %rcx, %rcx
	pushq	%rcx
	leaq	-2760(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
.L1074:
	leaq	-2816(%rbp), %rax
	pushq	%rax
	movq	-2816(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
.L1071:
	leaq	-2824(%rbp), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
	jmp	.L1069
.L1070:
.L1065:
	movzbl	g_constexpr_mode(%rip), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1076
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
.L1076:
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
	movq	%rax, -2832(%rbp)
	leaq	.LC53(%rip), %rax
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
	je	.L1078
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
	je	.L1082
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
.L1082:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1081
	leaq	-40(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	leaq	-2840(%rbp), %rax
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
.L1081:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1080
	movslq	-2832(%rbp), %rax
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
	movslq	-2832(%rbp), %rax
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
	movq	-2840(%rbp), %rax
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
.L1080:
.L1078:
	leaq	-40(%rbp), %rax
	movq	%rax, %rsi
	movq	-2864(%rbp), %r11
	xorl	%ecx, %ecx
.L1083:
	cmpq	$32, %rcx
	jae	.L1084
	movzbl	(%rsi,%rcx), %edx
	movb	%dl, (%r11,%rcx)
	incq	%rcx
	jmp	.L1083
.L1084:
	movq	%r11, %rax
	jmp	.Lepi_460
.Lepi_460:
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
	je	.L1086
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
	je	.L1089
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
.L1089:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1088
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
	leaq	.LC53(%rip), %rax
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
	jne	.L1101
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
.L1101:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L1100
	leaq	-32(%rbp), %rax
	pushq	%rax
	leaq	.LC108(%rip), %rax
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
.L1100:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L1099
	leaq	-32(%rbp), %rax
	pushq	%rax
	leaq	.LC109(%rip), %rax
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
.L1099:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L1098
	leaq	-32(%rbp), %rax
	pushq	%rax
	leaq	.LC110(%rip), %rax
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
.L1098:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L1097
	leaq	-32(%rbp), %rax
	pushq	%rax
	leaq	.LC111(%rip), %rax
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
.L1097:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L1096
	leaq	-32(%rbp), %rax
	pushq	%rax
	leaq	.LC112(%rip), %rax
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
.L1096:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L1095
	leaq	-32(%rbp), %rax
	pushq	%rax
	leaq	.LC113(%rip), %rax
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
.L1095:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L1094
	leaq	-32(%rbp), %rax
	pushq	%rax
	leaq	.LC114(%rip), %rax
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
.L1094:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L1093
	leaq	-32(%rbp), %rax
	pushq	%rax
	leaq	.LC115(%rip), %rax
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
.L1093:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L1092
	leaq	-32(%rbp), %rax
	pushq	%rax
	leaq	.LC116(%rip), %rax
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
.L1092:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1091
	leaq	-32(%rbp), %rax
	pushq	%rax
	leaq	.LC53(%rip), %rax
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
	je	.L1102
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
	jmp	.L1103
.L1102:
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
	testq	%rax, %rax
	je	.L1104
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
	jmp	.L1105
.L1104:
	leaq	-32(%rbp), %rax
	pushq	%rax
	leaq	.LC108(%rip), %rax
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
	je	.L1106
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
	jmp	.L1107
.L1106:
	leaq	-32(%rbp), %rax
	pushq	%rax
	leaq	.LC109(%rip), %rax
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
	je	.L1108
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
	jmp	.L1109
.L1108:
	leaq	-32(%rbp), %rax
	pushq	%rax
	leaq	.LC110(%rip), %rax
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
	je	.L1110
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
	jmp	.L1111
.L1110:
	leaq	-32(%rbp), %rax
	pushq	%rax
	leaq	.LC111(%rip), %rax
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
	je	.L1112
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
	jmp	.L1113
.L1112:
	leaq	-32(%rbp), %rax
	pushq	%rax
	leaq	.LC112(%rip), %rax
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
	je	.L1114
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
	jmp	.L1115
.L1114:
	leaq	-32(%rbp), %rax
	pushq	%rax
	leaq	.LC113(%rip), %rax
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
	je	.L1116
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
	jmp	.L1117
.L1116:
	leaq	-32(%rbp), %rax
	pushq	%rax
	leaq	.LC114(%rip), %rax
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
	je	.L1118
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
	jmp	.L1119
.L1118:
	leaq	-32(%rbp), %rax
	pushq	%rax
	leaq	.LC115(%rip), %rax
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
	je	.L1120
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
	jmp	.L1121
.L1120:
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
.L1121:
.L1119:
.L1117:
.L1115:
.L1113:
.L1111:
.L1109:
.L1107:
.L1105:
.L1103:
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
	jmp	.Lepi_477
.L1091:
.L1088:
.L1086:
	movq	-8(%rbp), %rax
	jmp	.Lepi_477
.Lepi_477:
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
	je	.L1123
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
	leaq	.LC34(%rip), %rax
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
	jmp	.Lepi_478
.L1123:
	movq	-8(%rbp), %rax
	jmp	.Lepi_478
.Lepi_478:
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
.L1124:
	leaq	.LC118(%rip), %rax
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
	je	.L1125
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
	jmp	.L1124
.L1125:
	movq	-8(%rbp), %rax
	jmp	.Lepi_479
.Lepi_479:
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
.L1126:
	leaq	.LC119(%rip), %rax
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
	je	.L1127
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
	jmp	.L1126
.L1127:
	movq	-8(%rbp), %rax
	jmp	.Lepi_480
.Lepi_480:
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
.L1128:
	leaq	.LC120(%rip), %rax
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
	je	.L1129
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
	jmp	.L1128
.L1129:
	movq	-8(%rbp), %rax
	jmp	.Lepi_481
.Lepi_481:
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
.L1130:
	leaq	.LC121(%rip), %rax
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
	je	.L1131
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
	jmp	.L1130
.L1131:
	movq	-8(%rbp), %rax
	jmp	.Lepi_482
.Lepi_482:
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
.L1132:
	leaq	.LC122(%rip), %rax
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
	je	.L1133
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
	jmp	.L1132
.L1133:
	movq	-8(%rbp), %rax
	jmp	.Lepi_483
.Lepi_483:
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
.L1134:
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
	jne	.L1139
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
.L1139:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1137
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
	je	.L1140
	movq	$22, %rax
	jmp	.L1141
.L1140:
	movq	$23, %rax
.L1141:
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
	jmp	.L1138
.L1137:
	jmp	.L1135
.L1138:
.L1136:
	jmp	.L1134
.L1135:
	movq	-8(%rbp), %rax
	jmp	.Lepi_484
.Lepi_484:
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
.L1142:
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
	testq	%rax, %rax
	jne	.L1149
	leaq	.LC126(%rip), %rax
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
.L1149:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L1148
	leaq	.LC127(%rip), %rax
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
.L1148:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L1147
	leaq	.LC128(%rip), %rax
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
.L1147:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1145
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
	testq	%rax, %rax
	je	.L1150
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
	jmp	.L1151
.L1150:
	leaq	.LC126(%rip), %rax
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
	je	.L1152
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
	jmp	.L1153
.L1152:
	leaq	.LC127(%rip), %rax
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
	je	.L1154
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
	jmp	.L1155
.L1154:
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
.L1155:
.L1153:
.L1151:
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
	jmp	.L1146
.L1145:
	jmp	.L1143
.L1146:
.L1144:
	jmp	.L1142
.L1143:
	movq	-8(%rbp), %rax
	jmp	.Lepi_485
.Lepi_485:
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
.L1156:
	leaq	.LC129(%rip), %rax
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
	jne	.L1161
	leaq	.LC130(%rip), %rax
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
.L1161:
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
	movq	%rax, -16(%rbp)
	leaq	g_cur(%rip), %rax
	addq	$8, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -24(%rbp)
	leaq	.LC129(%rip), %rax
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
	je	.L1162
	movq	$16, %rax
	jmp	.L1163
.L1162:
	movq	$17, %rax
.L1163:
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
	jmp	.L1160
.L1159:
	jmp	.L1157
.L1160:
.L1158:
	jmp	.L1156
.L1157:
	movq	-8(%rbp), %rax
	jmp	.Lepi_486
.Lepi_486:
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
.L1164:
	leaq	.LC131(%rip), %rax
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
	jne	.L1169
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
.L1169:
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
	movq	%rax, -16(%rbp)
	leaq	g_cur(%rip), %rax
	addq	$8, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -24(%rbp)
	leaq	.LC131(%rip), %rax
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
	movq	$11, %rax
	jmp	.L1171
.L1170:
	movq	$12, %rax
.L1171:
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
	jmp	.L1168
.L1167:
	jmp	.L1165
.L1168:
.L1166:
	jmp	.L1164
.L1165:
	movq	-8(%rbp), %rax
	jmp	.Lepi_487
.Lepi_487:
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
.L1172:
	leaq	.LC33(%rip), %rax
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
	jne	.L1178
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
.L1178:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L1177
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
.L1177:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1175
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
	leaq	.LC33(%rip), %rax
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
	je	.L1179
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
	jmp	.L1180
.L1179:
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
	je	.L1181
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
	jmp	.L1182
.L1181:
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
.L1182:
.L1180:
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
	jmp	.L1176
.L1175:
	jmp	.L1173
.L1176:
.L1174:
	jmp	.L1172
.L1173:
	movq	-8(%rbp), %rax
	jmp	.Lepi_488
.Lepi_488:
	leave
	ret
	.size	parse_multiplicative, .-parse_multiplicative
	.text
	.type	accept_array_star, @function
accept_array_star:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$576, %rsp
	leaq	.LC33(%rip), %rax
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
	je	.L1184
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_489
.L1184:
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
	leaq	.LC37(%rip), %rax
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
	movq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_489
.L1186:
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
	jmp	.Lepi_489
.Lepi_489:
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
.L1187:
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
	je	.L1188
	movq	$0, %rax
	movq	%rax, -128(%rbp)
	movq	$0, %rax
	movq	%rax, -136(%rbp)
	movq	-16(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1191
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
.L1191:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1189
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
	jmp	.L1190
.L1189:
	leaq	.LC37(%rip), %rax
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
	je	.L1193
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
	je	.L1195
	leaq	-136(%rbp), %rax
	pushq	%rax
	movq	-144(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
.L1195:
.L1193:
.L1190:
	leaq	.LC37(%rip), %rax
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
	je	.L1197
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
.L1197:
	jmp	.L1187
.L1188:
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
.L1198:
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
	je	.L1199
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
.L1200:
	leaq	-152(%rbp), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	subq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
	jmp	.L1198
.L1199:
	movq	-8(%rbp), %rax
	jmp	.Lepi_490
.Lepi_490:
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
.L1201:
	leaq	.LC33(%rip), %rax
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
	je	.L1202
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
	je	.L1204
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	-16(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
.L1204:
	jmp	.L1201
.L1202:
	movq	-16(%rbp), %rax
	jmp	.Lepi_491
.Lepi_491:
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
	leaq	.LC13(%rip), %rax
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
	je	.L1205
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
	jmp	.L1206
.L1205:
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
.L1206:
.Lepi_492:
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
	je	.L1208
	movq	$0, %rax
	jmp	.Lepi_493
.L1208:
.L1209:
	leaq	.LC33(%rip), %rax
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
	je	.L1210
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
	jmp	.L1209
.L1210:
	leaq	.LC13(%rip), %rax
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
	je	.L1212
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
	leaq	.LC33(%rip), %rax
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
	je	.L1214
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
	leaq	.LC14(%rip), %rax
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
	jmp	.Lepi_493
.L1214:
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
.L1212:
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	$0, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	parse_abstract_array_suffix
	addq	$16, %rsp
	jmp	.Lepi_493
.Lepi_493:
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
	leaq	.LC13(%rip), %rax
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
	je	.L1216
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
	je	.L1219
	leaq	.LC14(%rip), %rax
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
.L1219:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1218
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
	jmp	.Lepi_494
.L1218:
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
	leaq	.LC14(%rip), %rax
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
	jmp	.Lepi_494
.L1216:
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
	jmp	.Lepi_494
.Lepi_494:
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
	leaq	.LC13(%rip), %rax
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
	leaq	.LC14(%rip), %rax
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
	je	.L1222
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
.L1222:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1221
	movq	$1, %rax
	pushq	%rax
	movq	$112, %rax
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
	jmp	.Lepi_495
.L1221:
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
	je	.L1224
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
	leaq	.LC135(%rip), %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	diag_error
	addq	$8, %rsp
	addq	$24, %rsp
.L1224:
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
	jmp	.Lepi_495
.Lepi_495:
	leave
	ret
	.size	parse_alignof, .-parse_alignof
	.text
	.type	parse_unary, @function
parse_unary:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$832, %rsp
	leaq	.LC136(%rip), %rax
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
	je	.L1226
	movl	$0, %eax
	call	parse_sizeof_expr
	addq	$0, %rsp
	jmp	.Lepi_496
.L1226:
	leaq	.LC137(%rip), %rax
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
	jne	.L1229
	leaq	.LC138(%rip), %rax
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
.L1229:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1228
	movl	$0, %eax
	call	parse_alignof
	addq	$0, %rsp
	jmp	.Lepi_496
.L1228:
	leaq	.LC139(%rip), %rax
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
	jne	.L1232
	leaq	.LC140(%rip), %rax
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
.L1232:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1231
	leaq	.LC139(%rip), %rax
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
	movq	$112, %rax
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
	je	.L1233
	movq	$23, %rax
	jmp	.L1234
.L1233:
	movq	$24, %rax
.L1234:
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
	jmp	.Lepi_496
.L1231:
	leaq	.LC141(%rip), %rax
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
	jne	.L1237
	leaq	.LC142(%rip), %rax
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
.L1237:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1236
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
	leaq	.LC141(%rip), %rax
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
	je	.L1238
	movq	$33, %rax
	jmp	.L1239
.L1238:
	movq	$34, %rax
.L1239:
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
	jmp	.Lepi_496
.L1236:
	leaq	.LC143(%rip), %rax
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
	je	.L1241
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
	jmp	.Lepi_496
.L1241:
	leaq	.LC144(%rip), %rax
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
	je	.L1243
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
	jmp	.Lepi_496
.L1243:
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
	je	.L1245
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
	jmp	.Lepi_496
.L1245:
	leaq	.LC131(%rip), %rax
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
	je	.L1247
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
	jmp	.Lepi_496
.L1247:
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
	je	.L1250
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
	xorq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L1250:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1249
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
	jmp	.Lepi_496
.L1249:
	leaq	.LC33(%rip), %rax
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
	je	.L1252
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
	jmp	.Lepi_496
.L1252:
	leaq	.LC13(%rip), %rax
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
	je	.L1254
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
	je	.L1257
	leaq	.LC14(%rip), %rax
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
.L1257:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1256
	movl	$0, %eax
	call	next_token
	addq	$0, %rsp
	leaq	.LC26(%rip), %rax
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
	je	.L1259
	movq	$1, %rax
	pushq	%rax
	movq	$112, %rax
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
	jmp	.Lepi_496
.L1259:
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
	jmp	.Lepi_496
.L1256:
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
	leaq	.LC14(%rip), %rax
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
	jmp	.Lepi_496
.L1254:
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
	jmp	.Lepi_496
.Lepi_496:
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
.L1260:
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
	leaq	.LC105(%rip), %rax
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
	je	.L1264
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
	je	.L1266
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
.L1266:
	jmp	.L1262
.L1264:
	leaq	.LC145(%rip), %rax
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
	je	.L1268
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
	je	.L1270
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
.L1270:
	jmp	.L1262
.L1268:
	leaq	.LC13(%rip), %rax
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
	je	.L1272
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
	leaq	.LC14(%rip), %rax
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
	je	.L1274
.L1275:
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
	leaq	.LC41(%rip), %rax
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
	je	.L1279
	jmp	.L1277
.L1279:
	jmp	.L1276
.L1277:
	jmp	.L1275
.L1276:
.L1274:
	leaq	.LC14(%rip), %rax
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
	jmp	.L1262
.L1272:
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
	je	.L1281
	movl	$0, %eax
	call	next_token
	addq	$0, %rsp
	movl	$0, %eax
	call	parse_assignment
	addq	$0, %rsp
	movq	%rax, -72(%rbp)
	leaq	.LC37(%rip), %rax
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
	jmp	.L1262
.L1281:
	leaq	.LC141(%rip), %rax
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
	je	.L1283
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
	jmp	.L1262
.L1283:
	leaq	.LC142(%rip), %rax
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
	je	.L1285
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
	jmp	.L1262
.L1285:
	jmp	.L1261
.L1262:
	jmp	.L1260
.L1261:
	movq	-8(%rbp), %rax
	jmp	.Lepi_497
.Lepi_497:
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
	jne	.L1288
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
	je	.L1289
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
.L1289:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L1288:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1287
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_498
.L1287:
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
	jne	.L1292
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
.L1292:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1291
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_498
.L1291:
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
.L1293:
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
	je	.L1294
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
	je	.L1298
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
.L1298:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1297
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
	jmp	.Lepi_498
.L1297:
.L1295:
	leaq	-48(%rbp), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
	jmp	.L1293
.L1294:
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -56(%rbp)
.L1299:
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
	je	.L1300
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
	je	.L1304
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
.L1304:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1303
	jmp	.L1301
.L1303:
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
	je	.L1306
	jmp	.L1301
.L1306:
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
	je	.L1308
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
	jmp	.Lepi_498
.L1308:
.L1301:
	leaq	-56(%rbp), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
	jmp	.L1299
.L1300:
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_498
.Lepi_498:
	leave
	ret
	.size	offsetof_member, .-offsetof_member
	.text
	.type	parse_primary, @function
parse_primary:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$1328, %rsp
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
	je	.L1311
	leaq	g_cur(%rip), %rax
	pushq	%rax
	leaq	.LC146(%rip), %rax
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
	jne	.L1312
	leaq	g_cur(%rip), %rax
	pushq	%rax
	leaq	.LC147(%rip), %rax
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
.L1312:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L1311:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1310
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
	je	.L1313
	movq	g_current_func_name(%rip), %rax
	jmp	.L1314
.L1313:
	leaq	.LC21(%rip), %rax
.L1314:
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
	jmp	.Lepi_499
.L1310:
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
	je	.L1316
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
	jmp	.Lepi_499
.L1316:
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
	je	.L1318
	.section .rodata
.LT1319:
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.text
	fldt	.LT1319(%rip)
	fstpt	-96(%rbp)
	leaq	g_cur(%rip), %rax
	pushq	%rax
	leaq	-64(%rbp), %rax
	pushq	%rax
	leaq	-72(%rbp), %rax
	pushq	%rax
	leaq	-80(%rbp), %rax
	pushq	%rax
	leaq	-96(%rbp), %rax
	pushq	%rax
	movq	32(%rsp), %rdi
	movq	24(%rsp), %rsi
	movq	16(%rsp), %rdx
	movq	8(%rsp), %rcx
	movq	0(%rsp), %r8
	subq	$8, %rsp
	movl	$0, %eax
	call	eval_float_token
	addq	$8, %rsp
	addq	$40, %rsp
	leaq	-104(%rbp), %rax
	movsd	%xmm0, (%rax)
	leaq	g_cur(%rip), %rax
	addq	$4, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -112(%rbp)
	leaq	g_cur(%rip), %rax
	addq	$8, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -120(%rbp)
	leaq	g_cur(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	tok_text
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, -128(%rbp)
	leaq	g_cur(%rip), %rax
	addq	$24, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -136(%rbp)
	movslq	-136(%rbp), %rax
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
	je	.L1320
	movslq	-136(%rbp), %rax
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
.L1320:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, -144(%rbp)
	movzbl	-144(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1322
	movslq	-136(%rbp), %rax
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
	movq	-128(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movsbq	%dl, %rdx
	movq	%rdx, %rax
	movq	%rax, -152(%rbp)
	movslq	-136(%rbp), %rax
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
	je	.L1323
	movslq	-136(%rbp), %rax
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
	movq	-128(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	jmp	.L1324
.L1323:
	movq	$0, %rax
.L1324:
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movsbq	%dl, %rdx
	movq	%rdx, %rax
	movq	%rax, -160(%rbp)
	movsbq	-152(%rbp), %rax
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
	jne	.L1327
	movsbq	-152(%rbp), %rax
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
.L1327:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L1326
	movsbq	-152(%rbp), %rax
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
.L1326:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L1325
	movsbq	-152(%rbp), %rax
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
.L1325:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, -168(%rbp)
	movsbq	-160(%rbp), %rax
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
	jne	.L1330
	movsbq	-160(%rbp), %rax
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
.L1330:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L1329
	movsbq	-160(%rbp), %rax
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
.L1329:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L1328
	movsbq	-160(%rbp), %rax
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
.L1328:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, -176(%rbp)
	leaq	-144(%rbp), %rax
	pushq	%rax
	movzbl	-168(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L1331
	movzbl	-176(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1332
	movsbq	-152(%rbp), %rax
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
	jne	.L1333
	movsbq	-152(%rbp), %rax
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
.L1333:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L1332:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L1331:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, %rdx
	popq	%rax
	movb	%dl, (%rax)
	movq	%rdx, %rax
.L1322:
	movzbl	-144(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1335
	movl	$0, %eax
	call	next_token
	addq	$0, %rsp
	movq	$1, %rax
	pushq	%rax
	movq	$112, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	xcalloc
	addq	$16, %rsp
	movq	%rax, -184(%rbp)
	movq	-184(%rbp), %rax
	pushq	%rax
	movq	$22, %rax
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
	movslq	-112(%rbp), %rax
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
	movslq	-120(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	movq	-184(%rbp), %rax
	addq	$56, %rax
	pushq	%rax
	.section .rodata
.LF1336:
	.quad	0x0000000000000000
	.text
	movsd	.LF1336(%rip), %xmm0
	popq	%rax
	movsd	%xmm0, (%rax)
	movq	-184(%rbp), %rax
	addq	$56, %rax
	addq	$8, %rax
	pushq	%rax
	leaq	-104(%rbp), %rax
	movsd	(%rax), %xmm0
	popq	%rax
	movsd	%xmm0, (%rax)
	movq	-184(%rbp), %rax
	jmp	.Lepi_499
.L1335:
	movl	$0, %eax
	call	next_token
	addq	$0, %rsp
	leaq	-104(%rbp), %rax
	movsd	(%rax), %xmm0
	subq	$8, %rsp
	movq	%xmm0, (%rsp)
	movslq	-112(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movslq	-120(%rbp), %rax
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
	movq	%rax, -192(%rbp)
	movq	-192(%rbp), %rax
	addq	$96, %rax
	pushq	%rax
	leaq	-96(%rbp), %rax
	fldt	(%rax)
	popq	%rax
	fld	%st(0)
	fstpt	(%rax)
	fstp	%st(0)
	movzbl	-72(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1337
	movq	-192(%rbp), %rax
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
	jmp	.L1338
.L1337:
	movzbl	-64(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1339
	movq	-192(%rbp), %rax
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
	jmp	.L1340
.L1339:
	movzbl	-80(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1342
	movq	-192(%rbp), %rax
	addq	$16, %rax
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
.L1342:
.L1340:
.L1338:
	movq	-192(%rbp), %rax
	jmp	.Lepi_499
.L1318:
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
	je	.L1344
	movq	$0, %rax
	movq	%rax, -200(%rbp)
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, -208(%rbp)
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
	leaq	-200(%rbp), %rax
	pushq	%rax
	leaq	-208(%rbp), %rax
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
	je	.L1346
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
	leaq	.LC148(%rip), %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	diag_error
	addq	$8, %rsp
	addq	$24, %rsp
.L1346:
	leaq	g_cur(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	tok_text
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, -216(%rbp)
	movq	$6, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -224(%rbp)
	movzbl	-208(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1348
	leaq	-224(%rbp), %rax
	pushq	%rax
	movq	$0, %rax
	movq	%rax, %rcx
	pushq	%rcx
	movq	-216(%rbp), %rax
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
	je	.L1349
	movq	$7, %rax
	jmp	.L1350
.L1349:
	movq	$1, %rax
	movq	%rax, %rcx
	pushq	%rcx
	movq	-216(%rbp), %rax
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
	je	.L1351
	movq	$4, %rax
	jmp	.L1352
.L1351:
	movq	$9, %rax
.L1352:
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
.L1350:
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
.L1348:
	movq	-200(%rbp), %rax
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
	movq	%rax, -232(%rbp)
	movq	-232(%rbp), %rax
	addq	$16, %rax
	pushq	%rax
	movslq	-224(%rbp), %rax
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
	movq	-232(%rbp), %rax
	jmp	.Lepi_499
.L1344:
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
	je	.L1354
	leaq	g_cur(%rip), %rax
	addq	$4, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -240(%rbp)
	leaq	g_cur(%rip), %rax
	addq	$8, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -248(%rbp)
	leaq	g_lx(%rip), %rax
	movq	0(%rax), %rdx
	movq	%rdx, -272(%rbp)
	movq	8(%rax), %rdx
	movq	%rdx, -264(%rbp)
	movq	16(%rax), %rdx
	movq	%rdx, -256(%rbp)
	leaq	g_cur(%rip), %rax
	movq	0(%rax), %rdx
	movq	%rdx, -816(%rbp)
	movq	8(%rax), %rdx
	movq	%rdx, -808(%rbp)
	movq	16(%rax), %rdx
	movq	%rdx, -800(%rbp)
	movq	24(%rax), %rdx
	movq	%rdx, -792(%rbp)
	movq	32(%rax), %rdx
	movq	%rdx, -784(%rbp)
	movq	40(%rax), %rdx
	movq	%rdx, -776(%rbp)
	movq	48(%rax), %rdx
	movq	%rdx, -768(%rbp)
	movq	56(%rax), %rdx
	movq	%rdx, -760(%rbp)
	movq	64(%rax), %rdx
	movq	%rdx, -752(%rbp)
	movq	72(%rax), %rdx
	movq	%rdx, -744(%rbp)
	movq	80(%rax), %rdx
	movq	%rdx, -736(%rbp)
	movq	88(%rax), %rdx
	movq	%rdx, -728(%rbp)
	movq	96(%rax), %rdx
	movq	%rdx, -720(%rbp)
	movq	104(%rax), %rdx
	movq	%rdx, -712(%rbp)
	movq	112(%rax), %rdx
	movq	%rdx, -704(%rbp)
	movq	120(%rax), %rdx
	movq	%rdx, -696(%rbp)
	movq	128(%rax), %rdx
	movq	%rdx, -688(%rbp)
	movq	136(%rax), %rdx
	movq	%rdx, -680(%rbp)
	movq	144(%rax), %rdx
	movq	%rdx, -672(%rbp)
	movq	152(%rax), %rdx
	movq	%rdx, -664(%rbp)
	movq	160(%rax), %rdx
	movq	%rdx, -656(%rbp)
	movq	168(%rax), %rdx
	movq	%rdx, -648(%rbp)
	movq	176(%rax), %rdx
	movq	%rdx, -640(%rbp)
	movq	184(%rax), %rdx
	movq	%rdx, -632(%rbp)
	movq	192(%rax), %rdx
	movq	%rdx, -624(%rbp)
	movq	200(%rax), %rdx
	movq	%rdx, -616(%rbp)
	movq	208(%rax), %rdx
	movq	%rdx, -608(%rbp)
	movq	216(%rax), %rdx
	movq	%rdx, -600(%rbp)
	movq	224(%rax), %rdx
	movq	%rdx, -592(%rbp)
	movq	232(%rax), %rdx
	movq	%rdx, -584(%rbp)
	movq	240(%rax), %rdx
	movq	%rdx, -576(%rbp)
	movq	248(%rax), %rdx
	movq	%rdx, -568(%rbp)
	movq	256(%rax), %rdx
	movq	%rdx, -560(%rbp)
	movq	264(%rax), %rdx
	movq	%rdx, -552(%rbp)
	movq	272(%rax), %rdx
	movq	%rdx, -544(%rbp)
	movq	280(%rax), %rdx
	movq	%rdx, -536(%rbp)
	movq	288(%rax), %rdx
	movq	%rdx, -528(%rbp)
	movq	296(%rax), %rdx
	movq	%rdx, -520(%rbp)
	movq	304(%rax), %rdx
	movq	%rdx, -512(%rbp)
	movq	312(%rax), %rdx
	movq	%rdx, -504(%rbp)
	movq	320(%rax), %rdx
	movq	%rdx, -496(%rbp)
	movq	328(%rax), %rdx
	movq	%rdx, -488(%rbp)
	movq	336(%rax), %rdx
	movq	%rdx, -480(%rbp)
	movq	344(%rax), %rdx
	movq	%rdx, -472(%rbp)
	movq	352(%rax), %rdx
	movq	%rdx, -464(%rbp)
	movq	360(%rax), %rdx
	movq	%rdx, -456(%rbp)
	movq	368(%rax), %rdx
	movq	%rdx, -448(%rbp)
	movq	376(%rax), %rdx
	movq	%rdx, -440(%rbp)
	movq	384(%rax), %rdx
	movq	%rdx, -432(%rbp)
	movq	392(%rax), %rdx
	movq	%rdx, -424(%rbp)
	movq	400(%rax), %rdx
	movq	%rdx, -416(%rbp)
	movq	408(%rax), %rdx
	movq	%rdx, -408(%rbp)
	movq	416(%rax), %rdx
	movq	%rdx, -400(%rbp)
	movq	424(%rax), %rdx
	movq	%rdx, -392(%rbp)
	movq	432(%rax), %rdx
	movq	%rdx, -384(%rbp)
	movq	440(%rax), %rdx
	movq	%rdx, -376(%rbp)
	movq	448(%rax), %rdx
	movq	%rdx, -368(%rbp)
	movq	456(%rax), %rdx
	movq	%rdx, -360(%rbp)
	movq	464(%rax), %rdx
	movq	%rdx, -352(%rbp)
	movq	472(%rax), %rdx
	movq	%rdx, -344(%rbp)
	movq	480(%rax), %rdx
	movq	%rdx, -336(%rbp)
	movq	488(%rax), %rdx
	movq	%rdx, -328(%rbp)
	movq	496(%rax), %rdx
	movq	%rdx, -320(%rbp)
	movq	504(%rax), %rdx
	movq	%rdx, -312(%rbp)
	movq	512(%rax), %rdx
	movq	%rdx, -304(%rbp)
	movq	520(%rax), %rdx
	movq	%rdx, -296(%rbp)
	movq	528(%rax), %rdx
	movq	%rdx, -288(%rbp)
	movq	536(%rax), %rdx
	movq	%rdx, -280(%rbp)
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -824(%rbp)
.L1355:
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
	je	.L1356
	leaq	g_cur(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	tok_text
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, -832(%rbp)
	movq	-832(%rbp), %rax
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
	je	.L1357
	movq	$0, %rax
	jmp	.L1358
.L1357:
	movq	-832(%rbp), %rax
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
	je	.L1361
	movq	$1, %rax
	movq	%rax, %rcx
	pushq	%rcx
	movq	-832(%rbp), %rax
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
.L1361:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1359
	movq	$56, %rax
	jmp	.L1360
.L1359:
	movq	-832(%rbp), %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
.L1360:
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
.L1358:
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -840(%rbp)
	movslq	-840(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1363
	movslq	-824(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1366
	movslq	-824(%rbp), %rax
	pushq	%rax
	movslq	-840(%rbp), %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L1366:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1364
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
	leaq	.LC149(%rip), %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	diag_error
	addq	$8, %rsp
	addq	$24, %rsp
	jmp	.L1365
.L1364:
	leaq	-824(%rbp), %rax
	pushq	%rax
	movslq	-840(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
.L1365:
.L1363:
	movl	$0, %eax
	call	next_token
	addq	$0, %rsp
	jmp	.L1355
.L1356:
	leaq	g_lx(%rip), %rax
	pushq	%rax
	leaq	-272(%rbp), %rax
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
	leaq	-816(%rbp), %rax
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
	movslq	-824(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1369
	movslq	-824(%rbp), %rax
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
.L1369:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1368
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -848(%rbp)
	movq	$0, %rax
	movq	%rax, -856(%rbp)
.L1370:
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
	je	.L1371
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -864(%rbp)
	leaq	g_cur(%rip), %rax
	pushq	%rax
	movslq	-824(%rbp), %rax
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
	leaq	-864(%rbp), %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	decode_wstring_token
	addq	$8, %rsp
	addq	$24, %rsp
	movq	%rax, -872(%rbp)
	leaq	-856(%rbp), %rax
	pushq	%rax
	movq	-856(%rbp), %rax
	pushq	%rax
	movq	$4, %rax
	pushq	%rax
	movslq	-848(%rbp), %rax
	pushq	%rax
	movslq	-864(%rbp), %rax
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
	movq	-856(%rbp), %rax
	pushq	%rax
	movslq	-848(%rbp), %rax
	movq	%rax, %rcx
	popq	%rax
	imulq	$4, %rcx, %rcx
	addq	%rcx, %rax
	pushq	%rax
	movq	-872(%rbp), %rax
	pushq	%rax
	movq	$4, %rax
	pushq	%rax
	movslq	-864(%rbp), %rax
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
	leaq	-848(%rbp), %rax
	pushq	%rax
	movslq	(%rax), %rdx
	pushq	%rdx
	movslq	-864(%rbp), %rax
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
	movq	-872(%rbp), %rax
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
	jmp	.L1370
.L1371:
	movq	$1, %rax
	pushq	%rax
	movq	$112, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	xcalloc
	addq	$16, %rsp
	movq	%rax, -880(%rbp)
	movq	-880(%rbp), %rax
	pushq	%rax
	movq	$25, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	movq	-880(%rbp), %rax
	addq	$4, %rax
	pushq	%rax
	movslq	-240(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	movq	-880(%rbp), %rax
	addq	$8, %rax
	pushq	%rax
	movslq	-248(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	movq	-880(%rbp), %rax
	addq	$56, %rax
	pushq	%rax
	movq	-856(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	-880(%rbp), %rax
	addq	$56, %rax
	addq	$8, %rax
	pushq	%rax
	movslq	-848(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	movslq	-824(%rbp), %rax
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
	je	.L1372
	movq	$9, %rax
	jmp	.L1373
.L1372:
	movslq	-824(%rbp), %rax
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
	je	.L1374
	movq	$7, %rax
	jmp	.L1375
.L1374:
	movq	$6, %rax
.L1375:
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
.L1373:
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -888(%rbp)
	movq	-880(%rbp), %rax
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
	movq	-880(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	addq	$16, %rax
	pushq	%rax
	movslq	-888(%rbp), %rax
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
	movq	-880(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	addq	$32, %rax
	pushq	%rax
	movslq	-848(%rbp), %rax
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
	movq	-880(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	addq	$4, %rax
	pushq	%rax
	movq	-880(%rbp), %rax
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
	movq	-880(%rbp), %rax
	jmp	.Lepi_499
.L1368:
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -896(%rbp)
	movq	$0, %rax
	movq	%rax, -904(%rbp)
.L1376:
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
	je	.L1377
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -912(%rbp)
	leaq	g_cur(%rip), %rax
	pushq	%rax
	leaq	-912(%rbp), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	decode_string_token
	addq	$16, %rsp
	movq	%rax, -920(%rbp)
	leaq	-904(%rbp), %rax
	pushq	%rax
	movq	-904(%rbp), %rax
	pushq	%rax
	movslq	-896(%rbp), %rax
	pushq	%rax
	movslq	-912(%rbp), %rax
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
	movq	-904(%rbp), %rax
	pushq	%rax
	movslq	-896(%rbp), %rax
	movq	%rax, %rcx
	popq	%rax
	addq	%rcx, %rax
	pushq	%rax
	movq	-920(%rbp), %rax
	pushq	%rax
	movslq	-912(%rbp), %rax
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
	leaq	-896(%rbp), %rax
	pushq	%rax
	movslq	(%rax), %rdx
	pushq	%rdx
	movslq	-912(%rbp), %rax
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
	movq	-920(%rbp), %rax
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
	jmp	.L1376
.L1377:
	movq	-904(%rbp), %rax
	pushq	%rax
	movslq	-896(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movslq	-240(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movslq	-248(%rbp), %rax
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
	movq	%rax, -928(%rbp)
	movslq	-824(%rbp), %rax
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
	je	.L1379
	movq	-928(%rbp), %rax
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
	movq	-928(%rbp), %rax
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
	movq	-928(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	addq	$32, %rax
	pushq	%rax
	movslq	-896(%rbp), %rax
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
	movq	-928(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	addq	$4, %rax
	pushq	%rax
	movslq	-896(%rbp), %rax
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
.L1379:
	movq	-928(%rbp), %rax
	jmp	.Lepi_499
.L1354:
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
	je	.L1381
	movl	$0, %eax
	call	next_token
	addq	$0, %rsp
	leaq	.LC13(%rip), %rax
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
	movq	%rax, -936(%rbp)
	leaq	.LC41(%rip), %rax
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
	je	.L1383
	movl	$0, %eax
	call	parse_assignment
	addq	$0, %rsp
	movq	%rax, -944(%rbp)
	movq	-944(%rbp), %rax
.L1383:
	leaq	.LC14(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	expect_punct
	addq	$8, %rsp
	addq	$8, %rsp
	movq	-936(%rbp), %rax
	jmp	.Lepi_499
.L1381:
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
	testq	%rax, %rax
	je	.L1385
	movl	$0, %eax
	call	next_token
	addq	$0, %rsp
	leaq	.LC13(%rip), %rax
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
	movq	%rax, -952(%rbp)
	leaq	.LC14(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	expect_punct
	addq	$8, %rsp
	addq	$8, %rsp
	movq	$0, %rax
	movq	%rax, -960(%rbp)
	movq	-952(%rbp), %rax
	pushq	%rax
	leaq	-960(%rbp), %rax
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
	movq	%rax, -968(%rbp)
	movzbl	-968(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1386
	movq	$1, %rax
	jmp	.L1387
.L1386:
	movq	$0, %rax
.L1387:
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
	jmp	.Lepi_499
.L1385:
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
	je	.L1389
	movl	$0, %eax
	call	next_token
	addq	$0, %rsp
	leaq	.LC13(%rip), %rax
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
	movq	%rax, -976(%rbp)
	leaq	.LC41(%rip), %rax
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
	movq	%rax, -984(%rbp)
	leaq	.LC14(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	expect_punct
	addq	$8, %rsp
	addq	$8, %rsp
	movq	-976(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1391
	movq	-984(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L1391:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1390
	movq	-976(%rbp), %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-984(%rbp), %rax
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
.L1390:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, -992(%rbp)
	movzbl	-992(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1394
	movq	-976(%rbp), %rax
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
.L1394:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1393
	leaq	-992(%rbp), %rax
	pushq	%rax
	movq	-976(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1396
	movq	-984(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L1396:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1395
	movq	-976(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-984(%rbp), %rax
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
.L1395:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, %rdx
	popq	%rax
	movb	%dl, (%rax)
	movq	%rdx, %rax
.L1393:
	movzbl	-992(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1399
	movq	-976(%rbp), %rax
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
	jne	.L1400
	movq	-976(%rbp), %rax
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
.L1400:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L1399:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1398
	leaq	-992(%rbp), %rax
	pushq	%rax
	movq	-976(%rbp), %rax
	addq	$40, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-984(%rbp), %rax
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
.L1398:
	movzbl	-992(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1401
	movq	$1, %rax
	jmp	.L1402
.L1401:
	movq	$0, %rax
.L1402:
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
	jmp	.Lepi_499
.L1389:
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
	je	.L1404
	movl	$0, %eax
	call	next_token
	addq	$0, %rsp
	leaq	.LC13(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	expect_punct
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	.LC14(%rip), %rax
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
	jmp	.Lepi_499
.L1404:
	leaq	.LC154(%rip), %rax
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
	je	.L1406
	leaq	.LC13(%rip), %rax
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
	leaq	.LC14(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	expect_punct
	addq	$8, %rsp
	addq	$8, %rsp
	movq	$1, %rax
	pushq	%rax
	movq	$112, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	xcalloc
	addq	$16, %rsp
	movq	%rax, -1008(%rbp)
	movq	-1008(%rbp), %rax
	pushq	%rax
	movq	$28, %rax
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
	jmp	.Lepi_499
.L1406:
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
	testq	%rax, %rax
	jne	.L1409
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
.L1409:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1408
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
	movq	%rax, -1016(%rbp)
	movl	$0, %eax
	call	next_token
	addq	$0, %rsp
	leaq	.LC13(%rip), %rax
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
	movq	%rax, -1024(%rbp)
	leaq	.LC14(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	expect_punct
	addq	$8, %rsp
	addq	$8, %rsp
	movq	$1, %rax
	pushq	%rax
	movq	$112, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	xcalloc
	addq	$16, %rsp
	movq	%rax, -1032(%rbp)
	movq	-1032(%rbp), %rax
	pushq	%rax
	movq	$27, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	movq	-1032(%rbp), %rax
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
	movq	-1032(%rbp), %rax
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
	movq	-1032(%rbp), %rax
	addq	$56, %rax
	pushq	%rax
	movq	-1024(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	-1032(%rbp), %rax
	addq	$56, %rax
	addq	$8, %rax
	pushq	%rax
	movzbl	-1016(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, %rdx
	popq	%rax
	movb	%dl, (%rax)
	movq	%rdx, %rax
	movq	-1032(%rbp), %rax
	jmp	.Lepi_499
.L1408:
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -1040(%rbp)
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
	jne	.L1412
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
.L1412:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1410
	leaq	-1040(%rbp), %rax
	pushq	%rax
	movq	$11, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	jmp	.L1411
.L1410:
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
	jne	.L1415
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
.L1415:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1413
	leaq	-1040(%rbp), %rax
	pushq	%rax
	movq	$12, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	jmp	.L1414
.L1413:
	leaq	.LC161(%rip), %rax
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
	je	.L1416
	leaq	-1040(%rbp), %rax
	pushq	%rax
	movq	$24, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	jmp	.L1417
.L1416:
	leaq	.LC162(%rip), %rax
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
	je	.L1418
	leaq	-1040(%rbp), %rax
	pushq	%rax
	movq	$25, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	jmp	.L1419
.L1418:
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
	je	.L1421
	leaq	-1040(%rbp), %rax
	pushq	%rax
	movq	$26, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
.L1421:
.L1419:
.L1417:
.L1414:
.L1411:
	movslq	-1040(%rbp), %rax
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
	jne	.L1425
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
.L1425:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L1424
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
.L1424:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1423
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
	movq	%rax, -1048(%rbp)
	movzbl	-1048(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L1426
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
.L1426:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, -1056(%rbp)
	leaq	g_cur(%rip), %rax
	addq	$4, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -1064(%rbp)
	leaq	g_cur(%rip), %rax
	addq	$8, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -1072(%rbp)
	movl	$0, %eax
	call	next_token
	addq	$0, %rsp
	leaq	.LC13(%rip), %rax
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
	movq	%rax, -1080(%rbp)
	leaq	.LC41(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	expect_punct
	addq	$8, %rsp
	addq	$8, %rsp
	movzbl	-1048(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1427
	movl	$0, %eax
	call	parse_assignment
	addq	$0, %rsp
	jmp	.L1428
.L1427:
	movq	$0, %rax
.L1428:
	movq	%rax, -1088(%rbp)
	movzbl	-1048(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1430
	leaq	.LC41(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	expect_punct
	addq	$8, %rsp
	addq	$8, %rsp
.L1430:
	movl	$0, %eax
	call	parse_assignment
	addq	$0, %rsp
	movq	%rax, -1096(%rbp)
	leaq	.LC14(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	expect_punct
	addq	$8, %rsp
	addq	$8, %rsp
	movq	$1, %rax
	pushq	%rax
	movq	$112, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	xcalloc
	addq	$16, %rsp
	movq	%rax, -1104(%rbp)
	movq	-1104(%rbp), %rax
	pushq	%rax
	movq	$26, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	movq	-1104(%rbp), %rax
	addq	$4, %rax
	pushq	%rax
	movslq	-1064(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	movq	-1104(%rbp), %rax
	addq	$8, %rax
	pushq	%rax
	movslq	-1072(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	movq	-1104(%rbp), %rax
	addq	$56, %rax
	pushq	%rax
	movq	-1080(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	-1104(%rbp), %rax
	addq	$56, %rax
	addq	$8, %rax
	pushq	%rax
	movq	-1096(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	-1104(%rbp), %rax
	addq	$56, %rax
	addq	$16, %rax
	pushq	%rax
	movq	-1088(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	-1104(%rbp), %rax
	addq	$56, %rax
	addq	$24, %rax
	pushq	%rax
	movslq	-1040(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	movq	-1104(%rbp), %rax
	addq	$56, %rax
	addq	$28, %rax
	pushq	%rax
	movzbl	-1056(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, %rdx
	popq	%rax
	movb	%dl, (%rax)
	movq	%rdx, %rax
	movq	-1104(%rbp), %rax
	jmp	.Lepi_499
.L1423:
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
	je	.L1432
	movl	$0, %eax
	call	next_token
	addq	$0, %rsp
	leaq	.LC13(%rip), %rax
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
	movq	%rax, -1112(%rbp)
	leaq	.LC14(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	expect_punct
	addq	$8, %rsp
	addq	$8, %rsp
	movq	$1, %rax
	pushq	%rax
	movq	$112, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	xcalloc
	addq	$16, %rsp
	movq	%rax, -1120(%rbp)
	movq	-1120(%rbp), %rax
	pushq	%rax
	movq	$20, %rax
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
	movq	-1112(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	-1120(%rbp), %rax
	jmp	.Lepi_499
.L1432:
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
	testq	%rax, %rax
	je	.L1434
	movl	$0, %eax
	call	next_token
	addq	$0, %rsp
	leaq	.LC13(%rip), %rax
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
	movq	%rax, -1128(%rbp)
	leaq	.LC41(%rip), %rax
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
	movq	%rax, -1136(%rbp)
	leaq	.LC14(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	expect_punct
	addq	$8, %rsp
	addq	$8, %rsp
	movq	$1, %rax
	pushq	%rax
	movq	$112, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	xcalloc
	addq	$16, %rsp
	movq	%rax, -1144(%rbp)
	movq	-1144(%rbp), %rax
	pushq	%rax
	movq	$21, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	movq	-1144(%rbp), %rax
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
	movq	-1144(%rbp), %rax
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
	movq	-1144(%rbp), %rax
	addq	$56, %rax
	pushq	%rax
	movq	-1128(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	-1144(%rbp), %rax
	addq	$24, %rax
	pushq	%rax
	movq	-1136(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	-1144(%rbp), %rax
	jmp	.Lepi_499
.L1434:
	leaq	.LC168(%rip), %rax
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
	jne	.L1437
	leaq	.LC169(%rip), %rax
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
.L1437:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1436
	movl	$0, %eax
	call	next_token
	addq	$0, %rsp
	leaq	.LC13(%rip), %rax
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
	movq	%rax, -1152(%rbp)
	leaq	.LC41(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	expect_punct
	addq	$8, %rsp
	addq	$8, %rsp
	movq	$0, %rax
	movq	%rax, -1160(%rbp)
	movq	-1152(%rbp), %rax
	movq	%rax, -1168(%rbp)
.L1438:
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
	je	.L1442
	jmp	.L1439
.L1442:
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
	movq	%rax, -1176(%rbp)
	movl	$0, %eax
	call	next_token
	addq	$0, %rsp
	movq	-1168(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1445
	movq	-1168(%rbp), %rax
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
	jne	.L1446
	movq	-1168(%rbp), %rax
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
.L1446:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L1445:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1444
	movq	-1168(%rbp), %rax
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
	jne	.L1449
	movq	-1168(%rbp), %rax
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
.L1449:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1448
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
	leaq	.LC170(%rip), %rax
	pushq	%rax
	movq	-1168(%rbp), %rax
	addq	$44, %rax
	pushq	%rax
	movq	24(%rsp), %rdi
	movq	16(%rsp), %rsi
	movq	8(%rsp), %rdx
	movq	0(%rsp), %rcx
	movl	$0, %eax
	call	diag_error
	addq	$32, %rsp
	jmp	.L1439
.L1448:
	movq	$0, %rax
	movq	%rax, -1184(%rbp)
	movq	-1168(%rbp), %rax
	pushq	%rax
	movq	-1176(%rbp), %rax
	pushq	%rax
	leaq	-1160(%rbp), %rax
	pushq	%rax
	leaq	-1184(%rbp), %rax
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
	je	.L1450
	leaq	-1168(%rbp), %rax
	pushq	%rax
	movq	-1184(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	jmp	.L1451
.L1450:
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
	leaq	.LC171(%rip), %rax
	pushq	%rax
	movq	-1176(%rbp), %rax
	pushq	%rax
	movq	24(%rsp), %rdi
	movq	16(%rsp), %rsi
	movq	8(%rsp), %rdx
	movq	0(%rsp), %rcx
	movl	$0, %eax
	call	diag_error
	addq	$32, %rsp
	jmp	.L1439
.L1451:
.L1444:
.L1452:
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
	je	.L1453
	movl	$0, %eax
	call	parse_ternary
	addq	$0, %rsp
	movq	%rax, -1192(%rbp)
	movq	$0, %rax
	movq	%rax, -1200(%rbp)
	movq	-1192(%rbp), %rax
	pushq	%rax
	leaq	-1200(%rbp), %rax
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
	leaq	.LC37(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	expect_punct
	addq	$8, %rsp
	addq	$8, %rsp
	movq	-1168(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1456
	movq	-1168(%rbp), %rax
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
.L1456:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1454
	leaq	-1160(%rbp), %rax
	pushq	%rax
	movq	(%rax), %rdx
	pushq	%rdx
	movq	-1200(%rbp), %rax
	pushq	%rax
	movq	-1168(%rbp), %rax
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
	leaq	-1168(%rbp), %rax
	pushq	%rax
	movq	-1168(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	jmp	.L1455
.L1454:
	movq	-1168(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1459
	movq	-1168(%rbp), %rax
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
.L1459:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1458
	leaq	-1160(%rbp), %rax
	pushq	%rax
	movq	(%rax), %rdx
	pushq	%rdx
	movq	-1200(%rbp), %rax
	pushq	%rax
	movq	-1168(%rbp), %rax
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
	leaq	-1168(%rbp), %rax
	pushq	%rax
	movq	-1168(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
.L1458:
.L1455:
	jmp	.L1452
.L1453:
	leaq	.LC105(%rip), %rax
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
	je	.L1461
	jmp	.L1439
.L1461:
.L1440:
	jmp	.L1438
.L1439:
	leaq	.LC14(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	expect_punct
	addq	$8, %rsp
	addq	$8, %rsp
	movq	-1160(%rbp), %rax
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
	jmp	.Lepi_499
.L1436:
	leaq	.LC172(%rip), %rax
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
	jne	.L1465
	leaq	.LC173(%rip), %rax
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
.L1465:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1464
	movzbl	g_std_c23(%rip), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L1464:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1463
	leaq	.LC172(%rip), %rax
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
	movq	%rax, -1208(%rbp)
	movl	$0, %eax
	call	next_token
	addq	$0, %rsp
	movzbl	-1208(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1466
	movq	$1, %rax
	jmp	.L1467
.L1466:
	movq	$0, %rax
.L1467:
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
	movq	%rax, -1216(%rbp)
	movq	-1216(%rbp), %rax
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
	movq	-1216(%rbp), %rax
	jmp	.Lepi_499
.L1463:
	leaq	.LC174(%rip), %rax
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
	je	.L1470
	movzbl	g_std_c23(%rip), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L1470:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1469
	movl	$0, %eax
	call	next_token
	addq	$0, %rsp
	movq	$1, %rax
	pushq	%rax
	movq	$112, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	xcalloc
	addq	$16, %rsp
	movq	%rax, -1224(%rbp)
	movq	-1224(%rbp), %rax
	pushq	%rax
	movq	$19, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	movq	-1224(%rbp), %rax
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
	movq	-1224(%rbp), %rax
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
	movq	-1224(%rbp), %rax
	jmp	.Lepi_499
.L1469:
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
	je	.L1472
	movl	$0, %eax
	call	next_token
	addq	$0, %rsp
	leaq	.LC13(%rip), %rax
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
	movq	%rax, -1232(%rbp)
	leaq	.LC41(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	expect_punct
	addq	$8, %rsp
	addq	$8, %rsp
	movq	$1, %rax
	pushq	%rax
	movq	$112, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	xcalloc
	addq	$16, %rsp
	movq	%rax, -1240(%rbp)
	movq	-1240(%rbp), %rax
	pushq	%rax
	movq	$17, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	movq	-1240(%rbp), %rax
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
	movq	-1240(%rbp), %rax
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
	movq	-1240(%rbp), %rax
	addq	$56, %rax
	pushq	%rax
	movq	-1232(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	-1240(%rbp), %rax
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
.L1473:
	leaq	.LC14(%rip), %rax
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
	je	.L1475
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
.L1475:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1474
	leaq	.LC2(%rip), %rax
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
	je	.L1476
	leaq	.LC34(%rip), %rax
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
	movq	%rax, -1248(%rbp)
	movq	-1240(%rbp), %rax
	addq	$56, %rax
	addq	$16, %rax
	pushq	%rax
	movq	-1240(%rbp), %rax
	addq	$56, %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$8, %rax
	pushq	%rax
	movq	-1240(%rbp), %rax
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
	movq	-1240(%rbp), %rax
	addq	$56, %rax
	addq	$8, %rax
	pushq	%rax
	movq	-1240(%rbp), %rax
	addq	$56, %rax
	addq	$8, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$8, %rax
	pushq	%rax
	movq	-1240(%rbp), %rax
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
	movq	-1240(%rbp), %rax
	addq	$56, %rax
	addq	$24, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rcx
	imulq	$8, %rcx, %rcx
	pushq	%rcx
	movq	-1240(%rbp), %rax
	addq	$56, %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	popq	%rcx
	addq	%rcx, %rax
	pushq	%rax
	movq	-1248(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	-1240(%rbp), %rax
	addq	$56, %rax
	addq	$24, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rcx
	imulq	$8, %rcx, %rcx
	pushq	%rcx
	movq	-1240(%rbp), %rax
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
	movq	-1240(%rbp), %rax
	addq	$56, %rax
	addq	$28, %rax
	pushq	%rax
	movq	-1240(%rbp), %rax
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
	movq	-1240(%rbp), %rax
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
	jmp	.L1477
.L1476:
	movl	$0, %eax
	call	parse_type_name
	addq	$0, %rsp
	movq	%rax, -1256(%rbp)
	leaq	.LC34(%rip), %rax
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
	movq	%rax, -1264(%rbp)
	movq	-1240(%rbp), %rax
	addq	$56, %rax
	addq	$16, %rax
	pushq	%rax
	movq	-1240(%rbp), %rax
	addq	$56, %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$8, %rax
	pushq	%rax
	movq	-1240(%rbp), %rax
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
	movq	-1240(%rbp), %rax
	addq	$56, %rax
	addq	$8, %rax
	pushq	%rax
	movq	-1240(%rbp), %rax
	addq	$56, %rax
	addq	$8, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$8, %rax
	pushq	%rax
	movq	-1240(%rbp), %rax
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
	movq	-1240(%rbp), %rax
	addq	$56, %rax
	addq	$24, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rcx
	imulq	$8, %rcx, %rcx
	pushq	%rcx
	movq	-1240(%rbp), %rax
	addq	$56, %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	popq	%rcx
	addq	%rcx, %rax
	pushq	%rax
	movq	-1264(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	-1240(%rbp), %rax
	addq	$56, %rax
	addq	$24, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rcx
	imulq	$8, %rcx, %rcx
	pushq	%rcx
	movq	-1240(%rbp), %rax
	addq	$56, %rax
	addq	$8, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	popq	%rcx
	addq	%rcx, %rax
	pushq	%rax
	movq	-1256(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	-1240(%rbp), %rax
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
.L1477:
	leaq	.LC41(%rip), %rax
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
	je	.L1479
	jmp	.L1474
.L1479:
	jmp	.L1473
.L1474:
	leaq	.LC14(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	expect_punct
	addq	$8, %rsp
	addq	$8, %rsp
	movq	-1240(%rbp), %rax
	jmp	.Lepi_499
.L1472:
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
	je	.L1481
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
	movq	%rax, -1272(%rbp)
	leaq	g_cur(%rip), %rax
	addq	$4, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -1280(%rbp)
	leaq	g_cur(%rip), %rax
	addq	$8, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -1288(%rbp)
	movq	-1272(%rbp), %rax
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
	movq	%rax, -1296(%rbp)
	movq	-1296(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1484
	movq	-1296(%rbp), %rax
	addq	$16, %rax
	movzbl	(%rax), %edx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L1484:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1483
	movslq	-1280(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movslq	-1288(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	leaq	.LC176(%rip), %rax
	pushq	%rax
	movq	-1272(%rbp), %rax
	pushq	%rax
	movq	24(%rsp), %rdi
	movq	16(%rsp), %rsi
	movq	8(%rsp), %rdx
	movq	0(%rsp), %rcx
	movl	$0, %eax
	call	diag_error
	addq	$32, %rsp
.L1483:
	movl	$0, %eax
	call	next_token
	addq	$0, %rsp
	movq	-1296(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1487
	movq	-1296(%rbp), %rax
	addq	$24, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L1487:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1486
	movq	-1296(%rbp), %rax
	addq	$40, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movslq	-1280(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movslq	-1288(%rbp), %rax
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
	movq	%rax, -1304(%rbp)
	movq	-1304(%rbp), %rax
	addq	$16, %rax
	pushq	%rax
	movq	-1296(%rbp), %rax
	addq	$8, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	-1304(%rbp), %rax
	jmp	.Lepi_499
.L1486:
	movq	-1272(%rbp), %rax
	pushq	%rax
	movslq	-1280(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movslq	-1288(%rbp), %rax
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
	movq	%rax, -1312(%rbp)
	movq	-1312(%rbp), %rax
	jmp	.Lepi_499
.L1481:
	leaq	.LC13(%rip), %rax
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
	je	.L1489
	movl	$0, %eax
	call	next_token
	addq	$0, %rsp
	movl	$0, %eax
	call	parse_expr
	addq	$0, %rsp
	movq	%rax, -1320(%rbp)
	leaq	.LC14(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	expect_punct
	addq	$8, %rsp
	addq	$8, %rsp
	movq	-1320(%rbp), %rax
	jmp	.Lepi_499
.L1489:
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
	leaq	.LC177(%rip), %rax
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
	jmp	.Lepi_499
.Lepi_499:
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
.L1490:
	leaq	.LC41(%rip), %rax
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
	je	.L1491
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
	jmp	.L1490
.L1491:
	movq	-8(%rbp), %rax
	jmp	.Lepi_500
.Lepi_500:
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
	jmp	.Lepi_501
.Lepi_501:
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
	je	.L1493
	jmp	.Lepi_502
.L1493:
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
	je	.L1496
	movq	-16(%rbp), %rax
	addq	$24, %rax
	movzbl	(%rax), %edx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L1496:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1495
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -24(%rbp)
.L1497:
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
	je	.L1498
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
.L1499:
	leaq	-24(%rbp), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
	jmp	.L1497
.L1498:
	jmp	.Lepi_502
.L1495:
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
.Lepi_502:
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
	je	.L1501
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_503
.L1501:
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
	leaq	.LC34(%rip), %rax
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
	jmp	.Lepi_503
.Lepi_503:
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
.L1502:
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
	je	.L1503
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
	je	.L1505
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
	leaq	.LC178(%rip), %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	diag_error
	addq	$8, %rsp
	addq	$24, %rsp
	jmp	.L1503
.L1505:
	movl	$0, %eax
	call	parse_stmt
	addq	$0, %rsp
	movq	%rax, -24(%rbp)
	movq	-24(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1507
	movq	-16(%rbp), %rax
	pushq	%rax
	movq	-24(%rbp), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	block_add
	addq	$16, %rsp
.L1507:
	jmp	.L1502
.L1503:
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
	movslq	-8(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	movq	-16(%rbp), %rax
	jmp	.Lepi_504
.Lepi_504:
	leave
	ret
	.size	parse_block_body, .-parse_block_body
	.text
	.type	parse_block, @function
parse_block:
	pushq	%rbp
	movq	%rsp, %rbp
	leaq	.LC26(%rip), %rax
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
	jmp	.Lepi_505
.Lepi_505:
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
.L1508:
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
	je	.L1512
	jmp	.L1509
.L1512:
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
	je	.L1515
	movslq	-48(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L1515:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1514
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
	leaq	.LC179(%rip), %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	diag_error
	addq	$8, %rsp
	addq	$24, %rsp
.L1514:
	leaq	-96(%rbp), %rax
	addq	$24, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1518
	movzbl	-32(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L1518:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1517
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
	leaq	.LC180(%rip), %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	diag_error
	addq	$8, %rsp
	addq	$24, %rsp
.L1517:
	movzbl	-32(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1521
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
.L1521:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1520
	leaq	-392(%rbp), %rax
	pushq	%rax
	movq	$288, %rax
	pushq	%rax
	leaq	.LC181(%rip), %rax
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
.L1520:
	movq	-56(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	xorq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1523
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
.L1523:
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
	je	.L1526
	leaq	.LC41(%rip), %rax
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
.L1526:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1525
	jmp	.L1510
.L1525:
	jmp	.L1509
.L1510:
	jmp	.L1508
.L1509:
	leaq	.LC6(%rip), %rax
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
	je	.L1528
	movq	$0, %rax
	jmp	.Lepi_506
.L1528:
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
	je	.L1530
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
	jmp	.Lepi_506
.L1530:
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
	jmp	.Lepi_506
.Lepi_506:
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
	je	.L1532
	movq	$0, %rax
	jmp	.Lepi_507
.L1532:
	movq	-8(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1534
	movq	-8(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	jmp	.Lepi_507
.L1534:
	movq	-8(%rbp), %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movabsq	$4, %rdx
	cmpq	%rdx, %rax
	je	.L1536
	movabsq	$10, %rdx
	cmpq	%rdx, %rax
	je	.L1537
	movabsq	$7, %rdx
	cmpq	%rdx, %rax
	je	.L1538
	movabsq	$11, %rdx
	cmpq	%rdx, %rax
	je	.L1539
	jmp	.L1540
.L1536:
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
	jmp	.Lepi_507
.L1537:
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
	je	.L1543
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
	jne	.L1544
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
.L1544:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L1543:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1541
	movq	-16(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	jmp	.L1542
.L1541:
	movq	$0, %rax
.L1542:
	jmp	.Lepi_507
.L1538:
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
	je	.L1546
	movq	$0, %rax
	jmp	.Lepi_507
.L1546:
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
	je	.L1549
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
.L1549:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1547
	movq	-24(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	jmp	.L1548
.L1547:
	movq	$0, %rax
.L1548:
	jmp	.Lepi_507
.L1539:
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
	jne	.L1552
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
	je	.L1553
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
.L1553:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L1552:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1551
	movq	$0, %rax
	jmp	.Lepi_507
.L1551:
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
	jne	.L1556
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
.L1556:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1555
	movq	$0, %rax
	jmp	.Lepi_507
.L1555:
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
.L1557:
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
	je	.L1558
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
	je	.L1562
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
.L1562:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1561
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
	jmp	.Lepi_507
.L1561:
.L1559:
	leaq	-48(%rbp), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
	jmp	.L1557
.L1558:
	movq	$0, %rax
	jmp	.Lepi_507
.L1540:
	movq	$0, %rax
	jmp	.Lepi_507
.L1535:
.Lepi_507:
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
	je	.L1564
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_508
.L1564:
	movq	-8(%rbp), %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movabsq	$0, %rdx
	cmpq	%rdx, %rax
	je	.L1566
	movabsq	$2, %rdx
	cmpq	%rdx, %rax
	je	.L1567
	movabsq	$5, %rdx
	cmpq	%rdx, %rax
	je	.L1568
	movabsq	$13, %rdx
	cmpq	%rdx, %rax
	je	.L1569
	movabsq	$12, %rdx
	cmpq	%rdx, %rax
	je	.L1570
	movabsq	$4, %rdx
	cmpq	%rdx, %rax
	je	.L1571
	movabsq	$7, %rdx
	cmpq	%rdx, %rax
	je	.L1572
	movabsq	$6, %rdx
	cmpq	%rdx, %rax
	je	.L1573
	movabsq	$17, %rdx
	cmpq	%rdx, %rax
	je	.L1574
	movabsq	$8, %rdx
	cmpq	%rdx, %rax
	je	.L1575
	jmp	.L1576
.L1566:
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
	je	.L1577
	movq	-8(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	jmp	.L1578
.L1577:
	movq	$6, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	movl	$0, %eax
	call	type_make
	addq	$8, %rsp
.L1578:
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
	je	.L1580
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_508
.L1580:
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
	jmp	.Lepi_508
.L1567:
.L1568:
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
	je	.L1581
	movq	-8(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	jmp	.L1582
.L1581:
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
	je	.L1583
	movq	$6, %rax
	jmp	.L1584
.L1583:
	movq	$2, %rax
.L1584:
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
.L1582:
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
	je	.L1585
	movq	-8(%rbp), %rax
	addq	$56, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	jmp	.L1586
.L1585:
	movq	$1, %rax
.L1586:
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_508
.L1569:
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
	je	.L1589
	movq	-32(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L1589:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1588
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
	je	.L1592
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
.L1592:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1591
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
.L1591:
	movq	-40(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	xorq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1594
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
.L1594:
	movq	-40(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	xorq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1596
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
.L1596:
.L1588:
	movq	-40(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1599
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
.L1599:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1598
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_508
.L1598:
	movq	-40(%rbp), %rax
	movq	%rax, -56(%rbp)
.L1600:
	movq	-56(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1603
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
.L1603:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1601
	movq	-56(%rbp), %rax
	addq	$304, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1605
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_508
.L1605:
.L1602:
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
	jmp	.L1600
.L1601:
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
	je	.L1606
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
	jmp	.L1607
.L1606:
	movq	-32(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1610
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
.L1610:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1608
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
	jmp	.L1609
.L1608:
	movq	-16(%rbp), %rax
	pushq	%rax
	movq	$8, %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
.L1609:
.L1607:
	movq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_508
.L1570:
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
	jne	.L1613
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
.L1613:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1612
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_508
.L1612:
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
	jmp	.Lepi_508
.L1571:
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
	je	.L1615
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
	jne	.L1618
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
.L1618:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1617
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_508
.L1617:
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
	jmp	.Lepi_508
.L1615:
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
	je	.L1620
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
	je	.L1622
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_508
.L1622:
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
	jmp	.Lepi_508
.L1620:
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_508
.L1572:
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
	je	.L1624
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_508
.L1624:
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
	je	.L1626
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
	jmp	.Lepi_508
.L1626:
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
	je	.L1627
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
	jmp	.L1628
.L1627:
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
	je	.L1629
	jmp	.L1630
.L1629:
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
	je	.L1631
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
	jmp	.L1632
.L1631:
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_508
.L1632:
.L1630:
.L1628:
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
	jmp	.Lepi_508
.L1573:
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
	je	.L1634
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_508
.L1634:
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
	je	.L1638
	movq	-88(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	xorq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L1638:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L1637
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
	je	.L1639
	movq	-88(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L1639:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L1637:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1636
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
	jmp	.Lepi_508
.L1636:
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
	je	.L1641
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_508
.L1641:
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
	jne	.L1644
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
.L1644:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1642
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
	jmp	.L1643
.L1642:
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
	je	.L1647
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
.L1647:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1646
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
.L1646:
.L1643:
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
	je	.L1649
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_508
.L1649:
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
	je	.L1654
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
.L1654:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L1653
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
.L1653:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L1652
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
.L1652:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1650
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
	jmp	.L1651
.L1650:
	movq	-24(%rbp), %rax
	pushq	%rax
	movq	-128(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
.L1651:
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
	jmp	.Lepi_508
.L1574:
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
	jne	.L1657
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
.L1657:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1656
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_508
.L1656:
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
	jmp	.Lepi_508
.L1575:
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
	jne	.L1661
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
.L1661:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L1660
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
.L1660:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1659
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_508
.L1659:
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
	je	.L1662
	movq	-144(%rbp), %rax
	jmp	.L1663
.L1662:
	movq	-152(%rbp), %rax
.L1663:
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
	jmp	.Lepi_508
.L1576:
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_508
.L1565:
.Lepi_508:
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
	je	.L1665
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_509
.L1665:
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
	jmp	.Lepi_509
.Lepi_509:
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
	leaq	.LC13(%rip), %rax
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
	leaq	.LC41(%rip), %rax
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
	je	.L1667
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
	je	.L1669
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
	leaq	.LC182(%rip), %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	diag_error
	addq	$8, %rsp
	addq	$24, %rsp
.L1669:
.L1670:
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
	je	.L1671
	movl	$0, %eax
	call	next_token
	addq	$0, %rsp
	jmp	.L1670
.L1671:
.L1667:
	leaq	.LC14(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	expect_punct
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	.LC6(%rip), %rax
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
	jmp	.Lepi_510
.Lepi_510:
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
	jne	.L1674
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
.L1674:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1673
	movq	-8(%rbp), %rax
	jmp	.Lepi_511
.L1673:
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
.L1675:
	movq	-8(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1677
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
.L1677:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1676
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
	je	.L1679
	movq	-16(%rbp), %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	block_add
	addq	$16, %rsp
.L1679:
	jmp	.L1675
.L1676:
	movq	-16(%rbp), %rax
	jmp	.Lepi_511
.Lepi_511:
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
	leaq	.LC1(%rip), %rax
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
	jne	.L1684
	leaq	.LC2(%rip), %rax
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
.L1683:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1682
	movzbl	g_in_switch_top(%rip), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	xorq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L1682:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1681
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
	leaq	.LC2(%rip), %rax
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
	je	.L1686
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
	je	.L1688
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
	leaq	.LC183(%rip), %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	diag_error
	addq	$8, %rsp
	addq	$24, %rsp
.L1688:
.L1686:
	leaq	.LC34(%rip), %rax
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
	je	.L1690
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
.L1690:
	movq	-64(%rbp), %rax
	jmp	.Lepi_512
.L1681:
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
	je	.L1692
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
	jmp	.Lepi_512
.L1692:
	leaq	.LC26(%rip), %rax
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
	je	.L1694
	movl	$0, %eax
	call	parse_block
	addq	$0, %rsp
	jmp	.Lepi_512
.L1694:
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
	je	.L1696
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
	jmp	.Lepi_512
.L1696:
	leaq	.LC28(%rip), %rax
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
	jne	.L1699
	leaq	.LC29(%rip), %rax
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
.L1699:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1698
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
	jmp	.Lepi_512
.L1698:
	leaq	.LC0(%rip), %rax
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
	je	.L1701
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
	je	.L1702
	movl	$0, %eax
	call	next_token
	addq	$0, %rsp
	jmp	.L1703
.L1702:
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
	leaq	.LC6(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	expect_punct
	addq	$8, %rsp
	addq	$8, %rsp
.L1703:
	movq	-96(%rbp), %rax
	jmp	.Lepi_512
.L1701:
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
	je	.L1705
	leaq	.LC6(%rip), %rax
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
	jmp	.Lepi_512
.L1705:
	leaq	.LC186(%rip), %rax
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
	je	.L1707
	leaq	.LC6(%rip), %rax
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
	jmp	.Lepi_512
.L1707:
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
	je	.L1709
	movl	$0, %eax
	call	eat_ident
	addq	$0, %rsp
	movq	%rax, -120(%rbp)
	leaq	.LC6(%rip), %rax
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
	jmp	.Lepi_512
.L1709:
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
	je	.L1711
	leaq	.LC13(%rip), %rax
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
	leaq	.LC14(%rip), %rax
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
	leaq	.LC4(%rip), %rax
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
	je	.L1713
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
.L1713:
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
	jmp	.Lepi_512
.L1711:
	leaq	.LC189(%rip), %rax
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
	je	.L1715
	leaq	.LC13(%rip), %rax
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
	leaq	.LC14(%rip), %rax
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
	jmp	.Lepi_512
.L1715:
	leaq	.LC3(%rip), %rax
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
	je	.L1717
	movl	$0, %eax
	call	parse_substatement
	addq	$0, %rsp
	movq	%rax, -192(%rbp)
	leaq	.LC189(%rip), %rax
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
	je	.L1719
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
	leaq	.LC190(%rip), %rax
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
	jmp	.Lepi_512
.L1719:
	leaq	.LC13(%rip), %rax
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
	leaq	.LC14(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	expect_punct
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	.LC6(%rip), %rax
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
	jmp	.Lepi_512
.L1717:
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
	je	.L1721
	movslq	g_n_ptvars(%rip), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -216(%rbp)
	leaq	.LC13(%rip), %rax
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
	je	.L1722
	leaq	-224(%rbp), %rax
	pushq	%rax
	movq	$0, %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	jmp	.L1723
.L1722:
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
	je	.L1724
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
	je	.L1727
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
	leaq	.LC6(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	expect_punct
	addq	$8, %rsp
	addq	$8, %rsp
.L1727:
	jmp	.L1725
.L1724:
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
	leaq	.LC6(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	expect_punct
	addq	$8, %rsp
	addq	$8, %rsp
.L1725:
.L1723:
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
	je	.L1728
	leaq	-232(%rbp), %rax
	pushq	%rax
	movq	$0, %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	jmp	.L1729
.L1728:
	leaq	.LC14(%rip), %rax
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
	je	.L1731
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
	leaq	.LC6(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	expect_punct
	addq	$8, %rsp
	addq	$8, %rsp
.L1731:
.L1729:
	leaq	.LC14(%rip), %rax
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
	je	.L1733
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
	leaq	.LC14(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	expect_punct
	addq	$8, %rsp
	addq	$8, %rsp
.L1733:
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
	jmp	.Lepi_512
.L1721:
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
	je	.L1735
	movslq	g_n_ptvars(%rip), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -848(%rbp)
	leaq	.LC13(%rip), %rax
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
	leaq	.LC14(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	expect_punct
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	.LC26(%rip), %rax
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
.L1736:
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
	je	.L1737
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
	je	.L1739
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
	leaq	.LC193(%rip), %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	diag_error
	addq	$8, %rsp
	addq	$24, %rsp
	jmp	.L1737
.L1739:
	leaq	.LC1(%rip), %rax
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
	jne	.L1742
	leaq	.LC2(%rip), %rax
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
.L1742:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1741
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
	leaq	.LC2(%rip), %rax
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
	je	.L1744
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
.L1744:
	leaq	.LC34(%rip), %rax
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
	je	.L1747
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
.L1747:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1746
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
	leaq	.LC183(%rip), %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	diag_error
	addq	$8, %rsp
	addq	$24, %rsp
.L1746:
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
.L1748:
	leaq	.LC1(%rip), %rax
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
	je	.L1752
	leaq	.LC2(%rip), %rax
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
.L1752:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1751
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
.L1751:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1750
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
.L1750:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1749
	movl	$0, %eax
	call	parse_stmt
	addq	$0, %rsp
	movq	%rax, -936(%rbp)
	movq	-936(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1754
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
.L1754:
	jmp	.L1748
.L1749:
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
	jmp	.L1736
.L1741:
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
	je	.L1756
	movq	-880(%rbp), %rax
	pushq	%rax
	movq	-944(%rbp), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	block_add
	addq	$16, %rsp
.L1756:
	jmp	.L1736
.L1737:
	leaq	.LC7(%rip), %rax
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
.L1757:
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
	je	.L1758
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
.L1759:
	leaq	-952(%rbp), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
	jmp	.L1757
.L1758:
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
	jmp	.Lepi_512
.L1735:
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
	je	.L1761
	movl	$0, %eax
	call	eat_ident
	addq	$0, %rsp
	movq	%rax, -976(%rbp)
	leaq	.LC34(%rip), %rax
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
	jmp	.Lepi_512
.L1761:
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
.L1762:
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
	leaq	.LC194(%rip), %rax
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
	je	.L1766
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
	jmp	.L1764
.L1766:
	leaq	.LC195(%rip), %rax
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
	je	.L1768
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
	jmp	.L1764
.L1768:
	leaq	.LC196(%rip), %rax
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
	jne	.L1772
	leaq	.LC197(%rip), %rax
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
.L1772:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L1771
	leaq	.LC198(%rip), %rax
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
.L1771:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1770
	leaq	-1584(%rbp), %rax
	pushq	%rax
	movzbl	-1584(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L1773
	leaq	.LC196(%rip), %rax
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
.L1773:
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
	jmp	.L1764
.L1770:
	jmp	.L1763
.L1764:
	jmp	.L1762
.L1763:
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
	je	.L1775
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
.L1775:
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
	je	.L1778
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
.L1778:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1777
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
	jmp	.Lepi_512
.L1777:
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
	je	.L1779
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
	je	.L1782
	movq	-1608(%rbp), %rax
	jmp	.Lepi_512
.L1782:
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
	jmp	.L1780
.L1779:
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
.L1780:
	movl	$0, %eax
	call	parse_expr
	addq	$0, %rsp
	movq	%rax, -1616(%rbp)
	leaq	.LC6(%rip), %rax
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
	jmp	.Lepi_512
.Lepi_512:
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
	leaq	.LC14(%rip), %rax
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
	je	.L1784
.L1785:
	movl	$0, %eax
	call	skip_attributes
	addq	$0, %rsp
	leaq	.LC199(%rip), %rax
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
	je	.L1789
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
	jmp	.L1786
.L1789:
	leaq	.LC76(%rip), %rax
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
	je	.L1791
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
	leaq	.LC14(%rip), %rax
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
	je	.L1793
	jmp	.L1786
.L1793:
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
.L1791:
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
	je	.L1796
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
.L1796:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1795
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
	leaq	.LC200(%rip), %rax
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
	call	diag_warn
	addq	$8, %rsp
	addq	$40, %rsp
	leaq	-624(%rbp), %rax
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
.L1795:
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
	je	.L1798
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
	leaq	.LC201(%rip), %rax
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
.L1799:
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
	je	.L1801
	leaq	.LC14(%rip), %rax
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
.L1801:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1800
	movl	$0, %eax
	call	next_token
	addq	$0, %rsp
	jmp	.L1799
.L1800:
	jmp	.L1786
.L1798:
.L1802:
	leaq	.LC33(%rip), %rax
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
	je	.L1803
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
	jmp	.L1802
.L1803:
	movq	$0, %rax
	movq	%rax, -632(%rbp)
	movq	$0, %rax
	movq	%rax, -640(%rbp)
	movq	$0, %rax
	movq	%rax, -648(%rbp)
	leaq	.LC13(%rip), %rax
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
	je	.L1805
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
	leaq	.LC33(%rip), %rax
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
	je	.L1806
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
	jmp	.L1807
.L1806:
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
.L1807:
.L1805:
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
	je	.L1809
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
.L1809:
	movq	-648(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1811
	leaq	.LC14(%rip), %rax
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
.L1811:
	movq	$0, %rax
	movq	%rax, -1224(%rbp)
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
	je	.L1812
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
	leaq	.LC195(%rip), %rax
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
	je	.L1815
	leaq	-1248(%rbp), %rax
	pushq	%rax
	leaq	.LC195(%rip), %rax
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
.L1815:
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
	je	.L1816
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
	je	.L1819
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
.L1819:
	jmp	.L1817
.L1816:
	leaq	.LC37(%rip), %rax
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
	je	.L1820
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
	je	.L1824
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
.L1824:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1823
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
.L1823:
	jmp	.L1821
.L1820:
	movzbl	-1248(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1826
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
	leaq	.LC204(%rip), %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	diag_error
	addq	$8, %rsp
	addq	$24, %rsp
.L1826:
.L1821:
.L1817:
	leaq	.LC37(%rip), %rax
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
	jmp	.L1813
.L1812:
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
	je	.L1828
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
.L1828:
.L1813:
	movq	-632(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1830
	movq	-632(%rbp), %rax
	pushq	%rax
	movq	-624(%rbp), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	ptvar_add
	addq	$16, %rsp
.L1830:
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
	je	.L1831
	movq	-632(%rbp), %rax
	jmp	.L1832
.L1831:
	leaq	.LC21(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	movl	$0, %eax
	call	strdup
	addq	$8, %rsp
.L1832:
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
	leaq	.LC41(%rip), %rax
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
	je	.L1834
	jmp	.L1787
.L1834:
	jmp	.L1786
.L1787:
	jmp	.L1785
.L1786:
.L1784:
	leaq	.LC14(%rip), %rax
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
	jmp	.Lepi_513
.Lepi_513:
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
	je	.L1837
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
.L1837:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1836
	movslq	-48(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1839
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
	leaq	.LC205(%rip), %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	diag_error
	addq	$8, %rsp
	addq	$24, %rsp
.L1839:
	movl	$0, %eax
	call	next_token
	addq	$0, %rsp
	movq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_514
.L1836:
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
.L1840:
	leaq	.LC33(%rip), %rax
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
	je	.L1841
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
	jmp	.L1840
.L1841:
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
	je	.L1844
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
.L1844:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1843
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
	leaq	.LC13(%rip), %rax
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
	je	.L1846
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
	je	.L1848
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
	leaq	.LC179(%rip), %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	diag_error
	addq	$8, %rsp
	addq	$24, %rsp
.L1848:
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
	je	.L1849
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
	jmp	.L1850
.L1849:
	leaq	.LC26(%rip), %rax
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
	je	.L1851
	movq	-1224(%rbp), %rax
	addq	$61, %rax
	movzbl	(%rax), %edx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1854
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
	leaq	.LC206(%rip), %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	diag_error
	addq	$8, %rsp
	addq	$24, %rsp
.L1854:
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
.L1855:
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
	je	.L1856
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
	je	.L1859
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
.L1859:
.L1857:
	leaq	-1240(%rbp), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
	jmp	.L1855
.L1856:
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
	jmp	.L1852
.L1851:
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
	leaq	.LC207(%rip), %rax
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
	jmp	.Lepi_514
.L1852:
.L1850:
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
	jmp	.Lepi_514
.L1846:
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
.L1843:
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
.L1860:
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
	je	.L1864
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
	leaq	.LC208(%rip), %rax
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
	jmp	.Lepi_514
.L1864:
	leaq	-1296(%rbp), %rax
	addq	$24, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1866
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
	leaq	.LC26(%rip), %rax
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
	je	.L1867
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
.L1869:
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
	je	.L1870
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
	je	.L1873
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
.L1873:
.L1871:
	leaq	-1312(%rbp), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
	jmp	.L1869
.L1870:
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
	jmp	.L1868
.L1867:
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
.L1868:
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
	je	.L1876
	leaq	.LC41(%rip), %rax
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
.L1876:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1875
	jmp	.L1862
.L1875:
	jmp	.L1861
.L1866:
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
	jne	.L1877
	leaq	-1368(%rbp), %rax
	addq	$24, %rax
	movzbl	(%rax), %edx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L1877:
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
	je	.L1880
	leaq	.LC41(%rip), %rax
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
.L1880:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1879
	jmp	.L1862
.L1879:
	jmp	.L1861
.L1862:
	jmp	.L1860
.L1861:
	leaq	.LC6(%rip), %rax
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
	jmp	.Lepi_514
.Lepi_514:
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
	je	.L1882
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
	jmp	.Lepi_515
.L1882:
	leaq	.LC28(%rip), %rax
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
	jne	.L1885
	leaq	.LC29(%rip), %rax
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
.L1885:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1884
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
	jmp	.Lepi_515
.L1884:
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
.L1886:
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
	leaq	.LC194(%rip), %rax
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
	je	.L1890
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
	jmp	.L1888
.L1890:
	leaq	.LC195(%rip), %rax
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
	je	.L1892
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
	jmp	.L1888
.L1892:
	leaq	.LC196(%rip), %rax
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
	je	.L1894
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
	jmp	.L1888
.L1894:
	leaq	.LC198(%rip), %rax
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
	jne	.L1901
	leaq	.LC209(%rip), %rax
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
.L1901:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L1900
	leaq	.LC210(%rip), %rax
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
.L1900:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L1899
	leaq	.LC211(%rip), %rax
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
.L1899:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L1898
	leaq	.LC212(%rip), %rax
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
.L1898:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L1897
	leaq	.LC213(%rip), %rax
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
.L1897:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1896
	movl	$0, %eax
	call	next_token
	addq	$0, %rsp
	jmp	.L1888
.L1896:
	jmp	.L1887
.L1888:
	jmp	.L1886
.L1887:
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
	je	.L1903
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
	je	.L1905
	movl	$0, %eax
	call	next_token
	addq	$0, %rsp
	movq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_515
.L1905:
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
	leaq	.LC214(%rip), %rax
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
	jmp	.Lepi_515
.L1903:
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
	jmp	.Lepi_515
.Lepi_515:
	leave
	ret
	.size	parse_top_level, .-parse_top_level
	.text
	.globl	parse_set_std
	.type	parse_set_std, @function
parse_set_std:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$16, %rsp
	movq	%rdi, %rax
	movq	%rax, -8(%rbp)
	leaq	g_std_c23(%rip), %rax
	pushq	%rax
	movzbl	-8(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, %rdx
	popq	%rax
	movb	%dl, (%rax)
	movq	%rdx, %rax
.Lepi_516:
	leave
	ret
	.size	parse_set_std, .-parse_set_std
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
	leaq	g_lex_c23(%rip), %rax
	pushq	%rax
	movzbl	g_std_c23(%rip), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, %rdx
	popq	%rax
	movb	%dl, (%rax)
	movq	%rdx, %rax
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
.L1906:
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
	je	.L1907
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
	je	.L1909
.L1910:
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
	je	.L1912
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
.L1912:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1911
	leaq	.LC26(%rip), %rax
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
	je	.L1914
	movq	$1, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -32(%rbp)
.L1915:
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
	je	.L1917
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
.L1917:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1916
	leaq	.LC26(%rip), %rax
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
	je	.L1918
	leaq	-32(%rbp), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
	jmp	.L1919
.L1918:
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
	je	.L1921
	leaq	-32(%rbp), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	subq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
.L1921:
.L1919:
	movslq	-32(%rbp), %rax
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
	je	.L1923
	movl	$0, %eax
	call	next_token
	addq	$0, %rsp
	jmp	.L1916
.L1923:
	movl	$0, %eax
	call	next_token
	addq	$0, %rsp
	jmp	.L1915
.L1916:
	jmp	.L1910
.L1914:
	movl	$0, %eax
	call	next_token
	addq	$0, %rsp
	jmp	.L1910
.L1911:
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
	je	.L1925
	movl	$0, %eax
	call	next_token
	addq	$0, %rsp
.L1925:
.L1909:
	jmp	.L1906
.L1907:
	movq	-24(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1927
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
.L1927:
	leaq	g_program(%rip), %rax
	jmp	.Lepi_517
.Lepi_517:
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
	jmp	.Lepi_518
.Lepi_518:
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
	jmp	.Lepi_519
.Lepi_519:
	leave
	ret
	.size	field_align_public, .-field_align_public
	.section .note.GNU-stack,"",@progbits
	.section .rodata
.LC0:
	.byte	114,101,116,117,114,110
	.byte	0
	.section .rodata
.LC1:
	.byte	99,97,115,101
	.byte	0
	.section .rodata
.LC2:
	.byte	100,101,102,97,117,108,116
	.byte	0
	.section .rodata
.LC3:
	.byte	100,111
	.byte	0
	.section .rodata
.LC4:
	.byte	101,108,115,101
	.byte	0
	.section .rodata
.LC5:
	.byte	95,66,105,116,73,110,116,32,119,105,100,116,104,32,109,117
	.byte	115,116,32,98,101,32,98,101,116,119,101,101,110,32,37,100
	.byte	32,97,110,100,32,37,100
	.byte	0
	.section .rodata
.LC6:
	.byte	59
	.byte	0
	.section .rodata
.LC7:
	.byte	125
	.byte	0
	.section .rodata
.LC8:
	.byte	101,120,112,101,99,116,101,100,32,39,37,115,39,44,32,103
	.byte	111,116,32,39,37,46,42,115,39
	.byte	0
	.section .rodata
.LC9:
	.byte	101,120,112,101,99,116,101,100,32,105,100,101,110,116,105,102
	.byte	105,101,114,44,32,103,111,116,32,39,37,46,42,115,39
	.byte	0
	.section .rodata
.LC10:
	.byte	105,100,101,110,116,105,102,105,101,114,32,116,111,111,32,108
	.byte	111,110,103
	.byte	0
	.section .rodata
.LC11:
	.byte	97,108,105,103,110,97,115
	.byte	0
	.section .rodata
.LC12:
	.byte	95,65,108,105,103,110,97,115
	.byte	0
	.section .rodata
.LC13:
	.byte	40
	.byte	0
	.section .rodata
.LC14:
	.byte	41
	.byte	0
	.section .rodata
.LC15:
	.byte	39,97,108,105,103,110,97,115,39,32,114,101,113,117,105,114
	.byte	101,115,32,97,32,99,111,109,112,108,101,116,101,32,111,98
	.byte	106,101,99,116,32,116,121,112,101
	.byte	0
	.section .rodata
.LC16:
	.byte	39,97,108,105,103,110,97,115,39,32,114,101,113,117,105,114
	.byte	101,115,32,97,110,32,105,110,116,101,103,101,114,32,99,111
	.byte	110,115,116,97,110,116,32,101,120,112,114,101,115,115,105,111
	.byte	110
	.byte	0
	.section .rodata
.LC17:
	.byte	117,110,115,117,112,112,111,114,116,101,100,32,97,108,105,103
	.byte	110,109,101,110,116,32,40,101,120,112,101,99,116,101,100,32
	.byte	122,101,114,111,32,111,114,32,97,32,112,111,119,101,114,32
	.byte	111,102,32,116,119,111,32,117,112,32,116,111,32,52,48,57
	.byte	54,41
	.byte	0
	.section .rodata
.LC18:
	.byte	95,65,116,111,109,105,99
	.byte	0
	.section .rodata
.LC19:
	.byte	105,110,118,97,108,105,100,32,117,110,105,118,101,114,115,97
	.byte	108,32,99,104,97,114,97,99,116,101,114,32,110,97,109,101
	.byte	32,105,110,32,115,116,114,105,110,103
	.byte	0
	.section .rodata
.LC20:
	.byte	101,115,99,97,112,101,32,100,111,101,115,32,110,111,116,32
	.byte	102,105,116,32,105,110,32,97,32,85,84,70,45,49,54,32
	.byte	99,111,100,101,32,117,110,105,116
	.byte	0
	.section .rodata
.LC21:
	.byte	0
	.section .rodata
.LC22:
	.byte	105,110,118,97,108,105,100,32,111,114,32,111,117,116,45,111
	.byte	102,45,114,97,110,103,101,32,98,105,116,45,112,114,101,99
	.byte	105,115,101,32,105,110,116,101,103,101,114,32,108,105,116,101
	.byte	114,97,108
	.byte	0
	.section .rodata
.LC23:
	.byte	105,110,118,97,108,105,100,32,111,114,32,111,117,116,45,111
	.byte	102,45,114,97,110,103,101,32,105,110,116,101,103,101,114,32
	.byte	108,105,116,101,114,97,108
	.byte	0
	.section .rodata
.LC24:
	.byte	100,101,99,105,109,97,108,32,105,110,116,101,103,101,114,32
	.byte	108,105,116,101,114,97,108,32,105,115,32,116,111,111,32,108
	.byte	97,114,103,101,32,102,111,114,32,97,32,115,105,103,110,101
	.byte	100,32,116,121,112,101
	.byte	0
	.section .rodata
.LC25:
	.byte	105,110,118,97,108,105,100,32,102,108,111,97,116,105,110,103
	.byte	32,108,105,116,101,114,97,108
	.byte	0
	.section .rodata
.LC26:
	.byte	123
	.byte	0
	.section .rodata
.LC27:
	.byte	117,110,101,120,112,101,99,116,101,100,32,101,110,100,32,111
	.byte	102,32,102,105,108,101,32,105,110,32,115,116,114,117,99,116
	.byte	32,100,101,102,105,110,105,116,105,111,110
	.byte	0
	.section .rodata
.LC28:
	.byte	95,83,116,97,116,105,99,95,97,115,115,101,114,116
	.byte	0
	.section .rodata
.LC29:
	.byte	115,116,97,116,105,99,95,97,115,115,101,114,116
	.byte	0
	.section .rodata
.LC30:
	.byte	115,116,97,116,105,99,32,97,115,115,101,114,116,105,111,110
	.byte	32,105,115,32,110,111,116,32,97,110,32,105,110,116,101,103
	.byte	101,114,32,99,111,110,115,116,97,110,116,32,101,120,112,114
	.byte	101,115,115,105,111,110
	.byte	0
	.section .rodata
.LC31:
	.byte	115,116,97,116,105,99,32,97,115,115,101,114,116,105,111,110
	.byte	32,102,97,105,108,101,100
	.byte	0
	.section .rodata
.LC32:
	.byte	101,120,112,101,99,116,101,100,32,102,105,101,108,100,32,116
	.byte	121,112,101,32,105,110,32,115,116,114,117,99,116
	.byte	0
	.section .rodata
.LC33:
	.byte	42
	.byte	0
	.section .rodata
.LC34:
	.byte	58
	.byte	0
	.section .rodata
.LC35:
	.byte	101,120,112,101,99,116,101,100,32,102,105,101,108,100,32,110
	.byte	97,109,101
	.byte	0
	.section .rodata
.LC36:
	.byte	91
	.byte	0
	.section .rodata
.LC37:
	.byte	93
	.byte	0
	.section .rodata
.LC38:
	.byte	97,114,114,97,121,32,115,105,122,101,32,109,117,115,116,32
	.byte	98,101,32,97,32,112,111,115,105,116,105,118,101,32,99,111
	.byte	110,115,116,97,110,116
	.byte	0
	.section .rodata
.LC39:
	.byte	97,108,105,103,110,109,101,110,116,32,111,110,32,97,32,98
	.byte	105,116,45,102,105,101,108,100
	.byte	0
	.section .rodata
.LC40:
	.byte	97,108,105,103,110,109,101,110,116,32,105,115,32,119,101,97
	.byte	107,101,114,32,116,104,97,110,32,116,104,101,32,109,101,109
	.byte	98,101,114,32,116,121,112,101,32,114,101,113,117,105,114,101
	.byte	115
	.byte	0
	.section .rodata
.LC41:
	.byte	44
	.byte	0
	.section .rodata
.LC42:
	.byte	97,110,111,110,36,37,100
	.byte	0
	.section .rodata
.LC43:
	.byte	37,115
	.byte	0
	.section .rodata
.LC44:
	.byte	95,95,97,116,116,114,105,98,117,116,101,95,95
	.byte	0
	.section .rodata
.LC45:
	.byte	95,95,97,116,116,114,105,98,117,116,101
	.byte	0
	.section .rodata
.LC46:
	.byte	95,95,97,115,109,95,95
	.byte	0
	.section .rodata
.LC47:
	.byte	95,95,97,115,109
	.byte	0
	.section .rodata
.LC48:
	.byte	95,95,100,101,99,108,115,112,101,99
	.byte	0
	.section .rodata
.LC49:
	.byte	101,120,112,101,99,116,101,100,32,115,116,114,117,99,116,47
	.byte	117,110,105,111,110,32,110,97,109,101,44,32,103,111,116,32
	.byte	39,37,46,42,115,39
	.byte	0
	.section .rodata
.LC50:
	.byte	101,110,117,109,32,117,110,100,101,114,108,121,105,110,103,32
	.byte	116,121,112,101,32,109,117,115,116,32,98,101,32,97,110,32
	.byte	105,110,116,101,103,101,114,32,116,121,112,101
	.byte	0
	.section .rodata
.LC51:
	.byte	101,120,112,101,99,116,101,100,32,101,110,117,109,32,110,97
	.byte	109,101,32,111,114,32,98,111,100,121
	.byte	0
	.section .rodata
.LC52:
	.byte	101,120,112,101,99,116,101,100,32,101,110,117,109,101,114,97
	.byte	116,111,114,32,110,97,109,101
	.byte	0
	.section .rodata
.LC53:
	.byte	61
	.byte	0
	.section .rodata
.LC54:
	.byte	101,110,117,109,101,114,97,116,111,114,32,118,97,108,117,101
	.byte	32,109,117,115,116,32,98,101,32,97,110,32,105,110,116,101
	.byte	103,101,114,32,99,111,110,115,116,97,110,116,32,101,120,112
	.byte	114,101,115,115,105,111,110
	.byte	0
	.section .rodata
.LC55:
	.byte	101,110,117,109,101,114,97,116,111,114,32,118,97,108,117,101
	.byte	32,105,115,32,111,117,116,32,111,102,32,114,97,110,103,101
	.byte	32,102,111,114,32,105,116,115,32,117,110,100,101,114,108,121
	.byte	105,110,103,32,116,121,112,101
	.byte	0
	.section .rodata
.LC56:
	.byte	105,109,112,108,105,99,105,116,32,101,110,117,109,101,114,97
	.byte	116,111,114,32,118,97,108,117,101,32,101,120,99,101,101,100
	.byte	115,32,115,117,112,112,111,114,116,101,100,32,105,110,116,101
	.byte	103,101,114,32,114,97,110,103,101
	.byte	0
	.section .rodata
.LC57:
	.byte	110,111,32,115,117,112,112,111,114,116,101,100,32,105,110,116
	.byte	101,103,101,114,32,116,121,112,101,32,114,101,112,114,101,115
	.byte	101,110,116,115,32,97,108,108,32,101,110,117,109,101,114,97
	.byte	116,111,114,115
	.byte	0
	.section .rodata
.LC58:
	.byte	97,110,111,110,101,110,117,109,36,37,100
	.byte	0
	.section .rodata
.LC59:
	.byte	118,97,114,105,97,98,108,121,32,109,111,100,105,102,105,101
	.byte	100,32,116,121,112,101,100,101,102,32,114,101,113,117,105,114
	.byte	101,115,32,98,108,111,99,107,32,115,99,111,112,101
	.byte	0
	.section .rodata
.LC60:
	.byte	101,120,112,101,99,116,101,100,32,116,121,112,101,32,105,110
	.byte	32,116,121,112,101,100,101,102
	.byte	0
	.section .rodata
.LC61:
	.byte	101,120,112,101,99,116,101,100,32,116,121,112,101,100,101,102
	.byte	32,110,97,109,101,44,32,103,111,116,32,39,37,46,42,115
	.byte	39
	.byte	0
	.section .rodata
.LC62:
	.byte	99,111,110,115,116
	.byte	0
	.section .rodata
.LC63:
	.byte	95,95,99,111,110,115,116
	.byte	0
	.section .rodata
.LC64:
	.byte	95,95,99,111,110,115,116,95,95
	.byte	0
	.section .rodata
.LC65:
	.byte	118,111,108,97,116,105,108,101
	.byte	0
	.section .rodata
.LC66:
	.byte	95,95,118,111,108,97,116,105,108,101
	.byte	0
	.section .rodata
.LC67:
	.byte	95,95,118,111,108,97,116,105,108,101,95,95
	.byte	0
	.section .rodata
.LC68:
	.byte	114,101,115,116,114,105,99,116
	.byte	0
	.section .rodata
.LC69:
	.byte	95,95,114,101,115,116,114,105,99,116
	.byte	0
	.section .rodata
.LC70:
	.byte	95,95,114,101,115,116,114,105,99,116,95,95
	.byte	0
	.section .rodata
.LC71:
	.byte	97,117,116,111
	.byte	0
	.section .rodata
.LC72:
	.byte	39,97,117,116,111,39,32,116,121,112,101,32,100,101,100,117
	.byte	99,116,105,111,110,32,105,115,32,111,110,108,121,32,97,118
	.byte	97,105,108,97,98,108,101,32,119,105,116,104,32,45,115,116
	.byte	100,61,99,50,51
	.byte	0
	.section .rodata
.LC73:
	.byte	115,116,114,117,99,116
	.byte	0
	.section .rodata
.LC74:
	.byte	117,110,105,111,110
	.byte	0
	.section .rodata
.LC75:
	.byte	101,110,117,109
	.byte	0
	.section .rodata
.LC76:
	.byte	118,111,105,100
	.byte	0
	.section .rodata
.LC77:
	.byte	117,110,115,105,103,110,101,100
	.byte	0
	.section .rodata
.LC78:
	.byte	115,105,103,110,101,100
	.byte	0
	.section .rodata
.LC79:
	.byte	95,95,115,105,103,110,101,100,95,95
	.byte	0
	.section .rodata
.LC80:
	.byte	95,95,115,105,103,110,101,100
	.byte	0
	.section .rodata
.LC81:
	.byte	108,111,110,103
	.byte	0
	.section .rodata
.LC82:
	.byte	100,111,117,98,108,101
	.byte	0
	.section .rodata
.LC83:
	.byte	105,110,116
	.byte	0
	.section .rodata
.LC84:
	.byte	116,111,111,32,109,97,110,121,32,39,108,111,110,103,39,115
	.byte	0
	.section .rodata
.LC85:
	.byte	115,104,111,114,116
	.byte	0
	.section .rodata
.LC86:
	.byte	99,104,97,114
	.byte	0
	.section .rodata
.LC87:
	.byte	99,104,97,114,56,95,116
	.byte	0
	.section .rodata
.LC88:
	.byte	95,66,105,116,73,110,116
	.byte	0
	.section .rodata
.LC89:
	.byte	39,95,66,105,116,73,110,116,39,32,105,115,32,111,110,108
	.byte	121,32,97,118,97,105,108,97,98,108,101,32,119,105,116,104
	.byte	32,45,115,116,100,61,99,50,51
	.byte	0
	.section .rodata
.LC90:
	.byte	95,66,105,116,73,110,116,32,119,105,100,116,104,32,109,117
	.byte	115,116,32,98,101,32,97,110,32,105,110,116,101,103,101,114
	.byte	32,99,111,110,115,116,97,110,116,32,101,120,112,114,101,115
	.byte	115,105,111,110
	.byte	0
	.section .rodata
.LC91:
	.byte	95,70,108,111,97,116,49,54
	.byte	0
	.section .rodata
.LC92:
	.byte	95,70,108,111,97,116,51,50
	.byte	0
	.section .rodata
.LC93:
	.byte	95,70,108,111,97,116,54,52
	.byte	0
	.section .rodata
.LC94:
	.byte	102,108,111,97,116
	.byte	0
	.section .rodata
.LC95:
	.byte	95,67,111,109,112,108,101,120
	.byte	0
	.section .rodata
.LC96:
	.byte	95,66,111,111,108
	.byte	0
	.section .rodata
.LC97:
	.byte	98,111,111,108
	.byte	0
	.section .rodata
.LC98:
	.byte	95,73,109,97,103,105,110,97,114,121
	.byte	0
	.section .rodata
.LC99:
	.byte	116,121,112,101,111,102
	.byte	0
	.section .rodata
.LC100:
	.byte	116,121,112,101,111,102,95,117,110,113,117,97,108
	.byte	0
	.section .rodata
.LC101:
	.byte	95,95,116,121,112,101,111,102,95,95
	.byte	0
	.section .rodata
.LC102:
	.byte	95,95,116,121,112,101,111,102
	.byte	0
	.section .rodata
.LC103:
	.byte	101,120,112,101,99,116,101,100,32,39,40,39,32,97,102,116
	.byte	101,114,32,116,121,112,101,111,102
	.byte	0
	.section .rodata
.LC104:
	.byte	116,121,112,101,111,102,32,111,102,32,117,110,115,117,112,112
	.byte	111,114,116,101,100,32,101,120,112,114,101,115,115,105,111,110
	.byte	59,32,97,115,115,117,109,105,110,103,32,108,111,110,103
	.byte	0
	.section .rodata
.LC105:
	.byte	46
	.byte	0
	.section .rodata
.LC106:
	.byte	101,120,112,101,99,116,101,100,32,105,100,101,110,116,105,102
	.byte	105,101,114,32,105,110,32,100,101,99,108,97,114,97,116,111
	.byte	114,44,32,103,111,116,32,39,37,46,42,115,39
	.byte	0
	.section .rodata
.LC107:
	.byte	43,61
	.byte	0
	.section .rodata
.LC108:
	.byte	45,61
	.byte	0
	.section .rodata
.LC109:
	.byte	42,61
	.byte	0
	.section .rodata
.LC110:
	.byte	47,61
	.byte	0
	.section .rodata
.LC111:
	.byte	37,61
	.byte	0
	.section .rodata
.LC112:
	.byte	60,60,61
	.byte	0
	.section .rodata
.LC113:
	.byte	62,62,61
	.byte	0
	.section .rodata
.LC114:
	.byte	38,61
	.byte	0
	.section .rodata
.LC115:
	.byte	94,61
	.byte	0
	.section .rodata
.LC116:
	.byte	124,61
	.byte	0
	.section .rodata
.LC117:
	.byte	63
	.byte	0
	.section .rodata
.LC118:
	.byte	124,124
	.byte	0
	.section .rodata
.LC119:
	.byte	38,38
	.byte	0
	.section .rodata
.LC120:
	.byte	124
	.byte	0
	.section .rodata
.LC121:
	.byte	94
	.byte	0
	.section .rodata
.LC122:
	.byte	38
	.byte	0
	.section .rodata
.LC123:
	.byte	61,61
	.byte	0
	.section .rodata
.LC124:
	.byte	33,61
	.byte	0
	.section .rodata
.LC125:
	.byte	60
	.byte	0
	.section .rodata
.LC126:
	.byte	60,61
	.byte	0
	.section .rodata
.LC127:
	.byte	62
	.byte	0
	.section .rodata
.LC128:
	.byte	62,61
	.byte	0
	.section .rodata
.LC129:
	.byte	60,60
	.byte	0
	.section .rodata
.LC130:
	.byte	62,62
	.byte	0
	.section .rodata
.LC131:
	.byte	43
	.byte	0
	.section .rodata
.LC132:
	.byte	45
	.byte	0
	.section .rodata
.LC133:
	.byte	47
	.byte	0
	.section .rodata
.LC134:
	.byte	37
	.byte	0
	.section .rodata
.LC135:
	.byte	39,97,108,105,103,110,111,102,39,32,114,101,113,117,105,114
	.byte	101,115,32,97,32,99,111,109,112,108,101,116,101,32,111,98
	.byte	106,101,99,116,32,116,121,112,101
	.byte	0
	.section .rodata
.LC136:
	.byte	115,105,122,101,111,102
	.byte	0
	.section .rodata
.LC137:
	.byte	97,108,105,103,110,111,102
	.byte	0
	.section .rodata
.LC138:
	.byte	95,65,108,105,103,110,111,102
	.byte	0
	.section .rodata
.LC139:
	.byte	95,95,114,101,97,108,95,95
	.byte	0
	.section .rodata
.LC140:
	.byte	95,95,105,109,97,103,95,95
	.byte	0
	.section .rodata
.LC141:
	.byte	43,43
	.byte	0
	.section .rodata
.LC142:
	.byte	45,45
	.byte	0
	.section .rodata
.LC143:
	.byte	33
	.byte	0
	.section .rodata
.LC144:
	.byte	126
	.byte	0
	.section .rodata
.LC145:
	.byte	45,62
	.byte	0
	.section .rodata
.LC146:
	.byte	95,95,102,117,110,99,95,95
	.byte	0
	.section .rodata
.LC147:
	.byte	95,95,70,85,78,67,84,73,79,78,95,95
	.byte	0
	.section .rodata
.LC148:
	.byte	105,110,118,97,108,105,100,32,99,104,97,114,97,99,116,101
	.byte	114,32,99,111,110,115,116,97,110,116
	.byte	0
	.section .rodata
.LC149:
	.byte	105,110,99,111,109,112,97,116,105,98,108,101,32,115,116,114
	.byte	105,110,103,32,108,105,116,101,114,97,108,32,112,114,101,102
	.byte	105,120,101,115
	.byte	0
	.section .rodata
.LC150:
	.byte	95,95,98,117,105,108,116,105,110,95,101,120,112,101,99,116
	.byte	0
	.section .rodata
.LC151:
	.byte	95,95,98,117,105,108,116,105,110,95,99,111,110,115,116,97
	.byte	110,116,95,112
	.byte	0
	.section .rodata
.LC152:
	.byte	95,95,98,117,105,108,116,105,110,95,116,121,112,101,115,95
	.byte	99,111,109,112,97,116,105,98,108,101,95,112
	.byte	0
	.section .rodata
.LC153:
	.byte	95,95,98,117,105,108,116,105,110,95,117,110,114,101,97,99
	.byte	104,97,98,108,101
	.byte	0
	.section .rodata
.LC154:
	.byte	95,95,99,99,50,51,95,97,116,111,109,105,99,95,105,115
	.byte	95,108,111,99,107,95,102,114,101,101
	.byte	0
	.section .rodata
.LC155:
	.byte	95,95,99,99,50,51,95,97,116,111,109,105,99,95,116,104
	.byte	114,101,97,100,95,102,101,110,99,101
	.byte	0
	.section .rodata
.LC156:
	.byte	95,95,99,99,50,51,95,97,116,111,109,105,99,95,115,105
	.byte	103,110,97,108,95,102,101,110,99,101
	.byte	0
	.section .rodata
.LC157:
	.byte	95,95,97,116,111,109,105,99,95,102,101,116,99,104,95,97
	.byte	100,100
	.byte	0
	.section .rodata
.LC158:
	.byte	95,95,98,117,105,108,116,105,110,95,97,116,111,109,105,99
	.byte	95,102,101,116,99,104,95,97,100,100
	.byte	0
	.section .rodata
.LC159:
	.byte	95,95,97,116,111,109,105,99,95,102,101,116,99,104,95,115
	.byte	117,98
	.byte	0
	.section .rodata
.LC160:
	.byte	95,95,98,117,105,108,116,105,110,95,97,116,111,109,105,99
	.byte	95,102,101,116,99,104,95,115,117,98
	.byte	0
	.section .rodata
.LC161:
	.byte	95,95,99,99,50,51,95,97,116,111,109,105,99,95,102,101
	.byte	116,99,104,95,97,110,100
	.byte	0
	.section .rodata
.LC162:
	.byte	95,95,99,99,50,51,95,97,116,111,109,105,99,95,102,101
	.byte	116,99,104,95,111,114
	.byte	0
	.section .rodata
.LC163:
	.byte	95,95,99,99,50,51,95,97,116,111,109,105,99,95,102,101
	.byte	116,99,104,95,120,111,114
	.byte	0
	.section .rodata
.LC164:
	.byte	95,95,99,99,50,51,95,97,116,111,109,105,99,95,99,111
	.byte	109,112,97,114,101,95,101,120,99,104,97,110,103,101
	.byte	0
	.section .rodata
.LC165:
	.byte	95,95,99,99,50,51,95,97,116,111,109,105,99,95,101,120
	.byte	99,104,97,110,103,101
	.byte	0
	.section .rodata
.LC166:
	.byte	95,95,98,117,105,108,116,105,110,95,118,97,95,115,116,97
	.byte	114,116
	.byte	0
	.section .rodata
.LC167:
	.byte	95,95,98,117,105,108,116,105,110,95,118,97,95,97,114,103
	.byte	0
	.section .rodata
.LC168:
	.byte	95,95,98,117,105,108,116,105,110,95,111,102,102,115,101,116
	.byte	111,102
	.byte	0
	.section .rodata
.LC169:
	.byte	111,102,102,115,101,116,111,102
	.byte	0
	.section .rodata
.LC170:
	.byte	111,102,102,115,101,116,111,102,32,111,102,32,105,110,99,111
	.byte	109,112,108,101,116,101,32,116,121,112,101,32,39,37,115,39
	.byte	0
	.section .rodata
.LC171:
	.byte	110,111,32,109,101,109,98,101,114,32,110,97,109,101,100,32
	.byte	39,37,115,39,32,105,110,32,111,102,102,115,101,116,111,102
	.byte	0
	.section .rodata
.LC172:
	.byte	116,114,117,101
	.byte	0
	.section .rodata
.LC173:
	.byte	102,97,108,115,101
	.byte	0
	.section .rodata
.LC174:
	.byte	110,117,108,108,112,116,114
	.byte	0
	.section .rodata
.LC175:
	.byte	95,71,101,110,101,114,105,99
	.byte	0
	.section .rodata
.LC176:
	.byte	116,121,112,101,100,101,102,32,110,97,109,101,32,39,37,115
	.byte	39,32,99,97,110,110,111,116,32,98,101,32,117,115,101,100
	.byte	32,97,115,32,97,110,32,101,120,112,114,101,115,115,105,111
	.byte	110
	.byte	0
	.section .rodata
.LC177:
	.byte	101,120,112,101,99,116,101,100,32,101,120,112,114,101,115,115
	.byte	105,111,110,44,32,103,111,116,32,39,37,46,42,115,39
	.byte	0
	.section .rodata
.LC178:
	.byte	117,110,101,120,112,101,99,116,101,100,32,101,110,100,32,111
	.byte	102,32,102,105,108,101,32,105,110,32,98,108,111,99,107
	.byte	0
	.section .rodata
.LC179:
	.byte	97,108,105,103,110,109,101,110,116,32,111,110,32,97,32,102
	.byte	117,110,99,116,105,111,110
	.byte	0
	.section .rodata
.LC180:
	.byte	98,108,111,99,107,45,115,99,111,112,101,32,102,117,110,99
	.byte	116,105,111,110,32,100,101,99,108,97,114,97,116,105,111,110
	.byte	32,99,97,110,110,111,116,32,98,101,32,115,116,97,116,105
	.byte	99
	.byte	0
	.section .rodata
.LC181:
	.byte	95,95,115,116,95,37,100,95,37,115
	.byte	0
	.section .rodata
.LC182:
	.byte	101,120,112,101,99,116,101,100,32,97,32,115,116,114,105,110
	.byte	103,32,108,105,116,101,114,97,108,32,105,110,32,115,116,97
	.byte	116,105,99,32,97,115,115,101,114,116,105,111,110
	.byte	0
	.section .rodata
.LC183:
	.byte	99,97,115,101,32,108,97,98,101,108,32,105,115,32,110,111
	.byte	116,32,97,110,32,105,110,116,101,103,101,114,32,99,111,110
	.byte	115,116,97,110,116,32,101,120,112,114,101,115,115,105,111,110
	.byte	0
	.section .rodata
.LC184:
	.byte	116,121,112,101,100,101,102
	.byte	0
	.section .rodata
.LC185:
	.byte	98,114,101,97,107
	.byte	0
	.section .rodata
.LC186:
	.byte	99,111,110,116,105,110,117,101
	.byte	0
	.section .rodata
.LC187:
	.byte	103,111,116,111
	.byte	0
	.section .rodata
.LC188:
	.byte	105,102
	.byte	0
	.section .rodata
.LC189:
	.byte	119,104,105,108,101
	.byte	0
	.section .rodata
.LC190:
	.byte	101,120,112,101,99,116,101,100,32,39,119,104,105,108,101,39
	.byte	32,105,110,32,100,111,45,119,104,105,108,101
	.byte	0
	.section .rodata
.LC191:
	.byte	102,111,114
	.byte	0
	.section .rodata
.LC192:
	.byte	115,119,105,116,99,104
	.byte	0
	.section .rodata
.LC193:
	.byte	117,110,101,120,112,101,99,116,101,100,32,101,110,100,32,111
	.byte	102,32,102,105,108,101,32,105,110,32,115,119,105,116,99,104
	.byte	0
	.section .rodata
.LC194:
	.byte	99,111,110,115,116,101,120,112,114
	.byte	0
	.section .rodata
.LC195:
	.byte	115,116,97,116,105,99
	.byte	0
	.section .rodata
.LC196:
	.byte	101,120,116,101,114,110
	.byte	0
	.section .rodata
.LC197:
	.byte	114,101,103,105,115,116,101,114
	.byte	0
	.section .rodata
.LC198:
	.byte	95,84,104,114,101,97,100,95,108,111,99,97,108
	.byte	0
	.section .rodata
.LC199:
	.byte	46,46,46
	.byte	0
	.section .rodata
.LC200:
	.byte	116,121,112,101,32,100,101,102,97,117,108,116,115,32,116,111
	.byte	32,39,105,110,116,39,32,105,110,32,100,101,99,108,97,114
	.byte	97,116,105,111,110,32,111,102,32,39,37,46,42,115,39
	.byte	0
	.section .rodata
.LC201:
	.byte	101,120,112,101,99,116,101,100,32,112,97,114,97,109,101,116
	.byte	101,114,32,116,121,112,101,44,32,103,111,116,32,39,37,46
	.byte	42,115,39
	.byte	0
	.section .rodata
.LC202:
	.byte	115,116,97,116,105,99,32,97,114,114,97,121,32,112,97,114
	.byte	97,109,101,116,101,114,32,114,101,113,117,105,114,101,115,32
	.byte	97,110,32,101,120,112,114,101,115,115,105,111,110,32,98,111
	.byte	117,110,100
	.byte	0
	.section .rodata
.LC203:
	.byte	97,114,114,97,121,32,112,97,114,97,109,101,116,101,114,32
	.byte	98,111,117,110,100,32,109,117,115,116,32,98,101,32,112,111
	.byte	115,105,116,105,118,101
	.byte	0
	.section .rodata
.LC204:
	.byte	115,116,97,116,105,99,32,97,114,114,97,121,32,112,97,114
	.byte	97,109,101,116,101,114,32,114,101,113,117,105,114,101,115,32
	.byte	97,32,98,111,117,110,100
	.byte	0
	.section .rodata
.LC205:
	.byte	97,108,105,103,110,109,101,110,116,32,114,101,113,117,105,114
	.byte	101,115,32,97,110,32,111,98,106,101,99,116,32,100,101,99
	.byte	108,97,114,97,116,105,111,110
	.byte	0
	.section .rodata
.LC206:
	.byte	97,114,114,97,121,32,98,111,117,110,100,32,39,42,39,32
	.byte	114,101,113,117,105,114,101,115,32,102,117,110,99,116,105,111
	.byte	110,32,112,114,111,116,111,116,121,112,101,32,115,99,111,112
	.byte	101
	.byte	0
	.section .rodata
.LC207:
	.byte	101,120,112,101,99,116,101,100,32,39,123,39,32,111,114,32
	.byte	39,59,39,32,97,102,116,101,114,32,102,117,110,99,116,105
	.byte	111,110,32,115,105,103,110,97,116,117,114,101
	.byte	0
	.section .rodata
.LC208:
	.byte	101,120,112,101,99,116,101,100,32,118,97,114,105,97,98,108
	.byte	101,32,110,97,109,101,32,105,110,32,103,108,111,98,97,108
	.byte	32,100,101,99,108,97,114,97,116,105,111,110
	.byte	0
	.section .rodata
.LC209:
	.byte	105,110,108,105,110,101
	.byte	0
	.section .rodata
.LC210:
	.byte	95,78,111,114,101,116,117,114,110
	.byte	0
	.section .rodata
.LC211:
	.byte	95,95,105,110,108,105,110,101
	.byte	0
	.section .rodata
.LC212:
	.byte	95,95,105,110,108,105,110,101,95,95
	.byte	0
	.section .rodata
.LC213:
	.byte	95,95,102,111,114,99,101,105,110,108,105,110,101
	.byte	0
	.section .rodata
.LC214:
	.byte	101,120,112,101,99,116,101,100,32,100,101,99,108,97,114,97
	.byte	116,105,111,110,44,32,103,111,116,32,39,37,46,42,115,39
	.byte	0
