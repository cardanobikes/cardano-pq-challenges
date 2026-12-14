	.text
	.file	"unr.c"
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
	subq	$104, %rsp
	movq	%rdi, 96(%rsp)                  # 8-byte Spill
	movq	40(%rdi), %rax
	movq	%rax, -40(%rsp)                 # 8-byte Spill
	movq	(%rdi), %r15
	movq	8(%rdi), %rdx
	movq	%rdx, -32(%rsp)                 # 8-byte Spill
	xorq	%r15, %rax
	movq	80(%rdi), %rsi
	movq	%rsi, 24(%rsp)                  # 8-byte Spill
	movq	120(%rdi), %rcx
	movq	%rcx, 48(%rsp)                  # 8-byte Spill
	xorq	%rcx, %rsi
	xorq	%rax, %rsi
	movq	48(%rdi), %rbp
	movq	%rbp, %rax
	xorq	%rdx, %rax
	movq	88(%rdi), %rcx
	movq	%rcx, -104(%rsp)                # 8-byte Spill
	movq	128(%rdi), %rdx
	movq	%rdx, -16(%rsp)                 # 8-byte Spill
	xorq	%rdx, %rcx
	xorq	%rax, %rcx
	movq	16(%rdi), %rdx
	movq	%rdx, 16(%rsp)                  # 8-byte Spill
	movq	56(%rdi), %rax
	movq	%rax, -56(%rsp)                 # 8-byte Spill
	xorq	%rdx, %rax
	movq	96(%rdi), %r9
	movq	136(%rdi), %r8
	movq	%r8, -112(%rsp)                 # 8-byte Spill
	movq	%r9, %rdx
	xorq	%r8, %rdx
	xorq	%rax, %rdx
	movq	24(%rdi), %rax
	movq	%rax, -80(%rsp)                 # 8-byte Spill
	movq	64(%rdi), %r10
	movq	%r10, -24(%rsp)                 # 8-byte Spill
	xorq	%rax, %r10
	movq	104(%rdi), %rax
	movq	%rax, -88(%rsp)                 # 8-byte Spill
	movq	144(%rdi), %r8
	xorq	%r8, %rax
	xorq	%r10, %rax
	movq	32(%rdi), %r11
	movq	%r11, -128(%rsp)                # 8-byte Spill
	movq	72(%rdi), %r14
	movq	%r14, %r10
	xorq	%r11, %r10
	movq	112(%rdi), %r12
	movq	%r12, -96(%rsp)                 # 8-byte Spill
	movq	152(%rdi), %r11
	movq	%r11, -64(%rsp)                 # 8-byte Spill
	xorq	%r11, %r12
	xorq	%r10, %r12
	movq	160(%rdi), %r10
	movq	%r10, (%rsp)                    # 8-byte Spill
	xorq	%r10, %rsi
	movq	168(%rdi), %r10
	movq	%r10, -120(%rsp)                # 8-byte Spill
	xorq	%r10, %rcx
	movq	176(%rdi), %rbx
	xorq	%rbx, %rdx
	movq	184(%rdi), %r10
	movq	%r10, -72(%rsp)                 # 8-byte Spill
	xorq	%r10, %rax
	movq	192(%rdi), %rdi
	xorq	%rdi, %r12
	rorxq	$63, %rax, %r13
	xorq	%rcx, %r13
	rorxq	$63, %rcx, %r11
	xorq	%r12, %r11
	rorxq	$63, %r12, %r12
	xorq	%rdx, %r12
	rorxq	$63, %rdx, %r10
	xorq	%rsi, %r10
	rorxq	$63, %rsi, %rsi
	xorq	%rax, %rsi
	xorq	%r11, %r15
	xorq	%r10, %rbp
	rorxq	$20, %rbp, %rax
	xorq	%r13, %r9
	rorxq	$21, %r9, %rdx
	xorq	%r12, %r8
	rorxq	$43, %r8, %r8
	xorq	%rsi, %rdi
	rorxq	$50, %rdi, %rdi
	andnq	%r15, %rdi, %rcx
	xorq	%r8, %rcx
	movq	%rcx, 32(%rsp)                  # 8-byte Spill
	andnq	%r8, %rdx, %r9
	andnq	%rdi, %r8, %rcx
	xorq	%rdx, %rcx
	movq	%rcx, 56(%rsp)                  # 8-byte Spill
	andnq	%rdx, %rax, %rbp
	xorq	%r15, %rbp
	xorq	%rax, %r9
	movq	%r9, -8(%rsp)                   # 8-byte Spill
	andnq	%rax, %r15, %rax
	xorq	%rdi, %rax
	movq	%rax, 8(%rsp)                   # 8-byte Spill
	movq	-80(%rsp), %rax                 # 8-byte Reload
	xorq	%r12, %rax
	rorxq	$36, %rax, %rax
	xorq	%rsi, %r14
	rorxq	$44, %r14, %rdx
	movq	24(%rsp), %rcx                  # 8-byte Reload
	xorq	%r11, %rcx
	rorxq	$61, %rcx, %rdi
	movq	-16(%rsp), %rcx                 # 8-byte Reload
	xorq	%r10, %rcx
	rorxq	$19, %rcx, %r8
	xorq	%r13, %rbx
	rorxq	$3, %rbx, %r9
	andnq	%rax, %r9, %rcx
	xorq	%r8, %rcx
	movq	%rcx, 24(%rsp)                  # 8-byte Spill
	andnq	%r8, %rdi, %r15
	andnq	%r9, %r8, %rcx
	xorq	%rdi, %rcx
	movq	%rcx, -48(%rsp)                 # 8-byte Spill
	andnq	%rdi, %rdx, %rcx
	xorq	%rax, %rcx
	movq	%rcx, -80(%rsp)                 # 8-byte Spill
	xorq	%rdx, %r15
	andnq	%rdx, %rax, %rax
	xorq	%r9, %rax
	movq	%rax, -16(%rsp)                 # 8-byte Spill
	movq	-32(%rsp), %rax                 # 8-byte Reload
	xorq	%r10, %rax
	rorxq	$63, %rax, %rax
	movq	-56(%rsp), %rcx                 # 8-byte Reload
	xorq	%r13, %rcx
	rorxq	$58, %rcx, %rdx
	movq	-88(%rsp), %rcx                 # 8-byte Reload
	xorq	%r12, %rcx
	rorxq	$39, %rcx, %rdi
	movq	-64(%rsp), %rcx                 # 8-byte Reload
	xorq	%rsi, %rcx
	rorxq	$56, %rcx, %r8
	movq	(%rsp), %rcx                    # 8-byte Reload
	xorq	%r11, %rcx
	rorxq	$46, %rcx, %r9
	andnq	%rax, %r9, %rcx
	xorq	%r8, %rcx
	movq	%rcx, -64(%rsp)                 # 8-byte Spill
	andnq	%r8, %rdi, %rcx
	andnq	%r9, %r8, %rbx
	xorq	%rdi, %rbx
	andnq	%rdi, %rdx, %rdi
	xorq	%rax, %rdi
	movq	%rdi, -88(%rsp)                 # 8-byte Spill
	xorq	%rdx, %rcx
	movq	%rcx, -56(%rsp)                 # 8-byte Spill
	andnq	%rdx, %rax, %rax
	xorq	%r9, %rax
	movq	%rax, -32(%rsp)                 # 8-byte Spill
	movq	-128(%rsp), %rax                # 8-byte Reload
	xorq	%rsi, %rax
	rorxq	$37, %rax, %rcx
	movq	-40(%rsp), %rax                 # 8-byte Reload
	xorq	%r11, %rax
	rorxq	$28, %rax, %rdx
	movq	-104(%rsp), %rax                # 8-byte Reload
	xorq	%r10, %rax
	rorxq	$54, %rax, %rdi
	movq	-112(%rsp), %rax                # 8-byte Reload
	xorq	%r13, %rax
	rorxq	$49, %rax, %r8
	movq	-72(%rsp), %rax                 # 8-byte Reload
	xorq	%r12, %rax
	rorxq	$8, %rax, %rax
	andnq	%rcx, %rax, %r9
	xorq	%r8, %r9
	andnq	%r8, %rdi, %r14
	andnq	%rax, %r8, %r8
	xorq	%rdi, %r8
	movq	%r8, -112(%rsp)                 # 8-byte Spill
	andnq	%rdi, %rdx, %rdi
	xorq	%rcx, %rdi
	movq	%rdi, %r8
	movq	%rdi, (%rsp)                    # 8-byte Spill
	xorq	%rdx, %r14
	andnq	%rdx, %rcx, %rcx
	xorq	%rax, %rcx
	movq	%rcx, -104(%rsp)                # 8-byte Spill
	xorq	16(%rsp), %r13                  # 8-byte Folded Reload
	xorq	-24(%rsp), %r12                 # 8-byte Folded Reload
	xorq	-96(%rsp), %rsi                 # 8-byte Folded Reload
	xorq	48(%rsp), %r11                  # 8-byte Folded Reload
	xorq	-120(%rsp), %r10                # 8-byte Folded Reload
	rorxq	$2, %r13, %rax
	rorxq	$9, %r12, %rcx
	rorxq	$25, %rsi, %rdx
	rorxq	$23, %r11, %rsi
	rorxq	$62, %r10, %rdi
	andnq	%rax, %rdi, %r10
	xorq	%rsi, %r10
	movq	%r10, %r11
	movq	%r10, -72(%rsp)                 # 8-byte Spill
	andnq	%rsi, %rdx, %r10
	andnq	%rdi, %rsi, %r12
	xorq	%rdx, %r12
	andnq	%rdx, %rcx, %rdx
	xorq	%rax, %rdx
	movq	%rdx, %rsi
	movq	%rdx, -128(%rsp)                # 8-byte Spill
	xorq	%rcx, %r10
	movq	%r10, 40(%rsp)                  # 8-byte Spill
	andnq	%rcx, %rax, %rax
	xorq	%rdi, %rax
	xorq	$1, %rbp
	movq	-80(%rsp), %rdx                 # 8-byte Reload
	xorq	%r8, %rdx
	xorq	%rbp, %rdx
	movq	-88(%rsp), %rcx                 # 8-byte Reload
	xorq	%rsi, %rcx
	xorq	%rdx, %rcx
	movq	%r15, %rsi
	xorq	%r14, %rsi
	movq	%r10, %rdx
	xorq	-8(%rsp), %rdx                  # 8-byte Folded Reload
	xorq	%rsi, %rdx
	movq	%rbx, %rdi
	xorq	-48(%rsp), %rdi                 # 8-byte Folded Reload
	movq	%r12, %rsi
	xorq	56(%rsp), %rsi                  # 8-byte Folded Reload
	xorq	%rdi, %rsi
	movq	32(%rsp), %rdi                  # 8-byte Reload
	xorq	%r11, %rdi
	movq	-64(%rsp), %r10                 # 8-byte Reload
	xorq	24(%rsp), %r10                  # 8-byte Folded Reload
	xorq	%rdi, %r10
	movq	-32(%rsp), %rdi                 # 8-byte Reload
	xorq	8(%rsp), %rdi                   # 8-byte Folded Reload
	movq	-104(%rsp), %r11                # 8-byte Reload
	xorq	-16(%rsp), %r11                 # 8-byte Folded Reload
	xorq	%rdi, %r11
	xorq	-56(%rsp), %rdx                 # 8-byte Folded Reload
	xorq	-112(%rsp), %rsi                # 8-byte Folded Reload
	xorq	%r9, %r10
	xorq	%rax, %r11
	rorxq	$63, %r10, %rdi
	xorq	%rdx, %rdi
	rorxq	$63, %rdx, %r8
	xorq	%r11, %r8
	rorxq	$63, %r11, %rdx
	xorq	%rsi, %rdx
	rorxq	$63, %rsi, %rsi
	xorq	%rcx, %rsi
	rorxq	$63, %rcx, %rcx
	xorq	%r10, %rcx
	xorq	%r8, %rbp
	xorq	%rsi, %r15
	rorxq	$20, %r15, %r10
	xorq	%rdi, %rbx
	rorxq	$21, %rbx, %r11
	xorq	%rdx, %r9
	rorxq	$43, %r9, %r9
	xorq	%rcx, %rax
	rorxq	$50, %rax, %rax
	andnq	%rbp, %rax, %rbx
	xorq	%r9, %rbx
	movq	%rbx, -24(%rsp)                 # 8-byte Spill
	andnq	%r9, %r11, %rbx
	andnq	%rax, %r9, %r9
	xorq	%r11, %r9
	movq	%r9, 48(%rsp)                   # 8-byte Spill
	andnq	%r11, %r10, %r13
	xorq	%rbp, %r13
	xorq	%r10, %rbx
	movq	%rbx, -40(%rsp)                 # 8-byte Spill
	andnq	%r10, %rbp, %r9
	xorq	%rax, %r9
	movq	%r9, 16(%rsp)                   # 8-byte Spill
	movq	32(%rsp), %rax                  # 8-byte Reload
	xorq	%rdx, %rax
	rorxq	$36, %rax, %rax
	movq	-16(%rsp), %r9                  # 8-byte Reload
	xorq	%rcx, %r9
	rorxq	$44, %r9, %r9
	movq	-88(%rsp), %r10                 # 8-byte Reload
	xorq	%r8, %r10
	rorxq	$61, %r10, %r10
	xorq	%rsi, %r14
	rorxq	$19, %r14, %rbx
	xorq	%rdi, %r12
	rorxq	$3, %r12, %r14
	andnq	%rax, %r14, %r15
	xorq	%rbx, %r15
	movq	%r15, 32(%rsp)                  # 8-byte Spill
	andnq	%rbx, %r10, %r11
	andnq	%r14, %rbx, %rbx
	xorq	%r10, %rbx
	movq	%rbx, -88(%rsp)                 # 8-byte Spill
	andnq	%r10, %r9, %r10
	xorq	%rax, %r10
	movq	%r10, -16(%rsp)                 # 8-byte Spill
	xorq	%r9, %r11
	movq	%r11, -96(%rsp)                 # 8-byte Spill
	andnq	%r9, %rax, %rax
	xorq	%r14, %rax
	movq	%rax, -120(%rsp)                # 8-byte Spill
	movq	-8(%rsp), %rax                  # 8-byte Reload
	xorq	%rsi, %rax
	rorxq	$63, %rax, %rax
	movq	-48(%rsp), %r9                  # 8-byte Reload
	xorq	%rdi, %r9
	rorxq	$58, %r9, %r9
	movq	-64(%rsp), %r10                 # 8-byte Reload
	xorq	%rdx, %r10
	rorxq	$39, %r10, %rbx
	movq	-104(%rsp), %r10                # 8-byte Reload
	xorq	%rcx, %r10
	rorxq	$56, %r10, %r10
	movq	-128(%rsp), %r11                # 8-byte Reload
	xorq	%r8, %r11
	rorxq	$46, %r11, %r14
	andnq	%rax, %r14, %r15
	xorq	%r10, %r15
	movq	%r15, -104(%rsp)                # 8-byte Spill
	andnq	%r10, %rbx, %r15
	andnq	%r14, %r10, %r11
	xorq	%rbx, %r11
	andnq	%rbx, %r9, %r10
	xorq	%rax, %r10
	movq	%r10, -128(%rsp)                # 8-byte Spill
	xorq	%r9, %r15
	movq	%r15, -48(%rsp)                 # 8-byte Spill
	andnq	%r9, %rax, %rax
	xorq	%r14, %rax
	movq	%rax, -8(%rsp)                  # 8-byte Spill
	movq	8(%rsp), %rax                   # 8-byte Reload
	xorq	%rcx, %rax
	rorxq	$37, %rax, %rax
	movq	-80(%rsp), %r9                  # 8-byte Reload
	xorq	%r8, %r9
	rorxq	$28, %r9, %rbx
	movq	-56(%rsp), %r9                  # 8-byte Reload
	xorq	%rsi, %r9
	rorxq	$54, %r9, %r14
	movq	-112(%rsp), %r9                 # 8-byte Reload
	xorq	%rdi, %r9
	rorxq	$49, %r9, %r15
	movq	-72(%rsp), %r9                  # 8-byte Reload
	xorq	%rdx, %r9
	rorxq	$8, %r9, %r12
	andnq	%rax, %r12, %r9
	xorq	%r15, %r9
	andnq	%r15, %r14, %rbp
	andnq	%r12, %r15, %r15
	xorq	%r14, %r15
	movq	%r15, -112(%rsp)                # 8-byte Spill
	andnq	%r14, %rbx, %r14
	xorq	%rax, %r14
	movq	%r14, 64(%rsp)                  # 8-byte Spill
	xorq	%rbx, %rbp
	movq	%rbp, -80(%rsp)                 # 8-byte Spill
	andnq	%rbx, %rax, %rax
	xorq	%r12, %rax
	movq	%rax, -72(%rsp)                 # 8-byte Spill
	xorq	56(%rsp), %rdi                  # 8-byte Folded Reload
	xorq	24(%rsp), %rdx                  # 8-byte Folded Reload
	xorq	-32(%rsp), %rcx                 # 8-byte Folded Reload
	xorq	(%rsp), %r8                     # 8-byte Folded Reload
	xorq	40(%rsp), %rsi                  # 8-byte Folded Reload
	rorxq	$2, %rdi, %rax
	rorxq	$9, %rdx, %rdx
	rorxq	$25, %rcx, %rcx
	rorxq	$23, %r8, %rdi
	rorxq	$62, %rsi, %rsi
	andnq	%rax, %rsi, %r10
	xorq	%rdi, %r10
	movq	%r10, 40(%rsp)                  # 8-byte Spill
	andnq	%rdi, %rcx, %r15
	andnq	%rsi, %rdi, %r8
	xorq	%rcx, %r8
	andnq	%rcx, %rdx, %rbx
	xorq	%rax, %rbx
	xorq	%rdx, %r15
	movq	%r15, %rdi
	movq	%r15, 72(%rsp)                  # 8-byte Spill
	andnq	%rdx, %rax, %rdx
	xorq	%rsi, %rdx
	xorq	$32898, %r13                    # imm = 0x8082
	movq	-16(%rsp), %rax                 # 8-byte Reload
	xorq	-128(%rsp), %rax                # 8-byte Folded Reload
	xorq	%r13, %rax
	movq	%r14, %r15
	xorq	%rbx, %r15
	xorq	%rax, %r15
	movq	-40(%rsp), %rax                 # 8-byte Reload
	xorq	-96(%rsp), %rax                 # 8-byte Folded Reload
	movq	-48(%rsp), %rcx                 # 8-byte Reload
	xorq	%rbp, %rcx
	xorq	%rax, %rcx
	movq	48(%rsp), %rax                  # 8-byte Reload
	xorq	-88(%rsp), %rax                 # 8-byte Folded Reload
	movq	%r11, %r12
	xorq	-112(%rsp), %r12                # 8-byte Folded Reload
	xorq	%rax, %r12
	movq	32(%rsp), %rsi                  # 8-byte Reload
	xorq	-24(%rsp), %rsi                 # 8-byte Folded Reload
	movq	-104(%rsp), %rax                # 8-byte Reload
	xorq	%r9, %rax
	xorq	%rsi, %rax
	movq	16(%rsp), %rsi                  # 8-byte Reload
	xorq	-120(%rsp), %rsi                # 8-byte Folded Reload
	movq	-8(%rsp), %r14                  # 8-byte Reload
	xorq	-72(%rsp), %r14                 # 8-byte Folded Reload
	xorq	%rsi, %r14
	xorq	%rdi, %rcx
	xorq	%r8, %r12
	xorq	%r10, %rax
	xorq	%rdx, %r14
	rorxq	$63, %rax, %rdi
	xorq	%rcx, %rdi
	rorxq	$63, %rcx, %rsi
	xorq	%r14, %rsi
	rorxq	$63, %r14, %r14
	xorq	%r12, %r14
	rorxq	$63, %r12, %rcx
	xorq	%r15, %rcx
	rorxq	$63, %r15, %r15
	xorq	%rax, %r15
	xorq	%rsi, %r13
	movq	-96(%rsp), %rax                 # 8-byte Reload
	xorq	%rcx, %rax
	rorxq	$20, %rax, %rax
	xorq	%rdi, %r11
	rorxq	$21, %r11, %r10
	movabsq	$-9223372036854775680, %r12     # imm = 0x8000000000000080
	addq	$32778, %r12                    # imm = 0x800A
	xorq	%r13, %r12
	andnq	%r10, %rax, %rbp
	xorq	%rbp, %r12
	movq	%r12, -96(%rsp)                 # 8-byte Spill
	xorq	%r14, %r9
	rorxq	$43, %r9, %r9
	xorq	%r15, %rdx
	rorxq	$50, %rdx, %rdx
	andnq	%rdx, %r9, %r12
	xorq	%r10, %r12
	movq	%r12, 56(%rsp)                  # 8-byte Spill
	andnq	%r9, %r10, %r10
	andnq	%r13, %rdx, %r12
	xorq	%r9, %r12
	movq	%r12, -64(%rsp)                 # 8-byte Spill
	xorq	%rax, %r10
	movq	%r10, -56(%rsp)                 # 8-byte Spill
	andnq	%rax, %r13, %rax
	xorq	%rdx, %rax
	movq	%rax, 8(%rsp)                   # 8-byte Spill
	movq	-24(%rsp), %rax                 # 8-byte Reload
	xorq	%r14, %rax
	rorxq	$36, %rax, %rax
	movq	-120(%rsp), %rdx                # 8-byte Reload
	xorq	%r15, %rdx
	rorxq	$44, %rdx, %rdx
	movq	-128(%rsp), %r9                 # 8-byte Reload
	xorq	%rsi, %r9
	rorxq	$61, %r9, %r9
	movq	-80(%rsp), %r10                 # 8-byte Reload
	xorq	%rcx, %r10
	rorxq	$19, %r10, %r10
	xorq	%rdi, %r8
	rorxq	$3, %r8, %r8
	andnq	%rax, %r8, %r11
	xorq	%r10, %r11
	movq	%r11, 24(%rsp)                  # 8-byte Spill
	andnq	%r10, %r9, %r11
	andnq	%r8, %r10, %r10
	xorq	%r9, %r10
	movq	%r10, -24(%rsp)                 # 8-byte Spill
	andnq	%r9, %rdx, %r9
	xorq	%rax, %r9
	movq	%r9, -80(%rsp)                  # 8-byte Spill
	xorq	%rdx, %r11
	movq	%r11, (%rsp)                    # 8-byte Spill
	andnq	%rdx, %rax, %rax
	xorq	%r8, %rax
	movq	%rax, -120(%rsp)                # 8-byte Spill
	movq	-40(%rsp), %rax                 # 8-byte Reload
	xorq	%rcx, %rax
	rorxq	$63, %rax, %rax
	movq	-88(%rsp), %rdx                 # 8-byte Reload
	xorq	%rdi, %rdx
	rorxq	$58, %rdx, %rdx
	movq	-104(%rsp), %r8                 # 8-byte Reload
	xorq	%r14, %r8
	rorxq	$39, %r8, %r8
	movq	-72(%rsp), %r9                  # 8-byte Reload
	xorq	%r15, %r9
	rorxq	$56, %r9, %r9
	xorq	%rsi, %rbx
	rorxq	$46, %rbx, %r10
	andnq	%rax, %r10, %r11
	xorq	%r9, %r11
	movq	%r11, -104(%rsp)                # 8-byte Spill
	andnq	%r9, %r8, %r11
	andnq	%r10, %r9, %r9
	xorq	%r8, %r9
	andnq	%r8, %rdx, %r8
	xorq	%rax, %r8
	movq	%r8, -128(%rsp)                 # 8-byte Spill
	xorq	%rdx, %r11
	movq	%r11, -40(%rsp)                 # 8-byte Spill
	andnq	%rdx, %rax, %rax
	xorq	%r10, %rax
	movq	%rax, -32(%rsp)                 # 8-byte Spill
	movq	16(%rsp), %rax                  # 8-byte Reload
	xorq	%r15, %rax
	rorxq	$37, %rax, %rax
	movq	-16(%rsp), %rdx                 # 8-byte Reload
	xorq	%rsi, %rdx
	rorxq	$28, %rdx, %rdx
	movq	-48(%rsp), %r8                  # 8-byte Reload
	xorq	%rcx, %r8
	rorxq	$54, %r8, %r8
	movq	-112(%rsp), %r10                # 8-byte Reload
	xorq	%rdi, %r10
	rorxq	$49, %r10, %r10
	movq	40(%rsp), %r11                  # 8-byte Reload
	xorq	%r14, %r11
	rorxq	$8, %r11, %rbx
	andnq	%rax, %rbx, %r13
	xorq	%r10, %r13
	andnq	%r10, %r8, %r11
	andnq	%rbx, %r10, %r10
	xorq	%r8, %r10
	movq	%r10, -112(%rsp)                # 8-byte Spill
	andnq	%r8, %rdx, %r8
	xorq	%rax, %r8
	movq	%r8, 40(%rsp)                   # 8-byte Spill
	xorq	%rdx, %r11
	andnq	%rdx, %rax, %rax
	xorq	%rbx, %rax
	movq	%rax, -72(%rsp)                 # 8-byte Spill
	xorq	48(%rsp), %rdi                  # 8-byte Folded Reload
	xorq	32(%rsp), %r14                  # 8-byte Folded Reload
	xorq	-8(%rsp), %r15                  # 8-byte Folded Reload
	xorq	64(%rsp), %rsi                  # 8-byte Folded Reload
	xorq	72(%rsp), %rcx                  # 8-byte Folded Reload
	rorxq	$2, %rdi, %rax
	rorxq	$9, %r14, %rdx
	rorxq	$25, %r15, %rdi
	rorxq	$23, %rsi, %rsi
	rorxq	$62, %rcx, %rcx
	andnq	%rax, %rcx, %r10
	xorq	%rsi, %r10
	movq	%r10, %r14
	movq	%r10, 64(%rsp)                  # 8-byte Spill
	andnq	%rsi, %rdi, %r10
	andnq	%rcx, %rsi, %r12
	xorq	%rdi, %r12
	andnq	%rdi, %rdx, %rbp
	xorq	%rax, %rbp
	xorq	%rdx, %r10
	movq	%r10, %rbx
	movq	%r10, 72(%rsp)                  # 8-byte Spill
	andnq	%rdx, %rax, %rsi
	xorq	%rcx, %rsi
	movq	-96(%rsp), %rax                 # 8-byte Reload
	xorq	-80(%rsp), %rax                 # 8-byte Folded Reload
	movq	-128(%rsp), %r10                # 8-byte Reload
	xorq	%r8, %r10
	xorq	%rax, %r10
	movq	-56(%rsp), %rax                 # 8-byte Reload
	xorq	(%rsp), %rax                    # 8-byte Folded Reload
	movq	-40(%rsp), %rcx                 # 8-byte Reload
	xorq	%r11, %rcx
	xorq	%rax, %rcx
	movq	56(%rsp), %rax                  # 8-byte Reload
	xorq	-24(%rsp), %rax                 # 8-byte Folded Reload
	movq	%r9, %r15
	xorq	-112(%rsp), %r15                # 8-byte Folded Reload
	xorq	%rax, %r15
	movq	-64(%rsp), %rdx                 # 8-byte Reload
	xorq	24(%rsp), %rdx                  # 8-byte Folded Reload
	movq	-104(%rsp), %rax                # 8-byte Reload
	xorq	%r13, %rax
	xorq	%rdx, %rax
	movq	8(%rsp), %rdx                   # 8-byte Reload
	xorq	-120(%rsp), %rdx                # 8-byte Folded Reload
	movq	-32(%rsp), %rdi                 # 8-byte Reload
	xorq	-72(%rsp), %rdi                 # 8-byte Folded Reload
	xorq	%rdx, %rdi
	xorq	%rbp, %r10
	xorq	%rbx, %rcx
	xorq	%r12, %r15
	xorq	%r14, %rax
	xorq	%rsi, %rdi
	rorxq	$63, %rax, %rbx
	xorq	%rcx, %rbx
	rorxq	$63, %rcx, %r14
	xorq	%rdi, %r14
	rorxq	$63, %rdi, %rdi
	xorq	%r15, %rdi
	rorxq	$63, %r15, %r8
	xorq	%r10, %r8
	rorxq	$63, %r10, %r10
	xorq	%rax, %r10
	movq	-96(%rsp), %r15                 # 8-byte Reload
	xorq	%r14, %r15
	movq	(%rsp), %rax                    # 8-byte Reload
	xorq	%r8, %rax
	rorxq	$20, %rax, %rdx
	xorq	%rbx, %r9
	rorxq	$21, %r9, %r9
	movabsq	$-9223372034707259263, %rcx     # imm = 0x8000000080008081
	addq	$-129, %rcx
	xorq	%r15, %rcx
	movq	%r15, %rax
	andnq	%r9, %rdx, %r15
	xorq	%r15, %rcx
	movq	%rcx, 48(%rsp)                  # 8-byte Spill
	xorq	%rdi, %r13
	rorxq	$43, %r13, %r15
	xorq	%r10, %rsi
	rorxq	$50, %rsi, %rsi
	andnq	%rsi, %r15, %rcx
	xorq	%r9, %rcx
	movq	%rcx, 32(%rsp)                  # 8-byte Spill
	andnq	%r15, %r9, %rcx
	andnq	%rax, %rsi, %r9
	xorq	%r15, %r9
	movq	%r9, -88(%rsp)                  # 8-byte Spill
	xorq	%rdx, %rcx
	movq	%rcx, -48(%rsp)                 # 8-byte Spill
	andnq	%rdx, %rax, %rax
	xorq	%rsi, %rax
	movq	%rax, -16(%rsp)                 # 8-byte Spill
	movq	-64(%rsp), %rax                 # 8-byte Reload
	xorq	%rdi, %rax
	rorxq	$36, %rax, %rax
	movq	-120(%rsp), %rcx                # 8-byte Reload
	xorq	%r10, %rcx
	rorxq	$44, %rcx, %rsi
	movq	-128(%rsp), %rcx                # 8-byte Reload
	xorq	%r14, %rcx
	rorxq	$61, %rcx, %r9
	xorq	%r8, %r11
	rorxq	$19, %r11, %r11
	xorq	%rbx, %r12
	rorxq	$3, %r12, %r15
	andnq	%rax, %r15, %rcx
	xorq	%r11, %rcx
	movq	%rcx, 16(%rsp)                  # 8-byte Spill
	andnq	%r11, %r9, %rdx
	andnq	%r15, %r11, %rcx
	xorq	%r9, %rcx
	movq	%rcx, -64(%rsp)                 # 8-byte Spill
	andnq	%r9, %rsi, %rcx
	xorq	%rax, %rcx
	movq	%rcx, -8(%rsp)                  # 8-byte Spill
	xorq	%rsi, %rdx
	movq	%rdx, (%rsp)                    # 8-byte Spill
	andnq	%rsi, %rax, %rax
	xorq	%r15, %rax
	movq	%rax, -120(%rsp)                # 8-byte Spill
	movq	-56(%rsp), %rax                 # 8-byte Reload
	xorq	%r8, %rax
	rorxq	$63, %rax, %rax
	movq	-24(%rsp), %rcx                 # 8-byte Reload
	xorq	%rbx, %rcx
	rorxq	$58, %rcx, %rsi
	movq	-104(%rsp), %rcx                # 8-byte Reload
	xorq	%rdi, %rcx
	rorxq	$39, %rcx, %r9
	movq	-72(%rsp), %rcx                 # 8-byte Reload
	xorq	%r10, %rcx
	rorxq	$56, %rcx, %r11
	xorq	%r14, %rbp
	rorxq	$46, %rbp, %r15
	andnq	%rax, %r15, %rcx
	xorq	%r11, %rcx
	movq	%rcx, -104(%rsp)                # 8-byte Spill
	andnq	%r11, %r9, %rcx
	andnq	%r15, %r11, %r12
	xorq	%r9, %r12
	andnq	%r9, %rsi, %rdx
	xorq	%rax, %rdx
	movq	%rdx, -128(%rsp)                # 8-byte Spill
	xorq	%rsi, %rcx
	movq	%rcx, -96(%rsp)                 # 8-byte Spill
	andnq	%rsi, %rax, %rax
	xorq	%r15, %rax
	movq	%rax, -24(%rsp)                 # 8-byte Spill
	movq	8(%rsp), %rax                   # 8-byte Reload
	xorq	%r10, %rax
	rorxq	$37, %rax, %rcx
	movq	-80(%rsp), %rax                 # 8-byte Reload
	xorq	%r14, %rax
	rorxq	$28, %rax, %rsi
	movq	-40(%rsp), %rax                 # 8-byte Reload
	xorq	%r8, %rax
	rorxq	$54, %rax, %r9
	movq	-112(%rsp), %rax                # 8-byte Reload
	xorq	%rbx, %rax
	rorxq	$49, %rax, %r15
	movq	64(%rsp), %rax                  # 8-byte Reload
	xorq	%rdi, %rax
	rorxq	$8, %rax, %rax
	andnq	%rcx, %rax, %r11
	xorq	%r15, %r11
	andnq	%r15, %r9, %r13
	andnq	%rax, %r15, %rdx
	xorq	%r9, %rdx
	movq	%rdx, -72(%rsp)                 # 8-byte Spill
	andnq	%r9, %rsi, %rdx
	xorq	%rcx, %rdx
	movq	%rdx, %r9
	movq	%rdx, 64(%rsp)                  # 8-byte Spill
	xorq	%rsi, %r13
	movq	%r13, -40(%rsp)                 # 8-byte Spill
	andnq	%rsi, %rcx, %rcx
	xorq	%rax, %rcx
	movq	%rcx, -80(%rsp)                 # 8-byte Spill
	xorq	56(%rsp), %rbx                  # 8-byte Folded Reload
	xorq	24(%rsp), %rdi                  # 8-byte Folded Reload
	xorq	-32(%rsp), %r10                 # 8-byte Folded Reload
	xorq	40(%rsp), %r14                  # 8-byte Folded Reload
	xorq	72(%rsp), %r8                   # 8-byte Folded Reload
	rorxq	$2, %rbx, %rax
	rorxq	$9, %rdi, %rcx
	rorxq	$25, %r10, %rsi
	rorxq	$23, %r14, %rdi
	rorxq	$62, %r8, %rdx
	andnq	%rax, %rdx, %r15
	xorq	%rdi, %r15
	movq	%r15, 72(%rsp)                  # 8-byte Spill
	andnq	%rdi, %rsi, %r8
	andnq	%rdx, %rdi, %r10
	xorq	%rsi, %r10
	andnq	%rsi, %rcx, %rbp
	xorq	%rax, %rbp
	xorq	%rcx, %r8
	movq	%r8, %r14
	movq	%r8, 40(%rsp)                   # 8-byte Spill
	andnq	%rcx, %rax, %rdi
	xorq	%rdx, %rdi
	movq	48(%rsp), %rax                  # 8-byte Reload
	xorq	-8(%rsp), %rax                  # 8-byte Folded Reload
	movq	-128(%rsp), %rcx                # 8-byte Reload
	xorq	%r9, %rcx
	xorq	%rax, %rcx
	movq	-48(%rsp), %rax                 # 8-byte Reload
	xorq	(%rsp), %rax                    # 8-byte Folded Reload
	movq	-96(%rsp), %rdx                 # 8-byte Reload
	xorq	%r13, %rdx
	xorq	%rax, %rdx
	movq	32(%rsp), %rax                  # 8-byte Reload
	xorq	-64(%rsp), %rax                 # 8-byte Folded Reload
	movq	%r12, %rsi
	xorq	-72(%rsp), %rsi                 # 8-byte Folded Reload
	xorq	%rax, %rsi
	movq	-88(%rsp), %r8                  # 8-byte Reload
	xorq	16(%rsp), %r8                   # 8-byte Folded Reload
	movq	-104(%rsp), %rax                # 8-byte Reload
	xorq	%r11, %rax
	xorq	%r8, %rax
	movq	-16(%rsp), %r8                  # 8-byte Reload
	xorq	-120(%rsp), %r8                 # 8-byte Folded Reload
	movq	-24(%rsp), %rbx                 # 8-byte Reload
	xorq	-80(%rsp), %rbx                 # 8-byte Folded Reload
	xorq	%r8, %rbx
	xorq	%rbp, %rcx
	xorq	%r14, %rdx
	xorq	%r10, %rsi
	xorq	%r15, %rax
	xorq	%rdi, %rbx
	rorxq	$63, %rax, %r13
	xorq	%rdx, %r13
	rorxq	$63, %rdx, %r14
	xorq	%rbx, %r14
	rorxq	$63, %rbx, %r9
	xorq	%rsi, %r9
	rorxq	$63, %rsi, %r8
	xorq	%rcx, %r8
	rorxq	$63, %rcx, %rsi
	xorq	%rax, %rsi
	movq	48(%rsp), %rdx                  # 8-byte Reload
	xorq	%r14, %rdx
	movq	(%rsp), %rax                    # 8-byte Reload
	xorq	%r8, %rax
	rorxq	$20, %rax, %rcx
	xorq	%r13, %r12
	rorxq	$21, %r12, %rbx
	xorq	%r9, %r11
	rorxq	$43, %r11, %r11
	xorq	%rsi, %rdi
	rorxq	$50, %rdi, %rdi
	andnq	%rdx, %rdi, %rax
	xorq	%r11, %rax
	movq	%rax, -32(%rsp)                 # 8-byte Spill
	andnq	%r11, %rbx, %rax
	andnq	%rdi, %r11, %r11
	xorq	%rbx, %r11
	movq	%r11, 48(%rsp)                  # 8-byte Spill
	andnq	%rbx, %rcx, %rbx
	xorq	%rdx, %rbx
	movq	%rbx, (%rsp)                    # 8-byte Spill
	xorq	%rcx, %rax
	movq	%rax, -56(%rsp)                 # 8-byte Spill
	andnq	%rcx, %rdx, %rax
	xorq	%rdi, %rax
	movq	%rax, 8(%rsp)                   # 8-byte Spill
	movq	-88(%rsp), %rax                 # 8-byte Reload
	xorq	%r9, %rax
	rorxq	$36, %rax, %rax
	movq	-120(%rsp), %rcx                # 8-byte Reload
	xorq	%rsi, %rcx
	rorxq	$44, %rcx, %rdi
	movq	-128(%rsp), %rcx                # 8-byte Reload
	xorq	%r14, %rcx
	rorxq	$61, %rcx, %r11
	movq	-40(%rsp), %rcx                 # 8-byte Reload
	xorq	%r8, %rcx
	rorxq	$19, %rcx, %rbx
	xorq	%r13, %r10
	rorxq	$3, %r10, %r10
	andnq	%rax, %r10, %r12
	xorq	%rbx, %r12
	movq	%r12, 24(%rsp)                  # 8-byte Spill
	andnq	%rbx, %r11, %rdx
	andnq	%r10, %rbx, %rcx
	xorq	%r11, %rcx
	movq	%rcx, -88(%rsp)                 # 8-byte Spill
	andnq	%r11, %rdi, %rcx
	xorq	%rax, %rcx
	movq	%rcx, -40(%rsp)                 # 8-byte Spill
	xorq	%rdi, %rdx
	movq	%rdx, 56(%rsp)                  # 8-byte Spill
	andnq	%rdi, %rax, %rax
	xorq	%r10, %rax
	movq	%rax, -112(%rsp)                # 8-byte Spill
	movq	-48(%rsp), %rax                 # 8-byte Reload
	xorq	%r8, %rax
	rorxq	$63, %rax, %rax
	movq	-64(%rsp), %rcx                 # 8-byte Reload
	xorq	%r13, %rcx
	rorxq	$58, %rcx, %rdi
	movq	-104(%rsp), %rcx                # 8-byte Reload
	xorq	%r9, %rcx
	rorxq	$39, %rcx, %r11
	movq	-80(%rsp), %rcx                 # 8-byte Reload
	xorq	%rsi, %rcx
	rorxq	$56, %rcx, %r10
	xorq	%r14, %rbp
	rorxq	$46, %rbp, %rbx
	andnq	%rax, %rbx, %rcx
	xorq	%r10, %rcx
	movq	%rcx, -64(%rsp)                 # 8-byte Spill
	andnq	%r10, %r11, %rcx
	andnq	%rbx, %r10, %r10
	xorq	%r11, %r10
	andnq	%r11, %rdi, %rdx
	xorq	%rax, %rdx
	movq	%rdx, -120(%rsp)                # 8-byte Spill
	xorq	%rdi, %rcx
	movq	%rcx, -48(%rsp)                 # 8-byte Spill
	andnq	%rdi, %rax, %rax
	xorq	%rbx, %rax
	movq	%rax, -80(%rsp)                 # 8-byte Spill
	movq	-16(%rsp), %rax                 # 8-byte Reload
	xorq	%rsi, %rax
	rorxq	$37, %rax, %rax
	movq	-8(%rsp), %rcx                  # 8-byte Reload
	xorq	%r14, %rcx
	rorxq	$28, %rcx, %rdi
	movq	-96(%rsp), %rcx                 # 8-byte Reload
	xorq	%r8, %rcx
	rorxq	$54, %rcx, %r15
	movq	-72(%rsp), %rcx                 # 8-byte Reload
	xorq	%r13, %rcx
	rorxq	$49, %rcx, %r12
	movq	72(%rsp), %rcx                  # 8-byte Reload
	xorq	%r9, %rcx
	rorxq	$8, %rcx, %rbp
	andnq	%rax, %rbp, %rbx
	xorq	%r12, %rbx
	andnq	%r12, %r15, %rdx
	andnq	%rbp, %r12, %rcx
	xorq	%r15, %rcx
	movq	%rcx, -104(%rsp)                # 8-byte Spill
	andnq	%r15, %rdi, %rcx
	xorq	%rax, %rcx
	movq	%rcx, %r15
	movq	%rcx, -72(%rsp)                 # 8-byte Spill
	xorq	%rdi, %rdx
	movq	%rdx, %r12
	movq	%rdx, -8(%rsp)                  # 8-byte Spill
	andnq	%rdi, %rax, %rax
	xorq	%rbp, %rax
	movq	%rax, -96(%rsp)                 # 8-byte Spill
	xorq	32(%rsp), %r13                  # 8-byte Folded Reload
	xorq	16(%rsp), %r9                   # 8-byte Folded Reload
	xorq	-24(%rsp), %rsi                 # 8-byte Folded Reload
	xorq	64(%rsp), %r14                  # 8-byte Folded Reload
	xorq	40(%rsp), %r8                   # 8-byte Folded Reload
	rorxq	$2, %r13, %rax
	rorxq	$9, %r9, %rdx
	rorxq	$25, %rsi, %rcx
	rorxq	$23, %r14, %rdi
	rorxq	$62, %r8, %rsi
	andnq	%rax, %rsi, %r8
	xorq	%rdi, %r8
	movq	%r8, %rbp
	movq	%r8, 64(%rsp)                   # 8-byte Spill
	andnq	%rdi, %rcx, %r9
	andnq	%rsi, %rdi, %r8
	xorq	%rcx, %r8
	andnq	%rcx, %rdx, %r11
	xorq	%rax, %r11
	xorq	%rdx, %r9
	movq	%r9, %r14
	movq	%r9, 40(%rsp)                   # 8-byte Spill
	andnq	%rdx, %rax, %rdi
	xorq	%rsi, %rdi
	movq	(%rsp), %r13                    # 8-byte Reload
	xorq	$32907, %r13                    # imm = 0x808B
	movq	-40(%rsp), %rcx                 # 8-byte Reload
	xorq	-120(%rsp), %rcx                # 8-byte Folded Reload
	xorq	%r13, %rcx
	movq	%r15, %rdx
	xorq	%r11, %rdx
	xorq	%rcx, %rdx
	movq	-56(%rsp), %rsi                 # 8-byte Reload
	xorq	56(%rsp), %rsi                  # 8-byte Folded Reload
	movq	-48(%rsp), %rcx                 # 8-byte Reload
	xorq	%r12, %rcx
	xorq	%rsi, %rcx
	movq	48(%rsp), %rsi                  # 8-byte Reload
	xorq	-88(%rsp), %rsi                 # 8-byte Folded Reload
	movq	%r10, %r12
	xorq	-104(%rsp), %r12                # 8-byte Folded Reload
	xorq	%rsi, %r12
	movq	-32(%rsp), %rsi                 # 8-byte Reload
	xorq	24(%rsp), %rsi                  # 8-byte Folded Reload
	movq	-64(%rsp), %r9                  # 8-byte Reload
	xorq	%rbx, %r9
	xorq	%rsi, %r9
	movq	8(%rsp), %rsi                   # 8-byte Reload
	xorq	-112(%rsp), %rsi                # 8-byte Folded Reload
	movq	-80(%rsp), %rax                 # 8-byte Reload
	xorq	-96(%rsp), %rax                 # 8-byte Folded Reload
	xorq	%rsi, %rax
	xorq	%r14, %rcx
	xorq	%r8, %r12
	xorq	%rbp, %r9
	xorq	%rdi, %rax
	rorxq	$63, %r9, %rbp
	xorq	%rcx, %rbp
	rorxq	$63, %rcx, %r15
	xorq	%rax, %r15
	rorxq	$63, %rax, %rsi
	xorq	%r12, %rsi
	rorxq	$63, %r12, %rcx
	xorq	%rdx, %rcx
	rorxq	$63, %rdx, %rdx
	xorq	%r9, %rdx
	xorq	%r15, %r13
	movq	56(%rsp), %rax                  # 8-byte Reload
	xorq	%rcx, %rax
	rorxq	$20, %rax, %r9
	xorq	%rbp, %r10
	rorxq	$21, %r10, %rax
	movl	$2147483649, %r10d              # imm = 0x80000001
	movq	%r13, %r14
	xorq	%r10, %r14
	andnq	%rax, %r9, %r10
	xorq	%r10, %r14
	movq	%r14, -128(%rsp)                # 8-byte Spill
	xorq	%rsi, %rbx
	rorxq	$43, %rbx, %r10
	xorq	%rdx, %rdi
	rorxq	$50, %rdi, %rdi
	andnq	%rdi, %r10, %rbx
	xorq	%rax, %rbx
	movq	%rbx, 56(%rsp)                  # 8-byte Spill
	andnq	%r10, %rax, %rax
	xorq	%r9, %rax
	movq	%rax, -16(%rsp)                 # 8-byte Spill
	andnq	%r9, %r13, %rax
	andnq	%r13, %rdi, %r9
	xorq	%r10, %r9
	movq	%r9, 32(%rsp)                   # 8-byte Spill
	xorq	%rdi, %rax
	movq	%rax, 16(%rsp)                  # 8-byte Spill
	movq	-32(%rsp), %rax                 # 8-byte Reload
	xorq	%rsi, %rax
	rorxq	$36, %rax, %rax
	movq	-112(%rsp), %rdi                # 8-byte Reload
	xorq	%rdx, %rdi
	rorxq	$44, %rdi, %rdi
	movq	-120(%rsp), %r9                 # 8-byte Reload
	xorq	%r15, %r9
	rorxq	$61, %r9, %r9
	movq	-8(%rsp), %r10                  # 8-byte Reload
	xorq	%rcx, %r10
	rorxq	$19, %r10, %r10
	xorq	%rbp, %r8
	rorxq	$3, %r8, %r8
	andnq	%rax, %r8, %rbx
	xorq	%r10, %rbx
	movq	%rbx, -8(%rsp)                  # 8-byte Spill
	andnq	%r10, %r9, %rbx
	andnq	%r8, %r10, %r10
	xorq	%r9, %r10
	movq	%r10, -24(%rsp)                 # 8-byte Spill
	andnq	%r9, %rdi, %r9
	xorq	%rax, %r9
	movq	%r9, -32(%rsp)                  # 8-byte Spill
	xorq	%rdi, %rbx
	movq	%rbx, 80(%rsp)                  # 8-byte Spill
	andnq	%rdi, %rax, %rax
	xorq	%r8, %rax
	movq	%rax, -112(%rsp)                # 8-byte Spill
	movq	-56(%rsp), %rax                 # 8-byte Reload
	xorq	%rcx, %rax
	rorxq	$63, %rax, %rax
	movq	-88(%rsp), %rdi                 # 8-byte Reload
	xorq	%rbp, %rdi
	rorxq	$58, %rdi, %rdi
	movq	-64(%rsp), %r8                  # 8-byte Reload
	xorq	%rsi, %r8
	rorxq	$39, %r8, %r8
	movq	-96(%rsp), %r9                  # 8-byte Reload
	xorq	%rdx, %r9
	rorxq	$56, %r9, %r9
	xorq	%r15, %r11
	rorxq	$46, %r11, %r10
	andnq	%rax, %r10, %r11
	xorq	%r9, %r11
	movq	%r11, -56(%rsp)                 # 8-byte Spill
	andnq	%r9, %r8, %r11
	andnq	%r10, %r9, %r14
	xorq	%r8, %r14
	andnq	%r8, %rdi, %r8
	xorq	%rax, %r8
	movq	%r8, -88(%rsp)                  # 8-byte Spill
	xorq	%rdi, %r11
	movq	%r11, -96(%rsp)                 # 8-byte Spill
	andnq	%rdi, %rax, %rax
	xorq	%r10, %rax
	movq	%rax, -64(%rsp)                 # 8-byte Spill
	movq	8(%rsp), %rax                   # 8-byte Reload
	xorq	%rdx, %rax
	rorxq	$37, %rax, %rax
	movq	-40(%rsp), %rdi                 # 8-byte Reload
	xorq	%r15, %rdi
	rorxq	$28, %rdi, %rdi
	movq	-48(%rsp), %r8                  # 8-byte Reload
	xorq	%rcx, %r8
	rorxq	$54, %r8, %r8
	movq	-104(%rsp), %r9                 # 8-byte Reload
	xorq	%rbp, %r9
	rorxq	$49, %r9, %r9
	movq	64(%rsp), %r10                  # 8-byte Reload
	xorq	%rsi, %r10
	rorxq	$8, %r10, %r10
	andnq	%rax, %r10, %r11
	xorq	%r9, %r11
	movq	%r11, 8(%rsp)                   # 8-byte Spill
	andnq	%r9, %r8, %r12
	andnq	%r10, %r9, %r13
	xorq	%r8, %r13
	movq	%r13, 72(%rsp)                  # 8-byte Spill
	andnq	%r8, %rdi, %r8
	xorq	%rax, %r8
	movq	%r8, (%rsp)                     # 8-byte Spill
	xorq	%rdi, %r12
	movq	%r12, -40(%rsp)                 # 8-byte Spill
	andnq	%rdi, %rax, %rax
	xorq	%r10, %rax
	movq	%rax, -120(%rsp)                # 8-byte Spill
	xorq	48(%rsp), %rbp                  # 8-byte Folded Reload
	xorq	24(%rsp), %rsi                  # 8-byte Folded Reload
	xorq	-80(%rsp), %rdx                 # 8-byte Folded Reload
	xorq	-72(%rsp), %r15                 # 8-byte Folded Reload
	xorq	40(%rsp), %rcx                  # 8-byte Folded Reload
	rorxq	$2, %rbp, %rax
	rorxq	$9, %rsi, %rsi
	rorxq	$25, %rdx, %rdx
	rorxq	$23, %r15, %rdi
	rorxq	$62, %rcx, %rcx
	andnq	%rax, %rcx, %rbx
	xorq	%rdi, %rbx
	movq	%rbx, 40(%rsp)                  # 8-byte Spill
	andnq	%rdi, %rdx, %r11
	andnq	%rcx, %rdi, %r9
	xorq	%rdx, %r9
	andnq	%rdx, %rsi, %rbp
	xorq	%rax, %rbp
	xorq	%rsi, %r11
	movq	%r11, 64(%rsp)                  # 8-byte Spill
	andnq	%rsi, %rax, %rsi
	xorq	%rcx, %rsi
	movq	-128(%rsp), %rax                # 8-byte Reload
	xorq	-32(%rsp), %rax                 # 8-byte Folded Reload
	movq	-88(%rsp), %rcx                 # 8-byte Reload
	xorq	%r8, %rcx
	xorq	%rax, %rcx
	movq	-16(%rsp), %rax                 # 8-byte Reload
	movq	80(%rsp), %r15                  # 8-byte Reload
	xorq	%r15, %rax
	movq	-96(%rsp), %r8                  # 8-byte Reload
	xorq	%r12, %r8
	xorq	%rax, %r8
	movq	56(%rsp), %rax                  # 8-byte Reload
	xorq	-24(%rsp), %rax                 # 8-byte Folded Reload
	movq	%r14, %r10
	xorq	%r13, %r10
	xorq	%rax, %r10
	movq	32(%rsp), %rdi                  # 8-byte Reload
	xorq	-8(%rsp), %rdi                  # 8-byte Folded Reload
	movq	-56(%rsp), %rax                 # 8-byte Reload
	movq	8(%rsp), %r12                   # 8-byte Reload
	xorq	%r12, %rax
	xorq	%rdi, %rax
	movq	16(%rsp), %rdi                  # 8-byte Reload
	xorq	-112(%rsp), %rdi                # 8-byte Folded Reload
	movq	-64(%rsp), %rdx                 # 8-byte Reload
	xorq	-120(%rsp), %rdx                # 8-byte Folded Reload
	xorq	%rdi, %rdx
	xorq	%rbp, %rcx
	xorq	%r11, %r8
	xorq	%r9, %r10
	xorq	%rbx, %rax
	xorq	%rsi, %rdx
	rorxq	$63, %rax, %r13
	xorq	%r8, %r13
	rorxq	$63, %r8, %r8
	xorq	%rdx, %r8
	rorxq	$63, %rdx, %rdi
	xorq	%r10, %rdi
	rorxq	$63, %r10, %rdx
	xorq	%rcx, %rdx
	rorxq	$63, %rcx, %rcx
	xorq	%rax, %rcx
	movq	-128(%rsp), %r11                # 8-byte Reload
	xorq	%r8, %r11
	xorq	%rdx, %r15
	rorxq	$20, %r15, %rax
	xorq	%r13, %r14
	rorxq	$21, %r14, %r10
	movq	%r11, %r15
	movq	%r11, %r14
	movabsq	$-9223372034707259263, %rbx     # imm = 0x8000000080008081
	xorq	%rbx, %r15
	andnq	%r10, %rax, %rbx
	xorq	%rbx, %r15
	movq	%r15, -128(%rsp)                # 8-byte Spill
	movq	%r12, %r11
	xorq	%rdi, %r11
	rorxq	$43, %r11, %r11
	xorq	%rcx, %rsi
	rorxq	$50, %rsi, %rsi
	andnq	%rsi, %r11, %rbx
	xorq	%r10, %rbx
	movq	%rbx, 48(%rsp)                  # 8-byte Spill
	andnq	%r11, %r10, %r10
	xorq	%rax, %r10
	movq	%r10, -80(%rsp)                 # 8-byte Spill
	andnq	%rax, %r14, %rax
	andnq	%r14, %rsi, %r10
	xorq	%r11, %r10
	movq	%r10, 24(%rsp)                  # 8-byte Spill
	xorq	%rsi, %rax
	movq	%rax, 8(%rsp)                   # 8-byte Spill
	movq	32(%rsp), %rax                  # 8-byte Reload
	xorq	%rdi, %rax
	rorxq	$36, %rax, %rax
	movq	-112(%rsp), %rsi                # 8-byte Reload
	xorq	%rcx, %rsi
	rorxq	$44, %rsi, %rsi
	movq	-88(%rsp), %r10                 # 8-byte Reload
	xorq	%r8, %r10
	rorxq	$61, %r10, %r10
	movq	-40(%rsp), %r11                 # 8-byte Reload
	xorq	%rdx, %r11
	rorxq	$19, %r11, %r11
	xorq	%r13, %r9
	rorxq	$3, %r9, %r9
	andnq	%rax, %r9, %rbx
	xorq	%r11, %rbx
	movq	%rbx, 32(%rsp)                  # 8-byte Spill
	andnq	%r11, %r10, %rbx
	andnq	%r9, %r11, %r11
	xorq	%r10, %r11
	movq	%r11, -48(%rsp)                 # 8-byte Spill
	andnq	%r10, %rsi, %r10
	xorq	%rax, %r10
	movq	%r10, -40(%rsp)                 # 8-byte Spill
	xorq	%rsi, %rbx
	movq	%rbx, -72(%rsp)                 # 8-byte Spill
	andnq	%rsi, %rax, %rax
	xorq	%r9, %rax
	movq	%rax, -104(%rsp)                # 8-byte Spill
	movq	-16(%rsp), %rax                 # 8-byte Reload
	xorq	%rdx, %rax
	rorxq	$63, %rax, %rax
	movq	-24(%rsp), %rsi                 # 8-byte Reload
	xorq	%r13, %rsi
	rorxq	$58, %rsi, %rsi
	movq	-56(%rsp), %r9                  # 8-byte Reload
	xorq	%rdi, %r9
	rorxq	$39, %r9, %r9
	movq	-120(%rsp), %r10                # 8-byte Reload
	xorq	%rcx, %r10
	rorxq	$56, %r10, %r10
	xorq	%r8, %rbp
	rorxq	$46, %rbp, %r11
	andnq	%rax, %r11, %r14
	xorq	%r10, %r14
	movq	%r14, -112(%rsp)                # 8-byte Spill
	andnq	%r10, %r9, %r14
	andnq	%r11, %r10, %rbp
	xorq	%r9, %rbp
	andnq	%r9, %rsi, %r9
	xorq	%rax, %r9
	movq	%r9, -120(%rsp)                 # 8-byte Spill
	xorq	%rsi, %r14
	movq	%r14, -88(%rsp)                 # 8-byte Spill
	andnq	%rsi, %rax, %rax
	xorq	%r11, %rax
	movq	%rax, -56(%rsp)                 # 8-byte Spill
	movq	16(%rsp), %rax                  # 8-byte Reload
	xorq	%rcx, %rax
	rorxq	$37, %rax, %rax
	movq	-32(%rsp), %rsi                 # 8-byte Reload
	xorq	%r8, %rsi
	rorxq	$28, %rsi, %rsi
	movq	-96(%rsp), %r9                  # 8-byte Reload
	xorq	%rdx, %r9
	rorxq	$54, %r9, %r14
	movq	72(%rsp), %r9                   # 8-byte Reload
	xorq	%r13, %r9
	rorxq	$49, %r9, %r12
	movq	40(%rsp), %r9                   # 8-byte Reload
	xorq	%rdi, %r9
	rorxq	$8, %r9, %r15
	andnq	%rax, %r15, %r11
	xorq	%r12, %r11
	andnq	%r12, %r14, %rbx
	andnq	%r15, %r12, %r10
	xorq	%r14, %r10
	movq	%r10, %r12
	movq	%r10, 72(%rsp)                  # 8-byte Spill
	andnq	%r14, %rsi, %r14
	xorq	%rax, %r14
	movq	%r14, 40(%rsp)                  # 8-byte Spill
	xorq	%rsi, %rbx
	movq	%rbx, -32(%rsp)                 # 8-byte Spill
	andnq	%rsi, %rax, %rax
	xorq	%r15, %rax
	movq	%rax, -96(%rsp)                 # 8-byte Spill
	xorq	56(%rsp), %r13                  # 8-byte Folded Reload
	xorq	-8(%rsp), %rdi                  # 8-byte Folded Reload
	xorq	-64(%rsp), %rcx                 # 8-byte Folded Reload
	xorq	(%rsp), %r8                     # 8-byte Folded Reload
	xorq	64(%rsp), %rdx                  # 8-byte Folded Reload
	rorxq	$2, %r13, %rax
	rorxq	$9, %rdi, %rsi
	rorxq	$25, %rcx, %rcx
	rorxq	$23, %r8, %rdi
	rorxq	$62, %rdx, %r8
	andnq	%rax, %r8, %r10
	xorq	%rdi, %r10
	movq	%r10, (%rsp)                    # 8-byte Spill
	andnq	%rdi, %rcx, %r15
	andnq	%r8, %rdi, %rdx
	xorq	%rcx, %rdx
	andnq	%rcx, %rsi, %r9
	xorq	%rax, %r9
	movq	%r9, -64(%rsp)                  # 8-byte Spill
	xorq	%rsi, %r15
	movq	%r15, 64(%rsp)                  # 8-byte Spill
	andnq	%rsi, %rax, %r13
	xorq	%r8, %r13
	movq	-128(%rsp), %rax                # 8-byte Reload
	xorq	-40(%rsp), %rax                 # 8-byte Folded Reload
	movq	-120(%rsp), %rsi                # 8-byte Reload
	xorq	%r14, %rsi
	xorq	%rax, %rsi
	movq	-80(%rsp), %rax                 # 8-byte Reload
	xorq	-72(%rsp), %rax                 # 8-byte Folded Reload
	movq	-88(%rsp), %rcx                 # 8-byte Reload
	xorq	%rbx, %rcx
	xorq	%rax, %rcx
	movq	48(%rsp), %rax                  # 8-byte Reload
	xorq	-48(%rsp), %rax                 # 8-byte Folded Reload
	movq	%rbp, %rdi
	xorq	%r12, %rdi
	xorq	%rax, %rdi
	movq	24(%rsp), %rax                  # 8-byte Reload
	xorq	32(%rsp), %rax                  # 8-byte Folded Reload
	movq	-112(%rsp), %r8                 # 8-byte Reload
	xorq	%r11, %r8
	xorq	%rax, %r8
	movq	8(%rsp), %rax                   # 8-byte Reload
	xorq	-104(%rsp), %rax                # 8-byte Folded Reload
	movq	-56(%rsp), %r14                 # 8-byte Reload
	xorq	-96(%rsp), %r14                 # 8-byte Folded Reload
	xorq	%rax, %r14
	xorq	%r9, %rsi
	xorq	%r15, %rcx
	xorq	%rdx, %rdi
	xorq	%r10, %r8
	xorq	%r13, %r14
	rorxq	$63, %r8, %r12
	xorq	%rcx, %r12
	rorxq	$63, %rcx, %rcx
	xorq	%r14, %rcx
	rorxq	$63, %r14, %r15
	xorq	%rdi, %r15
	rorxq	$63, %rdi, %r14
	xorq	%rsi, %r14
	rorxq	$63, %rsi, %rsi
	xorq	%r8, %rsi
	movq	-128(%rsp), %rax                # 8-byte Reload
	xorq	%rcx, %rax
	movq	-72(%rsp), %rdi                 # 8-byte Reload
	xorq	%r14, %rdi
	rorxq	$20, %rdi, %rdi
	xorq	%r12, %rbp
	rorxq	$21, %rbp, %r8
	movabsq	$-9223372036854775680, %rbx     # imm = 0x8000000000000080
	leaq	32649(%rbx), %rbp
	xorq	%rax, %rbp
	andnq	%r8, %rdi, %rbx
	xorq	%rbx, %rbp
	xorq	%r15, %r11
	rorxq	$43, %r11, %r11
	xorq	%rsi, %r13
	rorxq	$50, %r13, %rbx
	andnq	%rbx, %r11, %r13
	xorq	%r8, %r13
	movq	%r13, 56(%rsp)                  # 8-byte Spill
	andnq	%r11, %r8, %r8
	movq	%rax, %r13
	andnq	%rax, %rbx, %rax
	xorq	%r11, %rax
	movq	%rax, 16(%rsp)                  # 8-byte Spill
	xorq	%rdi, %r8
	movq	%r8, -24(%rsp)                  # 8-byte Spill
	andnq	%rdi, %r13, %rdi
	xorq	%rbx, %rdi
	movq	%rdi, -16(%rsp)                 # 8-byte Spill
	movq	24(%rsp), %rax                  # 8-byte Reload
	xorq	%r15, %rax
	rorxq	$36, %rax, %rdi
	movq	-104(%rsp), %rax                # 8-byte Reload
	xorq	%rsi, %rax
	rorxq	$44, %rax, %r8
	movq	-120(%rsp), %rax                # 8-byte Reload
	xorq	%rcx, %rax
	rorxq	$61, %rax, %r10
	movq	-32(%rsp), %rax                 # 8-byte Reload
	xorq	%r14, %rax
	rorxq	$19, %rax, %r9
	xorq	%r12, %rdx
	rorxq	$3, %rdx, %r11
	andnq	%rdi, %r11, %rbx
	xorq	%r9, %rbx
	movq	%rbx, 24(%rsp)                  # 8-byte Spill
	andnq	%r9, %r10, %rdx
	andnq	%r11, %r9, %rax
	xorq	%r10, %rax
	movq	%rax, -104(%rsp)                # 8-byte Spill
	andnq	%r10, %r8, %r9
	xorq	%rdi, %r9
	movq	%r9, -8(%rsp)                   # 8-byte Spill
	xorq	%r8, %rdx
	movq	%rdx, -120(%rsp)                # 8-byte Spill
	andnq	%r8, %rdi, %rax
	xorq	%r11, %rax
	movq	%rax, -32(%rsp)                 # 8-byte Spill
	movq	-80(%rsp), %rdi                 # 8-byte Reload
	xorq	%r14, %rdi
	rorxq	$63, %rdi, %rdi
	movq	-48(%rsp), %r8                  # 8-byte Reload
	xorq	%r12, %r8
	rorxq	$58, %r8, %r8
	movq	-112(%rsp), %rax                # 8-byte Reload
	xorq	%r15, %rax
	rorxq	$39, %rax, %r9
	movq	-96(%rsp), %rax                 # 8-byte Reload
	xorq	%rsi, %rax
	rorxq	$56, %rax, %r10
	movq	-64(%rsp), %rax                 # 8-byte Reload
	xorq	%rcx, %rax
	rorxq	$46, %rax, %rdx
	andnq	%rdi, %rdx, %rax
	xorq	%r10, %rax
	movq	%rax, -96(%rsp)                 # 8-byte Spill
	andnq	%r10, %r9, %rax
	andnq	%rdx, %r10, %rbx
	xorq	%r9, %rbx
	andnq	%r9, %r8, %r9
	xorq	%rdi, %r9
	movq	%r9, -112(%rsp)                 # 8-byte Spill
	xorq	%r8, %rax
	movq	%rax, -64(%rsp)                 # 8-byte Spill
	andnq	%r8, %rdi, %rdi
	xorq	%rdx, %rdi
	movq	%rdi, -48(%rsp)                 # 8-byte Spill
	movq	8(%rsp), %rdx                   # 8-byte Reload
	xorq	%rsi, %rdx
	rorxq	$37, %rdx, %rdx
	movq	-40(%rsp), %rdi                 # 8-byte Reload
	xorq	%rcx, %rdi
	rorxq	$28, %rdi, %rdi
	movq	-88(%rsp), %r8                  # 8-byte Reload
	xorq	%r14, %r8
	rorxq	$54, %r8, %r8
	movq	72(%rsp), %rax                  # 8-byte Reload
	xorq	%r12, %rax
	rorxq	$49, %rax, %r9
	movq	(%rsp), %rax                    # 8-byte Reload
	xorq	%r15, %rax
	rorxq	$8, %rax, %r10
	andnq	%rdx, %r10, %r11
	xorq	%r9, %r11
	andnq	%r9, %r8, %r13
	andnq	%r10, %r9, %rax
	xorq	%r8, %rax
	movq	%rax, 8(%rsp)                   # 8-byte Spill
	andnq	%r8, %rdi, %r8
	xorq	%rdx, %r8
	movq	%r8, %r9
	movq	%r8, (%rsp)                     # 8-byte Spill
	xorq	%rdi, %r13
	andnq	%rdi, %rdx, %rax
	xorq	%r10, %rax
	movq	%rax, -40(%rsp)                 # 8-byte Spill
	xorq	48(%rsp), %r12                  # 8-byte Folded Reload
	xorq	32(%rsp), %r15                  # 8-byte Folded Reload
	xorq	-56(%rsp), %rsi                 # 8-byte Folded Reload
	xorq	40(%rsp), %rcx                  # 8-byte Folded Reload
	xorq	64(%rsp), %r14                  # 8-byte Folded Reload
	rorxq	$2, %r12, %rax
	rorxq	$9, %r15, %rdx
	rorxq	$25, %rsi, %rsi
	rorxq	$23, %rcx, %rcx
	rorxq	$62, %r14, %r8
	andnq	%rax, %r8, %rdi
	xorq	%rcx, %rdi
	movq	%rdi, %r12
	movq	%rdi, -128(%rsp)                # 8-byte Spill
	andnq	%rcx, %rsi, %rdi
	andnq	%r8, %rcx, %r10
	xorq	%rsi, %r10
	andnq	%rsi, %rdx, %r15
	xorq	%rax, %r15
	xorq	%rdx, %rdi
	movq	%rdi, %r14
	movq	%rdi, 48(%rsp)                  # 8-byte Spill
	andnq	%rdx, %rax, %rdi
	xorq	%r8, %rdi
	movq	%rbp, %rax
	xorq	-8(%rsp), %rax                  # 8-byte Folded Reload
	movq	-112(%rsp), %rcx                # 8-byte Reload
	xorq	%r9, %rcx
	xorq	%rax, %rcx
	movq	-24(%rsp), %rax                 # 8-byte Reload
	xorq	-120(%rsp), %rax                # 8-byte Folded Reload
	movq	-64(%rsp), %r9                  # 8-byte Reload
	xorq	%r13, %r9
	xorq	%rax, %r9
	movq	56(%rsp), %rax                  # 8-byte Reload
	xorq	-104(%rsp), %rax                # 8-byte Folded Reload
	movq	%rbx, %rsi
	xorq	8(%rsp), %rsi                   # 8-byte Folded Reload
	xorq	%rax, %rsi
	movq	16(%rsp), %r8                   # 8-byte Reload
	xorq	24(%rsp), %r8                   # 8-byte Folded Reload
	movq	-96(%rsp), %rax                 # 8-byte Reload
	xorq	%r11, %rax
	xorq	%r8, %rax
	movq	-16(%rsp), %r8                  # 8-byte Reload
	xorq	-32(%rsp), %r8                  # 8-byte Folded Reload
	movq	-48(%rsp), %rdx                 # 8-byte Reload
	xorq	-40(%rsp), %rdx                 # 8-byte Folded Reload
	xorq	%r8, %rdx
	xorq	%r15, %rcx
	xorq	%r14, %r9
	xorq	%r10, %rsi
	xorq	%r12, %rax
	xorq	%rdi, %rdx
	rorxq	$63, %rax, %r14
	xorq	%r9, %r14
	rorxq	$63, %r9, %r9
	xorq	%rdx, %r9
	rorxq	$63, %rdx, %r8
	xorq	%rsi, %r8
	rorxq	$63, %rsi, %rsi
	xorq	%rcx, %rsi
	rorxq	$63, %rcx, %rdx
	xorq	%rax, %rdx
	xorq	%r9, %rbp
	movq	-120(%rsp), %rax                # 8-byte Reload
	xorq	%rsi, %rax
	rorxq	$20, %rax, %rcx
	xorq	%r14, %rbx
	rorxq	$21, %rbx, %rbx
	xorq	%r8, %r11
	rorxq	$43, %r11, %r11
	xorq	%rdx, %rdi
	rorxq	$50, %rdi, %rdi
	andnq	%rbp, %rdi, %rax
	xorq	%r11, %rax
	movq	%rax, -88(%rsp)                 # 8-byte Spill
	andnq	%r11, %rbx, %rax
	andnq	%rdi, %r11, %r11
	xorq	%rbx, %r11
	movq	%r11, 32(%rsp)                  # 8-byte Spill
	andnq	%rbx, %rcx, %r12
	xorq	%rbp, %r12
	xorq	%rcx, %rax
	movq	%rax, -56(%rsp)                 # 8-byte Spill
	andnq	%rcx, %rbp, %rax
	xorq	%rdi, %rax
	movq	%rax, -80(%rsp)                 # 8-byte Spill
	movq	16(%rsp), %rax                  # 8-byte Reload
	xorq	%r8, %rax
	rorxq	$36, %rax, %rax
	movq	-32(%rsp), %rcx                 # 8-byte Reload
	xorq	%rdx, %rcx
	rorxq	$44, %rcx, %rdi
	movq	-112(%rsp), %rcx                # 8-byte Reload
	xorq	%r9, %rcx
	rorxq	$61, %rcx, %r11
	xorq	%rsi, %r13
	rorxq	$19, %r13, %rbx
	xorq	%r14, %r10
	rorxq	$3, %r10, %r10
	andnq	%rax, %r10, %r13
	xorq	%rbx, %r13
	movq	%r13, 16(%rsp)                  # 8-byte Spill
	andnq	%rbx, %r11, %r13
	andnq	%r10, %rbx, %rcx
	xorq	%r11, %rcx
	movq	%rcx, -112(%rsp)                # 8-byte Spill
	andnq	%r11, %rdi, %rcx
	xorq	%rax, %rcx
	movq	%rcx, -32(%rsp)                 # 8-byte Spill
	xorq	%rdi, %r13
	movq	%r13, 72(%rsp)                  # 8-byte Spill
	andnq	%rdi, %rax, %rax
	xorq	%r10, %rax
	movq	%rax, -120(%rsp)                # 8-byte Spill
	movq	-24(%rsp), %rax                 # 8-byte Reload
	xorq	%rsi, %rax
	rorxq	$63, %rax, %rax
	movq	-104(%rsp), %rcx                # 8-byte Reload
	xorq	%r14, %rcx
	rorxq	$58, %rcx, %rdi
	movq	-96(%rsp), %rcx                 # 8-byte Reload
	xorq	%r8, %rcx
	rorxq	$39, %rcx, %r11
	movq	-40(%rsp), %rcx                 # 8-byte Reload
	xorq	%rdx, %rcx
	rorxq	$56, %rcx, %r10
	xorq	%r9, %r15
	rorxq	$46, %r15, %rbx
	andnq	%rax, %rbx, %rcx
	xorq	%r10, %rcx
	movq	%rcx, -104(%rsp)                # 8-byte Spill
	andnq	%r10, %r11, %rcx
	andnq	%rbx, %r10, %r10
	xorq	%r11, %r10
	andnq	%r11, %rdi, %r11
	xorq	%rax, %r11
	movq	%r11, -96(%rsp)                 # 8-byte Spill
	xorq	%rdi, %rcx
	movq	%rcx, -24(%rsp)                 # 8-byte Spill
	andnq	%rdi, %rax, %rax
	xorq	%rbx, %rax
	movq	%rax, -40(%rsp)                 # 8-byte Spill
	movq	-16(%rsp), %rax                 # 8-byte Reload
	xorq	%rdx, %rax
	rorxq	$37, %rax, %rax
	movq	-8(%rsp), %rdi                  # 8-byte Reload
	xorq	%r9, %rdi
	rorxq	$28, %rdi, %rdi
	movq	-64(%rsp), %rcx                 # 8-byte Reload
	xorq	%rsi, %rcx
	rorxq	$54, %rcx, %r11
	movq	8(%rsp), %rcx                   # 8-byte Reload
	xorq	%r14, %rcx
	rorxq	$49, %rcx, %rbx
	movq	-128(%rsp), %rcx                # 8-byte Reload
	xorq	%r8, %rcx
	rorxq	$8, %rcx, %r15
	andnq	%rax, %r15, %r13
	xorq	%rbx, %r13
	andnq	%rbx, %r11, %rbp
	andnq	%r15, %rbx, %rcx
	xorq	%r11, %rcx
	movq	%rcx, -72(%rsp)                 # 8-byte Spill
	andnq	%r11, %rdi, %rcx
	xorq	%rax, %rcx
	movq	%rcx, %r11
	movq	%rcx, 64(%rsp)                  # 8-byte Spill
	xorq	%rdi, %rbp
	movq	%rbp, -16(%rsp)                 # 8-byte Spill
	andnq	%rdi, %rax, %rax
	xorq	%r15, %rax
	movq	%rax, -128(%rsp)                # 8-byte Spill
	xorq	56(%rsp), %r14                  # 8-byte Folded Reload
	xorq	24(%rsp), %r8                   # 8-byte Folded Reload
	xorq	-48(%rsp), %rdx                 # 8-byte Folded Reload
	xorq	(%rsp), %r9                     # 8-byte Folded Reload
	xorq	48(%rsp), %rsi                  # 8-byte Folded Reload
	rorxq	$2, %r14, %rax
	rorxq	$9, %r8, %rdi
	rorxq	$25, %rdx, %rcx
	rorxq	$23, %r9, %r8
	rorxq	$62, %rsi, %rsi
	andnq	%rax, %rsi, %rdx
	xorq	%r8, %rdx
	movq	%rdx, 40(%rsp)                  # 8-byte Spill
	andnq	%r8, %rcx, %r9
	andnq	%rsi, %r8, %rbp
	xorq	%rcx, %rbp
	andnq	%rcx, %rdi, %r15
	xorq	%rax, %r15
	xorq	%rdi, %r9
	movq	%r9, %r14
	movq	%r9, 56(%rsp)                   # 8-byte Spill
	andnq	%rdi, %rax, %r8
	xorq	%rsi, %r8
	xorq	$138, %r12
	movq	-32(%rsp), %rax                 # 8-byte Reload
	xorq	-96(%rsp), %rax                 # 8-byte Folded Reload
	xorq	%r12, %rax
	movq	%r11, %rdi
	xorq	%r15, %rdi
	xorq	%rax, %rdi
	movq	-56(%rsp), %rax                 # 8-byte Reload
	movq	72(%rsp), %rbx                  # 8-byte Reload
	xorq	%rbx, %rax
	movq	-24(%rsp), %rcx                 # 8-byte Reload
	xorq	-16(%rsp), %rcx                 # 8-byte Folded Reload
	xorq	%rax, %rcx
	movq	32(%rsp), %rax                  # 8-byte Reload
	xorq	-112(%rsp), %rax                # 8-byte Folded Reload
	movq	%r10, %r11
	xorq	-72(%rsp), %r11                 # 8-byte Folded Reload
	xorq	%rax, %r11
	movq	-88(%rsp), %rax                 # 8-byte Reload
	xorq	16(%rsp), %rax                  # 8-byte Folded Reload
	movq	-104(%rsp), %r9                 # 8-byte Reload
	xorq	%r13, %r9
	xorq	%rax, %r9
	movq	-80(%rsp), %rax                 # 8-byte Reload
	xorq	-120(%rsp), %rax                # 8-byte Folded Reload
	movq	-40(%rsp), %rsi                 # 8-byte Reload
	xorq	-128(%rsp), %rsi                # 8-byte Folded Reload
	xorq	%rax, %rsi
	xorq	%r14, %rcx
	xorq	%rbp, %r11
	xorq	%rdx, %r9
	xorq	%r8, %rsi
	rorxq	$63, %r9, %rax
	xorq	%rcx, %rax
	rorxq	$63, %rcx, %rcx
	xorq	%rsi, %rcx
	rorxq	$63, %rsi, %rsi
	xorq	%r11, %rsi
	rorxq	$63, %r11, %r11
	xorq	%rdi, %r11
	rorxq	$63, %rdi, %rdi
	xorq	%r9, %rdi
	xorq	%rcx, %r12
	xorq	%r11, %rbx
	rorxq	$20, %rbx, %r9
	xorq	%rax, %r10
	rorxq	$21, %r10, %r10
	xorq	%rsi, %r13
	rorxq	$43, %r13, %rbx
	xorq	%rdi, %r8
	rorxq	$50, %r8, %r8
	andnq	%r12, %r8, %r14
	xorq	%rbx, %r14
	movq	%r14, -64(%rsp)                 # 8-byte Spill
	andnq	%rbx, %r10, %r14
	andnq	%r8, %rbx, %rbx
	xorq	%r10, %rbx
	movq	%rbx, 48(%rsp)                  # 8-byte Spill
	andnq	%r10, %r9, %rdx
	xorq	%r12, %rdx
	movq	%rdx, (%rsp)                    # 8-byte Spill
	xorq	%r9, %r14
	movq	%r14, -8(%rsp)                  # 8-byte Spill
	andnq	%r9, %r12, %r9
	xorq	%r8, %r9
	movq	%r9, 8(%rsp)                    # 8-byte Spill
	movq	-88(%rsp), %r8                  # 8-byte Reload
	xorq	%rsi, %r8
	rorxq	$36, %r8, %r8
	movq	-120(%rsp), %r9                 # 8-byte Reload
	xorq	%rdi, %r9
	rorxq	$44, %r9, %r9
	movq	-96(%rsp), %r10                 # 8-byte Reload
	xorq	%rcx, %r10
	rorxq	$61, %r10, %r10
	movq	-16(%rsp), %rdx                 # 8-byte Reload
	xorq	%r11, %rdx
	rorxq	$19, %rdx, %r14
	xorq	%rax, %rbp
	rorxq	$3, %rbp, %r12
	andnq	%r8, %r12, %r13
	xorq	%r14, %r13
	movq	%r13, 24(%rsp)                  # 8-byte Spill
	andnq	%r14, %r10, %rdx
	andnq	%r12, %r14, %rbx
	xorq	%r10, %rbx
	movq	%rbx, -48(%rsp)                 # 8-byte Spill
	andnq	%r10, %r9, %r10
	xorq	%r8, %r10
	movq	%r10, -16(%rsp)                 # 8-byte Spill
	xorq	%r9, %rdx
	movq	%rdx, -88(%rsp)                 # 8-byte Spill
	andnq	%r9, %r8, %r8
	xorq	%r12, %r8
	movq	%r8, -96(%rsp)                  # 8-byte Spill
	movq	-56(%rsp), %r8                  # 8-byte Reload
	xorq	%r11, %r8
	rorxq	$63, %r8, %r8
	movq	-112(%rsp), %r9                 # 8-byte Reload
	xorq	%rax, %r9
	rorxq	$58, %r9, %r9
	movq	-104(%rsp), %r10                # 8-byte Reload
	xorq	%rsi, %r10
	rorxq	$39, %r10, %r10
	movq	-128(%rsp), %rbx                # 8-byte Reload
	xorq	%rdi, %rbx
	rorxq	$56, %rbx, %r14
	xorq	%rcx, %r15
	rorxq	$46, %r15, %r15
	andnq	%r8, %r15, %rbx
	xorq	%r14, %rbx
	movq	%rbx, -104(%rsp)                # 8-byte Spill
	andnq	%r14, %r10, %rbx
	andnq	%r15, %r14, %r13
	xorq	%r10, %r13
	andnq	%r10, %r9, %r10
	xorq	%r8, %r10
	movq	%r10, -128(%rsp)                # 8-byte Spill
	xorq	%r9, %rbx
	movq	%rbx, -56(%rsp)                 # 8-byte Spill
	andnq	%r9, %r8, %r8
	xorq	%r15, %r8
	movq	%r8, -112(%rsp)                 # 8-byte Spill
	movq	-80(%rsp), %r8                  # 8-byte Reload
	xorq	%rdi, %r8
	rorxq	$37, %r8, %r8
	movq	-32(%rsp), %r9                  # 8-byte Reload
	xorq	%rcx, %r9
	rorxq	$28, %r9, %r9
	movq	-24(%rsp), %r10                 # 8-byte Reload
	xorq	%r11, %r10
	rorxq	$54, %r10, %r10
	movq	-72(%rsp), %rbx                 # 8-byte Reload
	xorq	%rax, %rbx
	rorxq	$49, %rbx, %rbp
	movq	40(%rsp), %rdx                  # 8-byte Reload
	xorq	%rsi, %rdx
	rorxq	$8, %rdx, %rdx
	andnq	%r8, %rdx, %rbx
	xorq	%rbp, %rbx
	andnq	%rbp, %r10, %r15
	andnq	%rdx, %rbp, %r14
	xorq	%r10, %r14
	movq	%r14, -120(%rsp)                # 8-byte Spill
	andnq	%r10, %r9, %r14
	xorq	%r8, %r14
	movq	%r14, 40(%rsp)                  # 8-byte Spill
	xorq	%r9, %r15
	movq	%r15, -80(%rsp)                 # 8-byte Spill
	andnq	%r9, %r8, %r8
	xorq	%rdx, %r8
	movq	%r8, -72(%rsp)                  # 8-byte Spill
	xorq	32(%rsp), %rax                  # 8-byte Folded Reload
	xorq	16(%rsp), %rsi                  # 8-byte Folded Reload
	xorq	-40(%rsp), %rdi                 # 8-byte Folded Reload
	xorq	64(%rsp), %rcx                  # 8-byte Folded Reload
	xorq	56(%rsp), %r11                  # 8-byte Folded Reload
	rorxq	$2, %rax, %rax
	rorxq	$9, %rsi, %rdx
	rorxq	$25, %rdi, %rsi
	rorxq	$23, %rcx, %rcx
	rorxq	$62, %r11, %rdi
	andnq	%rax, %rdi, %r15
	xorq	%rcx, %r15
	movq	%r15, 72(%rsp)                  # 8-byte Spill
	andnq	%rcx, %rsi, %r8
	andnq	%rdi, %rcx, %r12
	xorq	%rsi, %r12
	andnq	%rsi, %rdx, %rbp
	xorq	%rax, %rbp
	xorq	%rdx, %r8
	movq	%r8, %r11
	movq	%r8, 64(%rsp)                   # 8-byte Spill
	andnq	%rdx, %rax, %rsi
	xorq	%rdi, %rsi
	movq	(%rsp), %r10                    # 8-byte Reload
	xorq	$136, %r10
	movq	-16(%rsp), %rax                 # 8-byte Reload
	xorq	-128(%rsp), %rax                # 8-byte Folded Reload
	xorq	%r10, %rax
	movq	%r14, %r8
	xorq	%rbp, %r8
	xorq	%rax, %r8
	movq	-8(%rsp), %rax                  # 8-byte Reload
	movq	-88(%rsp), %r14                 # 8-byte Reload
	xorq	%r14, %rax
	movq	-56(%rsp), %r9                  # 8-byte Reload
	xorq	-80(%rsp), %r9                  # 8-byte Folded Reload
	xorq	%rax, %r9
	movq	48(%rsp), %rax                  # 8-byte Reload
	xorq	-48(%rsp), %rax                 # 8-byte Folded Reload
	movq	%r13, %rdx
	xorq	-120(%rsp), %rdx                # 8-byte Folded Reload
	xorq	%rax, %rdx
	movq	-64(%rsp), %rdi                 # 8-byte Reload
	xorq	24(%rsp), %rdi                  # 8-byte Folded Reload
	movq	-104(%rsp), %rax                # 8-byte Reload
	xorq	%rbx, %rax
	xorq	%rdi, %rax
	movq	8(%rsp), %rdi                   # 8-byte Reload
	xorq	-96(%rsp), %rdi                 # 8-byte Folded Reload
	movq	-112(%rsp), %rcx                # 8-byte Reload
	xorq	-72(%rsp), %rcx                 # 8-byte Folded Reload
	xorq	%rdi, %rcx
	xorq	%r11, %r9
	xorq	%r12, %rdx
	xorq	%r15, %rax
	xorq	%rsi, %rcx
	rorxq	$63, %rax, %r15
	xorq	%r9, %r15
	rorxq	$63, %r9, %r9
	xorq	%rcx, %r9
	rorxq	$63, %rcx, %rdi
	xorq	%rdx, %rdi
	rorxq	$63, %rdx, %rdx
	xorq	%r8, %rdx
	rorxq	$63, %r8, %r8
	xorq	%rax, %r8
	xorq	%r9, %r10
	movq	%r14, %rax
	xorq	%rdx, %rax
	rorxq	$20, %rax, %rax
	xorq	%r15, %r13
	rorxq	$21, %r13, %r14
	movl	$2147483649, %ecx               # imm = 0x80000001
	addq	$32776, %rcx                    # imm = 0x8008
	xorq	%r10, %rcx
	andnq	%r14, %rax, %r11
	xorq	%r11, %rcx
	movq	%rcx, -40(%rsp)                 # 8-byte Spill
	xorq	%rdi, %rbx
	rorxq	$43, %rbx, %r11
	xorq	%r8, %rsi
	rorxq	$50, %rsi, %rsi
	andnq	%rsi, %r11, %rcx
	xorq	%r14, %rcx
	movq	%rcx, 56(%rsp)                  # 8-byte Spill
	andnq	%r11, %r14, %rcx
	andnq	%r10, %rsi, %r14
	xorq	%r11, %r14
	movq	%r14, -88(%rsp)                 # 8-byte Spill
	xorq	%rax, %rcx
	movq	%rcx, -32(%rsp)                 # 8-byte Spill
	andnq	%rax, %r10, %rax
	xorq	%rsi, %rax
	movq	%rax, 16(%rsp)                  # 8-byte Spill
	movq	-64(%rsp), %rax                 # 8-byte Reload
	xorq	%rdi, %rax
	rorxq	$36, %rax, %rax
	movq	-96(%rsp), %rcx                 # 8-byte Reload
	xorq	%r8, %rcx
	rorxq	$44, %rcx, %rsi
	movq	-128(%rsp), %rcx                # 8-byte Reload
	xorq	%r9, %rcx
	rorxq	$61, %rcx, %r11
	movq	-80(%rsp), %rcx                 # 8-byte Reload
	xorq	%rdx, %rcx
	rorxq	$19, %rcx, %rbx
	xorq	%r15, %r12
	rorxq	$3, %r12, %r10
	andnq	%rax, %r10, %rcx
	xorq	%rbx, %rcx
	movq	%rcx, 32(%rsp)                  # 8-byte Spill
	andnq	%rbx, %r11, %r14
	andnq	%r10, %rbx, %rcx
	xorq	%r11, %rcx
	movq	%rcx, -24(%rsp)                 # 8-byte Spill
	andnq	%r11, %rsi, %rcx
	xorq	%rax, %rcx
	movq	%rcx, -80(%rsp)                 # 8-byte Spill
	xorq	%rsi, %r14
	movq	%r14, -64(%rsp)                 # 8-byte Spill
	andnq	%rsi, %rax, %rax
	xorq	%r10, %rax
	movq	%rax, -96(%rsp)                 # 8-byte Spill
	movq	-8(%rsp), %rax                  # 8-byte Reload
	xorq	%rdx, %rax
	rorxq	$63, %rax, %rax
	movq	-48(%rsp), %rcx                 # 8-byte Reload
	xorq	%r15, %rcx
	rorxq	$58, %rcx, %rsi
	movq	-104(%rsp), %rcx                # 8-byte Reload
	xorq	%rdi, %rcx
	rorxq	$39, %rcx, %r10
	movq	-72(%rsp), %rcx                 # 8-byte Reload
	xorq	%r8, %rcx
	rorxq	$56, %rcx, %r11
	xorq	%r9, %rbp
	rorxq	$46, %rbp, %rbx
	andnq	%rax, %rbx, %rcx
	xorq	%r11, %rcx
	movq	%rcx, -8(%rsp)                  # 8-byte Spill
	andnq	%r11, %r10, %rcx
	andnq	%rbx, %r11, %r14
	xorq	%r10, %r14
	andnq	%r10, %rsi, %r10
	xorq	%rax, %r10
	movq	%r10, -128(%rsp)                # 8-byte Spill
	xorq	%rsi, %rcx
	movq	%rcx, -104(%rsp)                # 8-byte Spill
	andnq	%rsi, %rax, %rax
	xorq	%rbx, %rax
	movq	%rax, -48(%rsp)                 # 8-byte Spill
	movq	8(%rsp), %rax                   # 8-byte Reload
	xorq	%r8, %rax
	rorxq	$37, %rax, %rcx
	movq	-16(%rsp), %rax                 # 8-byte Reload
	xorq	%r9, %rax
	rorxq	$28, %rax, %rsi
	movq	-56(%rsp), %rax                 # 8-byte Reload
	xorq	%rdx, %rax
	rorxq	$54, %rax, %r11
	movq	-120(%rsp), %rax                # 8-byte Reload
	xorq	%r15, %rax
	rorxq	$49, %rax, %r12
	movq	72(%rsp), %rax                  # 8-byte Reload
	xorq	%rdi, %rax
	rorxq	$8, %rax, %rax
	andnq	%rcx, %rax, %rbx
	xorq	%r12, %rbx
	andnq	%r12, %r11, %r13
	andnq	%rax, %r12, %r10
	xorq	%r11, %r10
	movq	%r10, -72(%rsp)                 # 8-byte Spill
	andnq	%r11, %rsi, %r11
	xorq	%rcx, %r11
	movq	%r11, %r12
	movq	%r11, (%rsp)                    # 8-byte Spill
	xorq	%rsi, %r13
	movq	%r13, -16(%rsp)                 # 8-byte Spill
	andnq	%rsi, %rcx, %rcx
	xorq	%rax, %rcx
	movq	%rcx, -120(%rsp)                # 8-byte Spill
	xorq	48(%rsp), %r15                  # 8-byte Folded Reload
	xorq	24(%rsp), %rdi                  # 8-byte Folded Reload
	xorq	-112(%rsp), %r8                 # 8-byte Folded Reload
	xorq	40(%rsp), %r9                   # 8-byte Folded Reload
	xorq	64(%rsp), %rdx                  # 8-byte Folded Reload
	rorxq	$2, %r15, %rax
	rorxq	$9, %rdi, %rcx
	rorxq	$25, %r8, %rsi
	rorxq	$23, %r9, %rdi
	rorxq	$62, %rdx, %rdx
	andnq	%rax, %rdx, %r11
	xorq	%rdi, %r11
	movq	%r11, 40(%rsp)                  # 8-byte Spill
	andnq	%rdi, %rsi, %r10
	andnq	%rdx, %rdi, %r9
	xorq	%rsi, %r9
	andnq	%rsi, %rcx, %r13
	xorq	%rax, %r13
	xorq	%rcx, %r10
	movq	%r10, 64(%rsp)                  # 8-byte Spill
	andnq	%rcx, %rax, %rdi
	xorq	%rdx, %rdi
	movq	-40(%rsp), %rax                 # 8-byte Reload
	xorq	-80(%rsp), %rax                 # 8-byte Folded Reload
	movq	-128(%rsp), %rcx                # 8-byte Reload
	xorq	%r12, %rcx
	xorq	%rax, %rcx
	movq	-32(%rsp), %rax                 # 8-byte Reload
	movq	-64(%rsp), %rbp                 # 8-byte Reload
	xorq	%rbp, %rax
	movq	-104(%rsp), %rdx                # 8-byte Reload
	xorq	-16(%rsp), %rdx                 # 8-byte Folded Reload
	xorq	%rax, %rdx
	movq	56(%rsp), %rax                  # 8-byte Reload
	xorq	-24(%rsp), %rax                 # 8-byte Folded Reload
	movq	%r14, %rsi
	xorq	-72(%rsp), %rsi                 # 8-byte Folded Reload
	xorq	%rax, %rsi
	movq	-88(%rsp), %r8                  # 8-byte Reload
	xorq	32(%rsp), %r8                   # 8-byte Folded Reload
	movq	-8(%rsp), %rax                  # 8-byte Reload
	xorq	%rbx, %rax
	xorq	%r8, %rax
	movq	16(%rsp), %r8                   # 8-byte Reload
	xorq	-96(%rsp), %r8                  # 8-byte Folded Reload
	movq	-48(%rsp), %r15                 # 8-byte Reload
	xorq	-120(%rsp), %r15                # 8-byte Folded Reload
	xorq	%r8, %r15
	xorq	%r13, %rcx
	xorq	%r10, %rdx
	xorq	%r9, %rsi
	xorq	%r11, %rax
	xorq	%rdi, %r15
	rorxq	$63, %rax, %r8
	xorq	%rdx, %r8
	rorxq	$63, %rdx, %r12
	xorq	%r15, %r12
	rorxq	$63, %r15, %rdx
	xorq	%rsi, %rdx
	rorxq	$63, %rsi, %rsi
	xorq	%rcx, %rsi
	rorxq	$63, %rcx, %rcx
	xorq	%rax, %rcx
	movq	-40(%rsp), %r11                 # 8-byte Reload
	xorq	%r12, %r11
	xorq	%rsi, %rbp
	rorxq	$20, %rbp, %rax
	xorq	%r8, %r14
	rorxq	$21, %r14, %r14
	movl	$2147483649, %r15d              # imm = 0x80000001
	leaq	9(%r15), %r10
	xorq	%r11, %r10
	andnq	%r14, %rax, %rbp
	xorq	%rbp, %r10
	movq	%r10, -56(%rsp)                 # 8-byte Spill
	xorq	%rdx, %rbx
	rorxq	$43, %rbx, %r10
	xorq	%rcx, %rdi
	rorxq	$50, %rdi, %rdi
	andnq	%rdi, %r10, %rbp
	xorq	%r14, %rbp
	movq	%rbp, 48(%rsp)                  # 8-byte Spill
	andnq	%r10, %r14, %r14
	andnq	%r11, %rdi, %rbp
	xorq	%r10, %rbp
	movq	%rbp, -64(%rsp)                 # 8-byte Spill
	xorq	%rax, %r14
	movq	%r14, -40(%rsp)                 # 8-byte Spill
	andnq	%rax, %r11, %rax
	xorq	%rdi, %rax
	movq	%rax, 8(%rsp)                   # 8-byte Spill
	movq	-88(%rsp), %rax                 # 8-byte Reload
	xorq	%rdx, %rax
	rorxq	$36, %rax, %rax
	movq	-96(%rsp), %rdi                 # 8-byte Reload
	xorq	%rcx, %rdi
	rorxq	$44, %rdi, %rdi
	movq	-128(%rsp), %r10                # 8-byte Reload
	xorq	%r12, %r10
	rorxq	$61, %r10, %r10
	movq	-16(%rsp), %r11                 # 8-byte Reload
	xorq	%rsi, %r11
	rorxq	$19, %r11, %rbx
	xorq	%r8, %r9
	rorxq	$3, %r9, %r9
	andnq	%rax, %r9, %r14
	xorq	%rbx, %r14
	movq	%r14, 24(%rsp)                  # 8-byte Spill
	andnq	%rbx, %r10, %r11
	andnq	%r9, %rbx, %rbx
	xorq	%r10, %rbx
	movq	%rbx, -88(%rsp)                 # 8-byte Spill
	andnq	%r10, %rdi, %r10
	xorq	%rax, %r10
	movq	%r10, -16(%rsp)                 # 8-byte Spill
	xorq	%rdi, %r11
	movq	%r11, -128(%rsp)                # 8-byte Spill
	andnq	%rdi, %rax, %rax
	xorq	%r9, %rax
	movq	%rax, -112(%rsp)                # 8-byte Spill
	movq	-32(%rsp), %rax                 # 8-byte Reload
	xorq	%rsi, %rax
	rorxq	$63, %rax, %rax
	movq	-24(%rsp), %rdi                 # 8-byte Reload
	xorq	%r8, %rdi
	rorxq	$58, %rdi, %rdi
	movq	-8(%rsp), %r9                   # 8-byte Reload
	xorq	%rdx, %r9
	rorxq	$39, %r9, %r9
	movq	-120(%rsp), %r10                # 8-byte Reload
	xorq	%rcx, %r10
	rorxq	$56, %r10, %r10
	xorq	%r12, %r13
	rorxq	$46, %r13, %r11
	andnq	%rax, %r11, %rbx
	xorq	%r10, %rbx
	movq	%rbx, -32(%rsp)                 # 8-byte Spill
	andnq	%r10, %r9, %rbx
	andnq	%r11, %r10, %r13
	xorq	%r9, %r13
	andnq	%r9, %rdi, %r9
	xorq	%rax, %r9
	movq	%r9, -120(%rsp)                 # 8-byte Spill
	xorq	%rdi, %rbx
	movq	%rbx, -24(%rsp)                 # 8-byte Spill
	andnq	%rdi, %rax, %rax
	xorq	%r11, %rax
	movq	%rax, -8(%rsp)                  # 8-byte Spill
	movq	16(%rsp), %rax                  # 8-byte Reload
	xorq	%rcx, %rax
	rorxq	$37, %rax, %rax
	movq	-80(%rsp), %rdi                 # 8-byte Reload
	xorq	%r12, %rdi
	rorxq	$28, %rdi, %rdi
	movq	-104(%rsp), %r9                 # 8-byte Reload
	xorq	%rsi, %r9
	rorxq	$54, %r9, %r11
	movq	-72(%rsp), %r9                  # 8-byte Reload
	xorq	%r8, %r9
	rorxq	$49, %r9, %rbx
	movq	40(%rsp), %r9                   # 8-byte Reload
	xorq	%rdx, %r9
	rorxq	$8, %r9, %r14
	andnq	%rax, %r14, %r15
	xorq	%rbx, %r15
	andnq	%rbx, %r11, %rbp
	andnq	%r14, %rbx, %rbx
	xorq	%r11, %rbx
	movq	%rbx, -96(%rsp)                 # 8-byte Spill
	andnq	%r11, %rdi, %r11
	xorq	%rax, %r11
	movq	%r11, %rbx
	movq	%r11, 40(%rsp)                  # 8-byte Spill
	xorq	%rdi, %rbp
	movq	%rbp, -80(%rsp)                 # 8-byte Spill
	andnq	%rdi, %rax, %rax
	xorq	%r14, %rax
	movq	%rax, -72(%rsp)                 # 8-byte Spill
	xorq	56(%rsp), %r8                   # 8-byte Folded Reload
	xorq	32(%rsp), %rdx                  # 8-byte Folded Reload
	xorq	-48(%rsp), %rcx                 # 8-byte Folded Reload
	xorq	(%rsp), %r12                    # 8-byte Folded Reload
	xorq	64(%rsp), %rsi                  # 8-byte Folded Reload
	rorxq	$2, %r8, %rax
	rorxq	$9, %rdx, %rdx
	rorxq	$25, %rcx, %rcx
	rorxq	$23, %r12, %rdi
	rorxq	$62, %rsi, %r11
	andnq	%rax, %r11, %r10
	xorq	%rdi, %r10
	movq	%r10, (%rsp)                    # 8-byte Spill
	andnq	%rdi, %rcx, %r9
	andnq	%r11, %rdi, %r8
	xorq	%rcx, %r8
	andnq	%rcx, %rdx, %r14
	xorq	%rax, %r14
	xorq	%rdx, %r9
	movq	%r9, 72(%rsp)                   # 8-byte Spill
	andnq	%rdx, %rax, %rsi
	xorq	%r11, %rsi
	movq	-56(%rsp), %rax                 # 8-byte Reload
	xorq	-16(%rsp), %rax                 # 8-byte Folded Reload
	movq	-120(%rsp), %rcx                # 8-byte Reload
	xorq	%rbx, %rcx
	xorq	%rax, %rcx
	movq	-40(%rsp), %rax                 # 8-byte Reload
	xorq	-128(%rsp), %rax                # 8-byte Folded Reload
	movq	-24(%rsp), %rdx                 # 8-byte Reload
	xorq	%rbp, %rdx
	xorq	%rax, %rdx
	movq	48(%rsp), %rax                  # 8-byte Reload
	xorq	-88(%rsp), %rax                 # 8-byte Folded Reload
	movq	%r13, %r12
	xorq	-96(%rsp), %r12                 # 8-byte Folded Reload
	xorq	%rax, %r12
	movq	-64(%rsp), %rdi                 # 8-byte Reload
	xorq	24(%rsp), %rdi                  # 8-byte Folded Reload
	movq	-32(%rsp), %rax                 # 8-byte Reload
	xorq	%r15, %rax
	xorq	%rdi, %rax
	movq	8(%rsp), %rdi                   # 8-byte Reload
	xorq	-112(%rsp), %rdi                # 8-byte Folded Reload
	movq	-8(%rsp), %rbx                  # 8-byte Reload
	xorq	-72(%rsp), %rbx                 # 8-byte Folded Reload
	xorq	%rdi, %rbx
	xorq	%r14, %rcx
	xorq	%r9, %rdx
	xorq	%r8, %r12
	xorq	%r10, %rax
	xorq	%rsi, %rbx
	rorxq	$63, %rax, %rdi
	xorq	%rdx, %rdi
	rorxq	$63, %rdx, %rdx
	xorq	%rbx, %rdx
	movq	%rdx, %r10
	movq	%rdx, 88(%rsp)                  # 8-byte Spill
	rorxq	$63, %rbx, %rbx
	xorq	%r12, %rbx
	rorxq	$63, %r12, %r11
	xorq	%rcx, %r11
	rorxq	$63, %rcx, %rdx
	xorq	%rax, %rdx
	movq	-56(%rsp), %rcx                 # 8-byte Reload
	xorq	%r10, %rcx
	movq	-128(%rsp), %rax                # 8-byte Reload
	xorq	%r11, %rax
	rorxq	$20, %rax, %rax
	xorq	%rdi, %r13
	rorxq	$21, %r13, %r10
	movl	$2147483649, %r12d              # imm = 0x80000001
	addq	$32906, %r12                    # imm = 0x808A
	xorq	%rcx, %r12
	andnq	%r10, %rax, %rbp
	xorq	%rbp, %r12
	movq	%r12, -128(%rsp)                # 8-byte Spill
	xorq	%rbx, %r15
	rorxq	$43, %r15, %r9
	xorq	%rdx, %rsi
	rorxq	$50, %rsi, %rsi
	andnq	%rsi, %r9, %rbp
	xorq	%r10, %rbp
	movq	%rbp, 56(%rsp)                  # 8-byte Spill
	andnq	%r9, %r10, %r10
	andnq	%rcx, %rsi, %rbp
	xorq	%r9, %rbp
	movq	%rbp, -104(%rsp)                # 8-byte Spill
	xorq	%rax, %r10
	movq	%r10, -56(%rsp)                 # 8-byte Spill
	andnq	%rax, %rcx, %rax
	xorq	%rsi, %rax
	movq	%rax, 16(%rsp)                  # 8-byte Spill
	movq	-64(%rsp), %rax                 # 8-byte Reload
	xorq	%rbx, %rax
	rorxq	$36, %rax, %rax
	movq	-112(%rsp), %rcx                # 8-byte Reload
	xorq	%rdx, %rcx
	rorxq	$44, %rcx, %rsi
	movq	-120(%rsp), %rcx                # 8-byte Reload
	movq	88(%rsp), %r12                  # 8-byte Reload
	xorq	%r12, %rcx
	rorxq	$61, %rcx, %r9
	movq	-80(%rsp), %rcx                 # 8-byte Reload
	xorq	%r11, %rcx
	rorxq	$19, %rcx, %r10
	xorq	%rdi, %r8
	rorxq	$3, %r8, %r8
	andnq	%rax, %r8, %r15
	xorq	%r10, %r15
	movq	%r15, 32(%rsp)                  # 8-byte Spill
	andnq	%r10, %r9, %rcx
	andnq	%r8, %r10, %r10
	xorq	%r9, %r10
	movq	%r10, -64(%rsp)                 # 8-byte Spill
	andnq	%r9, %rsi, %r9
	xorq	%rax, %r9
	movq	%r9, -80(%rsp)                  # 8-byte Spill
	xorq	%rsi, %rcx
	movq	%rcx, 80(%rsp)                  # 8-byte Spill
	andnq	%rsi, %rax, %rax
	xorq	%r8, %rax
	movq	%rax, -120(%rsp)                # 8-byte Spill
	movq	-40(%rsp), %rax                 # 8-byte Reload
	xorq	%r11, %rax
	rorxq	$63, %rax, %rax
	movq	-88(%rsp), %rsi                 # 8-byte Reload
	xorq	%rdi, %rsi
	rorxq	$58, %rsi, %rsi
	movq	-32(%rsp), %r8                  # 8-byte Reload
	xorq	%rbx, %r8
	rorxq	$39, %r8, %r8
	movq	-72(%rsp), %rcx                 # 8-byte Reload
	xorq	%rdx, %rcx
	rorxq	$56, %rcx, %r9
	xorq	%r12, %r14
	rorxq	$46, %r14, %r10
	andnq	%rax, %r10, %r14
	xorq	%r9, %r14
	movq	%r14, -112(%rsp)                # 8-byte Spill
	andnq	%r9, %r8, %r14
	andnq	%r10, %r9, %r15
	xorq	%r8, %r15
	andnq	%r8, %rsi, %rcx
	xorq	%rax, %rcx
	movq	%rcx, -72(%rsp)                 # 8-byte Spill
	xorq	%rsi, %r14
	movq	%r14, -48(%rsp)                 # 8-byte Spill
	andnq	%rsi, %rax, %rax
	xorq	%r10, %rax
	movq	%rax, -32(%rsp)                 # 8-byte Spill
	movq	8(%rsp), %rax                   # 8-byte Reload
	xorq	%rdx, %rax
	rorxq	$37, %rax, %rax
	movq	-16(%rsp), %rsi                 # 8-byte Reload
	xorq	%r12, %rsi
	rorxq	$28, %rsi, %rsi
	movq	-24(%rsp), %r8                  # 8-byte Reload
	xorq	%r11, %r8
	rorxq	$54, %r8, %r8
	movq	-96(%rsp), %r9                  # 8-byte Reload
	xorq	%rdi, %r9
	rorxq	$49, %r9, %r10
	movq	(%rsp), %rcx                    # 8-byte Reload
	xorq	%rbx, %rcx
	rorxq	$8, %rcx, %r13
	andnq	%rax, %r13, %rbp
	xorq	%r10, %rbp
	andnq	%r10, %r8, %r14
	andnq	%r13, %r10, %r9
	xorq	%r8, %r9
	movq	%r9, -96(%rsp)                  # 8-byte Spill
	andnq	%r8, %rsi, %r9
	xorq	%rax, %r9
	movq	%r9, 64(%rsp)                   # 8-byte Spill
	xorq	%rsi, %r14
	andnq	%rsi, %rax, %rax
	xorq	%r13, %rax
	movq	%rax, (%rsp)                    # 8-byte Spill
	xorq	48(%rsp), %rdi                  # 8-byte Folded Reload
	xorq	24(%rsp), %rbx                  # 8-byte Folded Reload
	xorq	-8(%rsp), %rdx                  # 8-byte Folded Reload
	movq	%r12, %r8
	xorq	40(%rsp), %r8                   # 8-byte Folded Reload
	xorq	72(%rsp), %r11                  # 8-byte Folded Reload
	rorxq	$2, %rdi, %rax
	rorxq	$9, %rbx, %rsi
	rorxq	$25, %rdx, %rcx
	rorxq	$23, %r8, %rdi
	rorxq	$62, %r11, %r11
	andnq	%rax, %r11, %r10
	xorq	%rdi, %r10
	movq	%r10, 72(%rsp)                  # 8-byte Spill
	andnq	%rdi, %rcx, %rdx
	andnq	%r11, %rdi, %r8
	xorq	%rcx, %r8
	andnq	%rcx, %rsi, %r12
	xorq	%rax, %r12
	xorq	%rsi, %rdx
	movq	%rdx, %rdi
	movq	%rdx, 40(%rsp)                  # 8-byte Spill
	andnq	%rsi, %rax, %rdx
	xorq	%r11, %rdx
	movq	-128(%rsp), %rax                # 8-byte Reload
	xorq	-80(%rsp), %rax                 # 8-byte Folded Reload
	movq	-72(%rsp), %r11                 # 8-byte Reload
	xorq	%r9, %r11
	xorq	%rax, %r11
	movq	-56(%rsp), %rax                 # 8-byte Reload
	movq	80(%rsp), %r9                   # 8-byte Reload
	xorq	%r9, %rax
	movq	-48(%rsp), %rbx                 # 8-byte Reload
	xorq	%r14, %rbx
	xorq	%rax, %rbx
	movq	56(%rsp), %rax                  # 8-byte Reload
	xorq	-64(%rsp), %rax                 # 8-byte Folded Reload
	movq	%r15, %r13
	xorq	-96(%rsp), %r13                 # 8-byte Folded Reload
	xorq	%rax, %r13
	movq	-104(%rsp), %rsi                # 8-byte Reload
	xorq	32(%rsp), %rsi                  # 8-byte Folded Reload
	movq	-112(%rsp), %rax                # 8-byte Reload
	xorq	%rbp, %rax
	xorq	%rsi, %rax
	movq	16(%rsp), %rsi                  # 8-byte Reload
	xorq	-120(%rsp), %rsi                # 8-byte Folded Reload
	movq	-32(%rsp), %rcx                 # 8-byte Reload
	xorq	(%rsp), %rcx                    # 8-byte Folded Reload
	xorq	%rsi, %rcx
	xorq	%r12, %r11
	xorq	%rdi, %rbx
	xorq	%r8, %r13
	xorq	%r10, %rax
	xorq	%rdx, %rcx
	rorxq	$63, %rax, %rdi
	xorq	%rbx, %rdi
	rorxq	$63, %rbx, %rbx
	xorq	%rcx, %rbx
	rorxq	$63, %rcx, %rsi
	xorq	%r13, %rsi
	rorxq	$63, %r13, %rcx
	xorq	%r11, %rcx
	rorxq	$63, %r11, %r11
	xorq	%rax, %r11
	movq	-128(%rsp), %r10                # 8-byte Reload
	xorq	%rbx, %r10
	movq	%r9, %rax
	xorq	%rcx, %rax
	rorxq	$20, %rax, %rax
	xorq	%rdi, %r15
	rorxq	$21, %r15, %r9
	movabsq	$-9223372036854775680, %r15     # imm = 0x8000000000000080
	leaq	11(%r15), %r13
	xorq	%r10, %r13
	andnq	%r9, %rax, %r15
	xorq	%r15, %r13
	xorq	%rsi, %rbp
	rorxq	$43, %rbp, %r15
	xorq	%r11, %rdx
	rorxq	$50, %rdx, %rdx
	andnq	%rdx, %r15, %rbp
	xorq	%r9, %rbp
	movq	%rbp, 48(%rsp)                  # 8-byte Spill
	andnq	%r15, %r9, %r9
	andnq	%r10, %rdx, %rbp
	xorq	%r15, %rbp
	movq	%rbp, -88(%rsp)                 # 8-byte Spill
	xorq	%rax, %r9
	movq	%r9, -40(%rsp)                  # 8-byte Spill
	andnq	%rax, %r10, %rax
	xorq	%rdx, %rax
	movq	%rax, 8(%rsp)                   # 8-byte Spill
	movq	-104(%rsp), %rax                # 8-byte Reload
	xorq	%rsi, %rax
	rorxq	$36, %rax, %rax
	movq	-120(%rsp), %rdx                # 8-byte Reload
	xorq	%r11, %rdx
	rorxq	$44, %rdx, %rdx
	movq	-72(%rsp), %r9                  # 8-byte Reload
	xorq	%rbx, %r9
	rorxq	$61, %r9, %r9
	xorq	%rcx, %r14
	rorxq	$19, %r14, %r14
	xorq	%rdi, %r8
	rorxq	$3, %r8, %r8
	andnq	%rax, %r8, %r15
	xorq	%r14, %r15
	movq	%r15, 24(%rsp)                  # 8-byte Spill
	andnq	%r14, %r9, %r10
	andnq	%r8, %r14, %r14
	xorq	%r9, %r14
	movq	%r14, -24(%rsp)                 # 8-byte Spill
	andnq	%r9, %rdx, %r9
	xorq	%rax, %r9
	movq	%r9, -16(%rsp)                  # 8-byte Spill
	xorq	%rdx, %r10
	movq	%r10, -72(%rsp)                 # 8-byte Spill
	andnq	%rdx, %rax, %rax
	xorq	%r8, %rax
	movq	%rax, -128(%rsp)                # 8-byte Spill
	movq	-56(%rsp), %rax                 # 8-byte Reload
	xorq	%rcx, %rax
	rorxq	$63, %rax, %rax
	movq	-64(%rsp), %rdx                 # 8-byte Reload
	xorq	%rdi, %rdx
	rorxq	$58, %rdx, %rdx
	movq	-112(%rsp), %r8                 # 8-byte Reload
	xorq	%rsi, %r8
	rorxq	$39, %r8, %r8
	movq	(%rsp), %r9                     # 8-byte Reload
	xorq	%r11, %r9
	rorxq	$56, %r9, %r9
	xorq	%rbx, %r12
	rorxq	$46, %r12, %r14
	andnq	%rax, %r14, %r10
	xorq	%r9, %r10
	movq	%r10, -104(%rsp)                # 8-byte Spill
	andnq	%r9, %r8, %r15
	andnq	%r14, %r9, %r12
	xorq	%r8, %r12
	andnq	%r8, %rdx, %r8
	xorq	%rax, %r8
	movq	%r8, -112(%rsp)                 # 8-byte Spill
	xorq	%rdx, %r15
	movq	%r15, -56(%rsp)                 # 8-byte Spill
	andnq	%rdx, %rax, %rax
	xorq	%r14, %rax
	movq	%rax, -8(%rsp)                  # 8-byte Spill
	movq	16(%rsp), %rax                  # 8-byte Reload
	xorq	%r11, %rax
	rorxq	$37, %rax, %rax
	movq	-80(%rsp), %rdx                 # 8-byte Reload
	xorq	%rbx, %rdx
	rorxq	$28, %rdx, %rdx
	movq	-48(%rsp), %r8                  # 8-byte Reload
	xorq	%rcx, %r8
	rorxq	$54, %r8, %r8
	movq	-96(%rsp), %r9                  # 8-byte Reload
	xorq	%rdi, %r9
	rorxq	$49, %r9, %r14
	movq	72(%rsp), %r9                   # 8-byte Reload
	xorq	%rsi, %r9
	rorxq	$8, %r9, %rbp
	andnq	%rax, %rbp, %r9
	xorq	%r14, %r9
	andnq	%r14, %r8, %r10
	andnq	%rbp, %r14, %r14
	xorq	%r8, %r14
	movq	%r14, -120(%rsp)                # 8-byte Spill
	andnq	%r8, %rdx, %r8
	xorq	%rax, %r8
	movq	%r8, %r14
	movq	%r8, (%rsp)                     # 8-byte Spill
	xorq	%rdx, %r10
	movq	%r10, -80(%rsp)                 # 8-byte Spill
	andnq	%rdx, %rax, %rax
	xorq	%rbp, %rax
	movq	%rax, -48(%rsp)                 # 8-byte Spill
	xorq	56(%rsp), %rdi                  # 8-byte Folded Reload
	xorq	32(%rsp), %rsi                  # 8-byte Folded Reload
	xorq	-32(%rsp), %r11                 # 8-byte Folded Reload
	xorq	64(%rsp), %rbx                  # 8-byte Folded Reload
	xorq	40(%rsp), %rcx                  # 8-byte Folded Reload
	rorxq	$2, %rdi, %rax
	rorxq	$9, %rsi, %rdx
	rorxq	$25, %r11, %rsi
	rorxq	$23, %rbx, %rdi
	rorxq	$62, %rcx, %rcx
	andnq	%rax, %rcx, %r10
	xorq	%rdi, %r10
	movq	%r10, 40(%rsp)                  # 8-byte Spill
	andnq	%rdi, %rsi, %r11
	andnq	%rcx, %rdi, %r8
	xorq	%rsi, %r8
	andnq	%rsi, %rdx, %r15
	xorq	%rax, %r15
	xorq	%rdx, %r11
	movq	%r11, %rbx
	movq	%r11, 64(%rsp)                  # 8-byte Spill
	andnq	%rdx, %rax, %rdx
	xorq	%rcx, %rdx
	movq	%r13, %rax
	xorq	-16(%rsp), %rax                 # 8-byte Folded Reload
	movq	-112(%rsp), %r11                # 8-byte Reload
	xorq	%r14, %r11
	xorq	%rax, %r11
	movq	-40(%rsp), %rax                 # 8-byte Reload
	xorq	-72(%rsp), %rax                 # 8-byte Folded Reload
	movq	-56(%rsp), %rdi                 # 8-byte Reload
	xorq	-80(%rsp), %rdi                 # 8-byte Folded Reload
	xorq	%rax, %rdi
	movq	48(%rsp), %rax                  # 8-byte Reload
	xorq	-24(%rsp), %rax                 # 8-byte Folded Reload
	movq	%r12, %rbp
	xorq	-120(%rsp), %rbp                # 8-byte Folded Reload
	xorq	%rax, %rbp
	movq	-88(%rsp), %rsi                 # 8-byte Reload
	xorq	24(%rsp), %rsi                  # 8-byte Folded Reload
	movq	-104(%rsp), %rax                # 8-byte Reload
	xorq	%r9, %rax
	xorq	%rsi, %rax
	movq	8(%rsp), %rsi                   # 8-byte Reload
	xorq	-128(%rsp), %rsi                # 8-byte Folded Reload
	movq	-8(%rsp), %rcx                  # 8-byte Reload
	xorq	-48(%rsp), %rcx                 # 8-byte Folded Reload
	xorq	%rsi, %rcx
	xorq	%r15, %r11
	xorq	%rbx, %rdi
	xorq	%r8, %rbp
	xorq	%r10, %rax
	xorq	%rdx, %rcx
	rorxq	$63, %rax, %rbx
	xorq	%rdi, %rbx
	rorxq	$63, %rdi, %r14
	xorq	%rcx, %r14
	rorxq	$63, %rcx, %rsi
	xorq	%rbp, %rsi
	rorxq	$63, %rbp, %rdi
	xorq	%r11, %rdi
	rorxq	$63, %r11, %rbp
	xorq	%rax, %rbp
	xorq	%r14, %r13
	movq	-72(%rsp), %rax                 # 8-byte Reload
	xorq	%rdi, %rax
	rorxq	$20, %rax, %rax
	xorq	%rbx, %r12
	rorxq	$21, %r12, %r10
	movabsq	$-9223372036854775680, %rcx     # imm = 0x8000000000000080
	addq	$32777, %rcx                    # imm = 0x8009
	xorq	%r13, %rcx
	andnq	%r10, %rax, %r11
	xorq	%r11, %rcx
	movq	%rcx, -72(%rsp)                 # 8-byte Spill
	xorq	%rsi, %r9
	rorxq	$43, %r9, %r9
	xorq	%rbp, %rdx
	rorxq	$50, %rdx, %rdx
	andnq	%rdx, %r9, %rcx
	xorq	%r10, %rcx
	movq	%rcx, 56(%rsp)                  # 8-byte Spill
	andnq	%r9, %r10, %rcx
	andnq	%r13, %rdx, %r10
	xorq	%r9, %r10
	movq	%r10, -64(%rsp)                 # 8-byte Spill
	xorq	%rax, %rcx
	movq	%rcx, -32(%rsp)                 # 8-byte Spill
	andnq	%rax, %r13, %rax
	xorq	%rdx, %rax
	movq	%rax, 16(%rsp)                  # 8-byte Spill
	movq	-88(%rsp), %rax                 # 8-byte Reload
	xorq	%rsi, %rax
	rorxq	$36, %rax, %rax
	movq	-128(%rsp), %rcx                # 8-byte Reload
	xorq	%rbp, %rcx
	rorxq	$44, %rcx, %rdx
	movq	-112(%rsp), %rcx                # 8-byte Reload
	xorq	%r14, %rcx
	rorxq	$61, %rcx, %r9
	movq	-80(%rsp), %rcx                 # 8-byte Reload
	xorq	%rdi, %rcx
	rorxq	$19, %rcx, %r10
	xorq	%rbx, %r8
	rorxq	$3, %r8, %r8
	andnq	%rax, %r8, %rcx
	xorq	%r10, %rcx
	movq	%rcx, 32(%rsp)                  # 8-byte Spill
	andnq	%r10, %r9, %r11
	andnq	%r8, %r10, %rcx
	xorq	%r9, %rcx
	movq	%rcx, -88(%rsp)                 # 8-byte Spill
	andnq	%r9, %rdx, %rcx
	xorq	%rax, %rcx
	movq	%rcx, -80(%rsp)                 # 8-byte Spill
	xorq	%rdx, %r11
	movq	%r11, 72(%rsp)                  # 8-byte Spill
	andnq	%rdx, %rax, %rax
	xorq	%r8, %rax
	movq	%rax, -128(%rsp)                # 8-byte Spill
	movq	-40(%rsp), %rax                 # 8-byte Reload
	xorq	%rdi, %rax
	rorxq	$63, %rax, %rax
	movq	-24(%rsp), %rcx                 # 8-byte Reload
	xorq	%rbx, %rcx
	rorxq	$58, %rcx, %rdx
	movq	-104(%rsp), %rcx                # 8-byte Reload
	xorq	%rsi, %rcx
	rorxq	$39, %rcx, %r8
	movq	-48(%rsp), %rcx                 # 8-byte Reload
	xorq	%rbp, %rcx
	rorxq	$56, %rcx, %r9
	xorq	%r14, %r15
	rorxq	$46, %r15, %r11
	andnq	%rax, %r11, %rcx
	xorq	%r9, %rcx
	movq	%rcx, -96(%rsp)                 # 8-byte Spill
	andnq	%r9, %r8, %rcx
	andnq	%r11, %r9, %r9
	xorq	%r8, %r9
	movq	%r9, -24(%rsp)                  # 8-byte Spill
	andnq	%r8, %rdx, %r8
	xorq	%rax, %r8
	movq	%r8, -40(%rsp)                  # 8-byte Spill
	xorq	%rdx, %rcx
	movq	%rcx, -112(%rsp)                # 8-byte Spill
	andnq	%rdx, %rax, %rax
	xorq	%r11, %rax
	movq	%rax, -48(%rsp)                 # 8-byte Spill
	movq	8(%rsp), %rax                   # 8-byte Reload
	xorq	%rbp, %rax
	rorxq	$37, %rax, %rcx
	movq	-16(%rsp), %rax                 # 8-byte Reload
	xorq	%r14, %rax
	rorxq	$28, %rax, %rdx
	movq	-56(%rsp), %rax                 # 8-byte Reload
	xorq	%rdi, %rax
	rorxq	$54, %rax, %r8
	movq	-120(%rsp), %rax                # 8-byte Reload
	xorq	%rbx, %rax
	rorxq	$49, %rax, %r11
	movq	40(%rsp), %rax                  # 8-byte Reload
	xorq	%rsi, %rax
	rorxq	$8, %rax, %rax
	andnq	%rcx, %rax, %r13
	xorq	%r11, %r13
	andnq	%r11, %r8, %r15
	andnq	%rax, %r11, %r10
	xorq	%r8, %r10
	movq	%r10, 8(%rsp)                   # 8-byte Spill
	andnq	%r8, %rdx, %r10
	xorq	%rcx, %r10
	movq	%r10, 40(%rsp)                  # 8-byte Spill
	xorq	%rdx, %r15
	movq	%r15, -104(%rsp)                # 8-byte Spill
	andnq	%rdx, %rcx, %rcx
	xorq	%rax, %rcx
	movq	%rcx, -56(%rsp)                 # 8-byte Spill
	xorq	48(%rsp), %rbx                  # 8-byte Folded Reload
	xorq	24(%rsp), %rsi                  # 8-byte Folded Reload
	xorq	-8(%rsp), %rbp                  # 8-byte Folded Reload
	xorq	(%rsp), %r14                    # 8-byte Folded Reload
	xorq	64(%rsp), %rdi                  # 8-byte Folded Reload
	rorxq	$2, %rbx, %rax
	rorxq	$9, %rsi, %rcx
	rorxq	$25, %rbp, %rdx
	rorxq	$23, %r14, %rsi
	rorxq	$62, %rdi, %rdi
	andnq	%rax, %rdi, %r11
	xorq	%rsi, %r11
	movq	%r11, (%rsp)                    # 8-byte Spill
	andnq	%rsi, %rdx, %rbx
	andnq	%rdi, %rsi, %r8
	xorq	%rdx, %r8
	andnq	%rdx, %rcx, %r9
	xorq	%rax, %r9
	movq	%r9, 80(%rsp)                   # 8-byte Spill
	xorq	%rcx, %rbx
	movq	%rbx, 64(%rsp)                  # 8-byte Spill
	andnq	%rcx, %rax, %rax
	xorq	%rdi, %rax
	movq	-72(%rsp), %r12                 # 8-byte Reload
	movq	%r12, %rdx
	xorq	-80(%rsp), %rdx                 # 8-byte Folded Reload
	movq	-40(%rsp), %rcx                 # 8-byte Reload
	xorq	%r10, %rcx
	xorq	%rdx, %rcx
	movq	-32(%rsp), %rsi                 # 8-byte Reload
	movq	72(%rsp), %r10                  # 8-byte Reload
	xorq	%r10, %rsi
	movq	-112(%rsp), %rdx                # 8-byte Reload
	xorq	%r15, %rdx
	xorq	%rsi, %rdx
	movq	56(%rsp), %rdi                  # 8-byte Reload
	xorq	-88(%rsp), %rdi                 # 8-byte Folded Reload
	movq	-24(%rsp), %rsi                 # 8-byte Reload
	xorq	8(%rsp), %rsi                   # 8-byte Folded Reload
	xorq	%rdi, %rsi
	movq	-64(%rsp), %rdi                 # 8-byte Reload
	xorq	32(%rsp), %rdi                  # 8-byte Folded Reload
	movq	-96(%rsp), %rbp                 # 8-byte Reload
	xorq	%r13, %rbp
	xorq	%rdi, %rbp
	movq	16(%rsp), %rdi                  # 8-byte Reload
	xorq	-128(%rsp), %rdi                # 8-byte Folded Reload
	movq	-48(%rsp), %r14                 # 8-byte Reload
	xorq	-56(%rsp), %r14                 # 8-byte Folded Reload
	xorq	%rdi, %r14
	xorq	%r9, %rcx
	xorq	%rbx, %rdx
	xorq	%r8, %rsi
	xorq	%r11, %rbp
	xorq	%rax, %r14
	rorxq	$63, %rbp, %rbx
	xorq	%rdx, %rbx
	rorxq	$63, %rdx, %rdi
	xorq	%r14, %rdi
	rorxq	$63, %r14, %rdx
	xorq	%rsi, %rdx
	rorxq	$63, %rsi, %rsi
	xorq	%rcx, %rsi
	rorxq	$63, %rcx, %rcx
	xorq	%rbp, %rcx
	movq	%r12, %r15
	xorq	%rdi, %r15
	xorq	%rsi, %r10
	rorxq	$20, %r10, %r12
	movq	-24(%rsp), %r9                  # 8-byte Reload
	xorq	%rbx, %r9
	rorxq	$21, %r9, %r10
	movabsq	$-9223372036854775680, %r14     # imm = 0x8000000000000080
	leaq	32643(%r14), %rbp
	xorq	%r15, %rbp
	andnq	%r10, %r12, %r14
	xorq	%r14, %rbp
	xorq	%rdx, %r13
	rorxq	$43, %r13, %r9
	xorq	%rcx, %rax
	rorxq	$50, %rax, %rax
	andnq	%rax, %r9, %r14
	xorq	%r10, %r14
	movq	%r14, 48(%rsp)                  # 8-byte Spill
	andnq	%r9, %r10, %r10
	movq	%r15, %r14
	andnq	%r15, %rax, %r15
	xorq	%r9, %r15
	movq	%r15, -8(%rsp)                  # 8-byte Spill
	xorq	%r12, %r10
	movq	%r10, -24(%rsp)                 # 8-byte Spill
	andnq	%r12, %r14, %r9
	xorq	%rax, %r9
	movq	%r9, -16(%rsp)                  # 8-byte Spill
	movq	-64(%rsp), %rax                 # 8-byte Reload
	xorq	%rdx, %rax
	rorxq	$36, %rax, %rax
	movq	-128(%rsp), %r9                 # 8-byte Reload
	xorq	%rcx, %r9
	rorxq	$44, %r9, %r9
	movq	-40(%rsp), %r10                 # 8-byte Reload
	xorq	%rdi, %r10
	rorxq	$61, %r10, %r10
	movq	-104(%rsp), %r11                # 8-byte Reload
	xorq	%rsi, %r11
	rorxq	$19, %r11, %r14
	xorq	%rbx, %r8
	rorxq	$3, %r8, %r8
	andnq	%rax, %r8, %r15
	xorq	%r14, %r15
	movq	%r15, 24(%rsp)                  # 8-byte Spill
	andnq	%r14, %r10, %r11
	andnq	%r8, %r14, %r14
	xorq	%r10, %r14
	movq	%r14, -104(%rsp)                # 8-byte Spill
	andnq	%r10, %r9, %r10
	xorq	%rax, %r10
	movq	%r10, -40(%rsp)                 # 8-byte Spill
	xorq	%r9, %r11
	movq	%r11, -72(%rsp)                 # 8-byte Spill
	andnq	%r9, %rax, %rax
	xorq	%r8, %rax
	movq	%rax, -120(%rsp)                # 8-byte Spill
	movq	-32(%rsp), %rax                 # 8-byte Reload
	xorq	%rsi, %rax
	rorxq	$63, %rax, %rax
	movq	-88(%rsp), %r8                  # 8-byte Reload
	xorq	%rbx, %r8
	rorxq	$58, %r8, %r9
	movq	-96(%rsp), %r8                  # 8-byte Reload
	xorq	%rdx, %r8
	rorxq	$39, %r8, %r10
	movq	-56(%rsp), %r8                  # 8-byte Reload
	xorq	%rcx, %r8
	rorxq	$56, %r8, %r8
	movq	80(%rsp), %r11                  # 8-byte Reload
	xorq	%rdi, %r11
	rorxq	$46, %r11, %r11
	andnq	%rax, %r11, %r14
	xorq	%r8, %r14
	movq	%r14, -32(%rsp)                 # 8-byte Spill
	andnq	%r8, %r10, %r14
	andnq	%r11, %r8, %r12
	xorq	%r10, %r12
	andnq	%r10, %r9, %r8
	xorq	%rax, %r8
	movq	%r8, -88(%rsp)                  # 8-byte Spill
	xorq	%r9, %r14
	movq	%r14, -64(%rsp)                 # 8-byte Spill
	andnq	%r9, %rax, %rax
	xorq	%r11, %rax
	movq	%rax, -56(%rsp)                 # 8-byte Spill
	movq	16(%rsp), %rax                  # 8-byte Reload
	xorq	%rcx, %rax
	rorxq	$37, %rax, %rax
	movq	-80(%rsp), %r9                  # 8-byte Reload
	xorq	%rdi, %r9
	rorxq	$28, %r9, %r9
	movq	-112(%rsp), %r10                # 8-byte Reload
	xorq	%rsi, %r10
	rorxq	$54, %r10, %r10
	movq	8(%rsp), %r11                   # 8-byte Reload
	xorq	%rbx, %r11
	rorxq	$49, %r11, %r11
	movq	(%rsp), %r14                    # 8-byte Reload
	xorq	%rdx, %r14
	rorxq	$8, %r14, %r14
	andnq	%rax, %r14, %r15
	xorq	%r11, %r15
	andnq	%r11, %r10, %r13
	andnq	%r14, %r11, %r11
	xorq	%r10, %r11
	movq	%r11, -80(%rsp)                 # 8-byte Spill
	andnq	%r10, %r9, %r10
	xorq	%rax, %r10
	movq	%r10, %r11
	movq	%r10, (%rsp)                    # 8-byte Spill
	xorq	%r9, %r13
	andnq	%r9, %rax, %rax
	xorq	%r14, %rax
	movq	%rax, -128(%rsp)                # 8-byte Spill
	xorq	56(%rsp), %rbx                  # 8-byte Folded Reload
	xorq	32(%rsp), %rdx                  # 8-byte Folded Reload
	xorq	-48(%rsp), %rcx                 # 8-byte Folded Reload
	xorq	40(%rsp), %rdi                  # 8-byte Folded Reload
	xorq	64(%rsp), %rsi                  # 8-byte Folded Reload
	rorxq	$2, %rbx, %rax
	rorxq	$9, %rdx, %rdx
	rorxq	$25, %rcx, %rcx
	rorxq	$23, %rdi, %rdi
	rorxq	$62, %rsi, %r9
	andnq	%rax, %r9, %r8
	xorq	%rdi, %r8
	movq	%r8, 64(%rsp)                   # 8-byte Spill
	andnq	%rdi, %rcx, %rsi
	andnq	%r9, %rdi, %r10
	xorq	%rcx, %r10
	andnq	%rcx, %rdx, %r14
	xorq	%rax, %r14
	xorq	%rdx, %rsi
	movq	%rsi, %rdi
	movq	%rsi, 40(%rsp)                  # 8-byte Spill
	andnq	%rdx, %rax, %rsi
	xorq	%r9, %rsi
	movq	%rbp, %rax
	xorq	-40(%rsp), %rax                 # 8-byte Folded Reload
	movq	-88(%rsp), %r9                  # 8-byte Reload
	xorq	%r11, %r9
	xorq	%rax, %r9
	movq	-24(%rsp), %rax                 # 8-byte Reload
	xorq	-72(%rsp), %rax                 # 8-byte Folded Reload
	movq	-64(%rsp), %rbx                 # 8-byte Reload
	xorq	%r13, %rbx
	xorq	%rax, %rbx
	movq	48(%rsp), %rax                  # 8-byte Reload
	xorq	-104(%rsp), %rax                # 8-byte Folded Reload
	movq	%r12, %r11
	xorq	-80(%rsp), %r11                 # 8-byte Folded Reload
	xorq	%rax, %r11
	movq	-8(%rsp), %rdx                  # 8-byte Reload
	xorq	24(%rsp), %rdx                  # 8-byte Folded Reload
	movq	-32(%rsp), %rax                 # 8-byte Reload
	xorq	%r15, %rax
	xorq	%rdx, %rax
	movq	-16(%rsp), %rdx                 # 8-byte Reload
	xorq	-120(%rsp), %rdx                # 8-byte Folded Reload
	movq	-56(%rsp), %rcx                 # 8-byte Reload
	xorq	-128(%rsp), %rcx                # 8-byte Folded Reload
	xorq	%rdx, %rcx
	xorq	%r14, %r9
	xorq	%rdi, %rbx
	xorq	%r10, %r11
	xorq	%r8, %rax
	xorq	%rsi, %rcx
	rorxq	$63, %rax, %rdi
	xorq	%rbx, %rdi
	rorxq	$63, %rbx, %rbx
	xorq	%rcx, %rbx
	rorxq	$63, %rcx, %rcx
	xorq	%r11, %rcx
	rorxq	$63, %r11, %rdx
	xorq	%r9, %rdx
	rorxq	$63, %r9, %r9
	xorq	%rax, %r9
	xorq	%rbx, %rbp
	movq	-72(%rsp), %rax                 # 8-byte Reload
	xorq	%rdx, %rax
	rorxq	$20, %rax, %rax
	xorq	%rdi, %r12
	rorxq	$21, %r12, %r8
	movabsq	$-9223372036854775680, %r11     # imm = 0x8000000000000080
	leaq	32642(%r11), %r12
	xorq	%rbp, %r12
	andnq	%r8, %rax, %r11
	xorq	%r11, %r12
	movq	%r12, -96(%rsp)                 # 8-byte Spill
	xorq	%rcx, %r15
	rorxq	$43, %r15, %r11
	xorq	%r9, %rsi
	rorxq	$50, %rsi, %rsi
	andnq	%rsi, %r11, %r15
	xorq	%r8, %r15
	movq	%r15, 56(%rsp)                  # 8-byte Spill
	andnq	%r11, %r8, %r8
	andnq	%rbp, %rsi, %r15
	xorq	%r11, %r15
	movq	%r15, 16(%rsp)                  # 8-byte Spill
	xorq	%rax, %r8
	movq	%r8, -48(%rsp)                  # 8-byte Spill
	andnq	%rax, %rbp, %rax
	xorq	%rsi, %rax
	movq	%rax, 8(%rsp)                   # 8-byte Spill
	movq	-8(%rsp), %rax                  # 8-byte Reload
	xorq	%rcx, %rax
	rorxq	$36, %rax, %rax
	movq	-120(%rsp), %rsi                # 8-byte Reload
	xorq	%r9, %rsi
	rorxq	$44, %rsi, %rsi
	movq	-88(%rsp), %r8                  # 8-byte Reload
	xorq	%rbx, %r8
	rorxq	$61, %r8, %r8
	xorq	%rdx, %r13
	rorxq	$19, %r13, %r11
	xorq	%rdi, %r10
	rorxq	$3, %r10, %r10
	andnq	%rax, %r10, %r15
	xorq	%r11, %r15
	movq	%r15, 32(%rsp)                  # 8-byte Spill
	andnq	%r11, %r8, %r13
	andnq	%r10, %r11, %r11
	xorq	%r8, %r11
	movq	%r11, -88(%rsp)                 # 8-byte Spill
	andnq	%r8, %rsi, %r8
	xorq	%rax, %r8
	movq	%r8, -8(%rsp)                   # 8-byte Spill
	xorq	%rsi, %r13
	andnq	%rsi, %rax, %rax
	xorq	%r10, %rax
	movq	%rax, -112(%rsp)                # 8-byte Spill
	movq	-24(%rsp), %rax                 # 8-byte Reload
	xorq	%rdx, %rax
	rorxq	$63, %rax, %rax
	movq	-104(%rsp), %rsi                # 8-byte Reload
	xorq	%rdi, %rsi
	rorxq	$58, %rsi, %rsi
	movq	-32(%rsp), %r8                  # 8-byte Reload
	xorq	%rcx, %r8
	rorxq	$39, %r8, %r8
	movq	-128(%rsp), %r10                # 8-byte Reload
	xorq	%r9, %r10
	rorxq	$56, %r10, %r10
	xorq	%rbx, %r14
	rorxq	$46, %r14, %r11
	andnq	%rax, %r11, %r14
	xorq	%r10, %r14
	movq	%r14, -104(%rsp)                # 8-byte Spill
	andnq	%r10, %r8, %r15
	andnq	%r11, %r10, %r12
	xorq	%r8, %r12
	andnq	%r8, %rsi, %r8
	xorq	%rax, %r8
	movq	%r8, -120(%rsp)                 # 8-byte Spill
	xorq	%rsi, %r15
	movq	%r15, -24(%rsp)                 # 8-byte Spill
	andnq	%rsi, %rax, %rax
	xorq	%r11, %rax
	movq	%rax, -32(%rsp)                 # 8-byte Spill
	movq	-16(%rsp), %rax                 # 8-byte Reload
	xorq	%r9, %rax
	rorxq	$37, %rax, %rax
	movq	-40(%rsp), %rsi                 # 8-byte Reload
	xorq	%rbx, %rsi
	rorxq	$28, %rsi, %rsi
	movq	-64(%rsp), %r8                  # 8-byte Reload
	xorq	%rdx, %r8
	rorxq	$54, %r8, %r8
	movq	-80(%rsp), %r10                 # 8-byte Reload
	xorq	%rdi, %r10
	rorxq	$49, %r10, %r10
	movq	64(%rsp), %r11                  # 8-byte Reload
	xorq	%rcx, %r11
	rorxq	$8, %r11, %r15
	andnq	%rax, %r15, %r11
	xorq	%r10, %r11
	andnq	%r10, %r8, %rbp
	andnq	%r15, %r10, %r10
	xorq	%r8, %r10
	movq	%r10, -64(%rsp)                 # 8-byte Spill
	andnq	%r8, %rsi, %r8
	xorq	%rax, %r8
	movq	%r8, %r10
	movq	%r8, -72(%rsp)                  # 8-byte Spill
	xorq	%rsi, %rbp
	andnq	%rsi, %rax, %rax
	xorq	%r15, %rax
	movq	%rax, -128(%rsp)                # 8-byte Spill
	xorq	48(%rsp), %rdi                  # 8-byte Folded Reload
	xorq	24(%rsp), %rcx                  # 8-byte Folded Reload
	xorq	-56(%rsp), %r9                  # 8-byte Folded Reload
	xorq	(%rsp), %rbx                    # 8-byte Folded Reload
	xorq	40(%rsp), %rdx                  # 8-byte Folded Reload
	rorxq	$2, %rdi, %rax
	rorxq	$9, %rcx, %rcx
	rorxq	$25, %r9, %rsi
	rorxq	$23, %rbx, %rdi
	rorxq	$62, %rdx, %r8
	andnq	%rax, %r8, %r14
	xorq	%rdi, %r14
	movq	%r14, (%rsp)                    # 8-byte Spill
	andnq	%rdi, %rsi, %rdx
	andnq	%r8, %rdi, %r9
	xorq	%rsi, %r9
	andnq	%rsi, %rcx, %r15
	xorq	%rax, %r15
	xorq	%rcx, %rdx
	movq	%rdx, %rdi
	movq	%rdx, 40(%rsp)                  # 8-byte Spill
	andnq	%rcx, %rax, %rdx
	xorq	%r8, %rdx
	movq	-96(%rsp), %rax                 # 8-byte Reload
	xorq	-8(%rsp), %rax                  # 8-byte Folded Reload
	movq	-120(%rsp), %rbx                # 8-byte Reload
	xorq	%r10, %rbx
	xorq	%rax, %rbx
	movq	-48(%rsp), %rax                 # 8-byte Reload
	xorq	%r13, %rax
	movq	-24(%rsp), %r8                  # 8-byte Reload
	xorq	%rbp, %r8
	xorq	%rax, %r8
	movq	56(%rsp), %rax                  # 8-byte Reload
	xorq	-88(%rsp), %rax                 # 8-byte Folded Reload
	movq	%r12, %r10
	xorq	-64(%rsp), %r10                 # 8-byte Folded Reload
	xorq	%rax, %r10
	movq	16(%rsp), %rsi                  # 8-byte Reload
	xorq	32(%rsp), %rsi                  # 8-byte Folded Reload
	movq	-104(%rsp), %rax                # 8-byte Reload
	xorq	%r11, %rax
	xorq	%rsi, %rax
	movq	8(%rsp), %rsi                   # 8-byte Reload
	xorq	-112(%rsp), %rsi                # 8-byte Folded Reload
	movq	-32(%rsp), %rcx                 # 8-byte Reload
	xorq	-128(%rsp), %rcx                # 8-byte Folded Reload
	xorq	%rsi, %rcx
	xorq	%r15, %rbx
	xorq	%rdi, %r8
	xorq	%r9, %r10
	xorq	%r14, %rax
	xorq	%rdx, %rcx
	rorxq	$63, %rax, %rdi
	xorq	%r8, %rdi
	rorxq	$63, %r8, %r8
	xorq	%rcx, %r8
	rorxq	$63, %rcx, %rsi
	xorq	%r10, %rsi
	rorxq	$63, %r10, %rcx
	xorq	%rbx, %rcx
	rorxq	$63, %rbx, %rbx
	xorq	%rax, %rbx
	movq	-96(%rsp), %r14                 # 8-byte Reload
	xorq	%r8, %r14
	xorq	%rcx, %r13
	rorxq	$20, %r13, %rax
	xorq	%rdi, %r12
	rorxq	$21, %r12, %r10
	movq	%r14, %r13
	movq	%r14, %r12
	movabsq	$-9223372036854775680, %r14     # imm = 0x8000000000000080
	xorq	%r14, %r13
	andnq	%r10, %rax, %r14
	xorq	%r14, %r13
	movq	%r13, -16(%rsp)                 # 8-byte Spill
	xorq	%rsi, %r11
	rorxq	$43, %r11, %r11
	xorq	%rbx, %rdx
	rorxq	$50, %rdx, %rdx
	andnq	%rdx, %r11, %r14
	xorq	%r10, %r14
	movq	%r14, 48(%rsp)                  # 8-byte Spill
	andnq	%r11, %r10, %r10
	xorq	%rax, %r10
	movq	%r10, -40(%rsp)                 # 8-byte Spill
	andnq	%rax, %r12, %rax
	andnq	%r12, %rdx, %r10
	xorq	%r11, %r10
	movq	%r10, 24(%rsp)                  # 8-byte Spill
	xorq	%rdx, %rax
	movq	%rax, -80(%rsp)                 # 8-byte Spill
	movq	16(%rsp), %rax                  # 8-byte Reload
	xorq	%rsi, %rax
	rorxq	$36, %rax, %rax
	movq	-112(%rsp), %rdx                # 8-byte Reload
	xorq	%rbx, %rdx
	rorxq	$44, %rdx, %rdx
	movq	-120(%rsp), %r10                # 8-byte Reload
	xorq	%r8, %r10
	rorxq	$61, %r10, %r10
	xorq	%rcx, %rbp
	rorxq	$19, %rbp, %r11
	xorq	%rdi, %r9
	rorxq	$3, %r9, %r9
	andnq	%rax, %r9, %r14
	xorq	%r11, %r14
	movq	%r14, 16(%rsp)                  # 8-byte Spill
	andnq	%r11, %r10, %r14
	andnq	%r9, %r11, %r11
	xorq	%r10, %r11
	movq	%r11, -112(%rsp)                # 8-byte Spill
	andnq	%r10, %rdx, %r10
	xorq	%rax, %r10
	movq	%r10, -56(%rsp)                 # 8-byte Spill
	xorq	%rdx, %r14
	movq	%r14, 72(%rsp)                  # 8-byte Spill
	andnq	%rdx, %rax, %rax
	xorq	%r9, %rax
	movq	%rax, -120(%rsp)                # 8-byte Spill
	movq	-48(%rsp), %rax                 # 8-byte Reload
	xorq	%rcx, %rax
	rorxq	$63, %rax, %rax
	movq	-88(%rsp), %rdx                 # 8-byte Reload
	xorq	%rdi, %rdx
	rorxq	$58, %rdx, %rdx
	movq	-104(%rsp), %r9                 # 8-byte Reload
	xorq	%rsi, %r9
	rorxq	$39, %r9, %r10
	movq	-128(%rsp), %r9                 # 8-byte Reload
	xorq	%rbx, %r9
	rorxq	$56, %r9, %r9
	xorq	%r8, %r15
	rorxq	$46, %r15, %r14
	andnq	%rax, %r14, %r11
	xorq	%r9, %r11
	movq	%r11, -88(%rsp)                 # 8-byte Spill
	andnq	%r9, %r10, %r15
	andnq	%r14, %r9, %r12
	xorq	%r10, %r12
	andnq	%r10, %rdx, %r9
	xorq	%rax, %r9
	movq	%r9, -48(%rsp)                  # 8-byte Spill
	xorq	%rdx, %r15
	movq	%r15, -96(%rsp)                 # 8-byte Spill
	andnq	%rdx, %rax, %rax
	xorq	%r14, %rax
	movq	%rax, -104(%rsp)                # 8-byte Spill
	movq	8(%rsp), %rax                   # 8-byte Reload
	xorq	%rbx, %rax
	rorxq	$37, %rax, %rax
	movq	-8(%rsp), %rdx                  # 8-byte Reload
	xorq	%r8, %rdx
	rorxq	$28, %rdx, %rdx
	movq	-24(%rsp), %r10                 # 8-byte Reload
	xorq	%rcx, %r10
	rorxq	$54, %r10, %r10
	movq	-64(%rsp), %r9                  # 8-byte Reload
	xorq	%rdi, %r9
	rorxq	$49, %r9, %r14
	movq	(%rsp), %r9                     # 8-byte Reload
	xorq	%rsi, %r9
	rorxq	$8, %r9, %r15
	andnq	%rax, %r15, %rbp
	xorq	%r14, %rbp
	andnq	%r14, %r10, %r13
	andnq	%r15, %r14, %r9
	xorq	%r10, %r9
	movq	%r9, -128(%rsp)                 # 8-byte Spill
	andnq	%r10, %rdx, %r9
	xorq	%rax, %r9
	movq	%r9, (%rsp)                     # 8-byte Spill
	xorq	%rdx, %r13
	movq	%r13, -8(%rsp)                  # 8-byte Spill
	andnq	%rdx, %rax, %rax
	xorq	%r15, %rax
	movq	%rax, 8(%rsp)                   # 8-byte Spill
	xorq	56(%rsp), %rdi                  # 8-byte Folded Reload
	xorq	32(%rsp), %rsi                  # 8-byte Folded Reload
	xorq	-32(%rsp), %rbx                 # 8-byte Folded Reload
	xorq	-72(%rsp), %r8                  # 8-byte Folded Reload
	xorq	40(%rsp), %rcx                  # 8-byte Folded Reload
	rorxq	$2, %rdi, %rax
	rorxq	$9, %rsi, %rdx
	rorxq	$25, %rbx, %rsi
	rorxq	$23, %r8, %rdi
	rorxq	$62, %rcx, %rcx
	andnq	%rax, %rcx, %r11
	xorq	%rdi, %r11
	movq	%r11, 64(%rsp)                  # 8-byte Spill
	andnq	%rdi, %rsi, %r8
	andnq	%rcx, %rdi, %rbx
	xorq	%rsi, %rbx
	andnq	%rsi, %rdx, %r14
	xorq	%rax, %r14
	xorq	%rdx, %r8
	movq	%r8, %rsi
	movq	%r8, 40(%rsp)                   # 8-byte Spill
	andnq	%rdx, %rax, %r10
	xorq	%rcx, %r10
	movq	-16(%rsp), %rax                 # 8-byte Reload
	xorq	-56(%rsp), %rax                 # 8-byte Folded Reload
	movq	-48(%rsp), %rdi                 # 8-byte Reload
	xorq	%r9, %rdi
	xorq	%rax, %rdi
	movq	-40(%rsp), %rcx                 # 8-byte Reload
	movq	72(%rsp), %r9                   # 8-byte Reload
	xorq	%r9, %rcx
	movq	-96(%rsp), %rax                 # 8-byte Reload
	xorq	%r13, %rax
	xorq	%rcx, %rax
	movq	48(%rsp), %rcx                  # 8-byte Reload
	xorq	-112(%rsp), %rcx                # 8-byte Folded Reload
	movq	%r12, %r8
	xorq	-128(%rsp), %r8                 # 8-byte Folded Reload
	xorq	%rcx, %r8
	movq	24(%rsp), %rcx                  # 8-byte Reload
	xorq	16(%rsp), %rcx                  # 8-byte Folded Reload
	movq	-88(%rsp), %r15                 # 8-byte Reload
	xorq	%rbp, %r15
	xorq	%rcx, %r15
	movq	-80(%rsp), %rcx                 # 8-byte Reload
	xorq	-120(%rsp), %rcx                # 8-byte Folded Reload
	movq	-104(%rsp), %rdx                # 8-byte Reload
	xorq	8(%rsp), %rdx                   # 8-byte Folded Reload
	xorq	%rcx, %rdx
	xorq	%r14, %rdi
	xorq	%rsi, %rax
	xorq	%rbx, %r8
	xorq	%r11, %r15
	xorq	%r10, %rdx
	rorxq	$63, %r15, %rcx
	xorq	%rax, %rcx
	movq	%rcx, %r11
	movq	%rcx, 88(%rsp)                  # 8-byte Spill
	rorxq	$63, %rax, %rsi
	xorq	%rdx, %rsi
	rorxq	$63, %rdx, %rdx
	xorq	%r8, %rdx
	rorxq	$63, %r8, %r13
	xorq	%rdi, %r13
	rorxq	$63, %rdi, %rdi
	xorq	%r15, %rdi
	movq	-16(%rsp), %rax                 # 8-byte Reload
	xorq	%rsi, %rax
	movq	%r9, %rcx
	xorq	%r13, %rcx
	rorxq	$20, %rcx, %r8
	xorq	%r11, %r12
	rorxq	$21, %r12, %r9
	xorq	%rdx, %rbp
	rorxq	$43, %rbp, %r15
	xorq	%rdi, %r10
	rorxq	$50, %r10, %rbp
	andnq	%rax, %rbp, %r10
	movq	%rax, %rcx
	xorq	%r15, %r10
	movq	%r10, 32(%rsp)                  # 8-byte Spill
	andnq	%r15, %r9, %rax
	andnq	%rbp, %r15, %r10
	xorq	%r9, %r10
	movq	%r10, 56(%rsp)                  # 8-byte Spill
	andnq	%r9, %r8, %r9
	xorq	%rcx, %r9
	movq	%r9, 80(%rsp)                   # 8-byte Spill
	xorq	%r8, %rax
	movq	%rax, -32(%rsp)                 # 8-byte Spill
	andnq	%r8, %rcx, %r8
	xorq	%rbp, %r8
	movq	%r8, -16(%rsp)                  # 8-byte Spill
	movq	24(%rsp), %rax                  # 8-byte Reload
	xorq	%rdx, %rax
	rorxq	$36, %rax, %r8
	movq	-120(%rsp), %rax                # 8-byte Reload
	xorq	%rdi, %rax
	rorxq	$44, %rax, %r9
	movq	-48(%rsp), %rax                 # 8-byte Reload
	xorq	%rsi, %rax
	rorxq	$61, %rax, %r11
	movq	-8(%rsp), %rax                  # 8-byte Reload
	xorq	%r13, %rax
	rorxq	$19, %rax, %r15
	movq	88(%rsp), %r10                  # 8-byte Reload
	xorq	%r10, %rbx
	rorxq	$3, %rbx, %rbx
	andnq	%r8, %rbx, %r12
	xorq	%r15, %r12
	movq	%r12, 24(%rsp)                  # 8-byte Spill
	andnq	%r15, %r11, %r12
	andnq	%rbx, %r15, %rax
	xorq	%r11, %rax
	movq	%rax, -64(%rsp)                 # 8-byte Spill
	andnq	%r11, %r9, %rax
	xorq	%r8, %rax
	movq	%rax, -48(%rsp)                 # 8-byte Spill
	xorq	%r9, %r12
	movq	%r12, -72(%rsp)                 # 8-byte Spill
	andnq	%r9, %r8, %rax
	xorq	%rbx, %rax
	movq	%rax, -24(%rsp)                 # 8-byte Spill
	movq	-40(%rsp), %r8                  # 8-byte Reload
	xorq	%r13, %r8
	rorxq	$63, %r8, %r8
	movq	-112(%rsp), %rax                # 8-byte Reload
	xorq	%r10, %rax
	rorxq	$58, %rax, %r9
	movq	-88(%rsp), %rax                 # 8-byte Reload
	xorq	%rdx, %rax
	rorxq	$39, %rax, %r11
	movq	8(%rsp), %rax                   # 8-byte Reload
	xorq	%rdi, %rax
	rorxq	$56, %rax, %rbx
	xorq	%rsi, %r14
	rorxq	$46, %r14, %r14
	andnq	%r8, %r14, %rax
	xorq	%rbx, %rax
	movq	%rax, -112(%rsp)                # 8-byte Spill
	andnq	%rbx, %r11, %rax
	andnq	%r14, %rbx, %rbx
	xorq	%r11, %rbx
	andnq	%r11, %r9, %rcx
	xorq	%r8, %rcx
	movq	%rcx, -120(%rsp)                # 8-byte Spill
	xorq	%r9, %rax
	movq	%rax, -88(%rsp)                 # 8-byte Spill
	andnq	%r9, %r8, %rax
	xorq	%r14, %rax
	movq	%rax, -8(%rsp)                  # 8-byte Spill
	movq	-80(%rsp), %r8                  # 8-byte Reload
	xorq	%rdi, %r8
	rorxq	$37, %r8, %r8
	movq	-56(%rsp), %rax                 # 8-byte Reload
	xorq	%rsi, %rax
	rorxq	$28, %rax, %r11
	movq	-96(%rsp), %rax                 # 8-byte Reload
	xorq	%r13, %rax
	rorxq	$54, %rax, %r14
	movq	-128(%rsp), %rax                # 8-byte Reload
	xorq	%r10, %rax
	rorxq	$49, %rax, %r15
	movq	64(%rsp), %rax                  # 8-byte Reload
	xorq	%rdx, %rax
	rorxq	$8, %rax, %rbp
	andnq	%r8, %rbp, %r9
	xorq	%r15, %r9
	andnq	%r15, %r14, %r12
	andnq	%rbp, %r15, %rax
	xorq	%r14, %rax
	movq	%rax, -96(%rsp)                 # 8-byte Spill
	andnq	%r14, %r11, %rax
	xorq	%r8, %rax
	movq	%rax, %r14
	movq	%rax, 64(%rsp)                  # 8-byte Spill
	xorq	%r11, %r12
	movq	%r12, -80(%rsp)                 # 8-byte Spill
	andnq	%r11, %r8, %rax
	xorq	%rbp, %rax
	movq	%rax, -56(%rsp)                 # 8-byte Spill
	xorq	48(%rsp), %r10                  # 8-byte Folded Reload
	xorq	16(%rsp), %rdx                  # 8-byte Folded Reload
	xorq	-104(%rsp), %rdi                # 8-byte Folded Reload
	xorq	(%rsp), %rsi                    # 8-byte Folded Reload
	xorq	40(%rsp), %r13                  # 8-byte Folded Reload
	rorxq	$2, %r10, %rcx
	rorxq	$9, %rdx, %rdx
	rorxq	$25, %rdi, %rdi
	rorxq	$23, %rsi, %rsi
	rorxq	$62, %r13, %rax
	andnq	%rcx, %rax, %r8
	xorq	%rsi, %r8
	movq	%r8, %r13
	movq	%r8, (%rsp)                     # 8-byte Spill
	andnq	%rsi, %rdi, %r11
	andnq	%rax, %rsi, %r8
	xorq	%rdi, %r8
	andnq	%rdi, %rdx, %r15
	xorq	%rcx, %r15
	xorq	%rdx, %r11
	movq	%r11, %rdi
	movq	%r11, 72(%rsp)                  # 8-byte Spill
	andnq	%rdx, %rcx, %r11
	xorq	%rax, %r11
	movq	80(%rsp), %r10                  # 8-byte Reload
	xorq	$32778, %r10                    # imm = 0x800A
	movq	-48(%rsp), %rcx                 # 8-byte Reload
	xorq	-120(%rsp), %rcx                # 8-byte Folded Reload
	xorq	%r10, %rcx
	movq	%r14, %rax
	xorq	%r15, %rax
	xorq	%rcx, %rax
	movq	-32(%rsp), %rdx                 # 8-byte Reload
	xorq	-72(%rsp), %rdx                 # 8-byte Folded Reload
	movq	-88(%rsp), %rcx                 # 8-byte Reload
	xorq	%r12, %rcx
	xorq	%rdx, %rcx
	movq	56(%rsp), %rdx                  # 8-byte Reload
	xorq	-64(%rsp), %rdx                 # 8-byte Folded Reload
	movq	%rbx, %r14
	xorq	-96(%rsp), %r14                 # 8-byte Folded Reload
	xorq	%rdx, %r14
	movq	32(%rsp), %rdx                  # 8-byte Reload
	xorq	24(%rsp), %rdx                  # 8-byte Folded Reload
	movq	-112(%rsp), %rbp                # 8-byte Reload
	xorq	%r9, %rbp
	xorq	%rdx, %rbp
	movq	-16(%rsp), %rdx                 # 8-byte Reload
	xorq	-24(%rsp), %rdx                 # 8-byte Folded Reload
	movq	-8(%rsp), %rsi                  # 8-byte Reload
	xorq	-56(%rsp), %rsi                 # 8-byte Folded Reload
	xorq	%rdx, %rsi
	xorq	%rdi, %rcx
	xorq	%r8, %r14
	xorq	%r13, %rbp
	xorq	%r11, %rsi
	rorxq	$63, %rbp, %rdx
	xorq	%rcx, %rdx
	rorxq	$63, %rcx, %rdi
	xorq	%rsi, %rdi
	rorxq	$63, %rsi, %rsi
	xorq	%r14, %rsi
	rorxq	$63, %r14, %rcx
	xorq	%rax, %rcx
	rorxq	$63, %rax, %rax
	xorq	%rbp, %rax
	xorq	%rdi, %r10
	movq	-72(%rsp), %r14                 # 8-byte Reload
	xorq	%rcx, %r14
	rorxq	$20, %r14, %r14
	xorq	%rdx, %rbx
	rorxq	$21, %rbx, %rbx
	movabsq	$-9223372036854775680, %r12     # imm = 0x8000000000000080
	addq	$2147483530, %r12               # imm = 0x7FFFFF8A
	xorq	%r10, %r12
	andnq	%rbx, %r14, %rbp
	xorq	%rbp, %r12
	movq	%r12, 16(%rsp)                  # 8-byte Spill
	xorq	%rsi, %r9
	rorxq	$43, %r9, %r9
	xorq	%rax, %r11
	rorxq	$50, %r11, %r11
	andnq	%r11, %r9, %rbp
	xorq	%rbx, %rbp
	movq	%rbp, 48(%rsp)                  # 8-byte Spill
	andnq	%r9, %rbx, %rbx
	andnq	%r10, %r11, %rbp
	xorq	%r9, %rbp
	movq	%rbp, -104(%rsp)                # 8-byte Spill
	xorq	%r14, %rbx
	movq	%rbx, -40(%rsp)                 # 8-byte Spill
	andnq	%r14, %r10, %r9
	xorq	%r11, %r9
	movq	%r9, 8(%rsp)                    # 8-byte Spill
	movq	32(%rsp), %r9                   # 8-byte Reload
	xorq	%rsi, %r9
	rorxq	$36, %r9, %r9
	movq	-24(%rsp), %r10                 # 8-byte Reload
	xorq	%rax, %r10
	rorxq	$44, %r10, %r10
	movq	-120(%rsp), %r11                # 8-byte Reload
	xorq	%rdi, %r11
	rorxq	$61, %r11, %r11
	movq	-80(%rsp), %rbx                 # 8-byte Reload
	xorq	%rcx, %rbx
	rorxq	$19, %rbx, %rbx
	xorq	%rdx, %r8
	rorxq	$3, %r8, %r8
	andnq	%r9, %r8, %r14
	xorq	%rbx, %r14
	movq	%r14, 32(%rsp)                  # 8-byte Spill
	andnq	%rbx, %r11, %r14
	andnq	%r8, %rbx, %rbx
	xorq	%r11, %rbx
	movq	%rbx, -24(%rsp)                 # 8-byte Spill
	andnq	%r11, %r10, %r11
	xorq	%r9, %r11
	movq	%r11, -80(%rsp)                 # 8-byte Spill
	xorq	%r10, %r14
	movq	%r14, -128(%rsp)                # 8-byte Spill
	andnq	%r10, %r9, %r9
	xorq	%r8, %r9
	movq	%r9, -120(%rsp)                 # 8-byte Spill
	movq	-32(%rsp), %r8                  # 8-byte Reload
	xorq	%rcx, %r8
	rorxq	$63, %r8, %r8
	movq	-64(%rsp), %r9                  # 8-byte Reload
	xorq	%rdx, %r9
	rorxq	$58, %r9, %r9
	movq	-112(%rsp), %r10                # 8-byte Reload
	xorq	%rsi, %r10
	rorxq	$39, %r10, %r10
	movq	-56(%rsp), %r11                 # 8-byte Reload
	xorq	%rax, %r11
	rorxq	$56, %r11, %r11
	xorq	%rdi, %r15
	rorxq	$46, %r15, %rbx
	andnq	%r8, %rbx, %r14
	xorq	%r11, %r14
	movq	%r14, -112(%rsp)                # 8-byte Spill
	andnq	%r11, %r10, %r14
	andnq	%rbx, %r11, %r13
	xorq	%r10, %r13
	andnq	%r10, %r9, %r10
	xorq	%r8, %r10
	movq	%r10, -72(%rsp)                 # 8-byte Spill
	xorq	%r9, %r14
	movq	%r14, -56(%rsp)                 # 8-byte Spill
	andnq	%r9, %r8, %r8
	xorq	%rbx, %r8
	movq	%r8, -32(%rsp)                  # 8-byte Spill
	movq	-16(%rsp), %r8                  # 8-byte Reload
	xorq	%rax, %r8
	rorxq	$37, %r8, %r8
	movq	-48(%rsp), %r9                  # 8-byte Reload
	xorq	%rdi, %r9
	rorxq	$28, %r9, %r10
	movq	-88(%rsp), %r9                  # 8-byte Reload
	xorq	%rcx, %r9
	rorxq	$54, %r9, %rbx
	movq	-96(%rsp), %r9                  # 8-byte Reload
	xorq	%rdx, %r9
	rorxq	$49, %r9, %r14
	movq	(%rsp), %r9                     # 8-byte Reload
	xorq	%rsi, %r9
	rorxq	$8, %r9, %r15
	andnq	%r8, %r15, %r12
	xorq	%r14, %r12
	andnq	%r14, %rbx, %rbp
	andnq	%r15, %r14, %r14
	xorq	%rbx, %r14
	movq	%r14, -48(%rsp)                 # 8-byte Spill
	andnq	%rbx, %r10, %rbx
	xorq	%r8, %rbx
	movq	%rbx, 40(%rsp)                  # 8-byte Spill
	xorq	%r10, %rbp
	movq	%rbp, -88(%rsp)                 # 8-byte Spill
	andnq	%r10, %r8, %r8
	xorq	%r15, %r8
	movq	%r8, (%rsp)                     # 8-byte Spill
	xorq	56(%rsp), %rdx                  # 8-byte Folded Reload
	xorq	24(%rsp), %rsi                  # 8-byte Folded Reload
	xorq	-8(%rsp), %rax                  # 8-byte Folded Reload
	xorq	64(%rsp), %rdi                  # 8-byte Folded Reload
	xorq	72(%rsp), %rcx                  # 8-byte Folded Reload
	rorxq	$2, %rdx, %rdx
	rorxq	$9, %rsi, %rsi
	rorxq	$25, %rax, %rax
	rorxq	$23, %rdi, %rdi
	rorxq	$62, %rcx, %rcx
	andnq	%rdx, %rcx, %r11
	xorq	%rdi, %r11
	movq	%r11, 72(%rsp)                  # 8-byte Spill
	andnq	%rdi, %rax, %r9
	andnq	%rcx, %rdi, %r8
	xorq	%rax, %r8
	andnq	%rax, %rsi, %r14
	xorq	%rdx, %r14
	xorq	%rsi, %r9
	movq	%r9, 64(%rsp)                   # 8-byte Spill
	andnq	%rsi, %rdx, %r10
	xorq	%rcx, %r10
	movq	16(%rsp), %rax                  # 8-byte Reload
	xorq	-80(%rsp), %rax                 # 8-byte Folded Reload
	movq	-72(%rsp), %r15                 # 8-byte Reload
	xorq	%rbx, %r15
	xorq	%rax, %r15
	movq	-40(%rsp), %rax                 # 8-byte Reload
	xorq	-128(%rsp), %rax                # 8-byte Folded Reload
	movq	-56(%rsp), %rdi                 # 8-byte Reload
	xorq	%rbp, %rdi
	xorq	%rax, %rdi
	movq	48(%rsp), %rax                  # 8-byte Reload
	xorq	-24(%rsp), %rax                 # 8-byte Folded Reload
	movq	%r13, %rbx
	xorq	-48(%rsp), %rbx                 # 8-byte Folded Reload
	xorq	%rax, %rbx
	movq	-104(%rsp), %rdx                # 8-byte Reload
	xorq	32(%rsp), %rdx                  # 8-byte Folded Reload
	movq	-112(%rsp), %rax                # 8-byte Reload
	xorq	%r12, %rax
	xorq	%rdx, %rax
	movq	8(%rsp), %rdx                   # 8-byte Reload
	xorq	-120(%rsp), %rdx                # 8-byte Folded Reload
	movq	-32(%rsp), %rcx                 # 8-byte Reload
	xorq	(%rsp), %rcx                    # 8-byte Folded Reload
	xorq	%rdx, %rcx
	xorq	%r14, %r15
	xorq	%r9, %rdi
	xorq	%r8, %rbx
	xorq	%r11, %rax
	xorq	%r10, %rcx
	rorxq	$63, %rax, %rsi
	xorq	%rdi, %rsi
	rorxq	$63, %rdi, %rdi
	xorq	%rcx, %rdi
	rorxq	$63, %rcx, %rdx
	xorq	%rbx, %rdx
	rorxq	$63, %rbx, %rcx
	xorq	%r15, %rcx
	rorxq	$63, %r15, %r15
	xorq	%rax, %r15
	movq	16(%rsp), %r9                   # 8-byte Reload
	xorq	%rdi, %r9
	movq	-128(%rsp), %rax                # 8-byte Reload
	xorq	%rcx, %rax
	rorxq	$20, %rax, %rax
	xorq	%rsi, %r13
	rorxq	$21, %r13, %r11
	movq	%r9, %rbp
	movq	%r9, %r13
	movabsq	$-9223372034707259263, %rbx     # imm = 0x8000000080008081
	xorq	%rbx, %rbp
	andnq	%r11, %rax, %rbx
	xorq	%rbx, %rbp
	movq	%rbp, -128(%rsp)                # 8-byte Spill
	xorq	%rdx, %r12
	rorxq	$43, %r12, %r9
	xorq	%r15, %r10
	rorxq	$50, %r10, %r10
	andnq	%r10, %r9, %rbx
	xorq	%r11, %rbx
	movq	%rbx, 56(%rsp)                  # 8-byte Spill
	andnq	%r9, %r11, %r11
	xorq	%rax, %r11
	movq	%r11, -16(%rsp)                 # 8-byte Spill
	andnq	%rax, %r13, %rax
	andnq	%r13, %r10, %r11
	xorq	%r9, %r11
	movq	%r11, -64(%rsp)                 # 8-byte Spill
	xorq	%r10, %rax
	movq	%rax, 16(%rsp)                  # 8-byte Spill
	movq	-104(%rsp), %rax                # 8-byte Reload
	xorq	%rdx, %rax
	rorxq	$36, %rax, %rax
	movq	-120(%rsp), %r9                 # 8-byte Reload
	xorq	%r15, %r9
	rorxq	$44, %r9, %r9
	movq	-72(%rsp), %r10                 # 8-byte Reload
	xorq	%rdi, %r10
	rorxq	$61, %r10, %r10
	movq	-88(%rsp), %r11                 # 8-byte Reload
	xorq	%rcx, %r11
	rorxq	$19, %r11, %r11
	xorq	%rsi, %r8
	rorxq	$3, %r8, %r8
	andnq	%rax, %r8, %rbx
	xorq	%r11, %rbx
	movq	%rbx, 24(%rsp)                  # 8-byte Spill
	andnq	%r11, %r10, %rbx
	andnq	%r8, %r11, %r11
	xorq	%r10, %r11
	movq	%r11, -88(%rsp)                 # 8-byte Spill
	andnq	%r10, %r9, %r10
	xorq	%rax, %r10
	movq	%r10, -8(%rsp)                  # 8-byte Spill
	xorq	%r9, %rbx
	movq	%rbx, -72(%rsp)                 # 8-byte Spill
	andnq	%r9, %rax, %rax
	xorq	%r8, %rax
	movq	%rax, -96(%rsp)                 # 8-byte Spill
	movq	-40(%rsp), %rax                 # 8-byte Reload
	xorq	%rcx, %rax
	rorxq	$63, %rax, %rax
	movq	-24(%rsp), %r8                  # 8-byte Reload
	xorq	%rsi, %r8
	rorxq	$58, %r8, %r8
	movq	-112(%rsp), %r9                 # 8-byte Reload
	xorq	%rdx, %r9
	rorxq	$39, %r9, %r9
	movq	(%rsp), %r10                    # 8-byte Reload
	xorq	%r15, %r10
	rorxq	$56, %r10, %r10
	xorq	%rdi, %r14
	rorxq	$46, %r14, %rbx
	andnq	%rax, %rbx, %r11
	xorq	%r10, %r11
	movq	%r11, -104(%rsp)                # 8-byte Spill
	andnq	%r10, %r9, %r14
	andnq	%rbx, %r10, %r12
	xorq	%r9, %r12
	andnq	%r9, %r8, %r9
	xorq	%rax, %r9
	movq	%r9, -112(%rsp)                 # 8-byte Spill
	xorq	%r8, %r14
	movq	%r14, -24(%rsp)                 # 8-byte Spill
	andnq	%r8, %rax, %rax
	xorq	%rbx, %rax
	movq	%rax, -40(%rsp)                 # 8-byte Spill
	movq	8(%rsp), %rax                   # 8-byte Reload
	xorq	%r15, %rax
	rorxq	$37, %rax, %rax
	movq	-80(%rsp), %r8                  # 8-byte Reload
	xorq	%rdi, %r8
	rorxq	$28, %r8, %r8
	movq	-56(%rsp), %r9                  # 8-byte Reload
	xorq	%rcx, %r9
	rorxq	$54, %r9, %r9
	movq	-48(%rsp), %r10                 # 8-byte Reload
	xorq	%rsi, %r10
	rorxq	$49, %r10, %rbx
	movq	72(%rsp), %r10                  # 8-byte Reload
	xorq	%rdx, %r10
	rorxq	$8, %r10, %r13
	andnq	%rax, %r13, %r10
	xorq	%rbx, %r10
	andnq	%rbx, %r9, %r14
	andnq	%r13, %rbx, %rbx
	xorq	%r9, %rbx
	movq	%rbx, -80(%rsp)                 # 8-byte Spill
	andnq	%r9, %r8, %r11
	xorq	%rax, %r11
	movq	%r11, (%rsp)                    # 8-byte Spill
	xorq	%r8, %r14
	andnq	%r8, %rax, %rax
	xorq	%r13, %rax
	movq	%rax, -120(%rsp)                # 8-byte Spill
	xorq	48(%rsp), %rsi                  # 8-byte Folded Reload
	xorq	32(%rsp), %rdx                  # 8-byte Folded Reload
	xorq	-32(%rsp), %r15                 # 8-byte Folded Reload
	xorq	40(%rsp), %rdi                  # 8-byte Folded Reload
	xorq	64(%rsp), %rcx                  # 8-byte Folded Reload
	rorxq	$2, %rsi, %rax
	rorxq	$9, %rdx, %rdx
	rorxq	$25, %r15, %rsi
	rorxq	$23, %rdi, %rdi
	rorxq	$62, %rcx, %rcx
	andnq	%rax, %rcx, %rbx
	xorq	%rdi, %rbx
	movq	%rbx, 40(%rsp)                  # 8-byte Spill
	andnq	%rdi, %rsi, %r9
	andnq	%rcx, %rdi, %r8
	xorq	%rsi, %r8
	andnq	%rsi, %rdx, %rbp
	xorq	%rax, %rbp
	xorq	%rdx, %r9
	movq	%r9, 64(%rsp)                   # 8-byte Spill
	andnq	%rdx, %rax, %rdx
	xorq	%rcx, %rdx
	movq	-128(%rsp), %rax                # 8-byte Reload
	xorq	-8(%rsp), %rax                  # 8-byte Folded Reload
	movq	-112(%rsp), %r15                # 8-byte Reload
	xorq	%r11, %r15
	xorq	%rax, %r15
	movq	-16(%rsp), %rax                 # 8-byte Reload
	movq	-72(%rsp), %r11                 # 8-byte Reload
	xorq	%r11, %rax
	movq	-24(%rsp), %rdi                 # 8-byte Reload
	xorq	%r14, %rdi
	xorq	%rax, %rdi
	movq	56(%rsp), %rax                  # 8-byte Reload
	xorq	-88(%rsp), %rax                 # 8-byte Folded Reload
	movq	%r12, %r13
	xorq	-80(%rsp), %r13                 # 8-byte Folded Reload
	xorq	%rax, %r13
	movq	-64(%rsp), %rsi                 # 8-byte Reload
	xorq	24(%rsp), %rsi                  # 8-byte Folded Reload
	movq	-104(%rsp), %rax                # 8-byte Reload
	xorq	%r10, %rax
	xorq	%rsi, %rax
	movq	16(%rsp), %rsi                  # 8-byte Reload
	xorq	-96(%rsp), %rsi                 # 8-byte Folded Reload
	movq	-40(%rsp), %rcx                 # 8-byte Reload
	xorq	-120(%rsp), %rcx                # 8-byte Folded Reload
	xorq	%rsi, %rcx
	xorq	%rbp, %r15
	xorq	%r9, %rdi
	xorq	%r8, %r13
	xorq	%rbx, %rax
	xorq	%rdx, %rcx
	rorxq	$63, %rax, %r9
	xorq	%rdi, %r9
	rorxq	$63, %rdi, %rdi
	xorq	%rcx, %rdi
	rorxq	$63, %rcx, %rsi
	xorq	%r13, %rsi
	rorxq	$63, %r13, %rcx
	xorq	%r15, %rcx
	rorxq	$63, %r15, %r15
	xorq	%rax, %r15
	movq	-128(%rsp), %rbx                # 8-byte Reload
	xorq	%rdi, %rbx
	movq	%r11, %rax
	xorq	%rcx, %rax
	rorxq	$20, %rax, %rax
	xorq	%r9, %r12
	rorxq	$21, %r12, %r11
	movabsq	$-9223372036854775680, %r13     # imm = 0x8000000000000080
	orq	$32768, %r13                    # imm = 0x8000
	xorq	%rbx, %r13
	andnq	%r11, %rax, %r12
	xorq	%r12, %r13
	movq	%r13, -128(%rsp)                # 8-byte Spill
	xorq	%rsi, %r10
	rorxq	$43, %r10, %r10
	xorq	%r15, %rdx
	rorxq	$50, %rdx, %rdx
	andnq	%rdx, %r10, %r12
	xorq	%r11, %r12
	movq	%r12, 32(%rsp)                  # 8-byte Spill
	andnq	%r10, %r11, %r11
	andnq	%rbx, %rdx, %r12
	xorq	%r10, %r12
	movq	%r12, 48(%rsp)                  # 8-byte Spill
	xorq	%rax, %r11
	movq	%r11, -48(%rsp)                 # 8-byte Spill
	andnq	%rax, %rbx, %rax
	xorq	%rdx, %rax
	movq	%rax, 8(%rsp)                   # 8-byte Spill
	movq	-64(%rsp), %rax                 # 8-byte Reload
	xorq	%rsi, %rax
	rorxq	$36, %rax, %rax
	movq	-96(%rsp), %rdx                 # 8-byte Reload
	xorq	%r15, %rdx
	rorxq	$44, %rdx, %rdx
	movq	-112(%rsp), %r10                # 8-byte Reload
	xorq	%rdi, %r10
	rorxq	$61, %r10, %r10
	xorq	%rcx, %r14
	rorxq	$19, %r14, %r11
	xorq	%r9, %r8
	rorxq	$3, %r8, %r8
	andnq	%rax, %r8, %r14
	xorq	%r11, %r14
	movq	%r14, -32(%rsp)                 # 8-byte Spill
	andnq	%r11, %r10, %rbx
	andnq	%r8, %r11, %r11
	xorq	%r10, %r11
	movq	%r11, -64(%rsp)                 # 8-byte Spill
	andnq	%r10, %rdx, %r10
	xorq	%rax, %r10
	movq	%r10, -56(%rsp)                 # 8-byte Spill
	xorq	%rdx, %rbx
	movq	%rbx, -72(%rsp)                 # 8-byte Spill
	andnq	%rdx, %rax, %rax
	xorq	%r8, %rax
	movq	%rax, -112(%rsp)                # 8-byte Spill
	movq	-16(%rsp), %rax                 # 8-byte Reload
	xorq	%rcx, %rax
	rorxq	$63, %rax, %rax
	movq	-88(%rsp), %rdx                 # 8-byte Reload
	xorq	%r9, %rdx
	rorxq	$58, %rdx, %rdx
	movq	-104(%rsp), %r8                 # 8-byte Reload
	xorq	%rsi, %r8
	rorxq	$39, %r8, %r8
	movq	-120(%rsp), %r10                # 8-byte Reload
	xorq	%r15, %r10
	rorxq	$56, %r10, %r10
	xorq	%rdi, %rbp
	rorxq	$46, %rbp, %r11
	andnq	%rax, %r11, %rbx
	xorq	%r10, %rbx
	movq	%rbx, -104(%rsp)                # 8-byte Spill
	andnq	%r10, %r8, %rbx
	andnq	%r11, %r10, %r12
	xorq	%r8, %r12
	andnq	%r8, %rdx, %r8
	xorq	%rax, %r8
	movq	%r8, -16(%rsp)                  # 8-byte Spill
	xorq	%rdx, %rbx
	movq	%rbx, -96(%rsp)                 # 8-byte Spill
	andnq	%rdx, %rax, %rax
	xorq	%r11, %rax
	movq	%rax, -88(%rsp)                 # 8-byte Spill
	movq	16(%rsp), %rax                  # 8-byte Reload
	xorq	%r15, %rax
	rorxq	$37, %rax, %rax
	movq	-8(%rsp), %rdx                  # 8-byte Reload
	xorq	%rdi, %rdx
	rorxq	$28, %rdx, %rdx
	movq	-24(%rsp), %r8                  # 8-byte Reload
	xorq	%rcx, %r8
	rorxq	$54, %r8, %r8
	movq	-80(%rsp), %r10                 # 8-byte Reload
	xorq	%r9, %r10
	rorxq	$49, %r10, %r10
	movq	40(%rsp), %r11                  # 8-byte Reload
	xorq	%rsi, %r11
	rorxq	$8, %r11, %rbp
	andnq	%rax, %rbp, %r11
	xorq	%r10, %r11
	andnq	%r10, %r8, %r14
	andnq	%rbp, %r10, %r13
	xorq	%r8, %r13
	movq	%r13, 72(%rsp)                  # 8-byte Spill
	andnq	%r8, %rdx, %r8
	xorq	%rax, %r8
	movq	%r8, 40(%rsp)                   # 8-byte Spill
	xorq	%rdx, %r14
	movq	%r14, -8(%rsp)                  # 8-byte Spill
	andnq	%rdx, %rax, %rax
	xorq	%rbp, %rax
	movq	%rax, 16(%rsp)                  # 8-byte Spill
	xorq	56(%rsp), %r9                   # 8-byte Folded Reload
	xorq	24(%rsp), %rsi                  # 8-byte Folded Reload
	xorq	-40(%rsp), %r15                 # 8-byte Folded Reload
	xorq	(%rsp), %rdi                    # 8-byte Folded Reload
	xorq	64(%rsp), %rcx                  # 8-byte Folded Reload
	rorxq	$2, %r9, %rax
	rorxq	$9, %rsi, %rdx
	rorxq	$25, %r15, %rsi
	rorxq	$23, %rdi, %rdi
	rorxq	$62, %rcx, %rcx
	andnq	%rax, %rcx, %rbx
	xorq	%rdi, %rbx
	movq	%rbx, 64(%rsp)                  # 8-byte Spill
	andnq	%rdi, %rsi, %r9
	andnq	%rcx, %rdi, %r15
	xorq	%rsi, %r15
	andnq	%rsi, %rdx, %r10
	xorq	%rax, %r10
	xorq	%rdx, %r9
	movq	%r9, %rbp
	movq	%r9, (%rsp)                     # 8-byte Spill
	andnq	%rdx, %rax, %rdi
	xorq	%rcx, %rdi
	movq	-128(%rsp), %rax                # 8-byte Reload
	xorq	-56(%rsp), %rax                 # 8-byte Folded Reload
	movq	-16(%rsp), %rcx                 # 8-byte Reload
	xorq	%r8, %rcx
	xorq	%rax, %rcx
	movq	-48(%rsp), %rax                 # 8-byte Reload
	xorq	-72(%rsp), %rax                 # 8-byte Folded Reload
	movq	-96(%rsp), %r9                  # 8-byte Reload
	xorq	%r14, %r9
	xorq	%rax, %r9
	movq	32(%rsp), %rax                  # 8-byte Reload
	xorq	-64(%rsp), %rax                 # 8-byte Folded Reload
	movq	%r12, %rsi
	xorq	%r13, %rsi
	xorq	%rax, %rsi
	movq	48(%rsp), %r8                   # 8-byte Reload
	xorq	-32(%rsp), %r8                  # 8-byte Folded Reload
	movq	-104(%rsp), %rax                # 8-byte Reload
	xorq	%r11, %rax
	xorq	%r8, %rax
	movq	8(%rsp), %r8                    # 8-byte Reload
	xorq	-112(%rsp), %r8                 # 8-byte Folded Reload
	movq	-88(%rsp), %rdx                 # 8-byte Reload
	xorq	16(%rsp), %rdx                  # 8-byte Folded Reload
	xorq	%r8, %rdx
	xorq	%r10, %rcx
	xorq	%rbp, %r9
	xorq	%r15, %rsi
	xorq	%rbx, %rax
	xorq	%rdi, %rdx
	rorxq	$63, %rax, %r13
	xorq	%r9, %r13
	rorxq	$63, %r9, %rbp
	xorq	%rdx, %rbp
	rorxq	$63, %rdx, %r8
	xorq	%rsi, %r8
	rorxq	$63, %rsi, %r9
	xorq	%rcx, %r9
	rorxq	$63, %rcx, %rsi
	xorq	%rax, %rsi
	movq	-128(%rsp), %rax                # 8-byte Reload
	xorq	%rbp, %rax
	movq	-72(%rsp), %rcx                 # 8-byte Reload
	xorq	%r9, %rcx
	rorxq	$20, %rcx, %rdx
	xorq	%r13, %r12
	rorxq	$21, %r12, %r14
	movl	$2147483649, %ecx               # imm = 0x80000001
	xorq	%rax, %rcx
	andnq	%r14, %rdx, %r12
	xorq	%r12, %rcx
	movq	%rcx, -120(%rsp)                # 8-byte Spill
	xorq	%r8, %r11
	rorxq	$43, %r11, %r12
	xorq	%rsi, %rdi
	rorxq	$50, %rdi, %rdi
	andnq	%rdi, %r12, %rcx
	xorq	%r14, %rcx
	movq	%rcx, 56(%rsp)                  # 8-byte Spill
	andnq	%r12, %r14, %rcx
	andnq	%rax, %rdi, %r11
	xorq	%r12, %r11
	movq	%r11, -24(%rsp)                 # 8-byte Spill
	xorq	%rdx, %rcx
	movq	%rcx, -80(%rsp)                 # 8-byte Spill
	andnq	%rdx, %rax, %rax
	xorq	%rdi, %rax
	movq	%rax, 24(%rsp)                  # 8-byte Spill
	movq	48(%rsp), %rax                  # 8-byte Reload
	xorq	%r8, %rax
	rorxq	$36, %rax, %rax
	movq	-112(%rsp), %rcx                # 8-byte Reload
	xorq	%rsi, %rcx
	rorxq	$44, %rcx, %rdi
	movq	-16(%rsp), %rcx                 # 8-byte Reload
	xorq	%rbp, %rcx
	rorxq	$61, %rcx, %rbx
	movq	-8(%rsp), %rcx                  # 8-byte Reload
	xorq	%r9, %rcx
	rorxq	$19, %rcx, %r11
	xorq	%r13, %r15
	rorxq	$3, %r15, %r14
	andnq	%rax, %r14, %rcx
	xorq	%r11, %rcx
	movq	%rcx, 48(%rsp)                  # 8-byte Spill
	andnq	%r11, %rbx, %rdx
	andnq	%r14, %r11, %rcx
	xorq	%rbx, %rcx
	movq	%rcx, -40(%rsp)                 # 8-byte Spill
	andnq	%rbx, %rdi, %rcx
	xorq	%rax, %rcx
	movq	%rcx, -16(%rsp)                 # 8-byte Spill
	xorq	%rdi, %rdx
	movq	%rdx, -128(%rsp)                # 8-byte Spill
	andnq	%rdi, %rax, %rax
	xorq	%r14, %rax
	movq	%rax, -112(%rsp)                # 8-byte Spill
	movq	-48(%rsp), %rax                 # 8-byte Reload
	xorq	%r9, %rax
	rorxq	$63, %rax, %rax
	movq	-64(%rsp), %rcx                 # 8-byte Reload
	xorq	%r13, %rcx
	rorxq	$58, %rcx, %rdi
	movq	-104(%rsp), %rcx                # 8-byte Reload
	xorq	%r8, %rcx
	rorxq	$39, %rcx, %r11
	movq	16(%rsp), %rcx                  # 8-byte Reload
	xorq	%rsi, %rcx
	rorxq	$56, %rcx, %rbx
	xorq	%rbp, %r10
	rorxq	$46, %r10, %r10
	andnq	%rax, %r10, %rcx
	xorq	%rbx, %rcx
	movq	%rcx, -48(%rsp)                 # 8-byte Spill
	andnq	%rbx, %r11, %rcx
	andnq	%r10, %rbx, %r12
	xorq	%r11, %r12
	andnq	%r11, %rdi, %rdx
	xorq	%rax, %rdx
	movq	%rdx, -64(%rsp)                 # 8-byte Spill
	xorq	%rdi, %rcx
	movq	%rcx, -8(%rsp)                  # 8-byte Spill
	andnq	%rdi, %rax, %rax
	xorq	%r10, %rax
	movq	%rax, 16(%rsp)                  # 8-byte Spill
	movq	8(%rsp), %rax                   # 8-byte Reload
	xorq	%rsi, %rax
	rorxq	$37, %rax, %rcx
	movq	-56(%rsp), %rax                 # 8-byte Reload
	xorq	%rbp, %rax
	rorxq	$28, %rax, %rdi
	movq	-96(%rsp), %rax                 # 8-byte Reload
	xorq	%r9, %rax
	rorxq	$54, %rax, %r11
	movq	72(%rsp), %rax                  # 8-byte Reload
	xorq	%r13, %rax
	rorxq	$49, %rax, %r15
	movq	64(%rsp), %rax                  # 8-byte Reload
	xorq	%r8, %rax
	rorxq	$8, %rax, %rax
	andnq	%rcx, %rax, %r10
	xorq	%r15, %r10
	andnq	%r15, %r11, %r14
	andnq	%rax, %r15, %rdx
	xorq	%r11, %rdx
	movq	%rdx, 8(%rsp)                   # 8-byte Spill
	andnq	%r11, %rdi, %rbx
	xorq	%rcx, %rbx
	movq	%rbx, -96(%rsp)                 # 8-byte Spill
	xorq	%rdi, %r14
	movq	%r14, -104(%rsp)                # 8-byte Spill
	andnq	%rdi, %rcx, %rcx
	xorq	%rax, %rcx
	movq	%rcx, -56(%rsp)                 # 8-byte Spill
	xorq	32(%rsp), %r13                  # 8-byte Folded Reload
	xorq	-32(%rsp), %r8                  # 8-byte Folded Reload
	xorq	-88(%rsp), %rsi                 # 8-byte Folded Reload
	xorq	40(%rsp), %rbp                  # 8-byte Folded Reload
	xorq	(%rsp), %r9                     # 8-byte Folded Reload
	rorxq	$2, %r13, %rax
	rorxq	$9, %r8, %rcx
	rorxq	$25, %rsi, %rdx
	rorxq	$23, %rbp, %rdi
	rorxq	$62, %r9, %rsi
	andnq	%rax, %rsi, %r14
	xorq	%rdi, %r14
	movq	%r14, -32(%rsp)                 # 8-byte Spill
	andnq	%rdi, %rdx, %r8
	andnq	%rsi, %rdi, %r11
	xorq	%rdx, %r11
	andnq	%rdx, %rcx, %rbp
	xorq	%rax, %rbp
	xorq	%rcx, %r8
	movq	%r8, %r9
	movq	%r8, 32(%rsp)                   # 8-byte Spill
	andnq	%rcx, %rax, %rdi
	xorq	%rsi, %rdi
	movq	-120(%rsp), %rax                # 8-byte Reload
	xorq	-16(%rsp), %rax                 # 8-byte Folded Reload
	movq	-64(%rsp), %rcx                 # 8-byte Reload
	xorq	%rbx, %rcx
	xorq	%rax, %rcx
	movq	-80(%rsp), %rax                 # 8-byte Reload
	movq	-128(%rsp), %r15                # 8-byte Reload
	xorq	%r15, %rax
	movq	-8(%rsp), %rdx                  # 8-byte Reload
	xorq	-104(%rsp), %rdx                # 8-byte Folded Reload
	xorq	%rax, %rdx
	movq	56(%rsp), %rax                  # 8-byte Reload
	xorq	-40(%rsp), %rax                 # 8-byte Folded Reload
	movq	%r12, %rsi
	xorq	8(%rsp), %rsi                   # 8-byte Folded Reload
	xorq	%rax, %rsi
	movq	-24(%rsp), %r8                  # 8-byte Reload
	xorq	48(%rsp), %r8                   # 8-byte Folded Reload
	movq	-48(%rsp), %rax                 # 8-byte Reload
	xorq	%r10, %rax
	xorq	%r8, %rax
	movq	24(%rsp), %r8                   # 8-byte Reload
	xorq	-112(%rsp), %r8                 # 8-byte Folded Reload
	movq	16(%rsp), %r13                  # 8-byte Reload
	xorq	-56(%rsp), %r13                 # 8-byte Folded Reload
	xorq	%r8, %r13
	xorq	%rbp, %rcx
	xorq	%r9, %rdx
	xorq	%r11, %rsi
	xorq	%r14, %rax
	xorq	%rdi, %r13
	rorxq	$63, %rax, %r9
	xorq	%rdx, %r9
	rorxq	$63, %rdx, %r8
	xorq	%r13, %r8
	rorxq	$63, %r13, %rdx
	xorq	%rsi, %rdx
	rorxq	$63, %rsi, %rsi
	xorq	%rcx, %rsi
	rorxq	$63, %rcx, %rcx
	xorq	%rax, %rcx
	movq	-120(%rsp), %rbx                # 8-byte Reload
	xorq	%r8, %rbx
	xorq	%rsi, %r15
	rorxq	$20, %r15, %rax
	xorq	%r9, %r12
	rorxq	$21, %r12, %r14
	movabsq	$-9223372034707259263, %r13     # imm = 0x8000000080008081
	addq	$-121, %r13
	xorq	%rbx, %r13
	andnq	%r14, %rax, %r12
	xorq	%r12, %r13
	movq	%r13, %r12
	movq	96(%rsp), %r13                  # 8-byte Reload
	movq	%r12, (%r13)
	xorq	%rdx, %r10
	rorxq	$43, %r10, %r10
	andnq	%r10, %r14, %r12
	xorq	%rax, %r12
	movq	%r12, 8(%r13)
	xorq	%rcx, %rdi
	rorxq	$50, %rdi, %rdi
	andnq	%rdi, %r10, %r12
	xorq	%r14, %r12
	movq	%r12, 16(%r13)
	andnq	%rbx, %rdi, %r14
	xorq	%r10, %r14
	movq	%r14, 24(%r13)
	andnq	%rax, %rbx, %rax
	xorq	%rdi, %rax
	movq	%rax, 32(%r13)
	movq	-24(%rsp), %rax                 # 8-byte Reload
	xorq	%rdx, %rax
	rorxq	$36, %rax, %rax
	movq	-112(%rsp), %rdi                # 8-byte Reload
	xorq	%rcx, %rdi
	rorxq	$44, %rdi, %rdi
	movq	-64(%rsp), %r10                 # 8-byte Reload
	xorq	%r8, %r10
	rorxq	$61, %r10, %r10
	andnq	%r10, %rdi, %r14
	xorq	%rax, %r14
	movq	%r14, 40(%r13)
	movq	-104(%rsp), %rbx                # 8-byte Reload
	xorq	%rsi, %rbx
	rorxq	$19, %rbx, %rbx
	andnq	%rbx, %r10, %r14
	xorq	%rdi, %r14
	movq	%r14, 48(%r13)
	xorq	%r9, %r11
	rorxq	$3, %r11, %r11
	andnq	%r11, %rbx, %r14
	xorq	%r10, %r14
	movq	%r14, 56(%r13)
	andnq	%rax, %r11, %r10
	xorq	%rbx, %r10
	movq	%r10, 64(%r13)
	andnq	%rdi, %rax, %rax
	xorq	%r11, %rax
	movq	%rax, 72(%r13)
	movq	-80(%rsp), %rax                 # 8-byte Reload
	xorq	%rsi, %rax
	rorxq	$63, %rax, %rax
	movq	-40(%rsp), %rdi                 # 8-byte Reload
	xorq	%r9, %rdi
	rorxq	$58, %rdi, %rdi
	movq	-48(%rsp), %r10                 # 8-byte Reload
	xorq	%rdx, %r10
	rorxq	$39, %r10, %r10
	andnq	%r10, %rdi, %r11
	xorq	%rax, %r11
	movq	%r11, 80(%r13)
	movq	-56(%rsp), %r11                 # 8-byte Reload
	xorq	%rcx, %r11
	rorxq	$56, %r11, %r11
	andnq	%r11, %r10, %rbx
	xorq	%rdi, %rbx
	movq	%rbx, 88(%r13)
	xorq	%r8, %rbp
	rorxq	$46, %rbp, %rbx
	andnq	%rbx, %r11, %r14
	xorq	%r10, %r14
	movq	%r14, 96(%r13)
	andnq	%rax, %rbx, %r10
	xorq	%r11, %r10
	movq	%r10, 104(%r13)
	andnq	%rdi, %rax, %rax
	xorq	%rbx, %rax
	movq	%rax, 112(%r13)
	movq	24(%rsp), %rax                  # 8-byte Reload
	xorq	%rcx, %rax
	rorxq	$37, %rax, %rax
	movq	-16(%rsp), %rdi                 # 8-byte Reload
	xorq	%r8, %rdi
	rorxq	$28, %rdi, %rdi
	movq	-8(%rsp), %r10                  # 8-byte Reload
	xorq	%rsi, %r10
	rorxq	$54, %r10, %r10
	andnq	%r10, %rdi, %r11
	xorq	%rax, %r11
	movq	%r11, 120(%r13)
	movq	8(%rsp), %r11                   # 8-byte Reload
	xorq	%r9, %r11
	rorxq	$49, %r11, %r11
	andnq	%r11, %r10, %rbx
	xorq	%rdi, %rbx
	movq	%rbx, 128(%r13)
	movq	-32(%rsp), %rbx                 # 8-byte Reload
	xorq	%rdx, %rbx
	rorxq	$8, %rbx, %rbx
	andnq	%rbx, %r11, %r14
	xorq	%r10, %r14
	movq	%r14, 136(%r13)
	andnq	%rax, %rbx, %r10
	xorq	%r11, %r10
	movq	%r10, 144(%r13)
	andnq	%rdi, %rax, %rax
	xorq	%rbx, %rax
	movq	%rax, 152(%r13)
	xorq	56(%rsp), %r9                   # 8-byte Folded Reload
	xorq	48(%rsp), %rdx                  # 8-byte Folded Reload
	xorq	16(%rsp), %rcx                  # 8-byte Folded Reload
	xorq	-96(%rsp), %r8                  # 8-byte Folded Reload
	rorxq	$2, %r9, %rax
	rorxq	$9, %rdx, %rdx
	rorxq	$25, %rcx, %rcx
	rorxq	$23, %r8, %rdi
	xorq	32(%rsp), %rsi                  # 8-byte Folded Reload
	rorxq	$62, %rsi, %rsi
	andnq	%rcx, %rdx, %r8
	xorq	%rax, %r8
	movq	%r8, 160(%r13)
	andnq	%rdi, %rcx, %r8
	xorq	%rdx, %r8
	movq	%r8, 168(%r13)
	andnq	%rsi, %rdi, %r8
	xorq	%rcx, %r8
	movq	%r8, 176(%r13)
	andnq	%rax, %rsi, %rcx
	xorq	%rdi, %rcx
	movq	%rcx, 184(%r13)
	andnq	%rdx, %rax, %rax
	xorq	%rsi, %rax
	movq	%rax, 192(%r13)
	addq	$104, %rsp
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
	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",@progbits
