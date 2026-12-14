	.text
	.file	"mld.c"
	.globl	pq_perm                         # -- Begin function pq_perm
	.p2align	4, 0x90
	.type	pq_perm,@function
pq_perm:                                # @pq_perm
# %bb.0:
	pushq	%rbp
	pushq	%r15
	pushq	%r14
	pushq	%r13
	pushq	%r12
	pushq	%rbx
	subq	$96, %rsp
	movq	(%rdi), %rbp
	movq	8(%rdi), %rax
	movq	%rax, -8(%rsp)                  # 8-byte Spill
	movq	16(%rdi), %rax
	movq	%rax, 16(%rsp)                  # 8-byte Spill
	movq	24(%rdi), %rax
	movq	%rax, -40(%rsp)                 # 8-byte Spill
	movq	32(%rdi), %rax
	movq	%rax, (%rsp)                    # 8-byte Spill
	movq	40(%rdi), %rax
	movq	%rax, -48(%rsp)                 # 8-byte Spill
	movq	48(%rdi), %rax
	movq	%rax, -80(%rsp)                 # 8-byte Spill
	movq	56(%rdi), %rax
	movq	%rax, -104(%rsp)                # 8-byte Spill
	movq	64(%rdi), %rax
	movq	%rax, 8(%rsp)                   # 8-byte Spill
	movq	72(%rdi), %rax
	movq	%rax, -88(%rsp)                 # 8-byte Spill
	movq	80(%rdi), %rax
	movq	%rax, -120(%rsp)                # 8-byte Spill
	movq	88(%rdi), %rax
	movq	%rax, -96(%rsp)                 # 8-byte Spill
	movq	96(%rdi), %r12
	movq	104(%rdi), %rax
	movq	%rax, -112(%rsp)                # 8-byte Spill
	movq	112(%rdi), %rax
	movq	%rax, -56(%rsp)                 # 8-byte Spill
	movq	120(%rdi), %rax
	movq	%rax, -64(%rsp)                 # 8-byte Spill
	movq	128(%rdi), %rax
	movq	%rax, -128(%rsp)                # 8-byte Spill
	movq	136(%rdi), %rax
	movq	%rax, -72(%rsp)                 # 8-byte Spill
	movq	144(%rdi), %r10
	movq	152(%rdi), %r11
	movq	160(%rdi), %rsi
	movq	168(%rdi), %r13
	movq	176(%rdi), %r15
	movq	184(%rdi), %r14
	movq	%rdi, 80(%rsp)                  # 8-byte Spill
	movq	192(%rdi), %rbx
	movq	$-2, %rax
	.p2align	4, 0x90
.LBB0_1:                                # =>This Inner Loop Header: Depth=1
	movq	%rsi, -24(%rsp)                 # 8-byte Spill
	movq	%rax, 40(%rsp)                  # 8-byte Spill
	movq	%r14, 32(%rsp)                  # 8-byte Spill
	movq	%r13, 24(%rsp)                  # 8-byte Spill
	movq	-64(%rsp), %rcx                 # 8-byte Reload
	xorq	%rsi, %rcx
	movq	-120(%rsp), %rax                # 8-byte Reload
	xorq	-48(%rsp), %rax                 # 8-byte Folded Reload
	xorq	%rcx, %rax
	movq	-128(%rsp), %rdx                # 8-byte Reload
	xorq	%r13, %rdx
	movq	-96(%rsp), %rcx                 # 8-byte Reload
	movq	%r11, %rdi
	movq	%r11, -16(%rsp)                 # 8-byte Spill
	movq	-80(%rsp), %r11                 # 8-byte Reload
	xorq	%r11, %rcx
	xorq	%rdx, %rcx
	movq	-72(%rsp), %rdx                 # 8-byte Reload
	xorq	%r15, %rdx
	movq	%r12, %r8
	xorq	-104(%rsp), %r8                 # 8-byte Folded Reload
	xorq	%rdx, %r8
	movq	%r10, %rdx
	xorq	%r14, %rdx
	movq	-112(%rsp), %rsi                # 8-byte Reload
	xorq	8(%rsp), %rsi                   # 8-byte Folded Reload
	xorq	%rdx, %rsi
	movq	%rdi, %rdx
	xorq	%rbx, %rdx
	movq	-56(%rsp), %r13                 # 8-byte Reload
	movq	-88(%rsp), %r14                 # 8-byte Reload
	xorq	%r14, %r13
	xorq	%rdx, %r13
	xorq	%rbp, %rax
	xorq	-8(%rsp), %rcx                  # 8-byte Folded Reload
	xorq	16(%rsp), %r8                   # 8-byte Folded Reload
	movq	-40(%rsp), %rdi                 # 8-byte Reload
	xorq	%rdi, %rsi
	xorq	(%rsp), %r13                    # 8-byte Folded Reload
	rorxq	$63, %rsi, %rdx
	xorq	%rcx, %rdx
	rorxq	$63, %rcx, %r9
	xorq	%r13, %r9
	movq	%r9, -32(%rsp)                  # 8-byte Spill
	rorxq	$63, %r13, %rcx
	xorq	%r8, %rcx
	movq	%rcx, %r13
	rorxq	$63, %r8, %rcx
	xorq	%rax, %rcx
	rorxq	$63, %rax, %rax
	xorq	%rsi, %rax
	xorq	%r9, %rbp
	xorq	%rcx, %r11
	rorxq	$20, %r11, %rsi
	xorq	%rdx, %r12
	movq	%rdx, %r9
	rorxq	$21, %r12, %r8
	xorq	%r13, %r10
	movq	%r13, %rdx
	rorxq	$43, %r10, %r10
	xorq	%rax, %rbx
	rorxq	$50, %rbx, %rbx
	andnq	%r8, %rsi, %r11
	leaq	mld_KeccakF_RoundConstants(%rip), %r12
	movq	40(%rsp), %r13                  # 8-byte Reload
	xorq	16(%r12,%r13,8), %r11
	movq	%r11, %r13
	andnq	%rbx, %r10, %r12
	xorq	%r8, %r12
	movq	%r12, 72(%rsp)                  # 8-byte Spill
	andnq	%r10, %r8, %r8
	andnq	%rbp, %rbx, %r11
	xorq	%r10, %r11
	movq	%r11, -80(%rsp)                 # 8-byte Spill
	xorq	%rbp, %r13
	movq	%r13, 88(%rsp)                  # 8-byte Spill
	xorq	%rsi, %r8
	movq	%r8, 48(%rsp)                   # 8-byte Spill
	andnq	%rsi, %rbp, %rsi
	xorq	%rbx, %rsi
	movq	%rsi, 64(%rsp)                  # 8-byte Spill
	xorq	%rdx, %rdi
	rorxq	$36, %rdi, %rsi
	xorq	%rax, %r14
	rorxq	$44, %r14, %r8
	movq	-120(%rsp), %rdi                # 8-byte Reload
	movq	-32(%rsp), %r12                 # 8-byte Reload
	xorq	%r12, %rdi
	rorxq	$61, %rdi, %r10
	movq	-128(%rsp), %rdi                # 8-byte Reload
	xorq	%rcx, %rdi
	rorxq	$19, %rdi, %rdi
	movq	%r9, %r14
	xorq	%r9, %r15
	rorxq	$3, %r15, %r11
	andnq	%rsi, %r11, %rbx
	xorq	%rdi, %rbx
	movq	%rbx, 56(%rsp)                  # 8-byte Spill
	andnq	%rdi, %r10, %rbx
	andnq	%r11, %rdi, %rdi
	xorq	%r10, %rdi
	movq	%rdi, -120(%rsp)                # 8-byte Spill
	andnq	%r10, %r8, %rdi
	xorq	%rsi, %rdi
	movq	%rdi, -128(%rsp)                # 8-byte Spill
	xorq	%r8, %rbx
	movq	%rbx, -40(%rsp)                 # 8-byte Spill
	andnq	%r8, %rsi, %rsi
	xorq	%r11, %rsi
	movq	%rsi, -88(%rsp)                 # 8-byte Spill
	movq	-8(%rsp), %rsi                  # 8-byte Reload
	xorq	%rcx, %rsi
	rorxq	$63, %rsi, %rsi
	movq	-104(%rsp), %rdi                # 8-byte Reload
	xorq	%r9, %rdi
	rorxq	$58, %rdi, %rdi
	movq	-112(%rsp), %r8                 # 8-byte Reload
	xorq	%rdx, %r8
	rorxq	$39, %r8, %r8
	movq	-16(%rsp), %r10                 # 8-byte Reload
	xorq	%rax, %r10
	rorxq	$56, %r10, %r10
	movq	%r12, %rbx
	movq	-24(%rsp), %r9                  # 8-byte Reload
	xorq	%r12, %r9
	rorxq	$46, %r9, %r9
	andnq	%rsi, %r9, %r11
	xorq	%r10, %r11
	movq	%r11, -112(%rsp)                # 8-byte Spill
	andnq	%r10, %r8, %r11
	andnq	%r9, %r10, %rbp
	xorq	%r8, %rbp
	andnq	%r8, %rdi, %r8
	xorq	%rsi, %r8
	movq	%r8, -104(%rsp)                 # 8-byte Spill
	xorq	%rdi, %r11
	movq	%r11, -24(%rsp)                 # 8-byte Spill
	andnq	%rdi, %rsi, %rsi
	xorq	%r9, %rsi
	movq	%rsi, -16(%rsp)                 # 8-byte Spill
	movq	(%rsp), %rsi                    # 8-byte Reload
	xorq	%rax, %rsi
	rorxq	$37, %rsi, %rsi
	movq	-48(%rsp), %rdi                 # 8-byte Reload
	xorq	%r12, %rdi
	rorxq	$28, %rdi, %rdi
	movq	-96(%rsp), %r8                  # 8-byte Reload
	xorq	%rcx, %r8
	rorxq	$54, %r8, %r9
	movq	-72(%rsp), %r8                  # 8-byte Reload
	xorq	%r14, %r8
	movq	%r14, %r10
	rorxq	$49, %r8, %r11
	movq	32(%rsp), %r8                   # 8-byte Reload
	xorq	%rdx, %r8
	rorxq	$8, %r8, %rbx
	andnq	%rsi, %rbx, %r13
	xorq	%r11, %r13
	andnq	%r11, %r9, %r15
	andnq	%rbx, %r11, %r12
	xorq	%r9, %r12
	movq	%r12, -72(%rsp)                 # 8-byte Spill
	andnq	%r9, %rdi, %r9
	xorq	%rsi, %r9
	movq	%r9, 32(%rsp)                   # 8-byte Spill
	xorq	%rdi, %r15
	movq	%r15, -48(%rsp)                 # 8-byte Spill
	andnq	%rdi, %rsi, %rsi
	xorq	%rbx, %rsi
	movq	%rsi, -96(%rsp)                 # 8-byte Spill
	xorq	16(%rsp), %r10                  # 8-byte Folded Reload
	xorq	8(%rsp), %rdx                   # 8-byte Folded Reload
	xorq	-56(%rsp), %rax                 # 8-byte Folded Reload
	movq	-32(%rsp), %rdi                 # 8-byte Reload
	xorq	-64(%rsp), %rdi                 # 8-byte Folded Reload
	xorq	24(%rsp), %rcx                  # 8-byte Folded Reload
	rorxq	$2, %r10, %r8
	rorxq	$9, %rdx, %rsi
	rorxq	$25, %rax, %rax
	rorxq	$23, %rdi, %rdi
	rorxq	$62, %rcx, %rcx
	andnq	%r8, %rcx, %r10
	xorq	%rdi, %r10
	movq	%r10, -64(%rsp)                 # 8-byte Spill
	andnq	%rdi, %rax, %r14
	andnq	%rcx, %rdi, %r11
	xorq	%rax, %r11
	andnq	%rax, %rsi, %rdx
	xorq	%r8, %rdx
	movq	%rdx, -56(%rsp)                 # 8-byte Spill
	xorq	%rsi, %r14
	movq	%r14, -32(%rsp)                 # 8-byte Spill
	andnq	%rsi, %r8, %rdi
	xorq	%rcx, %rdi
	movq	%r9, %rax
	xorq	-104(%rsp), %rax                # 8-byte Folded Reload
	movq	-128(%rsp), %rcx                # 8-byte Reload
	xorq	%rdx, %rcx
	xorq	%rax, %rcx
	movq	-40(%rsp), %r8                  # 8-byte Reload
	movq	%r8, %rax
	xorq	48(%rsp), %rax                  # 8-byte Folded Reload
	xorq	-24(%rsp), %r15                 # 8-byte Folded Reload
	xorq	%rax, %r15
	movq	-120(%rsp), %rax                # 8-byte Reload
	xorq	%r12, %rax
	movq	%r11, %r12
	xorq	72(%rsp), %r12                  # 8-byte Folded Reload
	xorq	%rax, %r12
	movq	-112(%rsp), %r9                 # 8-byte Reload
	xorq	56(%rsp), %r9                   # 8-byte Folded Reload
	xorq	-80(%rsp), %r10                 # 8-byte Folded Reload
	xorq	%r9, %r10
	movq	64(%rsp), %r9                   # 8-byte Reload
	xorq	%rdi, %r9
	movq	-16(%rsp), %rbx                 # 8-byte Reload
	xorq	-88(%rsp), %rbx                 # 8-byte Folded Reload
	xorq	%r9, %rbx
	movq	88(%rsp), %rsi                  # 8-byte Reload
	xorq	%rsi, %rcx
	xorq	%r14, %r15
	xorq	%rbp, %r12
	xorq	%r13, %r10
	xorq	-96(%rsp), %rbx                 # 8-byte Folded Reload
	rorxq	$63, %r10, %r9
	xorq	%r15, %r9
	movq	%r9, %r14
	rorxq	$63, %r15, %r15
	xorq	%rbx, %r15
	rorxq	$63, %rbx, %rdx
	xorq	%r12, %rdx
	rorxq	$63, %r12, %rbx
	xorq	%rcx, %rbx
	rorxq	$63, %rcx, %r9
	xorq	%r10, %r9
	xorq	%r15, %rsi
	movq	%rsi, %rcx
	movq	%r8, %rax
	xorq	%rbx, %rax
	rorxq	$20, %rax, %rax
	xorq	%r14, %rbp
	rorxq	$21, %rbp, %r10
	xorq	%rdx, %r13
	rorxq	$43, %r13, %r8
	xorq	%r9, %rdi
	rorxq	$50, %rdi, %rsi
	andnq	%rcx, %rsi, %r12
	xorq	%r8, %r12
	movq	%r12, -40(%rsp)                 # 8-byte Spill
	andnq	%r8, %r10, %r12
	andnq	%rsi, %r8, %r8
	xorq	%r10, %r8
	movq	%r8, 16(%rsp)                   # 8-byte Spill
	andnq	%r10, %rax, %rbp
	movq	40(%rsp), %r8                   # 8-byte Reload
	leaq	mld_KeccakF_RoundConstants(%rip), %r10
	xorq	24(%r10,%r8,8), %rbp
	xorq	%rcx, %rbp
	xorq	%rax, %r12
	movq	%r12, -8(%rsp)                  # 8-byte Spill
	andnq	%rax, %rcx, %rax
	xorq	%rsi, %rax
	movq	%rax, (%rsp)                    # 8-byte Spill
	movq	-80(%rsp), %rax                 # 8-byte Reload
	xorq	%rdx, %rax
	rorxq	$36, %rax, %rax
	movq	-88(%rsp), %rcx                 # 8-byte Reload
	xorq	%r9, %rcx
	rorxq	$44, %rcx, %rsi
	movq	-104(%rsp), %rcx                # 8-byte Reload
	xorq	%r15, %rcx
	rorxq	$61, %rcx, %r8
	movq	-48(%rsp), %rcx                 # 8-byte Reload
	xorq	%rbx, %rcx
	rorxq	$19, %rcx, %r10
	movq	%r14, %rcx
	xorq	%r14, %r11
	rorxq	$3, %r11, %rdi
	andnq	%rax, %rdi, %r14
	xorq	%r10, %r14
	movq	%r14, 8(%rsp)                   # 8-byte Spill
	andnq	%r10, %r8, %r14
	andnq	%rdi, %r10, %r10
	xorq	%r8, %r10
	movq	%r10, -104(%rsp)                # 8-byte Spill
	andnq	%r8, %rsi, %r8
	xorq	%rax, %r8
	movq	%r8, -48(%rsp)                  # 8-byte Spill
	xorq	%rsi, %r14
	movq	%r14, -80(%rsp)                 # 8-byte Spill
	andnq	%rsi, %rax, %rax
	xorq	%rdi, %rax
	movq	%rax, -88(%rsp)                 # 8-byte Spill
	movq	48(%rsp), %rax                  # 8-byte Reload
	xorq	%rbx, %rax
	rorxq	$63, %rax, %rax
	movq	-120(%rsp), %rsi                # 8-byte Reload
	xorq	%rcx, %rsi
	movq	%rcx, %r14
	movq	%rcx, 24(%rsp)                  # 8-byte Spill
	rorxq	$58, %rsi, %rsi
	movq	-112(%rsp), %rdi                # 8-byte Reload
	xorq	%rdx, %rdi
	rorxq	$39, %rdi, %rdi
	movq	-96(%rsp), %rcx                 # 8-byte Reload
	xorq	%r9, %rcx
	rorxq	$56, %rcx, %r8
	movq	-56(%rsp), %rcx                 # 8-byte Reload
	xorq	%r15, %rcx
	rorxq	$46, %rcx, %r10
	andnq	%rax, %r10, %r11
	xorq	%r8, %r11
	movq	%r11, -112(%rsp)                # 8-byte Spill
	andnq	%r8, %rdi, %r11
	andnq	%r10, %r8, %r12
	xorq	%rdi, %r12
	andnq	%rdi, %rsi, %r8
	movq	40(%rsp), %rdi                  # 8-byte Reload
	xorq	%rax, %r8
	movq	%r8, -120(%rsp)                 # 8-byte Spill
	xorq	%rsi, %r11
	movq	%r11, -96(%rsp)                 # 8-byte Spill
	andnq	%rsi, %rax, %rax
	xorq	%r10, %rax
	movq	%rax, -56(%rsp)                 # 8-byte Spill
	movq	64(%rsp), %rax                  # 8-byte Reload
	xorq	%r9, %rax
	rorxq	$37, %rax, %rax
	movq	-128(%rsp), %rsi                # 8-byte Reload
	xorq	%r15, %rsi
	rorxq	$28, %rsi, %rsi
	movq	-24(%rsp), %r8                  # 8-byte Reload
	xorq	%rbx, %r8
	rorxq	$54, %r8, %r8
	movq	-72(%rsp), %r10                 # 8-byte Reload
	xorq	%r14, %r10
	rorxq	$49, %r10, %r14
	movq	-64(%rsp), %rcx                 # 8-byte Reload
	xorq	%rdx, %rcx
	rorxq	$8, %rcx, %r13
	andnq	%rax, %r13, %r10
	xorq	%r14, %r10
	andnq	%r14, %r8, %r11
	andnq	%r13, %r14, %r14
	xorq	%r8, %r14
	movq	%r14, -72(%rsp)                 # 8-byte Spill
	andnq	%r8, %rsi, %r8
	xorq	%rax, %r8
	movq	%r8, -64(%rsp)                  # 8-byte Spill
	xorq	%rsi, %r11
	movq	%r11, -128(%rsp)                # 8-byte Spill
	andnq	%rsi, %rax, %r11
	xorq	%r13, %r11
	movq	24(%rsp), %rax                  # 8-byte Reload
	xorq	72(%rsp), %rax                  # 8-byte Folded Reload
	xorq	56(%rsp), %rdx                  # 8-byte Folded Reload
	xorq	-16(%rsp), %r9                  # 8-byte Folded Reload
	xorq	32(%rsp), %r15                  # 8-byte Folded Reload
	xorq	-32(%rsp), %rbx                 # 8-byte Folded Reload
	rorxq	$2, %rax, %rax
	rorxq	$9, %rdx, %rdx
	rorxq	$25, %r9, %rcx
	rorxq	$23, %r15, %rsi
	rorxq	$62, %rbx, %r8
	andnq	%rax, %r8, %r14
	xorq	%rsi, %r14
	andnq	%rsi, %rcx, %r13
	andnq	%r8, %rsi, %r15
	xorq	%rcx, %r15
	andnq	%rcx, %rdx, %rsi
	xorq	%rax, %rsi
	xorq	%rdx, %r13
	andnq	%rdx, %rax, %rbx
	xorq	%r8, %rbx
	addq	$2, %rdi
	movq	%rdi, %rax
	cmpq	$22, %rdi
	jb	.LBB0_1
# %bb.2:
	movq	80(%rsp), %rax                  # 8-byte Reload
	movq	%rbp, (%rax)
	movq	-8(%rsp), %rcx                  # 8-byte Reload
	movq	%rcx, 8(%rax)
	movq	16(%rsp), %rcx                  # 8-byte Reload
	movq	%rcx, 16(%rax)
	movq	-40(%rsp), %rcx                 # 8-byte Reload
	movq	%rcx, 24(%rax)
	movq	(%rsp), %rcx                    # 8-byte Reload
	movq	%rcx, 32(%rax)
	movq	-48(%rsp), %rcx                 # 8-byte Reload
	movq	%rcx, 40(%rax)
	movq	-80(%rsp), %rcx                 # 8-byte Reload
	movq	%rcx, 48(%rax)
	movq	-104(%rsp), %rcx                # 8-byte Reload
	movq	%rcx, 56(%rax)
	movq	8(%rsp), %rcx                   # 8-byte Reload
	movq	%rcx, 64(%rax)
	movq	-88(%rsp), %rcx                 # 8-byte Reload
	movq	%rcx, 72(%rax)
	movq	-120(%rsp), %rcx                # 8-byte Reload
	movq	%rcx, 80(%rax)
	movq	-96(%rsp), %rcx                 # 8-byte Reload
	movq	%rcx, 88(%rax)
	movq	%r12, 96(%rax)
	movq	-112(%rsp), %rcx                # 8-byte Reload
	movq	%rcx, 104(%rax)
	movq	-56(%rsp), %rcx                 # 8-byte Reload
	movq	%rcx, 112(%rax)
	movq	-64(%rsp), %rcx                 # 8-byte Reload
	movq	%rcx, 120(%rax)
	movq	-128(%rsp), %rcx                # 8-byte Reload
	movq	%rcx, 128(%rax)
	movq	-72(%rsp), %rcx                 # 8-byte Reload
	movq	%rcx, 136(%rax)
	movq	%r10, 144(%rax)
	movq	%r11, 152(%rax)
	movq	%rsi, 160(%rax)
	movq	%r13, 168(%rax)
	movq	%r15, 176(%rax)
	movq	%r14, 184(%rax)
	movq	%rbx, 192(%rax)
	addq	$96, %rsp
	popq	%rbx
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	popq	%rbp
	retq
.Lfunc_end0:
	.size	pq_perm, .Lfunc_end0-pq_perm
                                        # -- End function
	.type	mld_KeccakF_RoundConstants,@object # @mld_KeccakF_RoundConstants
	.section	.rodata,"a",@progbits
	.p2align	4, 0x0
mld_KeccakF_RoundConstants:
	.quad	1                               # 0x1
	.quad	32898                           # 0x8082
	.quad	-9223372036854742902            # 0x800000000000808a
	.quad	-9223372034707259392            # 0x8000000080008000
	.quad	32907                           # 0x808b
	.quad	2147483649                      # 0x80000001
	.quad	-9223372034707259263            # 0x8000000080008081
	.quad	-9223372036854743031            # 0x8000000000008009
	.quad	138                             # 0x8a
	.quad	136                             # 0x88
	.quad	2147516425                      # 0x80008009
	.quad	2147483658                      # 0x8000000a
	.quad	2147516555                      # 0x8000808b
	.quad	-9223372036854775669            # 0x800000000000008b
	.quad	-9223372036854742903            # 0x8000000000008089
	.quad	-9223372036854743037            # 0x8000000000008003
	.quad	-9223372036854743038            # 0x8000000000008002
	.quad	-9223372036854775680            # 0x8000000000000080
	.quad	32778                           # 0x800a
	.quad	-9223372034707292150            # 0x800000008000000a
	.quad	-9223372034707259263            # 0x8000000080008081
	.quad	-9223372036854742912            # 0x8000000000008080
	.quad	2147483649                      # 0x80000001
	.quad	-9223372034707259384            # 0x8000000080008008
	.size	mld_KeccakF_RoundConstants, 192

	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",@progbits
