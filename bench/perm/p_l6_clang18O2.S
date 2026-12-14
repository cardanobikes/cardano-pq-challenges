	.text
	.file	"loop6.c"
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
	movq	(%rdi), %rax
	movq	%rax, (%rsp)                    # 8-byte Spill
	movq	8(%rdi), %rax
	movq	%rax, 104(%rsp)                 # 8-byte Spill
	movq	40(%rdi), %rax
	movq	%rax, 120(%rsp)                 # 8-byte Spill
	movq	80(%rdi), %r12
	movq	120(%rdi), %rax
	movq	%rax, 88(%rsp)                  # 8-byte Spill
	movq	160(%rdi), %rsi
	movq	48(%rdi), %r9
	movq	88(%rdi), %rax
	movq	%rax, 168(%rsp)                 # 8-byte Spill
	movq	128(%rdi), %rbp
	movq	168(%rdi), %r8
	movq	16(%rdi), %rax
	movq	%rax, 176(%rsp)                 # 8-byte Spill
	movq	56(%rdi), %rax
	movq	%rax, 48(%rsp)                  # 8-byte Spill
	movq	96(%rdi), %r11
	movq	136(%rdi), %rax
	movq	%rax, 16(%rsp)                  # 8-byte Spill
	movq	176(%rdi), %r15
	movq	24(%rdi), %rax
	movq	%rax, 80(%rsp)                  # 8-byte Spill
	movq	64(%rdi), %rax
	movq	%rax, 96(%rsp)                  # 8-byte Spill
	movq	104(%rdi), %rax
	movq	%rax, 40(%rsp)                  # 8-byte Spill
	movq	144(%rdi), %r14
	movq	184(%rdi), %r13
	movq	32(%rdi), %rax
	movq	%rax, 184(%rsp)                 # 8-byte Spill
	movq	72(%rdi), %rax
	movq	%rax, 8(%rsp)                   # 8-byte Spill
	movq	112(%rdi), %rax
	movq	%rax, 112(%rsp)                 # 8-byte Spill
	movq	152(%rdi), %rax
	movq	%rax, 32(%rsp)                  # 8-byte Spill
	movq	%rdi, 216(%rsp)                 # 8-byte Spill
	movq	192(%rdi), %rax
	movq	$-6, 208(%rsp)                  # 8-byte Folded Spill
	.p2align	4, 0x90
.LBB0_1:                                # =>This Inner Loop Header: Depth=1
	movq	120(%rsp), %rdx                 # 8-byte Reload
	xorq	(%rsp), %rdx                    # 8-byte Folded Reload
	movq	%r12, %rcx
	movq	%r12, 72(%rsp)                  # 8-byte Spill
	xorq	88(%rsp), %rcx                  # 8-byte Folded Reload
	xorq	%rdx, %rcx
	movq	%r9, %r12
	movq	%r9, %rdi
	xorq	104(%rsp), %rdi                 # 8-byte Folded Reload
	movq	168(%rsp), %rdx                 # 8-byte Reload
	movq	%rbp, 24(%rsp)                  # 8-byte Spill
	xorq	%rbp, %rdx
	xorq	%rdi, %rdx
	movq	48(%rsp), %rdi                  # 8-byte Reload
	xorq	176(%rsp), %rdi                 # 8-byte Folded Reload
	movq	%r13, %r9
	movq	%r13, 200(%rsp)                 # 8-byte Spill
	movq	%r11, %r13
	xorq	16(%rsp), %r13                  # 8-byte Folded Reload
	xorq	%rdi, %r13
	movq	96(%rsp), %rdi                  # 8-byte Reload
	xorq	80(%rsp), %rdi                  # 8-byte Folded Reload
	movq	40(%rsp), %r10                  # 8-byte Reload
	xorq	%r14, %r10
	xorq	%rdi, %r10
	movq	8(%rsp), %rbp                   # 8-byte Reload
	movq	%rbp, %rdi
	xorq	184(%rsp), %rdi                 # 8-byte Folded Reload
	movq	%r8, 128(%rsp)                  # 8-byte Spill
	movq	112(%rsp), %rbx                 # 8-byte Reload
	xorq	32(%rsp), %rbx                  # 8-byte Folded Reload
	xorq	%rdi, %rbx
	xorq	%rsi, %rcx
	xorq	%r8, %rdx
	xorq	%r15, %r13
	xorq	%r9, %r10
	xorq	%rax, %rbx
	rorxq	$63, %r10, %rdi
	xorq	%rdx, %rdi
	movq	%rdi, %r8
	rorxq	$63, %rdx, %rdx
	xorq	%rbx, %rdx
	rorxq	$63, %rbx, %rdi
	xorq	%r13, %rdi
	rorxq	$63, %r13, %r13
	xorq	%rcx, %r13
	rorxq	$63, %rcx, %rcx
	xorq	%r10, %rcx
	movq	(%rsp), %rbx                    # 8-byte Reload
	xorq	%rdx, %rbx
	xorq	%r13, %r12
	rorxq	$20, %r12, %r9
	xorq	%r8, %r11
	movq	%r8, %r12
	rorxq	$21, %r11, %r10
	xorq	%rdi, %r14
	rorxq	$43, %r14, %r11
	xorq	%rcx, %rax
	rorxq	$50, %rax, %rax
	andnq	%rbx, %rax, %r14
	movq	%rbx, %r8
	movq	%rbx, (%rsp)                    # 8-byte Spill
	xorq	%r11, %r14
	movq	%r14, 56(%rsp)                  # 8-byte Spill
	andnq	%r11, %r10, %rbx
	andnq	%rax, %r11, %r11
	xorq	%r10, %r11
	movq	%r11, 160(%rsp)                 # 8-byte Spill
	andnq	%r10, %r9, %r10
	movq	%r10, 192(%rsp)                 # 8-byte Spill
	xorq	%r9, %rbx
	movq	%rbx, 64(%rsp)                  # 8-byte Spill
	andnq	%r9, %r8, %r9
	xorq	%rax, %r9
	movq	%r9, 152(%rsp)                  # 8-byte Spill
	movq	80(%rsp), %rax                  # 8-byte Reload
	xorq	%rdi, %rax
	rorxq	$36, %rax, %rax
	xorq	%rcx, %rbp
	movq	72(%rsp), %r8                   # 8-byte Reload
	xorq	%rdx, %r8
	rorxq	$44, %rbp, %r9
	rorxq	$61, %r8, %r10
	movq	24(%rsp), %r8                   # 8-byte Reload
	xorq	%r13, %r8
	movq	%r12, %rbp
	xorq	%r12, %r15
	rorxq	$19, %r8, %r11
	rorxq	$3, %r15, %rbx
	andnq	%rax, %rbx, %r14
	xorq	%r11, %r14
	movq	%r14, 72(%rsp)                  # 8-byte Spill
	andnq	%r11, %r10, %r14
	andnq	%rbx, %r11, %r11
	xorq	%r10, %r11
	movq	%r11, 144(%rsp)                 # 8-byte Spill
	andnq	%r10, %r9, %r10
	xorq	%rax, %r10
	movq	%r10, 80(%rsp)                  # 8-byte Spill
	xorq	%r9, %r14
	movq	%r14, 24(%rsp)                  # 8-byte Spill
	andnq	%r9, %rax, %rax
	xorq	%rbx, %rax
	movq	%rax, 136(%rsp)                 # 8-byte Spill
	movq	104(%rsp), %rax                 # 8-byte Reload
	xorq	%r13, %rax
	rorxq	$63, %rax, %rax
	movq	48(%rsp), %r8                   # 8-byte Reload
	xorq	%r12, %r8
	movq	%r12, %rbx
	movq	40(%rsp), %r10                  # 8-byte Reload
	xorq	%rdi, %r10
	rorxq	$58, %r8, %r9
	rorxq	$39, %r10, %r10
	movq	32(%rsp), %r8                   # 8-byte Reload
	xorq	%rcx, %r8
	xorq	%rdx, %rsi
	rorxq	$56, %r8, %r8
	rorxq	$46, %rsi, %rsi
	andnq	%rax, %rsi, %r11
	xorq	%r8, %r11
	movq	%r11, 8(%rsp)                   # 8-byte Spill
	andnq	%r8, %r10, %r11
	andnq	%rsi, %r8, %r12
	xorq	%r10, %r12
	movq	%r12, 48(%rsp)                  # 8-byte Spill
	andnq	%r10, %r9, %r8
	xorq	%rax, %r8
	movq	%r8, 32(%rsp)                   # 8-byte Spill
	xorq	%r9, %r11
	movq	%r11, 104(%rsp)                 # 8-byte Spill
	andnq	%r9, %rax, %rax
	xorq	%rsi, %rax
	movq	%rax, 40(%rsp)                  # 8-byte Spill
	movq	16(%rsp), %r10                  # 8-byte Reload
	xorq	%rbx, %r10
	xorq	176(%rsp), %rbx                 # 8-byte Folded Reload
	movq	200(%rsp), %r9                  # 8-byte Reload
	xorq	%rdi, %r9
	xorq	96(%rsp), %rdi                  # 8-byte Folded Reload
	movq	184(%rsp), %rax                 # 8-byte Reload
	xorq	%rcx, %rax
	rorxq	$37, %rax, %rax
	movq	120(%rsp), %rsi                 # 8-byte Reload
	xorq	%rdx, %rsi
	movq	168(%rsp), %r8                  # 8-byte Reload
	xorq	%r13, %r8
	rorxq	$28, %rsi, %rsi
	rorxq	$54, %r8, %r8
	rorxq	$49, %r10, %r10
	rorxq	$8, %r9, %rbp
	andnq	%rbp, %r10, %r9
	xorq	%r8, %r9
	movq	%r9, 96(%rsp)                   # 8-byte Spill
	andnq	%r8, %rsi, %r15
	andnq	%r10, %r8, %r9
	xorq	%rax, %r15
	movq	%r15, 200(%rsp)                 # 8-byte Spill
	xorq	%rsi, %r9
	andnq	%rsi, %rax, %rsi
	andnq	%rax, %rbp, %r14
	xorq	%r10, %r14
	xorq	112(%rsp), %rcx                 # 8-byte Folded Reload
	xorq	88(%rsp), %rdx                  # 8-byte Folded Reload
	xorq	128(%rsp), %r13                 # 8-byte Folded Reload
	xorq	%rbp, %rsi
	movq	%rsi, %r10
	movq	%rsi, 16(%rsp)                  # 8-byte Spill
	rorxq	$2, %rbx, %rax
	rorxq	$9, %rdi, %rsi
	rorxq	$25, %rcx, %rcx
	rorxq	$23, %rdx, %rdx
	rorxq	$62, %r13, %r8
	andnq	%rax, %r8, %rdi
	xorq	%rdx, %rdi
	movq	%rdi, %rbp
	movq	%rdi, 128(%rsp)                 # 8-byte Spill
	andnq	%rdx, %rcx, %rdi
	andnq	%r8, %rdx, %r13
	xorq	%rcx, %r13
	andnq	%rcx, %rsi, %r11
	xorq	%rax, %r11
	xorq	%rsi, %rdi
	movq	%rdi, %rdx
	movq	%rdi, 120(%rsp)                 # 8-byte Spill
	andnq	%rsi, %rax, %rdi
	xorq	%r8, %rdi
	movq	24(%rsp), %rax                  # 8-byte Reload
	xorq	%r9, %rax
	xorq	64(%rsp), %rdx                  # 8-byte Folded Reload
	xorq	%rax, %rdx
	xorq	144(%rsp), %r12                 # 8-byte Folded Reload
	movq	%r13, %r8
	xorq	160(%rsp), %r8                  # 8-byte Folded Reload
	xorq	%r12, %r8
	leaq	RC(%rip), %rax
	movq	208(%rsp), %rcx                 # 8-byte Reload
	movq	192(%rsp), %rbx                 # 8-byte Reload
	xorq	48(%rax,%rcx,8), %rbx
	xorq	(%rsp), %rbx                    # 8-byte Folded Reload
	movq	56(%rsp), %rsi                  # 8-byte Reload
	xorq	%rbp, %rsi
	movq	8(%rsp), %rcx                   # 8-byte Reload
	xorq	72(%rsp), %rcx                  # 8-byte Folded Reload
	xorq	%rsi, %rcx
	movq	40(%rsp), %rsi                  # 8-byte Reload
	xorq	152(%rsp), %rsi                 # 8-byte Folded Reload
	xorq	136(%rsp), %r10                 # 8-byte Folded Reload
	xorq	%rsi, %r10
	movq	80(%rsp), %rax                  # 8-byte Reload
	xorq	%r15, %rax
	xorq	32(%rsp), %rax                  # 8-byte Folded Reload
	xorq	%r11, %rax
	xorq	104(%rsp), %rdx                 # 8-byte Folded Reload
	xorq	96(%rsp), %r8                   # 8-byte Folded Reload
	xorq	%r14, %rcx
	xorq	%rdi, %r10
	rorxq	$63, %rcx, %r12
	xorq	%rdx, %r12
	rorxq	$63, %rdx, %r15
	xorq	%r10, %r15
	rorxq	$63, %r10, %rsi
	xorq	%rbx, %rax
	xorq	%r8, %rsi
	rorxq	$63, %r8, %r8
	xorq	%rax, %r8
	rorxq	$63, %rax, %rbp
	xorq	%rcx, %rbp
	xorq	%r15, %rbx
	movq	%rbx, %r10
	movq	%rbx, 192(%rsp)                 # 8-byte Spill
	movq	48(%rsp), %rcx                  # 8-byte Reload
	xorq	%r12, %rcx
	movq	24(%rsp), %rax                  # 8-byte Reload
	xorq	%r8, %rax
	rorxq	$21, %rcx, %rdx
	xorq	%rsi, %r14
	rorxq	$43, %r14, %rcx
	rorxq	$20, %rax, %rbx
	xorq	%rbp, %rdi
	rorxq	$50, %rdi, %rdi
	andnq	%r10, %rdi, %r14
	xorq	%rcx, %r14
	movq	%r14, 88(%rsp)                  # 8-byte Spill
	andnq	%rcx, %rdx, %r14
	andnq	%rdi, %rcx, %rcx
	xorq	%rdx, %rcx
	movq	%rcx, 184(%rsp)                 # 8-byte Spill
	andnq	%rdx, %rbx, %rax
	movq	%rax, 24(%rsp)                  # 8-byte Spill
	xorq	%rbx, %r14
	movq	%r14, 48(%rsp)                  # 8-byte Spill
	andnq	%rbx, %r10, %rax
	xorq	%rdi, %rax
	movq	%rax, 176(%rsp)                 # 8-byte Spill
	movq	56(%rsp), %rax                  # 8-byte Reload
	xorq	%rsi, %rax
	rorxq	$36, %rax, %rax
	movq	32(%rsp), %rcx                  # 8-byte Reload
	xorq	%r15, %rcx
	rorxq	$61, %rcx, %rcx
	movq	136(%rsp), %r10                 # 8-byte Reload
	xorq	%rbp, %r10
	xorq	%r8, %r9
	rorxq	$19, %r9, %rdi
	xorq	%r12, %r13
	rorxq	$44, %r10, %r9
	rorxq	$3, %r13, %rbx
	andnq	%rax, %rbx, %r14
	xorq	%rdi, %r14
	movq	%r14, 112(%rsp)                 # 8-byte Spill
	andnq	%rdi, %rcx, %rdx
	andnq	%rbx, %rdi, %rdi
	xorq	%rcx, %rdi
	movq	%rdi, 32(%rsp)                  # 8-byte Spill
	andnq	%rcx, %r9, %rcx
	xorq	%rax, %rcx
	movq	%rcx, 168(%rsp)                 # 8-byte Spill
	xorq	%r9, %rdx
	movq	%rdx, (%rsp)                    # 8-byte Spill
	andnq	%r9, %rax, %rax
	xorq	%rbx, %rax
	movq	%rax, 56(%rsp)                  # 8-byte Spill
	movq	64(%rsp), %rcx                  # 8-byte Reload
	xorq	%r8, %rcx
	movq	144(%rsp), %rax                 # 8-byte Reload
	xorq	%r12, %rax
	rorxq	$58, %rax, %rax
	movq	8(%rsp), %rdi                   # 8-byte Reload
	xorq	%rsi, %rdi
	rorxq	$63, %rcx, %rcx
	rorxq	$39, %rdi, %rdi
	movq	16(%rsp), %rdx                  # 8-byte Reload
	xorq	%rbp, %rdx
	xorq	%r15, %r11
	rorxq	$56, %rdx, %r9
	rorxq	$46, %r11, %r11
	andnq	%rcx, %r11, %r10
	xorq	%r9, %r10
	movq	%r10, 64(%rsp)                  # 8-byte Spill
	andnq	%r9, %rdi, %r10
	andnq	%r11, %r9, %r13
	xorq	%rdi, %r13
	andnq	%rdi, %rax, %rdx
	xorq	%rcx, %rdx
	movq	%rdx, 8(%rsp)                   # 8-byte Spill
	xorq	%rax, %r10
	movq	%r10, 136(%rsp)                 # 8-byte Spill
	andnq	%rax, %rcx, %rax
	xorq	%r11, %rax
	movq	%rax, 16(%rsp)                  # 8-byte Spill
	movq	96(%rsp), %r9                   # 8-byte Reload
	xorq	%r12, %r9
	xorq	160(%rsp), %r12                 # 8-byte Folded Reload
	movq	128(%rsp), %r10                 # 8-byte Reload
	xorq	%rsi, %r10
	xorq	72(%rsp), %rsi                  # 8-byte Folded Reload
	movq	152(%rsp), %rcx                 # 8-byte Reload
	xorq	%rbp, %rcx
	movq	80(%rsp), %rax                  # 8-byte Reload
	xorq	%r15, %rax
	rorxq	$28, %rax, %rax
	movq	104(%rsp), %rdi                 # 8-byte Reload
	xorq	%r8, %rdi
	rorxq	$37, %rcx, %rcx
	rorxq	$54, %rdi, %rdi
	rorxq	$49, %r9, %r9
	rorxq	$8, %r10, %r11
	andnq	%r11, %r9, %rdx
	xorq	%rdi, %rdx
	movq	%rdx, 152(%rsp)                 # 8-byte Spill
	andnq	%rdi, %rax, %r10
	andnq	%r9, %rdi, %rbx
	xorq	%rcx, %r10
	movq	%r10, 160(%rsp)                 # 8-byte Spill
	xorq	%rax, %rbx
	andnq	%rax, %rcx, %rax
	andnq	%rcx, %r11, %r10
	xorq	%r9, %r10
	xorq	40(%rsp), %rbp                  # 8-byte Folded Reload
	xorq	200(%rsp), %r15                 # 8-byte Folded Reload
	xorq	120(%rsp), %r8                  # 8-byte Folded Reload
	xorq	%r11, %rax
	movq	%rax, 40(%rsp)                  # 8-byte Spill
	rorxq	$2, %r12, %rax
	rorxq	$9, %rsi, %rcx
	rorxq	$23, %r15, %rdx
	rorxq	$25, %rbp, %rsi
	rorxq	$62, %r8, %r8
	andnq	%rax, %r8, %rdi
	xorq	%rdx, %rdi
	movq	%rdi, %r9
	movq	%rdi, 128(%rsp)                 # 8-byte Spill
	andnq	%rdx, %rsi, %rdi
	andnq	%r8, %rdx, %r11
	xorq	%rsi, %r11
	andnq	%rsi, %rcx, %r14
	xorq	%rax, %r14
	xorq	%rcx, %rdi
	movq	%rdi, %rsi
	movq	%rdi, 200(%rsp)                 # 8-byte Spill
	andnq	%rcx, %rax, %rdi
	xorq	%r8, %rdi
	movq	48(%rsp), %rcx                  # 8-byte Reload
	xorq	(%rsp), %rcx                    # 8-byte Folded Reload
	xorq	136(%rsp), %rcx                 # 8-byte Folded Reload
	movq	%rbx, %rdx
	xorq	%rsi, %rdx
	xorq	%rcx, %rdx
	leaq	RC(%rip), %rax
	movq	208(%rsp), %rcx                 # 8-byte Reload
	movq	24(%rsp), %r15                  # 8-byte Reload
	xorq	56(%rax,%rcx,8), %r15
	xorq	192(%rsp), %r15                 # 8-byte Folded Reload
	movq	184(%rsp), %rcx                 # 8-byte Reload
	xorq	32(%rsp), %rcx                  # 8-byte Folded Reload
	movq	%r13, %rsi
	xorq	152(%rsp), %rsi                 # 8-byte Folded Reload
	xorq	%rcx, %rsi
	movq	112(%rsp), %r8                  # 8-byte Reload
	xorq	64(%rsp), %r8                   # 8-byte Folded Reload
	xorq	88(%rsp), %r8                   # 8-byte Folded Reload
	movq	%r10, %rcx
	xorq	%r9, %rcx
	xorq	%r8, %rcx
	movq	176(%rsp), %r8                  # 8-byte Reload
	xorq	16(%rsp), %r8                   # 8-byte Folded Reload
	xorq	56(%rsp), %r8                   # 8-byte Folded Reload
	movq	40(%rsp), %r12                  # 8-byte Reload
	xorq	%rdi, %r12
	xorq	%r8, %r12
	movq	8(%rsp), %rax                   # 8-byte Reload
	xorq	160(%rsp), %rax                 # 8-byte Folded Reload
	xorq	168(%rsp), %rax                 # 8-byte Folded Reload
	xorq	%r14, %rax
	xorq	%r11, %rsi
	rorxq	$63, %rcx, %r9
	xorq	%rdx, %r9
	rorxq	$63, %rdx, %rbp
	xorq	%r12, %rbp
	rorxq	$63, %r12, %r8
	xorq	%r15, %rax
	xorq	%rsi, %r8
	rorxq	$63, %rsi, %rsi
	xorq	%rax, %rsi
	rorxq	$63, %rax, %rdx
	xorq	%rcx, %rdx
	xorq	%rbp, %r15
	movq	%r15, %r12
	xorq	%r9, %r13
	movq	(%rsp), %r15                    # 8-byte Reload
	xorq	%rsi, %r15
	rorxq	$21, %r13, %rax
	xorq	%r8, %r10
	rorxq	$43, %r10, %rcx
	rorxq	$20, %r15, %r10
	xorq	%rdx, %rdi
	rorxq	$50, %rdi, %rdi
	andnq	%r12, %rdi, %r15
	movq	%r12, %r13
	movq	%r12, 24(%rsp)                  # 8-byte Spill
	xorq	%rcx, %r15
	movq	%r15, 144(%rsp)                 # 8-byte Spill
	andnq	%rcx, %rax, %r12
	andnq	%rdi, %rcx, %rcx
	xorq	%rax, %rcx
	movq	%rcx, 96(%rsp)                  # 8-byte Spill
	andnq	%rax, %r10, %rax
	movq	%rax, (%rsp)                    # 8-byte Spill
	xorq	%r10, %r12
	movq	%r12, 80(%rsp)                  # 8-byte Spill
	andnq	%r10, %r13, %rax
	xorq	%rdi, %rax
	movq	%rax, 120(%rsp)                 # 8-byte Spill
	movq	88(%rsp), %rax                  # 8-byte Reload
	xorq	%r8, %rax
	rorxq	$36, %rax, %rax
	movq	8(%rsp), %rcx                   # 8-byte Reload
	xorq	%rbp, %rcx
	rorxq	$61, %rcx, %rcx
	movq	56(%rsp), %r10                  # 8-byte Reload
	xorq	%rdx, %r10
	xorq	%rsi, %rbx
	rorxq	$19, %rbx, %rdi
	xorq	%r9, %r11
	rorxq	$44, %r10, %r10
	rorxq	$3, %r11, %r11
	andnq	%rax, %r11, %rbx
	xorq	%rdi, %rbx
	movq	%rbx, 104(%rsp)                 # 8-byte Spill
	andnq	%rdi, %rcx, %rbx
	andnq	%r11, %rdi, %rdi
	xorq	%rcx, %rdi
	movq	%rdi, 72(%rsp)                  # 8-byte Spill
	andnq	%rcx, %r10, %rcx
	xorq	%rax, %rcx
	movq	%rcx, 88(%rsp)                  # 8-byte Spill
	xorq	%r10, %rbx
	movq	%rbx, 192(%rsp)                 # 8-byte Spill
	andnq	%r10, %rax, %rax
	xorq	%r11, %rax
	movq	%rax, 8(%rsp)                   # 8-byte Spill
	movq	48(%rsp), %rcx                  # 8-byte Reload
	xorq	%rsi, %rcx
	movq	32(%rsp), %rax                  # 8-byte Reload
	xorq	%r9, %rax
	rorxq	$58, %rax, %rax
	movq	64(%rsp), %rdi                  # 8-byte Reload
	xorq	%r8, %rdi
	rorxq	$63, %rcx, %rcx
	rorxq	$39, %rdi, %rdi
	movq	40(%rsp), %r10                  # 8-byte Reload
	xorq	%rdx, %r10
	xorq	%rbp, %r14
	rorxq	$56, %r10, %r10
	rorxq	$46, %r14, %r11
	andnq	%rcx, %r11, %rbx
	xorq	%r10, %rbx
	movq	%rbx, 56(%rsp)                  # 8-byte Spill
	andnq	%r10, %rdi, %rbx
	andnq	%r11, %r10, %r13
	xorq	%rdi, %r13
	andnq	%rdi, %rax, %rdi
	xorq	%rcx, %rdi
	movq	%rdi, 64(%rsp)                  # 8-byte Spill
	xorq	%rax, %rbx
	movq	%rbx, 40(%rsp)                  # 8-byte Spill
	andnq	%rax, %rcx, %rax
	xorq	%r11, %rax
	movq	%rax, 48(%rsp)                  # 8-byte Spill
	movq	152(%rsp), %r10                 # 8-byte Reload
	xorq	%r9, %r10
	xorq	184(%rsp), %r9                  # 8-byte Folded Reload
	movq	128(%rsp), %r11                 # 8-byte Reload
	xorq	%r8, %r11
	xorq	112(%rsp), %r8                  # 8-byte Folded Reload
	movq	176(%rsp), %rcx                 # 8-byte Reload
	xorq	%rdx, %rcx
	movq	168(%rsp), %rax                 # 8-byte Reload
	xorq	%rbp, %rax
	rorxq	$28, %rax, %rax
	movq	136(%rsp), %rdi                 # 8-byte Reload
	xorq	%rsi, %rdi
	rorxq	$37, %rcx, %rcx
	rorxq	$54, %rdi, %rdi
	rorxq	$49, %r10, %r10
	rorxq	$8, %r11, %rbx
	andnq	%rbx, %r10, %r12
	xorq	%rdi, %r12
	movq	%r12, 128(%rsp)                 # 8-byte Spill
	andnq	%rdi, %rax, %r11
	andnq	%r10, %rdi, %r14
	xorq	%rcx, %r11
	movq	%r11, 32(%rsp)                  # 8-byte Spill
	xorq	%rax, %r14
	andnq	%rax, %rcx, %rax
	andnq	%rcx, %rbx, %r11
	xorq	%r10, %r11
	xorq	16(%rsp), %rdx                  # 8-byte Folded Reload
	xorq	160(%rsp), %rbp                 # 8-byte Folded Reload
	xorq	200(%rsp), %rsi                 # 8-byte Folded Reload
	xorq	%rbx, %rax
	movq	%rax, 16(%rsp)                  # 8-byte Spill
	rorxq	$2, %r9, %rax
	rorxq	$9, %r8, %rcx
	rorxq	$23, %rbp, %rdi
	rorxq	$25, %rdx, %rdx
	rorxq	$62, %rsi, %rsi
	andnq	%rax, %rsi, %r8
	xorq	%rdi, %r8
	movq	%r8, %r9
	movq	%r8, 200(%rsp)                  # 8-byte Spill
	andnq	%rdi, %rdx, %r8
	andnq	%rsi, %rdi, %r10
	xorq	%rdx, %r10
	andnq	%rdx, %rcx, %r15
	xorq	%rax, %r15
	xorq	%rcx, %r8
	movq	%r8, 136(%rsp)                  # 8-byte Spill
	andnq	%rcx, %rax, %rcx
	xorq	%rsi, %rcx
	movq	80(%rsp), %rax                  # 8-byte Reload
	xorq	192(%rsp), %rax                 # 8-byte Folded Reload
	xorq	%r14, %rax
	movq	40(%rsp), %rsi                  # 8-byte Reload
	xorq	%r8, %rsi
	xorq	%rax, %rsi
	xorq	72(%rsp), %r12                  # 8-byte Folded Reload
	xorq	%r10, %r12
	movq	96(%rsp), %r8                   # 8-byte Reload
	xorq	%r13, %r8
	xorq	%r12, %r8
	movq	56(%rsp), %rdx                  # 8-byte Reload
	xorq	104(%rsp), %rdx                 # 8-byte Folded Reload
	xorq	%r9, %rdx
	movq	144(%rsp), %rax                 # 8-byte Reload
	xorq	%r11, %rax
	xorq	%rdx, %rax
	leaq	RC(%rip), %rdx
	movq	208(%rsp), %rdi                 # 8-byte Reload
	movq	(%rsp), %rbx                    # 8-byte Reload
	xorq	64(%rdx,%rdi,8), %rbx
	xorq	24(%rsp), %rbx                  # 8-byte Folded Reload
	movq	48(%rsp), %rdx                  # 8-byte Reload
	xorq	120(%rsp), %rdx                 # 8-byte Folded Reload
	xorq	%rcx, %rdx
	movq	8(%rsp), %rdi                   # 8-byte Reload
	xorq	16(%rsp), %rdi                  # 8-byte Folded Reload
	xorq	%rdx, %rdi
	movq	32(%rsp), %rdx                  # 8-byte Reload
	xorq	64(%rsp), %rdx                  # 8-byte Folded Reload
	xorq	88(%rsp), %rdx                  # 8-byte Folded Reload
	xorq	%r15, %rdx
	rorxq	$63, %rax, %rbp
	xorq	%rsi, %rbp
	rorxq	$63, %rsi, %r9
	xorq	%rdi, %r9
	rorxq	$63, %rdi, %rdi
	xorq	%rbx, %rdx
	xorq	%r8, %rdi
	rorxq	$63, %r8, %r8
	xorq	%rdx, %r8
	rorxq	$63, %rdx, %rdx
	xorq	%rax, %rdx
	xorq	%r9, %rbx
	movq	%rbx, (%rsp)                    # 8-byte Spill
	xorq	%rbp, %r13
	movq	192(%rsp), %r12                 # 8-byte Reload
	xorq	%r8, %r12
	rorxq	$21, %r13, %rax
	xorq	%rdi, %r11
	rorxq	$43, %r11, %rsi
	rorxq	$20, %r12, %r11
	xorq	%rdx, %rcx
	rorxq	$50, %rcx, %rcx
	andnq	%rbx, %rcx, %r13
	xorq	%rsi, %r13
	movq	%r13, 160(%rsp)                 # 8-byte Spill
	andnq	%rsi, %rax, %r13
	andnq	%rcx, %rsi, %rsi
	xorq	%rax, %rsi
	movq	%rsi, 184(%rsp)                 # 8-byte Spill
	andnq	%rax, %r11, %rax
	movq	%rax, 192(%rsp)                 # 8-byte Spill
	xorq	%r11, %r13
	movq	%r13, 152(%rsp)                 # 8-byte Spill
	andnq	%r11, %rbx, %rax
	xorq	%rcx, %rax
	movq	%rax, 176(%rsp)                 # 8-byte Spill
	movq	144(%rsp), %rax                 # 8-byte Reload
	xorq	%rdi, %rax
	rorxq	$36, %rax, %rax
	movq	64(%rsp), %rcx                  # 8-byte Reload
	xorq	%r9, %rcx
	rorxq	$61, %rcx, %rcx
	movq	8(%rsp), %r11                   # 8-byte Reload
	xorq	%rdx, %r11
	xorq	%r8, %r14
	rorxq	$19, %r14, %rsi
	xorq	%rbp, %r10
	rorxq	$44, %r11, %r11
	rorxq	$3, %r10, %r10
	andnq	%rax, %r10, %r14
	xorq	%rsi, %r14
	movq	%r14, 112(%rsp)                 # 8-byte Spill
	andnq	%rsi, %rcx, %rbx
	andnq	%r10, %rsi, %rsi
	xorq	%rcx, %rsi
	movq	%rsi, 64(%rsp)                  # 8-byte Spill
	andnq	%rcx, %r11, %rcx
	xorq	%rax, %rcx
	movq	%rcx, 168(%rsp)                 # 8-byte Spill
	xorq	%r11, %rbx
	movq	%rbx, 24(%rsp)                  # 8-byte Spill
	andnq	%r11, %rax, %rax
	xorq	%r10, %rax
	movq	%rax, 144(%rsp)                 # 8-byte Spill
	movq	80(%rsp), %rcx                  # 8-byte Reload
	xorq	%r8, %rcx
	movq	72(%rsp), %rax                  # 8-byte Reload
	xorq	%rbp, %rax
	rorxq	$58, %rax, %rax
	movq	56(%rsp), %rsi                  # 8-byte Reload
	xorq	%rdi, %rsi
	rorxq	$63, %rcx, %rcx
	rorxq	$39, %rsi, %rsi
	movq	16(%rsp), %r10                  # 8-byte Reload
	xorq	%rdx, %r10
	xorq	%r9, %r15
	rorxq	$56, %r10, %r10
	rorxq	$46, %r15, %r11
	andnq	%rcx, %r11, %rbx
	xorq	%r10, %rbx
	movq	%rbx, 56(%rsp)                  # 8-byte Spill
	andnq	%r10, %rsi, %rbx
	andnq	%r11, %r10, %r12
	xorq	%rsi, %r12
	andnq	%rsi, %rax, %rsi
	xorq	%rcx, %rsi
	movq	%rsi, 72(%rsp)                  # 8-byte Spill
	xorq	%rax, %rbx
	movq	%rbx, 80(%rsp)                  # 8-byte Spill
	andnq	%rax, %rcx, %rax
	xorq	%r11, %rax
	movq	%rax, 16(%rsp)                  # 8-byte Spill
	movq	128(%rsp), %r10                 # 8-byte Reload
	xorq	%rbp, %r10
	xorq	96(%rsp), %rbp                  # 8-byte Folded Reload
	movq	200(%rsp), %r11                 # 8-byte Reload
	xorq	%rdi, %r11
	xorq	104(%rsp), %rdi                 # 8-byte Folded Reload
	movq	120(%rsp), %rcx                 # 8-byte Reload
	xorq	%rdx, %rcx
	movq	88(%rsp), %rax                  # 8-byte Reload
	xorq	%r9, %rax
	rorxq	$28, %rax, %rax
	movq	40(%rsp), %rsi                  # 8-byte Reload
	xorq	%r8, %rsi
	rorxq	$37, %rcx, %rcx
	rorxq	$54, %rsi, %rsi
	rorxq	$49, %r10, %r10
	rorxq	$8, %r11, %r11
	andnq	%r11, %r10, %r13
	xorq	%rsi, %r13
	movq	%r13, 128(%rsp)                 # 8-byte Spill
	andnq	%rsi, %rax, %rbx
	andnq	%r10, %rsi, %r14
	xorq	%rcx, %rbx
	movq	%rbx, 120(%rsp)                 # 8-byte Spill
	xorq	%rax, %r14
	andnq	%rax, %rcx, %rax
	andnq	%rcx, %r11, %rbx
	xorq	%r10, %rbx
	xorq	48(%rsp), %rdx                  # 8-byte Folded Reload
	xorq	32(%rsp), %r9                   # 8-byte Folded Reload
	xorq	136(%rsp), %r8                  # 8-byte Folded Reload
	xorq	%r11, %rax
	movq	%rax, %r10
	movq	%rax, 8(%rsp)                   # 8-byte Spill
	rorxq	$2, %rbp, %rax
	rorxq	$9, %rdi, %rcx
	rorxq	$23, %r9, %rdi
	rorxq	$25, %rdx, %rdx
	rorxq	$62, %r8, %r8
	andnq	%rax, %r8, %rsi
	xorq	%rdi, %rsi
	movq	%rsi, %r9
	movq	%rsi, 136(%rsp)                 # 8-byte Spill
	andnq	%rdi, %rdx, %rsi
	andnq	%r8, %rdi, %r11
	xorq	%rdx, %r11
	andnq	%rdx, %rcx, %r15
	xorq	%rax, %r15
	xorq	%rcx, %rsi
	movq	%rsi, %rdi
	movq	%rsi, 104(%rsp)                 # 8-byte Spill
	andnq	%rcx, %rax, %rsi
	xorq	%r8, %rsi
	movq	24(%rsp), %rax                  # 8-byte Reload
	xorq	152(%rsp), %rax                 # 8-byte Folded Reload
	xorq	%r14, %rax
	movq	80(%rsp), %rdx                  # 8-byte Reload
	xorq	%rdi, %rdx
	xorq	%rax, %rdx
	movq	64(%rsp), %rax                  # 8-byte Reload
	xorq	%r13, %rax
	xorq	%r11, %rax
	movq	184(%rsp), %r8                  # 8-byte Reload
	xorq	%r12, %r8
	xorq	%rax, %r8
	movq	56(%rsp), %rdi                  # 8-byte Reload
	xorq	112(%rsp), %rdi                 # 8-byte Folded Reload
	xorq	%r9, %rdi
	movq	160(%rsp), %rcx                 # 8-byte Reload
	xorq	%rbx, %rcx
	xorq	%rdi, %rcx
	leaq	RC(%rip), %rax
	movq	192(%rsp), %rbp                 # 8-byte Reload
	movq	208(%rsp), %rdi                 # 8-byte Reload
	xorq	72(%rax,%rdi,8), %rbp
	xorq	(%rsp), %rbp                    # 8-byte Folded Reload
	movq	176(%rsp), %rdi                 # 8-byte Reload
	xorq	%rsi, %rdi
	xorq	16(%rsp), %rdi                  # 8-byte Folded Reload
	movq	144(%rsp), %r9                  # 8-byte Reload
	xorq	%r10, %r9
	xorq	%rdi, %r9
	movq	120(%rsp), %rax                 # 8-byte Reload
	xorq	72(%rsp), %rax                  # 8-byte Folded Reload
	xorq	168(%rsp), %rax                 # 8-byte Folded Reload
	xorq	%r15, %rax
	rorxq	$63, %rcx, %r13
	xorq	%rdx, %r13
	rorxq	$63, %rdx, %r10
	xorq	%r9, %r10
	rorxq	$63, %r9, %rdi
	xorq	%rbp, %rax
	xorq	%r8, %rdi
	rorxq	$63, %r8, %r8
	xorq	%rax, %r8
	rorxq	$63, %rax, %r9
	xorq	%rcx, %r9
	xorq	%r10, %rbp
	movq	%rbp, 192(%rsp)                 # 8-byte Spill
	xorq	%r13, %r12
	movq	24(%rsp), %rax                  # 8-byte Reload
	xorq	%r8, %rax
	rorxq	$21, %r12, %rdx
	xorq	%rdi, %rbx
	rorxq	$43, %rbx, %rcx
	rorxq	$20, %rax, %rbx
	xorq	%r9, %rsi
	rorxq	$50, %rsi, %rsi
	andnq	%rbp, %rsi, %r12
	xorq	%rcx, %r12
	movq	%r12, 96(%rsp)                  # 8-byte Spill
	andnq	%rcx, %rdx, %r12
	andnq	%rsi, %rcx, %rcx
	xorq	%rdx, %rcx
	movq	%rcx, 32(%rsp)                  # 8-byte Spill
	andnq	%rdx, %rbx, %rax
	movq	%rax, 24(%rsp)                  # 8-byte Spill
	xorq	%rbx, %r12
	movq	%r12, 40(%rsp)                  # 8-byte Spill
	andnq	%rbx, %rbp, %rax
	xorq	%rsi, %rax
	movq	%rax, 88(%rsp)                  # 8-byte Spill
	movq	160(%rsp), %rax                 # 8-byte Reload
	xorq	%rdi, %rax
	rorxq	$36, %rax, %rax
	movq	72(%rsp), %rcx                  # 8-byte Reload
	xorq	%r10, %rcx
	rorxq	$61, %rcx, %rcx
	movq	144(%rsp), %rbx                 # 8-byte Reload
	xorq	%r9, %rbx
	xorq	%r8, %r14
	rorxq	$19, %r14, %rsi
	xorq	%r13, %r11
	rorxq	$44, %rbx, %rbx
	rorxq	$3, %r11, %r11
	andnq	%rax, %r11, %r14
	xorq	%rsi, %r14
	movq	%r14, 160(%rsp)                 # 8-byte Spill
	andnq	%rsi, %rcx, %rdx
	andnq	%r11, %rsi, %rsi
	xorq	%rcx, %rsi
	movq	%rsi, 144(%rsp)                 # 8-byte Spill
	andnq	%rcx, %rbx, %rcx
	xorq	%rax, %rcx
	movq	%rcx, 72(%rsp)                  # 8-byte Spill
	xorq	%rbx, %rdx
	movq	%rdx, (%rsp)                    # 8-byte Spill
	andnq	%rbx, %rax, %rax
	xorq	%r11, %rax
	movq	%rax, 48(%rsp)                  # 8-byte Spill
	movq	152(%rsp), %rcx                 # 8-byte Reload
	xorq	%r8, %rcx
	movq	64(%rsp), %rax                  # 8-byte Reload
	xorq	%r13, %rax
	rorxq	$58, %rax, %rax
	movq	56(%rsp), %rsi                  # 8-byte Reload
	xorq	%rdi, %rsi
	rorxq	$63, %rcx, %rcx
	rorxq	$39, %rsi, %rsi
	movq	8(%rsp), %rdx                   # 8-byte Reload
	xorq	%r9, %rdx
	xorq	%r10, %r15
	rorxq	$56, %rdx, %r11
	rorxq	$46, %r15, %rbx
	andnq	%rcx, %rbx, %r14
	xorq	%r11, %r14
	movq	%r14, 56(%rsp)                  # 8-byte Spill
	andnq	%r11, %rsi, %rbp
	andnq	%rbx, %r11, %r14
	xorq	%rsi, %r14
	andnq	%rsi, %rax, %rdx
	xorq	%rcx, %rdx
	movq	%rdx, 8(%rsp)                   # 8-byte Spill
	xorq	%rax, %rbp
	movq	%rbp, 200(%rsp)                 # 8-byte Spill
	andnq	%rax, %rcx, %rax
	xorq	%rbx, %rax
	movq	%rax, 152(%rsp)                 # 8-byte Spill
	movq	128(%rsp), %r11                 # 8-byte Reload
	xorq	%r13, %r11
	xorq	184(%rsp), %r13                 # 8-byte Folded Reload
	movq	%r13, %rdx
	movq	136(%rsp), %r15                 # 8-byte Reload
	xorq	%rdi, %r15
	xorq	112(%rsp), %rdi                 # 8-byte Folded Reload
	movq	176(%rsp), %rcx                 # 8-byte Reload
	xorq	%r9, %rcx
	movq	168(%rsp), %rax                 # 8-byte Reload
	xorq	%r10, %rax
	rorxq	$28, %rax, %rax
	movq	80(%rsp), %rsi                  # 8-byte Reload
	xorq	%r8, %rsi
	rorxq	$37, %rcx, %rcx
	rorxq	$54, %rsi, %rsi
	rorxq	$49, %r11, %rbx
	rorxq	$8, %r15, %r13
	andnq	%r13, %rbx, %r15
	xorq	%rsi, %r15
	movq	%r15, 128(%rsp)                 # 8-byte Spill
	andnq	%rsi, %rax, %r12
	andnq	%rbx, %rsi, %r11
	xorq	%rcx, %r12
	movq	%r12, 64(%rsp)                  # 8-byte Spill
	xorq	%rax, %r11
	andnq	%rax, %rcx, %rax
	andnq	%rcx, %r13, %rcx
	xorq	%rbx, %rcx
	xorq	16(%rsp), %r9                   # 8-byte Folded Reload
	xorq	120(%rsp), %r10                 # 8-byte Folded Reload
	xorq	104(%rsp), %r8                  # 8-byte Folded Reload
	xorq	%r13, %rax
	movq	%rax, 112(%rsp)                 # 8-byte Spill
	rorxq	$2, %rdx, %rax
	rorxq	$9, %rdi, %rsi
	rorxq	$23, %r10, %rdx
	rorxq	$25, %r9, %rdi
	rorxq	$62, %r8, %r10
	andnq	%rax, %r10, %r8
	xorq	%rdx, %r8
	movq	%r8, 16(%rsp)                   # 8-byte Spill
	andnq	%rdx, %rdi, %rbx
	andnq	%r10, %rdx, %r9
	xorq	%rdi, %r9
	andnq	%rdi, %rsi, %r12
	xorq	%rax, %r12
	xorq	%rsi, %rbx
	movq	%rbx, 136(%rsp)                 # 8-byte Spill
	andnq	%rsi, %rax, %rax
	xorq	%r10, %rax
	movq	40(%rsp), %rsi                  # 8-byte Reload
	xorq	(%rsp), %rsi                    # 8-byte Folded Reload
	xorq	%rbp, %rsi
	movq	%r11, %rdx
	xorq	%rbx, %rdx
	xorq	%rsi, %rdx
	leaq	RC(%rip), %rsi
	movq	24(%rsp), %rdi                  # 8-byte Reload
	movq	208(%rsp), %r10                 # 8-byte Reload
	xorq	80(%rsi,%r10,8), %rdi
	xorq	192(%rsp), %rdi                 # 8-byte Folded Reload
	movq	%rdi, 24(%rsp)                  # 8-byte Spill
	movq	32(%rsp), %rsi                  # 8-byte Reload
	xorq	144(%rsp), %rsi                 # 8-byte Folded Reload
	movq	%r14, %r13
	xorq	%r15, %r13
	xorq	%rsi, %r13
	movq	160(%rsp), %rsi                 # 8-byte Reload
	xorq	56(%rsp), %rsi                  # 8-byte Folded Reload
	xorq	96(%rsp), %rsi                  # 8-byte Folded Reload
	movq	%rcx, %r10
	xorq	%r8, %r10
	xorq	%rsi, %r10
	movq	88(%rsp), %rsi                  # 8-byte Reload
	xorq	152(%rsp), %rsi                 # 8-byte Folded Reload
	xorq	48(%rsp), %rsi                  # 8-byte Folded Reload
	movq	112(%rsp), %r8                  # 8-byte Reload
	movq	%r8, %r15
	xorq	%rax, %r15
	xorq	%rsi, %r15
	movq	8(%rsp), %rbp                   # 8-byte Reload
	xorq	64(%rsp), %rbp                  # 8-byte Folded Reload
	xorq	72(%rsp), %rbp                  # 8-byte Folded Reload
	xorq	%r12, %rbp
	xorq	%r9, %r13
	rorxq	$63, %r10, %rbx
	xorq	%rdx, %rbx
	rorxq	$63, %rdx, %rdi
	xorq	%r15, %rdi
	rorxq	$63, %r15, %rsi
	movq	24(%rsp), %r15                  # 8-byte Reload
	xorq	%r15, %rbp
	xorq	%r13, %rsi
	rorxq	$63, %r13, %r13
	xorq	%rbp, %r13
	rorxq	$63, %rbp, %rdx
	xorq	%r10, %rdx
	xorq	%rdi, %r15
	movq	%r15, %rbp
	movq	%r15, 24(%rsp)                  # 8-byte Spill
	xorq	%rbx, %r14
	movq	(%rsp), %r15                    # 8-byte Reload
	xorq	%r13, %r15
	rorxq	$21, %r14, %r10
	xorq	%rsi, %rcx
	rorxq	$43, %rcx, %rcx
	rorxq	$20, %r15, %r14
	xorq	%rdx, %rax
	rorxq	$50, %rax, %rax
	andnq	%rbp, %rax, %r15
	xorq	%rcx, %r15
	movq	%r15, 80(%rsp)                  # 8-byte Spill
	andnq	%rcx, %r10, %r15
	andnq	%rax, %rcx, %rcx
	xorq	%r10, %rcx
	movq	%rcx, 176(%rsp)                 # 8-byte Spill
	andnq	%r10, %r14, %rcx
	movq	%rcx, (%rsp)                    # 8-byte Spill
	xorq	%r14, %r15
	movq	%r15, 104(%rsp)                 # 8-byte Spill
	andnq	%r14, %rbp, %rcx
	xorq	%rax, %rcx
	movq	%rcx, 184(%rsp)                 # 8-byte Spill
	movq	96(%rsp), %rax                  # 8-byte Reload
	xorq	%rsi, %rax
	rorxq	$36, %rax, %rax
	movq	8(%rsp), %rcx                   # 8-byte Reload
	xorq	%rdi, %rcx
	rorxq	$61, %rcx, %rcx
	movq	48(%rsp), %r14                  # 8-byte Reload
	xorq	%rdx, %r14
	xorq	%r13, %r11
	rorxq	$19, %r11, %r10
	xorq	%rbx, %r9
	rorxq	$44, %r14, %r11
	rorxq	$3, %r9, %r14
	andnq	%rax, %r14, %r9
	xorq	%r10, %r9
	movq	%r9, 96(%rsp)                   # 8-byte Spill
	andnq	%r10, %rcx, %r9
	andnq	%r14, %r10, %r10
	xorq	%rcx, %r10
	movq	%r10, 48(%rsp)                  # 8-byte Spill
	andnq	%rcx, %r11, %rcx
	xorq	%rax, %rcx
	movq	%rcx, 120(%rsp)                 # 8-byte Spill
	xorq	%r11, %r9
	andnq	%r11, %rax, %rax
	xorq	%r14, %rax
	movq	%rax, 8(%rsp)                   # 8-byte Spill
	movq	40(%rsp), %rcx                  # 8-byte Reload
	xorq	%r13, %rcx
	movq	144(%rsp), %rax                 # 8-byte Reload
	xorq	%rbx, %rax
	rorxq	$58, %rax, %rax
	movq	56(%rsp), %r10                  # 8-byte Reload
	xorq	%rsi, %r10
	rorxq	$63, %rcx, %rcx
	rorxq	$39, %r10, %r10
	xorq	%rdx, %r8
	xorq	%rdi, %r12
	rorxq	$56, %r8, %r11
	rorxq	$46, %r12, %r8
	andnq	%rcx, %r8, %r14
	xorq	%r11, %r14
	movq	%r14, 40(%rsp)                  # 8-byte Spill
	andnq	%r11, %r10, %r14
	andnq	%r8, %r11, %r11
	xorq	%r10, %r11
	andnq	%r10, %rax, %r12
	xorq	%rcx, %r12
	xorq	%rax, %r14
	movq	%r14, 168(%rsp)                 # 8-byte Spill
	andnq	%rax, %rcx, %rax
	xorq	%r8, %rax
	movq	%rax, 112(%rsp)                 # 8-byte Spill
	movq	88(%rsp), %r10                  # 8-byte Reload
	xorq	%rdx, %r10
	movq	72(%rsp), %rax                  # 8-byte Reload
	xorq	%rdi, %rax
	rorxq	$28, %rax, %rax
	movq	200(%rsp), %rcx                 # 8-byte Reload
	xorq	%r13, %rcx
	rorxq	$54, %rcx, %rcx
	movq	128(%rsp), %r8                  # 8-byte Reload
	xorq	%rbx, %r8
	rorxq	$49, %r8, %r8
	movq	16(%rsp), %r14                  # 8-byte Reload
	xorq	%rsi, %r14
	rorxq	$37, %r10, %r10
	rorxq	$8, %r14, %r15
	andnq	%r10, %r15, %r14
	xorq	%r8, %r14
	andnq	%r8, %rcx, %rbp
	andnq	%r15, %r8, %r8
	xorq	%rcx, %r8
	movq	%r8, 16(%rsp)                   # 8-byte Spill
	andnq	%rcx, %rax, %rcx
	xorq	%r10, %rcx
	movq	%rcx, 88(%rsp)                  # 8-byte Spill
	xorq	%rax, %rbp
	andnq	%rax, %r10, %rax
	xorq	32(%rsp), %rbx                  # 8-byte Folded Reload
	xorq	%r15, %rax
	movq	%rax, 32(%rsp)                  # 8-byte Spill
	xorq	160(%rsp), %rsi                 # 8-byte Folded Reload
	movq	208(%rsp), %r10                 # 8-byte Reload
	leaq	RC(%rip), %rax
	movq	(%rsp), %rcx                    # 8-byte Reload
	xorq	88(%rax,%r10,8), %rcx
	xorq	24(%rsp), %rcx                  # 8-byte Folded Reload
	movq	%rcx, (%rsp)                    # 8-byte Spill
	xorq	152(%rsp), %rdx                 # 8-byte Folded Reload
	xorq	64(%rsp), %rdi                  # 8-byte Folded Reload
	xorq	136(%rsp), %r13                 # 8-byte Folded Reload
	rorxq	$2, %rbx, %rax
	rorxq	$9, %rsi, %rcx
	rorxq	$23, %rdi, %rsi
	rorxq	$62, %r13, %rdi
	rorxq	$25, %rdx, %rdx
	andnq	%rax, %rdi, %r13
	xorq	%rsi, %r13
	andnq	%rdi, %rsi, %r15
	andnq	%rsi, %rdx, %r8
	xorq	%rdx, %r15
	andnq	%rdx, %rcx, %rsi
	xorq	%rax, %rsi
	xorq	%rcx, %r8
	andnq	%rcx, %rax, %rax
	xorq	%rdi, %rax
	movq	%r10, %rcx
	addq	$6, %rcx
	movq	%rcx, 208(%rsp)                 # 8-byte Spill
	cmpq	$18, %rcx
	jb	.LBB0_1
# %bb.2:
	movq	216(%rsp), %rcx                 # 8-byte Reload
	movq	(%rsp), %rdx                    # 8-byte Reload
	movq	%rdx, (%rcx)
	movq	120(%rsp), %rdx                 # 8-byte Reload
	movq	%rdx, 40(%rcx)
	movq	%r12, 80(%rcx)
	movq	88(%rsp), %rdx                  # 8-byte Reload
	movq	%rdx, 120(%rcx)
	movq	%rsi, 160(%rcx)
	movq	104(%rsp), %rdx                 # 8-byte Reload
	movq	%rdx, 8(%rcx)
	movq	%r9, 48(%rcx)
	movq	168(%rsp), %rdx                 # 8-byte Reload
	movq	%rdx, 88(%rcx)
	movq	%rbp, 128(%rcx)
	movq	%r8, 168(%rcx)
	movq	176(%rsp), %rdx                 # 8-byte Reload
	movq	%rdx, 16(%rcx)
	movq	48(%rsp), %rdx                  # 8-byte Reload
	movq	%rdx, 56(%rcx)
	movq	%r11, 96(%rcx)
	movq	16(%rsp), %rdx                  # 8-byte Reload
	movq	%rdx, 136(%rcx)
	movq	%r15, 176(%rcx)
	movq	80(%rsp), %rdx                  # 8-byte Reload
	movq	%rdx, 24(%rcx)
	movq	96(%rsp), %rdx                  # 8-byte Reload
	movq	%rdx, 64(%rcx)
	movq	40(%rsp), %rdx                  # 8-byte Reload
	movq	%rdx, 104(%rcx)
	movq	%r14, 144(%rcx)
	movq	%r13, 184(%rcx)
	movq	184(%rsp), %rdx                 # 8-byte Reload
	movq	%rdx, 32(%rcx)
	movq	8(%rsp), %rdx                   # 8-byte Reload
	movq	%rdx, 72(%rcx)
	movq	112(%rsp), %rdx                 # 8-byte Reload
	movq	%rdx, 112(%rcx)
	movq	32(%rsp), %rdx                  # 8-byte Reload
	movq	%rdx, 152(%rcx)
	movq	%rax, 192(%rcx)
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
