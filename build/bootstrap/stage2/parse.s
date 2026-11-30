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
.Lepi_243:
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
.Lepi_244:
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
.Lepi_248:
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
	jmp	.Lepi_249
.Lepi_249:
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
	jmp	.Lepi_250
.Lepi_250:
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
	jmp	.Lepi_251
.Lepi_251:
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
	jmp	.Lepi_252
.L42:
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	type_ptr
	addq	$8, %rsp
	addq	$8, %rsp
	jmp	.Lepi_252
.Lepi_252:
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
	jmp	.Lepi_253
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
.Lepi_253:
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
	jmp	.Lepi_254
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
	jmp	.Lepi_254
.Lepi_254:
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
	jmp	.Lepi_255
.Lepi_255:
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
	jmp	.Lepi_256
.Lepi_256:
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
.Lepi_257:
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
	jmp	.Lepi_258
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
	jmp	.Lepi_258
.Lepi_258:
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
	jmp	.Lepi_259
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
	jmp	.Lepi_259
.Lepi_259:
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
.Lepi_260:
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
	jmp	.Lepi_261
.Lepi_261:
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
	jmp	.Lepi_262
.Lepi_262:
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
	jmp	.Lepi_263
.L72:
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_263
.Lepi_263:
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
	jmp	.Lepi_264
.L74:
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_264
.Lepi_264:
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
	jmp	.Lepi_265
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
	jmp	.Lepi_265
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
	jmp	.Lepi_265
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
	jmp	.Lepi_265
.Lepi_265:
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
.Lepi_266:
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
	jmp	.Lepi_267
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
	jmp	.Lepi_267
.Lepi_267:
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
	jmp	.Lepi_268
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
	jmp	.Lepi_268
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
	jmp	.Lepi_268
.Lepi_268:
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
	jmp	.Lepi_269
.Lepi_269:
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
	jmp	.Lepi_270
.Lepi_270:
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
	jmp	.Lepi_271
.Lepi_271:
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
	jmp	.Lepi_272
.Lepi_272:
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
	jmp	.Lepi_273
.Lepi_273:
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
	jmp	.Lepi_274
.Lepi_274:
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
	jmp	.Lepi_275
.Lepi_275:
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
	jmp	.Lepi_276
.Lepi_276:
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
	jmp	.Lepi_277
.Lepi_277:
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
	jmp	.Lepi_278
.Lepi_278:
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
	jmp	.Lepi_279
.Lepi_279:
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
	jmp	.Lepi_280
.Lepi_280:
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
	jmp	.Lepi_281
.Lepi_281:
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
	jmp	.Lepi_282
.Lepi_282:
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
	jmp	.Lepi_295
.Lepi_295:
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
.Lepi_326:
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
	jmp	.Lepi_327
.Lepi_327:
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
	jmp	.Lepi_331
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
	jmp	.Lepi_331
.Lepi_331:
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
	jmp	.Lepi_332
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
	jmp	.Lepi_332
.Lepi_332:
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
	jmp	.Lepi_333
.Lepi_333:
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
	jmp	.Lepi_334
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
	jmp	.Lepi_334
.Lepi_334:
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
	jmp	.Lepi_335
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
	jmp	.Lepi_335
.Lepi_335:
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
	je	.L247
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
	jne	.L248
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
.L246:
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
	je	.L253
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
	jne	.L254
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
.L252:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L251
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
.L251:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L250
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
.L250:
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
	je	.L257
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
	jne	.L258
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
	jmp	.L256
.L255:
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
	je	.L261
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
	jne	.L262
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
	leaq	-40(%rbp), %rax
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
	movzbl	-48(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	xorq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L267
	movzbl	-56(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L267:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L266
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
.L266:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L265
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
	jne	.L268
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
	leaq	-40(%rbp), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	subq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
.L264:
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
.L269:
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
	je	.L270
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
	je	.L274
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
.L274:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L273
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
.L273:
.L271:
	leaq	-88(%rbp), %rax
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
	jne	.L277
	movzbl	-64(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L277:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L275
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
	jmp	.L276
.L275:
	movq	-72(%rbp), %rax
	pushq	%rax
	leaq	-96(%rbp), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	strtod
	addq	$16, %rsp
.L276:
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
	je	.L279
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
.L279:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L278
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
	jne	.L280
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
.L280:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L278:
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
	jne	.L284
	movq	-96(%rbp), %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L284:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L283
	movzbl	-112(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L286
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
.L286:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L285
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
.L285:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L283:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L282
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
.L282:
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
	jmp	.Lepi_336
.Lepi_336:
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
	je	.L287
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
.L287:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_337
.Lepi_337:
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
	je	.L289
	movq	$1, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	jmp	.Lepi_338
.L289:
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
	je	.L291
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
	jmp	.Lepi_338
.L291:
	movq	-8(%rbp), %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movabsq	$1, %rdx
	cmpq	%rdx, %rax
	je	.L293
	movabsq	$2, %rdx
	cmpq	%rdx, %rax
	je	.L294
	movabsq	$3, %rdx
	cmpq	%rdx, %rax
	je	.L295
	movabsq	$5, %rdx
	cmpq	%rdx, %rax
	je	.L296
	movabsq	$4, %rdx
	cmpq	%rdx, %rax
	je	.L297
	movabsq	$8, %rdx
	cmpq	%rdx, %rax
	je	.L298
	movabsq	$9, %rdx
	cmpq	%rdx, %rax
	je	.L299
	movabsq	$6, %rdx
	cmpq	%rdx, %rax
	je	.L300
	movabsq	$7, %rdx
	cmpq	%rdx, %rax
	je	.L301
	movabsq	$23, %rdx
	cmpq	%rdx, %rax
	je	.L302
	movabsq	$26, %rdx
	cmpq	%rdx, %rax
	je	.L303
	movabsq	$10, %rdx
	cmpq	%rdx, %rax
	je	.L304
	movabsq	$11, %rdx
	cmpq	%rdx, %rax
	je	.L305
	movabsq	$12, %rdx
	cmpq	%rdx, %rax
	je	.L306
	movabsq	$13, %rdx
	cmpq	%rdx, %rax
	je	.L307
	movabsq	$16, %rdx
	cmpq	%rdx, %rax
	je	.L308
	movabsq	$19, %rdx
	cmpq	%rdx, %rax
	je	.L309
	movabsq	$14, %rdx
	cmpq	%rdx, %rax
	je	.L310
	movabsq	$15, %rdx
	cmpq	%rdx, %rax
	je	.L311
	movabsq	$17, %rdx
	cmpq	%rdx, %rax
	je	.L312
	movabsq	$18, %rdx
	cmpq	%rdx, %rax
	je	.L313
	movabsq	$21, %rdx
	cmpq	%rdx, %rax
	je	.L314
	movabsq	$22, %rdx
	cmpq	%rdx, %rax
	je	.L315
	jmp	.L316
.L293:
	movq	$1, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	jmp	.Lepi_338
.L294:
.L295:
.L296:
.L297:
	movq	$1, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	jmp	.Lepi_338
.L298:
.L299:
	movq	$2, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	jmp	.Lepi_338
.L300:
.L301:
	movq	$4, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	jmp	.Lepi_338
.L302:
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
	je	.L317
	movq	-8(%rbp), %rax
	addq	$4, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	jmp	.L318
.L317:
	movq	$4, %rax
.L318:
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	jmp	.Lepi_338
.L303:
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
	je	.L319
	movq	-8(%rbp), %rax
	addq	$4, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	jmp	.L320
.L319:
	movq	$4, %rax
.L320:
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	jmp	.Lepi_338
.L304:
.L305:
.L306:
.L307:
.L308:
.L309:
	movq	$8, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	jmp	.Lepi_338
.L310:
	movq	$4, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	jmp	.Lepi_338
.L311:
	movq	$2, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	jmp	.Lepi_338
.L312:
	movq	$16, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	jmp	.Lepi_338
.L313:
	movq	-8(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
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
	call	field_align
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	jmp	.L322
.L321:
	movq	$8, %rax
.L322:
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	jmp	.Lepi_338
.L314:
.L315:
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
	je	.L325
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
.L325:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L324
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
.L324:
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
	je	.L328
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
.L328:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L327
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
	je	.L329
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
	jmp	.L330
.L329:
	movq	$4, %rax
.L330:
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	jmp	.Lepi_338
.L327:
	movq	$4, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	jmp	.Lepi_338
.L316:
	movq	$8, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	jmp	.Lepi_338
.L292:
.Lepi_338:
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
	je	.L332
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	jmp	.Lepi_339
.L332:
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
	je	.L334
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
	je	.L336
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	jmp	.Lepi_339
.L336:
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
	jmp	.Lepi_339
.L334:
	movq	-8(%rbp), %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movabsq	$1, %rdx
	cmpq	%rdx, %rax
	je	.L338
	movabsq	$2, %rdx
	cmpq	%rdx, %rax
	je	.L339
	movabsq	$3, %rdx
	cmpq	%rdx, %rax
	je	.L340
	movabsq	$5, %rdx
	cmpq	%rdx, %rax
	je	.L341
	movabsq	$4, %rdx
	cmpq	%rdx, %rax
	je	.L342
	movabsq	$8, %rdx
	cmpq	%rdx, %rax
	je	.L343
	movabsq	$9, %rdx
	cmpq	%rdx, %rax
	je	.L344
	movabsq	$6, %rdx
	cmpq	%rdx, %rax
	je	.L345
	movabsq	$7, %rdx
	cmpq	%rdx, %rax
	je	.L346
	movabsq	$23, %rdx
	cmpq	%rdx, %rax
	je	.L347
	movabsq	$26, %rdx
	cmpq	%rdx, %rax
	je	.L348
	movabsq	$10, %rdx
	cmpq	%rdx, %rax
	je	.L349
	movabsq	$11, %rdx
	cmpq	%rdx, %rax
	je	.L350
	movabsq	$12, %rdx
	cmpq	%rdx, %rax
	je	.L351
	movabsq	$13, %rdx
	cmpq	%rdx, %rax
	je	.L352
	movabsq	$14, %rdx
	cmpq	%rdx, %rax
	je	.L353
	movabsq	$15, %rdx
	cmpq	%rdx, %rax
	je	.L354
	movabsq	$16, %rdx
	cmpq	%rdx, %rax
	je	.L355
	movabsq	$17, %rdx
	cmpq	%rdx, %rax
	je	.L356
	movabsq	$18, %rdx
	cmpq	%rdx, %rax
	je	.L357
	movabsq	$19, %rdx
	cmpq	%rdx, %rax
	je	.L358
	movabsq	$21, %rdx
	cmpq	%rdx, %rax
	je	.L359
	movabsq	$22, %rdx
	cmpq	%rdx, %rax
	je	.L360
	movabsq	$24, %rdx
	cmpq	%rdx, %rax
	je	.L361
	jmp	.L362
.L338:
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	jmp	.Lepi_339
.L339:
.L340:
.L341:
.L342:
	movq	$1, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	jmp	.Lepi_339
.L343:
.L344:
	movq	$2, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	jmp	.Lepi_339
.L345:
.L346:
	movq	$4, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	jmp	.Lepi_339
.L347:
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
	je	.L363
	movq	-8(%rbp), %rax
	addq	$4, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	jmp	.L364
.L363:
	movq	$4, %rax
.L364:
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	jmp	.Lepi_339
.L348:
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
	je	.L365
	movq	-8(%rbp), %rax
	addq	$4, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	jmp	.L366
.L365:
	movq	$4, %rax
.L366:
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	jmp	.Lepi_339
.L349:
.L350:
.L351:
.L352:
	movq	$8, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	jmp	.Lepi_339
.L353:
	movq	$4, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	jmp	.Lepi_339
.L354:
	movq	$2, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	jmp	.Lepi_339
.L355:
	movq	$8, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	jmp	.Lepi_339
.L356:
	movq	$16, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	jmp	.Lepi_339
.L357:
	movq	-8(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L367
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
	jmp	.L368
.L367:
	movq	$16, %rax
.L368:
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	jmp	.Lepi_339
.L358:
	movq	$8, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	jmp	.Lepi_339
.L359:
.L360:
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
	je	.L371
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
.L371:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L370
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
.L370:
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
	je	.L374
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
.L374:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L373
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
	jmp	.Lepi_339
.L373:
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	jmp	.Lepi_339
.L361:
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	jmp	.Lepi_339
.L362:
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	jmp	.Lepi_339
.L337:
.Lepi_339:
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
	jne	.L377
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
.L377:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L376
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	jmp	.Lepi_340
.L376:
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
	je	.L379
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
	je	.L382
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
.L382:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L381
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	jmp	.Lepi_340
.L381:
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
	jmp	.Lepi_340
.L379:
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
	je	.L384
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	jmp	.Lepi_340
.L384:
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
	jmp	.Lepi_340
.Lepi_340:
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
	je	.L386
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
.L387:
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
	je	.L388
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
	je	.L391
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
.L391:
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
	je	.L393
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
.L393:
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
	je	.L395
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
.L395:
.L389:
	leaq	-32(%rbp), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
	jmp	.L387
.L388:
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
	jmp	.Lepi_341
.L386:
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
.L396:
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
	je	.L397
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
	je	.L400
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
.L400:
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
	je	.L402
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
.L402:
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
.L405:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L404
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
.L404:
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
	je	.L407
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
.L407:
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
	je	.L412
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
.L412:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L411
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
.L411:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L410
	movq	-112(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L413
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
	jne	.L414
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
.L414:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L413:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	xorq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L410:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L409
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
	je	.L415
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
	jmp	.L416
.L415:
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
.L416:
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
	jmp	.L398
.L409:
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
	je	.L418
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
	jne	.L421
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
.L421:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L420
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
.L420:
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
	jmp	.L398
.L418:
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
.L398:
	leaq	-104(%rbp), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
	jmp	.L396
.L397:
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
.Lepi_341:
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
.L422:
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
	je	.L423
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
	je	.L425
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
	jmp	.Lepi_348
.L425:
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
	jne	.L428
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
.L428:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L427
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
	je	.L429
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
	jmp	.L430
.L429:
	movq	-96(%rbp), %rax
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
.L432:
.L430:
	jmp	.L422
.L427:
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
	je	.L434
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
	jmp	.Lepi_348
.L434:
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
	je	.L436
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
	jmp	.L422
.L436:
.L437:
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
.L440:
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
	je	.L441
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
	jmp	.L440
.L441:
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
	je	.L443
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
	je	.L445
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
	je	.L447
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
	je	.L449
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
.L449:
.L447:
.L445:
	movzbl	-384(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	xorq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L451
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
.L451:
.L443:
	movzbl	-384(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	xorq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L453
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
	je	.L454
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
	jmp	.L455
.L454:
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
	je	.L457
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
	jmp	.Lepi_348
.L457:
.L455:
.L453:
.L458:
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
	je	.L459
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
	je	.L461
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
	je	.L464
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
.L464:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L462
	leaq	-976(%rbp), %rax
	pushq	%rax
	movq	-992(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	jmp	.L463
.L462:
	movq	-984(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L467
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
.L467:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L466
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
.L466:
.L463:
.L461:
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
	je	.L469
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
	jmp	.Lepi_348
.L469:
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
	jmp	.L458
.L459:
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
	je	.L471
	movslq	-104(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L473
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
.L473:
	movl	$0, %eax
	call	parse_ternary
	addq	$0, %rsp
	movq	%rax, -1016(%rbp)
	movq	-1016(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L476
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
.L476:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L475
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
.L475:
.L471:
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
	je	.L479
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
.L479:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L478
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
.L478:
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
	je	.L481
	jmp	.L439
.L481:
	jmp	.L438
.L439:
	jmp	.L437
.L438:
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
	jmp	.L422
.L423:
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
	je	.L483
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
.L483:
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
	je	.L484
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
	jmp	.L485
.L484:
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
.L485:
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
	jmp	.Lepi_348
.Lepi_348:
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
	je	.L487
	jmp	.Lepi_349
.L487:
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -8(%rbp)
.L488:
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
	je	.L489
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
	je	.L490
	leaq	-8(%rbp), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
	jmp	.L491
.L490:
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
	je	.L493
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
	je	.L495
	movl	$0, %eax
	call	next_token
	addq	$0, %rsp
	jmp	.Lepi_349
.L495:
.L493:
.L491:
	movl	$0, %eax
	call	next_token
	addq	$0, %rsp
	jmp	.L488
.L489:
.Lepi_349:
	leave
	ret
	.size	skip_balanced_parens, .-skip_balanced_parens
	.text
	.type	skip_attributes, @function
skip_attributes:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$1152, %rsp
.L496:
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
	jne	.L501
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
.L501:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L500
	movl	$0, %eax
	call	next_token
	addq	$0, %rsp
	movl	$0, %eax
	call	skip_balanced_parens
	addq	$0, %rsp
	jmp	.L498
.L500:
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
	je	.L504
	movzbl	g_std_c23(%rip), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L504:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L503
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
	je	.L506
	movl	$0, %eax
	call	next_token
	addq	$0, %rsp
	movq	$2, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -576(%rbp)
.L507:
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
	je	.L509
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
.L509:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L508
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
	je	.L510
	leaq	-576(%rbp), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
	jmp	.L511
.L510:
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
	je	.L513
	leaq	-576(%rbp), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	subq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
.L513:
.L511:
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
	je	.L515
	movl	$0, %eax
	call	next_token
	addq	$0, %rsp
	jmp	.L508
.L515:
	movl	$0, %eax
	call	next_token
	addq	$0, %rsp
	jmp	.L507
.L508:
	jmp	.L498
.L506:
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
	jmp	.L497
.L503:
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
	jne	.L518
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
.L518:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L517
	movl	$0, %eax
	call	next_token
	addq	$0, %rsp
	movl	$0, %eax
	call	skip_balanced_parens
	addq	$0, %rsp
	jmp	.L498
.L517:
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
	je	.L520
	movl	$0, %eax
	call	next_token
	addq	$0, %rsp
	movl	$0, %eax
	call	skip_balanced_parens
	addq	$0, %rsp
	jmp	.L498
.L520:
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
	je	.L523
	movzbl	g_std_c23(%rip), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L523:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L522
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
	je	.L525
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
	jmp	.Lepi_350
.L525:
	movl	$0, %eax
	call	next_token
	addq	$0, %rsp
	movq	$1, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -1152(%rbp)
.L526:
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
	je	.L527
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
	je	.L528
	leaq	-1152(%rbp), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
	jmp	.L529
.L528:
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
	je	.L531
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
	je	.L533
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
	je	.L535
	movl	$0, %eax
	call	next_token
	addq	$0, %rsp
.L535:
	jmp	.Lepi_350
.L533:
.L531:
.L529:
	movl	$0, %eax
	call	next_token
	addq	$0, %rsp
	jmp	.L526
.L527:
	jmp	.Lepi_350
.L522:
	jmp	.Lepi_350
.L498:
	jmp	.L496
.L497:
.Lepi_350:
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
	je	.L537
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
.L537:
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
	je	.L539
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_351
.L539:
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
	je	.L541
	movl	$0, %eax
	call	next_token
	addq	$0, %rsp
	movq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_351
.L541:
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
	jmp	.Lepi_351
.Lepi_351:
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
	je	.L543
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
	je	.L545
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
.L545:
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
	je	.L547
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
	je	.L549
	movl	$0, %eax
	call	skip_attributes
	addq	$0, %rsp
	movq	-24(%rbp), %rax
	jmp	.Lepi_352
.L549:
	movq	-16(%rbp), %rax
	jmp	.Lepi_352
.L547:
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
	jmp	.Lepi_352
.L543:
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
	je	.L551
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
	je	.L553
	movl	$0, %eax
	call	skip_attributes
	addq	$0, %rsp
	movq	-32(%rbp), %rax
	jmp	.Lepi_352
.L553:
	movq	-16(%rbp), %rax
	jmp	.Lepi_352
.L551:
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
	jmp	.Lepi_352
.Lepi_352:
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
	je	.L554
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
	je	.L558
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
.L558:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L557
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_354
.L557:
	jmp	.L555
.L554:
	movq	-16(%rbp), %rax
	addq	$8, %rax
	movzbl	(%rax), %edx
	movq	%rdx, %rax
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
	jmp	.Lepi_354
.L560:
.L555:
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
	jmp	.Lepi_354
.Lepi_354:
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
	je	.L563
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
	je	.L565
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
.L565:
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
.L563:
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
	je	.L567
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
	je	.L569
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
.L569:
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
.L567:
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
	je	.L571
	movzbl	-264(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	xorq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L573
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
	jmp	.Lepi_355
.L573:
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
	je	.L576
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
.L576:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L575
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
	je	.L578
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
.L578:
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
	je	.L580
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
.L580:
.L575:
	movq	-272(%rbp), %rax
	jmp	.Lepi_355
.L571:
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
	je	.L581
	leaq	-256(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	movl	$0, %eax
	call	strdup
	addq	$8, %rsp
	jmp	.L582
.L581:
	movq	$0, %rax
.L582:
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
.L583:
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
	je	.L585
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
.L585:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L584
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
	je	.L587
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
	jmp	.L584
.L587:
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
	je	.L589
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
	je	.L591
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
.L591:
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
.L589:
	movq	-280(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L594
	movzbl	-400(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L595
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
.L595:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L594:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L593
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
.L593:
	movq	-280(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	xorq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L598
	movzbl	-400(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L598:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L597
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
.L597:
	movq	-392(%rbp), %rax
	addq	$8, %rax
	movzbl	(%rax), %edx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L601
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
.L601:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L599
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
	je	.L603
	leaq	-368(%rbp), %rax
	pushq	%rax
	movq	-384(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
.L603:
	jmp	.L600
.L599:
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
	je	.L605
	leaq	-376(%rbp), %rax
	pushq	%rax
	movq	-384(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
.L605:
.L600:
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
	je	.L607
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
	je	.L608
	movq	-696(%rbp), %rax
	jmp	.L609
.L608:
	movq	-392(%rbp), %rax
.L609:
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
.L607:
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
	je	.L611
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
	je	.L612
	movq	-280(%rbp), %rax
	addq	$36, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	jmp	.L613
.L612:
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
.L613:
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
	je	.L614
	movslq	-712(%rbp), %rax
	pushq	%rax
	movq	$1, %rax
	movq	%rax, %rcx
	popq	%rax
	subq	%rcx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	jmp	.L615
.L614:
	movslq	-712(%rbp), %rax
.L615:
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
	je	.L616
	movq	$1, %rax
	jmp	.L617
.L616:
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
	je	.L618
	movq	$-1, %rax
	jmp	.L619
.L618:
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
.L619:
.L617:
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
.L611:
	movq	-280(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	xorq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L621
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
	je	.L622
	movq	-384(%rbp), %rax
	pushq	%rax
	movq	$9223372036854775807, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	jmp	.L623
.L622:
	movq	-384(%rbp), %rax
	pushq	%rax
	movq	$-1, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
.L623:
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
	je	.L626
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
.L626:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L625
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
.L625:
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
	je	.L629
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
.L629:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L628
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
.L628:
.L621:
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
	je	.L631
	jmp	.L584
.L631:
	jmp	.L583
.L584:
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
	je	.L633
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
	je	.L634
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
.L634:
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
	je	.L637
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
.L637:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L636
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
.L636:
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
	je	.L639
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
	je	.L642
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
.L642:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L640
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
	jmp	.L641
.L640:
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
	jne	.L645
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
.L645:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L643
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
	jmp	.L644
.L643:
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
.L644:
.L641:
.L639:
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
	je	.L647
	movslq	-360(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -752(%rbp)
.L648:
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
	je	.L649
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
	je	.L652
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
.L652:
.L650:
	leaq	-752(%rbp), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
	jmp	.L648
.L649:
.L647:
.L633:
	leaq	-352(%rbp), %rax
	addq	$40, %rax
	pushq	%rax
	movq	-280(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L655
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
.L655:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L653
	movq	-280(%rbp), %rax
	addq	$4, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	jmp	.L654
.L653:
	movq	$4, %rax
.L654:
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
	je	.L656
	movq	-280(%rbp), %rax
	addq	$8, %rax
	movzbl	(%rax), %edx
	movq	%rdx, %rax
	jmp	.L657
.L656:
	movq	$1, %rax
.L657:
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
	je	.L660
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
.L660:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L659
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
.L659:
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
	je	.L662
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
.L662:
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
	je	.L663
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
	jmp	.L664
.L663:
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
.L664:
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
	jmp	.Lepi_355
.Lepi_355:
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
	je	.L666
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_356
.L666:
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
	je	.L668
	movl	$0, %eax
	call	next_token
	addq	$0, %rsp
	movq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_356
.L668:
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
	jmp	.Lepi_356
.Lepi_356:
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
.L669:
	movq	-48(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L673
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
.L673:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L672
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
	jne	.L674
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
.L674:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L672:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L670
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
	je	.L676
	jmp	.L671
.L676:
	movq	-8(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	xorq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L678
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
	jmp	.Lepi_358
.L678:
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
	jmp	.Lepi_358
.L671:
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
	jmp	.L669
.L670:
.Lepi_358:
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
	je	.L680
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
	jmp	.Lepi_359
.L680:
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
	je	.L682
	movl	$0, %eax
	call	next_token
	addq	$0, %rsp
	movq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_359
.L682:
.L683:
	movq	-32(%rbp), %rax
	movq	%rax, -40(%rbp)
.L686:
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
	je	.L687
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
	jmp	.L686
.L687:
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
	je	.L689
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
	je	.L691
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
	je	.L693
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
	je	.L695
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
	je	.L697
	jmp	.L685
.L697:
	jmp	.L684
.L695:
.L693:
.L691:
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
	je	.L699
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
	je	.L701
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
	je	.L703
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
.L703:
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
	je	.L705
	jmp	.L685
.L705:
	jmp	.L684
.L701:
.L699:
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
.L689:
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
	je	.L707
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
	jmp	.Lepi_359
.L707:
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
	je	.L709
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
.L709:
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
	je	.L711
	jmp	.L685
.L711:
	jmp	.L684
.L685:
	jmp	.L683
.L684:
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
	jmp	.Lepi_359
.Lepi_359:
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
.L712:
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
	jne	.L718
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
.L718:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L717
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
.L717:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L715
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
	jmp	.L716
.L715:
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
	jne	.L722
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
.L722:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L721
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
.L721:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L719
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
	jmp	.L720
.L719:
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
	jne	.L726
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
.L726:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L725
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
.L725:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L723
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
	jmp	.L724
.L723:
	movl	-8(%rbp), %eax
	movq	%rax, %rdx
	movl	%edx, %edx
	movq	%rdx, %rax
	jmp	.Lepi_361
.L724:
.L720:
.L716:
.L714:
	jmp	.L712
.L713:
.Lepi_361:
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
.L727:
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
	je	.L728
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
	je	.L730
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
	je	.L732
	movq	$0, %rax
	jmp	.Lepi_362
.L732:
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
	jmp	.Lepi_362
.L730:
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
	jmp	.L727
.L728:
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
	je	.L734
	movq	$0, %rax
	jmp	.Lepi_362
.L734:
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
	je	.L737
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
.L737:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L736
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
.L736:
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
	jmp	.Lepi_362
.Lepi_362:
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
	jne	.L740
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
	je	.L742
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
.L742:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L741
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
.L741:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L740:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L739
	movq	-8(%rbp), %rax
	jmp	.Lepi_363
.L739:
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
	je	.L744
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
.L744:
	movq	-16(%rbp), %rax
	jmp	.Lepi_363
.Lepi_363:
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
	je	.L746
	movzbl	g_std_c23(%rip), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	xorq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L748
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
.L748:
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
	je	.L750
	movq	-584(%rbp), %rax
	jmp	.Lepi_364
.L750:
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
	jmp	.Lepi_364
.L746:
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
	jmp	.Lepi_364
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
	jmp	.Lepi_364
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
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L756
	movl	$0, %eax
	call	parse_enum_type
	addq	$0, %rsp
	jmp	.Lepi_364
.L756:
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
	je	.L758
	movzbl	-8(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	xorq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L760
	movq	$0, %rax
	jmp	.Lepi_364
.L760:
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
	jmp	.Lepi_364
.L758:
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
	jne	.L763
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
.L763:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L762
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
	je	.L765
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
.L765:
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
	je	.L767
	movq	$1, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -600(%rbp)
.L768:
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
	je	.L769
	leaq	-600(%rbp), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
	jmp	.L768
.L769:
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
	je	.L771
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
	jmp	.Lepi_364
.L771:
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
	je	.L773
	movzbl	-592(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L774
	movq	$11, %rax
	jmp	.L775
.L774:
	movq	$10, %rax
.L775:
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
	jmp	.Lepi_364
.L773:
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
	je	.L777
	movzbl	-592(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L778
	movq	$13, %rax
	jmp	.L779
.L778:
	movq	$12, %rax
.L779:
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
	jmp	.Lepi_364
.L777:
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
	leaq	.LC82(%rip), %rax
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
	jmp	.Lepi_364
.L767:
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
	je	.L781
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
	movzbl	-592(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L782
	movq	$9, %rax
	jmp	.L783
.L782:
	movq	$8, %rax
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
	jmp	.Lepi_364
.L781:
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
	jne	.L786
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
.L786:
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
	je	.L787
	movq	$4, %rax
	jmp	.L788
.L787:
	movq	$5, %rax
.L788:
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
	jmp	.Lepi_364
.L785:
	leaq	.LC86(%rip), %rax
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
	je	.L790
	movzbl	g_std_c23(%rip), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	xorq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L792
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
	leaq	.LC87(%rip), %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	diag_error
	addq	$8, %rsp
	addq	$24, %rsp
.L792:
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
	je	.L794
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
	leaq	.LC88(%rip), %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	diag_error
	addq	$8, %rsp
	addq	$24, %rsp
.L794:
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
	jmp	.Lepi_364
.L790:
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
	movzbl	-592(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L795
	movq	$7, %rax
	jmp	.L796
.L795:
	movq	$6, %rax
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
	jmp	.Lepi_364
.L762:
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
	je	.L798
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
	jmp	.Lepi_364
.L798:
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
	je	.L800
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
	je	.L802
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
	jmp	.Lepi_364
.L802:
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
	je	.L804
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
	jmp	.Lepi_364
.L804:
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
	je	.L806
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
	jmp	.Lepi_364
.L806:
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
	je	.L808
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
	jmp	.Lepi_364
.L808:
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
	jmp	.Lepi_364
.L800:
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
	je	.L810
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
	jmp	.Lepi_364
.L810:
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
	je	.L812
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
	jmp	.Lepi_364
.L812:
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
	testq	%rax, %rax
	je	.L814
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
	jmp	.Lepi_364
.L814:
	leaq	.LC90(%rip), %rax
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
	jmp	.Lepi_364
.L816:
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
	je	.L818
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
	jmp	.Lepi_364
.L818:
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
	je	.L820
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
	je	.L822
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
	jmp	.Lepi_364
.L822:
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
	jmp	.Lepi_364
.L820:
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
	je	.L824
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
	je	.L826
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
	jmp	.Lepi_364
.L826:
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
	jmp	.Lepi_364
.L824:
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
	jne	.L829
	movzbl	g_std_c23(%rip), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L830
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
.L830:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L829:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L828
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
	jmp	.Lepi_364
.L828:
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
	je	.L832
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
	jmp	.Lepi_364
.L832:
	leaq	.LC86(%rip), %rax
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
	je	.L834
	movzbl	g_std_c23(%rip), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	xorq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L836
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
	leaq	.LC87(%rip), %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	diag_error
	addq	$8, %rsp
	addq	$24, %rsp
.L836:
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
	movq	%rax, -640(%rbp)
	leaq	.LC14(%rip), %rax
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
	je	.L838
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
	leaq	.LC88(%rip), %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	diag_error
	addq	$8, %rsp
	addq	$24, %rsp
.L838:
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
	jmp	.Lepi_364
.L834:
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
	jne	.L841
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
.L841:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L840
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
	je	.L842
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
	jmp	.L843
.L842:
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
	je	.L844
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
	jmp	.L845
.L844:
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
	je	.L846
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
	jmp	.L847
.L846:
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
.L847:
.L845:
.L843:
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
	jmp	.Lepi_364
.L840:
	leaq	.LC97(%rip), %rax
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
	jne	.L852
	leaq	.LC98(%rip), %rax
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
.L852:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L851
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
.L851:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L850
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
.L850:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L849
	leaq	.LC98(%rip), %rax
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
	je	.L854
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
	leaq	.LC101(%rip), %rax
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
	jmp	.Lepi_364
.L854:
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
	je	.L857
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
.L857:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L856
	movl	$0, %eax
	call	next_token
	addq	$0, %rsp
	movzbl	-672(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L858
	movq	-1248(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	unqualified_type
	addq	$8, %rsp
	addq	$8, %rsp
	jmp	.L859
.L858:
	movq	-1248(%rbp), %rax
.L859:
	jmp	.Lepi_364
.L856:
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
	leaq	.LC14(%rip), %rax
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
	je	.L862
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
.L862:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L861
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
	je	.L864
	movzbl	-672(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L865
	movq	-1264(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	unqualified_type
	addq	$8, %rsp
	addq	$8, %rsp
	jmp	.L866
.L865:
	movq	-1264(%rbp), %rax
.L866:
	jmp	.Lepi_364
.L864:
.L861:
	movq	-1256(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L869
	movq	-1256(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L869:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L868
	movzbl	-672(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L870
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
	jmp	.L871
.L870:
	movq	-1256(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
.L871:
	jmp	.Lepi_364
.L868:
	movq	-1256(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L873
	movq	-1256(%rbp), %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movabsq	$0, %rdx
	cmpq	%rdx, %rax
	je	.L875
	movabsq	$2, %rdx
	cmpq	%rdx, %rax
	je	.L876
	movabsq	$1, %rdx
	cmpq	%rdx, %rax
	je	.L877
	movabsq	$3, %rdx
	cmpq	%rdx, %rax
	je	.L878
	movabsq	$19, %rdx
	cmpq	%rdx, %rax
	je	.L879
	jmp	.L880
.L875:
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
	jmp	.Lepi_364
.L876:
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
	jmp	.Lepi_364
.L877:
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
	jmp	.Lepi_364
.L878:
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
	jmp	.Lepi_364
.L879:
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
	jmp	.Lepi_364
.L880:
	jmp	.L874
.L874:
.L873:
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
	leaq	.LC102(%rip), %rax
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
	jmp	.Lepi_364
.L849:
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
	je	.L882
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
	je	.L884
	movl	$0, %eax
	call	next_token
	addq	$0, %rsp
	movq	-1272(%rbp), %rax
	jmp	.Lepi_364
.L884:
.L882:
	movq	$0, %rax
	jmp	.Lepi_364
.Lepi_364:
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
	jmp	.Lepi_365
.Lepi_365:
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
	je	.L886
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
.L887:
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
	je	.L889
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
.L889:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L888
	movq	$0, %rax
	movq	%rax, -32(%rbp)
	movq	$1, %rax
	negq	%rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -40(%rbp)
	leaq	.LC103(%rip), %rax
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
	je	.L890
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
	jmp	.L891
.L890:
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
	je	.L893
	movl	$0, %eax
	call	parse_ternary
	addq	$0, %rsp
	movq	%rax, -48(%rbp)
	movq	-48(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L896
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
.L896:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L895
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
.L895:
	leaq	.LC37(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	expect_punct
	addq	$8, %rsp
	addq	$8, %rsp
.L893:
.L891:
	movq	-32(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L899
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
.L899:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L898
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
.L898:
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
	je	.L901
	jmp	.L888
.L901:
	jmp	.L887
.L888:
	leaq	.LC7(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	expect_punct
	addq	$8, %rsp
	addq	$8, %rsp
	movq	-24(%rbp), %rax
	jmp	.Lepi_366
.L886:
	movl	$0, %eax
	call	parse_assignment
	addq	$0, %rsp
	jmp	.Lepi_366
.Lepi_366:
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
	jne	.L906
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
.L906:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L905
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
.L905:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L904
	movq	-16(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	xorq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L904:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L903
	jmp	.Lepi_367
.L903:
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
	je	.L907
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
.L909:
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
	je	.L910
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
	je	.L912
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
	jmp	.L913
.L912:
	movq	-24(%rbp), %rax
.L913:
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
	je	.L915
	leaq	-32(%rbp), %rax
	pushq	%rax
	movq	-48(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
.L915:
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
	je	.L918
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
.L918:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L917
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
.L917:
.L911:
	leaq	-40(%rbp), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
	jmp	.L909
.L910:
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
	je	.L919
	movq	-32(%rbp), %rax
	pushq	%rax
	movq	$1, %rax
	movq	%rax, %rcx
	popq	%rax
	addq	%rcx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	jmp	.L920
.L919:
	movq	$1, %rax
.L920:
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
	jmp	.L908
.L907:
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
	je	.L921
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
	jmp	.L922
.L921:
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
	je	.L923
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
	jmp	.L924
.L923:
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
.L924:
.L922:
.L908:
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
.Lepi_367:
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
	je	.L926
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -48(%rbp)
.L927:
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
	je	.L928
	leaq	-48(%rbp), %rax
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
.L929:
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
	je	.L930
	leaq	.LC14(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	expect_punct
	addq	$8, %rsp
	addq	$8, %rsp
	jmp	.L929
.L930:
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
	movq	-2816(%rbp), %r11
	xorl	%ecx, %ecx
.L931:
	cmpq	$32, %rcx
	jae	.L932
	movzbl	(%rsi,%rcx), %edx
	movb	%dl, (%r11,%rcx)
	incq	%rcx
	jmp	.L931
.L932:
	movq	%r11, %rax
	jmp	.Lepi_368
.L926:
	movq	-8(%rbp), %rax
	movq	%rax, -56(%rbp)
.L933:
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
	je	.L934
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
	jmp	.L933
.L934:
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
	je	.L936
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
	je	.L938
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
	je	.L941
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
.L941:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L940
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
.L940:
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
	je	.L945
	movzbl	-656(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	xorq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L945:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L944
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
.L944:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L943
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
.L943:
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
	je	.L948
	movzbl	-1232(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L948:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L947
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
.L949:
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
	je	.L950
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
	jmp	.L949
.L950:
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
.L951:
	cmpq	$32, %rcx
	jae	.L952
	movzbl	(%rsi,%rcx), %edx
	movb	%dl, (%r11,%rcx)
	incq	%rcx
	jmp	.L951
.L952:
	movq	%r11, %rax
	jmp	.Lepi_368
.L947:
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
	je	.L955
	movzbl	-648(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L956
	movzbl	-656(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L956:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L955:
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
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -1880(%rbp)
.L957:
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
	je	.L958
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
	je	.L960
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
	je	.L963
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
.L963:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L962
	leaq	-1888(%rbp), %rax
	pushq	%rax
	movq	-1904(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
.L962:
.L960:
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
	je	.L965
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
.L965:
	jmp	.L957
.L958:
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
.L966:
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
	je	.L967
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
.L968:
	leaq	-1920(%rbp), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	subq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
	jmp	.L966
.L967:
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
	je	.L970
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
.L970:
	leaq	-40(%rbp), %rax
	movq	%rax, %rsi
	movq	-2816(%rbp), %r11
	xorl	%ecx, %ecx
.L971:
	cmpq	$32, %rcx
	jae	.L972
	movzbl	(%rsi,%rcx), %edx
	movb	%dl, (%r11,%rcx)
	incq	%rcx
	jmp	.L971
.L972:
	movq	%r11, %rax
	jmp	.Lepi_368
.L954:
.L938:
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
	je	.L974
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
	je	.L976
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
	jmp	.Luser_368_1
.L976:
.L974:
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
.L936:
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
	je	.L978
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
.L979:
	cmpq	$32, %rcx
	jae	.L980
	movzbl	(%rsi,%rcx), %edx
	movb	%dl, (%r11,%rcx)
	incq	%rcx
	jmp	.L979
.L980:
	movq	%r11, %rax
	jmp	.Lepi_368
.L978:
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
	je	.L982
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
.L983:
	cmpq	$32, %rcx
	jae	.L984
	movzbl	(%rsi,%rcx), %edx
	movb	%dl, (%r11,%rcx)
	incq	%rcx
	jmp	.L983
.L984:
	movq	%r11, %rax
	jmp	.Lepi_368
.L982:
	leaq	-40(%rbp), %rax
	pushq	%rax
	movq	-56(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
.Luser_368_1:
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
.L985:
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
	je	.L989
	jmp	.L986
.L989:
	movq	$0, %rax
	movq	%rax, -2728(%rbp)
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
	je	.L990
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
	je	.L993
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
.L993:
	jmp	.L991
.L990:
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
	je	.L996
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
.L996:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L994
	leaq	-2728(%rbp), %rax
	pushq	%rax
	movq	-2744(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	jmp	.L995
.L994:
	movq	-2736(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L999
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
.L999:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L997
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
	jmp	.L998
.L997:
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
	je	.L1001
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
.L1001:
.L998:
.L995:
.L991:
	leaq	.LC37(%rip), %rax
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
	je	.L1003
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
.L1003:
.L987:
	jmp	.L985
.L986:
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
	je	.L1005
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
.L1006:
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
	je	.L1007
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
.L1008:
	leaq	-2760(%rbp), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	subq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
	jmp	.L1006
.L1007:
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
.L1009:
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
	je	.L1012
	movq	-2776(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L1012:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1010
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
	je	.L1014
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
.L1014:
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
.L1011:
	leaq	-2784(%rbp), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
	jmp	.L1009
.L1010:
.L1005:
	movzbl	g_constexpr_mode(%rip), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1016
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
.L1016:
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
	je	.L1018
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
	je	.L1022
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
.L1022:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1021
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
.L1021:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1020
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
.L1020:
.L1018:
	leaq	-40(%rbp), %rax
	movq	%rax, %rsi
	movq	-2816(%rbp), %r11
	xorl	%ecx, %ecx
.L1023:
	cmpq	$32, %rcx
	jae	.L1024
	movzbl	(%rsi,%rcx), %edx
	movb	%dl, (%r11,%rcx)
	incq	%rcx
	jmp	.L1023
.L1024:
	movq	%r11, %rax
	jmp	.Lepi_368
.Lepi_368:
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
	je	.L1026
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
	je	.L1029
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
.L1029:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1028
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
	jne	.L1041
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
.L1041:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L1040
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
.L1040:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L1039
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
.L1039:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L1038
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
.L1038:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L1037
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
.L1037:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L1036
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
.L1036:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L1035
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
.L1035:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L1034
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
.L1034:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L1033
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
.L1033:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L1032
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
.L1032:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1031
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
	je	.L1042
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
	jmp	.L1043
.L1042:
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
	je	.L1044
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
	jmp	.L1045
.L1044:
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
	je	.L1046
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
	jmp	.L1047
.L1046:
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
	je	.L1048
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
	jmp	.L1049
.L1048:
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
	je	.L1050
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
	jmp	.L1051
.L1050:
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
	je	.L1052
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
	jmp	.L1053
.L1052:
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
	je	.L1054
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
	jmp	.L1055
.L1054:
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
	je	.L1056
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
	jmp	.L1057
.L1056:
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
	je	.L1058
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
	jmp	.L1059
.L1058:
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
	je	.L1060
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
	jmp	.L1061
.L1060:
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
.L1061:
.L1059:
.L1057:
.L1055:
.L1053:
.L1051:
.L1049:
.L1047:
.L1045:
.L1043:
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
	jmp	.Lepi_385
.L1031:
.L1028:
.L1026:
	movq	-8(%rbp), %rax
	jmp	.Lepi_385
.Lepi_385:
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
	jmp	.Lepi_386
.L1063:
	movq	-8(%rbp), %rax
	jmp	.Lepi_386
.Lepi_386:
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
.L1064:
	leaq	.LC116(%rip), %rax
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
	je	.L1065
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
	jmp	.L1064
.L1065:
	movq	-8(%rbp), %rax
	jmp	.Lepi_387
.Lepi_387:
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
.L1066:
	leaq	.LC117(%rip), %rax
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
	je	.L1067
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
	jmp	.L1066
.L1067:
	movq	-8(%rbp), %rax
	jmp	.Lepi_388
.Lepi_388:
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
.L1068:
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
	je	.L1069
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
	jmp	.L1068
.L1069:
	movq	-8(%rbp), %rax
	jmp	.Lepi_389
.Lepi_389:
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
.L1070:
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
	je	.L1071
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
	jmp	.L1070
.L1071:
	movq	-8(%rbp), %rax
	jmp	.Lepi_390
.Lepi_390:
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
.L1072:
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
	je	.L1073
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
	jmp	.L1072
.L1073:
	movq	-8(%rbp), %rax
	jmp	.Lepi_391
.Lepi_391:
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
.L1074:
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
	testq	%rax, %rax
	jne	.L1079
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
	testq	%rax, %rax
	je	.L1080
	movq	$22, %rax
	jmp	.L1081
.L1080:
	movq	$23, %rax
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
.L1082:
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
	jne	.L1089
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
.L1089:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L1088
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
.L1088:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L1087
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
	je	.L1090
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
	jmp	.L1091
.L1090:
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
	je	.L1092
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
	jmp	.L1093
.L1092:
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
	je	.L1094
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
	jmp	.L1095
.L1094:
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
.L1095:
.L1093:
.L1091:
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
.L1096:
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
	jne	.L1101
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
.L1101:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1099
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
	je	.L1102
	movq	$16, %rax
	jmp	.L1103
.L1102:
	movq	$17, %rax
.L1103:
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
	jmp	.L1100
.L1099:
	jmp	.L1097
.L1100:
.L1098:
	jmp	.L1096
.L1097:
	movq	-8(%rbp), %rax
	jmp	.Lepi_394
.Lepi_394:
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
.L1104:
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
	jne	.L1109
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
.L1109:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1107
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
	je	.L1110
	movq	$11, %rax
	jmp	.L1111
.L1110:
	movq	$12, %rax
.L1111:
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
	jmp	.L1108
.L1107:
	jmp	.L1105
.L1108:
.L1106:
	jmp	.L1104
.L1105:
	movq	-8(%rbp), %rax
	jmp	.Lepi_395
.Lepi_395:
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
.L1112:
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
	jne	.L1118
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
.L1118:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L1117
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
.L1117:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1115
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
	je	.L1119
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
	jmp	.L1120
.L1119:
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
	je	.L1121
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
	jmp	.L1122
.L1121:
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
.L1122:
.L1120:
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
	jmp	.L1116
.L1115:
	jmp	.L1113
.L1116:
.L1114:
	jmp	.L1112
.L1113:
	movq	-8(%rbp), %rax
	jmp	.Lepi_396
.Lepi_396:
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
	je	.L1124
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_397
.L1124:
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
	je	.L1126
	movq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_397
.L1126:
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
	jmp	.Lepi_397
.Lepi_397:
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
.L1127:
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
	je	.L1128
	movq	$0, %rax
	movq	%rax, -128(%rbp)
	movq	$0, %rax
	movq	%rax, -136(%rbp)
	movq	-16(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1131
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
.L1131:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1129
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
	jmp	.L1130
.L1129:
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
	je	.L1133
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
	je	.L1135
	leaq	-136(%rbp), %rax
	pushq	%rax
	movq	-144(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
.L1135:
.L1133:
.L1130:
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
	je	.L1137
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
.L1137:
	jmp	.L1127
.L1128:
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
.L1138:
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
	je	.L1139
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
.L1140:
	leaq	-152(%rbp), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	subq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
	jmp	.L1138
.L1139:
	movq	-8(%rbp), %rax
	jmp	.Lepi_398
.Lepi_398:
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
.L1141:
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
	je	.L1142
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
	je	.L1144
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	-16(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
.L1144:
	jmp	.L1141
.L1142:
	movq	-16(%rbp), %rax
	jmp	.Lepi_399
.Lepi_399:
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
	je	.L1145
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
	jmp	.L1146
.L1145:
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
.L1146:
.Lepi_400:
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
	je	.L1148
	movq	$0, %rax
	jmp	.Lepi_401
.L1148:
.L1149:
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
	je	.L1150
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
	jmp	.L1149
.L1150:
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
	je	.L1152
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
	je	.L1154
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
	jmp	.Lepi_401
.L1154:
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
.L1152:
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	$0, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	parse_abstract_array_suffix
	addq	$16, %rsp
	jmp	.Lepi_401
.Lepi_401:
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
	je	.L1156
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
	je	.L1159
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
.L1159:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1158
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
	jmp	.Lepi_402
.L1158:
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
	jmp	.Lepi_402
.L1156:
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
	jmp	.Lepi_402
.Lepi_402:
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
	je	.L1162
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
.L1162:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1161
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
	jmp	.Lepi_403
.L1161:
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
	je	.L1164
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
	leaq	.LC133(%rip), %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	diag_error
	addq	$8, %rsp
	addq	$24, %rsp
.L1164:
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
	jmp	.Lepi_403
.Lepi_403:
	leave
	ret
	.size	parse_alignof, .-parse_alignof
	.text
	.type	parse_unary, @function
parse_unary:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$832, %rsp
	leaq	.LC134(%rip), %rax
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
	je	.L1166
	movl	$0, %eax
	call	parse_sizeof_expr
	addq	$0, %rsp
	jmp	.Lepi_404
.L1166:
	leaq	.LC135(%rip), %rax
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
	jne	.L1169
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
.L1169:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1168
	movl	$0, %eax
	call	parse_alignof
	addq	$0, %rsp
	jmp	.Lepi_404
.L1168:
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
	jne	.L1172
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
.L1172:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1171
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
	je	.L1173
	movq	$23, %rax
	jmp	.L1174
.L1173:
	movq	$24, %rax
.L1174:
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
	jmp	.Lepi_404
.L1171:
	leaq	.LC139(%rip), %rax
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
	jne	.L1177
	leaq	.LC140(%rip), %rax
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
	je	.L1176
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
	leaq	.LC139(%rip), %rax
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
	je	.L1178
	movq	$33, %rax
	jmp	.L1179
.L1178:
	movq	$34, %rax
.L1179:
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
	jmp	.Lepi_404
.L1176:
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
	je	.L1181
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
	jmp	.Lepi_404
.L1181:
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
	je	.L1183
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
	jmp	.Lepi_404
.L1183:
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
	testq	%rax, %rax
	je	.L1185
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
	jmp	.Lepi_404
.L1185:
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
	je	.L1187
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
	jmp	.Lepi_404
.L1187:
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
	je	.L1190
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
	xorq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L1190:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1189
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
	jmp	.Lepi_404
.L1189:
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
	je	.L1192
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
	jmp	.Lepi_404
.L1192:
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
	je	.L1194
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
	je	.L1197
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
.L1197:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1196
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
	je	.L1199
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
	jmp	.Lepi_404
.L1199:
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
	jmp	.Lepi_404
.L1196:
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
	jmp	.Lepi_404
.L1194:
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
	jmp	.Lepi_404
.Lepi_404:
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
.L1200:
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
	leaq	.LC103(%rip), %rax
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
	je	.L1204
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
	je	.L1206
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
.L1206:
	jmp	.L1202
.L1204:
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
	je	.L1208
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
	je	.L1210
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
.L1210:
	jmp	.L1202
.L1208:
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
	je	.L1214
.L1215:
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
	je	.L1219
	jmp	.L1217
.L1219:
	jmp	.L1216
.L1217:
	jmp	.L1215
.L1216:
.L1214:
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
	jmp	.L1202
.L1212:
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
	je	.L1221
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
	jmp	.L1202
.L1221:
	leaq	.LC139(%rip), %rax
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
	je	.L1223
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
	jmp	.L1202
.L1223:
	leaq	.LC140(%rip), %rax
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
	je	.L1225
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
	jmp	.L1202
.L1225:
	jmp	.L1201
.L1202:
	jmp	.L1200
.L1201:
	movq	-8(%rbp), %rax
	jmp	.Lepi_405
.Lepi_405:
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
	jne	.L1228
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
	je	.L1229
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
.L1229:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L1228:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1227
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_406
.L1227:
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
	jne	.L1232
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
.L1232:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1231
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_406
.L1231:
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
.L1233:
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
	je	.L1234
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
	je	.L1238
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
.L1238:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1237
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
	jmp	.Lepi_406
.L1237:
.L1235:
	leaq	-48(%rbp), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
	jmp	.L1233
.L1234:
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -56(%rbp)
.L1239:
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
	je	.L1240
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
	je	.L1244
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
.L1244:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1243
	jmp	.L1241
.L1243:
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
	je	.L1246
	jmp	.L1241
.L1246:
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
	je	.L1248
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
	jmp	.Lepi_406
.L1248:
.L1241:
	leaq	-56(%rbp), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
	jmp	.L1239
.L1240:
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_406
.Lepi_406:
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
	je	.L1251
	leaq	g_cur(%rip), %rax
	pushq	%rax
	leaq	.LC144(%rip), %rax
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
	jne	.L1252
	leaq	g_cur(%rip), %rax
	pushq	%rax
	leaq	.LC145(%rip), %rax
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
.L1252:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L1251:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1250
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
	je	.L1253
	movq	g_current_func_name(%rip), %rax
	jmp	.L1254
.L1253:
	leaq	.LC21(%rip), %rax
.L1254:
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
	jmp	.Lepi_407
.L1250:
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
	je	.L1256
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
	jmp	.Lepi_407
.L1256:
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
	je	.L1258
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
	je	.L1259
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
.L1259:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, -120(%rbp)
	movzbl	-120(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1261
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
	je	.L1262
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
	jmp	.L1263
.L1262:
	movq	$0, %rax
.L1263:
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
	jne	.L1266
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
.L1266:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L1265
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
.L1265:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L1264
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
.L1264:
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
	jne	.L1269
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
.L1269:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L1268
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
.L1268:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L1267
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
.L1267:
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
	jne	.L1270
	movzbl	-152(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1271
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
	jne	.L1272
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
.L1272:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L1271:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L1270:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, %rdx
	popq	%rax
	movb	%dl, (%rax)
	movq	%rdx, %rax
.L1261:
	movzbl	-120(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1274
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
.LF1275:
	.quad	0x0000000000000000
	.text
	movsd	.LF1275(%rip), %xmm0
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
	jmp	.Lepi_407
.L1274:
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
	je	.L1276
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
	jmp	.L1277
.L1276:
	movzbl	-64(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1279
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
.L1279:
.L1277:
	movq	-168(%rbp), %rax
	jmp	.Lepi_407
.L1258:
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
	je	.L1281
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
	je	.L1283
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
	leaq	.LC146(%rip), %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	diag_error
	addq	$8, %rsp
	addq	$24, %rsp
.L1283:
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
	je	.L1285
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
	je	.L1286
	movq	$7, %rax
	jmp	.L1287
.L1286:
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
	je	.L1288
	movq	$4, %rax
	jmp	.L1289
.L1288:
	movq	$9, %rax
.L1289:
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
.L1287:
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
.L1285:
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
	jmp	.Lepi_407
.L1281:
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
	je	.L1291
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
.L1292:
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
	je	.L1293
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
	je	.L1294
	movq	$0, %rax
	jmp	.L1295
.L1294:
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
	je	.L1298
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
.L1298:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1296
	movq	$56, %rax
	jmp	.L1297
.L1296:
	movq	-808(%rbp), %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
.L1297:
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
.L1295:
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
	je	.L1300
	movslq	-800(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1303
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
.L1303:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1301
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
	leaq	.LC147(%rip), %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	diag_error
	addq	$8, %rsp
	addq	$24, %rsp
	jmp	.L1302
.L1301:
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
.L1302:
.L1300:
	movl	$0, %eax
	call	next_token
	addq	$0, %rsp
	jmp	.L1292
.L1293:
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
	je	.L1306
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
.L1306:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1305
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -824(%rbp)
	movq	$0, %rax
	movq	%rax, -832(%rbp)
.L1307:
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
	je	.L1308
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
	jmp	.L1307
.L1308:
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
	je	.L1309
	movq	$9, %rax
	jmp	.L1310
.L1309:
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
	je	.L1311
	movq	$7, %rax
	jmp	.L1312
.L1311:
	movq	$6, %rax
.L1312:
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
.L1310:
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
	jmp	.Lepi_407
.L1305:
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -872(%rbp)
	movq	$0, %rax
	movq	%rax, -880(%rbp)
.L1313:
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
	je	.L1314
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
	jmp	.L1313
.L1314:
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
	je	.L1316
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
.L1316:
	movq	-904(%rbp), %rax
	jmp	.Lepi_407
.L1291:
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
	je	.L1318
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
	movq	%rax, -912(%rbp)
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
	je	.L1320
	movl	$0, %eax
	call	parse_assignment
	addq	$0, %rsp
	movq	%rax, -920(%rbp)
	movq	-920(%rbp), %rax
.L1320:
	leaq	.LC14(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	expect_punct
	addq	$8, %rsp
	addq	$8, %rsp
	movq	-912(%rbp), %rax
	jmp	.Lepi_407
.L1318:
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
	testq	%rax, %rax
	je	.L1322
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
	movq	%rax, -928(%rbp)
	leaq	.LC14(%rip), %rax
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
	je	.L1323
	movq	$1, %rax
	jmp	.L1324
.L1323:
	movq	$0, %rax
.L1324:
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
	jmp	.Lepi_407
.L1322:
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
	je	.L1326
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
	movq	%rax, -952(%rbp)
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
	movq	%rax, -960(%rbp)
	leaq	.LC14(%rip), %rax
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
	je	.L1328
	movq	-960(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L1328:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1327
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
.L1327:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, -968(%rbp)
	movzbl	-968(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1331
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
.L1331:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1330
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
	je	.L1333
	movq	-960(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L1333:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1332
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
.L1332:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, %rdx
	popq	%rax
	movb	%dl, (%rax)
	movq	%rdx, %rax
.L1330:
	movzbl	-968(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1336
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
	jne	.L1337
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
.L1337:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L1336:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1335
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
.L1335:
	movzbl	-968(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1338
	movq	$1, %rax
	jmp	.L1339
.L1338:
	movq	$0, %rax
.L1339:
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
	jmp	.Lepi_407
.L1326:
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
	je	.L1341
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
	jmp	.Lepi_407
.L1341:
	leaq	.LC152(%rip), %rax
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
	je	.L1343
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
	movq	%rax, -976(%rbp)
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
	jmp	.Lepi_407
.L1343:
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
	jne	.L1346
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
.L1346:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1345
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
	movq	%rax, -992(%rbp)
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
	jmp	.Lepi_407
.L1345:
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -1016(%rbp)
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
	jne	.L1349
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
.L1349:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1347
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
	jmp	.L1348
.L1347:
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
	jne	.L1352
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
.L1352:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1350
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
	jmp	.L1351
.L1350:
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
	je	.L1353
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
	jmp	.L1354
.L1353:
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
	testq	%rax, %rax
	je	.L1355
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
	jmp	.L1356
.L1355:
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
	je	.L1358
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
.L1358:
.L1356:
.L1354:
.L1351:
.L1348:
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
	jne	.L1362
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
.L1362:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L1361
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
.L1361:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1360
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
	movq	%rax, -1024(%rbp)
	movzbl	-1024(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L1363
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
.L1363:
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
	movq	%rax, -1056(%rbp)
	leaq	.LC41(%rip), %rax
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
	je	.L1364
	movl	$0, %eax
	call	parse_assignment
	addq	$0, %rsp
	jmp	.L1365
.L1364:
	movq	$0, %rax
.L1365:
	movq	%rax, -1064(%rbp)
	movzbl	-1024(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1367
	leaq	.LC41(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	expect_punct
	addq	$8, %rsp
	addq	$8, %rsp
.L1367:
	movl	$0, %eax
	call	parse_assignment
	addq	$0, %rsp
	movq	%rax, -1072(%rbp)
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
	jmp	.Lepi_407
.L1360:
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
	testq	%rax, %rax
	je	.L1369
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
	movq	%rax, -1088(%rbp)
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
	jmp	.Lepi_407
.L1369:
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
	je	.L1371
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
	movq	%rax, -1104(%rbp)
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
	jmp	.Lepi_407
.L1371:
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
	jne	.L1374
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
.L1374:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1373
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
	movq	%rax, -1128(%rbp)
	leaq	.LC41(%rip), %rax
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
.L1375:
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
	je	.L1379
	jmp	.L1376
.L1379:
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
	je	.L1382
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
	jne	.L1383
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
.L1383:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L1382:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1381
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
	jne	.L1386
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
.L1386:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1385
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
	leaq	.LC168(%rip), %rax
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
	jmp	.L1376
.L1385:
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
	je	.L1387
	leaq	-1144(%rbp), %rax
	pushq	%rax
	movq	-1160(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	jmp	.L1388
.L1387:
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
	movq	-1152(%rbp), %rax
	pushq	%rax
	movq	24(%rsp), %rdi
	movq	16(%rsp), %rsi
	movq	8(%rsp), %rdx
	movq	0(%rsp), %rcx
	movl	$0, %eax
	call	diag_error
	addq	$32, %rsp
	jmp	.L1376
.L1388:
.L1381:
.L1389:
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
	je	.L1390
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
	leaq	.LC37(%rip), %rax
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
	je	.L1393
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
.L1393:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1391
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
	jmp	.L1392
.L1391:
	movq	-1144(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1396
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
.L1396:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1395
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
.L1395:
.L1392:
	jmp	.L1389
.L1390:
	leaq	.LC103(%rip), %rax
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
	je	.L1398
	jmp	.L1376
.L1398:
.L1377:
	jmp	.L1375
.L1376:
	leaq	.LC14(%rip), %rax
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
	jmp	.Lepi_407
.L1373:
	leaq	.LC170(%rip), %rax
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
	jne	.L1402
	leaq	.LC171(%rip), %rax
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
.L1402:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1401
	movzbl	g_std_c23(%rip), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L1401:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1400
	leaq	.LC170(%rip), %rax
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
	je	.L1403
	movq	$1, %rax
	jmp	.L1404
.L1403:
	movq	$0, %rax
.L1404:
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
	jmp	.Lepi_407
.L1400:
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
	je	.L1407
	movzbl	g_std_c23(%rip), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L1407:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1406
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
	jmp	.Lepi_407
.L1406:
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
	testq	%rax, %rax
	je	.L1409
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
	movq	%rax, -1208(%rbp)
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
.L1410:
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
	je	.L1412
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
.L1412:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1411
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
	je	.L1413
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
	jmp	.L1414
.L1413:
	movl	$0, %eax
	call	parse_type_name
	addq	$0, %rsp
	movq	%rax, -1232(%rbp)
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
.L1414:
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
	je	.L1416
	jmp	.L1411
.L1416:
	jmp	.L1410
.L1411:
	leaq	.LC14(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	expect_punct
	addq	$8, %rsp
	addq	$8, %rsp
	movq	-1216(%rbp), %rax
	jmp	.Lepi_407
.L1409:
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
	je	.L1418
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
	je	.L1421
	movq	-1272(%rbp), %rax
	addq	$16, %rax
	movzbl	(%rax), %edx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L1421:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1420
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
	leaq	.LC174(%rip), %rax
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
.L1420:
	movl	$0, %eax
	call	next_token
	addq	$0, %rsp
	movq	-1272(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1424
	movq	-1272(%rbp), %rax
	addq	$24, %rax
	movq	(%rax), %rdx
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
	jmp	.Lepi_407
.L1423:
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
	jmp	.Lepi_407
.L1418:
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
	je	.L1426
	movl	$0, %eax
	call	next_token
	addq	$0, %rsp
	movl	$0, %eax
	call	parse_expr
	addq	$0, %rsp
	movq	%rax, -1296(%rbp)
	leaq	.LC14(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	expect_punct
	addq	$8, %rsp
	addq	$8, %rsp
	movq	-1296(%rbp), %rax
	jmp	.Lepi_407
.L1426:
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
	leaq	.LC175(%rip), %rax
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
	jmp	.Lepi_407
.Lepi_407:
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
.L1427:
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
	je	.L1428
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
	jmp	.L1427
.L1428:
	movq	-8(%rbp), %rax
	jmp	.Lepi_408
.Lepi_408:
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
	jmp	.Lepi_409
.Lepi_409:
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
	je	.L1430
	jmp	.Lepi_410
.L1430:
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
	je	.L1433
	movq	-16(%rbp), %rax
	addq	$24, %rax
	movzbl	(%rax), %edx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L1433:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1432
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -24(%rbp)
.L1434:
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
	je	.L1435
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
.L1436:
	leaq	-24(%rbp), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
	jmp	.L1434
.L1435:
	jmp	.Lepi_410
.L1432:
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
.Lepi_410:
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
	je	.L1438
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_411
.L1438:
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
	jmp	.Lepi_411
.Lepi_411:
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
.L1439:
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
	je	.L1440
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
	je	.L1442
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
	jmp	.L1440
.L1442:
	movl	$0, %eax
	call	parse_stmt
	addq	$0, %rsp
	movq	%rax, -24(%rbp)
	movq	-24(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1444
	movq	-16(%rbp), %rax
	pushq	%rax
	movq	-24(%rbp), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	block_add
	addq	$16, %rsp
.L1444:
	jmp	.L1439
.L1440:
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
	jmp	.Lepi_412
.Lepi_412:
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
	jmp	.Lepi_413
.Lepi_413:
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
.L1445:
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
	je	.L1449
	jmp	.L1446
.L1449:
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
	je	.L1452
	movslq	-48(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L1452:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1451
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
	leaq	.LC177(%rip), %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	diag_error
	addq	$8, %rsp
	addq	$24, %rsp
.L1451:
	leaq	-96(%rbp), %rax
	addq	$24, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1455
	movzbl	-32(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L1455:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1454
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
.L1454:
	movzbl	-32(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1458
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
.L1458:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1457
	leaq	-392(%rbp), %rax
	pushq	%rax
	movq	$288, %rax
	pushq	%rax
	leaq	.LC179(%rip), %rax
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
.L1457:
	movq	-56(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	xorq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1460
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
.L1460:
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
	je	.L1463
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
.L1463:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1462
	jmp	.L1447
.L1462:
	jmp	.L1446
.L1447:
	jmp	.L1445
.L1446:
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
	je	.L1465
	movq	$0, %rax
	jmp	.Lepi_414
.L1465:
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
	je	.L1467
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
	jmp	.Lepi_414
.L1467:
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
	jmp	.Lepi_414
.Lepi_414:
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
	je	.L1469
	movq	$0, %rax
	jmp	.Lepi_415
.L1469:
	movq	-8(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1471
	movq	-8(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	jmp	.Lepi_415
.L1471:
	movq	-8(%rbp), %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movabsq	$4, %rdx
	cmpq	%rdx, %rax
	je	.L1473
	movabsq	$10, %rdx
	cmpq	%rdx, %rax
	je	.L1474
	movabsq	$7, %rdx
	cmpq	%rdx, %rax
	je	.L1475
	movabsq	$11, %rdx
	cmpq	%rdx, %rax
	je	.L1476
	jmp	.L1477
.L1473:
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
	jmp	.Lepi_415
.L1474:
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
	je	.L1480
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
	jne	.L1481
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
.L1481:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L1480:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1478
	movq	-16(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	jmp	.L1479
.L1478:
	movq	$0, %rax
.L1479:
	jmp	.Lepi_415
.L1475:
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
	je	.L1483
	movq	$0, %rax
	jmp	.Lepi_415
.L1483:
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
	je	.L1486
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
.L1486:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1484
	movq	-24(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	jmp	.L1485
.L1484:
	movq	$0, %rax
.L1485:
	jmp	.Lepi_415
.L1476:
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
	jne	.L1489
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
	je	.L1490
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
.L1490:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L1489:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1488
	movq	$0, %rax
	jmp	.Lepi_415
.L1488:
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
	jne	.L1493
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
.L1493:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1492
	movq	$0, %rax
	jmp	.Lepi_415
.L1492:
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
.L1494:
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
	je	.L1495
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
	je	.L1499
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
.L1499:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1498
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
	jmp	.Lepi_415
.L1498:
.L1496:
	leaq	-48(%rbp), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
	jmp	.L1494
.L1495:
	movq	$0, %rax
	jmp	.Lepi_415
.L1477:
	movq	$0, %rax
	jmp	.Lepi_415
.L1472:
.Lepi_415:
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
	je	.L1501
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_416
.L1501:
	movq	-8(%rbp), %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movabsq	$0, %rdx
	cmpq	%rdx, %rax
	je	.L1503
	movabsq	$2, %rdx
	cmpq	%rdx, %rax
	je	.L1504
	movabsq	$5, %rdx
	cmpq	%rdx, %rax
	je	.L1505
	movabsq	$13, %rdx
	cmpq	%rdx, %rax
	je	.L1506
	movabsq	$12, %rdx
	cmpq	%rdx, %rax
	je	.L1507
	movabsq	$4, %rdx
	cmpq	%rdx, %rax
	je	.L1508
	movabsq	$7, %rdx
	cmpq	%rdx, %rax
	je	.L1509
	movabsq	$6, %rdx
	cmpq	%rdx, %rax
	je	.L1510
	movabsq	$17, %rdx
	cmpq	%rdx, %rax
	je	.L1511
	movabsq	$8, %rdx
	cmpq	%rdx, %rax
	je	.L1512
	jmp	.L1513
.L1503:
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
	je	.L1514
	movq	-8(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	jmp	.L1515
.L1514:
	movq	$6, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	movl	$0, %eax
	call	type_make
	addq	$8, %rsp
.L1515:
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
	je	.L1517
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_416
.L1517:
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
	jmp	.Lepi_416
.L1504:
.L1505:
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
	je	.L1518
	movq	-8(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	jmp	.L1519
.L1518:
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
	je	.L1520
	movq	$6, %rax
	jmp	.L1521
.L1520:
	movq	$2, %rax
.L1521:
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
.L1519:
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
	je	.L1522
	movq	-8(%rbp), %rax
	addq	$56, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	jmp	.L1523
.L1522:
	movq	$1, %rax
.L1523:
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_416
.L1506:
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
	je	.L1526
	movq	-32(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L1526:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1525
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
	je	.L1529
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
.L1529:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1528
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
.L1528:
	movq	-40(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	xorq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1531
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
.L1531:
	movq	-40(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	xorq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1533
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
.L1533:
.L1525:
	movq	-40(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1536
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
.L1536:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1535
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_416
.L1535:
	movq	-40(%rbp), %rax
	movq	%rax, -56(%rbp)
.L1537:
	movq	-56(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1540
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
.L1540:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1538
	movq	-56(%rbp), %rax
	addq	$304, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1542
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_416
.L1542:
.L1539:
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
	jmp	.L1537
.L1538:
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
	je	.L1543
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
	jmp	.L1544
.L1543:
	movq	-32(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1547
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
.L1547:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1545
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
	jmp	.L1546
.L1545:
	movq	-16(%rbp), %rax
	pushq	%rax
	movq	$8, %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
.L1546:
.L1544:
	movq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_416
.L1507:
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
	jne	.L1550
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
.L1550:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1549
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_416
.L1549:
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
	jmp	.Lepi_416
.L1508:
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
	je	.L1552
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
	jne	.L1555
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
.L1555:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1554
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_416
.L1554:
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
	jmp	.Lepi_416
.L1552:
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
	je	.L1557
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
	je	.L1559
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_416
.L1559:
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
	jmp	.Lepi_416
.L1557:
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_416
.L1509:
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
	je	.L1561
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_416
.L1561:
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
	jmp	.Lepi_416
.L1563:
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
	je	.L1564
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
	jmp	.L1565
.L1564:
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
	je	.L1566
	jmp	.L1567
.L1566:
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
	je	.L1568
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
	jmp	.L1569
.L1568:
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_416
.L1569:
.L1567:
.L1565:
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
	jmp	.Lepi_416
.L1510:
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
	je	.L1571
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_416
.L1571:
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
	je	.L1575
	movq	-88(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	xorq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L1575:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L1574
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
	je	.L1576
	movq	-88(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L1576:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L1574:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1573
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
	jmp	.Lepi_416
.L1573:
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
	je	.L1578
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_416
.L1578:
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
	jne	.L1581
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
.L1581:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1579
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
	jmp	.L1580
.L1579:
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
	je	.L1584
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
.L1584:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1583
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
.L1583:
.L1580:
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
	je	.L1586
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_416
.L1586:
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
	je	.L1591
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
.L1591:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L1590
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
.L1590:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L1589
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
.L1589:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1587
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
	jmp	.L1588
.L1587:
	movq	-24(%rbp), %rax
	pushq	%rax
	movq	-128(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
.L1588:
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
	jmp	.Lepi_416
.L1511:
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
	jne	.L1594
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
.L1594:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1593
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_416
.L1593:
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
	jmp	.Lepi_416
.L1512:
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
	jne	.L1598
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
.L1598:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L1597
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
.L1597:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1596
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_416
.L1596:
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
	je	.L1599
	movq	-144(%rbp), %rax
	jmp	.L1600
.L1599:
	movq	-152(%rbp), %rax
.L1600:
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
	jmp	.Lepi_416
.L1513:
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_416
.L1502:
.Lepi_416:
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
	je	.L1602
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_417
.L1602:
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
	jmp	.Lepi_417
.Lepi_417:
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
	je	.L1604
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
	je	.L1606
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
.L1606:
.L1607:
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
	je	.L1608
	movl	$0, %eax
	call	next_token
	addq	$0, %rsp
	jmp	.L1607
.L1608:
.L1604:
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
	jmp	.Lepi_418
.Lepi_418:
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
	jne	.L1611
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
.L1611:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1610
	movq	-8(%rbp), %rax
	jmp	.Lepi_419
.L1610:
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
.L1612:
	movq	-8(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1614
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
.L1614:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1613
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
	je	.L1616
	movq	-16(%rbp), %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	block_add
	addq	$16, %rsp
.L1616:
	jmp	.L1612
.L1613:
	movq	-16(%rbp), %rax
	jmp	.Lepi_419
.Lepi_419:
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
	jne	.L1621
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
.L1621:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1620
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
.L1620:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1619
	movzbl	g_in_switch_top(%rip), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	xorq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L1619:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1618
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
	je	.L1623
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
	je	.L1625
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
	leaq	.LC181(%rip), %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	diag_error
	addq	$8, %rsp
	addq	$24, %rsp
.L1625:
.L1623:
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
	je	.L1627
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
.L1627:
	movq	-64(%rbp), %rax
	jmp	.Lepi_420
.L1618:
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
	je	.L1629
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
	jmp	.Lepi_420
.L1629:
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
	je	.L1631
	movl	$0, %eax
	call	parse_block
	addq	$0, %rsp
	jmp	.Lepi_420
.L1631:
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
	je	.L1633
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
	jmp	.Lepi_420
.L1633:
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
	jne	.L1636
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
.L1636:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1635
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
	jmp	.Lepi_420
.L1635:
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
	je	.L1638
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
	je	.L1639
	movl	$0, %eax
	call	next_token
	addq	$0, %rsp
	jmp	.L1640
.L1639:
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
.L1640:
	movq	-96(%rbp), %rax
	jmp	.Lepi_420
.L1638:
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
	je	.L1642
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
	jmp	.Lepi_420
.L1642:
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
	je	.L1644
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
	jmp	.Lepi_420
.L1644:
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
	je	.L1646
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
	jmp	.Lepi_420
.L1646:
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
	je	.L1648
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
	je	.L1650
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
.L1650:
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
	jmp	.Lepi_420
.L1648:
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
	je	.L1652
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
	jmp	.Lepi_420
.L1652:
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
	je	.L1654
	movl	$0, %eax
	call	parse_substatement
	addq	$0, %rsp
	movq	%rax, -192(%rbp)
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
	xorq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1656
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
	leaq	.LC188(%rip), %rax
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
	jmp	.Lepi_420
.L1656:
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
	jmp	.Lepi_420
.L1654:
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
	je	.L1658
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
	je	.L1659
	leaq	-224(%rbp), %rax
	pushq	%rax
	movq	$0, %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	jmp	.L1660
.L1659:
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
	je	.L1661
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
	je	.L1664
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
.L1664:
	jmp	.L1662
.L1661:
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
.L1662:
.L1660:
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
	je	.L1665
	leaq	-232(%rbp), %rax
	pushq	%rax
	movq	$0, %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	jmp	.L1666
.L1665:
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
	je	.L1668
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
.L1668:
.L1666:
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
	je	.L1670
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
.L1670:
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
	jmp	.Lepi_420
.L1658:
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
	je	.L1672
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
.L1673:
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
	je	.L1674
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
	je	.L1676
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
	leaq	.LC191(%rip), %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	diag_error
	addq	$8, %rsp
	addq	$24, %rsp
	jmp	.L1674
.L1676:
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
	jne	.L1679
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
.L1679:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1678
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
	je	.L1681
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
.L1681:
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
	je	.L1684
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
.L1684:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1683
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
	leaq	.LC181(%rip), %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	diag_error
	addq	$8, %rsp
	addq	$24, %rsp
.L1683:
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
.L1685:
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
	je	.L1689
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
.L1689:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1688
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
.L1688:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1687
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
.L1687:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1686
	movl	$0, %eax
	call	parse_stmt
	addq	$0, %rsp
	movq	%rax, -936(%rbp)
	movq	-936(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1691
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
.L1691:
	jmp	.L1685
.L1686:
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
	jmp	.L1673
.L1678:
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
	je	.L1693
	movq	-880(%rbp), %rax
	pushq	%rax
	movq	-944(%rbp), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	block_add
	addq	$16, %rsp
.L1693:
	jmp	.L1673
.L1674:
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
.L1694:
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
	je	.L1695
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
.L1696:
	leaq	-952(%rbp), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
	jmp	.L1694
.L1695:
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
	jmp	.Lepi_420
.L1672:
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
	je	.L1698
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
	jmp	.Lepi_420
.L1698:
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
.L1699:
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
	je	.L1703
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
	jmp	.L1701
.L1703:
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
	testq	%rax, %rax
	je	.L1705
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
	jmp	.L1701
.L1705:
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
	jne	.L1709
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
.L1709:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L1708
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
.L1708:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1707
	leaq	-1584(%rbp), %rax
	pushq	%rax
	movzbl	-1584(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L1710
	leaq	.LC194(%rip), %rax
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
.L1710:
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
	jmp	.L1701
.L1707:
	jmp	.L1700
.L1701:
	jmp	.L1699
.L1700:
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
	je	.L1712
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
.L1712:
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
	je	.L1715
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
.L1715:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1714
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
	jmp	.Lepi_420
.L1714:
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
	je	.L1716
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
	je	.L1719
	movq	-1608(%rbp), %rax
	jmp	.Lepi_420
.L1719:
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
	jmp	.L1717
.L1716:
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
.L1717:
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
	jmp	.Lepi_420
.Lepi_420:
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
	je	.L1721
.L1722:
	movl	$0, %eax
	call	skip_attributes
	addq	$0, %rsp
	leaq	.LC197(%rip), %rax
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
	je	.L1726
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
	jmp	.L1723
.L1726:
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
	je	.L1728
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
	je	.L1730
	jmp	.L1723
.L1730:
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
.L1728:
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
	je	.L1732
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
	leaq	.LC198(%rip), %rax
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
.L1733:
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
	je	.L1735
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
.L1735:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1734
	movl	$0, %eax
	call	next_token
	addq	$0, %rsp
	jmp	.L1733
.L1734:
	jmp	.L1723
.L1732:
.L1736:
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
	je	.L1737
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
	jmp	.L1736
.L1737:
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
	je	.L1739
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
	je	.L1740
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
	jmp	.L1741
.L1740:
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
.L1741:
.L1739:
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
	je	.L1743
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
.L1743:
	movq	-648(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1745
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
.L1745:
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
	je	.L1746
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
	leaq	.LC193(%rip), %rax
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
	je	.L1749
	leaq	-1248(%rbp), %rax
	pushq	%rax
	leaq	.LC193(%rip), %rax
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
.L1749:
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
	je	.L1750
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
	je	.L1753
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
.L1753:
	jmp	.L1751
.L1750:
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
	je	.L1754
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
	je	.L1758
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
.L1758:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1757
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
.L1757:
	jmp	.L1755
.L1754:
	movzbl	-1248(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1760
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
.L1760:
.L1755:
.L1751:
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
	jmp	.L1747
.L1746:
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
	je	.L1762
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
.L1762:
.L1747:
	movq	-632(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1764
	movq	-632(%rbp), %rax
	pushq	%rax
	movq	-624(%rbp), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	ptvar_add
	addq	$16, %rsp
.L1764:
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
	je	.L1765
	movq	-632(%rbp), %rax
	jmp	.L1766
.L1765:
	leaq	.LC21(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	movl	$0, %eax
	call	strdup
	addq	$8, %rsp
.L1766:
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
	je	.L1768
	jmp	.L1724
.L1768:
	jmp	.L1723
.L1724:
	jmp	.L1722
.L1723:
.L1721:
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
	jmp	.Lepi_421
.Lepi_421:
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
	je	.L1771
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
.L1771:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1770
	movslq	-48(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1773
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
.L1773:
	movl	$0, %eax
	call	next_token
	addq	$0, %rsp
	movq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_422
.L1770:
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
.L1774:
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
	je	.L1775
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
	jmp	.L1774
.L1775:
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
	je	.L1778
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
.L1778:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1777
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
	je	.L1780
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
	je	.L1782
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
	leaq	.LC177(%rip), %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	diag_error
	addq	$8, %rsp
	addq	$24, %rsp
.L1782:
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
	je	.L1783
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
	jmp	.L1784
.L1783:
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
	je	.L1785
	movq	-1224(%rbp), %rax
	addq	$61, %rax
	movzbl	(%rax), %edx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1788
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
.L1788:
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
.L1789:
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
	je	.L1790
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
	je	.L1793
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
.L1793:
.L1791:
	leaq	-1240(%rbp), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
	jmp	.L1789
.L1790:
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
	jmp	.L1786
.L1785:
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
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_422
.L1786:
.L1784:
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
	jmp	.Lepi_422
.L1780:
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
.L1777:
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
.L1794:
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
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_422
.L1798:
	leaq	-1296(%rbp), %rax
	addq	$24, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1800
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
	je	.L1801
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
.L1803:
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
	je	.L1804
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
	je	.L1807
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
.L1807:
.L1805:
	leaq	-1312(%rbp), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
	jmp	.L1803
.L1804:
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
	jmp	.L1802
.L1801:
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
.L1802:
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
	je	.L1810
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
.L1810:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1809
	jmp	.L1796
.L1809:
	jmp	.L1795
.L1800:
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
	jne	.L1811
	leaq	-1368(%rbp), %rax
	addq	$24, %rax
	movzbl	(%rax), %edx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L1811:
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
	je	.L1814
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
.L1814:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1813
	jmp	.L1796
.L1813:
	jmp	.L1795
.L1796:
	jmp	.L1794
.L1795:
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
	jmp	.Lepi_422
.Lepi_422:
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
	je	.L1816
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
	jmp	.Lepi_423
.L1816:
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
	jne	.L1819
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
.L1819:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1818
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
	jmp	.Lepi_423
.L1818:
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
.L1820:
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
	je	.L1824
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
	jmp	.L1822
.L1824:
	leaq	.LC193(%rip), %rax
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
	je	.L1826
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
	jmp	.L1822
.L1826:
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
	je	.L1828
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
	jmp	.L1822
.L1828:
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
	jne	.L1835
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
.L1835:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L1834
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
.L1834:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L1833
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
.L1833:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L1832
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
.L1832:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L1831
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
.L1831:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1830
	movl	$0, %eax
	call	next_token
	addq	$0, %rsp
	jmp	.L1822
.L1830:
	jmp	.L1821
.L1822:
	jmp	.L1820
.L1821:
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
	testq	%rax, %rax
	je	.L1839
	movl	$0, %eax
	call	next_token
	addq	$0, %rsp
	movq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_423
.L1839:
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
	leaq	.LC211(%rip), %rax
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
	jmp	.Lepi_423
.L1837:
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
	jmp	.Lepi_423
.Lepi_423:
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
.Lepi_424:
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
.L1840:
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
	je	.L1841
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
	je	.L1843
.L1844:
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
	je	.L1846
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
.L1846:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1845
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
	je	.L1848
	movq	$1, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -32(%rbp)
.L1849:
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
	je	.L1851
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
.L1851:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1850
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
	je	.L1852
	leaq	-32(%rbp), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
	jmp	.L1853
.L1852:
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
	je	.L1855
	leaq	-32(%rbp), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	subq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
.L1855:
.L1853:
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
	je	.L1857
	movl	$0, %eax
	call	next_token
	addq	$0, %rsp
	jmp	.L1850
.L1857:
	movl	$0, %eax
	call	next_token
	addq	$0, %rsp
	jmp	.L1849
.L1850:
	jmp	.L1844
.L1848:
	movl	$0, %eax
	call	next_token
	addq	$0, %rsp
	jmp	.L1844
.L1845:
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
	je	.L1859
	movl	$0, %eax
	call	next_token
	addq	$0, %rsp
.L1859:
.L1843:
	jmp	.L1840
.L1841:
	movq	-24(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1861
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
.L1861:
	leaq	g_program(%rip), %rax
	jmp	.Lepi_425
.Lepi_425:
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
	jmp	.Lepi_426
.Lepi_426:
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
	jmp	.Lepi_427
.Lepi_427:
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
	.byte	108,111,110,103
	.byte	0
	.section .rodata
.LC80:
	.byte	100,111,117,98,108,101
	.byte	0
	.section .rodata
.LC81:
	.byte	105,110,116
	.byte	0
	.section .rodata
.LC82:
	.byte	116,111,111,32,109,97,110,121,32,39,108,111,110,103,39,115
	.byte	0
	.section .rodata
.LC83:
	.byte	115,104,111,114,116
	.byte	0
	.section .rodata
.LC84:
	.byte	99,104,97,114
	.byte	0
	.section .rodata
.LC85:
	.byte	99,104,97,114,56,95,116
	.byte	0
	.section .rodata
.LC86:
	.byte	95,66,105,116,73,110,116
	.byte	0
	.section .rodata
.LC87:
	.byte	39,95,66,105,116,73,110,116,39,32,105,115,32,111,110,108
	.byte	121,32,97,118,97,105,108,97,98,108,101,32,119,105,116,104
	.byte	32,45,115,116,100,61,99,50,51
	.byte	0
	.section .rodata
.LC88:
	.byte	95,66,105,116,73,110,116,32,119,105,100,116,104,32,109,117
	.byte	115,116,32,98,101,32,97,110,32,105,110,116,101,103,101,114
	.byte	32,99,111,110,115,116,97,110,116,32,101,120,112,114,101,115
	.byte	115,105,111,110
	.byte	0
	.section .rodata
.LC89:
	.byte	95,70,108,111,97,116,49,54
	.byte	0
	.section .rodata
.LC90:
	.byte	95,70,108,111,97,116,51,50
	.byte	0
	.section .rodata
.LC91:
	.byte	95,70,108,111,97,116,54,52
	.byte	0
	.section .rodata
.LC92:
	.byte	102,108,111,97,116
	.byte	0
	.section .rodata
.LC93:
	.byte	95,67,111,109,112,108,101,120
	.byte	0
	.section .rodata
.LC94:
	.byte	95,66,111,111,108
	.byte	0
	.section .rodata
.LC95:
	.byte	98,111,111,108
	.byte	0
	.section .rodata
.LC96:
	.byte	95,73,109,97,103,105,110,97,114,121
	.byte	0
	.section .rodata
.LC97:
	.byte	116,121,112,101,111,102
	.byte	0
	.section .rodata
.LC98:
	.byte	116,121,112,101,111,102,95,117,110,113,117,97,108
	.byte	0
	.section .rodata
.LC99:
	.byte	95,95,116,121,112,101,111,102,95,95
	.byte	0
	.section .rodata
.LC100:
	.byte	95,95,116,121,112,101,111,102
	.byte	0
	.section .rodata
.LC101:
	.byte	101,120,112,101,99,116,101,100,32,39,40,39,32,97,102,116
	.byte	101,114,32,116,121,112,101,111,102
	.byte	0
	.section .rodata
.LC102:
	.byte	116,121,112,101,111,102,32,111,102,32,117,110,115,117,112,112
	.byte	111,114,116,101,100,32,101,120,112,114,101,115,115,105,111,110
	.byte	59,32,97,115,115,117,109,105,110,103,32,108,111,110,103
	.byte	0
	.section .rodata
.LC103:
	.byte	46
	.byte	0
	.section .rodata
.LC104:
	.byte	101,120,112,101,99,116,101,100,32,105,100,101,110,116,105,102
	.byte	105,101,114,32,105,110,32,100,101,99,108,97,114,97,116,111
	.byte	114,44,32,103,111,116,32,39,37,46,42,115,39
	.byte	0
	.section .rodata
.LC105:
	.byte	43,61
	.byte	0
	.section .rodata
.LC106:
	.byte	45,61
	.byte	0
	.section .rodata
.LC107:
	.byte	42,61
	.byte	0
	.section .rodata
.LC108:
	.byte	47,61
	.byte	0
	.section .rodata
.LC109:
	.byte	37,61
	.byte	0
	.section .rodata
.LC110:
	.byte	60,60,61
	.byte	0
	.section .rodata
.LC111:
	.byte	62,62,61
	.byte	0
	.section .rodata
.LC112:
	.byte	38,61
	.byte	0
	.section .rodata
.LC113:
	.byte	94,61
	.byte	0
	.section .rodata
.LC114:
	.byte	124,61
	.byte	0
	.section .rodata
.LC115:
	.byte	63
	.byte	0
	.section .rodata
.LC116:
	.byte	124,124
	.byte	0
	.section .rodata
.LC117:
	.byte	38,38
	.byte	0
	.section .rodata
.LC118:
	.byte	124
	.byte	0
	.section .rodata
.LC119:
	.byte	94
	.byte	0
	.section .rodata
.LC120:
	.byte	38
	.byte	0
	.section .rodata
.LC121:
	.byte	61,61
	.byte	0
	.section .rodata
.LC122:
	.byte	33,61
	.byte	0
	.section .rodata
.LC123:
	.byte	60
	.byte	0
	.section .rodata
.LC124:
	.byte	60,61
	.byte	0
	.section .rodata
.LC125:
	.byte	62
	.byte	0
	.section .rodata
.LC126:
	.byte	62,61
	.byte	0
	.section .rodata
.LC127:
	.byte	60,60
	.byte	0
	.section .rodata
.LC128:
	.byte	62,62
	.byte	0
	.section .rodata
.LC129:
	.byte	43
	.byte	0
	.section .rodata
.LC130:
	.byte	45
	.byte	0
	.section .rodata
.LC131:
	.byte	47
	.byte	0
	.section .rodata
.LC132:
	.byte	37
	.byte	0
	.section .rodata
.LC133:
	.byte	39,97,108,105,103,110,111,102,39,32,114,101,113,117,105,114
	.byte	101,115,32,97,32,99,111,109,112,108,101,116,101,32,111,98
	.byte	106,101,99,116,32,116,121,112,101
	.byte	0
	.section .rodata
.LC134:
	.byte	115,105,122,101,111,102
	.byte	0
	.section .rodata
.LC135:
	.byte	97,108,105,103,110,111,102
	.byte	0
	.section .rodata
.LC136:
	.byte	95,65,108,105,103,110,111,102
	.byte	0
	.section .rodata
.LC137:
	.byte	95,95,114,101,97,108,95,95
	.byte	0
	.section .rodata
.LC138:
	.byte	95,95,105,109,97,103,95,95
	.byte	0
	.section .rodata
.LC139:
	.byte	43,43
	.byte	0
	.section .rodata
.LC140:
	.byte	45,45
	.byte	0
	.section .rodata
.LC141:
	.byte	33
	.byte	0
	.section .rodata
.LC142:
	.byte	126
	.byte	0
	.section .rodata
.LC143:
	.byte	45,62
	.byte	0
	.section .rodata
.LC144:
	.byte	95,95,102,117,110,99,95,95
	.byte	0
	.section .rodata
.LC145:
	.byte	95,95,70,85,78,67,84,73,79,78,95,95
	.byte	0
	.section .rodata
.LC146:
	.byte	105,110,118,97,108,105,100,32,99,104,97,114,97,99,116,101
	.byte	114,32,99,111,110,115,116,97,110,116
	.byte	0
	.section .rodata
.LC147:
	.byte	105,110,99,111,109,112,97,116,105,98,108,101,32,115,116,114
	.byte	105,110,103,32,108,105,116,101,114,97,108,32,112,114,101,102
	.byte	105,120,101,115
	.byte	0
	.section .rodata
.LC148:
	.byte	95,95,98,117,105,108,116,105,110,95,101,120,112,101,99,116
	.byte	0
	.section .rodata
.LC149:
	.byte	95,95,98,117,105,108,116,105,110,95,99,111,110,115,116,97
	.byte	110,116,95,112
	.byte	0
	.section .rodata
.LC150:
	.byte	95,95,98,117,105,108,116,105,110,95,116,121,112,101,115,95
	.byte	99,111,109,112,97,116,105,98,108,101,95,112
	.byte	0
	.section .rodata
.LC151:
	.byte	95,95,98,117,105,108,116,105,110,95,117,110,114,101,97,99
	.byte	104,97,98,108,101
	.byte	0
	.section .rodata
.LC152:
	.byte	95,95,99,99,50,51,95,97,116,111,109,105,99,95,105,115
	.byte	95,108,111,99,107,95,102,114,101,101
	.byte	0
	.section .rodata
.LC153:
	.byte	95,95,99,99,50,51,95,97,116,111,109,105,99,95,116,104
	.byte	114,101,97,100,95,102,101,110,99,101
	.byte	0
	.section .rodata
.LC154:
	.byte	95,95,99,99,50,51,95,97,116,111,109,105,99,95,115,105
	.byte	103,110,97,108,95,102,101,110,99,101
	.byte	0
	.section .rodata
.LC155:
	.byte	95,95,97,116,111,109,105,99,95,102,101,116,99,104,95,97
	.byte	100,100
	.byte	0
	.section .rodata
.LC156:
	.byte	95,95,98,117,105,108,116,105,110,95,97,116,111,109,105,99
	.byte	95,102,101,116,99,104,95,97,100,100
	.byte	0
	.section .rodata
.LC157:
	.byte	95,95,97,116,111,109,105,99,95,102,101,116,99,104,95,115
	.byte	117,98
	.byte	0
	.section .rodata
.LC158:
	.byte	95,95,98,117,105,108,116,105,110,95,97,116,111,109,105,99
	.byte	95,102,101,116,99,104,95,115,117,98
	.byte	0
	.section .rodata
.LC159:
	.byte	95,95,99,99,50,51,95,97,116,111,109,105,99,95,102,101
	.byte	116,99,104,95,97,110,100
	.byte	0
	.section .rodata
.LC160:
	.byte	95,95,99,99,50,51,95,97,116,111,109,105,99,95,102,101
	.byte	116,99,104,95,111,114
	.byte	0
	.section .rodata
.LC161:
	.byte	95,95,99,99,50,51,95,97,116,111,109,105,99,95,102,101
	.byte	116,99,104,95,120,111,114
	.byte	0
	.section .rodata
.LC162:
	.byte	95,95,99,99,50,51,95,97,116,111,109,105,99,95,99,111
	.byte	109,112,97,114,101,95,101,120,99,104,97,110,103,101
	.byte	0
	.section .rodata
.LC163:
	.byte	95,95,99,99,50,51,95,97,116,111,109,105,99,95,101,120
	.byte	99,104,97,110,103,101
	.byte	0
	.section .rodata
.LC164:
	.byte	95,95,98,117,105,108,116,105,110,95,118,97,95,115,116,97
	.byte	114,116
	.byte	0
	.section .rodata
.LC165:
	.byte	95,95,98,117,105,108,116,105,110,95,118,97,95,97,114,103
	.byte	0
	.section .rodata
.LC166:
	.byte	95,95,98,117,105,108,116,105,110,95,111,102,102,115,101,116
	.byte	111,102
	.byte	0
	.section .rodata
.LC167:
	.byte	111,102,102,115,101,116,111,102
	.byte	0
	.section .rodata
.LC168:
	.byte	111,102,102,115,101,116,111,102,32,111,102,32,105,110,99,111
	.byte	109,112,108,101,116,101,32,116,121,112,101,32,39,37,115,39
	.byte	0
	.section .rodata
.LC169:
	.byte	110,111,32,109,101,109,98,101,114,32,110,97,109,101,100,32
	.byte	39,37,115,39,32,105,110,32,111,102,102,115,101,116,111,102
	.byte	0
	.section .rodata
.LC170:
	.byte	116,114,117,101
	.byte	0
	.section .rodata
.LC171:
	.byte	102,97,108,115,101
	.byte	0
	.section .rodata
.LC172:
	.byte	110,117,108,108,112,116,114
	.byte	0
	.section .rodata
.LC173:
	.byte	95,71,101,110,101,114,105,99
	.byte	0
	.section .rodata
.LC174:
	.byte	116,121,112,101,100,101,102,32,110,97,109,101,32,39,37,115
	.byte	39,32,99,97,110,110,111,116,32,98,101,32,117,115,101,100
	.byte	32,97,115,32,97,110,32,101,120,112,114,101,115,115,105,111
	.byte	110
	.byte	0
	.section .rodata
.LC175:
	.byte	101,120,112,101,99,116,101,100,32,101,120,112,114,101,115,115
	.byte	105,111,110,44,32,103,111,116,32,39,37,46,42,115,39
	.byte	0
	.section .rodata
.LC176:
	.byte	117,110,101,120,112,101,99,116,101,100,32,101,110,100,32,111
	.byte	102,32,102,105,108,101,32,105,110,32,98,108,111,99,107
	.byte	0
	.section .rodata
.LC177:
	.byte	97,108,105,103,110,109,101,110,116,32,111,110,32,97,32,102
	.byte	117,110,99,116,105,111,110
	.byte	0
	.section .rodata
.LC178:
	.byte	98,108,111,99,107,45,115,99,111,112,101,32,102,117,110,99
	.byte	116,105,111,110,32,100,101,99,108,97,114,97,116,105,111,110
	.byte	32,99,97,110,110,111,116,32,98,101,32,115,116,97,116,105
	.byte	99
	.byte	0
	.section .rodata
.LC179:
	.byte	95,95,115,116,95,37,100,95,37,115
	.byte	0
	.section .rodata
.LC180:
	.byte	101,120,112,101,99,116,101,100,32,97,32,115,116,114,105,110
	.byte	103,32,108,105,116,101,114,97,108,32,105,110,32,115,116,97
	.byte	116,105,99,32,97,115,115,101,114,116,105,111,110
	.byte	0
	.section .rodata
.LC181:
	.byte	99,97,115,101,32,108,97,98,101,108,32,105,115,32,110,111
	.byte	116,32,97,110,32,105,110,116,101,103,101,114,32,99,111,110
	.byte	115,116,97,110,116,32,101,120,112,114,101,115,115,105,111,110
	.byte	0
	.section .rodata
.LC182:
	.byte	116,121,112,101,100,101,102
	.byte	0
	.section .rodata
.LC183:
	.byte	98,114,101,97,107
	.byte	0
	.section .rodata
.LC184:
	.byte	99,111,110,116,105,110,117,101
	.byte	0
	.section .rodata
.LC185:
	.byte	103,111,116,111
	.byte	0
	.section .rodata
.LC186:
	.byte	105,102
	.byte	0
	.section .rodata
.LC187:
	.byte	119,104,105,108,101
	.byte	0
	.section .rodata
.LC188:
	.byte	101,120,112,101,99,116,101,100,32,39,119,104,105,108,101,39
	.byte	32,105,110,32,100,111,45,119,104,105,108,101
	.byte	0
	.section .rodata
.LC189:
	.byte	102,111,114
	.byte	0
	.section .rodata
.LC190:
	.byte	115,119,105,116,99,104
	.byte	0
	.section .rodata
.LC191:
	.byte	117,110,101,120,112,101,99,116,101,100,32,101,110,100,32,111
	.byte	102,32,102,105,108,101,32,105,110,32,115,119,105,116,99,104
	.byte	0
	.section .rodata
.LC192:
	.byte	99,111,110,115,116,101,120,112,114
	.byte	0
	.section .rodata
.LC193:
	.byte	115,116,97,116,105,99
	.byte	0
	.section .rodata
.LC194:
	.byte	101,120,116,101,114,110
	.byte	0
	.section .rodata
.LC195:
	.byte	114,101,103,105,115,116,101,114
	.byte	0
	.section .rodata
.LC196:
	.byte	95,84,104,114,101,97,100,95,108,111,99,97,108
	.byte	0
	.section .rodata
.LC197:
	.byte	46,46,46
	.byte	0
	.section .rodata
.LC198:
	.byte	101,120,112,101,99,116,101,100,32,112,97,114,97,109,101,116
	.byte	101,114,32,116,121,112,101,44,32,103,111,116,32,39,37,46
	.byte	42,115,39
	.byte	0
	.section .rodata
.LC199:
	.byte	115,116,97,116,105,99,32,97,114,114,97,121,32,112,97,114
	.byte	97,109,101,116,101,114,32,114,101,113,117,105,114,101,115,32
	.byte	97,110,32,101,120,112,114,101,115,115,105,111,110,32,98,111
	.byte	117,110,100
	.byte	0
	.section .rodata
.LC200:
	.byte	97,114,114,97,121,32,112,97,114,97,109,101,116,101,114,32
	.byte	98,111,117,110,100,32,109,117,115,116,32,98,101,32,112,111
	.byte	115,105,116,105,118,101
	.byte	0
	.section .rodata
.LC201:
	.byte	115,116,97,116,105,99,32,97,114,114,97,121,32,112,97,114
	.byte	97,109,101,116,101,114,32,114,101,113,117,105,114,101,115,32
	.byte	97,32,98,111,117,110,100
	.byte	0
	.section .rodata
.LC202:
	.byte	97,108,105,103,110,109,101,110,116,32,114,101,113,117,105,114
	.byte	101,115,32,97,110,32,111,98,106,101,99,116,32,100,101,99
	.byte	108,97,114,97,116,105,111,110
	.byte	0
	.section .rodata
.LC203:
	.byte	97,114,114,97,121,32,98,111,117,110,100,32,39,42,39,32
	.byte	114,101,113,117,105,114,101,115,32,102,117,110,99,116,105,111
	.byte	110,32,112,114,111,116,111,116,121,112,101,32,115,99,111,112
	.byte	101
	.byte	0
	.section .rodata
.LC204:
	.byte	101,120,112,101,99,116,101,100,32,39,123,39,32,111,114,32
	.byte	39,59,39,32,97,102,116,101,114,32,102,117,110,99,116,105
	.byte	111,110,32,115,105,103,110,97,116,117,114,101
	.byte	0
	.section .rodata
.LC205:
	.byte	101,120,112,101,99,116,101,100,32,118,97,114,105,97,98,108
	.byte	101,32,110,97,109,101,32,105,110,32,103,108,111,98,97,108
	.byte	32,100,101,99,108,97,114,97,116,105,111,110
	.byte	0
	.section .rodata
.LC206:
	.byte	105,110,108,105,110,101
	.byte	0
	.section .rodata
.LC207:
	.byte	95,78,111,114,101,116,117,114,110
	.byte	0
	.section .rodata
.LC208:
	.byte	95,95,105,110,108,105,110,101
	.byte	0
	.section .rodata
.LC209:
	.byte	95,95,105,110,108,105,110,101,95,95
	.byte	0
	.section .rodata
.LC210:
	.byte	95,95,102,111,114,99,101,105,110,108,105,110,101
	.byte	0
	.section .rodata
.LC211:
	.byte	101,120,112,101,99,116,101,100,32,100,101,99,108,97,114,97
	.byte	116,105,111,110,44,32,103,111,116,32,39,37,46,42,115,39
	.byte	0
