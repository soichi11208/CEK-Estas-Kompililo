	.file	"cc23"
	.data
	.balign	8
g_out:
	.zero	8
	.data
	.balign	4
g_label_count:
	.zero	4
	.data
	.balign	4
g_str_count:
	.zero	4
	.data
	.balign	4
g_frame:
	.zero	4
	.data
	.balign	4
g_sp_depth:
	.zero	4
	.data
	.balign	8
g_return_ty:
	.zero	8
	.data
	.balign	4
g_incoming_frame_slot:
	.zero	4
	.data
	.balign	4
g_sret_save_off:
	.zero	4
	.data
	.balign	4
g_va_save_off:
	.zero	4
	.data
	.balign	4
g_va_named_gp:
	.zero	4
	.data
	.balign	4
g_va_named_flt:
	.zero	4
	.data
	.balign	4
g_va_named_stack:
	.zero	4
	.data
	.balign	8
g_strs:
	.zero	8
	.data
	.balign	4
g_n_strs:
	.zero	4
	.data
	.balign	4
g_str_capacity:
	.zero	4
	.data
	.balign	4
g_n_wstrs:
	.zero	4
	.data
	.balign	4
g_wstr_capacity:
	.zero	4
	.data
	.balign	8
g_wstrs:
	.zero	8
	.data
	.balign	8
g_writes:
	.zero	8
	.data
	.balign	4
g_n_writes:
	.zero	4
	.data
	.balign	8
__st_0_argreg:
	.quad	.LC0
	.quad	.LC1
	.quad	.LC2
	.quad	.LC3
	.quad	.LC4
	.quad	.LC5
	.data
	.balign	4
cplx_const_id:
	.zero	4
	.data
	.balign	4
g_break_label:
	.zero	4
	.data
	.balign	4
g_continue_label:
	.zero	4
	.data
	.balign	4
g_cur_epilogue:
	.zero	4
	.data
	.balign	8
g_active_vla:
	.zero	8
	.data
	.balign	8
g_break_vla:
	.zero	8
	.data
	.balign	8
g_continue_vla:
	.zero	8
	.data
	.balign	4
g_func_no:
	.zero	4
	.data
	.balign	8
argreg6:
	.quad	.LC0
	.quad	.LC1
	.quad	.LC2
	.quad	.LC3
	.quad	.LC4
	.quad	.LC5
	.data
	.balign	8
__st_1_gp:
	.quad	.LC0
	.quad	.LC1
	.quad	.LC2
	.quad	.LC3
	.quad	.LC4
	.quad	.LC5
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
	.type	struct_id_of, @function
struct_id_of:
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
	je	.L6
	movq	$1, %rax
	negq	%rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	jmp	.Lepi_243
.L6:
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
	je	.L9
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
.L9:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L8
	movq	-8(%rbp), %rax
	addq	$40, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	jmp	.Lepi_243
.L8:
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
	je	.L11
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -16(%rbp)
.L12:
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
	je	.L13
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
	je	.L18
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
	addq	$8, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L18:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L17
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
.L17:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L16
	movslq	-16(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	jmp	.Lepi_243
.L16:
.L14:
	leaq	-16(%rbp), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
	jmp	.L12
.L13:
.L11:
	movq	$1, %rax
	negq	%rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	jmp	.Lepi_243
.Lepi_243:
	leave
	ret
	.size	struct_id_of, .-struct_id_of
	.text
	.type	emit, @function
emit:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$208, %rsp
	movq	%rdi, -208(%rbp)
	movq	%rsi, -200(%rbp)
	movq	%rdx, -192(%rbp)
	movq	%rcx, -184(%rbp)
	movq	%r8, -176(%rbp)
	movq	%r9, -168(%rbp)
	movsd	%xmm0, -160(%rbp)
	movsd	%xmm1, -144(%rbp)
	movsd	%xmm2, -128(%rbp)
	movsd	%xmm3, -112(%rbp)
	movsd	%xmm4, -96(%rbp)
	movsd	%xmm5, -80(%rbp)
	movsd	%xmm6, -64(%rbp)
	movsd	%xmm7, -48(%rbp)
	movq	%rdi, %rax
	movq	%rax, -8(%rbp)
	leaq	-32(%rbp), %rax
	movl	$8, (%rax)
	movl	$48, 4(%rax)
	leaq	16(%rbp), %rcx
	movq	%rcx, 8(%rax)
	leaq	-208(%rbp), %rcx
	movq	%rcx, 16(%rax)
	movq	g_out(%rip), %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	pushq	%rax
	leaq	-32(%rbp), %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	vfprintf
	addq	$8, %rsp
	addq	$24, %rsp
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	leaq	-32(%rbp), %rax
	movq	$10, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	g_out(%rip), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	fputc
	addq	$16, %rsp
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
.Lepi_245:
	leave
	ret
	.size	emit, .-emit
	.text
	.type	new_label, @function
new_label:
	pushq	%rbp
	movq	%rsp, %rbp
	leaq	g_label_count(%rip), %rax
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
	jmp	.Lepi_246
.Lepi_246:
	leave
	ret
	.size	new_label, .-new_label
	.text
	.type	sp_push_rax, @function
sp_push_rax:
	pushq	%rbp
	movq	%rsp, %rbp
	leaq	.LC6(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	g_sp_depth(%rip), %rax
	pushq	%rax
	movslq	(%rax), %rdx
	pushq	%rdx
	movq	$8, %rax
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
.Lepi_247:
	leave
	ret
	.size	sp_push_rax, .-sp_push_rax
	.text
	.type	sp_push_reg, @function
sp_push_reg:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$16, %rsp
	movq	%rdi, %rax
	movq	%rax, -8(%rbp)
	leaq	.LC7(%rip), %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	emit
	addq	$16, %rsp
	leaq	g_sp_depth(%rip), %rax
	pushq	%rax
	movslq	(%rax), %rdx
	pushq	%rdx
	movq	$8, %rax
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
.Lepi_248:
	leave
	ret
	.size	sp_push_reg, .-sp_push_reg
	.text
	.type	sp_pop_reg, @function
sp_pop_reg:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$16, %rsp
	movq	%rdi, %rax
	movq	%rax, -8(%rbp)
	leaq	.LC8(%rip), %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	emit
	addq	$16, %rsp
	leaq	g_sp_depth(%rip), %rax
	pushq	%rax
	movslq	(%rax), %rdx
	pushq	%rdx
	movq	$8, %rax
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
.Lepi_249:
	leave
	ret
	.size	sp_pop_reg, .-sp_pop_reg
	.text
	.type	is_int_ty, @function
is_int_ty:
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
	je	.L20
	movq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_251
.L20:
	movq	-8(%rbp), %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movabsq	$2, %rdx
	cmpq	%rdx, %rax
	je	.L22
	movabsq	$3, %rdx
	cmpq	%rdx, %rax
	je	.L23
	movabsq	$5, %rdx
	cmpq	%rdx, %rax
	je	.L24
	movabsq	$4, %rdx
	cmpq	%rdx, %rax
	je	.L25
	movabsq	$8, %rdx
	cmpq	%rdx, %rax
	je	.L26
	movabsq	$9, %rdx
	cmpq	%rdx, %rax
	je	.L27
	movabsq	$6, %rdx
	cmpq	%rdx, %rax
	je	.L28
	movabsq	$7, %rdx
	cmpq	%rdx, %rax
	je	.L29
	movabsq	$10, %rdx
	cmpq	%rdx, %rax
	je	.L30
	movabsq	$11, %rdx
	cmpq	%rdx, %rax
	je	.L31
	movabsq	$12, %rdx
	cmpq	%rdx, %rax
	je	.L32
	movabsq	$13, %rdx
	cmpq	%rdx, %rax
	je	.L33
	movabsq	$23, %rdx
	cmpq	%rdx, %rax
	je	.L34
	movabsq	$19, %rdx
	cmpq	%rdx, %rax
	je	.L35
	movabsq	$26, %rdx
	cmpq	%rdx, %rax
	je	.L36
	jmp	.L37
.L22:
.L23:
.L24:
.L25:
.L26:
.L27:
.L28:
.L29:
.L30:
.L31:
.L32:
.L33:
.L34:
.L35:
.L36:
	movq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_251
.L37:
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_251
.L21:
.Lepi_251:
	leave
	ret
	.size	is_int_ty, .-is_int_ty
	.text
	.type	is_flt_ty, @function
is_flt_ty:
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
	je	.L38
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
	jne	.L41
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
.L41:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L40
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
.L40:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L39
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
.L39:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L38:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_252
.Lepi_252:
	leave
	ret
	.size	is_flt_ty, .-is_flt_ty
	.text
	.type	passes_in_xmm, @function
passes_in_xmm:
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
	call	is_flt_ty
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, %rdx
	testq	%rdx, %rdx
	setne	%dl
	movzbq	%dl, %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L42
	movq	-8(%rbp), %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$15, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L42:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_253
.Lepi_253:
	leave
	ret
	.size	passes_in_xmm, .-passes_in_xmm
	.text
	.type	is_cplx_ty, @function
is_cplx_ty:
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
	movq	$18, %rax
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
	jmp	.Lepi_254
.Lepi_254:
	leave
	ret
	.size	is_cplx_ty, .-is_cplx_ty
	.text
	.type	ty_size, @function
ty_size:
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
	call	field_size_public
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	jmp	.Lepi_255
.Lepi_255:
	leave
	ret
	.size	ty_size, .-ty_size
	.text
	.type	ty_is_signed, @function
ty_is_signed:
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
	je	.L44
	movq	-8(%rbp), %rax
	addq	$8, %rax
	movzbl	(%rax), %edx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L44:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_256
.Lepi_256:
	leave
	ret
	.size	ty_is_signed, .-ty_is_signed
	.text
	.type	type_is_bool, @function
type_is_bool:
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
	je	.L45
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
.L45:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_257
.Lepi_257:
	leave
	ret
	.size	type_is_bool, .-type_is_bool
	.text
	.type	emit_rodata_string, @function
emit_rodata_string:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$48, %rsp
	movq	%rdi, %rax
	movq	%rax, -8(%rbp)
	movq	%rsi, %rax
	movq	%rax, -16(%rbp)
	movq	%rdx, %rax
	movq	%rax, -24(%rbp)
	leaq	.LC9(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	.LC10(%rip), %rax
	pushq	%rax
	movslq	-8(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	emit
	addq	$16, %rsp
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -32(%rbp)
.L46:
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
	testq	%rax, %rax
	je	.L47
	leaq	.LC11(%rip), %rax
	pushq	%rax
	movq	g_out(%rip), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	fputs
	addq	$16, %rsp
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -40(%rbp)
.L49:
	movslq	-40(%rbp), %rax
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
	je	.L52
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
.L52:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L50
	movslq	-40(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L54
	movq	$44, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	g_out(%rip), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	fputc
	addq	$16, %rsp
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
.L54:
	movq	g_out(%rip), %rax
	pushq	%rax
	leaq	.LC12(%rip), %rax
	pushq	%rax
	movslq	-32(%rbp), %rax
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
	movzbq	%dl, %rdx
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
.L51:
	leaq	-40(%rbp), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
	leaq	-32(%rbp), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
	jmp	.L49
.L50:
	movq	$10, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	g_out(%rip), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	fputc
	addq	$16, %rsp
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
.L48:
	jmp	.L46
.L47:
	leaq	.LC13(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
.Lepi_258:
	leave
	ret
	.size	emit_rodata_string, .-emit_rodata_string
	.text
	.type	str_get_id, @function
str_get_id:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$48, %rsp
	movq	%rdi, %rax
	movq	%rax, -8(%rbp)
	movq	-8(%rbp), %rax
	addq	$56, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, -16(%rbp)
	movq	-8(%rbp), %rax
	addq	$56, %rax
	addq	$8, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -24(%rbp)
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -32(%rbp)
.L55:
	movslq	-32(%rbp), %rax
	pushq	%rax
	movslq	g_n_strs(%rip), %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setl	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L56
	movslq	-32(%rbp), %rax
	movq	%rax, %rcx
	imulq	$16, %rcx, %rcx
	pushq	%rcx
	movq	g_strs(%rip), %rax
	popq	%rcx
	addq	%rcx, %rax
	addq	$8, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movslq	-24(%rbp), %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L60
	movslq	-32(%rbp), %rax
	movq	%rax, %rcx
	imulq	$16, %rcx, %rcx
	pushq	%rcx
	movq	g_strs(%rip), %rax
	popq	%rcx
	addq	%rcx, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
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
.L60:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L59
	movslq	-32(%rbp), %rax
	movq	%rax, %rcx
	imulq	$16, %rcx, %rcx
	pushq	%rcx
	movq	g_strs(%rip), %rax
	popq	%rcx
	addq	%rcx, %rax
	addq	$12, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	jmp	.Lepi_259
.L59:
.L57:
	leaq	-32(%rbp), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
	jmp	.L55
.L56:
	movslq	g_n_strs(%rip), %rax
	pushq	%rax
	movslq	g_str_capacity(%rip), %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L62
	leaq	g_str_capacity(%rip), %rax
	pushq	%rax
	movslq	g_str_capacity(%rip), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L63
	movslq	g_str_capacity(%rip), %rax
	pushq	%rax
	movq	$2, %rax
	movq	%rax, %rcx
	popq	%rax
	imulq	%rcx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	jmp	.L64
.L63:
	movq	$64, %rax
.L64:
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
	leaq	g_strs(%rip), %rax
	pushq	%rax
	movq	g_strs(%rip), %rax
	pushq	%rax
	movq	$16, %rax
	pushq	%rax
	movslq	g_str_capacity(%rip), %rax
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
.L62:
	leaq	g_str_count(%rip), %rax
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
	movq	%rax, -40(%rbp)
	movslq	g_n_strs(%rip), %rax
	movq	%rax, %rcx
	imulq	$16, %rcx, %rcx
	pushq	%rcx
	movq	g_strs(%rip), %rax
	popq	%rcx
	addq	%rcx, %rax
	pushq	%rax
	movq	-16(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movslq	g_n_strs(%rip), %rax
	movq	%rax, %rcx
	imulq	$16, %rcx, %rcx
	pushq	%rcx
	movq	g_strs(%rip), %rax
	popq	%rcx
	addq	%rcx, %rax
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
	movslq	g_n_strs(%rip), %rax
	movq	%rax, %rcx
	imulq	$16, %rcx, %rcx
	pushq	%rcx
	movq	g_strs(%rip), %rax
	popq	%rcx
	addq	%rcx, %rax
	addq	$12, %rax
	pushq	%rax
	movslq	-40(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	leaq	g_n_strs(%rip), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
	movslq	-40(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	jmp	.Lepi_259
.Lepi_259:
	leave
	ret
	.size	str_get_id, .-str_get_id
	.text
	.type	wstr_get_id, @function
wstr_get_id:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$48, %rsp
	movq	%rdi, %rax
	movq	%rax, -8(%rbp)
	movq	-8(%rbp), %rax
	addq	$56, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, -16(%rbp)
	movq	-8(%rbp), %rax
	addq	$56, %rax
	addq	$8, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -24(%rbp)
	movq	-8(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	ty_size
	addq	$8, %rsp
	addq	$8, %rsp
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
.L65:
	movslq	-40(%rbp), %rax
	pushq	%rax
	movslq	g_n_wstrs(%rip), %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setl	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L66
	movslq	-40(%rbp), %rax
	movq	%rax, %rcx
	imulq	$24, %rcx, %rcx
	pushq	%rcx
	movq	g_wstrs(%rip), %rax
	popq	%rcx
	addq	%rcx, %rax
	addq	$12, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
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
	je	.L71
	movslq	-40(%rbp), %rax
	movq	%rax, %rcx
	imulq	$24, %rcx, %rcx
	pushq	%rcx
	movq	g_wstrs(%rip), %rax
	popq	%rcx
	addq	%rcx, %rax
	addq	$8, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movslq	-24(%rbp), %rax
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
	je	.L70
	movslq	-40(%rbp), %rax
	movq	%rax, %rcx
	imulq	$24, %rcx, %rcx
	pushq	%rcx
	movq	g_wstrs(%rip), %rax
	popq	%rcx
	addq	%rcx, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-16(%rbp), %rax
	pushq	%rax
	movq	$4, %rax
	pushq	%rax
	movslq	-24(%rbp), %rax
	movq	%rax, %rcx
	popq	%rax
	imulq	%rcx, %rax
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
.L70:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L69
	movslq	-40(%rbp), %rax
	movq	%rax, %rcx
	imulq	$24, %rcx, %rcx
	pushq	%rcx
	movq	g_wstrs(%rip), %rax
	popq	%rcx
	addq	%rcx, %rax
	addq	$16, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	jmp	.Lepi_260
.L69:
.L67:
	leaq	-40(%rbp), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
	jmp	.L65
.L66:
	movslq	g_n_wstrs(%rip), %rax
	pushq	%rax
	movslq	g_wstr_capacity(%rip), %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L73
	leaq	g_wstr_capacity(%rip), %rax
	pushq	%rax
	movslq	g_wstr_capacity(%rip), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L74
	movslq	g_wstr_capacity(%rip), %rax
	pushq	%rax
	movq	$2, %rax
	movq	%rax, %rcx
	popq	%rax
	imulq	%rcx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	jmp	.L75
.L74:
	movq	$32, %rax
.L75:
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
	leaq	g_wstrs(%rip), %rax
	pushq	%rax
	movq	g_wstrs(%rip), %rax
	pushq	%rax
	movq	$24, %rax
	pushq	%rax
	movslq	g_wstr_capacity(%rip), %rax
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
.L73:
	leaq	g_label_count(%rip), %rax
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
	movq	%rax, -48(%rbp)
	movslq	g_n_wstrs(%rip), %rax
	movq	%rax, %rcx
	imulq	$24, %rcx, %rcx
	pushq	%rcx
	movq	g_wstrs(%rip), %rax
	popq	%rcx
	addq	%rcx, %rax
	pushq	%rax
	movq	-16(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movslq	g_n_wstrs(%rip), %rax
	movq	%rax, %rcx
	imulq	$24, %rcx, %rcx
	pushq	%rcx
	movq	g_wstrs(%rip), %rax
	popq	%rcx
	addq	%rcx, %rax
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
	movslq	g_n_wstrs(%rip), %rax
	movq	%rax, %rcx
	imulq	$24, %rcx, %rcx
	pushq	%rcx
	movq	g_wstrs(%rip), %rax
	popq	%rcx
	addq	%rcx, %rax
	addq	$12, %rax
	pushq	%rax
	movslq	-32(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	movslq	g_n_wstrs(%rip), %rax
	movq	%rax, %rcx
	imulq	$24, %rcx, %rcx
	pushq	%rcx
	movq	g_wstrs(%rip), %rax
	popq	%rcx
	addq	%rcx, %rax
	addq	$16, %rax
	pushq	%rax
	movslq	-48(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	leaq	g_n_wstrs(%rip), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
	movslq	-48(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	jmp	.Lepi_260
.Lepi_260:
	leave
	ret
	.size	wstr_get_id, .-wstr_get_id
	.text
	.type	emit_rodata_wstring, @function
emit_rodata_wstring:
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
	leaq	.LC9(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	.LC14(%rip), %rax
	pushq	%rax
	movslq	-32(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	emit
	addq	$16, %rsp
	leaq	.LC15(%rip), %rax
	pushq	%rax
	movslq	-8(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	emit
	addq	$16, %rsp
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -40(%rbp)
.L76:
	movslq	-40(%rbp), %rax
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
	testq	%rax, %rax
	je	.L77
	movslq	-32(%rbp), %rax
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
	je	.L79
	leaq	.LC16(%rip), %rax
	jmp	.L80
.L79:
	leaq	.LC17(%rip), %rax
.L80:
	pushq	%rax
	movslq	-40(%rbp), %rax
	movq	%rax, %rcx
	imulq	$4, %rcx, %rcx
	pushq	%rcx
	movq	-16(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movl	(%rax), %edx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movl	%edx, %edx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	emit
	addq	$16, %rsp
.L78:
	leaq	-40(%rbp), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
	jmp	.L76
.L77:
	leaq	.LC18(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
.Lepi_261:
	leave
	ret
	.size	emit_rodata_wstring, .-emit_rodata_wstring
	.text
	.type	const_eval_truth, @function
const_eval_truth:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$32, %rsp
	movq	%rdi, %rax
	movq	%rax, -8(%rbp)
	movq	%rsi, %rax
	movq	%rax, -16(%rbp)
	movq	-8(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	is_flt_ty
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, %rdx
	testq	%rdx, %rdx
	setne	%dl
	movzbq	%dl, %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L81
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	pushq	%rax
	leaq	-24(%rbp), %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	const_eval_real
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
	je	.L84
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_264
.L84:
	movq	-16(%rbp), %rax
	pushq	%rax
	leaq	-24(%rbp), %rax
	movsd	(%rax), %xmm0
	subq	$16, %rsp
	movsd	%xmm0, (%rsp)
	.section .rodata
.LF85:
	.quad	0x0000000000000000
	.text
	movsd	.LF85(%rip), %xmm0
	movsd	(%rsp), %xmm1
	addq	$16, %rsp
	ucomisd	%xmm0, %xmm1
	setne	%al
	setp	%dl
	orb	%dl, %al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, %rdx
	popq	%rax
	movb	%dl, (%rax)
	movq	%rdx, %rax
	jmp	.L82
.L81:
	movq	-8(%rbp), %rax
	pushq	%rax
	leaq	-32(%rbp), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	const_eval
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
	je	.L87
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_264
.L87:
	movq	-16(%rbp), %rax
	pushq	%rax
	movq	-32(%rbp), %rax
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
	movq	%rax, %rdx
	popq	%rax
	movb	%dl, (%rax)
	movq	%rdx, %rax
.L82:
	movq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_264
.Lepi_264:
	leave
	ret
	.size	const_eval_truth, .-const_eval_truth
	.text
	.type	const_real_to_integer, @function
const_real_to_integer:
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
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	pushq	%rax
	leaq	-32(%rbp), %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	const_eval_real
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
	je	.L89
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_265
.L89:
	movq	-16(%rbp), %rax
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
	je	.L90
	movq	-16(%rbp), %rax
	addq	$36, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	jmp	.L91
.L90:
	movq	-16(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	ty_size
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$8, %rax
	movq	%rax, %rcx
	popq	%rax
	imulq	%rcx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
.L91:
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -40(%rbp)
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
	jne	.L94
	movslq	-40(%rbp), %rax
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
.L94:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L93
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_265
.L93:
	movq	-16(%rbp), %rax
	addq	$8, %rax
	movzbl	(%rax), %edx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, -48(%rbp)
	movzbl	-48(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L95
	movslq	-40(%rbp), %rax
	pushq	%rax
	movq	$1, %rax
	movq	%rax, %rcx
	popq	%rax
	subq	%rcx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	jmp	.L96
.L95:
	movslq	-40(%rbp), %rax
.L96:
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -56(%rbp)
	.section .rodata
.LF97:
	.quad	0x3ff0000000000000
	.text
	movsd	.LF97(%rip), %xmm0
	leaq	-64(%rbp), %rax
	movsd	%xmm0, (%rax)
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -72(%rbp)
.L98:
	movslq	-72(%rbp), %rax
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
	je	.L99
	leaq	-64(%rbp), %rax
	pushq	%rax
	.section .rodata
.LF101:
	.quad	0x4000000000000000
	.text
	movsd	.LF101(%rip), %xmm0
	movsd	%xmm0, %xmm1
	popq	%rax
	movsd	(%rax), %xmm0
	mulsd	%xmm1, %xmm0
	movsd	%xmm0, (%rax)
.L100:
	leaq	-72(%rbp), %rax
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
	leaq	-32(%rbp), %rax
	movsd	(%rax), %xmm0
	subq	$16, %rsp
	movsd	%xmm0, (%rsp)
	leaq	-64(%rbp), %rax
	movsd	(%rax), %xmm0
	movsd	(%rsp), %xmm1
	addq	$16, %rsp
	ucomisd	%xmm1, %xmm0
	seta	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	xorq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L103
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_265
.L103:
	movzbl	-48(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L104
	leaq	-32(%rbp), %rax
	movsd	(%rax), %xmm0
	subq	$16, %rsp
	movsd	%xmm0, (%rsp)
	leaq	-64(%rbp), %rax
	movsd	(%rax), %xmm0
	movsd	.LCneg(%rip), %xmm1
	xorpd	%xmm1, %xmm0
	movsd	(%rsp), %xmm1
	addq	$16, %rsp
	ucomisd	%xmm1, %xmm0
	seta	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L108
	leaq	-32(%rbp), %rax
	movsd	(%rax), %xmm0
	subq	$16, %rsp
	movsd	%xmm0, (%rsp)
	.section .rodata
.LF109:
	.quad	0x3ff0000000000000
	.text
	movsd	.LF109(%rip), %xmm0
	subq	$16, %rsp
	movsd	%xmm0, (%rsp)
	leaq	-64(%rbp), %rax
	movsd	(%rax), %xmm0
	movsd	.LCneg(%rip), %xmm1
	xorpd	%xmm1, %xmm0
	movsd	(%rsp), %xmm1
	addq	$16, %rsp
	subsd	%xmm1, %xmm0
	movsd	(%rsp), %xmm1
	addq	$16, %rsp
	ucomisd	%xmm1, %xmm0
	setae	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L108:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L107
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_265
.L107:
	movq	-24(%rbp), %rax
	pushq	%rax
	leaq	-32(%rbp), %rax
	movsd	(%rax), %xmm0
	cvttsd2siq	%xmm0, %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	jmp	.L105
.L104:
	leaq	-32(%rbp), %rax
	movsd	(%rax), %xmm0
	subq	$16, %rsp
	movsd	%xmm0, (%rsp)
	.section .rodata
.LF112:
	.quad	0x3ff0000000000000
	.text
	movsd	.LF112(%rip), %xmm0
	movsd	.LCneg(%rip), %xmm1
	xorpd	%xmm1, %xmm0
	movsd	(%rsp), %xmm1
	addq	$16, %rsp
	ucomisd	%xmm1, %xmm0
	setae	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L111
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_265
.L111:
	movq	-24(%rbp), %rax
	pushq	%rax
	leaq	-32(%rbp), %rax
	movsd	(%rax), %xmm0
	movabsq	$0x43e0000000000000, %rdx
	movq	%rdx, %xmm1
	ucomisd	%xmm1, %xmm0
	jb	.L113
	subsd	%xmm1, %xmm0
	cvttsd2siq	%xmm0, %rax
	btsq	$63, %rax
	jmp	.L114
.L113:
	cvttsd2siq	%xmm0, %rax
.L114:
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
.L105:
	movq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_265
.Lepi_265:
	leave
	ret
	.size	const_real_to_integer, .-const_real_to_integer
	.text
	.type	const_eval_raw, @function
const_eval_raw:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$144, %rsp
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
	je	.L116
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_266
.L116:
	movq	-8(%rbp), %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movabsq	$0, %rdx
	cmpq	%rdx, %rax
	je	.L118
	movabsq	$4, %rdx
	cmpq	%rdx, %rax
	je	.L119
	movabsq	$2, %rdx
	cmpq	%rdx, %rax
	je	.L120
	movabsq	$5, %rdx
	cmpq	%rdx, %rax
	je	.L121
	movabsq	$13, %rdx
	cmpq	%rdx, %rax
	je	.L122
	movabsq	$12, %rdx
	cmpq	%rdx, %rax
	je	.L123
	movabsq	$7, %rdx
	cmpq	%rdx, %rax
	je	.L124
	movabsq	$8, %rdx
	cmpq	%rdx, %rax
	je	.L125
	movabsq	$6, %rdx
	cmpq	%rdx, %rax
	je	.L126
	jmp	.L127
.L118:
	movq	-16(%rbp), %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	addq	$56, %rax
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
	jmp	.Lepi_266
.L119:
	movq	-8(%rbp), %rax
	addq	$48, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	xorq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L130
	movq	-8(%rbp), %rax
	pushq	%rax
	leaq	-24(%rbp), %rax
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
.L130:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L129
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_266
.L129:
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
	jmp	.Lepi_266
.L120:
	movq	-16(%rbp), %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	addq	$56, %rax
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
	jmp	.Lepi_266
.L121:
	movq	-16(%rbp), %rax
	pushq	%rax
	movq	$1, %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_266
.L122:
	movq	$8, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -32(%rbp)
	movq	-8(%rbp), %rax
	addq	$24, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L131
	leaq	-32(%rbp), %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	addq	$24, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	movl	$0, %eax
	call	ty_size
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
	jmp	.L132
.L131:
	movq	-8(%rbp), %rax
	addq	$56, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L135
	movq	-8(%rbp), %rax
	addq	$56, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L135:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L134
	leaq	-32(%rbp), %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	addq	$56, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	movl	$0, %eax
	call	ty_size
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
.L134:
.L132:
	movslq	-32(%rbp), %rax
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
	je	.L137
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_266
.L137:
	movq	-16(%rbp), %rax
	pushq	%rax
	movslq	-32(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_266
.L123:
	movq	-8(%rbp), %rax
	addq	$24, %rax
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
	testq	%rax, %rax
	je	.L139
	movq	-8(%rbp), %rax
	addq	$56, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	leaq	-40(%rbp), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	const_eval_truth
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
	je	.L141
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_266
.L141:
	movq	-16(%rbp), %rax
	pushq	%rax
	movzbl	-40(%rbp), %eax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_266
.L139:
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
	testq	%rax, %rax
	je	.L144
	movq	-8(%rbp), %rax
	addq	$56, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	is_flt_ty
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, %rdx
	testq	%rdx, %rdx
	setne	%dl
	movzbq	%dl, %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L144:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L143
	movq	-8(%rbp), %rax
	addq	$56, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	addq	$24, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-16(%rbp), %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	const_real_to_integer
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
	jmp	.Lepi_266
.L143:
	movq	-8(%rbp), %rax
	addq	$56, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-16(%rbp), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	const_eval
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
	je	.L146
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_266
.L146:
	movq	-16(%rbp), %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	addq	$24, %rax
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
	jmp	.Lepi_266
.L124:
	movq	-8(%rbp), %rax
	addq	$56, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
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
	je	.L148
	movq	-8(%rbp), %rax
	addq	$56, %rax
	addq	$8, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	leaq	-48(%rbp), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	const_eval_truth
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
	je	.L150
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_266
.L150:
	movq	-16(%rbp), %rax
	pushq	%rax
	movzbl	-48(%rbp), %eax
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
	jmp	.Lepi_266
.L148:
	movq	-8(%rbp), %rax
	addq	$56, %rax
	addq	$8, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	leaq	-56(%rbp), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	const_eval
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
	je	.L152
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_266
.L152:
	movq	-8(%rbp), %rax
	addq	$56, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movabsq	$29, %rdx
	cmpq	%rdx, %rax
	je	.L154
	movabsq	$30, %rdx
	cmpq	%rdx, %rax
	je	.L155
	movabsq	$32, %rdx
	cmpq	%rdx, %rax
	je	.L156
	jmp	.L157
.L154:
	movq	-16(%rbp), %rax
	pushq	%rax
	movq	$0, %rax
	pushq	%rax
	movq	-56(%rbp), %rax
	movq	%rax, %rcx
	popq	%rax
	subq	%rcx, %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_266
.L155:
	movq	-16(%rbp), %rax
	pushq	%rax
	movq	-56(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_266
.L156:
	movq	-16(%rbp), %rax
	pushq	%rax
	movq	-56(%rbp), %rax
	notq	%rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_266
.L157:
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_266
.L153:
.L125:
	movq	-8(%rbp), %rax
	addq	$56, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	leaq	-64(%rbp), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	const_eval_truth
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
	je	.L159
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_266
.L159:
	movzbl	-64(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L160
	movq	-8(%rbp), %rax
	addq	$56, %rax
	addq	$8, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	jmp	.L161
.L160:
	movq	-8(%rbp), %rax
	addq	$56, %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
.L161:
	pushq	%rax
	movq	-16(%rbp), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	const_eval
	addq	$16, %rsp
	movq	%rax, %rdx
	testq	%rdx, %rdx
	setne	%dl
	movzbq	%dl, %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_266
.L126:
	movq	-8(%rbp), %rax
	addq	$56, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -72(%rbp)
	movq	-8(%rbp), %rax
	addq	$56, %rax
	addq	$8, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, -80(%rbp)
	movq	-8(%rbp), %rax
	addq	$56, %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, -88(%rbp)
	movslq	-72(%rbp), %rax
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
	jne	.L164
	movslq	-72(%rbp), %rax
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
.L164:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L163
	movq	-80(%rbp), %rax
	pushq	%rax
	leaq	-96(%rbp), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	const_eval_truth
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
	je	.L166
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_266
.L166:
	movslq	-72(%rbp), %rax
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
	je	.L170
	movzbl	-96(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L170:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L169
	movslq	-72(%rbp), %rax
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
	je	.L171
	movzbl	-96(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	xorq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L171:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L169:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L168
	movq	-88(%rbp), %rax
	pushq	%rax
	leaq	-96(%rbp), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	const_eval_truth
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
	je	.L173
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_266
.L173:
.L168:
	movq	-16(%rbp), %rax
	pushq	%rax
	movzbl	-96(%rbp), %eax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_266
.L163:
	movq	-80(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	is_flt_ty
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, %rdx
	testq	%rdx, %rdx
	setne	%dl
	movzbq	%dl, %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L176
	movq	-88(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	is_flt_ty
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, %rdx
	testq	%rdx, %rdx
	setne	%dl
	movzbq	%dl, %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L176:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L175
	movq	-80(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-88(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	usual_arith
	addq	$16, %rsp
	movq	%rax, -104(%rbp)
	movq	-104(%rbp), %rax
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
	movq	%rax, -112(%rbp)
	movq	-80(%rbp), %rax
	pushq	%rax
	movzbl	-112(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	pushq	%rax
	leaq	-120(%rbp), %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	const_eval_real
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
	jne	.L179
	movq	-88(%rbp), %rax
	pushq	%rax
	movzbl	-112(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	pushq	%rax
	leaq	-128(%rbp), %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	const_eval_real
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
.L179:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L178
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_266
.L178:
	movslq	-72(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movabsq	$22, %rdx
	cmpq	%rdx, %rax
	je	.L181
	movabsq	$23, %rdx
	cmpq	%rdx, %rax
	je	.L182
	movabsq	$18, %rdx
	cmpq	%rdx, %rax
	je	.L183
	movabsq	$19, %rdx
	cmpq	%rdx, %rax
	je	.L184
	movabsq	$20, %rdx
	cmpq	%rdx, %rax
	je	.L185
	movabsq	$21, %rdx
	cmpq	%rdx, %rax
	je	.L186
	jmp	.L187
.L181:
	movq	-16(%rbp), %rax
	pushq	%rax
	leaq	-120(%rbp), %rax
	movsd	(%rax), %xmm0
	subq	$16, %rsp
	movsd	%xmm0, (%rsp)
	leaq	-128(%rbp), %rax
	movsd	(%rax), %xmm0
	movsd	(%rsp), %xmm1
	addq	$16, %rsp
	ucomisd	%xmm0, %xmm1
	sete	%al
	setnp	%dl
	andb	%dl, %al
	movzbq	%al, %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_266
.L182:
	movq	-16(%rbp), %rax
	pushq	%rax
	leaq	-120(%rbp), %rax
	movsd	(%rax), %xmm0
	subq	$16, %rsp
	movsd	%xmm0, (%rsp)
	leaq	-128(%rbp), %rax
	movsd	(%rax), %xmm0
	movsd	(%rsp), %xmm1
	addq	$16, %rsp
	ucomisd	%xmm0, %xmm1
	setne	%al
	setp	%dl
	orb	%dl, %al
	movzbq	%al, %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_266
.L183:
	movq	-16(%rbp), %rax
	pushq	%rax
	leaq	-120(%rbp), %rax
	movsd	(%rax), %xmm0
	subq	$16, %rsp
	movsd	%xmm0, (%rsp)
	leaq	-128(%rbp), %rax
	movsd	(%rax), %xmm0
	movsd	(%rsp), %xmm1
	addq	$16, %rsp
	ucomisd	%xmm1, %xmm0
	seta	%al
	movzbq	%al, %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_266
.L184:
	movq	-16(%rbp), %rax
	pushq	%rax
	leaq	-120(%rbp), %rax
	movsd	(%rax), %xmm0
	subq	$16, %rsp
	movsd	%xmm0, (%rsp)
	leaq	-128(%rbp), %rax
	movsd	(%rax), %xmm0
	movsd	(%rsp), %xmm1
	addq	$16, %rsp
	ucomisd	%xmm1, %xmm0
	setae	%al
	movzbq	%al, %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_266
.L185:
	movq	-16(%rbp), %rax
	pushq	%rax
	leaq	-120(%rbp), %rax
	movsd	(%rax), %xmm0
	subq	$16, %rsp
	movsd	%xmm0, (%rsp)
	leaq	-128(%rbp), %rax
	movsd	(%rax), %xmm0
	movsd	(%rsp), %xmm1
	addq	$16, %rsp
	ucomisd	%xmm0, %xmm1
	seta	%al
	movzbq	%al, %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_266
.L186:
	movq	-16(%rbp), %rax
	pushq	%rax
	leaq	-120(%rbp), %rax
	movsd	(%rax), %xmm0
	subq	$16, %rsp
	movsd	%xmm0, (%rsp)
	leaq	-128(%rbp), %rax
	movsd	(%rax), %xmm0
	movsd	(%rsp), %xmm1
	addq	$16, %rsp
	ucomisd	%xmm0, %xmm1
	setae	%al
	movzbq	%al, %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_266
.L187:
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_266
.L180:
.L175:
	movq	-80(%rbp), %rax
	pushq	%rax
	leaq	-136(%rbp), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	const_eval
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
	jne	.L190
	movq	-88(%rbp), %rax
	pushq	%rax
	leaq	-144(%rbp), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	const_eval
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
.L190:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L189
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_266
.L189:
	movslq	-72(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	addq	$56, %rax
	addq	$24, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-136(%rbp), %rax
	pushq	%rax
	movq	-144(%rbp), %rax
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
	jmp	.Lepi_266
.L127:
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_266
.L117:
.Lepi_266:
	leave
	ret
	.size	const_eval_raw, .-const_eval_raw
	.text
	.type	const_eval, @function
const_eval:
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
	call	const_eval_raw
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
	je	.L192
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_267
.L192:
	movq	-16(%rbp), %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	addq	$16, %rax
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
	jmp	.Lepi_267
.Lepi_267:
	leave
	ret
	.size	const_eval, .-const_eval
	.text
	.type	const_eval_real, @function
const_eval_real:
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
	je	.L194
	movq	-8(%rbp), %rax
	pushq	%rax
	leaq	-32(%rbp), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	const_eval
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
	je	.L196
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_268
.L196:
	movq	-8(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	addq	$8, %rax
	movzbl	(%rax), %edx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L197
	movzbl	-16(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L199
	movq	-24(%rbp), %rax
	pushq	%rax
	movq	-32(%rbp), %rax
	cvtsi2ssq	%rax, %xmm0
	cvtss2sd	%xmm0, %xmm0
	cvtsd2ss	%xmm0, %xmm0
	cvtss2sd	%xmm0, %xmm0
	popq	%rax
	movsd	%xmm0, (%rax)
	jmp	.L200
.L199:
	movq	-24(%rbp), %rax
	pushq	%rax
	movq	-32(%rbp), %rax
	cvtsi2sdq	%rax, %xmm0
	popq	%rax
	movsd	%xmm0, (%rax)
.L200:
	jmp	.L198
.L197:
	movzbl	-16(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L201
	movq	-24(%rbp), %rax
	pushq	%rax
	movq	-32(%rbp), %rax
	testq	%rax, %rax
	js	.L203
	cvtsi2ssq	%rax, %xmm0
	jmp	.L204
.L203:
	movq	%rax, %rcx
	andl	$1, %ecx
	shrq	%rax
	orq	%rcx, %rax
	cvtsi2ssq	%rax, %xmm0
	addss	%xmm0, %xmm0
.L204:
	cvtss2sd	%xmm0, %xmm0
	cvtsd2ss	%xmm0, %xmm0
	cvtss2sd	%xmm0, %xmm0
	popq	%rax
	movsd	%xmm0, (%rax)
	jmp	.L202
.L201:
	movq	-24(%rbp), %rax
	pushq	%rax
	movq	-32(%rbp), %rax
	testq	%rax, %rax
	js	.L205
	cvtsi2sdq	%rax, %xmm0
	jmp	.L206
.L205:
	movq	%rax, %rcx
	andl	$1, %ecx
	shrq	%rax
	orq	%rcx, %rax
	cvtsi2sdq	%rax, %xmm0
	addsd	%xmm0, %xmm0
.L206:
	popq	%rax
	movsd	%xmm0, (%rax)
.L202:
.L198:
	movq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_268
.L194:
	movq	-8(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L207
	movq	-8(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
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
.L207:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, -40(%rbp)
	movq	-8(%rbp), %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movabsq	$1, %rdx
	cmpq	%rdx, %rax
	je	.L209
	movabsq	$7, %rdx
	cmpq	%rdx, %rax
	je	.L210
	movabsq	$12, %rdx
	cmpq	%rdx, %rax
	je	.L211
	movabsq	$8, %rdx
	cmpq	%rdx, %rax
	je	.L212
	movabsq	$6, %rdx
	cmpq	%rdx, %rax
	je	.L213
	jmp	.L214
.L209:
	leaq	-48(%rbp), %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	addq	$56, %rax
	movsd	(%rax), %xmm0
	popq	%rax
	movsd	%xmm0, (%rax)
	jmp	.L208
.L210:
	movq	-8(%rbp), %rax
	addq	$56, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$30, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L217
	movq	-8(%rbp), %rax
	addq	$56, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$29, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L217:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L216
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_268
.L216:
	movq	-8(%rbp), %rax
	addq	$56, %rax
	addq	$8, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movzbl	-40(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	pushq	%rax
	leaq	-48(%rbp), %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	const_eval_real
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
	je	.L219
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_268
.L219:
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
	testq	%rax, %rax
	je	.L221
	leaq	-48(%rbp), %rax
	pushq	%rax
	leaq	-48(%rbp), %rax
	movsd	(%rax), %xmm0
	movsd	.LCneg(%rip), %xmm1
	xorpd	%xmm1, %xmm0
	popq	%rax
	movsd	%xmm0, (%rax)
.L221:
	jmp	.L208
.L211:
	movq	-8(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	is_flt_ty
	addq	$8, %rsp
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
	jne	.L224
	movq	-8(%rbp), %rax
	addq	$56, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movzbl	-40(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	pushq	%rax
	leaq	-48(%rbp), %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	const_eval_real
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
.L224:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L223
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_268
.L223:
	jmp	.L208
.L212:
	movq	-8(%rbp), %rax
	addq	$56, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	leaq	-56(%rbp), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	const_eval_truth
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
	je	.L226
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_268
.L226:
	movzbl	-56(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L227
	movq	-8(%rbp), %rax
	addq	$56, %rax
	addq	$8, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	jmp	.L228
.L227:
	movq	-8(%rbp), %rax
	addq	$56, %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
.L228:
	movq	%rax, -64(%rbp)
	movq	-64(%rbp), %rax
	pushq	%rax
	movzbl	-40(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	pushq	%rax
	leaq	-48(%rbp), %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	const_eval_real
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
	je	.L230
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_268
.L230:
	jmp	.L208
.L213:
	movq	-8(%rbp), %rax
	addq	$56, %rax
	addq	$8, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movzbl	-40(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	pushq	%rax
	leaq	-72(%rbp), %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	const_eval_real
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
	jne	.L233
	movq	-8(%rbp), %rax
	addq	$56, %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movzbl	-40(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	pushq	%rax
	leaq	-80(%rbp), %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	const_eval_real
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
.L233:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L232
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_268
.L232:
	movzbl	-40(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L234
	leaq	-72(%rbp), %rax
	movsd	(%rax), %xmm0
	cvtsd2ss	%xmm0, %xmm0
	cvtss2sd	%xmm0, %xmm0
	cvtsd2ss	%xmm0, %xmm0
	cvtss2sd	%xmm0, %xmm0
	leaq	-88(%rbp), %rax
	cvtsd2ss	%xmm0, %xmm2
	movss	%xmm2, (%rax)
	cvtss2sd	%xmm2, %xmm0
	leaq	-80(%rbp), %rax
	movsd	(%rax), %xmm0
	cvtsd2ss	%xmm0, %xmm0
	cvtss2sd	%xmm0, %xmm0
	cvtsd2ss	%xmm0, %xmm0
	cvtss2sd	%xmm0, %xmm0
	leaq	-96(%rbp), %rax
	cvtsd2ss	%xmm0, %xmm2
	movss	%xmm2, (%rax)
	cvtss2sd	%xmm2, %xmm0
	movq	-8(%rbp), %rax
	addq	$56, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movabsq	$11, %rdx
	cmpq	%rdx, %rax
	je	.L237
	movabsq	$12, %rdx
	cmpq	%rdx, %rax
	je	.L238
	movabsq	$13, %rdx
	cmpq	%rdx, %rax
	je	.L239
	movabsq	$14, %rdx
	cmpq	%rdx, %rax
	je	.L240
	jmp	.L241
.L237:
	leaq	-48(%rbp), %rax
	pushq	%rax
	leaq	-96(%rbp), %rax
	cvtss2sd	(%rax), %xmm0
	cvtsd2ss	%xmm0, %xmm0
	cvtss2sd	%xmm0, %xmm0
	subq	$16, %rsp
	movsd	%xmm0, (%rsp)
	leaq	-88(%rbp), %rax
	cvtss2sd	(%rax), %xmm0
	cvtsd2ss	%xmm0, %xmm0
	cvtss2sd	%xmm0, %xmm0
	movsd	(%rsp), %xmm1
	addq	$16, %rsp
	cvtsd2ss	%xmm0, %xmm0
	cvtsd2ss	%xmm1, %xmm1
	addss	%xmm1, %xmm0
	cvtss2sd	%xmm0, %xmm0
	cvtsd2ss	%xmm0, %xmm0
	cvtss2sd	%xmm0, %xmm0
	popq	%rax
	movsd	%xmm0, (%rax)
	jmp	.L236
.L238:
	leaq	-48(%rbp), %rax
	pushq	%rax
	leaq	-96(%rbp), %rax
	cvtss2sd	(%rax), %xmm0
	cvtsd2ss	%xmm0, %xmm0
	cvtss2sd	%xmm0, %xmm0
	subq	$16, %rsp
	movsd	%xmm0, (%rsp)
	leaq	-88(%rbp), %rax
	cvtss2sd	(%rax), %xmm0
	cvtsd2ss	%xmm0, %xmm0
	cvtss2sd	%xmm0, %xmm0
	movsd	(%rsp), %xmm1
	addq	$16, %rsp
	cvtsd2ss	%xmm0, %xmm0
	cvtsd2ss	%xmm1, %xmm1
	subss	%xmm1, %xmm0
	cvtss2sd	%xmm0, %xmm0
	cvtsd2ss	%xmm0, %xmm0
	cvtss2sd	%xmm0, %xmm0
	popq	%rax
	movsd	%xmm0, (%rax)
	jmp	.L236
.L239:
	leaq	-48(%rbp), %rax
	pushq	%rax
	leaq	-96(%rbp), %rax
	cvtss2sd	(%rax), %xmm0
	cvtsd2ss	%xmm0, %xmm0
	cvtss2sd	%xmm0, %xmm0
	subq	$16, %rsp
	movsd	%xmm0, (%rsp)
	leaq	-88(%rbp), %rax
	cvtss2sd	(%rax), %xmm0
	cvtsd2ss	%xmm0, %xmm0
	cvtss2sd	%xmm0, %xmm0
	movsd	(%rsp), %xmm1
	addq	$16, %rsp
	cvtsd2ss	%xmm0, %xmm0
	cvtsd2ss	%xmm1, %xmm1
	mulss	%xmm1, %xmm0
	cvtss2sd	%xmm0, %xmm0
	cvtsd2ss	%xmm0, %xmm0
	cvtss2sd	%xmm0, %xmm0
	popq	%rax
	movsd	%xmm0, (%rax)
	jmp	.L236
.L240:
	leaq	-48(%rbp), %rax
	pushq	%rax
	leaq	-96(%rbp), %rax
	cvtss2sd	(%rax), %xmm0
	cvtsd2ss	%xmm0, %xmm0
	cvtss2sd	%xmm0, %xmm0
	subq	$16, %rsp
	movsd	%xmm0, (%rsp)
	leaq	-88(%rbp), %rax
	cvtss2sd	(%rax), %xmm0
	cvtsd2ss	%xmm0, %xmm0
	cvtss2sd	%xmm0, %xmm0
	movsd	(%rsp), %xmm1
	addq	$16, %rsp
	cvtsd2ss	%xmm0, %xmm0
	cvtsd2ss	%xmm1, %xmm1
	divss	%xmm1, %xmm0
	cvtss2sd	%xmm0, %xmm0
	cvtsd2ss	%xmm0, %xmm0
	cvtss2sd	%xmm0, %xmm0
	popq	%rax
	movsd	%xmm0, (%rax)
	jmp	.L236
.L241:
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_268
.L236:
	jmp	.L235
.L234:
	movq	-8(%rbp), %rax
	addq	$56, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movabsq	$11, %rdx
	cmpq	%rdx, %rax
	je	.L243
	movabsq	$12, %rdx
	cmpq	%rdx, %rax
	je	.L244
	movabsq	$13, %rdx
	cmpq	%rdx, %rax
	je	.L245
	movabsq	$14, %rdx
	cmpq	%rdx, %rax
	je	.L246
	jmp	.L247
.L243:
	leaq	-48(%rbp), %rax
	pushq	%rax
	leaq	-80(%rbp), %rax
	movsd	(%rax), %xmm0
	subq	$16, %rsp
	movsd	%xmm0, (%rsp)
	leaq	-72(%rbp), %rax
	movsd	(%rax), %xmm0
	movsd	(%rsp), %xmm1
	addq	$16, %rsp
	addsd	%xmm1, %xmm0
	popq	%rax
	movsd	%xmm0, (%rax)
	jmp	.L242
.L244:
	leaq	-48(%rbp), %rax
	pushq	%rax
	leaq	-80(%rbp), %rax
	movsd	(%rax), %xmm0
	subq	$16, %rsp
	movsd	%xmm0, (%rsp)
	leaq	-72(%rbp), %rax
	movsd	(%rax), %xmm0
	movsd	(%rsp), %xmm1
	addq	$16, %rsp
	subsd	%xmm1, %xmm0
	popq	%rax
	movsd	%xmm0, (%rax)
	jmp	.L242
.L245:
	leaq	-48(%rbp), %rax
	pushq	%rax
	leaq	-80(%rbp), %rax
	movsd	(%rax), %xmm0
	subq	$16, %rsp
	movsd	%xmm0, (%rsp)
	leaq	-72(%rbp), %rax
	movsd	(%rax), %xmm0
	movsd	(%rsp), %xmm1
	addq	$16, %rsp
	mulsd	%xmm1, %xmm0
	popq	%rax
	movsd	%xmm0, (%rax)
	jmp	.L242
.L246:
	leaq	-48(%rbp), %rax
	pushq	%rax
	leaq	-80(%rbp), %rax
	movsd	(%rax), %xmm0
	subq	$16, %rsp
	movsd	%xmm0, (%rsp)
	leaq	-72(%rbp), %rax
	movsd	(%rax), %xmm0
	movsd	(%rsp), %xmm1
	addq	$16, %rsp
	divsd	%xmm1, %xmm0
	popq	%rax
	movsd	%xmm0, (%rax)
	jmp	.L242
.L247:
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_268
.L242:
.L235:
	jmp	.L208
.L214:
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_268
.L208:
	movzbl	-16(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L250
	movzbl	-40(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L250:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L249
	leaq	-48(%rbp), %rax
	pushq	%rax
	leaq	-48(%rbp), %rax
	movsd	(%rax), %xmm0
	cvtsd2ss	%xmm0, %xmm0
	cvtss2sd	%xmm0, %xmm0
	cvtsd2ss	%xmm0, %xmm0
	cvtss2sd	%xmm0, %xmm0
	popq	%rax
	movsd	%xmm0, (%rax)
.L249:
	movq	-24(%rbp), %rax
	pushq	%rax
	leaq	-48(%rbp), %rax
	movsd	(%rax), %xmm0
	popq	%rax
	movsd	%xmm0, (%rax)
	movq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_268
.Lepi_268:
	leave
	ret
	.size	const_eval_real, .-const_eval_real
	.text
	.type	gwrite_add_bit, @function
gwrite_add_bit:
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
	movslq	-40(%rbp), %rax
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
	je	.L251
	movq	$1, %rax
	negq	%rax
	jmp	.L252
.L251:
	movq	$1, %rax
	pushq	%rax
	movslq	-40(%rbp), %rax
	movq	%rax, %rcx
	popq	%rax
	salq	%cl, %rax
	pushq	%rax
	movq	$1, %rax
	movq	%rax, %rcx
	popq	%rax
	subq	%rcx, %rax
.L252:
	movq	%rax, -48(%rbp)
	movq	-48(%rbp), %rax
	movq	%rax, -56(%rbp)
	movq	-24(%rbp), %rax
	pushq	%rax
	movq	-48(%rbp), %rax
	movq	%rax, %rcx
	popq	%rax
	andq	%rcx, %rax
	pushq	%rax
	movslq	-32(%rbp), %rax
	movq	%rax, %rcx
	popq	%rax
	salq	%cl, %rax
	movq	%rax, -64(%rbp)
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -72(%rbp)
.L253:
	movslq	-72(%rbp), %rax
	pushq	%rax
	movslq	g_n_writes(%rip), %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setl	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L254
	movslq	-72(%rbp), %rax
	movq	%rax, %rcx
	imulq	$24, %rcx, %rcx
	pushq	%rcx
	movq	g_writes(%rip), %rax
	popq	%rcx
	addq	%rcx, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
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
	je	.L259
	movslq	-72(%rbp), %rax
	movq	%rax, %rcx
	imulq	$24, %rcx, %rcx
	pushq	%rcx
	movq	g_writes(%rip), %rax
	popq	%rcx
	addq	%rcx, %rax
	addq	$4, %rax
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
.L259:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L258
	movslq	-72(%rbp), %rax
	movq	%rax, %rcx
	imulq	$24, %rcx, %rcx
	pushq	%rcx
	movq	g_writes(%rip), %rax
	popq	%rcx
	addq	%rcx, %rax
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
.L258:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L257
	movslq	-72(%rbp), %rax
	movq	%rax, %rcx
	imulq	$24, %rcx, %rcx
	pushq	%rcx
	movq	g_writes(%rip), %rax
	popq	%rcx
	addq	%rcx, %rax
	addq	$8, %rax
	pushq	%rax
	movslq	-72(%rbp), %rax
	movq	%rax, %rcx
	imulq	$24, %rcx, %rcx
	pushq	%rcx
	movq	g_writes(%rip), %rax
	popq	%rcx
	addq	%rcx, %rax
	addq	$8, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-56(%rbp), %rax
	pushq	%rax
	movslq	-32(%rbp), %rax
	movq	%rax, %rcx
	popq	%rax
	salq	%cl, %rax
	notq	%rax
	movq	%rax, %rcx
	popq	%rax
	andq	%rcx, %rax
	pushq	%rax
	movq	-64(%rbp), %rax
	movq	%rax, %rcx
	popq	%rax
	orq	%rcx, %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	jmp	.Lepi_270
.L257:
.L255:
	leaq	-72(%rbp), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
	jmp	.L253
.L254:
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
	movq	-64(%rbp), %rax
	pushq	%rax
	movq	$0, %rax
	pushq	%rax
	movq	24(%rsp), %rdi
	movq	16(%rsp), %rsi
	movq	8(%rsp), %rdx
	movq	0(%rsp), %rcx
	movl	$0, %eax
	call	gwrite_add
	addq	$32, %rsp
.Lepi_270:
	leave
	ret
	.size	gwrite_add_bit, .-gwrite_add_bit
	.text
	.type	gwrite_add, @function
gwrite_add:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$32, %rsp
	movq	%rdi, %rax
	movq	%rax, -8(%rbp)
	movq	%rsi, %rax
	movq	%rax, -16(%rbp)
	movq	%rdx, %rax
	movq	%rax, -24(%rbp)
	movq	%rcx, %rax
	movq	%rax, -32(%rbp)
	leaq	g_writes(%rip), %rax
	pushq	%rax
	movq	g_writes(%rip), %rax
	pushq	%rax
	movq	$24, %rax
	pushq	%rax
	movslq	g_n_writes(%rip), %rax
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
	movslq	g_n_writes(%rip), %rax
	movq	%rax, %rcx
	imulq	$24, %rcx, %rcx
	pushq	%rcx
	movq	g_writes(%rip), %rax
	popq	%rcx
	addq	%rcx, %rax
	pushq	%rax
	movslq	-8(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	movslq	g_n_writes(%rip), %rax
	movq	%rax, %rcx
	imulq	$24, %rcx, %rcx
	pushq	%rcx
	movq	g_writes(%rip), %rax
	popq	%rcx
	addq	%rcx, %rax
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
	movslq	g_n_writes(%rip), %rax
	movq	%rax, %rcx
	imulq	$24, %rcx, %rcx
	pushq	%rcx
	movq	g_writes(%rip), %rax
	popq	%rcx
	addq	%rcx, %rax
	addq	$8, %rax
	pushq	%rax
	movq	-24(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movslq	g_n_writes(%rip), %rax
	movq	%rax, %rcx
	imulq	$24, %rcx, %rcx
	pushq	%rcx
	movq	g_writes(%rip), %rax
	popq	%rcx
	addq	%rcx, %rax
	addq	$16, %rax
	pushq	%rax
	movq	-32(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	leaq	g_n_writes(%rip), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
.Lepi_271:
	leave
	ret
	.size	gwrite_add, .-gwrite_add
	.text
	.type	gwrite_cmp, @function
gwrite_cmp:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$32, %rsp
	movq	%rdi, %rax
	movq	%rax, -8(%rbp)
	movq	%rsi, %rax
	movq	%rax, -16(%rbp)
	movq	-8(%rbp), %rax
	movq	%rax, -24(%rbp)
	movq	-16(%rbp), %rax
	movq	%rax, -32(%rbp)
	movq	-24(%rbp), %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-32(%rbp), %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rcx
	popq	%rax
	subq	%rcx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	jmp	.Lepi_272
.Lepi_272:
	leave
	ret
	.size	gwrite_cmp, .-gwrite_cmp
	.text
	.type	gwrite_flush, @function
gwrite_flush:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$32, %rsp
	movq	%rdi, %rax
	movq	%rax, -8(%rbp)
	movq	g_writes(%rip), %rax
	pushq	%rax
	movslq	g_n_writes(%rip), %rax
	pushq	%rax
	movq	$24, %rax
	pushq	%rax
	movq	gwrite_cmp@GOTPCREL(%rip), %rax
	pushq	%rax
	movq	24(%rsp), %rdi
	movq	16(%rsp), %rsi
	movq	8(%rsp), %rdx
	movq	0(%rsp), %rcx
	movl	$0, %eax
	call	qsort
	addq	$32, %rsp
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
.L260:
	movslq	-24(%rbp), %rax
	pushq	%rax
	movslq	g_n_writes(%rip), %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setl	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L261
	movslq	-24(%rbp), %rax
	movq	%rax, %rcx
	imulq	$24, %rcx, %rcx
	pushq	%rcx
	movq	g_writes(%rip), %rax
	popq	%rcx
	addq	%rcx, %rax
	movq	%rax, -32(%rbp)
	movq	-32(%rbp), %rax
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
	je	.L264
	jmp	.L262
.L264:
	movq	-32(%rbp), %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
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
	je	.L266
	leaq	.LC19(%rip), %rax
	pushq	%rax
	movq	-32(%rbp), %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movslq	-16(%rbp), %rax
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
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	emit
	addq	$16, %rsp
	leaq	-16(%rbp), %rax
	pushq	%rax
	movq	-32(%rbp), %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
.L266:
	movq	-32(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L268
	leaq	.LC20(%rip), %rax
	pushq	%rax
	movq	-32(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	emit
	addq	$16, %rsp
	leaq	-16(%rbp), %rax
	pushq	%rax
	movslq	(%rax), %rdx
	pushq	%rdx
	movq	$8, %rax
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
	jmp	.L262
.L268:
	movq	-32(%rbp), %rax
	addq	$4, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movabsq	$1, %rdx
	cmpq	%rdx, %rax
	je	.L270
	movabsq	$2, %rdx
	cmpq	%rdx, %rax
	je	.L271
	movabsq	$4, %rdx
	cmpq	%rdx, %rax
	je	.L272
	jmp	.L273
.L270:
	leaq	.LC21(%rip), %rax
	pushq	%rax
	movq	-32(%rbp), %rax
	addq	$8, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	emit
	addq	$16, %rsp
	jmp	.L269
.L271:
	leaq	.LC22(%rip), %rax
	pushq	%rax
	movq	-32(%rbp), %rax
	addq	$8, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	emit
	addq	$16, %rsp
	jmp	.L269
.L272:
	leaq	.LC23(%rip), %rax
	pushq	%rax
	movq	-32(%rbp), %rax
	addq	$8, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	emit
	addq	$16, %rsp
	jmp	.L269
.L273:
	leaq	.LC24(%rip), %rax
	pushq	%rax
	movq	-32(%rbp), %rax
	addq	$8, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	emit
	addq	$16, %rsp
	jmp	.L269
.L269:
	leaq	-16(%rbp), %rax
	pushq	%rax
	movslq	(%rax), %rdx
	pushq	%rdx
	movq	-32(%rbp), %rax
	addq	$4, %rax
	movslq	(%rax), %rdx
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
.L262:
	leaq	-24(%rbp), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
	jmp	.L260
.L261:
	movslq	-8(%rbp), %rax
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
	je	.L275
	leaq	.LC19(%rip), %rax
	pushq	%rax
	movslq	-8(%rbp), %rax
	pushq	%rax
	movslq	-16(%rbp), %rax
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
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	emit
	addq	$16, %rsp
.L275:
	leaq	g_n_writes(%rip), %rax
	pushq	%rax
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
.Lepi_273:
	leave
	ret
	.size	gwrite_flush, .-gwrite_flush
	.text
	.type	half_bits, @function
half_bits:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$112, %rsp
	movsd	%xmm0, -8(%rbp)
	leaq	-8(%rbp), %rax
	movsd	(%rax), %xmm0
	cvtsd2ss	%xmm0, %xmm0
	cvtss2sd	%xmm0, %xmm0
	cvtsd2ss	%xmm0, %xmm0
	cvtss2sd	%xmm0, %xmm0
	leaq	-16(%rbp), %rax
	cvtsd2ss	%xmm0, %xmm2
	movss	%xmm2, (%rax)
	cvtss2sd	%xmm2, %xmm0
	leaq	-24(%rbp), %rax
	pushq	%rax
	leaq	-16(%rbp), %rax
	pushq	%rax
	movq	$4, %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	memcpy
	addq	$8, %rsp
	addq	$24, %rsp
	movl	-24(%rbp), %eax
	pushq	%rax
	movq	$16, %rax
	movq	%rax, %rcx
	popq	%rax
	movl	%eax, %eax
	shrq	%cl, %rax
	movq	%rax, %rdx
	movl	%edx, %edx
	movq	%rdx, %rax
	pushq	%rax
	movq	$32768, %rax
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
	movq	%rax, -32(%rbp)
	movl	-24(%rbp), %eax
	pushq	%rax
	movq	$2147483647, %rax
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
	movq	%rax, -40(%rbp)
	movl	-40(%rbp), %eax
	pushq	%rax
	movq	$23, %rax
	movq	%rax, %rcx
	popq	%rax
	movl	%eax, %eax
	shrq	%cl, %rax
	movq	%rax, %rdx
	movl	%edx, %edx
	movq	%rdx, %rax
	pushq	%rax
	movq	$255, %rax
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
	movq	%rax, -48(%rbp)
	movl	-40(%rbp), %eax
	pushq	%rax
	movq	$8388607, %rax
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
	movq	%rax, -56(%rbp)
	movl	-48(%rbp), %eax
	pushq	%rax
	movq	$255, %rax
	movq	%rax, %rcx
	popq	%rax
	movl	%eax, %eax
	movl	%ecx, %ecx
	cmpq	%rcx, %rax
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L277
	movl	-32(%rbp), %eax
	pushq	%rax
	movl	-56(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L278
	movq	$32256, %rax
	jmp	.L279
.L278:
	movq	$31744, %rax
.L279:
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
	jmp	.Lepi_276
.L277:
	movl	-48(%rbp), %eax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$127, %rax
	movq	%rax, %rcx
	popq	%rax
	subq	%rcx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$15, %rax
	movq	%rax, %rcx
	popq	%rax
	addq	%rcx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -64(%rbp)
	movslq	-64(%rbp), %rax
	pushq	%rax
	movq	$31, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setge	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L281
	movl	-32(%rbp), %eax
	pushq	%rax
	movq	$31744, %rax
	movq	%rax, %rcx
	popq	%rax
	movl	%eax, %eax
	movl	%ecx, %ecx
	orq	%rcx, %rax
	movq	%rax, %rdx
	movl	%edx, %edx
	movq	%rdx, %rax
	jmp	.Lepi_276
.L281:
	movslq	-64(%rbp), %rax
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
	je	.L283
	movslq	-64(%rbp), %rax
	pushq	%rax
	movq	$10, %rax
	negq	%rax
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
	je	.L285
	movl	-32(%rbp), %eax
	jmp	.Lepi_276
.L285:
	movl	-56(%rbp), %eax
	pushq	%rax
	movq	$8388608, %rax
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
	movq	%rax, -72(%rbp)
	movq	$14, %rax
	pushq	%rax
	movslq	-64(%rbp), %rax
	movq	%rax, %rcx
	popq	%rax
	subq	%rcx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movl	%edx, %edx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movl	%edx, %edx
	movq	%rdx, %rax
	movq	%rax, -80(%rbp)
	movl	-72(%rbp), %eax
	pushq	%rax
	movl	-80(%rbp), %eax
	movq	%rax, %rcx
	popq	%rax
	movl	%eax, %eax
	shrq	%cl, %rax
	movq	%rax, %rdx
	movl	%edx, %edx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movl	%edx, %edx
	movq	%rdx, %rax
	movq	%rax, -88(%rbp)
	movl	-72(%rbp), %eax
	pushq	%rax
	movl	-80(%rbp), %eax
	pushq	%rax
	movq	$1, %rax
	movq	%rax, %rcx
	popq	%rax
	movl	%eax, %eax
	movl	%ecx, %ecx
	subq	%rcx, %rax
	movq	%rax, %rdx
	movl	%edx, %edx
	movq	%rdx, %rax
	movq	%rax, %rcx
	popq	%rax
	movl	%eax, %eax
	shrq	%cl, %rax
	movq	%rax, %rdx
	movl	%edx, %edx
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
	je	.L287
	movq	$1, %rax
	pushq	%rax
	movl	-80(%rbp), %eax
	pushq	%rax
	movq	$1, %rax
	movq	%rax, %rcx
	popq	%rax
	movl	%eax, %eax
	movl	%ecx, %ecx
	subq	%rcx, %rax
	movq	%rax, %rdx
	movl	%edx, %edx
	movq	%rdx, %rax
	movq	%rax, %rcx
	popq	%rax
	movl	%eax, %eax
	salq	%cl, %rax
	movq	%rax, %rdx
	movl	%edx, %edx
	movq	%rdx, %rax
	pushq	%rax
	movq	$1, %rax
	movq	%rax, %rcx
	popq	%rax
	movl	%eax, %eax
	movl	%ecx, %ecx
	subq	%rcx, %rax
	movq	%rax, %rdx
	movl	%edx, %edx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movl	%edx, %edx
	movq	%rdx, %rax
	movq	%rax, -96(%rbp)
	movl	-72(%rbp), %eax
	pushq	%rax
	movl	-96(%rbp), %eax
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
	jne	.L290
	movl	-88(%rbp), %eax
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
.L290:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L289
	leaq	-88(%rbp), %rax
	movq	%rax, %rcx
	movl	(%rax), %edx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movl	%edx, %edx
	movl	%edx, (%rax)
	movq	%r8, %rax
.L289:
.L287:
	movl	-32(%rbp), %eax
	pushq	%rax
	movl	-88(%rbp), %eax
	movq	%rax, %rcx
	popq	%rax
	movl	%eax, %eax
	movl	%ecx, %ecx
	orq	%rcx, %rax
	movq	%rax, %rdx
	movl	%edx, %edx
	movq	%rdx, %rax
	jmp	.Lepi_276
.L283:
	movslq	-64(%rbp), %rax
	movq	%rax, %rdx
	movl	%edx, %edx
	movq	%rdx, %rax
	pushq	%rax
	movq	$10, %rax
	movq	%rax, %rcx
	popq	%rax
	movl	%eax, %eax
	salq	%cl, %rax
	movq	%rax, %rdx
	movl	%edx, %edx
	movq	%rdx, %rax
	pushq	%rax
	movl	-56(%rbp), %eax
	pushq	%rax
	movq	$13, %rax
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
	movq	%rax, -104(%rbp)
	movl	-56(%rbp), %eax
	pushq	%rax
	movq	$12, %rax
	movq	%rax, %rcx
	popq	%rax
	movl	%eax, %eax
	shrq	%cl, %rax
	movq	%rax, %rdx
	movl	%edx, %edx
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
	je	.L292
	movl	-56(%rbp), %eax
	pushq	%rax
	movq	$4095, %rax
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
	jne	.L295
	movl	-104(%rbp), %eax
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
.L295:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L294
	leaq	-104(%rbp), %rax
	movq	%rax, %rcx
	movl	(%rax), %edx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movl	%edx, %edx
	movl	%edx, (%rax)
	movq	%r8, %rax
.L294:
.L292:
	movl	-32(%rbp), %eax
	pushq	%rax
	movl	-104(%rbp), %eax
	movq	%rax, %rcx
	popq	%rax
	movl	%eax, %eax
	movl	%ecx, %ecx
	orq	%rcx, %rax
	movq	%rax, %rdx
	movl	%edx, %edx
	movq	%rdx, %rax
	jmp	.Lepi_276
.Lepi_276:
	leave
	ret
	.size	half_bits, .-half_bits
	.text
	.type	emit_ginit_scalar, @function
emit_ginit_scalar:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$272, %rsp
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
	call	ty_size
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
	je	.L297
	leaq	-32(%rbp), %rax
	pushq	%rax
	movq	$8, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
.L297:
	movq	-24(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	xorq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L299
	jmp	.Lepi_277
.L299:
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
	je	.L303
	movq	-8(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L303:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L302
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
.L302:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L301
	movq	-24(%rbp), %rax
	addq	$56, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, -40(%rbp)
	movq	-24(%rbp), %rax
	addq	$56, %rax
	addq	$8, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -48(%rbp)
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
	je	.L306
	movq	-8(%rbp), %rax
	addq	$32, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movslq	-48(%rbp), %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setl	%al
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
	leaq	-48(%rbp), %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	addq	$32, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
.L305:
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -56(%rbp)
.L307:
	movslq	-56(%rbp), %rax
	pushq	%rax
	movslq	-48(%rbp), %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setl	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L308
	movslq	-16(%rbp), %rax
	pushq	%rax
	movslq	-56(%rbp), %rax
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
	movq	$1, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movslq	-56(%rbp), %rax
	movq	%rax, %rcx
	pushq	%rcx
	movq	-40(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movzbq	%dl, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$0, %rax
	pushq	%rax
	movq	24(%rsp), %rdi
	movq	16(%rsp), %rsi
	movq	8(%rsp), %rdx
	movq	0(%rsp), %rcx
	movl	$0, %eax
	call	gwrite_add
	addq	$32, %rsp
.L309:
	leaq	-56(%rbp), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
	jmp	.L307
.L308:
	jmp	.Lepi_277
.L301:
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
	testq	%rax, %rax
	je	.L311
	movq	-8(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L314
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
.L314:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L312
	movq	-8(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	ty_size
	addq	$8, %rsp
	addq	$8, %rsp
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
.L315:
	movslq	-72(%rbp), %rax
	pushq	%rax
	movq	-24(%rbp), %rax
	addq	$56, %rax
	addq	$8, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setle	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L318
	movslq	-72(%rbp), %rax
	pushq	%rax
	movq	-8(%rbp), %rax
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
.L318:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L316
	movslq	-16(%rbp), %rax
	pushq	%rax
	movslq	-72(%rbp), %rax
	pushq	%rax
	movslq	-64(%rbp), %rax
	movq	%rax, %rcx
	popq	%rax
	imulq	%rcx, %rax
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
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movslq	-64(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movslq	-72(%rbp), %rax
	movq	%rax, %rcx
	imulq	$4, %rcx, %rcx
	pushq	%rcx
	movq	-24(%rbp), %rax
	addq	$56, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	popq	%rcx
	addq	%rcx, %rax
	movl	(%rax), %edx
	movq	%rdx, %rax
	pushq	%rax
	movq	$0, %rax
	pushq	%rax
	movq	24(%rsp), %rdi
	movq	16(%rsp), %rsi
	movq	8(%rsp), %rdx
	movq	0(%rsp), %rcx
	movl	$0, %eax
	call	gwrite_add
	addq	$32, %rsp
.L317:
	leaq	-72(%rbp), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
	jmp	.L315
.L316:
	jmp	.L313
.L312:
	leaq	-136(%rbp), %rax
	pushq	%rax
	movq	$64, %rax
	pushq	%rax
	leaq	.LC25(%rip), %rax
	pushq	%rax
	movq	-24(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	movl	$0, %eax
	call	wstr_get_id
	addq	$8, %rsp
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
	movslq	-16(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$8, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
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
	movq	24(%rsp), %rdi
	movq	16(%rsp), %rsi
	movq	8(%rsp), %rdx
	movq	0(%rsp), %rcx
	movl	$0, %eax
	call	gwrite_add
	addq	$32, %rsp
.L313:
	jmp	.Lepi_277
.L311:
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	is_flt_ty
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, %rdx
	testq	%rdx, %rdx
	setne	%dl
	movzbq	%dl, %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L320
	movq	-24(%rbp), %rax
	pushq	%rax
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
	pushq	%rax
	leaq	-144(%rbp), %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	const_eval_real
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
	je	.L322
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
	jmp	.Lepi_277
.L322:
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
	je	.L323
	movslq	-16(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$2, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	leaq	-144(%rbp), %rax
	movsd	(%rax), %xmm0
	subq	$8, %rsp
	movq	%xmm0, (%rsp)
	movq	0(%rsp), %xmm0
	subq	$8, %rsp
	movl	$1, %eax
	call	half_bits
	addq	$8, %rsp
	addq	$8, %rsp
	pushq	%rax
	movq	$0, %rax
	pushq	%rax
	movq	24(%rsp), %rdi
	movq	16(%rsp), %rsi
	movq	8(%rsp), %rdx
	movq	0(%rsp), %rcx
	movl	$0, %eax
	call	gwrite_add
	addq	$32, %rsp
	jmp	.L324
.L323:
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
	testq	%rax, %rax
	je	.L325
	leaq	-144(%rbp), %rax
	movsd	(%rax), %xmm0
	cvtsd2ss	%xmm0, %xmm0
	cvtss2sd	%xmm0, %xmm0
	cvtsd2ss	%xmm0, %xmm0
	cvtss2sd	%xmm0, %xmm0
	leaq	-152(%rbp), %rax
	cvtsd2ss	%xmm0, %xmm2
	movss	%xmm2, (%rax)
	cvtss2sd	%xmm2, %xmm0
	leaq	-160(%rbp), %rax
	pushq	%rax
	leaq	-152(%rbp), %rax
	pushq	%rax
	movq	$4, %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	memcpy
	addq	$8, %rsp
	addq	$24, %rsp
	movslq	-16(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$4, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movl	-160(%rbp), %eax
	pushq	%rax
	movq	$0, %rax
	pushq	%rax
	movq	24(%rsp), %rdi
	movq	16(%rsp), %rsi
	movq	8(%rsp), %rdx
	movq	0(%rsp), %rcx
	movl	$0, %eax
	call	gwrite_add
	addq	$32, %rsp
	jmp	.L326
.L325:
	leaq	-168(%rbp), %rax
	pushq	%rax
	leaq	-144(%rbp), %rax
	pushq	%rax
	movq	$8, %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	memcpy
	addq	$8, %rsp
	addq	$24, %rsp
	movslq	-16(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$8, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-168(%rbp), %rax
	pushq	%rax
	movq	$0, %rax
	pushq	%rax
	movq	24(%rsp), %rdi
	movq	16(%rsp), %rsi
	movq	8(%rsp), %rdx
	movq	0(%rsp), %rcx
	movl	$0, %eax
	call	gwrite_add
	addq	$32, %rsp
.L326:
.L324:
	jmp	.Lepi_277
.L320:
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
	je	.L328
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
	je	.L329
	leaq	-184(%rbp), %rax
	pushq	%rax
	movq	-24(%rbp), %rax
	pushq	%rax
	leaq	-192(%rbp), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	subq	$8, %rsp
	movl	$0, %eax
	call	const_eval_truth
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
	leaq	-176(%rbp), %rax
	pushq	%rax
	movzbl	-184(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L331
	movzbl	-192(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L331:
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	jmp	.L330
.L329:
	leaq	-184(%rbp), %rax
	pushq	%rax
	movq	-24(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	movl	$0, %eax
	call	is_flt_ty
	addq	$8, %rsp
	movq	%rax, %rdx
	testq	%rdx, %rdx
	setne	%dl
	movzbq	%dl, %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L332
	movq	-24(%rbp), %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	pushq	%rax
	leaq	-176(%rbp), %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	movl	$0, %eax
	call	const_real_to_integer
	addq	$24, %rsp
	movq	%rax, %rdx
	testq	%rdx, %rdx
	setne	%dl
	movzbq	%dl, %rdx
	movq	%rdx, %rax
	jmp	.L333
.L332:
	movq	-24(%rbp), %rax
	pushq	%rax
	leaq	-176(%rbp), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	subq	$8, %rsp
	movl	$0, %eax
	call	const_eval
	addq	$8, %rsp
	addq	$16, %rsp
	movq	%rax, %rdx
	testq	%rdx, %rdx
	setne	%dl
	movzbq	%dl, %rdx
	movq	%rdx, %rax
.L333:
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
.L330:
	movzbl	-184(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L334
	movslq	-16(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movslq	-32(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	-176(%rbp), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	convert_integer_constant
	addq	$16, %rsp
	pushq	%rax
	movq	$0, %rax
	pushq	%rax
	movq	24(%rsp), %rdi
	movq	16(%rsp), %rsi
	movq	8(%rsp), %rdx
	movq	0(%rsp), %rcx
	movl	$0, %eax
	call	gwrite_add
	addq	$32, %rsp
	jmp	.L335
.L334:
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
.L335:
	jmp	.Lepi_277
.L328:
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
	testq	%rax, %rax
	jne	.L338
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
	je	.L339
	movslq	-32(%rbp), %rax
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
.L339:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L338:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L337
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
	je	.L340
	leaq	-264(%rbp), %rax
	pushq	%rax
	movq	$64, %rax
	pushq	%rax
	leaq	.LC28(%rip), %rax
	pushq	%rax
	movq	-24(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	movl	$0, %eax
	call	str_get_id
	addq	$8, %rsp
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
	leaq	-200(%rbp), %rax
	pushq	%rax
	leaq	-264(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	movl	$0, %eax
	call	strdup
	addq	$8, %rsp
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	jmp	.L341
.L340:
	leaq	-200(%rbp), %rax
	pushq	%rax
	movq	-24(%rbp), %rax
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
.L341:
	movslq	-16(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$8, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$0, %rax
	pushq	%rax
	movq	-200(%rbp), %rax
	pushq	%rax
	movq	24(%rsp), %rdi
	movq	16(%rsp), %rsi
	movq	8(%rsp), %rdx
	movq	0(%rsp), %rcx
	movl	$0, %eax
	call	gwrite_add
	addq	$32, %rsp
	jmp	.Lepi_277
.L337:
	movq	-24(%rbp), %rax
	pushq	%rax
	leaq	-272(%rbp), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	const_eval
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
	je	.L343
	movslq	-16(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movslq	-32(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	-272(%rbp), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	convert_integer_constant
	addq	$16, %rsp
	pushq	%rax
	movq	$0, %rax
	pushq	%rax
	movq	24(%rsp), %rdi
	movq	16(%rsp), %rsi
	movq	8(%rsp), %rdx
	movq	0(%rsp), %rcx
	movl	$0, %eax
	call	gwrite_add
	addq	$32, %rsp
.L343:
.Lepi_277:
	leave
	ret
	.size	emit_ginit_scalar, .-emit_ginit_scalar
	.text
	.type	ginit_find_initializer, @function
ginit_find_initializer:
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
	je	.L345
	movq	$0, %rax
	jmp	.Lepi_279
.L345:
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -16(%rbp)
.L346:
	movslq	-16(%rbp), %rax
	pushq	%rax
	leaq	g_program(%rip), %rax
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
	je	.L347
	movslq	-16(%rbp), %rax
	movq	%rax, %rcx
	imulq	$48, %rcx, %rcx
	pushq	%rcx
	leaq	g_program(%rip), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	popq	%rcx
	addq	%rcx, %rax
	movq	%rax, -24(%rbp)
	movq	-24(%rbp), %rax
	addq	$8, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L352
	movq	-24(%rbp), %rax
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
.L352:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L351
	movq	-24(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L351:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L350
	movq	-24(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	jmp	.Lepi_279
.L350:
.L348:
	leaq	-16(%rbp), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
	jmp	.L346
.L347:
	movq	$0, %rax
	jmp	.Lepi_279
.Lepi_279:
	leave
	ret
	.size	ginit_find_initializer, .-ginit_find_initializer
	.text
	.type	ginit_list_item, @function
ginit_list_item:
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
	jne	.L355
	movq	-8(%rbp), %rax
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
.L355:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L354
	movq	$0, %rax
	jmp	.Lepi_280
.L354:
	movq	$0, %rax
	movq	%rax, -24(%rbp)
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -32(%rbp)
.L356:
	movslq	-32(%rbp), %rax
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
	je	.L357
	movslq	-32(%rbp), %rax
	movq	%rax, %rcx
	imulq	$24, %rcx, %rcx
	pushq	%rcx
	movq	-8(%rbp), %rax
	addq	$56, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	popq	%rcx
	addq	%rcx, %rax
	movq	%rax, -40(%rbp)
	movq	-40(%rbp), %rax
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
	je	.L360
	leaq	-24(%rbp), %rax
	pushq	%rax
	movq	-40(%rbp), %rax
	addq	$8, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
.L360:
	movq	-24(%rbp), %rax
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
	je	.L362
	movq	-40(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	jmp	.Lepi_280
.L362:
	leaq	-24(%rbp), %rax
	movq	%rax, %rcx
	movq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movq	%rdx, (%rax)
	movq	%r8, %rax
.L358:
	leaq	-32(%rbp), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
	jmp	.L356
.L357:
	movq	$0, %rax
	jmp	.Lepi_280
.Lepi_280:
	leave
	ret
	.size	ginit_list_item, .-ginit_list_item
	.text
	.type	emit_ginit_from_value, @function
emit_ginit_from_value:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$96, %rsp
	movq	%rdi, %rax
	movq	%rax, -8(%rbp)
	movq	%rsi, %rax
	movq	%rax, -16(%rbp)
	movq	%rdx, %rax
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
	je	.L364
	jmp	.Lepi_281
.L364:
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
	je	.L365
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
	movq	-8(%rbp), %rax
	pushq	%rax
	movslq	-16(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	leaq	-40(%rbp), %rax
	pushq	%rax
	movq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	pushq	%rax
	movq	24(%rsp), %rdi
	movq	16(%rsp), %rsi
	movq	8(%rsp), %rdx
	movq	0(%rsp), %rcx
	movl	$0, %eax
	call	emit_ginit_object
	addq	$32, %rsp
	jmp	.L366
.L365:
	movq	-24(%rbp), %rax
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
	je	.L370
	movq	-24(%rbp), %rax
	addq	$56, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L370:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L369
	movq	-24(%rbp), %rax
	addq	$56, %rax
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
.L369:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L367
	movq	$0, -56(%rbp)
	movq	$0, -48(%rbp)
	movq	-24(%rbp), %rax
	addq	$56, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	addq	$56, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	leaq	-56(%rbp), %rax
	movq	%rdx, (%rax)
	movq	-24(%rbp), %rax
	addq	$56, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	addq	$56, %rax
	addq	$8, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	leaq	-48(%rbp), %rax
	movl	%edx, (%rax)
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	leaq	-44(%rbp), %rax
	movl	%edx, (%rax)
	movq	-8(%rbp), %rax
	pushq	%rax
	movslq	-16(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	leaq	-56(%rbp), %rax
	pushq	%rax
	movq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	pushq	%rax
	movq	24(%rsp), %rdi
	movq	16(%rsp), %rsi
	movq	8(%rsp), %rdx
	movq	0(%rsp), %rcx
	movl	$0, %eax
	call	emit_ginit_object
	addq	$32, %rsp
	jmp	.L368
.L367:
	movq	-24(%rbp), %rax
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
	je	.L374
	movq	-24(%rbp), %rax
	addq	$56, %rax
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
	movq	-24(%rbp), %rax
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
.L373:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L371
	movq	$0, %rax
	movq	%rax, -64(%rbp)
	movq	-24(%rbp), %rax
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
	call	ginit_find_initializer
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, -72(%rbp)
	movq	-24(%rbp), %rax
	addq	$56, %rax
	addq	$8, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	leaq	-64(%rbp), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	const_eval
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
	je	.L375
	movq	-72(%rbp), %rax
	pushq	%rax
	movq	-64(%rbp), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	ginit_list_item
	addq	$16, %rsp
	jmp	.L376
.L375:
	movq	$0, %rax
.L376:
	movq	%rax, -80(%rbp)
	movq	-80(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L378
	movq	-8(%rbp), %rax
	pushq	%rax
	movslq	-16(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-80(%rbp), %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	emit_ginit_from_value
	addq	$8, %rsp
	addq	$24, %rsp
	jmp	.Lepi_281
.L378:
	movq	-8(%rbp), %rax
	pushq	%rax
	movslq	-16(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-24(%rbp), %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	emit_ginit_scalar
	addq	$8, %rsp
	addq	$24, %rsp
	jmp	.L372
.L371:
	movq	-8(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L382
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
	jne	.L384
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
.L384:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L383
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
.L383:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L382:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L381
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
.L381:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L379
	movq	-24(%rbp), %rax
	addq	$56, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	ginit_find_initializer
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, -88(%rbp)
	movq	-88(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L386
	movq	-8(%rbp), %rax
	pushq	%rax
	movslq	-16(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-88(%rbp), %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	emit_ginit_from_value
	addq	$8, %rsp
	addq	$24, %rsp
	jmp	.Lepi_281
.L386:
	movq	-8(%rbp), %rax
	pushq	%rax
	movslq	-16(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-24(%rbp), %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	emit_ginit_scalar
	addq	$8, %rsp
	addq	$24, %rsp
	jmp	.L380
.L379:
	movq	-8(%rbp), %rax
	pushq	%rax
	movslq	-16(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-24(%rbp), %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	emit_ginit_scalar
	addq	$8, %rsp
	addq	$24, %rsp
.L380:
.L372:
.L368:
.L366:
.Lepi_281:
	leave
	ret
	.size	emit_ginit_from_value, .-emit_ginit_from_value
	.text
	.type	emit_ginit_object, @function
emit_ginit_object:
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
	movq	-8(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	xorq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L388
	jmp	.Lepi_282
.L388:
	movzbl	-32(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	xorq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L391
	movq	-24(%rbp), %rax
	addq	$12, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-24(%rbp), %rax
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
.L391:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L390
	movq	-24(%rbp), %rax
	addq	$12, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rcx
	imulq	$24, %rcx, %rcx
	pushq	%rcx
	movq	-24(%rbp), %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	popq	%rcx
	addq	%rcx, %rax
	movq	%rax, -40(%rbp)
	movq	-40(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L396
	movq	-40(%rbp), %rax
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
.L396:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L395
	movq	-40(%rbp), %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	xorq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L395:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L394
	movq	-40(%rbp), %rax
	addq	$8, %rax
	movq	(%rax), %rdx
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
.L394:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L393
	movq	$0, -56(%rbp)
	movq	$0, -48(%rbp)
	movq	-40(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	addq	$56, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	leaq	-56(%rbp), %rax
	movq	%rdx, (%rax)
	movq	-40(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	addq	$56, %rax
	addq	$8, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	leaq	-48(%rbp), %rax
	movl	%edx, (%rax)
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	leaq	-44(%rbp), %rax
	movl	%edx, (%rax)
	movq	-24(%rbp), %rax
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
	movslq	-16(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	leaq	-56(%rbp), %rax
	pushq	%rax
	movq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	pushq	%rax
	movq	24(%rsp), %rdi
	movq	16(%rsp), %rsi
	movq	8(%rsp), %rdx
	movq	0(%rsp), %rcx
	movl	$0, %eax
	call	emit_ginit_object
	addq	$32, %rsp
	jmp	.Lepi_282
.L393:
	movq	-40(%rbp), %rax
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
	je	.L404
	movq	-40(%rbp), %rax
	addq	$8, %rax
	movq	(%rax), %rdx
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
.L404:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L403
	movq	-40(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L403:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L402
	movq	-40(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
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
	jne	.L405
	movq	-40(%rbp), %rax
	addq	$16, %rax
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
.L405:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L402:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L401
	movq	-40(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L401:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L400
	movq	-40(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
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
	jne	.L407
	movq	-40(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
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
.L407:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L406
	movq	-40(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	addq	$16, %rax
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
.L406:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L400:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L399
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
	jne	.L409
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
.L409:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L408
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
.L408:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L399:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L398
	movq	-24(%rbp), %rax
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
	movslq	-16(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-40(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	emit_ginit_from_value
	addq	$8, %rsp
	addq	$24, %rsp
	jmp	.Lepi_282
.L398:
	movq	-40(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L417
	movq	-40(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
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
.L417:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L416
	movq	-40(%rbp), %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	xorq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L416:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L415
	movq	-40(%rbp), %rax
	addq	$8, %rax
	movq	(%rax), %rdx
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
.L415:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L414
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
	jne	.L419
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
.L419:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L418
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
.L418:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L414:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L413
	movq	-40(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	addq	$56, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L413:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L412
	movq	-40(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	addq	$56, %rax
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
.L412:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L411
	movq	$0, -72(%rbp)
	movq	$0, -64(%rbp)
	movq	-40(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	addq	$56, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	addq	$56, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	leaq	-72(%rbp), %rax
	movq	%rdx, (%rax)
	movq	-40(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	addq	$56, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	addq	$56, %rax
	addq	$8, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	leaq	-64(%rbp), %rax
	movl	%edx, (%rax)
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	leaq	-60(%rbp), %rax
	movl	%edx, (%rax)
	movq	-24(%rbp), %rax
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
	movslq	-16(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	leaq	-72(%rbp), %rax
	pushq	%rax
	movq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	pushq	%rax
	movq	24(%rsp), %rdi
	movq	16(%rsp), %rsi
	movq	8(%rsp), %rdx
	movq	0(%rsp), %rcx
	movl	$0, %eax
	call	emit_ginit_object
	addq	$32, %rsp
	jmp	.Lepi_282
.L411:
.L390:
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
	je	.L421
	movq	-8(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	ty_size
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -80(%rbp)
	movslq	-80(%rbp), %rax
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
	je	.L423
	leaq	-80(%rbp), %rax
	pushq	%rax
	movq	$1, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
.L423:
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
	je	.L424
	movq	-8(%rbp), %rax
	addq	$32, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	jmp	.L425
.L424:
	movq	$1, %rax
	pushq	%rax
	movq	$20, %rax
	movq	%rax, %rcx
	popq	%rax
	salq	%cl, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
.L425:
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -88(%rbp)
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -96(%rbp)
.L426:
	movq	-24(%rbp), %rax
	addq	$12, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-24(%rbp), %rax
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
	je	.L427
	movq	-24(%rbp), %rax
	addq	$12, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rcx
	imulq	$24, %rcx, %rcx
	pushq	%rcx
	movq	-24(%rbp), %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	popq	%rcx
	addq	%rcx, %rax
	movq	%rax, -104(%rbp)
	movq	-104(%rbp), %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L429
	jmp	.L427
.L429:
	movq	-104(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L433
	movq	-104(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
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
.L433:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L432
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
.L432:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L431
	movq	-8(%rbp), %rax
	pushq	%rax
	movslq	-16(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-104(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	emit_ginit_scalar
	addq	$8, %rsp
	addq	$24, %rsp
	movq	-24(%rbp), %rax
	addq	$12, %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
	jmp	.Lepi_282
.L431:
	movq	-104(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L437
	movq	-104(%rbp), %rax
	addq	$16, %rax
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
.L437:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L436
	movslq	-80(%rbp), %rax
	pushq	%rax
	movq	-104(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	movl	$0, %eax
	call	ty_size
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
.L436:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L435
	movq	-8(%rbp), %rax
	pushq	%rax
	movslq	-16(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-104(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	emit_ginit_scalar
	addq	$8, %rsp
	addq	$24, %rsp
	movq	-24(%rbp), %rax
	addq	$12, %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
	jmp	.Lepi_282
.L435:
	movq	-104(%rbp), %rax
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
	je	.L438
	movq	-104(%rbp), %rax
	addq	$8, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	jmp	.L439
.L438:
	movslq	-96(%rbp), %rax
.L439:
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
	setl	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L442
	movslq	-112(%rbp), %rax
	pushq	%rax
	movslq	-88(%rbp), %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setge	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L442:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L441
	jmp	.L427
.L441:
	movq	-104(%rbp), %rax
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
	je	.L443
	movq	-24(%rbp), %rax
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
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movslq	-16(%rbp), %rax
	pushq	%rax
	movslq	-112(%rbp), %rax
	pushq	%rax
	movslq	-80(%rbp), %rax
	movq	%rax, %rcx
	popq	%rax
	imulq	%rcx, %rax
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
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-104(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	emit_ginit_from_value
	addq	$8, %rsp
	addq	$24, %rsp
	jmp	.L444
.L443:
	movq	-8(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movslq	-16(%rbp), %rax
	pushq	%rax
	movslq	-112(%rbp), %rax
	pushq	%rax
	movslq	-80(%rbp), %rax
	movq	%rax, %rcx
	popq	%rax
	imulq	%rcx, %rax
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
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-24(%rbp), %rax
	pushq	%rax
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	pushq	%rax
	movq	24(%rsp), %rdi
	movq	16(%rsp), %rsi
	movq	8(%rsp), %rdx
	movq	0(%rsp), %rcx
	movl	$0, %eax
	call	emit_ginit_object
	addq	$32, %rsp
.L444:
	leaq	-96(%rbp), %rax
	pushq	%rax
	movslq	-112(%rbp), %rax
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
	jmp	.L426
.L427:
	jmp	.Lepi_282
.L421:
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
	jne	.L447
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
.L447:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L446
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	struct_id_of
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -120(%rbp)
	movslq	-120(%rbp), %rax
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
	jne	.L450
	movslq	-120(%rbp), %rax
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
.L450:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L449
	jmp	.Lepi_282
.L449:
	movslq	-120(%rbp), %rax
	movq	%rax, %rcx
	imulq	$64, %rcx, %rcx
	pushq	%rcx
	leaq	g_program(%rip), %rax
	addq	$48, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	popq	%rcx
	addq	%rcx, %rax
	movq	%rax, -128(%rbp)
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
	je	.L451
	movq	-128(%rbp), %rax
	addq	$24, %rax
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
	je	.L453
	movq	$1, %rax
	jmp	.L454
.L453:
	movq	$0, %rax
.L454:
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	jmp	.L452
.L451:
	movq	-128(%rbp), %rax
	addq	$24, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
.L452:
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -136(%rbp)
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -144(%rbp)
.L455:
	movq	-24(%rbp), %rax
	addq	$12, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-24(%rbp), %rax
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
	je	.L456
	movq	-24(%rbp), %rax
	addq	$12, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rcx
	imulq	$24, %rcx, %rcx
	pushq	%rcx
	movq	-24(%rbp), %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	popq	%rcx
	addq	%rcx, %rax
	movq	%rax, -152(%rbp)
	movq	-152(%rbp), %rax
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
	je	.L458
	jmp	.L456
.L458:
	movq	-152(%rbp), %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L459
	leaq	-160(%rbp), %rax
	pushq	%rax
	movq	-128(%rbp), %rax
	pushq	%rax
	movq	-152(%rbp), %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	subq	$8, %rsp
	movl	$0, %eax
	call	td_field_index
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
	movslq	-160(%rbp), %rax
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
	je	.L462
	movq	-128(%rbp), %rax
	pushq	%rax
	movq	-152(%rbp), %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	anon_member_containing
	addq	$16, %rsp
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -168(%rbp)
	movslq	-168(%rbp), %rax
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
	je	.L464
	movslq	-168(%rbp), %rax
	movq	%rax, %rcx
	imulq	$40, %rcx, %rcx
	pushq	%rcx
	movq	-128(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	popq	%rcx
	addq	%rcx, %rax
	addq	$8, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movslq	-16(%rbp), %rax
	pushq	%rax
	movslq	-168(%rbp), %rax
	movq	%rax, %rcx
	imulq	$40, %rcx, %rcx
	pushq	%rcx
	movq	-128(%rbp), %rax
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
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-24(%rbp), %rax
	pushq	%rax
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	pushq	%rax
	movq	24(%rsp), %rdi
	movq	16(%rsp), %rsi
	movq	8(%rsp), %rdx
	movq	0(%rsp), %rcx
	movl	$0, %eax
	call	emit_ginit_object
	addq	$32, %rsp
	leaq	-144(%rbp), %rax
	pushq	%rax
	movslq	-168(%rbp), %rax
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
	jmp	.L455
.L464:
	movzbl	-32(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L466
	movq	-24(%rbp), %rax
	addq	$12, %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
	jmp	.L455
.L466:
	jmp	.L456
.L462:
	jmp	.L460
.L459:
.L467:
	movslq	-144(%rbp), %rax
	pushq	%rax
	movslq	-136(%rbp), %rax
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
	movslq	-144(%rbp), %rax
	movq	%rax, %rcx
	imulq	$40, %rcx, %rcx
	pushq	%rcx
	movq	-128(%rbp), %rax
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
.L472:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L471
	movq	$0, %rax
	movq	%rax, %rcx
	pushq	%rcx
	movslq	-144(%rbp), %rax
	movq	%rax, %rcx
	imulq	$40, %rcx, %rcx
	pushq	%rcx
	movq	-128(%rbp), %rax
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
.L471:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L470
	movslq	-144(%rbp), %rax
	movq	%rax, %rcx
	imulq	$40, %rcx, %rcx
	pushq	%rcx
	movq	-128(%rbp), %rax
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
	jne	.L473
	movslq	-144(%rbp), %rax
	movq	%rax, %rcx
	imulq	$40, %rcx, %rcx
	pushq	%rcx
	movq	-128(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	popq	%rcx
	addq	%rcx, %rax
	addq	$20, %rax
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
.L473:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L470:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L469
	movslq	-144(%rbp), %rax
	movq	%rax, %rcx
	imulq	$40, %rcx, %rcx
	pushq	%rcx
	movq	-128(%rbp), %rax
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
	testq	%rax, %rax
	je	.L474
	movslq	-144(%rbp), %rax
	movq	%rax, %rcx
	imulq	$40, %rcx, %rcx
	pushq	%rcx
	movq	-128(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	popq	%rcx
	addq	%rcx, %rax
	addq	$8, %rax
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
	jne	.L475
	movslq	-144(%rbp), %rax
	movq	%rax, %rcx
	imulq	$40, %rcx, %rcx
	pushq	%rcx
	movq	-128(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	popq	%rcx
	addq	%rcx, %rax
	addq	$8, %rax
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
.L475:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L474:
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
	leaq	-144(%rbp), %rax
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
	movslq	-144(%rbp), %rax
	pushq	%rax
	movslq	-136(%rbp), %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setge	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L477
	jmp	.L456
.L477:
	leaq	-160(%rbp), %rax
	pushq	%rax
	movslq	-144(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
.L460:
	movslq	-160(%rbp), %rax
	movq	%rax, %rcx
	imulq	$40, %rcx, %rcx
	pushq	%rcx
	movq	-128(%rbp), %rax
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
	je	.L479
	movq	-24(%rbp), %rax
	addq	$12, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-24(%rbp), %rax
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
	je	.L482
	movq	-24(%rbp), %rax
	addq	$12, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rcx
	imulq	$24, %rcx, %rcx
	pushq	%rcx
	movq	-24(%rbp), %rax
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
.L482:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L481
	movq	-24(%rbp), %rax
	addq	$12, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rcx
	imulq	$24, %rcx, %rcx
	pushq	%rcx
	movq	-24(%rbp), %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	popq	%rcx
	addq	%rcx, %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	leaq	-176(%rbp), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	const_eval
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
	je	.L484
	movslq	-16(%rbp), %rax
	pushq	%rax
	movslq	-160(%rbp), %rax
	movq	%rax, %rcx
	imulq	$40, %rcx, %rcx
	pushq	%rcx
	movq	-128(%rbp), %rax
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
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movslq	-160(%rbp), %rax
	movq	%rax, %rcx
	imulq	$40, %rcx, %rcx
	pushq	%rcx
	movq	-128(%rbp), %rax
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
	pushq	%rax
	movq	-176(%rbp), %rax
	pushq	%rax
	movslq	-160(%rbp), %rax
	movq	%rax, %rcx
	imulq	$40, %rcx, %rcx
	pushq	%rcx
	movq	-128(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	popq	%rcx
	addq	%rcx, %rax
	addq	$32, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movslq	-160(%rbp), %rax
	movq	%rax, %rcx
	imulq	$40, %rcx, %rcx
	pushq	%rcx
	movq	-128(%rbp), %rax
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
	pushq	%rax
	movq	32(%rsp), %rdi
	movq	24(%rsp), %rsi
	movq	16(%rsp), %rdx
	movq	8(%rsp), %rcx
	movq	0(%rsp), %r8
	subq	$8, %rsp
	movl	$0, %eax
	call	gwrite_add_bit
	addq	$8, %rsp
	addq	$40, %rsp
.L484:
	movq	-24(%rbp), %rax
	addq	$12, %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
.L481:
	leaq	-144(%rbp), %rax
	pushq	%rax
	movslq	-160(%rbp), %rax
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
	jmp	.L455
.L479:
	movq	-152(%rbp), %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L486
	movq	-152(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, -184(%rbp)
	movq	-24(%rbp), %rax
	addq	$12, %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
	movslq	-160(%rbp), %rax
	movq	%rax, %rcx
	imulq	$40, %rcx, %rcx
	pushq	%rcx
	movq	-128(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	popq	%rcx
	addq	%rcx, %rax
	addq	$8, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movslq	-16(%rbp), %rax
	pushq	%rax
	movslq	-160(%rbp), %rax
	movq	%rax, %rcx
	imulq	$40, %rcx, %rcx
	pushq	%rcx
	movq	-128(%rbp), %rax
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
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-184(%rbp), %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	emit_ginit_from_value
	addq	$8, %rsp
	addq	$24, %rsp
	leaq	-144(%rbp), %rax
	pushq	%rax
	movslq	-160(%rbp), %rax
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
	jmp	.L455
.L486:
	movslq	-160(%rbp), %rax
	movq	%rax, %rcx
	imulq	$40, %rcx, %rcx
	pushq	%rcx
	movq	-128(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	popq	%rcx
	addq	%rcx, %rax
	addq	$8, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movslq	-16(%rbp), %rax
	pushq	%rax
	movslq	-160(%rbp), %rax
	movq	%rax, %rcx
	imulq	$40, %rcx, %rcx
	pushq	%rcx
	movq	-128(%rbp), %rax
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
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-24(%rbp), %rax
	pushq	%rax
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	pushq	%rax
	movq	24(%rsp), %rdi
	movq	16(%rsp), %rsi
	movq	8(%rsp), %rdx
	movq	0(%rsp), %rcx
	movl	$0, %eax
	call	emit_ginit_object
	addq	$32, %rsp
	leaq	-144(%rbp), %rax
	pushq	%rax
	movslq	-160(%rbp), %rax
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
	jmp	.L455
.L456:
	jmp	.Lepi_282
.L446:
	movq	-24(%rbp), %rax
	addq	$12, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-24(%rbp), %rax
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
	testq	%rax, %rax
	je	.L488
	jmp	.Lepi_282
.L488:
	movq	-8(%rbp), %rax
	pushq	%rax
	movslq	-16(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-24(%rbp), %rax
	addq	$12, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rcx
	imulq	$24, %rcx, %rcx
	pushq	%rcx
	movq	-24(%rbp), %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	popq	%rcx
	addq	%rcx, %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	emit_ginit_from_value
	addq	$8, %rsp
	addq	$24, %rsp
	movq	-24(%rbp), %rax
	addq	$12, %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
.Lepi_282:
	leave
	ret
	.size	emit_ginit_object, .-emit_ginit_object
	.text
	.type	emit_global_init, @function
emit_global_init:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$48, %rsp
	movq	%rdi, %rax
	movq	%rax, -8(%rbp)
	movq	%rsi, %rax
	movq	%rax, -16(%rbp)
	movq	%rdx, %rax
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
	je	.L490
	jmp	.Lepi_283
.L490:
	movq	-24(%rbp), %rax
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
	je	.L492
	movq	-8(%rbp), %rax
	pushq	%rax
	movslq	-16(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-24(%rbp), %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	emit_ginit_scalar
	addq	$8, %rsp
	addq	$24, %rsp
	jmp	.Lepi_283
.L492:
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
	movq	-8(%rbp), %rax
	pushq	%rax
	movslq	-16(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	leaq	-40(%rbp), %rax
	pushq	%rax
	movq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	pushq	%rax
	movq	24(%rsp), %rdi
	movq	16(%rsp), %rsi
	movq	8(%rsp), %rdx
	movq	0(%rsp), %rcx
	movl	$0, %eax
	call	emit_ginit_object
	addq	$32, %rsp
.Lepi_283:
	leave
	ret
	.size	emit_global_init, .-emit_global_init
	.text
	.type	emit_globals, @function
emit_globals:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$80, %rsp
	movq	%rdi, %rax
	movq	%rax, -8(%rbp)
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -16(%rbp)
	movslq	-16(%rbp), %rax
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -24(%rbp)
.L493:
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
	je	.L494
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
	movq	%rax, -32(%rbp)
	movq	-32(%rbp), %rax
	addq	$32, %rax
	movzbl	(%rax), %edx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L498
	movq	-32(%rbp), %rax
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
.L498:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L497
	jmp	.L495
.L497:
	movq	-32(%rbp), %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	ty_size
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -40(%rbp)
	movq	-32(%rbp), %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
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
	movq	-32(%rbp), %rax
	addq	$28, %rax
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
	je	.L500
	leaq	-48(%rbp), %rax
	pushq	%rax
	movq	-32(%rbp), %rax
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
.L500:
	movq	-32(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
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
	movq	%rax, -56(%rbp)
	movq	$0, %rax
	movq	%rax, -64(%rbp)
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, -72(%rbp)
	movq	-32(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L503
	movq	-32(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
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
.L503:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L502
	leaq	-64(%rbp), %rax
	pushq	%rax
	movq	-32(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	addq	$56, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
.L502:
	movq	-32(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L506
	movq	-32(%rbp), %rax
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
.L506:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L505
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
.L505:
	leaq	-72(%rbp), %rax
	pushq	%rax
	movq	-32(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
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
	jne	.L507
	movq	-32(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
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
	je	.L508
	movq	-64(%rbp), %rax
	pushq	%rax
	movq	$0, %rax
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
.L507:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, %rdx
	popq	%rax
	movb	%dl, (%rax)
	movq	%rdx, %rax
	movzbl	-72(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L509
	leaq	.LC29(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	.LC14(%rip), %rax
	pushq	%rax
	movslq	-48(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	emit
	addq	$16, %rsp
	movq	-32(%rbp), %rax
	addq	$33, %rax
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
	je	.L512
	leaq	.LC30(%rip), %rax
	pushq	%rax
	movq	-32(%rbp), %rax
	addq	$8, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	emit
	addq	$16, %rsp
.L512:
	leaq	.LC31(%rip), %rax
	pushq	%rax
	movq	-32(%rbp), %rax
	addq	$8, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	emit
	addq	$16, %rsp
	leaq	.LC19(%rip), %rax
	pushq	%rax
	movslq	-40(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	emit
	addq	$16, %rsp
	jmp	.L510
.L509:
	movzbl	-56(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L513
	leaq	.LC29(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	.LC14(%rip), %rax
	pushq	%rax
	movslq	-48(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	emit
	addq	$16, %rsp
	movq	-32(%rbp), %rax
	addq	$33, %rax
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
	je	.L516
	leaq	.LC30(%rip), %rax
	pushq	%rax
	movq	-32(%rbp), %rax
	addq	$8, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	emit
	addq	$16, %rsp
.L516:
	leaq	.LC31(%rip), %rax
	pushq	%rax
	movq	-32(%rbp), %rax
	addq	$8, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	emit
	addq	$16, %rsp
	movq	-32(%rbp), %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L519
	movq	-32(%rbp), %rax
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
	jne	.L521
	movq	-32(%rbp), %rax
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
.L521:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L520
	movq	-32(%rbp), %rax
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
.L520:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L519:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L518
	movq	-32(%rbp), %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-32(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	emit_global_init
	addq	$8, %rsp
	addq	$24, %rsp
	movslq	-40(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	gwrite_flush
	addq	$8, %rsp
	addq	$8, %rsp
	jmp	.L495
.L518:
	movq	-32(%rbp), %rax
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
	jne	.L524
	movq	-32(%rbp), %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	is_flt_ty
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, %rdx
	testq	%rdx, %rdx
	setne	%dl
	movzbq	%dl, %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L524:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L523
	movq	-32(%rbp), %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-32(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	emit_global_init
	addq	$8, %rsp
	addq	$24, %rsp
	movslq	-40(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	gwrite_flush
	addq	$8, %rsp
	addq	$8, %rsp
	jmp	.L495
.L523:
	movq	-32(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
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
	je	.L525
	leaq	.LC32(%rip), %rax
	pushq	%rax
	movq	-32(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	movl	$0, %eax
	call	str_get_id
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
	call	emit
	addq	$16, %rsp
	jmp	.L526
.L525:
	movq	-32(%rbp), %rax
	addq	$16, %rax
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
	testq	%rax, %rax
	je	.L527
	leaq	.LC33(%rip), %rax
	pushq	%rax
	movq	-32(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	movl	$0, %eax
	call	wstr_get_id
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
	call	emit
	addq	$16, %rsp
	jmp	.L528
.L527:
	movq	-32(%rbp), %rax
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
	je	.L529
	leaq	.LC34(%rip), %rax
	pushq	%rax
	movq	-32(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	addq	$56, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	emit
	addq	$16, %rsp
	jmp	.L530
.L529:
	movq	-32(%rbp), %rax
	addq	$16, %rax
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
	je	.L531
	leaq	.LC20(%rip), %rax
	pushq	%rax
	movq	-32(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	addq	$56, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	emit
	addq	$16, %rsp
	jmp	.L532
.L531:
	movq	-32(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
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
	je	.L533
	movq	-32(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	leaq	-80(%rbp), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	const_eval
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
	je	.L536
	movslq	-40(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movabsq	$1, %rdx
	cmpq	%rdx, %rax
	je	.L538
	movabsq	$2, %rdx
	cmpq	%rdx, %rax
	je	.L539
	movabsq	$4, %rdx
	cmpq	%rdx, %rax
	je	.L540
	jmp	.L541
.L538:
	leaq	.LC21(%rip), %rax
	pushq	%rax
	movq	-80(%rbp), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	emit
	addq	$16, %rsp
	jmp	.L537
.L539:
	leaq	.LC22(%rip), %rax
	pushq	%rax
	movq	-80(%rbp), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	emit
	addq	$16, %rsp
	jmp	.L537
.L540:
	leaq	.LC23(%rip), %rax
	pushq	%rax
	movq	-80(%rbp), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	emit
	addq	$16, %rsp
	jmp	.L537
.L541:
	leaq	.LC24(%rip), %rax
	pushq	%rax
	movq	-80(%rbp), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	emit
	addq	$16, %rsp
	jmp	.L537
.L537:
.L536:
	jmp	.L534
.L533:
	movq	-32(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	leaq	-64(%rbp), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	const_eval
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
	je	.L542
	movslq	-40(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movabsq	$1, %rdx
	cmpq	%rdx, %rax
	je	.L545
	movabsq	$2, %rdx
	cmpq	%rdx, %rax
	je	.L546
	movabsq	$4, %rdx
	cmpq	%rdx, %rax
	je	.L547
	jmp	.L548
.L545:
	leaq	.LC21(%rip), %rax
	pushq	%rax
	movq	-64(%rbp), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	emit
	addq	$16, %rsp
	jmp	.L544
.L546:
	leaq	.LC22(%rip), %rax
	pushq	%rax
	movq	-64(%rbp), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	emit
	addq	$16, %rsp
	jmp	.L544
.L547:
	leaq	.LC23(%rip), %rax
	pushq	%rax
	movq	-64(%rbp), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	emit
	addq	$16, %rsp
	jmp	.L544
.L548:
	leaq	.LC24(%rip), %rax
	pushq	%rax
	movq	-64(%rbp), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	emit
	addq	$16, %rsp
	jmp	.L544
.L544:
	jmp	.L543
.L542:
	leaq	.LC35(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
.L543:
.L534:
.L532:
.L530:
.L528:
.L526:
	jmp	.L514
.L513:
	leaq	.LC36(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	.LC14(%rip), %rax
	pushq	%rax
	movslq	-48(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	emit
	addq	$16, %rsp
	movq	-32(%rbp), %rax
	addq	$33, %rax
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
	je	.L550
	leaq	.LC30(%rip), %rax
	pushq	%rax
	movq	-32(%rbp), %rax
	addq	$8, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	emit
	addq	$16, %rsp
.L550:
	leaq	.LC31(%rip), %rax
	pushq	%rax
	movq	-32(%rbp), %rax
	addq	$8, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	emit
	addq	$16, %rsp
	leaq	.LC19(%rip), %rax
	pushq	%rax
	movslq	-40(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	emit
	addq	$16, %rsp
.L514:
.L510:
.L495:
	leaq	-24(%rbp), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
	jmp	.L493
.L494:
.Lepi_284:
	leave
	ret
	.size	emit_globals, .-emit_globals
	.text
	.type	var_of, @function
var_of:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$32, %rsp
	movq	%rdi, %rax
	movq	%rax, -8(%rbp)
	movq	%rsi, %rax
	movq	%rax, -16(%rbp)
	movslq	-16(%rbp), %rax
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
	je	.L552
	movslq	-16(%rbp), %rax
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
	movq	%rax, -24(%rbp)
	movq	-24(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L554
	movq	-24(%rbp), %rax
	jmp	.Lepi_285
.L554:
.L552:
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	sema_find_var
	addq	$8, %rsp
	addq	$8, %rsp
	jmp	.Lepi_285
.Lepi_285:
	leave
	ret
	.size	var_of, .-var_of
	.text
	.type	sym_of, @function
sym_of:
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
	testq	%rax, %rax
	je	.L557
	movq	-8(%rbp), %rax
	addq	$88, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L557:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L555
	movq	-8(%rbp), %rax
	addq	$88, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	jmp	.L556
.L555:
	movq	-16(%rbp), %rax
.L556:
	jmp	.Lepi_286
.Lepi_286:
	leave
	ret
	.size	sym_of, .-sym_of
	.text
	.type	gen_addr_slot, @function
gen_addr_slot:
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
	call	var_of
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
	jne	.L560
	movq	-24(%rbp), %rax
	addq	$40, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L560:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L558
	leaq	.LC37(%rip), %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	emit
	addq	$16, %rsp
	jmp	.L559
.L558:
	movq	-24(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L561
	leaq	.LC38(%rip), %rax
	pushq	%rax
	movq	-24(%rbp), %rax
	addq	$76, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	emit
	addq	$16, %rsp
	jmp	.L562
.L561:
	movq	-24(%rbp), %rax
	addq	$84, %rax
	movzbl	(%rax), %edx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L563
	leaq	.LC39(%rip), %rax
	pushq	%rax
	movq	-24(%rbp), %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	subq	$8, %rsp
	movl	$0, %eax
	call	sym_of
	addq	$8, %rsp
	addq	$16, %rsp
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	emit
	addq	$16, %rsp
	jmp	.L564
.L563:
	leaq	.LC40(%rip), %rax
	pushq	%rax
	movq	-24(%rbp), %rax
	addq	$76, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	emit
	addq	$16, %rsp
.L564:
.L562:
.L559:
.Lepi_287:
	leave
	ret
	.size	gen_addr_slot, .-gen_addr_slot
	.text
	.type	gen_addr_ident, @function
gen_addr_ident:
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
	call	gen_addr_slot
	addq	$16, %rsp
.Lepi_288:
	leave
	ret
	.size	gen_addr_ident, .-gen_addr_ident
	.text
	.type	normalize_bitint, @function
normalize_bitint:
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
	jne	.L568
	movq	-8(%rbp), %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$26, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L568:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L567
	movq	-8(%rbp), %rax
	addq	$36, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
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
.L567:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L566
	jmp	.Lepi_289
.L566:
	movq	$64, %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	addq	$36, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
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
	leaq	.LC41(%rip), %rax
	pushq	%rax
	movslq	-24(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-16(%rbp), %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$24, %rsp
	movq	-8(%rbp), %rax
	addq	$8, %rax
	movzbl	(%rax), %edx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L569
	leaq	.LC42(%rip), %rax
	jmp	.L570
.L569:
	leaq	.LC43(%rip), %rax
.L570:
	pushq	%rax
	movslq	-24(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-16(%rbp), %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$24, %rsp
.Lepi_289:
	leave
	ret
	.size	normalize_bitint, .-normalize_bitint
	.text
	.type	gen_val_ident, @function
gen_val_ident:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$48, %rsp
	movq	%rdi, %rax
	movq	%rax, -8(%rbp)
	movq	-8(%rbp), %rax
	addq	$56, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, -16(%rbp)
	movq	-16(%rbp), %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	addq	$48, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	var_of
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
	je	.L572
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
	je	.L574
	movq	-16(%rbp), %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	addq	$48, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	gen_addr_slot
	addq	$16, %rsp
	jmp	.Lepi_290
.L574:
	leaq	.LC44(%rip), %rax
	pushq	%rax
	movq	-16(%rbp), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	emit
	addq	$16, %rsp
	jmp	.Lepi_290
.L572:
	movq	-24(%rbp), %rax
	addq	$8, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, -32(%rbp)
	movq	-24(%rbp), %rax
	addq	$40, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L577
	movq	-32(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L578
	movq	-32(%rbp), %rax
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
	jne	.L580
	movq	-32(%rbp), %rax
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
.L580:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L579
	movq	-32(%rbp), %rax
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
.L579:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L578:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L577:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L576
	movq	-16(%rbp), %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	addq	$48, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	gen_addr_slot
	addq	$16, %rsp
	jmp	.Lepi_290
.L576:
	movq	-32(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	ty_is_signed
	addq	$8, %rsp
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
	movq	-24(%rbp), %rax
	addq	$84, %rax
	movzbl	(%rax), %edx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L581
	movq	-24(%rbp), %rax
	pushq	%rax
	movq	-16(%rbp), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	sym_of
	addq	$16, %rsp
	movq	%rax, -48(%rbp)
	movq	-32(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	ty_size
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movabsq	$1, %rdx
	cmpq	%rdx, %rax
	je	.L584
	movabsq	$2, %rdx
	cmpq	%rdx, %rax
	je	.L585
	movabsq	$4, %rdx
	cmpq	%rdx, %rax
	je	.L586
	jmp	.L587
.L584:
	movzbl	-40(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L588
	leaq	.LC45(%rip), %rax
	jmp	.L589
.L588:
	leaq	.LC46(%rip), %rax
.L589:
	pushq	%rax
	movq	-48(%rbp), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	emit
	addq	$16, %rsp
	jmp	.L583
.L585:
	movzbl	-40(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L590
	leaq	.LC47(%rip), %rax
	jmp	.L591
.L590:
	leaq	.LC48(%rip), %rax
.L591:
	pushq	%rax
	movq	-48(%rbp), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	emit
	addq	$16, %rsp
	jmp	.L583
.L586:
	movzbl	-40(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L592
	leaq	.LC49(%rip), %rax
	jmp	.L593
.L592:
	leaq	.LC50(%rip), %rax
.L593:
	pushq	%rax
	movq	-48(%rbp), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	emit
	addq	$16, %rsp
	jmp	.L583
.L587:
	leaq	.LC51(%rip), %rax
	pushq	%rax
	movq	-48(%rbp), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	emit
	addq	$16, %rsp
	jmp	.L583
.L583:
	jmp	.L582
.L581:
	movq	-32(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	ty_size
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movabsq	$1, %rdx
	cmpq	%rdx, %rax
	je	.L595
	movabsq	$2, %rdx
	cmpq	%rdx, %rax
	je	.L596
	movabsq	$4, %rdx
	cmpq	%rdx, %rax
	je	.L597
	jmp	.L598
.L595:
	movzbl	-40(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L599
	leaq	.LC52(%rip), %rax
	jmp	.L600
.L599:
	leaq	.LC53(%rip), %rax
.L600:
	pushq	%rax
	movq	-24(%rbp), %rax
	addq	$76, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	emit
	addq	$16, %rsp
	jmp	.L594
.L596:
	movzbl	-40(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L601
	leaq	.LC54(%rip), %rax
	jmp	.L602
.L601:
	leaq	.LC55(%rip), %rax
.L602:
	pushq	%rax
	movq	-24(%rbp), %rax
	addq	$76, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	emit
	addq	$16, %rsp
	jmp	.L594
.L597:
	movzbl	-40(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L603
	leaq	.LC56(%rip), %rax
	jmp	.L604
.L603:
	leaq	.LC57(%rip), %rax
.L604:
	pushq	%rax
	movq	-24(%rbp), %rax
	addq	$76, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	emit
	addq	$16, %rsp
	jmp	.L594
.L598:
	leaq	.LC38(%rip), %rax
	pushq	%rax
	movq	-24(%rbp), %rax
	addq	$76, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	emit
	addq	$16, %rsp
	jmp	.L594
.L594:
.L582:
	movq	-32(%rbp), %rax
	pushq	%rax
	leaq	.LC58(%rip), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	normalize_bitint
	addq	$16, %rsp
.Lepi_290:
	leave
	ret
	.size	gen_val_ident, .-gen_val_ident
	.text
	.type	has_evaluated_array_bound, @function
has_evaluated_array_bound:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$16, %rsp
	movq	%rdi, %rax
	movq	%rax, -8(%rbp)
.L605:
	movq	-8(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L608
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
.L608:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L606
	movq	-8(%rbp), %rax
	addq	$304, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L611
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
.L611:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L610
	movq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_299
.L610:
.L607:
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
	jmp	.L605
.L606:
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_299
.Lepi_299:
	leave
	ret
	.size	has_evaluated_array_bound, .-has_evaluated_array_bound
	.text
	.type	gen_array_size, @function
gen_array_size:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$48, %rsp
	movq	%rdi, %rax
	movq	%rax, -8(%rbp)
	movq	%rsi, %rax
	movq	%rax, -16(%rbp)
	movq	-8(%rbp), %rax
	movq	%rax, -24(%rbp)
	movq	$1, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -32(%rbp)
.L612:
	movq	-8(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L615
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
.L615:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L613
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
	testq	%rax, %rax
	jne	.L618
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
	xorq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L618:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L617
	leaq	-32(%rbp), %rax
	pushq	%rax
	movslq	(%rax), %rdx
	pushq	%rdx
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
	popq	%rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%rdx, %rax
.L617:
.L614:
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
	jmp	.L612
.L613:
	leaq	.LC59(%rip), %rax
	pushq	%rax
	movslq	-32(%rbp), %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	ty_size
	addq	$8, %rsp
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
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-16(%rbp), %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$24, %rsp
.L619:
	movq	-24(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L622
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
.L622:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L620
	movq	-24(%rbp), %rax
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
	jne	.L625
	movq	-24(%rbp), %rax
	addq	$304, %rax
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
.L625:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L624
	jmp	.L621
.L624:
	movq	-24(%rbp), %rax
	addq	$304, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	addq	$32, %rax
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
	movq	%rax, -40(%rbp)
	leaq	.LC60(%rip), %rax
	pushq	%rax
	movq	-40(%rbp), %rax
	addq	$76, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-16(%rbp), %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$24, %rsp
.L621:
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
	jmp	.L619
.L620:
.Lepi_300:
	leave
	ret
	.size	gen_array_size, .-gen_array_size
	.text
	.type	gen_array_bounds, @function
gen_array_bounds:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$32, %rsp
	movq	%rdi, %rax
	movq	%rax, -8(%rbp)
	movq	%rsi, %rax
	movq	%rax, -16(%rbp)
.L626:
	movq	-8(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L630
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
.L630:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L629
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
	jne	.L631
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
.L631:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L629:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L627
	movq	-8(%rbp), %rax
	addq	$304, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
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
	jne	.L635
	movq	-24(%rbp), %rax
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
.L635:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L634
	movq	-24(%rbp), %rax
	addq	$40, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-16(%rbp), %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L634:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L633
	jmp	.L628
.L633:
	movq	-24(%rbp), %rax
	addq	$32, %rax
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
	movq	%rax, -32(%rbp)
	movq	-24(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	gen_expr_int
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	.LC61(%rip), %rax
	pushq	%rax
	movq	-32(%rbp), %rax
	addq	$76, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	emit
	addq	$16, %rsp
.L628:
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
	jmp	.L626
.L627:
.Lepi_301:
	leave
	ret
	.size	gen_array_bounds, .-gen_array_bounds
	.text
	.type	gen_addr, @function
gen_addr:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$96, %rsp
	movq	%rdi, %rax
	movq	%rax, -8(%rbp)
	movq	-8(%rbp), %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movabsq	$4, %rdx
	cmpq	%rdx, %rax
	je	.L637
	movabsq	$3, %rdx
	cmpq	%rdx, %rax
	je	.L638
	movabsq	$25, %rdx
	cmpq	%rdx, %rax
	je	.L639
	movabsq	$10, %rdx
	cmpq	%rdx, %rax
	je	.L640
	movabsq	$11, %rdx
	cmpq	%rdx, %rax
	je	.L641
	movabsq	$7, %rdx
	cmpq	%rdx, %rax
	je	.L642
	movabsq	$18, %rdx
	cmpq	%rdx, %rax
	je	.L643
	jmp	.L644
.L637:
	movq	-8(%rbp), %rax
	addq	$56, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	addq	$48, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	gen_addr_slot
	addq	$16, %rsp
	jmp	.Lepi_302
.L638:
.L639:
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	gen_expr_int
	addq	$8, %rsp
	addq	$8, %rsp
	jmp	.Lepi_302
.L640:
	movq	-8(%rbp), %rax
	addq	$56, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L645
	movq	-8(%rbp), %rax
	addq	$56, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	jmp	.L646
.L645:
	movq	$0, %rax
.L646:
	movq	%rax, -16(%rbp)
	movq	-16(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L647
	movq	-16(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	ty_size
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	jmp	.L648
.L647:
	movq	$1, %rax
.L648:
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
	setle	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L650
	leaq	-24(%rbp), %rax
	pushq	%rax
	movq	$1, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
.L650:
	movq	-8(%rbp), %rax
	addq	$56, %rax
	addq	$8, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	gen_expr_int
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	.LC62(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	movq	-16(%rbp), %rax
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
	je	.L651
	movq	-16(%rbp), %rax
	pushq	%rax
	leaq	.LC2(%rip), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	gen_array_size
	addq	$16, %rsp
	leaq	.LC63(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	jmp	.L652
.L651:
	movslq	-24(%rbp), %rax
	pushq	%rax
	movq	$1, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setg	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L654
	leaq	.LC64(%rip), %rax
	pushq	%rax
	movslq	-24(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	emit
	addq	$16, %rsp
.L654:
.L652:
	leaq	.LC3(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	sp_push_reg
	addq	$8, %rsp
	addq	$8, %rsp
	movq	-8(%rbp), %rax
	addq	$56, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	gen_expr_int
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	.LC3(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	sp_pop_reg
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	.LC65(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	jmp	.Lepi_302
.L641:
	movq	-8(%rbp), %rax
	addq	$56, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, -32(%rbp)
	movq	-32(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L657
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
.L657:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L655
	movq	-8(%rbp), %rax
	addq	$56, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	gen_expr_int
	addq	$8, %rsp
	addq	$8, %rsp
	jmp	.L656
.L655:
	movq	-8(%rbp), %rax
	addq	$56, %rax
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
	je	.L660
	movq	-8(%rbp), %rax
	addq	$56, %rax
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
.L660:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L658
	movq	-8(%rbp), %rax
	addq	$56, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	addq	$56, %rax
	addq	$8, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	gen_expr_int
	addq	$8, %rsp
	addq	$8, %rsp
	jmp	.L659
.L658:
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
	je	.L661
	movq	-8(%rbp), %rax
	addq	$56, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	addq	$56, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	addq	$56, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	addq	$48, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	gen_addr_slot
	addq	$16, %rsp
	jmp	.L662
.L661:
	movq	-32(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L665
	movq	-32(%rbp), %rax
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
	jne	.L666
	movq	-32(%rbp), %rax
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
.L666:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L665:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L663
	movq	-8(%rbp), %rax
	addq	$56, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	gen_expr_int
	addq	$8, %rsp
	addq	$8, %rsp
	jmp	.L664
.L663:
	movq	-8(%rbp), %rax
	addq	$56, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	gen_addr
	addq	$8, %rsp
	addq	$8, %rsp
.L664:
.L662:
.L659:
.L656:
	movq	-8(%rbp), %rax
	addq	$56, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, -40(%rbp)
	movq	-40(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L669
	movq	-40(%rbp), %rax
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
.L669:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L668
	leaq	-40(%rbp), %rax
	pushq	%rax
	movq	-40(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
.L668:
	movq	-40(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L672
	movq	-40(%rbp), %rax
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
	jne	.L673
	movq	-40(%rbp), %rax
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
.L673:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L672:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L671
	movq	-40(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	struct_id_of
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -48(%rbp)
	movslq	-48(%rbp), %rax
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
	je	.L676
	movslq	-48(%rbp), %rax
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
.L676:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L675
	movslq	-48(%rbp), %rax
	movq	%rax, %rcx
	imulq	$64, %rcx, %rcx
	pushq	%rcx
	leaq	g_program(%rip), %rax
	addq	$48, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	popq	%rcx
	addq	%rcx, %rax
	movq	%rax, -56(%rbp)
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -64(%rbp)
.L677:
	movslq	-64(%rbp), %rax
	pushq	%rax
	movq	-56(%rbp), %rax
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
	je	.L678
	movslq	-64(%rbp), %rax
	movq	%rax, %rcx
	imulq	$40, %rcx, %rcx
	pushq	%rcx
	movq	-56(%rbp), %rax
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
	testq	%rax, %rax
	je	.L681
	movslq	-64(%rbp), %rax
	movq	%rax, %rcx
	imulq	$40, %rcx, %rcx
	pushq	%rcx
	movq	-56(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	popq	%rcx
	addq	%rcx, %rax
	addq	$16, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L683
	leaq	.LC66(%rip), %rax
	pushq	%rax
	movslq	-64(%rbp), %rax
	movq	%rax, %rcx
	imulq	$40, %rcx, %rcx
	pushq	%rcx
	movq	-56(%rbp), %rax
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
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	emit
	addq	$16, %rsp
.L683:
	jmp	.Lepi_302
.L681:
	movslq	-64(%rbp), %rax
	movq	%rax, %rcx
	imulq	$40, %rcx, %rcx
	pushq	%rcx
	movq	-56(%rbp), %rax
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
	je	.L686
	movq	$0, %rax
	movq	%rax, %rcx
	pushq	%rcx
	movslq	-64(%rbp), %rax
	movq	%rax, %rcx
	imulq	$40, %rcx, %rcx
	pushq	%rcx
	movq	-56(%rbp), %rax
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
.L686:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L685
	movslq	-64(%rbp), %rax
	movq	%rax, %rcx
	imulq	$40, %rcx, %rcx
	pushq	%rcx
	movq	-56(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	popq	%rcx
	addq	%rcx, %rax
	addq	$8, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, -72(%rbp)
	movq	-72(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L689
	movq	-72(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	struct_id_of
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
	setge	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L689:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L688
	movq	-72(%rbp), %rax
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
	movq	%rax, -80(%rbp)
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -88(%rbp)
.L690:
	movslq	-88(%rbp), %rax
	pushq	%rax
	movq	-80(%rbp), %rax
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
	je	.L691
	movslq	-88(%rbp), %rax
	movq	%rax, %rcx
	imulq	$40, %rcx, %rcx
	pushq	%rcx
	movq	-80(%rbp), %rax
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
	testq	%rax, %rax
	je	.L694
	movslq	-64(%rbp), %rax
	movq	%rax, %rcx
	imulq	$40, %rcx, %rcx
	pushq	%rcx
	movq	-56(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	popq	%rcx
	addq	%rcx, %rax
	addq	$16, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movslq	-88(%rbp), %rax
	movq	%rax, %rcx
	imulq	$40, %rcx, %rcx
	pushq	%rcx
	movq	-80(%rbp), %rax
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
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -96(%rbp)
	movslq	-96(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L696
	leaq	.LC66(%rip), %rax
	pushq	%rax
	movslq	-96(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	emit
	addq	$16, %rsp
.L696:
	jmp	.Lepi_302
.L694:
.L692:
	leaq	-88(%rbp), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
	jmp	.L690
.L691:
.L688:
.L685:
.L679:
	leaq	-64(%rbp), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
	jmp	.L677
.L678:
.L675:
.L671:
	jmp	.Lepi_302
.L642:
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
	testq	%rax, %rax
	je	.L698
	movq	-8(%rbp), %rax
	addq	$56, %rax
	addq	$8, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	gen_expr_int
	addq	$8, %rsp
	addq	$8, %rsp
	jmp	.Lepi_302
.L698:
	movq	-8(%rbp), %rax
	addq	$56, %rax
	movslq	(%rax), %rdx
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
	je	.L700
	movq	-8(%rbp), %rax
	addq	$56, %rax
	addq	$8, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	gen_addr
	addq	$8, %rsp
	addq	$8, %rsp
	jmp	.Lepi_302
.L700:
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	gen_expr_int
	addq	$8, %rsp
	addq	$8, %rsp
	jmp	.Lepi_302
.L643:
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	gen_expr_int
	addq	$8, %rsp
	addq	$8, %rsp
	jmp	.Lepi_302
.L644:
	movq	-8(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L703
	movq	-8(%rbp), %rax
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
	jne	.L704
	movq	-8(%rbp), %rax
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
.L704:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L703:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L702
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	gen_expr_int
	addq	$8, %rsp
	addq	$8, %rsp
	jmp	.Lepi_302
.L702:
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	gen_expr_int
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	.LC6(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	.LC67(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	jmp	.Lepi_302
.L636:
.Lepi_302:
	leave
	ret
	.size	gen_addr, .-gen_addr
	.text
	.type	gen_load_half_rax, @function
gen_load_half_rax:
	pushq	%rbp
	movq	%rsp, %rbp
	leaq	.LC68(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	.LC69(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	.LC70(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	.LC71(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
.Lepi_303:
	leave
	ret
	.size	gen_load_half_rax, .-gen_load_half_rax
	.text
	.type	gen_store_half_rax, @function
gen_store_half_rax:
	pushq	%rbp
	movq	%rsp, %rbp
	leaq	.LC72(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	.LC73(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	.LC74(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	.LC75(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	.LC76(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	.LC77(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
.Lepi_304:
	leave
	ret
	.size	gen_store_half_rax, .-gen_store_half_rax
	.text
	.type	load_val_from_rax, @function
load_val_from_rax:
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
	call	ty_size
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -16(%rbp)
	movq	-8(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L707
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
.L707:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L706
	movl	$0, %eax
	call	gen_load_half_rax
	addq	$0, %rsp
	jmp	.Lepi_305
.L706:
	movq	-8(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L710
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	is_flt_ty
	addq	$8, %rsp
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
	je	.L709
	movslq	-16(%rbp), %rax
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
	je	.L711
	leaq	.LC78(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	jmp	.L712
.L711:
	leaq	.LC79(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
.L712:
	jmp	.Lepi_305
.L709:
	movslq	-16(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movabsq	$1, %rdx
	cmpq	%rdx, %rax
	je	.L714
	movabsq	$2, %rdx
	cmpq	%rdx, %rax
	je	.L715
	movabsq	$4, %rdx
	cmpq	%rdx, %rax
	je	.L716
	jmp	.L717
.L714:
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	ty_is_signed
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, %rdx
	testq	%rdx, %rdx
	setne	%dl
	movzbq	%dl, %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L718
	leaq	.LC80(%rip), %rax
	jmp	.L719
.L718:
	leaq	.LC81(%rip), %rax
.L719:
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	jmp	.L713
.L715:
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	ty_is_signed
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, %rdx
	testq	%rdx, %rdx
	setne	%dl
	movzbq	%dl, %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L720
	leaq	.LC82(%rip), %rax
	jmp	.L721
.L720:
	leaq	.LC68(%rip), %rax
.L721:
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	jmp	.L713
.L716:
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	ty_is_signed
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, %rdx
	testq	%rdx, %rdx
	setne	%dl
	movzbq	%dl, %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L722
	leaq	.LC83(%rip), %rax
	jmp	.L723
.L722:
	leaq	.LC84(%rip), %rax
.L723:
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	jmp	.L713
.L717:
	leaq	.LC85(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	jmp	.L713
.L713:
	movq	-8(%rbp), %rax
	pushq	%rax
	leaq	.LC2(%rip), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	normalize_bitint
	addq	$16, %rsp
.Lepi_305:
	leave
	ret
	.size	load_val_from_rax, .-load_val_from_rax
	.text
	.type	gen_atomic_exchange_from_rcx, @function
gen_atomic_exchange_from_rcx:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$16, %rsp
	movq	%rdi, %rax
	movq	%rax, -8(%rbp)
	movslq	-8(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movabsq	$1, %rdx
	cmpq	%rdx, %rax
	je	.L725
	movabsq	$2, %rdx
	cmpq	%rdx, %rax
	je	.L726
	movabsq	$4, %rdx
	cmpq	%rdx, %rax
	je	.L727
	jmp	.L728
.L725:
	leaq	-16(%rbp), %rax
	pushq	%rax
	leaq	.LC86(%rip), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	jmp	.L724
.L726:
	leaq	-16(%rbp), %rax
	pushq	%rax
	leaq	.LC87(%rip), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	jmp	.L724
.L727:
	leaq	-16(%rbp), %rax
	pushq	%rax
	leaq	.LC88(%rip), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	jmp	.L724
.L728:
	leaq	-16(%rbp), %rax
	pushq	%rax
	leaq	.LC3(%rip), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	jmp	.L724
.L724:
	leaq	.LC89(%rip), %rax
	pushq	%rax
	movq	-16(%rbp), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	emit
	addq	$16, %rsp
.Lepi_306:
	leave
	ret
	.size	gen_atomic_exchange_from_rcx, .-gen_atomic_exchange_from_rcx
	.text
	.type	store_val_to_rax_addr, @function
store_val_to_rax_addr:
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
	call	ty_size
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -24(%rbp)
	movq	-8(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L731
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
.L731:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L730
	movl	$0, %eax
	call	gen_store_half_rax
	addq	$0, %rsp
	jmp	.Lepi_307
.L730:
	movq	-8(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L734
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	is_flt_ty
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, %rdx
	testq	%rdx, %rdx
	setne	%dl
	movzbq	%dl, %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L734:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L733
	movslq	-24(%rbp), %rax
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
	je	.L735
	leaq	.LC72(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	movq	-8(%rbp), %rax
	addq	$9, %rax
	movzbl	(%rax), %edx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L737
	leaq	.LC90(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	movq	$4, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	gen_atomic_exchange_from_rcx
	addq	$8, %rsp
	addq	$8, %rsp
	jmp	.L738
.L737:
	leaq	.LC91(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
.L738:
	leaq	.LC92(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	jmp	.L736
.L735:
	movq	-8(%rbp), %rax
	addq	$9, %rax
	movzbl	(%rax), %edx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L739
	leaq	.LC93(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	movq	$8, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	gen_atomic_exchange_from_rcx
	addq	$8, %rsp
	addq	$8, %rsp
	jmp	.L740
.L739:
	leaq	.LC94(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
.L740:
.L736:
	jmp	.Lepi_307
.L733:
	movq	-8(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L743
	movq	-8(%rbp), %rax
	addq	$9, %rax
	movzbl	(%rax), %edx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L743:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L742
	leaq	.LC95(%rip), %rax
	pushq	%rax
	movq	-16(%rbp), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	emit
	addq	$16, %rsp
	movslq	-24(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	gen_atomic_exchange_from_rcx
	addq	$8, %rsp
	addq	$8, %rsp
	jmp	.Lepi_307
.L742:
	movq	-16(%rbp), %rax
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
	je	.L745
	movslq	-24(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movabsq	$1, %rdx
	cmpq	%rdx, %rax
	je	.L747
	movabsq	$2, %rdx
	cmpq	%rdx, %rax
	je	.L748
	movabsq	$4, %rdx
	cmpq	%rdx, %rax
	je	.L749
	jmp	.L750
.L747:
	leaq	.LC96(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	jmp	.L746
.L748:
	leaq	.LC76(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	jmp	.L746
.L749:
	leaq	.LC97(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	jmp	.L746
.L750:
	leaq	.LC98(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	jmp	.L746
.L746:
	jmp	.Lepi_307
.L745:
	leaq	.LC99(%rip), %rax
	pushq	%rax
	movq	-16(%rbp), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	emit
	addq	$16, %rsp
.Lepi_307:
	leave
	ret
	.size	store_val_to_rax_addr, .-store_val_to_rax_addr
	.text
	.type	convert_integer_rdx, @function
convert_integer_rdx:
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
	call	is_int_ty
	addq	$8, %rsp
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
	jne	.L753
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
.L753:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L752
	jmp	.Lepi_308
.L752:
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
	je	.L755
	movq	-8(%rbp), %rax
	pushq	%rax
	leaq	.LC2(%rip), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	normalize_bitint
	addq	$16, %rsp
	jmp	.Lepi_308
.L755:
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
	je	.L757
	leaq	.LC100(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	.LC101(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	.LC102(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	jmp	.Lepi_308
.L757:
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	ty_size
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movabsq	$1, %rdx
	cmpq	%rdx, %rax
	je	.L759
	movabsq	$2, %rdx
	cmpq	%rdx, %rax
	je	.L760
	movabsq	$4, %rdx
	cmpq	%rdx, %rax
	je	.L761
	jmp	.L762
.L759:
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	ty_is_signed
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, %rdx
	testq	%rdx, %rdx
	setne	%dl
	movzbq	%dl, %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L763
	leaq	.LC103(%rip), %rax
	jmp	.L764
.L763:
	leaq	.LC102(%rip), %rax
.L764:
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	jmp	.L758
.L760:
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	ty_is_signed
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, %rdx
	testq	%rdx, %rdx
	setne	%dl
	movzbq	%dl, %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L765
	leaq	.LC104(%rip), %rax
	jmp	.L766
.L765:
	leaq	.LC105(%rip), %rax
.L766:
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	jmp	.L758
.L761:
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	ty_is_signed
	addq	$8, %rsp
	addq	$8, %rsp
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
	leaq	.LC106(%rip), %rax
	jmp	.L768
.L767:
	leaq	.LC107(%rip), %rax
.L768:
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	jmp	.L758
.L762:
	jmp	.L758
.L758:
.Lepi_308:
	leave
	ret
	.size	convert_integer_rdx, .-convert_integer_rdx
	.text
	.type	convert_integer_rax, @function
convert_integer_rax:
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
	xorq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L771
	movq	-8(%rbp), %rax
	addq	$4, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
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
	je	.L772
	movq	-8(%rbp), %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$26, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L772:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L771:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L770
	jmp	.Lepi_309
.L770:
	leaq	.LC108(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	convert_integer_rdx
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	.LC109(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
.Lepi_309:
	leave
	ret
	.size	convert_integer_rax, .-convert_integer_rax
	.text
	.type	setcc_for, @function
setcc_for:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$16, %rsp
	movq	%rdi, %rax
	movq	%rax, -8(%rbp)
	movq	%rsi, %rax
	movq	%rax, -16(%rbp)
	movslq	-8(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movabsq	$22, %rdx
	cmpq	%rdx, %rax
	je	.L774
	movabsq	$23, %rdx
	cmpq	%rdx, %rax
	je	.L775
	movabsq	$18, %rdx
	cmpq	%rdx, %rax
	je	.L776
	movabsq	$19, %rdx
	cmpq	%rdx, %rax
	je	.L777
	movabsq	$20, %rdx
	cmpq	%rdx, %rax
	je	.L778
	movabsq	$21, %rdx
	cmpq	%rdx, %rax
	je	.L779
	jmp	.L780
.L774:
	leaq	.LC110(%rip), %rax
	jmp	.Lepi_310
.L775:
	leaq	.LC111(%rip), %rax
	jmp	.Lepi_310
.L776:
	movzbl	-16(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L781
	leaq	.LC112(%rip), %rax
	jmp	.L782
.L781:
	leaq	.LC113(%rip), %rax
.L782:
	jmp	.Lepi_310
.L777:
	movzbl	-16(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L783
	leaq	.LC114(%rip), %rax
	jmp	.L784
.L783:
	leaq	.LC115(%rip), %rax
.L784:
	jmp	.Lepi_310
.L778:
	movzbl	-16(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L785
	leaq	.LC116(%rip), %rax
	jmp	.L786
.L785:
	leaq	.LC117(%rip), %rax
.L786:
	jmp	.Lepi_310
.L779:
	movzbl	-16(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L787
	leaq	.LC118(%rip), %rax
	jmp	.L788
.L787:
	leaq	.LC119(%rip), %rax
.L788:
	jmp	.Lepi_310
.L780:
	leaq	.LC110(%rip), %rax
	jmp	.Lepi_310
.L773:
.Lepi_310:
	leave
	ret
	.size	setcc_for, .-setcc_for
	.text
	.type	gen_cmp, @function
gen_cmp:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$16, %rsp
	movq	%rdi, %rax
	movq	%rax, -8(%rbp)
	movq	%rsi, %rax
	movq	%rax, -16(%rbp)
	leaq	.LC120(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	.LC121(%rip), %rax
	pushq	%rax
	movslq	-8(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movzbl	-16(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	subq	$8, %rsp
	movl	$0, %eax
	call	setcc_for
	addq	$8, %rsp
	addq	$16, %rsp
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	emit
	addq	$16, %rsp
	leaq	.LC122(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
.Lepi_311:
	leave
	ret
	.size	gen_cmp, .-gen_cmp
	.text
	.type	arith_bin_op, @function
arith_bin_op:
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
	je	.L789
	movq	-16(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	ty_is_signed
	addq	$8, %rsp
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
.L789:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, -24(%rbp)
	movslq	-8(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movabsq	$11, %rdx
	cmpq	%rdx, %rax
	je	.L791
	movabsq	$12, %rdx
	cmpq	%rdx, %rax
	je	.L792
	movabsq	$13, %rdx
	cmpq	%rdx, %rax
	je	.L793
	movabsq	$14, %rdx
	cmpq	%rdx, %rax
	je	.L794
	movabsq	$15, %rdx
	cmpq	%rdx, %rax
	je	.L795
	movabsq	$16, %rdx
	cmpq	%rdx, %rax
	je	.L796
	movabsq	$17, %rdx
	cmpq	%rdx, %rax
	je	.L797
	movabsq	$24, %rdx
	cmpq	%rdx, %rax
	je	.L798
	movabsq	$25, %rdx
	cmpq	%rdx, %rax
	je	.L799
	movabsq	$26, %rdx
	cmpq	%rdx, %rax
	je	.L800
	jmp	.L801
.L791:
	leaq	.LC65(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	jmp	.L790
.L792:
	leaq	.LC123(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	jmp	.L790
.L793:
	leaq	.LC124(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	jmp	.L790
.L794:
	movzbl	-24(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L802
	leaq	.LC125(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	.LC126(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	jmp	.L803
.L802:
	leaq	.LC127(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	.LC128(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
.L803:
	jmp	.L790
.L795:
	movzbl	-24(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L804
	leaq	.LC125(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	.LC126(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	jmp	.L805
.L804:
	leaq	.LC127(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	.LC128(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
.L805:
	leaq	.LC109(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	jmp	.L790
.L796:
	leaq	.LC129(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	jmp	.L790
.L797:
	movzbl	-24(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L806
	leaq	.LC130(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	jmp	.L807
.L806:
	leaq	.LC131(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
.L807:
	jmp	.L790
.L798:
	leaq	.LC132(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	jmp	.L790
.L799:
	leaq	.LC133(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	jmp	.L790
.L800:
	leaq	.LC134(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	jmp	.L790
.L801:
	leaq	.LC135(%rip), %rax
	pushq	%rax
	movslq	-8(%rbp), %rax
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
	call	emit
	addq	$16, %rsp
	jmp	.L790
.L790:
.Lepi_312:
	leave
	ret
	.size	arith_bin_op, .-arith_bin_op
	.text
	.type	gen_integer_arithmetic, @function
gen_integer_arithmetic:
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
	addq	$24, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, -32(%rbp)
	movq	-32(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L809
	movq	-32(%rbp), %rax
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
	je	.L811
	leaq	.LC136(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	movslq	-16(%rbp), %rax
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
	je	.L814
	movslq	-16(%rbp), %rax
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
.L814:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L813
	leaq	.LC137(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
.L813:
.L811:
	movq	-32(%rbp), %rax
	pushq	%rax
	leaq	.LC58(%rip), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	normalize_bitint
	addq	$16, %rsp
	movslq	-16(%rbp), %rax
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
	je	.L817
	movslq	-16(%rbp), %rax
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
.L817:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L816
	movq	-32(%rbp), %rax
	pushq	%rax
	leaq	.LC3(%rip), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	normalize_bitint
	addq	$16, %rsp
.L816:
.L809:
	movslq	-16(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-32(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L818
	movq	-32(%rbp), %rax
	jmp	.L819
.L818:
	movq	-24(%rbp), %rax
.L819:
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	arith_bin_op
	addq	$16, %rsp
	movq	-24(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	convert_integer_rax
	addq	$8, %rsp
	addq	$8, %rsp
.Lepi_313:
	leave
	ret
	.size	gen_integer_arithmetic, .-gen_integer_arithmetic
	.text
	.type	gen_call, @function
gen_call:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$3296, %rsp
	movq	%rdi, %rax
	movq	%rax, -8(%rbp)
	movq	-8(%rbp), %rax
	addq	$56, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, -16(%rbp)
	movq	-8(%rbp), %rax
	addq	$56, %rax
	addq	$16, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -24(%rbp)
	movq	-16(%rbp), %rax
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
	je	.L822
	movq	-16(%rbp), %rax
	addq	$56, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	leaq	.LC138(%rip), %rax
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
.L822:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L821
	leaq	.LC139(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	jmp	.Lepi_316
.L821:
	movq	-16(%rbp), %rax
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
	je	.L826
	movq	-16(%rbp), %rax
	addq	$56, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	leaq	.LC140(%rip), %rax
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
.L826:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L825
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
.L825:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L824
	movq	$0, %rax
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
	call	gen_expr_int
	addq	$8, %rsp
	addq	$8, %rsp
	movl	$0, %eax
	call	sp_push_rax
	addq	$0, %rsp
	movq	$1, %rax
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
	call	gen_expr_int
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	.LC1(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	sp_pop_reg
	addq	$8, %rsp
	addq	$8, %rsp
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -32(%rbp)
.L827:
	movslq	-32(%rbp), %rax
	pushq	%rax
	movq	$24, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setl	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L828
	leaq	.LC141(%rip), %rax
	pushq	%rax
	movslq	-32(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	emit
	addq	$16, %rsp
	leaq	.LC142(%rip), %rax
	pushq	%rax
	movslq	-32(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	emit
	addq	$16, %rsp
.L829:
	leaq	-32(%rbp), %rax
	pushq	%rax
	movslq	(%rax), %rdx
	pushq	%rdx
	movq	$8, %rax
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
	jmp	.L827
.L828:
	jmp	.Lepi_316
.L824:
	movslq	-24(%rbp), %rax
	pushq	%rax
	movq	$256, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setg	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L831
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
	leaq	.LC143(%rip), %rax
	pushq	%rax
	movq	$256, %rax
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
	leaq	-24(%rbp), %rax
	pushq	%rax
	movq	$256, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
.L831:
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -3112(%rbp)
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -3120(%rbp)
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -3128(%rbp)
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -3136(%rbp)
	movq	-16(%rbp), %rax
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
	jne	.L832
	movq	-16(%rbp), %rax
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
.L832:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, -3144(%rbp)
	movzbl	-3144(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L834
	movq	-16(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	gen_expr_int
	addq	$8, %rsp
	addq	$8, %rsp
	movl	$0, %eax
	call	sp_push_rax
	addq	$0, %rsp
.L834:
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -3152(%rbp)
.L835:
	movslq	-3152(%rbp), %rax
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
	je	.L836
	movslq	-3152(%rbp), %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	addq	$56, %rax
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
	je	.L838
	movslq	-3152(%rbp), %rax
	movq	%rax, %rcx
	imulq	$8, %rcx, %rcx
	pushq	%rcx
	movq	-8(%rbp), %rax
	addq	$56, %rax
	addq	$24, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	popq	%rcx
	addq	%rcx, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	jmp	.L839
.L838:
	movslq	-3152(%rbp), %rax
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
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
.L839:
	movq	%rax, -3160(%rbp)
	movslq	-3152(%rbp), %rax
	movq	%rax, %rcx
	imulq	$8, %rcx, %rcx
	pushq	%rcx
	leaq	-2080(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	pushq	%rax
	movq	-3160(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	-3160(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	is_cplx_ty
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, %rdx
	testq	%rdx, %rdx
	setne	%dl
	movzbq	%dl, %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L841
	leaq	-3136(%rbp), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
.L841:
	movq	-3160(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	passes_in_xmm
	addq	$8, %rsp
	addq	$8, %rsp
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
	movslq	-3112(%rbp), %rax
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
.L844:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L842
	movslq	-3152(%rbp), %rax
	movq	%rax, %rcx
	imulq	$4, %rcx, %rcx
	pushq	%rcx
	leaq	-3104(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	pushq	%rax
	leaq	-3112(%rbp), %rax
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
	jmp	.L843
.L842:
	movq	-3160(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	passes_in_xmm
	addq	$8, %rsp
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
	je	.L847
	movslq	-3120(%rbp), %rax
	pushq	%rax
	movq	$6, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setl	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L847:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L845
	movslq	-3152(%rbp), %rax
	movq	%rax, %rcx
	imulq	$4, %rcx, %rcx
	pushq	%rcx
	leaq	-3104(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	pushq	%rax
	leaq	-3120(%rbp), %rax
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
	jmp	.L846
.L845:
	movslq	-3152(%rbp), %rax
	movq	%rax, %rcx
	imulq	$4, %rcx, %rcx
	pushq	%rcx
	leaq	-3104(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	pushq	%rax
	movq	$1, %rax
	negq	%rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	leaq	-3128(%rbp), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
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
.L846:
.L843:
.L837:
	leaq	-3152(%rbp), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
	jmp	.L835
.L836:
	movslq	-3136(%rbp), %rax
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
	je	.L849
	leaq	.LC144(%rip), %rax
	pushq	%rax
	movslq	-3136(%rbp), %rax
	pushq	%rax
	movq	$16, %rax
	movq	%rax, %rcx
	popq	%rax
	imulq	%rcx, %rax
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
	call	emit
	addq	$16, %rsp
	leaq	g_sp_depth(%rip), %rax
	pushq	%rax
	movslq	(%rax), %rdx
	pushq	%rdx
	movslq	-3136(%rbp), %rax
	pushq	%rax
	movq	$16, %rax
	movq	%rax, %rcx
	popq	%rax
	imulq	%rcx, %rax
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
.L849:
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -3168(%rbp)
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -3176(%rbp)
	movq	-8(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L852
	movq	-8(%rbp), %rax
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
	jne	.L854
	movq	-8(%rbp), %rax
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
.L854:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L853
	movq	-8(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	is_cplx_ty
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, %rdx
	testq	%rdx, %rdx
	setne	%dl
	movzbq	%dl, %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L853:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L852:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L851
	leaq	-3176(%rbp), %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	movl	$0, %eax
	call	ty_size
	addq	$8, %rsp
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$15, %rax
	movq	%rax, %rcx
	popq	%rax
	addq	%rcx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$15, %rax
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
	movslq	-3176(%rbp), %rax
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
	je	.L856
	leaq	-3176(%rbp), %rax
	pushq	%rax
	movq	$16, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
.L856:
	leaq	.LC144(%rip), %rax
	pushq	%rax
	movslq	-3176(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	emit
	addq	$16, %rsp
	leaq	g_sp_depth(%rip), %rax
	pushq	%rax
	movslq	(%rax), %rdx
	pushq	%rdx
	movslq	-3176(%rbp), %rax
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
.L851:
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -3184(%rbp)
.L857:
	movslq	-3184(%rbp), %rax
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
	je	.L858
	movslq	-3184(%rbp), %rax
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
	movq	%rax, -3192(%rbp)
	movslq	-3184(%rbp), %rax
	movq	%rax, %rcx
	imulq	$8, %rcx, %rcx
	pushq	%rcx
	leaq	-2080(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, -3200(%rbp)
	movq	-3200(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	is_cplx_ty
	addq	$8, %rsp
	addq	$8, %rsp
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
	movq	-3192(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	gen_expr_cplx
	addq	$8, %rsp
	addq	$8, %rsp
	movslq	-3176(%rbp), %rax
	pushq	%rax
	movslq	-3168(%rbp), %rax
	movq	%rax, %rcx
	popq	%rax
	addq	%rcx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movslq	-3184(%rbp), %rax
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
	addq	%rcx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -3208(%rbp)
	leaq	.LC145(%rip), %rax
	pushq	%rax
	movslq	-3208(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	emit
	addq	$16, %rsp
	leaq	.LC146(%rip), %rax
	pushq	%rax
	movslq	-3208(%rbp), %rax
	pushq	%rax
	movq	$8, %rax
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
	call	emit
	addq	$16, %rsp
	leaq	.LC67(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	.LC66(%rip), %rax
	pushq	%rax
	movslq	-3208(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	emit
	addq	$16, %rsp
	movl	$0, %eax
	call	sp_push_rax
	addq	$0, %rsp
	leaq	-3168(%rbp), %rax
	pushq	%rax
	movslq	(%rax), %rdx
	pushq	%rdx
	movq	$16, %rax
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
	jmp	.L861
.L860:
	movq	-3200(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	passes_in_xmm
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, %rdx
	testq	%rdx, %rdx
	setne	%dl
	movzbq	%dl, %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L862
	movslq	-3184(%rbp), %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	addq	$56, %rax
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
	je	.L864
	movq	-3200(%rbp), %rax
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
.L864:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, -3216(%rbp)
	movq	-3192(%rbp), %rax
	pushq	%rax
	movzbl	-3216(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	gen_real_operand
	addq	$16, %rsp
	movzbl	-3216(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L866
	leaq	.LC147(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
.L866:
	leaq	.LC148(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	.LC149(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	g_sp_depth(%rip), %rax
	pushq	%rax
	movslq	(%rax), %rdx
	pushq	%rdx
	movq	$8, %rax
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
	jmp	.L863
.L862:
	movq	-3200(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L869
	movq	-3200(%rbp), %rax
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
.L869:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L867
	movq	-3192(%rbp), %rax
	pushq	%rax
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	gen_real_operand
	addq	$16, %rsp
	leaq	.LC72(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	.LC73(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	.LC150(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	jmp	.L868
.L867:
	movq	-3192(%rbp), %rax
	pushq	%rax
	movq	-3200(%rbp), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	gen_integer_conversion
	addq	$16, %rsp
.L868:
	movl	$0, %eax
	call	sp_push_rax
	addq	$0, %rsp
.L863:
.L861:
.L859:
	leaq	-3184(%rbp), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
	jmp	.L857
.L858:
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -3224(%rbp)
.L870:
	movslq	-3224(%rbp), %rax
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
	je	.L871
	movslq	-3224(%rbp), %rax
	movq	%rax, %rcx
	imulq	$4, %rcx, %rcx
	pushq	%rcx
	leaq	-3104(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -3232(%rbp)
	movslq	-3232(%rbp), %rax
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
	je	.L874
	jmp	.L872
.L874:
	movslq	-3224(%rbp), %rax
	movq	%rax, %rcx
	imulq	$8, %rcx, %rcx
	pushq	%rcx
	leaq	-2080(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	passes_in_xmm
	addq	$8, %rsp
	addq	$8, %rsp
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
	leaq	.LC151(%rip), %rax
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
	pushq	%rax
	movslq	-3224(%rbp), %rax
	movq	%rax, %rcx
	popq	%rax
	subq	%rcx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$8, %rax
	movq	%rax, %rcx
	popq	%rax
	imulq	%rcx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movslq	-3232(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$24, %rsp
	jmp	.L876
.L875:
	leaq	.LC152(%rip), %rax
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
	pushq	%rax
	movslq	-3224(%rbp), %rax
	movq	%rax, %rcx
	popq	%rax
	subq	%rcx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$8, %rax
	movq	%rax, %rcx
	popq	%rax
	imulq	%rcx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movslq	-3232(%rbp), %rax
	movq	%rax, %rcx
	imulq	$8, %rcx, %rcx
	pushq	%rcx
	leaq	__st_0_argreg(%rip), %rax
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
	call	emit
	addq	$8, %rsp
	addq	$24, %rsp
.L876:
.L872:
	leaq	-3224(%rbp), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
	jmp	.L870
.L871:
	movslq	g_sp_depth(%rip), %rax
	pushq	%rax
	movslq	-3128(%rbp), %rax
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
	addq	%rcx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -3240(%rbp)
	movslq	-3240(%rbp), %rax
	pushq	%rax
	movq	$16, %rax
	movq	%rax, %rcx
	popq	%rax
	cqto
	idivq	%rcx
	movq	%rdx, %rax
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
	je	.L877
	movq	$8, %rax
	jmp	.L878
.L877:
	movq	$0, %rax
.L878:
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -3248(%rbp)
	movslq	-3248(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L880
	leaq	.LC148(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	g_sp_depth(%rip), %rax
	pushq	%rax
	movslq	(%rax), %rdx
	pushq	%rdx
	movq	$8, %rax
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
.L880:
	movslq	-3128(%rbp), %rax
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
	je	.L882
	leaq	.LC144(%rip), %rax
	pushq	%rax
	movslq	-3128(%rbp), %rax
	pushq	%rax
	movq	$8, %rax
	movq	%rax, %rcx
	popq	%rax
	imulq	%rcx, %rax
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
	call	emit
	addq	$16, %rsp
	leaq	g_sp_depth(%rip), %rax
	pushq	%rax
	movslq	(%rax), %rdx
	pushq	%rdx
	movslq	-3128(%rbp), %rax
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
	addq	%rcx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%rdx, %rax
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -3256(%rbp)
.L883:
	movslq	-3256(%rbp), %rax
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
	je	.L884
	movslq	-3256(%rbp), %rax
	movq	%rax, %rcx
	imulq	$4, %rcx, %rcx
	pushq	%rcx
	leaq	-3104(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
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
	je	.L887
	jmp	.L885
.L887:
	movslq	-24(%rbp), %rax
	pushq	%rax
	movq	$1, %rax
	movq	%rax, %rcx
	popq	%rax
	subq	%rcx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movslq	-3256(%rbp), %rax
	movq	%rax, %rcx
	popq	%rax
	subq	%rcx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$8, %rax
	movq	%rax, %rcx
	popq	%rax
	imulq	%rcx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movslq	-3128(%rbp), %rax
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
	addq	%rcx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movslq	-3248(%rbp), %rax
	movq	%rax, %rcx
	popq	%rax
	addq	%rcx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -3264(%rbp)
	movq	$1, %rax
	negq	%rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movslq	-3256(%rbp), %rax
	movq	%rax, %rcx
	imulq	$4, %rcx, %rcx
	pushq	%rcx
	leaq	-3104(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rcx
	popq	%rax
	subq	%rcx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$8, %rax
	movq	%rax, %rcx
	popq	%rax
	imulq	%rcx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -3272(%rbp)
	leaq	.LC153(%rip), %rax
	pushq	%rax
	movslq	-3264(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	emit
	addq	$16, %rsp
	leaq	.LC154(%rip), %rax
	pushq	%rax
	movslq	-3272(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	emit
	addq	$16, %rsp
.L885:
	leaq	-3256(%rbp), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
	jmp	.L883
.L884:
.L882:
	movslq	-3176(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L889
	movslq	-3128(%rbp), %rax
	pushq	%rax
	movq	$8, %rax
	movq	%rax, %rcx
	popq	%rax
	imulq	%rcx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movslq	-3248(%rbp), %rax
	movq	%rax, %rcx
	popq	%rax
	addq	%rcx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movslq	-24(%rbp), %rax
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
	addq	%rcx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -3280(%rbp)
	leaq	.LC155(%rip), %rax
	pushq	%rax
	movslq	-3280(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	emit
	addq	$16, %rsp
.L889:
	leaq	.LC156(%rip), %rax
	pushq	%rax
	movslq	-3112(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	emit
	addq	$16, %rsp
	movzbl	-3144(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L890
	movslq	-3128(%rbp), %rax
	pushq	%rax
	movq	$8, %rax
	movq	%rax, %rcx
	popq	%rax
	imulq	%rcx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movslq	-3248(%rbp), %rax
	movq	%rax, %rcx
	popq	%rax
	addq	%rcx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movslq	-24(%rbp), %rax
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
	addq	%rcx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movslq	-3176(%rbp), %rax
	movq	%rax, %rcx
	popq	%rax
	addq	%rcx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movslq	-3136(%rbp), %rax
	pushq	%rax
	movq	$16, %rax
	movq	%rax, %rcx
	popq	%rax
	imulq	%rcx, %rax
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
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -3288(%rbp)
	leaq	.LC157(%rip), %rax
	pushq	%rax
	movslq	-3288(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	emit
	addq	$16, %rsp
	jmp	.L891
.L890:
	movq	-16(%rbp), %rax
	addq	$56, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, -3296(%rbp)
	movq	-3296(%rbp), %rax
	pushq	%rax
	leaq	.LC158(%rip), %rax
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
	je	.L893
	leaq	-3296(%rbp), %rax
	pushq	%rax
	movq	(%rax), %rdx
	pushq	%rdx
	movq	$10, %rax
	movq	%rax, %rcx
	popq	%rax
	addq	%rcx, %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	-3296(%rbp), %rax
	pushq	%rax
	leaq	.LC159(%rip), %rax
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
	je	.L894
	leaq	-3296(%rbp), %rax
	pushq	%rax
	leaq	.LC160(%rip), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	jmp	.L895
.L894:
	movq	-3296(%rbp), %rax
	pushq	%rax
	leaq	.LC161(%rip), %rax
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
	je	.L896
	leaq	-3296(%rbp), %rax
	pushq	%rax
	leaq	.LC162(%rip), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	jmp	.L897
.L896:
	movq	-3296(%rbp), %rax
	pushq	%rax
	leaq	.LC163(%rip), %rax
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
	je	.L898
	leaq	-3296(%rbp), %rax
	pushq	%rax
	leaq	.LC164(%rip), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	jmp	.L899
.L898:
	movq	-3296(%rbp), %rax
	pushq	%rax
	leaq	.LC165(%rip), %rax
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
	je	.L900
	leaq	-3296(%rbp), %rax
	pushq	%rax
	leaq	.LC166(%rip), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	jmp	.L901
.L900:
	movq	-3296(%rbp), %rax
	pushq	%rax
	leaq	.LC167(%rip), %rax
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
	je	.L902
	leaq	-3296(%rbp), %rax
	pushq	%rax
	leaq	.LC168(%rip), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	jmp	.L903
.L902:
	movq	-3296(%rbp), %rax
	pushq	%rax
	leaq	.LC169(%rip), %rax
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
	je	.L904
	leaq	-3296(%rbp), %rax
	pushq	%rax
	leaq	.LC170(%rip), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	jmp	.L905
.L904:
	movq	-3296(%rbp), %rax
	pushq	%rax
	leaq	.LC171(%rip), %rax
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
	je	.L906
	leaq	-3296(%rbp), %rax
	pushq	%rax
	leaq	.LC166(%rip), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	jmp	.L907
.L906:
	movq	-3296(%rbp), %rax
	pushq	%rax
	leaq	.LC172(%rip), %rax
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
	je	.L908
	leaq	-3296(%rbp), %rax
	pushq	%rax
	leaq	.LC168(%rip), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	jmp	.L909
.L908:
	movq	-3296(%rbp), %rax
	pushq	%rax
	leaq	.LC173(%rip), %rax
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
	je	.L910
	leaq	-3296(%rbp), %rax
	pushq	%rax
	leaq	.LC170(%rip), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	jmp	.L911
.L910:
	movq	-3296(%rbp), %rax
	pushq	%rax
	leaq	.LC174(%rip), %rax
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
	je	.L912
	leaq	-3296(%rbp), %rax
	pushq	%rax
	leaq	.LC175(%rip), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	jmp	.L913
.L912:
	movq	-3296(%rbp), %rax
	pushq	%rax
	leaq	.LC176(%rip), %rax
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
	je	.L914
	leaq	-3296(%rbp), %rax
	pushq	%rax
	leaq	.LC177(%rip), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	jmp	.L915
.L914:
	movq	-3296(%rbp), %rax
	pushq	%rax
	leaq	.LC178(%rip), %rax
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
	je	.L917
	leaq	-3296(%rbp), %rax
	pushq	%rax
	leaq	.LC179(%rip), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
.L917:
.L915:
.L913:
.L911:
.L909:
.L907:
.L905:
.L903:
.L901:
.L899:
.L897:
.L895:
.L893:
	leaq	.LC180(%rip), %rax
	pushq	%rax
	movq	-3296(%rbp), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	emit
	addq	$16, %rsp
.L891:
	movslq	-3248(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L919
	leaq	.LC181(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	g_sp_depth(%rip), %rax
	pushq	%rax
	movslq	(%rax), %rdx
	pushq	%rdx
	movq	$8, %rax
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
.L919:
	movslq	-3128(%rbp), %rax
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
	je	.L921
	leaq	.LC182(%rip), %rax
	pushq	%rax
	movslq	-3128(%rbp), %rax
	pushq	%rax
	movq	$8, %rax
	movq	%rax, %rcx
	popq	%rax
	imulq	%rcx, %rax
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
	call	emit
	addq	$16, %rsp
	leaq	g_sp_depth(%rip), %rax
	pushq	%rax
	movslq	(%rax), %rdx
	pushq	%rdx
	movslq	-3128(%rbp), %rax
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
	subq	%rcx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%rdx, %rax
.L921:
	leaq	.LC182(%rip), %rax
	pushq	%rax
	movslq	-24(%rbp), %rax
	pushq	%rax
	movq	$8, %rax
	movq	%rax, %rcx
	popq	%rax
	imulq	%rcx, %rax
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
	call	emit
	addq	$16, %rsp
	leaq	g_sp_depth(%rip), %rax
	pushq	%rax
	movslq	(%rax), %rdx
	pushq	%rdx
	movslq	-24(%rbp), %rax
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
	subq	%rcx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%rdx, %rax
	movslq	-3176(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L923
	leaq	.LC67(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	.LC182(%rip), %rax
	pushq	%rax
	movslq	-3176(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	emit
	addq	$16, %rsp
	leaq	g_sp_depth(%rip), %rax
	pushq	%rax
	movslq	(%rax), %rdx
	pushq	%rdx
	movslq	-3176(%rbp), %rax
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
.L923:
	movslq	-3136(%rbp), %rax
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
	je	.L925
	leaq	.LC182(%rip), %rax
	pushq	%rax
	movslq	-3136(%rbp), %rax
	pushq	%rax
	movq	$16, %rax
	movq	%rax, %rcx
	popq	%rax
	imulq	%rcx, %rax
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
	call	emit
	addq	$16, %rsp
	leaq	g_sp_depth(%rip), %rax
	pushq	%rax
	movslq	(%rax), %rdx
	pushq	%rdx
	movslq	-3136(%rbp), %rax
	pushq	%rax
	movq	$16, %rax
	movq	%rax, %rcx
	popq	%rax
	imulq	%rcx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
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
.L925:
	movzbl	-3144(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L927
	leaq	.LC181(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	g_sp_depth(%rip), %rax
	pushq	%rax
	movslq	(%rax), %rdx
	pushq	%rdx
	movq	$8, %rax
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
.L927:
	movq	-8(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L930
	movq	-8(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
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
.L930:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L929
	leaq	.LC71(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
.L929:
	jmp	.Lepi_316
.Lepi_316:
	leave
	ret
	.size	gen_call, .-gen_call
	.text
	.type	emit_bit_load, @function
emit_bit_load:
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
	movslq	-8(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movabsq	$1, %rdx
	cmpq	%rdx, %rax
	je	.L932
	movabsq	$2, %rdx
	cmpq	%rdx, %rax
	je	.L933
	movabsq	$4, %rdx
	cmpq	%rdx, %rax
	je	.L934
	jmp	.L935
.L932:
	leaq	.LC183(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	jmp	.L931
.L933:
	leaq	.LC184(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	jmp	.L931
.L934:
	leaq	.LC185(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	jmp	.L931
.L935:
	leaq	.LC186(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	jmp	.L931
.L931:
	movq	$64, %rax
	pushq	%rax
	movslq	-16(%rbp), %rax
	movq	%rax, %rcx
	popq	%rax
	subq	%rcx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movslq	-24(%rbp), %rax
	movq	%rax, %rcx
	popq	%rax
	subq	%rcx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -40(%rbp)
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
	je	.L937
	leaq	.LC187(%rip), %rax
	pushq	%rax
	movslq	-40(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	emit
	addq	$16, %rsp
.L937:
	movq	$64, %rax
	pushq	%rax
	movslq	-24(%rbp), %rax
	movq	%rax, %rcx
	popq	%rax
	subq	%rcx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -48(%rbp)
	movslq	-48(%rbp), %rax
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
	je	.L939
	leaq	.LC188(%rip), %rax
	pushq	%rax
	movzbl	-32(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L940
	leaq	.LC189(%rip), %rax
	jmp	.L941
.L940:
	leaq	.LC190(%rip), %rax
.L941:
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
	call	emit
	addq	$8, %rsp
	addq	$24, %rsp
.L939:
.Lepi_317:
	leave
	ret
	.size	emit_bit_load, .-emit_bit_load
	.text
	.type	emit_bit_store_rdx, @function
emit_bit_store_rdx:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$48, %rsp
	movq	%rdi, %rax
	movq	%rax, -8(%rbp)
	movq	%rsi, %rax
	movq	%rax, -16(%rbp)
	movq	%rdx, %rax
	movq	%rax, -24(%rbp)
	movslq	-24(%rbp), %rax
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
	je	.L942
	movq	$1, %rax
	negq	%rax
	jmp	.L943
.L942:
	movq	$1, %rax
	pushq	%rax
	movslq	-24(%rbp), %rax
	movq	%rax, %rcx
	popq	%rax
	salq	%cl, %rax
	pushq	%rax
	movq	$1, %rax
	movq	%rax, %rcx
	popq	%rax
	subq	%rcx, %rax
.L943:
	movq	%rax, -32(%rbp)
	movq	-32(%rbp), %rax
	pushq	%rax
	movslq	-16(%rbp), %rax
	movq	%rax, %rcx
	popq	%rax
	salq	%cl, %rax
	notq	%rax
	movq	%rax, -40(%rbp)
	movslq	-8(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movabsq	$1, %rdx
	cmpq	%rdx, %rax
	je	.L945
	movabsq	$2, %rdx
	cmpq	%rdx, %rax
	je	.L946
	movabsq	$4, %rdx
	cmpq	%rdx, %rax
	je	.L947
	jmp	.L948
.L945:
	leaq	.LC191(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	jmp	.L944
.L946:
	leaq	.LC192(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	jmp	.L944
.L947:
	leaq	.LC193(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	jmp	.L944
.L948:
	leaq	.LC194(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	jmp	.L944
.L944:
	leaq	.LC195(%rip), %rax
	pushq	%rax
	movq	-32(%rbp), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	emit
	addq	$16, %rsp
	leaq	.LC196(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	movslq	-16(%rbp), %rax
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
	je	.L950
	leaq	.LC197(%rip), %rax
	pushq	%rax
	movslq	-16(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	emit
	addq	$16, %rsp
.L950:
	leaq	.LC195(%rip), %rax
	pushq	%rax
	movq	-40(%rbp), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	emit
	addq	$16, %rsp
	leaq	.LC198(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	.LC199(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	movslq	-8(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movabsq	$1, %rdx
	cmpq	%rdx, %rax
	je	.L952
	movabsq	$2, %rdx
	cmpq	%rdx, %rax
	je	.L953
	movabsq	$4, %rdx
	cmpq	%rdx, %rax
	je	.L954
	jmp	.L955
.L952:
	leaq	.LC200(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	jmp	.L951
.L953:
	leaq	.LC201(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	jmp	.L951
.L954:
	leaq	.LC202(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	jmp	.L951
.L955:
	leaq	.LC203(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	jmp	.L951
.L951:
.Lepi_318:
	leave
	ret
	.size	emit_bit_store_rdx, .-emit_bit_store_rdx
	.text
	.type	is_pointer_operand, @function
is_pointer_operand:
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
	je	.L956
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
	jne	.L957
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
.L957:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L956:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	jmp	.Lepi_319
.Lepi_319:
	leave
	ret
	.size	is_pointer_operand, .-is_pointer_operand
	.text
	.type	gen_pointer_arithmetic, @function
gen_pointer_arithmetic:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$80, %rsp
	movq	%rdi, %rax
	movq	%rax, -8(%rbp)
	movq	%rsi, %rax
	movq	%rax, -16(%rbp)
	movq	%rdx, %rax
	movq	%rax, -24(%rbp)
	movq	-16(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	is_pointer_operand
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, %rdx
	testq	%rdx, %rdx
	setne	%dl
	movzbq	%dl, %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, -32(%rbp)
	movq	-24(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	is_pointer_operand
	addq	$8, %rsp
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
	movzbl	-32(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L958
	movq	-16(%rbp), %rax
	jmp	.L959
.L958:
	movq	-24(%rbp), %rax
.L959:
	movq	%rax, -48(%rbp)
	movq	-48(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L960
	movq	-48(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	jmp	.L961
.L960:
	movq	$0, %rax
.L961:
	movq	%rax, -56(%rbp)
	movq	-56(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L962
	movq	-56(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	ty_size
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	jmp	.L963
.L962:
	movq	$1, %rax
.L963:
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -64(%rbp)
	movq	-56(%rbp), %rax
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
	movq	%rax, -72(%rbp)
	movzbl	-32(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L966
	movzbl	-40(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L966:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L965
	leaq	.LC123(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	movzbl	-72(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L969
	movslq	-64(%rbp), %rax
	pushq	%rax
	movq	$1, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setg	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L969:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L968
	movzbl	-72(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L970
	movq	-56(%rbp), %rax
	pushq	%rax
	leaq	.LC3(%rip), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	gen_array_size
	addq	$16, %rsp
	jmp	.L971
.L970:
	leaq	.LC204(%rip), %rax
	pushq	%rax
	movslq	-64(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	emit
	addq	$16, %rsp
.L971:
	leaq	.LC127(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	.LC128(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
.L968:
	jmp	.Lepi_320
.L965:
	movzbl	-32(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L972
	leaq	.LC3(%rip), %rax
	jmp	.L973
.L972:
	leaq	.LC58(%rip), %rax
.L973:
	movq	%rax, -80(%rbp)
	movzbl	-72(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L974
	movq	-56(%rbp), %rax
	pushq	%rax
	leaq	.LC2(%rip), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	gen_array_size
	addq	$16, %rsp
	leaq	.LC205(%rip), %rax
	pushq	%rax
	movq	-80(%rbp), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	emit
	addq	$16, %rsp
	jmp	.L975
.L974:
	movslq	-64(%rbp), %rax
	pushq	%rax
	movq	$1, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setg	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L977
	leaq	.LC206(%rip), %rax
	pushq	%rax
	movslq	-64(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-80(%rbp), %rax
	pushq	%rax
	movq	-80(%rbp), %rax
	pushq	%rax
	movq	24(%rsp), %rdi
	movq	16(%rsp), %rsi
	movq	8(%rsp), %rdx
	movq	0(%rsp), %rcx
	movl	$0, %eax
	call	emit
	addq	$32, %rsp
.L977:
.L975:
	movslq	-8(%rbp), %rax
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
	je	.L978
	leaq	.LC123(%rip), %rax
	jmp	.L979
.L978:
	leaq	.LC65(%rip), %rax
.L979:
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
.Lepi_320:
	leave
	ret
	.size	gen_pointer_arithmetic, .-gen_pointer_arithmetic
	.text
	.type	gen_integer_rax_as_real, @function
gen_integer_rax_as_real:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$48, %rsp
	movq	%rdi, %rax
	movq	%rax, -8(%rbp)
	movq	%rsi, %rax
	movq	%rax, -16(%rbp)
	movzbl	-16(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L980
	leaq	.LC207(%rip), %rax
	jmp	.L981
.L980:
	leaq	.LC208(%rip), %rax
.L981:
	movq	%rax, -24(%rbp)
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	ty_is_signed
	addq	$8, %rsp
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
	je	.L984
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	ty_size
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
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L984:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L982
	movl	$0, %eax
	call	new_label
	addq	$0, %rsp
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -32(%rbp)
	movl	$0, %eax
	call	new_label
	addq	$0, %rsp
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -40(%rbp)
	leaq	.LC209(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	.LC210(%rip), %rax
	pushq	%rax
	movslq	-32(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	emit
	addq	$16, %rsp
	leaq	.LC211(%rip), %rax
	pushq	%rax
	movq	-24(%rbp), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	emit
	addq	$16, %rsp
	leaq	.LC212(%rip), %rax
	pushq	%rax
	movslq	-40(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	emit
	addq	$16, %rsp
	leaq	.LC213(%rip), %rax
	pushq	%rax
	movslq	-32(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	emit
	addq	$16, %rsp
	leaq	.LC62(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	.LC214(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	.LC215(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	.LC133(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	.LC211(%rip), %rax
	pushq	%rax
	movq	-24(%rbp), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	emit
	addq	$16, %rsp
	movzbl	-16(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L985
	leaq	.LC216(%rip), %rax
	jmp	.L986
.L985:
	leaq	.LC217(%rip), %rax
.L986:
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	.LC213(%rip), %rax
	pushq	%rax
	movslq	-40(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	emit
	addq	$16, %rsp
	jmp	.L983
.L982:
	leaq	.LC211(%rip), %rax
	pushq	%rax
	movq	-24(%rbp), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	emit
	addq	$16, %rsp
.L983:
	movzbl	-16(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L988
	leaq	.LC71(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
.L988:
.Lepi_321:
	leave
	ret
	.size	gen_integer_rax_as_real, .-gen_integer_rax_as_real
	.text
	.type	gen_real_operand, @function
gen_real_operand:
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
	je	.L990
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	gen_expr_int
	addq	$8, %rsp
	addq	$8, %rsp
	movq	-8(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movzbl	-16(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	gen_integer_rax_as_real
	addq	$16, %rsp
	jmp	.Lepi_322
.L990:
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	gen_expr_flt
	addq	$8, %rsp
	addq	$8, %rsp
	movzbl	-16(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L993
	movq	-8(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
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
.L993:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L992
	leaq	.LC147(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	.LC71(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
.L992:
.Lepi_322:
	leave
	ret
	.size	gen_real_operand, .-gen_real_operand
	.text
	.type	gen_floating_comparison, @function
gen_floating_comparison:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$48, %rsp
	movq	%rdi, %rax
	movq	%rax, -8(%rbp)
	movq	-8(%rbp), %rax
	addq	$56, %rax
	addq	$8, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, -16(%rbp)
	movq	-8(%rbp), %rax
	addq	$56, %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, -24(%rbp)
	movq	-16(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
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
	testq	%rax, %rax
	jne	.L995
	movq	-16(%rbp), %rax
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
.L995:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L994
	movq	-24(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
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
	testq	%rax, %rax
	jne	.L996
	movq	-24(%rbp), %rax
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
.L996:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L994:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, -32(%rbp)
	movq	-16(%rbp), %rax
	pushq	%rax
	movzbl	-32(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	gen_real_operand
	addq	$16, %rsp
	leaq	.LC218(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	g_sp_depth(%rip), %rax
	pushq	%rax
	movslq	(%rax), %rdx
	pushq	%rdx
	movq	$16, %rax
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
	leaq	.LC219(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	movq	-24(%rbp), %rax
	pushq	%rax
	movzbl	-32(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	gen_real_operand
	addq	$16, %rsp
	leaq	.LC220(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	.LC221(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	g_sp_depth(%rip), %rax
	pushq	%rax
	movslq	(%rax), %rdx
	pushq	%rdx
	movq	$16, %rax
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
	movq	-8(%rbp), %rax
	addq	$56, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -40(%rbp)
	movslq	-40(%rbp), %rax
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
	jne	.L999
	movslq	-40(%rbp), %rax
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
.L999:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L997
	leaq	.LC222(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	movslq	-40(%rbp), %rax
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
	je	.L1000
	leaq	.LC223(%rip), %rax
	jmp	.L1001
.L1000:
	leaq	.LC224(%rip), %rax
.L1001:
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	jmp	.L998
.L997:
	leaq	.LC225(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	.LC121(%rip), %rax
	pushq	%rax
	movslq	-40(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	subq	$8, %rsp
	movl	$0, %eax
	call	setcc_for
	addq	$8, %rsp
	addq	$16, %rsp
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	emit
	addq	$16, %rsp
	movslq	-40(%rbp), %rax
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
	je	.L1002
	leaq	.LC226(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	.LC227(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	jmp	.L1003
.L1002:
	movslq	-40(%rbp), %rax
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
	je	.L1005
	leaq	.LC228(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	.LC229(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
.L1005:
.L1003:
.L998:
	leaq	.LC122(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
.Lepi_323:
	leave
	ret
	.size	gen_floating_comparison, .-gen_floating_comparison
	.text
	.type	gen_floating_truth, @function
gen_floating_truth:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$16, %rsp
	movq	%rdi, %rax
	movq	%rax, -8(%rbp)
	leaq	.LC230(%rip), %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	emit
	addq	$16, %rsp
	leaq	.LC231(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	.LC228(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	.LC229(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	.LC122(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
.Lepi_324:
	leave
	ret
	.size	gen_floating_truth, .-gen_floating_truth
	.text
	.type	gen_truth, @function
gen_truth:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$16, %rsp
	movq	%rdi, %rax
	movq	%rax, -8(%rbp)
	movq	-8(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	is_cplx_ty
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, %rdx
	testq	%rdx, %rdx
	setne	%dl
	movzbq	%dl, %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1006
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	gen_expr_cplx
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	.LC232(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	.LC233(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	gen_floating_truth
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	.LC62(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	.LC234(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	gen_floating_truth
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	.LC133(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	jmp	.L1007
.L1006:
	movq	-8(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	is_flt_ty
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, %rdx
	testq	%rdx, %rdx
	setne	%dl
	movzbq	%dl, %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1008
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	gen_expr_flt
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	.LC232(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	.LC233(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	gen_floating_truth
	addq	$8, %rsp
	addq	$8, %rsp
	jmp	.L1009
.L1008:
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	gen_expr_int
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	.LC209(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	.LC231(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	.LC122(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
.L1009:
.L1007:
.Lepi_325:
	leave
	ret
	.size	gen_truth, .-gen_truth
	.text
	.type	gen_real_as_integer, @function
gen_real_as_integer:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$32, %rsp
	movq	%rdi, %rax
	movq	%rax, -8(%rbp)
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
	je	.L1011
	leaq	.LC232(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	.LC233(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	gen_floating_truth
	addq	$8, %rsp
	addq	$8, %rsp
	jmp	.Lepi_326
.L1011:
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	ty_is_signed
	addq	$8, %rsp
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
	je	.L1014
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	ty_size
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
	je	.L1012
	movl	$0, %eax
	call	new_label
	addq	$0, %rsp
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -16(%rbp)
	movl	$0, %eax
	call	new_label
	addq	$0, %rsp
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -24(%rbp)
	leaq	.LC235(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	.LC236(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	.LC222(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	.LC237(%rip), %rax
	pushq	%rax
	movslq	-16(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	emit
	addq	$16, %rsp
	leaq	.LC238(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	.LC239(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	.LC240(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	.LC212(%rip), %rax
	pushq	%rax
	movslq	-24(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	emit
	addq	$16, %rsp
	leaq	.LC213(%rip), %rax
	pushq	%rax
	movslq	-16(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	emit
	addq	$16, %rsp
	leaq	.LC239(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	.LC213(%rip), %rax
	pushq	%rax
	movslq	-24(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	emit
	addq	$16, %rsp
	jmp	.L1013
.L1012:
	leaq	.LC239(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
.L1013:
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	convert_integer_rax
	addq	$8, %rsp
	addq	$8, %rsp
.Lepi_326:
	leave
	ret
	.size	gen_real_as_integer, .-gen_real_as_integer
	.text
	.type	gen_integer_conversion, @function
gen_integer_conversion:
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
	testq	%rax, %rax
	je	.L1017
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
.L1017:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1016
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	gen_truth
	addq	$8, %rsp
	addq	$8, %rsp
	jmp	.Lepi_327
.L1016:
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
	testq	%rax, %rax
	jne	.L1020
	movq	-8(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	is_flt_ty
	addq	$8, %rsp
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
.L1020:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1019
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	gen_expr_int
	addq	$8, %rsp
	addq	$8, %rsp
	movq	-16(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	convert_integer_rax
	addq	$8, %rsp
	addq	$8, %rsp
	jmp	.Lepi_327
.L1019:
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	gen_expr_flt
	addq	$8, %rsp
	addq	$8, %rsp
	movq	-16(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	gen_real_as_integer
	addq	$8, %rsp
	addq	$8, %rsp
.Lepi_327:
	leave
	ret
	.size	gen_integer_conversion, .-gen_integer_conversion
	.text
	.type	gen_atomic_fetch_add, @function
gen_atomic_fetch_add:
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
	call	ty_size
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movabsq	$1, %rdx
	cmpq	%rdx, %rax
	je	.L1022
	movabsq	$2, %rdx
	cmpq	%rdx, %rax
	je	.L1023
	movabsq	$4, %rdx
	cmpq	%rdx, %rax
	je	.L1024
	jmp	.L1025
.L1022:
	leaq	-16(%rbp), %rax
	pushq	%rax
	leaq	.LC241(%rip), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	jmp	.L1021
.L1023:
	leaq	-16(%rbp), %rax
	pushq	%rax
	leaq	.LC242(%rip), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	jmp	.L1021
.L1024:
	leaq	-16(%rbp), %rax
	pushq	%rax
	leaq	.LC243(%rip), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	jmp	.L1021
.L1025:
	leaq	-16(%rbp), %rax
	pushq	%rax
	leaq	.LC58(%rip), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	jmp	.L1021
.L1021:
	leaq	.LC244(%rip), %rax
	pushq	%rax
	movq	-16(%rbp), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	emit
	addq	$16, %rsp
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	convert_integer_rax
	addq	$8, %rsp
	addq	$8, %rsp
.Lepi_329:
	leave
	ret
	.size	gen_atomic_fetch_add, .-gen_atomic_fetch_add
	.text
	.type	gen_atomic_exchange_value, @function
gen_atomic_exchange_value:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$32, %rsp
	movq	%rdi, %rax
	movq	%rax, -8(%rbp)
	movq	%rsi, %rax
	movq	%rax, -16(%rbp)
	movq	-16(%rbp), %rax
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
	je	.L1026
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	gen_real_operand
	addq	$16, %rsp
	leaq	.LC72(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	.LC73(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	.LC90(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	jmp	.L1027
.L1026:
	movq	-16(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	is_flt_ty
	addq	$8, %rsp
	addq	$8, %rsp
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
	movq	%rax, -24(%rbp)
	movq	-8(%rbp), %rax
	pushq	%rax
	movzbl	-24(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	gen_real_operand
	addq	$16, %rsp
	movzbl	-24(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1030
	leaq	.LC147(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	.LC245(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	jmp	.L1031
.L1030:
	leaq	.LC93(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
.L1031:
	jmp	.L1029
.L1028:
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	-16(%rbp), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	gen_integer_conversion
	addq	$16, %rsp
	leaq	.LC62(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
.L1029:
.L1027:
.Lepi_330:
	leave
	ret
	.size	gen_atomic_exchange_value, .-gen_atomic_exchange_value
	.text
	.type	gen_atomic_compare_exchange, @function
gen_atomic_compare_exchange:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$48, %rsp
	movq	%rdi, %rax
	movq	%rax, -8(%rbp)
	movq	-8(%rbp), %rax
	addq	$56, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, -16(%rbp)
	movq	-8(%rbp), %rax
	addq	$56, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	gen_expr_int
	addq	$8, %rsp
	addq	$8, %rsp
	movl	$0, %eax
	call	sp_push_rax
	addq	$0, %rsp
	movq	-8(%rbp), %rax
	addq	$56, %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	gen_expr_int
	addq	$8, %rsp
	addq	$8, %rsp
	movl	$0, %eax
	call	sp_push_rax
	addq	$0, %rsp
	movq	-8(%rbp), %rax
	addq	$56, %rax
	addq	$8, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-16(%rbp), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	gen_atomic_exchange_value
	addq	$16, %rsp
	leaq	.LC4(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	sp_pop_reg
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	.LC5(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	sp_pop_reg
	addq	$8, %rsp
	addq	$8, %rsp
	movq	-16(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	ty_size
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movabsq	$1, %rdx
	cmpq	%rdx, %rax
	je	.L1033
	movabsq	$2, %rdx
	cmpq	%rdx, %rax
	je	.L1034
	movabsq	$4, %rdx
	cmpq	%rdx, %rax
	je	.L1035
	jmp	.L1036
.L1033:
	leaq	-24(%rbp), %rax
	pushq	%rax
	leaq	.LC241(%rip), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	leaq	-32(%rbp), %rax
	pushq	%rax
	leaq	.LC86(%rip), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	jmp	.L1032
.L1034:
	leaq	-24(%rbp), %rax
	pushq	%rax
	leaq	.LC242(%rip), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	leaq	-32(%rbp), %rax
	pushq	%rax
	leaq	.LC87(%rip), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	jmp	.L1032
.L1035:
	leaq	-24(%rbp), %rax
	pushq	%rax
	leaq	.LC243(%rip), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	leaq	-32(%rbp), %rax
	pushq	%rax
	leaq	.LC88(%rip), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	jmp	.L1032
.L1036:
	leaq	-24(%rbp), %rax
	pushq	%rax
	leaq	.LC58(%rip), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	leaq	-32(%rbp), %rax
	pushq	%rax
	leaq	.LC3(%rip), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	jmp	.L1032
.L1032:
	movl	$0, %eax
	call	new_label
	addq	$0, %rsp
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -40(%rbp)
	movl	$0, %eax
	call	new_label
	addq	$0, %rsp
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -48(%rbp)
	leaq	.LC246(%rip), %rax
	pushq	%rax
	movq	-24(%rbp), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	emit
	addq	$16, %rsp
	leaq	.LC247(%rip), %rax
	pushq	%rax
	movq	-32(%rbp), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	emit
	addq	$16, %rsp
	leaq	.LC248(%rip), %rax
	pushq	%rax
	movslq	-40(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	emit
	addq	$16, %rsp
	leaq	.LC249(%rip), %rax
	pushq	%rax
	movq	-24(%rbp), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	emit
	addq	$16, %rsp
	leaq	.LC250(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	.LC212(%rip), %rax
	pushq	%rax
	movslq	-48(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	emit
	addq	$16, %rsp
	leaq	.LC213(%rip), %rax
	pushq	%rax
	movslq	-40(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	emit
	addq	$16, %rsp
	leaq	.LC251(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	.LC213(%rip), %rax
	pushq	%rax
	movslq	-48(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	emit
	addq	$16, %rsp
.Lepi_331:
	leave
	ret
	.size	gen_atomic_compare_exchange, .-gen_atomic_compare_exchange
	.text
	.type	gen_atomic_exchange, @function
gen_atomic_exchange:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$16, %rsp
	movq	%rdi, %rax
	movq	%rax, -8(%rbp)
	movq	-8(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, -16(%rbp)
	movq	-8(%rbp), %rax
	addq	$56, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	gen_expr_int
	addq	$8, %rsp
	addq	$8, %rsp
	movl	$0, %eax
	call	sp_push_rax
	addq	$0, %rsp
	movq	-8(%rbp), %rax
	addq	$56, %rax
	addq	$8, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-16(%rbp), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	gen_atomic_exchange_value
	addq	$16, %rsp
	leaq	.LC58(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	sp_pop_reg
	addq	$8, %rsp
	addq	$8, %rsp
	movq	-16(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	ty_size
	addq	$8, %rsp
	addq	$8, %rsp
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
	call	gen_atomic_exchange_from_rcx
	addq	$8, %rsp
	addq	$8, %rsp
	movq	-16(%rbp), %rax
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
	je	.L1037
	leaq	.LC252(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	.LC70(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	.LC71(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	jmp	.L1038
.L1037:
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
	testq	%rax, %rax
	je	.L1039
	leaq	.LC253(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	.LC71(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	jmp	.L1040
.L1039:
	movq	-16(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	is_flt_ty
	addq	$8, %rsp
	addq	$8, %rsp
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
	leaq	.LC254(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	jmp	.L1042
.L1041:
	leaq	.LC255(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	movq	-16(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	convert_integer_rax
	addq	$8, %rsp
	addq	$8, %rsp
.L1042:
.L1040:
.L1038:
.Lepi_332:
	leave
	ret
	.size	gen_atomic_exchange, .-gen_atomic_exchange
	.text
	.type	gen_atomic_integer_update, @function
gen_atomic_integer_update:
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
	movq	%rax, -32(%rbp)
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
	movq	%rax, -40(%rbp)
	movzbl	-32(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1043
	movq	-8(%rbp), %rax
	addq	$56, %rax
	addq	$8, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	jmp	.L1044
.L1043:
	movzbl	-40(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1045
	movq	-8(%rbp), %rax
	addq	$56, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	jmp	.L1046
.L1045:
	movq	-8(%rbp), %rax
	addq	$56, %rax
	addq	$8, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
.L1046:
.L1044:
	movq	%rax, -48(%rbp)
	movzbl	-40(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1047
	movq	-8(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	jmp	.L1048
.L1047:
	movq	-48(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
.L1048:
	movq	%rax, -56(%rbp)
	movzbl	-32(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L1051
	movzbl	-40(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L1051:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1049
	movq	$0, %rax
	jmp	.L1050
.L1049:
	movq	-8(%rbp), %rax
	addq	$56, %rax
	addq	$24, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
.L1050:
	movq	%rax, -64(%rbp)
	movq	-64(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	is_flt_ty
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, %rdx
	testq	%rdx, %rdx
	setne	%dl
	movzbq	%dl, %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, -72(%rbp)
	movzbl	-72(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1052
	movq	-64(%rbp), %rax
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
.L1052:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, -80(%rbp)
	movzbl	-40(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1053
	movq	-48(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	gen_expr_int
	addq	$8, %rsp
	addq	$8, %rsp
	jmp	.L1054
.L1053:
	movq	-48(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	gen_addr
	addq	$8, %rsp
	addq	$8, %rsp
.L1054:
	movl	$0, %eax
	call	sp_push_rax
	addq	$0, %rsp
	movzbl	-72(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1055
	movq	-8(%rbp), %rax
	addq	$56, %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movzbl	-80(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	gen_real_operand
	addq	$16, %rsp
	leaq	.LC256(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	jmp	.L1056
.L1055:
	movzbl	-32(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	xorq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1058
	movzbl	-40(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1059
	movq	-8(%rbp), %rax
	addq	$56, %rax
	addq	$8, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-56(%rbp), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	gen_integer_conversion
	addq	$16, %rsp
	jmp	.L1060
.L1059:
	movq	-8(%rbp), %rax
	addq	$56, %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	gen_expr_int
	addq	$8, %rsp
	addq	$8, %rsp
.L1060:
	leaq	.LC257(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
.L1058:
.L1056:
	leaq	.LC5(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	sp_pop_reg
	addq	$8, %rsp
	addq	$8, %rsp
	movl	$0, %eax
	call	new_label
	addq	$0, %rsp
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -96(%rbp)
	leaq	.LC213(%rip), %rax
	pushq	%rax
	movslq	-96(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	emit
	addq	$16, %rsp
	movq	-56(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	ty_size
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movabsq	$1, %rdx
	cmpq	%rdx, %rax
	je	.L1062
	movabsq	$2, %rdx
	cmpq	%rdx, %rax
	je	.L1063
	movabsq	$4, %rdx
	cmpq	%rdx, %rax
	je	.L1064
	jmp	.L1065
.L1062:
	leaq	.LC258(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	-88(%rbp), %rax
	pushq	%rax
	leaq	.LC259(%rip), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	jmp	.L1061
.L1063:
	leaq	.LC260(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	-88(%rbp), %rax
	pushq	%rax
	leaq	.LC261(%rip), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	jmp	.L1061
.L1064:
	leaq	.LC262(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	-88(%rbp), %rax
	pushq	%rax
	leaq	.LC263(%rip), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	jmp	.L1061
.L1065:
	leaq	.LC264(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	-88(%rbp), %rax
	pushq	%rax
	leaq	.LC2(%rip), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	jmp	.L1061
.L1061:
	leaq	.LC265(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	movq	-56(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	convert_integer_rax
	addq	$8, %rsp
	addq	$8, %rsp
	movzbl	-72(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1066
	movq	-56(%rbp), %rax
	pushq	%rax
	movzbl	-80(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	gen_integer_rax_as_real
	addq	$16, %rsp
	leaq	.LC266(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	movslq	-16(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movzbl	-80(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	gen_real_arithmetic
	addq	$16, %rsp
	movq	-56(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	gen_real_as_integer
	addq	$8, %rsp
	addq	$8, %rsp
	jmp	.L1067
.L1066:
	movzbl	-32(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1068
	movslq	-16(%rbp), %rax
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
	je	.L1070
	leaq	.LC267(%rip), %rax
	jmp	.L1071
.L1070:
	leaq	.LC268(%rip), %rax
.L1071:
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	movq	-56(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	convert_integer_rax
	addq	$8, %rsp
	addq	$8, %rsp
	jmp	.L1069
.L1068:
	leaq	.LC269(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	movzbl	-40(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1072
	movslq	-16(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-56(%rbp), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	arith_bin_op
	addq	$16, %rsp
	movq	-56(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	convert_integer_rax
	addq	$8, %rsp
	addq	$8, %rsp
	jmp	.L1073
.L1072:
	movq	-8(%rbp), %rax
	pushq	%rax
	movslq	-16(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-56(%rbp), %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	gen_integer_arithmetic
	addq	$8, %rsp
	addq	$24, %rsp
.L1073:
.L1069:
.L1067:
	leaq	.LC108(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	.LC270(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	.LC247(%rip), %rax
	pushq	%rax
	movq	-88(%rbp), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	emit
	addq	$16, %rsp
	leaq	.LC271(%rip), %rax
	pushq	%rax
	movslq	-96(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	emit
	addq	$16, %rsp
	movzbl	-24(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1074
	movq	-56(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	convert_integer_rax
	addq	$8, %rsp
	addq	$8, %rsp
	jmp	.L1075
.L1074:
	leaq	.LC109(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
.L1075:
.Lepi_333:
	leave
	ret
	.size	gen_atomic_integer_update, .-gen_atomic_integer_update
	.text
	.type	gen_mixed_compound_assignment, @function
gen_mixed_compound_assignment:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$48, %rsp
	movq	%rdi, %rax
	movq	%rax, -8(%rbp)
	movq	%rsi, %rax
	movq	%rax, -16(%rbp)
	movq	-8(%rbp), %rax
	addq	$56, %rax
	addq	$8, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, -24(%rbp)
	movq	-8(%rbp), %rax
	addq	$56, %rax
	addq	$24, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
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
	movq	%rax, -32(%rbp)
	movq	-24(%rbp), %rax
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
	je	.L1076
	movq	-24(%rbp), %rax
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
.L1076:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, -40(%rbp)
	movq	-24(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	gen_addr
	addq	$8, %rsp
	addq	$8, %rsp
	movl	$0, %eax
	call	sp_push_rax
	addq	$0, %rsp
	movq	-8(%rbp), %rax
	addq	$56, %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movzbl	-32(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	gen_real_operand
	addq	$16, %rsp
	leaq	.LC272(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	.LC273(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	movzbl	-40(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1077
	movq	-24(%rbp), %rax
	addq	$56, %rax
	addq	$32, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-24(%rbp), %rax
	addq	$56, %rax
	addq	$16, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-24(%rbp), %rax
	addq	$56, %rax
	addq	$20, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-24(%rbp), %rax
	addq	$56, %rax
	addq	$24, %rax
	movzbl	(%rax), %edx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	pushq	%rax
	movq	24(%rsp), %rdi
	movq	16(%rsp), %rsi
	movq	8(%rsp), %rdx
	movq	0(%rsp), %rcx
	movl	$0, %eax
	call	emit_bit_load
	addq	$32, %rsp
	jmp	.L1078
.L1077:
	movq	-24(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	load_val_from_rax
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	.LC109(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
.L1078:
	movq	-24(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movzbl	-32(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	gen_integer_rax_as_real
	addq	$16, %rsp
	movslq	-16(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movzbl	-32(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	gen_real_arithmetic
	addq	$16, %rsp
	movq	-24(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	gen_real_as_integer
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	.LC108(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	.LC58(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	sp_pop_reg
	addq	$8, %rsp
	addq	$8, %rsp
	movzbl	-40(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1079
	movq	-24(%rbp), %rax
	addq	$56, %rax
	addq	$32, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-24(%rbp), %rax
	addq	$56, %rax
	addq	$16, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-24(%rbp), %rax
	addq	$56, %rax
	addq	$20, %rax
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
	call	emit_bit_store_rdx
	addq	$8, %rsp
	addq	$24, %rsp
	movq	-24(%rbp), %rax
	addq	$56, %rax
	addq	$32, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-24(%rbp), %rax
	addq	$56, %rax
	addq	$16, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-24(%rbp), %rax
	addq	$56, %rax
	addq	$20, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-24(%rbp), %rax
	addq	$56, %rax
	addq	$24, %rax
	movzbl	(%rax), %edx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	pushq	%rax
	movq	24(%rsp), %rdi
	movq	16(%rsp), %rsi
	movq	8(%rsp), %rdx
	movq	0(%rsp), %rcx
	movl	$0, %eax
	call	emit_bit_load
	addq	$32, %rsp
	jmp	.L1080
.L1079:
	movq	-24(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	leaq	.LC2(%rip), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	store_val_to_rax_addr
	addq	$16, %rsp
	leaq	.LC109(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
.L1080:
.Lepi_334:
	leave
	ret
	.size	gen_mixed_compound_assignment, .-gen_mixed_compound_assignment
	.text
	.type	gen_expr_int, @function
gen_expr_int:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$288, %rsp
	movq	%rdi, %rax
	movq	%rax, -8(%rbp)
	movq	-8(%rbp), %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movabsq	$0, %rdx
	cmpq	%rdx, %rax
	je	.L1082
	movabsq	$2, %rdx
	cmpq	%rdx, %rax
	je	.L1083
	movabsq	$5, %rdx
	cmpq	%rdx, %rax
	je	.L1084
	movabsq	$19, %rdx
	cmpq	%rdx, %rax
	je	.L1085
	movabsq	$16, %rdx
	cmpq	%rdx, %rax
	je	.L1086
	movabsq	$17, %rdx
	cmpq	%rdx, %rax
	je	.L1087
	movabsq	$18, %rdx
	cmpq	%rdx, %rax
	je	.L1088
	movabsq	$3, %rdx
	cmpq	%rdx, %rax
	je	.L1089
	movabsq	$25, %rdx
	cmpq	%rdx, %rax
	je	.L1090
	movabsq	$4, %rdx
	cmpq	%rdx, %rax
	je	.L1091
	movabsq	$1, %rdx
	cmpq	%rdx, %rax
	je	.L1092
	movabsq	$13, %rdx
	cmpq	%rdx, %rax
	je	.L1093
	movabsq	$12, %rdx
	cmpq	%rdx, %rax
	je	.L1094
	movabsq	$7, %rdx
	cmpq	%rdx, %rax
	je	.L1095
	movabsq	$10, %rdx
	cmpq	%rdx, %rax
	je	.L1096
	movabsq	$11, %rdx
	cmpq	%rdx, %rax
	je	.L1097
	movabsq	$8, %rdx
	cmpq	%rdx, %rax
	je	.L1098
	movabsq	$20, %rdx
	cmpq	%rdx, %rax
	je	.L1099
	movabsq	$21, %rdx
	cmpq	%rdx, %rax
	je	.L1100
	movabsq	$28, %rdx
	cmpq	%rdx, %rax
	je	.L1101
	movabsq	$27, %rdx
	cmpq	%rdx, %rax
	je	.L1102
	movabsq	$26, %rdx
	cmpq	%rdx, %rax
	je	.L1103
	movabsq	$9, %rdx
	cmpq	%rdx, %rax
	je	.L1104
	movabsq	$6, %rdx
	cmpq	%rdx, %rax
	je	.L1105
	jmp	.L1106
.L1082:
	leaq	.LC274(%rip), %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	addq	$56, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	emit
	addq	$16, %rsp
	jmp	.Lepi_335
.L1083:
	leaq	.LC274(%rip), %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	addq	$56, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	emit
	addq	$16, %rsp
	jmp	.Lepi_335
.L1084:
	leaq	.LC275(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	jmp	.Lepi_335
.L1085:
	leaq	.LC276(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	jmp	.Lepi_335
.L1086:
	leaq	.LC277(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	jmp	.Lepi_335
.L1087:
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
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	gen_expr_int
	addq	$8, %rsp
	addq	$8, %rsp
	jmp	.Lepi_335
.L1088:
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
	je	.L1107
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
	jmp	.L1108
.L1107:
	movq	$0, %rax
.L1108:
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
	je	.L1110
	leaq	.LC276(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	jmp	.Lepi_335
.L1110:
	movq	-16(%rbp), %rax
	addq	$76, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-16(%rbp), %rax
	addq	$68, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	gen_zero_slot
	addq	$16, %rsp
	movq	-8(%rbp), %rax
	addq	$24, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-16(%rbp), %rax
	addq	$76, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	addq	$56, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	gen_local_init
	addq	$8, %rsp
	addq	$24, %rsp
	movq	-8(%rbp), %rax
	addq	$24, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, -24(%rbp)
	movq	-24(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1113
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
	testq	%rax, %rax
	jne	.L1115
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
.L1115:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L1114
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
.L1114:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L1113:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1112
	leaq	.LC40(%rip), %rax
	pushq	%rax
	movq	-16(%rbp), %rax
	addq	$76, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	emit
	addq	$16, %rsp
	jmp	.Lepi_335
.L1112:
	leaq	.LC40(%rip), %rax
	pushq	%rax
	movq	-16(%rbp), %rax
	addq	$76, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	emit
	addq	$16, %rsp
	movq	-24(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	load_val_from_rax
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	.LC109(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	jmp	.Lepi_335
.L1089:
	leaq	.LC278(%rip), %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	movl	$0, %eax
	call	str_get_id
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
	call	emit
	addq	$16, %rsp
	jmp	.Lepi_335
.L1090:
	leaq	.LC279(%rip), %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	movl	$0, %eax
	call	wstr_get_id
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
	call	emit
	addq	$16, %rsp
	jmp	.Lepi_335
.L1091:
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	gen_val_ident
	addq	$8, %rsp
	addq	$8, %rsp
	jmp	.Lepi_335
.L1092:
	movq	-8(%rbp), %rax
	addq	$56, %rax
	movsd	(%rax), %xmm0
	leaq	-32(%rbp), %rax
	movsd	%xmm0, (%rax)
	leaq	-40(%rbp), %rax
	pushq	%rax
	leaq	-32(%rbp), %rax
	pushq	%rax
	movq	$8, %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	memcpy
	addq	$8, %rsp
	addq	$24, %rsp
	leaq	.LC280(%rip), %rax
	pushq	%rax
	movq	-40(%rbp), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	emit
	addq	$16, %rsp
	leaq	.LC281(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	jmp	.Lepi_335
.L1093:
	movq	-8(%rbp), %rax
	addq	$24, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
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
	je	.L1118
	movq	-8(%rbp), %rax
	addq	$56, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L1118:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1117
	leaq	-48(%rbp), %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	addq	$56, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
.L1117:
	movq	-48(%rbp), %rax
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
	je	.L1120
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
	je	.L1121
	movq	-48(%rbp), %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	gen_array_bounds
	addq	$16, %rsp
	jmp	.L1122
.L1121:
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
	testq	%rax, %rax
	je	.L1124
	movq	-8(%rbp), %rax
	addq	$56, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	gen_expr_int
	addq	$8, %rsp
	addq	$8, %rsp
.L1124:
.L1122:
	movq	-48(%rbp), %rax
	pushq	%rax
	leaq	.LC58(%rip), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	gen_array_size
	addq	$16, %rsp
	jmp	.Lepi_335
.L1120:
	movq	$8, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -56(%rbp)
	movq	-8(%rbp), %rax
	addq	$24, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1125
	leaq	-56(%rbp), %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	addq	$24, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	movl	$0, %eax
	call	ty_size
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
	jmp	.L1126
.L1125:
	movq	-8(%rbp), %rax
	addq	$56, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1129
	movq	-8(%rbp), %rax
	addq	$56, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L1129:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1128
	leaq	-56(%rbp), %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	addq	$56, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	movl	$0, %eax
	call	ty_size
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
.L1128:
.L1126:
	leaq	.LC282(%rip), %rax
	pushq	%rax
	movslq	-56(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	emit
	addq	$16, %rsp
	jmp	.Lepi_335
.L1094:
	movq	-8(%rbp), %rax
	addq	$56, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, -64(%rbp)
	movq	-8(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	is_flt_ty
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, %rdx
	testq	%rdx, %rdx
	setne	%dl
	movzbq	%dl, %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, -72(%rbp)
	movzbl	-72(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1131
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	gen_expr_flt
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	.LC283(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	jmp	.Lepi_335
.L1131:
	movq	-64(%rbp), %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	gen_integer_conversion
	addq	$16, %rsp
	jmp	.Lepi_335
.L1095:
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
	je	.L1133
	movq	-8(%rbp), %rax
	addq	$56, %rax
	addq	$8, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	gen_addr
	addq	$8, %rsp
	addq	$8, %rsp
	jmp	.Lepi_335
.L1133:
	movslq	-80(%rbp), %rax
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
	je	.L1135
	movq	-8(%rbp), %rax
	addq	$56, %rax
	addq	$8, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	gen_expr_int
	addq	$8, %rsp
	addq	$8, %rsp
	movq	-8(%rbp), %rax
	addq	$56, %rax
	addq	$8, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1138
	movq	-8(%rbp), %rax
	addq	$56, %rax
	addq	$8, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	addq	$24, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L1138:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1137
	jmp	.Lepi_335
.L1137:
	movq	-8(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1141
	movq	-8(%rbp), %rax
	addq	$16, %rax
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
	jne	.L1143
	movq	-8(%rbp), %rax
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
.L1143:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L1142
	movq	-8(%rbp), %rax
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
.L1142:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L1141:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1140
	jmp	.Lepi_335
.L1140:
	movq	-8(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	load_val_from_rax
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	.LC109(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	jmp	.Lepi_335
.L1135:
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
	je	.L1145
	movq	-8(%rbp), %rax
	addq	$56, %rax
	addq	$8, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	gen_truth
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	.LC284(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	jmp	.Lepi_335
.L1145:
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
	je	.L1147
	movq	-8(%rbp), %rax
	addq	$56, %rax
	addq	$8, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	gen_expr_int
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	.LC285(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	movq	-8(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	convert_integer_rax
	addq	$8, %rsp
	addq	$8, %rsp
	jmp	.Lepi_335
.L1147:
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
	je	.L1149
	movq	-8(%rbp), %rax
	addq	$56, %rax
	addq	$8, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	gen_expr_int
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	.LC286(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	movq	-8(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	convert_integer_rax
	addq	$8, %rsp
	addq	$8, %rsp
	jmp	.Lepi_335
.L1149:
	movslq	-80(%rbp), %rax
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
	jne	.L1154
	movslq	-80(%rbp), %rax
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
.L1154:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L1153
	movslq	-80(%rbp), %rax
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
.L1153:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L1152
	movslq	-80(%rbp), %rax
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
.L1152:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1151
	movslq	-80(%rbp), %rax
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
	testq	%rax, %rax
	jne	.L1155
	movslq	-80(%rbp), %rax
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
.L1155:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, -88(%rbp)
	movslq	-80(%rbp), %rax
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
	jne	.L1156
	movslq	-80(%rbp), %rax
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
.L1156:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, -96(%rbp)
	movq	$1, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -104(%rbp)
	movq	-8(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1160
	movq	-8(%rbp), %rax
	addq	$16, %rax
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
.L1160:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1159
	movq	-8(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	addq	$16, %rax
	movq	(%rax), %rdx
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
	leaq	-104(%rbp), %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	movl	$0, %eax
	call	ty_size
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
.L1158:
	movq	-8(%rbp), %rax
	addq	$56, %rax
	addq	$8, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1163
	movq	-8(%rbp), %rax
	addq	$56, %rax
	addq	$8, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	addq	$9, %rax
	movzbl	(%rax), %edx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L1163:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1162
	movq	-8(%rbp), %rax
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
	testq	%rax, %rax
	jne	.L1166
	movq	-8(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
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
.L1166:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1165
	movq	-8(%rbp), %rax
	pushq	%rax
	movzbl	-96(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1167
	movq	$11, %rax
	jmp	.L1168
.L1167:
	movq	$12, %rax
.L1168:
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movzbl	-88(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	gen_atomic_integer_update
	addq	$8, %rsp
	addq	$24, %rsp
	jmp	.Lepi_335
.L1165:
	movq	-8(%rbp), %rax
	addq	$56, %rax
	addq	$8, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	gen_addr
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	.LC62(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	.LC282(%rip), %rax
	pushq	%rax
	movzbl	-96(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1169
	movslq	-104(%rbp), %rax
	jmp	.L1170
.L1169:
	movslq	-104(%rbp), %rax
	negq	%rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
.L1170:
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
	call	emit
	addq	$16, %rsp
	movq	-8(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	gen_atomic_fetch_add
	addq	$8, %rsp
	addq	$8, %rsp
	movzbl	-88(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	xorq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1172
	leaq	.LC287(%rip), %rax
	pushq	%rax
	movzbl	-96(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1173
	leaq	.LC288(%rip), %rax
	jmp	.L1174
.L1173:
	leaq	.LC289(%rip), %rax
.L1174:
	pushq	%rax
	movslq	-104(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$24, %rsp
	movq	-8(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	convert_integer_rax
	addq	$8, %rsp
	addq	$8, %rsp
.L1172:
	jmp	.Lepi_335
.L1162:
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
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1177
	movq	-8(%rbp), %rax
	addq	$56, %rax
	addq	$8, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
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
.L1177:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1176
	movq	-8(%rbp), %rax
	addq	$56, %rax
	addq	$8, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	gen_addr
	addq	$8, %rsp
	addq	$8, %rsp
	movl	$0, %eax
	call	sp_push_rax
	addq	$0, %rsp
	leaq	.LC273(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	movq	-8(%rbp), %rax
	addq	$56, %rax
	addq	$8, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	addq	$56, %rax
	addq	$32, %rax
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
	addq	$56, %rax
	addq	$16, %rax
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
	addq	$56, %rax
	addq	$20, %rax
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
	addq	$56, %rax
	addq	$24, %rax
	movzbl	(%rax), %edx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	pushq	%rax
	movq	24(%rsp), %rdi
	movq	16(%rsp), %rsi
	movq	8(%rsp), %rdx
	movq	0(%rsp), %rcx
	movl	$0, %eax
	call	emit_bit_load
	addq	$32, %rsp
	movzbl	-88(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1179
	leaq	.LC257(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
.L1179:
	leaq	.LC287(%rip), %rax
	pushq	%rax
	movzbl	-96(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1180
	leaq	.LC288(%rip), %rax
	jmp	.L1181
.L1180:
	leaq	.LC289(%rip), %rax
.L1181:
	pushq	%rax
	movslq	-104(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$24, %rsp
	leaq	.LC108(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	.LC58(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	sp_pop_reg
	addq	$8, %rsp
	addq	$8, %rsp
	movq	-8(%rbp), %rax
	addq	$56, %rax
	addq	$8, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	addq	$56, %rax
	addq	$32, %rax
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
	addq	$56, %rax
	addq	$16, %rax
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
	addq	$56, %rax
	addq	$20, %rax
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
	call	emit_bit_store_rdx
	addq	$8, %rsp
	addq	$24, %rsp
	movzbl	-88(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1183
	leaq	.LC290(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
.L1183:
	jmp	.Lepi_335
.L1176:
	movq	-8(%rbp), %rax
	addq	$56, %rax
	addq	$8, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	gen_addr
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	.LC62(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	movq	-8(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	load_val_from_rax
	addq	$8, %rsp
	addq	$8, %rsp
	movzbl	-88(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1185
	leaq	.LC291(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
.L1185:
	movzbl	-96(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1186
	leaq	.LC288(%rip), %rax
	jmp	.L1187
.L1186:
	leaq	.LC289(%rip), %rax
.L1187:
	movq	%rax, -112(%rbp)
	movq	-8(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1191
	movq	-8(%rbp), %rax
	addq	$16, %rax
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
.L1191:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1190
	movq	-8(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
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
.L1190:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1188
	movq	-8(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	leaq	.LC58(%rip), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	gen_array_size
	addq	$16, %rsp
	leaq	.LC292(%rip), %rax
	pushq	%rax
	movq	-112(%rbp), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	emit
	addq	$16, %rsp
	jmp	.L1189
.L1188:
	leaq	.LC293(%rip), %rax
	pushq	%rax
	movq	-112(%rbp), %rax
	pushq	%rax
	movslq	-104(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$24, %rsp
.L1189:
	leaq	.LC255(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	movq	-8(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	convert_integer_rdx
	addq	$8, %rsp
	addq	$8, %rsp
	movq	-8(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	leaq	.LC2(%rip), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	store_val_to_rax_addr
	addq	$16, %rsp
	movzbl	-88(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1192
	leaq	.LC290(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	jmp	.L1193
.L1192:
	leaq	.LC109(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
.L1193:
	jmp	.Lepi_335
.L1151:
	movq	-8(%rbp), %rax
	addq	$56, %rax
	addq	$8, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	gen_expr_int
	addq	$8, %rsp
	addq	$8, %rsp
	jmp	.Lepi_335
.L1096:
	movq	-8(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1196
	movq	-8(%rbp), %rax
	addq	$16, %rax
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
	jne	.L1198
	movq	-8(%rbp), %rax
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
.L1198:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L1197
	movq	-8(%rbp), %rax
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
.L1197:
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
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	gen_addr
	addq	$8, %rsp
	addq	$8, %rsp
	jmp	.Lepi_335
.L1195:
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	gen_addr
	addq	$8, %rsp
	addq	$8, %rsp
	movq	-8(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	load_val_from_rax
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	.LC109(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	jmp	.Lepi_335
.L1097:
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	gen_addr
	addq	$8, %rsp
	addq	$8, %rsp
	movq	-8(%rbp), %rax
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
	testq	%rax, %rax
	je	.L1200
	movq	-8(%rbp), %rax
	addq	$56, %rax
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
	movq	-8(%rbp), %rax
	addq	$56, %rax
	addq	$20, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	addq	$56, %rax
	addq	$24, %rax
	movzbl	(%rax), %edx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	pushq	%rax
	movq	24(%rsp), %rdi
	movq	16(%rsp), %rsi
	movq	8(%rsp), %rdx
	movq	0(%rsp), %rcx
	movl	$0, %eax
	call	emit_bit_load
	addq	$32, %rsp
	jmp	.Lepi_335
.L1200:
	movq	-8(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1203
	movq	-8(%rbp), %rax
	addq	$16, %rax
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
	jne	.L1205
	movq	-8(%rbp), %rax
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
.L1205:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L1204
	movq	-8(%rbp), %rax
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
.L1204:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L1203:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1202
	jmp	.Lepi_335
.L1202:
	movq	-8(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	load_val_from_rax
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	.LC109(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	jmp	.Lepi_335
.L1098:
	movl	$0, %eax
	call	new_label
	addq	$0, %rsp
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -120(%rbp)
	movl	$0, %eax
	call	new_label
	addq	$0, %rsp
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -128(%rbp)
	movq	-8(%rbp), %rax
	addq	$56, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	gen_truth
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	.LC209(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	.LC248(%rip), %rax
	pushq	%rax
	movslq	-120(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	emit
	addq	$16, %rsp
	movq	-8(%rbp), %rax
	addq	$56, %rax
	addq	$8, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	gen_expr_int
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	.LC212(%rip), %rax
	pushq	%rax
	movslq	-128(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	emit
	addq	$16, %rsp
	leaq	.LC213(%rip), %rax
	pushq	%rax
	movslq	-120(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	emit
	addq	$16, %rsp
	movq	-8(%rbp), %rax
	addq	$56, %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	gen_expr_int
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	.LC213(%rip), %rax
	pushq	%rax
	movslq	-128(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	emit
	addq	$16, %rsp
	movq	-8(%rbp), %rax
	addq	$56, %rax
	addq	$8, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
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
	je	.L1208
	movq	-8(%rbp), %rax
	addq	$56, %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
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
.L1208:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1207
	movq	-8(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	convert_integer_rax
	addq	$8, %rsp
	addq	$8, %rsp
.L1207:
	jmp	.Lepi_335
.L1099:
	movq	-8(%rbp), %rax
	addq	$56, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	gen_expr_int
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	.LC294(%rip), %rax
	pushq	%rax
	movslq	g_va_named_gp(%rip), %rax
	pushq	%rax
	movq	$8, %rax
	movq	%rax, %rcx
	popq	%rax
	imulq	%rcx, %rax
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
	call	emit
	addq	$16, %rsp
	leaq	.LC295(%rip), %rax
	pushq	%rax
	movq	$48, %rax
	pushq	%rax
	movslq	g_va_named_flt(%rip), %rax
	pushq	%rax
	movq	$16, %rax
	movq	%rax, %rcx
	popq	%rax
	imulq	%rcx, %rax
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
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	emit
	addq	$16, %rsp
	movslq	g_incoming_frame_slot(%rip), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1209
	leaq	.LC296(%rip), %rax
	pushq	%rax
	movslq	g_incoming_frame_slot(%rip), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	emit
	addq	$16, %rsp
	leaq	.LC297(%rip), %rax
	pushq	%rax
	movq	$16, %rax
	pushq	%rax
	movslq	g_va_named_stack(%rip), %rax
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
	call	emit
	addq	$16, %rsp
	jmp	.L1210
.L1209:
	leaq	.LC298(%rip), %rax
	pushq	%rax
	movq	$16, %rax
	pushq	%rax
	movslq	g_va_named_stack(%rip), %rax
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
	call	emit
	addq	$16, %rsp
.L1210:
	leaq	.LC299(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	.LC298(%rip), %rax
	pushq	%rax
	movslq	g_va_save_off(%rip), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	emit
	addq	$16, %rsp
	leaq	.LC300(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	jmp	.Lepi_335
.L1100:
	movq	-8(%rbp), %rax
	addq	$56, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	gen_expr_int
	addq	$8, %rsp
	addq	$8, %rsp
	movl	$0, %eax
	call	new_label
	addq	$0, %rsp
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -136(%rbp)
	movl	$0, %eax
	call	new_label
	addq	$0, %rsp
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -144(%rbp)
	leaq	.LC193(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	.LC301(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	.LC302(%rip), %rax
	pushq	%rax
	movslq	-136(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	emit
	addq	$16, %rsp
	leaq	.LC303(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	.LC304(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	.LC305(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	.LC212(%rip), %rax
	pushq	%rax
	movslq	-144(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	emit
	addq	$16, %rsp
	leaq	.LC213(%rip), %rax
	pushq	%rax
	movslq	-136(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	emit
	addq	$16, %rsp
	leaq	.LC306(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	.LC307(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	.LC213(%rip), %rax
	pushq	%rax
	movslq	-144(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	emit
	addq	$16, %rsp
	movq	-8(%rbp), %rax
	addq	$24, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1211
	movq	-8(%rbp), %rax
	addq	$24, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	ty_is_signed
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, %rdx
	testq	%rdx, %rdx
	setne	%dl
	movzbq	%dl, %rdx
	movq	%rdx, %rax
	jmp	.L1212
.L1211:
	movq	$1, %rax
.L1212:
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, -152(%rbp)
	movq	-8(%rbp), %rax
	addq	$24, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	ty_size
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movabsq	$1, %rdx
	cmpq	%rdx, %rax
	je	.L1214
	movabsq	$2, %rdx
	cmpq	%rdx, %rax
	je	.L1215
	movabsq	$4, %rdx
	cmpq	%rdx, %rax
	je	.L1216
	jmp	.L1217
.L1214:
	leaq	.LC308(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	jmp	.L1213
.L1215:
	leaq	.LC309(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	jmp	.L1213
.L1216:
	movzbl	-152(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1218
	leaq	.LC310(%rip), %rax
	jmp	.L1219
.L1218:
	leaq	.LC311(%rip), %rax
.L1219:
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	jmp	.L1213
.L1217:
	leaq	.LC312(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	jmp	.L1213
.L1213:
	jmp	.Lepi_335
.L1101:
	movq	-8(%rbp), %rax
	addq	$56, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	gen_expr_int
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	.LC156(%rip), %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	addq	$56, %rax
	addq	$8, %rax
	movzbl	(%rax), %edx
	movq	%rdx, %rax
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
	call	emit
	addq	$16, %rsp
	jmp	.Lepi_335
.L1102:
	movq	-8(%rbp), %rax
	addq	$56, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	gen_expr_int
	addq	$8, %rsp
	addq	$8, %rsp
	movq	-8(%rbp), %rax
	addq	$56, %rax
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
	je	.L1221
	movl	$0, %eax
	call	new_label
	addq	$0, %rsp
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -160(%rbp)
	leaq	.LC209(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	.LC248(%rip), %rax
	pushq	%rax
	movslq	-160(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	emit
	addq	$16, %rsp
	leaq	.LC313(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	.LC213(%rip), %rax
	pushq	%rax
	movslq	-160(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	emit
	addq	$16, %rsp
.L1221:
	jmp	.Lepi_335
.L1103:
	movq	-8(%rbp), %rax
	addq	$56, %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1223
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	gen_atomic_compare_exchange
	addq	$8, %rsp
	addq	$8, %rsp
	jmp	.Lepi_335
.L1223:
	movq	-8(%rbp), %rax
	addq	$56, %rax
	addq	$28, %rax
	movzbl	(%rax), %edx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1225
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	gen_atomic_exchange
	addq	$8, %rsp
	addq	$8, %rsp
	jmp	.Lepi_335
.L1225:
	movq	-8(%rbp), %rax
	addq	$56, %rax
	addq	$24, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -168(%rbp)
	movslq	-168(%rbp), %rax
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
	jne	.L1229
	movslq	-168(%rbp), %rax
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
.L1229:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L1228
	movslq	-168(%rbp), %rax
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
.L1228:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1227
	movq	-8(%rbp), %rax
	pushq	%rax
	movslq	-168(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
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
	call	gen_atomic_integer_update
	addq	$8, %rsp
	addq	$24, %rsp
	jmp	.Lepi_335
.L1227:
	movq	-8(%rbp), %rax
	addq	$56, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	gen_expr_int
	addq	$8, %rsp
	addq	$8, %rsp
	movl	$0, %eax
	call	sp_push_rax
	addq	$0, %rsp
	movq	-8(%rbp), %rax
	addq	$56, %rax
	addq	$8, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	gen_expr_int
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	.LC3(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	sp_pop_reg
	addq	$8, %rsp
	addq	$8, %rsp
	movslq	-168(%rbp), %rax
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
	je	.L1231
	leaq	.LC285(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
.L1231:
	movq	-8(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	gen_atomic_fetch_add
	addq	$8, %rsp
	addq	$8, %rsp
	jmp	.Lepi_335
.L1104:
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	gen_call
	addq	$8, %rsp
	addq	$8, %rsp
	movq	-8(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	convert_integer_rax
	addq	$8, %rsp
	addq	$8, %rsp
	jmp	.Lepi_335
.L1105:
	movq	-8(%rbp), %rax
	addq	$56, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -176(%rbp)
	movslq	-176(%rbp), %rax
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
	je	.L1233
	movq	-8(%rbp), %rax
	addq	$56, %rax
	addq	$8, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	gen_expr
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
	call	gen_expr_int
	addq	$8, %rsp
	addq	$8, %rsp
	jmp	.Lepi_335
.L1233:
	movslq	-176(%rbp), %rax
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
	jne	.L1236
	movslq	-176(%rbp), %rax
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
.L1236:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1235
	movl	$0, %eax
	call	new_label
	addq	$0, %rsp
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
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
	call	gen_truth
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	.LC209(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	movslq	-176(%rbp), %rax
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
	je	.L1237
	leaq	.LC248(%rip), %rax
	jmp	.L1238
.L1237:
	leaq	.LC271(%rip), %rax
.L1238:
	pushq	%rax
	movslq	-184(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	emit
	addq	$16, %rsp
	movq	-8(%rbp), %rax
	addq	$56, %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	gen_truth
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	.LC213(%rip), %rax
	pushq	%rax
	movslq	-184(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	emit
	addq	$16, %rsp
	jmp	.Lepi_335
.L1235:
	movslq	-176(%rbp), %rax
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
	je	.L1241
	movslq	-176(%rbp), %rax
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
.L1241:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1240
	movslq	-176(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	compound_base_op
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -192(%rbp)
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
	je	.L1243
	movq	-8(%rbp), %rax
	addq	$56, %rax
	addq	$24, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	is_flt_ty
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, %rdx
	testq	%rdx, %rdx
	setne	%dl
	movzbq	%dl, %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, -200(%rbp)
	movq	-8(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	addq	$9, %rax
	movzbl	(%rax), %edx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1246
	movzbl	-200(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L1249
	movslq	-192(%rbp), %rax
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
	testq	%rax, %rax
	je	.L1250
	movslq	-192(%rbp), %rax
	pushq	%rax
	movq	$12, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setne	%al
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
	testq	%rax, %rax
	jne	.L1248
	movq	-8(%rbp), %rax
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
.L1248:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L1247
	movq	-8(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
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
.L1247:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L1246:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1245
	movq	-8(%rbp), %rax
	pushq	%rax
	movslq	-192(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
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
	call	gen_atomic_integer_update
	addq	$8, %rsp
	addq	$24, %rsp
	jmp	.Lepi_335
.L1245:
	movzbl	-200(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1252
	movq	-8(%rbp), %rax
	pushq	%rax
	movslq	-192(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	gen_mixed_compound_assignment
	addq	$16, %rsp
	jmp	.Lepi_335
.L1252:
.L1243:
	movslq	-192(%rbp), %rax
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
	jne	.L1257
	movslq	-192(%rbp), %rax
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
.L1257:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1256
	movq	-8(%rbp), %rax
	addq	$56, %rax
	addq	$8, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L1256:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1255
	movq	-8(%rbp), %rax
	addq	$56, %rax
	addq	$8, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	addq	$9, %rax
	movzbl	(%rax), %edx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L1255:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1254
	movq	-8(%rbp), %rax
	addq	$56, %rax
	addq	$8, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	gen_addr
	addq	$8, %rsp
	addq	$8, %rsp
	movl	$0, %eax
	call	sp_push_rax
	addq	$0, %rsp
	movq	-8(%rbp), %rax
	addq	$56, %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	gen_expr_int
	addq	$8, %rsp
	addq	$8, %rsp
	movq	-8(%rbp), %rax
	addq	$56, %rax
	addq	$8, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, -208(%rbp)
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
	testq	%rax, %rax
	je	.L1259
	movq	-208(%rbp), %rax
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
	testq	%rax, %rax
	je	.L1260
	movq	-208(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	leaq	.LC2(%rip), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	gen_array_size
	addq	$16, %rsp
	leaq	.LC314(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	jmp	.L1261
.L1260:
	leaq	.LC315(%rip), %rax
	pushq	%rax
	movq	-208(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	movl	$0, %eax
	call	ty_size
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
	call	emit
	addq	$16, %rsp
.L1261:
.L1259:
	leaq	.LC3(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	sp_pop_reg
	addq	$8, %rsp
	addq	$8, %rsp
	movslq	-192(%rbp), %rax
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
	je	.L1263
	leaq	.LC285(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
.L1263:
	leaq	.LC257(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	movq	-208(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	gen_atomic_fetch_add
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	.LC316(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	movq	-208(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	convert_integer_rax
	addq	$8, %rsp
	addq	$8, %rsp
	jmp	.Lepi_335
.L1254:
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
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1266
	movq	-8(%rbp), %rax
	addq	$56, %rax
	addq	$8, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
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
.L1266:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1265
	movq	-8(%rbp), %rax
	addq	$56, %rax
	addq	$8, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	gen_addr
	addq	$8, %rsp
	addq	$8, %rsp
	movl	$0, %eax
	call	sp_push_rax
	addq	$0, %rsp
	leaq	.LC273(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	movq	-8(%rbp), %rax
	addq	$56, %rax
	addq	$8, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	addq	$56, %rax
	addq	$32, %rax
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
	addq	$56, %rax
	addq	$16, %rax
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
	addq	$56, %rax
	addq	$20, %rax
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
	addq	$56, %rax
	addq	$24, %rax
	movzbl	(%rax), %edx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	pushq	%rax
	movq	24(%rsp), %rdi
	movq	16(%rsp), %rsi
	movq	8(%rsp), %rdx
	movq	0(%rsp), %rcx
	movl	$0, %eax
	call	emit_bit_load
	addq	$32, %rsp
	movl	$0, %eax
	call	sp_push_rax
	addq	$0, %rsp
	movq	-8(%rbp), %rax
	addq	$56, %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	gen_expr_int
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	.LC62(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	.LC58(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	sp_pop_reg
	addq	$8, %rsp
	addq	$8, %rsp
	movslq	-192(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	arith_bin_op
	addq	$16, %rsp
	leaq	.LC108(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	.LC58(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	sp_pop_reg
	addq	$8, %rsp
	addq	$8, %rsp
	movq	-8(%rbp), %rax
	addq	$56, %rax
	addq	$8, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	addq	$56, %rax
	addq	$32, %rax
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
	addq	$56, %rax
	addq	$16, %rax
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
	addq	$56, %rax
	addq	$20, %rax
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
	call	emit_bit_store_rdx
	addq	$8, %rsp
	addq	$24, %rsp
	jmp	.Lepi_335
.L1265:
	movq	-8(%rbp), %rax
	addq	$56, %rax
	addq	$8, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	gen_addr
	addq	$8, %rsp
	addq	$8, %rsp
	movl	$0, %eax
	call	sp_push_rax
	addq	$0, %rsp
	movq	-8(%rbp), %rax
	addq	$56, %rax
	addq	$8, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	load_val_from_rax
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	.LC2(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	sp_push_reg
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
	call	gen_expr_int
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	.LC62(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	.LC58(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	sp_pop_reg
	addq	$8, %rsp
	addq	$8, %rsp
	movq	-8(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1270
	movq	-8(%rbp), %rax
	addq	$16, %rax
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
.L1270:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1269
	movslq	-192(%rbp), %rax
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
	jne	.L1271
	movslq	-192(%rbp), %rax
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
.L1271:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L1269:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1267
	movslq	-192(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	addq	$56, %rax
	addq	$8, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	addq	$56, %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	gen_pointer_arithmetic
	addq	$8, %rsp
	addq	$24, %rsp
	jmp	.L1268
.L1267:
	movq	-8(%rbp), %rax
	pushq	%rax
	movslq	-192(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	gen_integer_arithmetic
	addq	$8, %rsp
	addq	$24, %rsp
.L1268:
	leaq	.LC108(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	.LC58(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	sp_pop_reg
	addq	$8, %rsp
	addq	$8, %rsp
	movq	-8(%rbp), %rax
	addq	$56, %rax
	addq	$8, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	convert_integer_rdx
	addq	$8, %rsp
	addq	$8, %rsp
	movq	-8(%rbp), %rax
	addq	$56, %rax
	addq	$8, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	leaq	.LC2(%rip), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	store_val_to_rax_addr
	addq	$16, %rsp
	leaq	.LC109(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	jmp	.Lepi_335
.L1240:
	movslq	-176(%rbp), %rax
	pushq	%rax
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
	je	.L1273
	movq	-8(%rbp), %rax
	addq	$56, %rax
	addq	$8, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1276
	movq	-8(%rbp), %rax
	addq	$56, %rax
	addq	$8, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	addq	$16, %rax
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
.L1276:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1275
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
	leaq	.LC317(%rip), %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	diag_error
	addq	$8, %rsp
	addq	$24, %rsp
	jmp	.Lepi_335
.L1275:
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
	sete	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1279
	movq	-8(%rbp), %rax
	addq	$56, %rax
	addq	$8, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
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
.L1279:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1278
	movq	-8(%rbp), %rax
	addq	$56, %rax
	addq	$8, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	gen_addr
	addq	$8, %rsp
	addq	$8, %rsp
	movl	$0, %eax
	call	sp_push_rax
	addq	$0, %rsp
	movq	-8(%rbp), %rax
	addq	$56, %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	gen_expr_int
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	.LC108(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	.LC58(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	sp_pop_reg
	addq	$8, %rsp
	addq	$8, %rsp
	movq	-8(%rbp), %rax
	addq	$56, %rax
	addq	$8, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	addq	$56, %rax
	addq	$32, %rax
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
	addq	$56, %rax
	addq	$16, %rax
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
	addq	$56, %rax
	addq	$20, %rax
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
	call	emit_bit_store_rdx
	addq	$8, %rsp
	addq	$24, %rsp
	jmp	.Lepi_335
.L1278:
	movq	-8(%rbp), %rax
	addq	$56, %rax
	addq	$8, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1282
	movq	-8(%rbp), %rax
	addq	$56, %rax
	addq	$8, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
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
	jne	.L1283
	movq	-8(%rbp), %rax
	addq	$56, %rax
	addq	$8, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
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
.L1283:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L1282:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1281
	movq	-8(%rbp), %rax
	addq	$56, %rax
	addq	$8, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	gen_addr
	addq	$8, %rsp
	addq	$8, %rsp
	movl	$0, %eax
	call	sp_push_rax
	addq	$0, %rsp
	movq	-8(%rbp), %rax
	addq	$56, %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	gen_expr_int
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	.LC318(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	.LC58(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	sp_pop_reg
	addq	$8, %rsp
	addq	$8, %rsp
	movq	-8(%rbp), %rax
	addq	$56, %rax
	addq	$8, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	ty_size
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -216(%rbp)
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -224(%rbp)
.L1284:
	movslq	-224(%rbp), %rax
	pushq	%rax
	movq	$8, %rax
	movq	%rax, %rcx
	popq	%rax
	addq	%rcx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movslq	-216(%rbp), %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setle	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1285
	leaq	.LC319(%rip), %rax
	pushq	%rax
	movslq	-224(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	emit
	addq	$16, %rsp
	leaq	.LC320(%rip), %rax
	pushq	%rax
	movslq	-224(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	emit
	addq	$16, %rsp
.L1286:
	leaq	-224(%rbp), %rax
	pushq	%rax
	movslq	(%rax), %rdx
	pushq	%rdx
	movq	$8, %rax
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
	jmp	.L1284
.L1285:
	movslq	-216(%rbp), %rax
	pushq	%rax
	movq	$8, %rax
	movq	%rax, %rcx
	popq	%rax
	cqto
	idivq	%rcx
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$8, %rax
	movq	%rax, %rcx
	popq	%rax
	imulq	%rcx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -232(%rbp)
.L1287:
	movslq	-232(%rbp), %rax
	pushq	%rax
	movslq	-216(%rbp), %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setl	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1288
	leaq	.LC321(%rip), %rax
	pushq	%rax
	movslq	-232(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	emit
	addq	$16, %rsp
	leaq	.LC322(%rip), %rax
	pushq	%rax
	movslq	-232(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	emit
	addq	$16, %rsp
.L1289:
	leaq	-232(%rbp), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
	jmp	.L1287
.L1288:
	jmp	.Lepi_335
.L1281:
	movq	-8(%rbp), %rax
	addq	$56, %rax
	addq	$8, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	gen_addr
	addq	$8, %rsp
	addq	$8, %rsp
	movl	$0, %eax
	call	sp_push_rax
	addq	$0, %rsp
	movq	-8(%rbp), %rax
	addq	$56, %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	addq	$56, %rax
	addq	$8, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	gen_integer_conversion
	addq	$16, %rsp
	leaq	.LC108(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	.LC58(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	sp_pop_reg
	addq	$8, %rsp
	addq	$8, %rsp
	movq	-8(%rbp), %rax
	addq	$56, %rax
	addq	$8, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	leaq	.LC2(%rip), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	store_val_to_rax_addr
	addq	$16, %rsp
	leaq	.LC109(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	jmp	.Lepi_335
.L1273:
	movslq	-176(%rbp), %rax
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
	jne	.L1296
	movslq	-176(%rbp), %rax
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
.L1296:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L1295
	movslq	-176(%rbp), %rax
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
.L1295:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L1294
	movslq	-176(%rbp), %rax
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
.L1294:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L1293
	movslq	-176(%rbp), %rax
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
.L1293:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L1292
	movslq	-176(%rbp), %rax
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
.L1292:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1291
	movq	-8(%rbp), %rax
	addq	$56, %rax
	addq	$8, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, -240(%rbp)
	movq	-8(%rbp), %rax
	addq	$56, %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, -248(%rbp)
	movq	-240(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	is_flt_ty
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, %rdx
	testq	%rdx, %rdx
	setne	%dl
	movzbq	%dl, %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L1301
	movq	-248(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	is_flt_ty
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, %rdx
	testq	%rdx, %rdx
	setne	%dl
	movzbq	%dl, %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L1301:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1300
	movq	-240(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	is_cplx_ty
	addq	$8, %rsp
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
.L1300:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1299
	movq	-248(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	is_cplx_ty
	addq	$8, %rsp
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
.L1299:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1298
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	gen_floating_comparison
	addq	$8, %rsp
	addq	$8, %rsp
	jmp	.Lepi_335
.L1298:
	movq	-240(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	is_pointer_operand
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, %rdx
	testq	%rdx, %rdx
	setne	%dl
	movzbq	%dl, %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L1304
	movq	-248(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	is_pointer_operand
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, %rdx
	testq	%rdx, %rdx
	setne	%dl
	movzbq	%dl, %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L1304:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L1303
	movq	-240(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1305
	movq	-240(%rbp), %rax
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
.L1305:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L1303:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L1302
	movq	-248(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1306
	movq	-248(%rbp), %rax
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
.L1306:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L1302:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, -256(%rbp)
	movq	-8(%rbp), %rax
	addq	$56, %rax
	addq	$8, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	gen_expr_int
	addq	$8, %rsp
	addq	$8, %rsp
	movl	$0, %eax
	call	sp_push_rax
	addq	$0, %rsp
	movq	-8(%rbp), %rax
	addq	$56, %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	gen_expr_int
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	.LC62(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	.LC58(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	sp_pop_reg
	addq	$8, %rsp
	addq	$8, %rsp
	movq	-8(%rbp), %rax
	addq	$56, %rax
	addq	$24, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, -264(%rbp)
	movq	-264(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1308
	movq	-264(%rbp), %rax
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
	je	.L1310
	leaq	.LC136(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	.LC137(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
.L1310:
	movq	-264(%rbp), %rax
	pushq	%rax
	leaq	.LC58(%rip), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	normalize_bitint
	addq	$16, %rsp
	movq	-264(%rbp), %rax
	pushq	%rax
	leaq	.LC3(%rip), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	normalize_bitint
	addq	$16, %rsp
	leaq	-256(%rbp), %rax
	pushq	%rax
	movq	-264(%rbp), %rax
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
	movq	%rax, %rdx
	popq	%rax
	movb	%dl, (%rax)
	movq	%rdx, %rax
.L1308:
	movslq	-176(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movzbl	-256(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	gen_cmp
	addq	$16, %rsp
	jmp	.Lepi_335
.L1291:
	movq	-8(%rbp), %rax
	addq	$56, %rax
	addq	$8, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	gen_expr_int
	addq	$8, %rsp
	addq	$8, %rsp
	movl	$0, %eax
	call	sp_push_rax
	addq	$0, %rsp
	movq	-8(%rbp), %rax
	addq	$56, %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	gen_expr_int
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	.LC62(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	.LC58(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	sp_pop_reg
	addq	$8, %rsp
	addq	$8, %rsp
	movq	-8(%rbp), %rax
	addq	$56, %rax
	addq	$8, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, -272(%rbp)
	movq	-8(%rbp), %rax
	addq	$56, %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, -280(%rbp)
	movslq	-176(%rbp), %rax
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
	jne	.L1314
	movslq	-176(%rbp), %rax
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
.L1314:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1313
	movq	-272(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	is_pointer_operand
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, %rdx
	testq	%rdx, %rdx
	setne	%dl
	movzbq	%dl, %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L1315
	movq	-280(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	is_pointer_operand
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, %rdx
	testq	%rdx, %rdx
	setne	%dl
	movzbq	%dl, %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L1315:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L1313:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1311
	movslq	-176(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-272(%rbp), %rax
	pushq	%rax
	movq	-280(%rbp), %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	gen_pointer_arithmetic
	addq	$8, %rsp
	addq	$24, %rsp
	jmp	.L1312
.L1311:
	movq	-8(%rbp), %rax
	pushq	%rax
	movslq	-176(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	gen_integer_arithmetic
	addq	$8, %rsp
	addq	$24, %rsp
.L1312:
	jmp	.Lepi_335
.L1106:
	leaq	.LC323(%rip), %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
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
	call	emit
	addq	$16, %rsp
	jmp	.Lepi_335
.L1081:
.Lepi_335:
	leave
	ret
	.size	gen_expr_int, .-gen_expr_int
	.text
	.type	gen_real_arithmetic, @function
gen_real_arithmetic:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$32, %rsp
	movq	%rdi, %rax
	movq	%rax, -8(%rbp)
	movq	%rsi, %rax
	movq	%rax, -16(%rbp)
	movslq	-8(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movabsq	$11, %rdx
	cmpq	%rdx, %rax
	je	.L1317
	movabsq	$12, %rdx
	cmpq	%rdx, %rax
	je	.L1318
	movabsq	$13, %rdx
	cmpq	%rdx, %rax
	je	.L1319
	movabsq	$14, %rdx
	cmpq	%rdx, %rax
	je	.L1320
	jmp	.L1321
.L1317:
	leaq	-24(%rbp), %rax
	pushq	%rax
	movzbl	-16(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1322
	leaq	.LC324(%rip), %rax
	jmp	.L1323
.L1322:
	leaq	.LC325(%rip), %rax
.L1323:
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	jmp	.L1316
.L1318:
	leaq	-24(%rbp), %rax
	pushq	%rax
	movzbl	-16(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1324
	leaq	.LC326(%rip), %rax
	jmp	.L1325
.L1324:
	leaq	.LC327(%rip), %rax
.L1325:
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	jmp	.L1316
.L1319:
	leaq	-24(%rbp), %rax
	pushq	%rax
	movzbl	-16(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1326
	leaq	.LC328(%rip), %rax
	jmp	.L1327
.L1326:
	leaq	.LC329(%rip), %rax
.L1327:
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	jmp	.L1316
.L1320:
	leaq	-24(%rbp), %rax
	pushq	%rax
	movzbl	-16(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1328
	leaq	.LC330(%rip), %rax
	jmp	.L1329
.L1328:
	leaq	.LC331(%rip), %rax
.L1329:
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	jmp	.L1316
.L1321:
	jmp	.Lepi_336
.L1316:
	movzbl	-16(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1331
	leaq	.LC147(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	.LC332(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
.L1331:
	leaq	.LC333(%rip), %rax
	pushq	%rax
	movq	-24(%rbp), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	emit
	addq	$16, %rsp
	movzbl	-16(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1333
	leaq	.LC71(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
.L1333:
.Lepi_336:
	leave
	ret
	.size	gen_real_arithmetic, .-gen_real_arithmetic
	.text
	.type	gen_atomic_real_update, @function
gen_atomic_real_update:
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
	movq	-8(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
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
	movq	%rax, -48(%rbp)
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	gen_addr
	addq	$8, %rsp
	addq	$8, %rsp
	movl	$0, %eax
	call	sp_push_rax
	addq	$0, %rsp
	movq	-16(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1334
	movq	-16(%rbp), %rax
	pushq	%rax
	movzbl	-32(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	gen_real_operand
	addq	$16, %rsp
	leaq	.LC256(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	jmp	.L1335
.L1334:
	leaq	.LC334(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	.LC335(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
.L1335:
	leaq	.LC3(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	sp_pop_reg
	addq	$8, %rsp
	addq	$8, %rsp
	movl	$0, %eax
	call	new_label
	addq	$0, %rsp
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -56(%rbp)
	leaq	.LC213(%rip), %rax
	pushq	%rax
	movslq	-56(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	emit
	addq	$16, %rsp
	movzbl	-48(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1336
	leaq	.LC336(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	.LC337(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	.LC71(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	jmp	.L1337
.L1336:
	leaq	.LC338(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	.LC339(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
.L1337:
	movzbl	-40(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1339
	leaq	.LC340(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
.L1339:
	leaq	.LC266(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	movslq	-24(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movzbl	-32(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	gen_real_arithmetic
	addq	$16, %rsp
	movzbl	-48(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1340
	leaq	.LC147(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	.LC341(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	.LC342(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	jmp	.L1341
.L1340:
	leaq	.LC343(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	.LC344(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
.L1341:
	leaq	.LC271(%rip), %rax
	pushq	%rax
	movslq	-56(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	emit
	addq	$16, %rsp
	movzbl	-40(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1342
	leaq	.LC345(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	jmp	.L1343
.L1342:
	movzbl	-48(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1345
	leaq	.LC71(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
.L1345:
.L1343:
.Lepi_337:
	leave
	ret
	.size	gen_atomic_real_update, .-gen_atomic_real_update
	.text
	.type	gen_expr_flt, @function
gen_expr_flt:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$128, %rsp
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
	je	.L1347
	leaq	.LC346(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	jmp	.Lepi_338
.L1347:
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
	je	.L1349
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	gen_real_operand
	addq	$16, %rsp
	jmp	.Lepi_338
.L1349:
	movq	-8(%rbp), %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movabsq	$26, %rdx
	cmpq	%rdx, %rax
	je	.L1351
	movabsq	$9, %rdx
	cmpq	%rdx, %rax
	je	.L1352
	movabsq	$21, %rdx
	cmpq	%rdx, %rax
	je	.L1353
	movabsq	$1, %rdx
	cmpq	%rdx, %rax
	je	.L1354
	movabsq	$4, %rdx
	cmpq	%rdx, %rax
	je	.L1355
	movabsq	$23, %rdx
	cmpq	%rdx, %rax
	je	.L1356
	movabsq	$24, %rdx
	cmpq	%rdx, %rax
	je	.L1357
	movabsq	$12, %rdx
	cmpq	%rdx, %rax
	je	.L1358
	movabsq	$13, %rdx
	cmpq	%rdx, %rax
	je	.L1359
	movabsq	$7, %rdx
	cmpq	%rdx, %rax
	je	.L1360
	movabsq	$8, %rdx
	cmpq	%rdx, %rax
	je	.L1361
	movabsq	$10, %rdx
	cmpq	%rdx, %rax
	je	.L1362
	movabsq	$11, %rdx
	cmpq	%rdx, %rax
	je	.L1363
	movabsq	$6, %rdx
	cmpq	%rdx, %rax
	je	.L1364
	jmp	.L1365
.L1351:
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	gen_atomic_exchange
	addq	$8, %rsp
	addq	$8, %rsp
	jmp	.Lepi_338
.L1352:
	movq	-8(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1368
	movq	-8(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	is_flt_ty
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, %rdx
	testq	%rdx, %rdx
	setne	%dl
	movzbq	%dl, %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L1368:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1367
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	gen_call
	addq	$8, %rsp
	addq	$8, %rsp
	jmp	.Lepi_338
.L1367:
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	gen_expr_int
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	.LC347(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	jmp	.Lepi_338
.L1353:
	movq	-8(%rbp), %rax
	addq	$56, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	gen_expr_int
	addq	$8, %rsp
	addq	$8, %rsp
	movl	$0, %eax
	call	new_label
	addq	$0, %rsp
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -16(%rbp)
	movl	$0, %eax
	call	new_label
	addq	$0, %rsp
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -24(%rbp)
	leaq	.LC348(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	.LC349(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	.LC302(%rip), %rax
	pushq	%rax
	movslq	-16(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	emit
	addq	$16, %rsp
	leaq	.LC303(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	.LC304(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	.LC350(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	.LC212(%rip), %rax
	pushq	%rax
	movslq	-24(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	emit
	addq	$16, %rsp
	leaq	.LC213(%rip), %rax
	pushq	%rax
	movslq	-16(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	emit
	addq	$16, %rsp
	leaq	.LC306(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	.LC307(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	.LC213(%rip), %rax
	pushq	%rax
	movslq	-24(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	emit
	addq	$16, %rsp
	movq	-8(%rbp), %rax
	addq	$24, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1371
	movq	-8(%rbp), %rax
	addq	$24, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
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
.L1371:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1369
	leaq	.LC351(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	jmp	.L1370
.L1369:
	leaq	.LC352(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
.L1370:
	jmp	.Lepi_338
.L1354:
	movq	-8(%rbp), %rax
	addq	$56, %rax
	movsd	(%rax), %xmm0
	leaq	-32(%rbp), %rax
	movsd	%xmm0, (%rax)
	leaq	-40(%rbp), %rax
	pushq	%rax
	leaq	-32(%rbp), %rax
	pushq	%rax
	movq	$8, %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	memcpy
	addq	$8, %rsp
	addq	$24, %rsp
	movl	$0, %eax
	call	new_label
	addq	$0, %rsp
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -48(%rbp)
	leaq	.LC9(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	.LC353(%rip), %rax
	pushq	%rax
	movslq	-48(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	emit
	addq	$16, %rsp
	leaq	.LC34(%rip), %rax
	pushq	%rax
	movq	-40(%rbp), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	emit
	addq	$16, %rsp
	leaq	.LC18(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	.LC354(%rip), %rax
	pushq	%rax
	movslq	-48(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	emit
	addq	$16, %rsp
	jmp	.Lepi_338
.L1355:
	movq	-8(%rbp), %rax
	addq	$56, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	addq	$48, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	gen_addr_slot
	addq	$16, %rsp
	movq	-8(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	load_val_from_rax
	addq	$8, %rsp
	addq	$8, %rsp
	jmp	.Lepi_338
.L1356:
.L1357:
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	gen_expr_cplx
	addq	$8, %rsp
	addq	$8, %rsp
	jmp	.Lepi_338
.L1358:
	movq	-8(%rbp), %rax
	addq	$56, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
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
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	gen_real_operand
	addq	$16, %rsp
	jmp	.Lepi_338
.L1359:
	movq	$8, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -56(%rbp)
	movq	-8(%rbp), %rax
	addq	$24, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1373
	leaq	-56(%rbp), %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	addq	$24, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	movl	$0, %eax
	call	ty_size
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
.L1373:
	leaq	.LC282(%rip), %rax
	pushq	%rax
	movslq	-56(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	emit
	addq	$16, %rsp
	leaq	.LC347(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	jmp	.Lepi_338
.L1360:
	movq	-8(%rbp), %rax
	addq	$56, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -64(%rbp)
	movslq	-64(%rbp), %rax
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
	jne	.L1378
	movslq	-64(%rbp), %rax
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
.L1378:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L1377
	movslq	-64(%rbp), %rax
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
.L1377:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L1376
	movslq	-64(%rbp), %rax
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
.L1376:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1375
	movslq	-64(%rbp), %rax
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
	testq	%rax, %rax
	jne	.L1379
	movslq	-64(%rbp), %rax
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
.L1379:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, -72(%rbp)
	movslq	-64(%rbp), %rax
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
	jne	.L1380
	movslq	-64(%rbp), %rax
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
.L1380:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, -80(%rbp)
	movq	-8(%rbp), %rax
	addq	$56, %rax
	addq	$8, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	addq	$9, %rax
	movzbl	(%rax), %edx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1382
	movq	-8(%rbp), %rax
	addq	$56, %rax
	addq	$8, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$0, %rax
	pushq	%rax
	movzbl	-80(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1383
	movq	$11, %rax
	jmp	.L1384
.L1383:
	movq	$12, %rax
.L1384:
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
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
	pushq	%rax
	movzbl	-72(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	pushq	%rax
	movq	32(%rsp), %rdi
	movq	24(%rsp), %rsi
	movq	16(%rsp), %rdx
	movq	8(%rsp), %rcx
	movq	0(%rsp), %r8
	subq	$8, %rsp
	movl	$0, %eax
	call	gen_atomic_real_update
	addq	$8, %rsp
	addq	$40, %rsp
	jmp	.Lepi_338
.L1382:
	movq	-8(%rbp), %rax
	addq	$56, %rax
	addq	$8, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	gen_addr
	addq	$8, %rsp
	addq	$8, %rsp
	movq	-8(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	load_val_from_rax
	addq	$8, %rsp
	addq	$8, %rsp
	movzbl	-72(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1386
	leaq	.LC340(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
.L1386:
	leaq	.LC334(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	.LC236(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	movzbl	-80(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1387
	movq	$11, %rax
	jmp	.L1388
.L1387:
	movq	$12, %rax
.L1388:
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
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
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	gen_real_arithmetic
	addq	$16, %rsp
	movq	-8(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	leaq	.LC2(%rip), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	store_val_to_rax_addr
	addq	$16, %rsp
	movzbl	-72(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1390
	leaq	.LC345(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
.L1390:
	jmp	.Lepi_338
.L1375:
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
	testq	%rax, %rax
	je	.L1392
	movq	-8(%rbp), %rax
	addq	$56, %rax
	addq	$8, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	gen_expr_flt
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	.LC355(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	.LC356(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	jmp	.Lepi_338
.L1392:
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
	testq	%rax, %rax
	je	.L1394
	movq	-8(%rbp), %rax
	addq	$56, %rax
	addq	$8, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	gen_expr_int
	addq	$8, %rsp
	addq	$8, %rsp
	movq	-8(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	load_val_from_rax
	addq	$8, %rsp
	addq	$8, %rsp
	jmp	.Lepi_338
.L1394:
	movq	-8(%rbp), %rax
	addq	$56, %rax
	addq	$8, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	gen_expr_flt
	addq	$8, %rsp
	addq	$8, %rsp
	jmp	.Lepi_338
.L1361:
	movl	$0, %eax
	call	new_label
	addq	$0, %rsp
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -88(%rbp)
	movl	$0, %eax
	call	new_label
	addq	$0, %rsp
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -96(%rbp)
	movq	-8(%rbp), %rax
	addq	$56, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	gen_truth
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	.LC209(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	.LC248(%rip), %rax
	pushq	%rax
	movslq	-88(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	emit
	addq	$16, %rsp
	movq	-8(%rbp), %rax
	addq	$56, %rax
	addq	$8, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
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
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	gen_real_operand
	addq	$16, %rsp
	leaq	.LC212(%rip), %rax
	pushq	%rax
	movslq	-96(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	emit
	addq	$16, %rsp
	leaq	.LC213(%rip), %rax
	pushq	%rax
	movslq	-88(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	emit
	addq	$16, %rsp
	movq	-8(%rbp), %rax
	addq	$56, %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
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
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	gen_real_operand
	addq	$16, %rsp
	leaq	.LC213(%rip), %rax
	pushq	%rax
	movslq	-96(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	emit
	addq	$16, %rsp
	jmp	.Lepi_338
.L1362:
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	gen_addr
	addq	$8, %rsp
	addq	$8, %rsp
	movq	-8(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	load_val_from_rax
	addq	$8, %rsp
	addq	$8, %rsp
	jmp	.Lepi_338
.L1363:
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	gen_addr
	addq	$8, %rsp
	addq	$8, %rsp
	movq	-8(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	load_val_from_rax
	addq	$8, %rsp
	addq	$8, %rsp
	jmp	.Lepi_338
.L1364:
	movq	-8(%rbp), %rax
	addq	$56, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -104(%rbp)
	movslq	-104(%rbp), %rax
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
	je	.L1396
	movq	-8(%rbp), %rax
	addq	$56, %rax
	addq	$8, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	gen_expr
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
	call	gen_expr_flt
	addq	$8, %rsp
	addq	$8, %rsp
	jmp	.Lepi_338
.L1396:
	movslq	-104(%rbp), %rax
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
	je	.L1399
	movslq	-104(%rbp), %rax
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
.L1399:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1398
	movslq	-104(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	compound_base_op
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -112(%rbp)
	movq	-8(%rbp), %rax
	addq	$56, %rax
	addq	$24, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1400
	movq	-8(%rbp), %rax
	addq	$56, %rax
	addq	$24, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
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
.L1400:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, -120(%rbp)
	movq	-8(%rbp), %rax
	addq	$56, %rax
	addq	$8, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	addq	$9, %rax
	movzbl	(%rax), %edx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1402
	movq	-8(%rbp), %rax
	addq	$56, %rax
	addq	$8, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	addq	$56, %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movslq	-112(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movzbl	-120(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	pushq	%rax
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	pushq	%rax
	movq	32(%rsp), %rdi
	movq	24(%rsp), %rsi
	movq	16(%rsp), %rdx
	movq	8(%rsp), %rcx
	movq	0(%rsp), %r8
	subq	$8, %rsp
	movl	$0, %eax
	call	gen_atomic_real_update
	addq	$8, %rsp
	addq	$40, %rsp
	jmp	.Lepi_338
.L1402:
	movq	-8(%rbp), %rax
	addq	$56, %rax
	addq	$8, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	gen_addr
	addq	$8, %rsp
	addq	$8, %rsp
	movl	$0, %eax
	call	sp_push_rax
	addq	$0, %rsp
	movq	-8(%rbp), %rax
	addq	$56, %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movzbl	-120(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	gen_real_operand
	addq	$16, %rsp
	leaq	.LC357(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	.LC58(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	sp_pop_reg
	addq	$8, %rsp
	addq	$8, %rsp
	movq	-8(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	load_val_from_rax
	addq	$8, %rsp
	addq	$8, %rsp
	movslq	-112(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movzbl	-120(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	gen_real_arithmetic
	addq	$16, %rsp
	movq	-8(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	leaq	.LC2(%rip), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	store_val_to_rax_addr
	addq	$16, %rsp
	jmp	.Lepi_338
.L1398:
	movslq	-104(%rbp), %rax
	pushq	%rax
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
	je	.L1404
	movq	-8(%rbp), %rax
	addq	$56, %rax
	addq	$8, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	gen_addr
	addq	$8, %rsp
	addq	$8, %rsp
	movl	$0, %eax
	call	sp_push_rax
	addq	$0, %rsp
	movq	-8(%rbp), %rax
	addq	$56, %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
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
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	gen_real_operand
	addq	$16, %rsp
	leaq	.LC58(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	sp_pop_reg
	addq	$8, %rsp
	addq	$8, %rsp
	movq	-8(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	leaq	.LC2(%rip), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	store_val_to_rax_addr
	addq	$16, %rsp
	jmp	.Lepi_338
.L1404:
	movq	-8(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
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
	movq	%rax, -128(%rbp)
	movq	-8(%rbp), %rax
	addq	$56, %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movzbl	-128(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	gen_real_operand
	addq	$16, %rsp
	leaq	.LC218(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	g_sp_depth(%rip), %rax
	pushq	%rax
	movslq	(%rax), %rdx
	pushq	%rdx
	movq	$16, %rax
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
	leaq	.LC219(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	movq	-8(%rbp), %rax
	addq	$56, %rax
	addq	$8, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movzbl	-128(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	gen_real_operand
	addq	$16, %rsp
	leaq	.LC220(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	.LC221(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	g_sp_depth(%rip), %rax
	pushq	%rax
	movslq	(%rax), %rdx
	pushq	%rdx
	movq	$16, %rax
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
	movslq	-104(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movzbl	-128(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	gen_real_arithmetic
	addq	$16, %rsp
	jmp	.Lepi_338
.L1365:
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	gen_expr_int
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	.LC347(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	jmp	.Lepi_338
.L1350:
.Lepi_338:
	leave
	ret
	.size	gen_expr_flt, .-gen_expr_flt
	.text
	.type	emit_cplx_const, @function
emit_cplx_const:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$48, %rsp
	movsd	%xmm0, -8(%rbp)
	movsd	%xmm1, -16(%rbp)
	movl	$0, %eax
	call	new_label
	addq	$0, %rsp
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -24(%rbp)
	leaq	-32(%rbp), %rax
	pushq	%rax
	leaq	-8(%rbp), %rax
	pushq	%rax
	movq	$8, %rax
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
	leaq	-16(%rbp), %rax
	pushq	%rax
	movq	$8, %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	memcpy
	addq	$8, %rsp
	addq	$24, %rsp
	leaq	.LC9(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	.LC358(%rip), %rax
	pushq	%rax
	movslq	-24(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	emit
	addq	$16, %rsp
	leaq	.LC34(%rip), %rax
	pushq	%rax
	movq	-32(%rbp), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	emit
	addq	$16, %rsp
	leaq	.LC34(%rip), %rax
	pushq	%rax
	movq	-40(%rbp), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	emit
	addq	$16, %rsp
	leaq	.LC18(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	.LC359(%rip), %rax
	pushq	%rax
	movslq	-24(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	emit
	addq	$16, %rsp
	leaq	.LC360(%rip), %rax
	pushq	%rax
	movslq	-24(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	emit
	addq	$16, %rsp
	movslq	cplx_const_id(%rip), %rax
.Lepi_339:
	leave
	ret
	.size	emit_cplx_const, .-emit_cplx_const
	.text
	.type	gen_expr_cplx, @function
gen_expr_cplx:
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
	je	.L1406
	leaq	.LC346(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	.LC361(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	jmp	.Lepi_340
.L1406:
	movq	-8(%rbp), %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movabsq	$22, %rdx
	cmpq	%rdx, %rax
	je	.L1408
	movabsq	$4, %rdx
	cmpq	%rdx, %rax
	je	.L1409
	movabsq	$10, %rdx
	cmpq	%rdx, %rax
	je	.L1410
	movabsq	$11, %rdx
	cmpq	%rdx, %rax
	je	.L1411
	movabsq	$23, %rdx
	cmpq	%rdx, %rax
	je	.L1412
	movabsq	$24, %rdx
	cmpq	%rdx, %rax
	je	.L1413
	movabsq	$6, %rdx
	cmpq	%rdx, %rax
	je	.L1414
	movabsq	$9, %rdx
	cmpq	%rdx, %rax
	je	.L1415
	movabsq	$7, %rdx
	cmpq	%rdx, %rax
	je	.L1416
	jmp	.L1417
.L1408:
	movq	-8(%rbp), %rax
	addq	$56, %rax
	movsd	(%rax), %xmm0
	subq	$8, %rsp
	movq	%xmm0, (%rsp)
	movq	-8(%rbp), %rax
	addq	$56, %rax
	addq	$8, %rax
	movsd	(%rax), %xmm0
	subq	$8, %rsp
	movq	%xmm0, (%rsp)
	movq	8(%rsp), %xmm0
	movq	0(%rsp), %xmm1
	movl	$2, %eax
	call	emit_cplx_const
	addq	$16, %rsp
	jmp	.Lepi_340
.L1409:
	movq	-8(%rbp), %rax
	addq	$56, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, -16(%rbp)
	movq	-16(%rbp), %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	addq	$48, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	var_of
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
	je	.L1419
	leaq	.LC346(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	.LC361(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	jmp	.Lepi_340
.L1419:
	movq	-8(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	is_cplx_ty
	addq	$8, %rsp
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
	je	.L1421
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	gen_expr_flt
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	.LC361(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	jmp	.Lepi_340
.L1421:
	movq	-24(%rbp), %rax
	addq	$84, %rax
	movzbl	(%rax), %edx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1422
	leaq	.LC362(%rip), %rax
	pushq	%rax
	movq	-24(%rbp), %rax
	pushq	%rax
	movq	-16(%rbp), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	subq	$8, %rsp
	movl	$0, %eax
	call	sym_of
	addq	$8, %rsp
	addq	$16, %rsp
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	emit
	addq	$16, %rsp
	leaq	.LC363(%rip), %rax
	pushq	%rax
	movq	-24(%rbp), %rax
	pushq	%rax
	movq	-16(%rbp), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	subq	$8, %rsp
	movl	$0, %eax
	call	sym_of
	addq	$8, %rsp
	addq	$16, %rsp
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	emit
	addq	$16, %rsp
	jmp	.L1423
.L1422:
	leaq	.LC364(%rip), %rax
	pushq	%rax
	movq	-24(%rbp), %rax
	addq	$76, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	emit
	addq	$16, %rsp
	leaq	.LC365(%rip), %rax
	pushq	%rax
	movq	-24(%rbp), %rax
	addq	$76, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$8, %rax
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
	call	emit
	addq	$16, %rsp
.L1423:
	jmp	.Lepi_340
.L1410:
.L1411:
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	gen_addr
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	.LC79(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	.LC366(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	jmp	.Lepi_340
.L1412:
	movq	-8(%rbp), %rax
	addq	$56, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	gen_expr_cplx
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	.LC361(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	jmp	.Lepi_340
.L1413:
	movq	-8(%rbp), %rax
	addq	$56, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	gen_expr_cplx
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	.LC367(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	.LC361(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	jmp	.Lepi_340
.L1414:
	movq	-8(%rbp), %rax
	addq	$56, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -32(%rbp)
	movslq	-32(%rbp), %rax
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
	jne	.L1426
	movslq	-32(%rbp), %rax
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
.L1426:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1425
	movslq	-32(%rbp), %rax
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
	je	.L1427
	movq	-8(%rbp), %rax
	addq	$56, %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	jmp	.L1428
.L1427:
	movq	-8(%rbp), %rax
	addq	$56, %rax
	addq	$8, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
.L1428:
	movq	%rax, -40(%rbp)
	movslq	-32(%rbp), %rax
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
	je	.L1429
	movq	-8(%rbp), %rax
	addq	$56, %rax
	addq	$8, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	jmp	.L1430
.L1429:
	movq	-8(%rbp), %rax
	addq	$56, %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
.L1430:
	movq	%rax, -48(%rbp)
	movq	-40(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	gen_expr_cplx
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	.LC218(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	g_sp_depth(%rip), %rax
	pushq	%rax
	movslq	(%rax), %rdx
	pushq	%rdx
	movq	$16, %rax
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
	leaq	.LC219(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	.LC368(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	movq	-48(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	gen_expr_cplx
	addq	$8, %rsp
	addq	$8, %rsp
	movslq	-32(%rbp), %rax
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
	je	.L1431
	leaq	.LC369(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	.LC370(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	.LC371(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	.LC372(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	jmp	.L1432
.L1431:
	leaq	.LC369(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	.LC373(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	.LC371(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	.LC374(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
.L1432:
	leaq	.LC221(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	g_sp_depth(%rip), %rax
	pushq	%rax
	movslq	(%rax), %rdx
	pushq	%rdx
	movq	$16, %rax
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
	jmp	.Lepi_340
.L1425:
	movslq	-32(%rbp), %rax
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
	je	.L1434
	movq	-8(%rbp), %rax
	addq	$56, %rax
	addq	$8, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	gen_expr_cplx
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	.LC218(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	g_sp_depth(%rip), %rax
	pushq	%rax
	movslq	(%rax), %rdx
	pushq	%rdx
	movq	$16, %rax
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
	leaq	.LC219(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	.LC368(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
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
	call	gen_expr_cplx
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	.LC375(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	.LC376(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	.LC369(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	.LC377(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	.LC371(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	.LC378(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	.LC379(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	.LC380(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	.LC381(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	.LC382(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	.LC383(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	.LC384(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	.LC385(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	.LC386(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	.LC387(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	.LC221(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	g_sp_depth(%rip), %rax
	pushq	%rax
	movslq	(%rax), %rdx
	pushq	%rdx
	movq	$16, %rax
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
	jmp	.Lepi_340
.L1434:
	movslq	-32(%rbp), %rax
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
	testq	%rax, %rax
	je	.L1436
	movq	-8(%rbp), %rax
	addq	$56, %rax
	addq	$8, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	gen_expr_cplx
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	.LC218(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	g_sp_depth(%rip), %rax
	pushq	%rax
	movslq	(%rax), %rdx
	pushq	%rdx
	movq	$16, %rax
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
	leaq	.LC219(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	.LC368(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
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
	call	gen_expr_cplx
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	.LC375(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	.LC376(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	.LC388(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	.LC389(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	.LC390(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	.LC391(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	.LC392(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	.LC369(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	.LC377(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	.LC371(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	.LC378(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	.LC393(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	.LC394(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	.LC395(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	.LC396(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	.LC220(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	.LC397(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	.LC238(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	.LC398(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	.LC385(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	.LC386(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	.LC387(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	.LC221(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	g_sp_depth(%rip), %rax
	pushq	%rax
	movslq	(%rax), %rdx
	pushq	%rdx
	movq	$16, %rax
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
	jmp	.Lepi_340
.L1436:
	movslq	-32(%rbp), %rax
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
	jne	.L1439
	movslq	-32(%rbp), %rax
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
.L1439:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1438
	movq	-8(%rbp), %rax
	addq	$56, %rax
	addq	$8, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	gen_expr_cplx
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	.LC218(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	g_sp_depth(%rip), %rax
	pushq	%rax
	movslq	(%rax), %rdx
	pushq	%rdx
	movq	$16, %rax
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
	leaq	.LC219(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	.LC368(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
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
	call	gen_expr_cplx
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	.LC369(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	.LC371(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	.LC221(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	g_sp_depth(%rip), %rax
	pushq	%rax
	movslq	(%rax), %rdx
	pushq	%rdx
	movq	$16, %rax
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
	leaq	.LC399(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	.LC400(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	.LC122(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	.LC401(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	.LC402(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	.LC403(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	movslq	-32(%rbp), %rax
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
	je	.L1441
	leaq	.LC404(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
.L1441:
	leaq	.LC122(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	jmp	.Lepi_340
.L1438:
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
	je	.L1443
	movq	-8(%rbp), %rax
	addq	$56, %rax
	addq	$8, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	gen_addr
	addq	$8, %rsp
	addq	$8, %rsp
	movl	$0, %eax
	call	sp_push_rax
	addq	$0, %rsp
	movq	-8(%rbp), %rax
	addq	$56, %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	gen_expr_cplx
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	.LC58(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	sp_pop_reg
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	.LC94(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	.LC405(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	jmp	.Lepi_340
.L1443:
	movq	-8(%rbp), %rax
	addq	$56, %rax
	addq	$8, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	gen_expr_cplx
	addq	$8, %rsp
	addq	$8, %rsp
	jmp	.Lepi_340
.L1415:
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	gen_call
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	.LC79(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	.LC366(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	jmp	.Lepi_340
.L1416:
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
	testq	%rax, %rax
	je	.L1445
	movq	-8(%rbp), %rax
	addq	$56, %rax
	addq	$8, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	gen_expr_cplx
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	.LC406(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	.LC407(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	.LC408(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	jmp	.Lepi_340
.L1445:
	movq	-8(%rbp), %rax
	addq	$56, %rax
	addq	$8, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	gen_expr_cplx
	addq	$8, %rsp
	addq	$8, %rsp
	jmp	.Lepi_340
.L1417:
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	gen_expr_flt
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	.LC361(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	jmp	.Lepi_340
.L1407:
.Lepi_340:
	leave
	ret
	.size	gen_expr_cplx, .-gen_expr_cplx
	.text
	.type	gen_expr, @function
gen_expr:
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
	je	.L1449
	movq	-8(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L1449:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1448
	movq	-8(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	is_cplx_ty
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, %rdx
	testq	%rdx, %rdx
	setne	%dl
	movzbq	%dl, %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L1448:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1446
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	gen_expr_cplx
	addq	$8, %rsp
	addq	$8, %rsp
	jmp	.L1447
.L1446:
	movq	-8(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1453
	movq	-8(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L1453:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1452
	movq	-8(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	is_flt_ty
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, %rdx
	testq	%rdx, %rdx
	setne	%dl
	movzbq	%dl, %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L1452:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1450
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	gen_expr_flt
	addq	$8, %rsp
	addq	$8, %rsp
	jmp	.L1451
.L1450:
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	gen_expr_int
	addq	$8, %rsp
	addq	$8, %rsp
.L1451:
.L1447:
.Lepi_341:
	leave
	ret
	.size	gen_expr, .-gen_expr
	.text
	.type	gen_store_from_rax, @function
gen_store_from_rax:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$16, %rsp
	movq	%rdi, %rax
	movq	%rax, -8(%rbp)
	movq	-8(%rbp), %rax
	pushq	%rax
	leaq	.LC2(%rip), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	store_val_to_rax_addr
	addq	$16, %rsp
.Lepi_342:
	leave
	ret
	.size	gen_store_from_rax, .-gen_store_from_rax
	.text
	.type	gen_store_from_rax_unused, @function
gen_store_from_rax_unused:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$16, %rsp
	movq	%rdi, %rax
	movq	%rax, -8(%rbp)
	movq	-8(%rbp), %rax
.Lepi_343:
	leave
	ret
	.size	gen_store_from_rax_unused, .-gen_store_from_rax_unused
	.text
	.type	struct_field_count, @function
struct_field_count:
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
	jne	.L1456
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
	je	.L1457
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
.L1457:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L1456:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1455
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	jmp	.Lepi_345
.L1455:
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	struct_id_of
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
	setl	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L1460
	movslq	-16(%rbp), %rax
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
.L1460:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1459
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	jmp	.Lepi_345
.L1459:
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
	addq	$24, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	jmp	.Lepi_345
.Lepi_345:
	leave
	ret
	.size	struct_field_count, .-struct_field_count
	.text
	.type	gen_zero_slot, @function
gen_zero_slot:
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
.L1461:
	movslq	-24(%rbp), %rax
	pushq	%rax
	movq	$8, %rax
	movq	%rax, %rcx
	popq	%rax
	addq	%rcx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movslq	-16(%rbp), %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setle	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1462
	leaq	.LC409(%rip), %rax
	pushq	%rax
	movslq	-8(%rbp), %rax
	pushq	%rax
	movslq	-24(%rbp), %rax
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
	call	emit
	addq	$16, %rsp
.L1463:
	leaq	-24(%rbp), %rax
	pushq	%rax
	movslq	(%rax), %rdx
	pushq	%rdx
	movq	$8, %rax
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
	jmp	.L1461
.L1462:
	movslq	-16(%rbp), %rax
	pushq	%rax
	movq	$8, %rax
	movq	%rax, %rcx
	popq	%rax
	cqto
	idivq	%rcx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -32(%rbp)
	movslq	-32(%rbp), %rax
	pushq	%rax
	movq	$4, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setge	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1465
	leaq	.LC410(%rip), %rax
	pushq	%rax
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
	movslq	-32(%rbp), %rax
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
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	emit
	addq	$16, %rsp
	leaq	-32(%rbp), %rax
	pushq	%rax
	movslq	(%rax), %rdx
	pushq	%rdx
	movq	$4, %rax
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
.L1465:
	movslq	-32(%rbp), %rax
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
	je	.L1467
	leaq	.LC411(%rip), %rax
	pushq	%rax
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
	movslq	-32(%rbp), %rax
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
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	emit
	addq	$16, %rsp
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
.L1467:
	movslq	-32(%rbp), %rax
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
	je	.L1469
	leaq	.LC412(%rip), %rax
	pushq	%rax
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
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	emit
	addq	$16, %rsp
.L1469:
.Lepi_346:
	leave
	ret
	.size	gen_zero_slot, .-gen_zero_slot
	.text
	.type	gen_local_init_str, @function
gen_local_init_str:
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
	jne	.L1472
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
.L1472:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1471
	jmp	.Lepi_347
.L1471:
	movq	-24(%rbp), %rax
	addq	$56, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, -32(%rbp)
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
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -40(%rbp)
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
	je	.L1475
	movq	-8(%rbp), %rax
	addq	$32, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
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
.L1475:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1474
	leaq	-40(%rbp), %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	addq	$32, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
.L1474:
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -48(%rbp)
.L1476:
	movslq	-48(%rbp), %rax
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
	je	.L1477
	leaq	.LC413(%rip), %rax
	pushq	%rax
	movslq	-48(%rbp), %rax
	movq	%rax, %rcx
	pushq	%rcx
	movq	-32(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movsbq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movzbq	%dl, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movzbq	%dl, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movslq	-16(%rbp), %rax
	pushq	%rax
	movslq	-48(%rbp), %rax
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
	call	emit
	addq	$8, %rsp
	addq	$24, %rsp
.L1478:
	leaq	-48(%rbp), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
	jmp	.L1476
.L1477:
.Lepi_347:
	leave
	ret
	.size	gen_local_init_str, .-gen_local_init_str
	.text
	.type	gen_local_init_wstr, @function
gen_local_init_wstr:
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
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	ty_size
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -32(%rbp)
	movslq	-16(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	addq	$32, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movslq	-32(%rbp), %rax
	movq	%rax, %rcx
	popq	%rax
	imulq	%rcx, %rax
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
	call	gen_zero_slot
	addq	$16, %rsp
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -40(%rbp)
.L1479:
	movslq	-40(%rbp), %rax
	pushq	%rax
	movq	-24(%rbp), %rax
	addq	$56, %rax
	addq	$8, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setle	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1482
	movslq	-40(%rbp), %rax
	pushq	%rax
	movq	-8(%rbp), %rax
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
.L1482:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1480
	movslq	-32(%rbp), %rax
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
	je	.L1483
	leaq	.LC414(%rip), %rax
	jmp	.L1484
.L1483:
	leaq	.LC415(%rip), %rax
.L1484:
	pushq	%rax
	movslq	-40(%rbp), %rax
	movq	%rax, %rcx
	imulq	$4, %rcx, %rcx
	pushq	%rcx
	movq	-24(%rbp), %rax
	addq	$56, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	popq	%rcx
	addq	%rcx, %rax
	movl	(%rax), %edx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movl	%edx, %edx
	movq	%rdx, %rax
	pushq	%rax
	movslq	-16(%rbp), %rax
	pushq	%rax
	movslq	-40(%rbp), %rax
	pushq	%rax
	movslq	-32(%rbp), %rax
	movq	%rax, %rcx
	popq	%rax
	imulq	%rcx, %rax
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
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$24, %rsp
.L1481:
	leaq	-40(%rbp), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
	jmp	.L1479
.L1480:
.Lepi_348:
	leave
	ret
	.size	gen_local_init_wstr, .-gen_local_init_wstr
	.text
	.type	td_field_index, @function
td_field_index:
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
.L1485:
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
	je	.L1486
	movslq	-24(%rbp), %rax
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
	testq	%rax, %rax
	je	.L1490
	movslq	-24(%rbp), %rax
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
.L1490:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1489
	movslq	-24(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	jmp	.Lepi_349
.L1489:
.L1487:
	leaq	-24(%rbp), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
	jmp	.L1485
.L1486:
	movq	$1, %rax
	negq	%rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	jmp	.Lepi_349
.Lepi_349:
	leave
	ret
	.size	td_field_index, .-td_field_index
	.text
	.type	anon_member_containing, @function
anon_member_containing:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$48, %rsp
	movq	%rdi, %rax
	movq	%rax, -8(%rbp)
	movq	%rsi, %rax
	movq	%rax, -16(%rbp)
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -24(%rbp)
.L1491:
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
	je	.L1492
	movslq	-24(%rbp), %rax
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
	xorq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L1496
	movq	$0, %rax
	movq	%rax, %rcx
	pushq	%rcx
	movslq	-24(%rbp), %rax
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
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L1496:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1495
	jmp	.L1493
.L1495:
	movslq	-24(%rbp), %rax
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
	jne	.L1499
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
	je	.L1500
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
.L1500:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L1499:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1498
	jmp	.L1493
.L1498:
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
	jne	.L1503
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
.L1503:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1502
	jmp	.L1493
.L1502:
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
	movq	-40(%rbp), %rax
	pushq	%rax
	movq	-16(%rbp), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	td_field_index
	addq	$16, %rsp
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
	je	.L1505
	movslq	-24(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	jmp	.Lepi_350
.L1505:
	movq	-40(%rbp), %rax
	pushq	%rax
	movq	-16(%rbp), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	anon_member_containing
	addq	$16, %rsp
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
	je	.L1507
	movslq	-24(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	jmp	.Lepi_350
.L1507:
.L1493:
	leaq	-24(%rbp), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
	jmp	.L1491
.L1492:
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
	.size	anon_member_containing, .-anon_member_containing
	.text
	.type	init_scalar, @function
init_scalar:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$48, %rsp
	movq	%rdi, %rax
	movq	%rax, -8(%rbp)
	movq	%rsi, %rax
	movq	%rax, -16(%rbp)
	movq	%rdx, %rax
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
	je	.L1509
	jmp	.Lepi_352
.L1509:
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
	je	.L1511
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
	leaq	-40(%rbp), %rax
	addq	$8, %rax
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
	je	.L1513
	movq	-8(%rbp), %rax
	pushq	%rax
	movslq	-16(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$0, %rax
	movq	%rax, %rcx
	imulq	$24, %rcx, %rcx
	pushq	%rcx
	leaq	-40(%rbp), %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	popq	%rcx
	addq	%rcx, %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	init_scalar
	addq	$8, %rsp
	addq	$24, %rsp
.L1513:
	jmp	.Lepi_352
.L1511:
	movq	-8(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1516
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	is_cplx_ty
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, %rdx
	testq	%rdx, %rdx
	setne	%dl
	movzbq	%dl, %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L1516:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1515
	movq	-24(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	gen_expr_cplx
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	.LC416(%rip), %rax
	pushq	%rax
	movslq	-16(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	emit
	addq	$16, %rsp
	leaq	.LC417(%rip), %rax
	pushq	%rax
	movslq	-16(%rbp), %rax
	pushq	%rax
	movq	$8, %rax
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
	call	emit
	addq	$16, %rsp
	jmp	.Lepi_352
.L1515:
	movq	-8(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1519
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	is_flt_ty
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, %rdx
	testq	%rdx, %rdx
	setne	%dl
	movzbq	%dl, %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L1519:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1518
	movq	-24(%rbp), %rax
	pushq	%rax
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
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	gen_real_operand
	addq	$16, %rsp
	leaq	.LC40(%rip), %rax
	pushq	%rax
	movslq	-16(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	emit
	addq	$16, %rsp
	movq	-8(%rbp), %rax
	pushq	%rax
	leaq	.LC2(%rip), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	store_val_to_rax_addr
	addq	$16, %rsp
	jmp	.Lepi_352
.L1518:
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
	je	.L1523
	movq	-8(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L1523:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1522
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
.L1522:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1521
	movq	-8(%rbp), %rax
	pushq	%rax
	movslq	-16(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-24(%rbp), %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	gen_local_init_str
	addq	$8, %rsp
	addq	$24, %rsp
	jmp	.Lepi_352
.L1521:
	movq	-24(%rbp), %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	gen_integer_conversion
	addq	$16, %rsp
	leaq	.LC108(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	.LC40(%rip), %rax
	pushq	%rax
	movslq	-16(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	emit
	addq	$16, %rsp
	movq	-8(%rbp), %rax
	pushq	%rax
	leaq	.LC2(%rip), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	store_val_to_rax_addr
	addq	$16, %rsp
.Lepi_352:
	leave
	ret
	.size	init_scalar, .-init_scalar
	.text
	.type	init_from_value, @function
init_from_value:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$48, %rsp
	movq	%rdi, %rax
	movq	%rax, -8(%rbp)
	movq	%rsi, %rax
	movq	%rax, -16(%rbp)
	movq	%rdx, %rax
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
	je	.L1525
	jmp	.Lepi_354
.L1525:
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
	je	.L1526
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
	movq	-8(%rbp), %rax
	pushq	%rax
	movslq	-16(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	leaq	-40(%rbp), %rax
	pushq	%rax
	movq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	pushq	%rax
	movq	24(%rsp), %rdi
	movq	16(%rsp), %rsi
	movq	8(%rsp), %rdx
	movq	0(%rsp), %rcx
	movl	$0, %eax
	call	init_object
	addq	$32, %rsp
	jmp	.L1527
.L1526:
	movq	-8(%rbp), %rax
	pushq	%rax
	movslq	-16(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-24(%rbp), %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	init_scalar
	addq	$8, %rsp
	addq	$24, %rsp
.L1527:
.Lepi_354:
	leave
	ret
	.size	init_from_value, .-init_from_value
	.text
	.type	init_object, @function
init_object:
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
	movq	-8(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	xorq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1529
	jmp	.Lepi_355
.L1529:
	movzbl	-32(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	xorq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1532
	movq	-24(%rbp), %rax
	addq	$12, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-24(%rbp), %rax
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
.L1532:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1531
	movq	-24(%rbp), %rax
	addq	$12, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rcx
	imulq	$24, %rcx, %rcx
	pushq	%rcx
	movq	-24(%rbp), %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	popq	%rcx
	addq	%rcx, %rax
	movq	%rax, -40(%rbp)
	movq	-40(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1537
	movq	-40(%rbp), %rax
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
.L1537:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1536
	movq	-40(%rbp), %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	xorq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L1536:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1535
	movq	-40(%rbp), %rax
	addq	$8, %rax
	movq	(%rax), %rdx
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
.L1535:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1534
	movq	$0, -56(%rbp)
	movq	$0, -48(%rbp)
	movq	-40(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	addq	$56, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	leaq	-56(%rbp), %rax
	movq	%rdx, (%rax)
	movq	-40(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	addq	$56, %rax
	addq	$8, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	leaq	-48(%rbp), %rax
	movl	%edx, (%rax)
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	leaq	-44(%rbp), %rax
	movl	%edx, (%rax)
	movq	-24(%rbp), %rax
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
	movslq	-16(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	leaq	-56(%rbp), %rax
	pushq	%rax
	movq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	pushq	%rax
	movq	24(%rsp), %rdi
	movq	16(%rsp), %rsi
	movq	8(%rsp), %rdx
	movq	0(%rsp), %rcx
	movl	$0, %eax
	call	init_object
	addq	$32, %rsp
	jmp	.Lepi_355
.L1534:
.L1531:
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
	je	.L1539
	movq	-8(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	ty_size
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -64(%rbp)
	movslq	-64(%rbp), %rax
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
	je	.L1541
	leaq	-64(%rbp), %rax
	pushq	%rax
	movq	$1, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
.L1541:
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
	je	.L1542
	movq	-8(%rbp), %rax
	addq	$32, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	jmp	.L1543
.L1542:
	movq	$1, %rax
	pushq	%rax
	movq	$20, %rax
	movq	%rax, %rcx
	popq	%rax
	salq	%cl, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
.L1543:
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -72(%rbp)
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -80(%rbp)
.L1544:
	movq	-24(%rbp), %rax
	addq	$12, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-24(%rbp), %rax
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
	je	.L1545
	movq	-24(%rbp), %rax
	addq	$12, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rcx
	imulq	$24, %rcx, %rcx
	pushq	%rcx
	movq	-24(%rbp), %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	popq	%rcx
	addq	%rcx, %rax
	movq	%rax, -88(%rbp)
	movq	-88(%rbp), %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1547
	jmp	.L1545
.L1547:
	movq	-88(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1551
	movq	-88(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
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
.L1551:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1550
	movslq	-64(%rbp), %rax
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
.L1550:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1549
	movq	-8(%rbp), %rax
	pushq	%rax
	movslq	-16(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-88(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	gen_local_init_str
	addq	$8, %rsp
	addq	$24, %rsp
	movq	-24(%rbp), %rax
	addq	$12, %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
	jmp	.Lepi_355
.L1549:
	movq	-88(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1555
	movq	-88(%rbp), %rax
	addq	$16, %rax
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
.L1555:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1554
	movslq	-64(%rbp), %rax
	pushq	%rax
	movq	-88(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	movl	$0, %eax
	call	ty_size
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
.L1554:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1553
	movq	-8(%rbp), %rax
	pushq	%rax
	movslq	-16(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-88(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	gen_local_init_wstr
	addq	$8, %rsp
	addq	$24, %rsp
	movq	-24(%rbp), %rax
	addq	$12, %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
	jmp	.Lepi_355
.L1553:
	movq	-88(%rbp), %rax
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
	je	.L1556
	movq	-88(%rbp), %rax
	addq	$8, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	jmp	.L1557
.L1556:
	movslq	-80(%rbp), %rax
.L1557:
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -96(%rbp)
	movslq	-96(%rbp), %rax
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
	jne	.L1560
	movslq	-96(%rbp), %rax
	pushq	%rax
	movslq	-72(%rbp), %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setge	%al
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
	jmp	.L1545
.L1559:
	movq	-88(%rbp), %rax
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
	je	.L1561
	movq	-24(%rbp), %rax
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
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movslq	-16(%rbp), %rax
	pushq	%rax
	movslq	-96(%rbp), %rax
	pushq	%rax
	movslq	-64(%rbp), %rax
	movq	%rax, %rcx
	popq	%rax
	imulq	%rcx, %rax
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
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-88(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	init_from_value
	addq	$8, %rsp
	addq	$24, %rsp
	jmp	.L1562
.L1561:
	movq	-8(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movslq	-16(%rbp), %rax
	pushq	%rax
	movslq	-96(%rbp), %rax
	pushq	%rax
	movslq	-64(%rbp), %rax
	movq	%rax, %rcx
	popq	%rax
	imulq	%rcx, %rax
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
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-24(%rbp), %rax
	pushq	%rax
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	pushq	%rax
	movq	24(%rsp), %rdi
	movq	16(%rsp), %rsi
	movq	8(%rsp), %rdx
	movq	0(%rsp), %rcx
	movl	$0, %eax
	call	init_object
	addq	$32, %rsp
.L1562:
	leaq	-80(%rbp), %rax
	pushq	%rax
	movslq	-96(%rbp), %rax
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
	jmp	.L1544
.L1545:
	jmp	.Lepi_355
.L1539:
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
	jne	.L1565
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
.L1565:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1564
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	struct_id_of
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -104(%rbp)
	movslq	-104(%rbp), %rax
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
	jne	.L1568
	movslq	-104(%rbp), %rax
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
.L1568:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1567
	jmp	.Lepi_355
.L1567:
	movslq	-104(%rbp), %rax
	movq	%rax, %rcx
	imulq	$64, %rcx, %rcx
	pushq	%rcx
	leaq	g_program(%rip), %rax
	addq	$48, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	popq	%rcx
	addq	%rcx, %rax
	movq	%rax, -112(%rbp)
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
	je	.L1569
	movq	-112(%rbp), %rax
	addq	$24, %rax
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
	je	.L1571
	movq	$1, %rax
	jmp	.L1572
.L1571:
	movq	$0, %rax
.L1572:
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	jmp	.L1570
.L1569:
	movq	-112(%rbp), %rax
	addq	$24, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
.L1570:
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -120(%rbp)
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -128(%rbp)
.L1573:
	movq	-24(%rbp), %rax
	addq	$12, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-24(%rbp), %rax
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
	je	.L1574
	movq	-24(%rbp), %rax
	addq	$12, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rcx
	imulq	$24, %rcx, %rcx
	pushq	%rcx
	movq	-24(%rbp), %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	popq	%rcx
	addq	%rcx, %rax
	movq	%rax, -136(%rbp)
	movq	-136(%rbp), %rax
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
	je	.L1576
	jmp	.L1574
.L1576:
	movq	-136(%rbp), %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1577
	leaq	-144(%rbp), %rax
	pushq	%rax
	movq	-112(%rbp), %rax
	pushq	%rax
	movq	-136(%rbp), %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	subq	$8, %rsp
	movl	$0, %eax
	call	td_field_index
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
	movslq	-144(%rbp), %rax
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
	je	.L1580
	movq	-112(%rbp), %rax
	pushq	%rax
	movq	-136(%rbp), %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	anon_member_containing
	addq	$16, %rsp
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -152(%rbp)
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
	je	.L1582
	movslq	-152(%rbp), %rax
	movq	%rax, %rcx
	imulq	$40, %rcx, %rcx
	pushq	%rcx
	movq	-112(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	popq	%rcx
	addq	%rcx, %rax
	addq	$8, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movslq	-16(%rbp), %rax
	pushq	%rax
	movslq	-152(%rbp), %rax
	movq	%rax, %rcx
	imulq	$40, %rcx, %rcx
	pushq	%rcx
	movq	-112(%rbp), %rax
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
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-24(%rbp), %rax
	pushq	%rax
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	pushq	%rax
	movq	24(%rsp), %rdi
	movq	16(%rsp), %rsi
	movq	8(%rsp), %rdx
	movq	0(%rsp), %rcx
	movl	$0, %eax
	call	init_object
	addq	$32, %rsp
	leaq	-128(%rbp), %rax
	pushq	%rax
	movslq	-152(%rbp), %rax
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
	jmp	.L1573
.L1582:
	movzbl	-32(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1584
	movq	-24(%rbp), %rax
	addq	$12, %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
	jmp	.L1573
.L1584:
	jmp	.L1574
.L1580:
	jmp	.L1578
.L1577:
.L1585:
	movslq	-128(%rbp), %rax
	pushq	%rax
	movslq	-120(%rbp), %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setl	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1590
	movslq	-128(%rbp), %rax
	movq	%rax, %rcx
	imulq	$40, %rcx, %rcx
	pushq	%rcx
	movq	-112(%rbp), %rax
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
.L1590:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1589
	movq	$0, %rax
	movq	%rax, %rcx
	pushq	%rcx
	movslq	-128(%rbp), %rax
	movq	%rax, %rcx
	imulq	$40, %rcx, %rcx
	pushq	%rcx
	movq	-112(%rbp), %rax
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
.L1589:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1588
	movslq	-128(%rbp), %rax
	movq	%rax, %rcx
	imulq	$40, %rcx, %rcx
	pushq	%rcx
	movq	-112(%rbp), %rax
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
	jne	.L1591
	movslq	-128(%rbp), %rax
	movq	%rax, %rcx
	imulq	$40, %rcx, %rcx
	pushq	%rcx
	movq	-112(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	popq	%rcx
	addq	%rcx, %rax
	addq	$20, %rax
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
.L1591:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L1588:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1587
	movslq	-128(%rbp), %rax
	movq	%rax, %rcx
	imulq	$40, %rcx, %rcx
	pushq	%rcx
	movq	-112(%rbp), %rax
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
	testq	%rax, %rax
	je	.L1592
	movslq	-128(%rbp), %rax
	movq	%rax, %rcx
	imulq	$40, %rcx, %rcx
	pushq	%rcx
	movq	-112(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	popq	%rcx
	addq	%rcx, %rax
	addq	$8, %rax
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
	jne	.L1593
	movslq	-128(%rbp), %rax
	movq	%rax, %rcx
	imulq	$40, %rcx, %rcx
	pushq	%rcx
	movq	-112(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	popq	%rcx
	addq	%rcx, %rax
	addq	$8, %rax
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
.L1593:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L1592:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	xorq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L1587:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1586
	leaq	-128(%rbp), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
	jmp	.L1585
.L1586:
	movslq	-128(%rbp), %rax
	pushq	%rax
	movslq	-120(%rbp), %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setge	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1595
	jmp	.L1574
.L1595:
	leaq	-144(%rbp), %rax
	pushq	%rax
	movslq	-128(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
.L1578:
	movslq	-144(%rbp), %rax
	movq	%rax, %rcx
	imulq	$40, %rcx, %rcx
	pushq	%rcx
	movq	-112(%rbp), %rax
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
	je	.L1597
	movq	-24(%rbp), %rax
	addq	$12, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-24(%rbp), %rax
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
	je	.L1600
	movq	-24(%rbp), %rax
	addq	$12, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rcx
	imulq	$24, %rcx, %rcx
	pushq	%rcx
	movq	-24(%rbp), %rax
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
.L1600:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1599
	leaq	.LC40(%rip), %rax
	pushq	%rax
	movslq	-16(%rbp), %rax
	pushq	%rax
	movslq	-144(%rbp), %rax
	movq	%rax, %rcx
	imulq	$40, %rcx, %rcx
	pushq	%rcx
	movq	-112(%rbp), %rax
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
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	emit
	addq	$16, %rsp
	movl	$0, %eax
	call	sp_push_rax
	addq	$0, %rsp
	movq	-24(%rbp), %rax
	addq	$12, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rcx
	imulq	$24, %rcx, %rcx
	pushq	%rcx
	movq	-24(%rbp), %rax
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
	call	gen_expr_int
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	.LC108(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	.LC58(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	sp_pop_reg
	addq	$8, %rsp
	addq	$8, %rsp
	movslq	-144(%rbp), %rax
	movq	%rax, %rcx
	imulq	$40, %rcx, %rcx
	pushq	%rcx
	movq	-112(%rbp), %rax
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
	pushq	%rax
	movslq	-144(%rbp), %rax
	movq	%rax, %rcx
	imulq	$40, %rcx, %rcx
	pushq	%rcx
	movq	-112(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	popq	%rcx
	addq	%rcx, %rax
	addq	$32, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movslq	-144(%rbp), %rax
	movq	%rax, %rcx
	imulq	$40, %rcx, %rcx
	pushq	%rcx
	movq	-112(%rbp), %rax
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
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	emit_bit_store_rdx
	addq	$8, %rsp
	addq	$24, %rsp
	movq	-24(%rbp), %rax
	addq	$12, %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
.L1599:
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
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	jmp	.L1573
.L1597:
	movq	-136(%rbp), %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1602
	movq	-136(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, -160(%rbp)
	movq	-24(%rbp), %rax
	addq	$12, %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
	movslq	-144(%rbp), %rax
	movq	%rax, %rcx
	imulq	$40, %rcx, %rcx
	pushq	%rcx
	movq	-112(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	popq	%rcx
	addq	%rcx, %rax
	addq	$8, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movslq	-16(%rbp), %rax
	pushq	%rax
	movslq	-144(%rbp), %rax
	movq	%rax, %rcx
	imulq	$40, %rcx, %rcx
	pushq	%rcx
	movq	-112(%rbp), %rax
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
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-160(%rbp), %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	init_from_value
	addq	$8, %rsp
	addq	$24, %rsp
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
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	jmp	.L1573
.L1602:
	movslq	-144(%rbp), %rax
	movq	%rax, %rcx
	imulq	$40, %rcx, %rcx
	pushq	%rcx
	movq	-112(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	popq	%rcx
	addq	%rcx, %rax
	addq	$8, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movslq	-16(%rbp), %rax
	pushq	%rax
	movslq	-144(%rbp), %rax
	movq	%rax, %rcx
	imulq	$40, %rcx, %rcx
	pushq	%rcx
	movq	-112(%rbp), %rax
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
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-24(%rbp), %rax
	pushq	%rax
	movq	$0, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	pushq	%rax
	movq	24(%rsp), %rdi
	movq	16(%rsp), %rsi
	movq	8(%rsp), %rdx
	movq	0(%rsp), %rcx
	movl	$0, %eax
	call	init_object
	addq	$32, %rsp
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
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	jmp	.L1573
.L1574:
	jmp	.Lepi_355
.L1564:
	movq	-24(%rbp), %rax
	addq	$12, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-24(%rbp), %rax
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
	testq	%rax, %rax
	je	.L1604
	jmp	.Lepi_355
.L1604:
	movq	-24(%rbp), %rax
	addq	$12, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rcx
	imulq	$24, %rcx, %rcx
	pushq	%rcx
	movq	-24(%rbp), %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	popq	%rcx
	addq	%rcx, %rax
	movq	%rax, -168(%rbp)
	movq	-8(%rbp), %rax
	pushq	%rax
	movslq	-16(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-168(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	init_scalar
	addq	$8, %rsp
	addq	$24, %rsp
	movq	-24(%rbp), %rax
	addq	$12, %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
.Lepi_355:
	leave
	ret
	.size	init_object, .-init_object
	.text
	.type	gen_local_init, @function
gen_local_init:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$48, %rsp
	movq	%rdi, %rax
	movq	%rax, -8(%rbp)
	movq	%rsi, %rax
	movq	%rax, -16(%rbp)
	movq	%rdx, %rax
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
	je	.L1606
	jmp	.Lepi_356
.L1606:
	movq	-24(%rbp), %rax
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
	je	.L1608
	movq	-8(%rbp), %rax
	pushq	%rax
	movslq	-16(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-24(%rbp), %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	init_scalar
	addq	$8, %rsp
	addq	$24, %rsp
	jmp	.Lepi_356
.L1608:
	movq	-8(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	xorq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1610
	jmp	.Lepi_356
.L1610:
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
	movq	-8(%rbp), %rax
	pushq	%rax
	movslq	-16(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	leaq	-40(%rbp), %rax
	pushq	%rax
	movq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	pushq	%rax
	movq	24(%rsp), %rdi
	movq	16(%rsp), %rsi
	movq	8(%rsp), %rdx
	movq	0(%rsp), %rcx
	movl	$0, %eax
	call	init_object
	addq	$32, %rsp
.Lepi_356:
	leave
	ret
	.size	gen_local_init, .-gen_local_init
	.text
	.type	gen_copy_from_rax, @function
gen_copy_from_rax:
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
.L1611:
	movslq	-24(%rbp), %rax
	pushq	%rax
	movq	$8, %rax
	movq	%rax, %rcx
	popq	%rax
	addq	%rcx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movslq	-16(%rbp), %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setle	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1612
	leaq	.LC141(%rip), %rax
	pushq	%rax
	movslq	-24(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	emit
	addq	$16, %rsp
	leaq	.LC418(%rip), %rax
	pushq	%rax
	movslq	-8(%rbp), %rax
	pushq	%rax
	movslq	-24(%rbp), %rax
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
	call	emit
	addq	$16, %rsp
.L1613:
	leaq	-24(%rbp), %rax
	pushq	%rax
	movslq	(%rax), %rdx
	pushq	%rdx
	movq	$8, %rax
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
	jmp	.L1611
.L1612:
	movslq	-16(%rbp), %rax
	pushq	%rax
	movq	$8, %rax
	movq	%rax, %rcx
	popq	%rax
	cqto
	idivq	%rcx
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$8, %rax
	movq	%rax, %rcx
	popq	%rax
	imulq	%rcx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -32(%rbp)
.L1614:
	movslq	-32(%rbp), %rax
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
	je	.L1615
	leaq	.LC419(%rip), %rax
	pushq	%rax
	movslq	-32(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	emit
	addq	$16, %rsp
	leaq	.LC420(%rip), %rax
	pushq	%rax
	movslq	-8(%rbp), %rax
	pushq	%rax
	movslq	-32(%rbp), %rax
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
	call	emit
	addq	$16, %rsp
.L1616:
	leaq	-32(%rbp), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
	jmp	.L1614
.L1615:
.Lepi_357:
	leave
	ret
	.size	gen_copy_from_rax, .-gen_copy_from_rax
	.text
	.type	restore_vla_stack, @function
restore_vla_stack:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$32, %rsp
	movq	%rdi, %rax
	movq	%rax, -8(%rbp)
	movq	$0, %rax
	movq	%rax, -16(%rbp)
	movq	g_active_vla(%rip), %rax
	movq	%rax, -24(%rbp)
.L1617:
	movq	-24(%rbp), %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1618
	movq	-24(%rbp), %rax
	addq	$32, %rax
	addq	$48, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1621
	leaq	-16(%rbp), %rax
	pushq	%rax
	movq	-24(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
.L1621:
.L1619:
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
	jmp	.L1617
.L1618:
	movq	-16(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1623
	movq	-16(%rbp), %rax
	addq	$32, %rax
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
	movq	%rax, -32(%rbp)
	leaq	.LC421(%rip), %rax
	pushq	%rax
	movq	-32(%rbp), %rax
	addq	$76, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	emit
	addq	$16, %rsp
.L1623:
.Lepi_358:
	leave
	ret
	.size	restore_vla_stack, .-restore_vla_stack
	.text
	.type	gen_stmt, @function
gen_stmt:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$432, %rsp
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
	je	.L1625
	jmp	.Lepi_359
.L1625:
	movq	-8(%rbp), %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movabsq	$14, %rdx
	cmpq	%rdx, %rax
	je	.L1627
	movabsq	$0, %rdx
	cmpq	%rdx, %rax
	je	.L1628
	movabsq	$15, %rdx
	cmpq	%rdx, %rax
	je	.L1629
	movabsq	$1, %rdx
	cmpq	%rdx, %rax
	je	.L1630
	movabsq	$2, %rdx
	cmpq	%rdx, %rax
	je	.L1631
	movabsq	$3, %rdx
	cmpq	%rdx, %rax
	je	.L1632
	movabsq	$4, %rdx
	cmpq	%rdx, %rax
	je	.L1633
	movabsq	$6, %rdx
	cmpq	%rdx, %rax
	je	.L1634
	movabsq	$5, %rdx
	cmpq	%rdx, %rax
	je	.L1635
	movabsq	$13, %rdx
	cmpq	%rdx, %rax
	je	.L1636
	movabsq	$12, %rdx
	cmpq	%rdx, %rax
	je	.L1637
	movabsq	$7, %rdx
	cmpq	%rdx, %rax
	je	.L1638
	movabsq	$8, %rdx
	cmpq	%rdx, %rax
	je	.L1639
	movabsq	$9, %rdx
	cmpq	%rdx, %rax
	je	.L1640
	movabsq	$10, %rdx
	cmpq	%rdx, %rax
	je	.L1641
	movabsq	$11, %rdx
	cmpq	%rdx, %rax
	je	.L1642
	jmp	.L1643
.L1627:
	jmp	.Lepi_359
.L1628:
	movq	-8(%rbp), %rax
	addq	$32, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	gen_expr
	addq	$8, %rsp
	addq	$8, %rsp
	jmp	.Lepi_359
.L1629:
.L1630:
	movq	-8(%rbp), %rax
	addq	$32, %rax
	addq	$52, %rax
	movzbl	(%rax), %edx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1645
	leaq	g_active_vla(%rip), %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	-8(%rbp), %rax
	addq	$32, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	gen_array_bounds
	addq	$16, %rsp
.L1645:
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
	jne	.L1650
	movq	-8(%rbp), %rax
	addq	$32, %rax
	addq	$36, %rax
	movzbl	(%rax), %edx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L1650:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L1649
	movq	-8(%rbp), %rax
	addq	$32, %rax
	addq	$37, %rax
	movzbl	(%rax), %edx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L1649:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L1648
	movq	-8(%rbp), %rax
	addq	$32, %rax
	addq	$24, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L1648:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1647
	jmp	.Lepi_359
.L1647:
	movq	-8(%rbp), %rax
	addq	$32, %rax
	addq	$48, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1652
	movq	-8(%rbp), %rax
	addq	$32, %rax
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
	je	.L1653
	movq	-8(%rbp), %rax
	addq	$32, %rax
	addq	$32, %rax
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
	jmp	.L1654
.L1653:
	movq	$0, %rax
.L1654:
	movq	%rax, -16(%rbp)
	movq	-8(%rbp), %rax
	addq	$32, %rax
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
	movq	%rax, -24(%rbp)
	leaq	.LC422(%rip), %rax
	pushq	%rax
	movq	-24(%rbp), %rax
	addq	$76, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	emit
	addq	$16, %rsp
	movq	-8(%rbp), %rax
	addq	$32, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	leaq	.LC58(%rip), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	gen_array_size
	addq	$16, %rsp
	movq	-8(%rbp), %rax
	addq	$32, %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1656
	leaq	.LC62(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
.L1656:
	leaq	.LC423(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	.LC424(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	.LC425(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	movq	-8(%rbp), %rax
	addq	$32, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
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
	movq	%rax, -32(%rbp)
	movq	-8(%rbp), %rax
	addq	$32, %rax
	addq	$56, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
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
	testq	%rax, %rax
	je	.L1658
	leaq	-32(%rbp), %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	addq	$32, %rax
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
.L1658:
	movslq	-32(%rbp), %rax
	pushq	%rax
	movq	$16, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setg	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1660
	leaq	.LC426(%rip), %rax
	pushq	%rax
	movslq	-32(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	emit
	addq	$16, %rsp
.L1660:
	movq	-16(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1662
	leaq	.LC422(%rip), %rax
	pushq	%rax
	movq	-16(%rbp), %rax
	addq	$76, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	emit
	addq	$16, %rsp
.L1662:
	movq	-8(%rbp), %rax
	addq	$32, %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1664
	leaq	.LC427(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	.LC250(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	.LC428(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
.L1664:
	jmp	.Lepi_359
.L1652:
	movq	-8(%rbp), %rax
	addq	$32, %rax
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
	je	.L1665
	movq	-8(%rbp), %rax
	addq	$32, %rax
	addq	$32, %rax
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
	jmp	.L1666
.L1665:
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
.L1666:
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
	je	.L1668
	leaq	.LC429(%rip), %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	addq	$32, %rax
	addq	$8, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	emit
	addq	$16, %rsp
	jmp	.Lepi_359
.L1668:
	movq	-8(%rbp), %rax
	addq	$32, %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1673
	movq	-8(%rbp), %rax
	addq	$32, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L1673:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1672
	movq	-8(%rbp), %rax
	addq	$32, %rax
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
	jne	.L1674
	movq	-8(%rbp), %rax
	addq	$32, %rax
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
.L1674:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L1672:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1671
	movq	-8(%rbp), %rax
	addq	$32, %rax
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
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L1671:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1670
	movq	-8(%rbp), %rax
	addq	$32, %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	gen_expr
	addq	$8, %rsp
	addq	$8, %rsp
	movq	-40(%rbp), %rax
	addq	$76, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	addq	$32, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	movl	$0, %eax
	call	ty_size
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
	call	gen_copy_from_rax
	addq	$16, %rsp
	jmp	.Lepi_359
.L1670:
	movq	-8(%rbp), %rax
	addq	$32, %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1679
	movq	-8(%rbp), %rax
	addq	$32, %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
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
.L1679:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1678
	movq	-8(%rbp), %rax
	addq	$32, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L1678:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1677
	movq	-8(%rbp), %rax
	addq	$32, %rax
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
.L1677:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1676
	movq	-40(%rbp), %rax
	addq	$76, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-40(%rbp), %rax
	addq	$68, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	gen_zero_slot
	addq	$16, %rsp
	movq	-8(%rbp), %rax
	addq	$32, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-40(%rbp), %rax
	addq	$76, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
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
	call	gen_local_init_str
	addq	$8, %rsp
	addq	$24, %rsp
	jmp	.Lepi_359
.L1676:
	movq	-8(%rbp), %rax
	addq	$32, %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1684
	movq	-8(%rbp), %rax
	addq	$32, %rax
	addq	$16, %rax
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
.L1684:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1683
	movq	-8(%rbp), %rax
	addq	$32, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L1683:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1682
	movq	-8(%rbp), %rax
	addq	$32, %rax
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
.L1682:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1681
	movq	-8(%rbp), %rax
	addq	$32, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-40(%rbp), %rax
	addq	$76, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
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
	call	gen_local_init_wstr
	addq	$8, %rsp
	addq	$24, %rsp
	jmp	.Lepi_359
.L1681:
	movq	-8(%rbp), %rax
	addq	$32, %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1687
	movq	-8(%rbp), %rax
	addq	$32, %rax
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
.L1687:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1686
	movq	-40(%rbp), %rax
	addq	$76, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-40(%rbp), %rax
	addq	$68, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	gen_zero_slot
	addq	$16, %rsp
	movq	-8(%rbp), %rax
	addq	$32, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-40(%rbp), %rax
	addq	$76, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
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
	call	gen_local_init
	addq	$8, %rsp
	addq	$24, %rsp
	jmp	.Lepi_359
.L1686:
	movq	-8(%rbp), %rax
	addq	$32, %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1689
	movq	-8(%rbp), %rax
	addq	$32, %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, -48(%rbp)
	movq	-48(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1692
	movq	-48(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	is_cplx_ty
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, %rdx
	testq	%rdx, %rdx
	setne	%dl
	movzbq	%dl, %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L1692:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1690
	movq	-8(%rbp), %rax
	addq	$32, %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	gen_expr_cplx
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	.LC416(%rip), %rax
	pushq	%rax
	movq	-40(%rbp), %rax
	addq	$76, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	emit
	addq	$16, %rsp
	leaq	.LC417(%rip), %rax
	pushq	%rax
	movq	-40(%rbp), %rax
	addq	$76, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$8, %rax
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
	call	emit
	addq	$16, %rsp
	jmp	.L1691
.L1690:
	movq	-8(%rbp), %rax
	addq	$32, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	is_flt_ty
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, %rdx
	testq	%rdx, %rdx
	setne	%dl
	movzbq	%dl, %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1693
	movq	-8(%rbp), %rax
	addq	$32, %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	addq	$32, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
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
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	gen_real_operand
	addq	$16, %rsp
	leaq	.LC40(%rip), %rax
	pushq	%rax
	movq	-40(%rbp), %rax
	addq	$76, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	emit
	addq	$16, %rsp
	movq	-8(%rbp), %rax
	addq	$32, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	leaq	.LC2(%rip), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	store_val_to_rax_addr
	addq	$16, %rsp
	jmp	.L1694
.L1693:
	movq	-8(%rbp), %rax
	addq	$32, %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	addq	$32, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	gen_integer_conversion
	addq	$16, %rsp
	movq	-40(%rbp), %rax
	addq	$68, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movabsq	$1, %rdx
	cmpq	%rdx, %rax
	je	.L1696
	movabsq	$2, %rdx
	cmpq	%rdx, %rax
	je	.L1697
	movabsq	$4, %rdx
	cmpq	%rdx, %rax
	je	.L1698
	jmp	.L1699
.L1696:
	leaq	.LC430(%rip), %rax
	pushq	%rax
	movq	-40(%rbp), %rax
	addq	$76, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	emit
	addq	$16, %rsp
	jmp	.L1695
.L1697:
	leaq	.LC431(%rip), %rax
	pushq	%rax
	movq	-40(%rbp), %rax
	addq	$76, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	emit
	addq	$16, %rsp
	jmp	.L1695
.L1698:
	leaq	.LC432(%rip), %rax
	pushq	%rax
	movq	-40(%rbp), %rax
	addq	$76, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	emit
	addq	$16, %rsp
	jmp	.L1695
.L1699:
	leaq	.LC61(%rip), %rax
	pushq	%rax
	movq	-40(%rbp), %rax
	addq	$76, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	emit
	addq	$16, %rsp
	jmp	.L1695
.L1695:
.L1694:
.L1691:
.L1689:
	jmp	.Lepi_359
.L1631:
	movq	g_active_vla(%rip), %rax
	movq	%rax, -56(%rbp)
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -64(%rbp)
.L1700:
	movslq	-64(%rbp), %rax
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
	je	.L1701
	movslq	-64(%rbp), %rax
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
	call	gen_stmt
	addq	$8, %rsp
	addq	$8, %rsp
.L1702:
	leaq	-64(%rbp), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
	jmp	.L1700
.L1701:
	movq	-8(%rbp), %rax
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
	testq	%rax, %rax
	je	.L1704
	movq	-56(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	restore_vla_stack
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	g_active_vla(%rip), %rax
	pushq	%rax
	movq	-56(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
.L1704:
	jmp	.Lepi_359
.L1632:
	movl	$0, %eax
	call	new_label
	addq	$0, %rsp
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -72(%rbp)
	movl	$0, %eax
	call	new_label
	addq	$0, %rsp
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -80(%rbp)
	movq	-8(%rbp), %rax
	addq	$32, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	gen_truth
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	.LC209(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	.LC248(%rip), %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	addq	$32, %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1705
	movslq	-72(%rbp), %rax
	jmp	.L1706
.L1705:
	movslq	-80(%rbp), %rax
.L1706:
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
	call	emit
	addq	$16, %rsp
	movq	-8(%rbp), %rax
	addq	$32, %rax
	addq	$8, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	gen_stmt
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
	je	.L1708
	leaq	.LC212(%rip), %rax
	pushq	%rax
	movslq	-80(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	emit
	addq	$16, %rsp
	leaq	.LC213(%rip), %rax
	pushq	%rax
	movslq	-72(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	emit
	addq	$16, %rsp
	movq	-8(%rbp), %rax
	addq	$32, %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	gen_stmt
	addq	$8, %rsp
	addq	$8, %rsp
.L1708:
	leaq	.LC213(%rip), %rax
	pushq	%rax
	movslq	-80(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	emit
	addq	$16, %rsp
	jmp	.Lepi_359
.L1633:
	movl	$0, %eax
	call	new_label
	addq	$0, %rsp
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -88(%rbp)
	movl	$0, %eax
	call	new_label
	addq	$0, %rsp
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -96(%rbp)
	movq	g_break_vla(%rip), %rax
	movq	%rax, -104(%rbp)
	movq	g_continue_vla(%rip), %rax
	movq	%rax, -112(%rbp)
	movq	g_active_vla(%rip), %rax
	movq	%rax, -120(%rbp)
	movslq	g_break_label(%rip), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -128(%rbp)
	movslq	g_continue_label(%rip), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -136(%rbp)
	leaq	g_break_label(%rip), %rax
	pushq	%rax
	movslq	-96(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	leaq	g_continue_label(%rip), %rax
	pushq	%rax
	movslq	-88(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	leaq	g_break_vla(%rip), %rax
	pushq	%rax
	leaq	g_continue_vla(%rip), %rax
	pushq	%rax
	movq	-120(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	leaq	.LC213(%rip), %rax
	pushq	%rax
	movslq	-88(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	emit
	addq	$16, %rsp
	movq	-8(%rbp), %rax
	addq	$32, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	gen_truth
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	.LC209(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	.LC248(%rip), %rax
	pushq	%rax
	movslq	-96(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	emit
	addq	$16, %rsp
	movq	-8(%rbp), %rax
	addq	$32, %rax
	addq	$8, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	gen_stmt
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	.LC212(%rip), %rax
	pushq	%rax
	movslq	-88(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	emit
	addq	$16, %rsp
	leaq	.LC213(%rip), %rax
	pushq	%rax
	movslq	-96(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	emit
	addq	$16, %rsp
	leaq	g_break_label(%rip), %rax
	pushq	%rax
	movslq	-128(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	leaq	g_continue_label(%rip), %rax
	pushq	%rax
	movslq	-136(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	leaq	g_break_vla(%rip), %rax
	pushq	%rax
	movq	-104(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	leaq	g_continue_vla(%rip), %rax
	pushq	%rax
	movq	-112(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	jmp	.Lepi_359
.L1634:
	movl	$0, %eax
	call	new_label
	addq	$0, %rsp
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -144(%rbp)
	movl	$0, %eax
	call	new_label
	addq	$0, %rsp
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -152(%rbp)
	movl	$0, %eax
	call	new_label
	addq	$0, %rsp
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -160(%rbp)
	movq	g_break_vla(%rip), %rax
	movq	%rax, -168(%rbp)
	movq	g_continue_vla(%rip), %rax
	movq	%rax, -176(%rbp)
	movq	g_active_vla(%rip), %rax
	movq	%rax, -184(%rbp)
	movslq	g_break_label(%rip), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -192(%rbp)
	movslq	g_continue_label(%rip), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -200(%rbp)
	leaq	g_break_label(%rip), %rax
	pushq	%rax
	movslq	-160(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	leaq	g_continue_label(%rip), %rax
	pushq	%rax
	movslq	-152(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	leaq	g_break_vla(%rip), %rax
	pushq	%rax
	leaq	g_continue_vla(%rip), %rax
	pushq	%rax
	movq	-184(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	leaq	.LC213(%rip), %rax
	pushq	%rax
	movslq	-144(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	emit
	addq	$16, %rsp
	movq	-8(%rbp), %rax
	addq	$32, %rax
	addq	$8, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	gen_stmt
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	.LC213(%rip), %rax
	pushq	%rax
	movslq	-152(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	emit
	addq	$16, %rsp
	movq	-8(%rbp), %rax
	addq	$32, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	gen_truth
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	.LC209(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	.LC271(%rip), %rax
	pushq	%rax
	movslq	-144(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	emit
	addq	$16, %rsp
	leaq	.LC213(%rip), %rax
	pushq	%rax
	movslq	-160(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	emit
	addq	$16, %rsp
	leaq	g_break_label(%rip), %rax
	pushq	%rax
	movslq	-192(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	leaq	g_continue_label(%rip), %rax
	pushq	%rax
	movslq	-200(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	leaq	g_break_vla(%rip), %rax
	pushq	%rax
	movq	-168(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	leaq	g_continue_vla(%rip), %rax
	pushq	%rax
	movq	-176(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	jmp	.Lepi_359
.L1635:
	movl	$0, %eax
	call	new_label
	addq	$0, %rsp
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -208(%rbp)
	movl	$0, %eax
	call	new_label
	addq	$0, %rsp
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -216(%rbp)
	movl	$0, %eax
	call	new_label
	addq	$0, %rsp
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -224(%rbp)
	movq	g_break_vla(%rip), %rax
	movq	%rax, -232(%rbp)
	movq	g_continue_vla(%rip), %rax
	movq	%rax, -240(%rbp)
	movq	g_active_vla(%rip), %rax
	movq	%rax, -248(%rbp)
	movslq	g_break_label(%rip), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -256(%rbp)
	movslq	g_continue_label(%rip), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -264(%rbp)
	leaq	g_break_label(%rip), %rax
	pushq	%rax
	movslq	-216(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	leaq	g_continue_label(%rip), %rax
	pushq	%rax
	movslq	-224(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	movq	-8(%rbp), %rax
	addq	$32, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1710
	movq	-8(%rbp), %rax
	addq	$32, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	gen_stmt
	addq	$8, %rsp
	addq	$8, %rsp
.L1710:
	leaq	g_break_vla(%rip), %rax
	pushq	%rax
	leaq	g_continue_vla(%rip), %rax
	pushq	%rax
	movq	g_active_vla(%rip), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	leaq	.LC213(%rip), %rax
	pushq	%rax
	movslq	-208(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	emit
	addq	$16, %rsp
	movq	-8(%rbp), %rax
	addq	$32, %rax
	addq	$8, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1712
	movq	-8(%rbp), %rax
	addq	$32, %rax
	addq	$8, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	gen_truth
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	.LC209(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	.LC248(%rip), %rax
	pushq	%rax
	movslq	-216(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	emit
	addq	$16, %rsp
.L1712:
	movq	-8(%rbp), %rax
	addq	$32, %rax
	addq	$24, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	gen_stmt
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	.LC213(%rip), %rax
	pushq	%rax
	movslq	-224(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	emit
	addq	$16, %rsp
	movq	-8(%rbp), %rax
	addq	$32, %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1714
	movq	-8(%rbp), %rax
	addq	$32, %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	gen_expr
	addq	$8, %rsp
	addq	$8, %rsp
.L1714:
	leaq	.LC212(%rip), %rax
	pushq	%rax
	movslq	-208(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	emit
	addq	$16, %rsp
	leaq	.LC213(%rip), %rax
	pushq	%rax
	movslq	-216(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	emit
	addq	$16, %rsp
	movq	-248(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	restore_vla_stack
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	g_active_vla(%rip), %rax
	pushq	%rax
	movq	-248(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	leaq	g_break_label(%rip), %rax
	pushq	%rax
	movslq	-256(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	leaq	g_continue_label(%rip), %rax
	pushq	%rax
	movslq	-264(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	leaq	g_break_vla(%rip), %rax
	pushq	%rax
	movq	-232(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	leaq	g_continue_vla(%rip), %rax
	pushq	%rax
	movq	-240(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	jmp	.Lepi_359
.L1636:
	movq	-8(%rbp), %rax
	addq	$32, %rax
	addq	$28, %rax
	movzbl	(%rax), %edx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1716
	leaq	.LC433(%rip), %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	addq	$32, %rax
	addq	$32, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	emit
	addq	$16, %rsp
.L1716:
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -272(%rbp)
.L1717:
	movslq	-272(%rbp), %rax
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
	je	.L1718
	movslq	-272(%rbp), %rax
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
	call	gen_stmt
	addq	$8, %rsp
	addq	$8, %rsp
.L1719:
	leaq	-272(%rbp), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
	jmp	.L1717
.L1718:
	jmp	.Lepi_359
.L1637:
	movl	$0, %eax
	call	new_label
	addq	$0, %rsp
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -280(%rbp)
	movq	-8(%rbp), %rax
	addq	$32, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	gen_expr_int
	addq	$8, %rsp
	addq	$8, %rsp
	movq	-8(%rbp), %rax
	addq	$32, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	integer_promote
	addq	$8, %rsp
	addq	$8, %rsp
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	convert_integer_rax
	addq	$8, %rsp
	addq	$8, %rsp
	movq	-8(%rbp), %rax
	addq	$32, %rax
	addq	$16, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$4, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	xcalloc
	addq	$16, %rsp
	movq	%rax, -288(%rbp)
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -296(%rbp)
.L1720:
	movslq	-296(%rbp), %rax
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
	je	.L1721
	movslq	-296(%rbp), %rax
	movq	%rax, %rcx
	imulq	$4, %rcx, %rcx
	pushq	%rcx
	movq	-288(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	pushq	%rax
	subq	$8, %rsp
	movl	$0, %eax
	call	new_label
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
.L1722:
	leaq	-296(%rbp), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
	jmp	.L1720
.L1721:
	movslq	-280(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -304(%rbp)
	movq	$1, %rax
	negq	%rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -312(%rbp)
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -320(%rbp)
.L1723:
	movslq	-320(%rbp), %rax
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
	je	.L1724
	movslq	-320(%rbp), %rax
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
	movq	%rax, -328(%rbp)
	movq	-328(%rbp), %rax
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
	je	.L1727
	jmp	.L1725
.L1727:
	movq	-328(%rbp), %rax
	addq	$32, %rax
	addq	$28, %rax
	movzbl	(%rax), %edx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1728
	movq	-328(%rbp), %rax
	addq	$32, %rax
	addq	$24, %rax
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
.L1728:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, -336(%rbp)
	movq	-328(%rbp), %rax
	addq	$32, %rax
	addq	$8, %rax
	movzbl	(%rax), %edx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1729
	movzbl	-336(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1731
	leaq	-312(%rbp), %rax
	pushq	%rax
	movq	-328(%rbp), %rax
	addq	$32, %rax
	addq	$32, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	jmp	.L1732
.L1731:
	leaq	-304(%rbp), %rax
	pushq	%rax
	movslq	-320(%rbp), %rax
	movq	%rax, %rcx
	imulq	$4, %rcx, %rcx
	pushq	%rcx
	movq	-288(%rbp), %rax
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
.L1732:
	jmp	.L1730
.L1729:
	leaq	.LC434(%rip), %rax
	pushq	%rax
	movq	-328(%rbp), %rax
	addq	$32, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	emit
	addq	$16, %rsp
	leaq	.LC435(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	movzbl	-336(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1733
	leaq	.LC436(%rip), %rax
	jmp	.L1734
.L1733:
	leaq	.LC248(%rip), %rax
.L1734:
	pushq	%rax
	movzbl	-336(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1735
	movq	-328(%rbp), %rax
	addq	$32, %rax
	addq	$32, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	jmp	.L1736
.L1735:
	movslq	-320(%rbp), %rax
	movq	%rax, %rcx
	imulq	$4, %rcx, %rcx
	pushq	%rcx
	movq	-288(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
.L1736:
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
	call	emit
	addq	$16, %rsp
.L1730:
.L1725:
	leaq	-320(%rbp), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
	jmp	.L1723
.L1724:
	movslq	-312(%rbp), %rax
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
	je	.L1737
	leaq	.LC437(%rip), %rax
	pushq	%rax
	movslq	-312(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	emit
	addq	$16, %rsp
	jmp	.L1738
.L1737:
	leaq	.LC212(%rip), %rax
	pushq	%rax
	movslq	-304(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	emit
	addq	$16, %rsp
.L1738:
	movq	g_break_vla(%rip), %rax
	movq	%rax, -344(%rbp)
	movq	g_active_vla(%rip), %rax
	movq	%rax, -352(%rbp)
	leaq	g_break_vla(%rip), %rax
	pushq	%rax
	movq	-352(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movslq	g_break_label(%rip), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -360(%rbp)
	leaq	g_break_label(%rip), %rax
	pushq	%rax
	movslq	-280(%rbp), %rax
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
	movq	%rax, -368(%rbp)
.L1739:
	movslq	-368(%rbp), %rax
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
	je	.L1740
	movslq	-368(%rbp), %rax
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
	movq	%rax, -376(%rbp)
	movq	-376(%rbp), %rax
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
	je	.L1743
	movq	-376(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	gen_stmt
	addq	$8, %rsp
	addq	$8, %rsp
	jmp	.L1741
.L1743:
	movq	-376(%rbp), %rax
	addq	$32, %rax
	addq	$28, %rax
	movzbl	(%rax), %edx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1746
	movq	-376(%rbp), %rax
	addq	$32, %rax
	addq	$24, %rax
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
.L1746:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1745
	jmp	.L1741
.L1745:
	leaq	.LC213(%rip), %rax
	pushq	%rax
	movslq	-368(%rbp), %rax
	movq	%rax, %rcx
	imulq	$4, %rcx, %rcx
	pushq	%rcx
	movq	-288(%rbp), %rax
	popq	%rcx
	addq	%rcx, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	emit
	addq	$16, %rsp
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -384(%rbp)
.L1747:
	movslq	-384(%rbp), %rax
	pushq	%rax
	movq	-376(%rbp), %rax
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
	je	.L1748
	movslq	-384(%rbp), %rax
	movq	%rax, %rcx
	imulq	$8, %rcx, %rcx
	pushq	%rcx
	movq	-376(%rbp), %rax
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
	call	gen_stmt
	addq	$8, %rsp
	addq	$8, %rsp
.L1749:
	leaq	-384(%rbp), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
	jmp	.L1747
.L1748:
.L1741:
	leaq	-368(%rbp), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
	jmp	.L1739
.L1740:
	movq	-352(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	restore_vla_stack
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	g_active_vla(%rip), %rax
	pushq	%rax
	movq	-352(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	leaq	g_break_vla(%rip), %rax
	pushq	%rax
	movq	-344(%rbp), %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	leaq	g_break_label(%rip), %rax
	pushq	%rax
	movslq	-360(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	movq	-288(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	free
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	.LC213(%rip), %rax
	pushq	%rax
	movslq	-280(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	emit
	addq	$16, %rsp
	jmp	.Lepi_359
.L1638:
	movq	-8(%rbp), %rax
	addq	$32, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1751
	movq	-8(%rbp), %rax
	addq	$32, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, -392(%rbp)
	movq	g_return_ty(%rip), %rax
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
	je	.L1752
	movq	-8(%rbp), %rax
	addq	$32, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	g_return_ty(%rip), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	gen_integer_conversion
	addq	$16, %rsp
	jmp	.L1753
.L1752:
	movq	g_return_ty(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	is_flt_ty
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, %rdx
	testq	%rdx, %rdx
	setne	%dl
	movzbq	%dl, %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1754
	movq	g_return_ty(%rip), %rax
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
	movq	%rax, -400(%rbp)
	movq	-8(%rbp), %rax
	addq	$32, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movzbl	-400(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	gen_real_operand
	addq	$16, %rsp
	movzbl	-400(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1757
	leaq	.LC147(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
.L1757:
	jmp	.L1755
.L1754:
	movq	-8(%rbp), %rax
	addq	$32, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	gen_expr
	addq	$8, %rsp
	addq	$8, %rsp
.L1755:
.L1753:
	movslq	g_sret_save_off(%rip), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1761
	movq	-392(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L1761:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1760
	movq	-392(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	is_cplx_ty
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, %rdx
	testq	%rdx, %rdx
	setne	%dl
	movzbq	%dl, %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L1760:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1759
	leaq	.LC38(%rip), %rax
	pushq	%rax
	movslq	g_sret_save_off(%rip), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	emit
	addq	$16, %rsp
	leaq	.LC94(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	.LC405(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	.LC438(%rip), %rax
	pushq	%rax
	movslq	g_cur_epilogue(%rip), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	emit
	addq	$16, %rsp
	jmp	.Lepi_359
.L1759:
	movslq	g_sret_save_off(%rip), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1765
	movq	-392(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L1765:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1764
	movq	-392(%rbp), %rax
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
	jne	.L1766
	movq	-392(%rbp), %rax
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
.L1766:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L1764:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1763
	movq	-392(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	ty_size
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -408(%rbp)
	movl	$0, %eax
	call	new_label
	addq	$0, %rsp
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -416(%rbp)
	movl	$0, %eax
	call	new_label
	addq	$0, %rsp
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -424(%rbp)
	leaq	.LC318(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	.LC439(%rip), %rax
	pushq	%rax
	movslq	g_sret_save_off(%rip), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	emit
	addq	$16, %rsp
	leaq	.LC440(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	.LC213(%rip), %rax
	pushq	%rax
	movslq	-416(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	emit
	addq	$16, %rsp
	leaq	.LC441(%rip), %rax
	pushq	%rax
	movslq	-408(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	emit
	addq	$16, %rsp
	leaq	.LC302(%rip), %rax
	pushq	%rax
	movslq	-424(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	emit
	addq	$16, %rsp
	leaq	.LC442(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	.LC443(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	.LC444(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	.LC212(%rip), %rax
	pushq	%rax
	movslq	-416(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	emit
	addq	$16, %rsp
	leaq	.LC213(%rip), %rax
	pushq	%rax
	movslq	-424(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	emit
	addq	$16, %rsp
	leaq	.LC445(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
.L1763:
.L1751:
	leaq	.LC438(%rip), %rax
	pushq	%rax
	movslq	g_cur_epilogue(%rip), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	emit
	addq	$16, %rsp
	jmp	.Lepi_359
.L1639:
	movq	g_break_vla(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	restore_vla_stack
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	.LC212(%rip), %rax
	pushq	%rax
	movslq	g_break_label(%rip), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	emit
	addq	$16, %rsp
	jmp	.Lepi_359
.L1640:
	movq	g_continue_vla(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	restore_vla_stack
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	.LC212(%rip), %rax
	pushq	%rax
	movslq	g_continue_label(%rip), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	emit
	addq	$16, %rsp
	jmp	.Lepi_359
.L1641:
	movq	-8(%rbp), %rax
	addq	$32, %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, -432(%rbp)
	movq	-432(%rbp), %rax
	addq	$16, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	restore_vla_stack
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	.LC446(%rip), %rax
	pushq	%rax
	movslq	g_cur_epilogue(%rip), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-432(%rbp), %rax
	addq	$32, %rax
	addq	$24, %rax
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
	call	emit
	addq	$8, %rsp
	addq	$24, %rsp
	jmp	.Lepi_359
.L1642:
	leaq	.LC447(%rip), %rax
	pushq	%rax
	movslq	g_cur_epilogue(%rip), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	addq	$32, %rax
	addq	$24, %rax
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
	call	emit
	addq	$8, %rsp
	addq	$24, %rsp
	jmp	.Lepi_359
.L1643:
	leaq	.LC448(%rip), %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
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
	call	emit
	addq	$16, %rsp
	jmp	.Lepi_359
.L1626:
.Lepi_359:
	leave
	ret
	.size	gen_stmt, .-gen_stmt
	.text
	.type	gen_function, @function
gen_function:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$208, %rsp
	movq	%rdi, %rax
	movq	%rax, -8(%rbp)
	leaq	g_active_vla(%rip), %rax
	pushq	%rax
	leaq	g_break_vla(%rip), %rax
	pushq	%rax
	leaq	g_continue_vla(%rip), %rax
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
	leaq	g_return_ty(%rip), %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	leaq	g_cur_epilogue(%rip), %rax
	pushq	%rax
	movslq	g_func_no(%rip), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	movq	-8(%rbp), %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1767
	movq	-8(%rbp), %rax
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
	jne	.L1769
	movq	-8(%rbp), %rax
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
.L1769:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L1768
	movq	-8(%rbp), %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	is_cplx_ty
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, %rdx
	testq	%rdx, %rdx
	setne	%dl
	movzbq	%dl, %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L1768:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L1767:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, -16(%rbp)
	leaq	g_sret_save_off(%rip), %rax
	pushq	%rax
	movzbl	-16(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1770
	movq	-8(%rbp), %rax
	addq	$52, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$16, %rax
	movq	%rax, %rcx
	popq	%rax
	addq	%rcx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	negq	%rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	jmp	.L1771
.L1770:
	movq	$0, %rax
.L1771:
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
	addq	$60, %rax
	movzbl	(%rax), %edx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, -24(%rbp)
	leaq	g_va_save_off(%rip), %rax
	pushq	%rax
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	leaq	g_va_named_gp(%rip), %rax
	pushq	%rax
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	leaq	g_va_named_flt(%rip), %rax
	pushq	%rax
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	leaq	g_va_named_stack(%rip), %rax
	pushq	%rax
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	movzbl	-24(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1773
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -32(%rbp)
.L1774:
	movslq	-32(%rbp), %rax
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
	je	.L1775
	movslq	-32(%rbp), %rax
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
	movq	%rax, -40(%rbp)
	movq	-40(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	passes_in_xmm
	addq	$8, %rsp
	addq	$8, %rsp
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
	movslq	g_va_named_flt(%rip), %rax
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
	je	.L1779
	leaq	g_va_named_flt(%rip), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
	jmp	.L1780
.L1779:
	leaq	g_va_named_stack(%rip), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
.L1780:
	jmp	.L1778
.L1777:
	movslq	g_va_named_gp(%rip), %rax
	pushq	%rax
	movq	$6, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setl	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1781
	leaq	g_va_named_gp(%rip), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
	jmp	.L1782
.L1781:
	leaq	g_va_named_stack(%rip), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
.L1782:
.L1778:
.L1776:
	leaq	-32(%rbp), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
	jmp	.L1774
.L1775:
.L1773:
	movzbl	-24(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1783
	movq	$176, %rax
	jmp	.L1784
.L1783:
	movq	$0, %rax
.L1784:
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -48(%rbp)
	movq	-8(%rbp), %rax
	addq	$52, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movzbl	-16(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1785
	movq	$16, %rax
	jmp	.L1786
.L1785:
	movq	$0, %rax
.L1786:
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rcx
	popq	%rax
	addq	%rcx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movslq	-48(%rbp), %rax
	movq	%rax, %rcx
	popq	%rax
	addq	%rcx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -56(%rbp)
	leaq	g_incoming_frame_slot(%rip), %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	addq	$48, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$16, %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setg	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1787
	movslq	-56(%rbp), %rax
	pushq	%rax
	movq	$8, %rax
	movq	%rax, %rcx
	popq	%rax
	addq	%rcx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	negq	%rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	jmp	.L1788
.L1787:
	movq	$0, %rax
.L1788:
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
	movzbl	-24(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1790
	leaq	g_va_save_off(%rip), %rax
	pushq	%rax
	movslq	-56(%rbp), %rax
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
.L1790:
	leaq	.LC18(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	movq	-8(%rbp), %rax
	addq	$73, %rax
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
	je	.L1792
	leaq	.LC30(%rip), %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	addq	$8, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	emit
	addq	$16, %rsp
.L1792:
	leaq	.LC449(%rip), %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	addq	$8, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	emit
	addq	$16, %rsp
	leaq	.LC31(%rip), %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	addq	$8, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	emit
	addq	$16, %rsp
	leaq	.LC450(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	movslq	g_incoming_frame_slot(%rip), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1794
	leaq	.LC451(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	.LC426(%rip), %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	addq	$48, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	emit
	addq	$16, %rsp
.L1794:
	leaq	.LC452(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	movslq	g_incoming_frame_slot(%rip), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1795
	leaq	.LC144(%rip), %rax
	pushq	%rax
	movslq	-56(%rbp), %rax
	pushq	%rax
	movq	$16, %rax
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
	call	emit
	addq	$16, %rsp
	leaq	.LC453(%rip), %rax
	pushq	%rax
	movslq	g_incoming_frame_slot(%rip), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	emit
	addq	$16, %rsp
	jmp	.L1796
.L1795:
	movslq	-56(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1798
	leaq	.LC144(%rip), %rax
	pushq	%rax
	movslq	-56(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	emit
	addq	$16, %rsp
.L1798:
.L1796:
	movzbl	-16(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1800
	leaq	.LC454(%rip), %rax
	pushq	%rax
	movslq	g_sret_save_off(%rip), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	emit
	addq	$16, %rsp
.L1800:
	movzbl	-24(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1802
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -64(%rbp)
.L1803:
	movslq	-64(%rbp), %rax
	pushq	%rax
	movq	$6, %rax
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
	leaq	.LC455(%rip), %rax
	pushq	%rax
	movslq	-64(%rbp), %rax
	movq	%rax, %rcx
	imulq	$8, %rcx, %rcx
	pushq	%rcx
	leaq	argreg6(%rip), %rax
	popq	%rcx
	addq	%rcx, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movslq	g_va_save_off(%rip), %rax
	pushq	%rax
	movq	$8, %rax
	pushq	%rax
	movslq	-64(%rbp), %rax
	movq	%rax, %rcx
	popq	%rax
	imulq	%rcx, %rax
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
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$24, %rsp
.L1805:
	leaq	-64(%rbp), %rax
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
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -72(%rbp)
.L1806:
	movslq	-72(%rbp), %rax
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
	je	.L1807
	leaq	.LC456(%rip), %rax
	pushq	%rax
	movslq	-72(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movslq	g_va_save_off(%rip), %rax
	pushq	%rax
	movq	$48, %rax
	movq	%rax, %rcx
	popq	%rax
	addq	%rcx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$16, %rax
	pushq	%rax
	movslq	-72(%rbp), %rax
	movq	%rax, %rcx
	popq	%rax
	imulq	%rcx, %rax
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
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$24, %rsp
.L1808:
	leaq	-72(%rbp), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
	jmp	.L1806
.L1807:
.L1802:
	leaq	g_sp_depth(%rip), %rax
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
.L1809:
	movslq	-104(%rbp), %rax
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
	je	.L1810
	movslq	-104(%rbp), %rax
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
	movq	%rax, -112(%rbp)
	movq	-112(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	passes_in_xmm
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, %rdx
	testq	%rdx, %rdx
	setne	%dl
	movzbq	%dl, %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	movq	%rax, -120(%rbp)
	movzbl	-120(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1812
	leaq	-88(%rbp), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
	jmp	.L1813
.L1812:
	leaq	-80(%rbp), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
.L1813:
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -128(%rbp)
	movslq	-128(%rbp), %rax
	pushq	%rax
	movzbl	-120(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1814
	movq	$8, %rax
	jmp	.L1815
.L1814:
	movq	$6, %rax
.L1815:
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
	movq	%rax, -136(%rbp)
	movzbl	-136(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1816
	movq	$16, %rax
	pushq	%rax
	leaq	-96(%rbp), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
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
	addq	%rcx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	jmp	.L1817
.L1816:
	movq	$0, %rax
.L1817:
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -144(%rbp)
	movslq	-104(%rbp), %rax
	movq	%rax, %rcx
	imulq	$4, %rcx, %rcx
	pushq	%rcx
	movq	-8(%rbp), %rax
	addq	$40, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	popq	%rcx
	addq	%rcx, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1818
	movslq	-104(%rbp), %rax
	movq	%rax, %rcx
	imulq	$4, %rcx, %rcx
	pushq	%rcx
	movq	-8(%rbp), %rax
	addq	$40, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	popq	%rcx
	addq	%rcx, %rax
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
	jmp	.L1819
.L1818:
	movq	$0, %rax
.L1819:
	movq	%rax, -152(%rbp)
	movq	-152(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	xorq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1821
	jmp	.L1811
.L1821:
	movq	-112(%rbp), %rax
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
	je	.L1823
	movzbl	-136(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1824
	leaq	.LC457(%rip), %rax
	pushq	%rax
	movslq	-144(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movslq	g_incoming_frame_slot(%rip), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1826
	leaq	.LC458(%rip), %rax
	jmp	.L1827
.L1826:
	leaq	.LC459(%rip), %rax
.L1827:
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$24, %rsp
	jmp	.L1825
.L1824:
	leaq	.LC460(%rip), %rax
	pushq	%rax
	movslq	-128(%rbp), %rax
	movq	%rax, %rcx
	imulq	$8, %rcx, %rcx
	pushq	%rcx
	leaq	__st_1_gp(%rip), %rax
	popq	%rcx
	addq	%rcx, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	emit
	addq	$16, %rsp
.L1825:
	leaq	.LC431(%rip), %rax
	pushq	%rax
	movq	-152(%rbp), %rax
	addq	$76, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	emit
	addq	$16, %rsp
	movq	$0, %rax
	jmp	.L1811
.L1823:
	movq	-112(%rbp), %rax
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
	testq	%rax, %rax
	je	.L1829
	movzbl	-136(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1830
	leaq	.LC461(%rip), %rax
	pushq	%rax
	movslq	-144(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movslq	g_incoming_frame_slot(%rip), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1832
	leaq	.LC458(%rip), %rax
	jmp	.L1833
.L1832:
	leaq	.LC459(%rip), %rax
.L1833:
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$24, %rsp
	jmp	.L1831
.L1830:
	leaq	.LC462(%rip), %rax
	pushq	%rax
	movslq	-128(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	emit
	addq	$16, %rsp
.L1831:
	leaq	.LC463(%rip), %rax
	pushq	%rax
	movq	-152(%rbp), %rax
	addq	$76, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	emit
	addq	$16, %rsp
	jmp	.L1811
.L1829:
	movzbl	-120(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1836
	movzbl	-136(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	xorq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L1836:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1835
	leaq	.LC456(%rip), %rax
	pushq	%rax
	movslq	-128(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-152(%rbp), %rax
	addq	$76, %rax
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
	call	emit
	addq	$8, %rsp
	addq	$24, %rsp
	jmp	.L1811
.L1835:
	movzbl	-136(%rbp), %eax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1837
	leaq	.LC457(%rip), %rax
	pushq	%rax
	movslq	-144(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movslq	g_incoming_frame_slot(%rip), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1839
	leaq	.LC458(%rip), %rax
	jmp	.L1840
.L1839:
	leaq	.LC459(%rip), %rax
.L1840:
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$24, %rsp
	jmp	.L1838
.L1837:
	leaq	.LC460(%rip), %rax
	pushq	%rax
	movslq	-128(%rbp), %rax
	movq	%rax, %rcx
	imulq	$8, %rcx, %rcx
	pushq	%rcx
	leaq	argreg6(%rip), %rax
	popq	%rcx
	addq	%rcx, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	emit
	addq	$16, %rsp
.L1838:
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
	jne	.L1844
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
.L1844:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	jne	.L1843
	movq	-112(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	is_cplx_ty
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, %rdx
	testq	%rdx, %rdx
	setne	%dl
	movzbq	%dl, %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
.L1843:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1841
	movq	-112(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	ty_size
	addq	$8, %rsp
	addq	$8, %rsp
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -160(%rbp)
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -168(%rbp)
.L1845:
	movslq	-168(%rbp), %rax
	pushq	%rax
	movq	$8, %rax
	movq	%rax, %rcx
	popq	%rax
	addq	%rcx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movslq	-160(%rbp), %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setle	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1846
	leaq	.LC464(%rip), %rax
	pushq	%rax
	movslq	-168(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	emit
	addq	$16, %rsp
	leaq	.LC453(%rip), %rax
	pushq	%rax
	movq	-152(%rbp), %rax
	addq	$76, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movslq	-168(%rbp), %rax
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
	call	emit
	addq	$16, %rsp
.L1847:
	leaq	-168(%rbp), %rax
	pushq	%rax
	movslq	(%rax), %rdx
	pushq	%rdx
	movq	$8, %rax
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
	jmp	.L1845
.L1846:
	movslq	-160(%rbp), %rax
	pushq	%rax
	movq	$8, %rax
	movq	%rax, %rcx
	popq	%rax
	cqto
	idivq	%rcx
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	$8, %rax
	movq	%rax, %rcx
	popq	%rax
	imulq	%rcx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -176(%rbp)
.L1848:
	movslq	-176(%rbp), %rax
	pushq	%rax
	movslq	-160(%rbp), %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setl	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1849
	leaq	.LC465(%rip), %rax
	pushq	%rax
	movslq	-176(%rbp), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	emit
	addq	$16, %rsp
	leaq	.LC466(%rip), %rax
	pushq	%rax
	movq	-152(%rbp), %rax
	addq	$76, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movslq	-176(%rbp), %rax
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
	call	emit
	addq	$16, %rsp
.L1850:
	leaq	-176(%rbp), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
	jmp	.L1848
.L1849:
	jmp	.L1842
.L1841:
	leaq	.LC61(%rip), %rax
	pushq	%rax
	movq	-152(%rbp), %rax
	addq	$76, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	emit
	addq	$16, %rsp
.L1842:
.L1811:
	leaq	-104(%rbp), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
	jmp	.L1809
.L1810:
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -184(%rbp)
.L1851:
	movslq	-184(%rbp), %rax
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
	je	.L1852
	movslq	-184(%rbp), %rax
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
	movq	%rax, -192(%rbp)
	movq	-192(%rbp), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1855
	movq	-192(%rbp), %rax
	pushq	%rax
	leaq	-200(%rbp), %rax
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
	je	.L1857
	movq	-192(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	gen_expr_int
	addq	$8, %rsp
	addq	$8, %rsp
.L1857:
.L1855:
	movslq	-184(%rbp), %rax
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
	call	gen_array_bounds
	addq	$16, %rsp
.L1853:
	leaq	-184(%rbp), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
	jmp	.L1851
.L1852:
	movq	-8(%rbp), %rax
	addq	$64, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1859
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -208(%rbp)
.L1860:
	movslq	-208(%rbp), %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	addq	$64, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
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
	je	.L1861
	movslq	-208(%rbp), %rax
	movq	%rax, %rcx
	imulq	$8, %rcx, %rcx
	pushq	%rcx
	movq	-8(%rbp), %rax
	addq	$64, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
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
	call	gen_stmt
	addq	$8, %rsp
	addq	$8, %rsp
.L1862:
	leaq	-208(%rbp), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
	jmp	.L1860
.L1861:
.L1859:
	movq	-8(%rbp), %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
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
	je	.L1865
	movq	-8(%rbp), %rax
	addq	$8, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	leaq	.LC467(%rip), %rax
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
.L1865:
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1864
	leaq	.LC250(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
.L1864:
	leaq	.LC468(%rip), %rax
	pushq	%rax
	movslq	g_cur_epilogue(%rip), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	emit
	addq	$16, %rsp
	movslq	g_incoming_frame_slot(%rip), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1866
	leaq	.LC421(%rip), %rax
	pushq	%rax
	movslq	g_incoming_frame_slot(%rip), %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	emit
	addq	$16, %rsp
	leaq	.LC469(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	jmp	.L1867
.L1866:
	leaq	.LC470(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
.L1867:
	leaq	.LC471(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	.LC472(%rip), %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	addq	$8, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	-8(%rbp), %rax
	addq	$8, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	0(%rsp), %rdx
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$24, %rsp
.Lepi_360:
	leave
	ret
	.size	gen_function, .-gen_function
	.text
	.globl	codegen_emit
	.type	codegen_emit, @function
codegen_emit:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$48, %rsp
	movq	%rdi, %rax
	movq	%rax, -8(%rbp)
	movq	%rsi, %rax
	movq	%rax, -16(%rbp)
	leaq	g_out(%rip), %rax
	pushq	%rax
	movq	-16(%rbp), %rax
	pushq	%rax
	leaq	.LC473(%rip), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	subq	$8, %rsp
	movl	$0, %eax
	call	fopen
	addq	$8, %rsp
	addq	$16, %rsp
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movq	g_out(%rip), %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	xorq	$1, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1869
	leaq	.LC474(%rip), %rax
	pushq	%rax
	movq	-16(%rbp), %rax
	pushq	%rax
	movq	8(%rsp), %rdi
	movq	0(%rsp), %rsi
	movl	$0, %eax
	call	diag_fatal
	addq	$16, %rsp
	movq	$1, %rax
	negq	%rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	jmp	.Lepi_361
.L1869:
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
	leaq	g_str_count(%rip), %rax
	pushq	%rax
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	leaq	g_n_strs(%rip), %rax
	pushq	%rax
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	leaq	g_n_wstrs(%rip), %rax
	pushq	%rax
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	leaq	g_func_no(%rip), %rax
	pushq	%rax
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	leaq	.LC475(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	movq	-8(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit_globals
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	.LC9(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	.LC476(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	.LC477(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	.LC478(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	.LC35(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -24(%rbp)
.L1870:
	movslq	-24(%rbp), %rax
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
	je	.L1871
	movslq	-24(%rbp), %rax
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
	movq	%rax, -32(%rbp)
	movq	-32(%rbp), %rax
	addq	$72, %rax
	movzbl	(%rax), %edx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1874
	movq	-32(%rbp), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	gen_function
	addq	$8, %rsp
	addq	$8, %rsp
.L1874:
	leaq	g_func_no(%rip), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
.L1872:
	leaq	-24(%rbp), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
	jmp	.L1870
.L1871:
	leaq	.LC479(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	emit
	addq	$8, %rsp
	addq	$8, %rsp
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -40(%rbp)
.L1875:
	movslq	-40(%rbp), %rax
	pushq	%rax
	movslq	g_n_strs(%rip), %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setl	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1876
	movslq	-40(%rbp), %rax
	movq	%rax, %rcx
	imulq	$16, %rcx, %rcx
	pushq	%rcx
	movq	g_strs(%rip), %rax
	popq	%rcx
	addq	%rcx, %rax
	addq	$12, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movslq	-40(%rbp), %rax
	movq	%rax, %rcx
	imulq	$16, %rcx, %rcx
	pushq	%rcx
	movq	g_strs(%rip), %rax
	popq	%rcx
	addq	%rcx, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movslq	-40(%rbp), %rax
	movq	%rax, %rcx
	imulq	$16, %rcx, %rcx
	pushq	%rcx
	movq	g_strs(%rip), %rax
	popq	%rcx
	addq	%rcx, %rax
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
	call	emit_rodata_string
	addq	$8, %rsp
	addq	$24, %rsp
.L1877:
	leaq	-40(%rbp), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
	jmp	.L1875
.L1876:
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, -48(%rbp)
.L1878:
	movslq	-48(%rbp), %rax
	pushq	%rax
	movslq	g_n_wstrs(%rip), %rax
	movq	%rax, %rcx
	popq	%rax
	cmpq	%rcx, %rax
	setl	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1879
	movslq	-48(%rbp), %rax
	movq	%rax, %rcx
	imulq	$24, %rcx, %rcx
	pushq	%rcx
	movq	g_wstrs(%rip), %rax
	popq	%rcx
	addq	%rcx, %rax
	addq	$16, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movslq	-48(%rbp), %rax
	movq	%rax, %rcx
	imulq	$24, %rcx, %rcx
	pushq	%rcx
	movq	g_wstrs(%rip), %rax
	popq	%rcx
	addq	%rcx, %rax
	movq	(%rax), %rdx
	movq	%rdx, %rax
	pushq	%rax
	movslq	-48(%rbp), %rax
	movq	%rax, %rcx
	imulq	$24, %rcx, %rcx
	pushq	%rcx
	movq	g_wstrs(%rip), %rax
	popq	%rcx
	addq	%rcx, %rax
	addq	$8, %rax
	movslq	(%rax), %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	pushq	%rax
	movslq	-48(%rbp), %rax
	movq	%rax, %rcx
	imulq	$24, %rcx, %rcx
	pushq	%rcx
	movq	g_wstrs(%rip), %rax
	popq	%rcx
	addq	%rcx, %rax
	addq	$12, %rax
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
	call	emit_rodata_wstring
	addq	$32, %rsp
.L1880:
	leaq	-48(%rbp), %rax
	movq	%rax, %rcx
	movslq	(%rax), %rdx
	movq	%rdx, %r8
	addq	$1, %rdx
	movq	%rcx, %rax
	movslq	%edx, %rdx
	movl	%edx, (%rax)
	movq	%r8, %rax
	jmp	.L1878
.L1879:
	movq	g_wstrs(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	free
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	g_wstrs(%rip), %rax
	pushq	%rax
	movq	$0, %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	leaq	g_wstr_capacity(%rip), %rax
	pushq	%rax
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	movq	g_strs(%rip), %rax
	pushq	%rax
	movq	0(%rsp), %rdi
	subq	$8, %rsp
	movl	$0, %eax
	call	free
	addq	$8, %rsp
	addq	$8, %rsp
	leaq	g_strs(%rip), %rax
	pushq	%rax
	movq	$0, %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	leaq	g_str_capacity(%rip), %rax
	pushq	%rax
	movq	$0, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	popq	%rax
	movl	%edx, (%rax)
	movq	%rdx, %rax
	movq	g_out(%rip), %rax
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
	leaq	g_out(%rip), %rax
	pushq	%rax
	movq	$0, %rax
	movq	%rax, %rdx
	popq	%rax
	movq	%rdx, (%rax)
	movq	%rdx, %rax
	movl	$0, %eax
	call	diag_errors
	addq	$0, %rsp
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	testq	%rax, %rax
	setne	%al
	movzbq	%al, %rax
	testq	%rax, %rax
	je	.L1881
	movq	$1, %rax
	negq	%rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	jmp	.L1882
.L1881:
	movq	$0, %rax
.L1882:
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	movq	%rax, %rdx
	movslq	%edx, %rdx
	movq	%rdx, %rax
	jmp	.Lepi_361
.Lepi_361:
	leave
	ret
	.size	codegen_emit, .-codegen_emit
	.section .note.GNU-stack,"",@progbits
	.section .rodata
.LC0:
	.byte	114,100,105
	.byte	0
	.section .rodata
.LC1:
	.byte	114,115,105
	.byte	0
	.section .rodata
.LC2:
	.byte	114,100,120
	.byte	0
	.section .rodata
.LC3:
	.byte	114,99,120
	.byte	0
	.section .rodata
.LC4:
	.byte	114,56
	.byte	0
	.section .rodata
.LC5:
	.byte	114,57
	.byte	0
	.section .rodata
.LC6:
	.byte	9,112,117,115,104,113,9,37,37,114,97,120
	.byte	0
	.section .rodata
.LC7:
	.byte	9,112,117,115,104,113,9,37,37,37,115
	.byte	0
	.section .rodata
.LC8:
	.byte	9,112,111,112,113,9,37,37,37,115
	.byte	0
	.section .rodata
.LC9:
	.byte	9,46,115,101,99,116,105,111,110,32,46,114,111,100,97,116
	.byte	97
	.byte	0
	.section .rodata
.LC10:
	.byte	46,76,67,37,100,58
	.byte	0
	.section .rodata
.LC11:
	.byte	9,46,98,121,116,101,9
	.byte	0
	.section .rodata
.LC12:
	.byte	37,117
	.byte	0
	.section .rodata
.LC13:
	.byte	9,46,98,121,116,101,9,48
	.byte	0
	.section .rodata
.LC14:
	.byte	9,46,98,97,108,105,103,110,9,37,100
	.byte	0
	.section .rodata
.LC15:
	.byte	46,76,87,37,100,58
	.byte	0
	.section .rodata
.LC16:
	.byte	9,46,119,111,114,100,9,37,117
	.byte	0
	.section .rodata
.LC17:
	.byte	9,46,108,111,110,103,9,37,117
	.byte	0
	.section .rodata
.LC18:
	.byte	9,46,116,101,120,116
	.byte	0
	.section .rodata
.LC19:
	.byte	9,46,122,101,114,111,9,37,100
	.byte	0
	.section .rodata
.LC20:
	.byte	9,46,113,117,97,100,9,37,115
	.byte	0
	.section .rodata
.LC21:
	.byte	9,46,98,121,116,101,9,37,108,108,100
	.byte	0
	.section .rodata
.LC22:
	.byte	9,46,119,111,114,100,9,37,108,108,100
	.byte	0
	.section .rodata
.LC23:
	.byte	9,46,108,111,110,103,9,37,108,108,100
	.byte	0
	.section .rodata
.LC24:
	.byte	9,46,113,117,97,100,9,37,108,108,100
	.byte	0
	.section .rodata
.LC25:
	.byte	46,76,87,37,100
	.byte	0
	.section .rodata
.LC26:
	.byte	99,97,110,110,111,116,32,101,118,97,108,117,97,116,101,32
	.byte	102,108,111,97,116,105,110,103,45,112,111,105,110,116,32,105
	.byte	110,105,116,105,97,108,105,122,101,114,32,97,116,32,99,111
	.byte	109,112,105,108,101,32,116,105,109,101
	.byte	0
	.section .rodata
.LC27:
	.byte	99,97,110,110,111,116,32,101,118,97,108,117,97,116,101,32
	.byte	105,110,116,101,103,101,114,32,105,110,105,116,105,97,108,105
	.byte	122,101,114,32,97,116,32,99,111,109,112,105,108,101,32,116
	.byte	105,109,101
	.byte	0
	.section .rodata
.LC28:
	.byte	46,76,67,37,100
	.byte	0
	.section .rodata
.LC29:
	.byte	9,46,100,97,116,97
	.byte	0
	.section .rodata
.LC30:
	.byte	9,46,103,108,111,98,108,9,37,115
	.byte	0
	.section .rodata
.LC31:
	.byte	37,115,58
	.byte	0
	.section .rodata
.LC32:
	.byte	9,46,113,117,97,100,9,46,76,67,37,100
	.byte	0
	.section .rodata
.LC33:
	.byte	9,46,113,117,97,100,9,46,76,87,37,100
	.byte	0
	.section .rodata
.LC34:
	.byte	9,46,113,117,97,100,9,48,120,37,48,49,54,108,108,120
	.byte	0
	.section .rodata
.LC35:
	.byte	9,46,113,117,97,100,9,48
	.byte	0
	.section .rodata
.LC36:
	.byte	9,46,98,115,115
	.byte	0
	.section .rodata
.LC37:
	.byte	9,109,111,118,113,9,37,115,64,71,79,84,80,67,82,69
	.byte	76,40,37,37,114,105,112,41,44,32,37,37,114,97,120
	.byte	0
	.section .rodata
.LC38:
	.byte	9,109,111,118,113,9,37,100,40,37,37,114,98,112,41,44
	.byte	32,37,37,114,97,120
	.byte	0
	.section .rodata
.LC39:
	.byte	9,108,101,97,113,9,37,115,40,37,37,114,105,112,41,44
	.byte	32,37,37,114,97,120
	.byte	0
	.section .rodata
.LC40:
	.byte	9,108,101,97,113,9,37,100,40,37,37,114,98,112,41,44
	.byte	32,37,37,114,97,120
	.byte	0
	.section .rodata
.LC41:
	.byte	9,115,104,108,113,9,36,37,100,44,32,37,37,37,115
	.byte	0
	.section .rodata
.LC42:
	.byte	9,115,97,114,113,9,36,37,100,44,32,37,37,37,115
	.byte	0
	.section .rodata
.LC43:
	.byte	9,115,104,114,113,9,36,37,100,44,32,37,37,37,115
	.byte	0
	.section .rodata
.LC44:
	.byte	9,109,111,118,113,9,36,48,44,32,37,37,114,97,120,9
	.byte	35,32,117,110,114,101,115,111,108,118,101,100,32,37,115
	.byte	0
	.section .rodata
.LC45:
	.byte	9,109,111,118,115,98,113,9,37,115,40,37,37,114,105,112
	.byte	41,44,32,37,37,114,97,120
	.byte	0
	.section .rodata
.LC46:
	.byte	9,109,111,118,122,98,108,9,37,115,40,37,37,114,105,112
	.byte	41,44,32,37,37,101,97,120
	.byte	0
	.section .rodata
.LC47:
	.byte	9,109,111,118,115,119,113,9,37,115,40,37,37,114,105,112
	.byte	41,44,32,37,37,114,97,120
	.byte	0
	.section .rodata
.LC48:
	.byte	9,109,111,118,122,119,108,9,37,115,40,37,37,114,105,112
	.byte	41,44,32,37,37,101,97,120
	.byte	0
	.section .rodata
.LC49:
	.byte	9,109,111,118,115,108,113,9,37,115,40,37,37,114,105,112
	.byte	41,44,32,37,37,114,97,120
	.byte	0
	.section .rodata
.LC50:
	.byte	9,109,111,118,108,9,37,115,40,37,37,114,105,112,41,44
	.byte	32,37,37,101,97,120
	.byte	0
	.section .rodata
.LC51:
	.byte	9,109,111,118,113,9,37,115,40,37,37,114,105,112,41,44
	.byte	32,37,37,114,97,120
	.byte	0
	.section .rodata
.LC52:
	.byte	9,109,111,118,115,98,113,9,37,100,40,37,37,114,98,112
	.byte	41,44,32,37,37,114,97,120
	.byte	0
	.section .rodata
.LC53:
	.byte	9,109,111,118,122,98,108,9,37,100,40,37,37,114,98,112
	.byte	41,44,32,37,37,101,97,120
	.byte	0
	.section .rodata
.LC54:
	.byte	9,109,111,118,115,119,113,9,37,100,40,37,37,114,98,112
	.byte	41,44,32,37,37,114,97,120
	.byte	0
	.section .rodata
.LC55:
	.byte	9,109,111,118,122,119,108,9,37,100,40,37,37,114,98,112
	.byte	41,44,32,37,37,101,97,120
	.byte	0
	.section .rodata
.LC56:
	.byte	9,109,111,118,115,108,113,9,37,100,40,37,37,114,98,112
	.byte	41,44,32,37,37,114,97,120
	.byte	0
	.section .rodata
.LC57:
	.byte	9,109,111,118,108,9,37,100,40,37,37,114,98,112,41,44
	.byte	32,37,37,101,97,120
	.byte	0
	.section .rodata
.LC58:
	.byte	114,97,120
	.byte	0
	.section .rodata
.LC59:
	.byte	9,109,111,118,113,9,36,37,100,44,32,37,37,37,115
	.byte	0
	.section .rodata
.LC60:
	.byte	9,105,109,117,108,113,9,37,100,40,37,37,114,98,112,41
	.byte	44,32,37,37,37,115
	.byte	0
	.section .rodata
.LC61:
	.byte	9,109,111,118,113,9,37,37,114,97,120,44,32,37,100,40
	.byte	37,37,114,98,112,41
	.byte	0
	.section .rodata
.LC62:
	.byte	9,109,111,118,113,9,37,37,114,97,120,44,32,37,37,114
	.byte	99,120
	.byte	0
	.section .rodata
.LC63:
	.byte	9,105,109,117,108,113,9,37,37,114,100,120,44,32,37,37
	.byte	114,99,120
	.byte	0
	.section .rodata
.LC64:
	.byte	9,105,109,117,108,113,9,36,37,100,44,32,37,37,114,99
	.byte	120,44,32,37,37,114,99,120
	.byte	0
	.section .rodata
.LC65:
	.byte	9,97,100,100,113,9,37,37,114,99,120,44,32,37,37,114
	.byte	97,120
	.byte	0
	.section .rodata
.LC66:
	.byte	9,97,100,100,113,9,36,37,100,44,32,37,37,114,97,120
	.byte	0
	.section .rodata
.LC67:
	.byte	9,109,111,118,113,9,37,37,114,115,112,44,32,37,37,114
	.byte	97,120
	.byte	0
	.section .rodata
.LC68:
	.byte	9,109,111,118,122,119,108,9,40,37,37,114,97,120,41,44
	.byte	32,37,37,101,100,120
	.byte	0
	.section .rodata
.LC69:
	.byte	9,109,111,118,100,9,37,37,101,100,120,44,32,37,37,120
	.byte	109,109,49
	.byte	0
	.section .rodata
.LC70:
	.byte	9,118,99,118,116,112,104,50,112,115,9,37,37,120,109,109
	.byte	49,44,32,37,37,120,109,109,48
	.byte	0
	.section .rodata
.LC71:
	.byte	9,99,118,116,115,115,50,115,100,9,37,37,120,109,109,48
	.byte	44,32,37,37,120,109,109,48
	.byte	0
	.section .rodata
.LC72:
	.byte	9,99,118,116,115,100,50,115,115,9,37,37,120,109,109,48
	.byte	44,32,37,37,120,109,109,50
	.byte	0
	.section .rodata
.LC73:
	.byte	9,118,99,118,116,112,115,50,112,104,9,36,48,44,32,37
	.byte	37,120,109,109,50,44,32,37,37,120,109,109,50
	.byte	0
	.section .rodata
.LC74:
	.byte	9,112,117,115,104,113,9,37,37,114,100,120
	.byte	0
	.section .rodata
.LC75:
	.byte	9,109,111,118,100,9,37,37,120,109,109,50,44,32,37,37
	.byte	101,100,120
	.byte	0
	.section .rodata
.LC76:
	.byte	9,109,111,118,119,9,37,37,100,120,44,32,40,37,37,114
	.byte	97,120,41
	.byte	0
	.section .rodata
.LC77:
	.byte	9,112,111,112,113,9,37,37,114,100,120
	.byte	0
	.section .rodata
.LC78:
	.byte	9,99,118,116,115,115,50,115,100,9,40,37,37,114,97,120
	.byte	41,44,32,37,37,120,109,109,48
	.byte	0
	.section .rodata
.LC79:
	.byte	9,109,111,118,115,100,9,40,37,37,114,97,120,41,44,32
	.byte	37,37,120,109,109,48
	.byte	0
	.section .rodata
.LC80:
	.byte	9,109,111,118,115,98,113,9,40,37,37,114,97,120,41,44
	.byte	32,37,37,114,100,120
	.byte	0
	.section .rodata
.LC81:
	.byte	9,109,111,118,122,98,108,9,40,37,37,114,97,120,41,44
	.byte	32,37,37,101,100,120
	.byte	0
	.section .rodata
.LC82:
	.byte	9,109,111,118,115,119,113,9,40,37,37,114,97,120,41,44
	.byte	32,37,37,114,100,120
	.byte	0
	.section .rodata
.LC83:
	.byte	9,109,111,118,115,108,113,9,40,37,37,114,97,120,41,44
	.byte	32,37,37,114,100,120
	.byte	0
	.section .rodata
.LC84:
	.byte	9,109,111,118,108,9,40,37,37,114,97,120,41,44,32,37
	.byte	37,101,100,120
	.byte	0
	.section .rodata
.LC85:
	.byte	9,109,111,118,113,9,40,37,37,114,97,120,41,44,32,37
	.byte	37,114,100,120
	.byte	0
	.section .rodata
.LC86:
	.byte	99,108
	.byte	0
	.section .rodata
.LC87:
	.byte	99,120
	.byte	0
	.section .rodata
.LC88:
	.byte	101,99,120
	.byte	0
	.section .rodata
.LC89:
	.byte	9,120,99,104,103,32,37,37,37,115,44,32,40,37,37,114
	.byte	97,120,41
	.byte	0
	.section .rodata
.LC90:
	.byte	9,109,111,118,100,9,37,37,120,109,109,50,44,32,37,37
	.byte	101,99,120
	.byte	0
	.section .rodata
.LC91:
	.byte	9,109,111,118,115,115,9,37,37,120,109,109,50,44,32,40
	.byte	37,37,114,97,120,41
	.byte	0
	.section .rodata
.LC92:
	.byte	9,99,118,116,115,115,50,115,100,9,37,37,120,109,109,50
	.byte	44,32,37,37,120,109,109,48
	.byte	0
	.section .rodata
.LC93:
	.byte	9,109,111,118,113,9,37,37,120,109,109,48,44,32,37,37
	.byte	114,99,120
	.byte	0
	.section .rodata
.LC94:
	.byte	9,109,111,118,115,100,9,37,37,120,109,109,48,44,32,40
	.byte	37,37,114,97,120,41
	.byte	0
	.section .rodata
.LC95:
	.byte	9,109,111,118,113,9,37,37,37,115,44,32,37,37,114,99
	.byte	120
	.byte	0
	.section .rodata
.LC96:
	.byte	9,109,111,118,98,9,37,37,100,108,44,32,40,37,37,114
	.byte	97,120,41
	.byte	0
	.section .rodata
.LC97:
	.byte	9,109,111,118,108,9,37,37,101,100,120,44,32,40,37,37
	.byte	114,97,120,41
	.byte	0
	.section .rodata
.LC98:
	.byte	9,109,111,118,113,9,37,37,114,100,120,44,32,40,37,37
	.byte	114,97,120,41
	.byte	0
	.section .rodata
.LC99:
	.byte	9,109,111,118,113,9,37,37,37,115,44,32,40,37,37,114
	.byte	97,120,41
	.byte	0
	.section .rodata
.LC100:
	.byte	9,116,101,115,116,113,9,37,37,114,100,120,44,32,37,37
	.byte	114,100,120
	.byte	0
	.section .rodata
.LC101:
	.byte	9,115,101,116,110,101,9,37,37,100,108
	.byte	0
	.section .rodata
.LC102:
	.byte	9,109,111,118,122,98,113,9,37,37,100,108,44,32,37,37
	.byte	114,100,120
	.byte	0
	.section .rodata
.LC103:
	.byte	9,109,111,118,115,98,113,9,37,37,100,108,44,32,37,37
	.byte	114,100,120
	.byte	0
	.section .rodata
.LC104:
	.byte	9,109,111,118,115,119,113,9,37,37,100,120,44,32,37,37
	.byte	114,100,120
	.byte	0
	.section .rodata
.LC105:
	.byte	9,109,111,118,122,119,113,9,37,37,100,120,44,32,37,37
	.byte	114,100,120
	.byte	0
	.section .rodata
.LC106:
	.byte	9,109,111,118,115,108,113,9,37,37,101,100,120,44,32,37
	.byte	37,114,100,120
	.byte	0
	.section .rodata
.LC107:
	.byte	9,109,111,118,108,9,37,37,101,100,120,44,32,37,37,101
	.byte	100,120
	.byte	0
	.section .rodata
.LC108:
	.byte	9,109,111,118,113,9,37,37,114,97,120,44,32,37,37,114
	.byte	100,120
	.byte	0
	.section .rodata
.LC109:
	.byte	9,109,111,118,113,9,37,37,114,100,120,44,32,37,37,114
	.byte	97,120
	.byte	0
	.section .rodata
.LC110:
	.byte	115,101,116,101
	.byte	0
	.section .rodata
.LC111:
	.byte	115,101,116,110,101
	.byte	0
	.section .rodata
.LC112:
	.byte	115,101,116,98
	.byte	0
	.section .rodata
.LC113:
	.byte	115,101,116,108
	.byte	0
	.section .rodata
.LC114:
	.byte	115,101,116,98,101
	.byte	0
	.section .rodata
.LC115:
	.byte	115,101,116,108,101
	.byte	0
	.section .rodata
.LC116:
	.byte	115,101,116,97
	.byte	0
	.section .rodata
.LC117:
	.byte	115,101,116,103
	.byte	0
	.section .rodata
.LC118:
	.byte	115,101,116,97,101
	.byte	0
	.section .rodata
.LC119:
	.byte	115,101,116,103,101
	.byte	0
	.section .rodata
.LC120:
	.byte	9,99,109,112,113,9,37,37,114,99,120,44,32,37,37,114
	.byte	97,120
	.byte	0
	.section .rodata
.LC121:
	.byte	9,37,115,9,37,37,97,108
	.byte	0
	.section .rodata
.LC122:
	.byte	9,109,111,118,122,98,113,9,37,37,97,108,44,32,37,37
	.byte	114,97,120
	.byte	0
	.section .rodata
.LC123:
	.byte	9,115,117,98,113,9,37,37,114,99,120,44,32,37,37,114
	.byte	97,120
	.byte	0
	.section .rodata
.LC124:
	.byte	9,105,109,117,108,113,9,37,37,114,99,120,44,32,37,37
	.byte	114,97,120
	.byte	0
	.section .rodata
.LC125:
	.byte	9,120,111,114,108,9,37,37,101,100,120,44,32,37,37,101
	.byte	100,120
	.byte	0
	.section .rodata
.LC126:
	.byte	9,100,105,118,113,9,37,37,114,99,120
	.byte	0
	.section .rodata
.LC127:
	.byte	9,99,113,116,111
	.byte	0
	.section .rodata
.LC128:
	.byte	9,105,100,105,118,113,9,37,37,114,99,120
	.byte	0
	.section .rodata
.LC129:
	.byte	9,115,97,108,113,9,37,37,99,108,44,32,37,37,114,97
	.byte	120
	.byte	0
	.section .rodata
.LC130:
	.byte	9,115,104,114,113,9,37,37,99,108,44,32,37,37,114,97
	.byte	120
	.byte	0
	.section .rodata
.LC131:
	.byte	9,115,97,114,113,9,37,37,99,108,44,32,37,37,114,97
	.byte	120
	.byte	0
	.section .rodata
.LC132:
	.byte	9,97,110,100,113,9,37,37,114,99,120,44,32,37,37,114
	.byte	97,120
	.byte	0
	.section .rodata
.LC133:
	.byte	9,111,114,113,9,37,37,114,99,120,44,32,37,37,114,97
	.byte	120
	.byte	0
	.section .rodata
.LC134:
	.byte	9,120,111,114,113,9,37,37,114,99,120,44,32,37,37,114
	.byte	97,120
	.byte	0
	.section .rodata
.LC135:
	.byte	9,35,32,117,110,115,117,112,112,111,114,116,101,100,32,98
	.byte	105,110,111,112,32,37,100
	.byte	0
	.section .rodata
.LC136:
	.byte	9,109,111,118,108,9,37,37,101,97,120,44,32,37,37,101
	.byte	97,120
	.byte	0
	.section .rodata
.LC137:
	.byte	9,109,111,118,108,9,37,37,101,99,120,44,32,37,37,101
	.byte	99,120
	.byte	0
	.section .rodata
.LC138:
	.byte	95,95,98,117,105,108,116,105,110,95,116,114,97,112
	.byte	0
	.section .rodata
.LC139:
	.byte	9,117,100,50
	.byte	0
	.section .rodata
.LC140:
	.byte	95,95,98,117,105,108,116,105,110,95,118,97,95,99,111,112
	.byte	121
	.byte	0
	.section .rodata
.LC141:
	.byte	9,109,111,118,113,9,37,100,40,37,37,114,97,120,41,44
	.byte	32,37,37,114,100,120
	.byte	0
	.section .rodata
.LC142:
	.byte	9,109,111,118,113,9,37,37,114,100,120,44,32,37,100,40
	.byte	37,37,114,115,105,41
	.byte	0
	.section .rodata
.LC143:
	.byte	116,111,111,32,109,97,110,121,32,99,97,108,108,32,97,114
	.byte	103,117,109,101,110,116,115,32,40,109,97,120,32,37,100,41
	.byte	0
	.section .rodata
.LC144:
	.byte	9,115,117,98,113,9,36,37,100,44,32,37,37,114,115,112
	.byte	0
	.section .rodata
.LC145:
	.byte	9,109,111,118,115,100,9,37,37,120,109,109,48,44,32,37
	.byte	100,40,37,37,114,115,112,41
	.byte	0
	.section .rodata
.LC146:
	.byte	9,109,111,118,115,100,9,37,37,120,109,109,49,44,32,37
	.byte	100,40,37,37,114,115,112,41
	.byte	0
	.section .rodata
.LC147:
	.byte	9,99,118,116,115,100,50,115,115,9,37,37,120,109,109,48
	.byte	44,32,37,37,120,109,109,48
	.byte	0
	.section .rodata
.LC148:
	.byte	9,115,117,98,113,9,36,56,44,32,37,37,114,115,112
	.byte	0
	.section .rodata
.LC149:
	.byte	9,109,111,118,113,9,37,37,120,109,109,48,44,32,40,37
	.byte	37,114,115,112,41
	.byte	0
	.section .rodata
.LC150:
	.byte	9,109,111,118,100,9,37,37,120,109,109,50,44,32,37,37
	.byte	101,97,120
	.byte	0
	.section .rodata
.LC151:
	.byte	9,109,111,118,113,9,37,100,40,37,37,114,115,112,41,44
	.byte	32,37,37,120,109,109,37,100
	.byte	0
	.section .rodata
.LC152:
	.byte	9,109,111,118,113,9,37,100,40,37,37,114,115,112,41,44
	.byte	32,37,37,37,115
	.byte	0
	.section .rodata
.LC153:
	.byte	9,109,111,118,113,9,37,100,40,37,37,114,115,112,41,44
	.byte	32,37,37,114,97,120
	.byte	0
	.section .rodata
.LC154:
	.byte	9,109,111,118,113,9,37,37,114,97,120,44,32,37,100,40
	.byte	37,37,114,115,112,41
	.byte	0
	.section .rodata
.LC155:
	.byte	9,108,101,97,113,9,37,100,40,37,37,114,115,112,41,44
	.byte	32,37,37,114,49,48
	.byte	0
	.section .rodata
.LC156:
	.byte	9,109,111,118,108,9,36,37,100,44,32,37,37,101,97,120
	.byte	0
	.section .rodata
.LC157:
	.byte	9,99,97,108,108,113,9,42,37,100,40,37,37,114,115,112
	.byte	41
	.byte	0
	.section .rodata
.LC158:
	.byte	95,95,98,117,105,108,116,105,110,95
	.byte	0
	.section .rodata
.LC159:
	.byte	112,111,112,99,111,117,110,116,108,108
	.byte	0
	.section .rodata
.LC160:
	.byte	95,95,112,111,112,99,111,117,110,116,100,105,50
	.byte	0
	.section .rodata
.LC161:
	.byte	99,116,122,108,108
	.byte	0
	.section .rodata
.LC162:
	.byte	95,95,99,116,122,100,105,50
	.byte	0
	.section .rodata
.LC163:
	.byte	99,108,122,108,108
	.byte	0
	.section .rodata
.LC164:
	.byte	95,95,99,108,122,100,105,50
	.byte	0
	.section .rodata
.LC165:
	.byte	112,111,112,99,111,117,110,116,108
	.byte	0
	.section .rodata
.LC166:
	.byte	95,95,112,111,112,99,111,117,110,116,115,105,50
	.byte	0
	.section .rodata
.LC167:
	.byte	99,116,122,108
	.byte	0
	.section .rodata
.LC168:
	.byte	95,95,99,116,122,115,105,50
	.byte	0
	.section .rodata
.LC169:
	.byte	99,108,122,108
	.byte	0
	.section .rodata
.LC170:
	.byte	95,95,99,108,122,115,105,50
	.byte	0
	.section .rodata
.LC171:
	.byte	112,111,112,99,111,117,110,116
	.byte	0
	.section .rodata
.LC172:
	.byte	99,116,122
	.byte	0
	.section .rodata
.LC173:
	.byte	99,108,122
	.byte	0
	.section .rodata
.LC174:
	.byte	98,115,119,97,112,49,54
	.byte	0
	.section .rodata
.LC175:
	.byte	95,95,98,115,119,97,112,104,105,50
	.byte	0
	.section .rodata
.LC176:
	.byte	98,115,119,97,112,51,50
	.byte	0
	.section .rodata
.LC177:
	.byte	95,95,98,115,119,97,112,115,105,50
	.byte	0
	.section .rodata
.LC178:
	.byte	98,115,119,97,112,54,52
	.byte	0
	.section .rodata
.LC179:
	.byte	95,95,98,115,119,97,112,100,105,50
	.byte	0
	.section .rodata
.LC180:
	.byte	9,99,97,108,108,9,37,115
	.byte	0
	.section .rodata
.LC181:
	.byte	9,97,100,100,113,9,36,56,44,32,37,37,114,115,112
	.byte	0
	.section .rodata
.LC182:
	.byte	9,97,100,100,113,9,36,37,100,44,32,37,37,114,115,112
	.byte	0
	.section .rodata
.LC183:
	.byte	9,109,111,118,122,98,108,9,40,37,37,114,97,120,41,44
	.byte	32,37,37,101,97,120
	.byte	0
	.section .rodata
.LC184:
	.byte	9,109,111,118,122,119,108,9,40,37,37,114,97,120,41,44
	.byte	32,37,37,101,97,120
	.byte	0
	.section .rodata
.LC185:
	.byte	9,109,111,118,108,9,40,37,37,114,97,120,41,44,32,37
	.byte	37,101,97,120
	.byte	0
	.section .rodata
.LC186:
	.byte	9,109,111,118,113,9,40,37,37,114,97,120,41,44,32,37
	.byte	37,114,97,120
	.byte	0
	.section .rodata
.LC187:
	.byte	9,115,104,108,113,9,36,37,100,44,32,37,37,114,97,120
	.byte	0
	.section .rodata
.LC188:
	.byte	9,37,115,113,9,36,37,100,44,32,37,37,114,97,120
	.byte	0
	.section .rodata
.LC189:
	.byte	115,97,114
	.byte	0
	.section .rodata
.LC190:
	.byte	115,104,114
	.byte	0
	.section .rodata
.LC191:
	.byte	9,109,111,118,122,98,108,9,40,37,37,114,97,120,41,44
	.byte	32,37,37,101,99,120
	.byte	0
	.section .rodata
.LC192:
	.byte	9,109,111,118,122,119,108,9,40,37,37,114,97,120,41,44
	.byte	32,37,37,101,99,120
	.byte	0
	.section .rodata
.LC193:
	.byte	9,109,111,118,108,9,40,37,37,114,97,120,41,44,32,37
	.byte	37,101,99,120
	.byte	0
	.section .rodata
.LC194:
	.byte	9,109,111,118,113,9,40,37,37,114,97,120,41,44,32,37
	.byte	37,114,99,120
	.byte	0
	.section .rodata
.LC195:
	.byte	9,109,111,118,97,98,115,113,9,36,37,108,108,100,44,32
	.byte	37,37,114,56
	.byte	0
	.section .rodata
.LC196:
	.byte	9,97,110,100,113,9,37,37,114,56,44,32,37,37,114,100
	.byte	120
	.byte	0
	.section .rodata
.LC197:
	.byte	9,115,104,108,113,9,36,37,100,44,32,37,37,114,100,120
	.byte	0
	.section .rodata
.LC198:
	.byte	9,97,110,100,113,9,37,37,114,56,44,32,37,37,114,99
	.byte	120
	.byte	0
	.section .rodata
.LC199:
	.byte	9,111,114,113,9,37,37,114,100,120,44,32,37,37,114,99
	.byte	120
	.byte	0
	.section .rodata
.LC200:
	.byte	9,109,111,118,98,9,37,37,99,108,44,32,40,37,37,114
	.byte	97,120,41
	.byte	0
	.section .rodata
.LC201:
	.byte	9,109,111,118,119,9,37,37,99,120,44,32,40,37,37,114
	.byte	97,120,41
	.byte	0
	.section .rodata
.LC202:
	.byte	9,109,111,118,108,9,37,37,101,99,120,44,32,40,37,37
	.byte	114,97,120,41
	.byte	0
	.section .rodata
.LC203:
	.byte	9,109,111,118,113,9,37,37,114,99,120,44,32,40,37,37
	.byte	114,97,120,41
	.byte	0
	.section .rodata
.LC204:
	.byte	9,109,111,118,113,9,36,37,100,44,32,37,37,114,99,120
	.byte	0
	.section .rodata
.LC205:
	.byte	9,105,109,117,108,113,9,37,37,114,100,120,44,32,37,37
	.byte	37,115
	.byte	0
	.section .rodata
.LC206:
	.byte	9,105,109,117,108,113,9,36,37,100,44,32,37,37,37,115
	.byte	44,32,37,37,37,115
	.byte	0
	.section .rodata
.LC207:
	.byte	99,118,116,115,105,50,115,115,113
	.byte	0
	.section .rodata
.LC208:
	.byte	99,118,116,115,105,50,115,100,113
	.byte	0
	.section .rodata
.LC209:
	.byte	9,116,101,115,116,113,9,37,37,114,97,120,44,32,37,37
	.byte	114,97,120
	.byte	0
	.section .rodata
.LC210:
	.byte	9,106,115,9,46,76,37,100
	.byte	0
	.section .rodata
.LC211:
	.byte	9,37,115,9,37,37,114,97,120,44,32,37,37,120,109,109
	.byte	48
	.byte	0
	.section .rodata
.LC212:
	.byte	9,106,109,112,9,46,76,37,100
	.byte	0
	.section .rodata
.LC213:
	.byte	46,76,37,100,58
	.byte	0
	.section .rodata
.LC214:
	.byte	9,97,110,100,108,9,36,49,44,32,37,37,101,99,120
	.byte	0
	.section .rodata
.LC215:
	.byte	9,115,104,114,113,9,37,37,114,97,120
	.byte	0
	.section .rodata
.LC216:
	.byte	9,97,100,100,115,115,9,37,37,120,109,109,48,44,32,37
	.byte	37,120,109,109,48
	.byte	0
	.section .rodata
.LC217:
	.byte	9,97,100,100,115,100,9,37,37,120,109,109,48,44,32,37
	.byte	37,120,109,109,48
	.byte	0
	.section .rodata
.LC218:
	.byte	9,115,117,98,113,9,36,49,54,44,32,37,37,114,115,112
	.byte	0
	.section .rodata
.LC219:
	.byte	9,109,111,118,115,100,9,37,37,120,109,109,48,44,32,40
	.byte	37,37,114,115,112,41
	.byte	0
	.section .rodata
.LC220:
	.byte	9,109,111,118,115,100,9,40,37,37,114,115,112,41,44,32
	.byte	37,37,120,109,109,49
	.byte	0
	.section .rodata
.LC221:
	.byte	9,97,100,100,113,9,36,49,54,44,32,37,37,114,115,112
	.byte	0
	.section .rodata
.LC222:
	.byte	9,117,99,111,109,105,115,100,9,37,37,120,109,109,49,44
	.byte	32,37,37,120,109,109,48
	.byte	0
	.section .rodata
.LC223:
	.byte	9,115,101,116,97,9,37,37,97,108
	.byte	0
	.section .rodata
.LC224:
	.byte	9,115,101,116,97,101,9,37,37,97,108
	.byte	0
	.section .rodata
.LC225:
	.byte	9,117,99,111,109,105,115,100,9,37,37,120,109,109,48,44
	.byte	32,37,37,120,109,109,49
	.byte	0
	.section .rodata
.LC226:
	.byte	9,115,101,116,110,112,9,37,37,100,108
	.byte	0
	.section .rodata
.LC227:
	.byte	9,97,110,100,98,9,37,37,100,108,44,32,37,37,97,108
	.byte	0
	.section .rodata
.LC228:
	.byte	9,115,101,116,112,9,37,37,100,108
	.byte	0
	.section .rodata
.LC229:
	.byte	9,111,114,98,9,37,37,100,108,44,32,37,37,97,108
	.byte	0
	.section .rodata
.LC230:
	.byte	9,117,99,111,109,105,115,100,9,37,37,120,109,109,50,44
	.byte	32,37,37,37,115
	.byte	0
	.section .rodata
.LC231:
	.byte	9,115,101,116,110,101,9,37,37,97,108
	.byte	0
	.section .rodata
.LC232:
	.byte	9,120,111,114,112,100,9,37,37,120,109,109,50,44,32,37
	.byte	37,120,109,109,50
	.byte	0
	.section .rodata
.LC233:
	.byte	120,109,109,48
	.byte	0
	.section .rodata
.LC234:
	.byte	120,109,109,49
	.byte	0
	.section .rodata
.LC235:
	.byte	9,109,111,118,97,98,115,113,9,36,48,120,52,51,101,48
	.byte	48,48,48,48,48,48,48,48,48,48,48,48,44,32,37,37
	.byte	114,100,120
	.byte	0
	.section .rodata
.LC236:
	.byte	9,109,111,118,113,9,37,37,114,100,120,44,32,37,37,120
	.byte	109,109,49
	.byte	0
	.section .rodata
.LC237:
	.byte	9,106,98,9,46,76,37,100
	.byte	0
	.section .rodata
.LC238:
	.byte	9,115,117,98,115,100,9,37,37,120,109,109,49,44,32,37
	.byte	37,120,109,109,48
	.byte	0
	.section .rodata
.LC239:
	.byte	9,99,118,116,116,115,100,50,115,105,113,9,37,37,120,109
	.byte	109,48,44,32,37,37,114,97,120
	.byte	0
	.section .rodata
.LC240:
	.byte	9,98,116,115,113,9,36,54,51,44,32,37,37,114,97,120
	.byte	0
	.section .rodata
.LC241:
	.byte	97,108
	.byte	0
	.section .rodata
.LC242:
	.byte	97,120
	.byte	0
	.section .rodata
.LC243:
	.byte	101,97,120
	.byte	0
	.section .rodata
.LC244:
	.byte	9,108,111,99,107,32,120,97,100,100,32,37,37,37,115,44
	.byte	32,40,37,37,114,99,120,41
	.byte	0
	.section .rodata
.LC245:
	.byte	9,109,111,118,100,9,37,37,120,109,109,48,44,32,37,37
	.byte	101,99,120
	.byte	0
	.section .rodata
.LC246:
	.byte	9,109,111,118,9,40,37,37,114,56,41,44,32,37,37,37
	.byte	115
	.byte	0
	.section .rodata
.LC247:
	.byte	9,108,111,99,107,32,99,109,112,120,99,104,103,32,37,37
	.byte	37,115,44,32,40,37,37,114,57,41
	.byte	0
	.section .rodata
.LC248:
	.byte	9,106,101,9,46,76,37,100
	.byte	0
	.section .rodata
.LC249:
	.byte	9,109,111,118,9,37,37,37,115,44,32,40,37,37,114,56
	.byte	41
	.byte	0
	.section .rodata
.LC250:
	.byte	9,120,111,114,108,9,37,37,101,97,120,44,32,37,37,101
	.byte	97,120
	.byte	0
	.section .rodata
.LC251:
	.byte	9,109,111,118,108,9,36,49,44,32,37,37,101,97,120
	.byte	0
	.section .rodata
.LC252:
	.byte	9,109,111,118,100,9,37,37,101,99,120,44,32,37,37,120
	.byte	109,109,49
	.byte	0
	.section .rodata
.LC253:
	.byte	9,109,111,118,100,9,37,37,101,99,120,44,32,37,37,120
	.byte	109,109,48
	.byte	0
	.section .rodata
.LC254:
	.byte	9,109,111,118,113,9,37,37,114,99,120,44,32,37,37,120
	.byte	109,109,48
	.byte	0
	.section .rodata
.LC255:
	.byte	9,109,111,118,113,9,37,37,114,99,120,44,32,37,37,114
	.byte	97,120
	.byte	0
	.section .rodata
.LC256:
	.byte	9,109,111,118,97,112,100,9,37,37,120,109,109,48,44,32
	.byte	37,37,120,109,109,52
	.byte	0
	.section .rodata
.LC257:
	.byte	9,109,111,118,113,9,37,37,114,97,120,44,32,37,37,114
	.byte	56
	.byte	0
	.section .rodata
.LC258:
	.byte	9,109,111,118,122,98,108,9,40,37,37,114,57,41,44,32
	.byte	37,37,101,97,120
	.byte	0
	.section .rodata
.LC259:
	.byte	100,108
	.byte	0
	.section .rodata
.LC260:
	.byte	9,109,111,118,122,119,108,9,40,37,37,114,57,41,44,32
	.byte	37,37,101,97,120
	.byte	0
	.section .rodata
.LC261:
	.byte	100,120
	.byte	0
	.section .rodata
.LC262:
	.byte	9,109,111,118,108,9,40,37,37,114,57,41,44,32,37,37
	.byte	101,97,120
	.byte	0
	.section .rodata
.LC263:
	.byte	101,100,120
	.byte	0
	.section .rodata
.LC264:
	.byte	9,109,111,118,113,9,40,37,37,114,57,41,44,32,37,37
	.byte	114,97,120
	.byte	0
	.section .rodata
.LC265:
	.byte	9,109,111,118,113,9,37,37,114,97,120,44,32,37,37,114
	.byte	49,48
	.byte	0
	.section .rodata
.LC266:
	.byte	9,109,111,118,97,112,100,9,37,37,120,109,109,52,44,32
	.byte	37,37,120,109,109,49
	.byte	0
	.section .rodata
.LC267:
	.byte	9,97,100,100,113,9,36,49,44,32,37,37,114,97,120
	.byte	0
	.section .rodata
.LC268:
	.byte	9,115,117,98,113,9,36,49,44,32,37,37,114,97,120
	.byte	0
	.section .rodata
.LC269:
	.byte	9,109,111,118,113,9,37,37,114,56,44,32,37,37,114,99
	.byte	120
	.byte	0
	.section .rodata
.LC270:
	.byte	9,109,111,118,113,9,37,37,114,49,48,44,32,37,37,114
	.byte	97,120
	.byte	0
	.section .rodata
.LC271:
	.byte	9,106,110,101,9,46,76,37,100
	.byte	0
	.section .rodata
.LC272:
	.byte	9,109,111,118,97,112,100,9,37,37,120,109,109,48,44,32
	.byte	37,37,120,109,109,49
	.byte	0
	.section .rodata
.LC273:
	.byte	9,109,111,118,113,9,40,37,37,114,115,112,41,44,32,37
	.byte	37,114,97,120
	.byte	0
	.section .rodata
.LC274:
	.byte	9,109,111,118,113,9,36,37,108,100,44,32,37,37,114,97
	.byte	120
	.byte	0
	.section .rodata
.LC275:
	.byte	9,109,111,118,113,9,36,49,44,32,37,37,114,97,120
	.byte	0
	.section .rodata
.LC276:
	.byte	9,109,111,118,113,9,36,48,44,32,37,37,114,97,120
	.byte	0
	.section .rodata
.LC277:
	.byte	9,109,111,118,113,9,36,48,44,32,37,37,114,97,120,9
	.byte	35,32,105,110,105,116,45,108,105,115,116,32,105,110,32,101
	.byte	120,112,114,32,99,111,110,116,101,120,116
	.byte	0
	.section .rodata
.LC278:
	.byte	9,108,101,97,113,9,46,76,67,37,100,40,37,37,114,105
	.byte	112,41,44,32,37,37,114,97,120
	.byte	0
	.section .rodata
.LC279:
	.byte	9,108,101,97,113,9,46,76,87,37,100,40,37,37,114,105
	.byte	112,41,44,32,37,37,114,97,120
	.byte	0
	.section .rodata
.LC280:
	.byte	9,109,111,118,97,98,115,113,9,36,48,120,37,108,108,120
	.byte	44,32,37,37,114,97,120
	.byte	0
	.section .rodata
.LC281:
	.byte	9,35,32,102,108,111,97,116,32,108,105,116,101,114,97,108
	.byte	32,40,105,110,116,32,99,111,110,116,101,120,116,41
	.byte	0
	.section .rodata
.LC282:
	.byte	9,109,111,118,113,9,36,37,100,44,32,37,37,114,97,120
	.byte	0
	.section .rodata
.LC283:
	.byte	9,109,111,118,113,9,37,37,120,109,109,48,44,32,37,37
	.byte	114,97,120
	.byte	0
	.section .rodata
.LC284:
	.byte	9,120,111,114,113,9,36,49,44,32,37,37,114,97,120
	.byte	0
	.section .rodata
.LC285:
	.byte	9,110,101,103,113,9,37,37,114,97,120
	.byte	0
	.section .rodata
.LC286:
	.byte	9,110,111,116,113,9,37,37,114,97,120
	.byte	0
	.section .rodata
.LC287:
	.byte	9,37,115,9,36,37,100,44,32,37,37,114,97,120
	.byte	0
	.section .rodata
.LC288:
	.byte	97,100,100,113
	.byte	0
	.section .rodata
.LC289:
	.byte	115,117,98,113
	.byte	0
	.section .rodata
.LC290:
	.byte	9,109,111,118,113,9,37,37,114,56,44,32,37,37,114,97
	.byte	120
	.byte	0
	.section .rodata
.LC291:
	.byte	9,109,111,118,113,9,37,37,114,100,120,44,32,37,37,114
	.byte	56
	.byte	0
	.section .rodata
.LC292:
	.byte	9,37,115,9,37,37,114,97,120,44,32,37,37,114,100,120
	.byte	0
	.section .rodata
.LC293:
	.byte	9,37,115,9,36,37,100,44,32,37,37,114,100,120
	.byte	0
	.section .rodata
.LC294:
	.byte	9,109,111,118,108,9,36,37,100,44,32,40,37,37,114,97
	.byte	120,41
	.byte	0
	.section .rodata
.LC295:
	.byte	9,109,111,118,108,9,36,37,100,44,32,52,40,37,37,114
	.byte	97,120,41
	.byte	0
	.section .rodata
.LC296:
	.byte	9,109,111,118,113,9,37,100,40,37,37,114,98,112,41,44
	.byte	32,37,37,114,99,120
	.byte	0
	.section .rodata
.LC297:
	.byte	9,97,100,100,113,9,36,37,100,44,32,37,37,114,99,120
	.byte	0
	.section .rodata
.LC298:
	.byte	9,108,101,97,113,9,37,100,40,37,37,114,98,112,41,44
	.byte	32,37,37,114,99,120
	.byte	0
	.section .rodata
.LC299:
	.byte	9,109,111,118,113,9,37,37,114,99,120,44,32,56,40,37
	.byte	37,114,97,120,41
	.byte	0
	.section .rodata
.LC300:
	.byte	9,109,111,118,113,9,37,37,114,99,120,44,32,49,54,40
	.byte	37,37,114,97,120,41
	.byte	0
	.section .rodata
.LC301:
	.byte	9,99,109,112,108,9,36,52,56,44,32,37,37,101,99,120
	.byte	0
	.section .rodata
.LC302:
	.byte	9,106,97,101,9,46,76,37,100
	.byte	0
	.section .rodata
.LC303:
	.byte	9,109,111,118,113,9,49,54,40,37,37,114,97,120,41,44
	.byte	32,37,37,114,100,120
	.byte	0
	.section .rodata
.LC304:
	.byte	9,97,100,100,113,9,37,37,114,99,120,44,32,37,37,114
	.byte	100,120
	.byte	0
	.section .rodata
.LC305:
	.byte	9,97,100,100,108,9,36,56,44,32,40,37,37,114,97,120
	.byte	41
	.byte	0
	.section .rodata
.LC306:
	.byte	9,109,111,118,113,9,56,40,37,37,114,97,120,41,44,32
	.byte	37,37,114,100,120
	.byte	0
	.section .rodata
.LC307:
	.byte	9,97,100,100,113,9,36,56,44,32,56,40,37,37,114,97
	.byte	120,41
	.byte	0
	.section .rodata
.LC308:
	.byte	9,109,111,118,122,98,108,9,40,37,37,114,100,120,41,44
	.byte	32,37,37,101,97,120
	.byte	0
	.section .rodata
.LC309:
	.byte	9,109,111,118,122,119,108,9,40,37,37,114,100,120,41,44
	.byte	32,37,37,101,97,120
	.byte	0
	.section .rodata
.LC310:
	.byte	9,109,111,118,115,108,113,9,40,37,37,114,100,120,41,44
	.byte	32,37,37,114,97,120
	.byte	0
	.section .rodata
.LC311:
	.byte	9,109,111,118,108,9,40,37,37,114,100,120,41,44,32,37
	.byte	37,101,97,120
	.byte	0
	.section .rodata
.LC312:
	.byte	9,109,111,118,113,9,40,37,37,114,100,120,41,44,32,37
	.byte	37,114,97,120
	.byte	0
	.section .rodata
.LC313:
	.byte	9,109,102,101,110,99,101
	.byte	0
	.section .rodata
.LC314:
	.byte	9,105,109,117,108,113,9,37,37,114,100,120,44,32,37,37
	.byte	114,97,120
	.byte	0
	.section .rodata
.LC315:
	.byte	9,105,109,117,108,113,9,36,37,100,44,32,37,37,114,97
	.byte	120
	.byte	0
	.section .rodata
.LC316:
	.byte	9,97,100,100,113,9,37,37,114,56,44,32,37,37,114,97
	.byte	120
	.byte	0
	.section .rodata
.LC317:
	.byte	97,115,115,105,103,110,109,101,110,116,32,116,111,32,97,114
	.byte	114,97,121,115,32,105,115,32,110,111,116,32,115,117,112,112
	.byte	111,114,116,101,100
	.byte	0
	.section .rodata
.LC318:
	.byte	9,109,111,118,113,9,37,37,114,97,120,44,32,37,37,114
	.byte	115,105
	.byte	0
	.section .rodata
.LC319:
	.byte	9,109,111,118,113,9,37,100,40,37,37,114,115,105,41,44
	.byte	32,37,37,114,100,120
	.byte	0
	.section .rodata
.LC320:
	.byte	9,109,111,118,113,9,37,37,114,100,120,44,32,37,100,40
	.byte	37,37,114,97,120,41
	.byte	0
	.section .rodata
.LC321:
	.byte	9,109,111,118,122,98,108,9,37,100,40,37,37,114,115,105
	.byte	41,44,32,37,37,101,100,120
	.byte	0
	.section .rodata
.LC322:
	.byte	9,109,111,118,98,9,37,37,100,108,44,32,37,100,40,37
	.byte	37,114,97,120,41
	.byte	0
	.section .rodata
.LC323:
	.byte	9,109,111,118,108,9,36,48,44,32,37,37,101,97,120,9
	.byte	35,32,117,110,115,117,112,112,111,114,116,101,100,32,101,120
	.byte	112,114,32,107,105,110,100,32,37,100
	.byte	0
	.section .rodata
.LC324:
	.byte	97,100,100,115,115
	.byte	0
	.section .rodata
.LC325:
	.byte	97,100,100,115,100
	.byte	0
	.section .rodata
.LC326:
	.byte	115,117,98,115,115
	.byte	0
	.section .rodata
.LC327:
	.byte	115,117,98,115,100
	.byte	0
	.section .rodata
.LC328:
	.byte	109,117,108,115,115
	.byte	0
	.section .rodata
.LC329:
	.byte	109,117,108,115,100
	.byte	0
	.section .rodata
.LC330:
	.byte	100,105,118,115,115
	.byte	0
	.section .rodata
.LC331:
	.byte	100,105,118,115,100
	.byte	0
	.section .rodata
.LC332:
	.byte	9,99,118,116,115,100,50,115,115,9,37,37,120,109,109,49
	.byte	44,32,37,37,120,109,109,49
	.byte	0
	.section .rodata
.LC333:
	.byte	9,37,115,9,37,37,120,109,109,49,44,32,37,37,120,109
	.byte	109,48
	.byte	0
	.section .rodata
.LC334:
	.byte	9,109,111,118,97,98,115,113,9,36,48,120,51,102,102,48
	.byte	48,48,48,48,48,48,48,48,48,48,48,48,44,32,37,37
	.byte	114,100,120
	.byte	0
	.section .rodata
.LC335:
	.byte	9,109,111,118,113,9,37,37,114,100,120,44,32,37,37,120
	.byte	109,109,52
	.byte	0
	.section .rodata
.LC336:
	.byte	9,109,111,118,108,9,40,37,37,114,99,120,41,44,32,37
	.byte	37,101,97,120
	.byte	0
	.section .rodata
.LC337:
	.byte	9,109,111,118,100,9,37,37,101,97,120,44,32,37,37,120
	.byte	109,109,48
	.byte	0
	.section .rodata
.LC338:
	.byte	9,109,111,118,113,9,40,37,37,114,99,120,41,44,32,37
	.byte	37,114,97,120
	.byte	0
	.section .rodata
.LC339:
	.byte	9,109,111,118,113,9,37,37,114,97,120,44,32,37,37,120
	.byte	109,109,48
	.byte	0
	.section .rodata
.LC340:
	.byte	9,109,111,118,97,112,100,9,37,37,120,109,109,48,44,32
	.byte	37,37,120,109,109,51
	.byte	0
	.section .rodata
.LC341:
	.byte	9,109,111,118,100,9,37,37,120,109,109,48,44,32,37,37
	.byte	101,100,120
	.byte	0
	.section .rodata
.LC342:
	.byte	9,108,111,99,107,32,99,109,112,120,99,104,103,108,9,37
	.byte	37,101,100,120,44,32,40,37,37,114,99,120,41
	.byte	0
	.section .rodata
.LC343:
	.byte	9,109,111,118,113,9,37,37,120,109,109,48,44,32,37,37
	.byte	114,100,120
	.byte	0
	.section .rodata
.LC344:
	.byte	9,108,111,99,107,32,99,109,112,120,99,104,103,113,9,37
	.byte	37,114,100,120,44,32,40,37,37,114,99,120,41
	.byte	0
	.section .rodata
.LC345:
	.byte	9,109,111,118,97,112,100,9,37,37,120,109,109,51,44,32
	.byte	37,37,120,109,109,48
	.byte	0
	.section .rodata
.LC346:
	.byte	9,120,111,114,112,115,9,37,37,120,109,109,48,44,32,37
	.byte	37,120,109,109,48
	.byte	0
	.section .rodata
.LC347:
	.byte	9,99,118,116,115,105,50,115,100,113,9,37,37,114,97,120
	.byte	44,32,37,37,120,109,109,48
	.byte	0
	.section .rodata
.LC348:
	.byte	9,109,111,118,108,9,52,40,37,37,114,97,120,41,44,32
	.byte	37,37,101,99,120
	.byte	0
	.section .rodata
.LC349:
	.byte	9,99,109,112,108,9,36,49,55,54,44,32,37,37,101,99
	.byte	120
	.byte	0
	.section .rodata
.LC350:
	.byte	9,97,100,100,108,9,36,49,54,44,32,52,40,37,37,114
	.byte	97,120,41
	.byte	0
	.section .rodata
.LC351:
	.byte	9,109,111,118,115,115,9,40,37,37,114,100,120,41,44,32
	.byte	37,37,120,109,109,48
	.byte	0
	.section .rodata
.LC352:
	.byte	9,109,111,118,115,100,9,40,37,37,114,100,120,41,44,32
	.byte	37,37,120,109,109,48
	.byte	0
	.section .rodata
.LC353:
	.byte	46,76,70,37,100,58
	.byte	0
	.section .rodata
.LC354:
	.byte	9,109,111,118,115,100,9,46,76,70,37,100,40,37,37,114
	.byte	105,112,41,44,32,37,37,120,109,109,48
	.byte	0
	.section .rodata
.LC355:
	.byte	9,109,111,118,115,100,9,46,76,67,110,101,103,40,37,37
	.byte	114,105,112,41,44,32,37,37,120,109,109,49
	.byte	0
	.section .rodata
.LC356:
	.byte	9,120,111,114,112,100,9,37,37,120,109,109,49,44,32,37
	.byte	37,120,109,109,48
	.byte	0
	.section .rodata
.LC357:
	.byte	9,109,111,118,115,100,9,37,37,120,109,109,48,44,32,37
	.byte	37,120,109,109,49
	.byte	0
	.section .rodata
.LC358:
	.byte	46,76,90,37,100,58
	.byte	0
	.section .rodata
.LC359:
	.byte	9,109,111,118,115,100,9,46,76,90,37,100,40,37,37,114
	.byte	105,112,41,44,32,37,37,120,109,109,48
	.byte	0
	.section .rodata
.LC360:
	.byte	9,109,111,118,115,100,9,46,76,90,37,100,43,56,40,37
	.byte	37,114,105,112,41,44,32,37,37,120,109,109,49
	.byte	0
	.section .rodata
.LC361:
	.byte	9,120,111,114,112,115,9,37,37,120,109,109,49,44,32,37
	.byte	37,120,109,109,49
	.byte	0
	.section .rodata
.LC362:
	.byte	9,109,111,118,115,100,9,37,115,40,37,37,114,105,112,41
	.byte	44,32,37,37,120,109,109,48
	.byte	0
	.section .rodata
.LC363:
	.byte	9,109,111,118,115,100,9,37,115,43,56,40,37,37,114,105
	.byte	112,41,44,32,37,37,120,109,109,49
	.byte	0
	.section .rodata
.LC364:
	.byte	9,109,111,118,115,100,9,37,100,40,37,37,114,98,112,41
	.byte	44,32,37,37,120,109,109,48
	.byte	0
	.section .rodata
.LC365:
	.byte	9,109,111,118,115,100,9,37,100,40,37,37,114,98,112,41
	.byte	44,32,37,37,120,109,109,49
	.byte	0
	.section .rodata
.LC366:
	.byte	9,109,111,118,115,100,9,56,40,37,37,114,97,120,41,44
	.byte	32,37,37,120,109,109,49
	.byte	0
	.section .rodata
.LC367:
	.byte	9,109,111,118,115,100,9,37,37,120,109,109,49,44,32,37
	.byte	37,120,109,109,48
	.byte	0
	.section .rodata
.LC368:
	.byte	9,109,111,118,115,100,9,37,37,120,109,109,49,44,32,56
	.byte	40,37,37,114,115,112,41
	.byte	0
	.section .rodata
.LC369:
	.byte	9,109,111,118,115,100,9,40,37,37,114,115,112,41,44,32
	.byte	37,37,120,109,109,50
	.byte	0
	.section .rodata
.LC370:
	.byte	9,97,100,100,115,100,9,37,37,120,109,109,50,44,32,37
	.byte	37,120,109,109,48
	.byte	0
	.section .rodata
.LC371:
	.byte	9,109,111,118,115,100,9,56,40,37,37,114,115,112,41,44
	.byte	32,37,37,120,109,109,51
	.byte	0
	.section .rodata
.LC372:
	.byte	9,97,100,100,115,100,9,37,37,120,109,109,51,44,32,37
	.byte	37,120,109,109,49
	.byte	0
	.section .rodata
.LC373:
	.byte	9,115,117,98,115,100,9,37,37,120,109,109,50,44,32,37
	.byte	37,120,109,109,48
	.byte	0
	.section .rodata
.LC374:
	.byte	9,115,117,98,115,100,9,37,37,120,109,109,51,44,32,37
	.byte	37,120,109,109,49
	.byte	0
	.section .rodata
.LC375:
	.byte	9,109,111,118,115,100,9,37,37,120,109,109,48,44,32,37
	.byte	37,120,109,109,52
	.byte	0
	.section .rodata
.LC376:
	.byte	9,109,111,118,115,100,9,37,37,120,109,109,49,44,32,37
	.byte	37,120,109,109,53
	.byte	0
	.section .rodata
.LC377:
	.byte	9,109,117,108,115,100,9,37,37,120,109,109,52,44,32,37
	.byte	37,120,109,109,50
	.byte	0
	.section .rodata
.LC378:
	.byte	9,109,117,108,115,100,9,37,37,120,109,109,53,44,32,37
	.byte	37,120,109,109,51
	.byte	0
	.section .rodata
.LC379:
	.byte	9,115,117,98,115,100,9,37,37,120,109,109,51,44,32,37
	.byte	37,120,109,109,50
	.byte	0
	.section .rodata
.LC380:
	.byte	9,109,111,118,115,100,9,40,37,37,114,115,112,41,44,32
	.byte	37,37,120,109,109,48
	.byte	0
	.section .rodata
.LC381:
	.byte	9,109,117,108,115,100,9,37,37,120,109,109,53,44,32,37
	.byte	37,120,109,109,48
	.byte	0
	.section .rodata
.LC382:
	.byte	9,109,111,118,115,100,9,56,40,37,37,114,115,112,41,44
	.byte	32,37,37,120,109,109,49
	.byte	0
	.section .rodata
.LC383:
	.byte	9,109,117,108,115,100,9,37,37,120,109,109,52,44,32,37
	.byte	37,120,109,109,49
	.byte	0
	.section .rodata
.LC384:
	.byte	9,97,100,100,115,100,9,37,37,120,109,109,49,44,32,37
	.byte	37,120,109,109,48
	.byte	0
	.section .rodata
.LC385:
	.byte	9,109,111,118,115,100,9,37,37,120,109,109,48,44,32,37
	.byte	37,120,109,109,51
	.byte	0
	.section .rodata
.LC386:
	.byte	9,109,111,118,115,100,9,37,37,120,109,109,50,44,32,37
	.byte	37,120,109,109,48
	.byte	0
	.section .rodata
.LC387:
	.byte	9,109,111,118,115,100,9,37,37,120,109,109,51,44,32,37
	.byte	37,120,109,109,49
	.byte	0
	.section .rodata
.LC388:
	.byte	9,109,111,118,115,100,9,37,37,120,109,109,48,44,32,37
	.byte	37,120,109,109,54
	.byte	0
	.section .rodata
.LC389:
	.byte	9,109,117,108,115,100,9,37,37,120,109,109,54,44,32,37
	.byte	37,120,109,109,54
	.byte	0
	.section .rodata
.LC390:
	.byte	9,109,111,118,115,100,9,37,37,120,109,109,49,44,32,37
	.byte	37,120,109,109,55
	.byte	0
	.section .rodata
.LC391:
	.byte	9,109,117,108,115,100,9,37,37,120,109,109,55,44,32,37
	.byte	37,120,109,109,55
	.byte	0
	.section .rodata
.LC392:
	.byte	9,97,100,100,115,100,9,37,37,120,109,109,55,44,32,37
	.byte	37,120,109,109,54
	.byte	0
	.section .rodata
.LC393:
	.byte	9,97,100,100,115,100,9,37,37,120,109,109,51,44,32,37
	.byte	37,120,109,109,50
	.byte	0
	.section .rodata
.LC394:
	.byte	9,100,105,118,115,100,9,37,37,120,109,109,54,44,32,37
	.byte	37,120,109,109,50
	.byte	0
	.section .rodata
.LC395:
	.byte	9,109,111,118,115,100,9,56,40,37,37,114,115,112,41,44
	.byte	32,37,37,120,109,109,48
	.byte	0
	.section .rodata
.LC396:
	.byte	9,109,117,108,115,100,9,37,37,120,109,109,52,44,32,37
	.byte	37,120,109,109,48
	.byte	0
	.section .rodata
.LC397:
	.byte	9,109,117,108,115,100,9,37,37,120,109,109,53,44,32,37
	.byte	37,120,109,109,49
	.byte	0
	.section .rodata
.LC398:
	.byte	9,100,105,118,115,100,9,37,37,120,109,109,54,44,32,37
	.byte	37,120,109,109,48
	.byte	0
	.section .rodata
.LC399:
	.byte	9,99,111,109,105,115,100,9,37,37,120,109,109,48,44,32
	.byte	37,37,120,109,109,50
	.byte	0
	.section .rodata
.LC400:
	.byte	9,115,101,116,101,9,37,37,97,108
	.byte	0
	.section .rodata
.LC401:
	.byte	9,99,111,109,105,115,100,9,37,37,120,109,109,49,44,32
	.byte	37,37,120,109,109,51
	.byte	0
	.section .rodata
.LC402:
	.byte	9,115,101,116,101,9,37,37,99,108
	.byte	0
	.section .rodata
.LC403:
	.byte	9,97,110,100,98,9,37,37,99,108,44,32,37,37,97,108
	.byte	0
	.section .rodata
.LC404:
	.byte	9,120,111,114,98,9,36,49,44,32,37,37,97,108
	.byte	0
	.section .rodata
.LC405:
	.byte	9,109,111,118,115,100,9,37,37,120,109,109,49,44,32,56
	.byte	40,37,37,114,97,120,41
	.byte	0
	.section .rodata
.LC406:
	.byte	9,109,111,118,115,100,9,46,76,67,110,101,103,40,37,37
	.byte	114,105,112,41,44,32,37,37,120,109,109,50
	.byte	0
	.section .rodata
.LC407:
	.byte	9,120,111,114,112,100,9,37,37,120,109,109,50,44,32,37
	.byte	37,120,109,109,48
	.byte	0
	.section .rodata
.LC408:
	.byte	9,120,111,114,112,100,9,37,37,120,109,109,50,44,32,37
	.byte	37,120,109,109,49
	.byte	0
	.section .rodata
.LC409:
	.byte	9,109,111,118,113,9,36,48,44,32,37,100,40,37,37,114
	.byte	98,112,41
	.byte	0
	.section .rodata
.LC410:
	.byte	9,109,111,118,108,9,36,48,44,32,37,100,40,37,37,114
	.byte	98,112,41
	.byte	0
	.section .rodata
.LC411:
	.byte	9,109,111,118,119,9,36,48,44,32,37,100,40,37,37,114
	.byte	98,112,41
	.byte	0
	.section .rodata
.LC412:
	.byte	9,109,111,118,98,9,36,48,44,32,37,100,40,37,37,114
	.byte	98,112,41
	.byte	0
	.section .rodata
.LC413:
	.byte	9,109,111,118,98,9,36,37,100,44,32,37,100,40,37,37
	.byte	114,98,112,41
	.byte	0
	.section .rodata
.LC414:
	.byte	9,109,111,118,119,9,36,37,117,44,32,37,100,40,37,37
	.byte	114,98,112,41
	.byte	0
	.section .rodata
.LC415:
	.byte	9,109,111,118,108,9,36,37,117,44,32,37,100,40,37,37
	.byte	114,98,112,41
	.byte	0
	.section .rodata
.LC416:
	.byte	9,109,111,118,115,100,9,37,37,120,109,109,48,44,32,37
	.byte	100,40,37,37,114,98,112,41
	.byte	0
	.section .rodata
.LC417:
	.byte	9,109,111,118,115,100,9,37,37,120,109,109,49,44,32,37
	.byte	100,40,37,37,114,98,112,41
	.byte	0
	.section .rodata
.LC418:
	.byte	9,109,111,118,113,9,37,37,114,100,120,44,32,37,100,40
	.byte	37,37,114,98,112,41
	.byte	0
	.section .rodata
.LC419:
	.byte	9,109,111,118,122,98,108,9,37,100,40,37,37,114,97,120
	.byte	41,44,32,37,37,101,100,120
	.byte	0
	.section .rodata
.LC420:
	.byte	9,109,111,118,98,9,37,37,100,108,44,32,37,100,40,37
	.byte	37,114,98,112,41
	.byte	0
	.section .rodata
.LC421:
	.byte	9,109,111,118,113,9,37,100,40,37,37,114,98,112,41,44
	.byte	32,37,37,114,115,112
	.byte	0
	.section .rodata
.LC422:
	.byte	9,109,111,118,113,9,37,37,114,115,112,44,32,37,100,40
	.byte	37,37,114,98,112,41
	.byte	0
	.section .rodata
.LC423:
	.byte	9,97,100,100,113,9,36,49,53,44,32,37,37,114,97,120
	.byte	0
	.section .rodata
.LC424:
	.byte	9,97,110,100,113,9,36,45,49,54,44,32,37,37,114,97
	.byte	120
	.byte	0
	.section .rodata
.LC425:
	.byte	9,115,117,98,113,9,37,37,114,97,120,44,32,37,37,114
	.byte	115,112
	.byte	0
	.section .rodata
.LC426:
	.byte	9,97,110,100,113,9,36,45,37,100,44,32,37,37,114,115
	.byte	112
	.byte	0
	.section .rodata
.LC427:
	.byte	9,109,111,118,113,9,37,37,114,115,112,44,32,37,37,114
	.byte	100,105
	.byte	0
	.section .rodata
.LC428:
	.byte	9,114,101,112,32,115,116,111,115,98
	.byte	0
	.section .rodata
.LC429:
	.byte	9,35,32,100,117,112,108,105,99,97,116,101,32,108,111,99
	.byte	97,108,32,37,115
	.byte	0
	.section .rodata
.LC430:
	.byte	9,109,111,118,98,9,37,37,97,108,44,32,37,100,40,37
	.byte	37,114,98,112,41
	.byte	0
	.section .rodata
.LC431:
	.byte	9,109,111,118,119,9,37,37,97,120,44,32,37,100,40,37
	.byte	37,114,98,112,41
	.byte	0
	.section .rodata
.LC432:
	.byte	9,109,111,118,108,9,37,37,101,97,120,44,32,37,100,40
	.byte	37,37,114,98,112,41
	.byte	0
	.section .rodata
.LC433:
	.byte	46,76,99,97,115,101,37,100,58
	.byte	0
	.section .rodata
.LC434:
	.byte	9,109,111,118,97,98,115,113,9,36,37,108,100,44,32,37
	.byte	37,114,100,120
	.byte	0
	.section .rodata
.LC435:
	.byte	9,99,109,112,113,9,37,37,114,100,120,44,32,37,37,114
	.byte	97,120
	.byte	0
	.section .rodata
.LC436:
	.byte	9,106,101,9,46,76,99,97,115,101,37,100
	.byte	0
	.section .rodata
.LC437:
	.byte	9,106,109,112,9,46,76,99,97,115,101,37,100
	.byte	0
	.section .rodata
.LC438:
	.byte	9,106,109,112,9,46,76,101,112,105,95,37,100
	.byte	0
	.section .rodata
.LC439:
	.byte	9,109,111,118,113,9,37,100,40,37,37,114,98,112,41,44
	.byte	32,37,37,114,49,49
	.byte	0
	.section .rodata
.LC440:
	.byte	9,120,111,114,108,9,37,37,101,99,120,44,32,37,37,101
	.byte	99,120
	.byte	0
	.section .rodata
.LC441:
	.byte	9,99,109,112,113,9,36,37,100,44,32,37,37,114,99,120
	.byte	0
	.section .rodata
.LC442:
	.byte	9,109,111,118,122,98,108,9,40,37,37,114,115,105,44,37
	.byte	37,114,99,120,41,44,32,37,37,101,100,120
	.byte	0
	.section .rodata
.LC443:
	.byte	9,109,111,118,98,9,37,37,100,108,44,32,40,37,37,114
	.byte	49,49,44,37,37,114,99,120,41
	.byte	0
	.section .rodata
.LC444:
	.byte	9,105,110,99,113,9,37,37,114,99,120
	.byte	0
	.section .rodata
.LC445:
	.byte	9,109,111,118,113,9,37,37,114,49,49,44,32,37,37,114
	.byte	97,120
	.byte	0
	.section .rodata
.LC446:
	.byte	9,106,109,112,9,46,76,117,115,101,114,95,37,100,95,37
	.byte	100
	.byte	0
	.section .rodata
.LC447:
	.byte	46,76,117,115,101,114,95,37,100,95,37,100,58
	.byte	0
	.section .rodata
.LC448:
	.byte	9,35,32,117,110,115,117,112,112,111,114,116,101,100,32,115
	.byte	116,109,116,32,107,105,110,100,32,37,100
	.byte	0
	.section .rodata
.LC449:
	.byte	9,46,116,121,112,101,9,37,115,44,32,64,102,117,110,99
	.byte	116,105,111,110
	.byte	0
	.section .rodata
.LC450:
	.byte	9,112,117,115,104,113,9,37,37,114,98,112
	.byte	0
	.section .rodata
.LC451:
	.byte	9,109,111,118,113,9,37,37,114,115,112,44,32,37,37,114
	.byte	49,49
	.byte	0
	.section .rodata
.LC452:
	.byte	9,109,111,118,113,9,37,37,114,115,112,44,32,37,37,114
	.byte	98,112
	.byte	0
	.section .rodata
.LC453:
	.byte	9,109,111,118,113,9,37,37,114,49,49,44,32,37,100,40
	.byte	37,37,114,98,112,41
	.byte	0
	.section .rodata
.LC454:
	.byte	9,109,111,118,113,9,37,37,114,49,48,44,32,37,100,40
	.byte	37,37,114,98,112,41
	.byte	0
	.section .rodata
.LC455:
	.byte	9,109,111,118,113,9,37,37,37,115,44,32,37,100,40,37
	.byte	37,114,98,112,41
	.byte	0
	.section .rodata
.LC456:
	.byte	9,109,111,118,115,100,9,37,37,120,109,109,37,100,44,32
	.byte	37,100,40,37,37,114,98,112,41
	.byte	0
	.section .rodata
.LC457:
	.byte	9,109,111,118,113,9,37,100,40,37,37,37,115,41,44,32
	.byte	37,37,114,97,120
	.byte	0
	.section .rodata
.LC458:
	.byte	114,49,49
	.byte	0
	.section .rodata
.LC459:
	.byte	114,98,112
	.byte	0
	.section .rodata
.LC460:
	.byte	9,109,111,118,113,9,37,37,37,115,44,32,37,37,114,97
	.byte	120
	.byte	0
	.section .rodata
.LC461:
	.byte	9,109,111,118,115,115,9,37,100,40,37,37,37,115,41,44
	.byte	32,37,37,120,109,109,56
	.byte	0
	.section .rodata
.LC462:
	.byte	9,109,111,118,115,115,9,37,37,120,109,109,37,100,44,32
	.byte	37,37,120,109,109,56
	.byte	0
	.section .rodata
.LC463:
	.byte	9,109,111,118,115,115,9,37,37,120,109,109,56,44,32,37
	.byte	100,40,37,37,114,98,112,41
	.byte	0
	.section .rodata
.LC464:
	.byte	9,109,111,118,113,9,37,100,40,37,37,114,97,120,41,44
	.byte	32,37,37,114,49,49
	.byte	0
	.section .rodata
.LC465:
	.byte	9,109,111,118,122,98,108,9,37,100,40,37,37,114,97,120
	.byte	41,44,32,37,37,114,49,49,100
	.byte	0
	.section .rodata
.LC466:
	.byte	9,109,111,118,98,9,37,37,114,49,49,98,44,32,37,100
	.byte	40,37,37,114,98,112,41
	.byte	0
	.section .rodata
.LC467:
	.byte	109,97,105,110
	.byte	0
	.section .rodata
.LC468:
	.byte	46,76,101,112,105,95,37,100,58
	.byte	0
	.section .rodata
.LC469:
	.byte	9,112,111,112,113,9,37,37,114,98,112
	.byte	0
	.section .rodata
.LC470:
	.byte	9,108,101,97,118,101
	.byte	0
	.section .rodata
.LC471:
	.byte	9,114,101,116
	.byte	0
	.section .rodata
.LC472:
	.byte	9,46,115,105,122,101,9,37,115,44,32,46,45,37,115
	.byte	0
	.section .rodata
.LC473:
	.byte	119
	.byte	0
	.section .rodata
.LC474:
	.byte	99,97,110,110,111,116,32,111,112,101,110,32,37,115
	.byte	0
	.section .rodata
.LC475:
	.byte	9,46,102,105,108,101,9,34,99,99,50,51,34
	.byte	0
	.section .rodata
.LC476:
	.byte	9,46,98,97,108,105,103,110,9,56
	.byte	0
	.section .rodata
.LC477:
	.byte	46,76,67,110,101,103,58
	.byte	0
	.section .rodata
.LC478:
	.byte	9,46,113,117,97,100,9,48,120,56,48,48,48,48,48,48
	.byte	48,48,48,48,48,48,48,48,48
	.byte	0
	.section .rodata
.LC479:
	.byte	9,46,115,101,99,116,105,111,110,32,46,110,111,116,101,46
	.byte	71,78,85,45,115,116,97,99,107,44,34,34,44,64,112,114
	.byte	111,103,98,105,116,115
	.byte	0
