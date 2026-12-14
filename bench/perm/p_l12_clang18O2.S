	.text
	.file	"loop12.c"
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
	movq	%rax, 48(%rsp)                  # 8-byte Spill
	movq	8(%rdi), %rax
	movq	%rax, 104(%rsp)                 # 8-byte Spill
	movq	40(%rdi), %rax
	movq	%rax, 136(%rsp)                 # 8-byte Spill
	movq	80(%rdi), %rax
	movq	%rax, 8(%rsp)                   # 8-byte Spill
	movq	120(%rdi), %rax
	movq	%rax, 120(%rsp)                 # 8-byte Spill
	movq	160(%rdi), %r11
	movq	48(%rdi), %rax
	movq	%rax, (%rsp)                    # 8-byte Spill
	movq	88(%rdi), %rax
	movq	%rax, 128(%rsp)                 # 8-byte Spill
	movq	128(%rdi), %r8
	movq	168(%rdi), %rbp
	movq	16(%rdi), %rax
	movq	%rax, 176(%rsp)                 # 8-byte Spill
	movq	56(%rdi), %rax
	movq	%rax, 80(%rsp)                  # 8-byte Spill
	movq	96(%rdi), %r15
	movq	136(%rdi), %rax
	movq	%rax, 64(%rsp)                  # 8-byte Spill
	movq	176(%rdi), %r14
	movq	24(%rdi), %rax
	movq	%rax, 72(%rsp)                  # 8-byte Spill
	movq	64(%rdi), %rax
	movq	%rax, 144(%rsp)                 # 8-byte Spill
	movq	104(%rdi), %rax
	movq	%rax, 32(%rsp)                  # 8-byte Spill
	movq	144(%rdi), %r10
	movq	184(%rdi), %rax
	movq	%rax, 16(%rsp)                  # 8-byte Spill
	movq	32(%rdi), %rax
	movq	%rax, 152(%rsp)                 # 8-byte Spill
	movq	72(%rdi), %rax
	movq	%rax, 24(%rsp)                  # 8-byte Spill
	movq	112(%rdi), %rax
	movq	%rax, 112(%rsp)                 # 8-byte Spill
	movq	152(%rdi), %r12
	movq	%rdi, 232(%rsp)                 # 8-byte Spill
	movq	192(%rdi), %r13
	movq	$-12, 208(%rsp)                 # 8-byte Folded Spill
	.p2align	4, 0x90
.LBB0_1:                                # =>This Inner Loop Header: Depth=1
	movq	136(%rsp), %rax                 # 8-byte Reload
	xorq	48(%rsp), %rax                  # 8-byte Folded Reload
	movq	8(%rsp), %rsi                   # 8-byte Reload
	xorq	120(%rsp), %rsi                 # 8-byte Folded Reload
	xorq	%rax, %rsi
	movq	(%rsp), %r9                     # 8-byte Reload
	movq	%r9, %rcx
	xorq	104(%rsp), %rcx                 # 8-byte Folded Reload
	movq	128(%rsp), %rax                 # 8-byte Reload
	xorq	%r8, %rax
	xorq	%rcx, %rax
	movq	80(%rsp), %rcx                  # 8-byte Reload
	xorq	176(%rsp), %rcx                 # 8-byte Folded Reload
	movq	%rbp, %rdi
	movq	%rbp, 200(%rsp)                 # 8-byte Spill
	movq	%r15, %rbp
	xorq	64(%rsp), %rbp                  # 8-byte Folded Reload
	xorq	%rcx, %rbp
	movq	144(%rsp), %rcx                 # 8-byte Reload
	xorq	72(%rsp), %rcx                  # 8-byte Folded Reload
	movq	32(%rsp), %rdx                  # 8-byte Reload
	xorq	%r10, %rdx
	xorq	%rcx, %rdx
	movq	24(%rsp), %rcx                  # 8-byte Reload
	xorq	152(%rsp), %rcx                 # 8-byte Folded Reload
	movq	%r12, %rbx
	movq	%r12, 192(%rsp)                 # 8-byte Spill
	movq	%r9, %r12
	movq	112(%rsp), %r9                  # 8-byte Reload
	xorq	%rbx, %r9
	xorq	%rcx, %r9
	xorq	%r11, %rsi
	xorq	%rdi, %rax
	xorq	%r14, %rbp
	xorq	16(%rsp), %rdx                  # 8-byte Folded Reload
	xorq	%r13, %r9
	rorxq	$63, %rdx, %rcx
	xorq	%rax, %rcx
	movq	%rcx, %rbx
	rorxq	$63, %rax, %rcx
	xorq	%r9, %rcx
	rorxq	$63, %r9, %rax
	xorq	%rbp, %rax
	rorxq	$63, %rbp, %rbp
	xorq	%rsi, %rbp
	rorxq	$63, %rsi, %rsi
	xorq	%rdx, %rsi
	movq	%r15, %rdi
	movq	48(%rsp), %r15                  # 8-byte Reload
	xorq	%rcx, %r15
	xorq	%rbp, %r12
	rorxq	$20, %r12, %rdx
	xorq	%rbx, %rdi
	movq	%rbx, %r12
	xorq	%rax, %r10
	rorxq	$21, %rdi, %rdi
	rorxq	$43, %r10, %r9
	xorq	%rsi, %r13
	rorxq	$50, %r13, %rbx
	movq	%r15, 48(%rsp)                  # 8-byte Spill
	andnq	%r15, %rbx, %r10
	xorq	%r9, %r10
	movq	%r10, (%rsp)                    # 8-byte Spill
	andnq	%r9, %rdi, %r10
	andnq	%rbx, %r9, %r9
	xorq	%rdi, %r9
	movq	%r9, 96(%rsp)                   # 8-byte Spill
	andnq	%rdi, %rdx, %rdi
	movq	%rdi, 184(%rsp)                 # 8-byte Spill
	xorq	%rdx, %r10
	movq	%r10, 40(%rsp)                  # 8-byte Spill
	andnq	%rdx, %r15, %rdx
	xorq	%rbx, %rdx
	movq	%rdx, 88(%rsp)                  # 8-byte Spill
	movq	72(%rsp), %rdx                  # 8-byte Reload
	xorq	%rax, %rdx
	rorxq	$36, %rdx, %rdx
	movq	24(%rsp), %rdi                  # 8-byte Reload
	xorq	%rsi, %rdi
	rorxq	$44, %rdi, %rdi
	movq	8(%rsp), %r9                    # 8-byte Reload
	xorq	%rcx, %r9
	rorxq	$61, %r9, %r9
	xorq	%rbp, %r8
	rorxq	$19, %r8, %r8
	xorq	%r12, %r14
	rorxq	$3, %r14, %r10
	andnq	%rdx, %r10, %rbx
	xorq	%r8, %rbx
	movq	%rbx, 24(%rsp)                  # 8-byte Spill
	andnq	%r8, %r9, %rbx
	andnq	%r10, %r8, %r8
	xorq	%r9, %r8
	movq	%r8, 56(%rsp)                   # 8-byte Spill
	andnq	%r9, %rdi, %r8
	xorq	%rdx, %r8
	movq	%r8, 72(%rsp)                   # 8-byte Spill
	xorq	%rdi, %rbx
	movq	%rbx, 160(%rsp)                 # 8-byte Spill
	andnq	%rdi, %rdx, %rdx
	xorq	%r10, %rdx
	movq	%rdx, 168(%rsp)                 # 8-byte Spill
	movq	104(%rsp), %rdx                 # 8-byte Reload
	xorq	%rbp, %rdx
	rorxq	$63, %rdx, %rdx
	movq	80(%rsp), %rdi                  # 8-byte Reload
	xorq	%r12, %rdi
	rorxq	$58, %rdi, %rdi
	movq	32(%rsp), %r8                   # 8-byte Reload
	xorq	%rax, %r8
	rorxq	$39, %r8, %r8
	movq	192(%rsp), %r9                  # 8-byte Reload
	xorq	%rsi, %r9
	rorxq	$56, %r9, %r9
	xorq	%rcx, %r11
	rorxq	$46, %r11, %r10
	andnq	%rdx, %r10, %r11
	xorq	%r9, %r11
	movq	%r11, 80(%rsp)                  # 8-byte Spill
	andnq	%r9, %r8, %r11
	andnq	%r10, %r9, %r13
	xorq	%r8, %r13
	andnq	%r8, %rdi, %r8
	xorq	%rdx, %r8
	movq	%r8, 104(%rsp)                  # 8-byte Spill
	xorq	%rdi, %r11
	movq	%r11, 32(%rsp)                  # 8-byte Spill
	andnq	%rdi, %rdx, %rdx
	xorq	%r10, %rdx
	movq	%rdx, 8(%rsp)                   # 8-byte Spill
	movq	64(%rsp), %r9                   # 8-byte Reload
	xorq	%r12, %r9
	xorq	176(%rsp), %r12                 # 8-byte Folded Reload
	movq	152(%rsp), %rdx                 # 8-byte Reload
	xorq	%rsi, %rdx
	rorxq	$37, %rdx, %rdx
	movq	136(%rsp), %rdi                 # 8-byte Reload
	xorq	%rcx, %rdi
	rorxq	$28, %rdi, %rdi
	movq	128(%rsp), %r8                  # 8-byte Reload
	xorq	%rbp, %r8
	rorxq	$54, %r8, %r8
	rorxq	$49, %r9, %r9
	movq	16(%rsp), %r10                  # 8-byte Reload
	xorq	%rax, %r10
	rorxq	$8, %r10, %r10
	andnq	%r10, %r9, %r11
	xorq	%r8, %r11
	movq	%r11, 16(%rsp)                  # 8-byte Spill
	andnq	%r8, %rdi, %r11
	andnq	%r9, %r8, %rbx
	xorq	%rdx, %r11
	movq	%r11, 192(%rsp)                 # 8-byte Spill
	xorq	%rdi, %rbx
	andnq	%rdi, %rdx, %r14
	andnq	%rdx, %r10, %rdi
	xorq	%r9, %rdi
	xorq	144(%rsp), %rax                 # 8-byte Folded Reload
	xorq	112(%rsp), %rsi                 # 8-byte Folded Reload
	xorq	120(%rsp), %rcx                 # 8-byte Folded Reload
	xorq	%r10, %r14
	movq	%r14, 120(%rsp)                 # 8-byte Spill
	xorq	200(%rsp), %rbp                 # 8-byte Folded Reload
	rorxq	$2, %r12, %rdx
	rorxq	$9, %rax, %rax
	rorxq	$25, %rsi, %rsi
	rorxq	$23, %rcx, %rcx
	rorxq	$62, %rbp, %r8
	andnq	%rdx, %r8, %r9
	xorq	%rcx, %r9
	movq	%r9, %r10
	movq	%r9, 216(%rsp)                  # 8-byte Spill
	andnq	%rcx, %rsi, %r9
	andnq	%r8, %rcx, %rbp
	xorq	%rsi, %rbp
	andnq	%rsi, %rax, %r15
	xorq	%rdx, %r15
	xorq	%rax, %r9
	movq	%r9, 200(%rsp)                  # 8-byte Spill
	andnq	%rax, %rdx, %rdx
	xorq	%r8, %rdx
	movq	160(%rsp), %rax                 # 8-byte Reload
	xorq	%rbx, %rax
	xorq	40(%rsp), %r9                   # 8-byte Folded Reload
	xorq	%rax, %r9
	leaq	RC(%rip), %rax
	movq	208(%rsp), %rcx                 # 8-byte Reload
	movq	184(%rsp), %r11                 # 8-byte Reload
	xorq	96(%rax,%rcx,8), %r11
	xorq	48(%rsp), %r11                  # 8-byte Folded Reload
	movq	%r13, %rax
	xorq	56(%rsp), %rax                  # 8-byte Folded Reload
	movq	%rbp, %r12
	xorq	96(%rsp), %r12                  # 8-byte Folded Reload
	xorq	%rax, %r12
	movq	(%rsp), %rsi                    # 8-byte Reload
	xorq	%r10, %rsi
	movq	80(%rsp), %rcx                  # 8-byte Reload
	xorq	24(%rsp), %rcx                  # 8-byte Folded Reload
	xorq	%rsi, %rcx
	movq	8(%rsp), %rsi                   # 8-byte Reload
	xorq	88(%rsp), %rsi                  # 8-byte Folded Reload
	movq	%r14, %r10
	xorq	168(%rsp), %r10                 # 8-byte Folded Reload
	xorq	%rsi, %r10
	movq	72(%rsp), %rax                  # 8-byte Reload
	xorq	192(%rsp), %rax                 # 8-byte Folded Reload
	xorq	104(%rsp), %rax                 # 8-byte Folded Reload
	xorq	%r15, %rax
	xorq	32(%rsp), %r9                   # 8-byte Folded Reload
	xorq	16(%rsp), %r12                  # 8-byte Folded Reload
	xorq	%rdi, %rcx
	xorq	%rdx, %r10
	xorq	%r11, %rax
	rorxq	$63, %rcx, %r8
	xorq	%r9, %r8
	rorxq	$63, %r9, %r14
	xorq	%r10, %r14
	rorxq	$63, %r10, %r10
	xorq	%r12, %r10
	rorxq	$63, %r12, %r12
	xorq	%rax, %r12
	rorxq	$63, %rax, %rsi
	xorq	%rcx, %rsi
	xorq	%r14, %r11
	movq	160(%rsp), %rcx                 # 8-byte Reload
	xorq	%r12, %rcx
	xorq	%r8, %r13
	rorxq	$21, %r13, %rax
	xorq	%r10, %rdi
	rorxq	$20, %rcx, %rcx
	rorxq	$43, %rdi, %rdi
	xorq	%rsi, %rdx
	rorxq	$50, %rdx, %rdx
	andnq	%rdx, %rdi, %r9
	xorq	%rax, %r9
	movq	%r9, 176(%rsp)                  # 8-byte Spill
	andnq	%rax, %rcx, %r9
	movq	%r9, 48(%rsp)                   # 8-byte Spill
	andnq	%rdi, %rax, %rax
	xorq	%rcx, %rax
	movq	%rax, 64(%rsp)                  # 8-byte Spill
	movq	%r11, 184(%rsp)                 # 8-byte Spill
	andnq	%rcx, %r11, %rax
	xorq	%rdx, %rax
	movq	%rax, 152(%rsp)                 # 8-byte Spill
	andnq	%r11, %rdx, %rax
	xorq	%rdi, %rax
	movq	%rax, 112(%rsp)                 # 8-byte Spill
	movq	(%rsp), %rax                    # 8-byte Reload
	xorq	%r10, %rax
	rorxq	$36, %rax, %rax
	movq	104(%rsp), %rcx                 # 8-byte Reload
	xorq	%r14, %rcx
	movq	168(%rsp), %rdi                 # 8-byte Reload
	xorq	%rsi, %rdi
	rorxq	$61, %rcx, %rcx
	xorq	%r12, %rbx
	rorxq	$19, %rbx, %rdx
	rorxq	$44, %rdi, %rdi
	xorq	%r8, %rbp
	rorxq	$3, %rbp, %r11
	andnq	%rax, %r11, %r9
	xorq	%rdx, %r9
	movq	%r9, 136(%rsp)                  # 8-byte Spill
	andnq	%rdx, %rcx, %r9
	andnq	%r11, %rdx, %rdx
	xorq	%rcx, %rdx
	movq	%rdx, (%rsp)                    # 8-byte Spill
	andnq	%rcx, %rdi, %rcx
	xorq	%rax, %rcx
	movq	%rcx, 104(%rsp)                 # 8-byte Spill
	xorq	%rdi, %r9
	movq	%r9, 144(%rsp)                  # 8-byte Spill
	andnq	%rdi, %rax, %rax
	xorq	%r11, %rax
	movq	%rax, 128(%rsp)                 # 8-byte Spill
	movq	40(%rsp), %rcx                  # 8-byte Reload
	xorq	%r12, %rcx
	movq	56(%rsp), %rax                  # 8-byte Reload
	xorq	%r8, %rax
	rorxq	$58, %rax, %rax
	rorxq	$63, %rcx, %rcx
	movq	80(%rsp), %rdx                  # 8-byte Reload
	xorq	%r10, %rdx
	rorxq	$39, %rdx, %rdx
	movq	120(%rsp), %rdi                 # 8-byte Reload
	xorq	%rsi, %rdi
	rorxq	$56, %rdi, %rdi
	xorq	%r14, %r15
	rorxq	$46, %r15, %r11
	andnq	%rdx, %rax, %r9
	xorq	%rcx, %r9
	movq	%r9, 56(%rsp)                   # 8-byte Spill
	andnq	%rdi, %rdx, %r9
	xorq	%rax, %r9
	movq	%r9, 80(%rsp)                   # 8-byte Spill
	andnq	%rax, %rcx, %rax
	andnq	%rcx, %r11, %rcx
	xorq	%rdi, %rcx
	movq	%rcx, 40(%rsp)                  # 8-byte Spill
	andnq	%r11, %rdi, %rcx
	xorq	%r11, %rax
	movq	%rax, 120(%rsp)                 # 8-byte Spill
	xorq	%rdx, %rcx
	movq	%rcx, %r11
	movq	%rcx, 224(%rsp)                 # 8-byte Spill
	movq	16(%rsp), %rdi                  # 8-byte Reload
	xorq	%r8, %rdi
	xorq	96(%rsp), %r8                   # 8-byte Folded Reload
	movq	72(%rsp), %rax                  # 8-byte Reload
	xorq	%r14, %rax
	movq	88(%rsp), %rdx                  # 8-byte Reload
	xorq	%rsi, %rdx
	rorxq	$28, %rax, %rax
	movq	32(%rsp), %rcx                  # 8-byte Reload
	xorq	%r12, %rcx
	rorxq	$54, %rcx, %rcx
	rorxq	$37, %rdx, %rdx
	rorxq	$49, %rdi, %rdi
	movq	216(%rsp), %r9                  # 8-byte Reload
	xorq	%r10, %r9
	rorxq	$8, %r9, %rbx
	andnq	%rbx, %rdi, %rbp
	xorq	%rcx, %rbp
	movq	%rbp, 160(%rsp)                 # 8-byte Spill
	andnq	%rcx, %rax, %r9
	andnq	%rdi, %rcx, %r15
	xorq	%rdx, %r9
	movq	%r9, 16(%rsp)                   # 8-byte Spill
	xorq	%rax, %r15
	andnq	%rax, %rdx, %rax
	andnq	%rdx, %rbx, %r9
	xorq	%rdi, %r9
	xorq	24(%rsp), %r10                  # 8-byte Folded Reload
	xorq	8(%rsp), %rsi                   # 8-byte Folded Reload
	xorq	192(%rsp), %r14                 # 8-byte Folded Reload
	xorq	%rbx, %rax
	movq	%rax, 72(%rsp)                  # 8-byte Spill
	xorq	200(%rsp), %r12                 # 8-byte Folded Reload
	rorxq	$2, %r8, %rcx
	rorxq	$9, %r10, %rdx
	rorxq	$25, %rsi, %rsi
	rorxq	$23, %r14, %rdi
	rorxq	$62, %r12, %r8
	andnq	%rcx, %r8, %rax
	xorq	%rdi, %rax
	movq	%rax, %r10
	movq	%rax, 168(%rsp)                 # 8-byte Spill
	andnq	%rdi, %rsi, %rax
	andnq	%r8, %rdi, %r13
	xorq	%rsi, %r13
	andnq	%rsi, %rdx, %r14
	xorq	%rcx, %r14
	andnq	%rdx, %rcx, %rcx
	xorq	%r8, %rcx
	xorq	%rdx, %rax
	movq	%rax, 24(%rsp)                  # 8-byte Spill
	movq	64(%rsp), %rsi                  # 8-byte Reload
	xorq	144(%rsp), %rsi                 # 8-byte Folded Reload
	xorq	80(%rsp), %rsi                  # 8-byte Folded Reload
	movq	%r15, %rdx
	xorq	%rax, %rdx
	xorq	%rsi, %rdx
	movq	176(%rsp), %rsi                 # 8-byte Reload
	xorq	(%rsp), %rsi                    # 8-byte Folded Reload
	movq	%r11, %rdi
	xorq	%rbp, %rdi
	xorq	%rsi, %rdi
	movq	136(%rsp), %rsi                 # 8-byte Reload
	xorq	40(%rsp), %rsi                  # 8-byte Folded Reload
	xorq	112(%rsp), %rsi                 # 8-byte Folded Reload
	movq	%r9, %rbx
	xorq	%r10, %rbx
	xorq	%rsi, %rbx
	movq	208(%rsp), %rax                 # 8-byte Reload
	leaq	RC(%rip), %rsi
	movq	48(%rsp), %r8                   # 8-byte Reload
	xorq	104(%rsi,%rax,8), %r8
	xorq	184(%rsp), %r8                  # 8-byte Folded Reload
	movq	152(%rsp), %rsi                 # 8-byte Reload
	xorq	120(%rsp), %rsi                 # 8-byte Folded Reload
	xorq	128(%rsp), %rsi                 # 8-byte Folded Reload
	movq	72(%rsp), %r10                  # 8-byte Reload
	xorq	%rcx, %r10
	xorq	%rsi, %r10
	movq	56(%rsp), %rax                  # 8-byte Reload
	xorq	16(%rsp), %rax                  # 8-byte Folded Reload
	xorq	104(%rsp), %rax                 # 8-byte Folded Reload
	xorq	%r14, %rax
	xorq	%r13, %rdi
	rorxq	$63, %rbx, %rsi
	xorq	%rdx, %rsi
	rorxq	$63, %rdx, %r11
	xorq	%r10, %r11
	xorq	%r8, %rax
	rorxq	$63, %r10, %rbp
	xorq	%rdi, %rbp
	rorxq	$63, %rdi, %r12
	xorq	%rax, %r12
	rorxq	$63, %rax, %rdx
	xorq	%rbx, %rdx
	xorq	%r11, %r8
	movq	144(%rsp), %rdi                 # 8-byte Reload
	xorq	%r12, %rdi
	movq	%rsi, %r10
	movq	224(%rsp), %rax                 # 8-byte Reload
	xorq	%rsi, %rax
	rorxq	$21, %rax, %rax
	xorq	%rbp, %r9
	rorxq	$20, %rdi, %rdi
	rorxq	$43, %r9, %r9
	xorq	%rdx, %rcx
	rorxq	$50, %rcx, %rcx
	andnq	%rcx, %r9, %rbx
	xorq	%rax, %rbx
	movq	%rbx, 184(%rsp)                 # 8-byte Spill
	andnq	%rax, %rdi, %rbx
	andnq	%r9, %rax, %rax
	xorq	%rdi, %rax
	movq	%rax, 32(%rsp)                  # 8-byte Spill
	movq	%r8, 48(%rsp)                   # 8-byte Spill
	andnq	%rdi, %r8, %rax
	xorq	%rcx, %rax
	movq	%rax, 144(%rsp)                 # 8-byte Spill
	andnq	%r8, %rcx, %rax
	xorq	%r9, %rax
	movq	%rax, 96(%rsp)                  # 8-byte Spill
	movq	112(%rsp), %rax                 # 8-byte Reload
	xorq	%rbp, %rax
	rorxq	$36, %rax, %rax
	movq	56(%rsp), %rcx                  # 8-byte Reload
	movq	%r11, %rsi
	xorq	%r11, %rcx
	movq	128(%rsp), %r9                  # 8-byte Reload
	xorq	%rdx, %r9
	rorxq	$61, %rcx, %rcx
	xorq	%r12, %r15
	rorxq	$19, %r15, %rdi
	rorxq	$44, %r9, %r9
	movq	%r10, %r8
	xorq	%r10, %r13
	rorxq	$3, %r13, %r11
	andnq	%rax, %r11, %r15
	xorq	%rdi, %r15
	movq	%r15, 112(%rsp)                 # 8-byte Spill
	andnq	%rdi, %rcx, %r15
	andnq	%r11, %rdi, %rdi
	xorq	%rcx, %rdi
	movq	%rdi, 8(%rsp)                   # 8-byte Spill
	andnq	%rcx, %r9, %rcx
	xorq	%rax, %rcx
	movq	%rcx, 128(%rsp)                 # 8-byte Spill
	xorq	%r9, %r15
	movq	%r15, 192(%rsp)                 # 8-byte Spill
	andnq	%r9, %rax, %rax
	xorq	%r11, %rax
	movq	%rax, 88(%rsp)                  # 8-byte Spill
	movq	64(%rsp), %rcx                  # 8-byte Reload
	xorq	%r12, %rcx
	movq	(%rsp), %rax                    # 8-byte Reload
	xorq	%r10, %rax
	rorxq	$58, %rax, %rax
	rorxq	$63, %rcx, %rcx
	movq	40(%rsp), %rdi                  # 8-byte Reload
	xorq	%rbp, %rdi
	rorxq	$39, %rdi, %rdi
	movq	72(%rsp), %r9                   # 8-byte Reload
	xorq	%rdx, %r9
	rorxq	$56, %r9, %r9
	xorq	%rsi, %r14
	rorxq	$46, %r14, %r11
	andnq	%rdi, %rax, %r14
	xorq	%rcx, %r14
	movq	%r14, 56(%rsp)                  # 8-byte Spill
	andnq	%r9, %rdi, %r14
	xorq	%rax, %r14
	movq	%r14, 40(%rsp)                  # 8-byte Spill
	andnq	%rax, %rcx, %rax
	andnq	%rcx, %r11, %rcx
	xorq	%r9, %rcx
	movq	%rcx, 64(%rsp)                  # 8-byte Spill
	andnq	%r11, %r9, %r15
	xorq	%r11, %rax
	movq	%rax, 72(%rsp)                  # 8-byte Spill
	xorq	%rdi, %r15
	movq	160(%rsp), %r9                  # 8-byte Reload
	xorq	%r10, %r9
	xorq	176(%rsp), %r8                  # 8-byte Folded Reload
	movq	104(%rsp), %rax                 # 8-byte Reload
	xorq	%rsi, %rax
	movq	152(%rsp), %rdi                 # 8-byte Reload
	xorq	%rdx, %rdi
	rorxq	$28, %rax, %rax
	movq	80(%rsp), %rcx                  # 8-byte Reload
	xorq	%r12, %rcx
	rorxq	$54, %rcx, %rcx
	rorxq	$37, %rdi, %rdi
	rorxq	$49, %r9, %r9
	movq	168(%rsp), %r11                 # 8-byte Reload
	xorq	%rbp, %r11
	rorxq	$8, %r11, %r11
	andnq	%r11, %r9, %r14
	xorq	%rcx, %r14
	movq	%r14, (%rsp)                    # 8-byte Spill
	andnq	%rcx, %rax, %r13
	andnq	%r9, %rcx, %r14
	xorq	%rdi, %r13
	movq	%r13, 152(%rsp)                 # 8-byte Spill
	xorq	%rax, %r14
	andnq	%rax, %rdi, %rax
	andnq	%rdi, %r11, %r10
	xorq	%r9, %r10
	xorq	136(%rsp), %rbp                 # 8-byte Folded Reload
	xorq	120(%rsp), %rdx                 # 8-byte Folded Reload
	xorq	16(%rsp), %rsi                  # 8-byte Folded Reload
	xorq	%r11, %rax
	movq	%rax, %r11
	movq	%rax, 80(%rsp)                  # 8-byte Spill
	xorq	24(%rsp), %r12                  # 8-byte Folded Reload
	movq	208(%rsp), %rax                 # 8-byte Reload
	leaq	RC(%rip), %rcx
	xorq	112(%rcx,%rax,8), %rbx
	xorq	48(%rsp), %rbx                  # 8-byte Folded Reload
	movq	%rbx, 48(%rsp)                  # 8-byte Spill
	rorxq	$2, %r8, %rax
	rorxq	$9, %rbp, %rcx
	rorxq	$23, %rsi, %rsi
	rorxq	$25, %rdx, %rdx
	rorxq	$62, %r12, %r8
	andnq	%rax, %r8, %r9
	xorq	%rsi, %r9
	movq	%r9, %rdi
	movq	%r9, 160(%rsp)                  # 8-byte Spill
	andnq	%rsi, %rdx, %r9
	andnq	%r8, %rsi, %rbx
	xorq	%rdx, %rbx
	andnq	%rdx, %rcx, %rdx
	xorq	%rax, %rdx
	movq	%rdx, %r12
	movq	%rdx, 216(%rsp)                 # 8-byte Spill
	xorq	%rcx, %r9
	movq	%r9, %rdx
	movq	%r9, 168(%rsp)                  # 8-byte Spill
	andnq	%rcx, %rax, %rcx
	xorq	%r8, %rcx
	movq	32(%rsp), %rax                  # 8-byte Reload
	movq	192(%rsp), %r13                 # 8-byte Reload
	xorq	%r13, %rax
	xorq	%r14, %rax
	movq	40(%rsp), %r9                   # 8-byte Reload
	xorq	%rdx, %r9
	xorq	%rax, %r9
	movq	(%rsp), %rax                    # 8-byte Reload
	xorq	8(%rsp), %rax                   # 8-byte Folded Reload
	xorq	%rbx, %rax
	movq	184(%rsp), %rsi                 # 8-byte Reload
	xorq	%r15, %rsi
	xorq	%rax, %rsi
	movq	64(%rsp), %r8                   # 8-byte Reload
	xorq	112(%rsp), %r8                  # 8-byte Folded Reload
	xorq	%rdi, %r8
	movq	96(%rsp), %rax                  # 8-byte Reload
	xorq	%r10, %rax
	xorq	%r8, %rax
	movq	72(%rsp), %r8                   # 8-byte Reload
	xorq	144(%rsp), %r8                  # 8-byte Folded Reload
	xorq	%rcx, %r8
	movq	88(%rsp), %rbp                  # 8-byte Reload
	xorq	%r11, %rbp
	xorq	%r8, %rbp
	movq	152(%rsp), %rdx                 # 8-byte Reload
	xorq	56(%rsp), %rdx                  # 8-byte Folded Reload
	xorq	128(%rsp), %rdx                 # 8-byte Folded Reload
	xorq	%r12, %rdx
	movq	48(%rsp), %rdi                  # 8-byte Reload
	xorq	%rdi, %rdx
	rorxq	$63, %rax, %r12
	xorq	%r9, %r12
	rorxq	$63, %r9, %r11
	xorq	%rbp, %r11
	rorxq	$63, %rbp, %r8
	xorq	%rsi, %r8
	rorxq	$63, %rsi, %r9
	xorq	%rdx, %r9
	rorxq	$63, %rdx, %rsi
	xorq	%rax, %rsi
	movq	%rdi, %rbp
	xorq	%r11, %rbp
	xorq	%r9, %r13
	xorq	%r12, %r15
	rorxq	$21, %r15, %rax
	xorq	%r8, %r10
	rorxq	$20, %r13, %r15
	rorxq	$43, %r10, %rdi
	xorq	%rsi, %rcx
	rorxq	$50, %rcx, %rcx
	andnq	%rcx, %rdi, %rdx
	xorq	%rax, %rdx
	movq	%rdx, 176(%rsp)                 # 8-byte Spill
	andnq	%rax, %r15, %rdx
	movq	%rdx, 48(%rsp)                  # 8-byte Spill
	andnq	%rdi, %rax, %rax
	xorq	%r15, %rax
	movq	%rax, 24(%rsp)                  # 8-byte Spill
	movq	%rbp, %r13
	andnq	%r15, %rbp, %rax
	xorq	%rcx, %rax
	movq	%rax, 136(%rsp)                 # 8-byte Spill
	andnq	%rbp, %rcx, %rax
	xorq	%rdi, %rax
	movq	%rax, 16(%rsp)                  # 8-byte Spill
	movq	96(%rsp), %rax                  # 8-byte Reload
	xorq	%r8, %rax
	rorxq	$36, %rax, %rax
	movq	56(%rsp), %rcx                  # 8-byte Reload
	xorq	%r11, %rcx
	movq	88(%rsp), %rdx                  # 8-byte Reload
	xorq	%rsi, %rdx
	rorxq	$61, %rcx, %rcx
	xorq	%r9, %r14
	rorxq	$19, %r14, %rdi
	rorxq	$44, %rdx, %r14
	xorq	%r12, %rbx
	rorxq	$3, %rbx, %r15
	andnq	%rax, %r15, %rdx
	xorq	%rdi, %rdx
	movq	%rdx, 104(%rsp)                 # 8-byte Spill
	andnq	%rdi, %rcx, %rbx
	andnq	%r15, %rdi, %rdx
	xorq	%rcx, %rdx
	movq	%rdx, 96(%rsp)                  # 8-byte Spill
	andnq	%rcx, %r14, %rcx
	xorq	%rax, %rcx
	movq	%rcx, 120(%rsp)                 # 8-byte Spill
	xorq	%r14, %rbx
	movq	%rbx, 200(%rsp)                 # 8-byte Spill
	andnq	%r14, %rax, %rax
	xorq	%r15, %rax
	movq	%rax, 88(%rsp)                  # 8-byte Spill
	movq	32(%rsp), %rcx                  # 8-byte Reload
	xorq	%r9, %rcx
	movq	8(%rsp), %rax                   # 8-byte Reload
	xorq	%r12, %rax
	rorxq	$58, %rax, %rax
	rorxq	$63, %rcx, %rcx
	movq	64(%rsp), %rdx                  # 8-byte Reload
	xorq	%r8, %rdx
	rorxq	$39, %rdx, %rdi
	movq	80(%rsp), %rdx                  # 8-byte Reload
	xorq	%rsi, %rdx
	rorxq	$56, %rdx, %r14
	movq	216(%rsp), %rdx                 # 8-byte Reload
	xorq	%r11, %rdx
	rorxq	$46, %rdx, %rbx
	andnq	%rdi, %rax, %rdx
	xorq	%rcx, %rdx
	movq	%rdx, 56(%rsp)                  # 8-byte Spill
	andnq	%r14, %rdi, %rdx
	xorq	%rax, %rdx
	movq	%rdx, 64(%rsp)                  # 8-byte Spill
	andnq	%rax, %rcx, %rax
	andnq	%rcx, %rbx, %rcx
	xorq	%r14, %rcx
	movq	%rcx, 8(%rsp)                   # 8-byte Spill
	andnq	%rbx, %r14, %r14
	xorq	%rbx, %rax
	movq	%rax, 80(%rsp)                  # 8-byte Spill
	xorq	%rdi, %r14
	movq	(%rsp), %rbx                    # 8-byte Reload
	xorq	%r12, %rbx
	xorq	184(%rsp), %r12                 # 8-byte Folded Reload
	movq	128(%rsp), %rax                 # 8-byte Reload
	xorq	%r11, %rax
	movq	144(%rsp), %rdx                 # 8-byte Reload
	xorq	%rsi, %rdx
	rorxq	$28, %rax, %rax
	movq	40(%rsp), %rcx                  # 8-byte Reload
	xorq	%r9, %rcx
	rorxq	$54, %rcx, %rcx
	rorxq	$37, %rdx, %rdi
	rorxq	$49, %rbx, %r15
	movq	160(%rsp), %rdx                 # 8-byte Reload
	xorq	%r8, %rdx
	rorxq	$8, %rdx, %rdx
	andnq	%rdx, %r15, %rbx
	xorq	%rcx, %rbx
	movq	%rbx, (%rsp)                    # 8-byte Spill
	andnq	%rcx, %rax, %rbx
	andnq	%r15, %rcx, %rbp
	xorq	%rdi, %rbx
	movq	%rbx, 32(%rsp)                  # 8-byte Spill
	xorq	%rax, %rbp
	andnq	%rax, %rdi, %rax
	andnq	%rdi, %rdx, %rbx
	xorq	%r15, %rbx
	xorq	112(%rsp), %r8                  # 8-byte Folded Reload
	xorq	72(%rsp), %rsi                  # 8-byte Folded Reload
	xorq	152(%rsp), %r11                 # 8-byte Folded Reload
	xorq	%rdx, %rax
	movq	%rax, 40(%rsp)                  # 8-byte Spill
	xorq	168(%rsp), %r9                  # 8-byte Folded Reload
	movq	208(%rsp), %rax                 # 8-byte Reload
	leaq	RC(%rip), %rcx
	movq	48(%rsp), %rdx                  # 8-byte Reload
	xorq	120(%rcx,%rax,8), %rdx
	xorq	%r13, %rdx
	movq	%rdx, %r13
	rorxq	$2, %r12, %rax
	rorxq	$9, %r8, %rcx
	rorxq	$23, %r11, %rdx
	rorxq	$25, %rsi, %rsi
	rorxq	$62, %r9, %rdi
	andnq	%rax, %rdi, %r8
	xorq	%rdx, %r8
	movq	%r8, %r9
	movq	%r8, 192(%rsp)                  # 8-byte Spill
	andnq	%rdx, %rsi, %r8
	andnq	%rdi, %rdx, %r15
	xorq	%rsi, %r15
	andnq	%rsi, %rcx, %rsi
	xorq	%rax, %rsi
	xorq	%rcx, %r8
	movq	%r8, 168(%rsp)                  # 8-byte Spill
	andnq	%rcx, %rax, %rax
	xorq	%rdi, %rax
	movq	200(%rsp), %r12                 # 8-byte Reload
	movq	%r12, %rdx
	xorq	24(%rsp), %rdx                  # 8-byte Folded Reload
	xorq	%rbp, %rdx
	movq	64(%rsp), %rcx                  # 8-byte Reload
	xorq	%r8, %rcx
	xorq	%rdx, %rcx
	movq	96(%rsp), %rdx                  # 8-byte Reload
	xorq	(%rsp), %rdx                    # 8-byte Folded Reload
	xorq	%r15, %rdx
	movq	176(%rsp), %rdi                 # 8-byte Reload
	xorq	%r14, %rdi
	xorq	%rdx, %rdi
	movq	8(%rsp), %rdx                   # 8-byte Reload
	xorq	104(%rsp), %rdx                 # 8-byte Folded Reload
	xorq	%r9, %rdx
	movq	16(%rsp), %r10                  # 8-byte Reload
	xorq	%rbx, %r10
	xorq	%rdx, %r10
	movq	136(%rsp), %rdx                 # 8-byte Reload
	xorq	%rax, %rdx
	xorq	80(%rsp), %rdx                  # 8-byte Folded Reload
	movq	88(%rsp), %r11                  # 8-byte Reload
	xorq	40(%rsp), %r11                  # 8-byte Folded Reload
	xorq	%rdx, %r11
	movq	32(%rsp), %rdx                  # 8-byte Reload
	xorq	56(%rsp), %rdx                  # 8-byte Folded Reload
	xorq	120(%rsp), %rdx                 # 8-byte Folded Reload
	xorq	%rsi, %rdx
	xorq	%r13, %rdx
	rorxq	$63, %r10, %r9
	xorq	%rcx, %r9
	rorxq	$63, %rcx, %r8
	xorq	%r11, %r8
	rorxq	$63, %r11, %r11
	xorq	%rdi, %r11
	rorxq	$63, %rdi, %rdi
	xorq	%rdx, %rdi
	rorxq	$63, %rdx, %rcx
	xorq	%r10, %rcx
	xorq	%r8, %r13
	xorq	%rdi, %r12
	xorq	%r9, %r14
	rorxq	$21, %r14, %rdx
	xorq	%r11, %rbx
	rorxq	$20, %r12, %r10
	rorxq	$43, %rbx, %rbx
	xorq	%rcx, %rax
	rorxq	$50, %rax, %rax
	andnq	%rax, %rbx, %r14
	xorq	%rdx, %r14
	movq	%r14, 184(%rsp)                 # 8-byte Spill
	andnq	%rdx, %r10, %r14
	movq	%r14, 160(%rsp)                 # 8-byte Spill
	andnq	%rbx, %rdx, %rdx
	xorq	%r10, %rdx
	movq	%rdx, 72(%rsp)                  # 8-byte Spill
	movq	%r13, 48(%rsp)                  # 8-byte Spill
	andnq	%r10, %r13, %rdx
	xorq	%rax, %rdx
	movq	%rdx, 152(%rsp)                 # 8-byte Spill
	andnq	%r13, %rax, %rax
	xorq	%rbx, %rax
	movq	%rax, 112(%rsp)                 # 8-byte Spill
	movq	16(%rsp), %rax                  # 8-byte Reload
	xorq	%r11, %rax
	rorxq	$36, %rax, %rax
	movq	56(%rsp), %rdx                  # 8-byte Reload
	xorq	%r8, %rdx
	movq	88(%rsp), %rbx                  # 8-byte Reload
	xorq	%rcx, %rbx
	rorxq	$61, %rdx, %rdx
	xorq	%rdi, %rbp
	rorxq	$19, %rbp, %r10
	rorxq	$44, %rbx, %rbx
	xorq	%r9, %r15
	rorxq	$3, %r15, %r14
	andnq	%rax, %r14, %r15
	xorq	%r10, %r15
	movq	%r15, 144(%rsp)                 # 8-byte Spill
	andnq	%r10, %rdx, %r13
	andnq	%r14, %r10, %r10
	xorq	%rdx, %r10
	movq	%r10, 16(%rsp)                  # 8-byte Spill
	andnq	%rdx, %rbx, %rdx
	xorq	%rax, %rdx
	movq	%rdx, 128(%rsp)                 # 8-byte Spill
	xorq	%rbx, %r13
	andnq	%rbx, %rax, %rax
	xorq	%r14, %rax
	movq	%rax, 88(%rsp)                  # 8-byte Spill
	movq	24(%rsp), %rdx                  # 8-byte Reload
	xorq	%rdi, %rdx
	movq	96(%rsp), %rax                  # 8-byte Reload
	xorq	%r9, %rax
	rorxq	$58, %rax, %rax
	rorxq	$63, %rdx, %rdx
	movq	8(%rsp), %r10                   # 8-byte Reload
	xorq	%r11, %r10
	rorxq	$39, %r10, %r10
	movq	40(%rsp), %rbx                  # 8-byte Reload
	xorq	%rcx, %rbx
	rorxq	$56, %rbx, %rbx
	xorq	%r8, %rsi
	rorxq	$46, %rsi, %rsi
	andnq	%r10, %rax, %r14
	xorq	%rdx, %r14
	movq	%r14, 96(%rsp)                  # 8-byte Spill
	andnq	%rbx, %r10, %r14
	xorq	%rax, %r14
	movq	%r14, 40(%rsp)                  # 8-byte Spill
	andnq	%rax, %rdx, %rax
	andnq	%rdx, %rsi, %rdx
	xorq	%rbx, %rdx
	movq	%rdx, 24(%rsp)                  # 8-byte Spill
	andnq	%rsi, %rbx, %r12
	xorq	%rsi, %rax
	movq	%rax, 8(%rsp)                   # 8-byte Spill
	xorq	%r10, %r12
	movq	(%rsp), %r10                    # 8-byte Reload
	xorq	%r9, %r10
	xorq	176(%rsp), %r9                  # 8-byte Folded Reload
	movq	120(%rsp), %rax                 # 8-byte Reload
	xorq	%r8, %rax
	movq	136(%rsp), %rsi                 # 8-byte Reload
	xorq	%rcx, %rsi
	rorxq	$28, %rax, %rax
	movq	64(%rsp), %rdx                  # 8-byte Reload
	xorq	%rdi, %rdx
	rorxq	$54, %rdx, %rdx
	rorxq	$37, %rsi, %rsi
	rorxq	$49, %r10, %r10
	movq	192(%rsp), %rbx                 # 8-byte Reload
	xorq	%r11, %rbx
	rorxq	$8, %rbx, %rbp
	andnq	%rbp, %r10, %rbx
	xorq	%rdx, %rbx
	movq	%rbx, 192(%rsp)                 # 8-byte Spill
	andnq	%rdx, %rax, %r15
	andnq	%r10, %rdx, %r14
	xorq	%rsi, %r15
	movq	%r15, 56(%rsp)                  # 8-byte Spill
	xorq	%rax, %r14
	andnq	%rax, %rsi, %r15
	andnq	%rsi, %rbp, %rsi
	xorq	%r10, %rsi
	xorq	104(%rsp), %r11                 # 8-byte Folded Reload
	xorq	80(%rsp), %rcx                  # 8-byte Folded Reload
	xorq	32(%rsp), %r8                   # 8-byte Folded Reload
	xorq	%rbp, %r15
	movq	%r15, 32(%rsp)                  # 8-byte Spill
	xorq	168(%rsp), %rdi                 # 8-byte Folded Reload
	rorxq	$2, %r9, %rax
	rorxq	$9, %r11, %rdx
	rorxq	$25, %rcx, %r9
	rorxq	$23, %r8, %rcx
	rorxq	$62, %rdi, %rdi
	andnq	%rax, %rdi, %r8
	xorq	%rcx, %r8
	movq	%r8, %r10
	movq	%r8, 168(%rsp)                  # 8-byte Spill
	andnq	%rcx, %r9, %r8
	andnq	%rdi, %rcx, %rcx
	xorq	%r9, %rcx
	andnq	%r9, %rdx, %r9
	xorq	%rax, %r9
	movq	%r9, %r11
	movq	%r9, 200(%rsp)                  # 8-byte Spill
	andnq	%rdx, %rax, %rax
	xorq	%rdi, %rax
	xorq	%rdx, %r8
	movq	%r8, (%rsp)                     # 8-byte Spill
	movq	72(%rsp), %rdi                  # 8-byte Reload
	xorq	%r13, %rdi
	xorq	40(%rsp), %rdi                  # 8-byte Folded Reload
	movq	%r14, %rdx
	xorq	%r8, %rdx
	xorq	%rdi, %rdx
	movq	184(%rsp), %rdi                 # 8-byte Reload
	xorq	16(%rsp), %rdi                  # 8-byte Folded Reload
	movq	%r12, %r9
	xorq	%rbx, %r9
	xorq	%rdi, %r9
	movq	144(%rsp), %rdi                 # 8-byte Reload
	xorq	24(%rsp), %rdi                  # 8-byte Folded Reload
	xorq	112(%rsp), %rdi                 # 8-byte Folded Reload
	movq	%rsi, %rbp
	xorq	%r10, %rbp
	xorq	%rdi, %rbp
	movq	208(%rsp), %rdi                 # 8-byte Reload
	leaq	RC(%rip), %r8
	movq	160(%rsp), %r10                 # 8-byte Reload
	xorq	128(%r8,%rdi,8), %r10
	xorq	48(%rsp), %r10                  # 8-byte Folded Reload
	movq	152(%rsp), %rdi                 # 8-byte Reload
	xorq	8(%rsp), %rdi                   # 8-byte Folded Reload
	xorq	88(%rsp), %rdi                  # 8-byte Folded Reload
	movq	%r15, %rbx
	xorq	%rax, %rbx
	xorq	%rdi, %rbx
	movq	96(%rsp), %rdi                  # 8-byte Reload
	xorq	56(%rsp), %rdi                  # 8-byte Folded Reload
	xorq	128(%rsp), %rdi                 # 8-byte Folded Reload
	xorq	%r11, %rdi
	xorq	%rcx, %r9
	rorxq	$63, %rbp, %r15
	xorq	%rdx, %r15
	rorxq	$63, %rdx, %r8
	xorq	%rbx, %r8
	xorq	%r10, %rdi
	rorxq	$63, %rbx, %rbx
	xorq	%r9, %rbx
	rorxq	$63, %r9, %r11
	xorq	%rdi, %r11
	rorxq	$63, %rdi, %r9
	xorq	%rbp, %r9
	xorq	%r8, %r10
	xorq	%r11, %r13
	xorq	%r15, %r12
	rorxq	$21, %r12, %rdi
	xorq	%rbx, %rsi
	rorxq	$20, %r13, %r12
	rorxq	$43, %rsi, %rsi
	xorq	%r9, %rax
	rorxq	$50, %rax, %rax
	andnq	%rax, %rsi, %r13
	xorq	%rdi, %r13
	movq	%r13, 48(%rsp)                  # 8-byte Spill
	andnq	%rdi, %r12, %r13
	andnq	%rsi, %rdi, %rdi
	xorq	%r12, %rdi
	movq	%rdi, 80(%rsp)                  # 8-byte Spill
	andnq	%r12, %r10, %rdi
	xorq	%rax, %rdi
	movq	%rdi, 176(%rsp)                 # 8-byte Spill
	andnq	%r10, %rax, %rax
	xorq	%rsi, %rax
	movq	%rax, 136(%rsp)                 # 8-byte Spill
	movq	112(%rsp), %rax                 # 8-byte Reload
	xorq	%rbx, %rax
	rorxq	$36, %rax, %rax
	movq	96(%rsp), %rsi                  # 8-byte Reload
	xorq	%r8, %rsi
	movq	88(%rsp), %rdx                  # 8-byte Reload
	xorq	%r9, %rdx
	rorxq	$61, %rsi, %rsi
	xorq	%r11, %r14
	rorxq	$19, %r14, %rdi
	rorxq	$44, %rdx, %r14
	xorq	%r15, %rcx
	rorxq	$3, %rcx, %rcx
	andnq	%rax, %rcx, %r12
	xorq	%rdi, %r12
	movq	%r12, 112(%rsp)                 # 8-byte Spill
	andnq	%rdi, %rsi, %r12
	andnq	%rcx, %rdi, %rdx
	xorq	%rsi, %rdx
	movq	%rdx, 64(%rsp)                  # 8-byte Spill
	andnq	%rsi, %r14, %rsi
	xorq	%rax, %rsi
	movq	%rsi, 120(%rsp)                 # 8-byte Spill
	xorq	%r14, %r12
	movq	%r12, 160(%rsp)                 # 8-byte Spill
	andnq	%r14, %rax, %rax
	xorq	%rcx, %rax
	movq	%rax, 104(%rsp)                 # 8-byte Spill
	movq	72(%rsp), %rcx                  # 8-byte Reload
	xorq	%r11, %rcx
	movq	16(%rsp), %rax                  # 8-byte Reload
	xorq	%r15, %rax
	rorxq	$58, %rax, %rax
	rorxq	$63, %rcx, %rcx
	movq	24(%rsp), %rdx                  # 8-byte Reload
	xorq	%rbx, %rdx
	rorxq	$39, %rdx, %rsi
	movq	32(%rsp), %rdx                  # 8-byte Reload
	xorq	%r9, %rdx
	rorxq	$56, %rdx, %rdi
	movq	200(%rsp), %rdx                 # 8-byte Reload
	xorq	%r8, %rdx
	rorxq	$46, %rdx, %r14
	andnq	%rsi, %rax, %rdx
	xorq	%rcx, %rdx
	movq	%rdx, 16(%rsp)                  # 8-byte Spill
	andnq	%rdi, %rsi, %rdx
	xorq	%rax, %rdx
	movq	%rdx, 24(%rsp)                  # 8-byte Spill
	andnq	%rax, %rcx, %rax
	andnq	%rcx, %r14, %rcx
	xorq	%rdi, %rcx
	movq	%rcx, 96(%rsp)                  # 8-byte Spill
	andnq	%r14, %rdi, %r12
	xorq	%r14, %rax
	movq	%rax, 32(%rsp)                  # 8-byte Spill
	xorq	%rsi, %r12
	movq	192(%rsp), %rdi                 # 8-byte Reload
	xorq	%r15, %rdi
	xorq	184(%rsp), %r15                 # 8-byte Folded Reload
	movq	128(%rsp), %rax                 # 8-byte Reload
	xorq	%r8, %rax
	movq	152(%rsp), %rsi                 # 8-byte Reload
	xorq	%r9, %rsi
	rorxq	$28, %rax, %rdx
	movq	40(%rsp), %rcx                  # 8-byte Reload
	xorq	%r11, %rcx
	rorxq	$54, %rcx, %rcx
	rorxq	$37, %rsi, %rsi
	rorxq	$49, %rdi, %rdi
	movq	168(%rsp), %rax                 # 8-byte Reload
	xorq	%rbx, %rax
	rorxq	$8, %rax, %r14
	andnq	%r14, %rdi, %rax
	xorq	%rcx, %rax
	movq	%rax, 88(%rsp)                  # 8-byte Spill
	andnq	%rcx, %rdx, %rax
	andnq	%rdi, %rcx, %rbp
	xorq	%rsi, %rax
	movq	%rax, 128(%rsp)                 # 8-byte Spill
	xorq	%rdx, %rbp
	andnq	%rdx, %rsi, %rax
	andnq	%rsi, %r14, %rcx
	xorq	%rdi, %rcx
	xorq	144(%rsp), %rbx                 # 8-byte Folded Reload
	xorq	8(%rsp), %r9                    # 8-byte Folded Reload
	xorq	56(%rsp), %r8                   # 8-byte Folded Reload
	xorq	%r14, %rax
	movq	%rax, 144(%rsp)                 # 8-byte Spill
	xorq	(%rsp), %r11                    # 8-byte Folded Reload
	movq	208(%rsp), %rax                 # 8-byte Reload
	leaq	RC(%rip), %rsi
	movq	%r13, %rdi
	xorq	136(%rsi,%rax,8), %rdi
	xorq	%r10, %rdi
	rorxq	$2, %r15, %rax
	rorxq	$9, %rbx, %rsi
	rorxq	$23, %r8, %r8
	rorxq	$25, %r9, %rdx
	rorxq	$62, %r11, %r10
	andnq	%rax, %r10, %r9
	xorq	%r8, %r9
	movq	%r9, %r15
	movq	%r9, (%rsp)                     # 8-byte Spill
	andnq	%r8, %rdx, %rbx
	andnq	%r10, %r8, %r9
	xorq	%rdx, %r9
	andnq	%rdx, %rsi, %r8
	xorq	%rax, %r8
	xorq	%rsi, %rbx
	movq	%rbx, %r14
	movq	%rbx, 168(%rsp)                 # 8-byte Spill
	andnq	%rsi, %rax, %rbx
	xorq	%r10, %rbx
	movq	160(%rsp), %r11                 # 8-byte Reload
	movq	%r11, %rdx
	xorq	80(%rsp), %rdx                  # 8-byte Folded Reload
	xorq	%rbp, %rdx
	movq	24(%rsp), %rsi                  # 8-byte Reload
	xorq	%r14, %rsi
	xorq	%rdx, %rsi
	movq	64(%rsp), %rdx                  # 8-byte Reload
	xorq	88(%rsp), %rdx                  # 8-byte Folded Reload
	xorq	%r9, %rdx
	movq	48(%rsp), %r13                  # 8-byte Reload
	xorq	%r12, %r13
	xorq	%rdx, %r13
	movq	96(%rsp), %rdx                  # 8-byte Reload
	xorq	112(%rsp), %rdx                 # 8-byte Folded Reload
	xorq	%r15, %rdx
	movq	136(%rsp), %r10                 # 8-byte Reload
	xorq	%rcx, %r10
	xorq	%rdx, %r10
	movq	176(%rsp), %rdx                 # 8-byte Reload
	xorq	%rbx, %rdx
	xorq	32(%rsp), %rdx                  # 8-byte Folded Reload
	movq	104(%rsp), %r14                 # 8-byte Reload
	xorq	144(%rsp), %r14                 # 8-byte Folded Reload
	xorq	%rdx, %r14
	movq	128(%rsp), %rax                 # 8-byte Reload
	xorq	16(%rsp), %rax                  # 8-byte Folded Reload
	xorq	120(%rsp), %rax                 # 8-byte Folded Reload
	xorq	%r8, %rax
	xorq	%rdi, %rax
	rorxq	$63, %r10, %r15
	xorq	%rsi, %r15
	rorxq	$63, %rsi, %rsi
	xorq	%r14, %rsi
	rorxq	$63, %r14, %r14
	xorq	%r13, %r14
	rorxq	$63, %r13, %r13
	xorq	%rax, %r13
	rorxq	$63, %rax, %rdx
	xorq	%r10, %rdx
	xorq	%rsi, %rdi
	movq	%r11, %rax
	xorq	%r13, %rax
	xorq	%r15, %r12
	rorxq	$21, %r12, %r10
	xorq	%r14, %rcx
	rorxq	$20, %rax, %r11
	rorxq	$43, %rcx, %rcx
	xorq	%rdx, %rbx
	rorxq	$50, %rbx, %rbx
	andnq	%rbx, %rcx, %rax
	xorq	%r10, %rax
	movq	%rax, 184(%rsp)                 # 8-byte Spill
	andnq	%r10, %r11, %rax
	movq	%rax, 192(%rsp)                 # 8-byte Spill
	andnq	%rcx, %r10, %rax
	xorq	%r11, %rax
	movq	%rax, 72(%rsp)                  # 8-byte Spill
	movq	%rdi, 200(%rsp)                 # 8-byte Spill
	andnq	%r11, %rdi, %rax
	xorq	%rbx, %rax
	movq	%rax, 152(%rsp)                 # 8-byte Spill
	andnq	%rdi, %rbx, %rax
	xorq	%rcx, %rax
	movq	%rax, 8(%rsp)                   # 8-byte Spill
	movq	136(%rsp), %rax                 # 8-byte Reload
	xorq	%r14, %rax
	rorxq	$36, %rax, %rcx
	movq	16(%rsp), %rdi                  # 8-byte Reload
	xorq	%rsi, %rdi
	movq	104(%rsp), %rax                 # 8-byte Reload
	xorq	%rdx, %rax
	rorxq	$61, %rdi, %r10
	xorq	%r13, %rbp
	rorxq	$19, %rbp, %r11
	rorxq	$44, %rax, %r12
	xorq	%r15, %r9
	rorxq	$3, %r9, %r9
	andnq	%rcx, %r9, %rax
	xorq	%r11, %rax
	movq	%rax, 136(%rsp)                 # 8-byte Spill
	andnq	%r11, %r10, %rbx
	andnq	%r9, %r11, %rax
	xorq	%r10, %rax
	movq	%rax, 16(%rsp)                  # 8-byte Spill
	andnq	%r10, %r12, %rax
	xorq	%rcx, %rax
	movq	%rax, 104(%rsp)                 # 8-byte Spill
	xorq	%r12, %rbx
	andnq	%r12, %rcx, %rax
	xorq	%r9, %rax
	movq	%rax, 56(%rsp)                  # 8-byte Spill
	movq	80(%rsp), %rax                  # 8-byte Reload
	xorq	%r13, %rax
	movq	64(%rsp), %rcx                  # 8-byte Reload
	xorq	%r15, %rcx
	rorxq	$58, %rcx, %rcx
	rorxq	$63, %rax, %r9
	movq	96(%rsp), %rax                  # 8-byte Reload
	xorq	%r14, %rax
	rorxq	$39, %rax, %r11
	movq	144(%rsp), %rax                 # 8-byte Reload
	xorq	%rdx, %rax
	rorxq	$56, %rax, %r10
	xorq	%rsi, %r8
	rorxq	$46, %r8, %r8
	andnq	%r11, %rcx, %rax
	xorq	%r9, %rax
	movq	%rax, 96(%rsp)                  # 8-byte Spill
	andnq	%r10, %r11, %rax
	xorq	%rcx, %rax
	movq	%rax, 64(%rsp)                  # 8-byte Spill
	andnq	%rcx, %r9, %rax
	andnq	%r9, %r8, %rcx
	xorq	%r10, %rcx
	movq	%rcx, 40(%rsp)                  # 8-byte Spill
	andnq	%r8, %r10, %r10
	xorq	%r8, %rax
	movq	%rax, 80(%rsp)                  # 8-byte Spill
	xorq	%r11, %r10
	movq	88(%rsp), %r9                   # 8-byte Reload
	xorq	%r15, %r9
	xorq	48(%rsp), %r15                  # 8-byte Folded Reload
	movq	120(%rsp), %rcx                 # 8-byte Reload
	xorq	%rsi, %rcx
	movq	176(%rsp), %rax                 # 8-byte Reload
	xorq	%rdx, %rax
	rorxq	$28, %rcx, %rcx
	movq	24(%rsp), %rdi                  # 8-byte Reload
	xorq	%r13, %rdi
	rorxq	$54, %rdi, %r8
	rorxq	$37, %rax, %r11
	rorxq	$49, %r9, %r12
	movq	(%rsp), %rax                    # 8-byte Reload
	xorq	%r14, %rax
	rorxq	$8, %rax, %rax
	andnq	%rax, %r12, %rdi
	xorq	%r8, %rdi
	movq	%rdi, (%rsp)                    # 8-byte Spill
	andnq	%r8, %rcx, %rdi
	andnq	%r12, %r8, %r9
	xorq	%r11, %rdi
	movq	%rdi, 24(%rsp)                  # 8-byte Spill
	xorq	%rcx, %r9
	andnq	%rcx, %r11, %rcx
	andnq	%r11, %rax, %rdi
	xorq	%r12, %rdi
	xorq	112(%rsp), %r14                 # 8-byte Folded Reload
	xorq	32(%rsp), %rdx                  # 8-byte Folded Reload
	xorq	128(%rsp), %rsi                 # 8-byte Folded Reload
	xorq	%rax, %rcx
	movq	%rcx, 32(%rsp)                  # 8-byte Spill
	xorq	168(%rsp), %r13                 # 8-byte Folded Reload
	rorxq	$2, %r15, %rax
	rorxq	$9, %r14, %rcx
	rorxq	$25, %rdx, %rdx
	rorxq	$23, %rsi, %rsi
	rorxq	$62, %r13, %r11
	andnq	%rax, %r11, %r8
	xorq	%rsi, %r8
	movq	%r8, 216(%rsp)                  # 8-byte Spill
	andnq	%rsi, %rdx, %r14
	andnq	%r11, %rsi, %r12
	xorq	%rdx, %r12
	andnq	%rdx, %rcx, %rbp
	xorq	%rax, %rbp
	andnq	%rcx, %rax, %rax
	xorq	%r11, %rax
	xorq	%rcx, %r14
	movq	%r14, 160(%rsp)                 # 8-byte Spill
	movq	72(%rsp), %rcx                  # 8-byte Reload
	xorq	%rbx, %rcx
	xorq	64(%rsp), %rcx                  # 8-byte Folded Reload
	movq	%r9, %rdx
	xorq	%r14, %rdx
	xorq	%rcx, %rdx
	movq	184(%rsp), %rcx                 # 8-byte Reload
	xorq	16(%rsp), %rcx                  # 8-byte Folded Reload
	movq	%r10, %rsi
	xorq	(%rsp), %rsi                    # 8-byte Folded Reload
	xorq	%rcx, %rsi
	movq	136(%rsp), %r11                 # 8-byte Reload
	xorq	40(%rsp), %r11                  # 8-byte Folded Reload
	xorq	8(%rsp), %r11                   # 8-byte Folded Reload
	movq	%rdi, %rcx
	xorq	%r8, %rcx
	xorq	%r11, %rcx
	movq	208(%rsp), %r11                 # 8-byte Reload
	leaq	RC(%rip), %r14
	movq	192(%rsp), %r8                  # 8-byte Reload
	xorq	144(%r14,%r11,8), %r8
	xorq	200(%rsp), %r8                  # 8-byte Folded Reload
	movq	152(%rsp), %r11                 # 8-byte Reload
	xorq	80(%rsp), %r11                  # 8-byte Folded Reload
	xorq	56(%rsp), %r11                  # 8-byte Folded Reload
	movq	32(%rsp), %r15                  # 8-byte Reload
	xorq	%rax, %r15
	xorq	%r11, %r15
	movq	96(%rsp), %r11                  # 8-byte Reload
	xorq	24(%rsp), %r11                  # 8-byte Folded Reload
	xorq	104(%rsp), %r11                 # 8-byte Folded Reload
	xorq	%rbp, %r11
	xorq	%r12, %rsi
	rorxq	$63, %rcx, %r14
	xorq	%rdx, %r14
	rorxq	$63, %rdx, %r13
	xorq	%r15, %r13
	xorq	%r8, %r11
	rorxq	$63, %r15, %rdx
	xorq	%rsi, %rdx
	rorxq	$63, %rsi, %rsi
	xorq	%r11, %rsi
	rorxq	$63, %r11, %r11
	xorq	%rcx, %r11
	xorq	%r13, %r8
	xorq	%rsi, %rbx
	xorq	%r14, %r10
	rorxq	$21, %r10, %rcx
	xorq	%rdx, %rdi
	rorxq	$20, %rbx, %r10
	rorxq	$43, %rdi, %rdi
	xorq	%r11, %rax
	rorxq	$50, %rax, %rax
	andnq	%rax, %rdi, %rbx
	xorq	%rcx, %rbx
	movq	%rbx, 176(%rsp)                 # 8-byte Spill
	andnq	%rcx, %r10, %rbx
	movq	%rbx, 48(%rsp)                  # 8-byte Spill
	andnq	%rdi, %rcx, %rcx
	xorq	%r10, %rcx
	movq	%rcx, 120(%rsp)                 # 8-byte Spill
	andnq	%r10, %r8, %rcx
	xorq	%rax, %rcx
	movq	%rcx, 144(%rsp)                 # 8-byte Spill
	andnq	%r8, %rax, %rax
	movq	%r8, %rbx
	xorq	%rdi, %rax
	movq	%rax, 88(%rsp)                  # 8-byte Spill
	movq	8(%rsp), %rax                   # 8-byte Reload
	xorq	%rdx, %rax
	rorxq	$36, %rax, %rax
	movq	96(%rsp), %rcx                  # 8-byte Reload
	xorq	%r13, %rcx
	movq	56(%rsp), %r10                  # 8-byte Reload
	xorq	%r11, %r10
	rorxq	$61, %rcx, %rcx
	xorq	%rsi, %r9
	rorxq	$19, %r9, %rdi
	rorxq	$44, %r10, %r9
	xorq	%r14, %r12
	rorxq	$3, %r12, %r8
	andnq	%rax, %r8, %r10
	xorq	%rdi, %r10
	movq	%r10, 112(%rsp)                 # 8-byte Spill
	andnq	%rdi, %rcx, %r10
	andnq	%r8, %rdi, %rdi
	xorq	%rcx, %rdi
	movq	%rdi, 96(%rsp)                  # 8-byte Spill
	andnq	%rcx, %r9, %rcx
	xorq	%rax, %rcx
	movq	%rcx, 128(%rsp)                 # 8-byte Spill
	xorq	%r9, %r10
	movq	%r10, 56(%rsp)                  # 8-byte Spill
	andnq	%r9, %rax, %rax
	xorq	%r8, %rax
	movq	%rax, 8(%rsp)                   # 8-byte Spill
	movq	72(%rsp), %rcx                  # 8-byte Reload
	xorq	%rsi, %rcx
	movq	16(%rsp), %rax                  # 8-byte Reload
	xorq	%r14, %rax
	rorxq	$58, %rax, %rax
	rorxq	$63, %rcx, %rcx
	movq	40(%rsp), %rdi                  # 8-byte Reload
	xorq	%rdx, %rdi
	rorxq	$39, %rdi, %rdi
	movq	32(%rsp), %r8                   # 8-byte Reload
	xorq	%r11, %r8
	rorxq	$56, %r8, %r8
	xorq	%r13, %rbp
	rorxq	$46, %rbp, %r9
	andnq	%rdi, %rax, %r10
	xorq	%rcx, %r10
	movq	%r10, 168(%rsp)                 # 8-byte Spill
	andnq	%r8, %rdi, %r10
	xorq	%rax, %r10
	movq	%r10, 32(%rsp)                  # 8-byte Spill
	andnq	%rax, %rcx, %rax
	andnq	%rcx, %r9, %rcx
	xorq	%r8, %rcx
	movq	%rcx, 40(%rsp)                  # 8-byte Spill
	andnq	%r9, %r8, %r10
	xorq	%r9, %rax
	movq	%rax, 72(%rsp)                  # 8-byte Spill
	xorq	%rdi, %r10
	movq	(%rsp), %r8                     # 8-byte Reload
	xorq	%r14, %r8
	xorq	184(%rsp), %r14                 # 8-byte Folded Reload
	movq	104(%rsp), %rax                 # 8-byte Reload
	xorq	%r13, %rax
	movq	152(%rsp), %rdi                 # 8-byte Reload
	xorq	%r11, %rdi
	rorxq	$28, %rax, %rax
	movq	64(%rsp), %rcx                  # 8-byte Reload
	xorq	%rsi, %rcx
	rorxq	$54, %rcx, %rcx
	rorxq	$37, %rdi, %rdi
	rorxq	$49, %r8, %r15
	movq	216(%rsp), %r8                  # 8-byte Reload
	xorq	%rdx, %r8
	rorxq	$8, %r8, %rbp
	andnq	%rbp, %r15, %r8
	xorq	%rcx, %r8
	movq	%r8, (%rsp)                     # 8-byte Spill
	andnq	%rcx, %rax, %r8
	andnq	%r15, %rcx, %r9
	xorq	%rdi, %r8
	movq	%r8, 16(%rsp)                   # 8-byte Spill
	xorq	%rax, %r9
	andnq	%rax, %rdi, %rax
	andnq	%rdi, %rbp, %r8
	xorq	%r15, %r8
	xorq	136(%rsp), %rdx                 # 8-byte Folded Reload
	xorq	80(%rsp), %r11                  # 8-byte Folded Reload
	xorq	24(%rsp), %r13                  # 8-byte Folded Reload
	xorq	%rbp, %rax
	movq	%rax, 64(%rsp)                  # 8-byte Spill
	xorq	160(%rsp), %rsi                 # 8-byte Folded Reload
	movq	208(%rsp), %rax                 # 8-byte Reload
	leaq	RC(%rip), %rcx
	movq	48(%rsp), %r12                  # 8-byte Reload
	xorq	152(%rcx,%rax,8), %r12
	xorq	%rbx, %r12
	rorxq	$2, %r14, %rax
	rorxq	$9, %rdx, %rdx
	rorxq	$23, %r13, %rdi
	rorxq	$25, %r11, %r11
	rorxq	$62, %rsi, %rsi
	andnq	%rax, %rsi, %rcx
	xorq	%rdi, %rcx
	movq	%rcx, %r15
	movq	%rcx, 200(%rsp)                 # 8-byte Spill
	andnq	%rdi, %r11, %rcx
	andnq	%rsi, %rdi, %r13
	xorq	%r11, %r13
	andnq	%r11, %rdx, %rdi
	xorq	%rax, %rdi
	xorq	%rdx, %rcx
	movq	%rcx, 160(%rsp)                 # 8-byte Spill
	andnq	%rdx, %rax, %r14
	xorq	%rsi, %r14
	movq	56(%rsp), %rbx                  # 8-byte Reload
	movq	%rbx, %rax
	xorq	120(%rsp), %rax                 # 8-byte Folded Reload
	xorq	%r9, %rax
	movq	32(%rsp), %rdx                  # 8-byte Reload
	xorq	%rcx, %rdx
	xorq	%rax, %rdx
	movq	96(%rsp), %rax                  # 8-byte Reload
	xorq	(%rsp), %rax                    # 8-byte Folded Reload
	xorq	%r13, %rax
	movq	176(%rsp), %r11                 # 8-byte Reload
	xorq	%r10, %r11
	xorq	%rax, %r11
	movq	40(%rsp), %rsi                  # 8-byte Reload
	xorq	112(%rsp), %rsi                 # 8-byte Folded Reload
	xorq	%r15, %rsi
	movq	88(%rsp), %rcx                  # 8-byte Reload
	xorq	%r8, %rcx
	xorq	%rsi, %rcx
	movq	144(%rsp), %rsi                 # 8-byte Reload
	xorq	%r14, %rsi
	xorq	72(%rsp), %rsi                  # 8-byte Folded Reload
	movq	8(%rsp), %rbp                   # 8-byte Reload
	xorq	64(%rsp), %rbp                  # 8-byte Folded Reload
	xorq	%rsi, %rbp
	movq	16(%rsp), %rax                  # 8-byte Reload
	xorq	168(%rsp), %rax                 # 8-byte Folded Reload
	xorq	128(%rsp), %rax                 # 8-byte Folded Reload
	xorq	%rdi, %rax
	xorq	%r12, %rax
	rorxq	$63, %rcx, %r15
	xorq	%rdx, %r15
	rorxq	$63, %rdx, %rsi
	xorq	%rbp, %rsi
	rorxq	$63, %rbp, %rbp
	xorq	%r11, %rbp
	rorxq	$63, %r11, %r11
	xorq	%rax, %r11
	rorxq	$63, %rax, %rdx
	xorq	%rcx, %rdx
	xorq	%rsi, %r12
	xorq	%r11, %rbx
	xorq	%r15, %r10
	rorxq	$21, %r10, %rax
	xorq	%rbp, %r8
	rorxq	$20, %rbx, %rcx
	rorxq	$43, %r8, %r8
	xorq	%rdx, %r14
	rorxq	$50, %r14, %r10
	andnq	%r10, %r8, %r14
	xorq	%rax, %r14
	movq	%r14, 184(%rsp)                 # 8-byte Spill
	andnq	%rax, %rcx, %r14
	movq	%r14, 192(%rsp)                 # 8-byte Spill
	andnq	%r8, %rax, %rax
	xorq	%rcx, %rax
	movq	%rax, 80(%rsp)                  # 8-byte Spill
	movq	%r12, 48(%rsp)                  # 8-byte Spill
	andnq	%rcx, %r12, %rax
	xorq	%r10, %rax
	movq	%rax, 152(%rsp)                 # 8-byte Spill
	andnq	%r12, %r10, %rax
	xorq	%r8, %rax
	movq	%rax, 56(%rsp)                  # 8-byte Spill
	movq	88(%rsp), %rax                  # 8-byte Reload
	xorq	%rbp, %rax
	rorxq	$36, %rax, %rax
	movq	168(%rsp), %rcx                 # 8-byte Reload
	xorq	%rsi, %rcx
	movq	8(%rsp), %r10                   # 8-byte Reload
	xorq	%rdx, %r10
	rorxq	$61, %rcx, %rcx
	xorq	%r11, %r9
	rorxq	$19, %r9, %r8
	rorxq	$44, %r10, %r9
	xorq	%r15, %r13
	rorxq	$3, %r13, %r10
	andnq	%rax, %r10, %r14
	xorq	%r8, %r14
	movq	%r14, 136(%rsp)                 # 8-byte Spill
	andnq	%r8, %rcx, %rbx
	andnq	%r10, %r8, %r8
	xorq	%rcx, %r8
	movq	%r8, 8(%rsp)                    # 8-byte Spill
	andnq	%rcx, %r9, %rcx
	xorq	%rax, %rcx
	movq	%rcx, 104(%rsp)                 # 8-byte Spill
	xorq	%r9, %rbx
	movq	%rbx, 24(%rsp)                  # 8-byte Spill
	andnq	%r9, %rax, %rax
	xorq	%r10, %rax
	movq	%rax, 88(%rsp)                  # 8-byte Spill
	movq	120(%rsp), %rcx                 # 8-byte Reload
	xorq	%r11, %rcx
	movq	96(%rsp), %rax                  # 8-byte Reload
	xorq	%r15, %rax
	rorxq	$58, %rax, %rax
	rorxq	$63, %rcx, %rcx
	movq	40(%rsp), %r8                   # 8-byte Reload
	xorq	%rbp, %r8
	rorxq	$39, %r8, %r8
	movq	64(%rsp), %r9                   # 8-byte Reload
	xorq	%rdx, %r9
	rorxq	$56, %r9, %r9
	xorq	%rsi, %rdi
	rorxq	$46, %rdi, %rdi
	andnq	%r8, %rax, %r10
	xorq	%rcx, %r10
	movq	%r10, 40(%rsp)                  # 8-byte Spill
	andnq	%r9, %r8, %r10
	xorq	%rax, %r10
	movq	%r10, 64(%rsp)                  # 8-byte Spill
	andnq	%rax, %rcx, %rax
	andnq	%rcx, %rdi, %rcx
	xorq	%r9, %rcx
	movq	%rcx, 96(%rsp)                  # 8-byte Spill
	andnq	%rdi, %r9, %r13
	xorq	%rdi, %rax
	movq	%rax, 120(%rsp)                 # 8-byte Spill
	xorq	%r8, %r13
	movq	(%rsp), %r8                     # 8-byte Reload
	xorq	%r15, %r8
	xorq	176(%rsp), %r15                 # 8-byte Folded Reload
	movq	128(%rsp), %rax                 # 8-byte Reload
	xorq	%rsi, %rax
	movq	144(%rsp), %rdi                 # 8-byte Reload
	xorq	%rdx, %rdi
	rorxq	$28, %rax, %rax
	movq	32(%rsp), %rcx                  # 8-byte Reload
	xorq	%r11, %rcx
	rorxq	$54, %rcx, %rcx
	rorxq	$37, %rdi, %rdi
	rorxq	$49, %r8, %r8
	movq	200(%rsp), %r9                  # 8-byte Reload
	xorq	%rbp, %r9
	rorxq	$8, %r9, %r9
	andnq	%r9, %r8, %r10
	xorq	%rcx, %r10
	movq	%r10, (%rsp)                    # 8-byte Spill
	andnq	%rcx, %rax, %r10
	andnq	%r8, %rcx, %r14
	xorq	%rdi, %r10
	movq	%r10, 32(%rsp)                  # 8-byte Spill
	xorq	%rax, %r14
	andnq	%rax, %rdi, %r12
	andnq	%rdi, %r9, %r10
	xorq	%r8, %r10
	xorq	112(%rsp), %rbp                 # 8-byte Folded Reload
	xorq	72(%rsp), %rdx                  # 8-byte Folded Reload
	xorq	16(%rsp), %rsi                  # 8-byte Folded Reload
	xorq	%r9, %r12
	movq	%r12, 72(%rsp)                  # 8-byte Spill
	xorq	160(%rsp), %r11                 # 8-byte Folded Reload
	rorxq	$2, %r15, %rax
	rorxq	$9, %rbp, %rcx
	rorxq	$25, %rdx, %rdx
	rorxq	$23, %rsi, %rsi
	rorxq	$62, %r11, %r8
	andnq	%rax, %r8, %rdi
	xorq	%rsi, %rdi
	movq	%rdi, %r11
	movq	%rdi, 160(%rsp)                 # 8-byte Spill
	andnq	%rsi, %rdx, %r9
	andnq	%r8, %rsi, %rbx
	xorq	%rdx, %rbx
	andnq	%rdx, %rcx, %rbp
	xorq	%rax, %rbp
	andnq	%rcx, %rax, %rdi
	xorq	%r8, %rdi
	xorq	%rcx, %r9
	movq	%r9, 168(%rsp)                  # 8-byte Spill
	movq	80(%rsp), %rcx                  # 8-byte Reload
	xorq	24(%rsp), %rcx                  # 8-byte Folded Reload
	xorq	64(%rsp), %rcx                  # 8-byte Folded Reload
	movq	%r14, %rdx
	xorq	%r9, %rdx
	xorq	%rcx, %rdx
	movq	184(%rsp), %rcx                 # 8-byte Reload
	xorq	8(%rsp), %rcx                   # 8-byte Folded Reload
	movq	%r13, %rsi
	xorq	(%rsp), %rsi                    # 8-byte Folded Reload
	xorq	%rcx, %rsi
	movq	136(%rsp), %r8                  # 8-byte Reload
	xorq	96(%rsp), %r8                   # 8-byte Folded Reload
	xorq	56(%rsp), %r8                   # 8-byte Folded Reload
	movq	%r10, %rcx
	xorq	%r11, %rcx
	xorq	%r8, %rcx
	movq	208(%rsp), %rax                 # 8-byte Reload
	leaq	RC(%rip), %r8
	movq	192(%rsp), %r9                  # 8-byte Reload
	xorq	160(%r8,%rax,8), %r9
	xorq	48(%rsp), %r9                   # 8-byte Folded Reload
	movq	152(%rsp), %r8                  # 8-byte Reload
	xorq	120(%rsp), %r8                  # 8-byte Folded Reload
	xorq	88(%rsp), %r8                   # 8-byte Folded Reload
	movq	%r12, %r11
	xorq	%rdi, %r11
	xorq	%r8, %r11
	movq	40(%rsp), %rax                  # 8-byte Reload
	xorq	32(%rsp), %rax                  # 8-byte Folded Reload
	xorq	104(%rsp), %rax                 # 8-byte Folded Reload
	xorq	%rbp, %rax
	xorq	%rbx, %rsi
	rorxq	$63, %rcx, %r12
	xorq	%rdx, %r12
	rorxq	$63, %rdx, %r15
	xorq	%r11, %r15
	xorq	%r9, %rax
	rorxq	$63, %r11, %r8
	xorq	%rsi, %r8
	rorxq	$63, %rsi, %rsi
	xorq	%rax, %rsi
	rorxq	$63, %rax, %r11
	xorq	%rcx, %r11
	xorq	%r15, %r9
	movq	24(%rsp), %rcx                  # 8-byte Reload
	xorq	%rsi, %rcx
	xorq	%r12, %r13
	rorxq	$21, %r13, %rax
	xorq	%r8, %r10
	rorxq	$20, %rcx, %rcx
	rorxq	$43, %r10, %r10
	xorq	%r11, %rdi
	rorxq	$50, %rdi, %rdi
	andnq	%rdi, %r10, %rdx
	xorq	%rax, %rdx
	movq	%rdx, 176(%rsp)                 # 8-byte Spill
	andnq	%rax, %rcx, %rdx
	movq	%rdx, 48(%rsp)                  # 8-byte Spill
	andnq	%r10, %rax, %rax
	xorq	%rcx, %rax
	movq	%rax, 24(%rsp)                  # 8-byte Spill
	andnq	%rcx, %r9, %rax
	xorq	%rdi, %rax
	movq	%rax, 144(%rsp)                 # 8-byte Spill
	andnq	%r9, %rdi, %rax
	xorq	%r10, %rax
	movq	%rax, 16(%rsp)                  # 8-byte Spill
	movq	56(%rsp), %rax                  # 8-byte Reload
	xorq	%r8, %rax
	rorxq	$36, %rax, %rax
	movq	40(%rsp), %rcx                  # 8-byte Reload
	xorq	%r15, %rcx
	movq	88(%rsp), %rdx                  # 8-byte Reload
	xorq	%r11, %rdx
	rorxq	$61, %rcx, %rcx
	xorq	%rsi, %r14
	rorxq	$19, %r14, %rdi
	rorxq	$44, %rdx, %r10
	xorq	%r12, %rbx
	rorxq	$3, %rbx, %rbx
	andnq	%rax, %rbx, %rdx
	xorq	%rdi, %rdx
	movq	%rdx, 112(%rsp)                 # 8-byte Spill
	andnq	%rdi, %rcx, %r14
	andnq	%rbx, %rdi, %rdx
	xorq	%rcx, %rdx
	movq	%rdx, 88(%rsp)                  # 8-byte Spill
	andnq	%rcx, %r10, %rcx
	xorq	%rax, %rcx
	movq	%rcx, 128(%rsp)                 # 8-byte Spill
	xorq	%r10, %r14
	movq	%r14, 200(%rsp)                 # 8-byte Spill
	andnq	%r10, %rax, %rax
	xorq	%rbx, %rax
	movq	%rax, 56(%rsp)                  # 8-byte Spill
	movq	80(%rsp), %rcx                  # 8-byte Reload
	xorq	%rsi, %rcx
	movq	8(%rsp), %rax                   # 8-byte Reload
	xorq	%r12, %rax
	rorxq	$58, %rax, %rax
	rorxq	$63, %rcx, %rcx
	movq	96(%rsp), %rdx                  # 8-byte Reload
	xorq	%r8, %rdx
	rorxq	$39, %rdx, %rdi
	movq	72(%rsp), %rdx                  # 8-byte Reload
	xorq	%r11, %rdx
	rorxq	$56, %rdx, %r10
	xorq	%r15, %rbp
	rorxq	$46, %rbp, %r14
	andnq	%rdi, %rax, %rdx
	xorq	%rcx, %rdx
	movq	%rdx, 8(%rsp)                   # 8-byte Spill
	andnq	%r10, %rdi, %rdx
	xorq	%rax, %rdx
	movq	%rdx, 72(%rsp)                  # 8-byte Spill
	andnq	%rax, %rcx, %rax
	andnq	%rcx, %r14, %rcx
	xorq	%r10, %rcx
	movq	%rcx, 40(%rsp)                  # 8-byte Spill
	andnq	%r14, %r10, %rbx
	xorq	%r14, %rax
	movq	%rax, 80(%rsp)                  # 8-byte Spill
	xorq	%rdi, %rbx
	movq	(%rsp), %r10                    # 8-byte Reload
	xorq	%r12, %r10
	xorq	184(%rsp), %r12                 # 8-byte Folded Reload
	movq	104(%rsp), %rax                 # 8-byte Reload
	xorq	%r15, %rax
	movq	152(%rsp), %rdx                 # 8-byte Reload
	xorq	%r11, %rdx
	rorxq	$28, %rax, %rax
	movq	64(%rsp), %rcx                  # 8-byte Reload
	xorq	%rsi, %rcx
	rorxq	$54, %rcx, %rcx
	rorxq	$37, %rdx, %rdi
	rorxq	$49, %r10, %r13
	movq	160(%rsp), %rdx                 # 8-byte Reload
	xorq	%r8, %rdx
	rorxq	$8, %rdx, %rdx
	andnq	%rdx, %r13, %r10
	xorq	%rcx, %r10
	movq	%r10, 104(%rsp)                 # 8-byte Spill
	andnq	%rcx, %rax, %r10
	andnq	%r13, %rcx, %r14
	xorq	%rdi, %r10
	movq	%r10, 152(%rsp)                 # 8-byte Spill
	xorq	%rax, %r14
	andnq	%rax, %rdi, %rax
	andnq	%rdi, %rdx, %r10
	xorq	%r13, %r10
	xorq	136(%rsp), %r8                  # 8-byte Folded Reload
	xorq	120(%rsp), %r11                 # 8-byte Folded Reload
	xorq	32(%rsp), %r15                  # 8-byte Folded Reload
	xorq	%rdx, %rax
	movq	%rax, %r13
	movq	%rax, 224(%rsp)                 # 8-byte Spill
	xorq	168(%rsp), %rsi                 # 8-byte Folded Reload
	movq	208(%rsp), %rax                 # 8-byte Reload
	leaq	RC(%rip), %rcx
	movq	48(%rsp), %rbp                  # 8-byte Reload
	xorq	168(%rcx,%rax,8), %rbp
	xorq	%r9, %rbp
	rorxq	$2, %r12, %rax
	rorxq	$9, %r8, %rcx
	rorxq	$23, %r15, %rdx
	rorxq	$25, %r11, %rdi
	rorxq	$62, %rsi, %rsi
	andnq	%rax, %rsi, %r8
	xorq	%rdx, %r8
	movq	%r8, %r11
	movq	%r8, 192(%rsp)                  # 8-byte Spill
	andnq	%rdx, %rdi, %r8
	andnq	%rsi, %rdx, %rdx
	xorq	%rdi, %rdx
	andnq	%rdi, %rcx, %rdi
	xorq	%rax, %rdi
	xorq	%rcx, %r8
	movq	%r8, %r9
	movq	%r8, 160(%rsp)                  # 8-byte Spill
	andnq	%rcx, %rax, %r8
	xorq	%rsi, %r8
	movq	200(%rsp), %r12                 # 8-byte Reload
	movq	%r12, %rcx
	xorq	24(%rsp), %rcx                  # 8-byte Folded Reload
	xorq	%r14, %rcx
	movq	72(%rsp), %rax                  # 8-byte Reload
	xorq	%r9, %rax
	xorq	%rcx, %rax
	movq	88(%rsp), %rsi                  # 8-byte Reload
	xorq	104(%rsp), %rsi                 # 8-byte Folded Reload
	xorq	%rdx, %rsi
	movq	176(%rsp), %rcx                 # 8-byte Reload
	xorq	%rbx, %rcx
	xorq	%rsi, %rcx
	movq	40(%rsp), %rsi                  # 8-byte Reload
	xorq	112(%rsp), %rsi                 # 8-byte Folded Reload
	xorq	%r11, %rsi
	movq	16(%rsp), %r9                   # 8-byte Reload
	xorq	%r10, %r9
	xorq	%rsi, %r9
	movq	144(%rsp), %rsi                 # 8-byte Reload
	xorq	%r8, %rsi
	xorq	80(%rsp), %rsi                  # 8-byte Folded Reload
	movq	56(%rsp), %r15                  # 8-byte Reload
	xorq	%r13, %r15
	xorq	%rsi, %r15
	movq	152(%rsp), %r13                 # 8-byte Reload
	xorq	8(%rsp), %r13                   # 8-byte Folded Reload
	xorq	128(%rsp), %r13                 # 8-byte Folded Reload
	xorq	%rdi, %r13
	xorq	%rbp, %r13
	rorxq	$63, %r9, %rsi
	xorq	%rax, %rsi
	rorxq	$63, %rax, %r11
	xorq	%r15, %r11
	rorxq	$63, %r15, %r15
	xorq	%rcx, %r15
	rorxq	$63, %rcx, %rcx
	xorq	%r13, %rcx
	rorxq	$63, %r13, %rax
	xorq	%r9, %rax
	xorq	%r11, %rbp
	xorq	%rcx, %r12
	xorq	%rsi, %rbx
	rorxq	$21, %rbx, %r9
	xorq	%r15, %r10
	rorxq	$20, %r12, %r12
	rorxq	$43, %r10, %r10
	xorq	%rax, %r8
	rorxq	$50, %r8, %r8
	andnq	%r8, %r10, %r13
	xorq	%r9, %r13
	movq	%r13, 120(%rsp)                 # 8-byte Spill
	andnq	%r9, %r12, %rbx
	movq	%rbx, 184(%rsp)                 # 8-byte Spill
	andnq	%r10, %r9, %r9
	xorq	%r12, %r9
	movq	%r9, 32(%rsp)                   # 8-byte Spill
	movq	%rbp, 48(%rsp)                  # 8-byte Spill
	andnq	%r12, %rbp, %r9
	xorq	%r8, %r9
	movq	%r9, 64(%rsp)                   # 8-byte Spill
	andnq	%rbp, %r8, %r8
	xorq	%r10, %r8
	movq	%r8, 136(%rsp)                  # 8-byte Spill
	movq	16(%rsp), %r8                   # 8-byte Reload
	xorq	%r15, %r8
	rorxq	$36, %r8, %r8
	movq	8(%rsp), %r9                    # 8-byte Reload
	xorq	%r11, %r9
	movq	56(%rsp), %rbx                  # 8-byte Reload
	xorq	%rax, %rbx
	rorxq	$61, %r9, %r9
	xorq	%rcx, %r14
	rorxq	$19, %r14, %r10
	rorxq	$44, %rbx, %r14
	xorq	%rsi, %rdx
	rorxq	$3, %rdx, %rdx
	andnq	%r8, %rdx, %rbx
	xorq	%r10, %rbx
	movq	%rbx, 16(%rsp)                  # 8-byte Spill
	andnq	%r10, %r9, %rbx
	andnq	%rdx, %r10, %r10
	xorq	%r9, %r10
	movq	%r10, 8(%rsp)                   # 8-byte Spill
	andnq	%r9, %r14, %r9
	xorq	%r8, %r9
	movq	%r9, 96(%rsp)                   # 8-byte Spill
	xorq	%r14, %rbx
	movq	%rbx, 216(%rsp)                 # 8-byte Spill
	andnq	%r14, %r8, %r8
	xorq	%rdx, %r8
	movq	%r8, (%rsp)                     # 8-byte Spill
	movq	24(%rsp), %r8                   # 8-byte Reload
	xorq	%rcx, %r8
	movq	88(%rsp), %rdx                  # 8-byte Reload
	xorq	%rsi, %rdx
	rorxq	$58, %rdx, %rdx
	rorxq	$63, %r8, %r8
	movq	40(%rsp), %r9                   # 8-byte Reload
	xorq	%r15, %r9
	rorxq	$39, %r9, %r9
	movq	224(%rsp), %r10                 # 8-byte Reload
	xorq	%rax, %r10
	rorxq	$56, %r10, %r10
	xorq	%r11, %rdi
	rorxq	$46, %rdi, %rdi
	andnq	%r9, %rdx, %rbx
	xorq	%r8, %rbx
	movq	%rbx, 24(%rsp)                  # 8-byte Spill
	andnq	%r10, %r9, %rbx
	xorq	%rdx, %rbx
	movq	%rbx, 168(%rsp)                 # 8-byte Spill
	andnq	%rdx, %r8, %rdx
	andnq	%r8, %rdi, %r8
	xorq	%r10, %r8
	movq	%r8, 56(%rsp)                   # 8-byte Spill
	andnq	%rdi, %r10, %r10
	xorq	%rdi, %rdx
	movq	%rdx, 88(%rsp)                  # 8-byte Spill
	xorq	%r9, %r10
	movq	104(%rsp), %r14                 # 8-byte Reload
	xorq	%rsi, %r14
	xorq	176(%rsp), %rsi                 # 8-byte Folded Reload
	movq	128(%rsp), %rdx                 # 8-byte Reload
	xorq	%r11, %rdx
	movq	144(%rsp), %r8                  # 8-byte Reload
	xorq	%rax, %r8
	rorxq	$28, %rdx, %rdx
	movq	72(%rsp), %rdi                  # 8-byte Reload
	xorq	%rcx, %rdi
	rorxq	$54, %rdi, %rdi
	rorxq	$37, %r8, %r9
	rorxq	$49, %r14, %r14
	movq	192(%rsp), %r8                  # 8-byte Reload
	xorq	%r15, %r8
	rorxq	$8, %r8, %r13
	andnq	%r13, %r14, %rbp
	xorq	%rdi, %rbp
	movq	%rbp, 200(%rsp)                 # 8-byte Spill
	andnq	%rdi, %rdx, %r12
	andnq	%r14, %rdi, %r8
	xorq	%r9, %r12
	movq	%r12, 40(%rsp)                  # 8-byte Spill
	xorq	%rdx, %r8
	andnq	%rdx, %r9, %rdi
	andnq	%r9, %r13, %rdx
	xorq	%r14, %rdx
	xorq	112(%rsp), %r15                 # 8-byte Folded Reload
	xorq	80(%rsp), %rax                  # 8-byte Folded Reload
	xorq	152(%rsp), %r11                 # 8-byte Folded Reload
	xorq	%r13, %rdi
	movq	%rdi, 112(%rsp)                 # 8-byte Spill
	xorq	160(%rsp), %rcx                 # 8-byte Folded Reload
	rorxq	$2, %rsi, %rsi
	rorxq	$9, %r15, %r14
	rorxq	$25, %rax, %rax
	rorxq	$23, %r11, %rdi
	rorxq	$62, %rcx, %rcx
	andnq	%rsi, %rcx, %r9
	xorq	%rdi, %r9
	movq	%r9, %rbx
	movq	%r9, 192(%rsp)                  # 8-byte Spill
	andnq	%rdi, %rax, %r11
	andnq	%rcx, %rdi, %rdi
	xorq	%rax, %rdi
	andnq	%rax, %r14, %r9
	xorq	%rsi, %r9
	andnq	%r14, %rsi, %rax
	xorq	%rcx, %rax
	xorq	%r14, %r11
	movq	%r11, 160(%rsp)                 # 8-byte Spill
	movq	32(%rsp), %rsi                  # 8-byte Reload
	movq	216(%rsp), %r12                 # 8-byte Reload
	xorq	%r12, %rsi
	xorq	168(%rsp), %rsi                 # 8-byte Folded Reload
	movq	%r8, %rcx
	xorq	%r11, %rcx
	xorq	%rsi, %rcx
	movq	120(%rsp), %rsi                 # 8-byte Reload
	xorq	8(%rsp), %rsi                   # 8-byte Folded Reload
	movq	%r10, %r14
	xorq	%rbp, %r14
	xorq	%rsi, %r14
	movq	16(%rsp), %rsi                  # 8-byte Reload
	xorq	56(%rsp), %rsi                  # 8-byte Folded Reload
	xorq	136(%rsp), %rsi                 # 8-byte Folded Reload
	movq	%rdx, %r15
	xorq	%rbx, %r15
	xorq	%rsi, %r15
	movq	208(%rsp), %rsi                 # 8-byte Reload
	leaq	RC(%rip), %r11
	movq	184(%rsp), %r13                 # 8-byte Reload
	xorq	176(%r11,%rsi,8), %r13
	xorq	48(%rsp), %r13                  # 8-byte Folded Reload
	movq	64(%rsp), %rsi                  # 8-byte Reload
	xorq	88(%rsp), %rsi                  # 8-byte Folded Reload
	xorq	(%rsp), %rsi                    # 8-byte Folded Reload
	movq	112(%rsp), %rbp                 # 8-byte Reload
	xorq	%rax, %rbp
	xorq	%rsi, %rbp
	movq	24(%rsp), %rsi                  # 8-byte Reload
	xorq	40(%rsp), %rsi                  # 8-byte Folded Reload
	xorq	96(%rsp), %rsi                  # 8-byte Folded Reload
	xorq	%r9, %rsi
	xorq	%rdi, %r14
	rorxq	$63, %r15, %rbx
	xorq	%rcx, %rbx
	rorxq	$63, %rcx, %rcx
	xorq	%rbp, %rcx
	xorq	%r13, %rsi
	rorxq	$63, %rbp, %rbp
	xorq	%r14, %rbp
	rorxq	$63, %r14, %r14
	xorq	%rsi, %r14
	rorxq	$63, %rsi, %r11
	xorq	%r15, %r11
	xorq	%rcx, %r13
	movq	%rcx, %r15
	xorq	%r14, %r12
	xorq	%rbx, %r10
	rorxq	$21, %r10, %rsi
	xorq	%rbp, %rdx
	rorxq	$20, %r12, %r10
	rorxq	$43, %rdx, %rdx
	xorq	%r11, %rax
	rorxq	$50, %rax, %rax
	andnq	%rax, %rdx, %rcx
	xorq	%rsi, %rcx
	movq	%rcx, 176(%rsp)                 # 8-byte Spill
	andnq	%rsi, %r10, %rcx
	movq	%rcx, 48(%rsp)                  # 8-byte Spill
	andnq	%rdx, %rsi, %rcx
	xorq	%r10, %rcx
	movq	%rcx, 104(%rsp)                 # 8-byte Spill
	movq	%r13, 184(%rsp)                 # 8-byte Spill
	andnq	%r10, %r13, %rcx
	xorq	%rax, %rcx
	movq	%rcx, 152(%rsp)                 # 8-byte Spill
	andnq	%r13, %rax, %rax
	xorq	%rdx, %rax
	movq	%rax, 72(%rsp)                  # 8-byte Spill
	movq	136(%rsp), %rax                 # 8-byte Reload
	xorq	%rbp, %rax
	rorxq	$36, %rax, %rax
	movq	24(%rsp), %rdx                  # 8-byte Reload
	movq	%r15, %r13
	xorq	%r15, %rdx
	movq	(%rsp), %rcx                    # 8-byte Reload
	xorq	%r11, %rcx
	rorxq	$61, %rdx, %rdx
	xorq	%r14, %r8
	rorxq	$19, %r8, %rsi
	rorxq	$44, %rcx, %r8
	xorq	%rbx, %rdi
	rorxq	$3, %rdi, %rdi
	andnq	%rax, %rdi, %rcx
	xorq	%rsi, %rcx
	movq	%rcx, 144(%rsp)                 # 8-byte Spill
	andnq	%rsi, %rdx, %r10
	andnq	%rdi, %rsi, %rcx
	xorq	%rdx, %rcx
	movq	%rcx, 80(%rsp)                  # 8-byte Spill
	andnq	%rdx, %r8, %rcx
	xorq	%rax, %rcx
	movq	%rcx, 136(%rsp)                 # 8-byte Spill
	xorq	%r8, %r10
	movq	%r10, (%rsp)                    # 8-byte Spill
	andnq	%r8, %rax, %rax
	xorq	%rdi, %rax
	movq	%rax, 24(%rsp)                  # 8-byte Spill
	movq	32(%rsp), %rcx                  # 8-byte Reload
	xorq	%r14, %rcx
	movq	8(%rsp), %rax                   # 8-byte Reload
	xorq	%rbx, %rax
	rorxq	$58, %rax, %rax
	rorxq	$63, %rcx, %rdx
	movq	56(%rsp), %rcx                  # 8-byte Reload
	xorq	%rbp, %rcx
	rorxq	$39, %rcx, %rsi
	movq	112(%rsp), %rcx                 # 8-byte Reload
	xorq	%r11, %rcx
	rorxq	$56, %rcx, %rdi
	xorq	%r15, %r9
	rorxq	$46, %r9, %r8
	andnq	%rsi, %rax, %rcx
	xorq	%rdx, %rcx
	movq	%rcx, 8(%rsp)                   # 8-byte Spill
	andnq	%rdi, %rsi, %rcx
	xorq	%rax, %rcx
	movq	%rcx, 128(%rsp)                 # 8-byte Spill
	andnq	%rax, %rdx, %rax
	andnq	%rdx, %r8, %rcx
	xorq	%rdi, %rcx
	movq	%rcx, 32(%rsp)                  # 8-byte Spill
	andnq	%r8, %rdi, %r15
	xorq	%r8, %rax
	movq	%rax, 112(%rsp)                 # 8-byte Spill
	xorq	%rsi, %r15
	movq	200(%rsp), %rdi                 # 8-byte Reload
	xorq	%rbx, %rdi
	xorq	120(%rsp), %rbx                 # 8-byte Folded Reload
	movq	96(%rsp), %rax                  # 8-byte Reload
	xorq	%r13, %rax
	movq	64(%rsp), %rcx                  # 8-byte Reload
	xorq	%r11, %rcx
	rorxq	$28, %rax, %rax
	movq	168(%rsp), %rdx                 # 8-byte Reload
	xorq	%r14, %rdx
	rorxq	$54, %rdx, %rdx
	rorxq	$37, %rcx, %rsi
	rorxq	$49, %rdi, %r9
	movq	192(%rsp), %rcx                 # 8-byte Reload
	xorq	%rbp, %rcx
	rorxq	$8, %rcx, %rcx
	andnq	%rcx, %r9, %rdi
	xorq	%rdx, %rdi
	movq	%rdi, 64(%rsp)                  # 8-byte Spill
	andnq	%rdx, %rax, %rdi
	andnq	%r9, %rdx, %r8
	xorq	%rsi, %rdi
	movq	%rdi, 120(%rsp)                 # 8-byte Spill
	xorq	%rax, %r8
	andnq	%rax, %rsi, %r12
	andnq	%rsi, %rcx, %r10
	xorq	%r9, %r10
	xorq	16(%rsp), %rbp                  # 8-byte Folded Reload
	xorq	88(%rsp), %r11                  # 8-byte Folded Reload
	xorq	40(%rsp), %r13                  # 8-byte Folded Reload
	xorq	%rcx, %r12
	xorq	160(%rsp), %r14                 # 8-byte Folded Reload
	movq	208(%rsp), %rdi                 # 8-byte Reload
	leaq	RC(%rip), %rax
	movq	48(%rsp), %rcx                  # 8-byte Reload
	xorq	184(%rax,%rdi,8), %rcx
	xorq	184(%rsp), %rcx                 # 8-byte Folded Reload
	movq	%rcx, 48(%rsp)                  # 8-byte Spill
	rorxq	$2, %rbx, %rax
	rorxq	$9, %rbp, %rcx
	rorxq	$23, %r13, %rdx
	rorxq	$25, %r11, %rsi
	rorxq	$62, %r14, %r9
	andnq	%rax, %r9, %r11
	xorq	%rdx, %r11
	movq	%r11, 16(%rsp)                  # 8-byte Spill
	andnq	%rdx, %rsi, %rbp
	andnq	%r9, %rdx, %r14
	xorq	%rsi, %r14
	andnq	%rsi, %rcx, %r11
	xorq	%rax, %r11
	xorq	%rcx, %rbp
	andnq	%rcx, %rax, %r13
	xorq	%r9, %r13
	movq	%rdi, %rax
	addq	$12, %rax
	movq	%rax, 208(%rsp)                 # 8-byte Spill
	jb	.LBB0_1
# %bb.2:
	movq	232(%rsp), %rax                 # 8-byte Reload
	movq	48(%rsp), %rcx                  # 8-byte Reload
	movq	%rcx, (%rax)
	movq	136(%rsp), %rcx                 # 8-byte Reload
	movq	%rcx, 40(%rax)
	movq	8(%rsp), %rcx                   # 8-byte Reload
	movq	%rcx, 80(%rax)
	movq	120(%rsp), %rcx                 # 8-byte Reload
	movq	%rcx, 120(%rax)
	movq	%r11, 160(%rax)
	movq	104(%rsp), %rcx                 # 8-byte Reload
	movq	%rcx, 8(%rax)
	movq	(%rsp), %rcx                    # 8-byte Reload
	movq	%rcx, 48(%rax)
	movq	128(%rsp), %rcx                 # 8-byte Reload
	movq	%rcx, 88(%rax)
	movq	%r8, 128(%rax)
	movq	%rbp, 168(%rax)
	movq	176(%rsp), %rcx                 # 8-byte Reload
	movq	%rcx, 16(%rax)
	movq	80(%rsp), %rcx                  # 8-byte Reload
	movq	%rcx, 56(%rax)
	movq	%r15, 96(%rax)
	movq	64(%rsp), %rcx                  # 8-byte Reload
	movq	%rcx, 136(%rax)
	movq	%r14, 176(%rax)
	movq	72(%rsp), %rcx                  # 8-byte Reload
	movq	%rcx, 24(%rax)
	movq	144(%rsp), %rcx                 # 8-byte Reload
	movq	%rcx, 64(%rax)
	movq	32(%rsp), %rcx                  # 8-byte Reload
	movq	%rcx, 104(%rax)
	movq	%r10, 144(%rax)
	movq	16(%rsp), %rcx                  # 8-byte Reload
	movq	%rcx, 184(%rax)
	movq	152(%rsp), %rcx                 # 8-byte Reload
	movq	%rcx, 32(%rax)
	movq	24(%rsp), %rcx                  # 8-byte Reload
	movq	%rcx, 72(%rax)
	movq	112(%rsp), %rcx                 # 8-byte Reload
	movq	%rcx, 112(%rax)
	movq	%r12, 152(%rax)
	movq	%r13, 192(%rax)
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
