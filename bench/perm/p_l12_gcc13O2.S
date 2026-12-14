	.file	"loop12.c"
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
	subq	$232, %rsp
	movq	40(%rdi), %rbx
	movq	(%rdi), %r15
	movq	128(%rdi), %r13
	movq	48(%rdi), %r14
	movq	%rbx, 40(%rsp)
	movq	80(%rdi), %rbx
	movq	%r13, %r8
	movq	%rbx, 72(%rsp)
	movq	120(%rdi), %rbx
	movq	%rbx, 104(%rsp)
	movq	160(%rdi), %rbx
	movq	%rbx, 128(%rsp)
	movq	8(%rdi), %rbx
	movq	%rbx, 8(%rsp)
	movq	88(%rdi), %rbx
	movq	%rbx, 80(%rsp)
	movq	168(%rdi), %rbx
	movq	%rbx, 136(%rsp)
	movq	16(%rdi), %rbx
	movq	%rbx, 16(%rsp)
	movq	56(%rdi), %rbx
	movq	%rdi, 224(%rsp)
	movq	96(%rdi), %r12
	movq	%rbx, 48(%rsp)
	movq	136(%rdi), %rbx
	movq	176(%rdi), %r10
	movq	144(%rdi), %r11
	movq	%rbx, 112(%rsp)
	movq	24(%rdi), %rbx
	movq	192(%rdi), %rcx
	movq	%rbx, 24(%rsp)
	movq	64(%rdi), %rbx
	movq	%rbx, 56(%rsp)
	movq	104(%rdi), %rbx
	movq	%rbx, 88(%rsp)
	movq	184(%rdi), %rbx
	movq	%rbx, 144(%rsp)
	movq	32(%rdi), %rbx
	movq	%rbx, 32(%rsp)
	movq	72(%rdi), %rbx
	movq	%rbx, 64(%rsp)
	movq	112(%rdi), %rbx
	movq	%rbx, 96(%rsp)
	movq	152(%rdi), %rbx
	movq	%rbx, 120(%rsp)
	leaq	RC(%rip), %rbx
	movq	%rbx, (%rsp)
.L2:
	movq	8(%rsp), %r13
	movq	80(%rsp), %rdx
	movq	136(%rsp), %rdi
	movq	16(%rsp), %rbp
	xorq	%r14, %r13
	movq	40(%rsp), %rsi
	movq	72(%rsp), %rax
	xorq	%rdx, %r13
	movq	112(%rsp), %r9
	movq	104(%rsp), %rbx
	xorq	%r8, %r13
	xorq	%r15, %rsi
	movq	32(%rsp), %rdx
	xorq	%rdi, %r13
	movq	48(%rsp), %rdi
	xorq	%rax, %rsi
	movq	56(%rsp), %rax
	xorq	%rbx, %rsi
	movq	128(%rsp), %rbx
	xorq	%rdi, %rbp
	movq	64(%rsp), %rdi
	xorq	%r12, %rbp
	xorq	%rbx, %rsi
	movq	144(%rsp), %rbx
	xorq	%r9, %rbp
	movq	24(%rsp), %r9
	xorq	%rdi, %rdx
	xorq	%r10, %rbp
	xorq	%rax, %r9
	movq	88(%rsp), %rax
	rorx	$63, %rbp, %rdi
	xorq	%rsi, %rdi
	rorx	$63, %rsi, %rsi
	xorq	%rdi, %r14
	xorq	%rax, %r9
	movq	96(%rsp), %rax
	rorx	$20, %r14, %r14
	xorq	%r11, %r9
	xorq	%rax, %rdx
	movq	120(%rsp), %rax
	xorq	%rbx, %r9
	rorx	$63, %r13, %rbx
	xorq	%r9, %rsi
	xorq	%rax, %rdx
	rorx	$63, %r9, %rax
	xorq	%r13, %rax
	movq	(%rsp), %r13
	xorq	%rcx, %rdx
	xorq	%rax, %r12
	xorq	%rsi, %rcx
	xorq	%rdx, %rbx
	movq	0(%r13), %r9
	rorx	$63, %rdx, %rdx
	xorq	%rbp, %rdx
	xorq	%rbx, %r15
	xorq	%rdx, %r11
	rorx	$21, %r12, %r12
	andn	%r12, %r14, %rbp
	xorq	%r15, %r9
	rorx	$43, %r11, %r11
	rorx	$50, %rcx, %rcx
	xorq	%r9, %rbp
	andn	%r11, %r12, %r9
	xorq	%r14, %r9
	xorq	%rdi, %r8
	movq	%r9, 152(%rsp)
	andn	%rcx, %r11, %r9
	xorq	%r12, %r9
	xorq	%rax, %r10
	movq	%rbp, 184(%rsp)
	rorx	$19, %r8, %r8
	rorx	$3, %r10, %r10
	movq	%r9, 160(%rsp)
	andn	%r15, %rcx, %r9
	andn	%r14, %r15, %r15
	movq	%r9, %rbp
	xorq	%rcx, %r15
	xorq	%r11, %rbp
	movq	72(%rsp), %r11
	movq	24(%rsp), %rcx
	movq	%r15, 176(%rsp)
	movq	64(%rsp), %r15
	xorq	%rbx, %r11
	xorq	%rdx, %rcx
	movq	%rbp, 168(%rsp)
	xorq	%rsi, %r15
	rorx	$61, %r11, %r11
	rorx	$36, %rcx, %rcx
	rorx	$44, %r15, %r9
	andn	%r11, %r9, %rbp
	movq	%rbp, %r15
	andn	%r8, %r11, %rbp
	xorq	%rcx, %r15
	movq	%r15, %r14
	movq	%rbp, %r15
	andn	%r10, %r8, %rbp
	xorq	%r11, %rbp
	andn	%rcx, %r10, %r11
	andn	%r9, %rcx, %rcx
	xorq	%r10, %rcx
	xorq	%r8, %r11
	movq	8(%rsp), %r10
	movq	%rbp, 24(%rsp)
	xorq	%r9, %r15
	movq	%r11, 64(%rsp)
	xorq	%rdi, %r10
	movq	%rcx, 72(%rsp)
	rorx	$63, %r10, %rcx
	movq	48(%rsp), %r10
	movq	32(%rsp), %r12
	movq	128(%rsp), %r8
	xorq	%rax, %r10
	rorx	$58, %r10, %r9
	movq	88(%rsp), %r10
	xorq	%rbx, %r8
	rorx	$46, %r8, %r8
	xorq	%rdx, %r10
	rorx	$39, %r10, %rbp
	movq	120(%rsp), %r10
	xorq	%rsi, %r10
	rorx	$56, %r10, %r11
	andn	%rbp, %r9, %r10
	xorq	%rcx, %r10
	movq	%r10, 8(%rsp)
	andn	%r11, %rbp, %r10
	xorq	%r9, %r10
	xorq	%rsi, %r12
	movq	%r10, 48(%rsp)
	andn	%r8, %r11, %r10
	xorq	%rbp, %r10
	andn	%rcx, %r8, %rbp
	andn	%r9, %rcx, %rcx
	xorq	%r8, %rcx
	movq	40(%rsp), %r8
	movq	%rbp, %r13
	movq	%rcx, 120(%rsp)
	rorx	$37, %r12, %rcx
	xorq	%r11, %r13
	xorq	%rbx, %r8
	movq	%r13, 88(%rsp)
	rorx	$28, %r8, %rbp
	movq	80(%rsp), %r8
	xorq	%rdi, %r8
	rorx	$54, %r8, %r9
	movq	112(%rsp), %r8
	xorq	%rax, %r8
	rorx	$49, %r8, %r12
	movq	144(%rsp), %r8
	movq	%r14, 144(%rsp)
	xorq	%rdx, %r8
	rorx	$8, %r8, %r11
	andn	%r9, %rbp, %r8
	xorq	%rcx, %r8
	andn	%r11, %r12, %r13
	movq	%r8, 32(%rsp)
	xorq	%r9, %r13
	andn	%r12, %r9, %r8
	andn	%rcx, %r11, %r9
	xorq	%r12, %r9
	movq	56(%rsp), %r12
	andn	%rbp, %rcx, %rcx
	xorq	%r11, %rcx
	movq	16(%rsp), %r11
	movq	%rcx, 40(%rsp)
	xorq	%rbp, %r8
	xorq	%r12, %rdx
	movq	96(%rsp), %r12
	xorq	%r11, %rax
	rorx	$9, %rdx, %rdx
	xorq	%r12, %rsi
	rorx	$2, %rax, %rax
	movq	32(%rsp), %r12
	rorx	$25, %rsi, %r11
	movq	104(%rsp), %rsi
	xorq	%rsi, %rbx
	movq	136(%rsp), %rsi
	rorx	$23, %rbx, %rbx
	xorq	%rsi, %rdi
	andn	%r11, %rdx, %rsi
	xorq	%rax, %rsi
	rorx	$62, %rdi, %rcx
	andn	%rbx, %r11, %rdi
	xorq	%rdx, %rdi
	movq	%rdi, %rbp
	andn	%rcx, %rbx, %rdi
	xorq	%r11, %rdi
	andn	%rax, %rcx, %r11
	xorq	%rbx, %r11
	movq	8(%rsp), %rbx
	andn	%rdx, %rax, %rax
	movq	%r14, %rdx
	movq	152(%rsp), %r14
	movq	%r11, 56(%rsp)
	xorq	%rcx, %rax
	xorq	%rbx, %rdx
	movq	24(%rsp), %r11
	movq	160(%rsp), %rbx
	movq	%rdi, 16(%rsp)
	xorq	%r12, %rdx
	movq	48(%rsp), %r12
	xorq	%r15, %r14
	movq	184(%rsp), %rdi
	xorq	%r11, %rbx
	movq	%rbp, 192(%rsp)
	xorq	%rsi, %rdx
	xorq	%r12, %r14
	movq	%r13, 184(%rsp)
	xorq	%r10, %rbx
	movq	16(%rsp), %rcx
	xorq	%r8, %r14
	xorq	%r13, %rbx
	movq	88(%rsp), %r13
	movq	40(%rsp), %r12
	xorq	%rbp, %r14
	movq	64(%rsp), %rbp
	xorq	%rcx, %rbx
	movq	56(%rsp), %rcx
	movq	168(%rsp), %r11
	xorq	%rdi, %rdx
	xorq	%rbp, %r11
	movq	120(%rsp), %rbp
	xorq	%r13, %r11
	xorq	%r9, %r11
	xorq	%rcx, %r11
	movq	72(%rsp), %rcx
	rorx	$63, %r11, %r13
	xorq	%r14, %r13
	xorq	%rbp, %rcx
	movq	176(%rsp), %rbp
	xorq	%rbp, %rcx
	rorx	$63, %rbx, %rbp
	xorq	%rdx, %rbp
	rorx	$63, %rdx, %rdx
	xorq	%r12, %rcx
	rorx	$63, %r14, %r12
	movq	(%rsp), %r14
	xorq	%r11, %rdx
	xorq	%rax, %rcx
	xorq	%rbp, %r15
	xorq	%rcx, %r12
	rorx	$63, %rcx, %rcx
	xorq	%rbx, %rcx
	movq	%rdi, %rbx
	xorq	%r12, %rbx
	movq	8(%r14), %rdi
	xorq	%r13, %r10
	xorq	%rcx, %r9
	movq	%rbx, %r11
	rorx	$21, %r10, %r10
	rorx	$20, %r15, %rbx
	xorq	%rdx, %rax
	rorx	$43, %r9, %r9
	andn	%r9, %r10, %r14
	xorq	%rbx, %r14
	xorq	%r11, %rdi
	rorx	$50, %rax, %rax
	andn	%r10, %rbx, %r15
	movq	%r14, 80(%rsp)
	andn	%rax, %r9, %r14
	xorq	%r10, %r14
	andn	%r11, %rax, %r10
	xorq	%r9, %r10
	xorq	%rdi, %r15
	andn	%rbx, %r11, %r11
	movq	%r11, %r9
	movq	%r10, 104(%rsp)
	movq	8(%rsp), %r10
	xorq	%rax, %r9
	movq	16(%rsp), %rdi
	xorq	%rbp, %r8
	movq	%r14, 96(%rsp)
	movq	%r9, 112(%rsp)
	movq	72(%rsp), %r9
	xorq	%r12, %r10
	rorx	$19, %r8, %r8
	movq	168(%rsp), %r11
	rorx	$61, %r10, %r10
	xorq	%r13, %rdi
	xorq	%rdx, %r9
	rorx	$3, %rdi, %rdi
	xorq	%rcx, %r11
	rorx	$44, %r9, %r9
	rorx	$36, %r11, %rax
	andn	%r10, %r9, %r11
	xorq	%rax, %r11
	movq	%r11, %r14
	andn	%r8, %r10, %r11
	xorq	%r9, %r11
	movq	%r11, 8(%rsp)
	andn	%rdi, %r8, %r11
	movq	%r11, %rbx
	movq	88(%rsp), %r11
	xorq	%r10, %rbx
	andn	%rax, %rdi, %r10
	andn	%r9, %rax, %rax
	xorq	%r8, %r10
	movq	%rax, %r8
	movq	152(%rsp), %rax
	xorq	%rcx, %r11
	movq	%r10, 72(%rsp)
	xorq	%rdi, %r8
	movq	24(%rsp), %rdi
	rorx	$39, %r11, %r9
	movq	%rbx, 16(%rsp)
	movq	%r8, 128(%rsp)
	movq	40(%rsp), %r8
	xorq	%rbp, %rax
	xorq	%r13, %rdi
	rorx	$63, %rax, %rax
	xorq	%rdx, %r8
	rorx	$58, %rdi, %rdi
	andn	%r9, %rdi, %r10
	xorq	%rax, %r10
	rorx	$56, %r8, %r8
	movq	%r10, 24(%rsp)
	andn	%r8, %r9, %r10
	movq	%r10, %r11
	xorq	%rdi, %r11
	xorq	%r12, %rsi
	rorx	$46, %rsi, %rsi
	movq	%r11, 40(%rsp)
	andn	%rsi, %r8, %r11
	xorq	%r9, %r11
	andn	%rax, %rsi, %r9
	andn	%rdi, %rax, %rax
	movq	%rax, %rdi
	xorq	%r8, %r9
	xorq	%rsi, %rdi
	movq	%r9, 88(%rsp)
	movq	176(%rsp), %rax
	movq	%rdi, 136(%rsp)
	movq	144(%rsp), %rdi
	movq	48(%rsp), %r10
	movq	56(%rsp), %rsi
	xorq	%rdx, %rax
	movq	%r14, 176(%rsp)
	movq	184(%rsp), %r9
	xorq	%r12, %rdi
	rorx	$37, %rax, %rax
	xorq	%rbp, %r10
	rorx	$28, %rdi, %rdi
	xorq	%rcx, %rsi
	rorx	$54, %r10, %r10
	xorq	%r13, %r9
	andn	%r10, %rdi, %r8
	xorq	%rax, %r8
	rorx	$49, %r9, %r9
	rorx	$8, %rsi, %rsi
	movq	%r8, 48(%rsp)
	andn	%rsi, %r9, %rbx
	andn	%r9, %r10, %r8
	xorq	%r10, %rbx
	andn	%rax, %rsi, %r10
	andn	%rdi, %rax, %rax
	xorq	%rsi, %rax
	movq	64(%rsp), %rsi
	movq	%rbx, 56(%rsp)
	xorq	%rdi, %r8
	movq	120(%rsp), %rbx
	movq	%rax, 144(%rsp)
	xorq	%r9, %r10
	xorq	%rsi, %rcx
	movq	32(%rsp), %rsi
	movq	160(%rsp), %rax
	xorq	%rdx, %rbx
	movq	192(%rsp), %rdx
	rorx	$9, %rcx, %rcx
	xorq	%r12, %rsi
	rorx	$25, %rbx, %rbx
	xorq	%r13, %rax
	movq	8(%rsp), %r12
	rorx	$23, %rsi, %r9
	xorq	%rbp, %rdx
	andn	%rbx, %rcx, %rsi
	andn	%r9, %rbx, %rdi
	xorq	%rcx, %rdi
	rorx	$62, %rdx, %rdx
	rorx	$2, %rax, %rax
	xorq	%rax, %rsi
	movq	%rdi, 32(%rsp)
	andn	%rdx, %r9, %rdi
	xorq	%rbx, %rdi
	andn	%rax, %rdx, %rbx
	movq	%rbx, %rbp
	movq	80(%rsp), %rbx
	andn	%rcx, %rax, %rax
	xorq	%rdx, %rax
	xorq	%r9, %rbp
	movq	40(%rsp), %rcx
	movq	%r14, %rdx
	movq	48(%rsp), %r13
	xorq	%r12, %rbx
	movq	%rbp, 64(%rsp)
	movq	24(%rsp), %rbp
	xorq	%r15, %rdx
	movq	%rbx, %r14
	movq	56(%rsp), %rbx
	movq	72(%rsp), %r12
	xorq	%rcx, %r14
	movq	32(%rsp), %rcx
	xorq	%rbp, %rdx
	movq	104(%rsp), %r9
	xorq	%r8, %r14
	xorq	%r13, %rdx
	movq	96(%rsp), %r13
	movq	64(%rsp), %rbp
	xorq	%rcx, %r14
	movq	16(%rsp), %rcx
	xorq	%r12, %r9
	xorq	%rsi, %rdx
	movq	136(%rsp), %r12
	xorq	%rcx, %r13
	movq	128(%rsp), %rcx
	xorq	%r11, %r13
	xorq	%rbx, %r13
	movq	88(%rsp), %rbx
	xorq	%r12, %rcx
	xorq	%rdi, %r13
	xorq	%rbx, %r9
	rorx	$63, %r13, %rbx
	xorq	%rdx, %rbx
	rorx	$63, %rdx, %rdx
	xorq	%r10, %r9
	xorq	%rbp, %r9
	movq	112(%rsp), %rbp
	rorx	$63, %r9, %r12
	xorq	%rbp, %rcx
	movq	144(%rsp), %rbp
	xorq	%rbp, %rcx
	rorx	$63, %r14, %rbp
	xorq	%rax, %rcx
	xorq	%rcx, %rbp
	xorq	%r14, %r12
	rorx	$63, %rcx, %rcx
	xorq	%r13, %rcx
	xorq	%rbp, %r15
	xorq	%r12, %r11
	xorq	%r9, %rdx
	xorq	%rcx, %r10
	movq	%r15, %r13
	rorx	$21, %r11, %r11
	xorq	%rdx, %rax
	xorq	%rbx, %r8
	movq	8(%rsp), %r15
	movq	(%rsp), %r14
	rorx	$43, %r10, %r10
	rorx	$50, %rax, %rax
	rorx	$19, %r8, %r8
	xorq	%r12, %rdi
	xorq	%rbx, %r15
	rorx	$3, %rdi, %rdi
	rorx	$20, %r15, %r9
	andn	%r11, %r9, %r15
	movq	%r15, 8(%rsp)
	movq	16(%r14), %r15
	xorq	%r13, %r15
	movq	%r15, %r14
	movq	8(%rsp), %r15
	xorq	%r14, %r15
	andn	%r10, %r11, %r14
	xorq	%r9, %r14
	movq	%r14, 8(%rsp)
	andn	%rax, %r10, %r14
	xorq	%r11, %r14
	andn	%r13, %rax, %r11
	andn	%r9, %r13, %r13
	movq	104(%rsp), %r9
	xorq	%r10, %r11
	movq	24(%rsp), %r10
	movq	%r11, 152(%rsp)
	movq	%r13, %r11
	xorq	%rcx, %r9
	xorq	%rax, %r11
	xorq	%rbp, %r10
	movq	%r14, 120(%rsp)
	rorx	$36, %r9, %rax
	movq	128(%rsp), %r9
	rorx	$61, %r10, %r10
	movq	%r11, 160(%rsp)
	xorq	%rdx, %r9
	rorx	$44, %r9, %r9
	andn	%r10, %r9, %r11
	xorq	%rax, %r11
	movq	%r11, %r14
	andn	%r8, %r10, %r11
	xorq	%r9, %r11
	movq	%r11, 24(%rsp)
	andn	%rdi, %r8, %r11
	xorq	%r10, %r11
	andn	%rax, %rdi, %r10
	xorq	%r8, %r10
	andn	%r9, %rax, %rax
	movq	%rax, %r8
	xorq	%rbp, %rsi
	xorq	%rdi, %r8
	movq	80(%rsp), %rax
	movq	16(%rsp), %rdi
	movq	%r10, 128(%rsp)
	movq	88(%rsp), %r9
	rorx	$46, %rsi, %rsi
	movq	%r11, 104(%rsp)
	movq	%r8, 168(%rsp)
	xorq	%rbx, %rax
	xorq	%r12, %rdi
	movq	144(%rsp), %r8
	xorq	%rcx, %r9
	rorx	$58, %rdi, %rdi
	rorx	$63, %rax, %rax
	rorx	$39, %r9, %r9
	xorq	%rdx, %r8
	andn	%r9, %rdi, %r10
	xorq	%rax, %r10
	rorx	$56, %r8, %r8
	movq	%r10, 16(%rsp)
	andn	%rsi, %r8, %r11
	xorq	%r9, %r11
	andn	%r8, %r9, %r10
	andn	%rax, %rsi, %r9
	xorq	%rdi, %r10
	andn	%rdi, %rax, %rax
	movq	%rax, %rdi
	xorq	%r8, %r9
	movq	%r10, 80(%rsp)
	movq	112(%rsp), %rax
	xorq	%rsi, %rdi
	movq	40(%rsp), %r10
	movq	64(%rsp), %rsi
	movq	%r9, 88(%rsp)
	movq	%rdi, 144(%rsp)
	movq	56(%rsp), %r9
	xorq	%rdx, %rax
	movq	176(%rsp), %rdi
	xorq	%rbx, %r10
	xorq	%rcx, %rsi
	rorx	$37, %rax, %rax
	rorx	$54, %r10, %r10
	xorq	%r12, %r9
	rorx	$8, %rsi, %rsi
	xorq	%rbp, %rdi
	rorx	$49, %r9, %r9
	andn	%rsi, %r9, %r13
	xorq	%r10, %r13
	rorx	$28, %rdi, %rdi
	andn	%r10, %rdi, %r8
	xorq	%rax, %r8
	movq	%r13, 56(%rsp)
	movq	%r8, 40(%rsp)
	andn	%r9, %r10, %r8
	andn	%rax, %rsi, %r10
	xorq	%rdi, %r8
	andn	%rdi, %rax, %rax
	xorq	%rsi, %rax
	xorq	%r9, %r10
	movq	%rax, 64(%rsp)
	movq	96(%rsp), %rax
	movq	72(%rsp), %rsi
	movq	%r14, 176(%rsp)
	xorq	%r12, %rax
	movq	136(%rsp), %r12
	movq	40(%rsp), %r13
	xorq	%rsi, %rcx
	movq	48(%rsp), %rsi
	rorx	$2, %rax, %rax
	xorq	%rdx, %r12
	movq	32(%rsp), %rdx
	rorx	$9, %rcx, %rcx
	xorq	%rbp, %rsi
	rorx	$25, %r12, %r12
	movq	80(%rsp), %rbp
	xorq	%rbx, %rdx
	rorx	$23, %rsi, %r9
	andn	%r9, %r12, %rdi
	xorq	%rcx, %rdi
	rorx	$62, %rdx, %rdx
	andn	%rax, %rdx, %rbx
	xorq	%r9, %rbx
	andn	%r12, %rcx, %rsi
	movq	%rdi, 32(%rsp)
	xorq	%rax, %rsi
	andn	%rdx, %r9, %rdi
	andn	%rcx, %rax, %rax
	movq	%rbx, 48(%rsp)
	xorq	%rdx, %rax
	movq	16(%rsp), %rbx
	movq	%r14, %rdx
	xorq	%r15, %rdx
	xorq	%r12, %rdi
	movq	24(%rsp), %r12
	movq	32(%rsp), %rcx
	xorq	%rbx, %rdx
	movq	8(%rsp), %rbx
	movq	152(%rsp), %r9
	xorq	%r13, %rdx
	movq	120(%rsp), %r13
	xorq	%r12, %rbx
	movq	128(%rsp), %r12
	xorq	%rsi, %rdx
	movq	%rbx, %r14
	movq	64(%rsp), %rbx
	xorq	%rbp, %r14
	xorq	%r12, %r9
	movq	88(%rsp), %r12
	movq	48(%rsp), %rbp
	xorq	%r8, %r14
	xorq	%rcx, %r14
	movq	104(%rsp), %rcx
	xorq	%r12, %r9
	xorq	%r10, %r9
	xorq	%rcx, %r13
	movq	56(%rsp), %rcx
	xorq	%rbp, %r9
	movq	144(%rsp), %rbp
	xorq	%r11, %r13
	rorx	$63, %r9, %r12
	xorq	%rcx, %r13
	movq	168(%rsp), %rcx
	xorq	%rdi, %r13
	xorq	%rbp, %rcx
	movq	160(%rsp), %rbp
	xorq	%rbp, %rcx
	rorx	$63, %r14, %rbp
	xorq	%r14, %r12
	movq	(%rsp), %r14
	xorq	%rbx, %rcx
	rorx	$63, %r13, %rbx
	xorq	%rdx, %rbx
	xorq	%r12, %r11
	xorq	%rax, %rcx
	rorx	$21, %r11, %r11
	rorx	$63, %rdx, %rdx
	xorq	%r9, %rdx
	xorq	%rcx, %rbp
	rorx	$63, %rcx, %rcx
	xorq	%r13, %rcx
	xorq	%rdx, %rax
	xorq	%rbp, %r15
	xorq	%rcx, %r10
	rorx	$50, %rax, %rax
	xorq	%rbx, %r8
	movq	%r15, %r13
	movq	24(%rsp), %r15
	rorx	$43, %r10, %r10
	rorx	$19, %r8, %r8
	xorq	%r12, %rdi
	xorq	%rbx, %r15
	rorx	$3, %rdi, %rdi
	rorx	$20, %r15, %r9
	andn	%r11, %r9, %r15
	movq	%r15, 24(%rsp)
	movq	24(%r14), %r15
	xorq	%r13, %r15
	movq	%r15, %r14
	movq	24(%rsp), %r15
	xorq	%r14, %r15
	andn	%r10, %r11, %r14
	xorq	%r9, %r14
	movq	%r14, 24(%rsp)
	andn	%rax, %r10, %r14
	xorq	%r11, %r14
	andn	%r13, %rax, %r11
	xorq	%r10, %r11
	andn	%r9, %r13, %r13
	movq	%r14, 72(%rsp)
	movq	%r11, 96(%rsp)
	movq	152(%rsp), %r9
	movq	%r13, %r11
	xorq	%rax, %r11
	movq	16(%rsp), %r10
	xorq	%rcx, %r9
	movq	%r11, 112(%rsp)
	rorx	$36, %r9, %rax
	movq	168(%rsp), %r9
	xorq	%rbp, %r10
	rorx	$61, %r10, %r10
	xorq	%rdx, %r9
	rorx	$44, %r9, %r9
	andn	%r10, %r9, %r11
	xorq	%rax, %r11
	movq	%r11, %r14
	andn	%r8, %r10, %r11
	xorq	%r9, %r11
	xorq	%rbp, %rsi
	movq	%r11, 16(%rsp)
	andn	%rdi, %r8, %r11
	xorq	%r10, %r11
	andn	%rax, %rdi, %r10
	andn	%r9, %rax, %rax
	xorq	%r8, %r10
	movq	%rax, %r8
	movq	88(%rsp), %r9
	xorq	%rdi, %r8
	movq	8(%rsp), %rax
	movq	104(%rsp), %rdi
	movq	%r10, 152(%rsp)
	movq	%r8, 168(%rsp)
	movq	64(%rsp), %r8
	xorq	%rcx, %r9
	rorx	$46, %rsi, %rsi
	xorq	%rbx, %rax
	xorq	%r12, %rdi
	rorx	$39, %r9, %r9
	movq	%r11, 136(%rsp)
	rorx	$58, %rdi, %rdi
	xorq	%rdx, %r8
	andn	%r9, %rdi, %r10
	rorx	$63, %rax, %rax
	xorq	%rax, %r10
	rorx	$56, %r8, %r8
	andn	%rsi, %r8, %r11
	xorq	%r9, %r11
	movq	%r10, 8(%rsp)
	andn	%r8, %r9, %r10
	andn	%rax, %rsi, %r9
	xorq	%rdi, %r10
	andn	%rdi, %rax, %rax
	movq	%rax, %rdi
	xorq	%r8, %r9
	movq	%r10, 64(%rsp)
	xorq	%rsi, %rdi
	movq	80(%rsp), %r10
	movq	48(%rsp), %rsi
	movq	%r9, 88(%rsp)
	movq	%rdi, 104(%rsp)
	movq	160(%rsp), %rax
	movq	176(%rsp), %rdi
	movq	56(%rsp), %r9
	xorq	%rbx, %r10
	xorq	%rcx, %rsi
	xorq	%rdx, %rax
	rorx	$54, %r10, %r10
	rorx	$8, %rsi, %rsi
	movq	%r14, 176(%rsp)
	xorq	%rbp, %rdi
	xorq	%r12, %r9
	rorx	$37, %rax, %rax
	rorx	$28, %rdi, %rdi
	andn	%r10, %rdi, %r8
	xorq	%rax, %r8
	rorx	$49, %r9, %r9
	movq	%r8, 48(%rsp)
	andn	%rsi, %r9, %r13
	andn	%r9, %r10, %r8
	xorq	%rdi, %r8
	xorq	%r10, %r13
	andn	%rax, %rsi, %r10
	andn	%rdi, %rax, %rax
	xorq	%rsi, %rax
	movq	%rax, 80(%rsp)
	movq	120(%rsp), %rax
	xorq	%r9, %r10
	movq	128(%rsp), %rsi
	movq	%r13, 56(%rsp)
	xorq	%r12, %rax
	movq	144(%rsp), %r12
	xorq	%rsi, %rcx
	movq	40(%rsp), %rsi
	rorx	$2, %rax, %rax
	xorq	%rdx, %r12
	movq	32(%rsp), %rdx
	rorx	$9, %rcx, %rcx
	xorq	%rbp, %rsi
	rorx	$25, %r12, %r12
	xorq	%rbx, %rdx
	rorx	$23, %rsi, %r9
	andn	%r9, %r12, %rdi
	xorq	%rcx, %rdi
	rorx	$62, %rdx, %rdx
	andn	%rax, %rdx, %rbx
	xorq	%r9, %rbx
	andn	%r12, %rcx, %rsi
	movq	%rdi, 32(%rsp)
	xorq	%rax, %rsi
	andn	%rdx, %r9, %rdi
	andn	%rcx, %rax, %rax
	movq	%rbx, 40(%rsp)
	xorq	%rdx, %rax
	movq	8(%rsp), %rbx
	movq	%r14, %rdx
	xorq	%r15, %rdx
	xorq	%r12, %rdi
	movq	16(%rsp), %r12
	movq	64(%rsp), %rbp
	xorq	%rbx, %rdx
	movq	24(%rsp), %rbx
	movq	48(%rsp), %r13
	movq	32(%rsp), %rcx
	movq	96(%rsp), %r9
	xorq	%r12, %rbx
	xorq	%r13, %rdx
	movq	72(%rsp), %r13
	movq	152(%rsp), %r12
	movq	%rbx, %r14
	xorq	%rsi, %rdx
	movq	80(%rsp), %rbx
	xorq	%rbp, %r14
	movq	40(%rsp), %rbp
	xorq	%r8, %r14
	xorq	%rcx, %r14
	movq	136(%rsp), %rcx
	xorq	%rcx, %r13
	movq	56(%rsp), %rcx
	xorq	%r11, %r13
	xorq	%rcx, %r13
	movq	168(%rsp), %rcx
	xorq	%rdi, %r13
	xorq	%r12, %r9
	movq	88(%rsp), %r12
	xorq	%r12, %r9
	xorq	%r10, %r9
	xorq	%rbp, %r9
	movq	104(%rsp), %rbp
	rorx	$63, %r9, %r12
	xorq	%r14, %r12
	xorq	%rbp, %rcx
	movq	112(%rsp), %rbp
	xorq	%r12, %r11
	rorx	$21, %r11, %r11
	xorq	%rbp, %rcx
	rorx	$63, %r14, %rbp
	movq	(%rsp), %r14
	xorq	%rbx, %rcx
	rorx	$63, %r13, %rbx
	xorq	%rdx, %rbx
	rorx	$63, %rdx, %rdx
	xorq	%rax, %rcx
	xorq	%r9, %rdx
	xorq	%rcx, %rbp
	rorx	$63, %rcx, %rcx
	xorq	%r13, %rcx
	xorq	%rdx, %rax
	xorq	%rbp, %r15
	xorq	%rcx, %r10
	rorx	$50, %rax, %rax
	movq	%r15, %r13
	movq	16(%rsp), %r15
	rorx	$43, %r10, %r10
	xorq	%rbx, %r15
	rorx	$20, %r15, %r9
	andn	%r11, %r9, %r15
	movq	%r15, 16(%rsp)
	movq	32(%r14), %r15
	xorq	%r13, %r15
	movq	%r15, %r14
	movq	16(%rsp), %r15
	xorq	%r14, %r15
	andn	%r10, %r11, %r14
	xorq	%r9, %r14
	movq	%r14, 16(%rsp)
	andn	%rax, %r10, %r14
	xorq	%r11, %r14
	andn	%r13, %rax, %r11
	andn	%r9, %r13, %r13
	movq	96(%rsp), %r9
	xorq	%r10, %r11
	movq	8(%rsp), %r10
	movq	%r11, 128(%rsp)
	movq	%r13, %r11
	xorq	%rcx, %r9
	xorq	%rax, %r11
	xorq	%rbp, %r10
	movq	%r14, 120(%rsp)
	rorx	$36, %r9, %rax
	movq	168(%rsp), %r9
	rorx	$61, %r10, %r10
	movq	%r11, 144(%rsp)
	xorq	%rdx, %r9
	xorq	%rbx, %r8
	xorq	%r12, %rdi
	xorq	%rbp, %rsi
	rorx	$44, %r9, %r9
	andn	%r10, %r9, %r11
	xorq	%rax, %r11
	rorx	$19, %r8, %r8
	movq	%r11, %r14
	andn	%r8, %r10, %r11
	xorq	%r9, %r11
	rorx	$3, %rdi, %rdi
	movq	%r11, 8(%rsp)
	andn	%rdi, %r8, %r11
	xorq	%r10, %r11
	andn	%rax, %rdi, %r10
	andn	%r9, %rax, %rax
	xorq	%r8, %r10
	movq	%rax, %r8
	movq	%r11, 96(%rsp)
	xorq	%rdi, %r8
	movq	%r10, 160(%rsp)
	rorx	$46, %rsi, %rsi
	movq	%r8, 168(%rsp)
	movq	24(%rsp), %rax
	movq	136(%rsp), %rdi
	movq	88(%rsp), %r9
	movq	80(%rsp), %r8
	xorq	%rbx, %rax
	xorq	%r12, %rdi
	xorq	%rcx, %r9
	rorx	$63, %rax, %rax
	rorx	$58, %rdi, %rdi
	rorx	$39, %r9, %r9
	xorq	%rdx, %r8
	andn	%r9, %rdi, %r10
	xorq	%rax, %r10
	rorx	$56, %r8, %r8
	andn	%rsi, %r8, %r11
	xorq	%r9, %r11
	movq	%r10, 24(%rsp)
	andn	%r8, %r9, %r10
	andn	%rax, %rsi, %r9
	xorq	%rdi, %r10
	andn	%rdi, %rax, %rax
	movq	%rax, %rdi
	movq	%r10, 80(%rsp)
	xorq	%r8, %r9
	xorq	%rsi, %rdi
	movq	64(%rsp), %r10
	movq	112(%rsp), %rax
	movq	%r9, 88(%rsp)
	movq	%rdi, 136(%rsp)
	movq	176(%rsp), %rdi
	movq	56(%rsp), %r9
	movq	40(%rsp), %rsi
	xorq	%rdx, %rax
	xorq	%rbx, %r10
	xorq	%rbp, %rdi
	rorx	$54, %r10, %r10
	rorx	$37, %rax, %rax
	movq	%r14, 176(%rsp)
	rorx	$28, %rdi, %rdi
	xorq	%r12, %r9
	xorq	%rcx, %rsi
	andn	%r10, %rdi, %r8
	xorq	%rax, %r8
	rorx	$49, %r9, %r9
	rorx	$8, %rsi, %rsi
	andn	%rsi, %r9, %r13
	movq	%r8, 40(%rsp)
	xorq	%r10, %r13
	andn	%r9, %r10, %r8
	andn	%rax, %rsi, %r10
	andn	%rdi, %rax, %rax
	xorq	%rsi, %rax
	xorq	%rdi, %r8
	movq	152(%rsp), %rsi
	movq	%rax, 64(%rsp)
	movq	72(%rsp), %rax
	xorq	%r9, %r10
	xorq	%rsi, %rcx
	movq	48(%rsp), %rsi
	movq	%r13, 56(%rsp)
	xorq	%r12, %rax
	movq	104(%rsp), %r12
	rorx	$9, %rcx, %rcx
	movq	40(%rsp), %r13
	xorq	%rbp, %rsi
	rorx	$2, %rax, %rax
	movq	80(%rsp), %rbp
	xorq	%rdx, %r12
	movq	32(%rsp), %rdx
	rorx	$23, %rsi, %r9
	rorx	$25, %r12, %r12
	andn	%r9, %r12, %rdi
	xorq	%rcx, %rdi
	andn	%r12, %rcx, %rsi
	xorq	%rbx, %rdx
	xorq	%rax, %rsi
	movq	%rdi, 32(%rsp)
	rorx	$62, %rdx, %rdx
	andn	%rax, %rdx, %rbx
	xorq	%r9, %rbx
	andn	%rdx, %r9, %rdi
	andn	%rcx, %rax, %rax
	movq	%rbx, 48(%rsp)
	xorq	%rdx, %rax
	movq	24(%rsp), %rbx
	movq	%r14, %rdx
	xorq	%r12, %rdi
	movq	8(%rsp), %r12
	movq	32(%rsp), %rcx
	xorq	%r15, %rdx
	xorq	%rbx, %rdx
	movq	16(%rsp), %rbx
	xorq	%r13, %rdx
	movq	120(%rsp), %r13
	xorq	%r12, %rbx
	xorq	%rsi, %rdx
	movq	%rbx, %r14
	xorq	%rbp, %r14
	xorq	%r8, %r14
	xorq	%rcx, %r14
	movq	96(%rsp), %rcx
	xorq	%rcx, %r13
	movq	56(%rsp), %rcx
	movq	128(%rsp), %r9
	movq	160(%rsp), %r12
	movq	48(%rsp), %rbp
	xorq	%r11, %r13
	xorq	%rcx, %r13
	movq	168(%rsp), %rcx
	movq	64(%rsp), %rbx
	xorq	%r12, %r9
	movq	88(%rsp), %r12
	xorq	%rdi, %r13
	xorq	%r12, %r9
	xorq	%r10, %r9
	xorq	%rbp, %r9
	movq	136(%rsp), %rbp
	rorx	$63, %r9, %r12
	xorq	%r14, %r12
	xorq	%rbp, %rcx
	movq	144(%rsp), %rbp
	xorq	%r12, %r11
	rorx	$21, %r11, %r11
	xorq	%rbp, %rcx
	rorx	$63, %r14, %rbp
	movq	(%rsp), %r14
	xorq	%rbx, %rcx
	rorx	$63, %r13, %rbx
	xorq	%rdx, %rbx
	rorx	$63, %rdx, %rdx
	xorq	%rax, %rcx
	xorq	%r9, %rdx
	xorq	%rcx, %rbp
	rorx	$63, %rcx, %rcx
	xorq	%r13, %rcx
	xorq	%rdx, %rax
	xorq	%rbp, %r15
	xorq	%rcx, %r10
	rorx	$50, %rax, %rax
	movq	%r15, %r13
	movq	8(%rsp), %r15
	rorx	$43, %r10, %r10
	xorq	%rbx, %r15
	rorx	$20, %r15, %r9
	andn	%r11, %r9, %r15
	movq	%r15, 8(%rsp)
	movq	40(%r14), %r15
	xorq	%r13, %r15
	movq	%r15, %r14
	movq	8(%rsp), %r15
	xorq	%r14, %r15
	andn	%r10, %r11, %r14
	xorq	%r9, %r14
	movq	%r14, 8(%rsp)
	andn	%rax, %r10, %r14
	xorq	%r11, %r14
	andn	%r13, %rax, %r11
	xorq	%r10, %r11
	andn	%r9, %r13, %r13
	movq	24(%rsp), %r10
	xorq	%rbx, %r8
	movq	%r11, 104(%rsp)
	movq	%r13, %r11
	rorx	$19, %r8, %r8
	xorq	%r12, %rdi
	xorq	%rax, %r11
	xorq	%rbp, %r10
	movq	%r14, 72(%rsp)
	xorq	%rbp, %rsi
	movq	128(%rsp), %r9
	rorx	$61, %r10, %r10
	rorx	$3, %rdi, %rdi
	rorx	$46, %rsi, %rsi
	movq	%r11, 112(%rsp)
	xorq	%rcx, %r9
	rorx	$36, %r9, %rax
	movq	168(%rsp), %r9
	xorq	%rdx, %r9
	rorx	$44, %r9, %r9
	andn	%r10, %r9, %r11
	xorq	%rax, %r11
	movq	%r11, %r14
	andn	%r8, %r10, %r11
	xorq	%r9, %r11
	movq	%r11, 24(%rsp)
	andn	%rdi, %r8, %r11
	xorq	%r10, %r11
	andn	%rax, %rdi, %r10
	andn	%r9, %rax, %rax
	xorq	%r8, %r10
	movq	%rax, %r8
	movq	88(%rsp), %r9
	xorq	%rdi, %r8
	movq	16(%rsp), %rax
	movq	96(%rsp), %rdi
	movq	%r10, 152(%rsp)
	movq	%r8, 168(%rsp)
	movq	64(%rsp), %r8
	xorq	%rcx, %r9
	xorq	%rbx, %rax
	xorq	%r12, %rdi
	rorx	$39, %r9, %r9
	movq	%r11, 128(%rsp)
	rorx	$58, %rdi, %rdi
	xorq	%rdx, %r8
	andn	%r9, %rdi, %r10
	rorx	$63, %rax, %rax
	xorq	%rax, %r10
	rorx	$56, %r8, %r8
	andn	%rsi, %r8, %r11
	xorq	%r9, %r11
	movq	%r10, 16(%rsp)
	andn	%r8, %r9, %r10
	andn	%rax, %rsi, %r9
	xorq	%rdi, %r10
	andn	%rdi, %rax, %rax
	movq	%rax, %rdi
	xorq	%r8, %r9
	movq	%r10, 64(%rsp)
	xorq	%rsi, %rdi
	movq	%r9, 88(%rsp)
	movq	%rdi, 96(%rsp)
	movq	176(%rsp), %rdi
	movq	80(%rsp), %r10
	movq	144(%rsp), %rax
	movq	%r14, 176(%rsp)
	movq	56(%rsp), %r9
	movq	48(%rsp), %rsi
	xorq	%rdx, %rax
	xorq	%rbp, %rdi
	xorq	%rbx, %r10
	rorx	$28, %rdi, %rdi
	rorx	$54, %r10, %r10
	xorq	%r12, %r9
	andn	%r10, %rdi, %r8
	xorq	%rcx, %rsi
	rorx	$37, %rax, %rax
	xorq	%rax, %r8
	rorx	$49, %r9, %r9
	rorx	$8, %rsi, %rsi
	movq	%r8, 48(%rsp)
	andn	%rsi, %r9, %r13
	xorq	%r10, %r13
	andn	%r9, %r10, %r8
	andn	%rax, %rsi, %r10
	andn	%rdi, %rax, %rax
	xorq	%rsi, %rax
	movq	%rax, 80(%rsp)
	movq	120(%rsp), %rax
	xorq	%rdi, %r8
	xorq	%r9, %r10
	movq	160(%rsp), %rsi
	movq	%r13, 56(%rsp)
	xorq	%r12, %rax
	movq	136(%rsp), %r12
	movq	48(%rsp), %r13
	xorq	%rsi, %rcx
	movq	40(%rsp), %rsi
	rorx	$2, %rax, %rax
	xorq	%rdx, %r12
	movq	32(%rsp), %rdx
	rorx	$9, %rcx, %rcx
	xorq	%rbp, %rsi
	rorx	$25, %r12, %r12
	movq	64(%rsp), %rbp
	xorq	%rbx, %rdx
	rorx	$23, %rsi, %r9
	andn	%r9, %r12, %rdi
	xorq	%rcx, %rdi
	rorx	$62, %rdx, %rdx
	andn	%rax, %rdx, %rbx
	xorq	%r9, %rbx
	andn	%r12, %rcx, %rsi
	movq	%rdi, 32(%rsp)
	xorq	%rax, %rsi
	andn	%rdx, %r9, %rdi
	andn	%rcx, %rax, %rax
	movq	%rbx, 40(%rsp)
	xorq	%rdx, %rax
	movq	16(%rsp), %rbx
	movq	%r14, %rdx
	xorq	%r15, %rdx
	xorq	%r12, %rdi
	movq	24(%rsp), %r12
	movq	32(%rsp), %rcx
	xorq	%rbx, %rdx
	movq	8(%rsp), %rbx
	movq	104(%rsp), %r9
	xorq	%r13, %rdx
	movq	72(%rsp), %r13
	xorq	%r12, %rbx
	movq	152(%rsp), %r12
	xorq	%rsi, %rdx
	movq	%rbx, %r14
	xorq	%rbp, %r14
	xorq	%r12, %r9
	movq	88(%rsp), %r12
	movq	40(%rsp), %rbp
	xorq	%r8, %r14
	xorq	%rcx, %r14
	movq	128(%rsp), %rcx
	xorq	%r12, %r9
	xorq	%r10, %r9
	xorq	%rcx, %r13
	movq	56(%rsp), %rcx
	xorq	%rbp, %r9
	movq	96(%rsp), %rbp
	xorq	%r11, %r13
	rorx	$63, %r9, %r12
	xorq	%r14, %r12
	xorq	%rcx, %r13
	movq	168(%rsp), %rcx
	xorq	%r12, %r11
	xorq	%rdi, %r13
	rorx	$21, %r11, %r11
	xorq	%rbp, %rcx
	movq	112(%rsp), %rbp
	movq	80(%rsp), %rbx
	xorq	%rbp, %rcx
	rorx	$63, %r14, %rbp
	movq	(%rsp), %r14
	xorq	%rbx, %rcx
	rorx	$63, %r13, %rbx
	xorq	%rdx, %rbx
	rorx	$63, %rdx, %rdx
	xorq	%rax, %rcx
	xorq	%r9, %rdx
	xorq	%rcx, %rbp
	rorx	$63, %rcx, %rcx
	xorq	%r13, %rcx
	xorq	%rdx, %rax
	xorq	%rbp, %r15
	xorq	%rcx, %r10
	rorx	$50, %rax, %rax
	movq	%r15, %r13
	movq	24(%rsp), %r15
	rorx	$43, %r10, %r10
	xorq	%rbx, %r15
	rorx	$20, %r15, %r9
	andn	%r11, %r9, %r15
	movq	%r15, 24(%rsp)
	movq	48(%r14), %r15
	xorq	%r13, %r15
	movq	%r15, %r14
	movq	24(%rsp), %r15
	xorq	%r14, %r15
	andn	%r10, %r11, %r14
	xorq	%r9, %r14
	xorq	%rbx, %r8
	movq	%r14, 24(%rsp)
	andn	%rax, %r10, %r14
	xorq	%r11, %r14
	andn	%r13, %rax, %r11
	andn	%r9, %r13, %r13
	xorq	%r10, %r11
	rorx	$19, %r8, %r8
	xorq	%r12, %rdi
	movq	104(%rsp), %r9
	movq	%r11, 136(%rsp)
	movq	%r13, %r11
	rorx	$3, %rdi, %rdi
	xorq	%rax, %r11
	movq	16(%rsp), %r10
	movq	%r14, 120(%rsp)
	xorq	%rbp, %rsi
	xorq	%rcx, %r9
	movq	%r11, 144(%rsp)
	rorx	$46, %rsi, %rsi
	rorx	$36, %r9, %rax
	movq	168(%rsp), %r9
	xorq	%rbp, %r10
	rorx	$61, %r10, %r10
	xorq	%rdx, %r9
	rorx	$44, %r9, %r9
	andn	%r10, %r9, %r11
	xorq	%rax, %r11
	movq	%r11, %r14
	andn	%r8, %r10, %r11
	xorq	%r9, %r11
	movq	%r11, 16(%rsp)
	andn	%rdi, %r8, %r11
	xorq	%r10, %r11
	andn	%rax, %rdi, %r10
	andn	%r9, %rax, %rax
	xorq	%r8, %r10
	movq	%rax, %r8
	movq	88(%rsp), %r9
	xorq	%rdi, %r8
	movq	8(%rsp), %rax
	movq	%r11, 104(%rsp)
	movq	128(%rsp), %rdi
	movq	%r8, 168(%rsp)
	xorq	%rcx, %r9
	movq	80(%rsp), %r8
	xorq	%rbx, %rax
	rorx	$39, %r9, %r9
	movq	%r10, 160(%rsp)
	xorq	%r12, %rdi
	rorx	$63, %rax, %rax
	rorx	$58, %rdi, %rdi
	xorq	%rdx, %r8
	andn	%r9, %rdi, %r10
	xorq	%rax, %r10
	rorx	$56, %r8, %r8
	movq	%r10, 8(%rsp)
	andn	%rsi, %r8, %r11
	andn	%r8, %r9, %r10
	xorq	%rdi, %r10
	xorq	%r9, %r11
	andn	%rax, %rsi, %r9
	andn	%rdi, %rax, %rax
	movq	%rax, %rdi
	xorq	%r8, %r9
	movq	%r10, 80(%rsp)
	movq	64(%rsp), %r10
	xorq	%rsi, %rdi
	movq	112(%rsp), %rsi
	movq	%r9, 88(%rsp)
	movq	%rdi, 128(%rsp)
	movq	56(%rsp), %r9
	xorq	%rbx, %r10
	xorq	%rdx, %rsi
	movq	176(%rsp), %rdi
	rorx	$54, %r10, %r10
	rorx	$37, %rsi, %rax
	movq	40(%rsp), %rsi
	xorq	%r12, %r9
	xorq	%rbp, %rdi
	rorx	$49, %r9, %r9
	rorx	$28, %rdi, %rdi
	xorq	%rcx, %rsi
	andn	%r10, %rdi, %r8
	xorq	%rax, %r8
	rorx	$8, %rsi, %rsi
	movq	%r8, 40(%rsp)
	andn	%rsi, %r9, %r13
	xorq	%r10, %r13
	andn	%r9, %r10, %r8
	andn	%rax, %rsi, %r10
	andn	%rdi, %rax, %rax
	xorq	%rsi, %rax
	movq	%r13, 56(%rsp)
	xorq	%rdi, %r8
	xorq	%r9, %r10
	movq	%rax, 64(%rsp)
	movq	72(%rsp), %rax
	movq	152(%rsp), %rsi
	movq	%r14, 176(%rsp)
	xorq	%r12, %rax
	movq	96(%rsp), %r12
	movq	40(%rsp), %r13
	xorq	%rsi, %rcx
	movq	48(%rsp), %rsi
	rorx	$2, %rax, %rax
	xorq	%rdx, %r12
	movq	32(%rsp), %rdx
	rorx	$9, %rcx, %rcx
	xorq	%rbp, %rsi
	rorx	$25, %r12, %r12
	movq	80(%rsp), %rbp
	rorx	$23, %rsi, %r9
	xorq	%rbx, %rdx
	andn	%r9, %r12, %rdi
	xorq	%rcx, %rdi
	rorx	$62, %rdx, %rdx
	andn	%r12, %rcx, %rsi
	movq	%rdi, 32(%rsp)
	xorq	%rax, %rsi
	andn	%rdx, %r9, %rdi
	andn	%rax, %rdx, %rbx
	xorq	%r12, %rdi
	xorq	%r9, %rbx
	movq	%rbx, 48(%rsp)
	andn	%rcx, %rax, %rax
	movq	8(%rsp), %rbx
	xorq	%rdx, %rax
	movq	%r14, %rdx
	movq	16(%rsp), %r12
	movq	32(%rsp), %rcx
	xorq	%r15, %rdx
	movq	136(%rsp), %r9
	xorq	%rbx, %rdx
	movq	24(%rsp), %rbx
	xorq	%r13, %rdx
	movq	120(%rsp), %r13
	xorq	%r12, %rbx
	movq	160(%rsp), %r12
	xorq	%rsi, %rdx
	movq	%rbx, %r14
	movq	64(%rsp), %rbx
	xorq	%rbp, %r14
	xorq	%r12, %r9
	movq	88(%rsp), %r12
	movq	48(%rsp), %rbp
	xorq	%r8, %r14
	xorq	%rcx, %r14
	movq	104(%rsp), %rcx
	xorq	%r12, %r9
	xorq	%r10, %r9
	xorq	%rcx, %r13
	movq	56(%rsp), %rcx
	xorq	%rbp, %r9
	movq	128(%rsp), %rbp
	xorq	%r11, %r13
	rorx	$63, %r9, %r12
	xorq	%r14, %r12
	xorq	%rcx, %r13
	movq	168(%rsp), %rcx
	xorq	%r12, %r11
	xorq	%rdi, %r13
	rorx	$21, %r11, %r11
	xorq	%rbp, %rcx
	movq	144(%rsp), %rbp
	xorq	%rbp, %rcx
	rorx	$63, %r14, %rbp
	movq	(%rsp), %r14
	xorq	%rbx, %rcx
	rorx	$63, %r13, %rbx
	xorq	%rdx, %rbx
	rorx	$63, %rdx, %rdx
	xorq	%rax, %rcx
	xorq	%r9, %rdx
	xorq	%rcx, %rbp
	rorx	$63, %rcx, %rcx
	xorq	%r13, %rcx
	xorq	%rbp, %r15
	xorq	%rcx, %r10
	movq	%r15, %r13
	movq	16(%rsp), %r15
	rorx	$43, %r10, %r10
	xorq	%rbx, %r15
	xorq	%rdx, %rax
	xorq	%rbx, %r8
	xorq	%r12, %rdi
	rorx	$20, %r15, %r9
	andn	%r11, %r9, %r15
	movq	%r15, 16(%rsp)
	movq	56(%r14), %r15
	rorx	$50, %rax, %rax
	rorx	$19, %r8, %r8
	rorx	$3, %rdi, %rdi
	xorq	%rbp, %rsi
	xorq	%r13, %r15
	rorx	$46, %rsi, %rsi
	movq	%r15, %r14
	movq	16(%rsp), %r15
	xorq	%r14, %r15
	andn	%r10, %r11, %r14
	xorq	%r9, %r14
	movq	%r14, 16(%rsp)
	andn	%rax, %r10, %r14
	xorq	%r11, %r14
	andn	%r13, %rax, %r11
	xorq	%r10, %r11
	andn	%r9, %r13, %r13
	movq	%r14, 72(%rsp)
	movq	%r11, 96(%rsp)
	movq	136(%rsp), %r9
	movq	%r13, %r11
	xorq	%rax, %r11
	movq	8(%rsp), %r10
	xorq	%rcx, %r9
	movq	%r11, 112(%rsp)
	rorx	$36, %r9, %rax
	movq	168(%rsp), %r9
	xorq	%rbp, %r10
	rorx	$61, %r10, %r10
	xorq	%rdx, %r9
	rorx	$44, %r9, %r9
	andn	%r10, %r9, %r11
	xorq	%rax, %r11
	movq	%r11, %r14
	andn	%r8, %r10, %r11
	xorq	%r9, %r11
	movq	%r11, 8(%rsp)
	andn	%rdi, %r8, %r11
	xorq	%r10, %r11
	andn	%rax, %rdi, %r10
	andn	%r9, %rax, %rax
	xorq	%r8, %r10
	movq	%rax, %r8
	movq	88(%rsp), %r9
	xorq	%rdi, %r8
	movq	24(%rsp), %rax
	movq	104(%rsp), %rdi
	movq	%r10, 152(%rsp)
	movq	%r8, 168(%rsp)
	movq	64(%rsp), %r8
	xorq	%rcx, %r9
	xorq	%rbx, %rax
	xorq	%r12, %rdi
	rorx	$39, %r9, %r9
	movq	%r11, 136(%rsp)
	rorx	$58, %rdi, %rdi
	xorq	%rdx, %r8
	rorx	$63, %rax, %rax
	andn	%r9, %rdi, %r10
	xorq	%rax, %r10
	rorx	$56, %r8, %r8
	andn	%rsi, %r8, %r11
	xorq	%r9, %r11
	movq	%r10, 24(%rsp)
	andn	%r8, %r9, %r10
	andn	%rax, %rsi, %r9
	xorq	%rdi, %r10
	andn	%rdi, %rax, %rax
	movq	%rax, %rdi
	xorq	%r8, %r9
	movq	%r10, 64(%rsp)
	xorq	%rsi, %rdi
	movq	144(%rsp), %rsi
	movq	80(%rsp), %r10
	movq	%r9, 88(%rsp)
	movq	%rdi, 104(%rsp)
	movq	176(%rsp), %rdi
	xorq	%rdx, %rsi
	movq	56(%rsp), %r9
	xorq	%rbx, %r10
	movq	%r14, 176(%rsp)
	rorx	$37, %rsi, %rax
	movq	48(%rsp), %rsi
	xorq	%rbp, %rdi
	rorx	$54, %r10, %r10
	rorx	$28, %rdi, %rdi
	xorq	%r12, %r9
	andn	%r10, %rdi, %r8
	xorq	%rax, %r8
	xorq	%rcx, %rsi
	rorx	$49, %r9, %r9
	movq	%r8, 48(%rsp)
	andn	%r9, %r10, %r8
	rorx	$8, %rsi, %rsi
	andn	%rsi, %r9, %r13
	xorq	%r10, %r13
	andn	%rax, %rsi, %r10
	andn	%rdi, %rax, %rax
	xorq	%rsi, %rax
	xorq	%r9, %r10
	movq	160(%rsp), %rsi
	movq	%rax, 80(%rsp)
	movq	120(%rsp), %rax
	xorq	%rdi, %r8
	xorq	%rsi, %rcx
	movq	40(%rsp), %rsi
	movq	%r13, 56(%rsp)
	xorq	%r12, %rax
	movq	128(%rsp), %r12
	rorx	$9, %rcx, %rcx
	xorq	%rbp, %rsi
	rorx	$2, %rax, %rax
	xorq	%rdx, %r12
	movq	32(%rsp), %rdx
	rorx	$23, %rsi, %r9
	rorx	$25, %r12, %r12
	andn	%r12, %rcx, %rsi
	xorq	%rax, %rsi
	xorq	%rbx, %rdx
	andn	%r9, %r12, %rdi
	xorq	%rcx, %rdi
	rorx	$62, %rdx, %rdx
	andn	%rax, %rdx, %rbx
	xorq	%r9, %rbx
	andn	%rcx, %rax, %rax
	movq	%rdi, 32(%rsp)
	xorq	%rdx, %rax
	andn	%rdx, %r9, %rdi
	movq	%r14, %rdx
	movq	%rbx, 40(%rsp)
	movq	24(%rsp), %rbx
	xorq	%r15, %rdx
	xorq	%r12, %rdi
	movq	8(%rsp), %r12
	movq	64(%rsp), %rbp
	xorq	%rbx, %rdx
	movq	16(%rsp), %rbx
	movq	48(%rsp), %r13
	movq	32(%rsp), %rcx
	movq	96(%rsp), %r9
	xorq	%r12, %rbx
	movq	152(%rsp), %r12
	xorq	%r13, %rdx
	movq	72(%rsp), %r13
	movq	%rbx, %r14
	movq	80(%rsp), %rbx
	xorq	%rsi, %rdx
	xorq	%rbp, %r14
	xorq	%r12, %r9
	movq	88(%rsp), %r12
	movq	40(%rsp), %rbp
	xorq	%r8, %r14
	xorq	%rcx, %r14
	movq	136(%rsp), %rcx
	xorq	%r12, %r9
	xorq	%r10, %r9
	xorq	%rcx, %r13
	movq	56(%rsp), %rcx
	xorq	%rbp, %r9
	movq	104(%rsp), %rbp
	xorq	%r11, %r13
	rorx	$63, %r9, %r12
	xorq	%r14, %r12
	xorq	%rcx, %r13
	movq	168(%rsp), %rcx
	xorq	%rdi, %r13
	xorq	%rbp, %rcx
	movq	112(%rsp), %rbp
	xorq	%rbp, %rcx
	rorx	$63, %r14, %rbp
	movq	(%rsp), %r14
	xorq	%rbx, %rcx
	rorx	$63, %r13, %rbx
	xorq	%rdx, %rbx
	rorx	$63, %rdx, %rdx
	xorq	%rax, %rcx
	xorq	%rcx, %rbp
	rorx	$63, %rcx, %rcx
	xorq	%r13, %rcx
	xorq	%r9, %rdx
	xorq	%rbp, %r15
	xorq	%r12, %r11
	xorq	%rcx, %r10
	xorq	%rdx, %rax
	movq	%r15, %r13
	movq	8(%rsp), %r15
	rorx	$21, %r11, %r11
	rorx	$43, %r10, %r10
	rorx	$50, %rax, %rax
	xorq	%rbx, %r8
	xorq	%r12, %rdi
	xorq	%rbx, %r15
	rorx	$19, %r8, %r8
	rorx	$3, %rdi, %rdi
	rorx	$20, %r15, %r9
	andn	%r11, %r9, %r15
	movq	%r15, 8(%rsp)
	movq	64(%r14), %r15
	xorq	%r13, %r15
	movq	%r15, %r14
	movq	8(%rsp), %r15
	xorq	%r14, %r15
	andn	%r10, %r11, %r14
	xorq	%r9, %r14
	movq	%r14, 8(%rsp)
	andn	%rax, %r10, %r14
	xorq	%r11, %r14
	andn	%r13, %rax, %r11
	andn	%r9, %r13, %r13
	movq	96(%rsp), %r9
	xorq	%r10, %r11
	movq	24(%rsp), %r10
	movq	%r11, 128(%rsp)
	movq	%r13, %r11
	xorq	%rcx, %r9
	xorq	%rax, %r11
	xorq	%rbp, %r10
	movq	%r14, 120(%rsp)
	rorx	$36, %r9, %rax
	movq	168(%rsp), %r9
	rorx	$61, %r10, %r10
	movq	%r11, 144(%rsp)
	xorq	%rdx, %r9
	rorx	$44, %r9, %r9
	andn	%r10, %r9, %r11
	xorq	%rax, %r11
	movq	%r11, %r14
	andn	%r8, %r10, %r11
	xorq	%r9, %r11
	movq	%r11, 24(%rsp)
	andn	%rdi, %r8, %r11
	xorq	%r10, %r11
	andn	%rax, %rdi, %r10
	andn	%r9, %rax, %rax
	xorq	%r8, %r10
	movq	%rax, %r8
	movq	%r11, 96(%rsp)
	xorq	%rdi, %r8
	movq	%r10, 160(%rsp)
	movq	%r8, 168(%rsp)
	movq	16(%rsp), %rax
	movq	136(%rsp), %rdi
	movq	88(%rsp), %r9
	movq	80(%rsp), %r8
	xorq	%rbx, %rax
	xorq	%rbp, %rsi
	xorq	%r12, %rdi
	xorq	%rcx, %r9
	rorx	$63, %rax, %rax
	rorx	$46, %rsi, %rsi
	rorx	$58, %rdi, %rdi
	rorx	$39, %r9, %r9
	xorq	%rdx, %r8
	andn	%r9, %rdi, %r10
	xorq	%rax, %r10
	rorx	$56, %r8, %r8
	andn	%rsi, %r8, %r11
	xorq	%r9, %r11
	movq	%r10, 16(%rsp)
	andn	%r8, %r9, %r10
	andn	%rax, %rsi, %r9
	xorq	%rdi, %r10
	andn	%rdi, %rax, %rax
	movq	%rax, %rdi
	xorq	%r8, %r9
	movq	%r10, 80(%rsp)
	xorq	%rsi, %rdi
	movq	112(%rsp), %rsi
	movq	64(%rsp), %r10
	movq	%r9, 88(%rsp)
	movq	%rdi, 136(%rsp)
	movq	176(%rsp), %rdi
	xorq	%rdx, %rsi
	movq	56(%rsp), %r9
	xorq	%rbx, %r10
	movq	%r14, 176(%rsp)
	rorx	$37, %rsi, %rax
	movq	40(%rsp), %rsi
	xorq	%rbp, %rdi
	rorx	$54, %r10, %r10
	rorx	$28, %rdi, %rdi
	xorq	%r12, %r9
	andn	%r10, %rdi, %r8
	xorq	%rax, %r8
	xorq	%rcx, %rsi
	rorx	$49, %r9, %r9
	movq	%r8, 40(%rsp)
	andn	%r9, %r10, %r8
	rorx	$8, %rsi, %rsi
	andn	%rsi, %r9, %r13
	xorq	%r10, %r13
	andn	%rax, %rsi, %r10
	andn	%rdi, %rax, %rax
	xorq	%rsi, %rax
	xorq	%rdi, %r8
	movq	152(%rsp), %rsi
	movq	%rax, 64(%rsp)
	movq	72(%rsp), %rax
	xorq	%r9, %r10
	xorq	%rsi, %rcx
	movq	48(%rsp), %rsi
	movq	%r13, 56(%rsp)
	xorq	%r12, %rax
	movq	104(%rsp), %r12
	rorx	$9, %rcx, %rcx
	movq	40(%rsp), %r13
	rorx	$2, %rax, %rax
	xorq	%rdx, %r12
	movq	32(%rsp), %rdx
	xorq	%rbp, %rsi
	movq	80(%rsp), %rbp
	rorx	$23, %rsi, %r9
	rorx	$25, %r12, %r12
	andn	%r9, %r12, %rdi
	xorq	%rcx, %rdi
	xorq	%rbx, %rdx
	andn	%r12, %rcx, %rsi
	movq	%rdi, 32(%rsp)
	xorq	%rax, %rsi
	rorx	$62, %rdx, %rdx
	andn	%rax, %rdx, %rbx
	xorq	%r9, %rbx
	andn	%rdx, %r9, %rdi
	andn	%rcx, %rax, %rax
	movq	%rbx, 48(%rsp)
	xorq	%rdx, %rax
	movq	16(%rsp), %rbx
	movq	%r14, %rdx
	xorq	%r12, %rdi
	movq	24(%rsp), %r12
	movq	32(%rsp), %rcx
	xorq	%r15, %rdx
	xorq	%rbx, %rdx
	movq	8(%rsp), %rbx
	xorq	%r13, %rdx
	movq	120(%rsp), %r13
	xorq	%r12, %rbx
	xorq	%rsi, %rdx
	movq	%rbx, %r14
	xorq	%rbp, %r14
	xorq	%r8, %r14
	xorq	%rcx, %r14
	movq	96(%rsp), %rcx
	xorq	%rcx, %r13
	movq	56(%rsp), %rcx
	movq	128(%rsp), %r9
	movq	160(%rsp), %r12
	movq	48(%rsp), %rbp
	xorq	%r11, %r13
	xorq	%rcx, %r13
	movq	168(%rsp), %rcx
	movq	64(%rsp), %rbx
	xorq	%r12, %r9
	movq	88(%rsp), %r12
	xorq	%rdi, %r13
	xorq	%r12, %r9
	xorq	%r10, %r9
	xorq	%rbp, %r9
	movq	136(%rsp), %rbp
	rorx	$63, %r9, %r12
	xorq	%rbp, %rcx
	movq	144(%rsp), %rbp
	xorq	%rbp, %rcx
	rorx	$63, %r14, %rbp
	xorq	%rbx, %rcx
	rorx	$63, %r13, %rbx
	xorq	%rax, %rcx
	xorq	%rdx, %rbx
	xorq	%r14, %r12
	movq	(%rsp), %r14
	xorq	%rcx, %rbp
	rorx	$63, %rcx, %rcx
	xorq	%r13, %rcx
	xorq	%r12, %r11
	xorq	%rbp, %r15
	rorx	$21, %r11, %r11
	xorq	%rcx, %r10
	xorq	%rbx, %r8
	movq	%r15, %r13
	movq	24(%rsp), %r15
	rorx	$63, %rdx, %rdx
	xorq	%r9, %rdx
	rorx	$43, %r10, %r10
	xorq	%rdx, %rax
	rorx	$19, %r8, %r8
	xorq	%r12, %rdi
	xorq	%rbx, %r15
	rorx	$50, %rax, %rax
	rorx	$3, %rdi, %rdi
	rorx	$20, %r15, %r9
	andn	%r11, %r9, %r15
	movq	%r15, 24(%rsp)
	movq	72(%r14), %r15
	xorq	%r13, %r15
	movq	%r15, %r14
	movq	24(%rsp), %r15
	xorq	%r14, %r15
	andn	%r10, %r11, %r14
	xorq	%r9, %r14
	movq	%r14, 24(%rsp)
	andn	%rax, %r10, %r14
	xorq	%r11, %r14
	andn	%r13, %rax, %r11
	andn	%r9, %r13, %r13
	movq	128(%rsp), %r9
	xorq	%r10, %r11
	movq	16(%rsp), %r10
	movq	%r11, 104(%rsp)
	movq	%r13, %r11
	xorq	%rcx, %r9
	xorq	%rax, %r11
	xorq	%rbp, %r10
	movq	%r14, 72(%rsp)
	rorx	$36, %r9, %rax
	movq	168(%rsp), %r9
	rorx	$61, %r10, %r10
	movq	%r11, 112(%rsp)
	xorq	%rdx, %r9
	rorx	$44, %r9, %r9
	andn	%r10, %r9, %r11
	xorq	%rax, %r11
	movq	%r11, %r14
	andn	%r8, %r10, %r11
	xorq	%r9, %r11
	movq	%r11, 16(%rsp)
	andn	%rdi, %r8, %r11
	xorq	%r10, %r11
	andn	%rax, %rdi, %r10
	andn	%r9, %rax, %rax
	xorq	%r8, %r10
	movq	%rax, %r8
	movq	88(%rsp), %r9
	xorq	%rdi, %r8
	movq	8(%rsp), %rax
	movq	96(%rsp), %rdi
	xorq	%rbp, %rsi
	movq	%r8, 168(%rsp)
	movq	64(%rsp), %r8
	xorq	%rcx, %r9
	rorx	$46, %rsi, %rsi
	xorq	%rbx, %rax
	xorq	%r12, %rdi
	rorx	$39, %r9, %r9
	movq	%r10, 152(%rsp)
	rorx	$58, %rdi, %rdi
	xorq	%rdx, %r8
	andn	%r9, %rdi, %r10
	rorx	$63, %rax, %rax
	xorq	%rax, %r10
	rorx	$56, %r8, %r8
	movq	%r11, 128(%rsp)
	andn	%rsi, %r8, %r11
	movq	%r10, 8(%rsp)
	xorq	%r9, %r11
	andn	%r8, %r9, %r10
	andn	%rax, %rsi, %r9
	xorq	%rdi, %r10
	andn	%rdi, %rax, %rax
	movq	%rax, %rdi
	xorq	%r8, %r9
	xorq	%rsi, %rdi
	movq	%r10, 64(%rsp)
	movq	%r9, 88(%rsp)
	movq	%rdi, 96(%rsp)
	movq	144(%rsp), %rsi
	movq	80(%rsp), %r10
	movq	176(%rsp), %rdi
	movq	%r14, 192(%rsp)
	xorq	%rdx, %rsi
	movq	56(%rsp), %r9
	rorx	$37, %rsi, %rax
	movq	48(%rsp), %rsi
	xorq	%rbp, %rdi
	xorq	%rbx, %r10
	rorx	$28, %rdi, %rdi
	rorx	$54, %r10, %r10
	xorq	%r12, %r9
	andn	%r10, %rdi, %r8
	xorq	%rcx, %rsi
	xorq	%rax, %r8
	rorx	$49, %r9, %r9
	rorx	$8, %rsi, %rsi
	movq	%r8, 48(%rsp)
	andn	%rsi, %r9, %r13
	xorq	%r10, %r13
	andn	%r9, %r10, %r8
	andn	%rax, %rsi, %r10
	xorq	%rdi, %r8
	xorq	%r9, %r10
	andn	%rdi, %rax, %rax
	xorq	%rsi, %rax
	movq	160(%rsp), %rsi
	movq	%r13, 56(%rsp)
	movq	%rax, 80(%rsp)
	movq	120(%rsp), %rax
	xorq	%rsi, %rcx
	movq	40(%rsp), %rsi
	movq	48(%rsp), %r13
	xorq	%r12, %rax
	movq	136(%rsp), %r12
	rorx	$9, %rcx, %rcx
	xorq	%rbp, %rsi
	rorx	$2, %rax, %rax
	movq	64(%rsp), %rbp
	xorq	%rdx, %r12
	movq	32(%rsp), %rdx
	rorx	$23, %rsi, %r9
	rorx	$25, %r12, %r12
	andn	%r9, %r12, %rdi
	xorq	%rcx, %rdi
	andn	%r12, %rcx, %rsi
	xorq	%rbx, %rdx
	xorq	%rax, %rsi
	movq	%rdi, 32(%rsp)
	rorx	$62, %rdx, %rdx
	andn	%rax, %rdx, %rbx
	xorq	%r9, %rbx
	andn	%rdx, %r9, %rdi
	movq	%rbx, 40(%rsp)
	andn	%rcx, %rax, %rax
	xorq	%rdx, %rax
	movq	8(%rsp), %rbx
	movq	%r14, %rdx
	xorq	%r12, %rdi
	movq	16(%rsp), %r12
	movq	32(%rsp), %rcx
	xorq	%r15, %rdx
	movq	104(%rsp), %r9
	xorq	%rbx, %rdx
	movq	24(%rsp), %rbx
	xorq	%r13, %rdx
	movq	72(%rsp), %r13
	xorq	%r12, %rbx
	movq	152(%rsp), %r12
	xorq	%rsi, %rdx
	movq	%rbx, %r14
	xorq	%rbp, %r14
	xorq	%r12, %r9
	movq	88(%rsp), %r12
	movq	40(%rsp), %rbp
	xorq	%r8, %r14
	xorq	%rcx, %r14
	movq	128(%rsp), %rcx
	xorq	%r12, %r9
	xorq	%rcx, %r13
	movq	56(%rsp), %rcx
	xorq	%r11, %r13
	xorq	%rcx, %r13
	movq	168(%rsp), %rcx
	xorq	%rdi, %r13
	xorq	%r10, %r9
	xorq	%rbp, %r9
	movq	96(%rsp), %rbp
	rorx	$63, %r9, %r12
	xorq	%r14, %r12
	xorq	%rbp, %rcx
	movq	112(%rsp), %rbp
	movq	80(%rsp), %rbx
	xorq	%r12, %r11
	rorx	$21, %r11, %r11
	xorq	%r12, %rdi
	xorq	%rbp, %rcx
	rorx	$63, %r14, %rbp
	movq	(%rsp), %r14
	rorx	$3, %rdi, %rdi
	xorq	%rbx, %rcx
	rorx	$63, %r13, %rbx
	xorq	%rdx, %rbx
	rorx	$63, %rdx, %rdx
	xorq	%rax, %rcx
	xorq	%r9, %rdx
	xorq	%rbx, %r8
	xorq	%rcx, %rbp
	rorx	$63, %rcx, %rcx
	xorq	%r13, %rcx
	xorq	%rdx, %rax
	xorq	%rbp, %r15
	xorq	%rcx, %r10
	rorx	$50, %rax, %rax
	rorx	$19, %r8, %r8
	movq	%r15, %r13
	movq	16(%rsp), %r15
	rorx	$43, %r10, %r10
	xorq	%rbx, %r15
	rorx	$20, %r15, %r9
	andn	%r11, %r9, %r15
	movq	%r15, 16(%rsp)
	movq	80(%r14), %r15
	xorq	%r13, %r15
	movq	%r15, %r14
	movq	16(%rsp), %r15
	xorq	%r14, %r15
	andn	%r10, %r11, %r14
	xorq	%r9, %r14
	movq	%r14, 120(%rsp)
	andn	%rax, %r10, %r14
	xorq	%r11, %r14
	andn	%r13, %rax, %r11
	andn	%r9, %r13, %r13
	movq	104(%rsp), %r9
	xorq	%rax, %r13
	xorq	%r10, %r11
	movq	8(%rsp), %r10
	movq	%r11, 144(%rsp)
	xorq	%rcx, %r9
	movq	%r14, 136(%rsp)
	rorx	$36, %r9, %rax
	movq	168(%rsp), %r9
	xorq	%rbp, %r10
	movq	%r13, 160(%rsp)
	rorx	$61, %r10, %r10
	xorq	%rdx, %r9
	rorx	$44, %r9, %r9
	andn	%r10, %r9, %r11
	xorq	%rax, %r11
	xorq	%rbp, %rsi
	movq	%r11, %r14
	andn	%r8, %r10, %r11
	xorq	%r9, %r11
	rorx	$46, %rsi, %rsi
	movq	%r11, 8(%rsp)
	andn	%rdi, %r8, %r11
	xorq	%r10, %r11
	andn	%rax, %rdi, %r10
	andn	%r9, %rax, %rax
	xorq	%r8, %r10
	movq	%rax, %r8
	movq	88(%rsp), %r9
	xorq	%rdi, %r8
	movq	24(%rsp), %rax
	movq	%r11, 104(%rsp)
	movq	128(%rsp), %rdi
	movq	%r8, 176(%rsp)
	xorq	%rcx, %r9
	movq	80(%rsp), %r8
	xorq	%rbx, %rax
	rorx	$39, %r9, %r9
	movq	%r10, 168(%rsp)
	xorq	%r12, %rdi
	rorx	$63, %rax, %rax
	rorx	$58, %rdi, %rdi
	xorq	%rdx, %r8
	andn	%r9, %rdi, %r10
	xorq	%rax, %r10
	rorx	$56, %r8, %r8
	movq	%r10, 80(%rsp)
	andn	%rsi, %r8, %r11
	xorq	%r9, %r11
	andn	%r8, %r9, %r10
	andn	%rax, %rsi, %r9
	xorq	%rdi, %r10
	andn	%rdi, %rax, %rax
	movq	%rax, %rdi
	xorq	%r8, %r9
	movq	%r10, 128(%rsp)
	xorq	%rsi, %rdi
	movq	112(%rsp), %rsi
	movq	%r9, 88(%rsp)
	movq	%rdi, 184(%rsp)
	movq	64(%rsp), %r9
	xorq	%rdx, %rsi
	movq	192(%rsp), %rdi
	rorx	$37, %rsi, %rax
	movq	56(%rsp), %rsi
	xorq	%rbx, %r9
	xorq	%rbp, %rdi
	rorx	$54, %r9, %r9
	xorq	%r12, %rsi
	rorx	$28, %rdi, %rdi
	andn	%r9, %rdi, %r8
	xorq	%rax, %r8
	rorx	$49, %rsi, %r10
	movq	40(%rsp), %rsi
	movq	%r8, 192(%rsp)
	xorq	%rcx, %rsi
	andn	%r10, %r9, %r8
	xorq	%rdi, %r8
	rorx	$8, %rsi, %rsi
	andn	%rsi, %r10, %r13
	xorq	%r9, %r13
	andn	%rax, %rsi, %r9
	andn	%rdi, %rax, %rax
	xorq	%rsi, %rax
	xorq	%r10, %r9
	movq	%rax, 112(%rsp)
	movq	72(%rsp), %rax
	movq	152(%rsp), %rsi
	movq	48(%rsp), %r10
	movq	%r14, 208(%rsp)
	xorq	%r12, %rax
	movq	96(%rsp), %r12
	movq	%r13, 216(%rsp)
	xorq	%rsi, %rcx
	movq	32(%rsp), %rsi
	xorq	%rbp, %r10
	rorx	$2, %rax, %rax
	xorq	%rdx, %r12
	rorx	$9, %rcx, %rcx
	rorx	$23, %r10, %r10
	movq	128(%rsp), %rbp
	xorq	%rbx, %rsi
	rorx	$25, %r12, %r12
	andn	%r10, %r12, %rdi
	xorq	%rcx, %rdi
	rorx	$62, %rsi, %rdx
	movq	%rdi, 152(%rsp)
	andn	%r12, %rcx, %rsi
	andn	%rdx, %r10, %rdi
	xorq	%rax, %rsi
	andn	%rax, %rdx, %rbx
	andn	%rcx, %rax, %rax
	xorq	%r10, %rbx
	movq	80(%rsp), %rcx
	movq	%r14, %r10
	xorq	%r12, %rdi
	xorq	%rdx, %rax
	xorq	%r15, %r10
	movq	%rbx, 200(%rsp)
	movq	120(%rsp), %rbx
	xorq	%rcx, %r10
	movq	8(%rsp), %rcx
	movq	192(%rsp), %r12
	movq	144(%rsp), %rdx
	xorq	%rcx, %rbx
	xorq	%r12, %r10
	movq	152(%rsp), %r12
	movq	168(%rsp), %rcx
	movq	%rbx, %r14
	xorq	%rsi, %r10
	xorq	%rbp, %r14
	movq	104(%rsp), %rbp
	xorq	%r8, %r14
	xorq	%r12, %r14
	movq	136(%rsp), %r12
	xorq	%rbp, %r12
	movq	200(%rsp), %rbp
	xorq	%r11, %r12
	xorq	%rcx, %rdx
	movq	112(%rsp), %rcx
	movq	%rdx, %rbx
	movq	88(%rsp), %rdx
	xorq	%r13, %r12
	movq	184(%rsp), %r13
	xorq	%rdi, %r12
	xorq	%rdx, %rbx
	movq	176(%rsp), %rdx
	xorq	%r9, %rbx
	xorq	%r13, %rdx
	movq	160(%rsp), %r13
	xorq	%rbp, %rbx
	rorx	$63, %r12, %rbp
	xorq	%r10, %rbp
	rorx	$63, %r10, %r10
	xorq	%rbx, %r10
	xorq	%r13, %rdx
	rorx	$63, %rbx, %r13
	xorq	%r14, %r13
	xorq	%rcx, %rdx
	rorx	$63, %r14, %rcx
	movq	(%rsp), %r14
	xorq	%r13, %r11
	xorq	%rax, %rdx
	rorx	$21, %r11, %r11
	xorq	%r10, %rax
	xorq	%rdx, %rcx
	rorx	$63, %rdx, %rdx
	xorq	%r12, %rdx
	rorx	$50, %rax, %rax
	xorq	%rcx, %r15
	xorq	%rdx, %r9
	movq	%r15, %r12
	movq	8(%rsp), %r15
	rorx	$43, %r9, %r9
	xorq	%rbp, %r15
	rorx	$20, %r15, %rbx
	andn	%r11, %rbx, %r15
	movq	%r15, 8(%rsp)
	movq	88(%r14), %r15
	xorq	%r12, %r15
	movq	%r15, %r14
	movq	8(%rsp), %r15
	xorq	%r14, %r15
	andn	%r9, %r11, %r14
	xorq	%rbx, %r14
	movq	%r14, 8(%rsp)
	andn	%rax, %r9, %r14
	xorq	%r11, %r14
	andn	%r12, %rax, %r11
	xorq	%r9, %r11
	movq	%r14, 16(%rsp)
	andn	%rbx, %r12, %r12
	xorq	%rax, %r12
	movq	%r11, 24(%rsp)
	movq	144(%rsp), %r11
	movq	176(%rsp), %r9
	movq	%r12, 32(%rsp)
	xorq	%rdx, %r11
	xorq	%rbp, %r8
	xorq	%r13, %rdi
	xorq	%rcx, %rsi
	rorx	$36, %r11, %rax
	movq	80(%rsp), %r11
	xorq	%r10, %r9
	rorx	$19, %r8, %r8
	rorx	$44, %r9, %r9
	rorx	$3, %rdi, %rdi
	rorx	$46, %rsi, %rsi
	xorq	%rcx, %r11
	rorx	$61, %r11, %r11
	andn	%r11, %r9, %rbx
	movq	%rbx, %r12
	andn	%rdi, %r8, %rbx
	xorq	%rax, %r12
	andn	%r8, %r11, %r14
	xorq	%r9, %r14
	movq	%r12, 40(%rsp)
	movq	%rbx, %r12
	movq	120(%rsp), %rbx
	xorq	%r11, %r12
	andn	%rax, %rdi, %r11
	xorq	%r8, %r11
	andn	%r9, %rax, %rax
	movq	%r11, 56(%rsp)
	movq	%rax, %r11
	movq	88(%rsp), %r9
	xorq	%rbp, %rbx
	xorq	%rdi, %r11
	movq	104(%rsp), %rdi
	movq	112(%rsp), %r8
	rorx	$63, %rbx, %rax
	xorq	%rdx, %r9
	movq	%r11, 64(%rsp)
	movq	160(%rsp), %rbx
	xorq	%r13, %rdi
	rorx	$39, %r9, %r9
	xorq	%r10, %r8
	movq	%r12, 48(%rsp)
	rorx	$58, %rdi, %rdi
	andn	%r9, %rdi, %r11
	xorq	%rax, %r11
	rorx	$56, %r8, %r8
	movq	%r11, 72(%rsp)
	andn	%r8, %r9, %r11
	xorq	%rdi, %r11
	andn	%rsi, %r8, %r12
	movq	%r11, 80(%rsp)
	xorq	%r9, %r12
	andn	%rax, %rsi, %r9
	movq	%r9, %r11
	xorq	%r8, %r11
	xorq	%r10, %rbx
	andn	%rdi, %rax, %rax
	movq	%rax, %r8
	xorq	%rsi, %r8
	rorx	$37, %rbx, %rax
	movq	128(%rsp), %r9
	movq	208(%rsp), %rdi
	movq	216(%rsp), %rbx
	movq	200(%rsp), %rsi
	movq	%r11, 88(%rsp)
	xorq	%rcx, %rdi
	xorq	%rbp, %r9
	movq	%r8, 96(%rsp)
	xorq	%rdx, %rsi
	xorq	%r13, %rbx
	rorx	$28, %rdi, %rdi
	rorx	$54, %r9, %r9
	rorx	$49, %rbx, %rbx
	rorx	$8, %rsi, %rsi
	andn	%r9, %rdi, %r8
	andn	%rsi, %rbx, %r11
	xorq	%rax, %r8
	xorq	%r9, %r11
	movq	%r8, 104(%rsp)
	andn	%rbx, %r9, %r8
	xorq	%rdi, %r8
	movq	%r11, 112(%rsp)
	andn	%rax, %rsi, %r11
	andn	%rdi, %rax, %rax
	xorq	%rbx, %r11
	movq	%rax, %r9
	movq	168(%rsp), %rbx
	movq	136(%rsp), %rax
	xorq	%rsi, %r9
	movq	184(%rsp), %rsi
	movq	152(%rsp), %rdi
	xorq	%rbx, %rdx
	movq	192(%rsp), %rbx
	xorq	%r13, %rax
	movq	%r9, 120(%rsp)
	xorq	%r10, %rsi
	rorx	$2, %rax, %rax
	rorx	$9, %rdx, %rdx
	xorq	%rbp, %rdi
	rorx	$25, %rsi, %rsi
	xorq	%rbx, %rcx
	andn	%rsi, %rdx, %r9
	xorq	%rax, %r9
	rorx	$23, %rcx, %rcx
	rorx	$62, %rdi, %rdi
	movq	%r9, 128(%rsp)
	andn	%rdi, %rcx, %r10
	andn	%rcx, %rsi, %r9
	xorq	%rsi, %r10
	xorq	%rdx, %r9
	andn	%rax, %rdi, %rsi
	xorq	%rcx, %rsi
	movq	%r9, 136(%rsp)
	andn	%rdx, %rax, %rcx
	leaq	192+RC(%rip), %rbx
	movq	%rsi, 144(%rsp)
	xorq	%rdi, %rcx
	addq	$96, (%rsp)
	movq	(%rsp), %rax
	cmpq	%rax, %rbx
	jne	.L2
	movq	224(%rsp), %rax
	movq	8(%rsp), %rbx
	movq	%rbx, 8(%rax)
	movq	16(%rsp), %rbx
	movq	%r15, (%rax)
	movq	%rbx, 16(%rax)
	movq	24(%rsp), %rbx
	movq	%r14, 48(%rax)
	movq	%rbx, 24(%rax)
	movq	32(%rsp), %rbx
	movq	%r12, 96(%rax)
	movq	%rbx, 32(%rax)
	movq	40(%rsp), %rbx
	movq	%r8, 128(%rax)
	movq	%rbx, 40(%rax)
	movq	48(%rsp), %rbx
	movq	%rbx, 56(%rax)
	movq	56(%rsp), %rbx
	movq	%rbx, 64(%rax)
	movq	64(%rsp), %rbx
	movq	%rbx, 72(%rax)
	movq	72(%rsp), %rbx
	movq	%rbx, 80(%rax)
	movq	80(%rsp), %rbx
	movq	%rbx, 88(%rax)
	movq	88(%rsp), %rbx
	movq	%rbx, 104(%rax)
	movq	96(%rsp), %rbx
	movq	%rbx, 112(%rax)
	movq	104(%rsp), %rbx
	movq	%rbx, 120(%rax)
	movq	112(%rsp), %rbx
	movq	%rbx, 136(%rax)
	movq	120(%rsp), %rbx
	movq	%r11, 144(%rax)
	movq	%rbx, 152(%rax)
	movq	128(%rsp), %rbx
	movq	%r9, 168(%rax)
	movq	%rbx, 160(%rax)
	movq	%r10, 176(%rax)
	movq	%rsi, 184(%rax)
	movq	%rcx, 192(%rax)
	addq	$232, %rsp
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
