	.file	"cc23"
	.data
	.balign	8
g_vars:
	.zero	6291456
	.data
	.balign	4
g_n_vars:
	.zero	4
	.data
	.balign	8
g_all:
	.zero	6291456
	.data
	.balign	4
g_n_all:
	.zero	4
	.data
	.balign	4
g_n_globals:
	.zero	4
	.data
	.balign	4
g_scope_stack:
	.zero	1024
	.data
	.balign	4
g_scope_depth:
	.zero	4
	.data
	.balign	8
g_funcs:
	.zero	8
	.data
	.balign	4
g_funcs_cap:
	.zero	4
	.data
	.balign	4
g_n_funcs:
	.zero	4
	.data
	.balign	4
g_frame_size:
	.zero	4
	.data
	.balign	4
g_frame_alignment:
	.zero	4
	.data
	.balign	4
g_n_vars_max:
	.zero	4
	.data
	.balign	8
__st_0_names:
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
	.quad	.LC34
	.quad	.LC35
	.quad	.LC36
	.quad	.LC37
	.quad	.LC38
	.quad	.LC39
	.quad	.LC40
	.quad	.LC41
	.quad	.LC42
	.quad	.LC43
	.quad	.LC44
	.quad	.LC45
	.quad	.LC46
	.quad	.LC47
	.quad	.LC48
	.quad	0
	.data
	.balign	8
g_inferred_name:
	.zero	8
	.data
	.balign	1
g_current_function_variadic:
	.zero	1
	.data
	.balign	8
g_current_ret:
	.zero	8
	.data
	.balign	4
g_loop_depth:
	.zero	4
	.data
	.balign	4
g_switch_depth:
	.zero	4
	.data
	.balign	8
g_active_vla:
	.zero	8
	.data
	.balign	8
g_labels:
	.zero	8
	.data
	.balign	8
g_gotos:
	.zero	8
	.data
	.balign	4
g_label_count:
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
	jmp	.Lepi_282
.Lepi_282:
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
	jmp	.Lepi_283
.Lepi_283:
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
	jmp	.Lepi_284
.Lepi_284:
	leave
	ret
	.size	tok_is, .-tok_is
	.text
	.type	func_add, @function
func_add:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$16, %rsp
	movslq	g_n_funcs(%rip), %rax
	pushq	%rax
	movslq	g_funcs_cap(%rip), %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setge	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L6
	movslq	g_funcs_cap(%rip), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L7
	movslq	g_funcs_cap(%rip), %rax
	pushq	%rax
	movq	$2, %rax
	movq	%rax, %rcx
	popq	%rax
	imulq	%rcx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	jmp	.L8
.L7:
	movq	$512, %rax
.L8:
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -8(%rbp)
	leaq	g_funcs(%rip), %rax
	pushq	%rax
	movq	g_funcs(%rip), %rax
	pushq	%rax
	movq	$40, %rax
	pushq	%rax
	movslq	-8(%rbp), %rax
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
	leaq	g_funcs_cap(%rip), %rax
	pushq	%rax
	movslq	-8(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
.L6:
	leaq	g_n_funcs(%rip), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
	movq	%rax, %rcx
	imulq	$40, %rcx, %rcx
	pushq	%rcx
	movq	g_funcs(%rip), %rax
	popq	%rcx
	addq	%rcx, %rax
	movq	%rax, -16(%rbp)
	movq	-16(%rbp), %rax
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
	movq	-16(%rbp), %rax
	jmp	.Lepi_327
.Lepi_327:
	leave
	ret
	.size	func_add, .-func_add
	.text
	.type	builtin_returns_double, @function
builtin_returns_double:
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
.L9:
	movslq	-16(%rbp), %rax
	movq	%rax, %rcx
	imulq	$8, %rcx, %rcx
	pushq	%rcx
	leaq	__st_0_names(%rip), %rax
	popq	%rcx
	addq	%rcx, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L10
	movq	-8(%rbp), %rax
	pushq	%rax
	movslq	-16(%rbp), %rax
	movq	%rax, %rcx
	imulq	$8, %rcx, %rcx
	pushq	%rcx
	leaq	__st_0_names(%rip), %rax
	popq	%rcx
	addq	%rcx, %rax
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
	testq	%rax, %rax
	je	.L13
	movq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_328
.L13:
.L11:
	leaq	-16(%rbp), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
	jmp	.L9
.L10:
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_328
.Lepi_328:
	leave
	ret
	.size	builtin_returns_double, .-builtin_returns_double
	.text
	.type	align_up, @function
align_up:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$16, %rsp
	movq	%rdi, %rax
	movq	%rax, -8(%rbp)
	movq	%rsi, %rax
	movq	%rax, -16(%rbp)
	movslq	-8(%rbp), %rax
	pushq	%rax
	movslq	-16(%rbp), %rax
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
	movslq	-16(%rbp), %rax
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
	jmp	.Lepi_329
.Lepi_329:
	leave
	ret
	.size	align_up, .-align_up
	.text
	.type	var_add_local, @function
var_add_local:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$48, %rsp
	movq	%rdi, %rax
	movq	%rax, -8(%rbp)
	movq	%rsi, %rax
	movq	%rax, -16(%rbp)
	movq	%rdx, %rax
	movq	%rax, -24(%rbp)
	movslq	g_n_vars(%rip), %rax
	pushq	%rax
	movq	$65536, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setge	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L15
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
	movq	$0, %rax
	jmp	.Lepi_330
.L15:
	leaq	g_n_vars(%rip), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
	movq	%rax, %rcx
	imulq	$96, %rcx, %rcx
	pushq	%rcx
	leaq	g_vars(%rip), %rax
	popq	%rcx
	addq	%rcx, %rax
	movq	%rax, -32(%rbp)
	movslq	g_n_vars(%rip), %rax
	pushq	%rax
	movslq	g_n_vars_max(%rip), %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setg	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L17
	leaq	g_n_vars_max(%rip), %rax
	pushq	%rax
	movslq	g_n_vars(%rip), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
.L17:
	movq	-32(%rbp), %rax
	pushq	%rax
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$96, %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	memset
	addq	$8, %rsp
	addq	$24, %rsp
	movq	-32(%rbp), %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	-32(%rbp), %rax
	addq	$8, %rax
	pushq	%rax
	movq	-16(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	-32(%rbp), %rax
	addq	$84, %rax
	pushq	%rax
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, %rdx
	popq	%rax
	movb	%dl, (%rax)
	movq	%rdx, %rax
	movq	-16(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	field_size_public
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -40(%rbp)
	movq	-16(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	field_align_public
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -48(%rbp)
	movslq	-40(%rbp), %rax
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
	je	.L19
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
.L19:
	movslq	-48(%rbp), %rax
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
	je	.L21
	leaq	-48(%rbp), %rax
	pushq	%rax
	movq	$1, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
.L21:
	movslq	-24(%rbp), %rax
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
	je	.L23
	leaq	-48(%rbp), %rax
	pushq	%rax
	movslq	-24(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
.L23:
	movslq	-48(%rbp), %rax
	pushq	%rax
	movslq	g_frame_alignment(%rip), %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setg	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L25
	leaq	g_frame_alignment(%rip), %rax
	pushq	%rax
	movslq	-48(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
.L25:
	leaq	-40(%rbp), %rax
	pushq	%rax
	movslq	-40(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$8, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	subq	$8, %rsp
	movl	$0, %eax
	call	align_up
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
	movq	-32(%rbp), %rax
	addq	$68, %rax
	pushq	%rax
	movslq	-40(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	movq	-32(%rbp), %rax
	addq	$72, %rax
	pushq	%rax
	movslq	-48(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	leaq	g_frame_size(%rip), %rax
	pushq	%rax
	movslq	(%rax), %rdx
	pushq	%rdx
	movslq	-40(%rbp), %rax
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
	leaq	g_frame_size(%rip), %rax
	pushq	%rax
	movslq	g_frame_size(%rip), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movslq	-48(%rbp), %rax
	pushq	%rax
	movq	$8, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setg	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L26
	movslq	-48(%rbp), %rax
	jmp	.L27
.L26:
	movq	$8, %rax
.L27:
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
	call	align_up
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
	movq	-32(%rbp), %rax
	addq	$76, %rax
	pushq	%rax
	movslq	g_frame_size(%rip), %rax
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
	movslq	g_n_all(%rip), %rax
	pushq	%rax
	movq	$65536, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setl	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L29
	movslq	g_n_all(%rip), %rax
	movq	%rax, %rcx
	imulq	$96, %rcx, %rcx
	pushq	%rcx
	leaq	g_all(%rip), %rax
	popq	%rcx
	addq	%rcx, %rax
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
	movslq	g_n_all(%rip), %rax
	movq	%rax, %rcx
	imulq	$96, %rcx, %rcx
	pushq	%rcx
	leaq	g_all(%rip), %rax
	popq	%rcx
	addq	%rcx, %rax
	addq	$80, %rax
	pushq	%rax
	movslq	g_n_all(%rip), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	movq	-32(%rbp), %rax
	addq	$80, %rax
	pushq	%rax
	movslq	g_n_all(%rip), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	leaq	g_n_all(%rip), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
.L29:
	movq	-32(%rbp), %rax
	jmp	.Lepi_330
.Lepi_330:
	leave
	ret
	.size	var_add_local, .-var_add_local
	.text
	.type	var_add_static, @function
var_add_static:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$32, %rsp
	movq	%rdi, %rax
	movq	%rax, -8(%rbp)
	movq	%rsi, %rax
	movq	%rax, -16(%rbp)
	movq	%rdx, %rax
	movq	%rax, -24(%rbp)
	movslq	g_n_vars(%rip), %rax
	pushq	%rax
	movq	$65536, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setge	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L31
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
	movq	$0, %rax
	jmp	.Lepi_331
.L31:
	leaq	g_n_vars(%rip), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
	movq	%rax, %rcx
	imulq	$96, %rcx, %rcx
	pushq	%rcx
	leaq	g_vars(%rip), %rax
	popq	%rcx
	addq	%rcx, %rax
	movq	%rax, -32(%rbp)
	movslq	g_n_vars(%rip), %rax
	pushq	%rax
	movslq	g_n_vars_max(%rip), %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setg	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L33
	leaq	g_n_vars_max(%rip), %rax
	pushq	%rax
	movslq	g_n_vars(%rip), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
.L33:
	movq	-32(%rbp), %rax
	pushq	%rax
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$96, %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	memset
	addq	$8, %rsp
	addq	$24, %rsp
	movq	-32(%rbp), %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	-32(%rbp), %rax
	addq	$8, %rax
	pushq	%rax
	movq	-16(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	-32(%rbp), %rax
	addq	$84, %rax
	pushq	%rax
	movq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, %rdx
	popq	%rax
	movb	%dl, (%rax)
	movq	%rdx, %rax
	movq	-32(%rbp), %rax
	addq	$88, %rax
	pushq	%rax
	movq	-24(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	-32(%rbp), %rax
	addq	$68, %rax
	pushq	%rax
	movq	-16(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	movl	$0, %eax
	call	field_size_public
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
	movq	-32(%rbp), %rax
	addq	$72, %rax
	pushq	%rax
	movq	-16(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	movl	$0, %eax
	call	field_align_public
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
	movq	-32(%rbp), %rax
	addq	$68, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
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
	je	.L35
	movq	-32(%rbp), %rax
	addq	$68, %rax
	pushq	%rax
	movq	$1, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
.L35:
	movq	-32(%rbp), %rax
	addq	$76, %rax
	pushq	%rax
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	movslq	g_n_all(%rip), %rax
	pushq	%rax
	movq	$65536, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setl	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L37
	movslq	g_n_all(%rip), %rax
	movq	%rax, %rcx
	imulq	$96, %rcx, %rcx
	pushq	%rcx
	leaq	g_all(%rip), %rax
	popq	%rcx
	addq	%rcx, %rax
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
	movslq	g_n_all(%rip), %rax
	movq	%rax, %rcx
	imulq	$96, %rcx, %rcx
	pushq	%rcx
	leaq	g_all(%rip), %rax
	popq	%rcx
	addq	%rcx, %rax
	addq	$80, %rax
	pushq	%rax
	movslq	g_n_all(%rip), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	movq	-32(%rbp), %rax
	addq	$80, %rax
	pushq	%rax
	movslq	g_n_all(%rip), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	leaq	g_n_all(%rip), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
.L37:
	movq	-32(%rbp), %rax
	jmp	.Lepi_331
.Lepi_331:
	leave
	ret
	.size	var_add_static, .-var_add_static
	.text
	.type	var_add_global, @function
var_add_global:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$32, %rsp
	movq	%rdi, %rax
	movq	%rax, -8(%rbp)
	movq	%rsi, %rax
	movq	%rax, -16(%rbp)
	movslq	g_n_globals(%rip), %rax
	pushq	%rax
	movq	$65536, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setge	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L39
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
	movq	$0, %rax
	jmp	.Lepi_332
.L39:
	leaq	g_n_globals(%rip), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
	movq	%rax, %rcx
	imulq	$96, %rcx, %rcx
	pushq	%rcx
	leaq	g_vars(%rip), %rax
	popq	%rcx
	addq	%rcx, %rax
	movq	%rax, -24(%rbp)
	movq	-24(%rbp), %rax
	pushq	%rax
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$96, %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	memset
	addq	$8, %rsp
	addq	$24, %rsp
	movslq	g_n_vars(%rip), %rax
	pushq	%rax
	movslq	g_n_globals(%rip), %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setl	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L41
	leaq	g_n_vars(%rip), %rax
	pushq	%rax
	movslq	g_n_globals(%rip), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
.L41:
	movq	-24(%rbp), %rax
	pushq	%rax
	movq	-8(%rbp), %rax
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
	addq	$84, %rax
	pushq	%rax
	movq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, %rdx
	popq	%rax
	movb	%dl, (%rax)
	movq	%rdx, %rax
	movq	-24(%rbp), %rax
	addq	$68, %rax
	pushq	%rax
	movq	-16(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	movl	$0, %eax
	call	field_size_public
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
	movq	-24(%rbp), %rax
	addq	$72, %rax
	pushq	%rax
	movq	-16(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	movl	$0, %eax
	call	field_align_public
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
	movq	-24(%rbp), %rax
	addq	$76, %rax
	pushq	%rax
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	movslq	g_n_all(%rip), %rax
	pushq	%rax
	movq	$65536, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setl	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L43
	movslq	g_n_all(%rip), %rax
	movq	%rax, %rcx
	imulq	$96, %rcx, %rcx
	pushq	%rcx
	leaq	g_all(%rip), %rax
	popq	%rcx
	addq	%rcx, %rax
	pushq	%rax
	movq	-24(%rbp), %rax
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
	movslq	g_n_all(%rip), %rax
	movq	%rax, %rcx
	imulq	$96, %rcx, %rcx
	pushq	%rcx
	leaq	g_all(%rip), %rax
	popq	%rcx
	addq	%rcx, %rax
	addq	$80, %rax
	pushq	%rax
	movslq	g_n_all(%rip), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	movq	-24(%rbp), %rax
	addq	$80, %rax
	pushq	%rax
	movslq	g_n_all(%rip), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	leaq	g_n_all(%rip), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
.L43:
	movq	-24(%rbp), %rax
	jmp	.Lepi_332
.Lepi_332:
	leave
	ret
	.size	var_add_global, .-var_add_global
	.text
	.globl	sema_find_local
	.type	sema_find_local, @function
sema_find_local:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$16, %rsp
	movq	%rdi, %rax
	movq	%rax, -8(%rbp)
	movslq	g_n_vars(%rip), %rax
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
	movq	%rax, -16(%rbp)
.L44:
	movslq	-16(%rbp), %rax
	pushq	%rax
	movslq	g_n_globals(%rip), %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setge	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L45
	movslq	-16(%rbp), %rax
	movq	%rax, %rcx
	imulq	$96, %rcx, %rcx
	pushq	%rcx
	leaq	g_vars(%rip), %rax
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
	je	.L48
	movslq	-16(%rbp), %rax
	movq	%rax, %rcx
	imulq	$96, %rcx, %rcx
	pushq	%rcx
	leaq	g_vars(%rip), %rax
	popq	%rcx
	addq	%rcx, %rax
	jmp	.Lepi_333
.L48:
.L46:
	leaq	-16(%rbp), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	subq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
	jmp	.L44
.L45:
	movq	$0, %rax
	jmp	.Lepi_333
.Lepi_333:
	leave
	ret
	.size	sema_find_local, .-sema_find_local
	.text
	.globl	sema_var_index
	.type	sema_var_index, @function
sema_var_index:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$16, %rsp
	movq	%rdi, %rax
	movq	%rax, -8(%rbp)
	movslq	g_n_vars(%rip), %rax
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
	movq	%rax, -16(%rbp)
.L49:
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
	je	.L50
	movslq	-16(%rbp), %rax
	movq	%rax, %rcx
	imulq	$96, %rcx, %rcx
	pushq	%rcx
	leaq	g_vars(%rip), %rax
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
	je	.L53
	movslq	-16(%rbp), %rax
	movq	%rax, %rcx
	imulq	$96, %rcx, %rcx
	pushq	%rcx
	leaq	g_vars(%rip), %rax
	popq	%rcx
	addq	%rcx, %rax
	addq	$80, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	jmp	.Lepi_334
.L53:
.L51:
	leaq	-16(%rbp), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	subq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
	jmp	.L49
.L50:
	movq	$1, %rax
	negq	%rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	jmp	.Lepi_334
.Lepi_334:
	leave
	ret
	.size	sema_var_index, .-sema_var_index
	.text
	.globl	sema_var_at
	.type	sema_var_at, @function
sema_var_at:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$16, %rsp
	movq	%rdi, %rax
	movq	%rax, -8(%rbp)
	movslq	-8(%rbp), %rax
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
	jne	.L56
	movslq	-8(%rbp), %rax
	pushq	%rax
	movslq	g_n_all(%rip), %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setge	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L56:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L55
	movq	$0, %rax
	jmp	.Lepi_335
.L55:
	movslq	-8(%rbp), %rax
	movq	%rax, %rcx
	imulq	$96, %rcx, %rcx
	pushq	%rcx
	leaq	g_all(%rip), %rax
	popq	%rcx
	addq	%rcx, %rax
	jmp	.Lepi_335
.Lepi_335:
	leave
	ret
	.size	sema_var_at, .-sema_var_at
	.text
	.type	find_file_object, @function
find_file_object:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$16, %rsp
	movq	%rdi, %rax
	movq	%rax, -8(%rbp)
	movslq	g_n_globals(%rip), %rax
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
	movq	%rax, -16(%rbp)
.L57:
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
	je	.L58
	movslq	-16(%rbp), %rax
	movq	%rax, %rcx
	imulq	$96, %rcx, %rcx
	pushq	%rcx
	leaq	g_vars(%rip), %rax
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
	je	.L61
	movslq	-16(%rbp), %rax
	movq	%rax, %rcx
	imulq	$96, %rcx, %rcx
	pushq	%rcx
	leaq	g_vars(%rip), %rax
	popq	%rcx
	addq	%rcx, %rax
	jmp	.Lepi_336
.L61:
.L59:
	leaq	-16(%rbp), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	subq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
	jmp	.L57
.L58:
	movq	$0, %rax
	jmp	.Lepi_336
.Lepi_336:
	leave
	ret
	.size	find_file_object, .-find_file_object
	.text
	.globl	sema_find_var
	.type	sema_find_var, @function
sema_find_var:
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
	call	sema_find_local
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, -16(%rbp)
	movq	-16(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L62
	movq	-16(%rbp), %rax
	jmp	.L63
.L62:
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	find_file_object
	addq	$8, %rsp
	addq	$8, %rsp
.L63:
	jmp	.Lepi_337
.Lepi_337:
	leave
	ret
	.size	sema_find_var, .-sema_find_var
	.text
	.type	object_type_at, @function
object_type_at:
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
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	xorq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L65
	movq	$0, %rax
	jmp	.Lepi_338
.L65:
	movq	-8(%rbp), %rax
	addq	$56, %rax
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
	je	.L67
	movq	-8(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L68
	movq	-8(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	jmp	.L69
.L68:
	movq	-8(%rbp), %rax
	addq	$8, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
.L69:
	jmp	.Lepi_338
.L67:
	movq	-8(%rbp), %rax
	addq	$56, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, -32(%rbp)
.L70:
	movq	-32(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L71
	movq	-32(%rbp), %rax
	addq	$8, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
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
	jne	.L75
	movq	-32(%rbp), %rax
	addq	$8, %rax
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
	je	.L76
	movq	-32(%rbp), %rax
	addq	$12, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movslq	-24(%rbp), %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setle	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L76:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L75:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L74
	movq	-32(%rbp), %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	jmp	.Lepi_338
.L74:
.L72:
	leaq	-32(%rbp), %rax
	pushq	%rax
	movq	-32(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	jmp	.L70
.L71:
	movq	$0, %rax
	jmp	.Lepi_338
.Lepi_338:
	leave
	ret
	.size	object_type_at, .-object_type_at
	.text
	.type	record_file_object_type, @function
record_file_object_type:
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
	addq	$56, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L79
	movq	-8(%rbp), %rax
	addq	$56, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	addq	$8, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L79:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L78
	jmp	.Lepi_339
.L78:
	movq	$24, %rax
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
	addq	$8, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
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
	addq	$12, %rax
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
	addq	$16, %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	addq	$56, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	-8(%rbp), %rax
	addq	$56, %rax
	pushq	%rax
	movq	-32(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	-8(%rbp), %rax
	addq	$80, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rcx
	imulq	$96, %rcx, %rcx
	pushq	%rcx
	leaq	g_all(%rip), %rax
	popq	%rcx
	addq	%rcx, %rax
	addq	$56, %rax
	pushq	%rax
	movq	-32(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
.Lepi_339:
	leave
	ret
	.size	record_file_object_type, .-record_file_object_type
	.text
	.globl	sema_find_func
	.type	sema_find_func, @function
sema_find_func:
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
.L80:
	movslq	-16(%rbp), %rax
	pushq	%rax
	movslq	g_n_funcs(%rip), %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setl	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L81
	movslq	-16(%rbp), %rax
	movq	%rax, %rcx
	imulq	$40, %rcx, %rcx
	pushq	%rcx
	movq	g_funcs(%rip), %rax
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
	je	.L84
	movslq	-16(%rbp), %rax
	movq	%rax, %rcx
	imulq	$40, %rcx, %rcx
	pushq	%rcx
	movq	g_funcs(%rip), %rax
	popq	%rcx
	addq	%rcx, %rax
	jmp	.Lepi_340
.L84:
.L82:
	leaq	-16(%rbp), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
	jmp	.L80
.L81:
	movq	$0, %rax
	jmp	.Lepi_340
.Lepi_340:
	leave
	ret
	.size	sema_find_func, .-sema_find_func
	.text
	.globl	sema_frame_size
	.type	sema_frame_size, @function
sema_frame_size:
	pushq	%rbp
	movq	%rsp, %rbp
	movslq	g_frame_size(%rip), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$16, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	align_up
	addq	$16, %rsp
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	jmp	.Lepi_341
.Lepi_341:
	leave
	ret
	.size	sema_frame_size, .-sema_frame_size
	.text
	.type	enter_scope, @function
enter_scope:
	pushq	%rbp
	movq	%rsp, %rbp
	movslq	g_scope_depth(%rip), %rax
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
	je	.L86
	movslq	g_scope_depth(%rip), %rax
	movq	%rax, %rcx
	imulq	$4, %rcx, %rcx
	pushq	%rcx
	leaq	g_scope_stack(%rip), %rax
	popq	%rcx
	addq	%rcx, %rax
	pushq	%rax
	movslq	g_n_vars(%rip), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
.L86:
	leaq	g_scope_depth(%rip), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
.Lepi_342:
	leave
	ret
	.size	enter_scope, .-enter_scope
	.text
	.type	leave_scope, @function
leave_scope:
	pushq	%rbp
	movq	%rsp, %rbp
	movslq	g_scope_depth(%rip), %rax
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
	je	.L88
	leaq	g_scope_depth(%rip), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	subq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
	leaq	g_n_vars(%rip), %rax
	pushq	%rax
	movslq	g_scope_depth(%rip), %rax
	movq	%rax, %rcx
	imulq	$4, %rcx, %rcx
	pushq	%rcx
	leaq	g_scope_stack(%rip), %rax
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
.L88:
.Lepi_343:
	leave
	ret
	.size	leave_scope, .-leave_scope
	.text
	.type	find_aggregate_def, @function
find_aggregate_def:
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
	jne	.L91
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
	je	.L92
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
.L92:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L91:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L90
	movq	$0, %rax
	jmp	.Lepi_344
.L90:
	movq	-8(%rbp), %rax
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
	je	.L95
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
	setl	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L95:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L94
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
	jmp	.Lepi_344
.L94:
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
	xorq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L97
	movq	$0, %rax
	jmp	.Lepi_344
.L97:
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -16(%rbp)
.L98:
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
	testq	%rax, %rax
	je	.L99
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
	movq	%rax, -24(%rbp)
	movq	-24(%rbp), %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-8(%rbp), %rax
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
	testq	%rax, %rax
	je	.L104
	movq	-24(%rbp), %rax
	addq	$8, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L104:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L103
	movq	-24(%rbp), %rax
	addq	$8, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	addq	$44, %rax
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
.L103:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L102
	movq	-24(%rbp), %rax
	jmp	.Lepi_344
.L102:
.L100:
	leaq	-16(%rbp), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
	jmp	.L98
.L99:
	movq	$0, %rax
	jmp	.Lepi_344
.Lepi_344:
	leave
	ret
	.size	find_aggregate_def, .-find_aggregate_def
	.text
	.type	struct_field_index_bit, @function
struct_field_index_bit:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$144, %rsp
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
	movq	24(%rbp), %rax
	movq	%rax, -64(%rbp)
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	find_aggregate_def
	addq	$8, %rsp
	addq	$8, %rsp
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
	je	.L106
	movq	$1, %rax
	negq	%rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	jmp	.Lepi_345
.L106:
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -80(%rbp)
.L107:
	movslq	-80(%rbp), %rax
	pushq	%rax
	movq	-72(%rbp), %rax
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
	je	.L108
	movslq	-80(%rbp), %rax
	movq	%rax, %rcx
	imulq	$40, %rcx, %rcx
	pushq	%rcx
	movq	-72(%rbp), %rax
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
	testq	%rax, %rax
	je	.L111
	movq	-64(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L113
	movq	-64(%rbp), %rax
	pushq	%rax
	movslq	-80(%rbp), %rax
	movq	%rax, %rcx
	imulq	$40, %rcx, %rcx
	pushq	%rcx
	movq	-72(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	popq	%rcx
	addq	%rcx, %rax
	addq	$16, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
.L113:
	movq	-24(%rbp), %rax
	pushq	%rax
	movslq	-80(%rbp), %rax
	movq	%rax, %rcx
	imulq	$40, %rcx, %rcx
	pushq	%rcx
	movq	-72(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	popq	%rcx
	addq	%rcx, %rax
	addq	$28, %rax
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
	je	.L114
	movslq	-80(%rbp), %rax
	movq	%rax, %rcx
	imulq	$40, %rcx, %rcx
	pushq	%rcx
	movq	-72(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	popq	%rcx
	addq	%rcx, %rax
	addq	$16, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	jmp	.L115
.L114:
	movslq	-80(%rbp), %rax
	movq	%rax, %rcx
	imulq	$40, %rcx, %rcx
	pushq	%rcx
	movq	-72(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	popq	%rcx
	addq	%rcx, %rax
	addq	$16, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
.L115:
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
	movq	-32(%rbp), %rax
	pushq	%rax
	movslq	-80(%rbp), %rax
	movq	%rax, %rcx
	imulq	$40, %rcx, %rcx
	pushq	%rcx
	movq	-72(%rbp), %rax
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
	movq	-40(%rbp), %rax
	pushq	%rax
	movslq	-80(%rbp), %rax
	movq	%rax, %rcx
	imulq	$40, %rcx, %rcx
	pushq	%rcx
	movq	-72(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	popq	%rcx
	addq	%rcx, %rax
	addq	$20, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	movq	-48(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L117
	movq	-48(%rbp), %rax
	pushq	%rax
	movslq	-80(%rbp), %rax
	movq	%rax, %rcx
	imulq	$40, %rcx, %rcx
	pushq	%rcx
	movq	-72(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	popq	%rcx
	addq	%rcx, %rax
	addq	$28, %rax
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
	je	.L118
	movslq	-80(%rbp), %rax
	movq	%rax, %rcx
	imulq	$40, %rcx, %rcx
	pushq	%rcx
	movq	-72(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	popq	%rcx
	addq	%rcx, %rax
	addq	$32, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	jmp	.L119
.L118:
	movq	$0, %rax
.L119:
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
.L117:
	movq	-56(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L121
	movq	-56(%rbp), %rax
	pushq	%rax
	movslq	-80(%rbp), %rax
	movq	%rax, %rcx
	imulq	$40, %rcx, %rcx
	pushq	%rcx
	movq	-72(%rbp), %rax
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
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
.L121:
	movslq	-80(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	jmp	.Lepi_345
.L111:
	movslq	-80(%rbp), %rax
	movq	%rax, %rcx
	imulq	$40, %rcx, %rcx
	pushq	%rcx
	movq	-72(%rbp), %rax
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
	je	.L124
	movq	$0, %rax
	movq	%rax, %rcx
	pushq	%rcx
	movslq	-80(%rbp), %rax
	movq	%rax, %rcx
	imulq	$40, %rcx, %rcx
	pushq	%rcx
	movq	-72(%rbp), %rax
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
.L124:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L123
	movslq	-80(%rbp), %rax
	movq	%rax, %rcx
	imulq	$40, %rcx, %rcx
	pushq	%rcx
	movq	-72(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	popq	%rcx
	addq	%rcx, %rax
	addq	$8, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, -88(%rbp)
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -96(%rbp)
	movq	$0, %rax
	movq	%rax, -104(%rbp)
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
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -128(%rbp)
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -136(%rbp)
	movq	-88(%rbp), %rax
	pushq	%rax
	movq	-16(%rbp), %rax
	pushq	%rax
	leaq	-96(%rbp), %rax
	pushq	%rax
	leaq	-104(%rbp), %rax
	pushq	%rax
	leaq	-112(%rbp), %rax
	pushq	%rax
	leaq	-120(%rbp), %rax
	pushq	%rax
	leaq	-128(%rbp), %rax
	pushq	%rax
	leaq	-136(%rbp), %rax
	pushq	%rax
	movq	56(%rsp), %rdi
	movq	48(%rsp), %rsi
	movq	40(%rsp), %rdx
	movq	32(%rsp), %rcx
	movq	24(%rsp), %r8
	movq	16(%rsp), %r9
	subq	$16, %rsp
	movq	24(%rsp), %rax
	movq	%rax, 0(%rsp)
	movq	16(%rsp), %rax
	movq	%rax, 8(%rsp)
	movl	$0, %eax
	call	struct_field_index_bit
	addq	$16, %rsp
	addq	$64, %rsp
	movq	%rax, %rdx
	movslq	%edx, %rdx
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
	je	.L126
	movq	-24(%rbp), %rax
	pushq	%rax
	movslq	-80(%rbp), %rax
	movq	%rax, %rcx
	imulq	$40, %rcx, %rcx
	pushq	%rcx
	movq	-72(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	popq	%rcx
	addq	%rcx, %rax
	addq	$16, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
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
	movq	-32(%rbp), %rax
	pushq	%rax
	movq	-104(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	-40(%rbp), %rax
	pushq	%rax
	movslq	-112(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	movq	-48(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L128
	movq	-48(%rbp), %rax
	pushq	%rax
	movslq	-120(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
.L128:
	movq	-56(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L130
	movq	-56(%rbp), %rax
	pushq	%rax
	movslq	-128(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
.L130:
	movq	-64(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L132
	movq	-64(%rbp), %rax
	pushq	%rax
	movslq	-80(%rbp), %rax
	movq	%rax, %rcx
	imulq	$40, %rcx, %rcx
	pushq	%rcx
	movq	-72(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	popq	%rcx
	addq	%rcx, %rax
	addq	$16, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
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
.L132:
	movslq	-80(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	jmp	.Lepi_345
.L126:
.L123:
.L109:
	leaq	-80(%rbp), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
	jmp	.L107
.L108:
	movq	$1, %rax
	negq	%rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	jmp	.Lepi_345
.Lepi_345:
	leave
	ret
	.size	struct_field_index_bit, .-struct_field_index_bit
	.text
	.type	struct_field_index, @function
struct_field_index:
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
	movq	-16(%rbp), %rax
	pushq	%rax
	movq	-24(%rbp), %rax
	pushq	%rax
	movq	-32(%rbp), %rax
	pushq	%rax
	movq	-40(%rbp), %rax
	pushq	%rax
	movq	$0, %rax
	pushq	%rax
	movq	$0, %rax
	pushq	%rax
	movq	$0, %rax
	pushq	%rax
	movq	56(%rsp), %rdi
	movq	48(%rsp), %rsi
	movq	40(%rsp), %rdx
	movq	32(%rsp), %rcx
	movq	24(%rsp), %r8
	movq	16(%rsp), %r9
	subq	$16, %rsp
	movq	24(%rsp), %rax
	movq	%rax, 0(%rsp)
	movq	16(%rsp), %rax
	movq	%rax, 8(%rsp)
	movl	$0, %eax
	call	struct_field_index_bit
	addq	$16, %rsp
	addq	$64, %rsp
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	jmp	.Lepi_346
.Lepi_346:
	leave
	ret
	.size	struct_field_index, .-struct_field_index
	.text
	.globl	is_integer_type
	.type	is_integer_type, @function
is_integer_type:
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
	je	.L134
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_347
.L134:
	movq	-8(%rbp), %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movabsq	$2, %rdx
	cmpq	%rdx, %rax
	je	.L136
	movabsq	$3, %rdx
	cmpq	%rdx, %rax
	je	.L137
	movabsq	$5, %rdx
	cmpq	%rdx, %rax
	je	.L138
	movabsq	$4, %rdx
	cmpq	%rdx, %rax
	je	.L139
	movabsq	$8, %rdx
	cmpq	%rdx, %rax
	je	.L140
	movabsq	$9, %rdx
	cmpq	%rdx, %rax
	je	.L141
	movabsq	$6, %rdx
	cmpq	%rdx, %rax
	je	.L142
	movabsq	$7, %rdx
	cmpq	%rdx, %rax
	je	.L143
	movabsq	$10, %rdx
	cmpq	%rdx, %rax
	je	.L144
	movabsq	$11, %rdx
	cmpq	%rdx, %rax
	je	.L145
	movabsq	$12, %rdx
	cmpq	%rdx, %rax
	je	.L146
	movabsq	$13, %rdx
	cmpq	%rdx, %rax
	je	.L147
	movabsq	$23, %rdx
	cmpq	%rdx, %rax
	je	.L148
	movabsq	$26, %rdx
	cmpq	%rdx, %rax
	je	.L149
	jmp	.L150
.L136:
.L137:
.L138:
.L139:
.L140:
.L141:
.L142:
.L143:
.L144:
.L145:
.L146:
.L147:
.L148:
.L149:
	movq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_347
.L150:
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_347
.L135:
.Lepi_347:
	leave
	ret
	.size	is_integer_type, .-is_integer_type
	.text
	.type	is_floating_type, @function
is_floating_type:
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
	je	.L152
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_348
.L152:
	movq	-8(%rbp), %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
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
	jne	.L155
	movq	-8(%rbp), %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$14, %rax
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
	jne	.L154
	movq	-8(%rbp), %rax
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
.L154:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L153
	movq	-8(%rbp), %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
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
.L153:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_348
.Lepi_348:
	leave
	ret
	.size	is_floating_type, .-is_floating_type
	.text
	.type	is_complex_type, @function
is_complex_type:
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
	je	.L156
	movq	-8(%rbp), %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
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
.L156:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_349
.Lepi_349:
	leave
	ret
	.size	is_complex_type, .-is_complex_type
	.text
	.type	is_scalar_type, @function
is_scalar_type:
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
	testq	%rax, %rax
	jne	.L159
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	is_floating_type
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, %rdx
	testq	%rdx, %rdx
	setne	%dl
	movzbq	%dl, %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L159:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L158
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	is_complex_type
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, %rdx
	testq	%rdx, %rdx
	setne	%dl
	movzbq	%dl, %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L158:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L157
	movq	-8(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L160
	movq	-8(%rbp), %rax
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
.L160:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L157:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_350
.Lepi_350:
	leave
	ret
	.size	is_scalar_type, .-is_scalar_type
	.text
	.type	is_signed_type, @function
is_signed_type:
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
	je	.L161
	movq	-8(%rbp), %rax
	addq	$8, %rax
	movzbl	(%rax), %edx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L161:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_351
.Lepi_351:
	leave
	ret
	.size	is_signed_type, .-is_signed_type
	.text
	.type	type_compatible, @function
type_compatible:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$16, %rsp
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
	jne	.L164
	movq	-16(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	xorq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L164:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L163
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_352
.L163:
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
	je	.L166
	leaq	-8(%rbp), %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
.L166:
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
	je	.L168
	leaq	-16(%rbp), %rax
	pushq	%rax
	movq	-16(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
.L168:
	movq	-8(%rbp), %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-16(%rbp), %rax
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
	testq	%rax, %rax
	je	.L170
	movq	-8(%rbp), %rax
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
	testq	%rax, %rax
	je	.L172
	movq	-8(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-16(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	type_compatible
	addq	$16, %rsp
	movq	%rax, %rdx
	testq	%rdx, %rdx
	setne	%dl
	movzbq	%dl, %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_352
.L172:
	movq	-8(%rbp), %rax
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
	je	.L174
	movq	-8(%rbp), %rax
	addq	$36, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-16(%rbp), %rax
	addq	$36, %rax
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
	testq	%rax, %rax
	je	.L175
	movq	-8(%rbp), %rax
	addq	$8, %rax
	movzbl	(%rax), %edx
	movq	%rdx, %rax
	pushq	%rax
	movq	-16(%rbp), %rax
	addq	$8, %rax
	movzbl	(%rax), %edx
	movq	%rdx, %rax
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
	jmp	.Lepi_352
.L174:
	movq	-8(%rbp), %rax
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
	jne	.L178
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
.L178:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L177
	movq	-8(%rbp), %rax
	addq	$40, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-16(%rbp), %rax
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
	jmp	.Lepi_352
.L177:
	movq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_352
.L170:
	movq	-8(%rbp), %rax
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
	testq	%rax, %rax
	je	.L182
	movq	-8(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L182:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L181
	movq	-8(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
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
.L181:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L180
	movq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_352
.L180:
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
	testq	%rax, %rax
	je	.L186
	movq	-16(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L186:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L185
	movq	-16(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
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
.L185:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L184
	movq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_352
.L184:
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_352
.Lepi_352:
	leave
	ret
	.size	type_compatible, .-type_compatible
	.text
	.type	ty_void, @function
ty_void:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$16, %rsp
	movq	$1, %rax
	pushq	%rax
	movq	$312, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	xcalloc
	addq	$16, %rsp
	movq	%rax, -8(%rbp)
	movq	-8(%rbp), %rax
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
	jmp	.Lepi_353
.Lepi_353:
	leave
	ret
	.size	ty_void, .-ty_void
	.text
	.type	ty_bool, @function
ty_bool:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$16, %rsp
	movq	$1, %rax
	pushq	%rax
	movq	$312, %rax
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
	jmp	.Lepi_354
.Lepi_354:
	leave
	ret
	.size	ty_bool, .-ty_bool
	.text
	.type	ty_int, @function
ty_int:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$16, %rsp
	movq	$1, %rax
	pushq	%rax
	movq	$312, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	xcalloc
	addq	$16, %rsp
	movq	%rax, -8(%rbp)
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	$6, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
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
	movq	-8(%rbp), %rax
	jmp	.Lepi_355
.Lepi_355:
	leave
	ret
	.size	ty_int, .-ty_int
	.text
	.type	ty_uint, @function
ty_uint:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$16, %rsp
	movq	$1, %rax
	pushq	%rax
	movq	$312, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	xcalloc
	addq	$16, %rsp
	movq	%rax, -8(%rbp)
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	$7, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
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
	movq	-8(%rbp), %rax
	jmp	.Lepi_356
.Lepi_356:
	leave
	ret
	.size	ty_uint, .-ty_uint
	.text
	.type	ty_long, @function
ty_long:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$16, %rsp
	movq	$1, %rax
	pushq	%rax
	movq	$312, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	xcalloc
	addq	$16, %rsp
	movq	%rax, -8(%rbp)
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	$10, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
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
	movq	-8(%rbp), %rax
	jmp	.Lepi_357
.Lepi_357:
	leave
	ret
	.size	ty_long, .-ty_long
	.text
	.type	ty_ulong, @function
ty_ulong:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$16, %rsp
	movq	$1, %rax
	pushq	%rax
	movq	$312, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	xcalloc
	addq	$16, %rsp
	movq	%rax, -8(%rbp)
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	$11, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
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
	movq	-8(%rbp), %rax
	jmp	.Lepi_358
.Lepi_358:
	leave
	ret
	.size	ty_ulong, .-ty_ulong
	.text
	.type	ty_double, @function
ty_double:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$16, %rsp
	movq	$1, %rax
	pushq	%rax
	movq	$312, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	xcalloc
	addq	$16, %rsp
	movq	%rax, -8(%rbp)
	movq	-8(%rbp), %rax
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
	movq	-8(%rbp), %rax
	jmp	.Lepi_359
.Lepi_359:
	leave
	ret
	.size	ty_double, .-ty_double
	.text
	.type	ty_float4, @function
ty_float4:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$16, %rsp
	movq	$1, %rax
	pushq	%rax
	movq	$312, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	xcalloc
	addq	$16, %rsp
	movq	%rax, -8(%rbp)
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	$14, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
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
	movq	-8(%rbp), %rax
	jmp	.Lepi_360
.Lepi_360:
	leave
	ret
	.size	ty_float4, .-ty_float4
	.text
	.type	ty_half, @function
ty_half:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$16, %rsp
	movq	$1, %rax
	pushq	%rax
	movq	$312, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	xcalloc
	addq	$16, %rsp
	movq	%rax, -8(%rbp)
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	$15, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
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
	movq	-8(%rbp), %rax
	jmp	.Lepi_361
.Lepi_361:
	leave
	ret
	.size	ty_half, .-ty_half
	.text
	.type	ty_cplx, @function
ty_cplx:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$16, %rsp
	movq	$1, %rax
	pushq	%rax
	movq	$312, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	xcalloc
	addq	$16, %rsp
	movq	%rax, -8(%rbp)
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	$18, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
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
	movq	-8(%rbp), %rax
	addq	$16, %rax
	pushq	%rax
	subq	$8, %rsp
	movl	$0, %eax
	call	ty_double
	addq	$8, %rsp
	addq	$0, %rsp
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	-8(%rbp), %rax
	jmp	.Lepi_362
.Lepi_362:
	leave
	ret
	.size	ty_cplx, .-ty_cplx
	.text
	.type	ty_char, @function
ty_char:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$16, %rsp
	movq	$1, %rax
	pushq	%rax
	movq	$312, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	xcalloc
	addq	$16, %rsp
	movq	%rax, -8(%rbp)
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	$3, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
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
	movq	-8(%rbp), %rax
	jmp	.Lepi_363
.Lepi_363:
	leave
	ret
	.size	ty_char, .-ty_char
	.text
	.type	ty_charp, @function
ty_charp:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$16, %rsp
	movq	$1, %rax
	pushq	%rax
	movq	$312, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	xcalloc
	addq	$16, %rsp
	movq	%rax, -8(%rbp)
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	$19, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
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
	addq	$16, %rax
	pushq	%rax
	subq	$8, %rsp
	movl	$0, %eax
	call	ty_char
	addq	$8, %rsp
	addq	$0, %rsp
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	-8(%rbp), %rax
	jmp	.Lepi_364
.Lepi_364:
	leave
	ret
	.size	ty_charp, .-ty_charp
	.text
	.type	is_bitint, @function
is_bitint:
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
	je	.L187
	movq	-8(%rbp), %rax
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
.L187:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_365
.Lepi_365:
	leave
	ret
	.size	is_bitint, .-is_bitint
	.text
	.type	integer_common_type, @function
integer_common_type:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$64, %rsp
	movq	%rdi, %rax
	movq	%rax, -8(%rbp)
	movq	%rsi, %rax
	movq	%rax, -16(%rbp)
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	is_bitint
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, %rdx
	testq	%rdx, %rdx
	setne	%dl
	movzbq	%dl, %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L188
	movq	-8(%rbp), %rax
	addq	$36, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	jmp	.L189
.L188:
	movq	-8(%rbp), %rax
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
.L189:
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -24(%rbp)
	movq	-16(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	is_bitint
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, %rdx
	testq	%rdx, %rdx
	setne	%dl
	movzbq	%dl, %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L190
	movq	-16(%rbp), %rax
	addq	$36, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	jmp	.L191
.L190:
	movq	-16(%rbp), %rax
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
.L191:
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -32(%rbp)
	movslq	-24(%rbp), %rax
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
	jne	.L194
	movslq	-24(%rbp), %rax
	pushq	%rax
	movslq	-32(%rbp), %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L195
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	type_rank_for_promote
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
	call	type_rank_for_promote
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
.L195:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L194:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L193
	movq	-8(%rbp), %rax
	movq	%rax, -40(%rbp)
	leaq	-8(%rbp), %rax
	pushq	%rax
	movq	-16(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	leaq	-16(%rbp), %rax
	pushq	%rax
	movq	-40(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movslq	-24(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -48(%rbp)
	leaq	-24(%rbp), %rax
	pushq	%rax
	movslq	-32(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	leaq	-32(%rbp), %rax
	pushq	%rax
	movslq	-48(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
.L193:
	movq	-8(%rbp), %rax
	addq	$8, %rax
	movzbl	(%rax), %edx
	movq	%rdx, %rax
	pushq	%rax
	movq	-16(%rbp), %rax
	addq	$8, %rax
	movzbl	(%rax), %edx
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
	jne	.L199
	movq	-8(%rbp), %rax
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
.L199:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L198
	movslq	-24(%rbp), %rax
	pushq	%rax
	movslq	-32(%rbp), %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setg	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L198:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L197
	movq	-8(%rbp), %rax
	jmp	.Lepi_367
.L197:
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	is_bitint
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, %rdx
	testq	%rdx, %rdx
	setne	%dl
	movzbq	%dl, %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L202
	movq	-16(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	is_bitint
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, %rdx
	testq	%rdx, %rdx
	setne	%dl
	movzbq	%dl, %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L202:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L201
	movq	-16(%rbp), %rax
	jmp	.Lepi_367
.L201:
	movq	-8(%rbp), %rax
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
	je	.L204
	movl	$0, %eax
	call	ty_uint
	addq	$0, %rsp
	jmp	.Lepi_367
.L204:
	movq	-8(%rbp), %rax
	movslq	(%rax), %rdx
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
	je	.L206
	movl	$0, %eax
	call	ty_ulong
	addq	$0, %rsp
	jmp	.Lepi_367
.L206:
	movq	$1, %rax
	pushq	%rax
	movq	$312, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	xcalloc
	addq	$16, %rsp
	movq	%rax, -56(%rbp)
	movq	-56(%rbp), %rax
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
	movq	-56(%rbp), %rax
	pushq	%rax
	movq	$13, %rax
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
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, %rdx
	popq	%rax
	movb	%dl, (%rax)
	movq	%rdx, %rax
	movq	-56(%rbp), %rax
	jmp	.Lepi_367
.Lepi_367:
	leave
	ret
	.size	integer_common_type, .-integer_common_type
	.text
	.globl	usual_arith
	.type	usual_arith, @function
usual_arith:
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
	call	is_complex_type
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, %rdx
	testq	%rdx, %rdx
	setne	%dl
	movzbq	%dl, %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L209
	movq	-16(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	is_complex_type
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, %rdx
	testq	%rdx, %rdx
	setne	%dl
	movzbq	%dl, %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L209:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L208
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	is_complex_type
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, %rdx
	testq	%rdx, %rdx
	setne	%dl
	movzbq	%dl, %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L210
	movq	-8(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	jmp	.L211
.L210:
	movq	-8(%rbp), %rax
.L211:
	movq	%rax, -24(%rbp)
	movq	-16(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	is_complex_type
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, %rdx
	testq	%rdx, %rdx
	setne	%dl
	movzbq	%dl, %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L212
	movq	-16(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	jmp	.L213
.L212:
	movq	-16(%rbp), %rax
.L213:
	movq	%rax, -32(%rbp)
	movq	-24(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	xorq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L216
	movq	-32(%rbp), %rax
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
	jne	.L215
	movq	-24(%rbp), %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$14, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L215:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L214
	movq	-32(%rbp), %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$14, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L214:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, -40(%rbp)
	movq	$1, %rax
	pushq	%rax
	movq	$312, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	xcalloc
	addq	$16, %rsp
	movq	%rax, -48(%rbp)
	movq	-48(%rbp), %rax
	pushq	%rax
	movq	$18, %rax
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
	movq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, %rdx
	popq	%rax
	movb	%dl, (%rax)
	movq	%rdx, %rax
	movzbl	-40(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L217
	movq	-48(%rbp), %rax
	addq	$16, %rax
	pushq	%rax
	subq	$8, %rsp
	movl	$0, %eax
	call	ty_double
	addq	$8, %rsp
	addq	$0, %rsp
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	-48(%rbp), %rax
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
	jmp	.L218
.L217:
	movq	-48(%rbp), %rax
	addq	$16, %rax
	pushq	%rax
	subq	$8, %rsp
	movl	$0, %eax
	call	ty_float4
	addq	$8, %rsp
	addq	$0, %rsp
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	-48(%rbp), %rax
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
.L218:
	movq	-48(%rbp), %rax
	jmp	.Lepi_368
.L208:
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	is_floating_type
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, %rdx
	testq	%rdx, %rdx
	setne	%dl
	movzbq	%dl, %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L221
	movq	-16(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	is_floating_type
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, %rdx
	testq	%rdx, %rdx
	setne	%dl
	movzbq	%dl, %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L221:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L220
	movq	-8(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L225
	movq	-8(%rbp), %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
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
.L225:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L224
	movq	-16(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L226
	movq	-16(%rbp), %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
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
.L226:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L224:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L223
	movq	$1, %rax
	pushq	%rax
	movq	$312, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	xcalloc
	addq	$16, %rsp
	movq	%rax, -56(%rbp)
	movq	-56(%rbp), %rax
	pushq	%rax
	movq	$17, %rax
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
	movq	$16, %rax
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
	movq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, %rdx
	popq	%rax
	movb	%dl, (%rax)
	movq	%rdx, %rax
	movq	-56(%rbp), %rax
	jmp	.Lepi_368
.L223:
	movq	-8(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L230
	movq	-8(%rbp), %rax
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
.L230:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L229
	movq	-16(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L231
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
.L231:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L229:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L228
	movl	$0, %eax
	call	ty_double
	addq	$0, %rsp
	jmp	.Lepi_368
.L228:
	movq	-8(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L235
	movq	-8(%rbp), %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$14, %rax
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
	testq	%rax, %rax
	jne	.L234
	movq	-16(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L236
	movq	-16(%rbp), %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$14, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L236:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L234:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L233
	movl	$0, %eax
	call	ty_float4
	addq	$0, %rsp
	jmp	.Lepi_368
.L233:
	movl	$0, %eax
	call	ty_half
	addq	$0, %rsp
	jmp	.Lepi_368
.L220:
	movq	-8(%rbp), %rax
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
	testq	%rax, %rax
	je	.L239
	movq	-16(%rbp), %rax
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
.L239:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L238
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	-16(%rbp), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	integer_common_type
	addq	$16, %rsp
	jmp	.Lepi_368
.L238:
	movq	-8(%rbp), %rax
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
	testq	%rax, %rax
	je	.L240
	movq	-8(%rbp), %rax
	addq	$4, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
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
	je	.L242
	movq	$4, %rax
	jmp	.L243
.L242:
	movq	-8(%rbp), %rax
	addq	$4, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
.L243:
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	jmp	.L241
.L240:
	movq	$0, %rax
.L241:
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -64(%rbp)
	movq	-16(%rbp), %rax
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
	testq	%rax, %rax
	je	.L244
	movq	-16(%rbp), %rax
	addq	$4, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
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
	je	.L246
	movq	$4, %rax
	jmp	.L247
.L246:
	movq	-16(%rbp), %rax
	addq	$4, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
.L247:
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	jmp	.L245
.L244:
	movq	$0, %rax
.L245:
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -72(%rbp)
	movslq	-64(%rbp), %rax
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
	je	.L248
	movslq	-64(%rbp), %rax
	jmp	.L249
.L248:
	movslq	-72(%rbp), %rax
.L249:
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -80(%rbp)
	movq	-8(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L251
	movq	-8(%rbp), %rax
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
.L251:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L250
	movq	-16(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L252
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
.L252:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L250:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, -88(%rbp)
	movslq	-80(%rbp), %rax
	pushq	%rax
	movq	$4, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setle	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L254
	movzbl	-88(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L255
	movl	$0, %eax
	call	ty_uint
	addq	$0, %rsp
	jmp	.L256
.L255:
	movl	$0, %eax
	call	ty_int
	addq	$0, %rsp
.L256:
	jmp	.Lepi_368
.L254:
	movzbl	-88(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L257
	movl	$0, %eax
	call	ty_ulong
	addq	$0, %rsp
	jmp	.L258
.L257:
	movl	$0, %eax
	call	ty_long
	addq	$0, %rsp
.L258:
	jmp	.Lepi_368
.Lepi_368:
	leave
	ret
	.size	usual_arith, .-usual_arith
	.text
	.type	type_rank_for_promote, @function
type_rank_for_promote:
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
	je	.L260
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	jmp	.Lepi_369
.L260:
	movq	-8(%rbp), %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movabsq	$2, %rdx
	cmpq	%rdx, %rax
	je	.L262
	movabsq	$3, %rdx
	cmpq	%rdx, %rax
	je	.L263
	movabsq	$5, %rdx
	cmpq	%rdx, %rax
	je	.L264
	movabsq	$4, %rdx
	cmpq	%rdx, %rax
	je	.L265
	movabsq	$8, %rdx
	cmpq	%rdx, %rax
	je	.L266
	movabsq	$9, %rdx
	cmpq	%rdx, %rax
	je	.L267
	movabsq	$6, %rdx
	cmpq	%rdx, %rax
	je	.L268
	movabsq	$7, %rdx
	cmpq	%rdx, %rax
	je	.L269
	movabsq	$10, %rdx
	cmpq	%rdx, %rax
	je	.L270
	movabsq	$11, %rdx
	cmpq	%rdx, %rax
	je	.L271
	movabsq	$12, %rdx
	cmpq	%rdx, %rax
	je	.L272
	movabsq	$13, %rdx
	cmpq	%rdx, %rax
	je	.L273
	movabsq	$23, %rdx
	cmpq	%rdx, %rax
	je	.L274
	jmp	.L275
.L262:
.L263:
.L264:
.L265:
	movq	$1, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	jmp	.Lepi_369
.L266:
.L267:
	movq	$2, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	jmp	.Lepi_369
.L268:
.L269:
	movq	$3, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	jmp	.Lepi_369
.L270:
.L271:
	movq	$4, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	jmp	.Lepi_369
.L272:
.L273:
	movq	$5, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	jmp	.Lepi_369
.L274:
	movq	$3, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	jmp	.Lepi_369
.L275:
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	jmp	.Lepi_369
.L261:
.Lepi_369:
	leave
	ret
	.size	type_rank_for_promote, .-type_rank_for_promote
	.text
	.globl	integer_promote
	.type	integer_promote, @function
integer_promote:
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
	je	.L279
	movq	-8(%rbp), %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$23, %rax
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
	movq	-8(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L278:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L277
	leaq	-8(%rbp), %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
.L277:
	movq	-8(%rbp), %rax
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
	jne	.L282
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	is_bitint
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, %rdx
	testq	%rdx, %rdx
	setne	%dl
	movzbq	%dl, %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L282:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L281
	movq	-8(%rbp), %rax
	jmp	.Lepi_370
.L281:
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	type_rank_for_promote
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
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
	je	.L284
	movq	-8(%rbp), %rax
	jmp	.Lepi_370
.L284:
	movl	$0, %eax
	call	ty_int
	addq	$0, %rsp
	jmp	.Lepi_370
.Lepi_370:
	leave
	ret
	.size	integer_promote, .-integer_promote
	.text
	.type	compatible_function_types, @function
compatible_function_types:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$656, %rsp
	movq	%rdi, %rax
	movq	%rax, -8(%rbp)
	movq	%rsi, %rax
	movq	%rax, -16(%rbp)
	movq	-8(%rbp), %rax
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
	je	.L286
	movq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_372
.L286:
	movq	-8(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	xorq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L291
	movq	-16(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	xorq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L291:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L290
	movq	-8(%rbp), %rax
	addq	$56, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-16(%rbp), %rax
	addq	$56, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L290:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L289
	movq	-8(%rbp), %rax
	addq	$60, %rax
	movzbl	(%rax), %edx
	movq	%rdx, %rax
	pushq	%rax
	movq	-16(%rbp), %rax
	addq	$60, %rax
	movzbl	(%rax), %edx
	movq	%rdx, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L289:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L288
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_372
.L288:
	movq	-8(%rbp), %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-16(%rbp), %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	composite_object_type
	addq	$16, %rsp
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	xorq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L293
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_372
.L293:
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -24(%rbp)
.L294:
	movslq	-24(%rbp), %rax
	pushq	%rax
	movq	-8(%rbp), %rax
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
	je	.L295
	movslq	-24(%rbp), %rax
	movq	%rax, %rcx
	imulq	$8, %rcx, %rcx
	pushq	%rcx
	movq	-8(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	popq	%rcx
	addq	%rcx, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	movq	0(%rax), %rdx
	movq	%rdx, -336(%rbp)
	movq	8(%rax), %rdx
	movq	%rdx, -328(%rbp)
	movq	16(%rax), %rdx
	movq	%rdx, -320(%rbp)
	movq	24(%rax), %rdx
	movq	%rdx, -312(%rbp)
	movq	32(%rax), %rdx
	movq	%rdx, -304(%rbp)
	movq	40(%rax), %rdx
	movq	%rdx, -296(%rbp)
	movq	48(%rax), %rdx
	movq	%rdx, -288(%rbp)
	movq	56(%rax), %rdx
	movq	%rdx, -280(%rbp)
	movq	64(%rax), %rdx
	movq	%rdx, -272(%rbp)
	movq	72(%rax), %rdx
	movq	%rdx, -264(%rbp)
	movq	80(%rax), %rdx
	movq	%rdx, -256(%rbp)
	movq	88(%rax), %rdx
	movq	%rdx, -248(%rbp)
	movq	96(%rax), %rdx
	movq	%rdx, -240(%rbp)
	movq	104(%rax), %rdx
	movq	%rdx, -232(%rbp)
	movq	112(%rax), %rdx
	movq	%rdx, -224(%rbp)
	movq	120(%rax), %rdx
	movq	%rdx, -216(%rbp)
	movq	128(%rax), %rdx
	movq	%rdx, -208(%rbp)
	movq	136(%rax), %rdx
	movq	%rdx, -200(%rbp)
	movq	144(%rax), %rdx
	movq	%rdx, -192(%rbp)
	movq	152(%rax), %rdx
	movq	%rdx, -184(%rbp)
	movq	160(%rax), %rdx
	movq	%rdx, -176(%rbp)
	movq	168(%rax), %rdx
	movq	%rdx, -168(%rbp)
	movq	176(%rax), %rdx
	movq	%rdx, -160(%rbp)
	movq	184(%rax), %rdx
	movq	%rdx, -152(%rbp)
	movq	192(%rax), %rdx
	movq	%rdx, -144(%rbp)
	movq	200(%rax), %rdx
	movq	%rdx, -136(%rbp)
	movq	208(%rax), %rdx
	movq	%rdx, -128(%rbp)
	movq	216(%rax), %rdx
	movq	%rdx, -120(%rbp)
	movq	224(%rax), %rdx
	movq	%rdx, -112(%rbp)
	movq	232(%rax), %rdx
	movq	%rdx, -104(%rbp)
	movq	240(%rax), %rdx
	movq	%rdx, -96(%rbp)
	movq	248(%rax), %rdx
	movq	%rdx, -88(%rbp)
	movq	256(%rax), %rdx
	movq	%rdx, -80(%rbp)
	movq	264(%rax), %rdx
	movq	%rdx, -72(%rbp)
	movq	272(%rax), %rdx
	movq	%rdx, -64(%rbp)
	movq	280(%rax), %rdx
	movq	%rdx, -56(%rbp)
	movq	288(%rax), %rdx
	movq	%rdx, -48(%rbp)
	movq	296(%rax), %rdx
	movq	%rdx, -40(%rbp)
	movq	304(%rax), %rdx
	movq	%rdx, -32(%rbp)
	movslq	-24(%rbp), %rax
	movq	%rax, %rcx
	imulq	$8, %rcx, %rcx
	pushq	%rcx
	movq	-16(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	popq	%rcx
	addq	%rcx, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	movq	0(%rax), %rdx
	movq	%rdx, -648(%rbp)
	movq	8(%rax), %rdx
	movq	%rdx, -640(%rbp)
	movq	16(%rax), %rdx
	movq	%rdx, -632(%rbp)
	movq	24(%rax), %rdx
	movq	%rdx, -624(%rbp)
	movq	32(%rax), %rdx
	movq	%rdx, -616(%rbp)
	movq	40(%rax), %rdx
	movq	%rdx, -608(%rbp)
	movq	48(%rax), %rdx
	movq	%rdx, -600(%rbp)
	movq	56(%rax), %rdx
	movq	%rdx, -592(%rbp)
	movq	64(%rax), %rdx
	movq	%rdx, -584(%rbp)
	movq	72(%rax), %rdx
	movq	%rdx, -576(%rbp)
	movq	80(%rax), %rdx
	movq	%rdx, -568(%rbp)
	movq	88(%rax), %rdx
	movq	%rdx, -560(%rbp)
	movq	96(%rax), %rdx
	movq	%rdx, -552(%rbp)
	movq	104(%rax), %rdx
	movq	%rdx, -544(%rbp)
	movq	112(%rax), %rdx
	movq	%rdx, -536(%rbp)
	movq	120(%rax), %rdx
	movq	%rdx, -528(%rbp)
	movq	128(%rax), %rdx
	movq	%rdx, -520(%rbp)
	movq	136(%rax), %rdx
	movq	%rdx, -512(%rbp)
	movq	144(%rax), %rdx
	movq	%rdx, -504(%rbp)
	movq	152(%rax), %rdx
	movq	%rdx, -496(%rbp)
	movq	160(%rax), %rdx
	movq	%rdx, -488(%rbp)
	movq	168(%rax), %rdx
	movq	%rdx, -480(%rbp)
	movq	176(%rax), %rdx
	movq	%rdx, -472(%rbp)
	movq	184(%rax), %rdx
	movq	%rdx, -464(%rbp)
	movq	192(%rax), %rdx
	movq	%rdx, -456(%rbp)
	movq	200(%rax), %rdx
	movq	%rdx, -448(%rbp)
	movq	208(%rax), %rdx
	movq	%rdx, -440(%rbp)
	movq	216(%rax), %rdx
	movq	%rdx, -432(%rbp)
	movq	224(%rax), %rdx
	movq	%rdx, -424(%rbp)
	movq	232(%rax), %rdx
	movq	%rdx, -416(%rbp)
	movq	240(%rax), %rdx
	movq	%rdx, -408(%rbp)
	movq	248(%rax), %rdx
	movq	%rdx, -400(%rbp)
	movq	256(%rax), %rdx
	movq	%rdx, -392(%rbp)
	movq	264(%rax), %rdx
	movq	%rdx, -384(%rbp)
	movq	272(%rax), %rdx
	movq	%rdx, -376(%rbp)
	movq	280(%rax), %rdx
	movq	%rdx, -368(%rbp)
	movq	288(%rax), %rdx
	movq	%rdx, -360(%rbp)
	movq	296(%rax), %rdx
	movq	%rdx, -352(%rbp)
	movq	304(%rax), %rdx
	movq	%rdx, -344(%rbp)
	leaq	-336(%rbp), %rax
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
	leaq	-648(%rbp), %rax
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
	leaq	-336(%rbp), %rax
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
	leaq	-648(%rbp), %rax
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
	leaq	-336(%rbp), %rax
	pushq	%rax
	leaq	-648(%rbp), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	composite_object_type
	addq	$16, %rsp
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	xorq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L298
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_372
.L298:
.L296:
	leaq	-24(%rbp), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
	jmp	.L294
.L295:
	movq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_372
.Lepi_372:
	leave
	ret
	.size	compatible_function_types, .-compatible_function_types
	.text
	.type	function_pointer_type, @function
function_pointer_type:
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
	movq	$19, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	movq	-16(%rbp), %rax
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
	movq	-16(%rbp), %rax
	addq	$16, %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	-16(%rbp), %rax
	addq	$24, %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	-16(%rbp), %rax
	jmp	.Lepi_373
.Lepi_373:
	leave
	ret
	.size	function_pointer_type, .-function_pointer_type
	.text
	.type	conditional_operand_type, @function
conditional_operand_type:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$48, %rsp
	movq	%rdi, %rax
	movq	%rax, -8(%rbp)
	movq	%rsi, %rax
	movq	%rax, -16(%rbp)
	movq	-8(%rbp), %rax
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
	je	.L300
	movq	-8(%rbp), %rax
	addq	$56, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	sema_find_local
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, -24(%rbp)
	movq	-24(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L303
	movq	-24(%rbp), %rax
	addq	$40, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L303:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L302
	movq	-24(%rbp), %rax
	addq	$40, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	function_pointer_type
	addq	$8, %rsp
	addq	$8, %rsp
	jmp	.Lepi_374
.L302:
.L300:
	movq	-16(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L306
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
.L306:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L305
	movq	$1, %rax
	pushq	%rax
	movq	$312, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	xcalloc
	addq	$16, %rsp
	movq	%rax, -32(%rbp)
	movq	-32(%rbp), %rax
	pushq	%rax
	movq	$19, %rax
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
	movq	$8, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	movq	-32(%rbp), %rax
	addq	$16, %rax
	pushq	%rax
	movq	-16(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	-32(%rbp), %rax
	jmp	.Lepi_374
.L305:
	movq	-16(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	xorq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L309
	movq	-8(%rbp), %rax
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
.L309:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L308
	movq	-8(%rbp), %rax
	addq	$56, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	sema_find_func
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, -40(%rbp)
	movq	-40(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L312
	movq	-40(%rbp), %rax
	addq	$24, %rax
	movq	(%rax), %rdx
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
	movq	-40(%rbp), %rax
	addq	$24, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	function_pointer_type
	addq	$8, %rsp
	addq	$8, %rsp
	jmp	.Lepi_374
.L311:
.L308:
	movq	-16(%rbp), %rax
	jmp	.Lepi_374
.Lepi_374:
	leave
	ret
	.size	conditional_operand_type, .-conditional_operand_type
	.text
	.type	check_condition, @function
check_condition:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$16, %rsp
	movq	%rdi, %rax
	movq	%rax, -8(%rbp)
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	movl	$0, %eax
	call	infer
	addq	$8, %rsp
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	conditional_operand_type
	addq	$16, %rsp
	movq	%rax, -16(%rbp)
	movq	-16(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	is_scalar_type
	addq	$8, %rsp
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
	je	.L314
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
.L314:
.Lepi_376:
	leave
	ret
	.size	check_condition, .-check_condition
	.text
	.type	is_null_pointer_constant, @function
is_null_pointer_constant:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$16, %rsp
	movq	%rdi, %rax
	movq	%rax, -8(%rbp)
	movq	-8(%rbp), %rax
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
	testq	%rax, %rax
	je	.L316
	movq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_377
.L316:
	movq	-8(%rbp), %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$12, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L322
	movq	-8(%rbp), %rax
	addq	$24, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L322:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L321
	movq	-8(%rbp), %rax
	addq	$24, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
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
.L321:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L320
	movq	-8(%rbp), %rax
	addq	$24, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L320:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L319
	movq	-8(%rbp), %rax
	addq	$24, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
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
.L319:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L318
	leaq	-8(%rbp), %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	addq	$56, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
.L318:
	movq	-8(%rbp), %rax
	addq	$16, %rax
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
	testq	%rax, %rax
	je	.L324
	movq	-8(%rbp), %rax
	pushq	%rax
	leaq	-16(%rbp), %rax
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
.L324:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L323
	movq	-16(%rbp), %rax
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
.L323:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_377
.Lepi_377:
	leave
	ret
	.size	is_null_pointer_constant, .-is_null_pointer_constant
	.text
	.type	compatible_pointer_comparison, @function
compatible_pointer_comparison:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$672, %rsp
	movq	%rdi, %rax
	movq	%rax, -8(%rbp)
	movq	%rsi, %rax
	movq	%rax, -16(%rbp)
	movq	%rdx, %rax
	movq	%rax, -24(%rbp)
	movq	-8(%rbp), %rax
	addq	$56, %rax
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
	jne	.L325
	movq	-8(%rbp), %rax
	addq	$56, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$23, %rax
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
	movq	%rax, -32(%rbp)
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
	movq	%rax, -40(%rbp)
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
	movq	%rax, -48(%rbp)
	movzbl	-32(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L328
	movzbl	-40(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L330
	movq	-8(%rbp), %rax
	addq	$56, %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	is_null_pointer_constant
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, %rdx
	testq	%rdx, %rdx
	setne	%dl
	movzbq	%dl, %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L331
	movzbl	-48(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L332
	movq	-24(%rbp), %rax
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
.L332:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L331:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L330:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L329
	movzbl	-48(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L333
	movq	-8(%rbp), %rax
	addq	$56, %rax
	addq	$8, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	is_null_pointer_constant
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, %rdx
	testq	%rdx, %rdx
	setne	%dl
	movzbq	%dl, %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L334
	movzbl	-40(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L335
	movq	-16(%rbp), %rax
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
.L335:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L334:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L333:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L329:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L328:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L327
	movq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_378
.L327:
	movzbl	-40(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	xorq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L340
	movzbl	-48(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	xorq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L340:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L339
	movq	-16(%rbp), %rax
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
.L339:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L338
	movq	-24(%rbp), %rax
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
.L338:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L337
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_378
.L337:
	movq	-16(%rbp), %rax
	addq	$24, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L343
	movq	-24(%rbp), %rax
	addq	$24, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L343:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L342
	movzbl	-32(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L344
	movq	-16(%rbp), %rax
	addq	$24, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-24(%rbp), %rax
	addq	$24, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	compatible_function_types
	addq	$16, %rsp
	movq	%rax, %rdx
	testq	%rdx, %rdx
	setne	%dl
	movzbq	%dl, %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L344:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_378
.L342:
	movq	-16(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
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
	jne	.L347
	movq	-24(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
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
.L347:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L346
	movzbl	-32(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_378
.L346:
	movq	-16(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	movq	0(%rax), %rdx
	movq	%rdx, -360(%rbp)
	movq	8(%rax), %rdx
	movq	%rdx, -352(%rbp)
	movq	16(%rax), %rdx
	movq	%rdx, -344(%rbp)
	movq	24(%rax), %rdx
	movq	%rdx, -336(%rbp)
	movq	32(%rax), %rdx
	movq	%rdx, -328(%rbp)
	movq	40(%rax), %rdx
	movq	%rdx, -320(%rbp)
	movq	48(%rax), %rdx
	movq	%rdx, -312(%rbp)
	movq	56(%rax), %rdx
	movq	%rdx, -304(%rbp)
	movq	64(%rax), %rdx
	movq	%rdx, -296(%rbp)
	movq	72(%rax), %rdx
	movq	%rdx, -288(%rbp)
	movq	80(%rax), %rdx
	movq	%rdx, -280(%rbp)
	movq	88(%rax), %rdx
	movq	%rdx, -272(%rbp)
	movq	96(%rax), %rdx
	movq	%rdx, -264(%rbp)
	movq	104(%rax), %rdx
	movq	%rdx, -256(%rbp)
	movq	112(%rax), %rdx
	movq	%rdx, -248(%rbp)
	movq	120(%rax), %rdx
	movq	%rdx, -240(%rbp)
	movq	128(%rax), %rdx
	movq	%rdx, -232(%rbp)
	movq	136(%rax), %rdx
	movq	%rdx, -224(%rbp)
	movq	144(%rax), %rdx
	movq	%rdx, -216(%rbp)
	movq	152(%rax), %rdx
	movq	%rdx, -208(%rbp)
	movq	160(%rax), %rdx
	movq	%rdx, -200(%rbp)
	movq	168(%rax), %rdx
	movq	%rdx, -192(%rbp)
	movq	176(%rax), %rdx
	movq	%rdx, -184(%rbp)
	movq	184(%rax), %rdx
	movq	%rdx, -176(%rbp)
	movq	192(%rax), %rdx
	movq	%rdx, -168(%rbp)
	movq	200(%rax), %rdx
	movq	%rdx, -160(%rbp)
	movq	208(%rax), %rdx
	movq	%rdx, -152(%rbp)
	movq	216(%rax), %rdx
	movq	%rdx, -144(%rbp)
	movq	224(%rax), %rdx
	movq	%rdx, -136(%rbp)
	movq	232(%rax), %rdx
	movq	%rdx, -128(%rbp)
	movq	240(%rax), %rdx
	movq	%rdx, -120(%rbp)
	movq	248(%rax), %rdx
	movq	%rdx, -112(%rbp)
	movq	256(%rax), %rdx
	movq	%rdx, -104(%rbp)
	movq	264(%rax), %rdx
	movq	%rdx, -96(%rbp)
	movq	272(%rax), %rdx
	movq	%rdx, -88(%rbp)
	movq	280(%rax), %rdx
	movq	%rdx, -80(%rbp)
	movq	288(%rax), %rdx
	movq	%rdx, -72(%rbp)
	movq	296(%rax), %rdx
	movq	%rdx, -64(%rbp)
	movq	304(%rax), %rdx
	movq	%rdx, -56(%rbp)
	movq	-24(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	movq	0(%rax), %rdx
	movq	%rdx, -672(%rbp)
	movq	8(%rax), %rdx
	movq	%rdx, -664(%rbp)
	movq	16(%rax), %rdx
	movq	%rdx, -656(%rbp)
	movq	24(%rax), %rdx
	movq	%rdx, -648(%rbp)
	movq	32(%rax), %rdx
	movq	%rdx, -640(%rbp)
	movq	40(%rax), %rdx
	movq	%rdx, -632(%rbp)
	movq	48(%rax), %rdx
	movq	%rdx, -624(%rbp)
	movq	56(%rax), %rdx
	movq	%rdx, -616(%rbp)
	movq	64(%rax), %rdx
	movq	%rdx, -608(%rbp)
	movq	72(%rax), %rdx
	movq	%rdx, -600(%rbp)
	movq	80(%rax), %rdx
	movq	%rdx, -592(%rbp)
	movq	88(%rax), %rdx
	movq	%rdx, -584(%rbp)
	movq	96(%rax), %rdx
	movq	%rdx, -576(%rbp)
	movq	104(%rax), %rdx
	movq	%rdx, -568(%rbp)
	movq	112(%rax), %rdx
	movq	%rdx, -560(%rbp)
	movq	120(%rax), %rdx
	movq	%rdx, -552(%rbp)
	movq	128(%rax), %rdx
	movq	%rdx, -544(%rbp)
	movq	136(%rax), %rdx
	movq	%rdx, -536(%rbp)
	movq	144(%rax), %rdx
	movq	%rdx, -528(%rbp)
	movq	152(%rax), %rdx
	movq	%rdx, -520(%rbp)
	movq	160(%rax), %rdx
	movq	%rdx, -512(%rbp)
	movq	168(%rax), %rdx
	movq	%rdx, -504(%rbp)
	movq	176(%rax), %rdx
	movq	%rdx, -496(%rbp)
	movq	184(%rax), %rdx
	movq	%rdx, -488(%rbp)
	movq	192(%rax), %rdx
	movq	%rdx, -480(%rbp)
	movq	200(%rax), %rdx
	movq	%rdx, -472(%rbp)
	movq	208(%rax), %rdx
	movq	%rdx, -464(%rbp)
	movq	216(%rax), %rdx
	movq	%rdx, -456(%rbp)
	movq	224(%rax), %rdx
	movq	%rdx, -448(%rbp)
	movq	232(%rax), %rdx
	movq	%rdx, -440(%rbp)
	movq	240(%rax), %rdx
	movq	%rdx, -432(%rbp)
	movq	248(%rax), %rdx
	movq	%rdx, -424(%rbp)
	movq	256(%rax), %rdx
	movq	%rdx, -416(%rbp)
	movq	264(%rax), %rdx
	movq	%rdx, -408(%rbp)
	movq	272(%rax), %rdx
	movq	%rdx, -400(%rbp)
	movq	280(%rax), %rdx
	movq	%rdx, -392(%rbp)
	movq	288(%rax), %rdx
	movq	%rdx, -384(%rbp)
	movq	296(%rax), %rdx
	movq	%rdx, -376(%rbp)
	movq	304(%rax), %rdx
	movq	%rdx, -368(%rbp)
	leaq	-360(%rbp), %rax
	addq	$12, %rax
	pushq	%rax
	leaq	-672(%rbp), %rax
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
	movq	%rax, %rdx
	movl	%edx, %edx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	leaq	-360(%rbp), %rax
	pushq	%rax
	leaq	-672(%rbp), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	composite_object_type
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
	jmp	.Lepi_378
.Lepi_378:
	leave
	ret
	.size	compatible_pointer_comparison, .-compatible_pointer_comparison
	.text
	.type	check_scalar_conversion, @function
check_scalar_conversion:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$48, %rsp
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
	je	.L349
	jmp	.Lepi_379
.L349:
.L350:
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
	je	.L351
	movq	-16(%rbp), %rax
	addq	$56, %rax
	addq	$8, %rax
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
	je	.L353
	jmp	.Lepi_379
.L353:
	leaq	-16(%rbp), %rax
	pushq	%rax
	movq	$0, %rax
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
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	leaq	-24(%rbp), %rax
	pushq	%rax
	movq	-16(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	jmp	.L350
.L351:
	leaq	-24(%rbp), %rax
	pushq	%rax
	movq	-16(%rbp), %rax
	pushq	%rax
	movq	-24(%rbp), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	subq	$8, %rsp
	movl	$0, %eax
	call	conditional_operand_type
	addq	$8, %rsp
	addq	$16, %rsp
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	-24(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	xorq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L355
	jmp	.Lepi_379
.L355:
	movq	-8(%rbp), %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$19, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L357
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
	testq	%rax, %rax
	je	.L361
	movq	-8(%rbp), %rax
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
.L361:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L360
	movq	-8(%rbp), %rax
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
	testq	%rax, %rax
	jne	.L363
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	is_floating_type
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, %rdx
	testq	%rdx, %rdx
	setne	%dl
	movzbq	%dl, %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L363:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L362
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	is_complex_type
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, %rdx
	testq	%rdx, %rdx
	setne	%dl
	movzbq	%dl, %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L362:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L360:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L359
	movq	-16(%rbp), %rax
	addq	$4, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-16(%rbp), %rax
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
.L359:
	jmp	.Lepi_379
.L357:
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
	je	.L365
	jmp	.Lepi_379
.L365:
	movq	-16(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	is_null_pointer_constant
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, %rdx
	testq	%rdx, %rdx
	setne	%dl
	movzbq	%dl, %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L367
	jmp	.Lepi_379
.L367:
	movq	-24(%rbp), %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$19, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L369
	movq	-16(%rbp), %rax
	addq	$4, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-16(%rbp), %rax
	addq	$8, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	leaq	.LC53(%rip), %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	diag_error
	addq	$8, %rsp
	addq	$24, %rsp
	jmp	.Lepi_379
.L369:
	movq	-24(%rbp), %rax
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
	je	.L371
	jmp	.Lepi_379
.L371:
	movq	-8(%rbp), %rax
	addq	$24, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L374
	movq	-24(%rbp), %rax
	addq	$24, %rax
	movq	(%rax), %rdx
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
	movq	-8(%rbp), %rax
	addq	$24, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-24(%rbp), %rax
	addq	$24, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	compatible_function_types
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
	je	.L376
	movq	-16(%rbp), %rax
	addq	$4, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-16(%rbp), %rax
	addq	$8, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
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
.L376:
	jmp	.Lepi_379
.L373:
	movq	-8(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, -32(%rbp)
	movq	-24(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, -40(%rbp)
	movq	-40(%rbp), %rax
	addq	$12, %rax
	movl	(%rax), %edx
	movq	%rdx, %rax
	pushq	%rax
	movq	-32(%rbp), %rax
	addq	$12, %rax
	movl	(%rax), %edx
	movq	%rdx, %rax
	notq	%rax
	movq	%rax, %rdx
	movl	%edx, %edx
	movq	%rdx, %rax
	movq	%rax, %rcx
	popq	%rax
	movl	%eax, %eax
	movl	%ecx, %ecx
	andq	%rcx, %rax
	movq	%rax, %rdx
	movl	%edx, %edx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L378
	movq	-16(%rbp), %rax
	addq	$4, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-16(%rbp), %rax
	addq	$8, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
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
	jmp	.Lepi_379
.L378:
	movq	-32(%rbp), %rax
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
	jne	.L381
	movq	-40(%rbp), %rax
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
.L381:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L380
	jmp	.Lepi_379
.L380:
	movq	-32(%rbp), %rax
	addq	$12, %rax
	movl	(%rax), %edx
	movq	%rdx, %rax
	pushq	%rax
	movq	-40(%rbp), %rax
	addq	$12, %rax
	movl	(%rax), %edx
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
	movq	%rax, -48(%rbp)
	movq	-32(%rbp), %rax
	pushq	%rax
	movl	-48(%rbp), %eax
	movq	%rax, %rdx
	movl	%edx, %edx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	type_add_qualifiers
	addq	$16, %rsp
	pushq	%rax
	movq	-40(%rbp), %rax
	pushq	%rax
	movl	-48(%rbp), %eax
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
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	composite_object_type
	addq	$16, %rsp
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	xorq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L383
	movq	-16(%rbp), %rax
	addq	$4, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-16(%rbp), %rax
	addq	$8, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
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
	call	diag_warn
	addq	$8, %rsp
	addq	$24, %rsp
.L383:
.Lepi_379:
	leave
	ret
	.size	check_scalar_conversion, .-check_scalar_conversion
	.text
	.type	check_argument_conversions, @function
check_argument_conversions:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$48, %rsp
	movq	%rdi, %rax
	movq	%rax, -8(%rbp)
	movq	%rsi, %rax
	movq	%rax, -16(%rbp)
	movq	%rdx, %rax
	movq	%rax, -24(%rbp)
	movq	-16(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	xorq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L385
	jmp	.Lepi_380
.L385:
	movq	-8(%rbp), %rax
	addq	$56, %rax
	addq	$24, %rax
	pushq	%rax
	movq	-16(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	-8(%rbp), %rax
	addq	$56, %rax
	addq	$32, %rax
	pushq	%rax
	movslq	-24(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	movq	-8(%rbp), %rax
	addq	$56, %rax
	addq	$16, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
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
	je	.L386
	movq	-8(%rbp), %rax
	addq	$56, %rax
	addq	$16, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	jmp	.L387
.L386:
	movslq	-24(%rbp), %rax
.L387:
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -32(%rbp)
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -40(%rbp)
.L388:
	movslq	-40(%rbp), %rax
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
	je	.L389
	movslq	-40(%rbp), %rax
	movq	%rax, %rcx
	imulq	$8, %rcx, %rcx
	pushq	%rcx
	movq	-8(%rbp), %rax
	addq	$56, %rax
	addq	$8, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	popq	%rcx
	addq	%rcx, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, -48(%rbp)
	movslq	-40(%rbp), %rax
	movq	%rax, %rcx
	imulq	$8, %rcx, %rcx
	pushq	%rcx
	movq	-16(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-48(%rbp), %rax
	pushq	%rax
	movq	-48(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	check_scalar_conversion
	addq	$8, %rsp
	addq	$24, %rsp
.L390:
	leaq	-40(%rbp), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
	jmp	.L388
.L389:
.Lepi_380:
	leave
	ret
	.size	check_argument_conversions, .-check_argument_conversions
	.text
	.type	check_indirect_call, @function
check_indirect_call:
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
	testq	%rax, %rax
	je	.L393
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
.L393:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L391
	movq	-16(%rbp), %rax
	addq	$24, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	jmp	.L392
.L391:
	movq	$0, %rax
.L392:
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
	je	.L395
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
	movl	$0, %eax
	call	ty_int
	addq	$0, %rsp
	jmp	.Lepi_381
.L395:
	movq	-8(%rbp), %rax
	addq	$56, %rax
	addq	$16, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -32(%rbp)
	movslq	-32(%rbp), %rax
	pushq	%rax
	movq	-24(%rbp), %rax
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
	jne	.L398
	movq	-24(%rbp), %rax
	addq	$60, %rax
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
	je	.L399
	movslq	-32(%rbp), %rax
	pushq	%rax
	movq	-24(%rbp), %rax
	addq	$56, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setg	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L399:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L398:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L397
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
	leaq	.LC58(%rip), %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	diag_error
	addq	$8, %rsp
	addq	$24, %rsp
.L397:
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	-24(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-24(%rbp), %rax
	addq	$56, %rax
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
	call	check_argument_conversions
	addq	$8, %rsp
	addq	$24, %rsp
	movq	-24(%rbp), %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	jmp	.Lepi_381
.Lepi_381:
	leave
	ret
	.size	check_indirect_call, .-check_indirect_call
	.text
	.type	is_const_object, @function
is_const_object:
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
	je	.L401
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_382
.L401:
	movq	-8(%rbp), %rax
	addq	$12, %rax
	movl	(%rax), %edx
	movq	%rdx, %rax
	pushq	%rax
	movq	$1, %rax
	movq	%rax, %rcx
	popq	%rax
	movl	%eax, %eax
	movl	%ecx, %ecx
	andq	%rcx, %rax
	movq	%rax, %rdx
	movl	%edx, %edx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L403
	movq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_382
.L403:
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
	je	.L405
	movq	-8(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	is_const_object
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, %rdx
	testq	%rdx, %rdx
	setne	%dl
	movzbq	%dl, %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_382
.L405:
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	find_aggregate_def
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, -16(%rbp)
	movq	-16(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L407
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -24(%rbp)
.L408:
	movslq	-24(%rbp), %rax
	pushq	%rax
	movq	-16(%rbp), %rax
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
	je	.L409
	movslq	-24(%rbp), %rax
	movq	%rax, %rcx
	imulq	$40, %rcx, %rcx
	pushq	%rcx
	movq	-16(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	popq	%rcx
	addq	%rcx, %rax
	addq	$8, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	is_const_object
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, %rdx
	testq	%rdx, %rdx
	setne	%dl
	movzbq	%dl, %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L412
	movq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_382
.L412:
.L410:
	leaq	-24(%rbp), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
	jmp	.L408
.L409:
.L407:
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_382
.Lepi_382:
	leave
	ret
	.size	is_const_object, .-is_const_object
	.text
	.type	has_evaluated_array_bound, @function
has_evaluated_array_bound:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$16, %rsp
	movq	%rdi, %rax
	movq	%rax, -8(%rbp)
.L413:
	movq	-8(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L416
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
.L416:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L414
	movq	-8(%rbp), %rax
	addq	$304, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L419
	movq	-8(%rbp), %rax
	addq	$304, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	addq	$32, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L419:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L418
	movq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_384
.L418:
.L415:
	leaq	-8(%rbp), %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	jmp	.L413
.L414:
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_384
.Lepi_384:
	leave
	ret
	.size	has_evaluated_array_bound, .-has_evaluated_array_bound
	.text
	.type	points_to_complete_object, @function
points_to_complete_object:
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
	jne	.L423
	movq	-8(%rbp), %rax
	addq	$24, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L423:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L422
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
.L422:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L421
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_385
.L421:
	movq	-8(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	field_size_public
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
	setg	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L424
	movq	-8(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	has_evaluated_array_bound
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, %rdx
	testq	%rdx, %rdx
	setne	%dl
	movzbq	%dl, %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L424:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_385
.Lepi_385:
	leave
	ret
	.size	points_to_complete_object, .-points_to_complete_object
	.text
	.type	check_initializer_item, @function
check_initializer_item:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$48, %rsp
	movq	%rdi, %rax
	movq	%rax, -8(%rbp)
	movq	%rsi, %rax
	movq	%rax, -16(%rbp)
	movq	-16(%rbp), %rax
	addq	$12, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rcx
	imulq	$24, %rcx, %rcx
	pushq	%rcx
	movq	-16(%rbp), %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	popq	%rcx
	addq	%rcx, %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, -24(%rbp)
	movq	-24(%rbp), %rax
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
	je	.L425
	movq	$0, -40(%rbp)
	movq	$0, -32(%rbp)
	movq	-24(%rbp), %rax
	addq	$56, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	leaq	-40(%rbp), %rax
	movq	%rdx, (%rax)
	movq	-24(%rbp), %rax
	addq	$56, %rax
	addq	$8, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	leaq	-32(%rbp), %rax
	movl	%edx, (%rax)
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	leaq	-28(%rbp), %rax
	movl	%edx, (%rax)
	movq	-16(%rbp), %rax
	addq	$12, %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
	movq	-8(%rbp), %rax
	pushq	%rax
	leaq	-40(%rbp), %rax
	pushq	%rax
	movq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	check_initializer_items
	addq	$8, %rsp
	addq	$24, %rsp
	jmp	.L426
.L425:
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
	je	.L430
	movq	-24(%rbp), %rax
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
	jne	.L431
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
.L431:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L430:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L429
	movq	-8(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	field_size_public
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-24(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	movl	$0, %eax
	call	field_size_public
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
.L429:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L427
	movq	-16(%rbp), %rax
	addq	$12, %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
	jmp	.L428
.L427:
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
	testq	%rax, %rax
	je	.L436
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
.L436:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L435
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
.L435:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L434
	movq	-24(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L437
	movq	-24(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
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
	jne	.L438
	movq	-24(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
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
.L438:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L437:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L434:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L432
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	-24(%rbp), %rax
	pushq	%rax
	movq	-24(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	check_scalar_conversion
	addq	$8, %rsp
	addq	$24, %rsp
	movq	-16(%rbp), %rax
	addq	$12, %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
	jmp	.L433
.L432:
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	-16(%rbp), %rax
	pushq	%rax
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	check_initializer_items
	addq	$8, %rsp
	addq	$24, %rsp
.L433:
.L428:
.L426:
.Lepi_388:
	leave
	ret
	.size	check_initializer_item, .-check_initializer_item
	.text
	.type	check_initializer_items, @function
check_initializer_items:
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
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	xorq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L441
	movq	-16(%rbp), %rax
	addq	$12, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-16(%rbp), %rax
	addq	$8, %rax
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
.L441:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L440
	jmp	.Lepi_389
.L440:
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	find_aggregate_def
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, -32(%rbp)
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
	testq	%rax, %rax
	je	.L444
	movq	-32(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	xorq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L444:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L443
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	-16(%rbp), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	check_initializer_item
	addq	$16, %rsp
	jmp	.Lepi_389
.L443:
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -40(%rbp)
	movq	-16(%rbp), %rax
	addq	$12, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -48(%rbp)
.L445:
	movq	-16(%rbp), %rax
	addq	$12, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-16(%rbp), %rax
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
	je	.L446
	movq	-16(%rbp), %rax
	addq	$12, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rcx
	imulq	$24, %rcx, %rcx
	pushq	%rcx
	movq	-16(%rbp), %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	popq	%rcx
	addq	%rcx, %rax
	movq	%rax, -56(%rbp)
	movzbl	-24(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	xorq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L450
	movq	-16(%rbp), %rax
	addq	$12, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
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
.L450:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L449
	movq	-56(%rbp), %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L451
	movq	-56(%rbp), %rax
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
.L451:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L449:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L448
	jmp	.L446
.L448:
	movslq	-40(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -64(%rbp)
	movq	$0, %rax
	movq	%rax, -72(%rbp)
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
	je	.L452
	movzbl	-24(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L456
	movq	-56(%rbp), %rax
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
.L456:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L455
	leaq	-64(%rbp), %rax
	pushq	%rax
	movq	-56(%rbp), %rax
	addq	$8, %rax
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
.L455:
	movzbl	-24(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L460
	movq	-56(%rbp), %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L460:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L459
	movq	-8(%rbp), %rax
	addq	$32, %rax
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
	je	.L461
	movslq	-64(%rbp), %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	addq	$32, %rax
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
.L461:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L459:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L458
	jmp	.L446
.L458:
	leaq	-72(%rbp), %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	jmp	.L453
.L452:
	movzbl	-24(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L464
	movq	-56(%rbp), %rax
	movq	(%rax), %rdx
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
	leaq	-64(%rbp), %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	-56(%rbp), %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	leaq	-80(%rbp), %rax
	pushq	%rax
	leaq	-72(%rbp), %rax
	pushq	%rax
	leaq	-88(%rbp), %rax
	pushq	%rax
	movq	32(%rsp), %rdi
	movq	24(%rsp), %rsi
	movq	16(%rsp), %rdx
	movq	8(%rsp), %rcx
	movq	0(%rsp), %r8
	movl	$0, %eax
	call	struct_field_index
	addq	$40, %rsp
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
	jmp	.L463
.L462:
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
	je	.L465
	movq	$1, %rax
	jmp	.L466
.L465:
	movq	-32(%rbp), %rax
	addq	$24, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
.L466:
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -96(%rbp)
.L467:
	movslq	-64(%rbp), %rax
	pushq	%rax
	movslq	-96(%rbp), %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setl	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L471
	movslq	-64(%rbp), %rax
	pushq	%rax
	movq	-32(%rbp), %rax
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
.L471:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L470
	movq	$0, %rax
	movq	%rax, %rcx
	pushq	%rcx
	movslq	-64(%rbp), %rax
	movq	%rax, %rcx
	imulq	$40, %rcx, %rcx
	pushq	%rcx
	movq	-32(%rbp), %rax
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
	xorq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L470:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L469
	movslq	-64(%rbp), %rax
	movq	%rax, %rcx
	imulq	$40, %rcx, %rcx
	pushq	%rcx
	movq	-32(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	popq	%rcx
	addq	%rcx, %rax
	addq	$8, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	find_aggregate_def
	addq	$8, %rsp
	addq	$8, %rsp
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	xorq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L469:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L468
	leaq	-64(%rbp), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
	jmp	.L467
.L468:
	movslq	-64(%rbp), %rax
	pushq	%rax
	movslq	-96(%rbp), %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setge	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L475
	movslq	-64(%rbp), %rax
	pushq	%rax
	movq	-32(%rbp), %rax
	addq	$24, %rax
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
.L475:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L474
	movzbl	-24(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L476
	movq	-56(%rbp), %rax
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
.L476:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L474:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L473
	jmp	.L446
.L473:
	leaq	-72(%rbp), %rax
	pushq	%rax
	movslq	-64(%rbp), %rax
	movq	%rax, %rcx
	imulq	$40, %rcx, %rcx
	pushq	%rcx
	movq	-32(%rbp), %rax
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
.L463:
.L453:
	movq	-72(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	xorq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L479
	movslq	-64(%rbp), %rax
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
.L479:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L478
	jmp	.L446
.L478:
	movq	-16(%rbp), %rax
	addq	$12, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -104(%rbp)
	movq	-72(%rbp), %rax
	pushq	%rax
	movq	-16(%rbp), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	check_initializer_item
	addq	$16, %rsp
	movq	-16(%rbp), %rax
	addq	$12, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movslq	-104(%rbp), %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L481
	jmp	.L446
.L481:
	leaq	-40(%rbp), %rax
	pushq	%rax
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
	je	.L482
	movq	-32(%rbp), %rax
	addq	$24, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	jmp	.L483
.L482:
	movslq	-64(%rbp), %rax
	pushq	%rax
	movq	$1, %rax
	movq	%rax, %rcx
	popq	%rax
	addq	%rcx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
.L483:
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
	jmp	.L445
.L446:
.Lepi_389:
	leave
	ret
	.size	check_initializer_items, .-check_initializer_items
	.text
	.type	check_initializer, @function
check_initializer:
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
	call	infer
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, -24(%rbp)
	movq	-8(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L486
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
.L486:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L484
	movq	$0, -40(%rbp)
	movq	$0, -32(%rbp)
	movq	-16(%rbp), %rax
	addq	$56, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	leaq	-40(%rbp), %rax
	movq	%rdx, (%rax)
	movq	-16(%rbp), %rax
	addq	$56, %rax
	addq	$8, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	leaq	-32(%rbp), %rax
	movl	%edx, (%rax)
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	leaq	-28(%rbp), %rax
	movl	%edx, (%rax)
	movq	-8(%rbp), %rax
	pushq	%rax
	leaq	-40(%rbp), %rax
	pushq	%rax
	movq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	check_initializer_items
	addq	$8, %rsp
	addq	$24, %rsp
	jmp	.L485
.L484:
	movq	-8(%rbp), %rax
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
	call	check_scalar_conversion
	addq	$8, %rsp
	addq	$24, %rsp
.L485:
.Lepi_390:
	leave
	ret
	.size	check_initializer, .-check_initializer
	.text
	.globl	compound_base_op
	.type	compound_base_op, @function
compound_base_op:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$16, %rsp
	movq	%rdi, %rax
	movq	%rax, -8(%rbp)
	movslq	-8(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movabsq	$8, %rdx
	cmpq	%rdx, %rax
	je	.L488
	movabsq	$9, %rdx
	cmpq	%rdx, %rax
	je	.L489
	movabsq	$10, %rdx
	cmpq	%rdx, %rax
	je	.L490
	jmp	.L491
.L488:
	movq	$24, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	jmp	.Lepi_391
.L489:
	movq	$25, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	jmp	.Lepi_391
.L490:
	movq	$26, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	jmp	.Lepi_391
.L491:
	movslq	-8(%rbp), %rax
	pushq	%rax
	movq	$1, %rax
	movq	%rax, %rcx
	popq	%rax
	subq	%rcx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$11, %rax
	movq	%rax, %rcx
	popq	%rax
	addq	%rcx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	jmp	.Lepi_391
.L487:
.Lepi_391:
	leave
	ret
	.size	compound_base_op, .-compound_base_op
	.text
	.type	infer_binary, @function
infer_binary:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$688, %rsp
	movq	%rdi, %rax
	movq	%rax, -8(%rbp)
	movq	-8(%rbp), %rax
	addq	$56, %rax
	movslq	(%rax), %rdx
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
	je	.L493
	movq	-8(%rbp), %rax
	addq	$56, %rax
	addq	$8, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	infer
	addq	$8, %rsp
	addq	$8, %rsp
	movq	-8(%rbp), %rax
	addq	$16, %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	addq	$56, %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	movl	$0, %eax
	call	infer
	addq	$8, %rsp
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	jmp	.Lepi_392
.L493:
	movq	-8(%rbp), %rax
	addq	$56, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -16(%rbp)
	movslq	-16(%rbp), %rax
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
	jne	.L496
	movslq	-16(%rbp), %rax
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
.L496:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L495
	movq	-8(%rbp), %rax
	addq	$56, %rax
	addq	$8, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	check_condition
	addq	$8, %rsp
	addq	$8, %rsp
	movq	-8(%rbp), %rax
	addq	$56, %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	check_condition
	addq	$8, %rsp
	addq	$8, %rsp
	movq	-8(%rbp), %rax
	addq	$16, %rax
	pushq	%rax
	subq	$8, %rsp
	movl	$0, %eax
	call	ty_int
	addq	$8, %rsp
	addq	$0, %rsp
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	jmp	.Lepi_392
.L495:
	movq	-8(%rbp), %rax
	addq	$56, %rax
	addq	$8, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	infer
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, -24(%rbp)
	movq	-8(%rbp), %rax
	addq	$56, %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	infer
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, -32(%rbp)
	movslq	-16(%rbp), %rax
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
	jne	.L503
	movslq	-16(%rbp), %rax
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
.L503:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L502
	movslq	-16(%rbp), %rax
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
.L502:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L501
	movslq	-16(%rbp), %rax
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
.L501:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L500
	movslq	-16(%rbp), %rax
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
.L500:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L499
	movslq	-16(%rbp), %rax
	pushq	%rax
	movq	$23, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L499:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L498
	leaq	-24(%rbp), %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	addq	$56, %rax
	addq	$8, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-24(%rbp), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	subq	$8, %rsp
	movl	$0, %eax
	call	conditional_operand_type
	addq	$8, %rsp
	addq	$16, %rsp
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	leaq	-32(%rbp), %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	addq	$56, %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-32(%rbp), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	subq	$8, %rsp
	movl	$0, %eax
	call	conditional_operand_type
	addq	$8, %rsp
	addq	$16, %rsp
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	-24(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	is_scalar_type
	addq	$8, %rsp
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
	jne	.L506
	movq	-32(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	is_scalar_type
	addq	$8, %rsp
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
.L506:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L505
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
	movl	$0, %eax
	call	ty_int
	addq	$0, %rsp
	jmp	.Lepi_392
.L505:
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
	testq	%rax, %rax
	jne	.L510
	movq	-32(%rbp), %rax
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
.L510:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L509
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	-24(%rbp), %rax
	pushq	%rax
	movq	-32(%rbp), %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	compatible_pointer_comparison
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
.L509:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L508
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
.L508:
	movq	-24(%rbp), %rax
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
	testq	%rax, %rax
	je	.L513
	movq	-32(%rbp), %rax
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
.L513:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L512
	movq	-8(%rbp), %rax
	addq	$56, %rax
	addq	$24, %rax
	pushq	%rax
	movq	-24(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	movl	$0, %eax
	call	integer_promote
	addq	$8, %rsp
	pushq	%rax
	movq	-32(%rbp), %rax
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
.L512:
	movq	-8(%rbp), %rax
	addq	$16, %rax
	pushq	%rax
	subq	$8, %rsp
	movl	$0, %eax
	call	ty_int
	addq	$8, %rsp
	addq	$0, %rsp
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	-8(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	jmp	.Lepi_392
.L498:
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
	je	.L517
	movslq	-16(%rbp), %rax
	pushq	%rax
	movq	$10, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setle	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L517:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L516
	movq	-24(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	is_const_object
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, %rdx
	testq	%rdx, %rdx
	setne	%dl
	movzbq	%dl, %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L516:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L515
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
	leaq	.LC61(%rip), %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	diag_error
	addq	$8, %rsp
	addq	$24, %rsp
.L515:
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
	je	.L519
	movq	-24(%rbp), %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	addq	$56, %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-32(%rbp), %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	check_scalar_conversion
	addq	$8, %rsp
	addq	$24, %rsp
	movq	-24(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L522
	movq	-24(%rbp), %rax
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
	jne	.L523
	movq	-24(%rbp), %rax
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
.L523:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L522:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L521
	movq	-24(%rbp), %rax
	pushq	%rax
	movq	-32(%rbp), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	type_compatible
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
	je	.L525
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
	leaq	.LC62(%rip), %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	diag_error
	addq	$8, %rsp
	addq	$24, %rsp
.L525:
	movq	-8(%rbp), %rax
	addq	$16, %rax
	pushq	%rax
	movq	-24(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	-8(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	jmp	.Lepi_392
.L521:
	movq	-24(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	is_scalar_type
	addq	$8, %rsp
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
	je	.L527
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
	leaq	.LC63(%rip), %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	diag_error
	addq	$8, %rsp
	addq	$24, %rsp
.L527:
	movq	-8(%rbp), %rax
	addq	$16, %rax
	pushq	%rax
	movq	-24(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	-8(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	jmp	.Lepi_392
.L519:
	movslq	-16(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -40(%rbp)
	movslq	-16(%rbp), %rax
	pushq	%rax
	movq	$1, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setge	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L530
	movslq	-16(%rbp), %rax
	pushq	%rax
	movq	$10, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setle	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L530:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L529
	leaq	-40(%rbp), %rax
	pushq	%rax
	movslq	-16(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	movl	$0, %eax
	call	compound_base_op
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
	movq	-24(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L533
	movq	-24(%rbp), %rax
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
.L533:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L532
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
.L532:
.L529:
	movslq	-40(%rbp), %rax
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
	jne	.L536
	movslq	-40(%rbp), %rax
	pushq	%rax
	movq	$12, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L536:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L535
	movslq	-16(%rbp), %rax
	pushq	%rax
	movslq	-40(%rbp), %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L538
	leaq	-24(%rbp), %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	addq	$56, %rax
	addq	$8, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-24(%rbp), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	subq	$8, %rsp
	movl	$0, %eax
	call	conditional_operand_type
	addq	$8, %rsp
	addq	$16, %rsp
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	leaq	-32(%rbp), %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	addq	$56, %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-32(%rbp), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	subq	$8, %rsp
	movl	$0, %eax
	call	conditional_operand_type
	addq	$8, %rsp
	addq	$16, %rsp
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
.L538:
	movq	-24(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L539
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
.L539:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, -48(%rbp)
	movq	-32(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L540
	movq	-32(%rbp), %rax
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
.L540:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, -56(%rbp)
	movzbl	-48(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L543
	movzbl	-56(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L543:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L542
	movzbl	-48(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L547
	movq	-24(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	points_to_complete_object
	addq	$8, %rsp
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
.L547:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L546
	movzbl	-56(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L548
	movq	-32(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	points_to_complete_object
	addq	$8, %rsp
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
.L548:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L546:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L545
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
	leaq	.LC65(%rip), %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	diag_error
	addq	$8, %rsp
	addq	$24, %rsp
	movq	-8(%rbp), %rax
	addq	$16, %rax
	pushq	%rax
	subq	$8, %rsp
	movl	$0, %eax
	call	ty_int
	addq	$8, %rsp
	addq	$0, %rsp
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	jmp	.Lepi_392
.L545:
	movslq	-40(%rbp), %rax
	pushq	%rax
	movq	$12, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L552
	movzbl	-48(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L552:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L551
	movzbl	-56(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L551:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L550
	movq	-24(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	movq	0(%rax), %rdx
	movq	%rdx, -368(%rbp)
	movq	8(%rax), %rdx
	movq	%rdx, -360(%rbp)
	movq	16(%rax), %rdx
	movq	%rdx, -352(%rbp)
	movq	24(%rax), %rdx
	movq	%rdx, -344(%rbp)
	movq	32(%rax), %rdx
	movq	%rdx, -336(%rbp)
	movq	40(%rax), %rdx
	movq	%rdx, -328(%rbp)
	movq	48(%rax), %rdx
	movq	%rdx, -320(%rbp)
	movq	56(%rax), %rdx
	movq	%rdx, -312(%rbp)
	movq	64(%rax), %rdx
	movq	%rdx, -304(%rbp)
	movq	72(%rax), %rdx
	movq	%rdx, -296(%rbp)
	movq	80(%rax), %rdx
	movq	%rdx, -288(%rbp)
	movq	88(%rax), %rdx
	movq	%rdx, -280(%rbp)
	movq	96(%rax), %rdx
	movq	%rdx, -272(%rbp)
	movq	104(%rax), %rdx
	movq	%rdx, -264(%rbp)
	movq	112(%rax), %rdx
	movq	%rdx, -256(%rbp)
	movq	120(%rax), %rdx
	movq	%rdx, -248(%rbp)
	movq	128(%rax), %rdx
	movq	%rdx, -240(%rbp)
	movq	136(%rax), %rdx
	movq	%rdx, -232(%rbp)
	movq	144(%rax), %rdx
	movq	%rdx, -224(%rbp)
	movq	152(%rax), %rdx
	movq	%rdx, -216(%rbp)
	movq	160(%rax), %rdx
	movq	%rdx, -208(%rbp)
	movq	168(%rax), %rdx
	movq	%rdx, -200(%rbp)
	movq	176(%rax), %rdx
	movq	%rdx, -192(%rbp)
	movq	184(%rax), %rdx
	movq	%rdx, -184(%rbp)
	movq	192(%rax), %rdx
	movq	%rdx, -176(%rbp)
	movq	200(%rax), %rdx
	movq	%rdx, -168(%rbp)
	movq	208(%rax), %rdx
	movq	%rdx, -160(%rbp)
	movq	216(%rax), %rdx
	movq	%rdx, -152(%rbp)
	movq	224(%rax), %rdx
	movq	%rdx, -144(%rbp)
	movq	232(%rax), %rdx
	movq	%rdx, -136(%rbp)
	movq	240(%rax), %rdx
	movq	%rdx, -128(%rbp)
	movq	248(%rax), %rdx
	movq	%rdx, -120(%rbp)
	movq	256(%rax), %rdx
	movq	%rdx, -112(%rbp)
	movq	264(%rax), %rdx
	movq	%rdx, -104(%rbp)
	movq	272(%rax), %rdx
	movq	%rdx, -96(%rbp)
	movq	280(%rax), %rdx
	movq	%rdx, -88(%rbp)
	movq	288(%rax), %rdx
	movq	%rdx, -80(%rbp)
	movq	296(%rax), %rdx
	movq	%rdx, -72(%rbp)
	movq	304(%rax), %rdx
	movq	%rdx, -64(%rbp)
	movq	-32(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	movq	0(%rax), %rdx
	movq	%rdx, -680(%rbp)
	movq	8(%rax), %rdx
	movq	%rdx, -672(%rbp)
	movq	16(%rax), %rdx
	movq	%rdx, -664(%rbp)
	movq	24(%rax), %rdx
	movq	%rdx, -656(%rbp)
	movq	32(%rax), %rdx
	movq	%rdx, -648(%rbp)
	movq	40(%rax), %rdx
	movq	%rdx, -640(%rbp)
	movq	48(%rax), %rdx
	movq	%rdx, -632(%rbp)
	movq	56(%rax), %rdx
	movq	%rdx, -624(%rbp)
	movq	64(%rax), %rdx
	movq	%rdx, -616(%rbp)
	movq	72(%rax), %rdx
	movq	%rdx, -608(%rbp)
	movq	80(%rax), %rdx
	movq	%rdx, -600(%rbp)
	movq	88(%rax), %rdx
	movq	%rdx, -592(%rbp)
	movq	96(%rax), %rdx
	movq	%rdx, -584(%rbp)
	movq	104(%rax), %rdx
	movq	%rdx, -576(%rbp)
	movq	112(%rax), %rdx
	movq	%rdx, -568(%rbp)
	movq	120(%rax), %rdx
	movq	%rdx, -560(%rbp)
	movq	128(%rax), %rdx
	movq	%rdx, -552(%rbp)
	movq	136(%rax), %rdx
	movq	%rdx, -544(%rbp)
	movq	144(%rax), %rdx
	movq	%rdx, -536(%rbp)
	movq	152(%rax), %rdx
	movq	%rdx, -528(%rbp)
	movq	160(%rax), %rdx
	movq	%rdx, -520(%rbp)
	movq	168(%rax), %rdx
	movq	%rdx, -512(%rbp)
	movq	176(%rax), %rdx
	movq	%rdx, -504(%rbp)
	movq	184(%rax), %rdx
	movq	%rdx, -496(%rbp)
	movq	192(%rax), %rdx
	movq	%rdx, -488(%rbp)
	movq	200(%rax), %rdx
	movq	%rdx, -480(%rbp)
	movq	208(%rax), %rdx
	movq	%rdx, -472(%rbp)
	movq	216(%rax), %rdx
	movq	%rdx, -464(%rbp)
	movq	224(%rax), %rdx
	movq	%rdx, -456(%rbp)
	movq	232(%rax), %rdx
	movq	%rdx, -448(%rbp)
	movq	240(%rax), %rdx
	movq	%rdx, -440(%rbp)
	movq	248(%rax), %rdx
	movq	%rdx, -432(%rbp)
	movq	256(%rax), %rdx
	movq	%rdx, -424(%rbp)
	movq	264(%rax), %rdx
	movq	%rdx, -416(%rbp)
	movq	272(%rax), %rdx
	movq	%rdx, -408(%rbp)
	movq	280(%rax), %rdx
	movq	%rdx, -400(%rbp)
	movq	288(%rax), %rdx
	movq	%rdx, -392(%rbp)
	movq	296(%rax), %rdx
	movq	%rdx, -384(%rbp)
	movq	304(%rax), %rdx
	movq	%rdx, -376(%rbp)
	leaq	-368(%rbp), %rax
	addq	$12, %rax
	pushq	%rax
	leaq	-680(%rbp), %rax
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
	movq	%rax, %rdx
	movl	%edx, %edx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	leaq	-368(%rbp), %rax
	pushq	%rax
	leaq	-680(%rbp), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	composite_object_type
	addq	$16, %rsp
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	xorq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L554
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
	leaq	.LC66(%rip), %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	diag_error
	addq	$8, %rsp
	addq	$24, %rsp
.L554:
	movq	-8(%rbp), %rax
	addq	$16, %rax
	pushq	%rax
	subq	$8, %rsp
	movl	$0, %eax
	call	ty_long
	addq	$8, %rsp
	addq	$0, %rsp
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	jmp	.Lepi_392
.L550:
	movzbl	-48(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L557
	movq	-32(%rbp), %rax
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
.L557:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L556
	movq	-8(%rbp), %rax
	addq	$16, %rax
	pushq	%rax
	movq	-24(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	jmp	.Lepi_392
.L556:
	movslq	-40(%rbp), %rax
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
	je	.L561
	movzbl	-56(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L561:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L560
	movq	-24(%rbp), %rax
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
.L560:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L559
	movq	-8(%rbp), %rax
	addq	$16, %rax
	pushq	%rax
	movq	-32(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	jmp	.Lepi_392
.L559:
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
	movq	-8(%rbp), %rax
	addq	$16, %rax
	pushq	%rax
	subq	$8, %rsp
	movl	$0, %eax
	call	ty_int
	addq	$8, %rsp
	addq	$0, %rsp
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	jmp	.Lepi_392
.L542:
.L535:
	movslq	-40(%rbp), %rax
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
	jne	.L564
	movslq	-40(%rbp), %rax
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
.L564:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L563
	movq	-24(%rbp), %rax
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
	jne	.L567
	movq	-32(%rbp), %rax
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
.L567:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L566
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
.L566:
	movq	-8(%rbp), %rax
	addq	$56, %rax
	addq	$24, %rax
	pushq	%rax
	movq	-24(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	movl	$0, %eax
	call	integer_promote
	addq	$8, %rsp
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	-8(%rbp), %rax
	addq	$16, %rax
	pushq	%rax
	movslq	-16(%rbp), %rax
	pushq	%rax
	movslq	-40(%rbp), %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L568
	movq	-8(%rbp), %rax
	addq	$56, %rax
	addq	$24, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	jmp	.L569
.L568:
	movq	-24(%rbp), %rax
.L569:
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	-8(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	jmp	.Lepi_392
.L563:
	movq	-24(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	is_scalar_type
	addq	$8, %rsp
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
	jne	.L572
	movq	-32(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	is_scalar_type
	addq	$8, %rsp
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
.L572:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L571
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
	movq	-8(%rbp), %rax
	addq	$16, %rax
	pushq	%rax
	subq	$8, %rsp
	movl	$0, %eax
	call	ty_int
	addq	$8, %rsp
	addq	$0, %rsp
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	-8(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	jmp	.Lepi_392
.L571:
	movslq	-40(%rbp), %rax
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
	testq	%rax, %rax
	jne	.L576
	movslq	-40(%rbp), %rax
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
.L576:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L575
	movslq	-40(%rbp), %rax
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
.L575:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L574
	movq	-24(%rbp), %rax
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
	jne	.L579
	movq	-32(%rbp), %rax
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
.L579:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L578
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
.L578:
.L574:
	movq	-24(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	integer_promote
	addq	$8, %rsp
	addq	$8, %rsp
	pushq	%rax
	movq	-32(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	movl	$0, %eax
	call	integer_promote
	addq	$8, %rsp
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	usual_arith
	addq	$16, %rsp
	movq	%rax, -688(%rbp)
	movq	-8(%rbp), %rax
	addq	$56, %rax
	addq	$24, %rax
	pushq	%rax
	movq	-688(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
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
	jne	.L582
	movslq	-16(%rbp), %rax
	pushq	%rax
	movq	$1, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setge	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L583
	movslq	-16(%rbp), %rax
	pushq	%rax
	movq	$10, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setle	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L583:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L582:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L580
	movq	-8(%rbp), %rax
	addq	$16, %rax
	pushq	%rax
	movq	-24(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	jmp	.L581
.L580:
	movq	-8(%rbp), %rax
	addq	$16, %rax
	pushq	%rax
	movq	-688(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
.L581:
	movq	-8(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	jmp	.Lepi_392
.Lepi_392:
	leave
	ret
	.size	infer_binary, .-infer_binary
	.text
	.type	infer_unary, @function
infer_unary:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$112, %rsp
	movq	%rdi, %rax
	movq	%rax, -8(%rbp)
	movq	-8(%rbp), %rax
	addq	$56, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -16(%rbp)
	movslq	-16(%rbp), %rax
	pushq	%rax
	movq	$33, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L588
	movslq	-16(%rbp), %rax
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
.L588:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L587
	movslq	-16(%rbp), %rax
	pushq	%rax
	movq	$37, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L587:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L586
	movslq	-16(%rbp), %rax
	pushq	%rax
	movq	$38, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L586:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L585
	movq	-8(%rbp), %rax
	addq	$56, %rax
	addq	$8, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	infer
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, -24(%rbp)
	movq	-24(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	is_const_object
	addq	$8, %rsp
	addq	$8, %rsp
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
	leaq	.LC61(%rip), %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	diag_error
	addq	$8, %rsp
	addq	$24, %rsp
.L590:
	movq	-24(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	is_scalar_type
	addq	$8, %rsp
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
	je	.L592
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
.L592:
	movq	-8(%rbp), %rax
	addq	$56, %rax
	addq	$8, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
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
	je	.L597
	movq	-8(%rbp), %rax
	addq	$56, %rax
	addq	$8, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	movslq	(%rax), %rdx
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
.L597:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L596
	movq	-8(%rbp), %rax
	addq	$56, %rax
	addq	$8, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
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
.L596:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L595
	movq	-8(%rbp), %rax
	addq	$56, %rax
	addq	$8, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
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
	je	.L598
	movq	-8(%rbp), %rax
	addq	$56, %rax
	addq	$8, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	addq	$56, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$36, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L598:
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
	testq	%rax, %rax
	je	.L594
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
.L594:
	movq	-8(%rbp), %rax
	addq	$16, %rax
	pushq	%rax
	movq	-24(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	-8(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	jmp	.Lepi_393
.L585:
	movslq	-16(%rbp), %rax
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
	je	.L600
	movq	-8(%rbp), %rax
	addq	$56, %rax
	addq	$8, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	infer
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, -32(%rbp)
	movq	-8(%rbp), %rax
	addq	$56, %rax
	addq	$8, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, -40(%rbp)
	movq	-40(%rbp), %rax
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
	je	.L601
	movq	-40(%rbp), %rax
	addq	$56, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	sema_find_var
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
	jne	.L605
	movq	-48(%rbp), %rax
	addq	$40, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L605:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L604
	movq	-40(%rbp), %rax
	pushq	%rax
	movq	-32(%rbp), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	conditional_operand_type
	addq	$16, %rsp
	movq	%rax, -56(%rbp)
	movq	-56(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L608
	movq	-56(%rbp), %rax
	addq	$24, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L608:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L607
	movq	-8(%rbp), %rax
	addq	$16, %rax
	pushq	%rax
	movq	-56(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	jmp	.Lepi_393
.L607:
.L604:
	jmp	.L602
.L601:
	movq	-40(%rbp), %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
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
	je	.L613
	movq	-40(%rbp), %rax
	addq	$56, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$36, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L613:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L612
	movq	-32(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L612:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L611
	movq	-32(%rbp), %rax
	addq	$24, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L611:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L610
	movq	-8(%rbp), %rax
	addq	$16, %rax
	pushq	%rax
	movq	-32(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	jmp	.Lepi_393
.L610:
.L602:
	movq	-40(%rbp), %rax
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
	testq	%rax, %rax
	je	.L616
	movq	-40(%rbp), %rax
	addq	$56, %rax
	addq	$20, %rax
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
.L616:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L615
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
	leaq	.LC73(%rip), %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	diag_error
	addq	$8, %rsp
	addq	$24, %rsp
.L615:
	movq	-8(%rbp), %rax
	addq	$56, %rax
	addq	$8, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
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
	je	.L619
	movq	-8(%rbp), %rax
	addq	$56, %rax
	addq	$8, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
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
.L619:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L618
	movq	-8(%rbp), %rax
	addq	$56, %rax
	addq	$8, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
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
	pushq	%rax
	movq	-8(%rbp), %rax
	addq	$56, %rax
	addq	$8, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	addq	$4, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	addq	$56, %rax
	addq	$8, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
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
	call	object_type_at
	addq	$8, %rsp
	addq	$24, %rsp
	movq	%rax, -72(%rbp)
	movq	-72(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L622
	movq	-72(%rbp), %rax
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
.L622:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L621
	leaq	-32(%rbp), %rax
	pushq	%rax
	movq	-72(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
.L621:
.L618:
	movq	$1, %rax
	pushq	%rax
	movq	$312, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	xcalloc
	addq	$16, %rsp
	movq	%rax, -80(%rbp)
	movq	-80(%rbp), %rax
	pushq	%rax
	movq	$19, %rax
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
	movq	$8, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	movq	-80(%rbp), %rax
	addq	$16, %rax
	pushq	%rax
	movq	-32(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	-8(%rbp), %rax
	addq	$16, %rax
	pushq	%rax
	movq	-80(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	-8(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	jmp	.Lepi_393
.L600:
	movslq	-16(%rbp), %rax
	pushq	%rax
	movq	$36, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L624
	movq	-8(%rbp), %rax
	addq	$56, %rax
	addq	$8, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	addq	$56, %rax
	addq	$8, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	movl	$0, %eax
	call	infer
	addq	$8, %rsp
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	conditional_operand_type
	addq	$16, %rsp
	movq	%rax, -88(%rbp)
	movq	-88(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	xorq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L627
	movq	-88(%rbp), %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$19, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L627:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L626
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
	leaq	.LC74(%rip), %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	diag_error
	addq	$8, %rsp
	addq	$24, %rsp
	movq	-8(%rbp), %rax
	addq	$16, %rax
	pushq	%rax
	subq	$8, %rsp
	movl	$0, %eax
	call	ty_int
	addq	$8, %rsp
	addq	$0, %rsp
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	-8(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	jmp	.Lepi_393
.L626:
	movq	-8(%rbp), %rax
	addq	$16, %rax
	pushq	%rax
	movq	-88(%rbp), %rax
	addq	$24, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L628
	movq	-88(%rbp), %rax
	jmp	.L629
.L628:
	movq	-88(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L630
	movq	-88(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	jmp	.L631
.L630:
	subq	$8, %rsp
	movl	$0, %eax
	call	ty_char
	addq	$8, %rsp
	addq	$0, %rsp
.L631:
.L629:
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	-8(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	jmp	.Lepi_393
.L624:
	movslq	-16(%rbp), %rax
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
	je	.L633
	movq	-8(%rbp), %rax
	addq	$56, %rax
	addq	$8, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	check_condition
	addq	$8, %rsp
	addq	$8, %rsp
	movq	-8(%rbp), %rax
	addq	$16, %rax
	pushq	%rax
	subq	$8, %rsp
	movl	$0, %eax
	call	ty_int
	addq	$8, %rsp
	addq	$0, %rsp
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	jmp	.Lepi_393
.L633:
	movslq	-16(%rbp), %rax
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
	jne	.L636
	movslq	-16(%rbp), %rax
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
.L636:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L635
	movq	-8(%rbp), %rax
	addq	$56, %rax
	addq	$8, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	infer
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, -96(%rbp)
	movq	-96(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	is_scalar_type
	addq	$8, %rsp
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
	je	.L638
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
	leaq	.LC75(%rip), %rax
	pushq	%rax
	movslq	-16(%rbp), %rax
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
	je	.L639
	movq	$45, %rax
	jmp	.L640
.L639:
	movq	$43, %rax
.L640:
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
	call	diag_error
	addq	$32, %rsp
.L638:
	movq	-8(%rbp), %rax
	addq	$16, %rax
	pushq	%rax
	movq	-96(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	movl	$0, %eax
	call	integer_promote
	addq	$8, %rsp
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	-8(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	jmp	.Lepi_393
.L635:
	movslq	-16(%rbp), %rax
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
	je	.L642
	movq	-8(%rbp), %rax
	addq	$56, %rax
	addq	$8, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	infer
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, -104(%rbp)
	movq	-104(%rbp), %rax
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
	je	.L644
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
.L644:
	movq	-8(%rbp), %rax
	addq	$16, %rax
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
	movq	-8(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	jmp	.Lepi_393
.L642:
	movq	-8(%rbp), %rax
	addq	$16, %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	addq	$56, %rax
	addq	$8, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	movl	$0, %eax
	call	infer
	addq	$8, %rsp
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	-8(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	jmp	.Lepi_393
.Lepi_393:
	leave
	ret
	.size	infer_unary, .-infer_unary
	.text
	.type	infer, @function
infer:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$1200, %rsp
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
	je	.L646
	movl	$0, %eax
	call	ty_int
	addq	$0, %rsp
	jmp	.Lepi_394
.L646:
	movq	-8(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L648
	movq	-8(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	jmp	.Lepi_394
.L648:
	movq	-8(%rbp), %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movabsq	$0, %rdx
	cmpq	%rdx, %rax
	je	.L650
	movabsq	$1, %rdx
	cmpq	%rdx, %rax
	je	.L651
	movabsq	$2, %rdx
	cmpq	%rdx, %rax
	je	.L652
	movabsq	$3, %rdx
	cmpq	%rdx, %rax
	je	.L653
	movabsq	$5, %rdx
	cmpq	%rdx, %rax
	je	.L654
	movabsq	$19, %rdx
	cmpq	%rdx, %rax
	je	.L655
	movabsq	$16, %rdx
	cmpq	%rdx, %rax
	je	.L656
	movabsq	$4, %rdx
	cmpq	%rdx, %rax
	je	.L657
	movabsq	$18, %rdx
	cmpq	%rdx, %rax
	je	.L658
	movabsq	$17, %rdx
	cmpq	%rdx, %rax
	je	.L659
	movabsq	$22, %rdx
	cmpq	%rdx, %rax
	je	.L660
	movabsq	$28, %rdx
	cmpq	%rdx, %rax
	je	.L661
	movabsq	$27, %rdx
	cmpq	%rdx, %rax
	je	.L662
	movabsq	$26, %rdx
	cmpq	%rdx, %rax
	je	.L663
	movabsq	$23, %rdx
	cmpq	%rdx, %rax
	je	.L664
	movabsq	$24, %rdx
	cmpq	%rdx, %rax
	je	.L665
	movabsq	$20, %rdx
	cmpq	%rdx, %rax
	je	.L666
	movabsq	$21, %rdx
	cmpq	%rdx, %rax
	je	.L667
	movabsq	$6, %rdx
	cmpq	%rdx, %rax
	je	.L668
	movabsq	$7, %rdx
	cmpq	%rdx, %rax
	je	.L669
	movabsq	$8, %rdx
	cmpq	%rdx, %rax
	je	.L670
	movabsq	$9, %rdx
	cmpq	%rdx, %rax
	je	.L671
	movabsq	$10, %rdx
	cmpq	%rdx, %rax
	je	.L672
	movabsq	$11, %rdx
	cmpq	%rdx, %rax
	je	.L673
	movabsq	$12, %rdx
	cmpq	%rdx, %rax
	je	.L674
	movabsq	$14, %rdx
	cmpq	%rdx, %rax
	je	.L675
	movabsq	$13, %rdx
	cmpq	%rdx, %rax
	je	.L676
	jmp	.L677
.L650:
	movq	-8(%rbp), %rax
	addq	$16, %rax
	pushq	%rax
	subq	$8, %rsp
	movl	$0, %eax
	call	ty_int
	addq	$8, %rsp
	addq	$0, %rsp
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	-8(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	jmp	.Lepi_394
.L651:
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
	je	.L679
	movq	-8(%rbp), %rax
	addq	$16, %rax
	pushq	%rax
	subq	$8, %rsp
	movl	$0, %eax
	call	ty_double
	addq	$8, %rsp
	addq	$0, %rsp
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
.L679:
	movq	-8(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	jmp	.Lepi_394
.L652:
	movq	-8(%rbp), %rax
	addq	$16, %rax
	pushq	%rax
	subq	$8, %rsp
	movl	$0, %eax
	call	ty_int
	addq	$8, %rsp
	addq	$0, %rsp
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	-8(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	jmp	.Lepi_394
.L653:
	movq	-8(%rbp), %rax
	addq	$56, %rax
	addq	$8, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -16(%rbp)
	movq	$1, %rax
	pushq	%rax
	movq	$312, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	xcalloc
	addq	$16, %rsp
	movq	%rax, -24(%rbp)
	movq	-24(%rbp), %rax
	pushq	%rax
	movq	$20, %rax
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
	movslq	-16(%rbp), %rax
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
	movq	-24(%rbp), %rax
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
	movq	-24(%rbp), %rax
	addq	$16, %rax
	pushq	%rax
	subq	$8, %rsp
	movl	$0, %eax
	call	ty_char
	addq	$8, %rsp
	addq	$0, %rsp
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	-24(%rbp), %rax
	addq	$32, %rax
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
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	movq	-8(%rbp), %rax
	addq	$16, %rax
	pushq	%rax
	movq	-24(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	-24(%rbp), %rax
	jmp	.Lepi_394
.L654:
	movq	-8(%rbp), %rax
	addq	$16, %rax
	pushq	%rax
	subq	$8, %rsp
	movl	$0, %eax
	call	ty_int
	addq	$8, %rsp
	addq	$0, %rsp
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	-8(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	jmp	.Lepi_394
.L655:
	movq	$1, %rax
	pushq	%rax
	movq	$312, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	xcalloc
	addq	$16, %rsp
	movq	%rax, -32(%rbp)
	movq	-32(%rbp), %rax
	pushq	%rax
	movq	$19, %rax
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
	movq	$8, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	movq	-32(%rbp), %rax
	addq	$16, %rax
	pushq	%rax
	movq	$0, %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	-8(%rbp), %rax
	addq	$16, %rax
	pushq	%rax
	movq	-32(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	-32(%rbp), %rax
	jmp	.Lepi_394
.L656:
	movq	$0, %rax
	movq	%rax, -40(%rbp)
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -48(%rbp)
.L680:
	movslq	-48(%rbp), %rax
	pushq	%rax
	movq	-8(%rbp), %rax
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
	je	.L681
	movslq	-48(%rbp), %rax
	movq	%rax, %rcx
	imulq	$24, %rcx, %rcx
	pushq	%rcx
	movq	-8(%rbp), %rax
	addq	$56, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	popq	%rcx
	addq	%rcx, %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	infer
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, -56(%rbp)
	movq	-56(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L685
	movq	-40(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	xorq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L685:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L684
	leaq	-40(%rbp), %rax
	pushq	%rax
	movq	-56(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
.L684:
.L682:
	leaq	-48(%rbp), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
	jmp	.L680
.L681:
	movq	-8(%rbp), %rax
	addq	$16, %rax
	pushq	%rax
	movq	-40(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L686
	movq	-40(%rbp), %rax
	jmp	.L687
.L686:
	subq	$8, %rsp
	movl	$0, %eax
	call	ty_int
	addq	$8, %rsp
	addq	$0, %rsp
.L687:
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	-8(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	jmp	.Lepi_394
.L657:
	movq	g_inferred_name(%rip), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L690
	movq	-8(%rbp), %rax
	addq	$56, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	g_inferred_name(%rip), %rax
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
.L690:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L689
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
	leaq	.LC77(%rip), %rax
	pushq	%rax
	movq	g_inferred_name(%rip), %rax
	pushq	%rax
	movq	24(%rsp), %rdi
	movq	16(%rsp), %rsi
	movq	8(%rsp), %rdx
	movq	0(%rsp), %rcx
	movl	$0, %eax
	call	diag_error
	addq	$32, %rsp
	movq	-8(%rbp), %rax
	addq	$16, %rax
	pushq	%rax
	subq	$8, %rsp
	movl	$0, %eax
	call	ty_int
	addq	$8, %rsp
	addq	$0, %rsp
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	-8(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	jmp	.Lepi_394
.L689:
	movq	-8(%rbp), %rax
	addq	$56, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	sema_find_var
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, -64(%rbp)
	movq	-64(%rbp), %rax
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
	call	object_type_at
	addq	$8, %rsp
	addq	$24, %rsp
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
	je	.L692
	movq	-8(%rbp), %rax
	addq	$56, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	sema_find_func_pub
	addq	$8, %rsp
	addq	$8, %rsp
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L694
	movq	-8(%rbp), %rax
	addq	$16, %rax
	pushq	%rax
	movq	$0, %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	-8(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	jmp	.Lepi_394
.L694:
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
	leaq	.LC78(%rip), %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	addq	$56, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	24(%rsp), %rdi
	movq	16(%rsp), %rsi
	movq	8(%rsp), %rdx
	movq	0(%rsp), %rcx
	movl	$0, %eax
	call	diag_error
	addq	$32, %rsp
	movq	-8(%rbp), %rax
	addq	$16, %rax
	pushq	%rax
	subq	$8, %rsp
	movl	$0, %eax
	call	ty_int
	addq	$8, %rsp
	addq	$0, %rsp
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	-8(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	jmp	.Lepi_394
.L692:
	movq	-8(%rbp), %rax
	addq	$48, %rax
	pushq	%rax
	movq	-64(%rbp), %rax
	addq	$80, %rax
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
	movq	-72(%rbp), %rax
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
	je	.L696
	movq	$1, %rax
	pushq	%rax
	movq	$312, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	xcalloc
	addq	$16, %rsp
	movq	%rax, -80(%rbp)
	movq	-80(%rbp), %rax
	pushq	%rax
	movq	$19, %rax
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
	movq	$8, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	movq	-80(%rbp), %rax
	addq	$16, %rax
	pushq	%rax
	movq	-72(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	-8(%rbp), %rax
	addq	$16, %rax
	pushq	%rax
	movq	-80(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	-8(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	jmp	.Lepi_394
.L696:
	movq	-8(%rbp), %rax
	addq	$16, %rax
	pushq	%rax
	movq	-72(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	-8(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	jmp	.Lepi_394
.L658:
	movq	-8(%rbp), %rax
	addq	$24, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, -88(%rbp)
	leaq	.LC79(%rip), %rax
	pushq	%rax
	movq	-88(%rbp), %rax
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
	call	var_add_local
	addq	$8, %rsp
	addq	$24, %rsp
	movq	%rax, -96(%rbp)
	movq	-96(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L698
	movq	-8(%rbp), %rax
	addq	$48, %rax
	pushq	%rax
	movq	-96(%rbp), %rax
	addq	$80, %rax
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
.L698:
	movq	-88(%rbp), %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	addq	$56, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	check_initializer
	addq	$16, %rsp
	movq	-8(%rbp), %rax
	addq	$16, %rax
	pushq	%rax
	movq	-88(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	-8(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	jmp	.Lepi_394
.L659:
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
	call	infer
	addq	$8, %rsp
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	conditional_operand_type
	addq	$16, %rsp
	movq	%rax, -104(%rbp)
	movq	$1, %rax
	negq	%rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -112(%rbp)
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -120(%rbp)
.L699:
	movslq	-120(%rbp), %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	addq	$56, %rax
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
	je	.L700
	movslq	-120(%rbp), %rax
	movq	%rax, %rcx
	imulq	$8, %rcx, %rcx
	pushq	%rcx
	movq	-8(%rbp), %rax
	addq	$56, %rax
	addq	$8, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	popq	%rcx
	addq	%rcx, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, -128(%rbp)
	movq	-128(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	xorq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L703
	jmp	.L701
.L703:
	movq	-104(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L707
	movq	-104(%rbp), %rax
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
.L707:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L706
	movq	-128(%rbp), %rax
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
.L706:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L704
	leaq	-136(%rbp), %rax
	pushq	%rax
	movq	-104(%rbp), %rax
	addq	$24, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-128(%rbp), %rax
	addq	$24, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	subq	$8, %rsp
	movl	$0, %eax
	call	compatible_function_types
	addq	$8, %rsp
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
	je	.L708
	movq	-104(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-128(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	subq	$8, %rsp
	movl	$0, %eax
	call	composite_object_type
	addq	$8, %rsp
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
.L708:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, %rdx
	popq	%rax
	movb	%dl, (%rax)
	movq	%rdx, %rax
	jmp	.L705
.L704:
	leaq	-136(%rbp), %rax
	pushq	%rax
	movq	-104(%rbp), %rax
	pushq	%rax
	movq	-128(%rbp), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	subq	$8, %rsp
	movl	$0, %eax
	call	type_compatible
	addq	$8, %rsp
	addq	$16, %rsp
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
.L705:
	movzbl	-136(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L710
	leaq	-112(%rbp), %rax
	pushq	%rax
	movslq	-120(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	jmp	.L700
.L710:
.L701:
	leaq	-120(%rbp), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
	jmp	.L699
.L700:
	movslq	-112(%rbp), %rax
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
	je	.L712
	leaq	-112(%rbp), %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	addq	$56, %rax
	addq	$28, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
.L712:
	movslq	-112(%rbp), %rax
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
	je	.L714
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
	leaq	.LC80(%rip), %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	diag_error
	addq	$8, %rsp
	addq	$24, %rsp
	movq	-8(%rbp), %rax
	addq	$16, %rax
	pushq	%rax
	subq	$8, %rsp
	movl	$0, %eax
	call	ty_int
	addq	$8, %rsp
	addq	$0, %rsp
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	-8(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	jmp	.Lepi_394
.L714:
	movq	-8(%rbp), %rax
	addq	$56, %rax
	addq	$32, %rax
	pushq	%rax
	movslq	-112(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	movslq	-112(%rbp), %rax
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
	movq	%rax, -144(%rbp)
	movq	-8(%rbp), %rax
	addq	$16, %rax
	pushq	%rax
	movq	-144(%rbp), %rax
	pushq	%rax
	movq	-144(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	infer
	addq	$8, %rsp
	addq	$8, %rsp
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	subq	$8, %rsp
	movl	$0, %eax
	call	conditional_operand_type
	addq	$8, %rsp
	addq	$16, %rsp
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	-8(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	jmp	.Lepi_394
.L660:
	movq	-8(%rbp), %rax
	addq	$16, %rax
	pushq	%rax
	subq	$8, %rsp
	movl	$0, %eax
	call	ty_cplx
	addq	$8, %rsp
	addq	$0, %rsp
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	-8(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	jmp	.Lepi_394
.L661:
	movq	-8(%rbp), %rax
	addq	$56, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	infer
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, -152(%rbp)
	movq	-152(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L717
	movq	-152(%rbp), %rax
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
.L717:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L715
	movq	-152(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	jmp	.L716
.L715:
	movq	$0, %rax
.L716:
	movq	%rax, -160(%rbp)
	movq	-160(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	xorq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L720
	movq	-160(%rbp), %rax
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
.L720:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L718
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
	jmp	.L719
.L718:
	movq	-160(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	is_scalar_type
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, %rdx
	testq	%rdx, %rdx
	setne	%dl
	movzbq	%dl, %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L724
	movq	-160(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	is_complex_type
	addq	$8, %rsp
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
.L724:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L723
	movq	-160(%rbp), %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$17, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L723:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L722
	movq	-160(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	field_size_public
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -168(%rbp)
	movq	-8(%rbp), %rax
	addq	$56, %rax
	addq	$8, %rax
	pushq	%rax
	movslq	-168(%rbp), %rax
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
	jne	.L727
	movslq	-168(%rbp), %rax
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
.L727:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L726
	movslq	-168(%rbp), %rax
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
.L726:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L725
	movslq	-168(%rbp), %rax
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
.L725:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, %rdx
	popq	%rax
	movb	%dl, (%rax)
	movq	%rdx, %rax
.L722:
.L719:
	movq	-8(%rbp), %rax
	addq	$16, %rax
	pushq	%rax
	subq	$8, %rsp
	movl	$0, %eax
	call	ty_bool
	addq	$8, %rsp
	addq	$0, %rsp
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	jmp	.Lepi_394
.L662:
	movq	-8(%rbp), %rax
	addq	$56, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	infer
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, -176(%rbp)
	movq	-176(%rbp), %rax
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
	je	.L729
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
.L729:
	movq	-8(%rbp), %rax
	addq	$16, %rax
	pushq	%rax
	subq	$8, %rsp
	movl	$0, %eax
	call	ty_void
	addq	$8, %rsp
	addq	$0, %rsp
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	jmp	.Lepi_394
.L663:
	movq	-8(%rbp), %rax
	addq	$56, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	infer
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, -184(%rbp)
	movq	-8(%rbp), %rax
	addq	$56, %rax
	addq	$8, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	infer
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, -192(%rbp)
	movq	-184(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L732
	movq	-184(%rbp), %rax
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
.L732:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L730
	movq	-184(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	jmp	.L731
.L730:
	movq	$0, %rax
.L731:
	movq	%rax, -200(%rbp)
	movq	-8(%rbp), %rax
	addq	$56, %rax
	addq	$28, %rax
	movzbl	(%rax), %edx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L734
	movq	-200(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	xorq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L741
	movq	-200(%rbp), %rax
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
.L741:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L740
	movq	-200(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	is_const_object
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, %rdx
	testq	%rdx, %rdx
	setne	%dl
	movzbq	%dl, %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L740:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L739
	movq	-200(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	is_scalar_type
	addq	$8, %rsp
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
.L739:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L738
	movq	-200(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	is_complex_type
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, %rdx
	testq	%rdx, %rdx
	setne	%dl
	movzbq	%dl, %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L738:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L737
	movq	-200(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	field_size_public
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$8, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setg	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L737:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L736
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
	movq	-8(%rbp), %rax
	addq	$16, %rax
	pushq	%rax
	subq	$8, %rsp
	movl	$0, %eax
	call	ty_int
	addq	$8, %rsp
	addq	$0, %rsp
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	jmp	.Lepi_394
.L736:
	movq	-200(%rbp), %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	addq	$56, %rax
	addq	$8, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-192(%rbp), %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	check_scalar_conversion
	addq	$8, %rsp
	addq	$24, %rsp
	movq	-8(%rbp), %rax
	addq	$56, %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L743
	movq	-8(%rbp), %rax
	addq	$56, %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	infer
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, -208(%rbp)
	movq	-208(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L746
	movq	-208(%rbp), %rax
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
.L746:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L744
	movq	-208(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	jmp	.L745
.L744:
	movq	$0, %rax
.L745:
	movq	%rax, -216(%rbp)
	movq	-200(%rbp), %rax
	movq	0(%rax), %rdx
	movq	%rdx, -528(%rbp)
	movq	8(%rax), %rdx
	movq	%rdx, -520(%rbp)
	movq	16(%rax), %rdx
	movq	%rdx, -512(%rbp)
	movq	24(%rax), %rdx
	movq	%rdx, -504(%rbp)
	movq	32(%rax), %rdx
	movq	%rdx, -496(%rbp)
	movq	40(%rax), %rdx
	movq	%rdx, -488(%rbp)
	movq	48(%rax), %rdx
	movq	%rdx, -480(%rbp)
	movq	56(%rax), %rdx
	movq	%rdx, -472(%rbp)
	movq	64(%rax), %rdx
	movq	%rdx, -464(%rbp)
	movq	72(%rax), %rdx
	movq	%rdx, -456(%rbp)
	movq	80(%rax), %rdx
	movq	%rdx, -448(%rbp)
	movq	88(%rax), %rdx
	movq	%rdx, -440(%rbp)
	movq	96(%rax), %rdx
	movq	%rdx, -432(%rbp)
	movq	104(%rax), %rdx
	movq	%rdx, -424(%rbp)
	movq	112(%rax), %rdx
	movq	%rdx, -416(%rbp)
	movq	120(%rax), %rdx
	movq	%rdx, -408(%rbp)
	movq	128(%rax), %rdx
	movq	%rdx, -400(%rbp)
	movq	136(%rax), %rdx
	movq	%rdx, -392(%rbp)
	movq	144(%rax), %rdx
	movq	%rdx, -384(%rbp)
	movq	152(%rax), %rdx
	movq	%rdx, -376(%rbp)
	movq	160(%rax), %rdx
	movq	%rdx, -368(%rbp)
	movq	168(%rax), %rdx
	movq	%rdx, -360(%rbp)
	movq	176(%rax), %rdx
	movq	%rdx, -352(%rbp)
	movq	184(%rax), %rdx
	movq	%rdx, -344(%rbp)
	movq	192(%rax), %rdx
	movq	%rdx, -336(%rbp)
	movq	200(%rax), %rdx
	movq	%rdx, -328(%rbp)
	movq	208(%rax), %rdx
	movq	%rdx, -320(%rbp)
	movq	216(%rax), %rdx
	movq	%rdx, -312(%rbp)
	movq	224(%rax), %rdx
	movq	%rdx, -304(%rbp)
	movq	232(%rax), %rdx
	movq	%rdx, -296(%rbp)
	movq	240(%rax), %rdx
	movq	%rdx, -288(%rbp)
	movq	248(%rax), %rdx
	movq	%rdx, -280(%rbp)
	movq	256(%rax), %rdx
	movq	%rdx, -272(%rbp)
	movq	264(%rax), %rdx
	movq	%rdx, -264(%rbp)
	movq	272(%rax), %rdx
	movq	%rdx, -256(%rbp)
	movq	280(%rax), %rdx
	movq	%rdx, -248(%rbp)
	movq	288(%rax), %rdx
	movq	%rdx, -240(%rbp)
	movq	296(%rax), %rdx
	movq	%rdx, -232(%rbp)
	movq	304(%rax), %rdx
	movq	%rdx, -224(%rbp)
	leaq	-528(%rbp), %rax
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
	leaq	-528(%rbp), %rax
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
	movq	-216(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L750
	movq	-216(%rbp), %rax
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
.L750:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L749
	movq	-216(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	is_const_object
	addq	$8, %rsp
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
.L749:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L748
	movq	-216(%rbp), %rax
	movq	0(%rax), %rdx
	movq	%rdx, -840(%rbp)
	movq	8(%rax), %rdx
	movq	%rdx, -832(%rbp)
	movq	16(%rax), %rdx
	movq	%rdx, -824(%rbp)
	movq	24(%rax), %rdx
	movq	%rdx, -816(%rbp)
	movq	32(%rax), %rdx
	movq	%rdx, -808(%rbp)
	movq	40(%rax), %rdx
	movq	%rdx, -800(%rbp)
	movq	48(%rax), %rdx
	movq	%rdx, -792(%rbp)
	movq	56(%rax), %rdx
	movq	%rdx, -784(%rbp)
	movq	64(%rax), %rdx
	movq	%rdx, -776(%rbp)
	movq	72(%rax), %rdx
	movq	%rdx, -768(%rbp)
	movq	80(%rax), %rdx
	movq	%rdx, -760(%rbp)
	movq	88(%rax), %rdx
	movq	%rdx, -752(%rbp)
	movq	96(%rax), %rdx
	movq	%rdx, -744(%rbp)
	movq	104(%rax), %rdx
	movq	%rdx, -736(%rbp)
	movq	112(%rax), %rdx
	movq	%rdx, -728(%rbp)
	movq	120(%rax), %rdx
	movq	%rdx, -720(%rbp)
	movq	128(%rax), %rdx
	movq	%rdx, -712(%rbp)
	movq	136(%rax), %rdx
	movq	%rdx, -704(%rbp)
	movq	144(%rax), %rdx
	movq	%rdx, -696(%rbp)
	movq	152(%rax), %rdx
	movq	%rdx, -688(%rbp)
	movq	160(%rax), %rdx
	movq	%rdx, -680(%rbp)
	movq	168(%rax), %rdx
	movq	%rdx, -672(%rbp)
	movq	176(%rax), %rdx
	movq	%rdx, -664(%rbp)
	movq	184(%rax), %rdx
	movq	%rdx, -656(%rbp)
	movq	192(%rax), %rdx
	movq	%rdx, -648(%rbp)
	movq	200(%rax), %rdx
	movq	%rdx, -640(%rbp)
	movq	208(%rax), %rdx
	movq	%rdx, -632(%rbp)
	movq	216(%rax), %rdx
	movq	%rdx, -624(%rbp)
	movq	224(%rax), %rdx
	movq	%rdx, -616(%rbp)
	movq	232(%rax), %rdx
	movq	%rdx, -608(%rbp)
	movq	240(%rax), %rdx
	movq	%rdx, -600(%rbp)
	movq	248(%rax), %rdx
	movq	%rdx, -592(%rbp)
	movq	256(%rax), %rdx
	movq	%rdx, -584(%rbp)
	movq	264(%rax), %rdx
	movq	%rdx, -576(%rbp)
	movq	272(%rax), %rdx
	movq	%rdx, -568(%rbp)
	movq	280(%rax), %rdx
	movq	%rdx, -560(%rbp)
	movq	288(%rax), %rdx
	movq	%rdx, -552(%rbp)
	movq	296(%rax), %rdx
	movq	%rdx, -544(%rbp)
	movq	304(%rax), %rdx
	movq	%rdx, -536(%rbp)
	leaq	-840(%rbp), %rax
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
	leaq	-528(%rbp), %rax
	pushq	%rax
	leaq	-840(%rbp), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	composite_object_type
	addq	$16, %rsp
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L752
	movq	-8(%rbp), %rax
	addq	$16, %rax
	pushq	%rax
	subq	$8, %rsp
	movl	$0, %eax
	call	ty_bool
	addq	$8, %rsp
	addq	$0, %rsp
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	jmp	.Lepi_394
.L752:
.L748:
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
	movq	-8(%rbp), %rax
	addq	$16, %rax
	pushq	%rax
	subq	$8, %rsp
	movl	$0, %eax
	call	ty_bool
	addq	$8, %rsp
	addq	$0, %rsp
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	jmp	.Lepi_394
.L743:
.L734:
	movq	-8(%rbp), %rax
	addq	$56, %rax
	addq	$24, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -848(%rbp)
	movslq	-848(%rbp), %rax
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
	testq	%rax, %rax
	jne	.L756
	movslq	-848(%rbp), %rax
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
.L756:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L755
	movslq	-848(%rbp), %rax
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
.L755:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L754
	movq	-200(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	xorq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L764
	movq	-200(%rbp), %rax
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
.L764:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L763
	movq	-200(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	is_const_object
	addq	$8, %rsp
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
	jne	.L762
	movq	-200(%rbp), %rax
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
.L762:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L761
	movq	-200(%rbp), %rax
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
.L761:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L760
	movq	-200(%rbp), %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$23, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L766
	movq	-200(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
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
	movq	-200(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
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
.L765:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L760:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L759
	movq	-192(%rbp), %rax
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
.L759:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L758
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
	leaq	.LC85(%rip), %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	diag_error
	addq	$8, %rsp
	addq	$24, %rsp
.L758:
.L754:
	movq	-8(%rbp), %rax
	addq	$16, %rax
	pushq	%rax
	movq	-200(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L767
	movq	-200(%rbp), %rax
	jmp	.L768
.L767:
	subq	$8, %rsp
	movl	$0, %eax
	call	ty_int
	addq	$8, %rsp
	addq	$0, %rsp
.L768:
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	-8(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	jmp	.Lepi_394
.L664:
	movq	-8(%rbp), %rax
	addq	$56, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	infer
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, -856(%rbp)
	movq	-8(%rbp), %rax
	addq	$16, %rax
	pushq	%rax
	movq	-856(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	movl	$0, %eax
	call	is_complex_type
	addq	$8, %rsp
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
	movq	-856(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L771
	movq	-856(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	jmp	.L772
.L771:
	subq	$8, %rsp
	movl	$0, %eax
	call	ty_double
	addq	$8, %rsp
	addq	$0, %rsp
.L772:
	jmp	.L770
.L769:
	movq	-856(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L773
	movq	-856(%rbp), %rax
	jmp	.L774
.L773:
	subq	$8, %rsp
	movl	$0, %eax
	call	ty_double
	addq	$8, %rsp
	addq	$0, %rsp
.L774:
.L770:
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	-8(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	jmp	.Lepi_394
.L665:
	movq	-8(%rbp), %rax
	addq	$56, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	infer
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, -864(%rbp)
	movq	-8(%rbp), %rax
	addq	$16, %rax
	pushq	%rax
	movq	-864(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	movl	$0, %eax
	call	is_complex_type
	addq	$8, %rsp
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
	movq	-864(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L777
	movq	-864(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	jmp	.L778
.L777:
	subq	$8, %rsp
	movl	$0, %eax
	call	ty_double
	addq	$8, %rsp
	addq	$0, %rsp
.L778:
	jmp	.L776
.L775:
	subq	$8, %rsp
	movl	$0, %eax
	call	ty_double
	addq	$8, %rsp
	addq	$0, %rsp
.L776:
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	-8(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	jmp	.Lepi_394
.L666:
	movq	-8(%rbp), %rax
	addq	$56, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	infer
	addq	$8, %rsp
	addq	$8, %rsp
	movzbl	g_current_function_variadic(%rip), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	xorq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L780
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
	leaq	.LC86(%rip), %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	diag_error
	addq	$8, %rsp
	addq	$24, %rsp
.L780:
	movq	-8(%rbp), %rax
	addq	$16, %rax
	pushq	%rax
	subq	$8, %rsp
	movl	$0, %eax
	call	ty_void
	addq	$8, %rsp
	addq	$0, %rsp
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	jmp	.Lepi_394
.L667:
	movq	-8(%rbp), %rax
	addq	$56, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	infer
	addq	$8, %rsp
	addq	$8, %rsp
	movq	-8(%rbp), %rax
	addq	$24, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, -872(%rbp)
	movq	-872(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L783
	movq	-872(%rbp), %rax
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
	jne	.L785
	movq	-872(%rbp), %rax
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
.L785:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L784
	movq	-872(%rbp), %rax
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
.L784:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L783:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L782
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
.L782:
	movq	-8(%rbp), %rax
	addq	$16, %rax
	pushq	%rax
	movq	-872(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L786
	movq	-872(%rbp), %rax
	jmp	.L787
.L786:
	subq	$8, %rsp
	movl	$0, %eax
	call	ty_int
	addq	$8, %rsp
	addq	$0, %rsp
.L787:
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	-8(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	jmp	.Lepi_394
.L668:
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	infer_binary
	addq	$8, %rsp
	addq	$8, %rsp
	jmp	.Lepi_394
.L669:
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	infer_unary
	addq	$8, %rsp
	addq	$8, %rsp
	jmp	.Lepi_394
.L670:
	movq	-8(%rbp), %rax
	addq	$56, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	check_condition
	addq	$8, %rsp
	addq	$8, %rsp
	movq	-8(%rbp), %rax
	addq	$56, %rax
	addq	$8, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, -880(%rbp)
	movq	-8(%rbp), %rax
	addq	$56, %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, -888(%rbp)
	movq	-880(%rbp), %rax
	pushq	%rax
	movq	-880(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	movl	$0, %eax
	call	infer
	addq	$8, %rsp
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	conditional_operand_type
	addq	$16, %rsp
	movq	%rax, -896(%rbp)
	movq	-888(%rbp), %rax
	pushq	%rax
	movq	-888(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	movl	$0, %eax
	call	infer
	addq	$8, %rsp
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	conditional_operand_type
	addq	$16, %rsp
	movq	%rax, -904(%rbp)
	movq	-896(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L788
	movq	-896(%rbp), %rax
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
.L788:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, -912(%rbp)
	movq	-904(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L789
	movq	-904(%rbp), %rax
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
.L789:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, -920(%rbp)
	movzbl	-912(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L792
	movzbl	-920(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L792:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L791
	movzbl	-912(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L795
	movq	-888(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	is_null_pointer_constant
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, %rdx
	testq	%rdx, %rdx
	setne	%dl
	movzbq	%dl, %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L795:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L794
	movq	-8(%rbp), %rax
	addq	$16, %rax
	pushq	%rax
	movq	-896(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	jmp	.Lepi_394
.L794:
	movzbl	-920(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L798
	movq	-880(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	is_null_pointer_constant
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, %rdx
	testq	%rdx, %rdx
	setne	%dl
	movzbq	%dl, %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L798:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L797
	movq	-8(%rbp), %rax
	addq	$16, %rax
	pushq	%rax
	movq	-904(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	jmp	.Lepi_394
.L797:
	movzbl	-912(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L804
	movzbl	-920(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L804:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L803
	movq	-896(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L803:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L802
	movq	-904(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L802:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L801
	movq	-896(%rbp), %rax
	addq	$24, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-904(%rbp), %rax
	addq	$24, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	compatible_function_types
	addq	$16, %rsp
	movq	%rax, %rdx
	testq	%rdx, %rdx
	setne	%dl
	movzbq	%dl, %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L801:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L800
	movq	-896(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	addq	$12, %rax
	movl	(%rax), %edx
	movq	%rdx, %rax
	pushq	%rax
	movq	-904(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	addq	$12, %rax
	movl	(%rax), %edx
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
	movq	%rax, -928(%rbp)
	movq	-896(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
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
	je	.L805
	leaq	-936(%rbp), %rax
	pushq	%rax
	movq	-896(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movl	-928(%rbp), %eax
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
	jmp	.L806
.L805:
	movq	-904(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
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
	je	.L807
	leaq	-936(%rbp), %rax
	pushq	%rax
	movq	-904(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movl	-928(%rbp), %eax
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
	jmp	.L808
.L807:
	leaq	-936(%rbp), %rax
	pushq	%rax
	movq	-896(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movl	-928(%rbp), %eax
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
	pushq	%rax
	movq	-904(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movl	-928(%rbp), %eax
	movq	%rax, %rdx
	movl	%edx, %edx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	type_add_qualifiers
	addq	$16, %rsp
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	subq	$8, %rsp
	movl	$0, %eax
	call	composite_object_type
	addq	$8, %rsp
	addq	$16, %rsp
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
.L808:
.L806:
	movq	-936(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L810
	movq	$1, %rax
	pushq	%rax
	movq	$312, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	xcalloc
	addq	$16, %rsp
	movq	%rax, -944(%rbp)
	movq	-944(%rbp), %rax
	pushq	%rax
	movq	$19, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	movq	-944(%rbp), %rax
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
	movq	-944(%rbp), %rax
	addq	$16, %rax
	pushq	%rax
	movq	-936(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	-944(%rbp), %rax
	addq	$24, %rax
	pushq	%rax
	movq	-896(%rbp), %rax
	addq	$24, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L811
	movq	-896(%rbp), %rax
	addq	$24, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	jmp	.L812
.L811:
	movq	-904(%rbp), %rax
	addq	$24, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
.L812:
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	-8(%rbp), %rax
	addq	$16, %rax
	pushq	%rax
	movq	-944(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	jmp	.Lepi_394
.L810:
.L800:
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
	movq	-8(%rbp), %rax
	addq	$16, %rax
	pushq	%rax
	movzbl	-912(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L813
	movq	-896(%rbp), %rax
	jmp	.L814
.L813:
	movq	-904(%rbp), %rax
.L814:
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	jmp	.Lepi_394
.L791:
	movq	-896(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L818
	movq	-904(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L818:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L817
	movq	-896(%rbp), %rax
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
	jne	.L820
	movq	-896(%rbp), %rax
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
.L820:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L819
	movq	-896(%rbp), %rax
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
.L819:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L817:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L815
	movq	-896(%rbp), %rax
	pushq	%rax
	movq	-904(%rbp), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	composite_object_type
	addq	$16, %rsp
	movq	%rax, -952(%rbp)
	movq	-952(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L822
	movq	-8(%rbp), %rax
	addq	$16, %rax
	pushq	%rax
	movq	-952(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	jmp	.Lepi_394
.L822:
	jmp	.L816
.L815:
	movq	-896(%rbp), %rax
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
	testq	%rax, %rax
	jne	.L827
	movq	-896(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	is_floating_type
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, %rdx
	testq	%rdx, %rdx
	setne	%dl
	movzbq	%dl, %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L827:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L826
	movq	-896(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	is_complex_type
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, %rdx
	testq	%rdx, %rdx
	setne	%dl
	movzbq	%dl, %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L826:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L825
	movq	-904(%rbp), %rax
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
	testq	%rax, %rax
	jne	.L829
	movq	-904(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	is_floating_type
	addq	$8, %rsp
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
	movq	-904(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	is_complex_type
	addq	$8, %rsp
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
.L825:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L824
	movq	-8(%rbp), %rax
	addq	$16, %rax
	pushq	%rax
	movq	-896(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	movl	$0, %eax
	call	integer_promote
	addq	$8, %rsp
	pushq	%rax
	movq	-904(%rbp), %rax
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
	jmp	.Lepi_394
.L824:
.L816:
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
	movq	-8(%rbp), %rax
	addq	$16, %rax
	pushq	%rax
	subq	$8, %rsp
	movl	$0, %eax
	call	ty_int
	addq	$8, %rsp
	addq	$0, %rsp
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	jmp	.Lepi_394
.L671:
	movq	-8(%rbp), %rax
	addq	$56, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, -960(%rbp)
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -968(%rbp)
.L830:
	movslq	-968(%rbp), %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	addq	$56, %rax
	addq	$16, %rax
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
	je	.L831
	movslq	-968(%rbp), %rax
	movq	%rax, %rcx
	imulq	$8, %rcx, %rcx
	pushq	%rcx
	movq	-8(%rbp), %rax
	addq	$56, %rax
	addq	$8, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	popq	%rcx
	addq	%rcx, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	infer
	addq	$8, %rsp
	addq	$8, %rsp
.L832:
	leaq	-968(%rbp), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
	jmp	.L830
.L831:
	movq	-960(%rbp), %rax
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
	je	.L835
	movq	-960(%rbp), %rax
	addq	$56, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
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
.L835:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L834
	movq	-8(%rbp), %rax
	addq	$56, %rax
	addq	$16, %rax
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
	testq	%rax, %rax
	je	.L837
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
	leaq	.LC91(%rip), %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	diag_error
	addq	$8, %rsp
	addq	$24, %rsp
.L837:
	movq	-8(%rbp), %rax
	addq	$16, %rax
	pushq	%rax
	subq	$8, %rsp
	movl	$0, %eax
	call	ty_void
	addq	$8, %rsp
	addq	$0, %rsp
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	jmp	.Lepi_394
.L834:
	movq	-960(%rbp), %rax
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
	je	.L838
	movq	-960(%rbp), %rax
	addq	$56, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	sema_find_func
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, -976(%rbp)
	movq	-960(%rbp), %rax
	addq	$56, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	sema_find_var
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, -984(%rbp)
	movq	-984(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L842
	movq	-984(%rbp), %rax
	addq	$40, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L842:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L841
	movq	-984(%rbp), %rax
	addq	$40, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, -992(%rbp)
	movq	-8(%rbp), %rax
	addq	$56, %rax
	addq	$16, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-992(%rbp), %rax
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
	jne	.L845
	movq	-992(%rbp), %rax
	addq	$60, %rax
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
	je	.L846
	movq	-8(%rbp), %rax
	addq	$56, %rax
	addq	$16, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-992(%rbp), %rax
	addq	$56, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setg	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L846:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L845:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L844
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
	leaq	.LC92(%rip), %rax
	pushq	%rax
	movq	-992(%rbp), %rax
	addq	$8, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	24(%rsp), %rdi
	movq	16(%rsp), %rsi
	movq	8(%rsp), %rdx
	movq	0(%rsp), %rcx
	movl	$0, %eax
	call	diag_error
	addq	$32, %rsp
.L844:
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	-992(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-992(%rbp), %rax
	addq	$56, %rax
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
	call	check_argument_conversions
	addq	$8, %rsp
	addq	$24, %rsp
	movq	-8(%rbp), %rax
	addq	$16, %rax
	pushq	%rax
	movq	-992(%rbp), %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	-8(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	jmp	.Lepi_394
.L841:
	movq	-984(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L848
	movq	-960(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	infer
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, -1000(%rbp)
	movq	-8(%rbp), %rax
	addq	$16, %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	-1000(%rbp), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	subq	$8, %rsp
	movl	$0, %eax
	call	check_indirect_call
	addq	$8, %rsp
	addq	$16, %rsp
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	jmp	.Lepi_394
.L848:
	movq	-976(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	xorq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L851
	movq	-960(%rbp), %rax
	addq	$56, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	leaq	.LC93(%rip), %rax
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
.L851:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L850
	movl	$0, %eax
	call	func_add
	addq	$0, %rsp
	movq	%rax, -1008(%rbp)
	movq	-1008(%rbp), %rax
	pushq	%rax
	movq	-960(%rbp), %rax
	addq	$56, %rax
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
	movq	-960(%rbp), %rax
	addq	$56, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	leaq	.LC94(%rip), %rax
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
	je	.L852
	movq	-1008(%rbp), %rax
	addq	$8, %rax
	pushq	%rax
	subq	$8, %rsp
	movl	$0, %eax
	call	ty_void
	addq	$8, %rsp
	addq	$0, %rsp
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	jmp	.L853
.L852:
	movq	-960(%rbp), %rax
	addq	$56, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$10, %rax
	movq	%rax, %rcx
	popq	%rax
	addq	%rcx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	builtin_returns_double
	addq	$8, %rsp
	addq	$8, %rsp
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
	movq	-1008(%rbp), %rax
	addq	$8, %rax
	pushq	%rax
	subq	$8, %rsp
	movl	$0, %eax
	call	ty_double
	addq	$8, %rsp
	addq	$0, %rsp
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	jmp	.L855
.L854:
	movq	-960(%rbp), %rax
	addq	$56, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$10, %rax
	movq	%rax, %rcx
	popq	%rax
	addq	%rcx, %rax
	pushq	%rax
	leaq	.LC95(%rip), %rax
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
	jne	.L863
	movq	-960(%rbp), %rax
	addq	$56, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$10, %rax
	movq	%rax, %rcx
	popq	%rax
	addq	%rcx, %rax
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
.L863:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L862
	movq	-960(%rbp), %rax
	addq	$56, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$10, %rax
	movq	%rax, %rcx
	popq	%rax
	addq	%rcx, %rax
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
.L862:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L861
	movq	-960(%rbp), %rax
	addq	$56, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$10, %rax
	movq	%rax, %rcx
	popq	%rax
	addq	%rcx, %rax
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
.L861:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L860
	movq	-960(%rbp), %rax
	addq	$56, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$10, %rax
	movq	%rax, %rcx
	popq	%rax
	addq	%rcx, %rax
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
.L860:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L859
	movq	-960(%rbp), %rax
	addq	$56, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$10, %rax
	movq	%rax, %rcx
	popq	%rax
	addq	%rcx, %rax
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
.L859:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L858
	movq	-960(%rbp), %rax
	addq	$56, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$10, %rax
	movq	%rax, %rcx
	popq	%rax
	addq	%rcx, %rax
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
.L858:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L856
	movq	-1008(%rbp), %rax
	addq	$8, %rax
	pushq	%rax
	subq	$8, %rsp
	movl	$0, %eax
	call	ty_long
	addq	$8, %rsp
	addq	$0, %rsp
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	jmp	.L857
.L856:
	movq	-1008(%rbp), %rax
	addq	$8, %rax
	pushq	%rax
	subq	$8, %rsp
	movl	$0, %eax
	call	ty_int
	addq	$8, %rsp
	addq	$0, %rsp
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
.L857:
.L855:
.L853:
	movq	-1008(%rbp), %rax
	addq	$36, %rax
	pushq	%rax
	movq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, %rdx
	popq	%rax
	movb	%dl, (%rax)
	movq	%rdx, %rax
	leaq	-976(%rbp), %rax
	pushq	%rax
	movq	-1008(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
.L850:
	movq	-976(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	xorq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L865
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
	leaq	.LC102(%rip), %rax
	pushq	%rax
	movq	-960(%rbp), %rax
	addq	$56, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	24(%rsp), %rdi
	movq	16(%rsp), %rsi
	movq	8(%rsp), %rdx
	movq	0(%rsp), %rcx
	movl	$0, %eax
	call	diag_error
	addq	$32, %rsp
	movl	$0, %eax
	call	func_add
	addq	$0, %rsp
	movq	%rax, -1016(%rbp)
	movq	-1016(%rbp), %rax
	pushq	%rax
	movq	-960(%rbp), %rax
	addq	$56, %rax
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
	movq	-1016(%rbp), %rax
	addq	$8, %rax
	pushq	%rax
	subq	$8, %rsp
	movl	$0, %eax
	call	ty_int
	addq	$8, %rsp
	addq	$0, %rsp
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	-1016(%rbp), %rax
	addq	$36, %rax
	pushq	%rax
	movq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, %rdx
	popq	%rax
	movb	%dl, (%rax)
	movq	%rdx, %rax
	leaq	-976(%rbp), %rax
	pushq	%rax
	movq	-1016(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
.L865:
	movq	-976(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L867
	movq	-8(%rbp), %rax
	addq	$56, %rax
	addq	$16, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-976(%rbp), %rax
	addq	$32, %rax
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
	jne	.L870
	movq	-976(%rbp), %rax
	addq	$36, %rax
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
	je	.L871
	movq	-8(%rbp), %rax
	addq	$56, %rax
	addq	$16, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-976(%rbp), %rax
	addq	$32, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setg	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L871:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L870:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L869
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
	leaq	.LC103(%rip), %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	addq	$56, %rax
	addq	$16, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-976(%rbp), %rax
	addq	$32, %rax
	movslq	(%rax), %rdx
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
	je	.L872
	leaq	.LC104(%rip), %rax
	jmp	.L873
.L872:
	leaq	.LC105(%rip), %rax
.L873:
	pushq	%rax
	movq	-976(%rbp), %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-976(%rbp), %rax
	addq	$32, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	addq	$56, %rax
	addq	$16, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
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
	call	diag_error
	addq	$8, %rsp
	addq	$16, %rsp
	addq	$56, %rsp
.L869:
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	-976(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-976(%rbp), %rax
	addq	$32, %rax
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
	call	check_argument_conversions
	addq	$8, %rsp
	addq	$24, %rsp
	movq	-8(%rbp), %rax
	addq	$16, %rax
	pushq	%rax
	movq	-976(%rbp), %rax
	addq	$8, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	-8(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	jmp	.Lepi_394
.L867:
	jmp	.L839
.L838:
	movq	-8(%rbp), %rax
	addq	$16, %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	-960(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	infer
	addq	$8, %rsp
	addq	$8, %rsp
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	subq	$8, %rsp
	movl	$0, %eax
	call	check_indirect_call
	addq	$8, %rsp
	addq	$16, %rsp
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	jmp	.Lepi_394
.L839:
	movq	-8(%rbp), %rax
	addq	$16, %rax
	pushq	%rax
	subq	$8, %rsp
	movl	$0, %eax
	call	ty_int
	addq	$8, %rsp
	addq	$0, %rsp
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	-8(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	jmp	.Lepi_394
.L672:
	movq	-8(%rbp), %rax
	addq	$56, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	infer
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, -1024(%rbp)
	movq	-8(%rbp), %rax
	addq	$56, %rax
	addq	$8, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	infer
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, -1032(%rbp)
	movq	-1024(%rbp), %rax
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
	testq	%rax, %rax
	je	.L875
	movq	-1032(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L875:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L874
	movq	-1032(%rbp), %rax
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
	testq	%rax, %rax
	jne	.L876
	movq	-1032(%rbp), %rax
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
.L876:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L874:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, -1040(%rbp)
	movzbl	-1040(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L878
	movq	-8(%rbp), %rax
	addq	$56, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, -1048(%rbp)
	movq	-8(%rbp), %rax
	addq	$56, %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	addq	$56, %rax
	addq	$8, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	-8(%rbp), %rax
	addq	$56, %rax
	addq	$8, %rax
	pushq	%rax
	movq	-1048(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	-1024(%rbp), %rax
	movq	%rax, -1056(%rbp)
	leaq	-1024(%rbp), %rax
	pushq	%rax
	movq	-1032(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	leaq	-1032(%rbp), %rax
	pushq	%rax
	movq	-1056(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
.L878:
	movq	-1032(%rbp), %rax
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
	je	.L880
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
	leaq	.LC106(%rip), %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	diag_error
	addq	$8, %rsp
	addq	$24, %rsp
.L880:
	movq	-1024(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	xorq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L883
	movq	-1024(%rbp), %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$19, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L884
	movq	-1024(%rbp), %rax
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
.L883:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L882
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
	leaq	.LC107(%rip), %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	diag_error
	addq	$8, %rsp
	addq	$24, %rsp
	movq	-8(%rbp), %rax
	addq	$16, %rax
	pushq	%rax
	subq	$8, %rsp
	movl	$0, %eax
	call	ty_int
	addq	$8, %rsp
	addq	$0, %rsp
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	jmp	.Lepi_394
.L882:
	movq	-1024(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	points_to_complete_object
	addq	$8, %rsp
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
	leaq	.LC108(%rip), %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	diag_error
	addq	$8, %rsp
	addq	$24, %rsp
	movq	-8(%rbp), %rax
	addq	$16, %rax
	pushq	%rax
	subq	$8, %rsp
	movl	$0, %eax
	call	ty_int
	addq	$8, %rsp
	addq	$0, %rsp
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	jmp	.Lepi_394
.L886:
	movq	-8(%rbp), %rax
	addq	$16, %rax
	pushq	%rax
	movq	-1024(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	jmp	.Lepi_394
.L673:
	movq	-8(%rbp), %rax
	addq	$56, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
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
	je	.L889
	movq	-8(%rbp), %rax
	addq	$56, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	addq	$48, %rax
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
.L889:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L888
	movq	-8(%rbp), %rax
	addq	$56, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	addq	$56, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	sema_var_index
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -1064(%rbp)
	movslq	-1064(%rbp), %rax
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
	je	.L891
	movq	-8(%rbp), %rax
	addq	$56, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	addq	$48, %rax
	pushq	%rax
	movslq	-1064(%rbp), %rax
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
.L891:
.L888:
	movq	-8(%rbp), %rax
	addq	$56, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	infer
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, -1072(%rbp)
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -1104(%rbp)
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -1112(%rbp)
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -1120(%rbp)
	movq	$1, %rax
	negq	%rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -1128(%rbp)
	movq	-1072(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L894
	movq	-1072(%rbp), %rax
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
.L894:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L893
	movq	$1, %rax
	pushq	%rax
	movq	$312, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	xcalloc
	addq	$16, %rsp
	movq	%rax, -1136(%rbp)
	movq	-1136(%rbp), %rax
	pushq	%rax
	movq	$19, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	movq	-1136(%rbp), %rax
	addq	$16, %rax
	pushq	%rax
	movq	-1072(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	-1136(%rbp), %rax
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
	leaq	-1072(%rbp), %rax
	pushq	%rax
	movq	-1136(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
.L893:
	movq	-1072(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L897
	movq	-1072(%rbp), %rax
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
.L897:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L895
	movq	-1072(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, -1144(%rbp)
	movq	-1144(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L900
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
	jne	.L901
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
.L901:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L900:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L899
	leaq	-1128(%rbp), %rax
	pushq	%rax
	movq	-1144(%rbp), %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	addq	$56, %rax
	addq	$8, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	leaq	-1080(%rbp), %rax
	pushq	%rax
	leaq	-1088(%rbp), %rax
	pushq	%rax
	leaq	-1096(%rbp), %rax
	pushq	%rax
	leaq	-1104(%rbp), %rax
	pushq	%rax
	leaq	-1112(%rbp), %rax
	pushq	%rax
	leaq	-1120(%rbp), %rax
	pushq	%rax
	movq	56(%rsp), %rdi
	movq	48(%rsp), %rsi
	movq	40(%rsp), %rdx
	movq	32(%rsp), %rcx
	movq	24(%rsp), %r8
	movq	16(%rsp), %r9
	subq	$8, %rsp
	subq	$16, %rsp
	movq	32(%rsp), %rax
	movq	%rax, 0(%rsp)
	movq	24(%rsp), %rax
	movq	%rax, 8(%rsp)
	movl	$0, %eax
	call	struct_field_index_bit
	addq	$8, %rsp
	addq	$16, %rsp
	addq	$64, %rsp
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
.L899:
	jmp	.L896
.L895:
	movq	-1072(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L904
	movq	-1072(%rbp), %rax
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
	jne	.L905
	movq	-1072(%rbp), %rax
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
.L905:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L904:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L903
	leaq	-1128(%rbp), %rax
	pushq	%rax
	movq	-1072(%rbp), %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	addq	$56, %rax
	addq	$8, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	leaq	-1080(%rbp), %rax
	pushq	%rax
	leaq	-1088(%rbp), %rax
	pushq	%rax
	leaq	-1096(%rbp), %rax
	pushq	%rax
	leaq	-1104(%rbp), %rax
	pushq	%rax
	leaq	-1112(%rbp), %rax
	pushq	%rax
	leaq	-1120(%rbp), %rax
	pushq	%rax
	movq	56(%rsp), %rdi
	movq	48(%rsp), %rsi
	movq	40(%rsp), %rdx
	movq	32(%rsp), %rcx
	movq	24(%rsp), %r8
	movq	16(%rsp), %r9
	subq	$8, %rsp
	subq	$16, %rsp
	movq	32(%rsp), %rax
	movq	%rax, 0(%rsp)
	movq	24(%rsp), %rax
	movq	%rax, 8(%rsp)
	movl	$0, %eax
	call	struct_field_index_bit
	addq	$8, %rsp
	addq	$16, %rsp
	addq	$64, %rsp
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
.L903:
.L896:
	movslq	-1128(%rbp), %rax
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
	je	.L907
	movq	-1072(%rbp), %rax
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
	testq	%rax, %rax
	je	.L908
	movq	-1072(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	jmp	.L909
.L908:
	movq	-1072(%rbp), %rax
.L909:
	movq	%rax, -1152(%rbp)
	movq	-8(%rbp), %rax
	addq	$16, %rax
	pushq	%rax
	movq	-1088(%rbp), %rax
	pushq	%rax
	movq	-1152(%rbp), %rax
	addq	$12, %rax
	movl	(%rax), %edx
	movq	%rdx, %rax
	pushq	%rax
	movq	$1, %rax
	pushq	%rax
	movq	$2, %rax
	movq	%rax, %rcx
	popq	%rax
	orq	%rcx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rcx
	popq	%rax
	movl	%eax, %eax
	movl	%ecx, %ecx
	andq	%rcx, %rax
	movq	%rax, %rdx
	movl	%edx, %edx
	movq	%rdx, %rax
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
	movslq	-1112(%rbp), %rax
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
	je	.L911
	movq	-8(%rbp), %rax
	addq	$56, %rax
	addq	$16, %rax
	pushq	%rax
	movslq	-1104(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	movq	-8(%rbp), %rax
	addq	$56, %rax
	addq	$20, %rax
	pushq	%rax
	movslq	-1112(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	movq	-8(%rbp), %rax
	addq	$56, %rax
	addq	$24, %rax
	pushq	%rax
	movq	-1088(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L912
	movq	-1088(%rbp), %rax
	addq	$8, %rax
	movzbl	(%rax), %edx
	movq	%rdx, %rax
	jmp	.L913
.L912:
	movq	$1, %rax
.L913:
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
	movq	-8(%rbp), %rax
	addq	$56, %rax
	addq	$28, %rax
	pushq	%rax
	movslq	-1120(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	movq	-8(%rbp), %rax
	addq	$56, %rax
	addq	$32, %rax
	pushq	%rax
	movslq	-1096(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
.L911:
	movq	-8(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	jmp	.Lepi_394
.L907:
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
	leaq	.LC109(%rip), %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	addq	$56, %rax
	addq	$8, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	24(%rsp), %rdi
	movq	16(%rsp), %rsi
	movq	8(%rsp), %rdx
	movq	0(%rsp), %rcx
	movl	$0, %eax
	call	diag_error
	addq	$32, %rsp
	movq	-8(%rbp), %rax
	addq	$16, %rax
	pushq	%rax
	subq	$8, %rsp
	movl	$0, %eax
	call	ty_int
	addq	$8, %rsp
	addq	$0, %rsp
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	-8(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	jmp	.Lepi_394
.L674:
	movq	-8(%rbp), %rax
	addq	$56, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	infer
	addq	$8, %rsp
	addq	$8, %rsp
	movq	-8(%rbp), %rax
	addq	$16, %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	addq	$24, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	-8(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	jmp	.Lepi_394
.L675:
	movq	-8(%rbp), %rax
	addq	$24, %rax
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
	movq	%rax, -1160(%rbp)
	movslq	-1160(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	xorq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L915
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
	leaq	.LC110(%rip), %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	diag_error
	addq	$8, %rsp
	addq	$24, %rsp
.L915:
	movq	-8(%rbp), %rax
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
	addq	$56, %rax
	pushq	%rax
	movslq	-1160(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	-8(%rbp), %rax
	addq	$16, %rax
	pushq	%rax
	subq	$8, %rsp
	movl	$0, %eax
	call	ty_ulong
	addq	$8, %rsp
	addq	$0, %rsp
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	-8(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	jmp	.Lepi_394
.L676:
	movq	-8(%rbp), %rax
	addq	$24, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, -1168(%rbp)
	movq	-8(%rbp), %rax
	addq	$56, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, -1176(%rbp)
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, -1184(%rbp)
	movq	-1168(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L919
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
.L919:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L918
	movq	-1176(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	xorq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L918:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L917
	movq	-1168(%rbp), %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	check_array_bounds
	addq	$16, %rsp
	movq	%rax, %rdx
	testq	%rdx, %rdx
	setne	%dl
	movzbq	%dl, %rdx
	movq	%rdx, %rax
.L917:
	movq	-1168(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	xorq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L922
	movq	-1176(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L922:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L921
	movq	-1176(%rbp), %rax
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
	je	.L925
	movq	g_inferred_name(%rip), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	xorq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L926
	movq	-1176(%rbp), %rax
	addq	$56, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	g_inferred_name(%rip), %rax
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
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L926:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L925:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L924
	movq	-1176(%rbp), %rax
	addq	$56, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	sema_find_var
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, -1192(%rbp)
	leaq	-1184(%rbp), %rax
	pushq	%rax
	movq	-1192(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L927
	movq	-1192(%rbp), %rax
	addq	$40, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$0, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.L928
.L927:
	movq	-1176(%rbp), %rax
	addq	$56, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	movl	$0, %eax
	call	sema_find_func
	addq	$8, %rsp
	pushq	%rax
	movq	$0, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setne	%al
	movzbq	%al, %rax
.L928:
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
	movzbl	-1184(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	xorq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L930
	leaq	-1168(%rbp), %rax
	pushq	%rax
	movq	-1192(%rbp), %rax
	pushq	%rax
	movq	-1176(%rbp), %rax
	addq	$4, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-1176(%rbp), %rax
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
	movl	$0, %eax
	call	object_type_at
	addq	$24, %rsp
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	-1168(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L932
	movq	-8(%rbp), %rax
	addq	$24, %rax
	pushq	%rax
	movq	-1168(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
.L932:
.L930:
.L924:
	movq	-1168(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	xorq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L935
	movzbl	-1184(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	xorq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L935:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L934
	leaq	-1168(%rbp), %rax
	pushq	%rax
	movq	-1176(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	movl	$0, %eax
	call	infer
	addq	$8, %rsp
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
.L934:
	movq	-1176(%rbp), %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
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
	je	.L940
	movq	-1176(%rbp), %rax
	addq	$56, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$36, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L940:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L939
	movq	-1168(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L939:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L938
	movq	-1168(%rbp), %rax
	addq	$24, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L938:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L937
	leaq	-1184(%rbp), %rax
	pushq	%rax
	movq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, %rdx
	popq	%rax
	movb	%dl, (%rax)
	movq	%rdx, %rax
.L937:
.L921:
	movzbl	-1184(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L943
	movq	-1168(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L944
	movq	-1168(%rbp), %rax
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
.L944:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L943:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L941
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
	leaq	.LC111(%rip), %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	diag_error
	addq	$8, %rsp
	addq	$24, %rsp
	jmp	.L942
.L941:
	movq	-1176(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L948
	movq	-1176(%rbp), %rax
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
.L948:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L947
	movq	-1176(%rbp), %rax
	addq	$56, %rax
	addq	$20, %rax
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
.L947:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L945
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
	leaq	.LC112(%rip), %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	diag_error
	addq	$8, %rsp
	addq	$24, %rsp
	jmp	.L946
.L945:
	movq	-1168(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L952
	movq	-1168(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	field_size_public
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
.L952:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L951
	movq	-1168(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	has_evaluated_array_bound
	addq	$8, %rsp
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
.L951:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L950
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
	leaq	.LC113(%rip), %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	diag_error
	addq	$8, %rsp
	addq	$24, %rsp
.L950:
.L946:
.L942:
	movq	-8(%rbp), %rax
	addq	$16, %rax
	pushq	%rax
	subq	$8, %rsp
	movl	$0, %eax
	call	ty_ulong
	addq	$8, %rsp
	addq	$0, %rsp
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	jmp	.Lepi_394
.L677:
	movq	-8(%rbp), %rax
	addq	$16, %rax
	pushq	%rax
	subq	$8, %rsp
	movl	$0, %eax
	call	ty_int
	addq	$8, %rsp
	addq	$0, %rsp
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	-8(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	jmp	.Lepi_394
.L649:
.Lepi_394:
	leave
	ret
	.size	infer, .-infer
	.text
	.type	is_lvalue, @function
is_lvalue:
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
	je	.L954
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_395
.L954:
	movq	-8(%rbp), %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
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
	je	.L956
	movq	-8(%rbp), %rax
	addq	$56, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$36, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_395
.L956:
	movq	-8(%rbp), %rax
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
	jne	.L958
	movq	-8(%rbp), %rax
	movslq	(%rax), %rdx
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
.L958:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L957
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
.L957:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_395
.Lepi_395:
	leave
	ret
	.size	is_lvalue, .-is_lvalue
	.text
	.type	const_eval, @function
const_eval:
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
	je	.L960
	movq	$0, %rax
	jmp	.Lepi_396
.L960:
	movq	-8(%rbp), %rax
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
	je	.L962
	movq	-8(%rbp), %rax
	addq	$56, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	jmp	.Lepi_396
.L962:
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
	je	.L964
	movq	-8(%rbp), %rax
	addq	$56, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	jmp	.Lepi_396
.L964:
	movq	-8(%rbp), %rax
	movslq	(%rax), %rdx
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
	je	.L966
	movq	-8(%rbp), %rax
	addq	$24, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L968
	movq	-8(%rbp), %rax
	addq	$24, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	field_size_public
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	jmp	.Lepi_396
.L968:
	movq	-8(%rbp), %rax
	addq	$56, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L970
	movq	-8(%rbp), %rax
	addq	$56, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, -16(%rbp)
	movq	-16(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L971
	movq	-16(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	field_size_public
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	jmp	.L972
.L971:
	movq	$8, %rax
.L972:
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	jmp	.Lepi_396
.L970:
.L966:
	movq	-8(%rbp), %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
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
	je	.L975
	movq	-8(%rbp), %rax
	addq	$56, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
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
.L975:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L974
	movq	-8(%rbp), %rax
	addq	$56, %rax
	addq	$8, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	const_eval
	addq	$8, %rsp
	addq	$8, %rsp
	negq	%rax
	jmp	.Lepi_396
.L974:
	movq	$0, %rax
	jmp	.Lepi_396
.Lepi_396:
	leave
	ret
	.size	const_eval, .-const_eval
	.text
	.type	resolve_auto_type, @function
resolve_auto_type:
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
	leaq	g_inferred_name(%rip), %rax
	pushq	%rax
	movq	-16(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	-24(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L976
	movq	-24(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	infer
	addq	$8, %rsp
	addq	$8, %rsp
	jmp	.L977
.L976:
	movq	$0, %rax
.L977:
	movq	%rax, -48(%rbp)
	leaq	g_inferred_name(%rip), %rax
	pushq	%rax
	movq	$0, %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	-24(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L980
	movq	-24(%rbp), %rax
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
.L980:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L979
	movq	-24(%rbp), %rax
	addq	$56, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	sema_find_var
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, -56(%rbp)
	movq	-24(%rbp), %rax
	addq	$56, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	sema_find_func
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, -64(%rbp)
	movq	$0, %rax
	movq	%rax, -72(%rbp)
	movq	-56(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L983
	movq	-56(%rbp), %rax
	addq	$40, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L983:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L981
	leaq	-72(%rbp), %rax
	pushq	%rax
	movq	-56(%rbp), %rax
	addq	$40, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	jmp	.L982
.L981:
	movq	-56(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	xorq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L986
	movq	-64(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L986:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L985
	leaq	-72(%rbp), %rax
	pushq	%rax
	movq	-64(%rbp), %rax
	addq	$24, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
.L985:
.L982:
	movq	-72(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L988
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	$19, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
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
	addq	$16, %rax
	pushq	%rax
	movq	-72(%rbp), %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	-8(%rbp), %rax
	addq	$24, %rax
	pushq	%rax
	movq	-72(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	jmp	.Lepi_397
.L988:
.L979:
	movq	-48(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	xorq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L993
	movq	-48(%rbp), %rax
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
.L993:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L992
	movq	-48(%rbp), %rax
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
.L992:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L991
	movq	-24(%rbp), %rax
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
.L991:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L990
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
	leaq	.LC114(%rip), %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	diag_error
	addq	$8, %rsp
	addq	$24, %rsp
	jmp	.Lepi_397
.L990:
	movq	-8(%rbp), %rax
	addq	$9, %rax
	movzbl	(%rax), %edx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, -80(%rbp)
	movq	-8(%rbp), %rax
	addq	$12, %rax
	movl	(%rax), %edx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movl	%edx, %edx
	movq	%rdx, %rax
	movq	%rax, -88(%rbp)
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
	je	.L994
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	$19, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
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
	addq	$16, %rax
	pushq	%rax
	movq	-48(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	jmp	.L995
.L994:
	movq	-8(%rbp), %rax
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
.L995:
	movq	-8(%rbp), %rax
	addq	$9, %rax
	pushq	%rax
	movzbl	-80(%rbp), %eax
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
	movl	-88(%rbp), %eax
	movq	%rax, %rdx
	movl	%edx, %edx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
.Lepi_397:
	leave
	ret
	.size	resolve_auto_type, .-resolve_auto_type
	.text
	.type	is_block_extern_object, @function
is_block_extern_object:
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
	je	.L998
	movq	-8(%rbp), %rax
	addq	$84, %rax
	movzbl	(%rax), %edx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L998:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L997
	movq	-8(%rbp), %rax
	addq	$88, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	xorq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L997:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L996
	movq	-8(%rbp), %rax
	addq	$40, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	xorq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L996:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_398
.Lepi_398:
	leave
	ret
	.size	is_block_extern_object, .-is_block_extern_object
	.text
	.type	in_current_scope, @function
in_current_scope:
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
	je	.L1000
	movslq	g_scope_depth(%rip), %rax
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
.L1000:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L999
	movq	-8(%rbp), %rax
	pushq	%rax
	movslq	g_scope_depth(%rip), %rax
	pushq	%rax
	movq	$1, %rax
	movq	%rax, %rcx
	popq	%rax
	subq	%rcx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rcx
	imulq	$4, %rcx, %rcx
	pushq	%rcx
	leaq	g_scope_stack(%rip), %rax
	popq	%rcx
	addq	%rcx, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rcx
	imulq	$96, %rcx, %rcx
	pushq	%rcx
	leaq	g_vars(%rip), %rax
	popq	%rcx
	addq	%rcx, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setae	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L999:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_399
.Lepi_399:
	leave
	ret
	.size	in_current_scope, .-in_current_scope
	.text
	.type	check_block_extern_object, @function
check_block_extern_object:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$96, %rsp
	movq	%rdi, %rax
	movq	%rax, -8(%rbp)
	movq	-8(%rbp), %rax
	addq	$32, %rax
	addq	$8, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, -16(%rbp)
	movq	-8(%rbp), %rax
	addq	$32, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, -24(%rbp)
	movq	-16(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	sema_find_local
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, -32(%rbp)
	movq	-16(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	find_file_object
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, -40(%rbp)
	movq	-32(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	is_block_extern_object
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, %rdx
	testq	%rdx, %rdx
	setne	%dl
	movzbq	%dl, %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1001
	movq	-32(%rbp), %rax
	jmp	.L1002
.L1001:
	movq	-32(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	xorq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1003
	movq	-40(%rbp), %rax
	jmp	.L1004
.L1003:
	movq	$0, %rax
.L1004:
.L1002:
	movq	%rax, -48(%rbp)
	movq	-32(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1008
	movq	-32(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	is_block_extern_object
	addq	$8, %rsp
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
.L1008:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1007
	movq	-32(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	in_current_scope
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, %rdx
	testq	%rdx, %rdx
	setne	%dl
	movzbq	%dl, %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L1007:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1005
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
	leaq	.LC115(%rip), %rax
	pushq	%rax
	movq	-16(%rbp), %rax
	pushq	%rax
	movq	24(%rsp), %rdi
	movq	16(%rsp), %rsi
	movq	8(%rsp), %rdx
	movq	0(%rsp), %rcx
	movl	$0, %eax
	call	diag_error
	addq	$32, %rsp
	jmp	.L1006
.L1005:
	movq	-16(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	sema_find_func
	addq	$8, %rsp
	addq	$8, %rsp
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1011
	movq	-48(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	xorq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L1011:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1010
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
	leaq	.LC116(%rip), %rax
	pushq	%rax
	movq	-16(%rbp), %rax
	pushq	%rax
	movq	24(%rsp), %rdi
	movq	16(%rsp), %rsi
	movq	8(%rsp), %rdx
	movq	0(%rsp), %rcx
	movl	$0, %eax
	call	diag_error
	addq	$32, %rsp
.L1010:
.L1006:
	movq	-8(%rbp), %rax
	addq	$32, %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1013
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
	leaq	.LC117(%rip), %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	diag_error
	addq	$8, %rsp
	addq	$24, %rsp
.L1013:
	movq	-24(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1017
	movq	-24(%rbp), %rax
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
.L1017:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1016
	movq	-24(%rbp), %rax
	addq	$304, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L1016:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1015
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
	leaq	.LC118(%rip), %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	diag_error
	addq	$8, %rsp
	addq	$24, %rsp
.L1015:
	movq	-24(%rbp), %rax
	movq	%rax, -56(%rbp)
	movq	-48(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1019
	movq	-48(%rbp), %rax
	addq	$8, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-24(%rbp), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	composite_object_type
	addq	$16, %rsp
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
	je	.L1020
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
	leaq	.LC119(%rip), %rax
	pushq	%rax
	movq	-16(%rbp), %rax
	pushq	%rax
	movq	24(%rsp), %rdi
	movq	16(%rsp), %rsi
	movq	8(%rsp), %rdx
	movq	0(%rsp), %rcx
	movl	$0, %eax
	call	diag_error
	addq	$32, %rsp
	jmp	.L1021
.L1020:
	movq	-48(%rbp), %rax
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
	call	object_type_at
	addq	$8, %rsp
	addq	$24, %rsp
	movq	%rax, -72(%rbp)
	movq	-72(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1023
	leaq	-56(%rbp), %rax
	pushq	%rax
	movq	-72(%rbp), %rax
	pushq	%rax
	movq	-24(%rbp), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	subq	$8, %rsp
	movl	$0, %eax
	call	composite_object_type
	addq	$8, %rsp
	addq	$16, %rsp
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
.L1023:
	movq	-56(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	xorq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1025
	leaq	-56(%rbp), %rax
	pushq	%rax
	movq	-24(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
.L1025:
.L1021:
.L1019:
	movq	-8(%rbp), %rax
	addq	$32, %rax
	addq	$56, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -80(%rbp)
	movq	-48(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1026
	movq	-48(%rbp), %rax
	addq	$48, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	jmp	.L1027
.L1026:
	movq	$0, %rax
.L1027:
	movq	%rax, -88(%rbp)
	movslq	-80(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1030
	movslq	-80(%rbp), %rax
	pushq	%rax
	movq	-56(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	movl	$0, %eax
	call	field_align_public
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
.L1030:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1028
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
	leaq	.LC120(%rip), %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	diag_error
	addq	$8, %rsp
	addq	$24, %rsp
	jmp	.L1029
.L1028:
	movslq	-80(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1033
	movq	-48(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1036
	movq	-48(%rbp), %rax
	addq	$64, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L1036:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1035
	movslq	-80(%rbp), %rax
	pushq	%rax
	movq	-48(%rbp), %rax
	addq	$64, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setne	%al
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
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1037
	movq	-88(%rbp), %rax
	addq	$28, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1039
	movslq	-80(%rbp), %rax
	pushq	%rax
	movq	-88(%rbp), %rax
	addq	$28, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setne	%al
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
	movq	-88(%rbp), %rax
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
	jne	.L1041
	movq	-88(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L1041:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1040
	movq	-88(%rbp), %rax
	addq	$28, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	xorq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L1040:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L1038:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L1037:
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
	leaq	.LC121(%rip), %rax
	pushq	%rax
	movq	-16(%rbp), %rax
	pushq	%rax
	movq	24(%rsp), %rdi
	movq	16(%rsp), %rsi
	movq	8(%rsp), %rdx
	movq	0(%rsp), %rcx
	movl	$0, %eax
	call	diag_error
	addq	$32, %rsp
.L1032:
.L1029:
	movq	-8(%rbp), %rax
	addq	$32, %rax
	addq	$8, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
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
	call	var_add_static
	addq	$8, %rsp
	addq	$24, %rsp
	movq	%rax, -96(%rbp)
	movq	-96(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1043
	movq	-96(%rbp), %rax
	addq	$48, %rax
	pushq	%rax
	movq	-88(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	-96(%rbp), %rax
	addq	$64, %rax
	pushq	%rax
	movslq	-80(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1044
	movslq	-80(%rbp), %rax
	jmp	.L1045
.L1044:
	movq	-48(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1046
	movq	-48(%rbp), %rax
	addq	$64, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	jmp	.L1047
.L1046:
	movq	$0, %rax
.L1047:
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
.L1045:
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
	addq	$32, %rax
	addq	$32, %rax
	pushq	%rax
	movq	-96(%rbp), %rax
	addq	$80, %rax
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
.L1043:
.Lepi_400:
	leave
	ret
	.size	check_block_extern_object, .-check_block_extern_object
	.text
	.type	find_label, @function
find_label:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$16, %rsp
	movq	%rdi, %rax
	movq	%rax, -8(%rbp)
	movq	g_labels(%rip), %rax
	movq	%rax, -16(%rbp)
.L1048:
	movq	-16(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1049
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	-16(%rbp), %rax
	addq	$32, %rax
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
	testq	%rax, %rax
	je	.L1052
	movq	-16(%rbp), %rax
	jmp	.Lepi_402
.L1052:
.L1050:
	leaq	-16(%rbp), %rax
	pushq	%rax
	movq	-16(%rbp), %rax
	addq	$32, %rax
	addq	$8, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	jmp	.L1048
.L1049:
	movq	$0, %rax
	jmp	.Lepi_402
.Lepi_402:
	leave
	ret
	.size	find_label, .-find_label
	.text
	.type	resolve_gotos, @function
resolve_gotos:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$32, %rsp
	movq	g_gotos(%rip), %rax
	movq	%rax, -8(%rbp)
.L1053:
	movq	-8(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1054
	movq	-8(%rbp), %rax
	addq	$32, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	find_label
	addq	$8, %rsp
	addq	$8, %rsp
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
	je	.L1057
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
	leaq	.LC122(%rip), %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	addq	$32, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	24(%rsp), %rdi
	movq	16(%rsp), %rsi
	movq	8(%rsp), %rdx
	movq	0(%rsp), %rcx
	movl	$0, %eax
	call	diag_error
	addq	$32, %rsp
	jmp	.L1055
.L1057:
	movq	-8(%rbp), %rax
	addq	$32, %rax
	addq	$16, %rax
	pushq	%rax
	movq	-16(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	-8(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, -24(%rbp)
.L1058:
	movq	-24(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1060
	movq	-24(%rbp), %rax
	pushq	%rax
	movq	-16(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L1060:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1059
	leaq	-24(%rbp), %rax
	pushq	%rax
	movq	-24(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	jmp	.L1058
.L1059:
	movq	-24(%rbp), %rax
	pushq	%rax
	movq	-16(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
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
	je	.L1062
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
	leaq	.LC123(%rip), %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	diag_error
	addq	$8, %rsp
	addq	$24, %rsp
.L1062:
.L1055:
	leaq	-8(%rbp), %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	addq	$32, %rax
	addq	$8, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	jmp	.L1053
.L1054:
.Lepi_403:
	leave
	ret
	.size	resolve_gotos, .-resolve_gotos
	.text
	.type	check_block, @function
check_block:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$32, %rsp
	movq	%rdi, %rax
	movq	%rax, -8(%rbp)
	movq	g_active_vla(%rip), %rax
	movq	%rax, -16(%rbp)
	movl	$0, %eax
	call	enter_scope
	addq	$0, %rsp
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -24(%rbp)
.L1063:
	movslq	-24(%rbp), %rax
	pushq	%rax
	movq	-8(%rbp), %rax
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
	je	.L1064
	movslq	-24(%rbp), %rax
	movq	%rax, %rcx
	imulq	$8, %rcx, %rcx
	pushq	%rcx
	movq	-8(%rbp), %rax
	addq	$32, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	popq	%rcx
	addq	%rcx, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	check_stmt
	addq	$8, %rsp
	addq	$8, %rsp
.L1065:
	leaq	-24(%rbp), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
	jmp	.L1063
.L1064:
	leaq	g_active_vla(%rip), %rax
	pushq	%rax
	movq	-16(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movl	$0, %eax
	call	leave_scope
	addq	$0, %rsp
.Lepi_404:
	leave
	ret
	.size	check_block, .-check_block
	.text
	.type	bind_integer_constant, @function
bind_integer_constant:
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
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	xorq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L1070
	movq	-16(%rbp), %rax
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
.L1070:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L1069
	movq	-24(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	xorq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L1069:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L1068
	movq	-24(%rbp), %rax
	pushq	%rax
	leaq	-32(%rbp), %rax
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
.L1068:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1067
	jmp	.Lepi_405
.L1067:
	movq	-8(%rbp), %rax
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
	movq	-8(%rbp), %rax
	addq	$32, %rax
	pushq	%rax
	movq	-16(%rbp), %rax
	pushq	%rax
	movq	-32(%rbp), %rax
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
	movq	-8(%rbp), %rax
	addq	$80, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rcx
	imulq	$96, %rcx, %rcx
	pushq	%rcx
	leaq	g_all(%rip), %rax
	popq	%rcx
	addq	%rcx, %rax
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
	movq	-8(%rbp), %rax
	addq	$80, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rcx
	imulq	$96, %rcx, %rcx
	pushq	%rcx
	leaq	g_all(%rip), %rax
	popq	%rcx
	addq	%rcx, %rax
	addq	$32, %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	addq	$32, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
.Lepi_405:
	leave
	ret
	.size	bind_integer_constant, .-bind_integer_constant
	.text
	.type	check_stmt, @function
check_stmt:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$240, %rsp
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
	je	.L1072
	jmp	.Lepi_406
.L1072:
	movq	-8(%rbp), %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movabsq	$14, %rdx
	cmpq	%rdx, %rax
	je	.L1074
	movabsq	$0, %rdx
	cmpq	%rdx, %rax
	je	.L1075
	movabsq	$15, %rdx
	cmpq	%rdx, %rax
	je	.L1076
	movabsq	$1, %rdx
	cmpq	%rdx, %rax
	je	.L1077
	movabsq	$2, %rdx
	cmpq	%rdx, %rax
	je	.L1078
	movabsq	$3, %rdx
	cmpq	%rdx, %rax
	je	.L1079
	movabsq	$4, %rdx
	cmpq	%rdx, %rax
	je	.L1080
	movabsq	$6, %rdx
	cmpq	%rdx, %rax
	je	.L1081
	movabsq	$5, %rdx
	cmpq	%rdx, %rax
	je	.L1082
	movabsq	$12, %rdx
	cmpq	%rdx, %rax
	je	.L1083
	movabsq	$13, %rdx
	cmpq	%rdx, %rax
	je	.L1084
	movabsq	$7, %rdx
	cmpq	%rdx, %rax
	je	.L1085
	movabsq	$8, %rdx
	cmpq	%rdx, %rax
	je	.L1086
	movabsq	$9, %rdx
	cmpq	%rdx, %rax
	je	.L1087
	movabsq	$10, %rdx
	cmpq	%rdx, %rax
	je	.L1088
	movabsq	$11, %rdx
	cmpq	%rdx, %rax
	je	.L1089
	jmp	.L1090
.L1074:
	movq	-8(%rbp), %rax
	addq	$32, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, -16(%rbp)
	movq	-16(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	infer
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, -24(%rbp)
	movq	-24(%rbp), %rax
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
	jne	.L1093
	movq	-16(%rbp), %rax
	pushq	%rax
	leaq	-32(%rbp), %rax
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
.L1093:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1091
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
	leaq	.LC124(%rip), %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	diag_error
	addq	$8, %rsp
	addq	$24, %rsp
	jmp	.L1092
.L1091:
	movq	-32(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	xorq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1095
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
	leaq	.LC125(%rip), %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	diag_error
	addq	$8, %rsp
	addq	$24, %rsp
.L1095:
.L1092:
	jmp	.L1073
.L1075:
	movq	-8(%rbp), %rax
	addq	$32, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	infer
	addq	$8, %rsp
	addq	$8, %rsp
	jmp	.L1073
.L1076:
	movq	-8(%rbp), %rax
	addq	$32, %rax
	addq	$52, %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	addq	$32, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	subq	$8, %rsp
	movl	$0, %eax
	call	check_array_bounds
	addq	$8, %rsp
	addq	$16, %rsp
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
	movq	-8(%rbp), %rax
	addq	$32, %rax
	addq	$52, %rax
	movzbl	(%rax), %edx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1097
	movq	-8(%rbp), %rax
	addq	$16, %rax
	pushq	%rax
	movq	g_active_vla(%rip), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	leaq	g_active_vla(%rip), %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
.L1097:
	jmp	.L1073
.L1077:
	movq	-8(%rbp), %rax
	addq	$32, %rax
	addq	$24, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1099
	movq	-8(%rbp), %rax
	addq	$32, %rax
	addq	$8, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	sema_find_func
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, -40(%rbp)
	movq	-8(%rbp), %rax
	addq	$32, %rax
	addq	$8, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	sema_find_local
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, -48(%rbp)
	movq	-48(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1102
	movq	-48(%rbp), %rax
	addq	$40, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L1102:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1100
	movq	-48(%rbp), %rax
	addq	$40, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	jmp	.L1101
.L1100:
	movq	-40(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1103
	movq	-40(%rbp), %rax
	addq	$24, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	jmp	.L1104
.L1103:
	movq	$0, %rax
.L1104:
.L1101:
	movq	%rax, -56(%rbp)
	movq	-56(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1107
	movq	-56(%rbp), %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	addq	$32, %rax
	addq	$24, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	compatible_function_types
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
.L1107:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1106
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
	leaq	.LC126(%rip), %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	addq	$32, %rax
	addq	$8, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	24(%rsp), %rdi
	movq	16(%rsp), %rsi
	movq	8(%rsp), %rdx
	movq	0(%rsp), %rcx
	movl	$0, %eax
	call	diag_error
	addq	$32, %rsp
.L1106:
	movq	-8(%rbp), %rax
	addq	$32, %rax
	addq	$8, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	addq	$32, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$0, %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	var_add_static
	addq	$8, %rsp
	addq	$24, %rsp
	movq	%rax, -64(%rbp)
	movq	-64(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1109
	movq	-64(%rbp), %rax
	addq	$40, %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	addq	$32, %rax
	addq	$24, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	-64(%rbp), %rax
	addq	$80, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rcx
	imulq	$96, %rcx, %rcx
	pushq	%rcx
	leaq	g_all(%rip), %rax
	popq	%rcx
	addq	%rcx, %rax
	addq	$40, %rax
	pushq	%rax
	movq	-64(%rbp), %rax
	addq	$40, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
.L1109:
	jmp	.L1073
.L1099:
	movq	-8(%rbp), %rax
	addq	$32, %rax
	addq	$37, %rax
	movzbl	(%rax), %edx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1111
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	check_block_extern_object
	addq	$8, %rsp
	addq	$8, %rsp
	jmp	.L1073
.L1111:
	movq	-8(%rbp), %rax
	addq	$32, %rax
	addq	$8, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	sema_find_local
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, -72(%rbp)
	movq	-72(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	is_block_extern_object
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, %rdx
	testq	%rdx, %rdx
	setne	%dl
	movzbq	%dl, %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1114
	movq	-72(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	in_current_scope
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, %rdx
	testq	%rdx, %rdx
	setne	%dl
	movzbq	%dl, %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L1114:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1113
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
	leaq	.LC115(%rip), %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	addq	$32, %rax
	addq	$8, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	24(%rsp), %rdi
	movq	16(%rsp), %rsi
	movq	8(%rsp), %rdx
	movq	0(%rsp), %rcx
	movl	$0, %eax
	call	diag_error
	addq	$32, %rsp
.L1113:
	movq	-8(%rbp), %rax
	addq	$32, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1115
	movq	-8(%rbp), %rax
	addq	$32, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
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
.L1115:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, -80(%rbp)
	movzbl	-80(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1117
	movq	-8(%rbp), %rax
	addq	$32, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	addq	$32, %rax
	addq	$8, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	addq	$32, %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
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
	movq	32(%rsp), %rdi
	movq	24(%rsp), %rsi
	movq	16(%rsp), %rdx
	movq	8(%rsp), %rcx
	movq	0(%rsp), %r8
	subq	$8, %rsp
	movl	$0, %eax
	call	resolve_auto_type
	addq	$8, %rsp
	addq	$40, %rsp
.L1117:
	movq	-8(%rbp), %rax
	addq	$32, %rax
	addq	$56, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1120
	movq	-8(%rbp), %rax
	addq	$32, %rax
	addq	$56, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	addq	$32, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	movl	$0, %eax
	call	field_align_public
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
.L1120:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1119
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
	leaq	.LC120(%rip), %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	diag_error
	addq	$8, %rsp
	addq	$24, %rsp
.L1119:
	movq	-8(%rbp), %rax
	addq	$32, %rax
	addq	$52, %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	addq	$32, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	subq	$8, %rsp
	movl	$0, %eax
	call	check_array_bounds
	addq	$8, %rsp
	addq	$16, %rsp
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
	movq	-8(%rbp), %rax
	addq	$32, %rax
	addq	$52, %rax
	movzbl	(%rax), %edx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1122
	movq	-8(%rbp), %rax
	addq	$16, %rax
	pushq	%rax
	movq	g_active_vla(%rip), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	leaq	g_active_vla(%rip), %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
.L1122:
	movq	-8(%rbp), %rax
	addq	$32, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	has_evaluated_array_bound
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, %rdx
	testq	%rdx, %rdx
	setne	%dl
	movzbq	%dl, %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1124
	movq	-8(%rbp), %rax
	addq	$32, %rax
	addq	$36, %rax
	movzbl	(%rax), %edx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1126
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
	leaq	.LC127(%rip), %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	diag_error
	addq	$8, %rsp
	addq	$24, %rsp
.L1126:
	movq	$1, %rax
	pushq	%rax
	movq	$312, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	xcalloc
	addq	$16, %rsp
	movq	%rax, -88(%rbp)
	movq	-88(%rbp), %rax
	pushq	%rax
	movq	$19, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	movq	-88(%rbp), %rax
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
	movq	-88(%rbp), %rax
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
	movq	-88(%rbp), %rax
	addq	$16, %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	addq	$32, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	-8(%rbp), %rax
	addq	$32, %rax
	addq	$8, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-88(%rbp), %rax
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
	call	var_add_local
	addq	$8, %rsp
	addq	$24, %rsp
	movq	%rax, -96(%rbp)
	movq	-96(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1128
	movq	-8(%rbp), %rax
	addq	$32, %rax
	addq	$32, %rax
	pushq	%rax
	movq	-96(%rbp), %rax
	addq	$80, %rax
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
	movq	-96(%rbp), %rax
	addq	$16, %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	addq	$32, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	-96(%rbp), %rax
	addq	$80, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rcx
	imulq	$96, %rcx, %rcx
	pushq	%rcx
	leaq	g_all(%rip), %rax
	popq	%rcx
	addq	%rcx, %rax
	addq	$16, %rax
	pushq	%rax
	movq	-96(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	leaq	.LC128(%rip), %rax
	pushq	%rax
	subq	$8, %rsp
	movl	$0, %eax
	call	ty_ulong
	addq	$8, %rsp
	addq	$0, %rsp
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
	call	var_add_local
	addq	$8, %rsp
	addq	$24, %rsp
	movq	%rax, -104(%rbp)
	movq	-104(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1130
	movq	-8(%rbp), %rax
	addq	$32, %rax
	addq	$48, %rax
	pushq	%rax
	movq	-104(%rbp), %rax
	addq	$80, %rax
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
.L1130:
	movq	-8(%rbp), %rax
	addq	$32, %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, -112(%rbp)
	movq	-112(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1133
	movq	-112(%rbp), %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$16, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L1134
	movq	-112(%rbp), %rax
	addq	$56, %rax
	addq	$8, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L1134:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L1133:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1132
	movq	-112(%rbp), %rax
	addq	$4, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-112(%rbp), %rax
	addq	$8, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	leaq	.LC129(%rip), %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	diag_error
	addq	$8, %rsp
	addq	$24, %rsp
.L1132:
.L1128:
	jmp	.L1073
.L1124:
	movq	-8(%rbp), %rax
	addq	$32, %rax
	addq	$36, %rax
	movzbl	(%rax), %edx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1135
	movq	-8(%rbp), %rax
	addq	$32, %rax
	addq	$8, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	addq	$32, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	addq	$32, %rax
	addq	$40, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	var_add_static
	addq	$8, %rsp
	addq	$24, %rsp
	jmp	.L1136
.L1135:
	movq	-8(%rbp), %rax
	addq	$32, %rax
	addq	$8, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	addq	$32, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	addq	$32, %rax
	addq	$56, %rax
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
	call	var_add_local
	addq	$8, %rsp
	addq	$24, %rsp
.L1136:
	movq	%rax, -120(%rbp)
	movq	-120(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	xorq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1138
	jmp	.L1073
.L1138:
	movq	-8(%rbp), %rax
	addq	$32, %rax
	addq	$32, %rax
	pushq	%rax
	movq	-120(%rbp), %rax
	addq	$80, %rax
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
	movzbl	-80(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	xorq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1141
	movq	-8(%rbp), %rax
	addq	$32, %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L1141:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1140
	movq	-120(%rbp), %rax
	addq	$8, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	addq	$32, %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	check_initializer
	addq	$16, %rsp
.L1140:
	movq	-8(%rbp), %rax
	addq	$32, %rax
	addq	$38, %rax
	movzbl	(%rax), %edx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1143
	movq	-120(%rbp), %rax
	pushq	%rax
	movq	-120(%rbp), %rax
	addq	$8, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	addq	$32, %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	bind_integer_constant
	addq	$8, %rsp
	addq	$24, %rsp
.L1143:
	jmp	.L1073
.L1078:
	movq	-8(%rbp), %rax
	addq	$24, %rax
	movzbl	(%rax), %edx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1144
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -128(%rbp)
.L1146:
	movslq	-128(%rbp), %rax
	pushq	%rax
	movq	-8(%rbp), %rax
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
	je	.L1147
	movslq	-128(%rbp), %rax
	movq	%rax, %rcx
	imulq	$8, %rcx, %rcx
	pushq	%rcx
	movq	-8(%rbp), %rax
	addq	$32, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	popq	%rcx
	addq	%rcx, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	check_stmt
	addq	$8, %rsp
	addq	$8, %rsp
.L1148:
	leaq	-128(%rbp), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
	jmp	.L1146
.L1147:
	jmp	.L1145
.L1144:
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	check_block
	addq	$8, %rsp
	addq	$8, %rsp
.L1145:
	jmp	.L1073
.L1079:
	movq	-8(%rbp), %rax
	addq	$32, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	check_condition
	addq	$8, %rsp
	addq	$8, %rsp
	movq	-8(%rbp), %rax
	addq	$32, %rax
	addq	$8, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	check_stmt
	addq	$8, %rsp
	addq	$8, %rsp
	movq	-8(%rbp), %rax
	addq	$32, %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1150
	movq	-8(%rbp), %rax
	addq	$32, %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	check_stmt
	addq	$8, %rsp
	addq	$8, %rsp
.L1150:
	jmp	.L1073
.L1080:
	movq	-8(%rbp), %rax
	addq	$32, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	check_condition
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	g_loop_depth(%rip), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
	movq	-8(%rbp), %rax
	addq	$32, %rax
	addq	$8, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	check_stmt
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	g_loop_depth(%rip), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	subq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
	jmp	.L1073
.L1081:
	leaq	g_loop_depth(%rip), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
	movq	-8(%rbp), %rax
	addq	$32, %rax
	addq	$8, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	check_stmt
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	g_loop_depth(%rip), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	subq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
	movq	-8(%rbp), %rax
	addq	$32, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	check_condition
	addq	$8, %rsp
	addq	$8, %rsp
	jmp	.L1073
.L1082:
	movq	g_active_vla(%rip), %rax
	movq	%rax, -136(%rbp)
	movl	$0, %eax
	call	enter_scope
	addq	$0, %rsp
	movq	-8(%rbp), %rax
	addq	$32, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1152
	movq	-8(%rbp), %rax
	addq	$32, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	check_stmt
	addq	$8, %rsp
	addq	$8, %rsp
.L1152:
	movq	-8(%rbp), %rax
	addq	$32, %rax
	addq	$8, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1154
	movq	-8(%rbp), %rax
	addq	$32, %rax
	addq	$8, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	check_condition
	addq	$8, %rsp
	addq	$8, %rsp
.L1154:
	movq	-8(%rbp), %rax
	addq	$32, %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1156
	movq	-8(%rbp), %rax
	addq	$32, %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	infer
	addq	$8, %rsp
	addq	$8, %rsp
.L1156:
	leaq	g_loop_depth(%rip), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
	movq	-8(%rbp), %rax
	addq	$32, %rax
	addq	$24, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	check_stmt
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	g_loop_depth(%rip), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	subq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
	leaq	g_active_vla(%rip), %rax
	pushq	%rax
	movq	-136(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movl	$0, %eax
	call	leave_scope
	addq	$0, %rsp
	jmp	.L1073
.L1083:
	movq	-8(%rbp), %rax
	addq	$32, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	infer
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, -144(%rbp)
	movq	-144(%rbp), %rax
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
	je	.L1158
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
	leaq	.LC130(%rip), %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	diag_error
	addq	$8, %rsp
	addq	$24, %rsp
.L1158:
	movq	-144(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	integer_promote
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, -152(%rbp)
	leaq	g_switch_depth(%rip), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
	movq	g_active_vla(%rip), %rax
	movq	%rax, -160(%rbp)
	movl	$0, %eax
	call	enter_scope
	addq	$0, %rsp
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -168(%rbp)
.L1159:
	movslq	-168(%rbp), %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	addq	$32, %rax
	addq	$16, %rax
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
	je	.L1160
	movslq	-168(%rbp), %rax
	movq	%rax, %rcx
	imulq	$8, %rcx, %rcx
	pushq	%rcx
	movq	-8(%rbp), %rax
	addq	$32, %rax
	addq	$8, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	popq	%rcx
	addq	%rcx, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, -176(%rbp)
	movq	-176(%rbp), %rax
	movslq	(%rax), %rdx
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
	je	.L1163
	movq	g_active_vla(%rip), %rax
	pushq	%rax
	movq	-160(%rbp), %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1165
	movq	-176(%rbp), %rax
	addq	$4, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-176(%rbp), %rax
	addq	$8, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	leaq	.LC131(%rip), %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	diag_error
	addq	$8, %rsp
	addq	$24, %rsp
.L1165:
	movq	-176(%rbp), %rax
	addq	$32, %rax
	addq	$8, %rax
	movzbl	(%rax), %edx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, -184(%rbp)
	movzbl	-184(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	xorq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1168
	movq	-152(%rbp), %rax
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
.L1168:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1167
	movq	-176(%rbp), %rax
	addq	$32, %rax
	pushq	%rax
	movq	-152(%rbp), %rax
	pushq	%rax
	movq	-176(%rbp), %rax
	addq	$32, %rax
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
.L1167:
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -192(%rbp)
.L1169:
	movslq	-192(%rbp), %rax
	pushq	%rax
	movslq	-168(%rbp), %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setl	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1170
	movslq	-192(%rbp), %rax
	movq	%rax, %rcx
	imulq	$8, %rcx, %rcx
	pushq	%rcx
	movq	-8(%rbp), %rax
	addq	$32, %rax
	addq	$8, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	popq	%rcx
	addq	%rcx, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, -200(%rbp)
	movq	-200(%rbp), %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$13, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L1174
	movq	-200(%rbp), %rax
	addq	$32, %rax
	addq	$8, %rax
	movzbl	(%rax), %edx
	movq	%rdx, %rax
	pushq	%rax
	movzbl	-184(%rbp), %eax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L1174:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1173
	jmp	.L1171
.L1173:
	movzbl	-184(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	xorq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1177
	movq	-200(%rbp), %rax
	addq	$32, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-176(%rbp), %rax
	addq	$32, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L1177:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1176
	jmp	.L1171
.L1176:
	movq	-176(%rbp), %rax
	addq	$4, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-176(%rbp), %rax
	addq	$8, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movzbl	-184(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1178
	leaq	.LC132(%rip), %rax
	jmp	.L1179
.L1178:
	leaq	.LC133(%rip), %rax
.L1179:
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	diag_error
	addq	$8, %rsp
	addq	$24, %rsp
	jmp	.L1170
.L1171:
	leaq	-192(%rbp), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
	jmp	.L1169
.L1170:
.L1163:
	movq	-176(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	check_stmt
	addq	$8, %rsp
	addq	$8, %rsp
.L1161:
	leaq	-168(%rbp), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
	jmp	.L1159
.L1160:
	leaq	g_active_vla(%rip), %rax
	pushq	%rax
	movq	-160(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movl	$0, %eax
	call	leave_scope
	addq	$0, %rsp
	leaq	g_switch_depth(%rip), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	subq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
	jmp	.L1073
.L1084:
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -208(%rbp)
.L1180:
	movslq	-208(%rbp), %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	addq	$32, %rax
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
	je	.L1181
	movslq	-208(%rbp), %rax
	movq	%rax, %rcx
	imulq	$8, %rcx, %rcx
	pushq	%rcx
	movq	-8(%rbp), %rax
	addq	$32, %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	popq	%rcx
	addq	%rcx, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	check_stmt
	addq	$8, %rsp
	addq	$8, %rsp
.L1182:
	leaq	-208(%rbp), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
	jmp	.L1180
.L1181:
	jmp	.L1073
.L1085:
	movq	-8(%rbp), %rax
	addq	$32, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, -216(%rbp)
	movq	g_current_ret(%rip), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1183
	movq	g_current_ret(%rip), %rax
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
.L1183:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, -224(%rbp)
	movq	-216(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1184
	movq	-216(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	infer
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, -232(%rbp)
	movzbl	-224(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1186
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
	leaq	.LC134(%rip), %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	diag_error
	addq	$8, %rsp
	addq	$24, %rsp
	jmp	.L1187
.L1186:
	movq	-232(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1190
	movq	-232(%rbp), %rax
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
.L1190:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1188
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
	jmp	.L1189
.L1188:
	movq	g_current_ret(%rip), %rax
	pushq	%rax
	movq	-216(%rbp), %rax
	pushq	%rax
	movq	-232(%rbp), %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	check_scalar_conversion
	addq	$8, %rsp
	addq	$24, %rsp
.L1189:
.L1187:
	jmp	.L1185
.L1184:
	movq	g_current_ret(%rip), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1193
	movzbl	-224(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	xorq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L1193:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1192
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
	leaq	.LC136(%rip), %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	diag_error
	addq	$8, %rsp
	addq	$24, %rsp
.L1192:
.L1185:
	jmp	.L1073
.L1086:
	movslq	g_loop_depth(%rip), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	xorq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1196
	movslq	g_switch_depth(%rip), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	xorq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L1196:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1195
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
	leaq	.LC137(%rip), %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	diag_error
	addq	$8, %rsp
	addq	$24, %rsp
.L1195:
	jmp	.L1073
.L1087:
	movslq	g_loop_depth(%rip), %rax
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
	je	.L1198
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
	leaq	.LC138(%rip), %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	diag_error
	addq	$8, %rsp
	addq	$24, %rsp
.L1198:
	jmp	.L1073
.L1088:
	movq	-8(%rbp), %rax
	addq	$16, %rax
	pushq	%rax
	movq	g_active_vla(%rip), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	-8(%rbp), %rax
	addq	$32, %rax
	addq	$8, %rax
	pushq	%rax
	movq	g_gotos(%rip), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	leaq	g_gotos(%rip), %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	jmp	.L1073
.L1089:
	movq	-8(%rbp), %rax
	addq	$32, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	find_label
	addq	$8, %rsp
	addq	$8, %rsp
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1200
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
	leaq	.LC139(%rip), %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	addq	$32, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	24(%rsp), %rdi
	movq	16(%rsp), %rsi
	movq	8(%rsp), %rdx
	movq	0(%rsp), %rcx
	movl	$0, %eax
	call	diag_error
	addq	$32, %rsp
.L1200:
	movq	-8(%rbp), %rax
	addq	$16, %rax
	pushq	%rax
	movq	g_active_vla(%rip), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	-8(%rbp), %rax
	addq	$32, %rax
	addq	$24, %rax
	pushq	%rax
	leaq	g_label_count(%rip), %rax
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
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	movq	-8(%rbp), %rax
	addq	$32, %rax
	addq	$8, %rax
	pushq	%rax
	movq	g_labels(%rip), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	leaq	g_labels(%rip), %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	jmp	.L1073
.L1090:
	jmp	.L1073
.L1073:
.Lepi_406:
	leave
	ret
	.size	check_stmt, .-check_stmt
	.text
	.type	check_array_bounds, @function
check_array_bounds:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$48, %rsp
	movq	%rdi, %rax
	movq	%rax, -8(%rbp)
	movq	%rsi, %rax
	movq	%rax, -16(%rbp)
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, -24(%rbp)
.L1201:
	movq	-8(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1205
	movq	-8(%rbp), %rax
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
.L1205:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1204
	movq	-8(%rbp), %rax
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
	testq	%rax, %rax
	jne	.L1206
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
.L1206:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L1204:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1202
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
	testq	%rax, %rax
	jne	.L1209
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
.L1209:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1208
	jmp	.L1203
.L1208:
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
	movq	-8(%rbp), %rax
	addq	$304, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, -32(%rbp)
	movq	-32(%rbp), %rax
	addq	$32, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1211
	jmp	.L1203
.L1211:
	movq	-32(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	infer
	addq	$8, %rsp
	addq	$8, %rsp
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
	je	.L1213
	movq	-32(%rbp), %rax
	addq	$4, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-32(%rbp), %rax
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
.L1213:
	leaq	.LC141(%rip), %rax
	pushq	%rax
	subq	$8, %rsp
	movl	$0, %eax
	call	ty_ulong
	addq	$8, %rsp
	addq	$0, %rsp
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
	call	var_add_local
	addq	$8, %rsp
	addq	$24, %rsp
	movq	%rax, -40(%rbp)
	movq	-40(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1215
	movq	-32(%rbp), %rax
	addq	$32, %rax
	pushq	%rax
	movq	-40(%rbp), %rax
	addq	$80, %rax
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
	movq	-32(%rbp), %rax
	addq	$40, %rax
	pushq	%rax
	movq	-16(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
.L1215:
.L1203:
	leaq	-8(%rbp), %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	jmp	.L1201
.L1202:
	movzbl	-24(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_407
.Lepi_407:
	leave
	ret
	.size	check_array_bounds, .-check_array_bounds
	.text
	.type	check_func, @function
check_func:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$32, %rsp
	movq	%rdi, %rax
	movq	%rax, -8(%rbp)
	leaq	g_active_vla(%rip), %rax
	pushq	%rax
	leaq	g_labels(%rip), %rax
	pushq	%rax
	leaq	g_gotos(%rip), %rax
	pushq	%rax
	movq	$0, %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	leaq	g_label_count(%rip), %rax
	pushq	%rax
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	leaq	g_frame_size(%rip), %rax
	pushq	%rax
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	leaq	g_frame_alignment(%rip), %rax
	pushq	%rax
	movq	$16, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	leaq	g_scope_depth(%rip), %rax
	pushq	%rax
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	leaq	g_current_ret(%rip), %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	leaq	g_current_function_variadic(%rip), %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	addq	$60, %rax
	movzbl	(%rax), %edx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, %rdx
	popq	%rax
	movb	%dl, (%rax)
	movq	%rdx, %rax
	leaq	g_loop_depth(%rip), %rax
	pushq	%rax
	leaq	g_switch_depth(%rip), %rax
	pushq	%rax
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	movl	$0, %eax
	call	enter_scope
	addq	$0, %rsp
	movq	-8(%rbp), %rax
	addq	$40, %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	addq	$56, %rax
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
	je	.L1216
	movq	-8(%rbp), %rax
	addq	$56, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	jmp	.L1217
.L1216:
	movq	$1, %rax
.L1217:
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$4, %rax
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
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -16(%rbp)
.L1218:
	movslq	-16(%rbp), %rax
	pushq	%rax
	movq	-8(%rbp), %rax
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
	je	.L1219
	movslq	-16(%rbp), %rax
	movq	%rax, %rcx
	imulq	$8, %rcx, %rcx
	pushq	%rcx
	movq	-8(%rbp), %rax
	addq	$32, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	popq	%rcx
	addq	%rcx, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, -24(%rbp)
	movq	-24(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1223
	movq	-24(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	infer
	addq	$8, %rsp
	addq	$8, %rsp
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
.L1223:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1222
	movq	-24(%rbp), %rax
	addq	$4, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-24(%rbp), %rax
	addq	$8, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	leaq	.LC142(%rip), %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	diag_error
	addq	$8, %rsp
	addq	$24, %rsp
.L1222:
	movslq	-16(%rbp), %rax
	movq	%rax, %rcx
	imulq	$8, %rcx, %rcx
	pushq	%rcx
	movq	-8(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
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
	call	check_array_bounds
	addq	$16, %rsp
	movq	%rax, %rdx
	testq	%rdx, %rdx
	setne	%dl
	movzbq	%dl, %rdx
	movq	%rdx, %rax
	movslq	-16(%rbp), %rax
	movq	%rax, %rcx
	imulq	$8, %rcx, %rcx
	pushq	%rcx
	movq	-8(%rbp), %rax
	addq	$24, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	popq	%rcx
	addq	%rcx, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movslq	-16(%rbp), %rax
	movq	%rax, %rcx
	imulq	$8, %rcx, %rcx
	pushq	%rcx
	movq	-8(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	popq	%rcx
	addq	%rcx, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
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
	call	var_add_local
	addq	$8, %rsp
	addq	$24, %rsp
	movq	%rax, -32(%rbp)
	movslq	-16(%rbp), %rax
	movq	%rax, %rcx
	imulq	$4, %rcx, %rcx
	pushq	%rcx
	movq	-8(%rbp), %rax
	addq	$40, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	popq	%rcx
	addq	%rcx, %rax
	pushq	%rax
	movq	-32(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1224
	movq	-32(%rbp), %rax
	addq	$80, %rax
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
	jmp	.L1225
.L1224:
	movq	$0, %rax
.L1225:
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
.L1220:
	leaq	-16(%rbp), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
	jmp	.L1218
.L1219:
	movq	-8(%rbp), %rax
	addq	$64, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1227
	movq	-8(%rbp), %rax
	addq	$64, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	check_block
	addq	$8, %rsp
	addq	$8, %rsp
.L1227:
	movl	$0, %eax
	call	resolve_gotos
	addq	$0, %rsp
	movq	-8(%rbp), %rax
	addq	$52, %rax
	pushq	%rax
	subq	$8, %rsp
	movl	$0, %eax
	call	sema_frame_size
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
	movq	-8(%rbp), %rax
	addq	$48, %rax
	pushq	%rax
	movslq	g_frame_alignment(%rip), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	movl	$0, %eax
	call	leave_scope
	addq	$0, %rsp
	leaq	g_current_ret(%rip), %rax
	pushq	%rax
	movq	$0, %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	leaq	g_current_function_variadic(%rip), %rax
	pushq	%rax
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, %rdx
	popq	%rax
	movb	%dl, (%rax)
	movq	%rdx, %rax
.Lepi_408:
	leave
	ret
	.size	check_func, .-check_func
	.text
	.globl	sema_find_func_pub
	.type	sema_find_func_pub, @function
sema_find_func_pub:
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
	call	sema_find_func
	addq	$8, %rsp
	addq	$8, %rsp
	jmp	.Lepi_409
.Lepi_409:
	leave
	ret
	.size	sema_find_func_pub, .-sema_find_func_pub
	.text
	.type	register_forward_decls, @function
register_forward_decls:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$32, %rsp
	movq	%rdi, %rax
	movq	%rax, -8(%rbp)
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -16(%rbp)
.L1228:
	movslq	-16(%rbp), %rax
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
	je	.L1229
	movslq	-16(%rbp), %rax
	movq	%rax, %rcx
	imulq	$8, %rcx, %rcx
	pushq	%rcx
	movq	-8(%rbp), %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	popq	%rcx
	addq	%rcx, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, -24(%rbp)
	movq	-24(%rbp), %rax
	addq	$8, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	sema_find_func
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
	je	.L1231
	leaq	-32(%rbp), %rax
	pushq	%rax
	subq	$8, %rsp
	movl	$0, %eax
	call	func_add
	addq	$8, %rsp
	addq	$0, %rsp
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	-32(%rbp), %rax
	pushq	%rax
	movq	-24(%rbp), %rax
	addq	$8, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	-32(%rbp), %rax
	addq	$8, %rax
	pushq	%rax
	movq	-24(%rbp), %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	-32(%rbp), %rax
	addq	$16, %rax
	pushq	%rax
	movq	-24(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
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
	addq	$32, %rax
	pushq	%rax
	movq	-24(%rbp), %rax
	addq	$56, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	movq	-32(%rbp), %rax
	addq	$36, %rax
	pushq	%rax
	movq	-24(%rbp), %rax
	addq	$60, %rax
	movzbl	(%rax), %edx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, %rdx
	popq	%rax
	movb	%dl, (%rax)
	movq	%rdx, %rax
	jmp	.L1232
.L1231:
	movq	-32(%rbp), %rax
	addq	$24, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-24(%rbp), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	compatible_function_types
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
	je	.L1234
	movq	-24(%rbp), %rax
	addq	$76, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-24(%rbp), %rax
	addq	$80, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	leaq	.LC126(%rip), %rax
	pushq	%rax
	movq	-24(%rbp), %rax
	addq	$8, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	24(%rsp), %rdi
	movq	16(%rsp), %rsi
	movq	8(%rsp), %rdx
	movq	0(%rsp), %rcx
	movl	$0, %eax
	call	diag_error
	addq	$32, %rsp
.L1234:
.L1232:
	movq	-24(%rbp), %rax
	addq	$72, %rax
	movzbl	(%rax), %edx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1237
	movq	-32(%rbp), %rax
	addq	$37, %rax
	movzbl	(%rax), %edx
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
	movq	-24(%rbp), %rax
	addq	$76, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-24(%rbp), %rax
	addq	$80, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	leaq	.LC143(%rip), %rax
	pushq	%rax
	movq	-24(%rbp), %rax
	addq	$8, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	24(%rsp), %rdi
	movq	16(%rsp), %rsi
	movq	8(%rsp), %rdx
	movq	0(%rsp), %rcx
	movl	$0, %eax
	call	diag_error
	addq	$32, %rsp
.L1236:
	movq	-24(%rbp), %rax
	addq	$72, %rax
	movzbl	(%rax), %edx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1239
	movq	-32(%rbp), %rax
	addq	$37, %rax
	pushq	%rax
	movq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, %rdx
	popq	%rax
	movb	%dl, (%rax)
	movq	%rdx, %rax
.L1239:
.L1230:
	leaq	-16(%rbp), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
	jmp	.L1228
.L1229:
.Lepi_410:
	leave
	ret
	.size	register_forward_decls, .-register_forward_decls
	.text
	.type	composite_object_type, @function
composite_object_type:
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
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1241
	movq	-8(%rbp), %rax
	jmp	.Lepi_411
.L1241:
	movq	-8(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	xorq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L1246
	movq	-16(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	xorq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L1246:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L1245
	movq	-8(%rbp), %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-16(%rbp), %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L1245:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L1244
	movq	-8(%rbp), %rax
	addq	$9, %rax
	movzbl	(%rax), %edx
	movq	%rdx, %rax
	pushq	%rax
	movq	-16(%rbp), %rax
	addq	$9, %rax
	movzbl	(%rax), %edx
	movq	%rdx, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L1244:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1243
	movq	$0, %rax
	jmp	.Lepi_411
.L1243:
	movq	-8(%rbp), %rax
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
	jne	.L1247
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
.L1247:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, -24(%rbp)
	movq	-8(%rbp), %rax
	addq	$12, %rax
	movl	(%rax), %edx
	movq	%rdx, %rax
	pushq	%rax
	movq	-16(%rbp), %rax
	addq	$12, %rax
	movl	(%rax), %edx
	movq	%rdx, %rax
	movq	%rax, %rcx
	popq	%rax
	movl	%eax, %eax
	movl	%ecx, %ecx
	cmpq	%rcx, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1250
	movzbl	-24(%rbp), %eax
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
	movq	$0, %rax
	jmp	.Lepi_411
.L1249:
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
	jne	.L1253
	movq	-8(%rbp), %rax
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
.L1253:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1252
	movq	-8(%rbp), %rax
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
	testq	%rax, %rax
	je	.L1256
	movq	-8(%rbp), %rax
	addq	$24, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-16(%rbp), %rax
	addq	$24, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	compatible_function_types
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
.L1256:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1255
	movq	$0, %rax
	jmp	.Lepi_411
.L1255:
	movq	-8(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-16(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	composite_object_type
	addq	$16, %rsp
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
	je	.L1258
	movq	$0, %rax
	jmp	.Lepi_411
.L1258:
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
	je	.L1263
	movq	-8(%rbp), %rax
	addq	$32, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L1263:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1262
	movq	-16(%rbp), %rax
	addq	$32, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L1262:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1261
	movq	-8(%rbp), %rax
	addq	$32, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-16(%rbp), %rax
	addq	$32, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L1261:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1260
	movq	$0, %rax
	jmp	.Lepi_411
.L1260:
	movq	-8(%rbp), %rax
	movq	%rax, -40(%rbp)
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
	je	.L1267
	movq	-8(%rbp), %rax
	addq	$32, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	xorq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L1267:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1266
	movq	-16(%rbp), %rax
	addq	$32, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L1266:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1265
	leaq	-40(%rbp), %rax
	pushq	%rax
	movq	-16(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
.L1265:
	movq	-32(%rbp), %rax
	pushq	%rax
	movq	-40(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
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
	je	.L1269
	movq	-40(%rbp), %rax
	jmp	.Lepi_411
.L1269:
	movq	$312, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	xmalloc
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, -48(%rbp)
	movq	-48(%rbp), %rax
	pushq	%rax
	movq	-40(%rbp), %rax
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
	movq	-48(%rbp), %rax
	addq	$16, %rax
	pushq	%rax
	movq	-32(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	-48(%rbp), %rax
	jmp	.Lepi_411
.L1252:
	movq	-8(%rbp), %rax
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
	je	.L1271
	movq	-8(%rbp), %rax
	addq	$36, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-16(%rbp), %rax
	addq	$36, %rax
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
	testq	%rax, %rax
	je	.L1274
	movq	-8(%rbp), %rax
	addq	$8, %rax
	movzbl	(%rax), %edx
	movq	%rdx, %rax
	pushq	%rax
	movq	-16(%rbp), %rax
	addq	$8, %rax
	movzbl	(%rax), %edx
	movq	%rdx, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L1274:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1272
	movq	-8(%rbp), %rax
	jmp	.L1273
.L1272:
	movq	$0, %rax
.L1273:
	jmp	.Lepi_411
.L1271:
	movq	-8(%rbp), %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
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
	je	.L1276
	movq	-8(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-16(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	composite_object_type
	addq	$16, %rsp
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1277
	movq	-8(%rbp), %rax
	jmp	.L1278
.L1277:
	movq	$0, %rax
.L1278:
	jmp	.Lepi_411
.L1276:
	movq	-8(%rbp), %rax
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
	jne	.L1282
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
.L1282:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L1281
	movq	-8(%rbp), %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$23, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L1281:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1280
	movq	-8(%rbp), %rax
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
	je	.L1286
	movq	-8(%rbp), %rax
	addq	$40, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-16(%rbp), %rax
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
.L1286:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L1285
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
	testq	%rax, %rax
	je	.L1287
	movq	-8(%rbp), %rax
	addq	$44, %rax
	pushq	%rax
	movq	-16(%rbp), %rax
	addq	$44, %rax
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
.L1287:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L1285:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1283
	movq	-8(%rbp), %rax
	jmp	.L1284
.L1283:
	movq	$0, %rax
.L1284:
	jmp	.Lepi_411
.L1280:
	movq	-8(%rbp), %rax
	jmp	.Lepi_411
.Lepi_411:
	leave
	ret
	.size	composite_object_type, .-composite_object_type
	.text
	.type	update_global_type, @function
update_global_type:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$16, %rsp
	movq	%rdi, %rax
	movq	%rax, -8(%rbp)
	movq	%rsi, %rax
	movq	%rax, -16(%rbp)
	movq	-8(%rbp), %rax
	addq	$8, %rax
	pushq	%rax
	movq	-16(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	-8(%rbp), %rax
	addq	$68, %rax
	pushq	%rax
	movq	-16(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	movl	$0, %eax
	call	field_size_public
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
	movq	-8(%rbp), %rax
	addq	$72, %rax
	pushq	%rax
	movq	-16(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	movl	$0, %eax
	call	field_align_public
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
	movq	-8(%rbp), %rax
	addq	$80, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movslq	g_n_all(%rip), %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setl	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1289
	movq	-8(%rbp), %rax
	addq	$80, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rcx
	imulq	$96, %rcx, %rcx
	pushq	%rcx
	leaq	g_all(%rip), %rax
	popq	%rcx
	addq	%rcx, %rax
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
.L1289:
.Lepi_412:
	leave
	ret
	.size	update_global_type, .-update_global_type
	.text
	.type	merge_global, @function
merge_global:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$32, %rsp
	movq	%rdi, %rax
	movq	%rax, -8(%rbp)
	movq	%rsi, %rax
	movq	%rax, -16(%rbp)
	movq	-8(%rbp), %rax
	addq	$48, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, -24(%rbp)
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
	movl	$0, %eax
	call	composite_object_type
	addq	$16, %rsp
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
	je	.L1290
	movq	-16(%rbp), %rax
	addq	$36, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-16(%rbp), %rax
	addq	$40, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	leaq	.LC119(%rip), %rax
	pushq	%rax
	movq	-16(%rbp), %rax
	addq	$8, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	24(%rsp), %rdi
	movq	16(%rsp), %rsi
	movq	8(%rsp), %rdx
	movq	0(%rsp), %rcx
	movl	$0, %eax
	call	diag_error
	addq	$32, %rsp
	jmp	.L1291
.L1290:
	movq	-24(%rbp), %rax
	pushq	%rax
	movq	-32(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	-32(%rbp), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	update_global_type
	addq	$16, %rsp
.L1291:
	movq	-24(%rbp), %rax
	addq	$33, %rax
	movzbl	(%rax), %edx
	movq	%rdx, %rax
	pushq	%rax
	movq	-16(%rbp), %rax
	addq	$33, %rax
	movzbl	(%rax), %edx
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
	je	.L1294
	movq	-16(%rbp), %rax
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
.L1294:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1293
	movq	-16(%rbp), %rax
	addq	$36, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-16(%rbp), %rax
	addq	$40, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	leaq	.LC144(%rip), %rax
	pushq	%rax
	movq	-16(%rbp), %rax
	addq	$8, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	24(%rsp), %rdi
	movq	16(%rsp), %rsi
	movq	8(%rsp), %rdx
	movq	0(%rsp), %rcx
	movl	$0, %eax
	call	diag_error
	addq	$32, %rsp
.L1293:
	movq	-24(%rbp), %rax
	addq	$28, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1298
	movq	-16(%rbp), %rax
	addq	$28, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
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
	addq	$28, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-16(%rbp), %rax
	addq	$28, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L1297:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1296
	movq	-16(%rbp), %rax
	addq	$36, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-16(%rbp), %rax
	addq	$40, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	leaq	.LC121(%rip), %rax
	pushq	%rax
	movq	-16(%rbp), %rax
	addq	$8, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	24(%rsp), %rdi
	movq	16(%rsp), %rsi
	movq	8(%rsp), %rdx
	movq	0(%rsp), %rcx
	movl	$0, %eax
	call	diag_error
	addq	$32, %rsp
.L1296:
	movq	-16(%rbp), %rax
	addq	$28, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-24(%rbp), %rax
	addq	$28, %rax
	movslq	(%rax), %rdx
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
	je	.L1300
	movq	-24(%rbp), %rax
	addq	$28, %rax
	pushq	%rax
	movq	-16(%rbp), %rax
	addq	$28, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
.L1300:
	movq	-16(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1301
	movq	-24(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1303
	movq	-16(%rbp), %rax
	addq	$36, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-16(%rbp), %rax
	addq	$40, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	leaq	.LC145(%rip), %rax
	pushq	%rax
	movq	-16(%rbp), %rax
	addq	$8, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	24(%rsp), %rdi
	movq	16(%rsp), %rsi
	movq	8(%rsp), %rdx
	movq	0(%rsp), %rcx
	movl	$0, %eax
	call	diag_error
	addq	$32, %rsp
	jmp	.L1304
.L1303:
	movq	-24(%rbp), %rax
	addq	$16, %rax
	pushq	%rax
	movq	-16(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	-24(%rbp), %rax
	addq	$35, %rax
	pushq	%rax
	movq	-16(%rbp), %rax
	addq	$35, %rax
	movzbl	(%rax), %edx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, %rdx
	popq	%rax
	movb	%dl, (%rax)
	movq	%rdx, %rax
.L1304:
	jmp	.L1302
.L1301:
	movq	-24(%rbp), %rax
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
	je	.L1307
	movq	-16(%rbp), %rax
	addq	$35, %rax
	movzbl	(%rax), %edx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L1307:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1306
	movq	-24(%rbp), %rax
	addq	$35, %rax
	pushq	%rax
	movq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, %rdx
	popq	%rax
	movb	%dl, (%rax)
	movq	%rdx, %rax
.L1306:
.L1302:
	movq	-24(%rbp), %rax
	addq	$32, %rax
	pushq	%rax
	movq	-24(%rbp), %rax
	addq	$32, %rax
	movzbl	(%rax), %edx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1308
	movq	-16(%rbp), %rax
	addq	$32, %rax
	movzbl	(%rax), %edx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L1308:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, %rdx
	popq	%rax
	movb	%dl, (%rax)
	movq	%rdx, %rax
.Lepi_413:
	leave
	ret
	.size	merge_global, .-merge_global
	.text
	.globl	sema_program
	.type	sema_program, @function
sema_program:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$144, %rsp
	movq	%rdi, %rax
	movq	%rax, -8(%rbp)
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	register_forward_decls
	addq	$8, %rsp
	addq	$8, %rsp
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -16(%rbp)
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -24(%rbp)
.L1309:
	movslq	-24(%rbp), %rax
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
	je	.L1310
	movslq	-24(%rbp), %rax
	movq	%rax, %rcx
	imulq	$48, %rcx, %rcx
	pushq	%rcx
	movq	-8(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	popq	%rcx
	addq	%rcx, %rax
	movq	0(%rax), %rdx
	movq	%rdx, -72(%rbp)
	movq	8(%rax), %rdx
	movq	%rdx, -64(%rbp)
	movq	16(%rax), %rdx
	movq	%rdx, -56(%rbp)
	movq	24(%rax), %rdx
	movq	%rdx, -48(%rbp)
	movq	32(%rax), %rdx
	movq	%rdx, -40(%rbp)
	movq	40(%rax), %rdx
	movq	%rdx, -32(%rbp)
	leaq	-72(%rbp), %rax
	movq	%rax, -80(%rbp)
	movq	-80(%rbp), %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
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
	movq	%rax, -88(%rbp)
	movzbl	-88(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1314
	movq	-80(%rbp), %rax
	addq	$8, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	leaq	.LC146(%rip), %rax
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
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L1314:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1313
	movq	-80(%rbp), %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-80(%rbp), %rax
	addq	$8, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-80(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-80(%rbp), %rax
	addq	$36, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-80(%rbp), %rax
	addq	$40, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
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
	call	resolve_auto_type
	addq	$8, %rsp
	addq	$40, %rsp
.L1313:
	movq	-80(%rbp), %rax
	addq	$35, %rax
	pushq	%rax
	movq	-80(%rbp), %rax
	addq	$28, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1315
	movq	-80(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L1316
	movq	-80(%rbp), %rax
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
.L1316:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L1315:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, %rdx
	popq	%rax
	movb	%dl, (%rax)
	movq	%rdx, %rax
	movq	-80(%rbp), %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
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
	je	.L1320
	movq	-80(%rbp), %rax
	addq	$28, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L1320:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1319
	movq	-80(%rbp), %rax
	addq	$28, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-80(%rbp), %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	movl	$0, %eax
	call	field_align_public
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
.L1319:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1318
	movq	-80(%rbp), %rax
	addq	$36, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-80(%rbp), %rax
	addq	$40, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	leaq	.LC120(%rip), %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	diag_error
	addq	$8, %rsp
	addq	$24, %rsp
.L1318:
	movq	-80(%rbp), %rax
	addq	$8, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	sema_find_var
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, -96(%rbp)
	movq	-96(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1321
	movq	-96(%rbp), %rax
	pushq	%rax
	movq	-80(%rbp), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	merge_global
	addq	$16, %rsp
	jmp	.L1322
.L1321:
	movslq	-16(%rbp), %rax
	movq	%rax, %rcx
	imulq	$48, %rcx, %rcx
	pushq	%rcx
	movq	-8(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	popq	%rcx
	addq	%rcx, %rax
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
	movq	24(%rsi), %rdx
	movq	%rdx, 24(%rax)
	movq	32(%rsi), %rdx
	movq	%rdx, 32(%rax)
	movq	40(%rsi), %rdx
	movq	%rdx, 40(%rax)
	leaq	-96(%rbp), %rax
	pushq	%rax
	movq	-80(%rbp), %rax
	addq	$8, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-80(%rbp), %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	subq	$8, %rsp
	movl	$0, %eax
	call	var_add_global
	addq	$8, %rsp
	addq	$16, %rsp
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	-96(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1324
	movq	-96(%rbp), %rax
	addq	$48, %rax
	pushq	%rax
	movslq	-16(%rbp), %rax
	movq	%rax, %rcx
	imulq	$48, %rcx, %rcx
	pushq	%rcx
	movq	-8(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	popq	%rcx
	addq	%rcx, %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
.L1324:
	leaq	-16(%rbp), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
.L1322:
	movq	-96(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1326
	movq	-96(%rbp), %rax
	pushq	%rax
	movq	-80(%rbp), %rax
	addq	$36, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-80(%rbp), %rax
	addq	$40, %rax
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
	call	record_file_object_type
	addq	$8, %rsp
	addq	$24, %rsp
.L1326:
	movzbl	-88(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	xorq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1330
	movq	-80(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L1330:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1329
	movq	-80(%rbp), %rax
	addq	$34, %rax
	movzbl	(%rax), %edx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	xorq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L1329:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1328
	movq	-80(%rbp), %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-80(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	check_initializer
	addq	$16, %rsp
.L1328:
	movq	-80(%rbp), %rax
	addq	$24, %rax
	movzbl	(%rax), %edx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1333
	movq	-80(%rbp), %rax
	addq	$34, %rax
	movzbl	(%rax), %edx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	xorq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L1333:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1332
	movq	-96(%rbp), %rax
	pushq	%rax
	movq	-80(%rbp), %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-80(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	bind_integer_constant
	addq	$8, %rsp
	addq	$24, %rsp
.L1332:
.L1311:
	leaq	-24(%rbp), %rax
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
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -104(%rbp)
.L1334:
	movslq	-104(%rbp), %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	addq	$40, %rax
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
	je	.L1335
	movslq	-104(%rbp), %rax
	movq	%rax, %rcx
	imulq	$8, %rcx, %rcx
	pushq	%rcx
	movq	-8(%rbp), %rax
	addq	$32, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	popq	%rcx
	addq	%rcx, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	check_stmt
	addq	$8, %rsp
	addq	$8, %rsp
.L1336:
	leaq	-104(%rbp), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
	jmp	.L1334
.L1335:
	movq	-8(%rbp), %rax
	addq	$24, %rax
	pushq	%rax
	movslq	-16(%rbp), %rax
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
	movq	%rax, -112(%rbp)
.L1337:
	movslq	-112(%rbp), %rax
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
	je	.L1338
	movslq	-112(%rbp), %rax
	movq	%rax, %rcx
	imulq	$48, %rcx, %rcx
	pushq	%rcx
	movq	-8(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	popq	%rcx
	addq	%rcx, %rax
	movq	%rax, -120(%rbp)
	movq	-120(%rbp), %rax
	addq	$32, %rax
	movzbl	(%rax), %edx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1342
	movq	-120(%rbp), %rax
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
.L1342:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1341
	jmp	.L1339
.L1341:
	movq	-120(%rbp), %rax
	addq	$28, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1345
	movq	-120(%rbp), %rax
	addq	$35, %rax
	movzbl	(%rax), %edx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	xorq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L1345:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1344
	movq	-120(%rbp), %rax
	addq	$36, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-120(%rbp), %rax
	addq	$40, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	leaq	.LC147(%rip), %rax
	pushq	%rax
	movq	-120(%rbp), %rax
	addq	$8, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	24(%rsp), %rdi
	movq	16(%rsp), %rsi
	movq	8(%rsp), %rdx
	movq	0(%rsp), %rcx
	movl	$0, %eax
	call	diag_error
	addq	$32, %rsp
.L1344:
	movq	-120(%rbp), %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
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
	je	.L1350
	movq	-120(%rbp), %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	addq	$32, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	xorq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L1350:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1349
	movq	-120(%rbp), %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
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
.L1349:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1348
	movq	-120(%rbp), %rax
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
.L1348:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1347
	movq	-120(%rbp), %rax
	addq	$33, %rax
	movzbl	(%rax), %edx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1351
	movq	-120(%rbp), %rax
	addq	$36, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-120(%rbp), %rax
	addq	$40, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	leaq	.LC148(%rip), %rax
	pushq	%rax
	movq	-120(%rbp), %rax
	addq	$8, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	24(%rsp), %rdi
	movq	16(%rsp), %rsi
	movq	8(%rsp), %rdx
	movq	0(%rsp), %rcx
	movl	$0, %eax
	call	diag_error
	addq	$32, %rsp
	jmp	.L1352
.L1351:
	movq	$312, %rax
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
	movq	-120(%rbp), %rax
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
	movq	-128(%rbp), %rax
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
	movq	-120(%rbp), %rax
	pushq	%rax
	movq	-128(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	-120(%rbp), %rax
	addq	$8, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	sema_find_var
	addq	$8, %rsp
	addq	$8, %rsp
	pushq	%rax
	movq	-128(%rbp), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	update_global_type
	addq	$16, %rsp
.L1352:
.L1347:
.L1339:
	leaq	-112(%rbp), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
	jmp	.L1337
.L1338:
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -136(%rbp)
.L1353:
	movslq	-136(%rbp), %rax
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
	je	.L1354
	movslq	-136(%rbp), %rax
	movq	%rax, %rcx
	imulq	$8, %rcx, %rcx
	pushq	%rcx
	movq	-8(%rbp), %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	popq	%rcx
	addq	%rcx, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	addq	$72, %rax
	movzbl	(%rax), %edx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1357
	movslq	-136(%rbp), %rax
	movq	%rax, %rcx
	imulq	$8, %rcx, %rcx
	pushq	%rcx
	movq	-8(%rbp), %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	popq	%rcx
	addq	%rcx, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	check_func
	addq	$8, %rsp
	addq	$8, %rsp
.L1357:
.L1355:
	leaq	-136(%rbp), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
	jmp	.L1353
.L1354:
	movl	$0, %eax
	call	diag_errors
	addq	$0, %rsp
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	jmp	.Lepi_414
.Lepi_414:
	leave
	ret
	.size	sema_program, .-sema_program
	.section .note.GNU-stack,"",@progbits
	.section .rodata
.LC0:
	.byte	115,113,114,116
	.byte	0
	.section .rodata
.LC1:
	.byte	115,113,114,116,102
	.byte	0
	.section .rodata
.LC2:
	.byte	102,97,98,115
	.byte	0
	.section .rodata
.LC3:
	.byte	102,97,98,115,102
	.byte	0
	.section .rodata
.LC4:
	.byte	115,105,110
	.byte	0
	.section .rodata
.LC5:
	.byte	99,111,115
	.byte	0
	.section .rodata
.LC6:
	.byte	116,97,110
	.byte	0
	.section .rodata
.LC7:
	.byte	97,115,105,110
	.byte	0
	.section .rodata
.LC8:
	.byte	97,99,111,115
	.byte	0
	.section .rodata
.LC9:
	.byte	97,116,97,110
	.byte	0
	.section .rodata
.LC10:
	.byte	97,116,97,110,50
	.byte	0
	.section .rodata
.LC11:
	.byte	115,105,110,104
	.byte	0
	.section .rodata
.LC12:
	.byte	99,111,115,104
	.byte	0
	.section .rodata
.LC13:
	.byte	116,97,110,104
	.byte	0
	.section .rodata
.LC14:
	.byte	101,120,112
	.byte	0
	.section .rodata
.LC15:
	.byte	101,120,112,50
	.byte	0
	.section .rodata
.LC16:
	.byte	101,120,112,109,49
	.byte	0
	.section .rodata
.LC17:
	.byte	108,111,103
	.byte	0
	.section .rodata
.LC18:
	.byte	108,111,103,50
	.byte	0
	.section .rodata
.LC19:
	.byte	108,111,103,49,48
	.byte	0
	.section .rodata
.LC20:
	.byte	108,111,103,49,112
	.byte	0
	.section .rodata
.LC21:
	.byte	112,111,119
	.byte	0
	.section .rodata
.LC22:
	.byte	102,108,111,111,114
	.byte	0
	.section .rodata
.LC23:
	.byte	99,101,105,108
	.byte	0
	.section .rodata
.LC24:
	.byte	114,111,117,110,100
	.byte	0
	.section .rodata
.LC25:
	.byte	116,114,117,110,99
	.byte	0
	.section .rodata
.LC26:
	.byte	114,105,110,116
	.byte	0
	.section .rodata
.LC27:
	.byte	110,101,97,114,98,121,105,110,116
	.byte	0
	.section .rodata
.LC28:
	.byte	102,109,111,100
	.byte	0
	.section .rodata
.LC29:
	.byte	114,101,109,97,105,110,100,101,114
	.byte	0
	.section .rodata
.LC30:
	.byte	99,98,114,116
	.byte	0
	.section .rodata
.LC31:
	.byte	104,121,112,111,116
	.byte	0
	.section .rodata
.LC32:
	.byte	108,100,101,120,112
	.byte	0
	.section .rodata
.LC33:
	.byte	102,114,101,120,112
	.byte	0
	.section .rodata
.LC34:
	.byte	109,111,100,102
	.byte	0
	.section .rodata
.LC35:
	.byte	99,111,112,121,115,105,103,110
	.byte	0
	.section .rodata
.LC36:
	.byte	102,109,97,120
	.byte	0
	.section .rodata
.LC37:
	.byte	102,109,105,110
	.byte	0
	.section .rodata
.LC38:
	.byte	102,100,105,109
	.byte	0
	.section .rodata
.LC39:
	.byte	102,109,97
	.byte	0
	.section .rodata
.LC40:
	.byte	101,114,102
	.byte	0
	.section .rodata
.LC41:
	.byte	101,114,102,99
	.byte	0
	.section .rodata
.LC42:
	.byte	116,103,97,109,109,97
	.byte	0
	.section .rodata
.LC43:
	.byte	108,103,97,109,109,97
	.byte	0
	.section .rodata
.LC44:
	.byte	110,101,120,116,97,102,116,101,114
	.byte	0
	.section .rodata
.LC45:
	.byte	115,99,97,108,98,110
	.byte	0
	.section .rodata
.LC46:
	.byte	105,108,111,103,98
	.byte	0
	.section .rodata
.LC47:
	.byte	108,111,103,98
	.byte	0
	.section .rodata
.LC48:
	.byte	110,97,110
	.byte	0
	.section .rodata
.LC49:
	.byte	116,111,111,32,109,97,110,121,32,118,97,114,105,97,98,108
	.byte	101,115
	.byte	0
	.section .rodata
.LC50:
	.byte	116,111,111,32,109,97,110,121,32,103,108,111,98,97,108,115
	.byte	0
	.section .rodata
.LC51:
	.byte	99,111,110,100,105,116,105,111,110,32,109,117,115,116,32,104
	.byte	97,118,101,32,115,99,97,108,97,114,32,116,121,112,101
	.byte	0
	.section .rodata
.LC52:
	.byte	105,109,112,108,105,99,105,116,32,99,111,110,118,101,114,115
	.byte	105,111,110,32,102,114,111,109,32,112,111,105,110,116,101,114
	.byte	32,116,111,32,97,114,105,116,104,109,101,116,105,99,32,116
	.byte	121,112,101,32,114,101,113,117,105,114,101,115,32,98,111,111
	.byte	108
	.byte	0
	.section .rodata
.LC53:
	.byte	105,109,112,108,105,99,105,116,32,99,111,110,118,101,114,115
	.byte	105,111,110,32,116,111,32,112,111,105,110,116,101,114,32,114
	.byte	101,113,117,105,114,101,115,32,97,32,112,111,105,110,116,101
	.byte	114,32,111,114,32,110,117,108,108,32,112,111,105,110,116,101
	.byte	114,32,99,111,110,115,116,97,110,116
	.byte	0
	.section .rodata
.LC54:
	.byte	99,111,110,118,101,114,115,105,111,110,32,98,101,116,119,101
	.byte	101,110,32,105,110,99,111,109,112,97,116,105,98,108,101,32
	.byte	102,117,110,99,116,105,111,110,32,112,111,105,110,116,101,114
	.byte	32,116,121,112,101,115
	.byte	0
	.section .rodata
.LC55:
	.byte	112,111,105,110,116,101,114,32,99,111,110,118,101,114,115,105
	.byte	111,110,32,100,105,115,99,97,114,100,115,32,113,117,97,108
	.byte	105,102,105,101,114,115,32,102,114,111,109,32,116,104,101,32
	.byte	112,111,105,110,116,101,100,45,116,111,32,116,121,112,101
	.byte	0
	.section .rodata
.LC56:
	.byte	99,111,110,118,101,114,115,105,111,110,32,98,101,116,119,101
	.byte	101,110,32,105,110,99,111,109,112,97,116,105,98,108,101,32
	.byte	112,111,105,110,116,101,114,32,116,121,112,101,115
	.byte	0
	.section .rodata
.LC57:
	.byte	99,97,108,108,101,100,32,101,120,112,114,101,115,115,105,111
	.byte	110,32,100,111,101,115,32,110,111,116,32,104,97,118,101,32
	.byte	102,117,110,99,116,105,111,110,32,112,111,105,110,116,101,114
	.byte	32,116,121,112,101
	.byte	0
	.section .rodata
.LC58:
	.byte	119,114,111,110,103,32,110,117,109,98,101,114,32,111,102,32
	.byte	97,114,103,117,109,101,110,116,115,32,116,111,32,102,117,110
	.byte	99,116,105,111,110,32,112,111,105,110,116,101,114
	.byte	0
	.section .rodata
.LC59:
	.byte	105,110,118,97,108,105,100,32,111,112,101,114,97,110,100,115
	.byte	32,116,111,32,98,105,110,97,114,121,32,99,111,109,112,97
	.byte	114,105,115,111,110
	.byte	0
	.section .rodata
.LC60:
	.byte	105,110,118,97,108,105,100,32,116,121,112,101,115,32,105,110
	.byte	32,112,111,105,110,116,101,114,32,99,111,109,112,97,114,105
	.byte	115,111,110
	.byte	0
	.section .rodata
.LC61:
	.byte	99,97,110,110,111,116,32,109,111,100,105,102,121,32,97,32
	.byte	99,111,110,115,116,45,113,117,97,108,105,102,105,101,100,32
	.byte	111,98,106,101,99,116
	.byte	0
	.section .rodata
.LC62:
	.byte	105,110,99,111,109,112,97,116,105,98,108,101,32,115,116,114
	.byte	117,99,116,32,116,121,112,101,115,32,105,110,32,97,115,115
	.byte	105,103,110,109,101,110,116
	.byte	0
	.section .rodata
.LC63:
	.byte	110,111,116,32,97,110,32,97,115,115,105,103,110,97,98,108
	.byte	101,32,115,99,97,108,97,114,32,116,121,112,101
	.byte	0
	.section .rodata
.LC64:
	.byte	99,97,110,110,111,116,32,97,115,115,105,103,110,32,116,111
	.byte	32,97,110,32,97,114,114,97,121
	.byte	0
	.section .rodata
.LC65:
	.byte	112,111,105,110,116,101,114,32,97,114,105,116,104,109,101,116
	.byte	105,99,32,114,101,113,117,105,114,101,115,32,97,32,99,111
	.byte	109,112,108,101,116,101,32,111,98,106,101,99,116,32,116,121
	.byte	112,101
	.byte	0
	.section .rodata
.LC66:
	.byte	112,111,105,110,116,101,114,32,115,117,98,116,114,97,99,116
	.byte	105,111,110,32,114,101,113,117,105,114,101,115,32,99,111,109
	.byte	112,97,116,105,98,108,101,32,111,98,106,101,99,116,32,116
	.byte	121,112,101,115
	.byte	0
	.section .rodata
.LC67:
	.byte	105,110,118,97,108,105,100,32,112,111,105,110,116,101,114,32
	.byte	97,114,105,116,104,109,101,116,105,99
	.byte	0
	.section .rodata
.LC68:
	.byte	115,104,105,102,116,32,111,112,101,114,97,110,100,32,109,117
	.byte	115,116,32,98,101,32,105,110,116,101,103,101,114
	.byte	0
	.section .rodata
.LC69:
	.byte	105,110,118,97,108,105,100,32,111,112,101,114,97,110,100,115
	.byte	32,116,111,32,98,105,110,97,114,121,32,101,120,112,114,101
	.byte	115,115,105,111,110
	.byte	0
	.section .rodata
.LC70:
	.byte	98,105,116,119,105,115,101,32,111,112,101,114,97,110,100,115
	.byte	32,109,117,115,116,32,98,101,32,105,110,116,101,103,101,114
	.byte	0
	.section .rodata
.LC71:
	.byte	43,43,47,45,45,32,110,101,101,100,115,32,115,99,97,108
	.byte	97,114,32,111,112,101,114,97,110,100
	.byte	0
	.section .rodata
.LC72:
	.byte	43,43,47,45,45,32,110,101,101,100,115,32,109,111,100,105
	.byte	102,105,97,98,108,101,32,108,118,97,108,117,101
	.byte	0
	.section .rodata
.LC73:
	.byte	99,97,110,110,111,116,32,116,97,107,101,32,116,104,101,32
	.byte	97,100,100,114,101,115,115,32,111,102,32,97,32,98,105,116
	.byte	45,102,105,101,108,100
	.byte	0
	.section .rodata
.LC74:
	.byte	105,110,118,97,108,105,100,32,116,121,112,101,32,97,114,103
	.byte	117,109,101,110,116,32,111,102,32,117,110,97,114,121,32,39
	.byte	42,39
	.byte	0
	.section .rodata
.LC75:
	.byte	117,110,97,114,121,32,39,37,99,39,32,110,101,101,100,115
	.byte	32,115,99,97,108,97,114,32,111,112,101,114,97,110,100
	.byte	0
	.section .rodata
.LC76:
	.byte	39,126,39,32,110,101,101,100,115,32,105,110,116,101,103,101
	.byte	114,32,111,112,101,114,97,110,100
	.byte	0
	.section .rodata
.LC77:
	.byte	105,110,102,101,114,114,101,100,32,118,97,114,105,97,98,108
	.byte	101,32,39,37,115,39,32,117,115,101,100,32,105,110,32,105
	.byte	116,115,32,105,110,105,116,105,97,108,105,122,101,114
	.byte	0
	.section .rodata
.LC78:
	.byte	117,110,100,101,99,108,97,114,101,100,32,105,100,101,110,116
	.byte	105,102,105,101,114,32,39,37,115,39
	.byte	0
	.section .rodata
.LC79:
	.byte	36,99,111,109,112,111,117,110,100
	.byte	0
	.section .rodata
.LC80:
	.byte	110,111,32,109,97,116,99,104,105,110,103,32,97,115,115,111
	.byte	99,105,97,116,105,111,110,32,105,110,32,95,71,101,110,101
	.byte	114,105,99
	.byte	0
	.section .rodata
.LC81:
	.byte	97,116,111,109,105,99,95,105,115,95,108,111,99,107,95,102
	.byte	114,101,101,32,114,101,113,117,105,114,101,115,32,97,32,112
	.byte	111,105,110,116,101,114,32,116,111,32,97,110,32,97,116,111
	.byte	109,105,99,32,111,98,106,101,99,116,32,116,121,112,101
	.byte	0
	.section .rodata
.LC82:
	.byte	97,116,111,109,105,99,32,102,101,110,99,101,32,114,101,113
	.byte	117,105,114,101,115,32,97,110,32,105,110,116,101,103,101,114
	.byte	32,109,101,109,111,114,121,32,111,114,100,101,114
	.byte	0
	.section .rodata
.LC83:
	.byte	97,116,111,109,105,99,32,101,120,99,104,97,110,103,101,32
	.byte	114,101,113,117,105,114,101,115,32,97,32,115,117,112,112,111
	.byte	114,116,101,100,32,109,111,100,105,102,105,97,98,108,101,32
	.byte	97,116,111,109,105,99,32,115,99,97,108,97,114
	.byte	0
	.section .rodata
.LC84:
	.byte	97,116,111,109,105,99,32,99,111,109,112,97,114,101,32,101
	.byte	120,99,104,97,110,103,101,32,101,120,112,101,99,116,101,100
	.byte	32,97,114,103,117,109,101,110,116,32,104,97,115,32,105,110
	.byte	99,111,109,112,97,116,105,98,108,101,32,116,121,112,101
	.byte	0
	.section .rodata
.LC85:
	.byte	97,116,111,109,105,99,32,98,105,116,119,105,115,101,32,102
	.byte	101,116,99,104,32,114,101,113,117,105,114,101,115,32,97,110
	.byte	32,97,116,111,109,105,99,32,105,110,116,101,103,101,114,32
	.byte	97,110,100,32,97,110,32,105,110,116,101,103,101,114,32,111
	.byte	112,101,114,97,110,100
	.byte	0
	.section .rodata
.LC86:
	.byte	118,97,95,115,116,97,114,116,32,114,101,113,117,105,114,101
	.byte	115,32,97,32,118,97,114,105,97,100,105,99,32,102,117,110
	.byte	99,116,105,111,110,32,100,101,102,105,110,105,116,105,111,110
	.byte	0
	.section .rodata
.LC87:
	.byte	118,97,95,97,114,103,32,111,102,32,97,103,103,114,101,103
	.byte	97,116,101,32,116,121,112,101,115,32,105,115,32,110,111,116
	.byte	32,115,117,112,112,111,114,116,101,100
	.byte	0
	.section .rodata
.LC88:
	.byte	105,110,99,111,109,112,97,116,105,98,108,101,32,112,111,105
	.byte	110,116,101,114,32,111,112,101,114,97,110,100,115,32,116,111
	.byte	32,99,111,110,100,105,116,105,111,110,97,108,32,101,120,112
	.byte	114,101,115,115,105,111,110
	.byte	0
	.section .rodata
.LC89:
	.byte	105,110,99,111,109,112,97,116,105,98,108,101,32,111,112,101
	.byte	114,97,110,100,115,32,116,111,32,99,111,110,100,105,116,105
	.byte	111,110,97,108,32,101,120,112,114,101,115,115,105,111,110
	.byte	0
	.section .rodata
.LC90:
	.byte	95,95,98,117,105,108,116,105,110,95,118,97,95,99,111,112
	.byte	121
	.byte	0
	.section .rodata
.LC91:
	.byte	118,97,95,99,111,112,121,32,114,101,113,117,105,114,101,115
	.byte	32,116,119,111,32,97,114,103,117,109,101,110,116,115
	.byte	0
	.section .rodata
.LC92:
	.byte	119,114,111,110,103,32,110,117,109,98,101,114,32,111,102,32
	.byte	97,114,103,117,109,101,110,116,115,32,116,111,32,102,117,110
	.byte	99,116,105,111,110,32,39,37,115,39
	.byte	0
	.section .rodata
.LC93:
	.byte	95,95,98,117,105,108,116,105,110,95
	.byte	0
	.section .rodata
.LC94:
	.byte	95,95,98,117,105,108,116,105,110,95,116,114,97,112
	.byte	0
	.section .rodata
.LC95:
	.byte	98,115,119,97,112,54,52
	.byte	0
	.section .rodata
.LC96:
	.byte	112,111,112,99,111,117,110,116,108,108
	.byte	0
	.section .rodata
.LC97:
	.byte	112,111,112,99,111,117,110,116,108
	.byte	0
	.section .rodata
.LC98:
	.byte	99,116,122,108,108
	.byte	0
	.section .rodata
.LC99:
	.byte	99,116,122,108
	.byte	0
	.section .rodata
.LC100:
	.byte	99,108,122,108,108
	.byte	0
	.section .rodata
.LC101:
	.byte	99,108,122,108
	.byte	0
	.section .rodata
.LC102:
	.byte	105,109,112,108,105,99,105,116,32,100,101,99,108,97,114,97
	.byte	116,105,111,110,32,111,102,32,102,117,110,99,116,105,111,110
	.byte	32,39,37,115,39,32,40,99,97,108,108,105,110,103,32,97
	.byte	115,32,101,120,116,101,114,110,41
	.byte	0
	.section .rodata
.LC103:
	.byte	116,111,111,32,37,115,32,97,114,103,117,109,101,110,116,115
	.byte	32,116,111,32,102,117,110,99,116,105,111,110,32,39,37,115
	.byte	39,32,40,101,120,112,101,99,116,115,32,37,100,44,32,103
	.byte	111,116,32,37,100,41
	.byte	0
	.section .rodata
.LC104:
	.byte	109,97,110,121
	.byte	0
	.section .rodata
.LC105:
	.byte	102,101,119
	.byte	0
	.section .rodata
.LC106:
	.byte	97,114,114,97,121,32,105,110,100,101,120,32,109,117,115,116
	.byte	32,98,101,32,105,110,116,101,103,101,114
	.byte	0
	.section .rodata
.LC107:
	.byte	115,117,98,115,99,114,105,112,116,101,100,32,118,97,108,117
	.byte	101,32,105,115,32,110,111,116,32,97,110,32,97,114,114,97
	.byte	121,32,111,114,32,112,111,105,110,116,101,114
	.byte	0
	.section .rodata
.LC108:
	.byte	115,117,98,115,99,114,105,112,116,32,114,101,113,117,105,114
	.byte	101,115,32,97,32,112,111,105,110,116,101,114,32,116,111,32
	.byte	97,32,99,111,109,112,108,101,116,101,32,111,98,106,101,99
	.byte	116,32,116,121,112,101
	.byte	0
	.section .rodata
.LC109:
	.byte	110,111,32,109,101,109,98,101,114,32,110,97,109,101,100,32
	.byte	39,37,115,39
	.byte	0
	.section .rodata
.LC110:
	.byte	39,97,108,105,103,110,111,102,39,32,114,101,113,117,105,114
	.byte	101,115,32,97,32,99,111,109,112,108,101,116,101,32,111,98
	.byte	106,101,99,116,32,116,121,112,101
	.byte	0
	.section .rodata
.LC111:
	.byte	105,110,118,97,108,105,100,32,39,115,105,122,101,111,102,39
	.byte	32,111,102,32,102,117,110,99,116,105,111,110,32,116,121,112
	.byte	101
	.byte	0
	.section .rodata
.LC112:
	.byte	105,110,118,97,108,105,100,32,39,115,105,122,101,111,102,39
	.byte	32,111,102,32,98,105,116,45,102,105,101,108,100
	.byte	0
	.section .rodata
.LC113:
	.byte	105,110,118,97,108,105,100,32,39,115,105,122,101,111,102,39
	.byte	32,111,102,32,105,110,99,111,109,112,108,101,116,101,32,116
	.byte	121,112,101
	.byte	0
	.section .rodata
.LC114:
	.byte	99,97,110,110,111,116,32,105,110,102,101,114,32,111,98,106
	.byte	101,99,116,32,116,121,112,101,32,102,114,111,109,32,105,110
	.byte	105,116,105,97,108,105,122,101,114
	.byte	0
	.section .rodata
.LC115:
	.byte	99,111,110,102,108,105,99,116,105,110,103,32,98,108,111,99
	.byte	107,32,100,101,99,108,97,114,97,116,105,111,110,32,111,102
	.byte	32,39,37,115,39
	.byte	0
	.section .rodata
.LC116:
	.byte	39,37,115,39,32,119,97,115,32,100,101,99,108,97,114,101
	.byte	100,32,97,115,32,97,32,102,117,110,99,116,105,111,110
	.byte	0
	.section .rodata
.LC117:
	.byte	98,108,111,99,107,45,115,99,111,112,101,32,101,120,116,101
	.byte	114,110,32,100,101,99,108,97,114,97,116,105,111,110,32,99
	.byte	97,110,110,111,116,32,104,97,118,101,32,97,110,32,105,110
	.byte	105,116,105,97,108,105,122,101,114
	.byte	0
	.section .rodata
.LC118:
	.byte	101,120,116,101,114,110,32,97,114,114,97,121,32,99,97,110
	.byte	110,111,116,32,104,97,118,101,32,97,32,118,97,114,105,97
	.byte	98,108,101,32,108,101,110,103,116,104
	.byte	0
	.section .rodata
.LC119:
	.byte	99,111,110,102,108,105,99,116,105,110,103,32,116,121,112,101
	.byte	115,32,102,111,114,32,39,37,115,39
	.byte	0
	.section .rodata
.LC120:
	.byte	97,108,105,103,110,109,101,110,116,32,105,115,32,119,101,97
	.byte	107,101,114,32,116,104,97,110,32,116,104,101,32,111,98,106
	.byte	101,99,116,32,116,121,112,101,32,114,101,113,117,105,114,101
	.byte	115
	.byte	0
	.section .rodata
.LC121:
	.byte	99,111,110,102,108,105,99,116,105,110,103,32,97,108,105,103
	.byte	110,109,101,110,116,32,102,111,114,32,39,37,115,39
	.byte	0
	.section .rodata
.LC122:
	.byte	117,110,100,101,102,105,110,101,100,32,108,97,98,101,108,32
	.byte	39,37,115,39
	.byte	0
	.section .rodata
.LC123:
	.byte	103,111,116,111,32,101,110,116,101,114,115,32,116,104,101,32
	.byte	115,99,111,112,101,32,111,102,32,97,32,118,97,114,105,97
	.byte	98,108,101,32,108,101,110,103,116,104,32,97,114,114,97,121
	.byte	32,111,114,32,118,97,114,105,97,98,108,121,32,109,111,100
	.byte	105,102,105,101,100,32,100,101,99,108,97,114,97,116,105,111
	.byte	110
	.byte	0
	.section .rodata
.LC124:
	.byte	115,116,97,116,105,99,32,97,115,115,101,114,116,105,111,110
	.byte	32,105,115,32,110,111,116,32,97,110,32,105,110,116,101,103
	.byte	101,114,32,99,111,110,115,116,97,110,116,32,101,120,112,114
	.byte	101,115,115,105,111,110
	.byte	0
	.section .rodata
.LC125:
	.byte	115,116,97,116,105,99,32,97,115,115,101,114,116,105,111,110
	.byte	32,102,97,105,108,101,100
	.byte	0
	.section .rodata
.LC126:
	.byte	99,111,110,102,108,105,99,116,105,110,103,32,102,117,110,99
	.byte	116,105,111,110,32,100,101,99,108,97,114,97,116,105,111,110
	.byte	32,102,111,114,32,39,37,115,39
	.byte	0
	.section .rodata
.LC127:
	.byte	118,97,114,105,97,98,108,101,32,108,101,110,103,116,104,32
	.byte	97,114,114,97,121,32,99,97,110,110,111,116,32,104,97,118
	.byte	101,32,115,116,97,116,105,99,32,115,116,111,114,97,103,101
	.byte	32,100,117,114,97,116,105,111,110
	.byte	0
	.section .rodata
.LC128:
	.byte	36,118,108,97,45,115,116,97,99,107
	.byte	0
	.section .rodata
.LC129:
	.byte	118,97,114,105,97,98,108,101,32,108,101,110,103,116,104,32
	.byte	97,114,114,97,121,32,114,101,113,117,105,114,101,115,32,97
	.byte	110,32,101,109,112,116,121,32,105,110,105,116,105,97,108,105
	.byte	122,101,114
	.byte	0
	.section .rodata
.LC130:
	.byte	115,119,105,116,99,104,32,101,120,112,114,101,115,115,105,111
	.byte	110,32,109,117,115,116,32,98,101,32,105,110,116,101,103,101
	.byte	114
	.byte	0
	.section .rodata
.LC131:
	.byte	115,119,105,116,99,104,32,101,110,116,101,114,115,32,116,104
	.byte	101,32,115,99,111,112,101,32,111,102,32,97,32,118,97,114
	.byte	105,97,98,108,101,32,108,101,110,103,116,104,32,97,114,114
	.byte	97,121,32,111,114,32,118,97,114,105,97,98,108,121,32,109
	.byte	111,100,105,102,105,101,100,32,100,101,99,108,97,114,97,116
	.byte	105,111,110
	.byte	0
	.section .rodata
.LC132:
	.byte	100,117,112,108,105,99,97,116,101,32,100,101,102,97,117,108
	.byte	116,32,108,97,98,101,108
	.byte	0
	.section .rodata
.LC133:
	.byte	100,117,112,108,105,99,97,116,101,32,99,97,115,101,32,118
	.byte	97,108,117,101
	.byte	0
	.section .rodata
.LC134:
	.byte	114,101,116,117,114,110,32,119,105,116,104,32,97,32,118,97
	.byte	108,117,101,32,105,110,32,97,32,118,111,105,100,32,102,117
	.byte	110,99,116,105,111,110
	.byte	0
	.section .rodata
.LC135:
	.byte	99,97,110,110,111,116,32,114,101,116,117,114,110,32,97,32
	.byte	118,111,105,100,32,101,120,112,114,101,115,115,105,111,110,32
	.byte	102,114,111,109,32,97,32,110,111,110,45,118,111,105,100,32
	.byte	102,117,110,99,116,105,111,110
	.byte	0
	.section .rodata
.LC136:
	.byte	114,101,116,117,114,110,32,119,105,116,104,32,110,111,32,118
	.byte	97,108,117,101,32,105,110,32,102,117,110,99,116,105,111,110
	.byte	32,114,101,116,117,114,110,105,110,103,32,110,111,110,45,118
	.byte	111,105,100
	.byte	0
	.section .rodata
.LC137:
	.byte	98,114,101,97,107,32,115,116,97,116,101,109,101,110,116,32
	.byte	110,111,116,32,105,110,32,108,111,111,112,32,111,114,32,115
	.byte	119,105,116,99,104
	.byte	0
	.section .rodata
.LC138:
	.byte	99,111,110,116,105,110,117,101,32,115,116,97,116,101,109,101
	.byte	110,116,32,110,111,116,32,105,110,32,108,111,111,112
	.byte	0
	.section .rodata
.LC139:
	.byte	100,117,112,108,105,99,97,116,101,32,108,97,98,101,108,32
	.byte	39,37,115,39
	.byte	0
	.section .rodata
.LC140:
	.byte	97,114,114,97,121,32,98,111,117,110,100,32,109,117,115,116
	.byte	32,104,97,118,101,32,105,110,116,101,103,101,114,32,116,121
	.byte	112,101
	.byte	0
	.section .rodata
.LC141:
	.byte	36,97,114,114,97,121,45,98,111,117,110,100
	.byte	0
	.section .rodata
.LC142:
	.byte	97,114,114,97,121,32,112,97,114,97,109,101,116,101,114,32
	.byte	98,111,117,110,100,32,109,117,115,116,32,104,97,118,101,32
	.byte	105,110,116,101,103,101,114,32,116,121,112,101
	.byte	0
	.section .rodata
.LC143:
	.byte	109,117,108,116,105,112,108,101,32,100,101,102,105,110,105,116
	.byte	105,111,110,115,32,111,102,32,102,117,110,99,116,105,111,110
	.byte	32,39,37,115,39
	.byte	0
	.section .rodata
.LC144:
	.byte	99,111,110,102,108,105,99,116,105,110,103,32,108,105,110,107
	.byte	97,103,101,32,102,111,114,32,39,37,115,39
	.byte	0
	.section .rodata
.LC145:
	.byte	109,117,108,116,105,112,108,101,32,100,101,102,105,110,105,116
	.byte	105,111,110,115,32,111,102,32,39,37,115,39
	.byte	0
	.section .rodata
.LC146:
	.byte	95,95,115,116,95
	.byte	0
	.section .rodata
.LC147:
	.byte	100,101,102,105,110,105,116,105,111,110,32,111,102,32,39,37
	.byte	115,39,32,108,97,99,107,115,32,105,116,115,32,100,101,99
	.byte	108,97,114,101,100,32,97,108,105,103,110,109,101,110,116
	.byte	0
	.section .rodata
.LC148:
	.byte	105,110,99,111,109,112,108,101,116,101,32,116,101,110,116,97
	.byte	116,105,118,101,32,100,101,102,105,110,105,116,105,111,110,32
	.byte	111,102,32,39,37,115,39,32,119,105,116,104,32,105,110,116
	.byte	101,114,110,97,108,32,108,105,110,107,97,103,101
	.byte	0
