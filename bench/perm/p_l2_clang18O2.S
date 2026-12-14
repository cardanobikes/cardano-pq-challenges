	.text
	.file	"loop2.c"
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
	subq	$224, %rsp
	movq	(%rdi), %rbp
	movq	8(%rdi), %rax
	movq	%rax, 128(%rsp)                 # 8-byte Spill
	movq	40(%rdi), %rax
	movq	%rax, 120(%rsp)                 # 8-byte Spill
	movq	80(%rdi), %rax
	movq	%rax, 8(%rsp)                   # 8-byte Spill
	movq	120(%rdi), %rax
	movq	%rax, 64(%rsp)                  # 8-byte Spill
	movq	160(%rdi), %rsi
	movq	48(%rdi), %r14
	movq	88(%rdi), %rax
	movq	%rax, 56(%rsp)                  # 8-byte Spill
	movq	128(%rdi), %rax
	movq	%rax, (%rsp)                    # 8-byte Spill
	movq	168(%rdi), %r11
	movq	16(%rdi), %rax
	movq	%rax, 152(%rsp)                 # 8-byte Spill
	movq	56(%rdi), %rax
	movq	%rax, 48(%rsp)                  # 8-byte Spill
	movq	96(%rdi), %r9
	movq	136(%rdi), %rax
	movq	%rax, 32(%rsp)                  # 8-byte Spill
	movq	176(%rdi), %r15
	movq	24(%rdi), %rax
	movq	%rax, 112(%rsp)                 # 8-byte Spill
	movq	64(%rdi), %rax
	movq	%rax, 144(%rsp)                 # 8-byte Spill
	movq	104(%rdi), %rax
	movq	%rax, 40(%rsp)                  # 8-byte Spill
	movq	144(%rdi), %r10
	movq	184(%rdi), %r13
	movq	32(%rdi), %rax
	movq	%rax, 136(%rsp)                 # 8-byte Spill
	movq	72(%rdi), %rax
	movq	%rax, 24(%rsp)                  # 8-byte Spill
	movq	112(%rdi), %rax
	movq	%rax, 72(%rsp)                  # 8-byte Spill
	movq	152(%rdi), %rax
	movq	%rax, 16(%rsp)                  # 8-byte Spill
	movq	%rdi, 200(%rsp)                 # 8-byte Spill
	movq	192(%rdi), %rbx
	movq	$-2, %rax
	.p2align	4, 0x90
.LBB0_1:                                # =>This Inner Loop Header: Depth=1
	movq	%rax, 160(%rsp)                 # 8-byte Spill
	movq	120(%rsp), %rax                 # 8-byte Reload
	xorq	%rbp, %rax
	movq	8(%rsp), %rdx                   # 8-byte Reload
	xorq	64(%rsp), %rdx                  # 8-byte Folded Reload
	xorq	%rax, %rdx
	movq	%r14, %r8
	movq	%r14, %rcx
	xorq	128(%rsp), %rcx                 # 8-byte Folded Reload
	movq	56(%rsp), %rax                  # 8-byte Reload
	xorq	(%rsp), %rax                    # 8-byte Folded Reload
	xorq	%rcx, %rax
	movq	%r11, 80(%rsp)                  # 8-byte Spill
	movq	48(%rsp), %r12                  # 8-byte Reload
	xorq	152(%rsp), %r12                 # 8-byte Folded Reload
	movq	%r9, %rcx
	xorq	32(%rsp), %rcx                  # 8-byte Folded Reload
	xorq	%r12, %rcx
	movq	%r13, %r14
	movq	%r13, 96(%rsp)                  # 8-byte Spill
	movq	144(%rsp), %r13                 # 8-byte Reload
	xorq	112(%rsp), %r13                 # 8-byte Folded Reload
	movq	40(%rsp), %r12                  # 8-byte Reload
	xorq	%r10, %r12
	xorq	%r13, %r12
	movq	24(%rsp), %r13                  # 8-byte Reload
	xorq	136(%rsp), %r13                 # 8-byte Folded Reload
	movq	%r9, %rdi
	movq	%rsi, %r9
	movq	%rsi, 104(%rsp)                 # 8-byte Spill
	movq	72(%rsp), %rsi                  # 8-byte Reload
	xorq	16(%rsp), %rsi                  # 8-byte Folded Reload
	xorq	%r13, %rsi
	xorq	%r9, %rdx
	xorq	%r11, %rax
	xorq	%r15, %rcx
	xorq	%r14, %r12
	xorq	%rbx, %rsi
	rorxq	$63, %r12, %r13
	xorq	%rax, %r13
	rorxq	$63, %rax, %rax
	xorq	%rsi, %rax
	movq	%rax, %r11
	rorxq	$63, %rsi, %rax
	xorq	%rcx, %rax
	rorxq	$63, %rcx, %rcx
	xorq	%rdx, %rcx
	rorxq	$63, %rdx, %rdx
	xorq	%r12, %rdx
	xorq	%r11, %rbp
	movq	%r11, %r12
	xorq	%rcx, %r8
	rorxq	$20, %r8, %r14
	xorq	%r13, %rdi
	rorxq	$21, %rdi, %rsi
	xorq	%rax, %r10
	rorxq	$43, %r10, %r9
	xorq	%rdx, %rbx
	rorxq	$50, %rbx, %r10
	andnq	%rbp, %r10, %rbx
	xorq	%r9, %rbx
	movq	%rbx, 88(%rsp)                  # 8-byte Spill
	andnq	%r9, %rsi, %rbx
	andnq	%r10, %r9, %r9
	xorq	%rsi, %r9
	movq	%r9, 192(%rsp)                  # 8-byte Spill
	andnq	%rsi, %r14, %r9
	leaq	RC(%rip), %rsi
	movq	160(%rsp), %rdi                 # 8-byte Reload
	xorq	16(%rsi,%rdi,8), %r9
	xorq	%rbp, %r9
	movq	%r9, 208(%rsp)                  # 8-byte Spill
	xorq	%r14, %rbx
	movq	%rbx, 168(%rsp)                 # 8-byte Spill
	andnq	%r14, %rbp, %rsi
	xorq	%r10, %rsi
	movq	%rsi, 176(%rsp)                 # 8-byte Spill
	movq	112(%rsp), %r8                  # 8-byte Reload
	xorq	%rax, %r8
	rorxq	$36, %r8, %r10
	movq	24(%rsp), %rsi                  # 8-byte Reload
	xorq	%rdx, %rsi
	rorxq	$44, %rsi, %rsi
	movq	8(%rsp), %r8                    # 8-byte Reload
	xorq	%r11, %r8
	rorxq	$61, %r8, %r11
	movq	(%rsp), %rdi                    # 8-byte Reload
	xorq	%rcx, %rdi
	rorxq	$19, %rdi, %rdi
	xorq	%r13, %r15
	rorxq	$3, %r15, %rbx
	andnq	%r10, %rbx, %r9
	xorq	%rdi, %r9
	movq	%r9, 184(%rsp)                  # 8-byte Spill
	andnq	%rdi, %r11, %rbp
	andnq	%rbx, %rdi, %rdi
	xorq	%r11, %rdi
	movq	%rdi, 8(%rsp)                   # 8-byte Spill
	andnq	%r11, %rsi, %rdi
	xorq	%r10, %rdi
	movq	%rdi, (%rsp)                    # 8-byte Spill
	xorq	%rsi, %rbp
	andnq	%rsi, %r10, %rsi
	xorq	%rbx, %rsi
	movq	%rsi, 24(%rsp)                  # 8-byte Spill
	movq	128(%rsp), %rsi                 # 8-byte Reload
	xorq	%rcx, %rsi
	rorxq	$63, %rsi, %rdi
	movq	48(%rsp), %rsi                  # 8-byte Reload
	xorq	%r13, %rsi
	rorxq	$58, %rsi, %rsi
	movq	40(%rsp), %r9                   # 8-byte Reload
	xorq	%rax, %r9
	rorxq	$39, %r9, %r11
	movq	16(%rsp), %r9                   # 8-byte Reload
	xorq	%rdx, %r9
	rorxq	$56, %r9, %r10
	movq	104(%rsp), %r8                  # 8-byte Reload
	xorq	%r12, %r8
	rorxq	$46, %r8, %r8
	andnq	%rdi, %r8, %r9
	xorq	%r10, %r9
	movq	%r9, 40(%rsp)                   # 8-byte Spill
	andnq	%r10, %r11, %r9
	andnq	%r8, %r10, %r10
	xorq	%r11, %r10
	andnq	%r11, %rsi, %r11
	xorq	%rdi, %r11
	movq	%r11, 48(%rsp)                  # 8-byte Spill
	xorq	%rsi, %r9
	movq	%r9, 16(%rsp)                   # 8-byte Spill
	andnq	%rsi, %rdi, %rsi
	xorq	%r8, %rsi
	movq	%rsi, 104(%rsp)                 # 8-byte Spill
	movq	136(%rsp), %rsi                 # 8-byte Reload
	xorq	%rdx, %rsi
	rorxq	$37, %rsi, %rsi
	movq	120(%rsp), %rdi                 # 8-byte Reload
	xorq	%r12, %rdi
	movq	%r12, %rbx
	rorxq	$28, %rdi, %r8
	movq	56(%rsp), %rdi                  # 8-byte Reload
	xorq	%rcx, %rdi
	rorxq	$54, %rdi, %r11
	movq	32(%rsp), %rdi                  # 8-byte Reload
	xorq	%r13, %rdi
	rorxq	$49, %rdi, %r15
	movq	96(%rsp), %rdi                  # 8-byte Reload
	xorq	%rax, %rdi
	rorxq	$8, %rdi, %r12
	andnq	%rsi, %r12, %r9
	xorq	%r15, %r9
	andnq	%r15, %r11, %r14
	andnq	%r12, %r15, %rdi
	xorq	%r11, %rdi
	movq	%rdi, 32(%rsp)                  # 8-byte Spill
	andnq	%r11, %r8, %rdi
	xorq	%rsi, %rdi
	movq	%rdi, 96(%rsp)                  # 8-byte Spill
	xorq	%r8, %r14
	andnq	%r8, %rsi, %rsi
	xorq	%r12, %rsi
	movq	%rsi, 56(%rsp)                  # 8-byte Spill
	xorq	152(%rsp), %r13                 # 8-byte Folded Reload
	xorq	144(%rsp), %rax                 # 8-byte Folded Reload
	xorq	72(%rsp), %rdx                  # 8-byte Folded Reload
	movq	%rbx, %rsi
	xorq	64(%rsp), %rsi                  # 8-byte Folded Reload
	xorq	80(%rsp), %rcx                  # 8-byte Folded Reload
	rorxq	$2, %r13, %r8
	rorxq	$9, %rax, %rax
	rorxq	$25, %rdx, %rdx
	rorxq	$23, %rsi, %rsi
	rorxq	$62, %rcx, %rcx
	andnq	%r8, %rcx, %rdi
	xorq	%rsi, %rdi
	movq	%rdi, %r12
	movq	%rdi, 64(%rsp)                  # 8-byte Spill
	andnq	%rsi, %rdx, %rdi
	andnq	%rcx, %rsi, %r11
	xorq	%rdx, %r11
	andnq	%rdx, %rax, %rdx
	xorq	%r8, %rdx
	movq	%rdx, %rsi
	movq	%rdx, 72(%rsp)                  # 8-byte Spill
	xorq	%rax, %rdi
	movq	%rdi, %r13
	movq	%rdi, 216(%rsp)                 # 8-byte Spill
	andnq	%rax, %r8, %rdi
	xorq	%rcx, %rdi
	movq	%rbp, %rax
	xorq	%r14, %rax
	xorq	168(%rsp), %r13                 # 8-byte Folded Reload
	xorq	%rax, %r13
	movq	%r10, %rax
	xorq	8(%rsp), %rax                   # 8-byte Folded Reload
	movq	%r11, %r15
	xorq	192(%rsp), %r15                 # 8-byte Folded Reload
	xorq	%rax, %r15
	movq	88(%rsp), %r8                   # 8-byte Reload
	xorq	%r12, %r8
	movq	40(%rsp), %rdx                  # 8-byte Reload
	xorq	184(%rsp), %rdx                 # 8-byte Folded Reload
	xorq	%r8, %rdx
	movq	104(%rsp), %r8                  # 8-byte Reload
	xorq	176(%rsp), %r8                  # 8-byte Folded Reload
	movq	56(%rsp), %rcx                  # 8-byte Reload
	xorq	24(%rsp), %rcx                  # 8-byte Folded Reload
	xorq	%r8, %rcx
	movq	(%rsp), %rax                    # 8-byte Reload
	xorq	96(%rsp), %rax                  # 8-byte Folded Reload
	xorq	48(%rsp), %rax                  # 8-byte Folded Reload
	xorq	%rsi, %rax
	movq	208(%rsp), %rsi                 # 8-byte Reload
	xorq	%rsi, %rax
	xorq	16(%rsp), %r13                  # 8-byte Folded Reload
	xorq	32(%rsp), %r15                  # 8-byte Folded Reload
	xorq	%r9, %rdx
	xorq	%rdi, %rcx
	rorxq	$63, %rdx, %r8
	xorq	%r13, %r8
	movq	%r8, 80(%rsp)                   # 8-byte Spill
	rorxq	$63, %r13, %r12
	xorq	%rcx, %r12
	rorxq	$63, %rcx, %r13
	xorq	%r15, %r13
	rorxq	$63, %r15, %rbx
	xorq	%rax, %rbx
	rorxq	$63, %rax, %r15
	xorq	%rdx, %r15
	xorq	%r12, %rsi
	movq	%rsi, %rcx
	xorq	%rbx, %rbp
	rorxq	$20, %rbp, %rax
	xorq	%r8, %r10
	rorxq	$21, %r10, %rdx
	xorq	%r13, %r9
	rorxq	$43, %r9, %r9
	xorq	%r15, %rdi
	rorxq	$50, %rdi, %rsi
	andnq	%rcx, %rsi, %rdi
	xorq	%r9, %rdi
	movq	%rdi, 112(%rsp)                 # 8-byte Spill
	andnq	%r9, %rdx, %r10
	andnq	%rsi, %r9, %r9
	xorq	%rdx, %r9
	movq	%r9, 152(%rsp)                  # 8-byte Spill
	andnq	%rdx, %rax, %rbp
	movq	160(%rsp), %rdx                 # 8-byte Reload
	leaq	RC(%rip), %r9
	xorq	24(%r9,%rdx,8), %rbp
	xorq	%rcx, %rbp
	xorq	%rax, %r10
	movq	%r10, 128(%rsp)                 # 8-byte Spill
	andnq	%rax, %rcx, %rax
	xorq	%rsi, %rax
	movq	%rax, 136(%rsp)                 # 8-byte Spill
	movq	88(%rsp), %rax                  # 8-byte Reload
	xorq	%r13, %rax
	rorxq	$36, %rax, %rax
	movq	24(%rsp), %rcx                  # 8-byte Reload
	xorq	%r15, %rcx
	rorxq	$44, %rcx, %rdx
	movq	48(%rsp), %rcx                  # 8-byte Reload
	movq	%r12, %r8
	xorq	%r12, %rcx
	rorxq	$61, %rcx, %rsi
	xorq	%rbx, %r14
	rorxq	$19, %r14, %r9
	movq	80(%rsp), %rcx                  # 8-byte Reload
	xorq	%rcx, %r11
	rorxq	$3, %r11, %rdi
	andnq	%rax, %rdi, %r10
	xorq	%r9, %r10
	movq	%r10, 144(%rsp)                 # 8-byte Spill
	andnq	%r9, %rsi, %r10
	andnq	%rdi, %r9, %r9
	xorq	%rsi, %r9
	movq	%r9, 48(%rsp)                   # 8-byte Spill
	andnq	%rsi, %rdx, %rsi
	xorq	%rax, %rsi
	movq	%rsi, 120(%rsp)                 # 8-byte Spill
	xorq	%rdx, %r10
	movq	%r10, 88(%rsp)                  # 8-byte Spill
	andnq	%rdx, %rax, %rax
	xorq	%rdi, %rax
	movq	%rax, 24(%rsp)                  # 8-byte Spill
	movq	168(%rsp), %rax                 # 8-byte Reload
	xorq	%rbx, %rax
	movq	%rbx, %r12
	rorxq	$63, %rax, %rax
	movq	8(%rsp), %rdx                   # 8-byte Reload
	xorq	%rcx, %rdx
	movq	%rcx, %rbx
	rorxq	$58, %rdx, %rdx
	movq	40(%rsp), %rcx                  # 8-byte Reload
	xorq	%r13, %rcx
	rorxq	$39, %rcx, %rsi
	movq	56(%rsp), %rcx                  # 8-byte Reload
	xorq	%r15, %rcx
	rorxq	$56, %rcx, %rdi
	movq	72(%rsp), %rcx                  # 8-byte Reload
	xorq	%r8, %rcx
	rorxq	$46, %rcx, %r10
	andnq	%rax, %r10, %r9
	xorq	%rdi, %r9
	movq	%r9, 40(%rsp)                   # 8-byte Spill
	andnq	%rdi, %rsi, %r11
	andnq	%r10, %rdi, %r9
	movq	160(%rsp), %rdi                 # 8-byte Reload
	xorq	%rsi, %r9
	andnq	%rsi, %rdx, %rsi
	xorq	%rax, %rsi
	movq	%rsi, 8(%rsp)                   # 8-byte Spill
	xorq	%rdx, %r11
	movq	%r11, 56(%rsp)                  # 8-byte Spill
	andnq	%rdx, %rax, %rax
	xorq	%r10, %rax
	movq	%rax, 72(%rsp)                  # 8-byte Spill
	movq	176(%rsp), %rax                 # 8-byte Reload
	xorq	%r15, %rax
	rorxq	$37, %rax, %rax
	movq	(%rsp), %rdx                    # 8-byte Reload
	xorq	%r8, %rdx
	rorxq	$28, %rdx, %rdx
	movq	16(%rsp), %rsi                  # 8-byte Reload
	xorq	%r12, %rsi
	rorxq	$54, %rsi, %rsi
	movq	32(%rsp), %rcx                  # 8-byte Reload
	xorq	%rbx, %rcx
	rorxq	$49, %rcx, %rbx
	movq	64(%rsp), %rcx                  # 8-byte Reload
	xorq	%r13, %rcx
	rorxq	$8, %rcx, %r11
	andnq	%rax, %r11, %r10
	xorq	%rbx, %r10
	andnq	%rbx, %rsi, %r14
	andnq	%r11, %rbx, %rbx
	xorq	%rsi, %rbx
	movq	%rbx, 32(%rsp)                  # 8-byte Spill
	andnq	%rsi, %rdx, %rsi
	xorq	%rax, %rsi
	movq	%rsi, 64(%rsp)                  # 8-byte Spill
	xorq	%rdx, %r14
	movq	%r14, (%rsp)                    # 8-byte Spill
	movq	88(%rsp), %r14                  # 8-byte Reload
	andnq	%rdx, %rax, %rax
	xorq	%r11, %rax
	movq	%rax, 16(%rsp)                  # 8-byte Spill
	movq	80(%rsp), %rax                  # 8-byte Reload
	xorq	192(%rsp), %rax                 # 8-byte Folded Reload
	xorq	184(%rsp), %r13                 # 8-byte Folded Reload
	xorq	104(%rsp), %r15                 # 8-byte Folded Reload
	movq	%r8, %rcx
	xorq	96(%rsp), %rcx                  # 8-byte Folded Reload
	movq	%r12, %r11
	xorq	216(%rsp), %r11                 # 8-byte Folded Reload
	rorxq	$2, %rax, %rax
	rorxq	$9, %r13, %rdx
	rorxq	$25, %r15, %rsi
	rorxq	$23, %rcx, %r8
	rorxq	$62, %r11, %rcx
	andnq	%rax, %rcx, %r13
	xorq	%r8, %r13
	andnq	%r8, %rsi, %r11
	andnq	%rcx, %r8, %r15
	xorq	%rsi, %r15
	andnq	%rsi, %rdx, %rsi
	xorq	%rax, %rsi
	xorq	%rdx, %r11
	andnq	%rdx, %rax, %rbx
	xorq	%rcx, %rbx
	addq	$2, %rdi
	movq	%rdi, %rax
	cmpq	$22, %rdi
	jb	.LBB0_1
# %bb.2:
	movq	200(%rsp), %rax                 # 8-byte Reload
	movq	%rbp, (%rax)
	movq	120(%rsp), %rcx                 # 8-byte Reload
	movq	%rcx, 40(%rax)
	movq	8(%rsp), %rcx                   # 8-byte Reload
	movq	%rcx, 80(%rax)
	movq	64(%rsp), %rcx                  # 8-byte Reload
	movq	%rcx, 120(%rax)
	movq	%rsi, 160(%rax)
	movq	128(%rsp), %rcx                 # 8-byte Reload
	movq	%rcx, 8(%rax)
	movq	%r14, 48(%rax)
	movq	56(%rsp), %rcx                  # 8-byte Reload
	movq	%rcx, 88(%rax)
	movq	(%rsp), %rcx                    # 8-byte Reload
	movq	%rcx, 128(%rax)
	movq	%r11, 168(%rax)
	movq	152(%rsp), %rcx                 # 8-byte Reload
	movq	%rcx, 16(%rax)
	movq	48(%rsp), %rcx                  # 8-byte Reload
	movq	%rcx, 56(%rax)
	movq	%r9, 96(%rax)
	movq	32(%rsp), %rcx                  # 8-byte Reload
	movq	%rcx, 136(%rax)
	movq	%r15, 176(%rax)
	movq	112(%rsp), %rcx                 # 8-byte Reload
	movq	%rcx, 24(%rax)
	movq	144(%rsp), %rcx                 # 8-byte Reload
	movq	%rcx, 64(%rax)
	movq	40(%rsp), %rcx                  # 8-byte Reload
	movq	%rcx, 104(%rax)
	movq	%r10, 144(%rax)
	movq	%r13, 184(%rax)
	movq	136(%rsp), %rcx                 # 8-byte Reload
	movq	%rcx, 32(%rax)
	movq	24(%rsp), %rcx                  # 8-byte Reload
	movq	%rcx, 72(%rax)
	movq	72(%rsp), %rcx                  # 8-byte Reload
	movq	%rcx, 112(%rax)
	movq	16(%rsp), %rcx                  # 8-byte Reload
	movq	%rcx, 152(%rax)
	movq	%rbx, 192(%rax)
	addq	$224, %rsp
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
	.type	RC,@object                      # @RC
	.section	.rodata,"a",@progbits
	.p2align	4, 0x0
RC:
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
	.size	RC, 192

	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",@progbits
