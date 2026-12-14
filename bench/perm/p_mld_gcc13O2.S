	.file	"mld.c"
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
	subq	$104, %rsp
	movq	8(%rdi), %rbx
	movq	40(%rdi), %rcx
	movq	(%rdi), %r15
	movq	%rbx, -112(%rsp)
	movq	16(%rdi), %rbx
	movq	%rcx, -80(%rsp)
	movq	56(%rdi), %rcx
	movq	%rbx, -104(%rsp)
	movq	24(%rdi), %rbx
	movq	%rcx, -64(%rsp)
	movq	72(%rdi), %rcx
	movq	%rbx, -96(%rsp)
	movq	32(%rdi), %rbx
	movq	%rbx, -88(%rsp)
	movq	48(%rdi), %rbx
	movq	%rbx, -72(%rsp)
	movq	64(%rdi), %rbx
	movq	%rbx, -56(%rsp)
	movq	%rcx, -48(%rsp)
	movq	80(%rdi), %rbx
	movq	88(%rdi), %rcx
	movq	96(%rdi), %r12
	movq	%rdi, 96(%rsp)
	movq	%rbx, -40(%rsp)
	movq	104(%rdi), %rbx
	movq	%rcx, -32(%rsp)
	movq	112(%rdi), %rcx
	movq	184(%rdi), %rsi
	movq	%rbx, -24(%rsp)
	movq	120(%rdi), %rbx
	movq	%rcx, -16(%rsp)
	movq	176(%rdi), %r9
	movq	136(%rdi), %rcx
	movq	%rsi, 16(%rsp)
	leaq	mld_KeccakF_RoundConstants(%rip), %rsi
	movq	%rbx, -8(%rsp)
	movq	152(%rdi), %rbx
	movq	%rcx, (%rsp)
	movq	168(%rdi), %rcx
	movq	%rsi, -120(%rsp)
	movq	128(%rdi), %r13
	movq	%r9, 24(%rsp)
	movq	144(%rdi), %r11
	movq	%rbx, 8(%rsp)
	movq	160(%rdi), %r14
	movq	192(%rdi), %rbx
	movq	%r15, 80(%rsp)
	movq	%rcx, %r15
	.p2align 4,,10
	.p2align 3
.L2:
	movq	80(%rsp), %r9
	movq	-80(%rsp), %rax
	movq	-40(%rsp), %rsi
	movq	-8(%rsp), %rdx
	movq	%r9, %rcx
	movq	-112(%rsp), %r10
	movq	-32(%rsp), %rbp
	xorq	%rax, %rcx
	movq	-104(%rsp), %rax
	xorq	%rsi, %rcx
	movq	-64(%rsp), %rsi
	xorq	%rdx, %rcx
	movq	-72(%rsp), %rdx
	xorq	%rsi, %rax
	movq	16(%rsp), %rsi
	xorq	%r14, %rcx
	xorq	%rdx, %r10
	movq	%rax, %r8
	movq	(%rsp), %rdx
	movq	24(%rsp), %rax
	xorq	%r12, %r8
	xorq	%rbp, %r10
	movq	-56(%rsp), %rbp
	xorq	%rdx, %r8
	movq	-88(%rsp), %rdx
	xorq	%r13, %r10
	xorq	%rax, %r8
	movq	-96(%rsp), %rax
	xorq	%r15, %r10
	xorq	%rbp, %rax
	movq	-24(%rsp), %rbp
	movq	%rax, %rdi
	movq	-16(%rsp), %rax
	xorq	%rbp, %rdi
	movq	-48(%rsp), %rbp
	xorq	%r11, %rdi
	xorq	%rbp, %rdx
	xorq	%rsi, %rdi
	rorx	$63, %r10, %rbp
	rorx	$63, %r8, %rsi
	xorq	%rax, %rdx
	movq	8(%rsp), %rax
	xorq	%rcx, %rsi
	rorx	$63, %rcx, %rcx
	xorq	%rdi, %rcx
	xorq	%rax, %rdx
	rorx	$63, %rdi, %rax
	movq	%r9, %rdi
	xorq	%r10, %rax
	xorq	%rbx, %rdx
	movq	-120(%rsp), %r9
	xorq	%rax, %r12
	xorq	%rcx, %rbx
	xorq	%rdx, %rbp
	rorx	$63, %rdx, %rdx
	xorq	%r8, %rdx
	movq	-72(%rsp), %r8
	rorx	$21, %r12, %r12
	xorq	%rbp, %rdi
	xorq	%rdx, %r11
	rorx	$50, %rbx, %rbx
	xorq	%rsi, %r8
	rorx	$43, %r11, %r11
	rorx	$20, %r8, %r8
	andn	%r12, %r8, %r10
	movq	%r10, -72(%rsp)
	movq	(%r9), %r10
	movq	-72(%rsp), %r9
	xorq	%rdi, %r10
	xorq	%r10, %r9
	andn	%r11, %r12, %r10
	xorq	%r8, %r10
	xorq	%rsi, %r13
	movq	%r10, 32(%rsp)
	andn	%rbx, %r11, %r10
	xorq	%r12, %r10
	movq	-48(%rsp), %r12
	movq	%r10, 40(%rsp)
	andn	%rdi, %rbx, %r10
	andn	%r8, %rdi, %rdi
	movq	%rdi, %r8
	xorq	%r11, %r10
	xorq	%rbx, %r8
	movq	-96(%rsp), %rdi
	movq	-40(%rsp), %rbx
	movq	%r10, 48(%rsp)
	xorq	%rcx, %r12
	rorx	$19, %r13, %r11
	xorq	%rbp, %r14
	movq	%r8, 56(%rsp)
	xorq	%rbp, %rbx
	xorq	%rdx, %rdi
	rorx	$44, %r12, %r8
	movq	%r9, -72(%rsp)
	rorx	$61, %rbx, %r10
	rorx	$36, %rdi, %rdi
	andn	%r10, %r8, %rbx
	movq	24(%rsp), %r9
	xorq	%rdi, %rbx
	rorx	$46, %r14, %r14
	movq	%rbx, 24(%rsp)
	andn	%r11, %r10, %rbx
	movq	%rbx, %r13
	xorq	%rax, %r9
	xorq	%r8, %r13
	rorx	$3, %r9, %r9
	andn	%r9, %r11, %rbx
	xorq	%r10, %rbx
	andn	%rdi, %r9, %r10
	movq	%r10, %r12
	andn	%r8, %rdi, %rdi
	movq	-64(%rsp), %r8
	xorq	%r9, %rdi
	xorq	%r11, %r12
	movq	-24(%rsp), %r11
	movq	8(%rsp), %r9
	movq	%rdi, -48(%rsp)
	movq	-112(%rsp), %rdi
	xorq	%rax, %r8
	movq	%r12, 64(%rsp)
	xorq	%rdx, %r11
	rorx	$58, %r8, %r8
	xorq	%rcx, %r9
	movq	%rbx, -40(%rsp)
	rorx	$39, %r11, %r11
	xorq	%rsi, %rdi
	andn	%r11, %r8, %r10
	movq	%r10, %r12
	rorx	$56, %r9, %r9
	rorx	$63, %rdi, %rdi
	andn	%r9, %r11, %r10
	xorq	%rdi, %r12
	xorq	%r8, %r10
	movq	%r12, -64(%rsp)
	movq	%r10, 8(%rsp)
	andn	%r14, %r9, %r10
	xorq	%r11, %r10
	andn	%rdi, %r14, %r11
	andn	%r8, %rdi, %rdi
	xorq	%r14, %rdi
	movq	-88(%rsp), %r14
	xorq	%r9, %r11
	movq	-32(%rsp), %r8
	movq	%r11, -24(%rsp)
	xorq	%rcx, %r14
	movq	%rdi, 72(%rsp)
	rorx	$37, %r14, %r9
	movq	-80(%rsp), %r14
	xorq	%rsi, %r8
	xorq	%r15, %rsi
	rorx	$54, %r8, %r8
	movq	-64(%rsp), %r15
	xorq	%rbp, %r14
	rorx	$28, %r14, %rbx
	movq	(%rsp), %r14
	andn	%r8, %rbx, %rdi
	xorq	%rax, %r14
	rorx	$49, %r14, %r12
	movq	16(%rsp), %r14
	xorq	%rdx, %r14
	rorx	$8, %r14, %r11
	movq	%rdi, %r14
	andn	%r12, %r8, %rdi
	xorq	%rbx, %rdi
	xorq	%r9, %r14
	movq	%r14, 16(%rsp)
	andn	%r11, %r12, %r14
	xorq	%r8, %r14
	andn	%r9, %r11, %r8
	andn	%rbx, %r9, %r9
	xorq	%r11, %r9
	movq	-104(%rsp), %r11
	xorq	%r12, %r8
	movq	%r9, -32(%rsp)
	movq	32(%rsp), %r12
	rorx	$62, %rsi, %r9
	xorq	%r11, %rax
	movq	-56(%rsp), %r11
	movq	%r14, (%rsp)
	rorx	$2, %rax, %rax
	movq	24(%rsp), %r14
	xorq	%r11, %rdx
	movq	-16(%rsp), %r11
	rorx	$9, %rdx, %rdx
	xorq	%r11, %rcx
	rorx	$25, %rcx, %r11
	movq	-8(%rsp), %rcx
	xorq	%rcx, %rbp
	andn	%r11, %rdx, %rcx
	xorq	%rax, %rcx
	rorx	$23, %rbp, %rbp
	andn	%rbp, %r11, %rsi
	xorq	%rdx, %rsi
	movq	%rsi, %rbx
	andn	%r9, %rbp, %rsi
	xorq	%r11, %rsi
	andn	%rax, %r9, %r11
	andn	%rdx, %rax, %rax
	movq	8(%rsp), %rdx
	xorq	%r9, %rax
	xorq	%r13, %r12
	movq	-72(%rsp), %r9
	xorq	%rbp, %r11
	movq	16(%rsp), %rbp
	xorq	%rdx, %r12
	movq	%r11, -8(%rsp)
	xorq	%r14, %r9
	xorq	%rdi, %r12
	movq	%rbx, 88(%rsp)
	movq	(%rsp), %r14
	xorq	%r15, %r9
	xorq	%rbx, %r12
	movq	-40(%rsp), %rbx
	movq	64(%rsp), %rdx
	xorq	%rbp, %r9
	movq	40(%rsp), %rbp
	movq	-8(%rsp), %r15
	xorq	%rcx, %r9
	xorq	%rbx, %rbp
	movq	48(%rsp), %rbx
	xorq	%r10, %rbp
	xorq	%rdx, %rbx
	xorq	%r14, %rbp
	movq	-24(%rsp), %r14
	movq	-48(%rsp), %rdx
	movq	%rbx, %r11
	movq	-32(%rsp), %rbx
	xorq	%rsi, %rbp
	xorq	%r14, %r11
	rorx	$63, %rbp, %r14
	xorq	%r9, %r14
	rorx	$63, %r9, %r9
	xorq	%r8, %r11
	xorq	%r14, %r13
	xorq	%r15, %r11
	movq	72(%rsp), %r15
	xorq	%r11, %r9
	xorq	%r15, %rdx
	movq	56(%rsp), %r15
	xorq	%r15, %rdx
	rorx	$63, %r12, %r15
	xorq	%rbx, %rdx
	rorx	$63, %r11, %rbx
	movq	-72(%rsp), %r11
	xorq	%r12, %rbx
	xorq	%rax, %rdx
	movq	-120(%rsp), %r12
	xorq	%rdx, %r15
	rorx	$63, %rdx, %rdx
	xorq	%rbp, %rdx
	rorx	$20, %r13, %rbp
	xorq	%r15, %r11
	xorq	%rbx, %r10
	xorq	%rdx, %r8
	xorq	%r9, %rax
	rorx	$21, %r10, %r10
	andn	%r10, %rbp, %r13
	rorx	$43, %r8, %r8
	rorx	$50, %rax, %rax
	movq	%r13, -112(%rsp)
	movq	8(%r12), %r13
	xorq	%r14, %rdi
	xorq	%rbx, %rsi
	rorx	$19, %rdi, %rdi
	rorx	$3, %rsi, %rsi
	xorq	%r11, %r13
	movq	%r13, %r12
	movq	-112(%rsp), %r13
	xorq	%r12, %r13
	andn	%r8, %r10, %r12
	movq	%r13, 80(%rsp)
	movq	%r12, %r13
	andn	%rax, %r8, %r12
	xorq	%rbp, %r13
	movq	%r13, -112(%rsp)
	movq	%r12, %r13
	xorq	%r10, %r13
	andn	%r11, %rax, %r10
	andn	%rbp, %r11, %r11
	xorq	%rax, %r11
	movq	%r13, -104(%rsp)
	movq	%r10, %r13
	movq	48(%rsp), %rax
	xorq	%r8, %r13
	movq	-64(%rsp), %r10
	movq	-48(%rsp), %r8
	movq	%r11, -88(%rsp)
	xorq	%rdx, %rax
	movq	%r13, -96(%rsp)
	xorq	%r9, %r8
	xorq	%r15, %r10
	rorx	$36, %rax, %rax
	rorx	$44, %r8, %r8
	rorx	$61, %r10, %r10
	andn	%r10, %r8, %r11
	xorq	%rax, %r11
	movq	%r11, -80(%rsp)
	andn	%rdi, %r10, %r11
	xorq	%r8, %r11
	movq	%r11, -72(%rsp)
	andn	%rsi, %rdi, %r11
	xorq	%r10, %r11
	andn	%rax, %rsi, %r10
	movq	%r11, -64(%rsp)
	andn	%r8, %rax, %rax
	movq	%rax, %r11
	xorq	%rdi, %r10
	xorq	%rsi, %r11
	movq	32(%rsp), %rax
	movq	-40(%rsp), %rsi
	movq	%r10, -56(%rsp)
	movq	-24(%rsp), %r8
	movq	%r11, -48(%rsp)
	movq	-32(%rsp), %rdi
	xorq	%r14, %rax
	xorq	%rbx, %rsi
	movq	40(%rsp), %rbp
	xorq	%rdx, %r8
	rorx	$58, %rsi, %rsi
	rorx	$63, %rax, %rax
	xorq	%r9, %rdi
	rorx	$39, %r8, %r8
	xorq	%r15, %rcx
	andn	%r8, %rsi, %r10
	xorq	%rax, %r10
	rorx	$56, %rdi, %rdi
	rorx	$46, %rcx, %rcx
	andn	%rcx, %rdi, %r12
	movq	%r10, -40(%rsp)
	xorq	%r8, %r12
	andn	%rdi, %r8, %r10
	andn	%rax, %rcx, %r8
	andn	%rsi, %rax, %rax
	movq	%rax, %r11
	xorq	%rsi, %r10
	xorq	%rdi, %r8
	xorq	%rcx, %r11
	movq	24(%rsp), %rsi
	movq	8(%rsp), %rdi
	movq	%r10, -32(%rsp)
	movq	-8(%rsp), %rcx
	movq	56(%rsp), %rax
	movq	%r8, -24(%rsp)
	xorq	%r15, %rsi
	xorq	%r14, %rdi
	movq	(%rsp), %r8
	movq	%r11, -16(%rsp)
	xorq	%r9, %rax
	xorq	%rdx, %rcx
	rorx	$28, %rsi, %rsi
	rorx	$54, %rdi, %rdi
	rorx	$8, %rcx, %rcx
	andn	%rdi, %rsi, %r10
	rorx	$37, %rax, %rax
	xorq	%rax, %r10
	andn	%rax, %rcx, %r11
	andn	%rsi, %rax, %rax
	xorq	%rcx, %rax
	xorq	%rbx, %r8
	movq	%rax, 8(%rsp)
	movq	64(%rsp), %rax
	rorx	$49, %r8, %r8
	andn	%r8, %rdi, %r13
	movq	%r10, -8(%rsp)
	xorq	%rsi, %r13
	andn	%rcx, %r8, %r10
	movq	88(%rsp), %rsi
	xorq	%rdx, %rax
	movq	72(%rsp), %rcx
	movq	16(%rsp), %rdx
	xorq	%rdi, %r10
	xorq	%r14, %rsi
	rorx	$9, %rax, %rax
	xorq	%rbp, %rbx
	xorq	%r8, %r11
	xorq	%r9, %rcx
	xorq	%r15, %rdx
	rorx	$62, %rsi, %rsi
	rorx	$2, %rbx, %rbx
	rorx	$25, %rcx, %rcx
	rorx	$23, %rdx, %rdx
	andn	%rcx, %rax, %r14
	andn	%rsi, %rdx, %r9
	xorq	%rcx, %r9
	addq	$16, -120(%rsp)
	andn	%rdx, %rcx, %rdi
	xorq	%rbx, %r14
	movq	%r9, 24(%rsp)
	movq	-120(%rsp), %r9
	xorq	%rax, %rdi
	andn	%rbx, %rsi, %rcx
	andn	%rax, %rbx, %rbx
	xorq	%rdx, %rcx
	movq	%r10, (%rsp)
	movq	%rdi, %r15
	leaq	192+mld_KeccakF_RoundConstants(%rip), %rax
	movq	%rcx, 16(%rsp)
	xorq	%rsi, %rbx
	cmpq	%r9, %rax
	jne	.L2
	movq	96(%rsp), %rax
	movq	-112(%rsp), %rcx
	movq	-104(%rsp), %rsi
	movq	80(%rsp), %r15
	movq	%rcx, 8(%rax)
	movq	-96(%rsp), %rcx
	movq	%rsi, 16(%rax)
	movq	-88(%rsp), %rsi
	movq	%rcx, 24(%rax)
	movq	-80(%rsp), %rcx
	movq	%rsi, 32(%rax)
	movq	-72(%rsp), %rsi
	movq	%rcx, 40(%rax)
	movq	-64(%rsp), %rcx
	movq	%rsi, 48(%rax)
	movq	-56(%rsp), %rsi
	movq	%rcx, 56(%rax)
	movq	-48(%rsp), %rcx
	movq	%rsi, 64(%rax)
	movq	-40(%rsp), %rsi
	movq	%rcx, 72(%rax)
	movq	-32(%rsp), %rcx
	movq	%rsi, 80(%rax)
	movq	-24(%rsp), %rsi
	movq	%rcx, 88(%rax)
	movq	-16(%rsp), %rcx
	movq	%rsi, 104(%rax)
	movq	-8(%rsp), %rsi
	movq	24(%rsp), %r9
	movq	%r15, (%rax)
	movq	%r12, 96(%rax)
	movq	%rcx, 112(%rax)
	movq	%rsi, 120(%rax)
	movq	8(%rsp), %rsi
	movq	16(%rsp), %rcx
	movq	%r13, 128(%rax)
	movq	%r10, 136(%rax)
	movq	%r11, 144(%rax)
	movq	%rsi, 152(%rax)
	movq	%r14, 160(%rax)
	movq	%rdi, 168(%rax)
	movq	%r9, 176(%rax)
	movq	%rcx, 184(%rax)
	movq	%rbx, 192(%rax)
	addq	$104, %rsp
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
	.type	mld_KeccakF_RoundConstants, @object
	.size	mld_KeccakF_RoundConstants, 192
mld_KeccakF_RoundConstants:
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
