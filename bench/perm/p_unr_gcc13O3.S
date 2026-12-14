	.file	"unr.c"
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
	movq	%rdi, %rbx
	subq	$80, %rsp
	movq	(%rdi), %rsi
	movq	40(%rdi), %rax
	movq	80(%rdi), %r15
	movq	120(%rdi), %rdx
	movq	128(%rbx), %r11
	movq	48(%rdi), %r9
	movq	%rax, -24(%rsp)
	xorq	%rsi, %rax
	xorq	%r15, %rax
	movq	168(%rbx), %r10
	movq	160(%rdi), %rcx
	movq	%rdx, -8(%rsp)
	xorq	%rdx, %rax
	movq	8(%rdi), %rdx
	movq	88(%rdi), %rdi
	movq	%r11, -80(%rsp)
	movq	16(%rbx), %r12
	xorq	%rcx, %rax
	movq	%r10, (%rsp)
	movq	%rdx, -40(%rsp)
	movq	%rdx, %r14
	movq	%rdi, -16(%rsp)
	xorq	%r9, %r14
	movq	%r12, %r13
	movq	%rcx, -48(%rsp)
	movq	56(%rbx), %rcx
	xorq	%rdi, %r14
	movq	96(%rbx), %rbp
	movq	104(%rbx), %r8
	movq	%r12, 8(%rsp)
	xorq	%r11, %r14
	movq	136(%rbx), %rdi
	xorq	%rcx, %r13
	movq	%rcx, -32(%rsp)
	xorq	%r10, %r14
	movq	24(%rbx), %rcx
	xorq	%rbp, %r13
	movq	176(%rbx), %r11
	movq	%r8, 32(%rsp)
	movq	%rdi, 16(%rsp)
	xorq	%rdi, %r13
	movq	64(%rbx), %rdi
	movq	%rcx, %r12
	movq	%rcx, -64(%rsp)
	xorq	%r11, %r13
	movq	144(%rbx), %r10
	movq	152(%rbx), %rcx
	movq	%rdi, 24(%rsp)
	xorq	%rdi, %r12
	movq	32(%rbx), %rdi
	movq	184(%rbx), %rdx
	xorq	%r8, %r12
	movq	%r11, -72(%rsp)
	movq	72(%rbx), %r8
	movq	112(%rbx), %r11
	movq	%rcx, -120(%rsp)
	xorq	%r10, %r12
	movq	%rdi, %rcx
	xorq	%rdx, %r12
	movq	%rdx, 40(%rsp)
	movq	192(%rbx), %rdx
	movq	%rbx, 72(%rsp)
	xorq	%r8, %rcx
	movq	-120(%rsp), %rbx
	xorq	%r11, %rcx
	movq	%rdi, 48(%rsp)
	rorx	$63, %r12, %rdi
	xorq	%r14, %rdi
	xorq	%rbx, %rcx
	movq	%r11, 56(%rsp)
	rorx	$63, %r14, %rbx
	rorx	$63, %r13, %r11
	xorq	%rdx, %rcx
	xorq	%rax, %r11
	xorq	%rdi, %rbp
	rorx	$63, %rax, %rax
	xorq	%rcx, %rbx
	xorq	%r12, %rax
	xorq	%r11, %r9
	rorx	$63, %rcx, %rcx
	xorq	%rbx, %rsi
	xorq	%r13, %rcx
	rorx	$20, %r9, %r9
	rorx	$21, %rbp, %rbp
	xorq	%rcx, %r10
	xorq	%rax, %rdx
	andn	%rbp, %r9, %r12
	xorq	%rsi, %r12
	xorq	$1, %r12
	rorx	$43, %r10, %r10
	rorx	$50, %rdx, %rdx
	xorq	%rbx, %r15
	movq	%r12, -112(%rsp)
	andn	%r10, %rbp, %r12
	movq	%r12, %r14
	andn	%rdx, %r10, %r12
	movq	%r12, %r13
	xorq	%r9, %r14
	xorq	%rax, %r8
	xorq	%rbp, %r13
	andn	%rsi, %rdx, %rbp
	andn	%r9, %rsi, %rsi
	xorq	%rdx, %rsi
	movq	%rsi, -88(%rsp)
	movq	-64(%rsp), %rsi
	xorq	%r10, %rbp
	rorx	$44, %r8, %r8
	movq	%r13, -104(%rsp)
	rorx	$61, %r15, %r10
	xorq	%rcx, %rsi
	movq	%rbp, -96(%rsp)
	movq	-80(%rsp), %r9
	andn	%r10, %r8, %rbp
	rorx	$36, %rsi, %rdx
	movq	-72(%rsp), %rsi
	xorq	%rdx, %rbp
	xorq	%r11, %r9
	movq	%rbp, %r15
	rorx	$19, %r9, %r9
	xorq	%rdi, %rsi
	andn	%r9, %r10, %rbp
	xorq	%r8, %rbp
	rorx	$3, %rsi, %rsi
	movq	%rbp, -80(%rsp)
	andn	%rsi, %r9, %rbp
	xorq	%r10, %rbp
	andn	%rdx, %rsi, %r10
	xorq	%r9, %r10
	movq	-32(%rsp), %r9
	andn	%r8, %rdx, %rdx
	movq	%r10, -64(%rsp)
	xorq	%rsi, %rdx
	movq	32(%rsp), %r10
	xorq	%rdi, %r9
	movq	%rdx, -56(%rsp)
	movq	-40(%rsp), %rdx
	rorx	$58, %r9, %r8
	movq	-48(%rsp), %rsi
	movq	-120(%rsp), %r9
	xorq	%rcx, %r10
	rorx	$39, %r10, %r10
	movq	%rbp, -72(%rsp)
	xorq	%r11, %rdx
	andn	%r10, %r8, %rbp
	movq	%rbp, %r12
	xorq	%rax, %r9
	xorq	%rbx, %rsi
	rorx	$63, %rdx, %rdx
	xorq	%rdx, %r12
	rorx	$56, %r9, %r9
	rorx	$46, %rsi, %rsi
	andn	%r9, %r10, %rbp
	movq	%r12, -120(%rsp)
	andn	%rsi, %r9, %r12
	xorq	%r10, %r12
	andn	%rdx, %rsi, %r10
	xorq	%r9, %r10
	movq	-16(%rsp), %r9
	andn	%r8, %rdx, %rdx
	xorq	%rsi, %rdx
	xorq	%r8, %rbp
	movq	%rdx, -32(%rsp)
	movq	-24(%rsp), %r8
	xorq	%r11, %r9
	movq	48(%rsp), %rdx
	movq	40(%rsp), %rsi
	movq	%rbp, -48(%rsp)
	rorx	$54, %r9, %rbp
	movq	16(%rsp), %r9
	xorq	%rbx, %r8
	movq	%r10, -40(%rsp)
	xorq	%rax, %rdx
	rorx	$28, %r8, %r8
	xorq	%rcx, %rsi
	andn	%rbp, %r8, %r10
	xorq	%rdi, %r9
	rorx	$37, %rdx, %rdx
	xorq	%rdx, %r10
	rorx	$8, %rsi, %rsi
	movq	%r10, -24(%rsp)
	rorx	$49, %r9, %r9
	andn	%r9, %rbp, %r10
	xorq	%r8, %r10
	andn	%rsi, %r9, %r13
	xorq	%rbp, %r13
	andn	%rdx, %rsi, %rbp
	xorq	%r9, %rbp
	movq	8(%rsp), %r9
	andn	%r8, %rdx, %rdx
	movq	-8(%rsp), %r8
	xorq	%rsi, %rdx
	movq	%r13, -16(%rsp)
	xorq	%r9, %rdi
	movq	24(%rsp), %r9
	xorq	%rbx, %r8
	movq	%r15, 40(%rsp)
	rorx	$23, %r8, %rsi
	movq	(%rsp), %r8
	rorx	$2, %rdi, %rdi
	xorq	%r9, %rcx
	movq	56(%rsp), %r9
	xorq	%r11, %r8
	rorx	$9, %rcx, %rcx
	xorq	%rax, %r9
	rorx	$62, %r8, %rax
	rorx	$25, %r9, %r13
	andn	%rsi, %r13, %r9
	xorq	%rcx, %r9
	andn	%r13, %rcx, %r8
	movq	%r9, %rbx
	xorq	%rdi, %r8
	andn	%rax, %rsi, %r9
	andn	%rdi, %rax, %r11
	andn	%rcx, %rdi, %rdi
	xorq	%rax, %rdi
	movq	%r15, %rcx
	xorq	%rsi, %r11
	movq	-120(%rsp), %rax
	movq	%r11, -8(%rsp)
	xorq	%r13, %r9
	xorq	%rax, %rcx
	movq	-24(%rsp), %rax
	xorq	%rax, %rcx
	movq	-112(%rsp), %rax
	movq	%r14, 24(%rsp)
	xorq	%r8, %rcx
	movq	-80(%rsp), %r11
	movq	-48(%rsp), %rsi
	movq	%rbx, 48(%rsp)
	xorq	%rax, %rcx
	movq	%r14, %rax
	movq	-96(%rsp), %r13
	xorq	%r11, %rax
	movq	-104(%rsp), %r11
	movq	%rax, %r15
	movq	-64(%rsp), %rax
	xorq	%rsi, %r15
	movq	-72(%rsp), %rsi
	xorq	%r10, %r15
	xorq	%rax, %r13
	xorq	%rsi, %r11
	xorq	%rbx, %r15
	movq	-16(%rsp), %rbx
	movq	-56(%rsp), %rsi
	movq	%r11, %r14
	movq	-8(%rsp), %r11
	xorq	%r12, %r14
	xorq	%rbx, %r14
	movq	-40(%rsp), %rbx
	xorq	%r9, %r14
	xorq	%rbx, %r13
	rorx	$63, %r15, %rbx
	xorq	%rbp, %r13
	xorq	%r11, %r13
	movq	-32(%rsp), %r11
	rorx	$63, %r13, %rax
	xorq	%r15, %rax
	xorq	%r11, %rsi
	movq	-88(%rsp), %r11
	xorq	%r11, %rsi
	rorx	$63, %r14, %r11
	xorq	%rcx, %r11
	rorx	$63, %rcx, %rcx
	xorq	%rdx, %rsi
	xorq	%r13, %rcx
	movq	-80(%rsp), %r13
	xorq	%rdi, %rsi
	xorq	%rsi, %rbx
	rorx	$63, %rsi, %rsi
	xorq	%r14, %rsi
	movq	-112(%rsp), %r14
	xorq	%rbx, %r14
	xorq	%r11, %r13
	xorq	%rax, %r12
	xorq	%rsi, %rbp
	rorx	$20, %r13, %r13
	rorx	$21, %r12, %r12
	andn	%r12, %r13, %r15
	xorq	%r14, %r15
	xorq	$32898, %r15
	xorq	%rcx, %rdi
	xorq	%r11, %r10
	xorq	%rax, %r9
	rorx	$43, %rbp, %rbp
	rorx	$50, %rdi, %rdi
	rorx	$19, %r10, %r10
	rorx	$3, %r9, %r9
	movq	%r15, -112(%rsp)
	andn	%rbp, %r12, %r15
	xorq	%r13, %r15
	movq	%r15, -80(%rsp)
	andn	%rdi, %rbp, %r15
	xorq	%r12, %r15
	andn	%r14, %rdi, %r12
	xorq	%rbp, %r12
	andn	%r13, %r14, %r14
	movq	-56(%rsp), %rbp
	xorq	%rdi, %r14
	movq	%r12, 8(%rsp)
	movq	-96(%rsp), %rdi
	movq	-120(%rsp), %r12
	xorq	%rcx, %rbp
	movq	%r14, 16(%rsp)
	xorq	%rsi, %rdi
	rorx	$44, %rbp, %rbp
	movq	%r15, (%rsp)
	xorq	%rbx, %r12
	rorx	$36, %rdi, %rdi
	rorx	$61, %r12, %r12
	andn	%r12, %rbp, %r13
	xorq	%rdi, %r13
	movq	%r13, %r14
	andn	%r10, %r12, %r13
	xorq	%rbp, %r13
	movq	%r13, %r15
	andn	%r9, %r10, %r13
	xorq	%r12, %r13
	andn	%rdi, %r9, %r12
	andn	%rbp, %rdi, %rdi
	xorq	%r9, %rdi
	movq	-40(%rsp), %rbp
	movq	-72(%rsp), %r9
	movq	%rdi, -56(%rsp)
	movq	24(%rsp), %rdi
	xorq	%r10, %r12
	xorq	%rax, %r9
	movq	%r13, -120(%rsp)
	xorq	%r11, %rdi
	xorq	%rsi, %rbp
	rorx	$58, %r9, %r9
	xorq	%rcx, %rdx
	rorx	$39, %rbp, %rbp
	rorx	$63, %rdi, %rdi
	andn	%rbp, %r9, %r10
	xorq	%rdi, %r10
	rorx	$56, %rdx, %rdx
	movq	%r10, -72(%rsp)
	xorq	%rbx, %r8
	andn	%rdx, %rbp, %r10
	xorq	%r9, %r10
	rorx	$46, %r8, %r8
	movq	%r12, -96(%rsp)
	movq	%r10, -40(%rsp)
	andn	%r8, %rdx, %r10
	xorq	%rbp, %r10
	andn	%rdi, %r8, %rbp
	andn	%r9, %rdi, %rdi
	movq	%rdi, %r9
	xorq	%rdx, %rbp
	xorq	%r8, %r9
	movq	%rbp, 24(%rsp)
	movq	%r9, 32(%rsp)
	movq	-88(%rsp), %rdx
	movq	40(%rsp), %rbp
	movq	-48(%rsp), %r9
	movq	%r14, 40(%rsp)
	movq	-16(%rsp), %r8
	movq	-8(%rsp), %rdi
	xorq	%rcx, %rdx
	xorq	%rbx, %rbp
	xorq	%r11, %r9
	rorx	$37, %rdx, %rdx
	xorq	%rax, %r8
	rorx	$28, %rbp, %rbp
	rorx	$54, %r9, %r9
	xorq	%rsi, %rdi
	rorx	$49, %r8, %r12
	andn	%r9, %rbp, %r8
	xorq	%rdx, %r8
	rorx	$8, %rdi, %rdi
	movq	%r8, -88(%rsp)
	andn	%rdi, %r12, %r13
	andn	%r12, %r9, %r8
	xorq	%r9, %r13
	andn	%rdx, %rdi, %r9
	andn	%rbp, %rdx, %rdx
	xorq	%rdi, %rdx
	xorq	%rbp, %r8
	movq	%rdx, -16(%rsp)
	movq	-64(%rsp), %rdx
	xorq	%r12, %r9
	movq	%r13, -48(%rsp)
	movq	-32(%rsp), %rbp
	xorq	%rsi, %rdx
	movq	-24(%rsp), %rsi
	movq	-104(%rsp), %r13
	xorq	%rcx, %rbp
	rorx	$9, %rdx, %rdx
	xorq	%rsi, %rbx
	movq	48(%rsp), %rsi
	xorq	%r13, %rax
	rorx	$25, %rbp, %rbp
	rorx	$23, %rbx, %rbx
	rorx	$2, %rax, %rax
	movq	-120(%rsp), %r13
	xorq	%r11, %rsi
	andn	%rbx, %rbp, %rdi
	xorq	%rdx, %rdi
	rorx	$62, %rsi, %rcx
	andn	%rbp, %rdx, %rsi
	andn	%rax, %rcx, %r11
	xorq	%rax, %rsi
	andn	%rdx, %rax, %rax
	movq	%r14, %rdx
	movq	%rdi, %r12
	xorq	%rcx, %rax
	movq	-80(%rsp), %r14
	andn	%rcx, %rbx, %rdi
	xorq	%rbx, %r11
	movq	-40(%rsp), %rcx
	xorq	%rbp, %rdi
	movq	-72(%rsp), %rbp
	movq	%r11, -104(%rsp)
	xorq	%r15, %r14
	movq	-88(%rsp), %r11
	movq	%r12, 48(%rsp)
	xorq	%rcx, %r14
	movq	(%rsp), %rcx
	xorq	%rbp, %rdx
	movq	-112(%rsp), %rbp
	xorq	%r11, %rdx
	xorq	%r8, %r14
	movq	8(%rsp), %r11
	xorq	%r13, %rcx
	xorq	%r12, %r14
	movq	24(%rsp), %r12
	movq	-48(%rsp), %r13
	movq	%rcx, %rbx
	movq	-96(%rsp), %rcx
	xorq	%rsi, %rdx
	xorq	%r10, %rbx
	xorq	%rbp, %rdx
	movq	-16(%rsp), %rbp
	xorq	%rcx, %r11
	movq	-104(%rsp), %rcx
	xorq	%r13, %rbx
	movq	16(%rsp), %r13
	xorq	%r12, %r11
	movq	32(%rsp), %r12
	xorq	%rdi, %rbx
	xorq	%r9, %r11
	xorq	%rcx, %r11
	movq	-56(%rsp), %rcx
	xorq	%r12, %rcx
	rorx	$63, %r14, %r12
	xorq	%r13, %rcx
	rorx	$63, %r11, %r13
	xorq	%rbp, %rcx
	rorx	$63, %rbx, %rbp
	xorq	%rax, %rcx
	xorq	%rcx, %r12
	xorq	%rdx, %rbp
	rorx	$63, %rdx, %rdx
	xorq	%r11, %rdx
	xorq	%r14, %r13
	xorq	%rbp, %r15
	rorx	$63, %rcx, %rcx
	xorq	%rbx, %rcx
	xorq	%r13, %r10
	rorx	$20, %r15, %rbx
	xorq	%rcx, %r9
	xorq	%rdx, %rax
	movq	-112(%rsp), %r11
	rorx	$21, %r10, %r10
	andn	%r10, %rbx, %r14
	xorq	%rbp, %r8
	rorx	$43, %r9, %r9
	rorx	$50, %rax, %rax
	rorx	$19, %r8, %r8
	xorq	%r13, %rdi
	xorq	%r12, %r11
	rorx	$3, %rdi, %rdi
	movabsq	$-9223372036854742902, %r15
	xorq	%r11, %r14
	xorq	%r14, %r15
	andn	%r9, %r10, %r14
	xorq	%rbx, %r14
	movq	%r14, -112(%rsp)
	andn	%rax, %r9, %r14
	xorq	%r10, %r14
	andn	%r11, %rax, %r10
	xorq	%r9, %r10
	andn	%rbx, %r11, %r11
	movq	-56(%rsp), %r9
	movq	%r11, %rbx
	movq	%r10, -32(%rsp)
	movq	8(%rsp), %r11
	xorq	%rax, %rbx
	movq	-72(%rsp), %r10
	xorq	%rdx, %r9
	movq	%r14, -64(%rsp)
	xorq	%rcx, %r11
	rorx	$44, %r9, %r9
	movq	%rbx, -24(%rsp)
	xorq	%r12, %r10
	rorx	$36, %r11, %rax
	rorx	$61, %r10, %r10
	andn	%r10, %r9, %r11
	xorq	%rax, %r11
	movq	%r11, %r14
	andn	%r8, %r10, %r11
	xorq	%r9, %r11
	movq	%r11, -72(%rsp)
	andn	%rdi, %r8, %r11
	xorq	%r10, %r11
	andn	%rax, %rdi, %r10
	xorq	%r8, %r10
	andn	%r9, %rax, %rax
	movq	%rax, %r8
	movq	%r11, -56(%rsp)
	movq	-80(%rsp), %rax
	movq	24(%rsp), %r11
	xorq	%rdi, %r8
	xorq	%r12, %rsi
	movq	-120(%rsp), %rdi
	movq	%r8, 8(%rsp)
	rorx	$46, %rsi, %rsi
	movq	-16(%rsp), %r8
	xorq	%rcx, %r11
	xorq	%rbp, %rax
	movq	%r10, -8(%rsp)
	xorq	%r13, %rdi
	rorx	$39, %r11, %r9
	rorx	$63, %rax, %rax
	rorx	$58, %rdi, %rdi
	xorq	%rdx, %r8
	andn	%r9, %rdi, %r10
	xorq	%rax, %r10
	rorx	$56, %r8, %r8
	movq	%r10, -120(%rsp)
	andn	%r8, %r9, %r10
	movq	%r10, %r11
	xorq	%rdi, %r11
	movq	-40(%rsp), %r10
	movq	%r11, -80(%rsp)
	andn	%rsi, %r8, %r11
	xorq	%r9, %r11
	andn	%rax, %rsi, %r9
	andn	%rdi, %rax, %rax
	movq	%rax, %rdi
	xorq	%r8, %r9
	xorq	%rbp, %r10
	xorq	%rsi, %rdi
	movq	16(%rsp), %rsi
	movq	%r9, -16(%rsp)
	rorx	$54, %r10, %r10
	movq	%rdi, 24(%rsp)
	movq	40(%rsp), %rdi
	xorq	%rdx, %rsi
	movq	-48(%rsp), %r9
	rorx	$37, %rsi, %rax
	movq	-104(%rsp), %rsi
	xorq	%r12, %rdi
	rorx	$28, %rdi, %rdi
	xorq	%r13, %r9
	andn	%r10, %rdi, %r8
	xorq	%rax, %r8
	xorq	%rcx, %rsi
	rorx	$49, %r9, %r9
	movq	%r8, -104(%rsp)
	andn	%r9, %r10, %r8
	rorx	$8, %rsi, %rsi
	xorq	%rdi, %r8
	andn	%rsi, %r9, %rbx
	xorq	%r10, %rbx
	andn	%rax, %rsi, %r10
	andn	%rdi, %rax, %rax
	xorq	%r9, %r10
	xorq	%rsi, %rax
	movq	32(%rsp), %rsi
	movq	-96(%rsp), %rdi
	movq	%rbx, -48(%rsp)
	movq	%rax, -40(%rsp)
	movq	(%rsp), %rax
	xorq	%rdx, %rsi
	xorq	%rdi, %rcx
	rorx	$25, %rsi, %rbx
	movq	-88(%rsp), %rsi
	rorx	$9, %rcx, %rcx
	xorq	%r13, %rax
	movq	48(%rsp), %rdx
	rorx	$2, %rax, %rax
	movq	-104(%rsp), %r13
	movq	%r14, 40(%rsp)
	xorq	%r12, %rsi
	rorx	$23, %rsi, %r9
	xorq	%rbp, %rdx
	andn	%r9, %rbx, %rdi
	xorq	%rcx, %rdi
	movq	%rdi, %rbp
	rorx	$62, %rdx, %rdx
	andn	%rbx, %rcx, %rsi
	andn	%rdx, %r9, %rdi
	xorq	%rbx, %rdi
	andn	%rax, %rdx, %rbx
	movq	%rbx, %r12
	xorq	%rax, %rsi
	xorq	%r9, %r12
	andn	%rcx, %rax, %rax
	xorq	%rdx, %rax
	movq	%r14, %rdx
	movq	%r12, %rbx
	movq	-120(%rsp), %r12
	movq	-112(%rsp), %r14
	movq	%rbp, 48(%rsp)
	movq	-56(%rsp), %rcx
	movq	-32(%rsp), %r9
	movq	%rbx, 56(%rsp)
	xorq	%r12, %rdx
	movq	-72(%rsp), %r12
	xorq	%r13, %rdx
	movq	-80(%rsp), %r13
	xorq	%r12, %r14
	xorq	%rsi, %rdx
	movq	-40(%rsp), %r12
	xorq	%r13, %r14
	movq	-64(%rsp), %r13
	xorq	%r15, %rdx
	xorq	%r8, %r14
	xorq	%rbp, %r14
	xorq	%rcx, %r13
	movq	-48(%rsp), %rbp
	movq	-16(%rsp), %rcx
	xorq	%r11, %r13
	xorq	%rbp, %r13
	movq	-8(%rsp), %rbp
	xorq	%rdi, %r13
	xorq	%rbp, %r9
	movq	24(%rsp), %rbp
	xorq	%rcx, %r9
	movq	8(%rsp), %rcx
	xorq	%r10, %r9
	xorq	%rbx, %r9
	xorq	%rbp, %rcx
	movq	-24(%rsp), %rbp
	rorx	$63, %r13, %rbx
	xorq	%rdx, %rbx
	rorx	$63, %rdx, %rdx
	xorq	%r9, %rdx
	xorq	%rbp, %rcx
	rorx	$63, %r14, %rbp
	xorq	%rbx, %r8
	xorq	%r12, %rcx
	rorx	$63, %r9, %r12
	xorq	%r14, %r12
	rorx	$19, %r8, %r8
	xorq	%rax, %rcx
	xorq	%r12, %r11
	xorq	%rdx, %rax
	xorq	%r12, %rdi
	xorq	%rcx, %rbp
	rorx	$63, %rcx, %rcx
	xorq	%r13, %rcx
	rorx	$21, %r11, %r11
	xorq	%rbp, %r15
	xorq	%rcx, %r10
	rorx	$50, %rax, %rax
	rorx	$3, %rdi, %rdi
	movq	%r15, %r13
	movq	-72(%rsp), %r15
	rorx	$43, %r10, %r10
	xorq	%rbx, %r15
	rorx	$20, %r15, %r9
	andn	%r11, %r9, %r14
	xorq	%r13, %r14
	movabsq	$-9223372034707259392, %r15
	xorq	%r15, %r14
	movq	%r14, -96(%rsp)
	andn	%r10, %r11, %r14
	movq	%r14, %r15
	andn	%rax, %r10, %r14
	xorq	%r9, %r15
	xorq	%r11, %r14
	andn	%r13, %rax, %r11
	andn	%r9, %r13, %r13
	movq	-32(%rsp), %r9
	xorq	%r10, %r11
	movq	-120(%rsp), %r10
	movq	%r14, -88(%rsp)
	movq	%r11, -72(%rsp)
	movq	%r13, %r11
	xorq	%rcx, %r9
	xorq	%rax, %r11
	xorq	%rbp, %r10
	rorx	$36, %r9, %rax
	movq	8(%rsp), %r9
	rorx	$61, %r10, %r10
	movq	%r11, (%rsp)
	xorq	%rdx, %r9
	rorx	$44, %r9, %r9
	andn	%r10, %r9, %r11
	xorq	%rax, %r11
	movq	%r11, -120(%rsp)
	andn	%r8, %r10, %r11
	xorq	%r9, %r11
	xorq	%rbp, %rsi
	movq	%r11, -32(%rsp)
	andn	%rdi, %r8, %r11
	xorq	%r10, %r11
	andn	%rax, %rdi, %r10
	andn	%r9, %rax, %rax
	xorq	%r8, %r10
	xorq	%rdi, %rax
	rorx	$46, %rsi, %rsi
	movq	%r11, 8(%rsp)
	movq	%r10, 16(%rsp)
	movq	%rax, 32(%rsp)
	movq	-112(%rsp), %rax
	movq	-56(%rsp), %rdi
	movq	-16(%rsp), %r9
	movq	-40(%rsp), %r8
	xorq	%rbx, %rax
	movq	40(%rsp), %r14
	movq	%r15, 40(%rsp)
	xorq	%r12, %rdi
	xorq	%rcx, %r9
	rorx	$63, %rax, %rax
	rorx	$58, %rdi, %rdi
	rorx	$39, %r9, %r9
	xorq	%rdx, %r8
	andn	%r9, %rdi, %r10
	xorq	%rax, %r10
	rorx	$56, %r8, %r8
	xorq	%rbp, %r14
	movq	%r10, -112(%rsp)
	andn	%r8, %r9, %r10
	xorq	%rdi, %r10
	movq	%r10, -56(%rsp)
	andn	%rsi, %r8, %r10
	xorq	%r9, %r10
	andn	%rax, %rsi, %r9
	xorq	%r8, %r9
	movq	-48(%rsp), %r8
	andn	%rdi, %rax, %rax
	movq	%rax, %rdi
	xorq	%rsi, %rdi
	movq	%r9, -40(%rsp)
	movq	-24(%rsp), %rsi
	xorq	%r12, %r8
	movq	-80(%rsp), %r9
	movq	%rdi, -16(%rsp)
	rorx	$28, %r14, %rdi
	rorx	$49, %r8, %r11
	movq	56(%rsp), %r8
	xorq	%rdx, %rsi
	movq	24(%rsp), %r14
	xorq	%rbx, %r9
	rorx	$37, %rsi, %rsi
	xorq	%rcx, %r8
	rorx	$54, %r9, %r9
	rorx	$8, %r8, %rax
	andn	%r9, %rdi, %r8
	xorq	%rsi, %r8
	movq	%r8, -80(%rsp)
	andn	%r11, %r9, %r8
	xorq	%rdi, %r8
	andn	%rax, %r11, %r13
	xorq	%r9, %r13
	andn	%rsi, %rax, %r9
	andn	%rdi, %rsi, %rsi
	xorq	%rax, %rsi
	movq	-8(%rsp), %rax
	movq	-64(%rsp), %rdi
	xorq	%rdx, %r14
	xorq	%r11, %r9
	rorx	$25, %r14, %r11
	movq	%r13, -48(%rsp)
	movq	-96(%rsp), %r14
	xorq	%rcx, %rax
	movq	-104(%rsp), %rcx
	xorq	%r12, %rdi
	rorx	$9, %rax, %rax
	rorx	$2, %rdi, %rdi
	xorq	%rbp, %rcx
	movq	48(%rsp), %rbp
	rorx	$23, %rcx, %rcx
	xorq	%rbx, %rbp
	andn	%rcx, %r11, %rbx
	movq	%rbx, %r12
	xorq	%rax, %r12
	rorx	$62, %rbp, %rdx
	andn	%r11, %rax, %rbp
	xorq	%rdi, %rbp
	movq	%r12, %rbx
	andn	%rdx, %rcx, %r12
	xorq	%r11, %r12
	andn	%rdi, %rdx, %r11
	movq	%r11, %r13
	andn	%rax, %rdi, %rdi
	xorq	%rdx, %rdi
	movq	-120(%rsp), %rdx
	xorq	%rcx, %r13
	movq	-112(%rsp), %rcx
	movq	-80(%rsp), %rax
	movq	%rbx, 48(%rsp)
	movq	%r13, -104(%rsp)
	movq	-32(%rsp), %r13
	xorq	%rcx, %rdx
	movq	-56(%rsp), %rcx
	xorq	%rax, %rdx
	movq	%r15, %rax
	xorq	%r13, %rax
	xorq	%rbp, %rdx
	movq	%rax, %r15
	movq	8(%rsp), %rax
	xorq	%r14, %rdx
	xorq	%rcx, %r15
	movq	-88(%rsp), %rcx
	xorq	%r8, %r15
	xorq	%rax, %rcx
	xorq	%rbx, %r15
	movq	-48(%rsp), %rbx
	movq	-72(%rsp), %r13
	movq	%rcx, %r14
	movq	16(%rsp), %r11
	movq	32(%rsp), %rcx
	xorq	%r10, %r14
	movq	-16(%rsp), %rax
	xorq	%rbx, %r14
	rorx	$63, %r15, %rbx
	xorq	%r12, %r14
	xorq	%r11, %r13
	movq	-40(%rsp), %r11
	xorq	%rax, %rcx
	xorq	%r11, %r13
	movq	-104(%rsp), %r11
	xorq	%r9, %r13
	xorq	%r11, %r13
	movq	(%rsp), %r11
	rorx	$63, %r13, %rax
	xorq	%r15, %rax
	xorq	%r11, %rcx
	rorx	$63, %r14, %r11
	xorq	%rdx, %r11
	rorx	$63, %rdx, %rdx
	xorq	%rsi, %rcx
	xorq	%r13, %rdx
	movq	-32(%rsp), %r13
	xorq	%rax, %r10
	xorq	%rdi, %rcx
	rorx	$21, %r10, %r10
	xorq	%rdx, %rdi
	xorq	%rcx, %rbx
	rorx	$63, %rcx, %rcx
	xorq	%r14, %rcx
	movq	-96(%rsp), %r14
	xorq	%r11, %r13
	xorq	%rcx, %r9
	rorx	$50, %rdi, %rdi
	xorq	%rbx, %r14
	rorx	$20, %r13, %r13
	andn	%r10, %r13, %r15
	rorx	$43, %r9, %r9
	xorq	%r14, %r15
	xorq	$32907, %r15
	movq	%r15, -96(%rsp)
	andn	%r9, %r10, %r15
	xorq	%r13, %r15
	movq	%r15, -64(%rsp)
	andn	%rdi, %r9, %r15
	xorq	%r10, %r15
	andn	%r14, %rdi, %r10
	xorq	%r9, %r10
	andn	%r13, %r14, %r14
	movq	32(%rsp), %r9
	xorq	%rdi, %r14
	movq	%r10, -24(%rsp)
	movq	-72(%rsp), %rdi
	movq	-112(%rsp), %r10
	xorq	%rdx, %r9
	movq	%r15, -32(%rsp)
	xorq	%rcx, %rdi
	rorx	$44, %r9, %r9
	movq	%r14, -8(%rsp)
	xorq	%rbx, %r10
	rorx	$36, %rdi, %rdi
	xorq	%r11, %r8
	xorq	%rax, %r12
	rorx	$61, %r10, %r10
	andn	%r10, %r9, %r13
	xorq	%rdi, %r13
	rorx	$19, %r8, %r8
	movq	%r13, -112(%rsp)
	andn	%r8, %r10, %r13
	xorq	%r9, %r13
	rorx	$3, %r12, %r12
	movq	%r13, %r15
	andn	%r12, %r8, %r13
	xorq	%r10, %r13
	xorq	%rdx, %rsi
	andn	%rdi, %r12, %r10
	andn	%r9, %rdi, %rdi
	xorq	%r12, %rdi
	movq	-40(%rsp), %r9
	xorq	%r8, %r10
	movq	%rdi, 32(%rsp)
	movq	8(%rsp), %r8
	xorq	%rbx, %rbp
	movq	40(%rsp), %rdi
	xorq	%rcx, %r9
	rorx	$56, %rsi, %rsi
	movq	%r10, 24(%rsp)
	xorq	%rax, %r8
	rorx	$39, %r9, %r9
	rorx	$46, %rbp, %rbp
	movq	-48(%rsp), %r12
	xorq	%r11, %rdi
	rorx	$58, %r8, %r8
	andn	%r9, %r8, %r10
	movq	%r13, -72(%rsp)
	rorx	$63, %rdi, %rdi
	xorq	%rdi, %r10
	xorq	%rax, %r12
	movq	%r10, %r14
	andn	%rsi, %r9, %r10
	xorq	%r8, %r10
	rorx	$49, %r12, %r12
	movq	%r10, -40(%rsp)
	andn	%rbp, %rsi, %r10
	xorq	%r9, %r10
	andn	%rdi, %rbp, %r9
	andn	%r8, %rdi, %rdi
	xorq	%rsi, %r9
	movq	%rdi, %r8
	movq	(%rsp), %rsi
	xorq	%rbp, %r8
	movq	%r9, 8(%rsp)
	movq	-120(%rsp), %rbp
	movq	-56(%rsp), %r9
	movq	-104(%rsp), %rdi
	xorq	%rdx, %rsi
	movq	%r8, 40(%rsp)
	xorq	%rbx, %rbp
	rorx	$37, %rsi, %rsi
	xorq	%r11, %r9
	rorx	$28, %rbp, %rbp
	xorq	%rcx, %rdi
	rorx	$54, %r9, %r9
	andn	%r9, %rbp, %r8
	xorq	%rsi, %r8
	rorx	$8, %rdi, %rdi
	movq	%r8, -120(%rsp)
	andn	%rdi, %r12, %r13
	andn	%r12, %r9, %r8
	xorq	%r9, %r13
	andn	%rsi, %rdi, %r9
	andn	%rbp, %rsi, %rsi
	xorq	%rdi, %rsi
	xorq	%rbp, %r8
	movq	%rsi, -56(%rsp)
	movq	-88(%rsp), %rsi
	xorq	%r12, %r9
	movq	-16(%rsp), %rbp
	movq	%r14, (%rsp)
	xorq	%rsi, %rax
	movq	16(%rsp), %rsi
	movq	%r13, -104(%rsp)
	xorq	%rdx, %rbp
	movq	48(%rsp), %rdx
	rorx	$2, %rax, %rax
	movq	-112(%rsp), %r13
	xorq	%rsi, %rcx
	movq	-80(%rsp), %rsi
	rorx	$25, %rbp, %rbp
	xorq	%r11, %rdx
	rorx	$9, %rcx, %rcx
	xorq	%rsi, %rbx
	rorx	$62, %rdx, %rdx
	andn	%rax, %rdx, %r11
	andn	%rbp, %rcx, %rsi
	rorx	$23, %rbx, %rbx
	xorq	%rbx, %r11
	andn	%rbx, %rbp, %rdi
	xorq	%rcx, %rdi
	movq	%r11, -88(%rsp)
	movq	-120(%rsp), %r11
	xorq	%rax, %rsi
	movq	%rdi, %r12
	andn	%rcx, %rax, %rax
	andn	%rdx, %rbx, %rdi
	xorq	%rdx, %rax
	movq	%r14, %rdx
	movq	-64(%rsp), %r14
	movq	-40(%rsp), %rcx
	xorq	%r11, %rdx
	xorq	%rbp, %rdi
	movq	-96(%rsp), %r11
	xorq	%rsi, %rdx
	movq	-72(%rsp), %rbp
	movq	%r12, 56(%rsp)
	xorq	%r15, %r14
	xorq	%r11, %rdx
	xorq	%rcx, %r14
	movq	-32(%rsp), %rcx
	xorq	%r13, %rdx
	xorq	%r8, %r14
	movq	-104(%rsp), %r13
	xorq	%r12, %r14
	xorq	%rbp, %rcx
	movq	24(%rsp), %r12
	movq	8(%rsp), %rbp
	movq	%rcx, %rbx
	movq	-88(%rsp), %rcx
	xorq	%rbp, %r12
	movq	-24(%rsp), %rbp
	xorq	%r13, %rbx
	movq	%r12, %r11
	movq	40(%rsp), %r12
	xorq	%rdi, %rbx
	xorq	%r9, %r11
	xorq	%r10, %rbx
	xorq	%rcx, %r11
	movq	32(%rsp), %rcx
	xorq	%rbp, %r11
	movq	-56(%rsp), %rbp
	xorq	%r12, %rcx
	movq	-8(%rsp), %r12
	rorx	$63, %r11, %r13
	xorq	%r14, %r13
	xorq	%r13, %r10
	xorq	%r12, %rcx
	rorx	$63, %r14, %r12
	rorx	$21, %r10, %r10
	xorq	%rax, %rcx
	xorq	%rbp, %rcx
	rorx	$63, %rbx, %rbp
	xorq	%rdx, %rbp
	rorx	$63, %rdx, %rdx
	xorq	%r11, %rdx
	movq	-96(%rsp), %r11
	xorq	%rcx, %r12
	xorq	%rbp, %r15
	rorx	$63, %rcx, %rcx
	xorq	%rbx, %rcx
	rorx	$20, %r15, %rbx
	andn	%r10, %rbx, %r14
	xorq	%r12, %r11
	xorq	%rcx, %r9
	movl	$2147483649, %r15d
	xorq	%rdx, %rax
	xorq	%r11, %r14
	rorx	$43, %r9, %r9
	rorx	$50, %rax, %rax
	xorq	%r14, %r15
	andn	%r9, %r10, %r14
	xorq	%rbx, %r14
	movq	%r14, -96(%rsp)
	andn	%rax, %r9, %r14
	xorq	%r10, %r14
	andn	%r11, %rax, %r10
	xorq	%r9, %r10
	andn	%rbx, %r11, %r11
	xorq	%rax, %r11
	xorq	%rbp, %r8
	movq	%r14, -80(%rsp)
	rorx	$19, %r8, %r8
	xorq	%r13, %rdi
	xorq	%r12, %rsi
	movq	%r10, -48(%rsp)
	rorx	$3, %rdi, %rdi
	rorx	$46, %rsi, %rsi
	movq	%r11, -16(%rsp)
	movq	-24(%rsp), %r11
	movq	32(%rsp), %r9
	movq	(%rsp), %r10
	xorq	%rcx, %r11
	xorq	%rdx, %r9
	xorq	%r12, %r10
	rorx	$36, %r11, %rax
	rorx	$44, %r9, %r9
	rorx	$61, %r10, %r10
	andn	%r10, %r9, %r11
	xorq	%rax, %r11
	movq	%r11, -24(%rsp)
	andn	%r8, %r10, %r11
	xorq	%r9, %r11
	movq	%r11, (%rsp)
	andn	%rdi, %r8, %r11
	movq	%r11, %rbx
	xorq	%r10, %rbx
	andn	%rax, %rdi, %r10
	andn	%r9, %rax, %rax
	xorq	%r8, %r10
	movq	%rax, %r8
	movq	8(%rsp), %r9
	movq	-64(%rsp), %rax
	movq	%r10, 32(%rsp)
	xorq	%rdi, %r8
	movq	-72(%rsp), %rdi
	movq	%rbx, 16(%rsp)
	movq	%r8, 48(%rsp)
	movq	-56(%rsp), %r8
	xorq	%rbp, %rax
	xorq	%rcx, %r9
	xorq	%r13, %rdi
	rorx	$39, %r9, %r9
	rorx	$63, %rax, %rax
	rorx	$58, %rdi, %rdi
	xorq	%rdx, %r8
	andn	%r9, %rdi, %r10
	xorq	%rax, %r10
	movq	%r10, %r14
	rorx	$56, %r8, %r8
	andn	%r8, %r9, %r10
	andn	%rsi, %r8, %r11
	xorq	%rdi, %r10
	xorq	%r9, %r11
	andn	%rax, %rsi, %r9
	andn	%rdi, %rax, %rax
	xorq	%r8, %r9
	xorq	%rsi, %rax
	movq	-8(%rsp), %rsi
	movq	-112(%rsp), %rdi
	movq	%r10, -72(%rsp)
	movq	-40(%rsp), %r10
	xorq	%rdx, %rsi
	movq	%r9, -64(%rsp)
	movq	-104(%rsp), %r9
	xorq	%r12, %rdi
	movq	%rax, -56(%rsp)
	rorx	$37, %rsi, %rax
	xorq	%rbp, %r10
	movq	-88(%rsp), %rsi
	rorx	$28, %rdi, %rdi
	rorx	$54, %r10, %r10
	xorq	%r13, %r9
	andn	%r10, %rdi, %r8
	xorq	%rcx, %rsi
	xorq	%rax, %r8
	rorx	$49, %r9, %r9
	movq	%r14, 8(%rsp)
	movq	%r8, -112(%rsp)
	rorx	$8, %rsi, %rsi
	andn	%r9, %r10, %r8
	xorq	%rdi, %r8
	andn	%rsi, %r9, %rbx
	xorq	%r10, %rbx
	andn	%rax, %rsi, %r10
	andn	%rdi, %rax, %rax
	movq	%rax, %rdi
	xorq	%r9, %r10
	movq	-120(%rsp), %r9
	movq	-32(%rsp), %rax
	xorq	%rsi, %rdi
	movq	24(%rsp), %rsi
	movq	%rbx, -104(%rsp)
	xorq	%r12, %r9
	movq	%rdi, -88(%rsp)
	xorq	%r13, %rax
	xorq	%rsi, %rcx
	movq	40(%rsp), %rsi
	rorx	$23, %r9, %r9
	rorx	$2, %rax, %rax
	rorx	$9, %rcx, %rcx
	xorq	%rdx, %rsi
	movq	56(%rsp), %rdx
	rorx	$25, %rsi, %rbx
	andn	%r9, %rbx, %rdi
	xorq	%rcx, %rdi
	andn	%rbx, %rcx, %rsi
	xorq	%rbp, %rdx
	movq	%rdi, %rbp
	xorq	%rax, %rsi
	rorx	$62, %rdx, %rdx
	andn	%rdx, %r9, %rdi
	xorq	%rbx, %rdi
	andn	%rax, %rdx, %rbx
	movq	%rbx, %r13
	andn	%rcx, %rax, %rax
	xorq	%rdx, %rax
	movq	%r14, %rdx
	xorq	%r9, %r13
	movq	(%rsp), %rcx
	movq	-96(%rsp), %r14
	movq	%r13, %rbx
	movq	-112(%rsp), %r13
	movq	-24(%rsp), %r9
	movq	-72(%rsp), %r12
	movq	%rbp, 56(%rsp)
	xorq	%r13, %rdx
	movq	-80(%rsp), %r13
	movq	%rbx, 64(%rsp)
	xorq	%rsi, %rdx
	xorq	%rcx, %r14
	movq	-64(%rsp), %rcx
	xorq	%r15, %rdx
	xorq	%r12, %r14
	movq	-56(%rsp), %r12
	xorq	%r9, %rdx
	movq	32(%rsp), %r9
	xorq	%r8, %r14
	xorq	%rbp, %r14
	movq	16(%rsp), %rbp
	xorq	%rcx, %r9
	movq	48(%rsp), %rcx
	xorq	%rbp, %r13
	movq	-104(%rsp), %rbp
	xorq	%r10, %r9
	xorq	%r12, %rcx
	movq	-16(%rsp), %r12
	xorq	%rbx, %r9
	movq	-88(%rsp), %rbx
	xorq	%rbp, %r13
	movq	-48(%rsp), %rbp
	xorq	%r12, %rcx
	xorq	%rdi, %r13
	xorq	%rax, %rcx
	xorq	%r11, %r13
	xorq	%rbp, %r9
	rorx	$63, %r14, %rbp
	xorq	%rbx, %rcx
	rorx	$63, %r13, %rbx
	rorx	$63, %r9, %r12
	xorq	%rdx, %rbx
	xorq	%rcx, %rbp
	rorx	$63, %rcx, %rcx
	xorq	%r13, %rcx
	movq	%r15, %r13
	movq	(%rsp), %r15
	xorq	%r14, %r12
	xorq	%rbp, %r13
	xorq	%rcx, %r10
	xorq	%r12, %r11
	rorx	$63, %rdx, %rdx
	xorq	%r9, %rdx
	rorx	$43, %r10, %r10
	xorq	%rbx, %r15
	rorx	$21, %r11, %r11
	xorq	%rdx, %rax
	rorx	$20, %r15, %r9
	andn	%r11, %r9, %r14
	xorq	%r13, %r14
	rorx	$50, %rax, %rax
	movabsq	$-9223372034707259263, %r15
	xorq	%r14, %r15
	andn	%r10, %r11, %r14
	xorq	%r9, %r14
	xorq	%rbx, %r8
	movq	%r14, -120(%rsp)
	andn	%rax, %r10, %r14
	xorq	%r11, %r14
	andn	%r13, %rax, %r11
	xorq	%r10, %r11
	andn	%r9, %r13, %r13
	xorq	%rax, %r13
	xorq	%r12, %rdi
	movq	8(%rsp), %r10
	movq	%r11, -32(%rsp)
	rorx	$19, %r8, %r8
	rorx	$3, %rdi, %rdi
	movq	-48(%rsp), %r11
	movq	48(%rsp), %r9
	xorq	%rbp, %rsi
	movq	%r14, -40(%rsp)
	xorq	%rbp, %r10
	rorx	$46, %rsi, %rsi
	movq	%r13, -8(%rsp)
	xorq	%rcx, %r11
	xorq	%rdx, %r9
	rorx	$61, %r10, %r10
	rorx	$36, %r11, %rax
	rorx	$44, %r9, %r9
	andn	%r10, %r9, %r11
	xorq	%rax, %r11
	movq	%r11, -48(%rsp)
	andn	%r8, %r10, %r11
	xorq	%r9, %r11
	movq	%r11, (%rsp)
	andn	%rdi, %r8, %r11
	xorq	%r10, %r11
	andn	%rax, %rdi, %r10
	andn	%r9, %rax, %rax
	xorq	%r8, %r10
	movq	%rax, %r8
	movq	%r11, 8(%rsp)
	movq	-96(%rsp), %rax
	xorq	%rdi, %r8
	movq	-64(%rsp), %r11
	movq	%r10, 24(%rsp)
	movq	16(%rsp), %rdi
	movq	%r8, 40(%rsp)
	movq	-88(%rsp), %r8
	xorq	%rbx, %rax
	xorq	%rcx, %r11
	xorq	%r12, %rdi
	rorx	$39, %r11, %r9
	rorx	$63, %rax, %rax
	rorx	$58, %rdi, %rdi
	xorq	%rdx, %r8
	andn	%r9, %rdi, %r10
	xorq	%rax, %r10
	movq	%r10, %r14
	rorx	$56, %r8, %r8
	andn	%r8, %r9, %r10
	xorq	%rdi, %r10
	andn	%rsi, %r8, %r11
	xorq	%r9, %r11
	andn	%rax, %rsi, %r9
	movq	%r9, %r13
	xorq	%r8, %r13
	andn	%rdi, %rax, %rax
	xorq	%rsi, %rax
	movq	%r10, -96(%rsp)
	movq	%r13, -88(%rsp)
	movq	%rax, -64(%rsp)
	movq	-16(%rsp), %rsi
	movq	-24(%rsp), %rdi
	movq	-72(%rsp), %r10
	movq	%r14, -16(%rsp)
	xorq	%rdx, %rsi
	rorx	$37, %rsi, %rax
	movq	-104(%rsp), %rsi
	xorq	%rbp, %rdi
	xorq	%rbx, %r10
	rorx	$28, %rdi, %rdi
	rorx	$54, %r10, %r10
	andn	%r10, %rdi, %r8
	xorq	%rax, %r8
	xorq	%r12, %rsi
	movq	%r8, -104(%rsp)
	rorx	$49, %rsi, %r9
	movq	64(%rsp), %rsi
	andn	%r9, %r10, %r8
	xorq	%rdi, %r8
	xorq	%rcx, %rsi
	rorx	$8, %rsi, %rsi
	andn	%rsi, %r9, %r13
	xorq	%r10, %r13
	andn	%rax, %rsi, %r10
	andn	%rdi, %rax, %rax
	movq	%rax, %rdi
	movq	-80(%rsp), %rax
	xorq	%r9, %r10
	movq	32(%rsp), %r9
	xorq	%rsi, %rdi
	movq	%r13, -72(%rsp)
	xorq	%r12, %rax
	movq	-56(%rsp), %r12
	movq	%rdi, -24(%rsp)
	xorq	%r9, %rcx
	movq	-112(%rsp), %r9
	rorx	$2, %rax, %rax
	movq	-40(%rsp), %r13
	xorq	%rdx, %r12
	movq	56(%rsp), %rdx
	rorx	$9, %rcx, %rcx
	xorq	%rbp, %r9
	rorx	$25, %r12, %r12
	andn	%r12, %rcx, %rsi
	xorq	%rax, %rsi
	rorx	$23, %r9, %r9
	xorq	%rbx, %rdx
	andn	%r9, %r12, %rdi
	xorq	%rcx, %rdi
	movq	%rdi, %rbp
	rorx	$62, %rdx, %rdx
	andn	%rdx, %r9, %rdi
	xorq	%r12, %rdi
	andn	%rax, %rdx, %rbx
	andn	%rcx, %rax, %rax
	xorq	%rdx, %rax
	movq	%r14, %rdx
	movq	-104(%rsp), %rcx
	movq	-120(%rsp), %r14
	xorq	%r9, %rbx
	movq	%rbp, 48(%rsp)
	movq	-96(%rsp), %r12
	movq	-48(%rsp), %r9
	movq	%rbx, 56(%rsp)
	xorq	%rcx, %rdx
	movq	(%rsp), %rcx
	xorq	%rsi, %rdx
	xorq	%rcx, %r14
	xorq	%r15, %rdx
	movq	-88(%rsp), %rcx
	xorq	%r12, %r14
	xorq	%r9, %rdx
	movq	-72(%rsp), %r9
	movq	-64(%rsp), %r12
	xorq	%r8, %r14
	xorq	%rbp, %r14
	movq	8(%rsp), %rbp
	xorq	%rbp, %r13
	movq	-32(%rsp), %rbp
	xorq	%r9, %r13
	movq	24(%rsp), %r9
	xorq	%rdi, %r13
	xorq	%rcx, %r9
	movq	40(%rsp), %rcx
	xorq	%r11, %r13
	xorq	%r10, %r9
	xorq	%r12, %rcx
	movq	-8(%rsp), %r12
	xorq	%rbx, %r9
	rorx	$63, %r13, %rbx
	xorq	%rbp, %r9
	movq	-24(%rsp), %rbp
	xorq	%rdx, %rbx
	rorx	$63, %rdx, %rdx
	xorq	%r12, %rcx
	rorx	$63, %r9, %r12
	xorq	%r14, %r12
	xorq	%r9, %rdx
	xorq	%rax, %rcx
	xorq	%r12, %r11
	xorq	%rbp, %rcx
	rorx	$63, %r14, %rbp
	rorx	$21, %r11, %r11
	xorq	%rcx, %rbp
	rorx	$63, %rcx, %rcx
	xorq	%r13, %rcx
	movq	%r15, %r13
	movq	(%rsp), %r15
	xorq	%rbp, %r13
	xorq	%rbx, %r15
	xorq	%rcx, %r10
	xorq	%rdx, %rax
	xorq	%rbx, %r8
	rorx	$20, %r15, %r9
	andn	%r11, %r9, %r14
	xorq	%r13, %r14
	rorx	$43, %r10, %r10
	rorx	$50, %rax, %rax
	rorx	$19, %r8, %r8
	xorq	%r12, %rdi
	movabsq	$-9223372036854743031, %r15
	xorq	%r15, %r14
	rorx	$3, %rdi, %rdi
	movq	%r14, -112(%rsp)
	andn	%r10, %r11, %r14
	movq	%r14, %r15
	andn	%rax, %r10, %r14
	xorq	%r9, %r15
	xorq	%r11, %r14
	andn	%r13, %rax, %r11
	andn	%r9, %r13, %r13
	xorq	%r10, %r11
	xorq	%rax, %r13
	movq	-16(%rsp), %r10
	movq	-32(%rsp), %rax
	movq	40(%rsp), %r9
	movq	%r11, -80(%rsp)
	xorq	%rcx, %rax
	xorq	%rbp, %r10
	movq	%r13, -56(%rsp)
	xorq	%rdx, %r9
	rorx	$61, %r10, %r10
	rorx	$36, %rax, %rax
	rorx	$44, %r9, %r9
	andn	%r10, %r9, %r11
	xorq	%rax, %r11
	movq	%r11, -32(%rsp)
	andn	%r8, %r10, %r11
	xorq	%r9, %r11
	movq	%r11, -16(%rsp)
	andn	%rdi, %r8, %r11
	movq	%r11, %r13
	movq	-72(%rsp), %r11
	xorq	%r10, %r13
	andn	%rax, %rdi, %r10
	xorq	%r8, %r10
	movq	-88(%rsp), %r8
	andn	%r9, %rax, %rax
	xorq	%rdi, %rax
	movq	8(%rsp), %rdi
	movq	%r13, (%rsp)
	xorq	%rcx, %r8
	movq	%rax, 32(%rsp)
	movq	-120(%rsp), %rax
	movq	%r10, 16(%rsp)
	rorx	$39, %r8, %r10
	movq	-24(%rsp), %r8
	xorq	%r12, %rdi
	xorq	%rbx, %rax
	rorx	$58, %rdi, %rdi
	xorq	%rdx, %r8
	rorx	$63, %rax, %rax
	xorq	%rbp, %rsi
	andn	%r10, %rdi, %r9
	xorq	%rax, %r9
	rorx	$56, %r8, %r8
	rorx	$46, %rsi, %rsi
	xorq	%r12, %r11
	movq	%r9, -120(%rsp)
	andn	%r8, %r10, %r9
	xorq	%rdi, %r9
	rorx	$49, %r11, %r11
	movq	%r9, -88(%rsp)
	andn	%rsi, %r8, %r9
	xorq	%r10, %r9
	andn	%rax, %rsi, %r10
	xorq	%r8, %r10
	andn	%rdi, %rax, %rax
	movq	-48(%rsp), %rdi
	movq	%rax, %r8
	movq	%r10, -24(%rsp)
	movq	-8(%rsp), %rax
	xorq	%rsi, %r8
	movq	-96(%rsp), %r10
	movq	56(%rsp), %rsi
	xorq	%rbp, %rdi
	movq	%r8, 8(%rsp)
	xorq	%rdx, %rax
	rorx	$28, %rdi, %rdi
	xorq	%rbx, %r10
	xorq	%rcx, %rsi
	rorx	$37, %rax, %rax
	rorx	$54, %r10, %r10
	andn	%r10, %rdi, %r8
	xorq	%rax, %r8
	rorx	$8, %rsi, %rsi
	movq	%r8, -96(%rsp)
	andn	%rsi, %r11, %r13
	andn	%r11, %r10, %r8
	xorq	%r10, %r13
	andn	%rax, %rsi, %r10
	andn	%rdi, %rax, %rax
	xorq	%rsi, %rax
	movq	-40(%rsp), %rsi
	xorq	%rdi, %r8
	movq	24(%rsp), %rdi
	xorq	%r11, %r10
	xorq	%r12, %rsi
	movq	-64(%rsp), %r12
	xorq	%rdi, %rcx
	movq	-104(%rsp), %rdi
	rorx	$2, %rsi, %rsi
	xorq	%rdx, %r12
	movq	48(%rsp), %rdx
	rorx	$9, %rcx, %rcx
	xorq	%rdi, %rbp
	rorx	$25, %r12, %r12
	andn	%r12, %rcx, %rdi
	rorx	$23, %rbp, %rbp
	xorq	%rbx, %rdx
	xorq	%rsi, %rdi
	andn	%rbp, %r12, %r11
	xorq	%rcx, %r11
	rorx	$62, %rdx, %rdx
	andn	%rsi, %rdx, %rbx
	andn	%rcx, %rsi, %rsi
	movq	%r11, -104(%rsp)
	andn	%rdx, %rbp, %r11
	xorq	%r12, %r11
	movq	%rbx, %r12
	xorq	%rbp, %r12
	xorq	%rdx, %rsi
	movq	-120(%rsp), %rdx
	movq	%r12, -72(%rsp)
	movq	-96(%rsp), %rcx
	movq	-112(%rsp), %rbp
	movq	-16(%rsp), %r12
	movq	%r15, 40(%rsp)
	xorq	%rcx, %rdx
	movq	-32(%rsp), %rcx
	movq	%r14, 48(%rsp)
	xorq	%rdi, %rdx
	movq	-24(%rsp), %rbx
	movq	%r13, 56(%rsp)
	xorq	%rbp, %rdx
	movq	-104(%rsp), %rbp
	xorq	%rcx, %rdx
	movq	%r15, %rcx
	xorq	%r12, %rcx
	movq	-88(%rsp), %r12
	movq	%rcx, %r15
	movq	32(%rsp), %rcx
	xorq	%r12, %r15
	movq	-72(%rsp), %r12
	xorq	%r8, %r15
	xorq	%rbp, %r15
	movq	(%rsp), %rbp
	xorq	%rbp, %r14
	movq	8(%rsp), %rbp
	xorq	%r13, %r14
	movq	16(%rsp), %r13
	xorq	%rbp, %rcx
	movq	-56(%rsp), %rbp
	xorq	%r11, %r14
	xorq	%rbx, %r13
	xorq	%r9, %r14
	xorq	%r10, %r13
	xorq	%rbp, %rcx
	rorx	$63, %r14, %rbx
	rorx	$63, %r15, %rbp
	xorq	%r12, %r13
	movq	-80(%rsp), %r12
	xorq	%rsi, %rcx
	xorq	%rdx, %rbx
	xorq	%rax, %rcx
	rorx	$63, %rdx, %rdx
	xorq	%r12, %r13
	xorq	%rcx, %rbp
	rorx	$63, %rcx, %rcx
	rorx	$63, %r13, %r12
	xorq	%r15, %r12
	xorq	%r14, %rcx
	xorq	%r13, %rdx
	movq	-112(%rsp), %r14
	movq	-16(%rsp), %r13
	xorq	%r12, %r9
	xorq	%rcx, %r10
	rorx	$21, %r9, %r9
	rorx	$43, %r10, %r10
	xorq	%rdx, %rsi
	xorq	%rbx, %r8
	xorq	%rbp, %r14
	xorq	%rbx, %r13
	rorx	$50, %rsi, %rsi
	rorx	$19, %r8, %r8
	rorx	$20, %r13, %r13
	andn	%r9, %r13, %r15
	xorq	%r14, %r15
	xorq	%r12, %r11
	xorb	$-118, %r15b
	rorx	$3, %r11, %r11
	movq	%r15, -112(%rsp)
	andn	%r10, %r9, %r15
	xorq	%r13, %r15
	movq	%r15, -64(%rsp)
	andn	%rsi, %r10, %r15
	xorq	%r9, %r15
	andn	%r14, %rsi, %r9
	xorq	%r10, %r9
	movq	-120(%rsp), %r10
	andn	%r13, %r14, %r14
	xorq	%rsi, %r14
	movq	%r9, -40(%rsp)
	movq	32(%rsp), %r9
	movq	-80(%rsp), %rsi
	xorq	%rbp, %r10
	movq	%r14, -16(%rsp)
	xorq	%rdx, %r9
	rorx	$61, %r10, %r10
	movq	%r15, -48(%rsp)
	rorx	$44, %r9, %r9
	xorq	%rcx, %rsi
	andn	%r10, %r9, %r13
	movq	%r13, %r14
	rorx	$36, %rsi, %rsi
	xorq	%rsi, %r14
	andn	%r8, %r10, %r13
	movq	%r14, %r15
	movq	%r13, %r14
	andn	%r11, %r8, %r13
	xorq	%r10, %r13
	xorq	%r9, %r14
	andn	%rsi, %r11, %r10
	andn	%r9, %rsi, %rsi
	xorq	%r8, %r10
	xorq	%r11, %rsi
	movq	%r14, -120(%rsp)
	xorq	%rdx, %rax
	xorq	%rbp, %rdi
	movq	%r13, -80(%rsp)
	rorx	$56, %rax, %rax
	rorx	$46, %rdi, %rdi
	movq	%r10, -8(%rsp)
	movq	%rsi, 24(%rsp)
	movq	40(%rsp), %rsi
	movq	(%rsp), %r8
	movq	-24(%rsp), %r11
	movq	%r15, 40(%rsp)
	xorq	%rbx, %rsi
	xorq	%rcx, %r11
	xorq	%r12, %r8
	rorx	$63, %rsi, %rsi
	rorx	$39, %r11, %r9
	rorx	$58, %r8, %r8
	andn	%r9, %r8, %r10
	xorq	%rsi, %r10
	movq	%r10, %r14
	andn	%rax, %r9, %r10
	xorq	%r8, %r10
	movq	56(%rsp), %r11
	movq	%r10, -24(%rsp)
	andn	%rdi, %rax, %r10
	xorq	%r9, %r10
	andn	%rsi, %rdi, %r9
	andn	%r8, %rsi, %rsi
	xorq	%rax, %r9
	movq	%rsi, %r8
	movq	-56(%rsp), %rsi
	movq	%r9, (%rsp)
	xorq	%rdi, %r8
	movq	-88(%rsp), %r9
	xorq	%r12, %r11
	movq	-32(%rsp), %rdi
	movq	-72(%rsp), %rax
	xorq	%rdx, %rsi
	movq	%r8, 32(%rsp)
	xorq	%rbx, %r9
	rorx	$37, %rsi, %rsi
	rorx	$49, %r11, %r11
	xorq	%rbp, %rdi
	rorx	$54, %r9, %r9
	xorq	%rcx, %rax
	rorx	$28, %rdi, %rdi
	andn	%r9, %rdi, %r8
	xorq	%rsi, %r8
	rorx	$8, %rax, %rax
	movq	%r8, -88(%rsp)
	andn	%rax, %r11, %r13
	andn	%r11, %r9, %r8
	xorq	%r9, %r13
	xorq	%rdi, %r8
	andn	%rsi, %rax, %r9
	andn	%rdi, %rsi, %rsi
	xorq	%rax, %rsi
	movq	48(%rsp), %rdi
	movq	16(%rsp), %rax
	xorq	%r11, %r9
	movq	%r13, -72(%rsp)
	movq	8(%rsp), %r11
	movq	-48(%rsp), %r13
	movq	%r14, 8(%rsp)
	xorq	%r12, %rdi
	xorq	%rcx, %rax
	movq	-96(%rsp), %rcx
	xorq	%rdx, %r11
	movq	-104(%rsp), %rdx
	rorx	$9, %rax, %rax
	rorx	$2, %rdi, %rdi
	xorq	%rbp, %rcx
	rorx	$25, %r11, %r11
	andn	%r11, %rax, %rbp
	xorq	%rdi, %rbp
	rorx	$23, %rcx, %rcx
	xorq	%rbx, %rdx
	andn	%rcx, %r11, %rbx
	movq	%rbx, %r12
	xorq	%rax, %r12
	rorx	$62, %rdx, %rdx
	movq	%r12, %rbx
	andn	%rdx, %rcx, %r12
	xorq	%r11, %r12
	andn	%rdi, %rdx, %r11
	andn	%rax, %rdi, %rdi
	movq	-88(%rsp), %rax
	xorq	%rcx, %r11
	xorq	%rdx, %rdi
	movq	%r14, %rdx
	movq	%r11, -104(%rsp)
	movq	-120(%rsp), %rcx
	movq	-112(%rsp), %r11
	xorq	%rax, %rdx
	movq	-64(%rsp), %rax
	movq	%rbx, 48(%rsp)
	xorq	%rbp, %rdx
	xorq	%rcx, %rax
	xorq	%r11, %rdx
	movq	-24(%rsp), %r11
	movq	-72(%rsp), %rcx
	xorq	%r15, %rdx
	movq	%rax, %r15
	xorq	%r11, %r15
	movq	-80(%rsp), %r11
	xorq	%r8, %r15
	xorq	%r11, %r13
	xorq	%rbx, %r15
	movq	(%rsp), %rbx
	movq	-104(%rsp), %r11
	movq	%r13, %r14
	xorq	%rcx, %r14
	movq	-8(%rsp), %rcx
	xorq	%r12, %r14
	xorq	%rbx, %rcx
	xorq	%r10, %r14
	rorx	$63, %r15, %rbx
	movq	%rcx, %r13
	movq	-40(%rsp), %rcx
	movq	32(%rsp), %rax
	xorq	%r9, %r13
	xorq	%r11, %r13
	rorx	$63, %r14, %r11
	xorq	%rcx, %r13
	movq	24(%rsp), %rcx
	xorq	%rax, %rcx
	movq	-16(%rsp), %rax
	xorq	%rax, %rcx
	rorx	$63, %r13, %rax
	xorq	%rdi, %rcx
	xorq	%rdx, %r11
	rorx	$63, %rdx, %rdx
	xorq	%r13, %rdx
	xorq	%rsi, %rcx
	movq	-120(%rsp), %r13
	xorq	%r15, %rax
	xorq	%rdx, %rdi
	xorq	%rcx, %rbx
	rorx	$63, %rcx, %rcx
	xorq	%r14, %rcx
	xorq	%rax, %r10
	xorq	%r11, %r13
	rorx	$21, %r10, %r10
	xorq	%rcx, %r9
	xorq	%r11, %r8
	movq	-112(%rsp), %r14
	rorx	$20, %r13, %r13
	andn	%r10, %r13, %r15
	rorx	$43, %r9, %r9
	rorx	$50, %rdi, %rdi
	rorx	$19, %r8, %r8
	xorq	%rax, %r12
	xorq	%rbx, %r14
	rorx	$3, %r12, %r12
	xorq	%r14, %r15
	xorb	$-120, %r15b
	movq	%r15, -120(%rsp)
	andn	%r9, %r10, %r15
	xorq	%r13, %r15
	movq	%r15, -112(%rsp)
	andn	%rdi, %r9, %r15
	xorq	%r10, %r15
	andn	%r14, %rdi, %r10
	xorq	%r9, %r10
	andn	%r13, %r14, %r14
	movq	24(%rsp), %r9
	xorq	%rdi, %r14
	movq	%r10, -56(%rsp)
	movq	-40(%rsp), %rdi
	movq	8(%rsp), %r10
	xorq	%rdx, %r9
	movq	%r14, -32(%rsp)
	xorq	%rcx, %rdi
	rorx	$44, %r9, %r9
	movq	%r15, -96(%rsp)
	xorq	%rbx, %r10
	rorx	$36, %rdi, %rdi
	rorx	$61, %r10, %r10
	andn	%r10, %r9, %r13
	xorq	%rdi, %r13
	movq	%r13, -40(%rsp)
	andn	%r8, %r10, %r13
	movq	%r13, %r14
	xorq	%r9, %r14
	andn	%r12, %r8, %r13
	xorq	%rdx, %rsi
	xorq	%rbx, %rbp
	movq	%r14, %r15
	movq	%r13, %r14
	rorx	$56, %rsi, %rsi
	rorx	$46, %rbp, %rbp
	xorq	%r10, %r14
	andn	%rdi, %r12, %r10
	andn	%r9, %rdi, %rdi
	xorq	%r12, %rdi
	movq	(%rsp), %r9
	xorq	%r8, %r10
	movq	%rdi, 24(%rsp)
	movq	-80(%rsp), %r8
	movq	-64(%rsp), %rdi
	movq	%r10, 16(%rsp)
	xorq	%rcx, %r9
	movq	%r14, 8(%rsp)
	movq	-72(%rsp), %r12
	xorq	%r11, %rdi
	xorq	%rax, %r8
	rorx	$39, %r9, %r9
	rorx	$58, %r8, %r8
	rorx	$63, %rdi, %rdi
	andn	%r9, %r8, %r10
	xorq	%rdi, %r10
	movq	%r10, %r14
	andn	%rsi, %r9, %r10
	xorq	%r8, %r10
	xorq	%rax, %r12
	movq	%r10, -80(%rsp)
	andn	%rbp, %rsi, %r10
	xorq	%r9, %r10
	andn	%rdi, %rbp, %r9
	andn	%r8, %rdi, %rdi
	xorq	%rsi, %r9
	movq	%rdi, %r8
	movq	-16(%rsp), %rsi
	xorq	%rbp, %r8
	movq	%r9, -64(%rsp)
	movq	40(%rsp), %rbp
	rorx	$49, %r12, %r12
	movq	-24(%rsp), %r9
	movq	-104(%rsp), %rdi
	xorq	%rdx, %rsi
	movq	%r8, (%rsp)
	xorq	%rbx, %rbp
	rorx	$37, %rsi, %rsi
	xorq	%r11, %r9
	rorx	$28, %rbp, %rbp
	xorq	%rcx, %rdi
	rorx	$54, %r9, %r9
	andn	%r9, %rbp, %r8
	xorq	%rsi, %r8
	rorx	$8, %rdi, %rdi
	movq	%r8, -104(%rsp)
	andn	%rdi, %r12, %r13
	andn	%r12, %r9, %r8
	xorq	%r9, %r13
	xorq	%rbp, %r8
	andn	%rsi, %rdi, %r9
	andn	%rbp, %rsi, %rsi
	xorq	%rdi, %rsi
	movq	%rsi, -24(%rsp)
	xorq	%r12, %r9
	movq	%r13, -72(%rsp)
	movq	-48(%rsp), %r13
	movq	-8(%rsp), %rsi
	movq	32(%rsp), %rbp
	movq	%r14, 32(%rsp)
	xorq	%r13, %rax
	movq	-40(%rsp), %r13
	xorq	%rsi, %rcx
	xorq	%rdx, %rbp
	movq	-88(%rsp), %rsi
	movq	48(%rsp), %rdx
	rorx	$9, %rcx, %rcx
	rorx	$25, %rbp, %rbp
	rorx	$2, %rax, %rax
	xorq	%rsi, %rbx
	xorq	%r11, %rdx
	andn	%rbp, %rcx, %rsi
	xorq	%rax, %rsi
	rorx	$23, %rbx, %rbx
	rorx	$62, %rdx, %rdx
	andn	%rbx, %rbp, %rdi
	andn	%rax, %rdx, %r11
	xorq	%rcx, %rdi
	xorq	%rbx, %r11
	andn	%rcx, %rax, %rax
	xorq	%rdx, %rax
	movq	%r11, -88(%rsp)
	movq	%rdi, %r12
	movq	-104(%rsp), %r11
	andn	%rdx, %rbx, %rdi
	movq	%r14, %rdx
	movq	-112(%rsp), %r14
	movq	-80(%rsp), %rcx
	xorq	%rbp, %rdi
	xorq	%r11, %rdx
	movq	-120(%rsp), %r11
	movq	8(%rsp), %rbp
	movq	%r12, 56(%rsp)
	xorq	%r15, %r14
	xorq	%rsi, %rdx
	xorq	%rcx, %r14
	movq	-96(%rsp), %rcx
	xorq	%r11, %rdx
	xorq	%r8, %r14
	xorq	%r13, %rdx
	movq	-72(%rsp), %r13
	xorq	%r12, %r14
	xorq	%rbp, %rcx
	movq	16(%rsp), %r12
	movq	-64(%rsp), %rbp
	movq	%rcx, %rbx
	movq	-88(%rsp), %rcx
	xorq	%rbp, %r12
	xorq	%r13, %rbx
	movq	-56(%rsp), %rbp
	xorq	%rdi, %rbx
	movq	%r12, %r11
	movq	(%rsp), %r12
	xorq	%r10, %rbx
	xorq	%r9, %r11
	xorq	%rcx, %r11
	movq	24(%rsp), %rcx
	xorq	%rbp, %r11
	movq	-24(%rsp), %rbp
	xorq	%r12, %rcx
	movq	-32(%rsp), %r12
	rorx	$63, %r11, %r13
	xorq	%r14, %r13
	xorq	%r13, %r10
	xorq	%r12, %rcx
	rorx	$63, %r14, %r12
	rorx	$21, %r10, %r10
	xorq	%rax, %rcx
	xorq	%rbp, %rcx
	rorx	$63, %rbx, %rbp
	xorq	%rdx, %rbp
	rorx	$63, %rdx, %rdx
	xorq	%r11, %rdx
	movq	-120(%rsp), %r11
	xorq	%rcx, %r12
	xorq	%rbp, %r15
	rorx	$63, %rcx, %rcx
	xorq	%rbx, %rcx
	rorx	$20, %r15, %rbx
	xorq	%rdx, %rax
	xorq	%r12, %r11
	andn	%r10, %rbx, %r14
	xorq	%rcx, %r9
	xorq	%rbp, %r8
	xorq	%r11, %r14
	rorx	$43, %r9, %r9
	rorx	$50, %rax, %rax
	rorx	$19, %r8, %r8
	movl	$2147516425, %r15d
	xorq	%r14, %r15
	andn	%r9, %r10, %r14
	xorq	%rbx, %r14
	movq	%r14, -120(%rsp)
	andn	%rax, %r9, %r14
	xorq	%r10, %r14
	andn	%r11, %rax, %r10
	andn	%rbx, %r11, %r11
	xorq	%r9, %r10
	xorq	%rax, %r11
	movq	24(%rsp), %r9
	movq	%r10, -16(%rsp)
	movq	32(%rsp), %r10
	movq	%r11, -8(%rsp)
	movq	-56(%rsp), %r11
	xorq	%rdx, %r9
	xorq	%r12, %r10
	rorx	$44, %r9, %r9
	movq	%r14, -48(%rsp)
	xorq	%rcx, %r11
	rorx	$61, %r10, %r10
	xorq	%r13, %rdi
	xorq	%r12, %rsi
	rorx	$36, %r11, %rax
	andn	%r10, %r9, %r11
	xorq	%rax, %r11
	rorx	$3, %rdi, %rdi
	movq	%r11, -56(%rsp)
	andn	%r8, %r10, %r11
	xorq	%r9, %r11
	rorx	$46, %rsi, %rsi
	movq	%r11, 24(%rsp)
	andn	%rdi, %r8, %r11
	movq	%r11, %rbx
	xorq	%r10, %rbx
	andn	%rax, %rdi, %r10
	andn	%r9, %rax, %rax
	movq	%rax, %r11
	movq	-64(%rsp), %r9
	movq	-112(%rsp), %rax
	xorq	%rdi, %r11
	xorq	%r8, %r10
	movq	8(%rsp), %rdi
	movq	-24(%rsp), %r8
	movq	%r10, 40(%rsp)
	xorq	%rbp, %rax
	xorq	%rcx, %r9
	movq	%r11, 48(%rsp)
	xorq	%r13, %rdi
	rorx	$39, %r9, %r9
	xorq	%rdx, %r8
	rorx	$63, %rax, %rax
	rorx	$58, %rdi, %rdi
	andn	%r9, %rdi, %r10
	xorq	%rax, %r10
	rorx	$56, %r8, %r8
	movq	%r10, %r14
	andn	%rsi, %r8, %r11
	andn	%r8, %r9, %r10
	xorq	%r9, %r11
	andn	%rax, %rsi, %r9
	xorq	%r8, %r9
	xorq	%rdi, %r10
	movq	-72(%rsp), %r8
	movq	%r10, -112(%rsp)
	andn	%rdi, %rax, %rax
	movq	-80(%rsp), %r10
	xorq	%rsi, %rax
	xorq	%r13, %r8
	movq	%r9, -64(%rsp)
	movq	-32(%rsp), %rsi
	rorx	$49, %r8, %r9
	movq	-40(%rsp), %rdi
	movq	-88(%rsp), %r8
	xorq	%rbp, %r10
	xorq	%rdx, %rsi
	rorx	$54, %r10, %r10
	movq	%rax, -24(%rsp)
	xorq	%rcx, %r8
	xorq	%r12, %rdi
	rorx	$37, %rsi, %rax
	movq	%rbx, 32(%rsp)
	rorx	$8, %r8, %rsi
	rorx	$28, %rdi, %rdi
	andn	%r10, %rdi, %r8
	xorq	%rax, %r8
	movq	%r8, -88(%rsp)
	andn	%rsi, %r9, %rbx
	andn	%r9, %r10, %r8
	xorq	%r10, %rbx
	xorq	%rdi, %r8
	andn	%rax, %rsi, %r10
	andn	%rdi, %rax, %rax
	movq	%rax, %rdi
	xorq	%rsi, %rdi
	movq	16(%rsp), %rsi
	xorq	%r9, %r10
	movq	-104(%rsp), %r9
	movq	-96(%rsp), %rax
	movq	%rbx, -80(%rsp)
	xorq	%rsi, %rcx
	movq	(%rsp), %rsi
	xorq	%r12, %r9
	movq	%rdi, -72(%rsp)
	rorx	$9, %rcx, %rcx
	rorx	$23, %r9, %r9
	xorq	%r13, %rax
	movq	%r14, (%rsp)
	xorq	%rdx, %rsi
	movq	56(%rsp), %rdx
	rorx	$2, %rax, %rax
	movq	-112(%rsp), %r12
	rorx	$25, %rsi, %rbx
	andn	%r9, %rbx, %rdi
	xorq	%rcx, %rdi
	andn	%rbx, %rcx, %rsi
	xorq	%rbp, %rdx
	movq	%rdi, %rbp
	xorq	%rax, %rsi
	rorx	$62, %rdx, %rdx
	andn	%rdx, %r9, %rdi
	xorq	%rbx, %rdi
	andn	%rax, %rdx, %rbx
	movq	%rbx, %r13
	andn	%rcx, %rax, %rax
	movq	24(%rsp), %rcx
	xorq	%rdx, %rax
	xorq	%r9, %r13
	movq	%r14, %rdx
	movq	-120(%rsp), %r14
	movq	-56(%rsp), %r9
	movq	%r13, %rbx
	movq	-88(%rsp), %r13
	movq	%rbp, 56(%rsp)
	xorq	%rcx, %r14
	xorq	%r13, %rdx
	xorq	%r12, %r14
	movq	-48(%rsp), %r13
	xorq	%rsi, %rdx
	xorq	%r8, %r14
	xorq	%r15, %rdx
	xorq	%rbp, %r14
	movq	32(%rsp), %rbp
	movq	-64(%rsp), %rcx
	xorq	%r9, %rdx
	movq	40(%rsp), %r9
	movq	-24(%rsp), %r12
	movq	%rbx, 64(%rsp)
	xorq	%rbp, %r13
	movq	-80(%rsp), %rbp
	xorq	%rcx, %r9
	movq	48(%rsp), %rcx
	xorq	%r10, %r9
	xorq	%rbp, %r13
	movq	-16(%rsp), %rbp
	xorq	%r12, %rcx
	movq	-8(%rsp), %r12
	xorq	%rbx, %r9
	movq	-72(%rsp), %rbx
	xorq	%rdi, %r13
	xorq	%rbp, %r9
	rorx	$63, %r14, %rbp
	xorq	%r12, %rcx
	xorq	%r11, %r13
	rorx	$63, %r9, %r12
	xorq	%r14, %r12
	xorq	%rax, %rcx
	xorq	%r12, %r11
	xorq	%rbx, %rcx
	rorx	$63, %r13, %rbx
	xorq	%rdx, %rbx
	rorx	$21, %r11, %r11
	xorq	%rcx, %rbp
	rorx	$63, %rcx, %rcx
	xorq	%r13, %rcx
	movq	%r15, %r13
	movq	24(%rsp), %r15
	xorq	%rbp, %r13
	xorq	%rcx, %r10
	rorx	$63, %rdx, %rdx
	xorq	%r9, %rdx
	rorx	$43, %r10, %r10
	xorq	%rbx, %r15
	xorq	%rdx, %rax
	rorx	$20, %r15, %r9
	movl	$2147483658, %r15d
	andn	%r11, %r9, %r14
	xorq	%r13, %r14
	xorq	%r14, %r15
	andn	%r10, %r11, %r14
	xorq	%r9, %r14
	rorx	$50, %rax, %rax
	movq	%r14, -104(%rsp)
	andn	%rax, %r10, %r14
	xorq	%r11, %r14
	andn	%r13, %rax, %r11
	xorq	%r10, %r11
	andn	%r9, %r13, %r13
	movq	(%rsp), %r10
	xorq	%rax, %r13
	movq	%r11, -40(%rsp)
	movq	48(%rsp), %r9
	xorq	%rbx, %r8
	xorq	%r12, %rdi
	movq	-16(%rsp), %r11
	xorq	%rbp, %r10
	rorx	$19, %r8, %r8
	rorx	$3, %rdi, %rdi
	xorq	%rdx, %r9
	rorx	$61, %r10, %r10
	xorq	%rbp, %rsi
	movq	%r14, -96(%rsp)
	xorq	%rcx, %r11
	rorx	$44, %r9, %r9
	rorx	$46, %rsi, %rsi
	movq	%r13, -32(%rsp)
	rorx	$36, %r11, %rax
	andn	%r10, %r9, %r11
	xorq	%rax, %r11
	movq	%r11, -16(%rsp)
	andn	%r8, %r10, %r11
	xorq	%r9, %r11
	movq	%r11, (%rsp)
	andn	%rdi, %r8, %r11
	xorq	%r10, %r11
	andn	%rax, %rdi, %r10
	andn	%r9, %rax, %rax
	xorq	%r8, %r10
	movq	%rax, %r8
	movq	%r11, 8(%rsp)
	movq	-120(%rsp), %rax
	movq	-64(%rsp), %r11
	xorq	%rdi, %r8
	movq	%r10, 16(%rsp)
	movq	32(%rsp), %rdi
	movq	%r8, 24(%rsp)
	movq	-72(%rsp), %r8
	xorq	%rcx, %r11
	xorq	%rbx, %rax
	xorq	%r12, %rdi
	rorx	$39, %r11, %r9
	rorx	$63, %rax, %rax
	rorx	$58, %rdi, %rdi
	xorq	%rdx, %r8
	andn	%r9, %rdi, %r10
	xorq	%rax, %r10
	movq	%r10, %r14
	rorx	$56, %r8, %r8
	andn	%r8, %r9, %r10
	andn	%rsi, %r8, %r11
	xorq	%r9, %r11
	andn	%rax, %rsi, %r9
	andn	%rdi, %rax, %rax
	xorq	%rsi, %rax
	movq	-8(%rsp), %rsi
	movq	%r9, %r13
	xorq	%rdi, %r10
	movq	%rax, -64(%rsp)
	xorq	%r8, %r13
	movq	-56(%rsp), %rdi
	movq	%r10, -120(%rsp)
	xorq	%rdx, %rsi
	movq	%r13, -72(%rsp)
	movq	-112(%rsp), %r10
	rorx	$37, %rsi, %rax
	movq	-80(%rsp), %rsi
	xorq	%rbp, %rdi
	movq	%r14, 32(%rsp)
	xorq	%rbx, %r10
	rorx	$28, %rdi, %rdi
	xorq	%r12, %rsi
	rorx	$54, %r10, %r10
	andn	%r10, %rdi, %r8
	xorq	%rax, %r8
	rorx	$49, %rsi, %r9
	movq	64(%rsp), %rsi
	movq	%r8, -112(%rsp)
	andn	%r9, %r10, %r8
	xorq	%rdi, %r8
	xorq	%rcx, %rsi
	rorx	$8, %rsi, %rsi
	andn	%rsi, %r9, %r13
	xorq	%r10, %r13
	andn	%rax, %rsi, %r10
	andn	%rdi, %rax, %rax
	movq	%rax, %rdi
	movq	-48(%rsp), %rax
	xorq	%r9, %r10
	movq	40(%rsp), %r9
	xorq	%rsi, %rdi
	movq	%r13, -80(%rsp)
	xorq	%r12, %rax
	movq	-24(%rsp), %r12
	movq	%rdi, -56(%rsp)
	xorq	%r9, %rcx
	movq	-88(%rsp), %r9
	rorx	$2, %rax, %rax
	xorq	%rdx, %r12
	movq	56(%rsp), %rdx
	rorx	$9, %rcx, %rcx
	xorq	%rbp, %r9
	rorx	$25, %r12, %r12
	movq	-112(%rsp), %rbp
	andn	%r12, %rcx, %rsi
	rorx	$23, %r9, %r9
	xorq	%rbx, %rdx
	andn	%r9, %r12, %rdi
	xorq	%rcx, %rdi
	xorq	%rax, %rsi
	movq	%rdi, %r13
	rorx	$62, %rdx, %rdx
	andn	%rdx, %r9, %rdi
	andn	%rax, %rdx, %rbx
	andn	%rcx, %rax, %rax
	xorq	%rdx, %rax
	movq	%r14, %rdx
	xorq	%rbp, %rdx
	xorq	%r9, %rbx
	movq	(%rsp), %rcx
	movq	-16(%rsp), %r9
	movq	-104(%rsp), %r14
	xorq	%rsi, %rdx
	xorq	%r12, %rdi
	movq	-120(%rsp), %r12
	xorq	%r15, %rdx
	movq	8(%rsp), %rbp
	movq	%r13, 48(%rsp)
	xorq	%r9, %rdx
	xorq	%rcx, %r14
	movq	-80(%rsp), %rcx
	movq	16(%rsp), %r9
	xorq	%r12, %r14
	movq	-64(%rsp), %r12
	movq	%rbx, 56(%rsp)
	xorq	%r8, %r14
	xorq	%r13, %r14
	movq	-96(%rsp), %r13
	xorq	%rbp, %r13
	movq	-40(%rsp), %rbp
	xorq	%rcx, %r13
	movq	-72(%rsp), %rcx
	xorq	%rdi, %r13
	xorq	%rcx, %r9
	movq	24(%rsp), %rcx
	xorq	%r11, %r13
	xorq	%r10, %r9
	xorq	%r12, %rcx
	movq	-32(%rsp), %r12
	xorq	%rbx, %r9
	movq	-56(%rsp), %rbx
	xorq	%rbp, %r9
	rorx	$63, %r14, %rbp
	xorq	%r12, %rcx
	rorx	$63, %r9, %r12
	xorq	%r14, %r12
	xorq	%rax, %rcx
	xorq	%r12, %r11
	xorq	%rbx, %rcx
	rorx	$63, %r13, %rbx
	xorq	%rdx, %rbx
	rorx	$21, %r11, %r11
	xorq	%rcx, %rbp
	rorx	$63, %rcx, %rcx
	xorq	%r13, %rcx
	movq	%r15, %r13
	movq	(%rsp), %r15
	xorq	%rbp, %r13
	xorq	%rcx, %r10
	rorx	$63, %rdx, %rdx
	xorq	%r9, %rdx
	rorx	$43, %r10, %r10
	xorq	%rbx, %r15
	xorq	%rdx, %rax
	rorx	$20, %r15, %r9
	movl	$2147516555, %r15d
	andn	%r11, %r9, %r14
	xorq	%r13, %r14
	xorq	%r14, %r15
	andn	%r10, %r11, %r14
	xorq	%r9, %r14
	rorx	$50, %rax, %rax
	movq	%r14, -88(%rsp)
	andn	%rax, %r10, %r14
	xorq	%r11, %r14
	andn	%r13, %rax, %r11
	xorq	%r10, %r11
	andn	%r9, %r13, %r13
	xorq	%rbx, %r8
	xorq	%rax, %r13
	movq	%r14, -48(%rsp)
	rorx	$19, %r8, %r8
	xorq	%r12, %rdi
	xorq	%rbp, %rsi
	movq	%r11, -24(%rsp)
	movq	-40(%rsp), %r11
	rorx	$3, %rdi, %rdi
	rorx	$46, %rsi, %rsi
	movq	24(%rsp), %r9
	movq	32(%rsp), %r10
	movq	%r13, -8(%rsp)
	xorq	%rcx, %r11
	xorq	%rdx, %r9
	xorq	%rbp, %r10
	rorx	$36, %r11, %rax
	rorx	$44, %r9, %r9
	rorx	$61, %r10, %r10
	andn	%r10, %r9, %r11
	xorq	%rax, %r11
	movq	%r11, -40(%rsp)
	andn	%r8, %r10, %r11
	xorq	%r9, %r11
	movq	%r11, (%rsp)
	andn	%rdi, %r8, %r11
	xorq	%r10, %r11
	andn	%rax, %rdi, %r10
	xorq	%r8, %r10
	movq	-72(%rsp), %r8
	andn	%r9, %rax, %rax
	movq	%r11, 24(%rsp)
	movq	%rax, %r11
	movq	-104(%rsp), %rax
	movq	%r10, 32(%rsp)
	xorq	%rdi, %r11
	xorq	%rcx, %r8
	movq	8(%rsp), %rdi
	rorx	$39, %r8, %r9
	movq	-56(%rsp), %r8
	xorq	%rbx, %rax
	movq	%r11, 40(%rsp)
	xorq	%r12, %rdi
	rorx	$63, %rax, %rax
	rorx	$58, %rdi, %rdi
	xorq	%rdx, %r8
	andn	%r9, %rdi, %r10
	xorq	%rax, %r10
	movq	%r10, %r14
	rorx	$56, %r8, %r8
	andn	%rsi, %r8, %r11
	andn	%r8, %r9, %r10
	xorq	%r9, %r11
	xorq	%rdi, %r10
	andn	%rax, %rsi, %r9
	movq	%r9, %r13
	xorq	%r8, %r13
	andn	%rdi, %rax, %rax
	movq	%rax, %r8
	movq	%r10, -104(%rsp)
	xorq	%rsi, %r8
	movq	-32(%rsp), %rsi
	movq	-120(%rsp), %r10
	movq	%r13, -72(%rsp)
	movq	-16(%rsp), %rdi
	movq	%r8, -56(%rsp)
	xorq	%rdx, %rsi
	xorq	%rbx, %r10
	movq	%r14, 8(%rsp)
	rorx	$37, %rsi, %rax
	movq	-80(%rsp), %rsi
	xorq	%rbp, %rdi
	rorx	$54, %r10, %r10
	rorx	$28, %rdi, %rdi
	andn	%r10, %rdi, %r8
	xorq	%rax, %r8
	xorq	%r12, %rsi
	movq	%r8, -120(%rsp)
	rorx	$49, %rsi, %r9
	movq	56(%rsp), %rsi
	andn	%r9, %r10, %r8
	xorq	%rdi, %r8
	xorq	%rcx, %rsi
	rorx	$8, %rsi, %rsi
	andn	%rsi, %r9, %r13
	xorq	%r10, %r13
	andn	%rax, %rsi, %r10
	andn	%rdi, %rax, %rax
	movq	%rax, %rdi
	movq	-96(%rsp), %rax
	xorq	%r9, %r10
	movq	16(%rsp), %r9
	xorq	%rsi, %rdi
	movq	%r13, -80(%rsp)
	xorq	%r12, %rax
	movq	-64(%rsp), %r12
	movq	%rdi, -32(%rsp)
	xorq	%r9, %rcx
	movq	-112(%rsp), %r9
	rorx	$2, %rax, %rax
	xorq	%rdx, %r12
	movq	48(%rsp), %rdx
	rorx	$9, %rcx, %rcx
	xorq	%rbp, %r9
	rorx	$25, %r12, %r12
	movq	-120(%rsp), %rbp
	andn	%r12, %rcx, %rsi
	rorx	$23, %r9, %r9
	xorq	%rbx, %rdx
	andn	%r9, %r12, %rdi
	xorq	%rcx, %rdi
	movq	%rdi, %r13
	rorx	$62, %rdx, %rdx
	xorq	%rax, %rsi
	andn	%rdx, %r9, %rdi
	andn	%rax, %rdx, %rbx
	xorq	%r12, %rdi
	xorq	%r9, %rbx
	andn	%rcx, %rax, %rax
	movq	-40(%rsp), %r9
	xorq	%rdx, %rax
	movq	%r14, %rdx
	movq	-88(%rsp), %r14
	movq	(%rsp), %rcx
	movq	-104(%rsp), %r12
	movq	%r13, 48(%rsp)
	xorq	%rbp, %rdx
	movq	24(%rsp), %rbp
	xorq	%rsi, %rdx
	movq	%rbx, 56(%rsp)
	xorq	%rcx, %r14
	movq	-80(%rsp), %rcx
	xorq	%r15, %rdx
	xorq	%r12, %r14
	xorq	%r9, %rdx
	movq	32(%rsp), %r9
	movq	-56(%rsp), %r12
	xorq	%r8, %r14
	xorq	%r13, %r14
	movq	-48(%rsp), %r13
	xorq	%rbp, %r13
	movq	-24(%rsp), %rbp
	xorq	%rcx, %r13
	movq	-72(%rsp), %rcx
	xorq	%rdi, %r13
	xorq	%rcx, %r9
	movq	40(%rsp), %rcx
	xorq	%r11, %r13
	xorq	%r10, %r9
	xorq	%r12, %rcx
	movq	-8(%rsp), %r12
	xorq	%rbx, %r9
	movq	-32(%rsp), %rbx
	xorq	%rbp, %r9
	rorx	$63, %r14, %rbp
	xorq	%r12, %rcx
	rorx	$63, %r9, %r12
	xorq	%r14, %r12
	xorq	%rax, %rcx
	xorq	%r12, %r11
	xorq	%rbx, %rcx
	rorx	$63, %r13, %rbx
	xorq	%rdx, %rbx
	rorx	$63, %rdx, %rdx
	xorq	%rcx, %rbp
	rorx	$63, %rcx, %rcx
	xorq	%r13, %rcx
	movq	%r15, %r13
	movq	(%rsp), %r15
	xorq	%r9, %rdx
	xorq	%rbp, %r13
	rorx	$21, %r11, %r11
	xorq	%rcx, %r10
	xorq	%rdx, %rax
	xorq	%rbx, %r15
	rorx	$43, %r10, %r10
	rorx	$50, %rax, %rax
	rorx	$20, %r15, %r9
	andn	%r11, %r9, %r14
	xorq	%r13, %r14
	xorq	%rbx, %r8
	movabsq	$-9223372036854775669, %r15
	rorx	$19, %r8, %r8
	xorq	%r12, %rdi
	xorq	%rbp, %rsi
	xorq	%r14, %r15
	andn	%r10, %r11, %r14
	xorq	%r9, %r14
	rorx	$3, %rdi, %rdi
	movq	%r14, -112(%rsp)
	andn	%rax, %r10, %r14
	xorq	%r11, %r14
	andn	%r13, %rax, %r11
	xorq	%r10, %r11
	andn	%r9, %r13, %r13
	movq	8(%rsp), %r10
	xorq	%rax, %r13
	movq	40(%rsp), %r9
	movq	%r11, -64(%rsp)
	rorx	$46, %rsi, %rsi
	movq	-24(%rsp), %r11
	xorq	%rbp, %r10
	movq	%r13, -16(%rsp)
	xorq	%rdx, %r9
	rorx	$61, %r10, %r10
	movq	%r14, -96(%rsp)
	xorq	%rcx, %r11
	rorx	$44, %r9, %r9
	rorx	$36, %r11, %rax
	andn	%r10, %r9, %r11
	xorq	%rax, %r11
	movq	%r11, -24(%rsp)
	andn	%r8, %r10, %r11
	xorq	%r9, %r11
	movq	%r11, (%rsp)
	andn	%rdi, %r8, %r11
	movq	%r11, %r13
	movq	-72(%rsp), %r11
	xorq	%r10, %r13
	andn	%rax, %rdi, %r10
	andn	%r9, %rax, %rax
	xorq	%r8, %r10
	movq	%rax, %r8
	xorq	%rcx, %r11
	movq	-88(%rsp), %rax
	movq	%r10, 16(%rsp)
	xorq	%rdi, %r8
	movq	24(%rsp), %rdi
	rorx	$39, %r11, %r9
	movq	-32(%rsp), %r11
	xorq	%rbx, %rax
	movq	%r8, 40(%rsp)
	xorq	%r12, %rdi
	xorq	%rdx, %r11
	rorx	$63, %rax, %rax
	movq	%r13, 8(%rsp)
	rorx	$58, %rdi, %rdi
	andn	%r9, %rdi, %r10
	xorq	%rax, %r10
	rorx	$56, %r11, %r8
	movq	%r10, %r14
	andn	%r8, %r9, %r10
	xorq	%rdi, %r10
	andn	%rsi, %r8, %r11
	movq	%r10, -88(%rsp)
	xorq	%r9, %r11
	andn	%rax, %rsi, %r9
	andn	%rdi, %rax, %rax
	xorq	%rsi, %rax
	movq	-8(%rsp), %rsi
	movq	%r9, %r10
	movq	-40(%rsp), %rdi
	movq	%rax, -32(%rsp)
	xorq	%r8, %r10
	xorq	%rdx, %rsi
	movq	%r10, -72(%rsp)
	movq	-104(%rsp), %r10
	xorq	%rbp, %rdi
	rorx	$37, %rsi, %rax
	movq	-80(%rsp), %rsi
	rorx	$28, %rdi, %rdi
	movq	%r14, 24(%rsp)
	xorq	%rbx, %r10
	xorq	%r12, %rsi
	rorx	$54, %r10, %r10
	andn	%r10, %rdi, %r8
	xorq	%rax, %r8
	rorx	$49, %rsi, %r9
	movq	56(%rsp), %rsi
	movq	%r8, -104(%rsp)
	andn	%r9, %r10, %r8
	xorq	%rdi, %r8
	xorq	%rcx, %rsi
	rorx	$8, %rsi, %rsi
	andn	%rsi, %r9, %r13
	xorq	%r10, %r13
	andn	%rax, %rsi, %r10
	andn	%rdi, %rax, %rax
	movq	%rax, %rdi
	movq	-48(%rsp), %rax
	xorq	%r9, %r10
	movq	32(%rsp), %r9
	xorq	%rsi, %rdi
	movq	%r13, -80(%rsp)
	xorq	%r12, %rax
	movq	-56(%rsp), %r12
	movq	%rdi, -40(%rsp)
	xorq	%r9, %rcx
	movq	-120(%rsp), %r9
	rorx	$2, %rax, %rax
	xorq	%rdx, %r12
	movq	48(%rsp), %rdx
	rorx	$9, %rcx, %rcx
	xorq	%rbp, %r9
	rorx	$25, %r12, %r12
	andn	%r12, %rcx, %rsi
	xorq	%rax, %rsi
	rorx	$23, %r9, %r9
	xorq	%rbx, %rdx
	andn	%r9, %r12, %rdi
	xorq	%rcx, %rdi
	movq	%rdi, %r13
	rorx	$62, %rdx, %rdx
	andn	%rdx, %r9, %rdi
	andn	%rax, %rdx, %rbx
	andn	%rcx, %rax, %rax
	movq	(%rsp), %rcx
	xorq	%rdx, %rax
	movq	%r14, %rdx
	movq	-112(%rsp), %r14
	xorq	%r12, %rdi
	movq	-88(%rsp), %r12
	xorq	%r9, %rbx
	movq	-104(%rsp), %rbp
	movq	-24(%rsp), %r9
	movq	%r13, 48(%rsp)
	xorq	%rcx, %r14
	movq	-80(%rsp), %rcx
	movq	%rbx, 56(%rsp)
	xorq	%r12, %r14
	xorq	%rbp, %rdx
	movq	8(%rsp), %rbp
	movq	-32(%rsp), %r12
	xorq	%r8, %r14
	xorq	%rsi, %rdx
	xorq	%r13, %r14
	movq	-96(%rsp), %r13
	xorq	%r15, %rdx
	xorq	%r9, %rdx
	movq	16(%rsp), %r9
	xorq	%rbp, %r13
	movq	-64(%rsp), %rbp
	xorq	%rcx, %r13
	movq	-72(%rsp), %rcx
	xorq	%rdi, %r13
	xorq	%rcx, %r9
	movq	40(%rsp), %rcx
	xorq	%r11, %r13
	xorq	%r10, %r9
	xorq	%r12, %rcx
	movq	-16(%rsp), %r12
	xorq	%rbx, %r9
	movq	-40(%rsp), %rbx
	xorq	%rbp, %r9
	rorx	$63, %r14, %rbp
	xorq	%r12, %rcx
	rorx	$63, %r9, %r12
	xorq	%r14, %r12
	xorq	%rax, %rcx
	xorq	%rbx, %rcx
	rorx	$63, %r13, %rbx
	xorq	%rdx, %rbx
	rorx	$63, %rdx, %rdx
	xorq	%rcx, %rbp
	rorx	$63, %rcx, %rcx
	xorq	%r13, %rcx
	movq	%r15, %r13
	movq	(%rsp), %r15
	xorq	%r9, %rdx
	xorq	%rbp, %r13
	xorq	%r12, %r11
	rorx	$21, %r11, %r11
	xorq	%rcx, %r10
	xorq	%rdx, %rax
	xorq	%rbx, %r8
	xorq	%rbx, %r15
	rorx	$43, %r10, %r10
	rorx	$50, %rax, %rax
	rorx	$19, %r8, %r8
	rorx	$20, %r15, %r9
	andn	%r11, %r9, %r14
	xorq	%r13, %r14
	xorq	%r12, %rdi
	movabsq	$-9223372036854742903, %r15
	rorx	$3, %rdi, %rdi
	xorq	%r14, %r15
	andn	%r10, %r11, %r14
	xorq	%r9, %r14
	movq	%r14, -120(%rsp)
	andn	%rax, %r10, %r14
	xorq	%r11, %r14
	andn	%r13, %rax, %r11
	xorq	%r10, %r11
	andn	%r9, %r13, %r13
	movq	24(%rsp), %r10
	xorq	%rax, %r13
	movq	40(%rsp), %r9
	movq	%r11, -48(%rsp)
	movq	-64(%rsp), %r11
	xorq	%rbp, %r10
	movq	%r14, -56(%rsp)
	xorq	%rdx, %r9
	rorx	$61, %r10, %r10
	movq	%r13, -8(%rsp)
	xorq	%rcx, %r11
	rorx	$44, %r9, %r9
	rorx	$36, %r11, %rax
	andn	%r10, %r9, %r11
	xorq	%rax, %r11
	movq	%r11, -64(%rsp)
	andn	%r8, %r10, %r11
	xorq	%r9, %r11
	movq	%r11, (%rsp)
	andn	%rdi, %r8, %r11
	xorq	%r10, %r11
	andn	%rax, %rdi, %r10
	movq	%r11, 24(%rsp)
	andn	%r9, %rax, %rax
	movq	%rax, %r11
	xorq	%r8, %r10
	movq	-112(%rsp), %rax
	movq	-72(%rsp), %r8
	xorq	%rdi, %r11
	movq	%r10, 32(%rsp)
	movq	8(%rsp), %rdi
	movq	%r11, 40(%rsp)
	xorq	%rbx, %rax
	xorq	%r12, %rdi
	xorq	%rcx, %r8
	xorq	%rbp, %rsi
	rorx	$63, %rax, %rax
	rorx	$39, %r8, %r9
	movq	-40(%rsp), %r8
	rorx	$58, %rdi, %rdi
	andn	%r9, %rdi, %r10
	xorq	%rax, %r10
	rorx	$46, %rsi, %rsi
	xorq	%rdx, %r8
	movq	%r10, %r14
	rorx	$56, %r8, %r8
	andn	%r8, %r9, %r10
	andn	%rsi, %r8, %r11
	xorq	%r9, %r11
	andn	%rax, %rsi, %r9
	movq	%r9, %r13
	andn	%rdi, %rax, %rax
	xorq	%rdi, %r10
	xorq	%r8, %r13
	movq	%rax, %r8
	movq	-24(%rsp), %rdi
	movq	%r10, -112(%rsp)
	xorq	%rsi, %r8
	movq	-16(%rsp), %rsi
	movq	-88(%rsp), %r10
	movq	%r13, -72(%rsp)
	xorq	%rbp, %rdi
	movq	%r8, -40(%rsp)
	xorq	%rdx, %rsi
	xorq	%rbx, %r10
	rorx	$28, %rdi, %rdi
	rorx	$37, %rsi, %rax
	movq	-80(%rsp), %rsi
	rorx	$54, %r10, %r10
	andn	%r10, %rdi, %r8
	xorq	%rax, %r8
	xorq	%r12, %rsi
	movq	%r8, -88(%rsp)
	rorx	$49, %rsi, %r9
	movq	56(%rsp), %rsi
	andn	%r9, %r10, %r8
	xorq	%rdi, %r8
	xorq	%rcx, %rsi
	rorx	$8, %rsi, %rsi
	andn	%rsi, %r9, %r13
	xorq	%r10, %r13
	andn	%rax, %rsi, %r10
	andn	%rdi, %rax, %rax
	movq	%rax, %rdi
	movq	-96(%rsp), %rax
	xorq	%r9, %r10
	movq	16(%rsp), %r9
	xorq	%rsi, %rdi
	movq	%r13, -80(%rsp)
	xorq	%r12, %rax
	movq	-32(%rsp), %r12
	movq	%rdi, -24(%rsp)
	xorq	%r9, %rcx
	movq	-104(%rsp), %r9
	rorx	$2, %rax, %rax
	movq	%r14, 8(%rsp)
	xorq	%rdx, %r12
	movq	48(%rsp), %rdx
	rorx	$9, %rcx, %rcx
	xorq	%rbp, %r9
	rorx	$25, %r12, %r12
	andn	%r12, %rcx, %rsi
	xorq	%rax, %rsi
	rorx	$23, %r9, %r9
	xorq	%rbx, %rdx
	andn	%r9, %r12, %rdi
	xorq	%rcx, %rdi
	movq	%rdi, %r13
	rorx	$62, %rdx, %rdx
	andn	%rdx, %r9, %rdi
	andn	%rax, %rdx, %rbx
	andn	%rcx, %rax, %rax
	movq	(%rsp), %rcx
	xorq	%rdx, %rax
	movq	%r14, %rdx
	movq	-120(%rsp), %r14
	xorq	%r12, %rdi
	movq	-112(%rsp), %r12
	xorq	%r9, %rbx
	movq	-88(%rsp), %rbp
	movq	-64(%rsp), %r9
	movq	%r13, 48(%rsp)
	xorq	%rcx, %r14
	movq	-80(%rsp), %rcx
	movq	%rbx, 56(%rsp)
	xorq	%r12, %r14
	xorq	%rbp, %rdx
	movq	24(%rsp), %rbp
	movq	-40(%rsp), %r12
	xorq	%r8, %r14
	xorq	%rsi, %rdx
	xorq	%r13, %r14
	movq	-56(%rsp), %r13
	xorq	%r15, %rdx
	xorq	%r9, %rdx
	movq	32(%rsp), %r9
	xorq	%rbp, %r13
	movq	-48(%rsp), %rbp
	xorq	%rcx, %r13
	movq	-72(%rsp), %rcx
	xorq	%rdi, %r13
	xorq	%rcx, %r9
	movq	40(%rsp), %rcx
	xorq	%r11, %r13
	xorq	%r10, %r9
	xorq	%r12, %rcx
	movq	-8(%rsp), %r12
	xorq	%rbx, %r9
	movq	-24(%rsp), %rbx
	xorq	%rbp, %r9
	rorx	$63, %r14, %rbp
	xorq	%r12, %rcx
	rorx	$63, %r9, %r12
	xorq	%rax, %rcx
	xorq	%rbx, %rcx
	rorx	$63, %r13, %rbx
	xorq	%rcx, %rbp
	rorx	$63, %rcx, %rcx
	xorq	%r13, %rcx
	movq	%r15, %r13
	movq	(%rsp), %r15
	xorq	%rdx, %rbx
	xorq	%r14, %r12
	xorq	%rbp, %r13
	xorq	%r12, %r11
	xorq	%rcx, %r10
	rorx	$63, %rdx, %rdx
	xorq	%r9, %rdx
	xorq	%rbx, %r15
	rorx	$21, %r11, %r11
	xorq	%rdx, %rax
	xorq	%rbx, %r8
	rorx	$20, %r15, %r9
	andn	%r11, %r9, %r14
	xorq	%r13, %r14
	rorx	$43, %r10, %r10
	rorx	$50, %rax, %rax
	rorx	$19, %r8, %r8
	xorq	%r12, %rdi
	movabsq	$-9223372036854743037, %r15
	xorq	%r14, %r15
	andn	%r10, %r11, %r14
	xorq	%r9, %r14
	rorx	$3, %rdi, %rdi
	movq	%r14, -104(%rsp)
	andn	%rax, %r10, %r14
	xorq	%r11, %r14
	andn	%r13, %rax, %r11
	xorq	%r10, %r11
	andn	%r9, %r13, %r13
	movq	8(%rsp), %r10
	xorq	%rax, %r13
	movq	%r11, -32(%rsp)
	movq	40(%rsp), %r9
	movq	-48(%rsp), %r11
	xorq	%rbp, %r10
	movq	%r13, -16(%rsp)
	xorq	%rdx, %r9
	rorx	$61, %r10, %r10
	movq	%r14, -96(%rsp)
	xorq	%rcx, %r11
	rorx	$44, %r9, %r9
	rorx	$36, %r11, %rax
	andn	%r10, %r9, %r11
	xorq	%rax, %r11
	movq	%r11, -48(%rsp)
	andn	%r8, %r10, %r11
	xorq	%r9, %r11
	movq	%r11, (%rsp)
	andn	%rdi, %r8, %r11
	movq	%r11, %r13
	xorq	%r10, %r13
	andn	%rax, %rdi, %r10
	andn	%r9, %rax, %rax
	xorq	%r8, %r10
	movq	%rax, %r8
	movq	%r13, 8(%rsp)
	xorq	%rbp, %rsi
	xorq	%rdi, %r8
	movq	%r10, 16(%rsp)
	rorx	$46, %rsi, %rsi
	movq	%r8, 40(%rsp)
	movq	-72(%rsp), %r11
	movq	-120(%rsp), %rax
	movq	24(%rsp), %rdi
	xorq	%rcx, %r11
	rorx	$39, %r11, %r9
	movq	-24(%rsp), %r11
	xorq	%rbx, %rax
	xorq	%r12, %rdi
	rorx	$58, %rdi, %rdi
	rorx	$63, %rax, %rax
	andn	%r9, %rdi, %r10
	xorq	%rax, %r10
	xorq	%rdx, %r11
	movq	%r10, %r14
	rorx	$56, %r11, %r8
	andn	%r8, %r9, %r10
	andn	%rsi, %r8, %r11
	xorq	%r9, %r11
	andn	%rax, %rsi, %r9
	andn	%rdi, %rax, %rax
	xorq	%rsi, %rax
	movq	-8(%rsp), %rsi
	movq	%rax, -24(%rsp)
	xorq	%rdi, %r10
	xorq	%r8, %r9
	movq	-64(%rsp), %rdi
	xorq	%rdx, %rsi
	movq	%r10, -120(%rsp)
	movq	-112(%rsp), %r10
	rorx	$37, %rsi, %rax
	movq	-80(%rsp), %rsi
	movq	%r9, -72(%rsp)
	xorq	%rbp, %rdi
	xorq	%rbx, %r10
	rorx	$28, %rdi, %rdi
	movq	%r14, 24(%rsp)
	xorq	%r12, %rsi
	rorx	$54, %r10, %r10
	andn	%r10, %rdi, %r8
	xorq	%rax, %r8
	rorx	$49, %rsi, %r9
	movq	56(%rsp), %rsi
	movq	%r8, -112(%rsp)
	andn	%r9, %r10, %r8
	xorq	%rdi, %r8
	xorq	%rcx, %rsi
	rorx	$8, %rsi, %rsi
	andn	%rsi, %r9, %r13
	xorq	%r10, %r13
	andn	%rax, %rsi, %r10
	xorq	%r9, %r10
	andn	%rdi, %rax, %rax
	movq	%rax, %rdi
	movq	-56(%rsp), %rax
	movq	32(%rsp), %r9
	xorq	%rsi, %rdi
	movq	%r13, -80(%rsp)
	xorq	%r12, %rax
	movq	-40(%rsp), %r12
	movq	%rdi, -64(%rsp)
	xorq	%r9, %rcx
	movq	-88(%rsp), %r9
	rorx	$2, %rax, %rax
	xorq	%rdx, %r12
	movq	48(%rsp), %rdx
	rorx	$9, %rcx, %rcx
	xorq	%rbp, %r9
	rorx	$25, %r12, %r12
	andn	%r12, %rcx, %rsi
	xorq	%rax, %rsi
	rorx	$23, %r9, %r9
	xorq	%rbx, %rdx
	andn	%r9, %r12, %rdi
	xorq	%rcx, %rdi
	movq	%rdi, %r13
	rorx	$62, %rdx, %rdx
	andn	%rdx, %r9, %rdi
	andn	%rax, %rdx, %rbx
	andn	%rcx, %rax, %rax
	movq	(%rsp), %rcx
	xorq	%rdx, %rax
	movq	%r14, %rdx
	movq	-104(%rsp), %r14
	xorq	%r12, %rdi
	movq	-120(%rsp), %r12
	xorq	%r9, %rbx
	movq	-112(%rsp), %rbp
	movq	-48(%rsp), %r9
	movq	%r13, 48(%rsp)
	xorq	%rcx, %r14
	movq	-80(%rsp), %rcx
	xorq	%r12, %r14
	xorq	%rbp, %rdx
	movq	8(%rsp), %rbp
	xorq	%r8, %r14
	xorq	%rsi, %rdx
	xorq	%r13, %r14
	movq	-96(%rsp), %r13
	xorq	%r15, %rdx
	xorq	%r9, %rdx
	movq	16(%rsp), %r9
	xorq	%rbp, %r13
	xorq	%rcx, %r13
	movq	-72(%rsp), %rcx
	movq	%rbx, 56(%rsp)
	movq	-32(%rsp), %rbp
	movq	-24(%rsp), %r12
	xorq	%rdi, %r13
	xorq	%rcx, %r9
	movq	40(%rsp), %rcx
	xorq	%r11, %r13
	xorq	%r10, %r9
	xorq	%rbx, %r9
	movq	-64(%rsp), %rbx
	xorq	%rbp, %r9
	xorq	%r12, %rcx
	movq	-16(%rsp), %r12
	rorx	$63, %r14, %rbp
	xorq	%r12, %rcx
	rorx	$63, %r9, %r12
	xorq	%r14, %r12
	xorq	%rax, %rcx
	xorq	%r12, %r11
	xorq	%r12, %rdi
	xorq	%rbx, %rcx
	rorx	$63, %r13, %rbx
	xorq	%rdx, %rbx
	rorx	$21, %r11, %r11
	xorq	%rcx, %rbp
	rorx	$63, %rcx, %rcx
	xorq	%r13, %rcx
	movq	%r15, %r13
	movq	(%rsp), %r15
	xorq	%rbp, %r13
	xorq	%rcx, %r10
	rorx	$63, %rdx, %rdx
	xorq	%r9, %rdx
	rorx	$43, %r10, %r10
	xorq	%rbx, %r8
	rorx	$3, %rdi, %rdi
	xorq	%rbx, %r15
	xorq	%rdx, %rax
	rorx	$19, %r8, %r8
	rorx	$20, %r15, %r9
	andn	%r11, %r9, %r14
	xorq	%r13, %r14
	rorx	$50, %rax, %rax
	movabsq	$-9223372036854743038, %r15
	xorq	%r14, %r15
	andn	%r10, %r11, %r14
	xorq	%r9, %r14
	movq	%r14, -88(%rsp)
	andn	%rax, %r10, %r14
	xorq	%r11, %r14
	andn	%r13, %rax, %r11
	andn	%r9, %r13, %r13
	xorq	%r10, %r11
	movq	%r13, %r10
	movq	40(%rsp), %r9
	xorq	%rax, %r10
	movq	%r11, -40(%rsp)
	movq	-32(%rsp), %r11
	movq	%r10, -8(%rsp)
	movq	24(%rsp), %r10
	xorq	%rdx, %r9
	xorq	%rcx, %r11
	rorx	$44, %r9, %r9
	movq	%r14, -56(%rsp)
	xorq	%rbp, %r10
	rorx	$36, %r11, %rax
	rorx	$61, %r10, %r10
	andn	%r10, %r9, %r11
	xorq	%rax, %r11
	xorq	%rbp, %rsi
	movq	%r11, -32(%rsp)
	andn	%r8, %r10, %r11
	xorq	%r9, %r11
	rorx	$46, %rsi, %rsi
	movq	%r11, (%rsp)
	andn	%rdi, %r8, %r11
	xorq	%r10, %r11
	andn	%rax, %rdi, %r10
	xorq	%r8, %r10
	movq	-72(%rsp), %r8
	andn	%r9, %rax, %rax
	movq	%r11, 24(%rsp)
	movq	%rax, %r11
	movq	-104(%rsp), %rax
	movq	%r10, 32(%rsp)
	xorq	%rdi, %r11
	xorq	%rcx, %r8
	movq	8(%rsp), %rdi
	rorx	$39, %r8, %r9
	movq	-64(%rsp), %r8
	xorq	%rbx, %rax
	movq	%r11, 40(%rsp)
	xorq	%r12, %rdi
	rorx	$63, %rax, %rax
	rorx	$58, %rdi, %rdi
	xorq	%rdx, %r8
	andn	%r9, %rdi, %r10
	xorq	%rax, %r10
	movq	%r10, %r14
	rorx	$56, %r8, %r8
	andn	%r8, %r9, %r10
	andn	%rsi, %r8, %r11
	xorq	%r9, %r11
	andn	%rax, %rsi, %r9
	andn	%rdi, %rax, %rax
	xorq	%rsi, %rax
	movq	-16(%rsp), %rsi
	xorq	%rdi, %r10
	movq	%r9, %r13
	movq	-48(%rsp), %rdi
	xorq	%r8, %r13
	movq	%r10, -104(%rsp)
	movq	-80(%rsp), %r8
	movq	-120(%rsp), %r10
	xorq	%rdx, %rsi
	movq	%rax, -64(%rsp)
	xorq	%rbp, %rdi
	rorx	$37, %rsi, %rax
	movq	56(%rsp), %rsi
	xorq	%r12, %r8
	rorx	$28, %rdi, %rdi
	xorq	%rbx, %r10
	rorx	$49, %r8, %r9
	movq	%r13, -72(%rsp)
	rorx	$54, %r10, %r10
	xorq	%rcx, %rsi
	andn	%r10, %rdi, %r8
	xorq	%rax, %r8
	rorx	$8, %rsi, %rsi
	movq	%r8, -120(%rsp)
	andn	%r9, %r10, %r8
	xorq	%rdi, %r8
	andn	%rsi, %r9, %r13
	xorq	%r10, %r13
	andn	%rax, %rsi, %r10
	andn	%rdi, %rax, %rax
	movq	%rax, %rdi
	movq	%r13, -80(%rsp)
	xorq	%r9, %r10
	xorq	%rsi, %rdi
	movq	%rdi, -48(%rsp)
	movq	-96(%rsp), %rax
	movq	16(%rsp), %rsi
	movq	-112(%rsp), %r9
	movq	%r14, 8(%rsp)
	xorq	%r12, %rax
	movq	-24(%rsp), %r12
	xorq	%rsi, %rcx
	xorq	%rbp, %r9
	rorx	$2, %rax, %rax
	movq	-120(%rsp), %rbp
	xorq	%rdx, %r12
	movq	48(%rsp), %rdx
	rorx	$9, %rcx, %rcx
	rorx	$23, %r9, %r9
	rorx	$25, %r12, %r12
	andn	%r9, %r12, %rdi
	xorq	%rcx, %rdi
	andn	%r12, %rcx, %rsi
	xorq	%rbx, %rdx
	xorq	%rax, %rsi
	movq	%rdi, %r13
	rorx	$62, %rdx, %rdx
	andn	%rdx, %r9, %rdi
	andn	%rax, %rdx, %rbx
	andn	%rcx, %rax, %rax
	xorq	%r9, %rbx
	xorq	%rdx, %rax
	movq	(%rsp), %r9
	movq	%r14, %rdx
	movq	-88(%rsp), %r14
	xorq	%r12, %rdi
	movq	-104(%rsp), %r12
	xorq	%rbp, %rdx
	movq	-32(%rsp), %rcx
	movq	24(%rsp), %rbp
	movq	%r13, 48(%rsp)
	xorq	%rsi, %rdx
	xorq	%r9, %r14
	xorq	%r15, %rdx
	movq	32(%rsp), %r9
	movq	%rbx, 56(%rsp)
	xorq	%r12, %r14
	movq	-80(%rsp), %r12
	xorq	%rcx, %rdx
	movq	-72(%rsp), %rcx
	xorq	%r8, %r14
	xorq	%r13, %r14
	movq	-56(%rsp), %r13
	xorq	%rbp, %r13
	movq	-40(%rsp), %rbp
	xorq	%r12, %r13
	movq	-64(%rsp), %r12
	xorq	%rdi, %r13
	xorq	%rcx, %r9
	movq	40(%rsp), %rcx
	xorq	%r10, %r9
	xorq	%r11, %r13
	xorq	%r12, %rcx
	movq	-8(%rsp), %r12
	xorq	%rbx, %r9
	movq	-48(%rsp), %rbx
	xorq	%rbp, %r9
	rorx	$63, %r14, %rbp
	xorq	%r12, %rcx
	rorx	$63, %r9, %r12
	xorq	%r14, %r12
	xorq	%rax, %rcx
	xorq	%r12, %r11
	xorq	%rbx, %rcx
	rorx	$63, %r13, %rbx
	xorq	%rdx, %rbx
	rorx	$63, %rdx, %rdx
	xorq	%r9, %rdx
	movq	(%rsp), %r9
	xorq	%rcx, %rbp
	rorx	$21, %r11, %r11
	xorq	%rbp, %r15
	rorx	$63, %rcx, %rcx
	xorq	%r13, %rcx
	xorq	%rdx, %rax
	xorq	%rbx, %r9
	movq	%r15, %r13
	xorq	%rcx, %r10
	rorx	$50, %rax, %rax
	rorx	$20, %r9, %r9
	andn	%r11, %r9, %r14
	xorq	%r15, %r14
	rorx	$43, %r10, %r10
	movabsq	$-9223372036854775680, %r15
	xorq	%r15, %r14
	movq	%r14, -112(%rsp)
	andn	%r10, %r11, %r14
	movq	%r14, %r15
	andn	%rax, %r10, %r14
	xorq	%r11, %r14
	andn	%r13, %rax, %r11
	andn	%r9, %r13, %r13
	xorq	%r10, %r11
	movq	%r13, %r10
	movq	%r11, -24(%rsp)
	movq	40(%rsp), %r11
	xorq	%r9, %r15
	xorq	%rax, %r10
	movq	%r14, -96(%rsp)
	movq	%r10, -16(%rsp)
	movq	-40(%rsp), %r10
	xorq	%rcx, %r10
	xorq	%rdx, %r11
	xorq	%rbx, %r8
	xorq	%r12, %rdi
	rorx	$36, %r10, %rax
	movq	8(%rsp), %r10
	rorx	$44, %r11, %r9
	rorx	$19, %r8, %r8
	rorx	$3, %rdi, %rdi
	xorq	%rbp, %rsi
	xorq	%rbp, %r10
	rorx	$46, %rsi, %rsi
	rorx	$61, %r10, %r10
	andn	%r10, %r9, %r11
	movq	%r11, %r13
	andn	%r8, %r10, %r11
	xorq	%rax, %r13
	movq	%r13, -40(%rsp)
	movq	%r11, %r13
	andn	%rdi, %r8, %r11
	xorq	%r10, %r11
	xorq	%r9, %r13
	andn	%rax, %rdi, %r10
	andn	%r9, %rax, %rax
	xorq	%r8, %r10
	movq	%r13, (%rsp)
	movq	24(%rsp), %r14
	movq	%rax, %r8
	xorq	%rdi, %r8
	movq	-88(%rsp), %rax
	movq	%r11, 8(%rsp)
	xorq	%r12, %r14
	movq	%r8, 40(%rsp)
	movq	-48(%rsp), %r8
	rorx	$58, %r14, %rdi
	movq	-72(%rsp), %r14
	movq	-104(%rsp), %r11
	movq	%r10, 16(%rsp)
	xorq	%rdx, %r8
	xorq	%rbx, %rax
	xorq	%rcx, %r14
	rorx	$56, %r8, %r8
	rorx	$63, %rax, %rax
	xorq	%rbx, %r11
	rorx	$39, %r14, %r9
	andn	%r9, %rdi, %r10
	movq	%r10, %r14
	andn	%r8, %r9, %r10
	xorq	%rdi, %r10
	xorq	%rax, %r14
	movq	%r10, -88(%rsp)
	andn	%rsi, %r8, %r10
	xorq	%r9, %r10
	andn	%rax, %rsi, %r9
	andn	%rdi, %rax, %rax
	xorq	%r8, %r9
	movq	%rax, %r8
	movq	-32(%rsp), %rdi
	xorq	%rsi, %r8
	movq	-8(%rsp), %rsi
	movq	%r9, -72(%rsp)
	rorx	$54, %r11, %r9
	movq	56(%rsp), %rax
	movq	-80(%rsp), %r11
	xorq	%rbp, %rdi
	movq	%r8, -48(%rsp)
	xorq	%rdx, %rsi
	rorx	$28, %rdi, %rdi
	movq	%r14, 24(%rsp)
	xorq	%r12, %r11
	rorx	$37, %rsi, %rsi
	andn	%r9, %rdi, %r8
	xorq	%rcx, %rax
	xorq	%rsi, %r8
	rorx	$49, %r11, %r11
	rorx	$8, %rax, %rax
	andn	%rax, %r11, %r13
	movq	%r8, -104(%rsp)
	xorq	%r9, %r13
	andn	%r11, %r9, %r8
	andn	%rsi, %rax, %r9
	andn	%rdi, %rsi, %rsi
	xorq	%rax, %rsi
	xorq	%r11, %r9
	movq	32(%rsp), %rax
	movq	-64(%rsp), %r11
	xorq	%rdi, %r8
	movq	-56(%rsp), %rdi
	movq	%r13, -80(%rsp)
	xorq	%rcx, %rax
	movq	-120(%rsp), %rcx
	movq	-40(%rsp), %r13
	xorq	%rdx, %r11
	movq	48(%rsp), %rdx
	xorq	%r12, %rdi
	rorx	$9, %rax, %rax
	xorq	%rbp, %rcx
	rorx	$25, %r11, %r11
	rorx	$2, %rdi, %rdi
	andn	%r11, %rax, %rbp
	rorx	$23, %rcx, %rcx
	xorq	%rbx, %rdx
	andn	%rcx, %r11, %rbx
	movq	%rbx, %r12
	xorq	%rax, %r12
	xorq	%rdi, %rbp
	rorx	$62, %rdx, %rdx
	movq	%r15, 48(%rsp)
	movq	%r12, -120(%rsp)
	andn	%rdx, %rcx, %r12
	xorq	%r11, %r12
	andn	%rdi, %rdx, %r11
	andn	%rax, %rdi, %rdi
	movq	-104(%rsp), %rax
	xorq	%rdx, %rdi
	movq	%r14, %rdx
	movq	%r11, %rbx
	xorq	%rax, %rdx
	movq	-112(%rsp), %rax
	xorq	%rcx, %rbx
	movq	(%rsp), %rcx
	xorq	%rbp, %rdx
	movq	%rbx, -64(%rsp)
	movq	-88(%rsp), %rbx
	xorq	%rax, %rdx
	movq	%r15, %rax
	xorq	%rcx, %rax
	xorq	%r13, %rdx
	movq	%rax, %r15
	movq	-120(%rsp), %rax
	movq	-96(%rsp), %r11
	xorq	%rbx, %r15
	movq	-80(%rsp), %rcx
	movq	-64(%rsp), %rbx
	xorq	%r8, %r15
	xorq	%rax, %r15
	movq	8(%rsp), %rax
	xorq	%rax, %r11
	movq	%r11, %r14
	movq	-72(%rsp), %r11
	xorq	%rcx, %r14
	movq	16(%rsp), %rcx
	xorq	%r12, %r14
	xorq	%r11, %rcx
	movq	-48(%rsp), %r11
	xorq	%r10, %r14
	movq	%rcx, %r13
	movq	-24(%rsp), %rcx
	xorq	%r9, %r13
	xorq	%rbx, %r13
	rorx	$63, %r15, %rbx
	xorq	%rcx, %r13
	movq	40(%rsp), %rcx
	rorx	$63, %r13, %rax
	xorq	%r15, %rax
	xorq	%r11, %rcx
	movq	-16(%rsp), %r11
	xorq	%rax, %r10
	rorx	$21, %r10, %r10
	xorq	%r11, %rcx
	rorx	$63, %r14, %r11
	xorq	%rdx, %r11
	rorx	$63, %rdx, %rdx
	xorq	%rdi, %rcx
	xorq	%r13, %rdx
	movq	(%rsp), %r13
	xorq	%rsi, %rcx
	xorq	%rdx, %rdi
	xorq	%rcx, %rbx
	rorx	$63, %rcx, %rcx
	xorq	%r14, %rcx
	movq	-112(%rsp), %r14
	xorq	%r11, %r13
	xorq	%rcx, %r9
	rorx	$50, %rdi, %rdi
	xorq	%rbx, %r14
	rorx	$20, %r13, %r13
	andn	%r10, %r13, %r15
	rorx	$43, %r9, %r9
	xorq	%r14, %r15
	xorq	$32778, %r15
	movq	%r15, -112(%rsp)
	andn	%r9, %r10, %r15
	xorq	%r13, %r15
	movq	%r15, -56(%rsp)
	andn	%rdi, %r9, %r15
	xorq	%r10, %r15
	andn	%r14, %rdi, %r10
	xorq	%r9, %r10
	andn	%r13, %r14, %r14
	xorq	%rdi, %r14
	xorq	%r11, %r8
	movq	-24(%rsp), %rdi
	movq	40(%rsp), %r9
	xorq	%rax, %r12
	xorq	%rdx, %rsi
	movq	%r10, -8(%rsp)
	movq	24(%rsp), %r10
	rorx	$19, %r8, %r8
	rorx	$3, %r12, %r12
	xorq	%rcx, %rdi
	xorq	%rdx, %r9
	movq	%r14, (%rsp)
	xorq	%rbx, %rbp
	xorq	%rbx, %r10
	rorx	$44, %r9, %r9
	rorx	$36, %rdi, %rdi
	movq	%r15, -32(%rsp)
	rorx	$61, %r10, %r10
	andn	%r10, %r9, %r13
	xorq	%rdi, %r13
	rorx	$56, %rsi, %rsi
	movq	%r13, -24(%rsp)
	andn	%r8, %r10, %r13
	movq	%r13, %r14
	andn	%r12, %r8, %r13
	xorq	%r9, %r14
	rorx	$46, %rbp, %rbp
	movq	%r14, %r15
	movq	%r13, %r14
	xorq	%r10, %r14
	andn	%rdi, %r12, %r10
	andn	%r9, %rdi, %rdi
	xorq	%r12, %rdi
	movq	-72(%rsp), %r9
	xorq	%r8, %r10
	movq	%rdi, 40(%rsp)
	movq	8(%rsp), %r8
	movq	48(%rsp), %rdi
	movq	%r10, 32(%rsp)
	xorq	%rcx, %r9
	movq	%r14, 24(%rsp)
	xorq	%r11, %rdi
	xorq	%rax, %r8
	rorx	$39, %r9, %r9
	rorx	$58, %r8, %r8
	rorx	$63, %rdi, %rdi
	andn	%r9, %r8, %r10
	xorq	%rdi, %r10
	movq	%r10, %r14
	andn	%rsi, %r9, %r10
	xorq	%r8, %r10
	movq	%r10, -72(%rsp)
	andn	%rbp, %rsi, %r10
	xorq	%r9, %r10
	andn	%rdi, %rbp, %r9
	xorq	%rsi, %r9
	andn	%r8, %rdi, %rdi
	movq	%rdi, %r8
	movq	-16(%rsp), %rsi
	xorq	%rbp, %r8
	movq	%r9, 8(%rsp)
	movq	-40(%rsp), %rbp
	movq	%r8, 48(%rsp)
	movq	-88(%rsp), %r9
	xorq	%rdx, %rsi
	movq	-80(%rsp), %r12
	movq	-64(%rsp), %rdi
	xorq	%rbx, %rbp
	rorx	$37, %rsi, %rsi
	xorq	%r11, %r9
	rorx	$28, %rbp, %rbp
	movq	%r14, -40(%rsp)
	rorx	$54, %r9, %r9
	xorq	%rax, %r12
	andn	%r9, %rbp, %r8
	xorq	%rcx, %rdi
	xorq	%rsi, %r8
	rorx	$49, %r12, %r12
	rorx	$8, %rdi, %rdi
	andn	%rdi, %r12, %r13
	movq	%r8, -88(%rsp)
	xorq	%r9, %r13
	andn	%r12, %r9, %r8
	andn	%rsi, %rdi, %r9
	andn	%rbp, %rsi, %rsi
	xorq	%rdi, %rsi
	xorq	%rbp, %r8
	movq	-48(%rsp), %rbp
	movq	%rsi, -64(%rsp)
	movq	-96(%rsp), %rsi
	xorq	%r12, %r9
	xorq	%rdx, %rbp
	movq	-120(%rsp), %rdx
	movq	%r13, -80(%rsp)
	xorq	%rsi, %rax
	movq	16(%rsp), %rsi
	rorx	$25, %rbp, %rbp
	movq	-24(%rsp), %r13
	xorq	%r11, %rdx
	rorx	$2, %rax, %rax
	xorq	%rsi, %rcx
	movq	-104(%rsp), %rsi
	rorx	$62, %rdx, %rdx
	andn	%rax, %rdx, %r11
	rorx	$9, %rcx, %rcx
	xorq	%rsi, %rbx
	andn	%rbp, %rcx, %rsi
	xorq	%rax, %rsi
	andn	%rcx, %rax, %rax
	rorx	$23, %rbx, %rbx
	xorq	%rbx, %r11
	andn	%rbx, %rbp, %rdi
	xorq	%rcx, %rdi
	movq	%r11, -120(%rsp)
	movq	%rdi, %r12
	movq	-88(%rsp), %r11
	xorq	%rdx, %rax
	andn	%rdx, %rbx, %rdi
	movq	%r14, %rdx
	movq	-56(%rsp), %r14
	movq	-72(%rsp), %rcx
	xorq	%rbp, %rdi
	xorq	%r11, %rdx
	movq	24(%rsp), %rbp
	movq	%r12, 56(%rsp)
	xorq	%r15, %r14
	movq	-112(%rsp), %r11
	xorq	%rsi, %rdx
	xorq	%rcx, %r14
	movq	-32(%rsp), %rcx
	xorq	%r8, %r14
	xorq	%r11, %rdx
	xorq	%r12, %r14
	xorq	%rbp, %rcx
	movq	32(%rsp), %r12
	movq	8(%rsp), %rbp
	movq	%rcx, %rbx
	movq	-120(%rsp), %rcx
	xorq	%r13, %rdx
	movq	-80(%rsp), %r13
	xorq	%rbp, %r12
	movq	-8(%rsp), %rbp
	movq	%r12, %r11
	movq	48(%rsp), %r12
	xorq	%r13, %rbx
	xorq	%r9, %r11
	xorq	%rdi, %rbx
	xorq	%rcx, %r11
	movq	40(%rsp), %rcx
	xorq	%r10, %rbx
	xorq	%rbp, %r11
	movq	-64(%rsp), %rbp
	xorq	%r12, %rcx
	movq	(%rsp), %r12
	rorx	$63, %r11, %r13
	xorq	%r14, %r13
	xorq	%r13, %r10
	xorq	%r12, %rcx
	rorx	$63, %r14, %r12
	rorx	$21, %r10, %r10
	xorq	%rax, %rcx
	xorq	%rbp, %rcx
	rorx	$63, %rbx, %rbp
	xorq	%rdx, %rbp
	rorx	$63, %rdx, %rdx
	xorq	%r11, %rdx
	movq	-112(%rsp), %r11
	xorq	%rcx, %r12
	xorq	%rbp, %r15
	rorx	$63, %rcx, %rcx
	xorq	%rbx, %rcx
	rorx	$20, %r15, %rbx
	andn	%r10, %rbx, %r14
	xorq	%r12, %r11
	xorq	%rcx, %r9
	xorq	%rdx, %rax
	movabsq	$-9223372034707292150, %r15
	xorq	%r11, %r14
	rorx	$43, %r9, %r9
	rorx	$50, %rax, %rax
	xorq	%r14, %r15
	andn	%r9, %r10, %r14
	xorq	%rbx, %r14
	xorq	%rbp, %r8
	movq	%r14, -112(%rsp)
	andn	%rax, %r9, %r14
	xorq	%r10, %r14
	andn	%r11, %rax, %r10
	andn	%rbx, %r11, %r11
	xorq	%r9, %r10
	xorq	%rax, %r11
	xorq	%r13, %rdi
	movq	%r14, -104(%rsp)
	rorx	$19, %r8, %r8
	movq	40(%rsp), %r9
	rorx	$3, %rdi, %rdi
	movq	%r10, -96(%rsp)
	movq	-40(%rsp), %r10
	xorq	%r12, %rsi
	movq	%r11, -48(%rsp)
	movq	-8(%rsp), %r11
	xorq	%rdx, %r9
	rorx	$46, %rsi, %rsi
	xorq	%r12, %r10
	rorx	$44, %r9, %r9
	xorq	%rcx, %r11
	rorx	$61, %r10, %r10
	rorx	$36, %r11, %rax
	andn	%r10, %r9, %r11
	xorq	%rax, %r11
	movq	%r11, -40(%rsp)
	andn	%r8, %r10, %r11
	xorq	%r9, %r11
	movq	%r11, -16(%rsp)
	andn	%rdi, %r8, %r11
	movq	%r11, %rbx
	xorq	%r10, %rbx
	andn	%rax, %rdi, %r10
	andn	%r9, %rax, %rax
	xorq	%r8, %r10
	movq	%rax, %r8
	movq	8(%rsp), %r9
	movq	-56(%rsp), %rax
	movq	%r10, 16(%rsp)
	xorq	%rdi, %r8
	movq	24(%rsp), %rdi
	movq	%rbx, -8(%rsp)
	movq	%r8, 40(%rsp)
	movq	-64(%rsp), %r8
	xorq	%rbp, %rax
	xorq	%rcx, %r9
	xorq	%r13, %rdi
	rorx	$39, %r9, %r9
	rorx	$63, %rax, %rax
	rorx	$58, %rdi, %rdi
	xorq	%rdx, %r8
	andn	%r9, %rdi, %r10
	xorq	%rax, %r10
	movq	%r10, %r14
	rorx	$56, %r8, %r8
	andn	%r8, %r9, %r10
	xorq	%rdi, %r10
	andn	%rsi, %r8, %r11
	xorq	%r9, %r11
	andn	%rax, %rsi, %r9
	andn	%rdi, %rax, %rax
	xorq	%rsi, %rax
	movq	(%rsp), %rsi
	xorq	%r8, %r9
	movq	%r10, -64(%rsp)
	movq	-24(%rsp), %rdi
	movq	-72(%rsp), %r10
	movq	%r9, -56(%rsp)
	xorq	%rdx, %rsi
	movq	-80(%rsp), %r9
	movq	%rax, 8(%rsp)
	rorx	$37, %rsi, %rax
	movq	-120(%rsp), %rsi
	xorq	%r12, %rdi
	xorq	%rbp, %r10
	rorx	$28, %rdi, %rdi
	rorx	$54, %r10, %r10
	xorq	%r13, %r9
	andn	%r10, %rdi, %r8
	xorq	%rcx, %rsi
	xorq	%rax, %r8
	rorx	$49, %r9, %r9
	movq	%r14, (%rsp)
	movq	%r8, -120(%rsp)
	rorx	$8, %rsi, %rsi
	andn	%r9, %r10, %r8
	xorq	%rdi, %r8
	andn	%rsi, %r9, %rbx
	xorq	%r10, %rbx
	andn	%rax, %rsi, %r10
	andn	%rdi, %rax, %rax
	movq	%rax, %rdi
	xorq	%r9, %r10
	movq	-88(%rsp), %r9
	movq	-32(%rsp), %rax
	xorq	%rsi, %rdi
	movq	32(%rsp), %rsi
	movq	%rbx, -80(%rsp)
	xorq	%r12, %r9
	movq	%rdi, -72(%rsp)
	xorq	%r13, %rax
	xorq	%rsi, %rcx
	movq	48(%rsp), %rsi
	rorx	$23, %r9, %r9
	rorx	$2, %rax, %rax
	rorx	$9, %rcx, %rcx
	xorq	%rdx, %rsi
	movq	56(%rsp), %rdx
	rorx	$25, %rsi, %rbx
	andn	%r9, %rbx, %rdi
	xorq	%rcx, %rdi
	andn	%rbx, %rcx, %rsi
	xorq	%rbp, %rdx
	xorq	%rax, %rsi
	movq	%rdi, %rbp
	rorx	$62, %rdx, %rdx
	andn	%rdx, %r9, %rdi
	xorq	%rbx, %rdi
	andn	%rax, %rdx, %rbx
	movq	%rbx, %r13
	andn	%rcx, %rax, %rax
	xorq	%rdx, %rax
	movq	%r14, %rdx
	xorq	%r9, %r13
	movq	%r13, %rbx
	movq	-120(%rsp), %r13
	movq	-40(%rsp), %r9
	movq	%rbp, 48(%rsp)
	movq	-16(%rsp), %rcx
	movq	-112(%rsp), %r14
	movq	%rbx, 56(%rsp)
	xorq	%r13, %rdx
	movq	-64(%rsp), %r12
	movq	-104(%rsp), %r13
	xorq	%rsi, %rdx
	xorq	%rcx, %r14
	movq	-56(%rsp), %rcx
	xorq	%r15, %rdx
	xorq	%r12, %r14
	movq	8(%rsp), %r12
	xorq	%r9, %rdx
	movq	16(%rsp), %r9
	xorq	%r8, %r14
	xorq	%rbp, %r14
	movq	-8(%rsp), %rbp
	xorq	%rcx, %r9
	movq	40(%rsp), %rcx
	xorq	%rbp, %r13
	movq	-80(%rsp), %rbp
	xorq	%r10, %r9
	xorq	%r12, %rcx
	movq	-48(%rsp), %r12
	xorq	%rbx, %r9
	movq	-72(%rsp), %rbx
	xorq	%rbp, %r13
	movq	-96(%rsp), %rbp
	xorq	%r12, %rcx
	xorq	%rdi, %r13
	xorq	%rax, %rcx
	xorq	%r11, %r13
	xorq	%rbp, %r9
	rorx	$63, %r14, %rbp
	xorq	%rbx, %rcx
	rorx	$63, %r13, %rbx
	rorx	$63, %r9, %r12
	xorq	%rdx, %rbx
	xorq	%rcx, %rbp
	rorx	$63, %rcx, %rcx
	xorq	%r13, %rcx
	movq	%r15, %r13
	movq	-16(%rsp), %r15
	xorq	%r14, %r12
	xorq	%rbp, %r13
	rorx	$63, %rdx, %rdx
	xorq	%r9, %rdx
	xorq	%rbx, %r15
	xorq	%r12, %r11
	xorq	%rcx, %r10
	xorq	%rdx, %rax
	rorx	$20, %r15, %r9
	rorx	$21, %r11, %r11
	andn	%r11, %r9, %r14
	xorq	%r13, %r14
	rorx	$43, %r10, %r10
	rorx	$50, %rax, %rax
	xorq	%rbx, %r8
	xorq	%r12, %rdi
	movabsq	$-9223372034707259263, %r15
	rorx	$19, %r8, %r8
	rorx	$3, %rdi, %rdi
	xorq	%r14, %r15
	andn	%r10, %r11, %r14
	xorq	%r9, %r14
	movq	%r14, -88(%rsp)
	andn	%rax, %r10, %r14
	xorq	%r11, %r14
	andn	%r13, %rax, %r11
	xorq	%r10, %r11
	andn	%r9, %r13, %r13
	movq	(%rsp), %r10
	xorq	%rax, %r13
	movq	40(%rsp), %r9
	movq	%r11, -24(%rsp)
	movq	-96(%rsp), %r11
	xorq	%rbp, %r10
	movq	%r14, -32(%rsp)
	xorq	%rdx, %r9
	rorx	$61, %r10, %r10
	movq	%r13, -16(%rsp)
	xorq	%rcx, %r11
	rorx	$44, %r9, %r9
	rorx	$36, %r11, %rax
	andn	%r10, %r9, %r11
	xorq	%rax, %r11
	movq	%r11, -96(%rsp)
	andn	%r8, %r10, %r11
	xorq	%r9, %r11
	movq	%r11, (%rsp)
	andn	%rdi, %r8, %r11
	xorq	%r10, %r11
	andn	%rax, %rdi, %r10
	xorq	%r8, %r10
	movq	-56(%rsp), %r8
	andn	%r9, %rax, %rax
	movq	%r11, 24(%rsp)
	movq	%rax, %r11
	movq	-112(%rsp), %rax
	movq	%r10, 32(%rsp)
	xorq	%rdi, %r11
	xorq	%rcx, %r8
	movq	-8(%rsp), %rdi
	rorx	$39, %r8, %r9
	movq	%r11, 40(%rsp)
	movq	-72(%rsp), %r8
	xorq	%rbx, %rax
	xorq	%r12, %rdi
	rorx	$63, %rax, %rax
	xorq	%rdx, %r8
	rorx	$58, %rdi, %rdi
	xorq	%rbp, %rsi
	andn	%r9, %rdi, %r10
	xorq	%rax, %r10
	rorx	$56, %r8, %r8
	rorx	$46, %rsi, %rsi
	andn	%rsi, %r8, %r11
	movq	%r10, %r14
	xorq	%r9, %r11
	andn	%r8, %r9, %r10
	andn	%rax, %rsi, %r9
	movq	%r9, %r13
	andn	%rdi, %rax, %rax
	xorq	%rdi, %r10
	movq	-40(%rsp), %rdi
	xorq	%r8, %r13
	movq	%rax, %r8
	movq	%r10, -112(%rsp)
	movq	-64(%rsp), %r10
	xorq	%rsi, %r8
	movq	-48(%rsp), %rsi
	xorq	%rbp, %rdi
	movq	%r13, -72(%rsp)
	xorq	%rbx, %r10
	rorx	$28, %rdi, %rdi
	movq	%r8, -56(%rsp)
	xorq	%rdx, %rsi
	rorx	$54, %r10, %r10
	andn	%r10, %rdi, %r8
	rorx	$37, %rsi, %rax
	movq	-80(%rsp), %rsi
	xorq	%rax, %r8
	movq	%r8, -80(%rsp)
	xorq	%r12, %rsi
	rorx	$49, %rsi, %r9
	movq	56(%rsp), %rsi
	andn	%r9, %r10, %r8
	xorq	%rdi, %r8
	xorq	%rcx, %rsi
	rorx	$8, %rsi, %rsi
	andn	%rsi, %r9, %r13
	xorq	%r10, %r13
	andn	%rax, %rsi, %r10
	andn	%rdi, %rax, %rax
	movq	%rax, %rdi
	movq	-104(%rsp), %rax
	xorq	%r9, %r10
	movq	16(%rsp), %r9
	xorq	%rsi, %rdi
	movq	%r13, -64(%rsp)
	xorq	%r12, %rax
	movq	8(%rsp), %r12
	movq	%rdi, -48(%rsp)
	xorq	%r9, %rcx
	movq	-120(%rsp), %r9
	movq	%r14, 8(%rsp)
	rorx	$2, %rax, %rax
	xorq	%rdx, %r12
	movq	48(%rsp), %rdx
	rorx	$9, %rcx, %rcx
	xorq	%rbp, %r9
	rorx	$25, %r12, %r12
	movq	-80(%rsp), %rbp
	rorx	$23, %r9, %r9
	xorq	%rbx, %rdx
	andn	%r12, %rcx, %rsi
	andn	%r9, %r12, %rdi
	xorq	%rcx, %rdi
	xorq	%rax, %rsi
	rorx	$62, %rdx, %rdx
	andn	%rax, %rdx, %rbx
	movq	%rdi, %r13
	andn	%rcx, %rax, %rax
	andn	%rdx, %r9, %rdi
	xorq	%rdx, %rax
	movq	(%rsp), %rcx
	movq	%r14, %rdx
	movq	-88(%rsp), %r14
	xorq	%r12, %rdi
	movq	-112(%rsp), %r12
	movq	%r13, 48(%rsp)
	xorq	%rbp, %rdx
	xorq	%r9, %rbx
	xorq	%rcx, %r14
	movq	24(%rsp), %rbp
	movq	-96(%rsp), %r9
	xorq	%rsi, %rdx
	xorq	%r12, %r14
	movq	-64(%rsp), %rcx
	xorq	%r15, %rdx
	movq	%rbx, 56(%rsp)
	xorq	%r8, %r14
	xorq	%r9, %rdx
	movq	32(%rsp), %r9
	xorq	%r13, %r14
	movq	-32(%rsp), %r13
	xorq	%rbp, %r13
	movq	-24(%rsp), %rbp
	xorq	%rcx, %r13
	movq	-72(%rsp), %rcx
	xorq	%rdi, %r13
	xorq	%rcx, %r9
	movq	40(%rsp), %rcx
	movq	-56(%rsp), %r12
	xorq	%r11, %r13
	xorq	%r10, %r9
	xorq	%r12, %rcx
	movq	-16(%rsp), %r12
	xorq	%rbx, %r9
	movq	-48(%rsp), %rbx
	xorq	%rbp, %r9
	rorx	$63, %r14, %rbp
	xorq	%r12, %rcx
	rorx	$63, %r9, %r12
	xorq	%rax, %rcx
	xorq	%rbx, %rcx
	rorx	$63, %r13, %rbx
	xorq	%rdx, %rbx
	rorx	$63, %rdx, %rdx
	xorq	%rcx, %rbp
	xorq	%r14, %r12
	rorx	$63, %rcx, %rcx
	xorq	%r13, %rcx
	movq	%r15, %r13
	movq	(%rsp), %r15
	xorq	%r12, %r11
	xorq	%r9, %rdx
	xorq	%rbp, %r13
	rorx	$21, %r11, %r11
	xorq	%rcx, %r10
	xorq	%rdx, %rax
	xorq	%rbx, %r15
	rorx	$43, %r10, %r10
	rorx	$50, %rax, %rax
	xorq	%rbx, %r8
	rorx	$20, %r15, %r9
	andn	%r11, %r9, %r14
	xorq	%r13, %r14
	xorq	%r12, %rdi
	movabsq	$-9223372036854742912, %r15
	rorx	$19, %r8, %r8
	rorx	$3, %rdi, %rdi
	xorq	%r14, %r15
	andn	%r10, %r11, %r14
	xorq	%r9, %r14
	movq	%r14, -120(%rsp)
	andn	%rax, %r10, %r14
	xorq	%r11, %r14
	andn	%r13, %rax, %r11
	xorq	%r10, %r11
	andn	%r9, %r13, %r13
	movq	8(%rsp), %r10
	xorq	%rax, %r13
	movq	40(%rsp), %r9
	movq	%r11, -40(%rsp)
	movq	-24(%rsp), %r11
	xorq	%rbp, %r10
	movq	%r14, -104(%rsp)
	xorq	%rdx, %r9
	rorx	$61, %r10, %r10
	movq	%r13, -8(%rsp)
	xorq	%rcx, %r11
	rorx	$44, %r9, %r9
	rorx	$36, %r11, %rax
	andn	%r10, %r9, %r11
	xorq	%rax, %r11
	movq	%r11, -24(%rsp)
	andn	%r8, %r10, %r11
	movq	%r11, %r13
	andn	%rdi, %r8, %r11
	movq	%r11, %r14
	movq	-72(%rsp), %r11
	xorq	%r9, %r13
	xorq	%r10, %r14
	andn	%rax, %rdi, %r10
	xorq	%r8, %r10
	andn	%r9, %rax, %rax
	movq	%rax, %r8
	xorq	%rcx, %r11
	movq	-88(%rsp), %rax
	movq	%r10, 16(%rsp)
	xorq	%rdi, %r8
	rorx	$39, %r11, %r9
	movq	24(%rsp), %rdi
	movq	-48(%rsp), %r11
	xorq	%rbx, %rax
	xorq	%rbp, %rsi
	movq	%r14, 8(%rsp)
	xorq	%r12, %rdi
	xorq	%rdx, %r11
	rorx	$63, %rax, %rax
	rorx	$46, %rsi, %rsi
	rorx	$58, %rdi, %rdi
	andn	%r9, %rdi, %r10
	xorq	%rax, %r10
	movq	%r13, (%rsp)
	movq	%r10, %r14
	movq	%r8, 40(%rsp)
	rorx	$56, %r11, %r8
	andn	%r8, %r9, %r10
	andn	%rsi, %r8, %r11
	xorq	%r9, %r11
	andn	%rax, %rsi, %r9
	andn	%rdi, %rax, %rax
	xorq	%rsi, %rax
	movq	-16(%rsp), %rsi
	xorq	%rdi, %r10
	xorq	%r8, %r9
	movq	%rax, -48(%rsp)
	movq	-96(%rsp), %rdi
	xorq	%rdx, %rsi
	movq	%r10, -88(%rsp)
	movq	-112(%rsp), %r10
	rorx	$37, %rsi, %rax
	movq	-64(%rsp), %rsi
	movq	%r9, -72(%rsp)
	xorq	%rbp, %rdi
	xorq	%rbx, %r10
	rorx	$28, %rdi, %rdi
	xorq	%r12, %rsi
	rorx	$54, %r10, %r10
	andn	%r10, %rdi, %r8
	xorq	%rax, %r8
	rorx	$49, %rsi, %r9
	movq	56(%rsp), %rsi
	movq	%r8, -112(%rsp)
	andn	%r9, %r10, %r8
	xorq	%rdi, %r8
	xorq	%rcx, %rsi
	rorx	$8, %rsi, %rsi
	andn	%rsi, %r9, %r13
	xorq	%r10, %r13
	andn	%rax, %rsi, %r10
	andn	%rdi, %rax, %rax
	movq	%rax, %rdi
	movq	-32(%rsp), %rax
	xorq	%r9, %r10
	xorq	%rsi, %rdi
	movq	%r13, -96(%rsp)
	xorq	%r12, %rax
	movq	%rdi, -64(%rsp)
	movq	32(%rsp), %r9
	movq	-56(%rsp), %r12
	rorx	$2, %rax, %rax
	movq	%r14, 24(%rsp)
	xorq	%r9, %rcx
	movq	-80(%rsp), %r9
	movq	-104(%rsp), %r13
	xorq	%rdx, %r12
	movq	48(%rsp), %rdx
	rorx	$9, %rcx, %rcx
	xorq	%rbp, %r9
	rorx	$25, %r12, %r12
	andn	%r12, %rcx, %rsi
	xorq	%rax, %rsi
	xorq	%rbx, %rdx
	rorx	$23, %r9, %r9
	andn	%r9, %r12, %rdi
	xorq	%rcx, %rdi
	rorx	$62, %rdx, %rdx
	andn	%rax, %rdx, %rbx
	andn	%rcx, %rax, %rax
	movq	-112(%rsp), %rcx
	movq	%rdi, %rbp
	xorq	%rdx, %rax
	andn	%rdx, %r9, %rdi
	movq	%r14, %rdx
	xorq	%rcx, %rdx
	movq	-120(%rsp), %r14
	movq	(%rsp), %rcx
	xorq	%r12, %rdi
	movq	-88(%rsp), %r12
	xorq	%r9, %rbx
	xorq	%rsi, %rdx
	movq	-24(%rsp), %r9
	xorq	%rcx, %r14
	xorq	%r15, %rdx
	movq	-72(%rsp), %rcx
	movq	%rbp, 48(%rsp)
	xorq	%r12, %r14
	xorq	%r9, %rdx
	movq	16(%rsp), %r9
	movq	-48(%rsp), %r12
	xorq	%r8, %r14
	movq	%rbx, 56(%rsp)
	xorq	%rbp, %r14
	movq	8(%rsp), %rbp
	xorq	%rcx, %r9
	movq	40(%rsp), %rcx
	xorq	%r10, %r9
	xorq	%rbp, %r13
	movq	-96(%rsp), %rbp
	xorq	%r12, %rcx
	movq	-8(%rsp), %r12
	xorq	%rbx, %r9
	movq	-64(%rsp), %rbx
	xorq	%rbp, %r13
	movq	-40(%rsp), %rbp
	xorq	%rdi, %r13
	xorq	%r11, %r13
	xorq	%rbp, %r9
	xorq	%r12, %rcx
	rorx	$63, %r14, %rbp
	xorq	%rax, %rcx
	rorx	$63, %r9, %r12
	xorq	%r14, %r12
	xorq	%rbx, %rcx
	rorx	$63, %r13, %rbx
	xorq	%rdx, %rbx
	xorq	%r12, %r11
	xorq	%rcx, %rbp
	rorx	$63, %rcx, %rcx
	xorq	%r13, %rcx
	movq	%r15, %r13
	xorq	%rbp, %r13
	rorx	$21, %r11, %r11
	xorq	%rcx, %r10
	xorq	%rbx, %r8
	movq	(%rsp), %r15
	rorx	$63, %rdx, %rdx
	xorq	%r9, %rdx
	rorx	$43, %r10, %r10
	xorq	%rdx, %rax
	xorq	%r12, %rdi
	rorx	$19, %r8, %r8
	xorq	%rbx, %r15
	rorx	$50, %rax, %rax
	rorx	$3, %rdi, %rdi
	rorx	$20, %r15, %r9
	movl	$2147483649, %r15d
	andn	%r11, %r9, %r14
	xorq	%r13, %r14
	xorq	%r15, %r14
	movq	%r14, -80(%rsp)
	andn	%r10, %r11, %r14
	movq	%r14, %r15
	andn	%rax, %r10, %r14
	xorq	%r11, %r14
	andn	%r13, %rax, %r11
	xorq	%r10, %r11
	andn	%r9, %r13, %r13
	movq	%r11, -32(%rsp)
	movq	-40(%rsp), %r11
	xorq	%rax, %r13
	xorq	%r9, %r15
	movq	40(%rsp), %r10
	movq	%r13, -16(%rsp)
	xorq	%rcx, %r11
	movq	%r14, -56(%rsp)
	rorx	$36, %r11, %rax
	movq	24(%rsp), %r11
	xorq	%rdx, %r10
	rorx	$44, %r10, %r10
	xorq	%rbp, %r11
	rorx	$61, %r11, %r11
	andn	%r11, %r10, %r9
	xorq	%rax, %r9
	movq	%r9, -40(%rsp)
	andn	%r8, %r11, %r9
	xorq	%r10, %r9
	andn	%rdi, %r8, %r13
	xorq	%r11, %r13
	andn	%rax, %rdi, %r11
	andn	%r10, %rax, %rax
	xorq	%r8, %r11
	movq	%rax, %r8
	movq	%r13, (%rsp)
	xorq	%rbp, %rsi
	movq	%r11, 24(%rsp)
	xorq	%rdi, %r8
	movq	-120(%rsp), %rax
	rorx	$46, %rsi, %rsi
	movq	8(%rsp), %rdi
	movq	-72(%rsp), %r11
	movq	%r8, 32(%rsp)
	movq	-64(%rsp), %r10
	xorq	%rbx, %rax
	movq	-96(%rsp), %r13
	xorq	%r12, %rdi
	xorq	%rcx, %r11
	rorx	$63, %rax, %rax
	rorx	$58, %rdi, %rdi
	rorx	$39, %r11, %r11
	xorq	%rdx, %r10
	andn	%r11, %rdi, %r8
	xorq	%rax, %r8
	rorx	$56, %r10, %r10
	xorq	%r12, %r13
	movq	%r8, -120(%rsp)
	andn	%r10, %r11, %r8
	xorq	%rdi, %r8
	rorx	$49, %r13, %r13
	movq	%r8, -72(%rsp)
	andn	%rsi, %r10, %r8
	xorq	%r11, %r8
	andn	%rax, %rsi, %r11
	andn	%rdi, %rax, %rax
	movq	%rax, %rdi
	movq	%r11, %r14
	movq	-24(%rsp), %r11
	xorq	%rsi, %rdi
	movq	-8(%rsp), %rsi
	xorq	%r10, %r14
	movq	-88(%rsp), %r10
	xorq	%rbp, %r11
	movq	%rdi, 8(%rsp)
	xorq	%rdx, %rsi
	xorq	%rbx, %r10
	rorx	$28, %r11, %r11
	movq	%r14, -64(%rsp)
	rorx	$37, %rsi, %rax
	movq	56(%rsp), %rsi
	rorx	$54, %r10, %r10
	andn	%r10, %r11, %rdi
	xorq	%rax, %rdi
	xorq	%rcx, %rsi
	movq	%rdi, -96(%rsp)
	andn	%r13, %r10, %rdi
	xorq	%r11, %rdi
	rorx	$8, %rsi, %rsi
	andn	%rsi, %r13, %r14
	xorq	%r10, %r14
	andn	%rax, %rsi, %r10
	andn	%r11, %rax, %rax
	xorq	%rsi, %rax
	movq	16(%rsp), %rsi
	xorq	%r13, %r10
	movq	%rax, -24(%rsp)
	movq	-104(%rsp), %rax
	xorq	%rsi, %rcx
	movq	-112(%rsp), %rsi
	movq	%r15, -112(%rsp)
	xorq	%r12, %rax
	movq	-48(%rsp), %r12
	rorx	$9, %rcx, %rcx
	movq	%r14, -88(%rsp)
	xorq	%rsi, %rbp
	rorx	$2, %rax, %rax
	movq	-56(%rsp), %r14
	xorq	%rdx, %r12
	movq	48(%rsp), %rdx
	rorx	$23, %rbp, %rbp
	rorx	$25, %r12, %r12
	andn	%rbp, %r12, %r11
	xorq	%rcx, %r11
	andn	%r12, %rcx, %rsi
	xorq	%rbx, %rdx
	xorq	%rax, %rsi
	movq	%r11, %r13
	andn	%rcx, %rax, %rcx
	rorx	$62, %rdx, %rdx
	xorq	%rdx, %rcx
	andn	%rdx, %rbp, %r11
	andn	%rax, %rdx, %rbx
	movq	-96(%rsp), %rdx
	movq	-120(%rsp), %rax
	xorq	%rbp, %rbx
	xorq	%r12, %r11
	movq	-80(%rsp), %rbp
	movq	-72(%rsp), %r12
	movq	%r13, -104(%rsp)
	xorq	%rdx, %rax
	movq	-40(%rsp), %rdx
	xorq	%rsi, %rax
	xorq	%rbp, %rax
	movq	-88(%rsp), %rbp
	xorq	%rdx, %rax
	movq	%r15, %rdx
	xorq	%r9, %rdx
	movq	%rdx, %r15
	xorq	%r12, %r15
	movq	(%rsp), %r12
	xorq	%rdi, %r15
	xorq	%r12, %r14
	xorq	%r13, %r15
	movq	24(%rsp), %r13
	movq	%rbx, -48(%rsp)
	xorq	%rbp, %r14
	movq	-64(%rsp), %rbp
	movq	32(%rsp), %rdx
	xorq	%r11, %r14
	movq	-32(%rsp), %r12
	xorq	%r8, %r14
	xorq	%rbp, %r13
	movq	-16(%rsp), %rbp
	xorq	%r10, %r13
	xorq	%rbx, %r13
	movq	8(%rsp), %rbx
	xorq	%r12, %r13
	movq	-24(%rsp), %r12
	xorq	%rbx, %rdx
	rorx	$63, %r14, %rbx
	xorq	%rax, %rbx
	rorx	$63, %rax, %rax
	xorq	%rbp, %rdx
	xorq	%r13, %rax
	rorx	$63, %r15, %rbp
	xorq	%rbx, %r9
	xorq	%rcx, %rdx
	rorx	$20, %r9, %r9
	xorq	%rax, %rcx
	xorq	%r12, %rdx
	rorx	$63, %r13, %r12
	movq	-80(%rsp), %r13
	xorq	%r15, %r12
	xorq	%rdx, %rbp
	xorq	%r12, %r8
	rorx	$63, %rdx, %rdx
	xorq	%r14, %rdx
	xorq	%rbp, %r13
	rorx	$21, %r8, %r8
	andn	%r8, %r9, %r14
	xorq	%rdx, %r10
	xorq	%r13, %r14
	rorx	$43, %r10, %r10
	rorx	$50, %rcx, %rcx
	movabsq	$-9223372034707259384, %r15
	xorq	%r15, %r14
	movq	72(%rsp), %r15
	movq	%r14, (%r15)
	andn	%r10, %r8, %r14
	xorq	%r9, %r14
	movq	%r14, 8(%r15)
	andn	%rcx, %r10, %r14
	xorq	%r8, %r14
	andn	%r13, %rcx, %r8
	xorq	%r10, %r8
	andn	%r9, %r13, %r13
	movq	-120(%rsp), %r9
	xorq	%rcx, %r13
	movq	%r8, 24(%r15)
	movq	-32(%rsp), %rcx
	movq	32(%rsp), %r8
	xorq	%rbp, %r9
	movq	%r14, 16(%r15)
	xorq	%rdx, %rcx
	rorx	$61, %r9, %r9
	movq	%r13, 32(%r15)
	xorq	%rax, %r8
	rorx	$36, %rcx, %rcx
	xorq	%rbx, %rdi
	xorq	%r12, %r11
	rorx	$44, %r8, %r8
	andn	%r9, %r8, %r10
	xorq	%rcx, %r10
	rorx	$19, %rdi, %rdi
	movq	%r10, 40(%r15)
	andn	%rdi, %r9, %r10
	xorq	%r8, %r10
	rorx	$3, %r11, %r11
	movq	%r10, 48(%r15)
	andn	%r11, %rdi, %r10
	xorq	%r9, %r10
	andn	%rcx, %r11, %r9
	movq	%r10, 56(%r15)
	movq	-64(%rsp), %r10
	andn	%r8, %rcx, %rcx
	xorq	%r11, %rcx
	xorq	%rdi, %r9
	movq	%rcx, 72(%r15)
	movq	(%rsp), %rdi
	xorq	%rbp, %rsi
	xorq	%rdx, %r10
	movq	-112(%rsp), %rcx
	movq	%r9, 64(%r15)
	rorx	$46, %rsi, %rsi
	rorx	$39, %r10, %r8
	movq	-24(%rsp), %r10
	xorq	%r12, %rdi
	xorq	%rbx, %rcx
	rorx	$58, %rdi, %rdi
	xorq	%rax, %r10
	rorx	$63, %rcx, %rcx
	rorx	$56, %r10, %r9
	andn	%r8, %rdi, %r10
	xorq	%rcx, %r10
	movq	%r10, 80(%r15)
	andn	%r9, %r8, %r10
	xorq	%rdi, %r10
	movq	%r10, 88(%r15)
	andn	%rsi, %r9, %r10
	xorq	%r8, %r10
	andn	%rcx, %rsi, %r8
	andn	%rdi, %rcx, %rcx
	xorq	%r9, %r8
	xorq	%rsi, %rcx
	movq	%r10, 96(%r15)
	movq	%r8, 104(%r15)
	movq	%rcx, 112(%r15)
	movq	-16(%rsp), %rsi
	movq	-40(%rsp), %rdi
	movq	-72(%rsp), %r8
	xorq	%rax, %rsi
	movq	-88(%rsp), %r9
	movq	24(%rsp), %r13
	rorx	$37, %rsi, %rcx
	movq	-48(%rsp), %rsi
	xorq	%rbp, %rdi
	xorq	%rbx, %r8
	rorx	$28, %rdi, %rdi
	rorx	$54, %r8, %r8
	xorq	%r12, %r9
	xorq	%rdx, %rsi
	andn	%r8, %rdi, %r10
	xorq	%rcx, %r10
	rorx	$49, %r9, %r9
	movq	%r10, 120(%r15)
	andn	%r9, %r8, %r10
	xorq	%rdi, %r10
	rorx	$8, %rsi, %rsi
	movq	%r10, 128(%r15)
	andn	%rsi, %r9, %r10
	xorq	%r8, %r10
	andn	%rcx, %rsi, %r8
	andn	%rdi, %rcx, %rcx
	xorq	%rsi, %rcx
	xorq	%r9, %r8
	xorq	%r13, %rdx
	movq	%rcx, 152(%r15)
	movq	8(%rsp), %rdi
	rorx	$9, %rdx, %rdx
	movq	-56(%rsp), %rcx
	movq	-96(%rsp), %rsi
	movq	%r8, 144(%r15)
	xorq	%rax, %rdi
	movq	-104(%rsp), %rax
	movq	%r10, 136(%r15)
	xorq	%r12, %rcx
	rorx	$25, %rdi, %rdi
	xorq	%rbp, %rsi
	andn	%rdi, %rdx, %r8
	rorx	$2, %rcx, %rcx
	xorq	%rcx, %r8
	rorx	$23, %rsi, %rsi
	xorq	%rbx, %rax
	movq	%r8, 160(%r15)
	andn	%rsi, %rdi, %r8
	xorq	%rdx, %r8
	rorx	$62, %rax, %rax
	movq	%r8, 168(%r15)
	andn	%rax, %rsi, %r8
	xorq	%r8, %rdi
	movq	%rdi, 176(%r15)
	andn	%rcx, %rax, %rdi
	andn	%rdx, %rcx, %rcx
	xorq	%rdi, %rsi
	xorq	%rax, %rcx
	movq	%rsi, 184(%r15)
	movq	%rcx, 192(%r15)
	addq	$80, %rsp
	popq	%rbx
	popq	%rbp
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	ret
	.size	pq_perm, .-pq_perm
	.ident	"GCC: (Ubuntu 13.3.0-6ubuntu2~24.04.1) 13.3.0"
	.section	.note.GNU-stack,"",@progbits
