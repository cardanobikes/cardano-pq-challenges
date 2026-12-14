	.text
	.file	"loop8.c"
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
	subq	$232, %rsp
	movq	(%rdi), %rax
	movq	%rax, 16(%rsp)                  # 8-byte Spill
	movq	8(%rdi), %rax
	movq	%rax, 144(%rsp)                 # 8-byte Spill
	movq	40(%rdi), %rax
	movq	%rax, 176(%rsp)                 # 8-byte Spill
	movq	80(%rdi), %r12
	movq	120(%rdi), %rax
	movq	%rax, 128(%rsp)                 # 8-byte Spill
	movq	160(%rdi), %rsi
	movq	48(%rdi), %r9
	movq	88(%rdi), %rax
	movq	%rax, 136(%rsp)                 # 8-byte Spill
	movq	128(%rdi), %rbp
	movq	168(%rdi), %r8
	movq	16(%rdi), %rax
	movq	%rax, 152(%rsp)                 # 8-byte Spill
	movq	56(%rdi), %rax
	movq	%rax, 48(%rsp)                  # 8-byte Spill
	movq	96(%rdi), %r11
	movq	136(%rdi), %rax
	movq	%rax, 40(%rsp)                  # 8-byte Spill
	movq	176(%rdi), %r15
	movq	24(%rdi), %rax
	movq	%rax, 120(%rsp)                 # 8-byte Spill
	movq	64(%rdi), %rax
	movq	%rax, 184(%rsp)                 # 8-byte Spill
	movq	104(%rdi), %rax
	movq	%rax, 32(%rsp)                  # 8-byte Spill
	movq	144(%rdi), %r14
	movq	184(%rdi), %rbx
	movq	32(%rdi), %rax
	movq	%rax, 160(%rsp)                 # 8-byte Spill
	movq	72(%rdi), %rax
	movq	%rax, 24(%rsp)                  # 8-byte Spill
	movq	112(%rdi), %rax
	movq	%rax, 96(%rsp)                  # 8-byte Spill
	movq	152(%rdi), %rax
	movq	%rax, 8(%rsp)                   # 8-byte Spill
	movq	%rdi, 224(%rsp)                 # 8-byte Spill
	movq	192(%rdi), %rax
	movq	$-8, 208(%rsp)                  # 8-byte Folded Spill
	.p2align	4, 0x90
.LBB0_1:                                # =>This Inner Loop Header: Depth=1
	movq	%r12, (%rsp)                    # 8-byte Spill
	movq	%r8, 64(%rsp)                   # 8-byte Spill
	movq	176(%rsp), %rcx                 # 8-byte Reload
	xorq	16(%rsp), %rcx                  # 8-byte Folded Reload
	movq	%r12, %r8
	xorq	128(%rsp), %r8                  # 8-byte Folded Reload
	xorq	%rcx, %r8
	movq	%r9, %rcx
	xorq	144(%rsp), %rcx                 # 8-byte Folded Reload
	movq	136(%rsp), %rdx                 # 8-byte Reload
	xorq	%rbp, %rdx
	xorq	%rcx, %rdx
	movq	48(%rsp), %rcx                  # 8-byte Reload
	xorq	152(%rsp), %rcx                 # 8-byte Folded Reload
	movq	%r11, %r13
	xorq	40(%rsp), %r13                  # 8-byte Folded Reload
	xorq	%rcx, %r13
	movq	184(%rsp), %rdi                 # 8-byte Reload
	xorq	120(%rsp), %rdi                 # 8-byte Folded Reload
	movq	32(%rsp), %rcx                  # 8-byte Reload
	xorq	%r14, %rcx
	xorq	%rdi, %rcx
	movq	24(%rsp), %rdi                  # 8-byte Reload
	xorq	160(%rsp), %rdi                 # 8-byte Folded Reload
	movq	%r9, %r12
	movq	%rbx, %r9
	movq	%rbx, 104(%rsp)                 # 8-byte Spill
	movq	96(%rsp), %rbx                  # 8-byte Reload
	xorq	8(%rsp), %rbx                   # 8-byte Folded Reload
	xorq	%rdi, %rbx
	xorq	%rsi, %r8
	xorq	64(%rsp), %rdx                  # 8-byte Folded Reload
	xorq	%r15, %r13
	xorq	%r9, %rcx
	xorq	%rax, %rbx
	rorxq	$63, %rcx, %rdi
	xorq	%rdx, %rdi
	movq	%rdi, %r9
	rorxq	$63, %rdx, %rdx
	xorq	%rbx, %rdx
	rorxq	$63, %rbx, %rdi
	xorq	%r13, %rdi
	rorxq	$63, %r13, %r13
	xorq	%r8, %r13
	rorxq	$63, %r8, %r8
	xorq	%rcx, %r8
	movq	16(%rsp), %r10                  # 8-byte Reload
	xorq	%rdx, %r10
	xorq	%r13, %r12
	rorxq	$20, %r12, %rcx
	xorq	%r9, %r11
	movq	%r9, %r12
	rorxq	$21, %r11, %r9
	xorq	%rdi, %r14
	rorxq	$43, %r14, %r11
	xorq	%r8, %rax
	rorxq	$50, %rax, %rax
	andnq	%r10, %rax, %r14
	movq	%r10, 16(%rsp)                  # 8-byte Spill
	xorq	%r11, %r14
	movq	%r14, 72(%rsp)                  # 8-byte Spill
	andnq	%r11, %r9, %rbx
	andnq	%rax, %r11, %r11
	xorq	%r9, %r11
	movq	%r11, 112(%rsp)                 # 8-byte Spill
	andnq	%r9, %rcx, %r9
	movq	%r9, 192(%rsp)                  # 8-byte Spill
	xorq	%rcx, %rbx
	movq	%rbx, 80(%rsp)                  # 8-byte Spill
	andnq	%rcx, %r10, %rcx
	xorq	%rax, %rcx
	movq	%rcx, 88(%rsp)                  # 8-byte Spill
	movq	120(%rsp), %rax                 # 8-byte Reload
	xorq	%rdi, %rax
	rorxq	$36, %rax, %rax
	movq	24(%rsp), %rcx                  # 8-byte Reload
	xorq	%r8, %rcx
	movq	(%rsp), %r9                     # 8-byte Reload
	xorq	%rdx, %r9
	rorxq	$44, %rcx, %rcx
	rorxq	$61, %r9, %r9
	xorq	%r13, %rbp
	xorq	%r12, %r15
	rorxq	$19, %rbp, %r11
	rorxq	$3, %r15, %rbx
	andnq	%rax, %rbx, %r14
	xorq	%r11, %r14
	movq	%r14, 120(%rsp)                 # 8-byte Spill
	andnq	%r11, %r9, %r10
	andnq	%rbx, %r11, %r11
	xorq	%r9, %r11
	movq	%r11, (%rsp)                    # 8-byte Spill
	andnq	%r9, %rcx, %r9
	xorq	%rax, %r9
	movq	%r9, 24(%rsp)                   # 8-byte Spill
	xorq	%rcx, %r10
	movq	%r10, 168(%rsp)                 # 8-byte Spill
	andnq	%rcx, %rax, %rax
	xorq	%rbx, %rax
	movq	%rax, 56(%rsp)                  # 8-byte Spill
	movq	144(%rsp), %rax                 # 8-byte Reload
	xorq	%r13, %rax
	rorxq	$63, %rax, %rax
	movq	48(%rsp), %rcx                  # 8-byte Reload
	xorq	%r12, %rcx
	movq	32(%rsp), %r9                   # 8-byte Reload
	xorq	%rdi, %r9
	rorxq	$58, %rcx, %rcx
	rorxq	$39, %r9, %r9
	movq	8(%rsp), %r10                   # 8-byte Reload
	xorq	%r8, %r10
	xorq	%rdx, %rsi
	rorxq	$56, %r10, %r10
	rorxq	$46, %rsi, %rsi
	andnq	%rax, %rsi, %r11
	xorq	%r10, %r11
	movq	%r11, 32(%rsp)                  # 8-byte Spill
	andnq	%r10, %r9, %r11
	andnq	%rsi, %r10, %rbp
	xorq	%r9, %rbp
	andnq	%r9, %rcx, %r9
	xorq	%rax, %r9
	movq	%r9, 8(%rsp)                    # 8-byte Spill
	xorq	%rcx, %r11
	movq	%r11, 48(%rsp)                  # 8-byte Spill
	andnq	%rcx, %rax, %rax
	xorq	%rsi, %rax
	movq	%rax, 144(%rsp)                 # 8-byte Spill
	movq	40(%rsp), %r9                   # 8-byte Reload
	movq	%r12, %r14
	xorq	%r12, %r9
	xorq	152(%rsp), %r14                 # 8-byte Folded Reload
	movq	104(%rsp), %r11                 # 8-byte Reload
	xorq	%rdi, %r11
	xorq	184(%rsp), %rdi                 # 8-byte Folded Reload
	movq	160(%rsp), %rax                 # 8-byte Reload
	xorq	%r8, %rax
	rorxq	$37, %rax, %rax
	movq	176(%rsp), %rcx                 # 8-byte Reload
	xorq	%rdx, %rcx
	movq	136(%rsp), %rsi                 # 8-byte Reload
	xorq	%r13, %rsi
	rorxq	$28, %rcx, %rcx
	rorxq	$54, %rsi, %rsi
	rorxq	$49, %r9, %r10
	rorxq	$8, %r11, %r11
	andnq	%r11, %r10, %r9
	xorq	%rsi, %r9
	movq	%r9, 104(%rsp)                  # 8-byte Spill
	andnq	%rsi, %rcx, %rbx
	andnq	%r10, %rsi, %r9
	xorq	%rax, %rbx
	movq	%rbx, 136(%rsp)                 # 8-byte Spill
	xorq	%rcx, %r9
	andnq	%rcx, %rax, %r15
	andnq	%rax, %r11, %rbx
	xorq	%r10, %rbx
	xorq	96(%rsp), %r8                   # 8-byte Folded Reload
	xorq	128(%rsp), %rdx                 # 8-byte Folded Reload
	xorq	64(%rsp), %r13                  # 8-byte Folded Reload
	xorq	%r11, %r15
	movq	%r15, 216(%rsp)                 # 8-byte Spill
	rorxq	$2, %r14, %rax
	rorxq	$9, %rdi, %rcx
	rorxq	$25, %r8, %rsi
	rorxq	$23, %rdx, %rdx
	rorxq	$62, %r13, %r10
	andnq	%rax, %r10, %rdi
	xorq	%rdx, %rdi
	movq	%rdi, %r11
	movq	%rdi, 200(%rsp)                 # 8-byte Spill
	andnq	%rdx, %rsi, %r8
	andnq	%r10, %rdx, %rdi
	xorq	%rsi, %rdi
	andnq	%rsi, %rcx, %r14
	xorq	%rax, %r14
	xorq	%rcx, %r8
	movq	%r8, %rdx
	movq	%r8, 96(%rsp)                   # 8-byte Spill
	andnq	%rcx, %rax, %rsi
	xorq	%r10, %rsi
	movq	168(%rsp), %rcx                 # 8-byte Reload
	xorq	%r9, %rcx
	xorq	80(%rsp), %rdx                  # 8-byte Folded Reload
	xorq	%rcx, %rdx
	movq	%rbp, %rcx
	xorq	(%rsp), %rcx                    # 8-byte Folded Reload
	movq	%rdi, %r10
	xorq	112(%rsp), %r10                 # 8-byte Folded Reload
	xorq	%rcx, %r10
	leaq	RC(%rip), %rax
	movq	208(%rsp), %rcx                 # 8-byte Reload
	movq	192(%rsp), %r12                 # 8-byte Reload
	xorq	64(%rax,%rcx,8), %r12
	xorq	16(%rsp), %r12                  # 8-byte Folded Reload
	movq	72(%rsp), %rcx                  # 8-byte Reload
	xorq	%r11, %rcx
	movq	32(%rsp), %r13                  # 8-byte Reload
	xorq	120(%rsp), %r13                 # 8-byte Folded Reload
	xorq	%rcx, %r13
	movq	144(%rsp), %rcx                 # 8-byte Reload
	xorq	88(%rsp), %rcx                  # 8-byte Folded Reload
	xorq	56(%rsp), %r15                  # 8-byte Folded Reload
	xorq	%rcx, %r15
	movq	24(%rsp), %rax                  # 8-byte Reload
	xorq	136(%rsp), %rax                 # 8-byte Folded Reload
	xorq	8(%rsp), %rax                   # 8-byte Folded Reload
	xorq	%r14, %rax
	xorq	48(%rsp), %rdx                  # 8-byte Folded Reload
	xorq	104(%rsp), %r10                 # 8-byte Folded Reload
	xorq	%rbx, %r13
	xorq	%rsi, %r15
	rorxq	$63, %r13, %r8
	xorq	%rdx, %r8
	rorxq	$63, %rdx, %rcx
	xorq	%r15, %rcx
	rorxq	$63, %r15, %rdx
	xorq	%r12, %rax
	xorq	%r10, %rdx
	rorxq	$63, %r10, %r10
	xorq	%rax, %r10
	rorxq	$63, %rax, %r11
	xorq	%r13, %r11
	xorq	%rcx, %r12
	movq	%r12, 192(%rsp)                 # 8-byte Spill
	xorq	%r8, %rbp
	movq	168(%rsp), %r13                 # 8-byte Reload
	xorq	%r10, %r13
	rorxq	$21, %rbp, %rax
	xorq	%rdx, %rbx
	rorxq	$43, %rbx, %rbx
	rorxq	$20, %r13, %r13
	xorq	%r11, %rsi
	rorxq	$50, %rsi, %rsi
	andnq	%r12, %rsi, %rbp
	xorq	%rbx, %rbp
	movq	%rbp, 64(%rsp)                  # 8-byte Spill
	andnq	%rbx, %rax, %rbp
	andnq	%rsi, %rbx, %rbx
	xorq	%rax, %rbx
	movq	%rbx, 152(%rsp)                 # 8-byte Spill
	andnq	%rax, %r13, %rax
	movq	%rax, 160(%rsp)                 # 8-byte Spill
	xorq	%r13, %rbp
	movq	%rbp, 40(%rsp)                  # 8-byte Spill
	andnq	%r13, %r12, %rax
	xorq	%rsi, %rax
	movq	%rax, 184(%rsp)                 # 8-byte Spill
	movq	72(%rsp), %rax                  # 8-byte Reload
	xorq	%rdx, %rax
	rorxq	$36, %rax, %rax
	movq	8(%rsp), %rsi                   # 8-byte Reload
	xorq	%rcx, %rsi
	rorxq	$61, %rsi, %rsi
	movq	56(%rsp), %rbx                  # 8-byte Reload
	xorq	%r11, %rbx
	xorq	%r10, %r9
	rorxq	$19, %r9, %r9
	xorq	%r8, %rdi
	rorxq	$44, %rbx, %rbx
	rorxq	$3, %rdi, %rdi
	andnq	%rax, %rdi, %r12
	xorq	%r9, %r12
	movq	%r12, 128(%rsp)                 # 8-byte Spill
	andnq	%r9, %rsi, %rbp
	andnq	%rdi, %r9, %r9
	xorq	%rsi, %r9
	movq	%r9, 8(%rsp)                    # 8-byte Spill
	andnq	%rsi, %rbx, %rsi
	xorq	%rax, %rsi
	movq	%rsi, 176(%rsp)                 # 8-byte Spill
	xorq	%rbx, %rbp
	andnq	%rbx, %rax, %rax
	xorq	%rdi, %rax
	movq	%rax, 72(%rsp)                  # 8-byte Spill
	movq	80(%rsp), %rsi                  # 8-byte Reload
	xorq	%r10, %rsi
	movq	(%rsp), %rax                    # 8-byte Reload
	xorq	%r8, %rax
	rorxq	$58, %rax, %rax
	movq	32(%rsp), %rdi                  # 8-byte Reload
	xorq	%rdx, %rdi
	rorxq	$63, %rsi, %rsi
	rorxq	$39, %rdi, %rdi
	movq	216(%rsp), %r9                  # 8-byte Reload
	xorq	%r11, %r9
	xorq	%rcx, %r14
	rorxq	$56, %r9, %r9
	rorxq	$46, %r14, %rbx
	andnq	%rsi, %rbx, %r14
	xorq	%r9, %r14
	movq	%r14, 80(%rsp)                  # 8-byte Spill
	andnq	%r9, %rdi, %r15
	andnq	%rbx, %r9, %r14
	xorq	%rdi, %r14
	andnq	%rdi, %rax, %rdi
	xorq	%rsi, %rdi
	movq	%rdi, (%rsp)                    # 8-byte Spill
	xorq	%rax, %r15
	movq	%r15, 56(%rsp)                  # 8-byte Spill
	andnq	%rax, %rsi, %rax
	xorq	%rbx, %rax
	movq	%rax, 32(%rsp)                  # 8-byte Spill
	movq	104(%rsp), %r9                  # 8-byte Reload
	xorq	%r8, %r9
	xorq	112(%rsp), %r8                  # 8-byte Folded Reload
	movq	200(%rsp), %rbx                 # 8-byte Reload
	xorq	%rdx, %rbx
	xorq	120(%rsp), %rdx                 # 8-byte Folded Reload
	movq	88(%rsp), %rsi                  # 8-byte Reload
	xorq	%r11, %rsi
	movq	24(%rsp), %rax                  # 8-byte Reload
	xorq	%rcx, %rax
	rorxq	$28, %rax, %rax
	movq	48(%rsp), %rdi                  # 8-byte Reload
	xorq	%r10, %rdi
	rorxq	$37, %rsi, %rsi
	rorxq	$54, %rdi, %rdi
	rorxq	$49, %r9, %r9
	rorxq	$8, %rbx, %rbx
	andnq	%rbx, %r9, %r13
	xorq	%rdi, %r13
	movq	%r13, 200(%rsp)                 # 8-byte Spill
	andnq	%rdi, %rax, %r12
	andnq	%r9, %rdi, %r15
	xorq	%rsi, %r12
	movq	%r12, 112(%rsp)                 # 8-byte Spill
	xorq	%rax, %r15
	andnq	%rax, %rsi, %rax
	andnq	%rsi, %rbx, %rdi
	xorq	%r9, %rdi
	xorq	144(%rsp), %r11                 # 8-byte Folded Reload
	xorq	136(%rsp), %rcx                 # 8-byte Folded Reload
	xorq	96(%rsp), %r10                  # 8-byte Folded Reload
	xorq	%rbx, %rax
	movq	%rax, 48(%rsp)                  # 8-byte Spill
	rorxq	$2, %r8, %rax
	rorxq	$9, %rdx, %rdx
	rorxq	$23, %rcx, %rcx
	rorxq	$25, %r11, %rsi
	rorxq	$62, %r10, %r8
	andnq	%rax, %r8, %r9
	xorq	%rcx, %r9
	movq	%r9, %r11
	movq	%r9, 168(%rsp)                  # 8-byte Spill
	andnq	%rcx, %rsi, %r9
	andnq	%r8, %rcx, %r10
	xorq	%rsi, %r10
	andnq	%rsi, %rdx, %r12
	xorq	%rax, %r12
	xorq	%rdx, %r9
	movq	%r9, 104(%rsp)                  # 8-byte Spill
	andnq	%rdx, %rax, %rax
	xorq	%r8, %rax
	movq	40(%rsp), %rcx                  # 8-byte Reload
	xorq	%rbp, %rcx
	xorq	56(%rsp), %rcx                  # 8-byte Folded Reload
	movq	%r15, %rdx
	xorq	%r9, %rdx
	xorq	%rcx, %rdx
	movq	208(%rsp), %rcx                 # 8-byte Reload
	leaq	RC(%rip), %rsi
	movq	160(%rsp), %rbx                 # 8-byte Reload
	xorq	72(%rsi,%rcx,8), %rbx
	xorq	192(%rsp), %rbx                 # 8-byte Folded Reload
	movq	152(%rsp), %rcx                 # 8-byte Reload
	xorq	8(%rsp), %rcx                   # 8-byte Folded Reload
	movq	%r14, %rsi
	xorq	%r13, %rsi
	xorq	%rcx, %rsi
	movq	128(%rsp), %r8                  # 8-byte Reload
	xorq	80(%rsp), %r8                   # 8-byte Folded Reload
	xorq	64(%rsp), %r8                   # 8-byte Folded Reload
	movq	%rdi, %rcx
	xorq	%r11, %rcx
	xorq	%r8, %rcx
	movq	184(%rsp), %r8                  # 8-byte Reload
	xorq	32(%rsp), %r8                   # 8-byte Folded Reload
	xorq	72(%rsp), %r8                   # 8-byte Folded Reload
	movq	48(%rsp), %r11                  # 8-byte Reload
	xorq	%rax, %r11
	xorq	%r8, %r11
	movq	(%rsp), %r13                    # 8-byte Reload
	xorq	112(%rsp), %r13                 # 8-byte Folded Reload
	xorq	176(%rsp), %r13                 # 8-byte Folded Reload
	xorq	%r12, %r13
	xorq	%r10, %rsi
	rorxq	$63, %rcx, %r9
	xorq	%rdx, %r9
	rorxq	$63, %rdx, %r8
	xorq	%r11, %r8
	rorxq	$63, %r11, %r11
	xorq	%rbx, %r13
	xorq	%rsi, %r11
	rorxq	$63, %rsi, %rsi
	xorq	%r13, %rsi
	rorxq	$63, %r13, %rdx
	xorq	%rcx, %rdx
	xorq	%r8, %rbx
	xorq	%r9, %r14
	xorq	%rsi, %rbp
	rorxq	$21, %r14, %rcx
	xorq	%r11, %rdi
	rorxq	$43, %rdi, %rdi
	rorxq	$20, %rbp, %r14
	xorq	%rdx, %rax
	rorxq	$50, %rax, %rax
	andnq	%rbx, %rax, %r13
	movq	%rbx, 160(%rsp)                 # 8-byte Spill
	xorq	%rdi, %r13
	movq	%r13, 144(%rsp)                 # 8-byte Spill
	andnq	%rdi, %rcx, %r13
	andnq	%rax, %rdi, %rdi
	xorq	%rcx, %rdi
	movq	%rdi, 96(%rsp)                  # 8-byte Spill
	andnq	%rcx, %r14, %rcx
	movq	%rcx, 16(%rsp)                  # 8-byte Spill
	xorq	%r14, %r13
	movq	%r13, 120(%rsp)                 # 8-byte Spill
	andnq	%r14, %rbx, %rcx
	xorq	%rax, %rcx
	movq	%rcx, 192(%rsp)                 # 8-byte Spill
	movq	64(%rsp), %rax                  # 8-byte Reload
	xorq	%r11, %rax
	rorxq	$36, %rax, %rax
	movq	(%rsp), %rcx                    # 8-byte Reload
	xorq	%r8, %rcx
	rorxq	$61, %rcx, %rcx
	movq	72(%rsp), %rbx                  # 8-byte Reload
	xorq	%rdx, %rbx
	xorq	%rsi, %r15
	rorxq	$19, %r15, %rdi
	xorq	%r9, %r10
	rorxq	$44, %rbx, %r14
	rorxq	$3, %r10, %r10
	andnq	%rax, %r10, %r15
	xorq	%rdi, %r15
	movq	%r15, 24(%rsp)                  # 8-byte Spill
	andnq	%rdi, %rcx, %rbx
	andnq	%r10, %rdi, %rdi
	xorq	%rcx, %rdi
	movq	%rdi, 88(%rsp)                  # 8-byte Spill
	andnq	%rcx, %r14, %rcx
	xorq	%rax, %rcx
	movq	%rcx, 136(%rsp)                 # 8-byte Spill
	xorq	%r14, %rbx
	movq	%rbx, 64(%rsp)                  # 8-byte Spill
	andnq	%r14, %rax, %rax
	xorq	%r10, %rax
	movq	%rax, (%rsp)                    # 8-byte Spill
	movq	40(%rsp), %rcx                  # 8-byte Reload
	xorq	%rsi, %rcx
	movq	8(%rsp), %rax                   # 8-byte Reload
	xorq	%r9, %rax
	rorxq	$58, %rax, %rax
	movq	80(%rsp), %rdi                  # 8-byte Reload
	xorq	%r11, %rdi
	rorxq	$63, %rcx, %rcx
	rorxq	$39, %rdi, %rdi
	movq	48(%rsp), %r10                  # 8-byte Reload
	xorq	%rdx, %r10
	xorq	%r8, %r12
	rorxq	$56, %r10, %r10
	rorxq	$46, %r12, %rbx
	andnq	%rcx, %rbx, %r14
	xorq	%r10, %r14
	movq	%r14, 40(%rsp)                  # 8-byte Spill
	andnq	%r10, %rdi, %r14
	andnq	%rbx, %r10, %r10
	xorq	%rdi, %r10
	andnq	%rdi, %rax, %rdi
	xorq	%rcx, %rdi
	movq	%rdi, 8(%rsp)                   # 8-byte Spill
	xorq	%rax, %r14
	movq	%r14, 72(%rsp)                  # 8-byte Spill
	andnq	%rax, %rcx, %rax
	xorq	%rbx, %rax
	movq	%rax, 48(%rsp)                  # 8-byte Spill
	movq	200(%rsp), %rbx                 # 8-byte Reload
	xorq	%r9, %rbx
	xorq	152(%rsp), %r9                  # 8-byte Folded Reload
	movq	168(%rsp), %r15                 # 8-byte Reload
	xorq	%r11, %r15
	xorq	128(%rsp), %r11                 # 8-byte Folded Reload
	movq	184(%rsp), %rcx                 # 8-byte Reload
	xorq	%rdx, %rcx
	movq	176(%rsp), %rax                 # 8-byte Reload
	xorq	%r8, %rax
	rorxq	$28, %rax, %rax
	movq	56(%rsp), %rdi                  # 8-byte Reload
	xorq	%rsi, %rdi
	rorxq	$37, %rcx, %rcx
	rorxq	$54, %rdi, %rdi
	rorxq	$49, %rbx, %r14
	rorxq	$8, %r15, %r15
	andnq	%r15, %r14, %r13
	xorq	%rdi, %r13
	movq	%r13, 168(%rsp)                 # 8-byte Spill
	andnq	%rdi, %rax, %r12
	andnq	%r14, %rdi, %rbx
	xorq	%rcx, %r12
	movq	%r12, 152(%rsp)                 # 8-byte Spill
	xorq	%rax, %rbx
	andnq	%rax, %rcx, %rbp
	andnq	%rcx, %r15, %rcx
	xorq	%r14, %rcx
	xorq	32(%rsp), %rdx                  # 8-byte Folded Reload
	xorq	112(%rsp), %r8                  # 8-byte Folded Reload
	xorq	104(%rsp), %rsi                 # 8-byte Folded Reload
	xorq	%r15, %rbp
	movq	%rbp, 216(%rsp)                 # 8-byte Spill
	rorxq	$2, %r9, %rax
	rorxq	$9, %r11, %rdi
	rorxq	$23, %r8, %r9
	rorxq	$25, %rdx, %rdx
	rorxq	$62, %rsi, %r11
	andnq	%rax, %r11, %rsi
	xorq	%r9, %rsi
	movq	%rsi, 104(%rsp)                 # 8-byte Spill
	andnq	%r9, %rdx, %r14
	andnq	%r11, %r9, %r8
	xorq	%rdx, %r8
	andnq	%rdx, %rdi, %r12
	xorq	%rax, %r12
	xorq	%rdi, %r14
	movq	%r14, %r9
	movq	%r14, 56(%rsp)                  # 8-byte Spill
	andnq	%rdi, %rax, %r14
	xorq	%r11, %r14
	movq	120(%rsp), %rax                 # 8-byte Reload
	xorq	64(%rsp), %rax                  # 8-byte Folded Reload
	xorq	%rbx, %rax
	movq	72(%rsp), %rdx                  # 8-byte Reload
	xorq	%r9, %rdx
	xorq	%rax, %rdx
	xorq	88(%rsp), %r13                  # 8-byte Folded Reload
	xorq	%r8, %r13
	movq	96(%rsp), %r15                  # 8-byte Reload
	xorq	%r10, %r15
	xorq	%r13, %r15
	movq	40(%rsp), %rdi                  # 8-byte Reload
	xorq	24(%rsp), %rdi                  # 8-byte Folded Reload
	xorq	%rsi, %rdi
	movq	144(%rsp), %rax                 # 8-byte Reload
	xorq	%rcx, %rax
	xorq	%rdi, %rax
	movq	208(%rsp), %rdi                 # 8-byte Reload
	leaq	RC(%rip), %r9
	movq	16(%rsp), %r13                  # 8-byte Reload
	xorq	80(%r9,%rdi,8), %r13
	xorq	160(%rsp), %r13                 # 8-byte Folded Reload
	movq	48(%rsp), %rdi                  # 8-byte Reload
	xorq	192(%rsp), %rdi                 # 8-byte Folded Reload
	xorq	%r14, %rdi
	movq	(%rsp), %r9                     # 8-byte Reload
	xorq	%rbp, %r9
	xorq	%rdi, %r9
	movq	152(%rsp), %r11                 # 8-byte Reload
	xorq	8(%rsp), %r11                   # 8-byte Folded Reload
	xorq	136(%rsp), %r11                 # 8-byte Folded Reload
	xorq	%r12, %r11
	rorxq	$63, %rax, %rbp
	xorq	%rdx, %rbp
	rorxq	$63, %rdx, %rdi
	xorq	%r9, %rdi
	rorxq	$63, %r9, %rdx
	xorq	%r13, %r11
	xorq	%r15, %rdx
	rorxq	$63, %r15, %r9
	xorq	%r11, %r9
	rorxq	$63, %r11, %r15
	xorq	%rax, %r15
	xorq	%rdi, %r13
	movq	%r13, 16(%rsp)                  # 8-byte Spill
	xorq	%rbp, %r10
	movq	64(%rsp), %rsi                  # 8-byte Reload
	xorq	%r9, %rsi
	rorxq	$21, %r10, %rax
	xorq	%rdx, %rcx
	rorxq	$43, %rcx, %rcx
	rorxq	$20, %rsi, %r10
	xorq	%r15, %r14
	rorxq	$50, %r14, %r11
	andnq	%r13, %r11, %r14
	xorq	%rcx, %r14
	movq	%r14, 112(%rsp)                 # 8-byte Spill
	andnq	%rcx, %rax, %r14
	andnq	%r11, %rcx, %rcx
	xorq	%rax, %rcx
	movq	%rcx, 184(%rsp)                 # 8-byte Spill
	andnq	%rax, %r10, %rax
	movq	%rax, 160(%rsp)                 # 8-byte Spill
	xorq	%r10, %r14
	movq	%r14, 32(%rsp)                  # 8-byte Spill
	andnq	%r10, %r13, %rax
	xorq	%r11, %rax
	movq	%rax, 176(%rsp)                 # 8-byte Spill
	movq	144(%rsp), %rax                 # 8-byte Reload
	xorq	%rdx, %rax
	rorxq	$36, %rax, %rax
	movq	8(%rsp), %rcx                   # 8-byte Reload
	xorq	%rdi, %rcx
	rorxq	$61, %rcx, %rcx
	movq	(%rsp), %r11                    # 8-byte Reload
	xorq	%r15, %r11
	xorq	%r9, %rbx
	rorxq	$19, %rbx, %r10
	xorq	%rbp, %r8
	rorxq	$44, %r11, %r11
	rorxq	$3, %r8, %rbx
	andnq	%rax, %rbx, %r14
	xorq	%r10, %r14
	movq	%r14, 144(%rsp)                 # 8-byte Spill
	andnq	%r10, %rcx, %rsi
	andnq	%rbx, %r10, %r10
	xorq	%rcx, %r10
	movq	%r10, 80(%rsp)                  # 8-byte Spill
	andnq	%rcx, %r11, %rcx
	xorq	%rax, %rcx
	movq	%rcx, 128(%rsp)                 # 8-byte Spill
	xorq	%r11, %rsi
	movq	%rsi, 200(%rsp)                 # 8-byte Spill
	andnq	%r11, %rax, %rax
	xorq	%rbx, %rax
	movq	%rax, (%rsp)                    # 8-byte Spill
	movq	120(%rsp), %rcx                 # 8-byte Reload
	xorq	%r9, %rcx
	movq	88(%rsp), %rax                  # 8-byte Reload
	xorq	%rbp, %rax
	rorxq	$58, %rax, %rax
	movq	40(%rsp), %rsi                  # 8-byte Reload
	xorq	%rdx, %rsi
	rorxq	$63, %rcx, %rcx
	rorxq	$39, %rsi, %r10
	movq	216(%rsp), %rsi                 # 8-byte Reload
	xorq	%r15, %rsi
	xorq	%rdi, %r12
	rorxq	$56, %rsi, %r11
	rorxq	$46, %r12, %rsi
	andnq	%rcx, %rsi, %r8
	xorq	%r11, %r8
	movq	%r8, 88(%rsp)                   # 8-byte Spill
	andnq	%r11, %r10, %r12
	andnq	%rsi, %r11, %rbx
	xorq	%r10, %rbx
	andnq	%r10, %rax, %r8
	xorq	%rcx, %r8
	movq	%r8, 64(%rsp)                   # 8-byte Spill
	xorq	%rax, %r12
	movq	%r12, 8(%rsp)                   # 8-byte Spill
	andnq	%rax, %rcx, %rax
	xorq	%rsi, %rax
	movq	%rax, 40(%rsp)                  # 8-byte Spill
	movq	168(%rsp), %r8                  # 8-byte Reload
	xorq	%rbp, %r8
	xorq	96(%rsp), %rbp                  # 8-byte Folded Reload
	movq	104(%rsp), %r10                 # 8-byte Reload
	xorq	%rdx, %r10
	xorq	24(%rsp), %rdx                  # 8-byte Folded Reload
	movq	192(%rsp), %rcx                 # 8-byte Reload
	xorq	%r15, %rcx
	movq	136(%rsp), %rax                 # 8-byte Reload
	xorq	%rdi, %rax
	rorxq	$28, %rax, %rax
	movq	72(%rsp), %rsi                  # 8-byte Reload
	xorq	%r9, %rsi
	rorxq	$37, %rcx, %rcx
	rorxq	$54, %rsi, %rsi
	rorxq	$49, %r8, %r11
	rorxq	$8, %r10, %r8
	andnq	%r8, %r11, %r14
	xorq	%rsi, %r14
	movq	%r14, 168(%rsp)                 # 8-byte Spill
	andnq	%rsi, %rax, %r12
	andnq	%r11, %rsi, %r10
	xorq	%rcx, %r12
	movq	%r12, 24(%rsp)                  # 8-byte Spill
	xorq	%rax, %r10
	andnq	%rax, %rcx, %rax
	andnq	%rcx, %r8, %rsi
	xorq	%r11, %rsi
	xorq	48(%rsp), %r15                  # 8-byte Folded Reload
	xorq	152(%rsp), %rdi                 # 8-byte Folded Reload
	xorq	56(%rsp), %r9                   # 8-byte Folded Reload
	xorq	%r8, %rax
	movq	%rax, 72(%rsp)                  # 8-byte Spill
	rorxq	$2, %rbp, %rax
	rorxq	$9, %rdx, %rcx
	rorxq	$23, %rdi, %rdx
	rorxq	$25, %r15, %rdi
	rorxq	$62, %r9, %r8
	andnq	%rax, %r8, %r9
	xorq	%rdx, %r9
	movq	%r9, %r11
	movq	%r9, 104(%rsp)                  # 8-byte Spill
	andnq	%rdx, %rdi, %r9
	andnq	%r8, %rdx, %r13
	xorq	%rdi, %r13
	andnq	%rdi, %rcx, %rdi
	xorq	%rax, %rdi
	xorq	%rcx, %r9
	movq	%r9, %rdx
	movq	%r9, 56(%rsp)                   # 8-byte Spill
	andnq	%rcx, %rax, %rcx
	xorq	%r8, %rcx
	movq	200(%rsp), %r12                 # 8-byte Reload
	movq	%r12, %rax
	xorq	32(%rsp), %rax                  # 8-byte Folded Reload
	xorq	%r10, %rax
	movq	8(%rsp), %r9                    # 8-byte Reload
	xorq	%rdx, %r9
	xorq	%rax, %r9
	movq	80(%rsp), %rax                  # 8-byte Reload
	xorq	%r14, %rax
	xorq	%r13, %rax
	movq	184(%rsp), %r15                 # 8-byte Reload
	xorq	%rbx, %r15
	xorq	%rax, %r15
	movq	88(%rsp), %r8                   # 8-byte Reload
	xorq	144(%rsp), %r8                  # 8-byte Folded Reload
	xorq	%r11, %r8
	movq	112(%rsp), %rax                 # 8-byte Reload
	xorq	%rsi, %rax
	xorq	%r8, %rax
	movq	208(%rsp), %rdx                 # 8-byte Reload
	leaq	RC(%rip), %r8
	movq	160(%rsp), %r11                 # 8-byte Reload
	xorq	88(%r8,%rdx,8), %r11
	xorq	16(%rsp), %r11                  # 8-byte Folded Reload
	movq	%r11, %rbp
	movq	176(%rsp), %r8                  # 8-byte Reload
	xorq	%rcx, %r8
	xorq	40(%rsp), %r8                   # 8-byte Folded Reload
	movq	(%rsp), %r11                    # 8-byte Reload
	xorq	72(%rsp), %r11                  # 8-byte Folded Reload
	xorq	%r8, %r11
	movq	24(%rsp), %rdx                  # 8-byte Reload
	xorq	64(%rsp), %rdx                  # 8-byte Folded Reload
	xorq	128(%rsp), %rdx                 # 8-byte Folded Reload
	xorq	%rdi, %rdx
	rorxq	$63, %rax, %r8
	xorq	%r9, %r8
	rorxq	$63, %r9, %r9
	xorq	%r11, %r9
	rorxq	$63, %r11, %r11
	xorq	%rbp, %rdx
	xorq	%r15, %r11
	rorxq	$63, %r15, %r15
	xorq	%rdx, %r15
	rorxq	$63, %rdx, %rdx
	xorq	%rax, %rdx
	xorq	%r9, %rbp
	movq	%rbp, 160(%rsp)                 # 8-byte Spill
	xorq	%r8, %rbx
	xorq	%r15, %r12
	rorxq	$21, %rbx, %rax
	xorq	%r11, %rsi
	rorxq	$43, %rsi, %rsi
	rorxq	$20, %r12, %rbx
	xorq	%rdx, %rcx
	rorxq	$50, %rcx, %rcx
	andnq	%rbp, %rcx, %r14
	xorq	%rsi, %r14
	movq	%r14, 96(%rsp)                  # 8-byte Spill
	andnq	%rsi, %rax, %r14
	andnq	%rcx, %rsi, %rsi
	xorq	%rax, %rsi
	movq	%rsi, 192(%rsp)                 # 8-byte Spill
	andnq	%rax, %rbx, %rax
	movq	%rax, 16(%rsp)                  # 8-byte Spill
	xorq	%rbx, %r14
	movq	%r14, 120(%rsp)                 # 8-byte Spill
	andnq	%rbx, %rbp, %rax
	xorq	%rcx, %rax
	movq	%rax, 152(%rsp)                 # 8-byte Spill
	movq	112(%rsp), %rax                 # 8-byte Reload
	xorq	%r11, %rax
	rorxq	$36, %rax, %rax
	movq	64(%rsp), %rcx                  # 8-byte Reload
	xorq	%r9, %rcx
	rorxq	$61, %rcx, %rcx
	movq	(%rsp), %rbx                    # 8-byte Reload
	xorq	%rdx, %rbx
	xorq	%r15, %r10
	rorxq	$19, %r10, %rsi
	xorq	%r8, %r13
	rorxq	$44, %rbx, %r10
	rorxq	$3, %r13, %rbx
	andnq	%rax, %rbx, %r14
	xorq	%rsi, %r14
	movq	%r14, 48(%rsp)                  # 8-byte Spill
	andnq	%rsi, %rcx, %r14
	andnq	%rbx, %rsi, %rsi
	xorq	%rcx, %rsi
	movq	%rsi, 112(%rsp)                 # 8-byte Spill
	andnq	%rcx, %r10, %rcx
	xorq	%rax, %rcx
	movq	%rcx, 136(%rsp)                 # 8-byte Spill
	xorq	%r10, %r14
	movq	%r14, 216(%rsp)                 # 8-byte Spill
	andnq	%r10, %rax, %rax
	xorq	%rbx, %rax
	movq	%rax, (%rsp)                    # 8-byte Spill
	movq	32(%rsp), %rcx                  # 8-byte Reload
	xorq	%r15, %rcx
	movq	80(%rsp), %rax                  # 8-byte Reload
	xorq	%r8, %rax
	rorxq	$58, %rax, %rax
	movq	88(%rsp), %rsi                  # 8-byte Reload
	xorq	%r11, %rsi
	rorxq	$63, %rcx, %rcx
	rorxq	$39, %rsi, %rsi
	movq	72(%rsp), %r10                  # 8-byte Reload
	xorq	%rdx, %r10
	xorq	%r9, %rdi
	rorxq	$56, %r10, %r10
	rorxq	$46, %rdi, %rdi
	andnq	%rcx, %rdi, %rbx
	xorq	%r10, %rbx
	movq	%rbx, 80(%rsp)                  # 8-byte Spill
	andnq	%r10, %rsi, %rbx
	andnq	%rdi, %r10, %r12
	xorq	%rsi, %r12
	andnq	%rsi, %rax, %rsi
	xorq	%rcx, %rsi
	movq	%rsi, 88(%rsp)                  # 8-byte Spill
	xorq	%rax, %rbx
	movq	%rbx, 64(%rsp)                  # 8-byte Spill
	andnq	%rax, %rcx, %rax
	xorq	%rdi, %rax
	movq	%rax, 32(%rsp)                  # 8-byte Spill
	movq	168(%rsp), %rdi                 # 8-byte Reload
	xorq	%r8, %rdi
	xorq	184(%rsp), %r8                  # 8-byte Folded Reload
	movq	104(%rsp), %rbx                 # 8-byte Reload
	xorq	%r11, %rbx
	xorq	144(%rsp), %r11                 # 8-byte Folded Reload
	movq	176(%rsp), %rcx                 # 8-byte Reload
	xorq	%rdx, %rcx
	movq	128(%rsp), %rax                 # 8-byte Reload
	xorq	%r9, %rax
	rorxq	$28, %rax, %rax
	movq	8(%rsp), %rsi                   # 8-byte Reload
	xorq	%r15, %rsi
	rorxq	$37, %rcx, %rcx
	rorxq	$54, %rsi, %rsi
	rorxq	$49, %rdi, %r10
	rorxq	$8, %rbx, %rbx
	andnq	%rbx, %r10, %rbp
	xorq	%rsi, %rbp
	movq	%rbp, 200(%rsp)                 # 8-byte Spill
	andnq	%rsi, %rax, %rdi
	andnq	%r10, %rsi, %r14
	xorq	%rcx, %rdi
	movq	%rdi, 128(%rsp)                 # 8-byte Spill
	xorq	%rax, %r14
	andnq	%rax, %rcx, %rax
	andnq	%rcx, %rbx, %rdi
	xorq	%r10, %rdi
	xorq	40(%rsp), %rdx                  # 8-byte Folded Reload
	xorq	24(%rsp), %r9                   # 8-byte Folded Reload
	xorq	56(%rsp), %r15                  # 8-byte Folded Reload
	xorq	%rbx, %rax
	movq	%rax, 56(%rsp)                  # 8-byte Spill
	rorxq	$2, %r8, %rax
	rorxq	$9, %r11, %rcx
	rorxq	$23, %r9, %rsi
	rorxq	$25, %rdx, %rdx
	rorxq	$62, %r15, %r8
	andnq	%rax, %r8, %r9
	xorq	%rsi, %r9
	movq	%r9, %r11
	movq	%r9, 168(%rsp)                  # 8-byte Spill
	andnq	%rsi, %rdx, %r9
	andnq	%r8, %rsi, %rbx
	xorq	%rdx, %rbx
	andnq	%rdx, %rcx, %r13
	xorq	%rax, %r13
	xorq	%rcx, %r9
	movq	%r9, 104(%rsp)                  # 8-byte Spill
	andnq	%rcx, %rax, %r10
	xorq	%r8, %r10
	movq	120(%rsp), %rcx                 # 8-byte Reload
	movq	216(%rsp), %rax                 # 8-byte Reload
	xorq	%rax, %rcx
	xorq	64(%rsp), %rcx                  # 8-byte Folded Reload
	movq	%r14, %rdx
	xorq	%r9, %rdx
	xorq	%rcx, %rdx
	movq	208(%rsp), %rcx                 # 8-byte Reload
	leaq	RC(%rip), %rsi
	movq	16(%rsp), %r8                   # 8-byte Reload
	xorq	96(%rsi,%rcx,8), %r8
	xorq	160(%rsp), %r8                  # 8-byte Folded Reload
	movq	%r8, 16(%rsp)                   # 8-byte Spill
	movq	192(%rsp), %rcx                 # 8-byte Reload
	xorq	112(%rsp), %rcx                 # 8-byte Folded Reload
	movq	%r12, %rsi
	xorq	%rbp, %rsi
	xorq	%rcx, %rsi
	movq	48(%rsp), %r8                   # 8-byte Reload
	xorq	80(%rsp), %r8                   # 8-byte Folded Reload
	xorq	96(%rsp), %r8                   # 8-byte Folded Reload
	movq	%rdi, %rcx
	xorq	%r11, %rcx
	xorq	%r8, %rcx
	movq	152(%rsp), %r8                  # 8-byte Reload
	xorq	32(%rsp), %r8                   # 8-byte Folded Reload
	xorq	(%rsp), %r8                     # 8-byte Folded Reload
	movq	56(%rsp), %r9                   # 8-byte Reload
	xorq	%r10, %r9
	xorq	%r8, %r9
	movq	88(%rsp), %rbp                  # 8-byte Reload
	xorq	128(%rsp), %rbp                 # 8-byte Folded Reload
	xorq	136(%rsp), %rbp                 # 8-byte Folded Reload
	xorq	%r13, %rbp
	xorq	%rbx, %rsi
	rorxq	$63, %rcx, %r15
	xorq	%rdx, %r15
	rorxq	$63, %rdx, %r11
	xorq	%r9, %r11
	rorxq	$63, %r9, %r9
	movq	16(%rsp), %rdx                  # 8-byte Reload
	xorq	%rdx, %rbp
	xorq	%rsi, %r9
	rorxq	$63, %rsi, %r8
	xorq	%rbp, %r8
	rorxq	$63, %rbp, %rsi
	xorq	%rcx, %rsi
	xorq	%r11, %rdx
	movq	%rdx, %rbp
	movq	%rdx, 16(%rsp)                  # 8-byte Spill
	xorq	%r15, %r12
	xorq	%r8, %rax
	rorxq	$21, %r12, %rcx
	xorq	%r9, %rdi
	rorxq	$43, %rdi, %rdx
	rorxq	$20, %rax, %rdi
	xorq	%rsi, %r10
	rorxq	$50, %r10, %rax
	andnq	%rbp, %rax, %r12
	xorq	%rdx, %r12
	movq	%r12, 40(%rsp)                  # 8-byte Spill
	andnq	%rdx, %rcx, %r12
	andnq	%rax, %rdx, %rdx
	xorq	%rcx, %rdx
	movq	%rdx, 184(%rsp)                 # 8-byte Spill
	andnq	%rcx, %rdi, %rcx
	movq	%rcx, 160(%rsp)                 # 8-byte Spill
	xorq	%rdi, %r12
	movq	%r12, 24(%rsp)                  # 8-byte Spill
	andnq	%rdi, %rbp, %rcx
	xorq	%rax, %rcx
	movq	%rcx, 176(%rsp)                 # 8-byte Spill
	movq	96(%rsp), %rax                  # 8-byte Reload
	xorq	%r9, %rax
	rorxq	$36, %rax, %rax
	movq	88(%rsp), %rcx                  # 8-byte Reload
	xorq	%r11, %rcx
	rorxq	$61, %rcx, %rcx
	movq	(%rsp), %rdi                    # 8-byte Reload
	xorq	%rsi, %rdi
	xorq	%r8, %r14
	rorxq	$19, %r14, %rdx
	xorq	%r15, %rbx
	rorxq	$44, %rdi, %rdi
	rorxq	$3, %rbx, %rbx
	andnq	%rax, %rbx, %r14
	xorq	%rdx, %r14
	movq	%r14, 96(%rsp)                  # 8-byte Spill
	andnq	%rdx, %rcx, %r10
	andnq	%rbx, %rdx, %rdx
	xorq	%rcx, %rdx
	movq	%rdx, 88(%rsp)                  # 8-byte Spill
	andnq	%rcx, %rdi, %rcx
	xorq	%rax, %rcx
	movq	%rcx, 144(%rsp)                 # 8-byte Spill
	xorq	%rdi, %r10
	movq	%r10, 8(%rsp)                   # 8-byte Spill
	andnq	%rdi, %rax, %rax
	xorq	%rbx, %rax
	movq	%rax, 72(%rsp)                  # 8-byte Spill
	movq	120(%rsp), %rcx                 # 8-byte Reload
	xorq	%r8, %rcx
	movq	112(%rsp), %rax                 # 8-byte Reload
	xorq	%r15, %rax
	rorxq	$58, %rax, %rax
	movq	80(%rsp), %rdx                  # 8-byte Reload
	xorq	%r9, %rdx
	rorxq	$63, %rcx, %rcx
	rorxq	$39, %rdx, %rdx
	movq	56(%rsp), %rdi                  # 8-byte Reload
	xorq	%rsi, %rdi
	xorq	%r11, %r13
	rorxq	$56, %rdi, %rdi
	rorxq	$46, %r13, %rbx
	andnq	%rcx, %rbx, %r14
	xorq	%rdi, %r14
	movq	%r14, (%rsp)                    # 8-byte Spill
	andnq	%rdi, %rdx, %r14
	andnq	%rbx, %rdi, %r12
	xorq	%rdx, %r12
	andnq	%rdx, %rax, %rdx
	xorq	%rcx, %rdx
	movq	%rdx, 112(%rsp)                 # 8-byte Spill
	xorq	%rax, %r14
	movq	%r14, 80(%rsp)                  # 8-byte Spill
	andnq	%rax, %rcx, %rax
	xorq	%rbx, %rax
	movq	%rax, 120(%rsp)                 # 8-byte Spill
	movq	200(%rsp), %rdi                 # 8-byte Reload
	xorq	%r15, %rdi
	xorq	192(%rsp), %r15                 # 8-byte Folded Reload
	movq	168(%rsp), %rbx                 # 8-byte Reload
	xorq	%r9, %rbx
	xorq	48(%rsp), %r9                   # 8-byte Folded Reload
	movq	152(%rsp), %rcx                 # 8-byte Reload
	xorq	%rsi, %rcx
	movq	136(%rsp), %rax                 # 8-byte Reload
	xorq	%r11, %rax
	rorxq	$28, %rax, %rax
	movq	64(%rsp), %rdx                  # 8-byte Reload
	xorq	%r8, %rdx
	rorxq	$37, %rcx, %rcx
	rorxq	$54, %rdx, %rdx
	rorxq	$49, %rdi, %rdi
	rorxq	$8, %rbx, %r14
	andnq	%r14, %rdi, %r13
	xorq	%rdx, %r13
	movq	%r13, 200(%rsp)                 # 8-byte Spill
	andnq	%rdx, %rax, %rbx
	andnq	%rdi, %rdx, %rbp
	xorq	%rcx, %rbx
	movq	%rbx, 152(%rsp)                 # 8-byte Spill
	xorq	%rax, %rbp
	andnq	%rax, %rcx, %rax
	andnq	%rcx, %r14, %rdx
	xorq	%rdi, %rdx
	xorq	32(%rsp), %rsi                  # 8-byte Folded Reload
	xorq	128(%rsp), %r11                 # 8-byte Folded Reload
	xorq	104(%rsp), %r8                  # 8-byte Folded Reload
	xorq	%r14, %rax
	movq	%rax, 56(%rsp)                  # 8-byte Spill
	rorxq	$2, %r15, %rax
	rorxq	$9, %r9, %rcx
	rorxq	$23, %r11, %rdi
	rorxq	$25, %rsi, %rsi
	rorxq	$62, %r8, %r9
	andnq	%rax, %r9, %r8
	xorq	%rdi, %r8
	movq	%r8, %r14
	movq	%r8, 168(%rsp)                  # 8-byte Spill
	andnq	%rdi, %rsi, %r10
	andnq	%r9, %rdi, %r8
	xorq	%rsi, %r8
	andnq	%rsi, %rcx, %rbx
	xorq	%rax, %rbx
	xorq	%rcx, %r10
	movq	%r10, %rsi
	movq	%r10, 104(%rsp)                 # 8-byte Spill
	andnq	%rcx, %rax, %rcx
	xorq	%r9, %rcx
	movq	8(%rsp), %rax                   # 8-byte Reload
	xorq	24(%rsp), %rax                  # 8-byte Folded Reload
	xorq	%rbp, %rax
	movq	80(%rsp), %r10                  # 8-byte Reload
	xorq	%rsi, %r10
	xorq	%rax, %r10
	movq	88(%rsp), %rax                  # 8-byte Reload
	xorq	%r13, %rax
	xorq	%r8, %rax
	movq	184(%rsp), %r11                 # 8-byte Reload
	xorq	%r12, %r11
	xorq	%rax, %r11
	movq	(%rsp), %r9                     # 8-byte Reload
	xorq	96(%rsp), %r9                   # 8-byte Folded Reload
	xorq	%r14, %r9
	movq	40(%rsp), %rax                  # 8-byte Reload
	xorq	%rdx, %rax
	xorq	%r9, %rax
	movq	208(%rsp), %rdi                 # 8-byte Reload
	leaq	RC(%rip), %r9
	movq	160(%rsp), %rsi                 # 8-byte Reload
	xorq	104(%r9,%rdi,8), %rsi
	xorq	16(%rsp), %rsi                  # 8-byte Folded Reload
	movq	176(%rsp), %r9                  # 8-byte Reload
	xorq	%rcx, %r9
	xorq	120(%rsp), %r9                  # 8-byte Folded Reload
	movq	72(%rsp), %r14                  # 8-byte Reload
	xorq	56(%rsp), %r14                  # 8-byte Folded Reload
	xorq	%r9, %r14
	movq	152(%rsp), %rdi                 # 8-byte Reload
	movq	112(%rsp), %r15                 # 8-byte Reload
	xorq	%r15, %rdi
	xorq	144(%rsp), %rdi                 # 8-byte Folded Reload
	xorq	%rbx, %rdi
	rorxq	$63, %rax, %r13
	xorq	%r10, %r13
	rorxq	$63, %r10, %r10
	xorq	%r14, %r10
	rorxq	$63, %r14, %r14
	xorq	%rsi, %rdi
	xorq	%r11, %r14
	rorxq	$63, %r11, %r11
	xorq	%rdi, %r11
	rorxq	$63, %rdi, %rdi
	xorq	%rax, %rdi
	xorq	%r10, %rsi
	movq	%rsi, 160(%rsp)                 # 8-byte Spill
	xorq	%r13, %r12
	movq	8(%rsp), %r9                    # 8-byte Reload
	xorq	%r11, %r9
	rorxq	$21, %r12, %rax
	xorq	%r14, %rdx
	rorxq	$43, %rdx, %rdx
	rorxq	$20, %r9, %r12
	xorq	%rdi, %rcx
	rorxq	$50, %rcx, %rcx
	andnq	%rsi, %rcx, %r9
	xorq	%rdx, %r9
	movq	%r9, 48(%rsp)                   # 8-byte Spill
	andnq	%rdx, %rax, %r9
	andnq	%rcx, %rdx, %rdx
	xorq	%rax, %rdx
	movq	%rdx, 8(%rsp)                   # 8-byte Spill
	andnq	%rax, %r12, %rax
	movq	%rax, 192(%rsp)                 # 8-byte Spill
	xorq	%r12, %r9
	movq	%r9, 136(%rsp)                  # 8-byte Spill
	andnq	%r12, %rsi, %rax
	xorq	%rcx, %rax
	movq	%rax, 128(%rsp)                 # 8-byte Spill
	movq	40(%rsp), %rax                  # 8-byte Reload
	xorq	%r14, %rax
	rorxq	$36, %rax, %rax
	movq	%r15, %rcx
	xorq	%r10, %rcx
	rorxq	$61, %rcx, %rcx
	movq	72(%rsp), %rsi                  # 8-byte Reload
	xorq	%rdi, %rsi
	xorq	%r11, %rbp
	rorxq	$19, %rbp, %rdx
	xorq	%r13, %r8
	rorxq	$44, %rsi, %r15
	rorxq	$3, %r8, %r8
	andnq	%rax, %r8, %r9
	xorq	%rdx, %r9
	movq	%r9, 112(%rsp)                  # 8-byte Spill
	andnq	%rdx, %rcx, %rsi
	andnq	%r8, %rdx, %rdx
	xorq	%rcx, %rdx
	movq	%rdx, 32(%rsp)                  # 8-byte Spill
	andnq	%rcx, %r15, %rcx
	xorq	%rax, %rcx
	movq	%rcx, 40(%rsp)                  # 8-byte Spill
	xorq	%r15, %rsi
	movq	%rsi, 16(%rsp)                  # 8-byte Spill
	andnq	%r15, %rax, %rax
	xorq	%r8, %rax
	movq	%rax, 64(%rsp)                  # 8-byte Spill
	movq	24(%rsp), %rcx                  # 8-byte Reload
	xorq	%r11, %rcx
	movq	88(%rsp), %rax                  # 8-byte Reload
	xorq	%r13, %rax
	rorxq	$58, %rax, %rax
	movq	(%rsp), %rdx                    # 8-byte Reload
	xorq	%r14, %rdx
	rorxq	$63, %rcx, %rcx
	rorxq	$39, %rdx, %rdx
	movq	56(%rsp), %rsi                  # 8-byte Reload
	xorq	%rdi, %rsi
	xorq	%r10, %rbx
	rorxq	$56, %rsi, %r8
	rorxq	$46, %rbx, %rsi
	andnq	%rcx, %rsi, %r9
	xorq	%r8, %r9
	movq	%r9, 72(%rsp)                   # 8-byte Spill
	andnq	%r8, %rdx, %r9
	andnq	%rsi, %r8, %rbp
	xorq	%rdx, %rbp
	andnq	%rdx, %rax, %rdx
	xorq	%rcx, %rdx
	movq	%rdx, 24(%rsp)                  # 8-byte Spill
	xorq	%rax, %r9
	movq	%r9, (%rsp)                     # 8-byte Spill
	andnq	%rax, %rcx, %rax
	xorq	%rsi, %rax
	movq	%rax, 88(%rsp)                  # 8-byte Spill
	movq	200(%rsp), %rsi                 # 8-byte Reload
	xorq	%r13, %rsi
	xorq	184(%rsp), %r13                 # 8-byte Folded Reload
	movq	168(%rsp), %r9                  # 8-byte Reload
	xorq	%r14, %r9
	xorq	96(%rsp), %r14                  # 8-byte Folded Reload
	movq	176(%rsp), %rcx                 # 8-byte Reload
	xorq	%rdi, %rcx
	movq	144(%rsp), %rax                 # 8-byte Reload
	xorq	%r10, %rax
	rorxq	$28, %rax, %rax
	movq	80(%rsp), %rdx                  # 8-byte Reload
	xorq	%r11, %rdx
	rorxq	$37, %rcx, %rcx
	rorxq	$54, %rdx, %rdx
	rorxq	$49, %rsi, %r8
	rorxq	$8, %r9, %rbx
	andnq	%rbx, %r8, %r15
	xorq	%rdx, %r15
	movq	%r15, 168(%rsp)                 # 8-byte Spill
	andnq	%rdx, %rax, %rsi
	andnq	%r8, %rdx, %r12
	xorq	%rcx, %rsi
	movq	%rsi, 80(%rsp)                  # 8-byte Spill
	xorq	%rax, %r12
	andnq	%rax, %rcx, %rax
	andnq	%rcx, %rbx, %r9
	xorq	%r8, %r9
	xorq	120(%rsp), %rdi                 # 8-byte Folded Reload
	xorq	152(%rsp), %r10                 # 8-byte Folded Reload
	xorq	104(%rsp), %r11                 # 8-byte Folded Reload
	xorq	%rbx, %rax
	movq	%rax, %rbx
	movq	%rax, 96(%rsp)                  # 8-byte Spill
	rorxq	$2, %r13, %rax
	rorxq	$9, %r14, %rcx
	rorxq	$23, %r10, %rdx
	rorxq	$25, %rdi, %rdi
	rorxq	$62, %r11, %r8
	andnq	%rax, %r8, %rsi
	xorq	%rdx, %rsi
	movq	%rsi, %r10
	movq	%rsi, 104(%rsp)                 # 8-byte Spill
	andnq	%rdx, %rdi, %rsi
	andnq	%r8, %rdx, %r13
	xorq	%rdi, %r13
	andnq	%rdi, %rcx, %r11
	xorq	%rax, %r11
	xorq	%rcx, %rsi
	movq	%rsi, %rdi
	movq	%rsi, 56(%rsp)                  # 8-byte Spill
	andnq	%rcx, %rax, %rsi
	xorq	%r8, %rsi
	movq	136(%rsp), %rcx                 # 8-byte Reload
	xorq	16(%rsp), %rcx                  # 8-byte Folded Reload
	xorq	(%rsp), %rcx                    # 8-byte Folded Reload
	movq	%r12, %rdx
	xorq	%rdi, %rdx
	xorq	%rcx, %rdx
	movq	208(%rsp), %rax                 # 8-byte Reload
	leaq	RC(%rip), %rcx
	movq	192(%rsp), %r14                 # 8-byte Reload
	xorq	112(%rcx,%rax,8), %r14
	xorq	160(%rsp), %r14                 # 8-byte Folded Reload
	movq	8(%rsp), %rcx                   # 8-byte Reload
	xorq	32(%rsp), %rcx                  # 8-byte Folded Reload
	movq	%rbp, %rdi
	xorq	%r15, %rdi
	xorq	%rcx, %rdi
	movq	112(%rsp), %r8                  # 8-byte Reload
	xorq	72(%rsp), %r8                   # 8-byte Folded Reload
	xorq	48(%rsp), %r8                   # 8-byte Folded Reload
	movq	%r9, %rcx
	xorq	%r10, %rcx
	xorq	%r8, %rcx
	movq	128(%rsp), %r8                  # 8-byte Reload
	xorq	88(%rsp), %r8                   # 8-byte Folded Reload
	xorq	64(%rsp), %r8                   # 8-byte Folded Reload
	movq	%rbx, %r10
	xorq	%rsi, %r10
	xorq	%r8, %r10
	movq	24(%rsp), %rax                  # 8-byte Reload
	xorq	80(%rsp), %rax                  # 8-byte Folded Reload
	xorq	40(%rsp), %rax                  # 8-byte Folded Reload
	xorq	%r11, %rax
	xorq	%r13, %rdi
	rorxq	$63, %rcx, %r15
	xorq	%rdx, %r15
	rorxq	$63, %rdx, %rbx
	xorq	%r10, %rbx
	rorxq	$63, %r10, %r8
	xorq	%r14, %rax
	xorq	%rdi, %r8
	rorxq	$63, %rdi, %rdi
	xorq	%rax, %rdi
	rorxq	$63, %rax, %rdx
	xorq	%rcx, %rdx
	xorq	%rbx, %r14
	movq	%r14, 192(%rsp)                 # 8-byte Spill
	xorq	%r15, %rbp
	movq	16(%rsp), %r10                  # 8-byte Reload
	xorq	%rdi, %r10
	rorxq	$21, %rbp, %rax
	xorq	%r8, %r9
	rorxq	$43, %r9, %rcx
	rorxq	$20, %r10, %r9
	xorq	%rdx, %rsi
	rorxq	$50, %rsi, %rsi
	andnq	%r14, %rsi, %r10
	xorq	%rcx, %r10
	movq	%r10, 120(%rsp)                 # 8-byte Spill
	andnq	%rcx, %rax, %r10
	andnq	%rsi, %rcx, %rcx
	xorq	%rax, %rcx
	movq	%rcx, 152(%rsp)                 # 8-byte Spill
	andnq	%rax, %r9, %rax
	movq	%rax, 16(%rsp)                  # 8-byte Spill
	xorq	%r9, %r10
	movq	%r10, 144(%rsp)                 # 8-byte Spill
	andnq	%r9, %r14, %rax
	xorq	%rsi, %rax
	movq	%rax, 160(%rsp)                 # 8-byte Spill
	movq	48(%rsp), %rax                  # 8-byte Reload
	xorq	%r8, %rax
	rorxq	$36, %rax, %rax
	movq	24(%rsp), %rcx                  # 8-byte Reload
	xorq	%rbx, %rcx
	rorxq	$61, %rcx, %rcx
	movq	64(%rsp), %r9                   # 8-byte Reload
	xorq	%rdx, %r9
	xorq	%rdi, %r12
	rorxq	$19, %r12, %rsi
	xorq	%r15, %r13
	rorxq	$44, %r9, %r10
	rorxq	$3, %r13, %r12
	andnq	%rax, %r12, %r9
	xorq	%rsi, %r9
	movq	%r9, 184(%rsp)                  # 8-byte Spill
	andnq	%rsi, %rcx, %r9
	andnq	%r12, %rsi, %rsi
	xorq	%rcx, %rsi
	movq	%rsi, 48(%rsp)                  # 8-byte Spill
	andnq	%rcx, %r10, %rcx
	xorq	%rax, %rcx
	movq	%rcx, 176(%rsp)                 # 8-byte Spill
	xorq	%r10, %r9
	andnq	%r10, %rax, %rax
	xorq	%r12, %rax
	movq	%rax, 24(%rsp)                  # 8-byte Spill
	movq	136(%rsp), %rcx                 # 8-byte Reload
	xorq	%rdi, %rcx
	movq	32(%rsp), %rax                  # 8-byte Reload
	xorq	%r15, %rax
	rorxq	$58, %rax, %rax
	movq	72(%rsp), %rsi                  # 8-byte Reload
	xorq	%r8, %rsi
	rorxq	$63, %rcx, %rcx
	rorxq	$39, %rsi, %rsi
	movq	96(%rsp), %r10                  # 8-byte Reload
	xorq	%rdx, %r10
	xorq	%rbx, %r11
	rorxq	$56, %r10, %r10
	rorxq	$46, %r11, %r13
	andnq	%rcx, %r13, %r11
	xorq	%r10, %r11
	movq	%r11, 32(%rsp)                  # 8-byte Spill
	andnq	%r10, %rsi, %rbp
	andnq	%r13, %r10, %r11
	xorq	%rsi, %r11
	andnq	%rsi, %rax, %r12
	xorq	%rcx, %r12
	xorq	%rax, %rbp
	movq	%rbp, 136(%rsp)                 # 8-byte Spill
	andnq	%rax, %rcx, %rax
	xorq	%r13, %rax
	movq	%rax, 96(%rsp)                  # 8-byte Spill
	movq	128(%rsp), %r10                 # 8-byte Reload
	xorq	%rdx, %r10
	movq	40(%rsp), %rax                  # 8-byte Reload
	xorq	%rbx, %rax
	rorxq	$28, %rax, %rax
	movq	(%rsp), %rcx                    # 8-byte Reload
	xorq	%rdi, %rcx
	rorxq	$54, %rcx, %rcx
	movq	168(%rsp), %rsi                 # 8-byte Reload
	xorq	%r15, %rsi
	rorxq	$49, %rsi, %rsi
	movq	104(%rsp), %r14                 # 8-byte Reload
	xorq	%r8, %r14
	rorxq	$37, %r10, %r10
	rorxq	$8, %r14, %r13
	andnq	%r10, %r13, %r14
	xorq	%rsi, %r14
	andnq	%rsi, %rcx, %rbp
	andnq	%r13, %rsi, %rsi
	xorq	%rcx, %rsi
	movq	%rsi, 40(%rsp)                  # 8-byte Spill
	andnq	%rcx, %rax, %rcx
	xorq	%r10, %rcx
	movq	%rcx, 128(%rsp)                 # 8-byte Spill
	xorq	%rax, %rbp
	andnq	%rax, %r10, %rax
	xorq	8(%rsp), %r15                   # 8-byte Folded Reload
	xorq	%r13, %rax
	movq	%rax, 8(%rsp)                   # 8-byte Spill
	xorq	112(%rsp), %r8                  # 8-byte Folded Reload
	movq	208(%rsp), %r13                 # 8-byte Reload
	leaq	RC(%rip), %rax
	movq	16(%rsp), %rcx                  # 8-byte Reload
	xorq	120(%rax,%r13,8), %rcx
	xorq	192(%rsp), %rcx                 # 8-byte Folded Reload
	movq	%rcx, 16(%rsp)                  # 8-byte Spill
	xorq	88(%rsp), %rdx                  # 8-byte Folded Reload
	xorq	80(%rsp), %rbx                  # 8-byte Folded Reload
	xorq	56(%rsp), %rdi                  # 8-byte Folded Reload
	rorxq	$2, %r15, %rax
	rorxq	$9, %r8, %rcx
	rorxq	$23, %rbx, %rsi
	rorxq	$62, %rdi, %rdi
	rorxq	$25, %rdx, %rdx
	andnq	%rax, %rdi, %rbx
	xorq	%rsi, %rbx
	andnq	%rdi, %rsi, %r15
	andnq	%rsi, %rdx, %r8
	xorq	%rdx, %r15
	andnq	%rdx, %rcx, %rsi
	xorq	%rax, %rsi
	xorq	%rcx, %r8
	andnq	%rcx, %rax, %rax
	xorq	%rdi, %rax
	movq	%r13, %rcx
	addq	$8, %rcx
	movq	%rcx, 208(%rsp)                 # 8-byte Spill
	cmpq	$16, %rcx
	jb	.LBB0_1
# %bb.2:
	movq	224(%rsp), %rcx                 # 8-byte Reload
	movq	16(%rsp), %rdx                  # 8-byte Reload
	movq	%rdx, (%rcx)
	movq	176(%rsp), %rdx                 # 8-byte Reload
	movq	%rdx, 40(%rcx)
	movq	%r12, 80(%rcx)
	movq	128(%rsp), %rdx                 # 8-byte Reload
	movq	%rdx, 120(%rcx)
	movq	%rsi, 160(%rcx)
	movq	144(%rsp), %rdx                 # 8-byte Reload
	movq	%rdx, 8(%rcx)
	movq	%r9, 48(%rcx)
	movq	136(%rsp), %rdx                 # 8-byte Reload
	movq	%rdx, 88(%rcx)
	movq	%rbp, 128(%rcx)
	movq	%r8, 168(%rcx)
	movq	152(%rsp), %rdx                 # 8-byte Reload
	movq	%rdx, 16(%rcx)
	movq	48(%rsp), %rdx                  # 8-byte Reload
	movq	%rdx, 56(%rcx)
	movq	%r11, 96(%rcx)
	movq	40(%rsp), %rdx                  # 8-byte Reload
	movq	%rdx, 136(%rcx)
	movq	%r15, 176(%rcx)
	movq	120(%rsp), %rdx                 # 8-byte Reload
	movq	%rdx, 24(%rcx)
	movq	184(%rsp), %rdx                 # 8-byte Reload
	movq	%rdx, 64(%rcx)
	movq	32(%rsp), %rdx                  # 8-byte Reload
	movq	%rdx, 104(%rcx)
	movq	%r14, 144(%rcx)
	movq	%rbx, 184(%rcx)
	movq	160(%rsp), %rdx                 # 8-byte Reload
	movq	%rdx, 32(%rcx)
	movq	24(%rsp), %rdx                  # 8-byte Reload
	movq	%rdx, 72(%rcx)
	movq	96(%rsp), %rdx                  # 8-byte Reload
	movq	%rdx, 112(%rcx)
	movq	8(%rsp), %rdx                   # 8-byte Reload
	movq	%rdx, 152(%rcx)
	movq	%rax, 192(%rcx)
	addq	$232, %rsp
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
