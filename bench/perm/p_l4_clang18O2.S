	.text
	.file	"loop4.c"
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
	subq	$240, %rsp
	movq	(%rdi), %rax
	movq	%rax, (%rsp)                    # 8-byte Spill
	movq	8(%rdi), %rax
	movq	%rax, 72(%rsp)                  # 8-byte Spill
	movq	40(%rdi), %rax
	movq	%rax, 136(%rsp)                 # 8-byte Spill
	movq	80(%rdi), %r12
	movq	120(%rdi), %rax
	movq	%rax, 80(%rsp)                  # 8-byte Spill
	movq	160(%rdi), %rsi
	movq	48(%rdi), %r9
	movq	88(%rdi), %rax
	movq	%rax, 64(%rsp)                  # 8-byte Spill
	movq	128(%rdi), %rbp
	movq	168(%rdi), %r10
	movq	16(%rdi), %rax
	movq	%rax, 152(%rsp)                 # 8-byte Spill
	movq	56(%rdi), %rax
	movq	%rax, 16(%rsp)                  # 8-byte Spill
	movq	96(%rdi), %r11
	movq	136(%rdi), %rax
	movq	%rax, 56(%rsp)                  # 8-byte Spill
	movq	176(%rdi), %r15
	movq	24(%rdi), %rax
	movq	%rax, 48(%rsp)                  # 8-byte Spill
	movq	64(%rdi), %rax
	movq	%rax, 144(%rsp)                 # 8-byte Spill
	movq	104(%rdi), %rax
	movq	%rax, 8(%rsp)                   # 8-byte Spill
	movq	144(%rdi), %r14
	movq	184(%rdi), %rax
	movq	%rax, 40(%rsp)                  # 8-byte Spill
	movq	32(%rdi), %rax
	movq	%rax, 160(%rsp)                 # 8-byte Spill
	movq	72(%rdi), %rax
	movq	%rax, 32(%rsp)                  # 8-byte Spill
	movq	112(%rdi), %rax
	movq	%rax, 24(%rsp)                  # 8-byte Spill
	movq	152(%rdi), %rbx
	movq	%rdi, 224(%rsp)                 # 8-byte Spill
	movq	192(%rdi), %rax
	movq	$-4, 200(%rsp)                  # 8-byte Folded Spill
	.p2align	4, 0x90
.LBB0_1:                                # =>This Inner Loop Header: Depth=1
	movq	%r10, 120(%rsp)                 # 8-byte Spill
	movq	136(%rsp), %rcx                 # 8-byte Reload
	xorq	(%rsp), %rcx                    # 8-byte Folded Reload
	movq	%r12, %r10
	xorq	80(%rsp), %r10                  # 8-byte Folded Reload
	xorq	%rcx, %r10
	movq	%r9, %rcx
	xorq	72(%rsp), %rcx                  # 8-byte Folded Reload
	movq	64(%rsp), %rdx                  # 8-byte Reload
	xorq	%rbp, %rdx
	xorq	%rcx, %rdx
	movq	16(%rsp), %rcx                  # 8-byte Reload
	xorq	152(%rsp), %rcx                 # 8-byte Folded Reload
	movq	%r11, %r8
	xorq	56(%rsp), %r8                   # 8-byte Folded Reload
	xorq	%rcx, %r8
	movq	144(%rsp), %r13                 # 8-byte Reload
	xorq	48(%rsp), %r13                  # 8-byte Folded Reload
	movq	8(%rsp), %rcx                   # 8-byte Reload
	xorq	%r14, %rcx
	xorq	%r13, %rcx
	movq	32(%rsp), %r13                  # 8-byte Reload
	xorq	160(%rsp), %r13                 # 8-byte Folded Reload
	movq	%rbx, 88(%rsp)                  # 8-byte Spill
	movq	24(%rsp), %rdi                  # 8-byte Reload
	xorq	%rbx, %rdi
	xorq	%r13, %rdi
	xorq	%rsi, %r10
	xorq	120(%rsp), %rdx                 # 8-byte Folded Reload
	xorq	%r15, %r8
	xorq	40(%rsp), %rcx                  # 8-byte Folded Reload
	xorq	%rax, %rdi
	rorxq	$63, %rcx, %rbx
	xorq	%rdx, %rbx
	movq	%rbx, 208(%rsp)                 # 8-byte Spill
	rorxq	$63, %rdx, %rdx
	xorq	%rdi, %rdx
	rorxq	$63, %rdi, %r13
	xorq	%r8, %r13
	rorxq	$63, %r8, %rdi
	xorq	%r10, %rdi
	movq	%rdi, 232(%rsp)                 # 8-byte Spill
	rorxq	$63, %r10, %r8
	xorq	%rcx, %r8
	movq	(%rsp), %r10                    # 8-byte Reload
	xorq	%rdx, %r10
	xorq	%rdi, %r9
	rorxq	$20, %r9, %rcx
	xorq	%rbx, %r11
	rorxq	$21, %r11, %rdi
	xorq	%r13, %r14
	rorxq	$43, %r14, %r9
	xorq	%r8, %rax
	rorxq	$50, %rax, %rax
	andnq	%r10, %rax, %r11
	movq	%r10, %r14
	movq	%r10, (%rsp)                    # 8-byte Spill
	xorq	%r9, %r11
	movq	%r11, 96(%rsp)                  # 8-byte Spill
	andnq	%r9, %rdi, %r10
	andnq	%rax, %r9, %r9
	xorq	%rdi, %r9
	movq	%r9, 112(%rsp)                  # 8-byte Spill
	andnq	%rdi, %rcx, %rdi
	movq	%rdi, 168(%rsp)                 # 8-byte Spill
	xorq	%rcx, %r10
	movq	%r10, 104(%rsp)                 # 8-byte Spill
	andnq	%rcx, %r14, %rcx
	xorq	%rax, %rcx
	movq	%rcx, 192(%rsp)                 # 8-byte Spill
	movq	48(%rsp), %rax                  # 8-byte Reload
	xorq	%r13, %rax
	movq	%r13, %rbx
	rorxq	$36, %rax, %rax
	movq	32(%rsp), %rcx                  # 8-byte Reload
	xorq	%r8, %rcx
	movq	%rdx, %r11
	xorq	%rdx, %r12
	rorxq	$44, %rcx, %rcx
	rorxq	$61, %r12, %rdi
	movq	232(%rsp), %r13                 # 8-byte Reload
	xorq	%r13, %rbp
	movq	208(%rsp), %r12                 # 8-byte Reload
	xorq	%r12, %r15
	rorxq	$19, %rbp, %r9
	rorxq	$3, %r15, %r10
	andnq	%rax, %r10, %r14
	xorq	%r9, %r14
	movq	%r14, 32(%rsp)                  # 8-byte Spill
	andnq	%r9, %rdi, %r14
	andnq	%r10, %r9, %rdx
	xorq	%rdi, %rdx
	movq	%rdx, 176(%rsp)                 # 8-byte Spill
	andnq	%rdi, %rcx, %rdi
	xorq	%rax, %rdi
	movq	%rdi, 48(%rsp)                  # 8-byte Spill
	xorq	%rcx, %r14
	movq	%r14, %rbp
	movq	%r14, 184(%rsp)                 # 8-byte Spill
	andnq	%rcx, %rax, %rax
	xorq	%r10, %rax
	movq	%rax, 128(%rsp)                 # 8-byte Spill
	movq	72(%rsp), %rax                  # 8-byte Reload
	xorq	%r13, %rax
	rorxq	$63, %rax, %rax
	movq	16(%rsp), %rcx                  # 8-byte Reload
	xorq	%r12, %rcx
	movq	%r12, %r14
	movq	8(%rsp), %rdx                   # 8-byte Reload
	xorq	%rbx, %rdx
	rorxq	$58, %rcx, %rcx
	rorxq	$39, %rdx, %rdi
	movq	88(%rsp), %rdx                  # 8-byte Reload
	xorq	%r8, %rdx
	xorq	%r11, %rsi
	movq	%r11, %r12
	rorxq	$56, %rdx, %r9
	rorxq	$46, %rsi, %rsi
	andnq	%rax, %rsi, %r10
	xorq	%r9, %r10
	movq	%r10, 8(%rsp)                   # 8-byte Spill
	andnq	%r9, %rdi, %r10
	andnq	%rsi, %r9, %r11
	xorq	%rdi, %r11
	movq	%r11, 88(%rsp)                  # 8-byte Spill
	andnq	%rdi, %rcx, %rdi
	xorq	%rax, %rdi
	movq	%rdi, 16(%rsp)                  # 8-byte Spill
	xorq	%rcx, %r10
	movq	%r10, 72(%rsp)                  # 8-byte Spill
	andnq	%rcx, %rax, %r15
	xorq	%rsi, %r15
	movq	%r15, 216(%rsp)                 # 8-byte Spill
	movq	56(%rsp), %rdi                  # 8-byte Reload
	movq	%r14, %rdx
	xorq	%r14, %rdi
	xorq	152(%rsp), %rdx                 # 8-byte Folded Reload
	movq	40(%rsp), %r9                   # 8-byte Reload
	movq	%rbx, %rax
	xorq	%rbx, %r9
	xorq	144(%rsp), %rax                 # 8-byte Folded Reload
	movq	%rax, %rbx
	movq	160(%rsp), %rax                 # 8-byte Reload
	xorq	%r8, %rax
	rorxq	$37, %rax, %rax
	movq	136(%rsp), %rcx                 # 8-byte Reload
	xorq	%r12, %rcx
	movq	64(%rsp), %rsi                  # 8-byte Reload
	xorq	%r13, %rsi
	rorxq	$28, %rcx, %rcx
	rorxq	$54, %rsi, %rsi
	rorxq	$49, %rdi, %rdi
	rorxq	$8, %r9, %r9
	andnq	%r9, %rdi, %r10
	xorq	%rsi, %r10
	movq	%r10, 40(%rsp)                  # 8-byte Spill
	andnq	%rsi, %rcx, %r10
	andnq	%rdi, %rsi, %r14
	xorq	%rax, %r10
	movq	%r10, 64(%rsp)                  # 8-byte Spill
	xorq	%rcx, %r14
	andnq	%rcx, %rax, %rcx
	andnq	%rax, %r9, %r10
	xorq	%rdi, %r10
	xorq	24(%rsp), %r8                   # 8-byte Folded Reload
	movq	%r12, %rsi
	xorq	80(%rsp), %rsi                  # 8-byte Folded Reload
	xorq	120(%rsp), %r13                 # 8-byte Folded Reload
	xorq	%r9, %rcx
	movq	%rcx, 24(%rsp)                  # 8-byte Spill
	rorxq	$2, %rdx, %rax
	rorxq	$9, %rbx, %rcx
	rorxq	$25, %r8, %rdx
	rorxq	$23, %rsi, %rdi
	rorxq	$62, %r13, %r8
	andnq	%rax, %r8, %r9
	xorq	%rdi, %r9
	movq	%r9, 120(%rsp)                  # 8-byte Spill
	andnq	%rdi, %rdx, %rsi
	andnq	%r8, %rdi, %rbx
	xorq	%rdx, %rbx
	andnq	%rdx, %rcx, %r12
	xorq	%rax, %r12
	xorq	%rcx, %rsi
	movq	%rsi, %rdx
	movq	%rsi, 80(%rsp)                  # 8-byte Spill
	andnq	%rcx, %rax, %rsi
	xorq	%r8, %rsi
	movq	%rbp, %rax
	xorq	%r14, %rax
	xorq	104(%rsp), %rdx                 # 8-byte Folded Reload
	xorq	%rax, %rdx
	xorq	176(%rsp), %r11                 # 8-byte Folded Reload
	movq	%rbx, %r13
	xorq	112(%rsp), %r13                 # 8-byte Folded Reload
	xorq	%r11, %r13
	leaq	RC(%rip), %rax
	movq	200(%rsp), %rcx                 # 8-byte Reload
	movq	168(%rsp), %rbp                 # 8-byte Reload
	xorq	32(%rax,%rcx,8), %rbp
	xorq	(%rsp), %rbp                    # 8-byte Folded Reload
	movq	96(%rsp), %rdi                  # 8-byte Reload
	xorq	%r9, %rdi
	movq	8(%rsp), %rcx                   # 8-byte Reload
	xorq	32(%rsp), %rcx                  # 8-byte Folded Reload
	xorq	%rdi, %rcx
	movq	%r15, %rdi
	xorq	192(%rsp), %rdi                 # 8-byte Folded Reload
	movq	24(%rsp), %r15                  # 8-byte Reload
	xorq	128(%rsp), %r15                 # 8-byte Folded Reload
	xorq	%rdi, %r15
	movq	48(%rsp), %rax                  # 8-byte Reload
	xorq	64(%rsp), %rax                  # 8-byte Folded Reload
	xorq	16(%rsp), %rax                  # 8-byte Folded Reload
	xorq	%r12, %rax
	xorq	72(%rsp), %rdx                  # 8-byte Folded Reload
	xorq	40(%rsp), %r13                  # 8-byte Folded Reload
	xorq	%r10, %rcx
	xorq	%rsi, %r15
	rorxq	$63, %rcx, %r8
	xorq	%rdx, %r8
	rorxq	$63, %rdx, %r11
	xorq	%r15, %r11
	rorxq	$63, %r15, %rdi
	xorq	%rbp, %rax
	xorq	%r13, %rdi
	rorxq	$63, %r13, %rdx
	xorq	%rax, %rdx
	rorxq	$63, %rax, %r13
	xorq	%rcx, %r13
	xorq	%r11, %rbp
	movq	%rbp, 168(%rsp)                 # 8-byte Spill
	movq	88(%rsp), %rax                  # 8-byte Reload
	xorq	%r8, %rax
	movq	184(%rsp), %r9                  # 8-byte Reload
	xorq	%rdx, %r9
	rorxq	$21, %rax, %rax
	xorq	%rdi, %r10
	rorxq	$43, %r10, %rcx
	rorxq	$20, %r9, %r10
	xorq	%r13, %rsi
	rorxq	$50, %rsi, %rsi
	andnq	%rbp, %rsi, %r15
	xorq	%rcx, %r15
	movq	%r15, 56(%rsp)                  # 8-byte Spill
	andnq	%rcx, %rax, %r15
	andnq	%rsi, %rcx, %rcx
	xorq	%rax, %rcx
	movq	%rcx, 160(%rsp)                 # 8-byte Spill
	andnq	%rax, %r10, %rax
	movq	%rax, (%rsp)                    # 8-byte Spill
	xorq	%r10, %r15
	movq	%r15, 88(%rsp)                  # 8-byte Spill
	andnq	%r10, %rbp, %rax
	xorq	%rsi, %rax
	movq	%rax, 152(%rsp)                 # 8-byte Spill
	movq	96(%rsp), %rax                  # 8-byte Reload
	xorq	%rdi, %rax
	rorxq	$36, %rax, %rax
	movq	16(%rsp), %rcx                  # 8-byte Reload
	xorq	%r11, %rcx
	rorxq	$61, %rcx, %rcx
	movq	128(%rsp), %r10                 # 8-byte Reload
	xorq	%r13, %r10
	xorq	%rdx, %r14
	rorxq	$19, %r14, %rsi
	xorq	%r8, %rbx
	rorxq	$44, %r10, %r10
	rorxq	$3, %rbx, %r9
	andnq	%rax, %r9, %rbx
	xorq	%rsi, %rbx
	movq	%rbx, 136(%rsp)                 # 8-byte Spill
	andnq	%rsi, %rcx, %rbx
	andnq	%r9, %rsi, %rsi
	xorq	%rcx, %rsi
	movq	%rsi, 16(%rsp)                  # 8-byte Spill
	andnq	%rcx, %r10, %rcx
	xorq	%rax, %rcx
	movq	%rcx, 144(%rsp)                 # 8-byte Spill
	xorq	%r10, %rbx
	movq	%rbx, 128(%rsp)                 # 8-byte Spill
	andnq	%r10, %rax, %rax
	xorq	%r9, %rax
	movq	%rax, 96(%rsp)                  # 8-byte Spill
	movq	104(%rsp), %rcx                 # 8-byte Reload
	xorq	%rdx, %rcx
	movq	176(%rsp), %rax                 # 8-byte Reload
	xorq	%r8, %rax
	rorxq	$58, %rax, %rax
	movq	8(%rsp), %rsi                   # 8-byte Reload
	xorq	%rdi, %rsi
	rorxq	$63, %rcx, %rcx
	rorxq	$39, %rsi, %rsi
	movq	24(%rsp), %r9                   # 8-byte Reload
	xorq	%r13, %r9
	xorq	%r11, %r12
	rorxq	$56, %r9, %r9
	rorxq	$46, %r12, %r10
	andnq	%rcx, %r10, %rbx
	xorq	%r9, %rbx
	movq	%rbx, 104(%rsp)                 # 8-byte Spill
	andnq	%r9, %rsi, %r12
	andnq	%r10, %r9, %r15
	xorq	%rsi, %r15
	andnq	%rsi, %rax, %rsi
	xorq	%rcx, %rsi
	movq	%rsi, 8(%rsp)                   # 8-byte Spill
	xorq	%rax, %r12
	movq	%r12, 184(%rsp)                 # 8-byte Spill
	andnq	%rax, %rcx, %rax
	xorq	%r10, %rax
	movq	%rax, 24(%rsp)                  # 8-byte Spill
	movq	40(%rsp), %r9                   # 8-byte Reload
	xorq	%r8, %r9
	xorq	112(%rsp), %r8                  # 8-byte Folded Reload
	movq	120(%rsp), %r10                 # 8-byte Reload
	xorq	%rdi, %r10
	xorq	32(%rsp), %rdi                  # 8-byte Folded Reload
	movq	192(%rsp), %rcx                 # 8-byte Reload
	xorq	%r13, %rcx
	movq	48(%rsp), %rax                  # 8-byte Reload
	xorq	%r11, %rax
	rorxq	$28, %rax, %rax
	movq	72(%rsp), %rsi                  # 8-byte Reload
	xorq	%rdx, %rsi
	rorxq	$37, %rcx, %rcx
	rorxq	$54, %rsi, %rsi
	rorxq	$49, %r9, %r9
	rorxq	$8, %r10, %r14
	andnq	%r14, %r9, %rbx
	xorq	%rsi, %rbx
	movq	%rbx, 208(%rsp)                 # 8-byte Spill
	andnq	%rsi, %rax, %rbp
	andnq	%r9, %rsi, %r10
	xorq	%rcx, %rbp
	movq	%rbp, 72(%rsp)                  # 8-byte Spill
	xorq	%rax, %r10
	andnq	%rax, %rcx, %rax
	andnq	%rcx, %r14, %rcx
	xorq	%r9, %rcx
	xorq	216(%rsp), %r13                 # 8-byte Folded Reload
	xorq	64(%rsp), %r11                  # 8-byte Folded Reload
	xorq	80(%rsp), %rdx                  # 8-byte Folded Reload
	xorq	%r14, %rax
	movq	%rax, 112(%rsp)                 # 8-byte Spill
	rorxq	$2, %r8, %rax
	rorxq	$9, %rdi, %rsi
	rorxq	$23, %r11, %rdi
	rorxq	$25, %r13, %r8
	rorxq	$62, %rdx, %rdx
	andnq	%rax, %rdx, %r9
	xorq	%rdi, %r9
	movq	%r9, %r11
	movq	%r9, 216(%rsp)                  # 8-byte Spill
	andnq	%rdi, %r8, %r9
	andnq	%rdx, %rdi, %r14
	xorq	%r8, %r14
	andnq	%r8, %rsi, %rdi
	xorq	%rax, %rdi
	xorq	%rsi, %r9
	movq	%r9, 176(%rsp)                  # 8-byte Spill
	andnq	%rsi, %rax, %r13
	xorq	%rdx, %r13
	movq	88(%rsp), %rdx                  # 8-byte Reload
	movq	128(%rsp), %rbp                 # 8-byte Reload
	xorq	%rbp, %rdx
	xorq	%r12, %rdx
	movq	%r10, %rax
	xorq	%r9, %rax
	xorq	%rdx, %rax
	movq	200(%rsp), %rdx                 # 8-byte Reload
	leaq	RC(%rip), %rsi
	movq	(%rsp), %r8                     # 8-byte Reload
	xorq	40(%rsi,%rdx,8), %r8
	xorq	168(%rsp), %r8                  # 8-byte Folded Reload
	movq	%r8, (%rsp)                     # 8-byte Spill
	movq	160(%rsp), %rdx                 # 8-byte Reload
	xorq	16(%rsp), %rdx                  # 8-byte Folded Reload
	movq	%r15, %rsi
	xorq	%rbx, %rsi
	xorq	%rdx, %rsi
	movq	136(%rsp), %rdx                 # 8-byte Reload
	xorq	104(%rsp), %rdx                 # 8-byte Folded Reload
	xorq	56(%rsp), %rdx                  # 8-byte Folded Reload
	movq	%rcx, %r9
	xorq	%r11, %r9
	xorq	%rdx, %r9
	movq	152(%rsp), %rdx                 # 8-byte Reload
	xorq	24(%rsp), %rdx                  # 8-byte Folded Reload
	xorq	96(%rsp), %rdx                  # 8-byte Folded Reload
	movq	112(%rsp), %r12                 # 8-byte Reload
	xorq	%r13, %r12
	xorq	%rdx, %r12
	movq	8(%rsp), %rbx                   # 8-byte Reload
	xorq	72(%rsp), %rbx                  # 8-byte Folded Reload
	xorq	144(%rsp), %rbx                 # 8-byte Folded Reload
	xorq	%rdi, %rbx
	xorq	%r14, %rsi
	rorxq	$63, %r9, %r8
	xorq	%rax, %r8
	rorxq	$63, %rax, %r11
	xorq	%r12, %r11
	rorxq	$63, %r12, %rdx
	movq	(%rsp), %r12                    # 8-byte Reload
	xorq	%r12, %rbx
	xorq	%rsi, %rdx
	rorxq	$63, %rsi, %rsi
	xorq	%rbx, %rsi
	rorxq	$63, %rbx, %rax
	xorq	%r9, %rax
	xorq	%r11, %r12
	xorq	%r8, %r15
	xorq	%rsi, %rbp
	rorxq	$21, %r15, %r9
	xorq	%rdx, %rcx
	rorxq	$43, %rcx, %rcx
	rorxq	$20, %rbp, %rbx
	xorq	%rax, %r13
	rorxq	$50, %r13, %r15
	movq	%r12, %r13
	movq	%r12, (%rsp)                    # 8-byte Spill
	andnq	%r12, %r15, %r12
	xorq	%rcx, %r12
	movq	%r12, 32(%rsp)                  # 8-byte Spill
	andnq	%rcx, %r9, %r12
	andnq	%r15, %rcx, %rcx
	xorq	%r9, %rcx
	movq	%rcx, 40(%rsp)                  # 8-byte Spill
	andnq	%r9, %rbx, %rcx
	movq	%rcx, 168(%rsp)                 # 8-byte Spill
	xorq	%rbx, %r12
	movq	%r12, 64(%rsp)                  # 8-byte Spill
	andnq	%rbx, %r13, %rcx
	xorq	%r15, %rcx
	movq	%rcx, 80(%rsp)                  # 8-byte Spill
	movq	56(%rsp), %rcx                  # 8-byte Reload
	xorq	%rdx, %rcx
	rorxq	$36, %rcx, %rcx
	movq	8(%rsp), %r9                    # 8-byte Reload
	xorq	%r11, %r9
	rorxq	$61, %r9, %r9
	movq	96(%rsp), %rbx                  # 8-byte Reload
	xorq	%rax, %rbx
	xorq	%rsi, %r10
	rorxq	$19, %r10, %r10
	xorq	%r8, %r14
	rorxq	$44, %rbx, %rbx
	rorxq	$3, %r14, %r14
	andnq	%rcx, %r14, %r15
	xorq	%r10, %r15
	movq	%r15, 192(%rsp)                 # 8-byte Spill
	andnq	%r10, %r9, %r15
	andnq	%r14, %r10, %r10
	xorq	%r9, %r10
	movq	%r10, 8(%rsp)                   # 8-byte Spill
	andnq	%r9, %rbx, %r9
	xorq	%rcx, %r9
	movq	%r9, 56(%rsp)                   # 8-byte Spill
	xorq	%rbx, %r15
	movq	%r15, 48(%rsp)                  # 8-byte Spill
	andnq	%rbx, %rcx, %rcx
	xorq	%r14, %rcx
	movq	%rcx, 120(%rsp)                 # 8-byte Spill
	movq	88(%rsp), %r9                   # 8-byte Reload
	xorq	%rsi, %r9
	movq	16(%rsp), %rcx                  # 8-byte Reload
	xorq	%r8, %rcx
	rorxq	$58, %rcx, %rcx
	movq	104(%rsp), %r10                 # 8-byte Reload
	xorq	%rdx, %r10
	rorxq	$63, %r9, %r9
	rorxq	$39, %r10, %r10
	movq	112(%rsp), %rbx                 # 8-byte Reload
	xorq	%rax, %rbx
	xorq	%r11, %rdi
	rorxq	$56, %rbx, %rbx
	rorxq	$46, %rdi, %rdi
	andnq	%r9, %rdi, %r14
	xorq	%rbx, %r14
	movq	%r14, 128(%rsp)                 # 8-byte Spill
	andnq	%rbx, %r10, %r14
	andnq	%rdi, %rbx, %r12
	xorq	%r10, %r12
	andnq	%r10, %rcx, %r10
	xorq	%r9, %r10
	movq	%r10, 16(%rsp)                  # 8-byte Spill
	xorq	%rcx, %r14
	movq	%r14, 104(%rsp)                 # 8-byte Spill
	andnq	%rcx, %r9, %rcx
	xorq	%rdi, %rcx
	movq	%rcx, 112(%rsp)                 # 8-byte Spill
	movq	208(%rsp), %r10                 # 8-byte Reload
	xorq	%r8, %r10
	xorq	160(%rsp), %r8                  # 8-byte Folded Reload
	movq	216(%rsp), %rbx                 # 8-byte Reload
	xorq	%rdx, %rbx
	xorq	136(%rsp), %rdx                 # 8-byte Folded Reload
	movq	152(%rsp), %rdi                 # 8-byte Reload
	xorq	%rax, %rdi
	movq	144(%rsp), %rcx                 # 8-byte Reload
	xorq	%r11, %rcx
	rorxq	$28, %rcx, %rcx
	movq	184(%rsp), %r9                  # 8-byte Reload
	xorq	%rsi, %r9
	rorxq	$37, %rdi, %rdi
	rorxq	$54, %r9, %r9
	rorxq	$49, %r10, %r10
	rorxq	$8, %rbx, %r15
	andnq	%r15, %r10, %r13
	xorq	%r9, %r13
	movq	%r13, 184(%rsp)                 # 8-byte Spill
	andnq	%r9, %rcx, %r14
	andnq	%r10, %r9, %rbx
	xorq	%rdi, %r14
	movq	%r14, 96(%rsp)                  # 8-byte Spill
	xorq	%rcx, %rbx
	andnq	%rcx, %rdi, %rcx
	andnq	%rdi, %r15, %r9
	xorq	%r10, %r9
	xorq	24(%rsp), %rax                  # 8-byte Folded Reload
	xorq	72(%rsp), %r11                  # 8-byte Folded Reload
	xorq	176(%rsp), %rsi                 # 8-byte Folded Reload
	xorq	%r15, %rcx
	movq	%rcx, 24(%rsp)                  # 8-byte Spill
	rorxq	$2, %r8, %rcx
	rorxq	$9, %rdx, %rdx
	rorxq	$23, %r11, %r8
	rorxq	$25, %rax, %rax
	rorxq	$62, %rsi, %rsi
	andnq	%rcx, %rsi, %rdi
	xorq	%r8, %rdi
	movq	%rdi, %r11
	movq	%rdi, 176(%rsp)                 # 8-byte Spill
	andnq	%r8, %rax, %rdi
	andnq	%rsi, %r8, %r14
	xorq	%rax, %r14
	andnq	%rax, %rdx, %rbp
	xorq	%rcx, %rbp
	xorq	%rdx, %rdi
	movq	%rdi, %r8
	movq	%rdi, 88(%rsp)                  # 8-byte Spill
	andnq	%rdx, %rcx, %rdi
	xorq	%rsi, %rdi
	movq	64(%rsp), %rax                  # 8-byte Reload
	xorq	48(%rsp), %rax                  # 8-byte Folded Reload
	xorq	%rbx, %rax
	movq	104(%rsp), %r10                 # 8-byte Reload
	xorq	%r8, %r10
	xorq	%rax, %r10
	xorq	8(%rsp), %r13                   # 8-byte Folded Reload
	xorq	%r14, %r13
	movq	40(%rsp), %rsi                  # 8-byte Reload
	xorq	%r12, %rsi
	xorq	%r13, %rsi
	movq	128(%rsp), %r8                  # 8-byte Reload
	xorq	192(%rsp), %r8                  # 8-byte Folded Reload
	xorq	%r11, %r8
	movq	32(%rsp), %rcx                  # 8-byte Reload
	xorq	%r9, %rcx
	xorq	%r8, %rcx
	movq	200(%rsp), %rax                 # 8-byte Reload
	leaq	RC(%rip), %rdx
	movq	168(%rsp), %r11                 # 8-byte Reload
	xorq	48(%rdx,%rax,8), %r11
	xorq	(%rsp), %r11                    # 8-byte Folded Reload
	movq	112(%rsp), %r8                  # 8-byte Reload
	xorq	80(%rsp), %r8                   # 8-byte Folded Reload
	xorq	%rdi, %r8
	movq	120(%rsp), %rdx                 # 8-byte Reload
	xorq	24(%rsp), %rdx                  # 8-byte Folded Reload
	xorq	%r8, %rdx
	movq	96(%rsp), %rax                  # 8-byte Reload
	xorq	16(%rsp), %rax                  # 8-byte Folded Reload
	xorq	56(%rsp), %rax                  # 8-byte Folded Reload
	xorq	%rbp, %rax
	rorxq	$63, %rcx, %r15
	xorq	%r10, %r15
	rorxq	$63, %r10, %r10
	xorq	%rdx, %r10
	rorxq	$63, %rdx, %r8
	xorq	%r11, %rax
	xorq	%rsi, %r8
	rorxq	$63, %rsi, %rsi
	xorq	%rax, %rsi
	rorxq	$63, %rax, %rdx
	xorq	%rcx, %rdx
	xorq	%r10, %r11
	xorq	%r15, %r12
	movq	48(%rsp), %r13                  # 8-byte Reload
	xorq	%rsi, %r13
	rorxq	$21, %r12, %rax
	xorq	%r8, %r9
	rorxq	$43, %r9, %rcx
	rorxq	$20, %r13, %r9
	xorq	%rdx, %rdi
	rorxq	$50, %rdi, %rdi
	movq	%r11, 168(%rsp)                 # 8-byte Spill
	andnq	%r11, %rdi, %r12
	xorq	%rcx, %r12
	movq	%r12, 48(%rsp)                  # 8-byte Spill
	andnq	%rcx, %rax, %r12
	andnq	%rdi, %rcx, %rcx
	xorq	%rax, %rcx
	movq	%rcx, 152(%rsp)                 # 8-byte Spill
	andnq	%rax, %r9, %rax
	movq	%rax, (%rsp)                    # 8-byte Spill
	xorq	%r9, %r12
	movq	%r12, 72(%rsp)                  # 8-byte Spill
	andnq	%r9, %r11, %rax
	xorq	%rdi, %rax
	movq	%rax, 160(%rsp)                 # 8-byte Spill
	movq	32(%rsp), %rax                  # 8-byte Reload
	xorq	%r8, %rax
	rorxq	$36, %rax, %rax
	movq	16(%rsp), %rcx                  # 8-byte Reload
	xorq	%r10, %rcx
	rorxq	$61, %rcx, %rcx
	movq	120(%rsp), %r9                  # 8-byte Reload
	xorq	%rdx, %r9
	xorq	%rsi, %rbx
	rorxq	$19, %rbx, %rdi
	xorq	%r15, %r14
	rorxq	$44, %r9, %rbx
	rorxq	$3, %r14, %r11
	andnq	%rax, %r11, %r9
	xorq	%rdi, %r9
	movq	%r9, 144(%rsp)                  # 8-byte Spill
	andnq	%rdi, %rcx, %r9
	andnq	%r11, %rdi, %rdi
	xorq	%rcx, %rdi
	movq	%rdi, 16(%rsp)                  # 8-byte Spill
	andnq	%rcx, %rbx, %rcx
	xorq	%rax, %rcx
	movq	%rcx, 136(%rsp)                 # 8-byte Spill
	xorq	%rbx, %r9
	andnq	%rbx, %rax, %rax
	xorq	%r11, %rax
	movq	%rax, 32(%rsp)                  # 8-byte Spill
	movq	64(%rsp), %rcx                  # 8-byte Reload
	xorq	%rsi, %rcx
	movq	8(%rsp), %rax                   # 8-byte Reload
	xorq	%r15, %rax
	rorxq	$58, %rax, %rax
	movq	128(%rsp), %rdi                 # 8-byte Reload
	xorq	%r8, %rdi
	rorxq	$63, %rcx, %rcx
	rorxq	$39, %rdi, %rdi
	movq	24(%rsp), %r11                  # 8-byte Reload
	xorq	%rdx, %r11
	xorq	%r10, %rbp
	rorxq	$56, %r11, %r11
	rorxq	$46, %rbp, %rbx
	andnq	%rcx, %rbx, %r14
	xorq	%r11, %r14
	movq	%r14, 8(%rsp)                   # 8-byte Spill
	andnq	%r11, %rdi, %r14
	andnq	%rbx, %r11, %r11
	xorq	%rdi, %r11
	andnq	%rdi, %rax, %r12
	xorq	%rcx, %r12
	xorq	%rax, %r14
	movq	%r14, 64(%rsp)                  # 8-byte Spill
	andnq	%rax, %rcx, %rax
	xorq	%rbx, %rax
	movq	%rax, 24(%rsp)                  # 8-byte Spill
	movq	80(%rsp), %rbx                  # 8-byte Reload
	xorq	%rdx, %rbx
	movq	56(%rsp), %rax                  # 8-byte Reload
	xorq	%r10, %rax
	rorxq	$28, %rax, %rax
	movq	104(%rsp), %rcx                 # 8-byte Reload
	xorq	%rsi, %rcx
	rorxq	$54, %rcx, %rcx
	movq	184(%rsp), %rdi                 # 8-byte Reload
	xorq	%r15, %rdi
	rorxq	$49, %rdi, %rdi
	movq	176(%rsp), %r14                 # 8-byte Reload
	xorq	%r8, %r14
	rorxq	$37, %rbx, %rbx
	rorxq	$8, %r14, %r13
	andnq	%rbx, %r13, %r14
	xorq	%rdi, %r14
	andnq	%rdi, %rcx, %rbp
	andnq	%r13, %rdi, %rdi
	xorq	%rcx, %rdi
	movq	%rdi, 56(%rsp)                  # 8-byte Spill
	andnq	%rcx, %rax, %rcx
	xorq	%rbx, %rcx
	movq	%rcx, 80(%rsp)                  # 8-byte Spill
	xorq	%rax, %rbp
	andnq	%rax, %rbx, %rbx
	xorq	40(%rsp), %r15                  # 8-byte Folded Reload
	xorq	%r13, %rbx
	xorq	192(%rsp), %r8                  # 8-byte Folded Reload
	movq	200(%rsp), %r13                 # 8-byte Reload
	leaq	RC(%rip), %rax
	movq	(%rsp), %rcx                    # 8-byte Reload
	xorq	56(%rax,%r13,8), %rcx
	xorq	168(%rsp), %rcx                 # 8-byte Folded Reload
	movq	%rcx, (%rsp)                    # 8-byte Spill
	xorq	112(%rsp), %rdx                 # 8-byte Folded Reload
	xorq	96(%rsp), %r10                  # 8-byte Folded Reload
	xorq	88(%rsp), %rsi                  # 8-byte Folded Reload
	rorxq	$2, %r15, %rax
	rorxq	$9, %r8, %rcx
	rorxq	$23, %r10, %rdi
	rorxq	$62, %rsi, %r8
	rorxq	$25, %rdx, %rdx
	andnq	%rax, %r8, %rsi
	xorq	%rdi, %rsi
	movq	%rsi, 40(%rsp)                  # 8-byte Spill
	andnq	%r8, %rdi, %r15
	andnq	%rdi, %rdx, %r10
	xorq	%rdx, %r15
	andnq	%rdx, %rcx, %rsi
	xorq	%rax, %rsi
	xorq	%rcx, %r10
	andnq	%rcx, %rax, %rax
	xorq	%r8, %rax
	movq	%r13, %rcx
	addq	$4, %rcx
	movq	%rcx, 200(%rsp)                 # 8-byte Spill
	cmpq	$20, %rcx
	jb	.LBB0_1
# %bb.2:
	movq	224(%rsp), %rcx                 # 8-byte Reload
	movq	(%rsp), %rdx                    # 8-byte Reload
	movq	%rdx, (%rcx)
	movq	136(%rsp), %rdx                 # 8-byte Reload
	movq	%rdx, 40(%rcx)
	movq	%r12, 80(%rcx)
	movq	80(%rsp), %rdx                  # 8-byte Reload
	movq	%rdx, 120(%rcx)
	movq	%rsi, 160(%rcx)
	movq	72(%rsp), %rdx                  # 8-byte Reload
	movq	%rdx, 8(%rcx)
	movq	%r9, 48(%rcx)
	movq	64(%rsp), %rdx                  # 8-byte Reload
	movq	%rdx, 88(%rcx)
	movq	%rbp, 128(%rcx)
	movq	%r10, 168(%rcx)
	movq	152(%rsp), %rdx                 # 8-byte Reload
	movq	%rdx, 16(%rcx)
	movq	16(%rsp), %rdx                  # 8-byte Reload
	movq	%rdx, 56(%rcx)
	movq	%r11, 96(%rcx)
	movq	56(%rsp), %rdx                  # 8-byte Reload
	movq	%rdx, 136(%rcx)
	movq	%r15, 176(%rcx)
	movq	48(%rsp), %rdx                  # 8-byte Reload
	movq	%rdx, 24(%rcx)
	movq	144(%rsp), %rdx                 # 8-byte Reload
	movq	%rdx, 64(%rcx)
	movq	8(%rsp), %rdx                   # 8-byte Reload
	movq	%rdx, 104(%rcx)
	movq	%r14, 144(%rcx)
	movq	40(%rsp), %rdx                  # 8-byte Reload
	movq	%rdx, 184(%rcx)
	movq	160(%rsp), %rdx                 # 8-byte Reload
	movq	%rdx, 32(%rcx)
	movq	32(%rsp), %rdx                  # 8-byte Reload
	movq	%rdx, 72(%rcx)
	movq	24(%rsp), %rdx                  # 8-byte Reload
	movq	%rdx, 112(%rcx)
	movq	%rbx, 152(%rcx)
	movq	%rax, 192(%rcx)
	addq	$240, %rsp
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
