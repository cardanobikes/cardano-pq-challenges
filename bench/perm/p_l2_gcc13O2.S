	.file	"loop2.c"
	.text
	.p2align 4
	.globl	pq_perm
	.type	pq_perm, @function
pq_perm:
	pushq	%r15
	pushq	%r14
	pushq	%r13
	pushq	%r12
	pushq	%rbp
	pushq	%rbx
	subq	$208, %rsp
	movq	40(%rdi), %rsi
	movq	(%rdi), %r15
	movq	128(%rdi), %r13
	movq	160(%rdi), %r9
	movq	%rsi, 40(%rsp)
	movq	80(%rdi), %rsi
	movq	48(%rdi), %r14
	movq	%r13, %r8
	movq	%rsi, 72(%rsp)
	movq	120(%rdi), %rsi
	movq	%rsi, 104(%rsp)
	movq	8(%rdi), %rsi
	movq	%rsi, 8(%rsp)
	movq	88(%rdi), %rsi
	movq	%rsi, 80(%rsp)
	movq	168(%rdi), %rsi
	movq	%rsi, 128(%rsp)
	movq	16(%rdi), %rsi
	movq	%rsi, 16(%rsp)
	movq	56(%rdi), %rsi
	movq	%r15, 144(%rsp)
	movq	96(%rdi), %r12
	movq	%rsi, 48(%rsp)
	movq	136(%rdi), %rsi
	movq	%rdi, 200(%rsp)
	movq	176(%rdi), %r10
	movq	%rsi, 112(%rsp)
	movq	24(%rdi), %rsi
	movq	144(%rdi), %r11
	movq	192(%rdi), %rcx
	movq	%rsi, 24(%rsp)
	movq	64(%rdi), %rsi
	movq	%rsi, 56(%rsp)
	movq	104(%rdi), %rsi
	movq	%rsi, 88(%rsp)
	movq	184(%rdi), %rsi
	movq	%rsi, 136(%rsp)
	movq	32(%rdi), %rsi
	movq	%rsi, 32(%rsp)
	movq	72(%rdi), %rsi
	movq	%rsi, 64(%rsp)
	movq	112(%rdi), %rsi
	movq	%rsi, 96(%rsp)
	movq	152(%rdi), %rsi
	movq	%rsi, 120(%rsp)
	leaq	RC(%rip), %rsi
	movq	%rsi, (%rsp)
	.p2align 4,,10
	.p2align 3
.L2:
	movq	8(%rsp), %r15
	movq	144(%rsp), %rsi
	movq	40(%rsp), %rax
	movq	80(%rsp), %rbx
	movq	72(%rsp), %rdi
	xorq	%r14, %r15
	movq	104(%rsp), %rdx
	movq	128(%rsp), %r13
	xorq	%rax, %rsi
	xorq	%rbx, %r15
	movq	112(%rsp), %rax
	xorq	%rdi, %rsi
	xorq	%r8, %r15
	movq	56(%rsp), %rdi
	movq	136(%rsp), %rbx
	xorq	%r13, %r15
	xorq	%rdx, %rsi
	movq	16(%rsp), %r13
	movq	48(%rsp), %rdx
	xorq	%r9, %rsi
	xorq	%rdx, %r13
	movq	32(%rsp), %rdx
	xorq	%r12, %r13
	xorq	%rax, %r13
	movq	24(%rsp), %rax
	xorq	%r10, %r13
	xorq	%rdi, %rax
	movq	88(%rsp), %rdi
	movq	%rax, %rbp
	xorq	%rdi, %rbp
	movq	64(%rsp), %rdi
	xorq	%r11, %rbp
	xorq	%rbx, %rbp
	movq	96(%rsp), %rbx
	xorq	%rdi, %rdx
	rorx	$63, %r13, %rdi
	rorx	$63, %rbp, %rax
	xorq	%rsi, %rdi
	xorq	%r15, %rax
	rorx	$63, %rsi, %rsi
	xorq	%rbx, %rdx
	movq	120(%rsp), %rbx
	xorq	%rbp, %rsi
	xorq	%rdi, %r14
	movq	144(%rsp), %rbp
	xorq	%rax, %r12
	rorx	$20, %r14, %r14
	xorq	%rbx, %rdx
	rorx	$63, %r15, %rbx
	rorx	$21, %r12, %r12
	andn	%r12, %r14, %r15
	xorq	%rcx, %rdx
	movq	%r15, 144(%rsp)
	xorq	%rsi, %rcx
	xorq	%rdx, %rbx
	rorx	$63, %rdx, %rdx
	xorq	%r13, %rdx
	movq	(%rsp), %r13
	xorq	%rbx, %rbp
	xorq	%rdx, %r11
	rorx	$50, %rcx, %rcx
	movq	0(%r13), %r15
	rorx	$43, %r11, %r11
	xorq	%rbp, %r15
	movq	%r15, %r13
	movq	144(%rsp), %r15
	xorq	%r13, %r15
	andn	%r11, %r12, %r13
	xorq	%rdi, %r8
	xorq	%rax, %r10
	movq	%r15, 144(%rsp)
	movq	%r13, %r15
	andn	%rcx, %r11, %r13
	xorq	%r12, %r13
	xorq	%r14, %r15
	andn	%rbp, %rcx, %r12
	andn	%r14, %rbp, %rbp
	xorq	%r11, %r12
	movq	72(%rsp), %r14
	movq	64(%rsp), %r11
	xorq	%rcx, %rbp
	xorq	%rbx, %r9
	movq	24(%rsp), %rcx
	rorx	$19, %r8, %r8
	rorx	$3, %r10, %r10
	movq	%r12, 160(%rsp)
	xorq	%rbx, %r14
	xorq	%rsi, %r11
	rorx	$46, %r9, %r9
	movq	%rbp, 168(%rsp)
	rorx	$44, %r11, %r11
	rorx	$61, %r14, %rbp
	xorq	%rdx, %rcx
	andn	%rbp, %r11, %r12
	movq	%r12, %r14
	rorx	$36, %rcx, %rcx
	andn	%r8, %rbp, %r12
	movq	%r13, 152(%rsp)
	xorq	%rcx, %r14
	movq	%r14, 176(%rsp)
	movq	%r12, %r14
	andn	%r10, %r8, %r12
	xorq	%rbp, %r12
	andn	%rcx, %r10, %rbp
	xorq	%r8, %rbp
	xorq	%r11, %r14
	andn	%r11, %rcx, %rcx
	movq	%r12, 72(%rsp)
	xorq	%r10, %rcx
	movq	%rbp, 184(%rsp)
	movq	88(%rsp), %r11
	movq	48(%rsp), %r8
	movq	%rcx, 64(%rsp)
	xorq	%rdx, %r11
	movq	8(%rsp), %rcx
	rorx	$39, %r11, %rbp
	movq	120(%rsp), %r11
	xorq	%rax, %r8
	xorq	%rdi, %rcx
	rorx	$58, %r8, %r8
	xorq	%rsi, %r11
	rorx	$63, %rcx, %rcx
	rorx	$56, %r11, %r10
	andn	%rbp, %r8, %r11
	xorq	%rcx, %r11
	movq	%r11, 48(%rsp)
	andn	%r10, %rbp, %r11
	xorq	%r8, %r11
	movq	%r11, 120(%rsp)
	andn	%r9, %r10, %r11
	xorq	%rbp, %r11
	andn	%rcx, %r9, %rbp
	andn	%r8, %rcx, %rcx
	movq	%rcx, %r8
	xorq	%r10, %rbp
	movq	32(%rsp), %rcx
	xorq	%r9, %r8
	movq	40(%rsp), %r9
	movq	%rbp, 88(%rsp)
	movq	%r8, 192(%rsp)
	movq	112(%rsp), %r8
	xorq	%rsi, %rcx
	xorq	%rbx, %r9
	movq	136(%rsp), %r10
	rorx	$37, %rcx, %rcx
	rorx	$28, %r9, %rbp
	movq	80(%rsp), %r9
	xorq	%rax, %r8
	rorx	$49, %r8, %r12
	xorq	%rdx, %r10
	xorq	%rdi, %r9
	rorx	$8, %r10, %r10
	andn	%r10, %r12, %r13
	rorx	$54, %r9, %r9
	andn	%r9, %rbp, %r8
	xorq	%rcx, %r8
	xorq	%r9, %r13
	movq	%r8, 136(%rsp)
	andn	%r12, %r9, %r8
	andn	%rcx, %r10, %r9
	xorq	%rbp, %r8
	andn	%rbp, %rcx, %rcx
	xorq	%r10, %rcx
	movq	16(%rsp), %r10
	xorq	%r12, %r9
	movq	%rcx, 80(%rsp)
	movq	%r15, %r12
	xorq	%r10, %rax
	movq	56(%rsp), %r10
	movq	%r13, 112(%rsp)
	rorx	$2, %rax, %rax
	xorq	%r10, %rdx
	movq	96(%rsp), %r10
	movq	%r15, 96(%rsp)
	rorx	$9, %rdx, %rdx
	movq	72(%rsp), %r15
	xorq	%r10, %rsi
	rorx	$25, %rsi, %r10
	movq	104(%rsp), %rsi
	xorq	%rsi, %rbx
	movq	128(%rsp), %rsi
	rorx	$23, %rbx, %rbx
	xorq	%rsi, %rdi
	andn	%r10, %rdx, %rsi
	xorq	%rax, %rsi
	rorx	$62, %rdi, %rcx
	andn	%rbx, %r10, %rdi
	xorq	%rdx, %rdi
	movq	%rdi, %rbp
	andn	%rcx, %rbx, %rdi
	xorq	%r10, %rdi
	andn	%rax, %rcx, %r10
	xorq	%rbx, %r10
	movq	48(%rsp), %rbx
	andn	%rdx, %rax, %rax
	movq	136(%rsp), %rdx
	movq	%r10, 104(%rsp)
	xorq	%r14, %r12
	xorq	%rcx, %rax
	movq	176(%rsp), %r10
	movq	%rbp, 128(%rsp)
	xorq	%rbx, %r10
	xorq	%rdx, %r10
	movq	144(%rsp), %rdx
	xorq	%rsi, %r10
	xorq	%rdx, %r10
	movq	120(%rsp), %rdx
	xorq	%rdx, %r12
	xorq	%r8, %r12
	xorq	%rbp, %r12
	movq	152(%rsp), %rbp
	movq	160(%rsp), %rbx
	movq	184(%rsp), %rcx
	movq	104(%rsp), %rdx
	xorq	%r15, %rbp
	movq	80(%rsp), %r15
	xorq	%rcx, %rbx
	movq	88(%rsp), %rcx
	xorq	%r11, %rbp
	xorq	%r13, %rbp
	xorq	%rcx, %rbx
	movq	192(%rsp), %rcx
	xorq	%rdi, %rbp
	xorq	%r9, %rbx
	xorq	%rdx, %rbx
	movq	64(%rsp), %rdx
	rorx	$63, %rbx, %r13
	xorq	%r12, %r13
	xorq	%rcx, %rdx
	movq	168(%rsp), %rcx
	xorq	%rcx, %rdx
	rorx	$63, %r12, %rcx
	movq	(%rsp), %r12
	xorq	%r15, %rdx
	rorx	$63, %rbp, %r15
	xorq	%r10, %r15
	rorx	$63, %r10, %r10
	xorq	%rax, %rdx
	xorq	%rbx, %r10
	movq	144(%rsp), %rbx
	xorq	%r15, %r14
	xorq	%rdx, %rcx
	rorx	$63, %rdx, %rdx
	xorq	%rbp, %rdx
	rorx	$20, %r14, %rbp
	xorq	%rcx, %rbx
	xorq	%r13, %r11
	xorq	%rdx, %r9
	xorq	%r10, %rax
	rorx	$21, %r11, %r11
	andn	%r11, %rbp, %r14
	rorx	$43, %r9, %r9
	rorx	$50, %rax, %rax
	movq	%r14, 8(%rsp)
	movq	8(%r12), %r14
	xorq	%r13, %rdi
	xorq	%r15, %r8
	rorx	$19, %r8, %r8
	rorx	$3, %rdi, %rdi
	xorq	%rbx, %r14
	movq	%r14, %r12
	movq	8(%rsp), %r14
	xorq	%r12, %r14
	andn	%r9, %r11, %r12
	movq	%r14, 144(%rsp)
	movq	%r12, %r14
	andn	%rax, %r9, %r12
	xorq	%rbp, %r14
	movq	%r14, 8(%rsp)
	movq	%r12, %r14
	xorq	%r11, %r14
	andn	%rbx, %rax, %r11
	andn	%rbp, %rbx, %rbx
	movq	%r14, 16(%rsp)
	movq	%r11, %r14
	movq	48(%rsp), %r11
	xorq	%r9, %r14
	movq	64(%rsp), %r9
	movq	%r14, 24(%rsp)
	movq	%rbx, %r14
	movq	160(%rsp), %rbx
	xorq	%rcx, %r11
	xorq	%rax, %r14
	xorq	%r10, %r9
	rorx	$61, %r11, %r11
	xorq	%rdx, %rbx
	rorx	$44, %r9, %r9
	movq	%r14, 32(%rsp)
	rorx	$36, %rbx, %rax
	andn	%r11, %r9, %rbx
	movq	%rbx, %r14
	andn	%rdi, %r8, %rbx
	xorq	%rax, %r14
	xorq	%r11, %rbx
	movq	%r14, 40(%rsp)
	andn	%r8, %r11, %r14
	andn	%rax, %rdi, %r11
	xorq	%r8, %r11
	andn	%r9, %rax, %rax
	movq	%r11, 56(%rsp)
	movq	%rax, %r11
	movq	96(%rsp), %rax
	xorq	%rdi, %r11
	movq	%rbx, 48(%rsp)
	movq	72(%rsp), %rdi
	xorq	%r9, %r14
	movq	88(%rsp), %rbx
	movq	80(%rsp), %r8
	xorq	%r15, %rax
	movq	%r11, 64(%rsp)
	xorq	%r13, %rdi
	rorx	$63, %rax, %rax
	xorq	%rdx, %rbx
	rorx	$58, %rdi, %rdi
	xorq	%r10, %r8
	xorq	%rcx, %rsi
	rorx	$39, %rbx, %r9
	andn	%r9, %rdi, %r11
	xorq	%rax, %r11
	rorx	$56, %r8, %r8
	rorx	$46, %rsi, %rsi
	movq	%r11, 72(%rsp)
	andn	%rsi, %r8, %r12
	xorq	%r9, %r12
	andn	%r8, %r9, %r11
	andn	%rax, %rsi, %r9
	andn	%rdi, %rax, %rax
	xorq	%r8, %r9
	movq	%rax, %r8
	xorq	%rdi, %r11
	movq	%r9, 88(%rsp)
	xorq	%rsi, %r8
	movq	%r11, 80(%rsp)
	movq	%r8, 96(%rsp)
	movq	120(%rsp), %r9
	movq	112(%rsp), %rbx
	movq	104(%rsp), %rsi
	movq	168(%rsp), %rax
	movq	176(%rsp), %rdi
	xorq	%r15, %r9
	xorq	%r13, %rbx
	xorq	%rdx, %rsi
	rorx	$54, %r9, %r9
	rorx	$49, %rbx, %rbx
	rorx	$8, %rsi, %rsi
	xorq	%r10, %rax
	andn	%rsi, %rbx, %r11
	xorq	%rcx, %rdi
	xorq	%r9, %r11
	rorx	$37, %rax, %rax
	rorx	$28, %rdi, %rdi
	movq	%r11, 112(%rsp)
	andn	%r9, %rdi, %r8
	xorq	%rax, %r8
	andn	%rax, %rsi, %r11
	andn	%rdi, %rax, %rax
	xorq	%rsi, %rax
	xorq	%rbx, %r11
	movq	136(%rsp), %rsi
	movq	%r8, 104(%rsp)
	andn	%rbx, %r9, %r8
	xorq	%rdi, %r8
	movq	184(%rsp), %rbx
	movq	192(%rsp), %rdi
	movq	%rax, 120(%rsp)
	xorq	%rcx, %rsi
	movq	152(%rsp), %rax
	movq	128(%rsp), %rcx
	xorq	%r10, %rdi
	xorq	%rbx, %rdx
	rorx	$23, %rsi, %rsi
	rorx	$25, %rdi, %rdi
	xorq	%r13, %rax
	rorx	$9, %rdx, %rdx
	xorq	%r15, %rcx
	andn	%rdi, %rdx, %r9
	andn	%rsi, %rdi, %r10
	addq	$16, (%rsp)
	xorq	%rdx, %r10
	movq	(%rsp), %r13
	rorx	$2, %rax, %rax
	rorx	$62, %rcx, %rcx
	movq	%r10, 128(%rsp)
	xorq	%rax, %r9
	andn	%rcx, %rsi, %r10
	xorq	%rdi, %r10
	andn	%rax, %rcx, %rdi
	andn	%rdx, %rax, %rax
	xorq	%rsi, %rdi
	xorq	%rax, %rcx
	leaq	192+RC(%rip), %rax
	movq	%rdi, 136(%rsp)
	cmpq	%r13, %rax
	jne	.L2
	movq	200(%rsp), %rax
	movq	8(%rsp), %rsi
	movq	144(%rsp), %r15
	movq	%rsi, 8(%rax)
	movq	16(%rsp), %rsi
	movq	%r15, (%rax)
	movq	%rsi, 16(%rax)
	movq	24(%rsp), %rsi
	movq	%r14, 48(%rax)
	movq	%rsi, 24(%rax)
	movq	32(%rsp), %rsi
	movq	%r12, 96(%rax)
	movq	%rsi, 32(%rax)
	movq	40(%rsp), %rsi
	movq	%r8, 128(%rax)
	movq	%rsi, 40(%rax)
	movq	48(%rsp), %rsi
	movq	%rsi, 56(%rax)
	movq	56(%rsp), %rsi
	movq	%rsi, 64(%rax)
	movq	64(%rsp), %rsi
	movq	%rsi, 72(%rax)
	movq	72(%rsp), %rsi
	movq	%rsi, 80(%rax)
	movq	80(%rsp), %rsi
	movq	%rsi, 88(%rax)
	movq	88(%rsp), %rsi
	movq	%rsi, 104(%rax)
	movq	96(%rsp), %rsi
	movq	%rsi, 112(%rax)
	movq	104(%rsp), %rsi
	movq	%rsi, 120(%rax)
	movq	112(%rsp), %rsi
	movq	%r11, 144(%rax)
	movq	%rsi, 136(%rax)
	movq	120(%rsp), %rsi
	movq	%r9, 160(%rax)
	movq	%rsi, 152(%rax)
	movq	128(%rsp), %rsi
	movq	%r10, 176(%rax)
	movq	%rsi, 168(%rax)
	movq	%rdi, 184(%rax)
	movq	%rcx, 192(%rax)
	addq	$208, %rsp
	popq	%rbx
	popq	%rbp
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	ret
	.size	pq_perm, .-pq_perm
	.section	.rodata
	.align 32
	.type	RC, @object
	.size	RC, 192
RC:
	.quad	1
	.quad	32898
	.quad	-9223372036854742902
	.quad	-9223372034707259392
	.quad	32907
	.quad	2147483649
	.quad	-9223372034707259263
	.quad	-9223372036854743031
	.quad	138
	.quad	136
	.quad	2147516425
	.quad	2147483658
	.quad	2147516555
	.quad	-9223372036854775669
	.quad	-9223372036854742903
	.quad	-9223372036854743037
	.quad	-9223372036854743038
	.quad	-9223372036854775680
	.quad	32778
	.quad	-9223372034707292150
	.quad	-9223372034707259263
	.quad	-9223372036854742912
	.quad	2147483649
	.quad	-9223372034707259384
	.ident	"GCC: (Ubuntu 13.3.0-6ubuntu2~24.04.1) 13.3.0"
	.section	.note.GNU-stack,"",@progbits
