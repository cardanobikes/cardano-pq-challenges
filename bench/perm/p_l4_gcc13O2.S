	.file	"loop4.c"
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
	subq	$224, %rsp
	movq	40(%rdi), %rbx
	movq	(%rdi), %r15
	movq	48(%rdi), %r14
	movq	128(%rdi), %r13
	movq	%rbx, 40(%rsp)
	movq	80(%rdi), %rbx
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
	movq	%rdi, 216(%rsp)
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
	.p2align 4,,10
	.p2align 3
.L2:
	movq	8(%rsp), %rbp
	movq	80(%rsp), %rdx
	movq	136(%rsp), %rdi
	movq	40(%rsp), %rsi
	xorq	%r14, %rbp
	movq	72(%rsp), %rax
	movq	16(%rsp), %r9
	xorq	%rdx, %rbp
	xorq	%r15, %rsi
	movq	104(%rsp), %rbx
	movq	56(%rsp), %rdx
	xorq	%r13, %rbp
	xorq	%rax, %rsi
	movq	112(%rsp), %rax
	xorq	%rdi, %rbp
	movq	48(%rsp), %rdi
	xorq	%rbx, %rsi
	movq	128(%rsp), %rbx
	xorq	%rdi, %r9
	xorq	%rbx, %rsi
	movq	88(%rsp), %rbx
	movq	64(%rsp), %rdi
	xorq	%r12, %r9
	xorq	%rax, %r9
	movq	24(%rsp), %rax
	xorq	%r10, %r9
	xorq	%rdx, %rax
	movq	144(%rsp), %rdx
	movq	%rax, %r8
	movq	96(%rsp), %rax
	xorq	%rbx, %r8
	movq	120(%rsp), %rbx
	xorq	%r11, %r8
	xorq	%rdx, %r8
	movq	32(%rsp), %rdx
	xorq	%rdi, %rdx
	rorx	$63, %r9, %rdi
	xorq	%rsi, %rdi
	rorx	$63, %rsi, %rsi
	xorq	%rax, %rdx
	xorq	%r8, %rsi
	rorx	$63, %r8, %rax
	xorq	%rbp, %rax
	xorq	%rbx, %rdx
	rorx	$63, %rbp, %rbx
	xorq	%rdi, %r14
	xorq	%rax, %r12
	xorq	%rcx, %rdx
	rorx	$20, %r14, %r14
	rorx	$21, %r12, %r12
	xorq	%rsi, %rcx
	xorq	%rdx, %rbx
	rorx	$63, %rdx, %rdx
	xorq	%r9, %rdx
	andn	%r12, %r14, %rbp
	xorq	%rbx, %r15
	xorq	%rdx, %r11
	rorx	$50, %rcx, %rcx
	movq	%r15, %r8
	movq	(%rsp), %r15
	rorx	$43, %r11, %r11
	movq	(%r15), %r9
	movq	64(%rsp), %r15
	xorq	%r8, %r9
	xorq	%r9, %rbp
	andn	%r11, %r12, %r9
	xorq	%r14, %r9
	xorq	%rsi, %r15
	movq	%r9, 152(%rsp)
	andn	%rcx, %r11, %r9
	xorq	%r12, %r9
	xorq	%rdi, %r13
	movq	%rbp, 184(%rsp)
	xorq	%rax, %r10
	rorx	$19, %r13, %r13
	movq	%r9, 160(%rsp)
	andn	%r8, %rcx, %r9
	movq	%r9, %rbp
	andn	%r14, %r8, %r8
	xorq	%r11, %rbp
	xorq	%rcx, %r8
	movq	72(%rsp), %r11
	movq	24(%rsp), %rcx
	movq	%r8, 176(%rsp)
	rorx	$44, %r15, %r8
	rorx	$3, %r10, %r10
	xorq	%rbx, %r11
	xorq	%rdx, %rcx
	movq	%rbp, 168(%rsp)
	rorx	$61, %r11, %r9
	rorx	$36, %rcx, %rcx
	andn	%r9, %r8, %r11
	xorq	%rcx, %r11
	movq	%r11, %r14
	andn	%r13, %r9, %r11
	movq	%r11, %r15
	andn	%r10, %r13, %r11
	xorq	%r9, %r11
	andn	%rcx, %r10, %r9
	andn	%r8, %rcx, %rcx
	xorq	%r13, %r9
	xorq	%r10, %rcx
	movq	%r11, 24(%rsp)
	movq	8(%rsp), %r10
	xorq	%r8, %r15
	movq	%r9, 64(%rsp)
	movq	%rcx, 72(%rsp)
	movq	48(%rsp), %r13
	xorq	%rdi, %r10
	rorx	$63, %r10, %rcx
	movq	128(%rsp), %r10
	movq	32(%rsp), %r12
	movq	%r14, 192(%rsp)
	xorq	%rax, %r13
	rorx	$58, %r13, %r9
	movq	88(%rsp), %r13
	xorq	%rbx, %r10
	rorx	$46, %r10, %r8
	xorq	%rdx, %r13
	rorx	$39, %r13, %rbp
	movq	120(%rsp), %r13
	andn	%rbp, %r9, %r10
	xorq	%rcx, %r10
	movq	%r10, 8(%rsp)
	xorq	%rsi, %r13
	rorx	$56, %r13, %r11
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
	xorq	%r11, %r13
	movq	144(%rsp), %r11
	movq	%rcx, 120(%rsp)
	rorx	$37, %r12, %rcx
	xorq	%rbx, %r8
	movq	%r13, 88(%rsp)
	rorx	$28, %r8, %rbp
	movq	80(%rsp), %r8
	xorq	%rdx, %r11
	rorx	$8, %r11, %r11
	xorq	%rdi, %r8
	rorx	$54, %r8, %r9
	movq	112(%rsp), %r8
	xorq	%rax, %r8
	rorx	$49, %r8, %r12
	andn	%r9, %rbp, %r8
	xorq	%rcx, %r8
	andn	%r11, %r12, %r13
	movq	%r8, 32(%rsp)
	xorq	%r9, %r13
	andn	%r12, %r9, %r8
	andn	%rcx, %r11, %r9
	xorq	%r12, %r9
	movq	16(%rsp), %r12
	andn	%rbp, %rcx, %rcx
	xorq	%r11, %rcx
	movq	%rcx, 80(%rsp)
	xorq	%rbp, %r8
	xorq	%r12, %rax
	movq	56(%rsp), %r12
	movq	%r13, 40(%rsp)
	rorx	$2, %rax, %rax
	xorq	%r12, %rdx
	movq	96(%rsp), %r12
	rorx	$9, %rdx, %rdx
	xorq	%r12, %rsi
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
	movq	%rdi, 16(%rsp)
	xorq	%rcx, %rax
	xorq	%rbx, %rdx
	movq	160(%rsp), %rbx
	movq	184(%rsp), %rdi
	movq	%r11, 56(%rsp)
	xorq	%r12, %rdx
	movq	48(%rsp), %r12
	xorq	%r15, %r14
	movq	%rbp, 184(%rsp)
	xorq	%rsi, %rdx
	xorq	%r12, %r14
	movq	24(%rsp), %r12
	movq	40(%rsp), %r11
	xorq	%rdi, %rdx
	movq	64(%rsp), %r13
	xorq	%r8, %r14
	movq	16(%rsp), %rcx
	xorq	%r12, %rbx
	xorq	%rbp, %r14
	movq	88(%rsp), %rbp
	movq	176(%rsp), %r12
	xorq	%r10, %rbx
	xorq	%r11, %rbx
	movq	168(%rsp), %r11
	xorq	%rcx, %rbx
	movq	72(%rsp), %rcx
	xorq	%r13, %r11
	movq	56(%rsp), %r13
	xorq	%rbp, %r11
	movq	80(%rsp), %rbp
	xorq	%r9, %r11
	xorq	%r13, %r11
	movq	120(%rsp), %r13
	xorq	%r13, %rcx
	rorx	$63, %r11, %r13
	xorq	%r14, %r13
	xorq	%r12, %rcx
	rorx	$63, %r14, %r12
	movq	(%rsp), %r14
	xorq	%rbp, %rcx
	rorx	$63, %rbx, %rbp
	xorq	%rdx, %rbp
	rorx	$63, %rdx, %rdx
	xorq	%rax, %rcx
	xorq	%r11, %rdx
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
	movq	%r14, 96(%rsp)
	andn	%rax, %r9, %r14
	xorq	%r10, %r14
	andn	%r11, %rax, %r10
	xorq	%r9, %r10
	xorq	%rdi, %r15
	andn	%rbx, %r11, %r11
	xorq	%rax, %r11
	movq	72(%rsp), %r9
	xorq	%rbp, %r8
	movq	%r10, 112(%rsp)
	movq	8(%rsp), %r10
	rorx	$19, %r8, %r8
	movq	%r11, 128(%rsp)
	movq	168(%rsp), %r11
	xorq	%rdx, %r9
	movq	16(%rsp), %rdi
	xorq	%r12, %r10
	rorx	$44, %r9, %r9
	movq	%r14, 104(%rsp)
	xorq	%rcx, %r11
	rorx	$61, %r10, %r10
	rorx	$36, %r11, %rax
	andn	%r10, %r9, %r11
	xorq	%rax, %r11
	xorq	%r13, %rdi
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
	movq	88(%rsp), %r9
	xorq	%rdi, %r8
	movq	24(%rsp), %rdi
	movq	%r10, 72(%rsp)
	movq	152(%rsp), %rax
	movq	%r8, 136(%rsp)
	xorq	%rcx, %r9
	movq	80(%rsp), %r8
	xorq	%r13, %rdi
	rorx	$39, %r9, %r9
	movq	%r11, 16(%rsp)
	xorq	%rbp, %rax
	rorx	$58, %rdi, %rdi
	xorq	%rdx, %r8
	rorx	$63, %rax, %rax
	andn	%r9, %rdi, %r10
	xorq	%rax, %r10
	rorx	$56, %r8, %r8
	xorq	%r12, %rsi
	movq	%r10, 24(%rsp)
	andn	%r8, %r9, %r10
	movq	%r10, %rbx
	rorx	$46, %rsi, %rsi
	andn	%rsi, %r8, %r11
	xorq	%r9, %r11
	xorq	%rdi, %rbx
	andn	%rax, %rsi, %r9
	andn	%rdi, %rax, %rax
	movq	%rax, %rdi
	xorq	%r8, %r9
	xorq	%rsi, %rdi
	movq	%rbx, 80(%rsp)
	movq	%r9, 88(%rsp)
	movq	%rdi, 144(%rsp)
	movq	176(%rsp), %rax
	movq	40(%rsp), %rsi
	movq	48(%rsp), %r10
	movq	%r14, 200(%rsp)
	movq	192(%rsp), %rdi
	xorq	%rdx, %rax
	xorq	%r13, %rsi
	xorq	%rbp, %r10
	rorx	$37, %rax, %rax
	rorx	$49, %rsi, %r9
	movq	56(%rsp), %rsi
	rorx	$54, %r10, %r10
	xorq	%r12, %rdi
	rorx	$28, %rdi, %rdi
	andn	%r10, %rdi, %r8
	xorq	%rax, %r8
	xorq	%rcx, %rsi
	movq	%r8, 40(%rsp)
	andn	%r9, %r10, %r8
	xorq	%rdi, %r8
	rorx	$8, %rsi, %rsi
	andn	%rsi, %r9, %rbx
	xorq	%r10, %rbx
	andn	%rax, %rsi, %r10
	movq	%rbx, 48(%rsp)
	movq	120(%rsp), %rbx
	xorq	%r9, %r10
	andn	%rdi, %rax, %rax
	movq	32(%rsp), %r9
	xorq	%rsi, %rax
	movq	64(%rsp), %rsi
	xorq	%rdx, %rbx
	movq	%rax, 56(%rsp)
	movq	184(%rsp), %rdx
	movq	160(%rsp), %rax
	xorq	%r12, %r9
	xorq	%rsi, %rcx
	rorx	$25, %rbx, %rbx
	rorx	$9, %rcx, %rcx
	rorx	$23, %r9, %r9
	xorq	%rbp, %rdx
	movq	8(%rsp), %r12
	xorq	%r13, %rax
	andn	%rbx, %rcx, %rsi
	andn	%r9, %rbx, %rdi
	xorq	%rcx, %rdi
	rorx	$62, %rdx, %rdx
	movq	%rdi, 32(%rsp)
	rorx	$2, %rax, %rax
	andn	%rdx, %r9, %rdi
	xorq	%rax, %rsi
	xorq	%rbx, %rdi
	andn	%rax, %rdx, %rbx
	andn	%rcx, %rax, %rax
	movq	%rbx, %r13
	xorq	%rdx, %rax
	movq	24(%rsp), %rbx
	movq	%r14, %rdx
	xorq	%r15, %rdx
	movq	80(%rsp), %rbp
	xorq	%r9, %r13
	movq	32(%rsp), %rcx
	xorq	%rbx, %rdx
	movq	96(%rsp), %rbx
	movq	%r13, 64(%rsp)
	movq	112(%rsp), %r9
	movq	40(%rsp), %r13
	xorq	%r12, %rbx
	movq	72(%rsp), %r12
	movq	%rbx, %r14
	xorq	%r13, %rdx
	movq	104(%rsp), %r13
	xorq	%rbp, %r14
	xorq	%r12, %r9
	movq	88(%rsp), %r12
	movq	64(%rsp), %rbp
	xorq	%r8, %r14
	xorq	%rsi, %rdx
	xorq	%rcx, %r14
	movq	16(%rsp), %rcx
	xorq	%r12, %r9
	xorq	%r10, %r9
	xorq	%rcx, %r13
	movq	48(%rsp), %rcx
	xorq	%rbp, %r9
	movq	144(%rsp), %rbp
	xorq	%r11, %r13
	rorx	$63, %r9, %r12
	xorq	%rcx, %r13
	movq	136(%rsp), %rcx
	xorq	%rdi, %r13
	xorq	%rbp, %rcx
	movq	128(%rsp), %rbp
	movq	56(%rsp), %rbx
	xorq	%rbp, %rcx
	rorx	$63, %r14, %rbp
	xorq	%rbx, %rcx
	rorx	$63, %r13, %rbx
	xorq	%rdx, %rbx
	rorx	$63, %rdx, %rdx
	xorq	%rax, %rcx
	xorq	%rcx, %rbp
	xorq	%r14, %r12
	rorx	$63, %rcx, %rcx
	xorq	%r13, %rcx
	xorq	%rbp, %r15
	movq	(%rsp), %r14
	xorq	%r12, %r11
	xorq	%r9, %rdx
	movq	%r15, %r13
	rorx	$21, %r11, %r11
	xorq	%rcx, %r10
	xorq	%rdx, %rax
	movq	8(%rsp), %r15
	rorx	$43, %r10, %r10
	rorx	$50, %rax, %rax
	xorq	%rbx, %r8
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
	movq	%r14, 120(%rsp)
	andn	%rax, %r10, %r14
	xorq	%r11, %r14
	andn	%r13, %rax, %r11
	andn	%r9, %r13, %r13
	movq	112(%rsp), %r9
	xorq	%r10, %r11
	movq	24(%rsp), %r10
	movq	%r11, 160(%rsp)
	movq	%r13, %r11
	xorq	%rcx, %r9
	xorq	%rax, %r11
	xorq	%rbp, %r10
	movq	%r14, 152(%rsp)
	rorx	$36, %r9, %rax
	movq	136(%rsp), %r9
	rorx	$61, %r10, %r10
	movq	%r11, 168(%rsp)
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
	xorq	%r8, %r10
	andn	%r9, %rax, %rax
	movq	%rax, %r8
	xorq	%rbp, %rsi
	xorq	%rdi, %r8
	movq	88(%rsp), %r9
	movq	96(%rsp), %rax
	movq	%r10, 136(%rsp)
	movq	16(%rsp), %rdi
	rorx	$46, %rsi, %rsi
	movq	%r11, 112(%rsp)
	movq	%r8, 176(%rsp)
	movq	56(%rsp), %r8
	xorq	%rbx, %rax
	xorq	%rcx, %r9
	xorq	%r12, %rdi
	rorx	$39, %r9, %r9
	rorx	$63, %rax, %rax
	rorx	$58, %rdi, %rdi
	xorq	%rdx, %r8
	andn	%r9, %rdi, %r10
	xorq	%rax, %r10
	rorx	$56, %r8, %r8
	movq	%r10, 56(%rsp)
	andn	%r8, %r9, %r10
	movq	%r10, %r13
	xorq	%rdi, %r13
	movq	80(%rsp), %r10
	movq	%r13, 184(%rsp)
	andn	%rsi, %r8, %r13
	xorq	%r9, %r13
	andn	%rax, %rsi, %r9
	andn	%rdi, %rax, %rax
	movq	%rax, %rdi
	xorq	%r8, %r9
	xorq	%rbx, %r10
	xorq	%rsi, %rdi
	movq	128(%rsp), %rsi
	movq	%r9, 88(%rsp)
	rorx	$54, %r10, %r10
	movq	%rdi, 192(%rsp)
	movq	200(%rsp), %rdi
	xorq	%rdx, %rsi
	rorx	$37, %rsi, %rax
	movq	48(%rsp), %rsi
	xorq	%rbp, %rdi
	rorx	$28, %rdi, %rdi
	andn	%r10, %rdi, %r8
	xorq	%rax, %r8
	xorq	%r12, %rsi
	movq	%r8, 128(%rsp)
	rorx	$49, %rsi, %r9
	movq	64(%rsp), %rsi
	andn	%r9, %r10, %r8
	xorq	%rdi, %r8
	xorq	%rcx, %rsi
	rorx	$8, %rsi, %rsi
	andn	%rsi, %r9, %r11
	xorq	%r10, %r11
	movq	%r11, 200(%rsp)
	andn	%rax, %rsi, %r11
	andn	%rdi, %rax, %rax
	xorq	%rsi, %rax
	movq	%rax, 80(%rsp)
	movq	104(%rsp), %rax
	xorq	%r9, %r11
	movq	144(%rsp), %r10
	movq	72(%rsp), %rsi
	movq	%r14, 208(%rsp)
	movq	40(%rsp), %r9
	xorq	%r12, %rax
	xorq	%rdx, %r10
	movq	32(%rsp), %rdx
	xorq	%rsi, %rcx
	rorx	$2, %rax, %rax
	xorq	%rbp, %r9
	rorx	$9, %rcx, %rcx
	rorx	$25, %r10, %r10
	andn	%r10, %rcx, %rsi
	rorx	$23, %r9, %r9
	xorq	%rbx, %rdx
	andn	%r9, %r10, %rdi
	xorq	%rcx, %rdi
	rorx	$62, %rdx, %rdx
	movq	%rdi, 144(%rsp)
	movq	56(%rsp), %rbx
	andn	%rdx, %r9, %rdi
	xorq	%r10, %rdi
	andn	%rax, %rdx, %r10
	movq	%r10, %r12
	movq	%r14, %r10
	xorq	%r15, %r10
	movq	8(%rsp), %rbp
	xorq	%r9, %r12
	xorq	%rax, %rsi
	xorq	%rbx, %r10
	movq	120(%rsp), %rbx
	movq	%r12, 104(%rsp)
	andn	%rcx, %rax, %rax
	movq	184(%rsp), %r12
	xorq	%rdx, %rax
	movq	128(%rsp), %rdx
	xorq	%rbp, %rbx
	movq	200(%rsp), %rcx
	movq	144(%rsp), %rbp
	movq	%rbx, %r14
	xorq	%rdx, %r10
	movq	112(%rsp), %rdx
	movq	160(%rsp), %r9
	xorq	%r12, %r14
	movq	152(%rsp), %r12
	movq	104(%rsp), %rbx
	xorq	%rsi, %r10
	xorq	%r8, %r14
	xorq	%rdx, %r12
	xorq	%rbp, %r14
	movq	88(%rsp), %rbp
	movq	176(%rsp), %rdx
	xorq	%r13, %r12
	xorq	%rcx, %r12
	movq	136(%rsp), %rcx
	xorq	%rdi, %r12
	xorq	%rcx, %r9
	movq	192(%rsp), %rcx
	xorq	%rbp, %r9
	rorx	$63, %r14, %rbp
	xorq	%r11, %r9
	xorq	%rcx, %rdx
	movq	168(%rsp), %rcx
	xorq	%rbx, %r9
	movq	80(%rsp), %rbx
	xorq	%rcx, %rdx
	rorx	$63, %r9, %rcx
	xorq	%r14, %rcx
	movq	(%rsp), %r14
	xorq	%rbx, %rdx
	rorx	$63, %r12, %rbx
	xorq	%r10, %rbx
	xorq	%rcx, %r13
	xorq	%rax, %rdx
	rorx	$21, %r13, %r13
	rorx	$63, %r10, %r10
	xorq	%r9, %r10
	xorq	%rdx, %rbp
	rorx	$63, %rdx, %rdx
	xorq	%r12, %rdx
	xorq	%r10, %rax
	xorq	%rbp, %r15
	xorq	%rdx, %r11
	rorx	$50, %rax, %rax
	xorq	%rbx, %r8
	movq	%r15, %r12
	movq	8(%rsp), %r15
	rorx	$43, %r11, %r11
	xorq	%rcx, %rdi
	rorx	$19, %r8, %r8
	rorx	$3, %rdi, %rdi
	xorq	%rbx, %r15
	rorx	$20, %r15, %r9
	andn	%r13, %r9, %r15
	movq	%r15, 8(%rsp)
	movq	24(%r14), %r15
	xorq	%r12, %r15
	movq	%r15, %r14
	movq	8(%rsp), %r15
	xorq	%r14, %r15
	andn	%r11, %r13, %r14
	xorq	%r9, %r14
	movq	%r14, 8(%rsp)
	andn	%rax, %r11, %r14
	xorq	%r13, %r14
	andn	%r12, %rax, %r13
	xorq	%r11, %r13
	andn	%r9, %r12, %r12
	movq	%r14, 16(%rsp)
	movq	%r13, 24(%rsp)
	movq	160(%rsp), %r9
	movq	%r12, %r13
	xorq	%rax, %r13
	movq	56(%rsp), %r11
	xorq	%rdx, %r9
	movq	%r13, 32(%rsp)
	rorx	$36, %r9, %rax
	movq	176(%rsp), %r9
	xorq	%rbp, %r11
	rorx	$61, %r11, %r11
	andn	%r8, %r11, %r14
	xorq	%r10, %r9
	rorx	$44, %r9, %r9
	andn	%r11, %r9, %r12
	movq	%r12, %r13
	xorq	%rax, %r13
	xorq	%r9, %r14
	andn	%rdi, %r8, %r12
	xorq	%rbp, %rsi
	movq	%r13, 40(%rsp)
	movq	%r12, %r13
	rorx	$46, %rsi, %rsi
	xorq	%r11, %r13
	andn	%rax, %rdi, %r11
	andn	%r9, %rax, %rax
	movq	88(%rsp), %r9
	movq	%r13, 48(%rsp)
	movq	%rax, %r13
	movq	120(%rsp), %rax
	xorq	%r8, %r11
	xorq	%rdi, %r13
	movq	112(%rsp), %rdi
	movq	80(%rsp), %r8
	xorq	%rdx, %r9
	xorq	%rbx, %rax
	rorx	$39, %r9, %r9
	movq	%r11, 56(%rsp)
	xorq	%rcx, %rdi
	xorq	%r10, %r8
	rorx	$63, %rax, %rax
	movq	%r13, 64(%rsp)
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
	movq	104(%rsp), %r11
	andn	%rax, %rsi, %r9
	andn	%rdi, %rax, %rax
	xorq	%r8, %r9
	movq	208(%rsp), %rdi
	movq	184(%rsp), %r8
	movq	%rax, %r13
	movq	168(%rsp), %rax
	movq	%r9, 88(%rsp)
	xorq	%rdx, %r11
	movq	200(%rsp), %r9
	xorq	%rbx, %r8
	xorq	%rbp, %rdi
	xorq	%rsi, %r13
	xorq	%r10, %rax
	rorx	$8, %r11, %rsi
	rorx	$28, %rdi, %rdi
	rorx	$54, %r8, %r8
	xorq	%rcx, %r9
	andn	%r8, %rdi, %r11
	rorx	$37, %rax, %rax
	xorq	%rax, %r11
	rorx	$49, %r9, %r9
	movq	%r13, 96(%rsp)
	andn	%r9, %r8, %r13
	xorq	%rdi, %r13
	movq	%r11, 104(%rsp)
	andn	%rsi, %r9, %r11
	xorq	%r8, %r11
	movq	%r11, 112(%rsp)
	andn	%rax, %rsi, %r11
	andn	%rdi, %rax, %rax
	movq	%rax, %r8
	movq	136(%rsp), %rax
	xorq	%rsi, %r8
	movq	152(%rsp), %rsi
	xorq	%r9, %r11
	movq	144(%rsp), %rdi
	movq	%r8, 120(%rsp)
	xorq	%rdx, %rax
	movq	192(%rsp), %rdx
	xorq	%rsi, %rcx
	movq	128(%rsp), %rsi
	rorx	$9, %rax, %rax
	rorx	$2, %rcx, %rcx
	xorq	%rbx, %rdi
	leaq	192+RC(%rip), %rbx
	xorq	%r10, %rdx
	xorq	%rbp, %rsi
	rorx	$62, %rdi, %rdi
	rorx	$25, %rdx, %rdx
	andn	%rdx, %rax, %r8
	xorq	%rcx, %r8
	rorx	$23, %rsi, %rsi
	movq	%r8, 128(%rsp)
	andn	%rdi, %rsi, %r10
	andn	%rsi, %rdx, %r8
	xorq	%rdx, %r10
	xorq	%rax, %r8
	andn	%rcx, %rdi, %rdx
	xorq	%rsi, %rdx
	andn	%rax, %rcx, %rcx
	movq	%r8, 136(%rsp)
	xorq	%rdi, %rcx
	movq	%rdx, 144(%rsp)
	addq	$32, (%rsp)
	movq	(%rsp), %rax
	cmpq	%rax, %rbx
	jne	.L2
	movq	216(%rsp), %rax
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
	movq	%r13, 128(%rax)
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
	movq	128(%rsp), %rsi
	movq	%r11, 144(%rax)
	movq	%rbx, 152(%rax)
	movq	%rsi, 160(%rax)
	movq	%r8, 168(%rax)
	movq	%r10, 176(%rax)
	movq	%rdx, 184(%rax)
	movq	%rcx, 192(%rax)
	addq	$224, %rsp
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
