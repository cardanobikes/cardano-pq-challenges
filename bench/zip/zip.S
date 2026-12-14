.text
.balign 16
.global zipk
zipk:
        pushq %r12
        pushq %r13
        pushq %r14
        pushq %r15
        movq %rdi, %r14
        movq %rsi, %r13
        movq %rdx, %rdi
	pushq	%rbp
	movq	%rdi, %rcx
	pushq	%rbx
	subq	$104, %rsp
        addq $64, %r13
        xorl %r12d, %r12d
        vmovdqa 0(%r14,%r12), %ymm8
        vmovdqa 32(%r14,%r12), %ymm9
	movq	40(%rdi), %rdx
	movq	(%rdi), %rax
	movq	80(%rdi), %rdi
	movq	120(%rcx), %rsi
	movq	48(%rcx), %r11
	movq	88(%rcx), %r8
	movq	%rax, -104(%rsp)
	xorq	%rdx, %rax
	movq	%rdx, (%rsp)
	movq	8(%rcx), %rdx
	xorq	%rdi, %rax
	movq	%rsi, 32(%rsp)
	xorq	%rsi, %rax
	movq	128(%rcx), %rbp
	movq	%rdx, %rsi
	movq	%r11, -96(%rsp)
	movq	160(%rcx), %rbx
	xorq	%r11, %rsi
	movq	16(%rcx), %r11
	movq	%rdx, -24(%rsp)
        vmovdqa 64(%r14,%r12), %ymm10
        vmovdqa 96(%r14,%r12), %ymm11
        vmovdqa 128(%r14,%r12), %ymm12
        vmovdqa 160(%r14,%r12), %ymm13
	movq	%rsi, %r10
	movq	56(%rcx), %rdx
	movq	%rbp, -64(%rsp)
	xorq	%rbx, %rax
	xorq	%r8, %r10
	movq	%r11, %r9
	movq	%r8, 8(%rsp)
	movq	136(%rcx), %r8
	xorq	%rbp, %r10
	movq	96(%rcx), %rbp
        vmovdqa 192(%r14,%r12), %ymm14
        vmovdqa 224(%r14,%r12), %ymm15
        vpunpckldq %ymm9, %ymm8, %ymm0
        vpunpckhdq %ymm9, %ymm8, %ymm1
	xorq	%rdx, %r9
	movq	176(%rcx), %rsi
	movq	%rbx, -32(%rsp)
	movq	168(%rcx), %rbx
	xorq	%rbp, %r9
	movq	%rdi, -72(%rsp)
	xorq	%r8, %r9
	movq	%rbx, 40(%rsp)
	xorq	%rbx, %r10
	xorq	%rsi, %r9
        vpunpckldq %ymm11, %ymm10, %ymm2
        vpunpckhdq %ymm11, %ymm10, %ymm3
        vpunpckldq %ymm13, %ymm12, %ymm4
        vpunpckhdq %ymm13, %ymm12, %ymm5
	movq	%r11, 48(%rsp)
	movq	%rdx, -16(%rsp)
	movq	24(%rcx), %rdi
	movq	104(%rcx), %r11
	movq	32(%rcx), %rbx
	movq	%rsi, -56(%rsp)
	movq	64(%rcx), %rsi
	movq	%rdi, -48(%rsp)
	movq	%r8, 16(%rsp)
	movq	144(%rcx), %r8
        vpunpckldq %ymm15, %ymm14, %ymm6
        vpunpckhdq %ymm15, %ymm14, %ymm7
        vpunpcklqdq %ymm2, %ymm0, %ymm8
        vpunpckhqdq %ymm2, %ymm0, %ymm10
	xorq	%rsi, %rdi
	movq	184(%rcx), %rdx
	movq	%rsi, 56(%rsp)
	xorq	%r11, %rdi
	movq	112(%rcx), %rsi
	movq	%r11, -8(%rsp)
	movq	%rbx, %r11
	xorq	%r8, %rdi
	movq	%rdx, 24(%rsp)
	xorq	%rdx, %rdi
        vpunpcklqdq %ymm3, %ymm1, %ymm9
        vpunpckhqdq %ymm3, %ymm1, %ymm11
        vpunpcklqdq %ymm6, %ymm4, %ymm12
        vpunpckhqdq %ymm6, %ymm4, %ymm14
	movq	72(%rcx), %rdx
	movq	%rsi, -120(%rsp)
	movq	152(%rcx), %rsi
	movq	%rbx, 64(%rsp)
	xorq	%rdx, %r11
	movq	-120(%rsp), %rbx
	movq	%rcx, 96(%rsp)
	movq	%rsi, -112(%rsp)
	movq	192(%rcx), %rsi
	movq	%r11, %rcx
        vpunpcklqdq %ymm7, %ymm5, %ymm13
        vpunpckhqdq %ymm7, %ymm5, %ymm15
        vperm2i128 $0x20, %ymm12, %ymm8, %ymm0
        vperm2i128 $0x31, %ymm12, %ymm8, %ymm4
	rorx	$63, %r9, %r11
	xorq	%rbx, %rcx
	movq	-112(%rsp), %rbx
	movq	%rdx, -40(%rsp)
	xorq	%rax, %r11
	rorx	$63, %rdi, %rdx
	xorq	%r10, %rdx
	rorx	$63, %rax, %rax
	xorq	%rdi, %rax
	xorq	%rbx, %rcx
        vperm2i128 $0x20, %ymm14, %ymm10, %ymm1
        vperm2i128 $0x31, %ymm14, %ymm10, %ymm5
        vperm2i128 $0x20, %ymm13, %ymm9, %ymm2
        vperm2i128 $0x31, %ymm13, %ymm9, %ymm6
	rorx	$63, %r10, %rbx
	movq	-104(%rsp), %r10
	xorq	%rdx, %rbp
	xorq	%rsi, %rcx
	xorq	%rax, %rsi
	xorq	%rcx, %rbx
	rorx	$63, %rcx, %rcx
	xorq	%r9, %rcx
	movq	-96(%rsp), %r9
	xorq	%rbx, %r10
        vperm2i128 $0x20, %ymm15, %ymm11, %ymm3
        vperm2i128 $0x31, %ymm15, %ymm11, %ymm7
        movl $8380417, %r15d
        vmovd %r15d, %xmm15
	xorq	%rcx, %r8
	rorx	$50, %rsi, %rsi
	xorq	%r11, %r9
	rorx	$43, %r8, %r8
	rorx	$20, %r9, %rdi
	rorx	$21, %rbp, %r9
	andn	%r9, %rdi, %rbp
	xorq	%r10, %rbp
	xorq	$1, %rbp
	movq	%rbp, 72(%rsp)
        vpbroadcastd %xmm15, %ymm15
        vmovdqa 288(%r13), %ymm9
        vmovshdup %ymm9, %ymm10
        vpsubd %ymm1, %ymm0, %ymm11
	andn	%r8, %r9, %rbp
	xorq	%rdi, %rbp
	movq	%rbp, -104(%rsp)
	andn	%rsi, %r8, %rbp
	xorq	%r9, %rbp
	andn	%r10, %rsi, %r9
	andn	%rdi, %r10, %r10
	movq	-48(%rsp), %rdi
	xorq	%r8, %r9
	xorq	%rsi, %r10
        vpaddd %ymm1, %ymm0, %ymm0
        vmovshdup %ymm11, %ymm12
        vpmuldq %ymm9, %ymm11, %ymm13
        vpmuldq %ymm10, %ymm12, %ymm12
	movq	%rbp, -96(%rsp)
	xorq	%rcx, %rdi
	movq	%r9, -88(%rsp)
	rorx	$36, %rdi, %rsi
	movq	%r10, -80(%rsp)
	movq	-40(%rsp), %r10
	movq	-72(%rsp), %rdi
	xorq	%rax, %r10
	xorq	%rbx, %rdi
	rorx	$44, %r10, %r8
        vpmulld 256(%r13), %ymm11, %ymm14
        vmovshdup %ymm13, %ymm13
        vpblendd $0xaa, %ymm12, %ymm13, %ymm13
        vpmulld %ymm15, %ymm13, %ymm13
	rorx	$61, %rdi, %r10
	movq	-64(%rsp), %rdi
	andn	%r10, %r8, %rbp
	xorq	%rsi, %rbp
	movq	%rbp, -72(%rsp)
	xorq	%r11, %rdi
	rorx	$19, %rdi, %r9
	movq	-56(%rsp), %rdi
	andn	%r9, %r10, %rbp
	xorq	%r8, %rbp
        vpsubd %ymm13, %ymm14, %ymm1
        vmovdqa 352(%r13), %ymm9
        vmovshdup %ymm9, %ymm10
        vpsubd %ymm3, %ymm2, %ymm11
	movq	%rbp, -64(%rsp)
	xorq	%rdx, %rdi
	rorx	$3, %rdi, %rdi
	andn	%rdi, %r9, %rbp
	xorq	%r10, %rbp
	andn	%rsi, %rdi, %r10
	andn	%r8, %rsi, %rsi
	xorq	%rdi, %rsi
	movq	-16(%rsp), %rdi
	xorq	%r9, %r10
        vpaddd %ymm3, %ymm2, %ymm2
        vmovshdup %ymm11, %ymm12
        vpmuldq %ymm9, %ymm11, %ymm13
        vpmuldq %ymm10, %ymm12, %ymm12
	movq	%r10, -48(%rsp)
	movq	-8(%rsp), %r10
	xorq	%rdx, %rdi
	movq	%rsi, -40(%rsp)
	movq	-24(%rsp), %rsi
	rorx	$58, %rdi, %r8
	movq	-112(%rsp), %rdi
	xorq	%rcx, %r10
	movq	%rbp, -56(%rsp)
	xorq	%r11, %rsi
        vpmulld 320(%r13), %ymm11, %ymm14
        vmovshdup %ymm13, %ymm13
        vpblendd $0xaa, %ymm12, %ymm13, %ymm13
        vpmulld %ymm15, %ymm13, %ymm13
	rorx	$39, %r10, %r10
	andn	%r10, %r8, %rbp
	xorq	%rax, %rdi
	rorx	$63, %rsi, %rsi
	xorq	%rsi, %rbp
	rorx	$56, %rdi, %r9
	movq	-32(%rsp), %rdi
	movq	%rbp, -112(%rsp)
	xorq	%rbx, %rdi
	andn	%r9, %r10, %rbp
        vpsubd %ymm13, %ymm14, %ymm3
        vmovdqa 416(%r13), %ymm9
        vmovshdup %ymm9, %ymm10
        vpsubd %ymm5, %ymm4, %ymm11
	xorq	%r8, %rbp
	rorx	$46, %rdi, %rdi
	movq	%rbp, -32(%rsp)
	andn	%rdi, %r9, %rbp
	xorq	%r10, %rbp
	andn	%rsi, %rdi, %r10
	andn	%r8, %rsi, %rsi
	movq	8(%rsp), %r8
	xorq	%rdi, %rsi
	movq	%rsi, -8(%rsp)
        vpaddd %ymm5, %ymm4, %ymm4
        vmovshdup %ymm11, %ymm12
        vpmuldq %ymm9, %ymm11, %ymm13
        vpmuldq %ymm10, %ymm12, %ymm12
	xorq	%r9, %r10
	movq	64(%rsp), %rdi
	xorq	%r11, %r8
	movq	(%rsp), %r9
	movq	%r10, -16(%rsp)
	rorx	$54, %r8, %rsi
	movq	16(%rsp), %r8
	xorq	%rax, %rdi
	movq	%rbp, -24(%rsp)
	xorq	%rbx, %r9
        vpmulld 384(%r13), %ymm11, %ymm14
        vmovshdup %ymm13, %ymm13
        vpblendd $0xaa, %ymm12, %ymm13, %ymm13
        vpmulld %ymm15, %ymm13, %ymm13
	rorx	$37, %rdi, %rdi
	xorq	%rdx, %r8
	rorx	$28, %r9, %r9
	andn	%rsi, %r9, %rbp
	xorq	%rdi, %rbp
	rorx	$49, %r8, %r10
	movq	24(%rsp), %r8
	movq	%rbp, (%rsp)
	andn	%r10, %rsi, %rbp
	xorq	%r9, %rbp
        vpsubd %ymm13, %ymm14, %ymm5
        vmovdqa 480(%r13), %ymm9
        vmovshdup %ymm9, %ymm10
        vpsubd %ymm7, %ymm6, %ymm11
	xorq	%rcx, %r8
	movq	%rbp, 8(%rsp)
	rorx	$8, %r8, %r8
	andn	%r8, %r10, %rbp
	xorq	%rsi, %rbp
	andn	%rdi, %r8, %rsi
	andn	%r9, %rdi, %rdi
	movq	48(%rsp), %r9
	xorq	%r8, %rdi
	movq	56(%rsp), %r8
        vpaddd %ymm7, %ymm6, %ymm6
        vmovshdup %ymm11, %ymm12
        vpmuldq %ymm9, %ymm11, %ymm13
        vpmuldq %ymm10, %ymm12, %ymm12
	movq	%rdi, 24(%rsp)
	xorq	%r10, %rsi
	xorq	%r9, %rdx
	movq	-120(%rsp), %r9
	xorq	%r8, %rcx
	movq	%rbp, 16(%rsp)
	rorx	$9, %rcx, %rcx
	rorx	$2, %rdx, %rdx
	xorq	%rax, %r9
	movq	32(%rsp), %rax
        vpmulld 448(%r13), %ymm11, %ymm14
        vmovshdup %ymm13, %ymm13
        vpblendd $0xaa, %ymm12, %ymm13, %ymm13
        vpmulld %ymm15, %ymm13, %ymm13
	rorx	$25, %r9, %rdi
	andn	%rdi, %rcx, %r9
	xorq	%rdx, %r9
	xorq	%rbx, %rax
	movq	40(%rsp), %rbx
	rorx	$23, %rax, %rax
	xorq	%r11, %rbx
	movq	%r9, %r11
	andn	%rax, %rdi, %r9
	xorq	%rcx, %r9
        vpsubd %ymm13, %ymm14, %ymm7
        vmovdqa 160(%r13), %ymm9
        vmovshdup %ymm9, %ymm10
        vpsubd %ymm2, %ymm0, %ymm11
	movq	%r9, -120(%rsp)
	rorx	$62, %rbx, %r8
	movq	-112(%rsp), %rbx
	andn	%r8, %rax, %r9
	xorq	%rdi, %r9
	andn	%rdx, %r8, %rdi
	xorq	%rax, %rdi
	movq	-72(%rsp), %rax
	andn	%rcx, %rdx, %rdx
	xorq	%r8, %rdx
        vpaddd %ymm2, %ymm0, %ymm0
        vmovshdup %ymm11, %ymm12
        vpmuldq %ymm9, %ymm11, %ymm13
        vpmuldq %ymm10, %ymm12, %ymm12
	movq	(%rsp), %r8
	movq	%rdi, 40(%rsp)
	xorq	%rbx, %rax
	movq	-64(%rsp), %rdi
	movq	-104(%rsp), %rbx
	movq	%r11, 80(%rsp)
	movq	%rax, %rcx
	movq	8(%rsp), %rax
	movq	%r9, 32(%rsp)
	xorq	%r8, %rcx
        vpmulld 128(%r13), %ymm11, %ymm14
        vmovshdup %ymm13, %ymm13
        vpblendd $0xaa, %ymm12, %ymm13, %ymm13
        vpmulld %ymm15, %ymm13, %ymm13
	xorq	%rdi, %rbx
	movq	-120(%rsp), %r9
	movq	-24(%rsp), %rdi
	xorq	%r11, %rcx
	movq	-32(%rsp), %r11
	movq	-88(%rsp), %r8
	movq	-16(%rsp), %r10
	movq	72(%rsp), %rbp
	xorq	%r11, %rbx
	movq	-96(%rsp), %r11
        vpsubd %ymm13, %ymm14, %ymm2
        vpsubd %ymm3, %ymm1, %ymm11
        vpaddd %ymm3, %ymm1, %ymm1
        vmovshdup %ymm11, %ymm12
	xorq	%rax, %rbx
	movq	-56(%rsp), %rax
	xorq	%rbp, %rcx
	xorq	%r9, %rbx
	xorq	%rax, %r11
	movq	32(%rsp), %rax
	movq	%r11, %r9
	movq	-48(%rsp), %r11
	xorq	%rdi, %r9
	movq	16(%rsp), %rdi
        vpmuldq %ymm9, %ymm11, %ymm13
        vpmuldq %ymm10, %ymm12, %ymm12
        vpmulld 128(%r13), %ymm11, %ymm14
        vmovshdup %ymm13, %ymm13
	xorq	%r11, %r8
	movq	24(%rsp), %r11
	xorq	%rdi, %r9
	xorq	%r10, %r8
	movq	40(%rsp), %r10
	movq	-40(%rsp), %rdi
	xorq	%rax, %r9
	xorq	%rsi, %r8
	movq	-8(%rsp), %rax
	xorq	%r10, %r8
        vpblendd $0xaa, %ymm12, %ymm13, %ymm13
        vpmulld %ymm15, %ymm13, %ymm13
        vpsubd %ymm13, %ymm14, %ymm3
        vmovdqa 224(%r13), %ymm9
	movq	-80(%rsp), %r10
	xorq	%rax, %rdi
	rorx	$63, %r8, %rax
	xorq	%rbx, %rax
	xorq	%r10, %rdi
	rorx	$63, %r9, %r10
	xorq	%rcx, %r10
	rorx	$63, %rcx, %rcx
	xorq	%r11, %rdi
	rorx	$63, %rbx, %r11
        vmovshdup %ymm9, %ymm10
        vpsubd %ymm6, %ymm4, %ymm11
        vpaddd %ymm6, %ymm4, %ymm4
        vmovshdup %ymm11, %ymm12
	movq	%rbp, %rbx
	xorq	%r8, %rcx
	xorq	%rdx, %rdi
	xorq	%rdi, %r11
	rorx	$63, %rdi, %rdi
	xorq	%r9, %rdi
	movq	-64(%rsp), %r9
	xorq	%r11, %rbx
	xorq	%r10, %r9
	xorq	%rdi, %rsi
        vpmuldq %ymm9, %ymm11, %ymm13
        vpmuldq %ymm10, %ymm12, %ymm12
        vpmulld 192(%r13), %ymm11, %ymm14
        vmovshdup %ymm13, %ymm13
	xorq	%rcx, %rdx
	rorx	$20, %r9, %r8
	movq	-24(%rsp), %r9
	rorx	$43, %rsi, %rsi
	rorx	$50, %rdx, %rdx
	xorq	%rax, %r9
	rorx	$21, %r9, %r9
	andn	%r9, %r8, %rbp
	xorq	%rbx, %rbp
	xorq	$32898, %rbp
	movq	%rbp, -64(%rsp)
	andn	%rsi, %r9, %rbp
	xorq	%r8, %rbp
	movq	%rbp, -24(%rsp)
	andn	%rdx, %rsi, %rbp
	xorq	%r9, %rbp
	andn	%rbx, %rdx, %r9
	andn	%r8, %rbx, %rbx
	xorq	%rsi, %r9
	movq	%rbx, %rsi
        vpblendd $0xaa, %ymm12, %ymm13, %ymm13
        vpmulld %ymm15, %ymm13, %ymm13
        vpsubd %ymm13, %ymm14, %ymm6
        vpsubd %ymm7, %ymm5, %ymm11
	movq	%rbp, 48(%rsp)
	xorq	%rdx, %rsi
	movq	%r9, 56(%rsp)
	movq	%rsi, 64(%rsp)
	movq	-88(%rsp), %r8
	movq	-112(%rsp), %rbx
	movq	32(%rsp), %rsi
	xorq	%rdi, %r8
	xorq	%r11, %rbx
	rorx	$36, %r8, %rdx
        vpaddd %ymm7, %ymm5, %ymm5
        vmovshdup %ymm11, %ymm12
        vpmuldq %ymm9, %ymm11, %ymm13
        vpmuldq %ymm10, %ymm12, %ymm12
	movq	-40(%rsp), %r8
	xorq	%rax, %rsi
	rorx	$61, %rbx, %r9
	movq	8(%rsp), %rbx
	rorx	$3, %rsi, %rsi
	xorq	%rcx, %r8
	rorx	$44, %r8, %r8
	xorq	%r10, %rbx
	andn	%r9, %r8, %rbp
	xorq	%rdx, %rbp
        vpmulld 192(%r13), %ymm11, %ymm14
        vmovshdup %ymm13, %ymm13
        vpblendd $0xaa, %ymm12, %ymm13, %ymm13
        vpmulld %ymm15, %ymm13, %ymm13
	rorx	$19, %rbx, %rbx
	movq	%rbp, -112(%rsp)
	andn	%rbx, %r9, %rbp
	xorq	%r8, %rbp
	movq	%rbp, -88(%rsp)
	andn	%rsi, %rbx, %rbp
	xorq	%r9, %rbp
	andn	%rdx, %rsi, %r9
	andn	%r8, %rdx, %rdx
	xorq	%rsi, %rdx
        vpsubd %ymm13, %ymm14, %ymm7
        vmovdqa 96(%r13), %ymm9
        vmovshdup %ymm9, %ymm10
        vpsubd %ymm4, %ymm0, %ymm11
	xorq	%rbx, %r9
	movq	-56(%rsp), %rsi
	movq	-16(%rsp), %rbx
	movq	%rdx, 32(%rsp)
	movq	-104(%rsp), %rdx
	xorq	%rax, %rsi
	movq	%r9, 8(%rsp)
	rorx	$58, %rsi, %rsi
	movq	%rbp, -40(%rsp)
	xorq	%r10, %rdx
        vpaddd %ymm4, %ymm0, %ymm0
        vmovshdup %ymm11, %ymm12
        vpmuldq %ymm9, %ymm11, %ymm13
        vpmuldq %ymm10, %ymm12, %ymm12
	xorq	%rdi, %rbx
	rorx	$39, %rbx, %r9
	movq	24(%rsp), %rbx
	andn	%r9, %rsi, %rbp
	rorx	$63, %rdx, %rdx
	xorq	%rdx, %rbp
	xorq	%rcx, %rbx
	movq	%rbp, -104(%rsp)
	rorx	$56, %rbx, %r8
	movq	80(%rsp), %rbx
        vpmulld 64(%r13), %ymm11, %ymm14
        vmovshdup %ymm13, %ymm13
        vpblendd $0xaa, %ymm12, %ymm13, %ymm13
        vpmulld %ymm15, %ymm13, %ymm13
	andn	%r8, %r9, %rbp
	xorq	%rsi, %rbp
	movq	%rbp, -56(%rsp)
	xorq	%r11, %rbx
	rorx	$46, %rbx, %rbx
	andn	%rbx, %r8, %rbp
	xorq	%r9, %rbp
	andn	%rdx, %rbx, %r9
	andn	%rsi, %rdx, %rdx
	movq	-80(%rsp), %rsi
        vpsubd %ymm13, %ymm14, %ymm4
        vpsubd %ymm5, %ymm1, %ymm11
        vpaddd %ymm5, %ymm1, %ymm1
        vmovshdup %ymm11, %ymm12
	xorq	%r8, %r9
	xorq	%rbx, %rdx
	movq	16(%rsp), %rbx
	movq	40(%rsp), %r8
	movq	%r9, 24(%rsp)
	xorq	%rcx, %rsi
	movq	-72(%rsp), %r9
	movq	%rdx, 72(%rsp)
	rorx	$37, %rsi, %rdx
	movq	-32(%rsp), %rsi
        vpmuldq %ymm9, %ymm11, %ymm13
        vpmuldq %ymm10, %ymm12, %ymm12
        vpmulld 64(%r13), %ymm11, %ymm14
        vmovshdup %ymm13, %ymm13
	movq	%rbp, -16(%rsp)
	xorq	%rax, %rbx
	xorq	%r11, %r9
	rorx	$49, %rbx, %rbx
	xorq	%rdi, %r8
	xorq	%r10, %rsi
	rorx	$28, %r9, %r9
	rorx	$8, %r8, %r8
	rorx	$54, %rsi, %rsi
	andn	%rsi, %r9, %rbp
        vpblendd $0xaa, %ymm12, %ymm13, %ymm13
        vpmulld %ymm15, %ymm13, %ymm13
        vpsubd %ymm13, %ymm14, %ymm5
        vpsubd %ymm6, %ymm2, %ymm11
	xorq	%rdx, %rbp
	movq	%rbp, -80(%rsp)
	andn	%rbx, %rsi, %rbp
	xorq	%r9, %rbp
	movq	%rbp, -72(%rsp)
	andn	%r8, %rbx, %rbp
	xorq	%rsi, %rbp
	andn	%rdx, %r8, %rsi
	andn	%r9, %rdx, %rdx
	xorq	%rbx, %rsi
        vpaddd %ymm6, %ymm2, %ymm2
        vmovshdup %ymm11, %ymm12
        vpmuldq %ymm9, %ymm11, %ymm13
        vpmuldq %ymm10, %ymm12, %ymm12
	movq	%rdx, %rbx
	movq	-48(%rsp), %rdx
	xorq	%r8, %rbx
	movq	-96(%rsp), %r8
	xorq	%rdi, %rdx
	movq	-8(%rsp), %rdi
	movq	%rbx, -32(%rsp)
	xorq	%r8, %rax
	movq	(%rsp), %r8
	rorx	$9, %rdx, %rdx
        vpmulld 64(%r13), %ymm11, %ymm14
        vmovshdup %ymm13, %ymm13
        vpblendd $0xaa, %ymm12, %ymm13, %ymm13
        vpmulld %ymm15, %ymm13, %ymm13
	xorq	%rcx, %rdi
	rorx	$2, %rax, %rax
	xorq	%r11, %r8
	rorx	$25, %rdi, %rdi
	rorx	$23, %r8, %rcx
	movq	-120(%rsp), %r8
	movq	%rbp, 40(%rsp)
	xorq	%r10, %r8
	andn	%rdi, %rdx, %r9
	xorq	%rax, %r9
        vpsubd %ymm13, %ymm14, %ymm6
        vpsubd %ymm7, %ymm3, %ymm11
        vpaddd %ymm7, %ymm3, %ymm3
        vmovshdup %ymm11, %ymm12
	movq	-80(%rsp), %r10
	movq	%r9, %rbx
	andn	%rcx, %rdi, %r9
	xorq	%rdx, %r9
	rorx	$62, %r8, %r8
	movq	%r9, -120(%rsp)
	andn	%r8, %rcx, %r9
	movq	%r9, %r11
	movq	-24(%rsp), %r9
	xorq	%rdi, %r11
        vpmuldq %ymm9, %ymm11, %ymm13
        vpmuldq %ymm10, %ymm12, %ymm12
        vpmulld 64(%r13), %ymm11, %ymm14
        vmovshdup %ymm13, %ymm13
	andn	%rax, %r8, %rdi
	andn	%rdx, %rax, %rax
	xorq	%rcx, %rdi
	movq	%r11, -96(%rsp)
	movq	-112(%rsp), %rdx
	xorq	%r8, %rax
	movq	-104(%rsp), %r11
	movq	48(%rsp), %r8
	movq	%rbx, 80(%rsp)
	movq	%rdi, -48(%rsp)
        vpblendd $0xaa, %ymm12, %ymm13, %ymm13
        vpmulld %ymm15, %ymm13, %ymm13
        vpsubd %ymm13, %ymm14, %ymm7
        vpunpckldq %ymm1, %ymm0, %ymm8
	movq	-72(%rsp), %rdi
	xorq	%r11, %rdx
	movq	-64(%rsp), %r11
	movq	-120(%rsp), %rcx
	xorq	%r10, %rdx
	movq	-88(%rsp), %r10
	xorq	%rbx, %rdx
	movq	-56(%rsp), %rbx
	xorq	%r10, %r9
	movq	-16(%rsp), %r10
        vpunpckhdq %ymm1, %ymm0, %ymm0
        vpunpckldq %ymm3, %ymm2, %ymm9
        vpunpckhdq %ymm3, %ymm2, %ymm2
        vpunpckldq %ymm5, %ymm4, %ymm10
	xorq	%r11, %rdx
	movq	-96(%rsp), %r11
	xorq	%rbx, %r9
	movq	-40(%rsp), %rbx
	xorq	%rdi, %r9
	movq	56(%rsp), %rdi
	xorq	%rbx, %r8
	movq	32(%rsp), %rbx
	xorq	%rcx, %r9
	movq	-48(%rsp), %rcx
        vpunpckhdq %ymm5, %ymm4, %ymm4
        vpunpckldq %ymm7, %ymm6, %ymm11
        vpunpckhdq %ymm7, %ymm6, %ymm6
        vpunpcklqdq %ymm9, %ymm8, %ymm12
	xorq	%r10, %r8
	movq	8(%rsp), %r10
	xorq	%rbp, %r8
	movq	24(%rsp), %rbp
	xorq	%r11, %r8
	xorq	%r10, %rdi
	movq	72(%rsp), %r11
	movq	64(%rsp), %r10
	xorq	%rbp, %rdi
	xorq	%r11, %rbx
        vpunpckhqdq %ymm9, %ymm8, %ymm8
        vpunpcklqdq %ymm2, %ymm0, %ymm9
        vpunpckhqdq %ymm2, %ymm0, %ymm13
        vpunpcklqdq %ymm11, %ymm10, %ymm14
	xorq	%rsi, %rdi
	rorx	$63, %r8, %r11
	movq	%r11, %rbp
	xorq	%rcx, %rdi
	movq	%rbx, %rcx
	movq	-32(%rsp), %rbx
	xorq	%r10, %rcx
	rorx	$63, %r9, %r10
	rorx	$63, %rdi, %r11
	xorq	%rbx, %rcx
        vpunpckhqdq %ymm11, %ymm10, %ymm10
        vpunpcklqdq %ymm6, %ymm4, %ymm11
        vpunpckhqdq %ymm6, %ymm4, %ymm15
        vperm2i128 $0x20, %ymm14, %ymm12, %ymm0
	xorq	%rax, %rcx
	xorq	%rcx, %r10
	xorq	%rdx, %rbp
	rorx	$63, %rcx, %rcx
	xorq	%r8, %rcx
	movq	-64(%rsp), %r8
	xorq	%r9, %r11
	rorx	$63, %rdx, %rdx
	movq	-16(%rsp), %r9
	xorq	%rdi, %rdx
        vperm2i128 $0x31, %ymm14, %ymm12, %ymm4
        vperm2i128 $0x20, %ymm10, %ymm8, %ymm1
        vperm2i128 $0x31, %ymm10, %ymm8, %ymm5
        vperm2i128 $0x20, %ymm11, %ymm9, %ymm2
	xorq	%rcx, %rsi
	xorq	%r10, %r8
	xorq	%r11, %r9
	rorx	$43, %rsi, %rsi
	xorq	%rdx, %rax
	movq	%r8, %rdi
	movq	-88(%rsp), %r8
	rorx	$21, %r9, %r9
	rorx	$50, %rax, %rax
	movq	%r9, -88(%rsp)
        vperm2i128 $0x31, %ymm11, %ymm9, %ymm6
        vperm2i128 $0x20, %ymm15, %ymm13, %ymm3
        vperm2i128 $0x31, %ymm15, %ymm13, %ymm7
        movl $8380417, %r15d
	xorq	%rbp, %r8
	rorx	$20, %r8, %r8
	andn	%r9, %r8, %rbx
	xorq	%rdi, %rbx
	movabsq	$-9223372036854742902, %r9
	xorq	%rbx, %r9
	movq	%r9, 88(%rsp)
	movq	-88(%rsp), %r9
	andn	%rsi, %r9, %rbx
	xorq	%r8, %rbx
        vmovd %r15d, %xmm15
        vpbroadcastd %xmm15, %ymm15
        vpbroadcastd 16(%r13), %ymm8
        vpbroadcastd 20(%r13), %ymm9
	movq	%rbx, -88(%rsp)
	andn	%rax, %rsi, %rbx
	xorq	%r9, %rbx
	andn	%rdi, %rax, %r9
	andn	%r8, %rdi, %rdi
	xorq	%rsi, %r9
	movq	%rdi, %rsi
	movq	-104(%rsp), %r8
	xorq	%rax, %rsi
	movq	%rbx, -64(%rsp)
        vpsubd %ymm1, %ymm0, %ymm11
        vpaddd %ymm1, %ymm0, %ymm0
        vmovshdup %ymm11, %ymm12
        vpmuldq %ymm9, %ymm11, %ymm13
	movq	56(%rsp), %rdi
	movq	%rsi, -8(%rsp)
	movq	-72(%rsp), %rsi
	xorq	%r10, %r8
	movq	32(%rsp), %rbx
	xorq	%rcx, %rdi
	movq	%r9, -16(%rsp)
	rorx	$61, %r8, %r8
	xorq	%rbp, %rsi
	rorx	$36, %rdi, %rax
        vpmuldq %ymm9, %ymm12, %ymm12
        vpmulld %ymm8, %ymm11, %ymm14
        vmovshdup %ymm13, %ymm13
        vpblendd $0xaa, %ymm12, %ymm13, %ymm13
	rorx	$19, %rsi, %r9
	xorq	%rdx, %rbx
	movq	-96(%rsp), %rsi
	rorx	$44, %rbx, %rdi
	andn	%r8, %rdi, %rbx
	xorq	%rax, %rbx
	movq	%rbx, -104(%rsp)
	xorq	%r11, %rsi
	andn	%r9, %r8, %rbx
	xorq	%rdi, %rbx
        vpmulld %ymm15, %ymm13, %ymm13
        vpsubd %ymm13, %ymm14, %ymm1
        vpbroadcastd 24(%r13), %ymm8
        vpbroadcastd 28(%r13), %ymm9
	rorx	$3, %rsi, %rsi
	movq	%rbx, -96(%rsp)
	andn	%rsi, %r9, %rbx
	xorq	%r8, %rbx
	andn	%rax, %rsi, %r8
	xorq	%r9, %r8
	andn	%rdi, %rax, %rax
	xorq	%rsi, %rax
	movq	-40(%rsp), %rsi
	movq	-32(%rsp), %rdi
        vpsubd %ymm3, %ymm2, %ymm11
        vpaddd %ymm3, %ymm2, %ymm2
        vmovshdup %ymm11, %ymm12
        vpmuldq %ymm9, %ymm11, %ymm13
	movq	%r8, (%rsp)
	movq	24(%rsp), %r8
	movq	80(%rsp), %r9
	movq	%rax, 16(%rsp)
	movq	-24(%rsp), %rax
	xorq	%r11, %rsi
	movq	%rbx, -72(%rsp)
	xorq	%rdx, %rdi
	xorq	%rcx, %r8
	rorx	$58, %rsi, %rsi
        vpmuldq %ymm9, %ymm12, %ymm12
        vpmulld %ymm8, %ymm11, %ymm14
        vmovshdup %ymm13, %ymm13
        vpblendd $0xaa, %ymm12, %ymm13, %ymm13
	rorx	$56, %rdi, %rdi
	xorq	%r10, %r9
	xorq	%rbp, %rax
	rorx	$39, %r8, %r8
	andn	%r8, %rsi, %rbx
	rorx	$46, %r9, %r9
	rorx	$63, %rax, %rax
	xorq	%rax, %rbx
	movq	%rbx, -40(%rsp)
	andn	%rdi, %r8, %rbx
        vpmulld %ymm15, %ymm13, %ymm13
        vpsubd %ymm13, %ymm14, %ymm3
        vpbroadcastd 32(%r13), %ymm8
        vpbroadcastd 36(%r13), %ymm9
	xorq	%rsi, %rbx
	movq	%rbx, -32(%rsp)
	andn	%r9, %rdi, %rbx
	xorq	%r8, %rbx
	andn	%rax, %r9, %r8
	andn	%rsi, %rax, %rax
	xorq	%r9, %rax
	xorq	%rdi, %r8
	movq	-56(%rsp), %r9
	movq	-112(%rsp), %rdi
        vpsubd %ymm5, %ymm4, %ymm11
        vpaddd %ymm5, %ymm4, %ymm4
        vmovshdup %ymm11, %ymm12
        vpmuldq %ymm9, %ymm11, %ymm13
	movq	-48(%rsp), %rsi
	movq	%rax, 32(%rsp)
	movq	64(%rsp), %rax
	movq	%r8, 24(%rsp)
	xorq	%rbp, %r9
	movq	40(%rsp), %r8
	xorq	%r10, %rdi
	rorx	$54, %r9, %r9
	movq	%rbx, -24(%rsp)
	xorq	%rdx, %rax
        vpmuldq %ymm9, %ymm12, %ymm12
        vpmulld %ymm8, %ymm11, %ymm14
        vmovshdup %ymm13, %ymm13
        vpblendd $0xaa, %ymm12, %ymm13, %ymm13
	rorx	$28, %rdi, %rdi
	andn	%r9, %rdi, %rbx
	xorq	%rcx, %rsi
	xorq	%r11, %r8
	rorx	$37, %rax, %rax
	xorq	%rax, %rbx
	rorx	$8, %rsi, %rsi
	movq	%rbx, -112(%rsp)
	rorx	$49, %r8, %r8
	andn	%r8, %r9, %rbx
	xorq	%rdi, %rbx
	movq	%rbx, -56(%rsp)
	andn	%rsi, %r8, %rbx
	xorq	%r9, %rbx
	andn	%rax, %rsi, %r9
	andn	%rdi, %rax, %rax
	xorq	%r9, %r8
	xorq	%rsi, %rax
	movq	%rbx, -48(%rsp)
	movq	%rax, 40(%rsp)
        vpmulld %ymm15, %ymm13, %ymm13
        vpsubd %ymm13, %ymm14, %ymm5
        vpbroadcastd 40(%r13), %ymm8
        vpbroadcastd 44(%r13), %ymm9
	movq	48(%rsp), %rax
	movq	8(%rsp), %rdi
	xorq	%r11, %rax
	movq	72(%rsp), %r11
	xorq	%rdi, %rcx
	movq	-120(%rsp), %rdi
	rorx	$2, %rax, %rax
	xorq	%rdx, %r11
	movq	-80(%rsp), %rdx
	rorx	$9, %rcx, %rcx
        vpsubd %ymm7, %ymm6, %ymm11
        vpaddd %ymm7, %ymm6, %ymm6
        vmovshdup %ymm11, %ymm12
        vpmuldq %ymm9, %ymm11, %ymm13
	rorx	$25, %r11, %rsi
	andn	%rsi, %rcx, %r9
	movq	%r9, %r11
	xorq	%rbp, %rdi
	xorq	%r10, %rdx
	rorx	$62, %rdi, %rdi
	xorq	%rax, %r11
	movq	88(%rsp), %rbp
	rorx	$23, %rdx, %rdx
	andn	%rdx, %rsi, %r9
        vpmuldq %ymm9, %ymm12, %ymm12
        vpmulld %ymm8, %ymm11, %ymm14
        vmovshdup %ymm13, %ymm13
        vpblendd $0xaa, %ymm12, %ymm13, %ymm13
	movq	%r9, %r10
	andn	%rdi, %rdx, %r9
	xorq	%rcx, %r10
	movq	%r11, 72(%rsp)
	movq	%r10, %rbx
	movq	%r9, %r10
	movq	-88(%rsp), %r9
	xorq	%rsi, %r10
	andn	%rax, %rdi, %rsi
	xorq	%rdx, %rsi
        vpmulld %ymm15, %ymm13, %ymm13
        vpsubd %ymm13, %ymm14, %ymm7
        vpbroadcastd 0(%r13), %ymm8
        vpbroadcastd 4(%r13), %ymm9
	andn	%rcx, %rax, %rax
	movq	%r10, -80(%rsp)
	movq	-104(%rsp), %rdx
	xorq	%rdi, %rax
	movq	-40(%rsp), %r10
	movq	-112(%rsp), %rdi
	movq	%rbx, 80(%rsp)
	movq	-48(%rsp), %rcx
	movq	%rsi, 8(%rsp)
	xorq	%r10, %rdx
        vpsubd %ymm2, %ymm0, %ymm11
        vpaddd %ymm2, %ymm0, %ymm0
        vmovshdup %ymm11, %ymm12
        vpmuldq %ymm9, %ymm11, %ymm13
	movq	-56(%rsp), %r10
	movq	-16(%rsp), %rsi
	xorq	%rdi, %rdx
	movq	-96(%rsp), %rdi
	xorq	%r11, %rdx
	movq	-32(%rsp), %r11
	xorq	%rdi, %r9
	movq	-64(%rsp), %rdi
	xorq	%rbp, %rdx
	xorq	%r11, %r9
        vpmuldq %ymm9, %ymm12, %ymm12
        vpmulld %ymm8, %ymm11, %ymm14
        vmovshdup %ymm13, %ymm13
        vpblendd $0xaa, %ymm12, %ymm13, %ymm13
	movq	-72(%rsp), %r11
	xorq	%r10, %r9
	movq	24(%rsp), %r10
	xorq	%rbx, %r9
	movq	-24(%rsp), %rbx
	xorq	%r11, %rdi
	movq	32(%rsp), %r11
	xorq	%rbx, %rdi
	movq	8(%rsp), %rbx
	xorq	%rcx, %rdi
        vpmulld %ymm15, %ymm13, %ymm13
        vpsubd %ymm13, %ymm14, %ymm2
        vpsubd %ymm3, %ymm1, %ymm11
        vpaddd %ymm3, %ymm1, %ymm1
	movq	-80(%rsp), %rcx
	xorq	%rcx, %rdi
	movq	(%rsp), %rcx
	xorq	%rcx, %rsi
	xorq	%r10, %rsi
	movq	-8(%rsp), %r10
	xorq	%r8, %rsi
	xorq	%rbx, %rsi
	movq	16(%rsp), %rbx
	xorq	%r11, %rbx
        vmovshdup %ymm11, %ymm12
        vpmuldq %ymm9, %ymm11, %ymm13
        vpmuldq %ymm9, %ymm12, %ymm12
        vpmulld %ymm8, %ymm11, %ymm14
	rorx	$63, %rdi, %r11
	movq	%rbx, %rcx
	movq	40(%rsp), %rbx
	xorq	%r10, %rcx
	rorx	$63, %r9, %r10
	xorq	%rbx, %rcx
	movq	%r11, %rbx
	rorx	$63, %rsi, %r11
	xorq	%r9, %r11
	xorq	%rdx, %rbx
        vmovshdup %ymm13, %ymm13
        vpblendd $0xaa, %ymm12, %ymm13, %ymm13
        vpmulld %ymm15, %ymm13, %ymm13
        vpsubd %ymm13, %ymm14, %ymm3
	xorq	%rax, %rcx
	rorx	$63, %rdx, %rdx
	xorq	%rsi, %rdx
	xorq	%rcx, %r10
	rorx	$63, %rcx, %rcx
	xorq	%rdi, %rcx
	movq	-96(%rsp), %rdi
	movq	%rbx, -120(%rsp)
	movq	-24(%rsp), %r9
	xorq	%r10, %rbp
        vpbroadcastd 8(%r13), %ymm8
        vpbroadcastd 12(%r13), %ymm9
        vpsubd %ymm6, %ymm4, %ymm11
        vpaddd %ymm6, %ymm4, %ymm4
	xorq	%rcx, %r8
	xorq	%rbx, %rdi
	movq	%rbp, %rsi
	rorx	$43, %r8, %r8
	xorq	%rdx, %rax
	xorq	%r11, %r9
	rorx	$20, %rdi, %rdi
	rorx	$50, %rax, %rax
	rorx	$21, %r9, %r9
	andn	%r9, %rdi, %rbx
        vmovshdup %ymm11, %ymm12
        vpmuldq %ymm9, %ymm11, %ymm13
        vpmuldq %ymm9, %ymm12, %ymm12
        vpmulld %ymm8, %ymm11, %ymm14
	xorq	%rbp, %rbx
	movabsq	$-9223372034707259392, %rbp
	xorq	%rbp, %rbx
	movq	%rbx, -96(%rsp)
	andn	%r8, %r9, %rbx
	xorq	%rdi, %rbx
	movq	%rbx, -24(%rsp)
	andn	%rax, %r8, %rbx
	movq	%rbx, %rbp
	xorq	%r9, %rbp
        vmovshdup %ymm13, %ymm13
        vpblendd $0xaa, %ymm12, %ymm13, %ymm13
        vpmulld %ymm15, %ymm13, %ymm13
        vpsubd %ymm13, %ymm14, %ymm6
	andn	%rsi, %rax, %r9
	andn	%rdi, %rsi, %rsi
	movq	%rsi, %rdi
	movq	-16(%rsp), %rsi
	xorq	%rax, %rdi
	xorq	%r8, %r9
	movq	-40(%rsp), %r8
	movq	%rbp, 48(%rsp)
	movq	-120(%rsp), %rbp
	xorq	%rcx, %rsi
        vpsubd %ymm7, %ymm5, %ymm11
        vpaddd %ymm7, %ymm5, %ymm5
        vmovshdup %ymm11, %ymm12
        vpmuldq %ymm9, %ymm11, %ymm13
	movq	%r9, 56(%rsp)
	movq	-56(%rsp), %r9
	xorq	%r10, %r8
	rorx	$36, %rsi, %rax
	movq	16(%rsp), %rsi
	movq	%rdi, 64(%rsp)
	rorx	$61, %r8, %r8
	xorq	%rbp, %r9
	xorq	%rdx, %rsi
	rorx	$19, %r9, %r9
        vpmuldq %ymm9, %ymm12, %ymm12
        vpmulld %ymm8, %ymm11, %ymm14
        vmovshdup %ymm13, %ymm13
        vpblendd $0xaa, %ymm12, %ymm13, %ymm13
	rorx	$44, %rsi, %rdi
	movq	-80(%rsp), %rsi
	andn	%r8, %rdi, %rbx
	xorq	%rax, %rbx
	movq	%rbx, -80(%rsp)
	xorq	%r11, %rsi
	andn	%r9, %r8, %rbx
	xorq	%rdi, %rbx
	rorx	$3, %rsi, %rsi
	movq	%rbx, -56(%rsp)
        vpmulld %ymm15, %ymm13, %ymm13
        vpsubd %ymm13, %ymm14, %ymm7
        vmovdqa %ymm0, 0(%r14,%r12)
        vmovdqa %ymm1, 32(%r14,%r12)
	andn	%rsi, %r9, %rbx
	xorq	%r8, %rbx
	andn	%rax, %rsi, %r8
	xorq	%r9, %r8
	movq	24(%rsp), %r9
	andn	%rdi, %rax, %rax
	movq	%rax, %rdi
	movq	%r8, -16(%rsp)
	movq	-88(%rsp), %rax
	xorq	%rsi, %rdi
        vmovdqa %ymm2, 64(%r14,%r12)
        vmovdqa %ymm3, 96(%r14,%r12)
        vmovdqa %ymm4, 128(%r14,%r12)
        vmovdqa %ymm5, 160(%r14,%r12)
	xorq	%rcx, %r9
	movq	-72(%rsp), %rsi
	movq	%rbx, -40(%rsp)
	rorx	$39, %r9, %r8
	movq	40(%rsp), %r9
	xorq	%rbp, %rax
	movq	%rdi, 16(%rsp)
	xorq	%r11, %rsi
	rorx	$63, %rax, %rax
	xorq	%rdx, %r9
        vmovdqa %ymm6, 192(%r14,%r12)
        vmovdqa %ymm7, 224(%r14,%r12)
        addq $512, %r13
        addq $256, %r12
	rorx	$58, %rsi, %rsi
	andn	%r8, %rsi, %rbx
	movq	%rbx, %rbp
	rorx	$56, %r9, %rdi
	xorq	%rax, %rbp
	movq	72(%rsp), %r9
	andn	%rdi, %r8, %rbx
	movq	%rbp, -88(%rsp)
	movq	%rbx, %rbp
	xorq	%rsi, %rbp
        vmovdqa 0(%r14,%r12), %ymm8
        vmovdqa 32(%r14,%r12), %ymm9
        vmovdqa 64(%r14,%r12), %ymm10
        vmovdqa 96(%r14,%r12), %ymm11
	xorq	%r10, %r9
	rorx	$46, %r9, %r9
	movq	%rbp, -72(%rsp)
	andn	%r9, %rdi, %rbx
	movq	%rbx, %rbp
	xorq	%r8, %rbp
	andn	%rax, %r9, %r8
	andn	%rsi, %rax, %rax
	xorq	%rdi, %r8
	movq	-8(%rsp), %rsi
        vmovdqa 128(%r14,%r12), %ymm12
        vmovdqa 160(%r14,%r12), %ymm13
        vmovdqa 192(%r14,%r12), %ymm14
        vmovdqa 224(%r14,%r12), %ymm15
	xorq	%r9, %rax
	movq	-120(%rsp), %rbx
	movq	%r8, 24(%rsp)
	movq	-104(%rsp), %r8
	movq	-48(%rsp), %r9
	movq	%rax, 40(%rsp)
	xorq	%rdx, %rsi
	movq	8(%rsp), %rdi
	rorx	$37, %rsi, %rax
	movq	-32(%rsp), %rsi
        vpunpckldq %ymm9, %ymm8, %ymm0
        vpunpckhdq %ymm9, %ymm8, %ymm1
        vpunpckldq %ymm11, %ymm10, %ymm2
        vpunpckhdq %ymm11, %ymm10, %ymm3
	xorq	%r10, %r8
	xorq	%r11, %r9
	rorx	$28, %r8, %r8
	rorx	$49, %r9, %r9
	xorq	%rcx, %rdi
	xorq	%rbx, %rsi
	rorx	$8, %rdi, %rdi
	rorx	$54, %rsi, %rsi
	andn	%rsi, %r8, %rbx
	xorq	%rax, %rbx
        vpunpckldq %ymm13, %ymm12, %ymm4
        vpunpckhdq %ymm13, %ymm12, %ymm5
        vpunpckldq %ymm15, %ymm14, %ymm6
        vpunpckhdq %ymm15, %ymm14, %ymm7
	movq	%rbx, -104(%rsp)
	andn	%r9, %rsi, %rbx
	xorq	%r8, %rbx
	movq	%rbx, -48(%rsp)
	andn	%rdi, %r9, %rbx
	xorq	%rsi, %rbx
	andn	%rax, %rdi, %rsi
	andn	%r8, %rax, %rax
	xorq	%r9, %rsi
	movq	%rax, %r9
        vpunpcklqdq %ymm2, %ymm0, %ymm8
        vpunpckhqdq %ymm2, %ymm0, %ymm10
        vpunpcklqdq %ymm3, %ymm1, %ymm9
        vpunpckhqdq %ymm3, %ymm1, %ymm11
	movq	-64(%rsp), %rax
	xorq	%rdi, %r9
	movq	%rbx, -32(%rsp)
	movq	-120(%rsp), %rbx
	xorq	%r11, %rax
	movq	32(%rsp), %r11
	movq	%r9, -8(%rsp)
	movq	(%rsp), %r9
	rorx	$2, %rax, %rax
	xorq	%rdx, %r11
        vpunpcklqdq %ymm6, %ymm4, %ymm12
        vpunpckhqdq %ymm6, %ymm4, %ymm14
        vpunpcklqdq %ymm7, %ymm5, %ymm13
        vpunpckhqdq %ymm7, %ymm5, %ymm15
	movq	-112(%rsp), %rdx
	xorq	%r9, %rcx
	rorx	$25, %r11, %rdi
	movq	-88(%rsp), %r11
	xorq	%r10, %rdx
	movq	80(%rsp), %r10
	rorx	$9, %rcx, %rcx
	andn	%rdi, %rcx, %r9
	xorq	%rax, %r9
	rorx	$23, %rdx, %rdx
        vperm2i128 $0x20, %ymm12, %ymm8, %ymm0
        vperm2i128 $0x31, %ymm12, %ymm8, %ymm4
        vperm2i128 $0x20, %ymm14, %ymm10, %ymm1
        vperm2i128 $0x31, %ymm14, %ymm10, %ymm5
	xorq	%rbx, %r10
	movq	%r9, %rbx
	andn	%rdx, %rdi, %r9
	xorq	%rcx, %r9
	rorx	$62, %r10, %r8
	movq	%r9, -120(%rsp)
	andn	%r8, %rdx, %r9
	movq	%r9, %r10
	xorq	%rdi, %r10
	andn	%rax, %r8, %rdi
        vperm2i128 $0x20, %ymm13, %ymm9, %ymm2
        vperm2i128 $0x31, %ymm13, %ymm9, %ymm6
        vperm2i128 $0x20, %ymm15, %ymm11, %ymm3
        vperm2i128 $0x31, %ymm15, %ymm11, %ymm7
	xorq	%rdx, %rdi
	andn	%rcx, %rax, %rdx
	movq	-80(%rsp), %rax
	movq	%r10, -112(%rsp)
	xorq	%r8, %rdx
	movq	-104(%rsp), %r10
	movq	56(%rsp), %r8
	movq	%rbx, 72(%rsp)
	xorq	%r11, %rax
	movq	-96(%rsp), %r11
        movl $8380417, %r15d
        vmovd %r15d, %xmm15
        vpbroadcastd %xmm15, %ymm15
        vmovdqa 288(%r13), %ymm9
	movq	%rdi, -64(%rsp)
	movq	%rax, %rcx
	movq	-48(%rsp), %rdi
	movq	-32(%rsp), %rax
	xorq	%r10, %rcx
	movq	-56(%rsp), %r10
	xorq	%rbx, %rcx
	movq	-24(%rsp), %rbx
	xorq	%r11, %rcx
	movq	-40(%rsp), %r11
        vmovshdup %ymm9, %ymm10
        vpsubd %ymm1, %ymm0, %ymm11
        vpaddd %ymm1, %ymm0, %ymm0
        vmovshdup %ymm11, %ymm12
	xorq	%r10, %rbx
	movq	-72(%rsp), %r10
	xorq	%r10, %rbx
	movq	48(%rsp), %r10
	xorq	%rdi, %rbx
	movq	-120(%rsp), %rdi
	xorq	%r11, %r10
	movq	-112(%rsp), %r11
	movq	%r10, %r9
	xorq	%rdi, %rbx
        vpmuldq %ymm9, %ymm11, %ymm13
        vpmuldq %ymm10, %ymm12, %ymm12
        vpmulld 256(%r13), %ymm11, %ymm14
        vmovshdup %ymm13, %ymm13
	movq	-64(%rsp), %rdi
	xorq	%rbp, %r9
	xorq	%rax, %r9
	movq	-16(%rsp), %rax
	xorq	%r11, %r9
	movq	40(%rsp), %r11
	xorq	%rax, %r8
	movq	24(%rsp), %rax
	rorx	$63, %r9, %r10
	xorq	%rcx, %r10
        vpblendd $0xaa, %ymm12, %ymm13, %ymm13
        vpmulld %ymm15, %ymm13, %ymm13
        vpsubd %ymm13, %ymm14, %ymm1
        vmovdqa 352(%r13), %ymm9
	rorx	$63, %rcx, %rcx
	xorq	%rax, %r8
	xorq	%rsi, %r8
	xorq	%rdi, %r8
	movq	16(%rsp), %rdi
	movq	64(%rsp), %rax
	xorq	%r8, %rcx
	xorq	%r11, %rdi
	movq	-8(%rsp), %r11
	xorq	%rax, %rdi
	rorx	$63, %r8, %rax
	xorq	%rbx, %rax
	xorq	%r11, %rdi
	rorx	$63, %rbx, %r11
	movq	-96(%rsp), %rbx
	xorq	%rax, %rbp
	xorq	%rdx, %rdi
	xorq	%rcx, %rdx
	xorq	%rdi, %r11
	rorx	$63, %rdi, %rdi
        vmovshdup %ymm9, %ymm10
        vpsubd %ymm3, %ymm2, %ymm11
        vpaddd %ymm3, %ymm2, %ymm2
        vmovshdup %ymm11, %ymm12
	xorq	%r9, %rdi
	movq	-56(%rsp), %r9
	xorq	%r11, %rbx
	xorq	%rdi, %rsi
	rorx	$50, %rdx, %rdx
	xorq	%r10, %r9
	rorx	$43, %rsi, %rsi
	rorx	$20, %r9, %r8
	rorx	$21, %rbp, %r9
	andn	%r9, %r8, %rbp
        vpmuldq %ymm9, %ymm11, %ymm13
        vpmuldq %ymm10, %ymm12, %ymm12
        vpmulld 320(%r13), %ymm11, %ymm14
        vmovshdup %ymm13, %ymm13
	xorq	%rbx, %rbp
	xorq	$32907, %rbp
	movq	%rbp, -96(%rsp)
	andn	%rsi, %r9, %rbp
	xorq	%r8, %rbp
	movq	%rbp, -56(%rsp)
	andn	%rdx, %rsi, %rbp
	xorq	%r9, %rbp
	andn	%rbx, %rdx, %r9
	andn	%r8, %rbx, %rbx
        vpblendd $0xaa, %ymm12, %ymm13, %ymm13
        vpmulld %ymm15, %ymm13, %ymm13
        vpsubd %ymm13, %ymm14, %ymm3
        vmovdqa 416(%r13), %ymm9
	movq	56(%rsp), %r8
	xorq	%rsi, %r9
	movq	%rbx, %rsi
	xorq	%rdx, %rsi
	movq	%r9, 8(%rsp)
	movq	-88(%rsp), %r9
	xorq	%rdi, %r8
	movq	-48(%rsp), %rbx
	movq	%rsi, 32(%rsp)
	rorx	$36, %r8, %rdx
        vmovshdup %ymm9, %ymm10
        vpsubd %ymm5, %ymm4, %ymm11
        vpaddd %ymm5, %ymm4, %ymm4
        vmovshdup %ymm11, %ymm12
	movq	16(%rsp), %r8
	movq	-112(%rsp), %rsi
	movq	%rbp, (%rsp)
	xorq	%rcx, %r8
	xorq	%r11, %r9
	xorq	%r10, %rbx
	xorq	%rax, %rsi
	rorx	$44, %r8, %r8
	rorx	$61, %r9, %r9
	andn	%r9, %r8, %rbp
        vpmuldq %ymm9, %ymm11, %ymm13
        vpmuldq %ymm10, %ymm12, %ymm12
        vpmulld 384(%r13), %ymm11, %ymm14
        vmovshdup %ymm13, %ymm13
	xorq	%rdx, %rbp
	rorx	$19, %rbx, %rbx
	movq	%rbp, -112(%rsp)
	andn	%rbx, %r9, %rbp
	xorq	%r8, %rbp
	rorx	$3, %rsi, %rsi
	movq	%rbp, -88(%rsp)
	andn	%rsi, %rbx, %rbp
	xorq	%r9, %rbp
	andn	%rdx, %rsi, %r9
        vpblendd $0xaa, %ymm12, %ymm13, %ymm13
        vpmulld %ymm15, %ymm13, %ymm13
        vpsubd %ymm13, %ymm14, %ymm5
        vmovdqa 480(%r13), %ymm9
	andn	%r8, %rdx, %rdx
	movq	24(%rsp), %r8
	xorq	%rsi, %rdx
	xorq	%rbx, %r9
	movq	-40(%rsp), %rsi
	movq	%rdx, 56(%rsp)
	xorq	%rdi, %r8
	movq	-24(%rsp), %rdx
	movq	%r9, 16(%rsp)
	rorx	$39, %r8, %r9
        vmovshdup %ymm9, %ymm10
        vpsubd %ymm7, %ymm6, %ymm11
        vpaddd %ymm7, %ymm6, %ymm6
        vmovshdup %ymm11, %ymm12
	movq	-8(%rsp), %r8
	movq	72(%rsp), %rbx
	xorq	%rax, %rsi
	xorq	%r10, %rdx
	rorx	$58, %rsi, %rsi
	movq	%rbp, -48(%rsp)
	andn	%r9, %rsi, %rbp
	xorq	%rcx, %r8
	rorx	$63, %rdx, %rdx
	xorq	%rdx, %rbp
        vpmuldq %ymm9, %ymm11, %ymm13
        vpmuldq %ymm10, %ymm12, %ymm12
        vpmulld 448(%r13), %ymm11, %ymm14
        vmovshdup %ymm13, %ymm13
	xorq	%r11, %rbx
	rorx	$56, %r8, %r8
	movq	%rbp, -40(%rsp)
	andn	%r8, %r9, %rbp
	xorq	%rsi, %rbp
	rorx	$46, %rbx, %rbx
	movq	%rbp, -24(%rsp)
	andn	%rbx, %r8, %rbp
	xorq	%r9, %rbp
	andn	%rdx, %rbx, %r9
        vpblendd $0xaa, %ymm12, %ymm13, %ymm13
        vpmulld %ymm15, %ymm13, %ymm13
        vpsubd %ymm13, %ymm14, %ymm7
        vmovdqa 160(%r13), %ymm9
	andn	%rsi, %rdx, %rdx
	movq	64(%rsp), %rsi
	xorq	%r8, %r9
	xorq	%rbx, %rdx
	movq	%rbp, -8(%rsp)
	xorq	%rcx, %rsi
	movq	%r9, 24(%rsp)
	movq	-80(%rsp), %r9
	movq	%rdx, 72(%rsp)
	rorx	$37, %rsi, %rdx
        vmovshdup %ymm9, %ymm10
        vpsubd %ymm2, %ymm0, %ymm11
        vpaddd %ymm2, %ymm0, %ymm0
        vmovshdup %ymm11, %ymm12
	movq	-72(%rsp), %rsi
	movq	-32(%rsp), %r8
	xorq	%r11, %r9
	xorq	%r10, %rsi
	rorx	$28, %r9, %r9
	xorq	%rax, %r8
	rorx	$54, %rsi, %rsi
	rorx	$49, %r8, %rbx
	movq	-64(%rsp), %r8
	xorq	%rdi, %r8
        vpmuldq %ymm9, %ymm11, %ymm13
        vpmuldq %ymm10, %ymm12, %ymm12
        vpmulld 128(%r13), %ymm11, %ymm14
        vmovshdup %ymm13, %ymm13
	andn	%rsi, %r9, %rbp
	xorq	%rdx, %rbp
	movq	%rbp, -80(%rsp)
	andn	%rbx, %rsi, %rbp
	xorq	%r9, %rbp
	rorx	$8, %r8, %r8
	movq	%rbp, -72(%rsp)
	andn	%r8, %rbx, %rbp
	xorq	%rsi, %rbp
	andn	%rdx, %r8, %rsi
        vpblendd $0xaa, %ymm12, %ymm13, %ymm13
        vpmulld %ymm15, %ymm13, %ymm13
        vpsubd %ymm13, %ymm14, %ymm2
        vpsubd %ymm3, %ymm1, %ymm11
	andn	%r9, %rdx, %rdx
	xorq	%r8, %rdx
	xorq	%rbx, %rsi
	movq	48(%rsp), %rbx
	movq	%rdx, -64(%rsp)
	movq	-16(%rsp), %rdx
	movq	-120(%rsp), %r8
	xorq	%rbx, %rax
	movq	-104(%rsp), %rbx
	movq	%rbp, 64(%rsp)
        vpaddd %ymm3, %ymm1, %ymm1
        vmovshdup %ymm11, %ymm12
        vpmuldq %ymm9, %ymm11, %ymm13
        vpmuldq %ymm10, %ymm12, %ymm12
	xorq	%rdi, %rdx
	movq	40(%rsp), %rdi
	rorx	$2, %rax, %rax
	xorq	%r11, %rbx
	xorq	%r10, %r8
	rorx	$9, %rdx, %rdx
	xorq	%rcx, %rdi
	rorx	$62, %r8, %r8
	rorx	$23, %rbx, %rcx
	rorx	$25, %rdi, %rdi
        vpmulld 128(%r13), %ymm11, %ymm14
        vmovshdup %ymm13, %ymm13
        vpblendd $0xaa, %ymm12, %ymm13, %ymm13
        vpmulld %ymm15, %ymm13, %ymm13
	andn	%rdi, %rdx, %r9
	movq	%r9, %r11
	andn	%rcx, %rdi, %r9
	movq	%r9, %rbx
	andn	%r8, %rcx, %r9
	movq	%r9, %r10
	xorq	%rax, %r11
	xorq	%rdx, %rbx
	xorq	%rdi, %r10
	andn	%rax, %r8, %rdi
        vpsubd %ymm13, %ymm14, %ymm3
        vmovdqa 224(%r13), %ymm9
        vmovshdup %ymm9, %ymm10
        vpsubd %ymm6, %ymm4, %ymm11
	andn	%rdx, %rax, %rax
	movq	-40(%rsp), %rdx
	xorq	%r8, %rax
	movq	-80(%rsp), %r8
	xorq	%rcx, %rdi
	movq	%rdi, -32(%rsp)
	movq	-56(%rsp), %r9
	xorq	%r8, %rdx
	movq	-96(%rsp), %rdi
	movq	%r11, 48(%rsp)
        vpaddd %ymm6, %ymm4, %ymm4
        vmovshdup %ymm11, %ymm12
        vpmuldq %ymm9, %ymm11, %ymm13
        vpmuldq %ymm10, %ymm12, %ymm12
	xorq	%r11, %rdx
	movq	-88(%rsp), %r11
	movq	%rbx, -120(%rsp)
	movq	%r10, -104(%rsp)
	movq	-112(%rsp), %rbx
	xorq	%rdi, %rdx
	movq	-24(%rsp), %r10
	xorq	%r11, %r9
	movq	(%rsp), %r8
	xorq	%rbx, %rdx
        vpmulld 192(%r13), %ymm11, %ymm14
        vmovshdup %ymm13, %ymm13
        vpblendd $0xaa, %ymm12, %ymm13, %ymm13
        vpmulld %ymm15, %ymm13, %ymm13
	movq	-72(%rsp), %rbx
	movq	-120(%rsp), %rdi
	xorq	%r10, %r9
	movq	-48(%rsp), %r10
	movq	-104(%rsp), %rcx
	xorq	%rbx, %r9
	movq	24(%rsp), %r11
	movq	-8(%rsp), %rbx
	xorq	%r10, %r8
	xorq	%rdi, %r9
        vpsubd %ymm13, %ymm14, %ymm6
        vpsubd %ymm7, %ymm5, %ymm11
        vpaddd %ymm7, %ymm5, %ymm5
        vmovshdup %ymm11, %ymm12
	movq	16(%rsp), %rdi
	xorq	%rbp, %r8
	movq	-32(%rsp), %rbp
	xorq	%rcx, %r8
	xorq	%r11, %rdi
	movq	8(%rsp), %r11
	xorq	%rbx, %r8
	movq	56(%rsp), %rbx
	movq	72(%rsp), %rcx
	xorq	%rsi, %rdi
        vpmuldq %ymm9, %ymm11, %ymm13
        vpmuldq %ymm10, %ymm12, %ymm12
        vpmulld 192(%r13), %ymm11, %ymm14
        vmovshdup %ymm13, %ymm13
	movq	32(%rsp), %r10
	xorq	%rbp, %rdi
	xorq	%rcx, %rbx
	xorq	%r11, %rdi
	rorx	$63, %r8, %r11
	movq	%r11, %rbp
	movq	%rbx, %rcx
	xorq	%rdx, %rbp
	rorx	$63, %rdi, %r11
	rorx	$63, %rdx, %rdx
        vpblendd $0xaa, %ymm12, %ymm13, %ymm13
        vpmulld %ymm15, %ymm13, %ymm13
        vpsubd %ymm13, %ymm14, %ymm7
        vmovdqa 96(%r13), %ymm9
	xorq	%r10, %rcx
	movq	-64(%rsp), %r10
	xorq	%r9, %r11
	xorq	%rdi, %rdx
	xorq	%rax, %rcx
	movq	-96(%rsp), %rdi
	xorq	%rdx, %rax
	xorq	%r10, %rcx
	rorx	$63, %r9, %r10
	movq	-8(%rsp), %r9
        vmovshdup %ymm9, %ymm10
        vpsubd %ymm4, %ymm0, %ymm11
        vpaddd %ymm4, %ymm0, %ymm0
        vmovshdup %ymm11, %ymm12
	rorx	$50, %rax, %rax
	xorq	%rcx, %r10
	rorx	$63, %rcx, %rcx
	xorq	%r8, %rcx
	movq	-88(%rsp), %r8
	xorq	%r10, %rdi
	xorq	%r11, %r9
	xorq	%rcx, %rsi
	xorq	%rbp, %r8
	movq	%rdi, -16(%rsp)
        vpmuldq %ymm9, %ymm11, %ymm13
        vpmuldq %ymm10, %ymm12, %ymm12
        vpmulld 64(%r13), %ymm11, %ymm14
        vmovshdup %ymm13, %ymm13
	rorx	$21, %r9, %r9
	rorx	$43, %rsi, %rsi
	rorx	$20, %r8, %r8
	andn	%r9, %r8, %rbx
	xorq	%rdi, %rbx
	movl	$2147483649, %edi
	xorq	%rbx, %rdi
	andn	%rsi, %r9, %rbx
	xorq	%r8, %rbx
	movq	%rbx, -96(%rsp)
        vpblendd $0xaa, %ymm12, %ymm13, %ymm13
        vpmulld %ymm15, %ymm13, %ymm13
        vpsubd %ymm13, %ymm14, %ymm4
        vpsubd %ymm5, %ymm1, %ymm11
	andn	%rax, %rsi, %rbx
	xorq	%r9, %rbx
	movq	%rbx, -88(%rsp)
	movq	-16(%rsp), %rbx
	movq	%rdi, 80(%rsp)
	andn	%rbx, %rax, %r9
	movq	%r9, %rdi
	movq	-72(%rsp), %r9
	xorq	%rsi, %rdi
	movq	-40(%rsp), %rsi
        vpaddd %ymm5, %ymm1, %ymm1
        vmovshdup %ymm11, %ymm12
        vpmuldq %ymm9, %ymm11, %ymm13
        vpmuldq %ymm10, %ymm12, %ymm12
	movq	%rdi, -16(%rsp)
	andn	%r8, %rbx, %rdi
	movq	%rdi, %r8
	xorq	%rbp, %r9
	xorq	%rax, %r8
	movq	56(%rsp), %rdi
	movq	8(%rsp), %rax
	xorq	%r10, %rsi
	movq	%r8, -8(%rsp)
	rorx	$61, %rsi, %r8
        vpmulld 64(%r13), %ymm11, %ymm14
        vmovshdup %ymm13, %ymm13
        vpblendd $0xaa, %ymm12, %ymm13, %ymm13
        vpmulld %ymm15, %ymm13, %ymm13
	movq	-104(%rsp), %rsi
	rorx	$19, %r9, %r9
	xorq	%rcx, %rax
	xorq	%rdx, %rdi
	rorx	$44, %rdi, %rdi
	rorx	$36, %rax, %rax
	andn	%r8, %rdi, %rbx
	xorq	%rax, %rbx
	movq	%rbx, -104(%rsp)
	xorq	%r11, %rsi
        vpsubd %ymm13, %ymm14, %ymm5
        vpsubd %ymm6, %ymm2, %ymm11
        vpaddd %ymm6, %ymm2, %ymm2
        vmovshdup %ymm11, %ymm12
	andn	%r9, %r8, %rbx
	xorq	%rdi, %rbx
	rorx	$3, %rsi, %rsi
	movq	%rbx, -72(%rsp)
	andn	%rsi, %r9, %rbx
	xorq	%r8, %rbx
	andn	%rax, %rsi, %r8
	andn	%rdi, %rax, %rax
	xorq	%r9, %r8
	movq	%rax, %rdi
        vpmuldq %ymm9, %ymm11, %ymm13
        vpmuldq %ymm10, %ymm12, %ymm12
        vpmulld 64(%r13), %ymm11, %ymm14
        vmovshdup %ymm13, %ymm13
	movq	-64(%rsp), %r9
	movq	-56(%rsp), %rax
	xorq	%rsi, %rdi
	movq	%r8, 8(%rsp)
	movq	-48(%rsp), %rsi
	movq	24(%rsp), %r8
	movq	%rdi, 40(%rsp)
	xorq	%rdx, %r9
	xorq	%rbp, %rax
	movq	%rbx, -40(%rsp)
        vpblendd $0xaa, %ymm12, %ymm13, %ymm13
        vpmulld %ymm15, %ymm13, %ymm13
        vpsubd %ymm13, %ymm14, %ymm6
        vpsubd %ymm7, %ymm3, %ymm11
	rorx	$56, %r9, %rdi
	xorq	%r11, %rsi
	movq	48(%rsp), %r9
	xorq	%rcx, %r8
	rorx	$58, %rsi, %rsi
	rorx	$39, %r8, %r8
	rorx	$63, %rax, %rax
	andn	%r8, %rsi, %rbx
	xorq	%rax, %rbx
	xorq	%r10, %r9
        vpaddd %ymm7, %ymm3, %ymm3
        vmovshdup %ymm11, %ymm12
        vpmuldq %ymm9, %ymm11, %ymm13
        vpmuldq %ymm10, %ymm12, %ymm12
	movq	%rbx, -64(%rsp)
	andn	%rdi, %r8, %rbx
	xorq	%rsi, %rbx
	rorx	$46, %r9, %r9
	movq	%rbx, -56(%rsp)
	andn	%r9, %rdi, %rbx
	xorq	%r8, %rbx
	andn	%rax, %r9, %r8
	xorq	%rdi, %r8
	movq	%rbx, -48(%rsp)
	andn	%rsi, %rax, %rax
	xorq	%r9, %rax
	movq	%r8, 24(%rsp)
	movq	-112(%rsp), %rsi
	movq	-24(%rsp), %r9
	movq	64(%rsp), %r8
	movq	%rax, 48(%rsp)
	movq	32(%rsp), %rax
	xorq	%r10, %rsi
	rorx	$28, %rsi, %rdi
        vpmulld 64(%r13), %ymm11, %ymm14
        vmovshdup %ymm13, %ymm13
        vpblendd $0xaa, %ymm12, %ymm13, %ymm13
        vpmulld %ymm15, %ymm13, %ymm13
	xorq	%rbp, %r9
	movq	-32(%rsp), %rsi
	xorq	%r11, %r8
	xorq	%rdx, %rax
	rorx	$54, %r9, %r9
	andn	%r9, %rdi, %rbx
	rorx	$49, %r8, %r8
	rorx	$37, %rax, %rax
	xorq	%rax, %rbx
	xorq	%rcx, %rsi
        vpsubd %ymm13, %ymm14, %ymm7
        vpunpckldq %ymm1, %ymm0, %ymm8
        vpunpckhdq %ymm1, %ymm0, %ymm0
        vpunpckldq %ymm3, %ymm2, %ymm9
	movq	%rbx, -112(%rsp)
	andn	%r8, %r9, %rbx
	xorq	%rdi, %rbx
	rorx	$8, %rsi, %rsi
	movq	%rbx, -32(%rsp)
	andn	%rsi, %r8, %rbx
	xorq	%r9, %rbx
	andn	%rax, %rsi, %r9
	andn	%rdi, %rax, %rax
	xorq	%rsi, %rax
        vpunpckhdq %ymm3, %ymm2, %ymm2
        vpunpckldq %ymm5, %ymm4, %ymm10
        vpunpckhdq %ymm5, %ymm4, %ymm4
        vpunpckldq %ymm7, %ymm6, %ymm11
	movq	16(%rsp), %rsi
	xorq	%r9, %r8
	movq	%rax, -24(%rsp)
	movq	(%rsp), %rax
	xorq	%rsi, %rcx
	movq	72(%rsp), %rsi
	movq	%rbx, 72(%rsp)
	rorx	$9, %rcx, %rcx
	xorq	%r11, %rax
	xorq	%rdx, %rsi
        vpunpckhdq %ymm7, %ymm6, %ymm6
        vpunpcklqdq %ymm9, %ymm8, %ymm12
        vpunpckhqdq %ymm9, %ymm8, %ymm8
        vpunpcklqdq %ymm2, %ymm0, %ymm9
	movq	-80(%rsp), %rdx
	rorx	$2, %rax, %rax
	rorx	$25, %rsi, %rsi
	andn	%rsi, %rcx, %r9
	xorq	%r10, %rdx
	movq	-120(%rsp), %r10
	rorx	$23, %rdx, %rdx
	xorq	%rbp, %r10
	movq	80(%rsp), %rbp
	rorx	$62, %r10, %rdi
        vpunpckhqdq %ymm2, %ymm0, %ymm13
        vpunpcklqdq %ymm11, %ymm10, %ymm14
        vpunpckhqdq %ymm11, %ymm10, %ymm10
        vpunpcklqdq %ymm6, %ymm4, %ymm11
	movq	%r9, %r10
	andn	%rdx, %rsi, %r9
	xorq	%rcx, %r9
	movq	%r9, -80(%rsp)
	andn	%rdi, %rdx, %r9
	movq	%r9, %r11
	xorq	%rax, %r10
	xorq	%rsi, %r11
	andn	%rax, %rdi, %rsi
	xorq	%rdx, %rsi
        vpunpckhqdq %ymm6, %ymm4, %ymm15
        vperm2i128 $0x20, %ymm14, %ymm12, %ymm0
        vperm2i128 $0x31, %ymm14, %ymm12, %ymm4
        vperm2i128 $0x20, %ymm10, %ymm8, %ymm1
	andn	%rcx, %rax, %rax
	movq	%r11, (%rsp)
	movq	-64(%rsp), %rdx
	xorq	%rdi, %rax
	movq	-112(%rsp), %r11
	movq	-96(%rsp), %r9
	movq	%r10, 88(%rsp)
	movq	-80(%rsp), %rdi
	movq	(%rsp), %rcx
	movq	%rsi, 16(%rsp)
        vperm2i128 $0x31, %ymm10, %ymm8, %ymm5
        vperm2i128 $0x20, %ymm11, %ymm9, %ymm2
        vperm2i128 $0x31, %ymm11, %ymm9, %ymm6
        vperm2i128 $0x20, %ymm15, %ymm13, %ymm3
	xorq	%r11, %rdx
	movq	-72(%rsp), %r11
	movq	-104(%rsp), %rsi
	xorq	%r10, %rdx
	movq	-56(%rsp), %r10
	xorq	%r11, %r9
	xorq	%rbp, %rdx
	xorq	%r10, %r9
	movq	-32(%rsp), %r10
	xorq	%rsi, %rdx
        vperm2i128 $0x31, %ymm15, %ymm13, %ymm7
        movl $8380417, %r15d
        vmovd %r15d, %xmm15
        vpbroadcastd %xmm15, %ymm15
	xorq	%r10, %r9
	movq	-40(%rsp), %r10
	xorq	%rdi, %r9
	movq	-88(%rsp), %rdi
	xorq	%r10, %rdi
	xorq	%rbx, %rdi
	movq	-48(%rsp), %rbx
	movq	8(%rsp), %rsi
	movq	24(%rsp), %r11
	xorq	%rcx, %rdi
        vpbroadcastd 16(%r13), %ymm8
        vpbroadcastd 20(%r13), %ymm9
        vpsubd %ymm1, %ymm0, %ymm11
        vpaddd %ymm1, %ymm0, %ymm0
	movq	16(%rsp), %rcx
	xorq	%rbx, %rdi
	movq	40(%rsp), %rbx
	movq	-8(%rsp), %r10
	xorq	%r11, %rsi
	movq	-16(%rsp), %r11
	xorq	%r8, %rsi
	xorq	%rcx, %rsi
	movq	48(%rsp), %rcx
	xorq	%r11, %rsi
        vmovshdup %ymm11, %ymm12
        vpmuldq %ymm9, %ymm11, %ymm13
        vpmuldq %ymm9, %ymm12, %ymm12
        vpmulld %ymm8, %ymm11, %ymm14
	movq	-24(%rsp), %r11
	xorq	%rcx, %rbx
	movq	%rbx, %rcx
	xorq	%r10, %rcx
	rorx	$63, %r9, %r10
	xorq	%rax, %rcx
	xorq	%r11, %rcx
	rorx	$63, %rdi, %r11
	movq	%r11, %rbx
	rorx	$63, %rsi, %r11
        vmovshdup %ymm13, %ymm13
        vpblendd $0xaa, %ymm12, %ymm13, %ymm13
        vpmulld %ymm15, %ymm13, %ymm13
        vpsubd %ymm13, %ymm14, %ymm1
	xorq	%rdx, %rbx
	xorq	%r9, %r11
	rorx	$63, %rdx, %rdx
	xorq	%rsi, %rdx
	movq	-72(%rsp), %r9
	movq	%rbp, %rsi
	movq	-48(%rsp), %rbp
	xorq	%rcx, %r10
	xorq	%r10, %rsi
	movq	%rbx, -120(%rsp)
        vpbroadcastd 24(%r13), %ymm8
        vpbroadcastd 28(%r13), %ymm9
        vpsubd %ymm3, %ymm2, %ymm11
        vpaddd %ymm3, %ymm2, %ymm2
	rorx	$63, %rcx, %rcx
	xorq	%rdi, %rcx
	xorq	%rbx, %r9
	xorq	%r11, %rbp
	xorq	%rcx, %r8
	xorq	%rdx, %rax
	rorx	$20, %r9, %rdi
	rorx	$21, %rbp, %r9
	andn	%r9, %rdi, %rbx
	xorq	%rsi, %rbx
        vmovshdup %ymm11, %ymm12
        vpmuldq %ymm9, %ymm11, %ymm13
        vpmuldq %ymm9, %ymm12, %ymm12
        vpmulld %ymm8, %ymm11, %ymm14
	movabsq	$-9223372034707259263, %rbp
	rorx	$43, %r8, %r8
	rorx	$50, %rax, %rax
	xorq	%rbp, %rbx
	movq	%rbx, -72(%rsp)
	andn	%r8, %r9, %rbx
	xorq	%rdi, %rbx
	movq	%rbx, -48(%rsp)
	andn	%rax, %r8, %rbx
	movq	%rbx, %rbp
        vmovshdup %ymm13, %ymm13
        vpblendd $0xaa, %ymm12, %ymm13, %ymm13
        vpmulld %ymm15, %ymm13, %ymm13
        vpsubd %ymm13, %ymm14, %ymm3
	movq	(%rsp), %rbx
	xorq	%r9, %rbp
	andn	%rsi, %rax, %r9
	andn	%rdi, %rsi, %rsi
	movq	40(%rsp), %rdi
	movq	%rbp, 32(%rsp)
	movq	%r9, %rbp
	movq	-32(%rsp), %r9
	xorq	%r11, %rbx
	xorq	%r8, %rbp
        vpbroadcastd 32(%r13), %ymm8
        vpbroadcastd 36(%r13), %ymm9
        vpsubd %ymm5, %ymm4, %ymm11
        vpaddd %ymm5, %ymm4, %ymm4
	movq	%rsi, %r8
	movq	-16(%rsp), %rsi
	xorq	%rdx, %rdi
	xorq	%rax, %r8
	movq	%rbp, 56(%rsp)
	movq	-120(%rsp), %rbp
	rorx	$44, %rdi, %rdi
	movq	%r8, 64(%rsp)
	movq	-64(%rsp), %r8
	xorq	%rcx, %rsi
        vmovshdup %ymm11, %ymm12
        vpmuldq %ymm9, %ymm11, %ymm13
        vpmuldq %ymm9, %ymm12, %ymm12
        vpmulld %ymm8, %ymm11, %ymm14
	rorx	$36, %rsi, %rax
	xorq	%rbp, %r9
	rorx	$3, %rbx, %rsi
	xorq	%r10, %r8
	rorx	$19, %r9, %r9
	rorx	$61, %r8, %r8
	andn	%r8, %rdi, %rbx
	xorq	%rax, %rbx
	movq	%rbx, -64(%rsp)
	andn	%r9, %r8, %rbx
        vmovshdup %ymm13, %ymm13
        vpblendd $0xaa, %ymm12, %ymm13, %ymm13
        vpmulld %ymm15, %ymm13, %ymm13
        vpsubd %ymm13, %ymm14, %ymm5
	xorq	%rdi, %rbx
	movq	%rbx, -32(%rsp)
	andn	%rsi, %r9, %rbx
	xorq	%r8, %rbx
	andn	%rax, %rsi, %r8
	xorq	%r9, %r8
	andn	%rdi, %rax, %rax
	movq	-40(%rsp), %r9
	movq	-24(%rsp), %rdi
	movq	%r8, (%rsp)
        vpbroadcastd 40(%r13), %ymm8
        vpbroadcastd 44(%r13), %ymm9
        vpsubd %ymm7, %ymm6, %ymm11
        vpaddd %ymm7, %ymm6, %ymm6
	movq	%rax, %r8
	movq	-96(%rsp), %rax
	xorq	%rsi, %r8
	xorq	%r11, %r9
	movq	%rbx, -16(%rsp)
	xorq	%rdx, %rdi
	movq	%r8, 40(%rsp)
	xorq	%rbp, %rax
	movq	24(%rsp), %r8
	rorx	$58, %r9, %rsi
        vmovshdup %ymm11, %ymm12
        vpmuldq %ymm9, %ymm11, %ymm13
        vpmuldq %ymm9, %ymm12, %ymm12
        vpmulld %ymm8, %ymm11, %ymm14
	rorx	$63, %rax, %rax
	movq	88(%rsp), %r9
	rorx	$56, %rdi, %rdi
	xorq	%rcx, %r8
	rorx	$39, %r8, %r8
	andn	%r8, %rsi, %rbx
	xorq	%rax, %rbx
	xorq	%r10, %r9
	movq	%rbx, -96(%rsp)
	andn	%rdi, %r8, %rbx
        vmovshdup %ymm13, %ymm13
        vpblendd $0xaa, %ymm12, %ymm13, %ymm13
        vpmulld %ymm15, %ymm13, %ymm13
        vpsubd %ymm13, %ymm14, %ymm7
	movq	%rbx, %rbp
	rorx	$46, %r9, %r9
	xorq	%rsi, %rbp
	andn	%r9, %rdi, %rbx
	movq	%rbp, -40(%rsp)
	movq	%rbx, %rbp
	movq	-120(%rsp), %rbx
	xorq	%r8, %rbp
	andn	%rax, %r9, %r8
	andn	%rsi, %rax, %rax
        vpbroadcastd 0(%r13), %ymm8
        vpbroadcastd 4(%r13), %ymm9
        vpsubd %ymm2, %ymm0, %ymm11
        vpaddd %ymm2, %ymm0, %ymm0
	movq	-104(%rsp), %rsi
	xorq	%r9, %rax
	xorq	%rdi, %r8
	movq	-56(%rsp), %r9
	movq	%rax, 24(%rsp)
	movq	-8(%rsp), %rax
	xorq	%r10, %rsi
	movq	%r8, -24(%rsp)
	movq	72(%rsp), %r8
	rorx	$28, %rsi, %rdi
        vmovshdup %ymm11, %ymm12
        vpmuldq %ymm9, %ymm11, %ymm13
        vpmuldq %ymm9, %ymm12, %ymm12
        vpmulld %ymm8, %ymm11, %ymm14
	xorq	%rbx, %r9
	movq	16(%rsp), %rsi
	xorq	%rdx, %rax
	rorx	$54, %r9, %r9
	andn	%r9, %rdi, %rbx
	xorq	%r11, %r8
	rorx	$37, %rax, %rax
	xorq	%rax, %rbx
	movq	%rbx, -104(%rsp)
	xorq	%rcx, %rsi
        vmovshdup %ymm13, %ymm13
        vpblendd $0xaa, %ymm12, %ymm13, %ymm13
        vpmulld %ymm15, %ymm13, %ymm13
        vpsubd %ymm13, %ymm14, %ymm2
	rorx	$49, %r8, %r8
	andn	%r8, %r9, %rbx
	xorq	%rdi, %rbx
	rorx	$8, %rsi, %rsi
	movq	%rbx, -56(%rsp)
	andn	%rsi, %r8, %rbx
	xorq	%r9, %rbx
	andn	%rax, %rsi, %r9
	andn	%rdi, %rax, %rax
	xorq	%rsi, %rax
        vpsubd %ymm3, %ymm1, %ymm11
        vpaddd %ymm3, %ymm1, %ymm1
        vmovshdup %ymm11, %ymm12
        vpmuldq %ymm9, %ymm11, %ymm13
	movq	8(%rsp), %rsi
	movq	%rbx, -8(%rsp)
	movq	%rax, 16(%rsp)
	movq	-120(%rsp), %rbx
	xorq	%r9, %r8
	xorq	%rsi, %rcx
	movq	48(%rsp), %rsi
	movq	-88(%rsp), %rax
	movq	-80(%rsp), %rdi
	rorx	$9, %rcx, %rcx
        vpmuldq %ymm9, %ymm12, %ymm12
        vpmulld %ymm8, %ymm11, %ymm14
        vmovshdup %ymm13, %ymm13
        vpblendd $0xaa, %ymm12, %ymm13, %ymm13
	xorq	%rdx, %rsi
	movq	-112(%rsp), %rdx
	xorq	%r11, %rax
	rorx	$25, %rsi, %rsi
	xorq	%rbx, %rdi
	andn	%rsi, %rcx, %r9
	movq	%r9, %r11
	xorq	%r10, %rdx
	rorx	$62, %rdi, %rdi
	rorx	$2, %rax, %rax
        vpmulld %ymm15, %ymm13, %ymm13
        vpsubd %ymm13, %ymm14, %ymm3
        vpbroadcastd 8(%r13), %ymm8
        vpbroadcastd 12(%r13), %ymm9
	xorq	%rax, %r11
	rorx	$23, %rdx, %rdx
	andn	%rdx, %rsi, %r9
	xorq	%rcx, %r9
	movq	%r11, 72(%rsp)
	movq	%r9, %rbx
	andn	%rdi, %rdx, %r9
	xorq	%rsi, %r9
	andn	%rax, %rdi, %rsi
	movq	%r9, -112(%rsp)
        vpsubd %ymm6, %ymm4, %ymm11
        vpaddd %ymm6, %ymm4, %ymm4
        vmovshdup %ymm11, %ymm12
        vpmuldq %ymm9, %ymm11, %ymm13
	xorq	%rdx, %rsi
	movq	-104(%rsp), %r9
	andn	%rcx, %rax, %rax
	movq	-96(%rsp), %rdx
	movq	-40(%rsp), %r10
	movq	%rsi, -88(%rsp)
	xorq	%rdi, %rax
	movq	-72(%rsp), %rsi
	movq	-64(%rsp), %rdi
	movq	%rbx, 80(%rsp)
        vpmuldq %ymm9, %ymm12, %ymm12
        vpmulld %ymm8, %ymm11, %ymm14
        vmovshdup %ymm13, %ymm13
        vpblendd $0xaa, %ymm12, %ymm13, %ymm13
	xorq	%r9, %rdx
	movq	-48(%rsp), %r9
	xorq	%r11, %rdx
	movq	-32(%rsp), %r11
	xorq	%rsi, %rdx
	xorq	%r11, %r9
	movq	-56(%rsp), %r11
	xorq	%rdi, %rdx
	movq	32(%rsp), %rdi
	xorq	%r10, %r9
	movq	-16(%rsp), %r10
	movq	-112(%rsp), %rcx
	xorq	%r11, %r9
	movq	-24(%rsp), %r11
	xorq	%rbx, %r9
	movq	-8(%rsp), %rbx
	xorq	%r10, %rdi
	movq	-88(%rsp), %r10
	xorq	%rbx, %rdi
	movq	(%rsp), %rbx
        vpmulld %ymm15, %ymm13, %ymm13
        vpsubd %ymm13, %ymm14, %ymm6
        vpsubd %ymm7, %ymm5, %ymm11
        vpaddd %ymm7, %ymm5, %ymm5
	xorq	%rcx, %rdi
	movq	24(%rsp), %rcx
	xorq	%r11, %rbx
	movq	56(%rsp), %r11
	xorq	%rbp, %rdi
	movq	%rbx, %rsi
	movq	40(%rsp), %rbx
	xorq	%r8, %rsi
	xorq	%r10, %rsi
	xorq	%rcx, %rbx
        vmovshdup %ymm11, %ymm12
        vpmuldq %ymm9, %ymm11, %ymm13
        vpmuldq %ymm9, %ymm12, %ymm12
        vpmulld %ymm8, %ymm11, %ymm14
	movq	64(%rsp), %r10
	movq	%rbx, %rcx
	xorq	%r11, %rsi
	rorx	$63, %rdi, %r11
	movq	%r11, %rbx
	xorq	%r10, %rcx
	movq	16(%rsp), %r10
	xorq	%rdx, %rbx
	rorx	$63, %rsi, %r11
	xorq	%rax, %rcx
        vmovshdup %ymm13, %ymm13
        vpblendd $0xaa, %ymm12, %ymm13, %ymm13
        vpmulld %ymm15, %ymm13, %ymm13
        vpsubd %ymm13, %ymm14, %ymm7
	rorx	$63, %rdx, %rdx
	xorq	%rsi, %rdx
	xorq	%r9, %r11
	xorq	%r10, %rcx
	movq	-72(%rsp), %rsi
	rorx	$63, %r9, %r10
	xorq	%r11, %rbp
	xorq	%rcx, %r10
	rorx	$63, %rcx, %rcx
	xorq	%rdi, %rcx
        vmovdqa %ymm0, 0(%r14,%r12)
        vmovdqa %ymm1, 32(%r14,%r12)
        vmovdqa %ymm2, 64(%r14,%r12)
        vmovdqa %ymm3, 96(%r14,%r12)
	rorx	$21, %rbp, %r9
	movq	-32(%rsp), %rdi
	xorq	%r10, %rsi
	movq	%rbx, -120(%rsp)
	movabsq	$-9223372036854743031, %rbp
	xorq	%rbx, %rdi
	xorq	%rcx, %r8
	xorq	%rdx, %rax
	rorx	$20, %rdi, %rdi
	andn	%r9, %rdi, %rbx
        vmovdqa %ymm4, 128(%r14,%r12)
        vmovdqa %ymm5, 160(%r14,%r12)
        vmovdqa %ymm6, 192(%r14,%r12)
        vmovdqa %ymm7, 224(%r14,%r12)
	xorq	%rsi, %rbx
	rorx	$43, %r8, %r8
	xorq	%rbp, %rbx
	rorx	$50, %rax, %rax
	movq	%rbx, -80(%rsp)
	andn	%r8, %r9, %rbx
	xorq	%rdi, %rbx
	movq	%rbx, -72(%rsp)
	andn	%rax, %r8, %rbx
	movq	%rbx, %rbp
        addq $512, %r13
        addq $256, %r12
        vmovdqa 0(%r14,%r12), %ymm8
        vmovdqa 32(%r14,%r12), %ymm9
	xorq	%r9, %rbp
	andn	%rsi, %rax, %r9
	andn	%rdi, %rsi, %rsi
	movq	%rbp, -32(%rsp)
	movq	%r9, %rbp
	xorq	%r8, %rbp
	movq	%rsi, %r8
	movq	56(%rsp), %rsi
	xorq	%rax, %r8
	movq	%rbp, 8(%rsp)
        vmovdqa 64(%r14,%r12), %ymm10
        vmovdqa 96(%r14,%r12), %ymm11
        vmovdqa 128(%r14,%r12), %ymm12
        vmovdqa 160(%r14,%r12), %ymm13
	movq	-120(%rsp), %rbp
	xorq	%rcx, %rsi
	movq	%r8, 48(%rsp)
	movq	-96(%rsp), %r8
	rorx	$36, %rsi, %rax
	movq	40(%rsp), %rsi
	xorq	%r10, %r8
	xorq	%rdx, %rsi
	rorx	$61, %r8, %r8
	rorx	$44, %rsi, %rdi
        vmovdqa 192(%r14,%r12), %ymm14
        vmovdqa 224(%r14,%r12), %ymm15
        vpunpckldq %ymm9, %ymm8, %ymm0
        vpunpckhdq %ymm9, %ymm8, %ymm1
	movq	-56(%rsp), %rsi
	andn	%r8, %rdi, %rbx
	xorq	%rax, %rbx
	xorq	%rbp, %rsi
	rorx	$19, %rsi, %r9
	movq	-112(%rsp), %rsi
	movq	%rbx, -112(%rsp)
	andn	%r9, %r8, %rbx
	xorq	%rdi, %rbx
	xorq	%r11, %rsi
        vpunpckldq %ymm11, %ymm10, %ymm2
        vpunpckhdq %ymm11, %ymm10, %ymm3
        vpunpckldq %ymm13, %ymm12, %ymm4
        vpunpckhdq %ymm13, %ymm12, %ymm5
	movq	%rbx, -96(%rsp)
	rorx	$3, %rsi, %rsi
	andn	%rsi, %r9, %rbx
	xorq	%r8, %rbx
	andn	%rax, %rsi, %r8
	xorq	%r9, %r8
	movq	-16(%rsp), %r9
	andn	%rdi, %rax, %rax
	movq	%rbx, -56(%rsp)
	movq	%r8, 40(%rsp)
        vpunpckldq %ymm15, %ymm14, %ymm6
        vpunpckhdq %ymm15, %ymm14, %ymm7
        vpunpcklqdq %ymm2, %ymm0, %ymm8
        vpunpckhqdq %ymm2, %ymm0, %ymm10
	movq	%rax, %r8
	movq	-48(%rsp), %rax
	xorq	%rsi, %r8
	xorq	%r11, %r9
	rorx	$58, %r9, %rsi
	movq	%r8, 56(%rsp)
	movq	-24(%rsp), %r9
	xorq	%rbp, %rax
	rorx	$63, %rax, %rax
	xorq	%rcx, %r9
        vpunpcklqdq %ymm3, %ymm1, %ymm9
        vpunpckhqdq %ymm3, %ymm1, %ymm11
        vpunpcklqdq %ymm6, %ymm4, %ymm12
        vpunpckhqdq %ymm6, %ymm4, %ymm14
	rorx	$39, %r9, %r8
	movq	16(%rsp), %r9
	xorq	%rdx, %r9
	rorx	$56, %r9, %rdi
	movq	72(%rsp), %r9
	xorq	%r10, %r9
	andn	%r8, %rsi, %rbx
	xorq	%rax, %rbx
	movq	%rbx, -48(%rsp)
	andn	%rdi, %r8, %rbx
        vpunpcklqdq %ymm7, %ymm5, %ymm13
        vpunpckhqdq %ymm7, %ymm5, %ymm15
        vperm2i128 $0x20, %ymm12, %ymm8, %ymm0
        vperm2i128 $0x31, %ymm12, %ymm8, %ymm4
	movq	%rbx, %rbp
	rorx	$46, %r9, %r9
	xorq	%rsi, %rbp
	andn	%r9, %rdi, %rbx
	movq	%rbp, -24(%rsp)
	movq	%rbx, %rbp
	movq	-120(%rsp), %rbx
	xorq	%r8, %rbp
	andn	%rax, %r9, %r8
	andn	%rsi, %rax, %rax
        vperm2i128 $0x20, %ymm14, %ymm10, %ymm1
        vperm2i128 $0x31, %ymm14, %ymm10, %ymm5
        vperm2i128 $0x20, %ymm13, %ymm9, %ymm2
        vperm2i128 $0x31, %ymm13, %ymm9, %ymm6
	movq	64(%rsp), %rsi
	xorq	%r9, %rax
	xorq	%rdi, %r8
	movq	-8(%rsp), %r9
	movq	-88(%rsp), %rdi
	xorq	%rdx, %rsi
	movq	%rax, 16(%rsp)
	rorx	$37, %rsi, %rax
	movq	-64(%rsp), %rsi
	movq	%r8, -16(%rsp)
        vperm2i128 $0x20, %ymm15, %ymm11, %ymm3
        vperm2i128 $0x31, %ymm15, %ymm11, %ymm7
        movl $8380417, %r15d
        vmovd %r15d, %xmm15
	xorq	%r11, %r9
	rorx	$49, %r9, %r9
	xorq	%rcx, %rdi
	xorq	%r10, %rsi
	rorx	$8, %rdi, %rdi
	rorx	$28, %rsi, %r8
	movq	-40(%rsp), %rsi
	xorq	%rbx, %rsi
	rorx	$54, %rsi, %rsi
	andn	%rsi, %r8, %rbx
        vpbroadcastd %xmm15, %ymm15
        vmovdqa 288(%r13), %ymm9
        vmovshdup %ymm9, %ymm10
        vpsubd %ymm1, %ymm0, %ymm11
	xorq	%rax, %rbx
	movq	%rbx, -88(%rsp)
	andn	%r9, %rsi, %rbx
	xorq	%r8, %rbx
	movq	%rbx, -64(%rsp)
	andn	%rdi, %r9, %rbx
	xorq	%rsi, %rbx
	andn	%rax, %rdi, %rsi
	andn	%r8, %rax, %rax
	xorq	%rdi, %rax
        vpaddd %ymm1, %ymm0, %ymm0
        vmovshdup %ymm11, %ymm12
        vpmuldq %ymm9, %ymm11, %ymm13
        vpmuldq %ymm10, %ymm12, %ymm12
	movq	(%rsp), %rdi
	movq	%rbx, -40(%rsp)
	movq	%rax, -8(%rsp)
	movq	32(%rsp), %rax
	xorq	%r9, %rsi
	xorq	%rdi, %rcx
	movq	24(%rsp), %rdi
	movq	-120(%rsp), %rbx
	xorq	%r11, %rax
	movq	80(%rsp), %r11
        vpmulld 256(%r13), %ymm11, %ymm14
        vmovshdup %ymm13, %ymm13
        vpblendd $0xaa, %ymm12, %ymm13, %ymm13
        vpmulld %ymm15, %ymm13, %ymm13
	rorx	$9, %rcx, %rcx
	xorq	%rdx, %rdi
	movq	-104(%rsp), %rdx
	rorx	$2, %rax, %rax
	xorq	%rbx, %r11
	rorx	$25, %rdi, %rdi
	andn	%rdi, %rcx, %r9
	movq	-72(%rsp), %rbx
	rorx	$62, %r11, %r8
	xorq	%r10, %rdx
        vpsubd %ymm13, %ymm14, %ymm1
        vmovdqa 352(%r13), %ymm9
        vmovshdup %ymm9, %ymm10
        vpsubd %ymm3, %ymm2, %ymm11
	movq	%r9, %r11
	xorq	%rax, %r11
	rorx	$23, %rdx, %rdx
	andn	%rdx, %rdi, %r9
	xorq	%rcx, %r9
	movq	%r9, -120(%rsp)
	andn	%r8, %rdx, %r9
	movq	%r9, %r10
	xorq	%rdi, %r10
	andn	%rax, %r8, %rdi
        vpaddd %ymm3, %ymm2, %ymm2
        vmovshdup %ymm11, %ymm12
        vpmuldq %ymm9, %ymm11, %ymm13
        vpmuldq %ymm10, %ymm12, %ymm12
	xorq	%rdx, %rdi
	movq	-48(%rsp), %rdx
	movq	%rdi, (%rsp)
	movq	-88(%rsp), %rdi
	andn	%rcx, %rax, %rax
	xorq	%r8, %rax
	movq	%r10, -104(%rsp)
	movq	-112(%rsp), %r10
	xorq	%rdi, %rdx
	movq	%r11, 64(%rsp)
        vpmulld 320(%r13), %ymm11, %ymm14
        vmovshdup %ymm13, %ymm13
        vpblendd $0xaa, %ymm12, %ymm13, %ymm13
        vpmulld %ymm15, %ymm13, %ymm13
	movq	-80(%rsp), %rdi
	xorq	%r11, %rdx
	movq	-96(%rsp), %r11
	movq	-24(%rsp), %r9
	movq	-32(%rsp), %r8
	xorq	%rdi, %rdx
	movq	-104(%rsp), %rcx
	xorq	%r11, %rbx
	movq	-64(%rsp), %r11
	xorq	%r10, %rdx
        vpsubd %ymm13, %ymm14, %ymm3
        vmovdqa 416(%r13), %ymm9
        vmovshdup %ymm9, %ymm10
        vpsubd %ymm5, %ymm4, %ymm11
	movq	-40(%rsp), %r10
	xorq	%r9, %rbx
	movq	-120(%rsp), %r9
	movq	40(%rsp), %rdi
	xorq	%r11, %rbx
	movq	8(%rsp), %r11
	xorq	%r9, %rbx
	movq	-56(%rsp), %r9
	xorq	%r9, %r8
	movq	48(%rsp), %r9
        vpaddd %ymm5, %ymm4, %ymm4
        vmovshdup %ymm11, %ymm12
        vpmuldq %ymm9, %ymm11, %ymm13
        vpmuldq %ymm10, %ymm12, %ymm12
	xorq	%r10, %r8
	movq	-16(%rsp), %r10
	xorq	%rcx, %r8
	movq	(%rsp), %rcx
	xorq	%r10, %rdi
	movq	56(%rsp), %r10
	xorq	%rbp, %r8
	xorq	%rsi, %rdi
	xorq	%rcx, %rdi
	movq	16(%rsp), %rcx
        vpmulld 384(%r13), %ymm11, %ymm14
        vmovshdup %ymm13, %ymm13
        vpblendd $0xaa, %ymm12, %ymm13, %ymm13
        vpmulld %ymm15, %ymm13, %ymm13
	xorq	%r11, %rdi
	xorq	%rcx, %r10
	rorx	$63, %rdi, %r11
	xorq	%rbx, %r11
	movq	%r10, %rcx
	rorx	$63, %rbx, %r10
	movq	-80(%rsp), %rbx
	xorq	%r9, %rcx
	movq	-8(%rsp), %r9
	xorq	%rax, %rcx
        vpsubd %ymm13, %ymm14, %ymm5
        vmovdqa 480(%r13), %ymm9
        vmovshdup %ymm9, %ymm10
        vpsubd %ymm7, %ymm6, %ymm11
	xorq	%r9, %rcx
	rorx	$63, %r8, %r9
	xorq	%rdx, %r9
	rorx	$63, %rdx, %rdx
	xorq	%rcx, %r10
	rorx	$63, %rcx, %rcx
	xorq	%r8, %rcx
	xorq	%rdi, %rdx
	movq	-96(%rsp), %rdi
	xorq	%r10, %rbx
        vpaddd %ymm7, %ymm6, %ymm6
        vmovshdup %ymm11, %ymm12
        vpmuldq %ymm9, %ymm11, %ymm13
        vpmuldq %ymm10, %ymm12, %ymm12
	xorq	%r11, %rbp
	xorq	%rcx, %rsi
	rorx	$21, %rbp, %r8
	rorx	$43, %rsi, %rsi
	xorq	%rdx, %rax
	xorq	%r9, %rdi
	rorx	$50, %rax, %rax
	rorx	$20, %rdi, %rdi
	andn	%r8, %rdi, %rbp
	xorq	%rbx, %rbp
        vpmulld 448(%r13), %ymm11, %ymm14
        vmovshdup %ymm13, %ymm13
        vpblendd $0xaa, %ymm12, %ymm13, %ymm13
        vpmulld %ymm15, %ymm13, %ymm13
	xorb	$-118, %bpl
	movq	%rbp, 72(%rsp)
	andn	%rsi, %r8, %rbp
	xorq	%rdi, %rbp
	movq	%rbp, -96(%rsp)
	andn	%rax, %rsi, %rbp
	xorq	%r8, %rbp
	andn	%rbx, %rax, %r8
	xorq	%rsi, %r8
	andn	%rdi, %rbx, %rbx
        vpsubd %ymm13, %ymm14, %ymm7
        vmovdqa 160(%r13), %ymm9
        vmovshdup %ymm9, %ymm10
        vpsubd %ymm2, %ymm0, %ymm11
	movq	-48(%rsp), %rsi
	movq	56(%rsp), %rdi
	movq	%r8, 24(%rsp)
	movq	%rbx, %r8
	movq	-64(%rsp), %rbx
	xorq	%rax, %r8
	movq	8(%rsp), %rax
	xorq	%r10, %rsi
	xorq	%rdx, %rdi
	movq	%r8, 32(%rsp)
        vpaddd %ymm2, %ymm0, %ymm0
        vmovshdup %ymm11, %ymm12
        vpmuldq %ymm9, %ymm11, %ymm13
        vpmuldq %ymm10, %ymm12, %ymm12
	rorx	$61, %rsi, %r8
	movq	-104(%rsp), %rsi
	rorx	$44, %rdi, %rdi
	xorq	%rcx, %rax
	movq	%rbp, -80(%rsp)
	xorq	%r9, %rbx
	andn	%r8, %rdi, %rbp
	rorx	$36, %rax, %rax
	xorq	%rax, %rbp
	rorx	$19, %rbx, %rbx
        vpmulld 128(%r13), %ymm11, %ymm14
        vmovshdup %ymm13, %ymm13
        vpblendd $0xaa, %ymm12, %ymm13, %ymm13
        vpmulld %ymm15, %ymm13, %ymm13
	xorq	%r11, %rsi
	movq	%rbp, -104(%rsp)
	andn	%rbx, %r8, %rbp
	xorq	%rdi, %rbp
	rorx	$3, %rsi, %rsi
	movq	%rbp, -64(%rsp)
	andn	%rsi, %rbx, %rbp
	xorq	%r8, %rbp
	andn	%rax, %rsi, %r8
	andn	%rdi, %rax, %rax
	movq	%rax, %rdi
	xorq	%rbx, %r8
	movq	%rbp, -48(%rsp)
	xorq	%rsi, %rdi
	movq	%r8, 8(%rsp)
	movq	%rdi, 56(%rsp)
	movq	-16(%rsp), %rbx
	movq	-72(%rsp), %rax
	movq	-56(%rsp), %rsi
	xorq	%rcx, %rbx
        vpsubd %ymm13, %ymm14, %ymm2
        vpsubd %ymm3, %ymm1, %ymm11
        vpaddd %ymm3, %ymm1, %ymm1
        vmovshdup %ymm11, %ymm12
	rorx	$39, %rbx, %r8
	movq	-8(%rsp), %rbx
	xorq	%r9, %rax
	xorq	%r11, %rsi
	rorx	$58, %rsi, %rsi
	rorx	$63, %rax, %rax
	andn	%r8, %rsi, %rbp
	xorq	%rax, %rbp
	xorq	%rdx, %rbx
	movq	%rbp, -72(%rsp)
        vpmuldq %ymm9, %ymm11, %ymm13
        vpmuldq %ymm10, %ymm12, %ymm12
        vpmulld 128(%r13), %ymm11, %ymm14
        vmovshdup %ymm13, %ymm13
	rorx	$56, %rbx, %rdi
	movq	64(%rsp), %rbx
	andn	%rdi, %r8, %rbp
	xorq	%rsi, %rbp
	movq	%rbp, -56(%rsp)
	xorq	%r10, %rbx
	rorx	$46, %rbx, %rbx
	andn	%rbx, %rdi, %rbp
	xorq	%r8, %rbp
	andn	%rax, %rbx, %r8
        vpblendd $0xaa, %ymm12, %ymm13, %ymm13
        vpmulld %ymm15, %ymm13, %ymm13
        vpsubd %ymm13, %ymm14, %ymm3
        vmovdqa 224(%r13), %ymm9
	andn	%rsi, %rax, %rax
	movq	-112(%rsp), %rsi
	xorq	%rdi, %r8
	xorq	%rbx, %rax
	movq	-40(%rsp), %rbx
	movq	(%rsp), %rdi
	movq	%r8, -8(%rsp)
	xorq	%r10, %rsi
	movq	%rax, 64(%rsp)
	movq	48(%rsp), %rax
        vmovshdup %ymm9, %ymm10
        vpsubd %ymm6, %ymm4, %ymm11
        vpaddd %ymm6, %ymm4, %ymm4
        vmovshdup %ymm11, %ymm12
	rorx	$28, %rsi, %r8
	movq	-24(%rsp), %rsi
	movq	%rbp, -16(%rsp)
	xorq	%r11, %rbx
	xorq	%rdx, %rax
	rorx	$49, %rbx, %rbx
	xorq	%rcx, %rdi
	xorq	%r9, %rsi
	rorx	$37, %rax, %rax
	rorx	$8, %rdi, %rdi
        vpmuldq %ymm9, %ymm11, %ymm13
        vpmuldq %ymm10, %ymm12, %ymm12
        vpmulld 192(%r13), %ymm11, %ymm14
        vmovshdup %ymm13, %ymm13
	rorx	$54, %rsi, %rsi
	andn	%rsi, %r8, %rbp
	xorq	%rax, %rbp
	movq	%rbp, -112(%rsp)
	andn	%rbx, %rsi, %rbp
	xorq	%r8, %rbp
	movq	%rbp, -40(%rsp)
	andn	%rdi, %rbx, %rbp
	xorq	%rsi, %rbp
	andn	%rax, %rdi, %rsi
        vpblendd $0xaa, %ymm12, %ymm13, %ymm13
        vpmulld %ymm15, %ymm13, %ymm13
        vpsubd %ymm13, %ymm14, %ymm6
        vpsubd %ymm7, %ymm5, %ymm11
	andn	%r8, %rax, %rax
	xorq	%rbx, %rsi
	movq	%rax, %rbx
	movq	-32(%rsp), %rax
	xorq	%rdi, %rbx
	movq	%rbp, -24(%rsp)
	movq	72(%rsp), %rbp
	xorq	%r11, %rax
	movq	40(%rsp), %r11
	movq	%rbx, (%rsp)
        vpaddd %ymm7, %ymm5, %ymm5
        vmovshdup %ymm11, %ymm12
        vpmuldq %ymm9, %ymm11, %ymm13
        vpmuldq %ymm10, %ymm12, %ymm12
	rorx	$2, %rax, %rax
	movq	-112(%rsp), %rbx
	xorq	%r11, %rcx
	movq	16(%rsp), %r11
	rorx	$9, %rcx, %rcx
	xorq	%rdx, %r11
	movq	-88(%rsp), %rdx
	rorx	$25, %r11, %rdi
	xorq	%r10, %rdx
	movq	-120(%rsp), %r10
        vpmulld 192(%r13), %ymm11, %ymm14
        vmovshdup %ymm13, %ymm13
        vpblendd $0xaa, %ymm12, %ymm13, %ymm13
        vpmulld %ymm15, %ymm13, %ymm13
	rorx	$23, %rdx, %rdx
	xorq	%r9, %r10
	andn	%rdi, %rcx, %r9
	xorq	%rax, %r9
	rorx	$62, %r10, %r8
	movq	%r9, %r10
	andn	%rdx, %rdi, %r9
	xorq	%rcx, %r9
	movq	%r9, -120(%rsp)
	andn	%r8, %rdx, %r9
        vpsubd %ymm13, %ymm14, %ymm7
        vmovdqa 96(%r13), %ymm9
        vmovshdup %ymm9, %ymm10
        vpsubd %ymm4, %ymm0, %ymm11
	xorq	%rdi, %r9
	andn	%rax, %r8, %rdi
	xorq	%rdx, %rdi
	andn	%rcx, %rax, %rdx
	movq	-72(%rsp), %rax
	xorq	%r8, %rdx
	movq	%r9, -88(%rsp)
	xorq	%rbx, %rax
	movq	-104(%rsp), %rbx
	movq	%rdi, -32(%rsp)
        vpaddd %ymm4, %ymm0, %ymm0
        vmovshdup %ymm11, %ymm12
        vpmuldq %ymm9, %ymm11, %ymm13
        vpmuldq %ymm10, %ymm12, %ymm12
	movq	%rax, %rcx
	movq	%r10, 80(%rsp)
	xorq	%r10, %rcx
	xorq	%rbp, %rcx
	xorq	%rbx, %rcx
	movq	-96(%rsp), %rbx
	movq	-64(%rsp), %r10
	movq	-56(%rsp), %r11
	movq	-40(%rsp), %r9
	xorq	%r10, %rbx
        vpmulld 64(%r13), %ymm11, %ymm14
        vmovshdup %ymm13, %ymm13
        vpblendd $0xaa, %ymm12, %ymm13, %ymm13
        vpmulld %ymm15, %ymm13, %ymm13
	movq	-80(%rsp), %r10
	movq	-24(%rsp), %rdi
	xorq	%r11, %rbx
	movq	-48(%rsp), %r11
	movq	8(%rsp), %r8
	xorq	%r9, %rbx
	movq	-120(%rsp), %r9
	movq	-16(%rsp), %rax
	xorq	%r11, %r10
	movq	-88(%rsp), %r11
        vpsubd %ymm13, %ymm14, %ymm4
        vpsubd %ymm5, %ymm1, %ymm11
        vpaddd %ymm5, %ymm1, %ymm1
        vmovshdup %ymm11, %ymm12
	xorq	%r9, %rbx
	movq	%r10, %r9
	movq	64(%rsp), %r10
	xorq	%rdi, %r9
	movq	-8(%rsp), %rdi
	xorq	%r11, %r9
	movq	24(%rsp), %r11
	xorq	%rdi, %r8
	movq	-32(%rsp), %rdi
	xorq	%rax, %r9
        vpmuldq %ymm9, %ymm11, %ymm13
        vpmuldq %ymm10, %ymm12, %ymm12
        vpmulld 64(%r13), %ymm11, %ymm14
        vmovshdup %ymm13, %ymm13
	movq	32(%rsp), %rax
	xorq	%rsi, %r8
	xorq	%rdi, %r8
	movq	56(%rsp), %rdi
	xorq	%r11, %r8
	rorx	$63, %rbx, %r11
	xorq	%r10, %rdi
	rorx	$63, %r9, %r10
	xorq	%rax, %rdi
	movq	(%rsp), %rax
        vpblendd $0xaa, %ymm12, %ymm13, %ymm13
        vpmulld %ymm15, %ymm13, %ymm13
        vpsubd %ymm13, %ymm14, %ymm5
        vpsubd %ymm6, %ymm2, %ymm11
	xorq	%rdx, %rdi
	xorq	%rcx, %r10
	rorx	$63, %rcx, %rcx
	xorq	%r8, %rcx
	xorq	%rax, %rdi
	rorx	$63, %r8, %rax
	movq	-64(%rsp), %r8
	xorq	%rbx, %rax
	xorq	%rdi, %r11
	rorx	$63, %rdi, %rdi
        vpaddd %ymm6, %ymm2, %ymm2
        vmovshdup %ymm11, %ymm12
        vpmuldq %ymm9, %ymm11, %ymm13
        vpmuldq %ymm10, %ymm12, %ymm12
	xorq	%r9, %rdi
	movq	%rbp, %rbx
	movq	-16(%rsp), %r9
	xorq	%r11, %rbx
	xorq	%r10, %r8
	xorq	%rdi, %rsi
	rorx	$20, %r8, %r8
	rorx	$43, %rsi, %rsi
	xorq	%rcx, %rdx
	xorq	%rax, %r9
        vpmulld 64(%r13), %ymm11, %ymm14
        vmovshdup %ymm13, %ymm13
        vpblendd $0xaa, %ymm12, %ymm13, %ymm13
        vpmulld %ymm15, %ymm13, %ymm13
	rorx	$50, %rdx, %rdx
	rorx	$21, %r9, %r9
	andn	%r9, %r8, %rbp
	xorq	%rbx, %rbp
	xorb	$-120, %bpl
	movq	%rbp, -64(%rsp)
	andn	%rsi, %r9, %rbp
	xorq	%r8, %rbp
	movq	%rbp, -16(%rsp)
	andn	%rdx, %rsi, %rbp
        vpsubd %ymm13, %ymm14, %ymm6
        vpsubd %ymm7, %ymm3, %ymm11
        vpaddd %ymm7, %ymm3, %ymm3
        vmovshdup %ymm11, %ymm12
	xorq	%r9, %rbp
	andn	%rbx, %rdx, %r9
	xorq	%rsi, %r9
	movq	56(%rsp), %rsi
	andn	%r8, %rbx, %rbx
	xorq	%rdx, %rbx
	movq	%r9, 40(%rsp)
	movq	24(%rsp), %rdx
	xorq	%rcx, %rsi
	movq	-72(%rsp), %r9
        vpmuldq %ymm9, %ymm11, %ymm13
        vpmuldq %ymm10, %ymm12, %ymm12
        vpmulld 64(%r13), %ymm11, %ymm14
        vmovshdup %ymm13, %ymm13
	movq	%rbx, 48(%rsp)
	rorx	$44, %rsi, %r8
	movq	-40(%rsp), %rsi
	xorq	%rdi, %rdx
	movq	%rbp, 16(%rsp)
	xorq	%r11, %r9
	rorx	$36, %rdx, %rdx
	xorq	%r10, %rsi
	rorx	$61, %r9, %r9
	andn	%r9, %r8, %rbp
        vpblendd $0xaa, %ymm12, %ymm13, %ymm13
        vpmulld %ymm15, %ymm13, %ymm13
        vpsubd %ymm13, %ymm14, %ymm7
        vpunpckldq %ymm1, %ymm0, %ymm8
	xorq	%rdx, %rbp
	rorx	$19, %rsi, %rbx
	movq	-88(%rsp), %rsi
	movq	%rbp, -88(%rsp)
	andn	%rbx, %r9, %rbp
	xorq	%r8, %rbp
	xorq	%rax, %rsi
	movq	%rbp, -72(%rsp)
	rorx	$3, %rsi, %rsi
	andn	%rsi, %rbx, %rbp
        vpunpckhdq %ymm1, %ymm0, %ymm0
        vpunpckldq %ymm3, %ymm2, %ymm9
        vpunpckhdq %ymm3, %ymm2, %ymm2
        vpunpckldq %ymm5, %ymm4, %ymm10
	xorq	%r9, %rbp
	andn	%rdx, %rsi, %r9
	xorq	%rbx, %r9
	movq	%rbp, -40(%rsp)
	andn	%r8, %rdx, %rdx
	movq	(%rsp), %r8
	movq	%r9, 24(%rsp)
	movq	%rdx, %r9
	movq	-96(%rsp), %rdx
	xorq	%rsi, %r9
        vpunpckhdq %ymm5, %ymm4, %ymm4
        vpunpckldq %ymm7, %ymm6, %ymm11
        vpunpckhdq %ymm7, %ymm6, %ymm6
        vpunpcklqdq %ymm9, %ymm8, %ymm12
	movq	-48(%rsp), %rsi
	movq	80(%rsp), %rbx
	xorq	%rcx, %r8
	movq	%r9, 56(%rsp)
	movq	-8(%rsp), %r9
	xorq	%r10, %rdx
	rorx	$56, %r8, %r8
	xorq	%rax, %rsi
	rorx	$63, %rdx, %rdx
	xorq	%r11, %rbx
        vpunpckhqdq %ymm9, %ymm8, %ymm8
        vpunpcklqdq %ymm2, %ymm0, %ymm9
        vpunpckhqdq %ymm2, %ymm0, %ymm13
        vpunpcklqdq %ymm11, %ymm10, %ymm14
	xorq	%rdi, %r9
	rorx	$58, %rsi, %rsi
	rorx	$46, %rbx, %rbx
	rorx	$39, %r9, %r9
	andn	%r9, %rsi, %rbp
	xorq	%rdx, %rbp
	movq	%rbp, -96(%rsp)
	andn	%r8, %r9, %rbp
	xorq	%rsi, %rbp
	movq	%rbp, -48(%rsp)
        vpunpckhqdq %ymm11, %ymm10, %ymm10
        vpunpcklqdq %ymm6, %ymm4, %ymm11
        vpunpckhqdq %ymm6, %ymm4, %ymm15
        vperm2i128 $0x20, %ymm14, %ymm12, %ymm0
	andn	%rbx, %r8, %rbp
	xorq	%r9, %rbp
	andn	%rdx, %rbx, %r9
	andn	%rsi, %rdx, %rdx
	movq	32(%rsp), %rsi
	xorq	%rbx, %rdx
	xorq	%r8, %r9
	movq	%rdx, 72(%rsp)
	movq	-24(%rsp), %r8
	xorq	%rcx, %rsi
        vperm2i128 $0x31, %ymm14, %ymm12, %ymm4
        vperm2i128 $0x20, %ymm10, %ymm8, %ymm1
        vperm2i128 $0x31, %ymm10, %ymm8, %ymm5
        vperm2i128 $0x20, %ymm11, %ymm9, %ymm2
	movq	%r9, (%rsp)
	rorx	$37, %rsi, %rdx
	movq	-104(%rsp), %rsi
	xorq	%rax, %r8
	movq	%rbp, -8(%rsp)
	rorx	$49, %r8, %rbx
	movq	-32(%rsp), %r8
	xorq	%r11, %rsi
	rorx	$28, %rsi, %r9
	movq	-56(%rsp), %rsi
        vperm2i128 $0x31, %ymm11, %ymm9, %ymm6
        vperm2i128 $0x20, %ymm15, %ymm13, %ymm3
        vperm2i128 $0x31, %ymm15, %ymm13, %ymm7
        movl $8380417, %r15d
	xorq	%rdi, %r8
	rorx	$8, %r8, %r8
	xorq	%r10, %rsi
	rorx	$54, %rsi, %rsi
	andn	%rsi, %r9, %rbp
	xorq	%rdx, %rbp
	movq	%rbp, -104(%rsp)
	andn	%rbx, %rsi, %rbp
	xorq	%r9, %rbp
	movq	%rbp, -56(%rsp)
        vmovd %r15d, %xmm15
        vpbroadcastd %xmm15, %ymm15
        vpbroadcastd 16(%r13), %ymm8
        vpbroadcastd 20(%r13), %ymm9
	andn	%r8, %rbx, %rbp
	xorq	%rsi, %rbp
	andn	%rdx, %r8, %rsi
	andn	%r9, %rdx, %rdx
	xorq	%r8, %rdx
	xorq	%rbx, %rsi
	movq	-80(%rsp), %rbx
	movq	%rdx, -32(%rsp)
	movq	8(%rsp), %rdx
	movq	-120(%rsp), %r8
        vpsubd %ymm1, %ymm0, %ymm11
        vpaddd %ymm1, %ymm0, %ymm0
        vmovshdup %ymm11, %ymm12
        vpmuldq %ymm9, %ymm11, %ymm13
	xorq	%rbx, %rax
	movq	-112(%rsp), %rbx
	xorq	%rdi, %rdx
	movq	64(%rsp), %rdi
	rorx	$2, %rax, %rax
	xorq	%r11, %rbx
	xorq	%r10, %r8
	rorx	$9, %rdx, %rdx
	xorq	%rcx, %rdi
	rorx	$62, %r8, %r8
        vpmuldq %ymm9, %ymm12, %ymm12
        vpmulld %ymm8, %ymm11, %ymm14
        vmovshdup %ymm13, %ymm13
        vpblendd $0xaa, %ymm12, %ymm13, %ymm13
	rorx	$23, %rbx, %rcx
	rorx	$25, %rdi, %rdi
	andn	%rdi, %rdx, %r9
	movq	%r9, %r10
	andn	%rcx, %rdi, %r9
	movq	%r9, %r11
	andn	%r8, %rcx, %r9
	movq	%r9, %rbx
	xorq	%rax, %r10
	xorq	%rdx, %r11
        vpmulld %ymm15, %ymm13, %ymm13
        vpsubd %ymm13, %ymm14, %ymm1
        vpbroadcastd 24(%r13), %ymm8
        vpbroadcastd 28(%r13), %ymm9
	xorq	%rdi, %rbx
	andn	%rax, %r8, %rdi
	andn	%rdx, %rax, %rax
	movq	-96(%rsp), %rdx
	xorq	%r8, %rax
	movq	-104(%rsp), %r8
	xorq	%rcx, %rdi
	movq	%rdi, -80(%rsp)
	movq	-64(%rsp), %rdi
	xorq	%r8, %rdx
	movq	%r11, -120(%rsp)
	movq	%rbx, -112(%rsp)
	xorq	%r10, %rdx
	movq	%r10, 80(%rsp)
	movq	-88(%rsp), %r10
	xorq	%rdi, %rdx
	movq	-72(%rsp), %r11
	movq	-16(%rsp), %r9
	movq	%rbp, 64(%rsp)
	xorq	%r10, %rdx
        vpsubd %ymm3, %ymm2, %ymm11
        vpaddd %ymm3, %ymm2, %ymm2
        vmovshdup %ymm11, %ymm12
        vpmuldq %ymm9, %ymm11, %ymm13
	movq	-48(%rsp), %r10
	movq	-56(%rsp), %rbx
	xorq	%r11, %r9
	movq	16(%rsp), %r8
	movq	-112(%rsp), %rdi
	xorq	%r10, %r9
	movq	-120(%rsp), %r11
	movq	(%rsp), %rcx
	xorq	%rbx, %r9
	movq	-40(%rsp), %rbx
        vpmuldq %ymm9, %ymm12, %ymm12
        vpmulld %ymm8, %ymm11, %ymm14
        vmovshdup %ymm13, %ymm13
        vpblendd $0xaa, %ymm12, %ymm13, %ymm13
	movq	40(%rsp), %r10
	xorq	%r11, %r9
	movq	-8(%rsp), %r11
	xorq	%rbx, %r8
	movq	56(%rsp), %rbx
	xorq	%rbp, %r8
	movq	72(%rsp), %rbp
	xorq	%rdi, %r8
	movq	24(%rsp), %rdi
	xorq	%r11, %r8
        vpmulld %ymm15, %ymm13, %ymm13
        vpsubd %ymm13, %ymm14, %ymm3
        vpbroadcastd 32(%r13), %ymm8
        vpbroadcastd 36(%r13), %ymm9
	movq	48(%rsp), %r11
	xorq	%rcx, %rdi
	movq	-80(%rsp), %rcx
	xorq	%rsi, %rdi
	xorq	%rbp, %rbx
	xorq	%rcx, %rdi
	movq	%rbx, %rcx
	movq	-32(%rsp), %rbx
	xorq	%r11, %rcx
	xorq	%r10, %rdi
        vpsubd %ymm5, %ymm4, %ymm11
        vpaddd %ymm5, %ymm4, %ymm4
        vmovshdup %ymm11, %ymm12
        vpmuldq %ymm9, %ymm11, %ymm13
	rorx	$63, %r8, %r11
	movq	%r11, %rbp
	xorq	%rax, %rcx
	xorq	%rdx, %rbp
	rorx	$63, %r9, %r10
	rorx	$63, %rdi, %r11
	xorq	%rbx, %rcx
	xorq	%r9, %r11
	rorx	$63, %rdx, %rdx
	movq	-8(%rsp), %r9
        vpmuldq %ymm9, %ymm12, %ymm12
        vpmulld %ymm8, %ymm11, %ymm14
        vmovshdup %ymm13, %ymm13
        vpblendd $0xaa, %ymm12, %ymm13, %ymm13
	xorq	%rcx, %r10
	xorq	%rdi, %rdx
	rorx	$63, %rcx, %rcx
	movq	-64(%rsp), %rdi
	xorq	%r8, %rcx
	movq	-72(%rsp), %r8
	xorq	%r11, %r9
	xorq	%rdx, %rax
	xorq	%r10, %rdi
	rorx	$21, %r9, %r9
        vpmulld %ymm15, %ymm13, %ymm13
        vpsubd %ymm13, %ymm14, %ymm5
        vpbroadcastd 40(%r13), %ymm8
        vpbroadcastd 44(%r13), %ymm9
	xorq	%rcx, %rsi
	rorx	$50, %rax, %rax
	xorq	%rbp, %r8
	movq	%rdi, -24(%rsp)
	rorx	$43, %rsi, %rsi
	rorx	$20, %r8, %r8
	andn	%r9, %r8, %rbx
	xorq	%rdi, %rbx
	movl	$2147516425, %edi
	xorq	%rbx, %rdi
        vpsubd %ymm7, %ymm6, %ymm11
        vpaddd %ymm7, %ymm6, %ymm6
        vmovshdup %ymm11, %ymm12
        vpmuldq %ymm9, %ymm11, %ymm13
	andn	%rsi, %r9, %rbx
	xorq	%r8, %rbx
	movq	%rbx, -72(%rsp)
	andn	%rax, %rsi, %rbx
	xorq	%r9, %rbx
	movq	%rbx, -64(%rsp)
	movq	-24(%rsp), %rbx
	movq	%rdi, 88(%rsp)
	andn	%rbx, %rax, %r9
	movq	%r9, %rdi
        vpmuldq %ymm9, %ymm12, %ymm12
        vpmulld %ymm8, %ymm11, %ymm14
        vmovshdup %ymm13, %ymm13
        vpblendd $0xaa, %ymm12, %ymm13, %ymm13
	xorq	%rsi, %rdi
	movq	-96(%rsp), %rsi
	movq	%rdi, -24(%rsp)
	andn	%r8, %rbx, %rdi
	movq	%rdi, %r8
	movq	56(%rsp), %rdi
	xorq	%rax, %r8
	xorq	%r10, %rsi
	movq	40(%rsp), %rax
	movq	%r8, -8(%rsp)
        vpmulld %ymm15, %ymm13, %ymm13
        vpsubd %ymm13, %ymm14, %ymm7
        vpbroadcastd 0(%r13), %ymm8
        vpbroadcastd 4(%r13), %ymm9
	movq	-56(%rsp), %r9
	rorx	$61, %rsi, %r8
	xorq	%rdx, %rdi
	movq	-112(%rsp), %rsi
	xorq	%rcx, %rax
	rorx	$44, %rdi, %rdi
	xorq	%rbp, %r9
	rorx	$36, %rax, %rax
	xorq	%r11, %rsi
	andn	%r8, %rdi, %rbx
        vpsubd %ymm2, %ymm0, %ymm11
        vpaddd %ymm2, %ymm0, %ymm0
        vmovshdup %ymm11, %ymm12
        vpmuldq %ymm9, %ymm11, %ymm13
	xorq	%rax, %rbx
	rorx	$19, %r9, %r9
	movq	%rbx, -112(%rsp)
	andn	%r9, %r8, %rbx
	xorq	%rdi, %rbx
	rorx	$3, %rsi, %rsi
	movq	%rbx, -96(%rsp)
	andn	%rsi, %r9, %rbx
	xorq	%r8, %rbx
	andn	%rax, %rsi, %r8
        vpmuldq %ymm9, %ymm12, %ymm12
        vpmulld %ymm8, %ymm11, %ymm14
        vmovshdup %ymm13, %ymm13
        vpblendd $0xaa, %ymm12, %ymm13, %ymm13
	andn	%rdi, %rax, %rax
	xorq	%r9, %r8
	movq	%rax, %rdi
	movq	-32(%rsp), %r9
	movq	-16(%rsp), %rax
	xorq	%rsi, %rdi
	movq	%r8, 8(%rsp)
	movq	-40(%rsp), %rsi
	movq	(%rsp), %r8
	xorq	%rdx, %r9
        vpmulld %ymm15, %ymm13, %ymm13
        vpsubd %ymm13, %ymm14, %ymm2
        vpsubd %ymm3, %ymm1, %ymm11
        vpaddd %ymm3, %ymm1, %ymm1
	movq	%rdi, 32(%rsp)
	xorq	%rbp, %rax
	rorx	$56, %r9, %rdi
	movq	80(%rsp), %r9
	movq	%rbx, -56(%rsp)
	xorq	%r11, %rsi
	xorq	%rcx, %r8
	rorx	$63, %rax, %rax
	rorx	$58, %rsi, %rsi
	rorx	$39, %r8, %r8
        vmovshdup %ymm11, %ymm12
        vpmuldq %ymm9, %ymm11, %ymm13
        vpmuldq %ymm9, %ymm12, %ymm12
        vpmulld %ymm8, %ymm11, %ymm14
	andn	%r8, %rsi, %rbx
	xorq	%rax, %rbx
	movq	%rbx, -40(%rsp)
	xorq	%r10, %r9
	andn	%rdi, %r8, %rbx
	xorq	%rsi, %rbx
	rorx	$46, %r9, %r9
	movq	%rbx, -32(%rsp)
	andn	%r9, %rdi, %rbx
	xorq	%r8, %rbx
        vmovshdup %ymm13, %ymm13
        vpblendd $0xaa, %ymm12, %ymm13, %ymm13
        vpmulld %ymm15, %ymm13, %ymm13
        vpsubd %ymm13, %ymm14, %ymm3
	andn	%rax, %r9, %r8
	andn	%rsi, %rax, %rax
	movq	-88(%rsp), %rsi
	xorq	%r9, %rax
	xorq	%rdi, %r8
	movq	-48(%rsp), %r9
	movq	%rax, 40(%rsp)
	xorq	%r10, %rsi
	movq	48(%rsp), %rax
	movq	%r8, (%rsp)
        vpbroadcastd 8(%r13), %ymm8
        vpbroadcastd 12(%r13), %ymm9
        vpsubd %ymm6, %ymm4, %ymm11
        vpaddd %ymm6, %ymm4, %ymm4
	rorx	$28, %rsi, %rdi
	movq	64(%rsp), %r8
	movq	-80(%rsp), %rsi
	xorq	%rbp, %r9
	xorq	%rdx, %rax
	rorx	$54, %r9, %r9
	movq	%rbx, -16(%rsp)
	andn	%r9, %rdi, %rbx
	xorq	%r11, %r8
	xorq	%rcx, %rsi
        vmovshdup %ymm11, %ymm12
        vpmuldq %ymm9, %ymm11, %ymm13
        vpmuldq %ymm9, %ymm12, %ymm12
        vpmulld %ymm8, %ymm11, %ymm14
	rorx	$37, %rax, %rax
	xorq	%rax, %rbx
	movq	%rbx, -88(%rsp)
	rorx	$49, %r8, %r8
	andn	%r8, %r9, %rbx
	xorq	%rdi, %rbx
	rorx	$8, %rsi, %rsi
	movq	%rbx, -80(%rsp)
	andn	%rsi, %r8, %rbx
	xorq	%r9, %rbx
        vmovshdup %ymm13, %ymm13
        vpblendd $0xaa, %ymm12, %ymm13, %ymm13
        vpmulld %ymm15, %ymm13, %ymm13
        vpsubd %ymm13, %ymm14, %ymm6
	andn	%rax, %rsi, %r9
	andn	%rdi, %rax, %rax
	xorq	%rsi, %rax
	movq	24(%rsp), %rsi
	movq	%rax, -48(%rsp)
	movq	16(%rsp), %rax
	xorq	%r9, %r8
	xorq	%rsi, %rcx
	movq	72(%rsp), %rsi
	xorq	%r11, %rax
        vpsubd %ymm7, %ymm5, %ymm11
        vpaddd %ymm7, %ymm5, %ymm5
        vmovshdup %ymm11, %ymm12
        vpmuldq %ymm9, %ymm11, %ymm13
	movq	-120(%rsp), %r11
	rorx	$9, %rcx, %rcx
	xorq	%rdx, %rsi
	movq	-104(%rsp), %rdx
	rorx	$2, %rax, %rax
	xorq	%rbp, %r11
	rorx	$25, %rsi, %rsi
	andn	%rsi, %rcx, %r9
	xorq	%r10, %rdx
	rorx	$62, %r11, %rdi
        vpmuldq %ymm9, %ymm12, %ymm12
        vpmulld %ymm8, %ymm11, %ymm14
        vmovshdup %ymm13, %ymm13
        vpblendd $0xaa, %ymm12, %ymm13, %ymm13
	movq	%r9, %r11
	rorx	$23, %rdx, %rdx
	andn	%rdx, %rsi, %r9
	xorq	%rcx, %r9
	xorq	%rax, %r11
	movq	%r9, -104(%rsp)
	andn	%rdi, %rdx, %r9
	movq	%r9, %r10
	xorq	%rsi, %r10
	andn	%rax, %rdi, %rsi
        vpmulld %ymm15, %ymm13, %ymm13
        vpsubd %ymm13, %ymm14, %ymm7
        vmovdqa %ymm0, 0(%r14,%r12)
        vmovdqa %ymm1, 32(%r14,%r12)
	xorq	%rdx, %rsi
	andn	%rcx, %rax, %rax
	movq	%r10, 16(%rsp)
	xorq	%rdi, %rax
	movq	%rsi, 24(%rsp)
	movq	-88(%rsp), %r10
	movq	-40(%rsp), %rdx
	movq	-72(%rsp), %r9
	movq	%r11, 80(%rsp)
	movq	-104(%rsp), %rdi
        vmovdqa %ymm2, 64(%r14,%r12)
        vmovdqa %ymm3, 96(%r14,%r12)
        vmovdqa %ymm4, 128(%r14,%r12)
        vmovdqa %ymm5, 160(%r14,%r12)
	movq	88(%rsp), %rbp
	movq	%rbx, 72(%rsp)
	xorq	%r10, %rdx
	movq	-96(%rsp), %r10
	movq	-112(%rsp), %rsi
	xorq	%r11, %rdx
	movq	-32(%rsp), %r11
	movq	16(%rsp), %rcx
	xorq	%r10, %r9
	xorq	%rbp, %rdx
        vmovdqa %ymm6, 192(%r14,%r12)
        vmovdqa %ymm7, 224(%r14,%r12)
        addq $512, %r13
        addq $256, %r12
	movq	(%rsp), %r10
	xorq	%r11, %r9
	movq	-80(%rsp), %r11
	xorq	%rsi, %rdx
	movq	8(%rsp), %rsi
	xorq	%r11, %r9
	movq	-56(%rsp), %r11
	xorq	%rdi, %r9
	movq	-64(%rsp), %rdi
	xorq	%r11, %rdi
        vmovdqa 0(%r14,%r12), %ymm8
        vmovdqa 32(%r14,%r12), %ymm9
        vmovdqa 64(%r14,%r12), %ymm10
        vmovdqa 96(%r14,%r12), %ymm11
	xorq	%r10, %rsi
	movq	-8(%rsp), %r11
	movq	-24(%rsp), %r10
	xorq	%rbx, %rdi
	movq	-16(%rsp), %rbx
	xorq	%r8, %rsi
	xorq	%rcx, %rdi
	movq	24(%rsp), %rcx
	xorq	%rbx, %rdi
	movq	32(%rsp), %rbx
        vmovdqa 128(%r14,%r12), %ymm12
        vmovdqa 160(%r14,%r12), %ymm13
        vmovdqa 192(%r14,%r12), %ymm14
        vmovdqa 224(%r14,%r12), %ymm15
	xorq	%rcx, %rsi
	movq	40(%rsp), %rcx
	xorq	%r10, %rsi
	movq	-48(%rsp), %r10
	xorq	%rcx, %rbx
	movq	%rbx, %rcx
	xorq	%r11, %rcx
	rorx	$63, %rdi, %r11
	movq	%r11, %rbx
	rorx	$63, %rsi, %r11
        vpunpckldq %ymm9, %ymm8, %ymm0
        vpunpckhdq %ymm9, %ymm8, %ymm1
        vpunpckldq %ymm11, %ymm10, %ymm2
        vpunpckhdq %ymm11, %ymm10, %ymm3
	xorq	%rax, %rcx
	xorq	%r9, %r11
	xorq	%rdx, %rbx
	rorx	$63, %rdx, %rdx
	xorq	%r10, %rcx
	xorq	%rsi, %rdx
	rorx	$63, %r9, %r10
	movq	%rbp, %rsi
	movq	-96(%rsp), %r9
	movq	-16(%rsp), %rbp
        vpunpckldq %ymm13, %ymm12, %ymm4
        vpunpckhdq %ymm13, %ymm12, %ymm5
        vpunpckldq %ymm15, %ymm14, %ymm6
        vpunpckhdq %ymm15, %ymm14, %ymm7
	xorq	%rcx, %r10
	xorq	%rdx, %rax
	xorq	%r10, %rsi
	movq	%rbx, -120(%rsp)
	rorx	$63, %rcx, %rcx
	xorq	%rdi, %rcx
	xorq	%rbx, %r9
	xorq	%r11, %rbp
	xorq	%rcx, %r8
	rorx	$50, %rax, %rax
        vpunpcklqdq %ymm2, %ymm0, %ymm8
        vpunpckhqdq %ymm2, %ymm0, %ymm10
        vpunpcklqdq %ymm3, %ymm1, %ymm9
        vpunpckhqdq %ymm3, %ymm1, %ymm11
	rorx	$20, %r9, %rdi
	rorx	$21, %rbp, %r9
	andn	%r9, %rdi, %rbx
	xorq	%rsi, %rbx
	movl	$2147483658, %ebp
	rorx	$43, %r8, %r8
	xorq	%rbp, %rbx
	movq	%rbx, -96(%rsp)
	andn	%r8, %r9, %rbx
	xorq	%rdi, %rbx
        vpunpcklqdq %ymm6, %ymm4, %ymm12
        vpunpckhqdq %ymm6, %ymm4, %ymm14
        vpunpcklqdq %ymm7, %ymm5, %ymm13
        vpunpckhqdq %ymm7, %ymm5, %ymm15
	movq	%rbx, -16(%rsp)
	andn	%rax, %r8, %rbx
	movq	%rbx, %rbp
	xorq	%r9, %rbp
	andn	%rsi, %rax, %r9
	andn	%rdi, %rsi, %rsi
	movq	%rbp, 48(%rsp)
	movq	%r9, %rbp
	xorq	%r8, %rbp
	movq	%rsi, %r8
        vperm2i128 $0x20, %ymm12, %ymm8, %ymm0
        vperm2i128 $0x31, %ymm12, %ymm8, %ymm4
        vperm2i128 $0x20, %ymm14, %ymm10, %ymm1
        vperm2i128 $0x31, %ymm14, %ymm10, %ymm5
	movq	-24(%rsp), %rsi
	xorq	%rax, %r8
	movq	%rbp, 56(%rsp)
	movq	%r8, 64(%rsp)
	movq	32(%rsp), %rdi
	xorq	%rcx, %rsi
	movq	-40(%rsp), %r8
	movq	16(%rsp), %rbx
	rorx	$36, %rsi, %rax
	movq	-120(%rsp), %rbp
	movq	-80(%rsp), %r9
	xorq	%rdx, %rdi
	xorq	%r11, %rbx
	xorq	%r10, %r8
	rorx	$44, %rdi, %rdi
	rorx	$3, %rbx, %rsi
	rorx	$61, %r8, %r8
	xorq	%rbp, %r9
	andn	%r8, %rdi, %rbx
	xorq	%rax, %rbx
        vperm2i128 $0x20, %ymm13, %ymm9, %ymm2
        vperm2i128 $0x31, %ymm13, %ymm9, %ymm6
        vperm2i128 $0x20, %ymm15, %ymm11, %ymm3
        vperm2i128 $0x31, %ymm15, %ymm11, %ymm7
	rorx	$19, %r9, %r9
	movq	%rbx, -80(%rsp)
	andn	%r9, %r8, %rbx
	xorq	%rdi, %rbx
	movq	%rbx, -40(%rsp)
	andn	%rsi, %r9, %rbx
	xorq	%r8, %rbx
	andn	%rax, %rsi, %r8
	xorq	%r9, %r8
	andn	%rdi, %rax, %rax
        movl $8380417, %r15d
        vmovd %r15d, %xmm15
        vpbroadcastd %xmm15, %ymm15
        vmovdqa 288(%r13), %ymm9
	movq	-56(%rsp), %r9
	movq	-48(%rsp), %rdi
	movq	%r8, 16(%rsp)
	movq	%rax, %r8
	movq	-72(%rsp), %rax
	xorq	%rsi, %r8
	xorq	%r11, %r9
	movq	%rbx, -24(%rsp)
	xorq	%rdx, %rdi
	movq	%r8, 32(%rsp)
        vmovshdup %ymm9, %ymm10
        vpsubd %ymm1, %ymm0, %ymm11
        vpaddd %ymm1, %ymm0, %ymm0
        vmovshdup %ymm11, %ymm12
	movq	(%rsp), %r8
	xorq	%rbp, %rax
	rorx	$58, %r9, %rsi
	rorx	$63, %rax, %rax
	movq	80(%rsp), %r9
	rorx	$56, %rdi, %rdi
	xorq	%rcx, %r8
	rorx	$39, %r8, %r8
	andn	%r8, %rsi, %rbx
	xorq	%rax, %rbx
        vpmuldq %ymm9, %ymm11, %ymm13
        vpmuldq %ymm10, %ymm12, %ymm12
        vpmulld 256(%r13), %ymm11, %ymm14
        vmovshdup %ymm13, %ymm13
	xorq	%r10, %r9
	movq	%rbx, -72(%rsp)
	andn	%rdi, %r8, %rbx
	movq	%rbx, %rbp
	rorx	$46, %r9, %r9
	xorq	%rsi, %rbp
	andn	%r9, %rdi, %rbx
	movq	%rbp, -56(%rsp)
	movq	%rbx, %rbp
	movq	-120(%rsp), %rbx
        vpblendd $0xaa, %ymm12, %ymm13, %ymm13
        vpmulld %ymm15, %ymm13, %ymm13
        vpsubd %ymm13, %ymm14, %ymm1
        vmovdqa 352(%r13), %ymm9
	xorq	%r8, %rbp
	andn	%rax, %r9, %r8
	andn	%rsi, %rax, %rax
	xorq	%r9, %rax
	movq	-112(%rsp), %rsi
	movq	%rax, (%rsp)
	xorq	%rdi, %r8
	movq	-8(%rsp), %rax
	movq	-32(%rsp), %r9
	movq	%r8, -48(%rsp)
        vmovshdup %ymm9, %ymm10
        vpsubd %ymm3, %ymm2, %ymm11
        vpaddd %ymm3, %ymm2, %ymm2
        vmovshdup %ymm11, %ymm12
	movq	72(%rsp), %r8
	xorq	%rdx, %rax
	xorq	%r10, %rsi
	xorq	%rbx, %r9
	rorx	$28, %rsi, %rdi
	movq	24(%rsp), %rsi
	rorx	$54, %r9, %r9
	xorq	%r11, %r8
	andn	%r9, %rdi, %rbx
	rorx	$37, %rax, %rax
        vpmuldq %ymm9, %ymm11, %ymm13
        vpmuldq %ymm10, %ymm12, %ymm12
        vpmulld 320(%r13), %ymm11, %ymm14
        vmovshdup %ymm13, %ymm13
	xorq	%rax, %rbx
	rorx	$49, %r8, %r8
	movq	%rbx, -112(%rsp)
	xorq	%rcx, %rsi
	andn	%r8, %r9, %rbx
	xorq	%rdi, %rbx
	rorx	$8, %rsi, %rsi
	movq	%rbx, -32(%rsp)
	andn	%rsi, %r8, %rbx
	xorq	%r9, %rbx
        vpblendd $0xaa, %ymm12, %ymm13, %ymm13
        vpmulld %ymm15, %ymm13, %ymm13
        vpsubd %ymm13, %ymm14, %ymm3
        vmovdqa 416(%r13), %ymm9
	andn	%rax, %rsi, %r9
	andn	%rdi, %rax, %rax
	xorq	%rsi, %rax
	movq	8(%rsp), %rsi
	movq	%rbx, -8(%rsp)
	xorq	%r9, %r8
	xorq	%rsi, %rcx
	movq	40(%rsp), %rsi
	movq	%rax, 24(%rsp)
	movq	-64(%rsp), %rax
        vmovshdup %ymm9, %ymm10
        vpsubd %ymm5, %ymm4, %ymm11
        vpaddd %ymm5, %ymm4, %ymm4
        vmovshdup %ymm11, %ymm12
	rorx	$9, %rcx, %rcx
	xorq	%rdx, %rsi
	movq	-88(%rsp), %rdx
	movq	-120(%rsp), %rbx
	movq	-104(%rsp), %rdi
	rorx	$25, %rsi, %rsi
	xorq	%r11, %rax
	andn	%rsi, %rcx, %r9
	xorq	%r10, %rdx
	movq	%r9, %r10
        vpmuldq %ymm9, %ymm11, %ymm13
        vpmuldq %ymm10, %ymm12, %ymm12
        vpmulld 384(%r13), %ymm11, %ymm14
        vmovshdup %ymm13, %ymm13
	rorx	$2, %rax, %rax
	movq	-56(%rsp), %r11
	rorx	$23, %rdx, %rdx
	xorq	%rbx, %rdi
	andn	%rdx, %rsi, %r9
	xorq	%rcx, %r9
	movq	%r9, %rbx
	rorx	$62, %rdi, %rdi
	andn	%rdi, %rdx, %r9
	xorq	%rsi, %r9
        vpblendd $0xaa, %ymm12, %ymm13, %ymm13
        vpmulld %ymm15, %ymm13, %ymm13
        vpsubd %ymm13, %ymm14, %ymm5
        vmovdqa 480(%r13), %ymm9
	andn	%rax, %rdi, %rsi
	xorq	%rdx, %rsi
	movq	-72(%rsp), %rdx
	xorq	%rax, %r10
	movq	%rsi, -88(%rsp)
	movq	-112(%rsp), %rsi
	andn	%rcx, %rax, %rax
	xorq	%rdi, %rax
	movq	%r9, -104(%rsp)
	movq	-80(%rsp), %rdi
        vmovshdup %ymm9, %ymm10
        vpsubd %ymm7, %ymm6, %ymm11
        vpaddd %ymm7, %ymm6, %ymm6
        vmovshdup %ymm11, %ymm12
	xorq	%rsi, %rdx
	movq	-96(%rsp), %rsi
	movq	%r10, 72(%rsp)
	movq	-16(%rsp), %r9
	xorq	%r10, %rdx
	movq	-40(%rsp), %r10
	movq	%rbx, 80(%rsp)
	xorq	%rsi, %rdx
	movq	-104(%rsp), %rcx
	xorq	%rdi, %rdx
        vpmuldq %ymm9, %ymm11, %ymm13
        vpmuldq %ymm10, %ymm12, %ymm12
        vpmulld 448(%r13), %ymm11, %ymm14
        vmovshdup %ymm13, %ymm13
	xorq	%r10, %r9
	movq	-32(%rsp), %r10
	movq	48(%rsp), %rdi
	xorq	%r11, %r9
	movq	-24(%rsp), %r11
	xorq	%r10, %r9
	movq	-48(%rsp), %r10
	xorq	%rbx, %r9
	movq	-8(%rsp), %rbx
	xorq	%r11, %rdi
        vpblendd $0xaa, %ymm12, %ymm13, %ymm13
        vpmulld %ymm15, %ymm13, %ymm13
        vpsubd %ymm13, %ymm14, %ymm7
        vmovdqa 160(%r13), %ymm9
	movq	-88(%rsp), %r11
	xorq	%rbx, %rdi
	movq	16(%rsp), %rbx
	xorq	%rcx, %rdi
	movq	(%rsp), %rcx
	xorq	%r10, %rbx
	movq	56(%rsp), %r10
	xorq	%rbp, %rdi
	movq	%rbx, %rsi
	movq	32(%rsp), %rbx
        vmovshdup %ymm9, %ymm10
        vpsubd %ymm2, %ymm0, %ymm11
        vpaddd %ymm2, %ymm0, %ymm0
        vmovshdup %ymm11, %ymm12
	xorq	%r8, %rsi
	xorq	%r11, %rsi
	xorq	%rcx, %rbx
	movq	64(%rsp), %r11
	movq	%rbx, %rcx
	xorq	%r10, %rsi
	rorx	$63, %r9, %r10
	xorq	%r11, %rcx
	movq	24(%rsp), %r11
	xorq	%rax, %rcx
        vpmuldq %ymm9, %ymm11, %ymm13
        vpmuldq %ymm10, %ymm12, %ymm12
        vpmulld 128(%r13), %ymm11, %ymm14
        vmovshdup %ymm13, %ymm13
	xorq	%r11, %rcx
	rorx	$63, %rdi, %r11
	movq	%r11, %rbx
	rorx	$63, %rsi, %r11
	xorq	%rdx, %rbx
	xorq	%r9, %r11
	rorx	$63, %rdx, %rdx
	xorq	%rsi, %rdx
	movq	-40(%rsp), %r9
	movq	-96(%rsp), %rsi
        vpblendd $0xaa, %ymm12, %ymm13, %ymm13
        vpmulld %ymm15, %ymm13, %ymm13
        vpsubd %ymm13, %ymm14, %ymm2
        vpsubd %ymm3, %ymm1, %ymm11
	xorq	%rcx, %r10
	xorq	%r11, %rbp
	movq	%rbx, -120(%rsp)
	rorx	$63, %rcx, %rcx
	xorq	%rdi, %rcx
	xorq	%rdx, %rax
	xorq	%r10, %rsi
	xorq	%rbx, %r9
	xorq	%rcx, %r8
	rorx	$50, %rax, %rax
        vpaddd %ymm3, %ymm1, %ymm1
        vmovshdup %ymm11, %ymm12
        vpmuldq %ymm9, %ymm11, %ymm13
        vpmuldq %ymm10, %ymm12, %ymm12
	rorx	$20, %r9, %rdi
	rorx	$21, %rbp, %r9
	andn	%r9, %rdi, %rbx
	xorq	%rsi, %rbx
	movl	$2147516555, %ebp
	rorx	$43, %r8, %r8
	xorq	%rbp, %rbx
	movq	%rbx, -96(%rsp)
	andn	%r8, %r9, %rbx
	xorq	%rdi, %rbx
        vpmulld 128(%r13), %ymm11, %ymm14
        vmovshdup %ymm13, %ymm13
        vpblendd $0xaa, %ymm12, %ymm13, %ymm13
        vpmulld %ymm15, %ymm13, %ymm13
	movq	%rbx, -64(%rsp)
	andn	%rax, %r8, %rbx
	movq	%rbx, %rbp
	xorq	%r9, %rbp
	andn	%rsi, %rax, %r9
	andn	%rdi, %rsi, %rsi
	movq	%rbp, -40(%rsp)
	movq	%r9, %rbp
	movq	-32(%rsp), %r9
	xorq	%r8, %rbp
        vpsubd %ymm13, %ymm14, %ymm3
        vmovdqa 224(%r13), %ymm9
        vmovshdup %ymm9, %ymm10
        vpsubd %ymm6, %ymm4, %ymm11
	movq	%rsi, %r8
	movq	32(%rsp), %rsi
	xorq	%rax, %r8
	movq	56(%rsp), %rax
	movq	%rbp, 8(%rsp)
	movq	%r8, 40(%rsp)
	movq	-72(%rsp), %r8
	xorq	%rdx, %rsi
	movq	-120(%rsp), %rbp
	rorx	$44, %rsi, %rdi
        vpaddd %ymm6, %ymm4, %ymm4
        vmovshdup %ymm11, %ymm12
        vpmuldq %ymm9, %ymm11, %ymm13
        vpmuldq %ymm10, %ymm12, %ymm12
	xorq	%rcx, %rax
	movq	-104(%rsp), %rsi
	xorq	%r10, %r8
	rorx	$36, %rax, %rax
	rorx	$61, %r8, %r8
	xorq	%rbp, %r9
	andn	%r8, %rdi, %rbx
	xorq	%rax, %rbx
	rorx	$19, %r9, %r9
	movq	%rbx, -104(%rsp)
        vpmulld 192(%r13), %ymm11, %ymm14
        vmovshdup %ymm13, %ymm13
        vpblendd $0xaa, %ymm12, %ymm13, %ymm13
        vpmulld %ymm15, %ymm13, %ymm13
	xorq	%r11, %rsi
	andn	%r9, %r8, %rbx
	xorq	%rdi, %rbx
	rorx	$3, %rsi, %rsi
	movq	%rbx, -72(%rsp)
	andn	%rsi, %r9, %rbx
	xorq	%r8, %rbx
	andn	%rax, %rsi, %r8
	xorq	%r9, %r8
	andn	%rdi, %rax, %rax
        vpsubd %ymm13, %ymm14, %ymm6
        vpsubd %ymm7, %ymm5, %ymm11
        vpaddd %ymm7, %ymm5, %ymm5
        vmovshdup %ymm11, %ymm12
	movq	24(%rsp), %r9
	movq	%rbx, -32(%rsp)
	movq	%r8, 32(%rsp)
	movq	%rax, %r8
	movq	-16(%rsp), %rax
	xorq	%rsi, %r8
	movq	-24(%rsp), %rsi
	xorq	%rdx, %r9
	movq	%r8, 56(%rsp)
	movq	-48(%rsp), %r8
        vpmuldq %ymm9, %ymm11, %ymm13
        vpmuldq %ymm10, %ymm12, %ymm12
        vpmulld 192(%r13), %ymm11, %ymm14
        vmovshdup %ymm13, %ymm13
	xorq	%rbp, %rax
	rorx	$56, %r9, %rdi
	xorq	%r11, %rsi
	movq	72(%rsp), %r9
	rorx	$63, %rax, %rax
	xorq	%rcx, %r8
	rorx	$58, %rsi, %rsi
	rorx	$39, %r8, %r8
	andn	%r8, %rsi, %rbx
	xorq	%rax, %rbx
        vpblendd $0xaa, %ymm12, %ymm13, %ymm13
        vpmulld %ymm15, %ymm13, %ymm13
        vpsubd %ymm13, %ymm14, %ymm7
        vmovdqa 96(%r13), %ymm9
	xorq	%r10, %r9
	movq	%rbx, -48(%rsp)
	andn	%rdi, %r8, %rbx
	movq	%rbx, %rbp
	rorx	$46, %r9, %r9
	xorq	%rsi, %rbp
	andn	%r9, %rdi, %rbx
	movq	%rbp, -24(%rsp)
	movq	%rbx, %rbp
	movq	-120(%rsp), %rbx
        vmovshdup %ymm9, %ymm10
        vpsubd %ymm4, %ymm0, %ymm11
        vpaddd %ymm4, %ymm0, %ymm0
        vmovshdup %ymm11, %ymm12
	xorq	%r8, %rbp
	andn	%rax, %r9, %r8
	andn	%rsi, %rax, %rax
	xorq	%r9, %rax
	xorq	%rdi, %r8
	movq	-56(%rsp), %r9
	movq	-80(%rsp), %rdi
	movq	%rax, 24(%rsp)
	movq	64(%rsp), %rax
	movq	-88(%rsp), %rsi
        vpmuldq %ymm9, %ymm11, %ymm13
        vpmuldq %ymm10, %ymm12, %ymm12
        vpmulld 64(%r13), %ymm11, %ymm14
        vmovshdup %ymm13, %ymm13
	movq	%r8, -16(%rsp)
	movq	-8(%rsp), %r8
	xorq	%r10, %rdi
	xorq	%rbx, %r9
	xorq	%rdx, %rax
	rorx	$28, %rdi, %rdi
	rorx	$54, %r9, %r9
	andn	%r9, %rdi, %rbx
	xorq	%r11, %r8
	rorx	$37, %rax, %rax
        vpblendd $0xaa, %ymm12, %ymm13, %ymm13
        vpmulld %ymm15, %ymm13, %ymm13
        vpsubd %ymm13, %ymm14, %ymm4
        vpsubd %ymm5, %ymm1, %ymm11
	xorq	%rax, %rbx
	xorq	%rcx, %rsi
	movq	%rbx, -88(%rsp)
	rorx	$49, %r8, %r8
	andn	%r8, %r9, %rbx
	xorq	%rdi, %rbx
	rorx	$8, %rsi, %rsi
	movq	%rbx, -80(%rsp)
	andn	%rsi, %r8, %rbx
	xorq	%r9, %rbx
	andn	%rax, %rsi, %r9
	andn	%rdi, %rax, %rax
	xorq	%rsi, %rax
	movq	%rbx, -56(%rsp)
	movq	%rax, -8(%rsp)
	movq	48(%rsp), %rax
	xorq	%r9, %r8
	movq	16(%rsp), %rsi
	movq	80(%rsp), %rdi
	movq	-120(%rsp), %rbx
        vpaddd %ymm5, %ymm1, %ymm1
        vmovshdup %ymm11, %ymm12
        vpmuldq %ymm9, %ymm11, %ymm13
        vpmuldq %ymm10, %ymm12, %ymm12
	xorq	%r11, %rax
	movq	-24(%rsp), %r11
	xorq	%rsi, %rcx
	movq	(%rsp), %rsi
	rorx	$2, %rax, %rax
	rorx	$9, %rcx, %rcx
	xorq	%rbx, %rdi
	xorq	%rdx, %rsi
	movq	-112(%rsp), %rdx
	rorx	$62, %rdi, %rdi
        vpmulld 64(%r13), %ymm11, %ymm14
        vmovshdup %ymm13, %ymm13
        vpblendd $0xaa, %ymm12, %ymm13, %ymm13
        vpmulld %ymm15, %ymm13, %ymm13
	rorx	$25, %rsi, %rsi
	andn	%rsi, %rcx, %r9
	xorq	%r10, %rdx
	movq	%r9, %r10
	rorx	$23, %rdx, %rdx
	andn	%rdx, %rsi, %r9
	xorq	%rcx, %r9
	xorq	%rax, %r10
	movq	%r9, %rbx
	andn	%rdi, %rdx, %r9
        vpsubd %ymm13, %ymm14, %ymm5
        vpsubd %ymm6, %ymm2, %ymm11
        vpaddd %ymm6, %ymm2, %ymm2
        vmovshdup %ymm11, %ymm12
	xorq	%rsi, %r9
	andn	%rax, %rdi, %rsi
	xorq	%rdx, %rsi
	movq	-48(%rsp), %rdx
	andn	%rcx, %rax, %rax
	movq	%r9, -112(%rsp)
	movq	%rsi, (%rsp)
	movq	-88(%rsp), %rsi
	xorq	%rdi, %rax
	movq	-64(%rsp), %r9
        vpmuldq %ymm9, %ymm11, %ymm13
        vpmuldq %ymm10, %ymm12, %ymm12
        vpmulld 64(%r13), %ymm11, %ymm14
        vmovshdup %ymm13, %ymm13
	movq	-104(%rsp), %rdi
	movq	%r10, 72(%rsp)
	xorq	%rsi, %rdx
	movq	-96(%rsp), %rsi
	movq	%rbx, 80(%rsp)
	xorq	%r10, %rdx
	movq	-72(%rsp), %r10
	movq	-112(%rsp), %rcx
	xorq	%rsi, %rdx
	xorq	%r10, %r9
        vpblendd $0xaa, %ymm12, %ymm13, %ymm13
        vpmulld %ymm15, %ymm13, %ymm13
        vpsubd %ymm13, %ymm14, %ymm6
        vpsubd %ymm7, %ymm3, %ymm11
	movq	-80(%rsp), %r10
	xorq	%rdi, %rdx
	movq	-40(%rsp), %rdi
	xorq	%r11, %r9
	movq	-32(%rsp), %r11
	xorq	%r10, %r9
	movq	-16(%rsp), %r10
	xorq	%rbx, %r9
	movq	-56(%rsp), %rbx
	xorq	%r11, %rdi
        vpaddd %ymm7, %ymm3, %ymm3
        vmovshdup %ymm11, %ymm12
        vpmuldq %ymm9, %ymm11, %ymm13
        vpmuldq %ymm10, %ymm12, %ymm12
	movq	(%rsp), %r11
	xorq	%rbx, %rdi
	movq	32(%rsp), %rbx
	xorq	%rcx, %rdi
	movq	24(%rsp), %rcx
	xorq	%r10, %rbx
	movq	8(%rsp), %r10
	xorq	%rbp, %rdi
	movq	%rbx, %rsi
	movq	56(%rsp), %rbx
        vpmulld 64(%r13), %ymm11, %ymm14
        vmovshdup %ymm13, %ymm13
        vpblendd $0xaa, %ymm12, %ymm13, %ymm13
        vpmulld %ymm15, %ymm13, %ymm13
	xorq	%r8, %rsi
	xorq	%r11, %rsi
	xorq	%rcx, %rbx
	movq	40(%rsp), %r11
	movq	%rbx, %rcx
	xorq	%r10, %rsi
	rorx	$63, %r9, %r10
	xorq	%r11, %rcx
	movq	-8(%rsp), %r11
	xorq	%rax, %rcx
        vpsubd %ymm13, %ymm14, %ymm7
        vpunpckldq %ymm1, %ymm0, %ymm8
        vpunpckhdq %ymm1, %ymm0, %ymm0
        vpunpckldq %ymm3, %ymm2, %ymm9
	xorq	%r11, %rcx
	rorx	$63, %rdi, %r11
	movq	%r11, %rbx
	rorx	$63, %rsi, %r11
	xorq	%rdx, %rbx
	xorq	%r9, %r11
	rorx	$63, %rdx, %rdx
	xorq	%rsi, %rdx
	movq	-72(%rsp), %r9
	movq	-96(%rsp), %rsi
        vpunpckhdq %ymm3, %ymm2, %ymm2
        vpunpckldq %ymm5, %ymm4, %ymm10
        vpunpckhdq %ymm5, %ymm4, %ymm4
        vpunpckldq %ymm7, %ymm6, %ymm11
	xorq	%rcx, %r10
	xorq	%r11, %rbp
	rorx	$63, %rcx, %rcx
	xorq	%rdi, %rcx
	movq	%rbx, -120(%rsp)
	xorq	%rdx, %rax
	xorq	%r10, %rsi
	xorq	%rbx, %r9
	xorq	%rcx, %r8
	rorx	$50, %rax, %rax
        vpunpckhdq %ymm7, %ymm6, %ymm6
        vpunpcklqdq %ymm9, %ymm8, %ymm12
        vpunpckhqdq %ymm9, %ymm8, %ymm8
        vpunpcklqdq %ymm2, %ymm0, %ymm9
	rorx	$20, %r9, %rdi
	rorx	$21, %rbp, %r9
	andn	%r9, %rdi, %rbx
	xorq	%rsi, %rbx
	movabsq	$-9223372036854775669, %rbp
	rorx	$43, %r8, %r8
	xorq	%rbp, %rbx
	movq	%rbx, -96(%rsp)
	andn	%r8, %r9, %rbx
	xorq	%rdi, %rbx
        vpunpckhqdq %ymm2, %ymm0, %ymm13
        vpunpcklqdq %ymm11, %ymm10, %ymm14
        vpunpckhqdq %ymm11, %ymm10, %ymm10
        vpunpcklqdq %ymm6, %ymm4, %ymm11
	movq	%rbx, -72(%rsp)
	andn	%rax, %r8, %rbx
	movq	%rbx, %rbp
	xorq	%r9, %rbp
	andn	%rsi, %rax, %r9
	andn	%rdi, %rsi, %rsi
	movq	%rbp, 16(%rsp)
	movq	%r9, %rbp
	movq	-80(%rsp), %r9
	xorq	%r8, %rbp
        vpunpckhqdq %ymm6, %ymm4, %ymm15
        vperm2i128 $0x20, %ymm14, %ymm12, %ymm0
        vperm2i128 $0x31, %ymm14, %ymm12, %ymm4
        vperm2i128 $0x20, %ymm10, %ymm8, %ymm1
	movq	%rsi, %r8
	movq	56(%rsp), %rsi
	xorq	%rax, %r8
	movq	8(%rsp), %rax
	movq	%rbp, 48(%rsp)
	movq	%r8, 64(%rsp)
	movq	-48(%rsp), %r8
	xorq	%rdx, %rsi
	movq	-120(%rsp), %rbp
	rorx	$44, %rsi, %rdi
        vperm2i128 $0x31, %ymm10, %ymm8, %ymm5
        vperm2i128 $0x20, %ymm11, %ymm9, %ymm2
        vperm2i128 $0x31, %ymm11, %ymm9, %ymm6
        vperm2i128 $0x20, %ymm15, %ymm13, %ymm3
	xorq	%rcx, %rax
	movq	-112(%rsp), %rsi
	xorq	%r10, %r8
	rorx	$36, %rax, %rax
	rorx	$61, %r8, %r8
	xorq	%rbp, %r9
	andn	%r8, %rdi, %rbx
	xorq	%rax, %rbx
	rorx	$19, %r9, %r9
	movq	%rbx, -112(%rsp)
        vperm2i128 $0x31, %ymm15, %ymm13, %ymm7
        movl $8380417, %r15d
        vmovd %r15d, %xmm15
        vpbroadcastd %xmm15, %ymm15
	xorq	%r11, %rsi
	andn	%r9, %r8, %rbx
	xorq	%rdi, %rbx
	rorx	$3, %rsi, %rsi
	movq	%rbx, -80(%rsp)
	andn	%rsi, %r9, %rbx
	xorq	%r8, %rbx
	andn	%rax, %rsi, %r8
	xorq	%r9, %r8
	andn	%rdi, %rax, %rax
        vpbroadcastd 16(%r13), %ymm8
        vpbroadcastd 20(%r13), %ymm9
        vpsubd %ymm1, %ymm0, %ymm11
        vpaddd %ymm1, %ymm0, %ymm0
	movq	-8(%rsp), %r9
	movq	%rbx, -48(%rsp)
	movq	%r8, 8(%rsp)
	movq	%rax, %r8
	movq	-64(%rsp), %rax
	xorq	%rsi, %r8
	xorq	%rdx, %r9
	movq	-32(%rsp), %rsi
	movq	%r8, 56(%rsp)
	movq	-16(%rsp), %r8
        vmovshdup %ymm11, %ymm12
        vpmuldq %ymm9, %ymm11, %ymm13
        vpmuldq %ymm9, %ymm12, %ymm12
        vpmulld %ymm8, %ymm11, %ymm14
	rorx	$56, %r9, %rdi
	xorq	%rbp, %rax
	movq	72(%rsp), %r9
	xorq	%r11, %rsi
	rorx	$63, %rax, %rax
	xorq	%rcx, %r8
	rorx	$58, %rsi, %rsi
	rorx	$39, %r8, %r8
	xorq	%r10, %r9
	andn	%r8, %rsi, %rbx
        vmovshdup %ymm13, %ymm13
        vpblendd $0xaa, %ymm12, %ymm13, %ymm13
        vpmulld %ymm15, %ymm13, %ymm13
        vpsubd %ymm13, %ymm14, %ymm1
	xorq	%rax, %rbx
	movq	%rbx, -64(%rsp)
	andn	%rdi, %r8, %rbx
	movq	%rbx, %rbp
	rorx	$46, %r9, %r9
	xorq	%rsi, %rbp
	andn	%r9, %rdi, %rbx
	movq	%rbp, -32(%rsp)
	movq	%rbx, %rbp
	movq	-120(%rsp), %rbx
        vpbroadcastd 24(%r13), %ymm8
        vpbroadcastd 28(%r13), %ymm9
        vpsubd %ymm3, %ymm2, %ymm11
        vpaddd %ymm3, %ymm2, %ymm2
	xorq	%r8, %rbp
	andn	%rax, %r9, %r8
	andn	%rsi, %rax, %rax
	xorq	%r9, %rax
	xorq	%rdi, %r8
	movq	%rax, -8(%rsp)
	movq	-104(%rsp), %rdi
	movq	40(%rsp), %rax
	movq	-24(%rsp), %r9
	movq	%r8, -16(%rsp)
        vmovshdup %ymm11, %ymm12
        vpmuldq %ymm9, %ymm11, %ymm13
        vpmuldq %ymm9, %ymm12, %ymm12
        vpmulld %ymm8, %ymm11, %ymm14
	movq	-56(%rsp), %r8
	movq	(%rsp), %rsi
	xorq	%r10, %rdi
	xorq	%rdx, %rax
	xorq	%rbx, %r9
	rorx	$28, %rdi, %rdi
	rorx	$54, %r9, %r9
	xorq	%r11, %r8
	andn	%r9, %rdi, %rbx
	rorx	$37, %rax, %rax
        vmovshdup %ymm13, %ymm13
        vpblendd $0xaa, %ymm12, %ymm13, %ymm13
        vpmulld %ymm15, %ymm13, %ymm13
        vpsubd %ymm13, %ymm14, %ymm3
	xorq	%rax, %rbx
	xorq	%rcx, %rsi
	rorx	$49, %r8, %r8
	movq	%rbx, -104(%rsp)
	andn	%r8, %r9, %rbx
	xorq	%rdi, %rbx
	rorx	$8, %rsi, %rsi
	movq	%rbx, -56(%rsp)
	andn	%rsi, %r8, %rbx
	xorq	%r9, %rbx
        vpbroadcastd 32(%r13), %ymm8
        vpbroadcastd 36(%r13), %ymm9
        vpsubd %ymm5, %ymm4, %ymm11
        vpaddd %ymm5, %ymm4, %ymm4
	andn	%rax, %rsi, %r9
	andn	%rdi, %rax, %rax
	xorq	%rsi, %rax
	movq	32(%rsp), %rsi
	movq	%rbx, -24(%rsp)
	movq	%rax, (%rsp)
	movq	-40(%rsp), %rax
	xorq	%r9, %r8
	xorq	%rsi, %rcx
	movq	24(%rsp), %rsi
        vmovshdup %ymm11, %ymm12
        vpmuldq %ymm9, %ymm11, %ymm13
        vpmuldq %ymm9, %ymm12, %ymm12
        vpmulld %ymm8, %ymm11, %ymm14
	movq	80(%rsp), %rdi
	movq	-120(%rsp), %rbx
	rorx	$9, %rcx, %rcx
	xorq	%r11, %rax
	xorq	%rdx, %rsi
	movq	-88(%rsp), %rdx
	rorx	$2, %rax, %rax
	rorx	$25, %rsi, %rsi
	andn	%rsi, %rcx, %r9
	movq	%r9, %r11
        vmovshdup %ymm13, %ymm13
        vpblendd $0xaa, %ymm12, %ymm13, %ymm13
        vpmulld %ymm15, %ymm13, %ymm13
        vpsubd %ymm13, %ymm14, %ymm5
	xorq	%rbx, %rdi
	xorq	%r10, %rdx
	xorq	%rax, %r11
	rorx	$62, %rdi, %rdi
	movq	-32(%rsp), %r10
	rorx	$23, %rdx, %rdx
	andn	%rdx, %rsi, %r9
	xorq	%rcx, %r9
	movq	%r11, 72(%rsp)
	movq	%r9, %rbx
        vpbroadcastd 40(%r13), %ymm8
        vpbroadcastd 44(%r13), %ymm9
        vpsubd %ymm7, %ymm6, %ymm11
        vpaddd %ymm7, %ymm6, %ymm6
	andn	%rdi, %rdx, %r9
	xorq	%rsi, %r9
	andn	%rax, %rdi, %rsi
	xorq	%rdx, %rsi
	movq	-64(%rsp), %rdx
	movq	%r9, -88(%rsp)
	andn	%rcx, %rax, %rax
	movq	%rsi, -40(%rsp)
	movq	-104(%rsp), %rsi
	xorq	%rdi, %rax
        vmovshdup %ymm11, %ymm12
        vpmuldq %ymm9, %ymm11, %ymm13
        vpmuldq %ymm9, %ymm12, %ymm12
        vpmulld %ymm8, %ymm11, %ymm14
	movq	-72(%rsp), %r9
	movq	-112(%rsp), %rdi
	movq	%rbx, 80(%rsp)
	xorq	%rsi, %rdx
	movq	-96(%rsp), %rsi
	movq	-88(%rsp), %rcx
	xorq	%r11, %rdx
	movq	-80(%rsp), %r11
	xorq	%rsi, %rdx
	xorq	%r11, %r9
        vmovshdup %ymm13, %ymm13
        vpblendd $0xaa, %ymm12, %ymm13, %ymm13
        vpmulld %ymm15, %ymm13, %ymm13
        vpsubd %ymm13, %ymm14, %ymm7
	movq	-56(%rsp), %r11
	xorq	%rdi, %rdx
	movq	16(%rsp), %rdi
	xorq	%r10, %r9
	movq	-48(%rsp), %r10
	xorq	%r11, %r9
	movq	-16(%rsp), %r11
	xorq	%rbx, %r9
	movq	-24(%rsp), %rbx
	xorq	%r10, %rdi
        vpbroadcastd 0(%r13), %ymm8
        vpbroadcastd 4(%r13), %ymm9
        vpsubd %ymm2, %ymm0, %ymm11
        vpaddd %ymm2, %ymm0, %ymm0
	movq	-40(%rsp), %r10
	xorq	%rbx, %rdi
	movq	8(%rsp), %rbx
	xorq	%rcx, %rdi
	movq	-8(%rsp), %rcx
	xorq	%r11, %rbx
	movq	48(%rsp), %r11
	xorq	%rbp, %rdi
	movq	%rbx, %rsi
	movq	56(%rsp), %rbx
        vmovshdup %ymm11, %ymm12
        vpmuldq %ymm9, %ymm11, %ymm13
        vpmuldq %ymm9, %ymm12, %ymm12
        vpmulld %ymm8, %ymm11, %ymm14
	xorq	%r8, %rsi
	xorq	%r10, %rsi
	xorq	%rcx, %rbx
	movq	64(%rsp), %r10
	movq	%rbx, %rcx
	xorq	%r11, %rsi
	rorx	$63, %rdi, %r11
	movq	%r11, %rbx
	xorq	%r10, %rcx
	movq	(%rsp), %r10
        vmovshdup %ymm13, %ymm13
        vpblendd $0xaa, %ymm12, %ymm13, %ymm13
        vpmulld %ymm15, %ymm13, %ymm13
        vpsubd %ymm13, %ymm14, %ymm2
	xorq	%rdx, %rbx
	rorx	$63, %rsi, %r11
	xorq	%rax, %rcx
	xorq	%r9, %r11
	rorx	$63, %rdx, %rdx
	xorq	%rsi, %rdx
	xorq	%r10, %rcx
	movq	-96(%rsp), %rsi
	rorx	$63, %r9, %r10
	movq	-80(%rsp), %r9
	xorq	%rcx, %r10
	rorx	$63, %rcx, %rcx
	xorq	%rdi, %rcx
	movq	%rbx, -120(%rsp)
	xorq	%r10, %rsi
	xorq	%rbx, %r9
	xorq	%r11, %rbp
	xorq	%rcx, %r8
	rorx	$20, %r9, %rdi
	rorx	$21, %rbp, %r9
        vpsubd %ymm3, %ymm1, %ymm11
        vpaddd %ymm3, %ymm1, %ymm1
        vmovshdup %ymm11, %ymm12
        vpmuldq %ymm9, %ymm11, %ymm13
	andn	%r9, %rdi, %rbx
	xorq	%rsi, %rbx
	movabsq	$-9223372036854742903, %rbp
	rorx	$43, %r8, %r8
	xorq	%rdx, %rax
	xorq	%rbp, %rbx
	rorx	$50, %rax, %rax
	movq	%rbx, -96(%rsp)
	andn	%r8, %r9, %rbx
	xorq	%rdi, %rbx
        vpmuldq %ymm9, %ymm12, %ymm12
        vpmulld %ymm8, %ymm11, %ymm14
        vmovshdup %ymm13, %ymm13
        vpblendd $0xaa, %ymm12, %ymm13, %ymm13
	movq	%rbx, -80(%rsp)
	andn	%rax, %r8, %rbx
	movq	%rbx, %rbp
	xorq	%r9, %rbp
	andn	%rsi, %rax, %r9
	andn	%rdi, %rsi, %rsi
	movq	%rbp, 24(%rsp)
	movq	%r9, %rbp
	movq	-56(%rsp), %r9
	xorq	%r8, %rbp
        vpmulld %ymm15, %ymm13, %ymm13
        vpsubd %ymm13, %ymm14, %ymm3
        vpbroadcastd 8(%r13), %ymm8
        vpbroadcastd 12(%r13), %ymm9
	movq	%rsi, %r8
	movq	56(%rsp), %rsi
	xorq	%rax, %r8
	movq	48(%rsp), %rax
	movq	%rbp, 32(%rsp)
	movq	%r8, 40(%rsp)
	movq	-64(%rsp), %r8
	xorq	%rdx, %rsi
	movq	-120(%rsp), %rbp
	rorx	$44, %rsi, %rdi
        vpsubd %ymm6, %ymm4, %ymm11
        vpaddd %ymm6, %ymm4, %ymm4
        vmovshdup %ymm11, %ymm12
        vpmuldq %ymm9, %ymm11, %ymm13
	xorq	%rcx, %rax
	movq	-88(%rsp), %rsi
	xorq	%r10, %r8
	rorx	$36, %rax, %rax
	rorx	$61, %r8, %r8
	xorq	%rbp, %r9
	andn	%r8, %rdi, %rbx
	xorq	%rax, %rbx
	rorx	$19, %r9, %r9
	movq	%rbx, -88(%rsp)
        vpmuldq %ymm9, %ymm12, %ymm12
        vpmulld %ymm8, %ymm11, %ymm14
        vmovshdup %ymm13, %ymm13
        vpblendd $0xaa, %ymm12, %ymm13, %ymm13
	xorq	%r11, %rsi
	andn	%r9, %r8, %rbx
	xorq	%rdi, %rbx
	rorx	$3, %rsi, %rsi
	movq	%rbx, -64(%rsp)
	andn	%rsi, %r9, %rbx
	xorq	%r8, %rbx
	andn	%rax, %rsi, %r8
	xorq	%r9, %r8
	andn	%rdi, %rax, %rax
        vpmulld %ymm15, %ymm13, %ymm13
        vpsubd %ymm13, %ymm14, %ymm6
        vpsubd %ymm7, %ymm5, %ymm11
        vpaddd %ymm7, %ymm5, %ymm5
	movq	(%rsp), %r9
	movq	%rbx, -56(%rsp)
	movq	%r8, 48(%rsp)
	movq	%rax, %r8
	movq	-72(%rsp), %rax
	xorq	%rsi, %r8
	movq	-48(%rsp), %rsi
	movq	%r8, 56(%rsp)
	movq	-16(%rsp), %r8
	xorq	%rbp, %rax
        vmovshdup %ymm11, %ymm12
        vpmuldq %ymm9, %ymm11, %ymm13
        vpmuldq %ymm9, %ymm12, %ymm12
        vpmulld %ymm8, %ymm11, %ymm14
	xorq	%r11, %rsi
	xorq	%rdx, %r9
	rorx	$63, %rax, %rax
	xorq	%rcx, %r8
	rorx	$56, %r9, %rdi
	rorx	$58, %rsi, %rsi
	movq	72(%rsp), %r9
	rorx	$39, %r8, %r8
	andn	%r8, %rsi, %rbx
	xorq	%rax, %rbx
        vmovshdup %ymm13, %ymm13
        vpblendd $0xaa, %ymm12, %ymm13, %ymm13
        vpmulld %ymm15, %ymm13, %ymm13
        vpsubd %ymm13, %ymm14, %ymm7
	movq	%rbx, -72(%rsp)
	andn	%rdi, %r8, %rbx
	movq	%rbx, %rbp
	xorq	%r10, %r9
	xorq	%rsi, %rbp
	rorx	$46, %r9, %r9
	andn	%r9, %rdi, %rbx
	movq	%rbp, -48(%rsp)
	movq	%rbx, %rbp
	movq	-120(%rsp), %rbx
        vmovdqa %ymm0, 0(%r14,%r12)
        vmovdqa %ymm1, 32(%r14,%r12)
        vmovdqa %ymm2, 64(%r14,%r12)
        vmovdqa %ymm3, 96(%r14,%r12)
	xorq	%r8, %rbp
	andn	%rax, %r9, %r8
	andn	%rsi, %rax, %rax
	xorq	%r9, %rax
	xorq	%rdi, %r8
	movq	%rax, (%rsp)
	movq	-112(%rsp), %rdi
	movq	64(%rsp), %rax
	movq	-32(%rsp), %r9
	movq	%r8, -16(%rsp)
        vmovdqa %ymm4, 128(%r14,%r12)
        vmovdqa %ymm5, 160(%r14,%r12)
        vmovdqa %ymm6, 192(%r14,%r12)
        vmovdqa %ymm7, 224(%r14,%r12)
	movq	-24(%rsp), %r8
	xorq	%r10, %rdi
	movq	-40(%rsp), %rsi
	xorq	%rdx, %rax
	xorq	%rbx, %r9
	rorx	$28, %rdi, %rdi
	rorx	$54, %r9, %r9
	xorq	%r11, %r8
	andn	%r9, %rdi, %rbx
	rorx	$37, %rax, %rax
        addq $512, %r13
        addq $256, %r12
        subq $2112, %r13
        movl $8380417, %r15d
	xorq	%rax, %rbx
	xorq	%rcx, %rsi
	rorx	$49, %r8, %r8
	movq	%rbx, -112(%rsp)
	andn	%r8, %r9, %rbx
	xorq	%rdi, %rbx
	rorx	$8, %rsi, %rsi
	movq	%rbx, -40(%rsp)
	andn	%rsi, %r8, %rbx
	xorq	%r9, %rbx
        vmovd %r15d, %xmm15
        vpbroadcastd %xmm15, %ymm15
        xorl %r12d, %r12d
        vmovdqa 0(%r14,%r12), %ymm0
	andn	%rax, %rsi, %r9
	andn	%rdi, %rax, %rax
	xorq	%rsi, %rax
	movq	8(%rsp), %rsi
	movq	%rbx, -32(%rsp)
	movq	%rax, -24(%rsp)
	movq	16(%rsp), %rax
	xorq	%r9, %r8
	xorq	%rsi, %rcx
	movq	-8(%rsp), %rsi
        vmovdqa 128(%r14,%r12), %ymm1
        vmovdqa 256(%r14,%r12), %ymm2
        vmovdqa 384(%r14,%r12), %ymm3
        vmovdqa 512(%r14,%r12), %ymm4
	movq	80(%rsp), %rdi
	movq	-120(%rsp), %rbx
	xorq	%r11, %rax
	rorx	$9, %rcx, %rcx
	movq	-48(%rsp), %r11
	xorq	%rdx, %rsi
	movq	-104(%rsp), %rdx
	rorx	$2, %rax, %rax
	rorx	$25, %rsi, %rsi
	xorq	%r10, %rdx
        vmovdqa 640(%r14,%r12), %ymm5
        vmovdqa 768(%r14,%r12), %ymm6
        vmovdqa 896(%r14,%r12), %ymm7
        vpbroadcastd 24(%r13), %ymm8
	andn	%rsi, %rcx, %r9
	xorq	%rbx, %rdi
	movq	%r9, %r10
	rorx	$23, %rdx, %rdx
	andn	%rdx, %rsi, %r9
	xorq	%rcx, %r9
	rorx	$62, %rdi, %rdi
	movq	%r9, %rbx
	andn	%rdi, %rdx, %r9
	xorq	%rsi, %r9
        vpbroadcastd 28(%r13), %ymm9
        vpsubd %ymm1, %ymm0, %ymm11
        vpaddd %ymm1, %ymm0, %ymm0
        vmovshdup %ymm11, %ymm12
	andn	%rax, %rdi, %rsi
	xorq	%rdx, %rsi
	movq	-72(%rsp), %rdx
	xorq	%rax, %r10
	movq	%r9, -104(%rsp)
	movq	%rsi, -8(%rsp)
	movq	-112(%rsp), %rsi
	andn	%rcx, %rax, %rax
	xorq	%rdi, %rax
	movq	-80(%rsp), %r9
        vpmuldq %ymm9, %ymm11, %ymm13
        vpmuldq %ymm9, %ymm12, %ymm12
        vpmulld %ymm8, %ymm11, %ymm14
        vmovshdup %ymm13, %ymm13
	movq	-88(%rsp), %rdi
	movq	%r10, 72(%rsp)
	xorq	%rsi, %rdx
	movq	-96(%rsp), %rsi
	movq	%rbx, 80(%rsp)
	xorq	%r10, %rdx
	movq	-64(%rsp), %r10
	movq	-104(%rsp), %rcx
	xorq	%rsi, %rdx
	xorq	%r10, %r9
        vpblendd $0xaa, %ymm12, %ymm13, %ymm13
        vpmulld %ymm15, %ymm13, %ymm13
        vpsubd %ymm13, %ymm14, %ymm1
        vpbroadcastd 32(%r13), %ymm8
	movq	-40(%rsp), %r10
	xorq	%rdi, %rdx
	movq	24(%rsp), %rdi
	xorq	%r11, %r9
	movq	-56(%rsp), %r11
	xorq	%r10, %r9
	movq	-16(%rsp), %r10
	xorq	%rbx, %r9
	movq	-32(%rsp), %rbx
	xorq	%r11, %rdi
        vpbroadcastd 36(%r13), %ymm9
        vpsubd %ymm3, %ymm2, %ymm11
        vpaddd %ymm3, %ymm2, %ymm2
        vmovshdup %ymm11, %ymm12
	movq	-8(%rsp), %r11
	xorq	%rbx, %rdi
	movq	48(%rsp), %rbx
	xorq	%rcx, %rdi
	xorq	%r10, %rbx
	movq	32(%rsp), %r10
	xorq	%rbp, %rdi
	movq	%rbx, %rsi
	movq	56(%rsp), %rbx
	movq	(%rsp), %rcx
        vpmuldq %ymm9, %ymm11, %ymm13
        vpmuldq %ymm9, %ymm12, %ymm12
        vpmulld %ymm8, %ymm11, %ymm14
        vmovshdup %ymm13, %ymm13
	xorq	%r8, %rsi
	xorq	%r11, %rsi
	xorq	%rcx, %rbx
	movq	40(%rsp), %r11
	movq	%rbx, %rcx
	xorq	%r10, %rsi
	rorx	$63, %r9, %r10
	xorq	%r11, %rcx
	movq	-24(%rsp), %r11
	xorq	%rax, %rcx
        vpblendd $0xaa, %ymm12, %ymm13, %ymm13
        vpmulld %ymm15, %ymm13, %ymm13
        vpsubd %ymm13, %ymm14, %ymm3
        vpbroadcastd 40(%r13), %ymm8
	xorq	%r11, %rcx
	rorx	$63, %rdi, %r11
	movq	%r11, %rbx
	rorx	$63, %rsi, %r11
	xorq	%rcx, %r10
	xorq	%r9, %r11
	xorq	%rdx, %rbx
	movq	-64(%rsp), %r9
	rorx	$63, %rdx, %rdx
	xorq	%rsi, %rdx
        vpbroadcastd 44(%r13), %ymm9
        vpsubd %ymm5, %ymm4, %ymm11
        vpaddd %ymm5, %ymm4, %ymm4
        vmovshdup %ymm11, %ymm12
	movq	-96(%rsp), %rsi
	xorq	%r11, %rbp
	xorq	%rbx, %r9
	movq	%rbx, -120(%rsp)
	rorx	$63, %rcx, %rcx
	xorq	%rdi, %rcx
	xorq	%r10, %rsi
	rorx	$20, %r9, %rdi
	rorx	$21, %rbp, %r9
	xorq	%rcx, %r8
        vpmuldq %ymm9, %ymm11, %ymm13
        vpmuldq %ymm9, %ymm12, %ymm12
        vpmulld %ymm8, %ymm11, %ymm14
        vmovshdup %ymm13, %ymm13
	andn	%r9, %rdi, %rbx
	xorq	%rsi, %rbx
	rorx	$43, %r8, %r8
	xorq	%rdx, %rax
	movabsq	$-9223372036854743037, %rbp
	rorx	$50, %rax, %rax
	xorq	%rbp, %rbx
	movq	%rbx, -96(%rsp)
	andn	%r8, %r9, %rbx
	xorq	%rdi, %rbx
        vpblendd $0xaa, %ymm12, %ymm13, %ymm13
        vpmulld %ymm15, %ymm13, %ymm13
        vpsubd %ymm13, %ymm14, %ymm5
        vpbroadcastd 48(%r13), %ymm8
	movq	%rbx, -64(%rsp)
	andn	%rax, %r8, %rbx
	movq	%rbx, %rbp
	xorq	%r9, %rbp
	andn	%rsi, %rax, %r9
	andn	%rdi, %rsi, %rsi
	movq	%rbp, 8(%rsp)
	movq	%r9, %rbp
	movq	-40(%rsp), %r9
	xorq	%r8, %rbp
        vpbroadcastd 52(%r13), %ymm9
        vpsubd %ymm7, %ymm6, %ymm11
        vpaddd %ymm7, %ymm6, %ymm6
        vmovshdup %ymm11, %ymm12
	movq	%rsi, %r8
	movq	56(%rsp), %rsi
	xorq	%rax, %r8
	movq	32(%rsp), %rax
	movq	%rbp, 16(%rsp)
	movq	%r8, 64(%rsp)
	movq	-72(%rsp), %r8
	xorq	%rdx, %rsi
	movq	-120(%rsp), %rbp
	rorx	$44, %rsi, %rdi
        vpmuldq %ymm9, %ymm11, %ymm13
        vpmuldq %ymm9, %ymm12, %ymm12
        vpmulld %ymm8, %ymm11, %ymm14
        vmovshdup %ymm13, %ymm13
	xorq	%rcx, %rax
	movq	-104(%rsp), %rsi
	xorq	%r10, %r8
	rorx	$36, %rax, %rax
	rorx	$61, %r8, %r8
	xorq	%rbp, %r9
	andn	%r8, %rdi, %rbx
	xorq	%rax, %rbx
	rorx	$19, %r9, %r9
	movq	%rbx, -104(%rsp)
        vpblendd $0xaa, %ymm12, %ymm13, %ymm13
        vpmulld %ymm15, %ymm13, %ymm13
        vpsubd %ymm13, %ymm14, %ymm7
        vpbroadcastd 8(%r13), %ymm8
	xorq	%r11, %rsi
	andn	%r9, %r8, %rbx
	xorq	%rdi, %rbx
	rorx	$3, %rsi, %rsi
	movq	%rbx, -72(%rsp)
	andn	%rsi, %r9, %rbx
	xorq	%r8, %rbx
	andn	%rax, %rsi, %r8
	xorq	%r9, %r8
	andn	%rdi, %rax, %rax
        vpbroadcastd 12(%r13), %ymm9
        vpsubd %ymm2, %ymm0, %ymm11
        vpaddd %ymm2, %ymm0, %ymm0
        vmovshdup %ymm11, %ymm12
	movq	-24(%rsp), %r9
	movq	%rbx, -40(%rsp)
	movq	%r8, 32(%rsp)
	movq	%rax, %r8
	movq	-80(%rsp), %rax
	xorq	%rsi, %r8
	movq	-56(%rsp), %rsi
	xorq	%rdx, %r9
	movq	%r8, 56(%rsp)
	movq	-16(%rsp), %r8
        vpmuldq %ymm9, %ymm11, %ymm13
        vpmuldq %ymm9, %ymm12, %ymm12
        vpmulld %ymm8, %ymm11, %ymm14
        vmovshdup %ymm13, %ymm13
	xorq	%rbp, %rax
	rorx	$56, %r9, %rdi
	xorq	%r11, %rsi
	movq	72(%rsp), %r9
	rorx	$63, %rax, %rax
	xorq	%rcx, %r8
	rorx	$58, %rsi, %rsi
	rorx	$39, %r8, %r8
	andn	%r8, %rsi, %rbx
	xorq	%rax, %rbx
        vpblendd $0xaa, %ymm12, %ymm13, %ymm13
        vpmulld %ymm15, %ymm13, %ymm13
        vpsubd %ymm13, %ymm14, %ymm2
        vpsubd %ymm3, %ymm1, %ymm11
	xorq	%r10, %r9
	movq	%rbx, -80(%rsp)
	andn	%rdi, %r8, %rbx
	movq	%rbx, %rbp
	rorx	$46, %r9, %r9
	xorq	%rsi, %rbp
	andn	%r9, %rdi, %rbx
	movq	%rbp, -56(%rsp)
	movq	%rbx, %rbp
	xorq	%r8, %rbp
	andn	%rax, %r9, %r8
	andn	%rsi, %rax, %rax
	xorq	%rdi, %r8
	xorq	%r9, %rax
	movq	%r8, -24(%rsp)
	movq	%rax, -16(%rsp)
	movq	40(%rsp), %rax
	movq	-88(%rsp), %rdi
	movq	-48(%rsp), %r9
	movq	-120(%rsp), %rbx
        vpaddd %ymm3, %ymm1, %ymm1
        vmovshdup %ymm11, %ymm12
        vpmuldq %ymm9, %ymm11, %ymm13
        vpmuldq %ymm9, %ymm12, %ymm12
	movq	-32(%rsp), %r8
	xorq	%rdx, %rax
	movq	-8(%rsp), %rsi
	xorq	%r10, %rdi
	rorx	$37, %rax, %rax
	xorq	%rbx, %r9
	rorx	$28, %rdi, %rdi
	xorq	%r11, %r8
	rorx	$54, %r9, %r9
	andn	%r9, %rdi, %rbx
        vpmulld %ymm8, %ymm11, %ymm14
        vmovshdup %ymm13, %ymm13
        vpblendd $0xaa, %ymm12, %ymm13, %ymm13
        vpmulld %ymm15, %ymm13, %ymm13
	xorq	%rax, %rbx
	xorq	%rcx, %rsi
	movq	%rbx, -88(%rsp)
	rorx	$49, %r8, %r8
	andn	%r8, %r9, %rbx
	xorq	%rdi, %rbx
	movq	%rbx, -48(%rsp)
	rorx	$8, %rsi, %rsi
	andn	%rsi, %r8, %rbx
	xorq	%r9, %rbx
        vpsubd %ymm13, %ymm14, %ymm3
        vpbroadcastd 16(%r13), %ymm8
        vpbroadcastd 20(%r13), %ymm9
        vpsubd %ymm6, %ymm4, %ymm11
	andn	%rax, %rsi, %r9
	xorq	%r9, %r8
	andn	%rdi, %rax, %rax
	xorq	%rsi, %rax
	movq	48(%rsp), %rsi
	movq	80(%rsp), %rdi
	movq	%rbx, -32(%rsp)
	movq	%rax, -8(%rsp)
	movq	-120(%rsp), %rbx
	xorq	%rsi, %rcx
        vpaddd %ymm6, %ymm4, %ymm4
        vmovshdup %ymm11, %ymm12
        vpmuldq %ymm9, %ymm11, %ymm13
        vpmuldq %ymm9, %ymm12, %ymm12
	movq	(%rsp), %rsi
	movq	24(%rsp), %rax
	rorx	$9, %rcx, %rcx
	xorq	%rbx, %rdi
	xorq	%rdx, %rsi
	movq	-112(%rsp), %rdx
	xorq	%r11, %rax
	rorx	$62, %rdi, %rdi
	rorx	$25, %rsi, %rsi
	andn	%rsi, %rcx, %r9
        vpmulld %ymm8, %ymm11, %ymm14
        vmovshdup %ymm13, %ymm13
        vpblendd $0xaa, %ymm12, %ymm13, %ymm13
        vpmulld %ymm15, %ymm13, %ymm13
	movq	%r9, %r11
	rorx	$2, %rax, %rax
	xorq	%r10, %rdx
	xorq	%rax, %r11
	movq	-56(%rsp), %r10
	rorx	$23, %rdx, %rdx
	andn	%rdx, %rsi, %r9
	xorq	%rcx, %r9
	movq	%r11, 72(%rsp)
	movq	%r9, %rbx
        vpsubd %ymm13, %ymm14, %ymm6
        vpsubd %ymm7, %ymm5, %ymm11
        vpaddd %ymm7, %ymm5, %ymm5
        vmovshdup %ymm11, %ymm12
	andn	%rdi, %rdx, %r9
	xorq	%rsi, %r9
	andn	%rax, %rdi, %rsi
	xorq	%rdx, %rsi
	movq	-80(%rsp), %rdx
	movq	%r9, -112(%rsp)
	andn	%rcx, %rax, %rax
	movq	%rsi, (%rsp)
	movq	-88(%rsp), %rsi
	xorq	%rdi, %rax
        vpmuldq %ymm9, %ymm11, %ymm13
        vpmuldq %ymm9, %ymm12, %ymm12
        vpmulld %ymm8, %ymm11, %ymm14
        vmovshdup %ymm13, %ymm13
	movq	-64(%rsp), %r9
	movq	-104(%rsp), %rdi
	movq	%rbx, 80(%rsp)
	xorq	%rsi, %rdx
	movq	-96(%rsp), %rsi
	movq	-112(%rsp), %rcx
	xorq	%r11, %rdx
	movq	-72(%rsp), %r11
	xorq	%rsi, %rdx
	xorq	%r11, %r9
        vpblendd $0xaa, %ymm12, %ymm13, %ymm13
        vpmulld %ymm15, %ymm13, %ymm13
        vpsubd %ymm13, %ymm14, %ymm7
        vpbroadcastd 0(%r13), %ymm8
	movq	-48(%rsp), %r11
	xorq	%rdi, %rdx
	movq	8(%rsp), %rdi
	xorq	%r10, %r9
	movq	-40(%rsp), %r10
	xorq	%r11, %r9
	xorq	%rbx, %r9
	movq	-32(%rsp), %rbx
	xorq	%r10, %rdi
	xorq	%rbx, %rdi
        vpbroadcastd 4(%r13), %ymm9
        vpsubd %ymm4, %ymm0, %ymm11
        vpaddd %ymm4, %ymm0, %ymm0
        vmovshdup %ymm11, %ymm12
	movq	32(%rsp), %rbx
	movq	-24(%rsp), %r11
	movq	(%rsp), %r10
	xorq	%rcx, %rdi
	movq	-16(%rsp), %rcx
	xorq	%r11, %rbx
	movq	16(%rsp), %r11
	xorq	%rbp, %rdi
	movq	%rbx, %rsi
	movq	56(%rsp), %rbx
        vpmuldq %ymm9, %ymm11, %ymm13
        vpmuldq %ymm9, %ymm12, %ymm12
        vpmulld %ymm8, %ymm11, %ymm14
        vmovshdup %ymm13, %ymm13
	xorq	%r8, %rsi
	xorq	%r10, %rsi
	movq	64(%rsp), %r10
	xorq	%r11, %rsi
	xorq	%rcx, %rbx
	rorx	$63, %rdi, %r11
	movq	%rbx, %rcx
	movq	%r11, %rbx
	rorx	$63, %rsi, %r11
	xorq	%r9, %r11
        vpblendd $0xaa, %ymm12, %ymm13, %ymm13
        vpmulld %ymm15, %ymm13, %ymm13
        vpsubd %ymm13, %ymm14, %ymm4
        vpsubd %ymm5, %ymm1, %ymm11
	xorq	%r10, %rcx
	movq	-8(%rsp), %r10
	xorq	%rdx, %rbx
	rorx	$63, %rdx, %rdx
	xorq	%rax, %rcx
	xorq	%rsi, %rdx
	movq	-96(%rsp), %rsi
	xorq	%r11, %rbp
	xorq	%r10, %rcx
	rorx	$63, %r9, %r10
        vpaddd %ymm5, %ymm1, %ymm1
        vmovshdup %ymm11, %ymm12
        vpmuldq %ymm9, %ymm11, %ymm13
        vpmuldq %ymm9, %ymm12, %ymm12
	movq	-72(%rsp), %r9
	movq	%rbx, -120(%rsp)
	xorq	%rcx, %r10
	rorx	$63, %rcx, %rcx
	xorq	%rdi, %rcx
	xorq	%rdx, %rax
	xorq	%r10, %rsi
	xorq	%rbx, %r9
	xorq	%rcx, %r8
	rorx	$50, %rax, %rax
        vpmulld %ymm8, %ymm11, %ymm14
        vmovshdup %ymm13, %ymm13
        vpblendd $0xaa, %ymm12, %ymm13, %ymm13
        vpmulld %ymm15, %ymm13, %ymm13
	rorx	$20, %r9, %rdi
	rorx	$21, %rbp, %r9
	andn	%r9, %rdi, %rbx
	xorq	%rsi, %rbx
	movabsq	$-9223372036854743038, %rbp
	rorx	$43, %r8, %r8
	xorq	%rbp, %rbx
	movq	%rbx, -96(%rsp)
	andn	%r8, %r9, %rbx
	xorq	%rdi, %rbx
        vpsubd %ymm13, %ymm14, %ymm5
        vpsubd %ymm6, %ymm2, %ymm11
        vpaddd %ymm6, %ymm2, %ymm2
        vmovshdup %ymm11, %ymm12
	movq	%rbx, -72(%rsp)
	andn	%rax, %r8, %rbx
	movq	%rbx, %rbp
	xorq	%r9, %rbp
	andn	%rsi, %rax, %r9
	andn	%rdi, %rsi, %rsi
	movq	%rbp, 24(%rsp)
	movq	%r9, %rbp
	movq	-48(%rsp), %r9
	xorq	%r8, %rbp
        vpmuldq %ymm9, %ymm11, %ymm13
        vpmuldq %ymm9, %ymm12, %ymm12
        vpmulld %ymm8, %ymm11, %ymm14
        vmovshdup %ymm13, %ymm13
	movq	%rsi, %r8
	movq	56(%rsp), %rsi
	xorq	%rax, %r8
	movq	16(%rsp), %rax
	movq	%rbp, 40(%rsp)
	xorq	%rdx, %rsi
	movq	%r8, 48(%rsp)
	movq	-80(%rsp), %r8
	movq	-120(%rsp), %rbp
	rorx	$44, %rsi, %rdi
        vpblendd $0xaa, %ymm12, %ymm13, %ymm13
        vpmulld %ymm15, %ymm13, %ymm13
        vpsubd %ymm13, %ymm14, %ymm6
        vpsubd %ymm7, %ymm3, %ymm11
	movq	-112(%rsp), %rsi
	xorq	%rcx, %rax
	xorq	%r10, %r8
	rorx	$36, %rax, %rax
	rorx	$61, %r8, %r8
	xorq	%rbp, %r9
	xorq	%r11, %rsi
	andn	%r8, %rdi, %rbx
	xorq	%rax, %rbx
	rorx	$19, %r9, %r9
        vpaddd %ymm7, %ymm3, %ymm3
        vmovshdup %ymm11, %ymm12
        vpmuldq %ymm9, %ymm11, %ymm13
        vpmuldq %ymm9, %ymm12, %ymm12
	rorx	$3, %rsi, %rsi
	movq	%rbx, -112(%rsp)
	andn	%r9, %r8, %rbx
	xorq	%rdi, %rbx
	movq	%rbx, -80(%rsp)
	andn	%rsi, %r9, %rbx
	xorq	%r8, %rbx
	andn	%rax, %rsi, %r8
	xorq	%r9, %r8
	andn	%rdi, %rax, %rax
        vpmulld %ymm8, %ymm11, %ymm14
        vmovshdup %ymm13, %ymm13
        vpblendd $0xaa, %ymm12, %ymm13, %ymm13
        vpmulld %ymm15, %ymm13, %ymm13
	movq	-8(%rsp), %r9
	movq	%rbx, -48(%rsp)
	movq	%r8, 16(%rsp)
	movq	%rax, %r8
	movq	-64(%rsp), %rax
	xorq	%rsi, %r8
	movq	-40(%rsp), %rsi
	xorq	%rdx, %r9
	movq	%r8, 56(%rsp)
	movq	-24(%rsp), %r8
        vpsubd %ymm13, %ymm14, %ymm7
        vpbroadcastd 56(%r13), %ymm8
        vpbroadcastd 60(%r13), %ymm9
        vmovshdup %ymm0, %ymm12
	xorq	%rbp, %rax
	rorx	$56, %r9, %rdi
	xorq	%r11, %rsi
	movq	72(%rsp), %r9
	rorx	$63, %rax, %rax
	xorq	%rcx, %r8
	rorx	$58, %rsi, %rsi
	rorx	$39, %r8, %r8
	andn	%r8, %rsi, %rbx
	xorq	%rax, %rbx
        vpmuldq %ymm9, %ymm0, %ymm13
        vpmuldq %ymm9, %ymm12, %ymm12
        vpmulld %ymm8, %ymm0, %ymm14
        vmovshdup %ymm13, %ymm13
	xorq	%r10, %r9
	movq	%rbx, -64(%rsp)
	andn	%rdi, %r8, %rbx
	movq	%rbx, %rbp
	rorx	$46, %r9, %r9
	xorq	%rsi, %rbp
	andn	%r9, %rdi, %rbx
	movq	%rbp, -40(%rsp)
	movq	%rbx, %rbp
	movq	-120(%rsp), %rbx
        vpblendd $0xaa, %ymm12, %ymm13, %ymm13
        vpmulld %ymm15, %ymm13, %ymm13
        vpsubd %ymm13, %ymm14, %ymm0
        vmovshdup %ymm1, %ymm12
	xorq	%r8, %rbp
	andn	%rax, %r9, %r8
	andn	%rsi, %rax, %rax
	xorq	%r9, %rax
	xorq	%rdi, %r8
	movq	-56(%rsp), %r9
	movq	-104(%rsp), %rdi
	movq	%rax, -8(%rsp)
	movq	64(%rsp), %rax
	movq	(%rsp), %rsi
        vpmuldq %ymm9, %ymm1, %ymm13
        vpmuldq %ymm9, %ymm12, %ymm12
        vpmulld %ymm8, %ymm1, %ymm14
        vmovshdup %ymm13, %ymm13
	movq	%r8, -24(%rsp)
	movq	-32(%rsp), %r8
	xorq	%r10, %rdi
	xorq	%rbx, %r9
	xorq	%rdx, %rax
	rorx	$28, %rdi, %rdi
	rorx	$54, %r9, %r9
	andn	%r9, %rdi, %rbx
	xorq	%r11, %r8
	rorx	$37, %rax, %rax
        vpblendd $0xaa, %ymm12, %ymm13, %ymm13
        vpmulld %ymm15, %ymm13, %ymm13
        vpsubd %ymm13, %ymm14, %ymm1
        vmovshdup %ymm2, %ymm12
	xorq	%rax, %rbx
	xorq	%rcx, %rsi
	movq	%rbx, -104(%rsp)
	rorx	$49, %r8, %r8
	andn	%r8, %r9, %rbx
	xorq	%rdi, %rbx
	movq	%rbx, -56(%rsp)
	rorx	$8, %rsi, %rsi
	andn	%rsi, %r8, %rbx
	xorq	%r9, %rbx
        vpmuldq %ymm9, %ymm2, %ymm13
        vpmuldq %ymm9, %ymm12, %ymm12
        vpmulld %ymm8, %ymm2, %ymm14
        vmovshdup %ymm13, %ymm13
	andn	%rax, %rsi, %r9
	andn	%rdi, %rax, %rax
	xorq	%rsi, %rax
	movq	32(%rsp), %rsi
	movq	80(%rsp), %rdi
	movq	%rbx, -32(%rsp)
	xorq	%r9, %r8
	xorq	%rsi, %rcx
	movq	-16(%rsp), %rsi
	movq	-120(%rsp), %rbx
        vpblendd $0xaa, %ymm12, %ymm13, %ymm13
        vpmulld %ymm15, %ymm13, %ymm13
        vpsubd %ymm13, %ymm14, %ymm2
        vmovshdup %ymm3, %ymm12
	movq	%rax, (%rsp)
	movq	8(%rsp), %rax
	rorx	$9, %rcx, %rcx
	xorq	%rdx, %rsi
	movq	-88(%rsp), %rdx
	xorq	%rbx, %rdi
	rorx	$25, %rsi, %rsi
	xorq	%r11, %rax
	andn	%rsi, %rcx, %r9
	movq	%r9, %r11
        vpmuldq %ymm9, %ymm3, %ymm13
        vpmuldq %ymm9, %ymm12, %ymm12
        vpmulld %ymm8, %ymm3, %ymm14
        vmovshdup %ymm13, %ymm13
	xorq	%r10, %rdx
	rorx	$62, %rdi, %rdi
	rorx	$2, %rax, %rax
	movq	-80(%rsp), %r10
	rorx	$23, %rdx, %rdx
	andn	%rdx, %rsi, %r9
	xorq	%rcx, %r9
	xorq	%rax, %r11
	movq	%r9, %rbx
	andn	%rdi, %rdx, %r9
        vpblendd $0xaa, %ymm12, %ymm13, %ymm13
        vpmulld %ymm15, %ymm13, %ymm13
        vpsubd %ymm13, %ymm14, %ymm3
        vmovdqa %ymm0, 0(%r14,%r12)
	xorq	%rsi, %r9
	andn	%rax, %rdi, %rsi
	movq	%r9, -88(%rsp)
	xorq	%rdx, %rsi
	movq	-104(%rsp), %r9
	andn	%rcx, %rax, %rax
	movq	-64(%rsp), %rdx
	movq	%rsi, -16(%rsp)
	xorq	%rdi, %rax
	movq	-96(%rsp), %rsi
        vmovdqa %ymm1, 128(%r14,%r12)
        vmovdqa %ymm2, 256(%r14,%r12)
        vmovdqa %ymm3, 384(%r14,%r12)
        vmovdqa %ymm4, 512(%r14,%r12)
	movq	-112(%rsp), %rdi
	movq	%r11, 72(%rsp)
	xorq	%r9, %rdx
	movq	-72(%rsp), %r9
	movq	%rbx, 80(%rsp)
	xorq	%r11, %rdx
	movq	-40(%rsp), %r11
	xorq	%r10, %r9
	movq	-56(%rsp), %r10
	xorq	%rsi, %rdx
        vmovdqa %ymm5, 640(%r14,%r12)
        vmovdqa %ymm6, 768(%r14,%r12)
        vmovdqa %ymm7, 896(%r14,%r12)
        addq $32, %r12
	xorq	%r11, %r9
	xorq	%rdi, %rdx
	movq	24(%rsp), %rdi
	movq	-48(%rsp), %r11
	xorq	%r10, %r9
	movq	-88(%rsp), %rcx
	movq	-24(%rsp), %r10
	xorq	%rbx, %r9
	movq	-32(%rsp), %rbx
	xorq	%r11, %rdi
	movq	48(%rsp), %r11
	xorq	%rbx, %rdi
	movq	16(%rsp), %rbx
	xorq	%rcx, %rdi
	movq	-16(%rsp), %rcx
	xorq	%r10, %rbx
	movq	40(%rsp), %r10
	xorq	%rbp, %rdi
	movq	%rbx, %rsi
	movq	56(%rsp), %rbx
        vmovdqa 0(%r14,%r12), %ymm0
        vmovdqa 128(%r14,%r12), %ymm1
        vmovdqa 256(%r14,%r12), %ymm2
        vmovdqa 384(%r14,%r12), %ymm3
	xorq	%r8, %rsi
	xorq	%rcx, %rsi
	movq	-8(%rsp), %rcx
	xorq	%r10, %rsi
	movq	(%rsp), %r10
	xorq	%rcx, %rbx
	movq	%rbx, %rcx
	xorq	%r11, %rcx
	rorx	$63, %rdi, %r11
	movq	%r11, %rbx
        vmovdqa 512(%r14,%r12), %ymm4
        vmovdqa 640(%r14,%r12), %ymm5
        vmovdqa 768(%r14,%r12), %ymm6
        vmovdqa 896(%r14,%r12), %ymm7
	rorx	$63, %rsi, %r11
	xorq	%rax, %rcx
	xorq	%rdx, %rbx
	rorx	$63, %rdx, %rdx
	xorq	%rsi, %rdx
	xorq	%r10, %rcx
	movq	-96(%rsp), %rsi
	rorx	$63, %r9, %r10
	xorq	%r9, %r11
	xorq	%rcx, %r10
        vpbroadcastd 24(%r13), %ymm8
        vpbroadcastd 28(%r13), %ymm9
        vpsubd %ymm1, %ymm0, %ymm11
        vpaddd %ymm1, %ymm0, %ymm0
	rorx	$63, %rcx, %rcx
	xorq	%rdi, %rcx
	xorq	%r11, %rbp
	movq	-80(%rsp), %rdi
	xorq	%r10, %rsi
	rorx	$21, %rbp, %r9
	movq	%rbx, -120(%rsp)
	movabsq	$-9223372036854775680, %rbp
	xorq	%rcx, %r8
	xorq	%rdx, %rax
        vmovshdup %ymm11, %ymm12
        vpmuldq %ymm9, %ymm11, %ymm13
        vpmuldq %ymm9, %ymm12, %ymm12
        vpmulld %ymm8, %ymm11, %ymm14
	xorq	%rbx, %rdi
	rorx	$43, %r8, %r8
	rorx	$50, %rax, %rax
	rorx	$20, %rdi, %rdi
	andn	%r9, %rdi, %rbx
	xorq	%rsi, %rbx
	xorq	%rbp, %rbx
	movq	%rbx, -96(%rsp)
	andn	%r8, %r9, %rbx
	xorq	%rdi, %rbx
        vmovshdup %ymm13, %ymm13
        vpblendd $0xaa, %ymm12, %ymm13, %ymm13
        vpmulld %ymm15, %ymm13, %ymm13
        vpsubd %ymm13, %ymm14, %ymm1
	movq	%rbx, -80(%rsp)
	andn	%rax, %r8, %rbx
	movq	%rbx, %rbp
	xorq	%r9, %rbp
	andn	%rsi, %rax, %r9
	andn	%rdi, %rsi, %rsi
	movq	%rbp, 8(%rsp)
	movq	%r9, %rbp
	xorq	%r8, %rbp
	movq	%rsi, %r8
        vpbroadcastd 32(%r13), %ymm8
        vpbroadcastd 36(%r13), %ymm9
        vpsubd %ymm3, %ymm2, %ymm11
        vpaddd %ymm3, %ymm2, %ymm2
	movq	56(%rsp), %rsi
	xorq	%rax, %r8
	movq	40(%rsp), %rax
	movq	%rbp, 32(%rsp)
	movq	-120(%rsp), %rbp
	movq	%r8, 64(%rsp)
	xorq	%rcx, %rax
	xorq	%rdx, %rsi
	movq	-64(%rsp), %r8
	rorx	$44, %rsi, %rdi
        vmovshdup %ymm11, %ymm12
        vpmuldq %ymm9, %ymm11, %ymm13
        vpmuldq %ymm9, %ymm12, %ymm12
        vpmulld %ymm8, %ymm11, %ymm14
	movq	-56(%rsp), %rsi
	rorx	$36, %rax, %rax
	xorq	%r10, %r8
	xorq	%rbp, %rsi
	rorx	$61, %r8, %r8
	andn	%r8, %rdi, %rbx
	xorq	%rax, %rbx
	rorx	$19, %rsi, %r9
	movq	-88(%rsp), %rsi
	movq	%rbx, -88(%rsp)
        vmovshdup %ymm13, %ymm13
        vpblendd $0xaa, %ymm12, %ymm13, %ymm13
        vpmulld %ymm15, %ymm13, %ymm13
        vpsubd %ymm13, %ymm14, %ymm3
	andn	%r9, %r8, %rbx
	xorq	%rdi, %rbx
	xorq	%r11, %rsi
	movq	%rbx, -64(%rsp)
	rorx	$3, %rsi, %rsi
	andn	%rsi, %r9, %rbx
	xorq	%r8, %rbx
	andn	%rax, %rsi, %r8
	andn	%rdi, %rax, %rax
	movq	%rax, %rdi
        vpbroadcastd 40(%r13), %ymm8
        vpbroadcastd 44(%r13), %ymm9
        vpsubd %ymm5, %ymm4, %ymm11
        vpaddd %ymm5, %ymm4, %ymm4
	xorq	%r9, %r8
	movq	-72(%rsp), %rax
	xorq	%rsi, %rdi
	movq	%rbx, -56(%rsp)
	movq	-48(%rsp), %rsi
	movq	%rdi, 56(%rsp)
	xorq	%rbp, %rax
	movq	%r8, 40(%rsp)
	movq	-24(%rsp), %r8
	xorq	%r11, %rsi
        vmovshdup %ymm11, %ymm12
        vpmuldq %ymm9, %ymm11, %ymm13
        vpmuldq %ymm9, %ymm12, %ymm12
        vpmulld %ymm8, %ymm11, %ymm14
	rorx	$63, %rax, %rax
	movq	(%rsp), %rdi
	movq	72(%rsp), %rbp
	rorx	$58, %rsi, %rsi
	xorq	%rcx, %r8
	xorq	%r10, %rbp
	rorx	$39, %r8, %r8
	xorq	%rdx, %rdi
	andn	%r8, %rsi, %rbx
	xorq	%rax, %rbx
        vmovshdup %ymm13, %ymm13
        vpblendd $0xaa, %ymm12, %ymm13, %ymm13
        vpmulld %ymm15, %ymm13, %ymm13
        vpsubd %ymm13, %ymm14, %ymm5
	rorx	$46, %rbp, %r9
	rorx	$56, %rdi, %rdi
	movq	%rbx, -72(%rsp)
	andn	%rdi, %r8, %rbx
	movq	%rbx, %rbp
	andn	%r9, %rdi, %rbx
	xorq	%rsi, %rbp
	movq	%rbp, -48(%rsp)
	movq	%rbx, %rbp
	movq	-120(%rsp), %rbx
        vpbroadcastd 48(%r13), %ymm8
        vpbroadcastd 52(%r13), %ymm9
        vpsubd %ymm7, %ymm6, %ymm11
        vpaddd %ymm7, %ymm6, %ymm6
	xorq	%r8, %rbp
	andn	%rax, %r9, %r8
	andn	%rsi, %rax, %rax
	xorq	%r9, %rax
	movq	48(%rsp), %r9
	movq	-40(%rsp), %rsi
	movq	%rax, (%rsp)
	xorq	%rdi, %r8
	movq	%r8, -24(%rsp)
	movq	-16(%rsp), %rdi
        vmovshdup %ymm11, %ymm12
        vpmuldq %ymm9, %ymm11, %ymm13
        vpmuldq %ymm9, %ymm12, %ymm12
        vpmulld %ymm8, %ymm11, %ymm14
	xorq	%rdx, %r9
	xorq	%rbx, %rsi
	rorx	$37, %r9, %rax
	movq	-112(%rsp), %r9
	rorx	$54, %rsi, %rsi
	xorq	%r10, %r9
	rorx	$28, %r9, %r8
	movq	-32(%rsp), %r9
	xorq	%r11, %r9
	andn	%rsi, %r8, %rbx
        vmovshdup %ymm13, %ymm13
        vpblendd $0xaa, %ymm12, %ymm13, %ymm13
        vpmulld %ymm15, %ymm13, %ymm13
        vpsubd %ymm13, %ymm14, %ymm7
	xorq	%rax, %rbx
	xorq	%rcx, %rdi
	movq	%rbx, -112(%rsp)
	rorx	$49, %r9, %r9
	andn	%r9, %rsi, %rbx
	xorq	%r8, %rbx
	rorx	$8, %rdi, %rdi
	movq	%rbx, -40(%rsp)
	andn	%rdi, %r9, %rbx
	xorq	%rsi, %rbx
        vpbroadcastd 8(%r13), %ymm8
        vpbroadcastd 12(%r13), %ymm9
        vpsubd %ymm2, %ymm0, %ymm11
        vpaddd %ymm2, %ymm0, %ymm0
	andn	%rax, %rdi, %rsi
	andn	%r8, %rax, %rax
	xorq	%rdi, %rax
	xorq	%r9, %rsi
	movq	%rax, -16(%rsp)
	movq	24(%rsp), %rax
	movq	-104(%rsp), %r9
	movq	%rbx, -32(%rsp)
	xorq	%r11, %rax
	movq	16(%rsp), %r11
        vmovshdup %ymm11, %ymm12
        vpmuldq %ymm9, %ymm11, %ymm13
        vpmuldq %ymm9, %ymm12, %ymm12
        vpmulld %ymm8, %ymm11, %ymm14
	movq	-120(%rsp), %rbx
	xorq	%r10, %r9
	movq	80(%rsp), %r10
	rorx	$2, %rax, %rax
	xorq	%r11, %rcx
	movq	-8(%rsp), %r11
	rorx	$9, %rcx, %rcx
	xorq	%rbx, %r10
	movq	-80(%rsp), %rbx
	xorq	%rdx, %r11
        vmovshdup %ymm13, %ymm13
        vpblendd $0xaa, %ymm12, %ymm13, %ymm13
        vpmulld %ymm15, %ymm13, %ymm13
        vpsubd %ymm13, %ymm14, %ymm2
	rorx	$23, %r9, %rdx
	rorx	$62, %r10, %r8
	movq	-112(%rsp), %r10
	rorx	$25, %r11, %rdi
	andn	%rdi, %rcx, %r9
	xorq	%rax, %r9
	movq	%r9, %r11
	andn	%rdx, %rdi, %r9
	xorq	%rcx, %r9
	movq	%r9, -120(%rsp)
        vpsubd %ymm3, %ymm1, %ymm11
        vpaddd %ymm3, %ymm1, %ymm1
        vmovshdup %ymm11, %ymm12
        vpmuldq %ymm9, %ymm11, %ymm13
	andn	%r8, %rdx, %r9
	xorq	%rdi, %r9
	andn	%rax, %r8, %rdi
	xorq	%rdx, %rdi
	andn	%rcx, %rax, %rdx
	movq	-72(%rsp), %rax
	xorq	%r8, %rdx
	movq	%rdi, -8(%rsp)
	xorq	%r10, %rax
	movq	-96(%rsp), %r10
        vpmuldq %ymm9, %ymm12, %ymm12
        vpmulld %ymm8, %ymm11, %ymm14
        vmovshdup %ymm13, %ymm13
        vpblendd $0xaa, %ymm12, %ymm13, %ymm13
	movq	%r11, 72(%rsp)
	movq	%rax, %rcx
	movq	%r9, -104(%rsp)
	xorq	%r11, %rcx
	movq	-88(%rsp), %r11
	movq	-64(%rsp), %r9
	xorq	%r10, %rcx
	movq	-48(%rsp), %rdi
	movq	-56(%rsp), %rax
	xorq	%r11, %rcx
        vpmulld %ymm15, %ymm13, %ymm13
        vpsubd %ymm13, %ymm14, %ymm3
        vpbroadcastd 16(%r13), %ymm8
        vpbroadcastd 20(%r13), %ymm9
	xorq	%r9, %rbx
	movq	-40(%rsp), %r11
	movq	-120(%rsp), %r9
	xorq	%rdi, %rbx
	movq	-32(%rsp), %rdi
	movq	-104(%rsp), %r10
	xorq	%r11, %rbx
	movq	8(%rsp), %r11
	movq	40(%rsp), %r8
	xorq	%r9, %rbx
        vpsubd %ymm6, %ymm4, %ymm11
        vpaddd %ymm6, %ymm4, %ymm4
        vmovshdup %ymm11, %ymm12
        vpmuldq %ymm9, %ymm11, %ymm13
	xorq	%rax, %r11
	movq	32(%rsp), %rax
	movq	%r11, %r9
	movq	(%rsp), %r11
	xorq	%rdi, %r9
	movq	-8(%rsp), %rdi
	xorq	%r10, %r9
	movq	-24(%rsp), %r10
	xorq	%rbp, %r9
	xorq	%r10, %r8
        vpmuldq %ymm9, %ymm12, %ymm12
        vpmulld %ymm8, %ymm11, %ymm14
        vmovshdup %ymm13, %ymm13
        vpblendd $0xaa, %ymm12, %ymm13, %ymm13
	movq	64(%rsp), %r10
	xorq	%rsi, %r8
	xorq	%rdi, %r8
	movq	56(%rsp), %rdi
	xorq	%rax, %r8
	movq	-16(%rsp), %rax
	xorq	%r11, %rdi
	rorx	$63, %rbx, %r11
	xorq	%r10, %rdi
	rorx	$63, %r9, %r10
        vpmulld %ymm15, %ymm13, %ymm13
        vpsubd %ymm13, %ymm14, %ymm6
        vpsubd %ymm7, %ymm5, %ymm11
        vpaddd %ymm7, %ymm5, %ymm5
	xorq	%rcx, %r10
	rorx	$63, %rcx, %rcx
	xorq	%rdx, %rdi
	xorq	%r8, %rcx
	xorq	%rax, %rdi
	rorx	$63, %r8, %rax
	movq	-64(%rsp), %r8
	xorq	%rbx, %rax
	movq	-96(%rsp), %rbx
	xorq	%rdi, %r11
        vmovshdup %ymm11, %ymm12
        vpmuldq %ymm9, %ymm11, %ymm13
        vpmuldq %ymm9, %ymm12, %ymm12
        vpmulld %ymm8, %ymm11, %ymm14
	xorq	%rax, %rbp
	rorx	$63, %rdi, %rdi
	xorq	%r10, %r8
	xorq	%r9, %rdi
	rorx	$21, %rbp, %r9
	xorq	%rcx, %rdx
	xorq	%r11, %rbx
	rorx	$20, %r8, %r8
	andn	%r9, %r8, %rbp
	xorq	%rdi, %rsi
        vmovshdup %ymm13, %ymm13
        vpblendd $0xaa, %ymm12, %ymm13, %ymm13
        vpmulld %ymm15, %ymm13, %ymm13
        vpsubd %ymm13, %ymm14, %ymm7
	xorq	%rbx, %rbp
	rorx	$43, %rsi, %rsi
	rorx	$50, %rdx, %rdx
	xorq	$32778, %rbp
	movq	%rbp, -96(%rsp)
	andn	%rsi, %r9, %rbp
	xorq	%r8, %rbp
	movq	%rbp, -64(%rsp)
	andn	%rdx, %rsi, %rbp
	xorq	%r9, %rbp
        vpbroadcastd 0(%r13), %ymm8
        vpbroadcastd 4(%r13), %ymm9
        vpsubd %ymm4, %ymm0, %ymm11
        vpaddd %ymm4, %ymm0, %ymm0
	andn	%rbx, %rdx, %r9
	movq	%rbp, 16(%rsp)
	xorq	%rsi, %r9
	andn	%r8, %rbx, %rbx
	movq	%rbx, %rbp
	movq	56(%rsp), %rsi
	xorq	%rdx, %rbp
	movq	%r9, 24(%rsp)
	movq	32(%rsp), %rdx
	movq	-72(%rsp), %r9
        vmovshdup %ymm11, %ymm12
        vpmuldq %ymm9, %ymm11, %ymm13
        vpmuldq %ymm9, %ymm12, %ymm12
        vpmulld %ymm8, %ymm11, %ymm14
	movq	%rbp, 48(%rsp)
	movq	-40(%rsp), %rbx
	xorq	%rcx, %rsi
	rorx	$44, %rsi, %r8
	xorq	%rdi, %rdx
	movq	-104(%rsp), %rsi
	xorq	%r11, %r9
	rorx	$61, %r9, %r9
	xorq	%r10, %rbx
	andn	%r9, %r8, %rbp
        vmovshdup %ymm13, %ymm13
        vpblendd $0xaa, %ymm12, %ymm13, %ymm13
        vpmulld %ymm15, %ymm13, %ymm13
        vpsubd %ymm13, %ymm14, %ymm4
	rorx	$36, %rdx, %rdx
	xorq	%rdx, %rbp
	rorx	$19, %rbx, %rbx
	xorq	%rax, %rsi
	movq	%rbp, -104(%rsp)
	andn	%rbx, %r9, %rbp
	xorq	%r8, %rbp
	rorx	$3, %rsi, %rsi
	movq	%rbp, -72(%rsp)
	andn	%rsi, %rbx, %rbp
	xorq	%r9, %rbp
	andn	%rdx, %rsi, %r9
	xorq	%rbx, %r9
	andn	%r8, %rdx, %rdx
	movq	%rbp, -40(%rsp)
	movq	%r9, 32(%rsp)
	movq	%rdx, %r9
	xorq	%rsi, %r9
	movq	%r9, 56(%rsp)
	movq	-80(%rsp), %rdx
        vpsubd %ymm5, %ymm1, %ymm11
        vpaddd %ymm5, %ymm1, %ymm1
        vmovshdup %ymm11, %ymm12
        vpmuldq %ymm9, %ymm11, %ymm13
	movq	-56(%rsp), %rsi
	movq	-24(%rsp), %r9
	movq	-16(%rsp), %r8
	movq	72(%rsp), %rbx
	xorq	%r10, %rdx
	xorq	%rax, %rsi
	xorq	%rdi, %r9
	rorx	$63, %rdx, %rdx
	rorx	$58, %rsi, %rsi
	rorx	$39, %r9, %r9
        vpmuldq %ymm9, %ymm12, %ymm12
        vpmulld %ymm8, %ymm11, %ymm14
        vmovshdup %ymm13, %ymm13
        vpblendd $0xaa, %ymm12, %ymm13, %ymm13
	xorq	%rcx, %r8
	andn	%r9, %rsi, %rbp
	xorq	%rdx, %rbp
	rorx	$56, %r8, %r8
	xorq	%r11, %rbx
	movq	%rbp, -80(%rsp)
	andn	%r8, %r9, %rbp
	xorq	%rsi, %rbp
	rorx	$46, %rbx, %rbx
	movq	%rbp, -56(%rsp)
        vpmulld %ymm15, %ymm13, %ymm13
        vpsubd %ymm13, %ymm14, %ymm5
        vpsubd %ymm6, %ymm2, %ymm11
        vpaddd %ymm6, %ymm2, %ymm2
	andn	%rbx, %r8, %rbp
	xorq	%r9, %rbp
	andn	%rdx, %rbx, %r9
	xorq	%r8, %r9
	andn	%rsi, %rdx, %rdx
	movq	64(%rsp), %rsi
	xorq	%rbx, %rdx
	movq	-32(%rsp), %rbx
	movq	-8(%rsp), %r8
	movq	%rdx, 72(%rsp)
        vmovshdup %ymm11, %ymm12
        vpmuldq %ymm9, %ymm11, %ymm13
        vpmuldq %ymm9, %ymm12, %ymm12
        vpmulld %ymm8, %ymm11, %ymm14
	xorq	%rcx, %rsi
	movq	%r9, -16(%rsp)
	rorx	$37, %rsi, %rdx
	movq	-88(%rsp), %rsi
	movq	%rbp, -24(%rsp)
	xorq	%rax, %rbx
	rorx	$49, %rbx, %rbx
	xorq	%rdi, %r8
	xorq	%r11, %rsi
	rorx	$8, %r8, %r8
        vmovshdup %ymm13, %ymm13
        vpblendd $0xaa, %ymm12, %ymm13, %ymm13
        vpmulld %ymm15, %ymm13, %ymm13
        vpsubd %ymm13, %ymm14, %ymm6
	rorx	$28, %rsi, %r9
	movq	-48(%rsp), %rsi
	xorq	%r10, %rsi
	rorx	$54, %rsi, %rsi
	andn	%rsi, %r9, %rbp
	xorq	%rdx, %rbp
	movq	%rbp, -88(%rsp)
	andn	%rbx, %rsi, %rbp
	xorq	%r9, %rbp
	movq	%rbp, -48(%rsp)
        vpsubd %ymm7, %ymm3, %ymm11
        vpaddd %ymm7, %ymm3, %ymm3
        vmovshdup %ymm11, %ymm12
        vpmuldq %ymm9, %ymm11, %ymm13
	andn	%r8, %rbx, %rbp
	xorq	%rsi, %rbp
	andn	%rdx, %r8, %rsi
	andn	%r9, %rdx, %rdx
	xorq	%r8, %rdx
	xorq	%rbx, %rsi
	movq	8(%rsp), %rbx
	movq	%rdx, -32(%rsp)
	movq	40(%rsp), %rdx
	movq	-120(%rsp), %r8
        vpmuldq %ymm9, %ymm12, %ymm12
        vpmulld %ymm8, %ymm11, %ymm14
        vmovshdup %ymm13, %ymm13
        vpblendd $0xaa, %ymm12, %ymm13, %ymm13
	xorq	%rbx, %rax
	movq	-112(%rsp), %rbx
	xorq	%rdi, %rdx
	movq	(%rsp), %rdi
	rorx	$2, %rax, %rax
	xorq	%r11, %rbx
	xorq	%r10, %r8
	rorx	$9, %rdx, %rdx
	xorq	%rcx, %rdi
	rorx	$62, %r8, %r8
        vpmulld %ymm15, %ymm13, %ymm13
        vpsubd %ymm13, %ymm14, %ymm7
        vpbroadcastd 56(%r13), %ymm8
        vpbroadcastd 60(%r13), %ymm9
	rorx	$23, %rbx, %rcx
	rorx	$25, %rdi, %rdi
	andn	%rdi, %rdx, %r9
	movq	%r9, %r10
	andn	%rcx, %rdi, %r9
	movq	%r9, %rbx
	andn	%r8, %rcx, %r9
	movq	%r9, %r11
	xorq	%rax, %r10
	xorq	%rdx, %rbx
        vmovshdup %ymm0, %ymm12
        vpmuldq %ymm9, %ymm0, %ymm13
        vpmuldq %ymm9, %ymm12, %ymm12
        vpmulld %ymm8, %ymm0, %ymm14
	xorq	%rdi, %r11
	andn	%rax, %r8, %rdi
	andn	%rdx, %rax, %rax
	movq	-80(%rsp), %rdx
	xorq	%r8, %rax
	movq	-88(%rsp), %r8
	xorq	%rcx, %rdi
	movq	%rbx, -120(%rsp)
	movq	-64(%rsp), %r9
	xorq	%r8, %rdx
        vmovshdup %ymm13, %ymm13
        vpblendd $0xaa, %ymm12, %ymm13, %ymm13
        vpmulld %ymm15, %ymm13, %ymm13
        vpsubd %ymm13, %ymm14, %ymm0
	movq	-104(%rsp), %rbx
	movq	%r11, -112(%rsp)
	movq	%rdi, -8(%rsp)
	xorq	%r10, %rdx
	movq	-96(%rsp), %rdi
	movq	%r10, 40(%rsp)
	movq	-72(%rsp), %r10
	movq	-56(%rsp), %r11
	xorq	%rdi, %rdx
	movq	16(%rsp), %r8
        vmovshdup %ymm1, %ymm12
        vpmuldq %ymm9, %ymm1, %ymm13
        vpmuldq %ymm9, %ymm12, %ymm12
        vpmulld %ymm8, %ymm1, %ymm14
	movq	%rbp, 64(%rsp)
	xorq	%r10, %r9
	xorq	%rbx, %rdx
	movq	-48(%rsp), %rbx
	movq	-120(%rsp), %rdi
	xorq	%r11, %r9
	movq	-40(%rsp), %r11
	movq	-112(%rsp), %rcx
	xorq	%rbx, %r9
	movq	-16(%rsp), %r10
        vmovshdup %ymm13, %ymm13
        vpblendd $0xaa, %ymm12, %ymm13, %ymm13
        vpmulld %ymm15, %ymm13, %ymm13
        vpsubd %ymm13, %ymm14, %ymm1
	movq	-24(%rsp), %rbx
	xorq	%r11, %r8
	xorq	%rdi, %r9
	movq	32(%rsp), %rdi
	movq	-8(%rsp), %r11
	xorq	%rbp, %r8
	xorq	%rcx, %r8
	xorq	%r10, %rdi
	movq	72(%rsp), %rcx
	movq	24(%rsp), %r10
        vmovshdup %ymm2, %ymm12
        vpmuldq %ymm9, %ymm2, %ymm13
        vpmuldq %ymm9, %ymm12, %ymm12
        vpmulld %ymm8, %ymm2, %ymm14
	xorq	%rbx, %r8
	movq	56(%rsp), %rbx
	xorq	%rsi, %rdi
	xorq	%r11, %rdi
	movq	48(%rsp), %r11
	xorq	%rcx, %rbx
	xorq	%r10, %rdi
	rorx	$63, %r9, %r10
	movq	%rbx, %rcx
	xorq	%r11, %rcx
        vmovshdup %ymm13, %ymm13
        vpblendd $0xaa, %ymm12, %ymm13, %ymm13
        vpmulld %ymm15, %ymm13, %ymm13
        vpsubd %ymm13, %ymm14, %ymm2
	movq	-32(%rsp), %r11
	xorq	%rax, %rcx
	xorq	%r11, %rcx
	rorx	$63, %r8, %r11
	movq	%r11, %rbp
	rorx	$63, %rdi, %r11
	xorq	%rcx, %r10
	xorq	%rdx, %rbp
	xorq	%r9, %r11
	rorx	$63, %rcx, %rcx
        vmovshdup %ymm3, %ymm12
        vpmuldq %ymm9, %ymm3, %ymm13
        vpmuldq %ymm9, %ymm12, %ymm12
        vpmulld %ymm8, %ymm3, %ymm14
	movq	-24(%rsp), %r9
	xorq	%r8, %rcx
	rorx	$63, %rdx, %rdx
	xorq	%rdi, %rdx
	movq	-72(%rsp), %r8
	movq	-96(%rsp), %rdi
	xorq	%rcx, %rsi
	xorq	%rdx, %rax
	xorq	%r11, %r9
	rorx	$43, %rsi, %rsi
        vmovshdup %ymm13, %ymm13
        vpblendd $0xaa, %ymm12, %ymm13, %ymm13
        vpmulld %ymm15, %ymm13, %ymm13
        vpsubd %ymm13, %ymm14, %ymm3
	rorx	$50, %rax, %rax
	xorq	%r10, %rdi
	xorq	%rbp, %r8
	rorx	$21, %r9, %r9
	movq	%rdi, -24(%rsp)
	rorx	$20, %r8, %r8
	andn	%r9, %r8, %rbx
	xorq	%rdi, %rbx
	movabsq	$-9223372034707292150, %rdi
	xorq	%rbx, %rdi
        vmovdqa %ymm0, 0(%r14,%r12)
        vmovdqa %ymm1, 128(%r14,%r12)
        vmovdqa %ymm2, 256(%r14,%r12)
        vmovdqa %ymm3, 384(%r14,%r12)
	andn	%rsi, %r9, %rbx
	xorq	%r8, %rbx
	movq	%rbx, -96(%rsp)
	andn	%rax, %rsi, %rbx
	xorq	%r9, %rbx
	movq	%rbx, -72(%rsp)
	movq	-24(%rsp), %rbx
	movq	%rdi, 80(%rsp)
	andn	%rbx, %rax, %r9
	movq	%r9, %rdi
        vmovdqa %ymm4, 512(%r14,%r12)
        vmovdqa %ymm5, 640(%r14,%r12)
        vmovdqa %ymm6, 768(%r14,%r12)
        vmovdqa %ymm7, 896(%r14,%r12)
	movq	-48(%rsp), %r9
	xorq	%rsi, %rdi
	movq	-80(%rsp), %rsi
	movq	%rdi, -24(%rsp)
	andn	%r8, %rbx, %rdi
	movq	%rdi, %r8
	xorq	%rbp, %r9
	xorq	%rax, %r8
	movq	56(%rsp), %rdi
	movq	24(%rsp), %rax
        addq $32, %r12
        vmovdqa 0(%r14,%r12), %ymm0
        vmovdqa 128(%r14,%r12), %ymm1
        vmovdqa 256(%r14,%r12), %ymm2
	xorq	%r10, %rsi
	movq	%r8, (%rsp)
	rorx	$61, %rsi, %r8
	movq	-112(%rsp), %rsi
	rorx	$19, %r9, %r9
	xorq	%rcx, %rax
	xorq	%rdx, %rdi
	rorx	$44, %rdi, %rdi
	rorx	$36, %rax, %rax
	andn	%r8, %rdi, %rbx
        vmovdqa 384(%r14,%r12), %ymm3
        vmovdqa 512(%r14,%r12), %ymm4
        vmovdqa 640(%r14,%r12), %ymm5
        vmovdqa 768(%r14,%r12), %ymm6
	xorq	%rax, %rbx
	movq	%rbx, -112(%rsp)
	xorq	%r11, %rsi
	andn	%r9, %r8, %rbx
	xorq	%rdi, %rbx
	rorx	$3, %rsi, %rsi
	movq	%rbx, -80(%rsp)
	andn	%rsi, %r9, %rbx
	xorq	%r8, %rbx
	andn	%rax, %rsi, %r8
        vmovdqa 896(%r14,%r12), %ymm7
        vpbroadcastd 24(%r13), %ymm8
        vpbroadcastd 28(%r13), %ymm9
        vpsubd %ymm1, %ymm0, %ymm11
	andn	%rdi, %rax, %rax
	xorq	%r9, %r8
	movq	%rax, %rdi
	movq	-32(%rsp), %r9
	movq	-64(%rsp), %rax
	xorq	%rsi, %rdi
	movq	%r8, 8(%rsp)
	movq	-40(%rsp), %rsi
	movq	-16(%rsp), %r8
	movq	%rdi, 24(%rsp)
        vpaddd %ymm1, %ymm0, %ymm0
        vmovshdup %ymm11, %ymm12
        vpmuldq %ymm9, %ymm11, %ymm13
        vpmuldq %ymm9, %ymm12, %ymm12
	xorq	%rdx, %r9
	xorq	%rbp, %rax
	movq	%rbx, -48(%rsp)
	rorx	$56, %r9, %rdi
	xorq	%r11, %rsi
	movq	40(%rsp), %r9
	xorq	%rcx, %r8
	rorx	$58, %rsi, %rsi
	rorx	$39, %r8, %r8
	rorx	$63, %rax, %rax
        vpmulld %ymm8, %ymm11, %ymm14
        vmovshdup %ymm13, %ymm13
        vpblendd $0xaa, %ymm12, %ymm13, %ymm13
        vpmulld %ymm15, %ymm13, %ymm13
	andn	%r8, %rsi, %rbx
	xorq	%rax, %rbx
	xorq	%r10, %r9
	movq	%rbx, -64(%rsp)
	andn	%rdi, %r8, %rbx
	xorq	%rsi, %rbx
	rorx	$46, %r9, %r9
	movq	%rbx, -40(%rsp)
	andn	%r9, %rdi, %rbx
	xorq	%r8, %rbx
        vpsubd %ymm13, %ymm14, %ymm1
        vpbroadcastd 32(%r13), %ymm8
        vpbroadcastd 36(%r13), %ymm9
        vpsubd %ymm3, %ymm2, %ymm11
	andn	%rax, %r9, %r8
	andn	%rsi, %rax, %rax
	movq	-104(%rsp), %rsi
	xorq	%r9, %rax
	xorq	%rdi, %r8
	movq	-56(%rsp), %r9
	movq	%rax, 40(%rsp)
	movq	48(%rsp), %rax
	xorq	%r10, %rsi
	movq	%r8, -16(%rsp)
        vpaddd %ymm3, %ymm2, %ymm2
        vmovshdup %ymm11, %ymm12
        vpmuldq %ymm9, %ymm11, %ymm13
        vpmuldq %ymm9, %ymm12, %ymm12
	movq	64(%rsp), %r8
	rorx	$28, %rsi, %rdi
	xorq	%rbp, %r9
	movq	-8(%rsp), %rsi
	xorq	%rdx, %rax
	rorx	$54, %r9, %r9
	movq	%rbx, -32(%rsp)
	andn	%r9, %rdi, %rbx
	xorq	%r11, %r8
	rorx	$37, %rax, %rax
        vpmulld %ymm8, %ymm11, %ymm14
        vmovshdup %ymm13, %ymm13
        vpblendd $0xaa, %ymm12, %ymm13, %ymm13
        vpmulld %ymm15, %ymm13, %ymm13
	xorq	%rax, %rbx
	xorq	%rcx, %rsi
	movq	%rbx, -104(%rsp)
	rorx	$49, %r8, %r8
	andn	%r8, %r9, %rbx
	xorq	%rdi, %rbx
	rorx	$8, %rsi, %rsi
	movq	%rbx, -56(%rsp)
	andn	%rsi, %r8, %rbx
	xorq	%r9, %rbx
        vpsubd %ymm13, %ymm14, %ymm3
        vpbroadcastd 40(%r13), %ymm8
        vpbroadcastd 44(%r13), %ymm9
        vpsubd %ymm5, %ymm4, %ymm11
	andn	%rax, %rsi, %r9
	andn	%rdi, %rax, %rax
	xorq	%rsi, %rax
	movq	32(%rsp), %rsi
	movq	%rax, -8(%rsp)
	movq	16(%rsp), %rax
	xorq	%r9, %r8
	xorq	%rsi, %rcx
	movq	72(%rsp), %rsi
	rorx	$9, %rcx, %rcx
        vpaddd %ymm5, %ymm4, %ymm4
        vmovshdup %ymm11, %ymm12
        vpmuldq %ymm9, %ymm11, %ymm13
        vpmuldq %ymm9, %ymm12, %ymm12
	xorq	%r11, %rax
	xorq	%rdx, %rsi
	movq	-88(%rsp), %rdx
	rorx	$2, %rax, %rax
	rorx	$25, %rsi, %rsi
	andn	%rsi, %rcx, %r9
	movq	%r9, %r11
	xorq	%r10, %rdx
	movq	-120(%rsp), %r10
	xorq	%rax, %r11
        vpmulld %ymm8, %ymm11, %ymm14
        vmovshdup %ymm13, %ymm13
        vpblendd $0xaa, %ymm12, %ymm13, %ymm13
        vpmulld %ymm15, %ymm13, %ymm13
	rorx	$23, %rdx, %rdx
	andn	%rdx, %rsi, %r9
	xorq	%rcx, %r9
	xorq	%rbp, %r10
	movq	%r9, -88(%rsp)
	rorx	$62, %r10, %rdi
	andn	%rdi, %rdx, %r9
	movq	%r9, %r10
	xorq	%rsi, %r10
	andn	%rax, %rdi, %rsi
	xorq	%rdx, %rsi
	movq	-64(%rsp), %rdx
	movq	%r10, 16(%rsp)
	movq	-104(%rsp), %r10
	andn	%rcx, %rax, %rax
	xorq	%rdi, %rax
	movq	%rsi, 32(%rsp)
	xorq	%r10, %rdx
	movq	%r11, 88(%rsp)
	movq	-80(%rsp), %r10
        vpsubd %ymm13, %ymm14, %ymm5
        vpbroadcastd 48(%r13), %ymm8
        vpbroadcastd 52(%r13), %ymm9
        vpsubd %ymm7, %ymm6, %ymm11
	movq	-96(%rsp), %r9
	xorq	%r11, %rdx
	movq	-40(%rsp), %r11
	movq	%rbx, 72(%rsp)
	movq	-88(%rsp), %rdi
	movq	80(%rsp), %rbp
	xorq	%r10, %r9
	movq	-112(%rsp), %rsi
	movq	16(%rsp), %rcx
	xorq	%r11, %r9
        vpaddd %ymm7, %ymm6, %ymm6
        vmovshdup %ymm11, %ymm12
        vpmuldq %ymm9, %ymm11, %ymm13
        vpmuldq %ymm9, %ymm12, %ymm12
	movq	-56(%rsp), %r11
	xorq	%rbp, %rdx
	movq	-16(%rsp), %r10
	xorq	%rsi, %rdx
	movq	8(%rsp), %rsi
	xorq	%r11, %r9
	movq	-48(%rsp), %r11
	xorq	%rdi, %r9
	movq	-72(%rsp), %rdi
	xorq	%r10, %rsi
        vpmulld %ymm8, %ymm11, %ymm14
        vmovshdup %ymm13, %ymm13
        vpblendd $0xaa, %ymm12, %ymm13, %ymm13
        vpmulld %ymm15, %ymm13, %ymm13
	movq	-24(%rsp), %r10
	xorq	%r8, %rsi
	xorq	%r11, %rdi
	movq	(%rsp), %r11
	xorq	%rbx, %rdi
	movq	-32(%rsp), %rbx
	xorq	%rcx, %rdi
	movq	32(%rsp), %rcx
	xorq	%rbx, %rdi
	movq	24(%rsp), %rbx
        vpsubd %ymm13, %ymm14, %ymm7
        vpbroadcastd 8(%r13), %ymm8
        vpbroadcastd 12(%r13), %ymm9
        vpsubd %ymm2, %ymm0, %ymm11
	xorq	%rcx, %rsi
	movq	40(%rsp), %rcx
	xorq	%r10, %rsi
	movq	-8(%rsp), %r10
	xorq	%rcx, %rbx
	movq	%rbx, %rcx
	xorq	%r11, %rcx
	rorx	$63, %rdi, %r11
	movq	%r11, %rbx
	rorx	$63, %rsi, %r11
        vpaddd %ymm2, %ymm0, %ymm0
        vmovshdup %ymm11, %ymm12
        vpmuldq %ymm9, %ymm11, %ymm13
        vpmuldq %ymm9, %ymm12, %ymm12
	xorq	%rax, %rcx
	xorq	%r9, %r11
	xorq	%rdx, %rbx
	rorx	$63, %rdx, %rdx
	xorq	%r10, %rcx
	xorq	%rsi, %rdx
	rorx	$63, %r9, %r10
	movq	%rbp, %rsi
	movq	-80(%rsp), %r9
	movq	-32(%rsp), %rbp
        vpmulld %ymm8, %ymm11, %ymm14
        vmovshdup %ymm13, %ymm13
        vpblendd $0xaa, %ymm12, %ymm13, %ymm13
        vpmulld %ymm15, %ymm13, %ymm13
	xorq	%rcx, %r10
	rorx	$63, %rcx, %rcx
	xorq	%r10, %rsi
	xorq	%rdi, %rcx
	movq	%rbx, -120(%rsp)
	xorq	%rbx, %r9
	xorq	%r11, %rbp
	xorq	%rcx, %r8
	xorq	%rdx, %rax
	rorx	$20, %r9, %rdi
        vpsubd %ymm13, %ymm14, %ymm2
        vpsubd %ymm3, %ymm1, %ymm11
        vpaddd %ymm3, %ymm1, %ymm1
        vmovshdup %ymm11, %ymm12
	rorx	$21, %rbp, %r9
	andn	%r9, %rdi, %rbx
	xorq	%rsi, %rbx
	movabsq	$-9223372034707259263, %rbp
	rorx	$43, %r8, %r8
	rorx	$50, %rax, %rax
	xorq	%rbp, %rbx
	movq	%rbx, -80(%rsp)
	andn	%r8, %r9, %rbx
	xorq	%rdi, %rbx
        vpmuldq %ymm9, %ymm11, %ymm13
        vpmuldq %ymm9, %ymm12, %ymm12
        vpmulld %ymm8, %ymm11, %ymm14
        vmovshdup %ymm13, %ymm13
	movq	%rbx, -32(%rsp)
	andn	%rax, %r8, %rbx
	movq	%rbx, %rbp
	xorq	%r9, %rbp
	andn	%rsi, %rax, %r9
	andn	%rdi, %rsi, %rsi
	movq	24(%rsp), %rdi
	movq	%rbp, 48(%rsp)
	movq	%r9, %rbp
	movq	-56(%rsp), %r9
        vpblendd $0xaa, %ymm12, %ymm13, %ymm13
        vpmulld %ymm15, %ymm13, %ymm13
        vpsubd %ymm13, %ymm14, %ymm3
        vpbroadcastd 16(%r13), %ymm8
	xorq	%r8, %rbp
	movq	%rsi, %r8
	movq	-24(%rsp), %rsi
	xorq	%rdx, %rdi
	xorq	%rax, %r8
	movq	%rbp, 56(%rsp)
	rorx	$44, %rdi, %rdi
	movq	%r8, 64(%rsp)
	movq	-64(%rsp), %r8
	xorq	%rcx, %rsi
        vpbroadcastd 20(%r13), %ymm9
        vpsubd %ymm6, %ymm4, %ymm11
        vpaddd %ymm6, %ymm4, %ymm4
        vmovshdup %ymm11, %ymm12
	movq	-120(%rsp), %rbp
	movq	16(%rsp), %rbx
	rorx	$36, %rsi, %rax
	xorq	%r10, %r8
	xorq	%r11, %rbx
	rorx	$61, %r8, %r8
	xorq	%rbp, %r9
	rorx	$3, %rbx, %rsi
	andn	%r8, %rdi, %rbx
	xorq	%rax, %rbx
        vpmuldq %ymm9, %ymm11, %ymm13
        vpmuldq %ymm9, %ymm12, %ymm12
        vpmulld %ymm8, %ymm11, %ymm14
        vmovshdup %ymm13, %ymm13
	rorx	$19, %r9, %r9
	movq	%rbx, -64(%rsp)
	andn	%r9, %r8, %rbx
	xorq	%rdi, %rbx
	movq	%rbx, -56(%rsp)
	andn	%rsi, %r9, %rbx
	xorq	%r8, %rbx
	andn	%rax, %rsi, %r8
	xorq	%r9, %r8
	andn	%rdi, %rax, %rax
        vpblendd $0xaa, %ymm12, %ymm13, %ymm13
        vpmulld %ymm15, %ymm13, %ymm13
        vpsubd %ymm13, %ymm14, %ymm6
        vpsubd %ymm7, %ymm5, %ymm11
	movq	-48(%rsp), %r9
	movq	-8(%rsp), %rdi
	movq	%r8, 16(%rsp)
	movq	%rax, %r8
	movq	-96(%rsp), %rax
	xorq	%rsi, %r8
	xorq	%r11, %r9
	movq	%rbx, -24(%rsp)
	movq	%r8, 24(%rsp)
	movq	-16(%rsp), %r8
        vpaddd %ymm7, %ymm5, %ymm5
        vmovshdup %ymm11, %ymm12
        vpmuldq %ymm9, %ymm11, %ymm13
        vpmuldq %ymm9, %ymm12, %ymm12
	xorq	%rbp, %rax
	rorx	$58, %r9, %rsi
	rorx	$63, %rax, %rax
	movq	88(%rsp), %r9
	xorq	%rcx, %r8
	xorq	%rdx, %rdi
	rorx	$39, %r8, %r8
	andn	%r8, %rsi, %rbx
	xorq	%rax, %rbx
	rorx	$56, %rdi, %rdi
        vpmulld %ymm8, %ymm11, %ymm14
        vmovshdup %ymm13, %ymm13
        vpblendd $0xaa, %ymm12, %ymm13, %ymm13
        vpmulld %ymm15, %ymm13, %ymm13
	movq	%rbx, -96(%rsp)
	andn	%rdi, %r8, %rbx
	movq	%rbx, %rbp
	xorq	%r10, %r9
	xorq	%rsi, %rbp
	rorx	$46, %r9, %r9
	andn	%r9, %rdi, %rbx
	movq	%rbp, -48(%rsp)
	movq	%rbx, %rbp
	movq	-120(%rsp), %rbx
        vpsubd %ymm13, %ymm14, %ymm7
        vpbroadcastd 0(%r13), %ymm8
        vpbroadcastd 4(%r13), %ymm9
        vpsubd %ymm4, %ymm0, %ymm11
	xorq	%r8, %rbp
	andn	%rax, %r9, %r8
	andn	%rsi, %rax, %rax
	movq	-112(%rsp), %rsi
	xorq	%r9, %rax
	xorq	%rdi, %r8
	movq	-40(%rsp), %r9
	movq	%rax, -8(%rsp)
	movq	(%rsp), %rax
	xorq	%r10, %rsi
        vpaddd %ymm4, %ymm0, %ymm0
        vmovshdup %ymm11, %ymm12
        vpmuldq %ymm9, %ymm11, %ymm13
        vpmuldq %ymm9, %ymm12, %ymm12
	movq	%r8, -16(%rsp)
	movq	72(%rsp), %r8
	rorx	$28, %rsi, %rdi
	xorq	%rbx, %r9
	movq	32(%rsp), %rsi
	xorq	%rdx, %rax
	rorx	$54, %r9, %r9
	andn	%r9, %rdi, %rbx
	xorq	%r11, %r8
	rorx	$37, %rax, %rax
        vpmulld %ymm8, %ymm11, %ymm14
        vmovshdup %ymm13, %ymm13
        vpblendd $0xaa, %ymm12, %ymm13, %ymm13
        vpmulld %ymm15, %ymm13, %ymm13
	xorq	%rax, %rbx
	movq	%rbx, -112(%rsp)
	xorq	%rcx, %rsi
	rorx	$49, %r8, %r8
	andn	%r8, %r9, %rbx
	xorq	%rdi, %rbx
	rorx	$8, %rsi, %rsi
	movq	%rbx, -40(%rsp)
	andn	%rsi, %r8, %rbx
	xorq	%r9, %rbx
        vpsubd %ymm13, %ymm14, %ymm4
        vpsubd %ymm5, %ymm1, %ymm11
        vpaddd %ymm5, %ymm1, %ymm1
        vmovshdup %ymm11, %ymm12
	andn	%rax, %rsi, %r9
	andn	%rdi, %rax, %rax
	xorq	%rsi, %rax
	movq	8(%rsp), %rsi
	movq	%rbx, (%rsp)
	movq	%rax, 32(%rsp)
	movq	-120(%rsp), %rbx
	xorq	%r9, %r8
	xorq	%rsi, %rcx
	movq	40(%rsp), %rsi
        vpmuldq %ymm9, %ymm11, %ymm13
        vpmuldq %ymm9, %ymm12, %ymm12
        vpmulld %ymm8, %ymm11, %ymm14
        vmovshdup %ymm13, %ymm13
	movq	-72(%rsp), %rax
	movq	-88(%rsp), %rdi
	rorx	$9, %rcx, %rcx
	xorq	%rdx, %rsi
	movq	-104(%rsp), %rdx
	xorq	%r11, %rax
	rorx	$25, %rsi, %rsi
	xorq	%rbx, %rdi
	rorx	$2, %rax, %rax
	xorq	%r10, %rdx
        vpblendd $0xaa, %ymm12, %ymm13, %ymm13
        vpmulld %ymm15, %ymm13, %ymm13
        vpsubd %ymm13, %ymm14, %ymm5
        vpsubd %ymm6, %ymm2, %ymm11
	andn	%rsi, %rcx, %r9
	movq	%r9, %r10
	rorx	$62, %rdi, %rdi
	rorx	$23, %rdx, %rdx
	andn	%rdx, %rsi, %r9
	xorq	%rcx, %r9
	xorq	%rax, %r10
	movq	%r9, %rbx
	andn	%rdi, %rdx, %r9
	xorq	%rsi, %r9
        vpaddd %ymm6, %ymm2, %ymm2
        vmovshdup %ymm11, %ymm12
        vpmuldq %ymm9, %ymm11, %ymm13
        vpmuldq %ymm9, %ymm12, %ymm12
	andn	%rax, %rdi, %rsi
	xorq	%rdx, %rsi
	movq	%r9, -104(%rsp)
	movq	-96(%rsp), %rdx
	andn	%rcx, %rax, %rax
	movq	%rsi, -88(%rsp)
	movq	-112(%rsp), %rsi
	xorq	%rdi, %rax
	movq	-32(%rsp), %r9
	movq	-48(%rsp), %r11
        vpmulld %ymm8, %ymm11, %ymm14
        vmovshdup %ymm13, %ymm13
        vpblendd $0xaa, %ymm12, %ymm13, %ymm13
        vpmulld %ymm15, %ymm13, %ymm13
	movq	%r10, 72(%rsp)
	xorq	%rsi, %rdx
	movq	-80(%rsp), %rsi
	movq	-64(%rsp), %rdi
	movq	%rbx, 80(%rsp)
	xorq	%r10, %rdx
	movq	-56(%rsp), %r10
	movq	-104(%rsp), %rcx
	xorq	%rsi, %rdx
	xorq	%r10, %r9
        vpsubd %ymm13, %ymm14, %ymm6
        vpsubd %ymm7, %ymm3, %ymm11
        vpaddd %ymm7, %ymm3, %ymm3
        vmovshdup %ymm11, %ymm12
	movq	-40(%rsp), %r10
	xorq	%rdi, %rdx
	movq	48(%rsp), %rdi
	xorq	%r11, %r9
	movq	-24(%rsp), %r11
	xorq	%r10, %r9
	movq	-16(%rsp), %r10
	xorq	%rbx, %r9
	movq	(%rsp), %rbx
	xorq	%r11, %rdi
        vpmuldq %ymm9, %ymm11, %ymm13
        vpmuldq %ymm9, %ymm12, %ymm12
        vpmulld %ymm8, %ymm11, %ymm14
        vmovshdup %ymm13, %ymm13
	movq	-88(%rsp), %r11
	xorq	%rbx, %rdi
	movq	16(%rsp), %rbx
	xorq	%rcx, %rdi
	movq	-8(%rsp), %rcx
	xorq	%r10, %rbx
	movq	56(%rsp), %r10
	xorq	%rbp, %rdi
	movq	%rbx, %rsi
	movq	24(%rsp), %rbx
        vpblendd $0xaa, %ymm12, %ymm13, %ymm13
        vpmulld %ymm15, %ymm13, %ymm13
        vpsubd %ymm13, %ymm14, %ymm7
        vpbroadcastd 56(%r13), %ymm8
	xorq	%r8, %rsi
	xorq	%r11, %rsi
	xorq	%rcx, %rbx
	movq	64(%rsp), %r11
	movq	%rbx, %rcx
	xorq	%r10, %rsi
	rorx	$63, %r9, %r10
	xorq	%r11, %rcx
	movq	32(%rsp), %r11
	xorq	%rax, %rcx
        vpbroadcastd 60(%r13), %ymm9
        vmovshdup %ymm0, %ymm12
        vpmuldq %ymm9, %ymm0, %ymm13
        vpmuldq %ymm9, %ymm12, %ymm12
	xorq	%r11, %rcx
	rorx	$63, %rdi, %r11
	movq	%r11, %rbx
	rorx	$63, %rsi, %r11
	xorq	%rcx, %r10
	xorq	%rdx, %rbx
	xorq	%r9, %r11
	rorx	$63, %rdx, %rdx
	movq	-56(%rsp), %r9
	xorq	%rsi, %rdx
        vpmulld %ymm8, %ymm0, %ymm14
        vmovshdup %ymm13, %ymm13
        vpblendd $0xaa, %ymm12, %ymm13, %ymm13
        vpmulld %ymm15, %ymm13, %ymm13
	movq	-80(%rsp), %rsi
	xorq	%r11, %rbp
	movq	%rbx, -120(%rsp)
	rorx	$63, %rcx, %rcx
	xorq	%rdi, %rcx
	xorq	%rdx, %rax
	xorq	%r10, %rsi
	xorq	%rbx, %r9
	xorq	%rcx, %r8
	rorx	$50, %rax, %rax
        vpsubd %ymm13, %ymm14, %ymm0
        vmovshdup %ymm1, %ymm12
        vpmuldq %ymm9, %ymm1, %ymm13
        vpmuldq %ymm9, %ymm12, %ymm12
	rorx	$20, %r9, %rdi
	rorx	$21, %rbp, %r9
	andn	%r9, %rdi, %rbx
	xorq	%rsi, %rbx
	movabsq	$-9223372036854742912, %rbp
	rorx	$43, %r8, %r8
	xorq	%rbp, %rbx
	movq	%rbx, -80(%rsp)
	andn	%r8, %r9, %rbx
	xorq	%rdi, %rbx
        vpmulld %ymm8, %ymm1, %ymm14
        vmovshdup %ymm13, %ymm13
        vpblendd $0xaa, %ymm12, %ymm13, %ymm13
        vpmulld %ymm15, %ymm13, %ymm13
	movq	%rbx, -72(%rsp)
	andn	%rax, %r8, %rbx
	movq	%rbx, %rbp
	xorq	%r9, %rbp
	andn	%rsi, %rax, %r9
	andn	%rdi, %rsi, %rsi
	movq	%rbp, -56(%rsp)
	movq	%r9, %rbp
	xorq	%r8, %rbp
	movq	%rsi, %r8
	xorq	%rax, %r8
	movq	%rbp, 8(%rsp)
	movq	56(%rsp), %rax
	movq	%r8, 40(%rsp)
	movq	24(%rsp), %rsi
	movq	-96(%rsp), %r8
	movq	-120(%rsp), %rbp
	xorq	%rcx, %rax
	movq	-40(%rsp), %r9
	xorq	%rdx, %rsi
        vpsubd %ymm13, %ymm14, %ymm1
        vmovshdup %ymm2, %ymm12
        vpmuldq %ymm9, %ymm2, %ymm13
        vpmuldq %ymm9, %ymm12, %ymm12
	rorx	$36, %rax, %rax
	rorx	$44, %rsi, %rdi
	xorq	%r10, %r8
	movq	-104(%rsp), %rsi
	rorx	$61, %r8, %r8
	xorq	%rbp, %r9
	andn	%r8, %rdi, %rbx
	xorq	%rax, %rbx
	rorx	$19, %r9, %r9
	movq	%rbx, -104(%rsp)
        vpmulld %ymm8, %ymm2, %ymm14
        vmovshdup %ymm13, %ymm13
        vpblendd $0xaa, %ymm12, %ymm13, %ymm13
        vpmulld %ymm15, %ymm13, %ymm13
	xorq	%r11, %rsi
	andn	%r9, %r8, %rbx
	xorq	%rdi, %rbx
	rorx	$3, %rsi, %rsi
	movq	%rbx, -96(%rsp)
	andn	%rsi, %r9, %rbx
	xorq	%r8, %rbx
	andn	%rax, %rsi, %r8
	xorq	%r9, %r8
	andn	%rdi, %rax, %rax
        vpsubd %ymm13, %ymm14, %ymm2
        vmovshdup %ymm3, %ymm12
        vpmuldq %ymm9, %ymm3, %ymm13
        vpmuldq %ymm9, %ymm12, %ymm12
	movq	32(%rsp), %r9
	movq	%rbx, -40(%rsp)
	movq	%r8, 24(%rsp)
	movq	%rax, %r8
	movq	-32(%rsp), %rax
	xorq	%rsi, %r8
	movq	-24(%rsp), %rsi
	xorq	%rdx, %r9
	movq	%r8, 56(%rsp)
	movq	-16(%rsp), %r8
        vpmulld %ymm8, %ymm3, %ymm14
        vmovshdup %ymm13, %ymm13
        vpblendd $0xaa, %ymm12, %ymm13, %ymm13
        vpmulld %ymm15, %ymm13, %ymm13
	xorq	%rbp, %rax
	rorx	$56, %r9, %rdi
	xorq	%r11, %rsi
	movq	72(%rsp), %r9
	rorx	$63, %rax, %rax
	xorq	%rcx, %r8
	rorx	$58, %rsi, %rsi
	rorx	$39, %r8, %r8
	andn	%r8, %rsi, %rbx
	xorq	%rax, %rbx
        vpsubd %ymm13, %ymm14, %ymm3
        vmovdqa %ymm0, 0(%r14,%r12)
        vmovdqa %ymm1, 128(%r14,%r12)
        vmovdqa %ymm2, 256(%r14,%r12)
	xorq	%r10, %r9
	movq	%rbx, -32(%rsp)
	andn	%rdi, %r8, %rbx
	movq	%rbx, %rbp
	rorx	$46, %r9, %r9
	xorq	%rsi, %rbp
	andn	%r9, %rdi, %rbx
	movq	%rbp, -24(%rsp)
	movq	%rbx, %rbp
	movq	-120(%rsp), %rbx
        vmovdqa %ymm3, 384(%r14,%r12)
        vmovdqa %ymm4, 512(%r14,%r12)
        vmovdqa %ymm5, 640(%r14,%r12)
        vmovdqa %ymm6, 768(%r14,%r12)
	xorq	%r8, %rbp
	andn	%rax, %r9, %r8
	andn	%rsi, %rax, %rax
	xorq	%r9, %rax
	xorq	%rdi, %r8
	movq	-48(%rsp), %r9
	movq	-64(%rsp), %rdi
	movq	%rax, 32(%rsp)
	movq	64(%rsp), %rax
	movq	-88(%rsp), %rsi
        vmovdqa %ymm7, 896(%r14,%r12)
        addq $32, %r12
        vmovdqa 0(%r14,%r12), %ymm0
        vmovdqa 128(%r14,%r12), %ymm1
	movq	%r8, -16(%rsp)
	movq	(%rsp), %r8
	xorq	%r10, %rdi
	xorq	%rbx, %r9
	xorq	%rdx, %rax
	rorx	$28, %rdi, %rdi
	rorx	$54, %r9, %r9
	andn	%r9, %rdi, %rbx
	xorq	%r11, %r8
	rorx	$37, %rax, %rax
        vmovdqa 256(%r14,%r12), %ymm2
        vmovdqa 384(%r14,%r12), %ymm3
        vmovdqa 512(%r14,%r12), %ymm4
        vmovdqa 640(%r14,%r12), %ymm5
	xorq	%rax, %rbx
	xorq	%rcx, %rsi
	movq	%rbx, -88(%rsp)
	rorx	$49, %r8, %r8
	andn	%r8, %r9, %rbx
	xorq	%rdi, %rbx
	rorx	$8, %rsi, %rsi
	movq	%rbx, -64(%rsp)
	andn	%rsi, %r8, %rbx
	xorq	%r9, %rbx
        vmovdqa 768(%r14,%r12), %ymm6
        vmovdqa 896(%r14,%r12), %ymm7
        vpbroadcastd 24(%r13), %ymm8
        vpbroadcastd 28(%r13), %ymm9
	andn	%rax, %rsi, %r9
	andn	%rdi, %rax, %rax
	xorq	%rsi, %rax
	xorq	%r9, %r8
	movq	16(%rsp), %rsi
	movq	%rax, (%rsp)
	movq	48(%rsp), %rax
	movq	%rbx, -48(%rsp)
	xorq	%r11, %rax
	xorq	%rsi, %rcx
        vpsubd %ymm1, %ymm0, %ymm11
        vpaddd %ymm1, %ymm0, %ymm0
        vmovshdup %ymm11, %ymm12
        vpmuldq %ymm9, %ymm11, %ymm13
	movq	-8(%rsp), %rsi
	rorx	$9, %rcx, %rcx
	rorx	$2, %rax, %rax
	xorq	%rdx, %rsi
	movq	-112(%rsp), %rdx
	movq	-120(%rsp), %rbx
	movq	80(%rsp), %rdi
	rorx	$25, %rsi, %rsi
	andn	%rsi, %rcx, %r9
	movq	%r9, %r11
        vpmuldq %ymm9, %ymm12, %ymm12
        vpmulld %ymm8, %ymm11, %ymm14
        vmovshdup %ymm13, %ymm13
        vpblendd $0xaa, %ymm12, %ymm13, %ymm13
	xorq	%r10, %rdx
	xorq	%rax, %r11
	movq	-96(%rsp), %r10
	rorx	$23, %rdx, %rdx
	xorq	%rbx, %rdi
	andn	%rdx, %rsi, %r9
	xorq	%rcx, %r9
	movq	%r9, %rbx
	rorx	$62, %rdi, %rdi
	andn	%rdi, %rdx, %r9
        vpmulld %ymm15, %ymm13, %ymm13
        vpsubd %ymm13, %ymm14, %ymm1
        vpbroadcastd 32(%r13), %ymm8
        vpbroadcastd 36(%r13), %ymm9
	xorq	%rsi, %r9
	andn	%rax, %rdi, %rsi
	xorq	%rdx, %rsi
	movq	-32(%rsp), %rdx
	movq	%r9, -112(%rsp)
	movq	%rsi, -8(%rsp)
	movq	-88(%rsp), %rsi
	andn	%rcx, %rax, %rax
	xorq	%rdi, %rax
	movq	-72(%rsp), %r9
        vpsubd %ymm3, %ymm2, %ymm11
        vpaddd %ymm3, %ymm2, %ymm2
        vmovshdup %ymm11, %ymm12
        vpmuldq %ymm9, %ymm11, %ymm13
	movq	-104(%rsp), %rdi
	movq	%r11, 72(%rsp)
	xorq	%rsi, %rdx
	movq	-80(%rsp), %rsi
	movq	%rbx, 80(%rsp)
	xorq	%r11, %rdx
	movq	-24(%rsp), %r11
	xorq	%r10, %r9
	movq	-64(%rsp), %r10
	xorq	%rsi, %rdx
        vpmuldq %ymm9, %ymm12, %ymm12
        vpmulld %ymm8, %ymm11, %ymm14
        vmovshdup %ymm13, %ymm13
        vpblendd $0xaa, %ymm12, %ymm13, %ymm13
	movq	-112(%rsp), %rcx
	xorq	%r11, %r9
	xorq	%rdi, %rdx
	movq	-40(%rsp), %r11
	movq	-56(%rsp), %rdi
	xorq	%r10, %r9
	movq	-16(%rsp), %r10
	xorq	%rbx, %r9
	movq	-48(%rsp), %rbx
	xorq	%r11, %rdi
        vpmulld %ymm15, %ymm13, %ymm13
        vpsubd %ymm13, %ymm14, %ymm3
        vpbroadcastd 40(%r13), %ymm8
        vpbroadcastd 44(%r13), %ymm9
	movq	40(%rsp), %r11
	xorq	%rbx, %rdi
	movq	24(%rsp), %rbx
	xorq	%rcx, %rdi
	movq	-8(%rsp), %rcx
	xorq	%r10, %rbx
	movq	8(%rsp), %r10
	xorq	%rbp, %rdi
	movq	%rbx, %rsi
	movq	56(%rsp), %rbx
        vpsubd %ymm5, %ymm4, %ymm11
        vpaddd %ymm5, %ymm4, %ymm4
        vmovshdup %ymm11, %ymm12
        vpmuldq %ymm9, %ymm11, %ymm13
	xorq	%r8, %rsi
	xorq	%rcx, %rsi
	movq	32(%rsp), %rcx
	xorq	%r10, %rsi
	movq	(%rsp), %r10
	xorq	%rcx, %rbx
	movq	%rbx, %rcx
	xorq	%r11, %rcx
	rorx	$63, %rdi, %r11
	movq	%r11, %rbx
        vpmuldq %ymm9, %ymm12, %ymm12
        vpmulld %ymm8, %ymm11, %ymm14
        vmovshdup %ymm13, %ymm13
        vpblendd $0xaa, %ymm12, %ymm13, %ymm13
	rorx	$63, %rsi, %r11
	xorq	%rax, %rcx
	xorq	%r9, %r11
	xorq	%rdx, %rbx
	rorx	$63, %rdx, %rdx
	xorq	%r10, %rcx
	xorq	%rsi, %rdx
	rorx	$63, %r9, %r10
	xorq	%r11, %rbp
	movq	-80(%rsp), %rsi
        vpmulld %ymm15, %ymm13, %ymm13
        vpsubd %ymm13, %ymm14, %ymm5
        vpbroadcastd 48(%r13), %ymm8
        vpbroadcastd 52(%r13), %ymm9
	movq	-96(%rsp), %r9
	xorq	%rcx, %r10
	xorq	%rdx, %rax
	movq	%rbx, -120(%rsp)
	rorx	$63, %rcx, %rcx
	xorq	%rdi, %rcx
	rorx	$50, %rax, %rax
	xorq	%r10, %rsi
	xorq	%rbx, %r9
	xorq	%rcx, %r8
        vpsubd %ymm7, %ymm6, %ymm11
        vpaddd %ymm7, %ymm6, %ymm6
        vmovshdup %ymm11, %ymm12
        vpmuldq %ymm9, %ymm11, %ymm13
	rorx	$20, %r9, %rdi
	rorx	$21, %rbp, %r9
	andn	%r9, %rdi, %rbx
	xorq	%rsi, %rbx
	movl	$2147483649, %ebp
	rorx	$43, %r8, %r8
	xorq	%rbp, %rbx
	movq	%rbx, -96(%rsp)
	andn	%r8, %r9, %rbx
	xorq	%rdi, %rbx
        vpmuldq %ymm9, %ymm12, %ymm12
        vpmulld %ymm8, %ymm11, %ymm14
        vmovshdup %ymm13, %ymm13
        vpblendd $0xaa, %ymm12, %ymm13, %ymm13
	movq	%rbx, -80(%rsp)
	andn	%rax, %r8, %rbx
	movq	%rbx, %rbp
	xorq	%r9, %rbp
	andn	%rsi, %rax, %r9
	andn	%rdi, %rsi, %rsi
	movq	%rbp, 16(%rsp)
	movq	%r9, %rbp
	movq	-64(%rsp), %r9
	xorq	%r8, %rbp
        vpmulld %ymm15, %ymm13, %ymm13
        vpsubd %ymm13, %ymm14, %ymm7
        vpbroadcastd 8(%r13), %ymm8
        vpbroadcastd 12(%r13), %ymm9
	movq	%rsi, %r8
	movq	56(%rsp), %rsi
	xorq	%rax, %r8
	movq	8(%rsp), %rax
	movq	%rbp, 48(%rsp)
	movq	%r8, 64(%rsp)
	movq	-32(%rsp), %r8
	xorq	%rdx, %rsi
	movq	-120(%rsp), %rbp
	rorx	$44, %rsi, %rdi
        vpsubd %ymm2, %ymm0, %ymm11
        vpaddd %ymm2, %ymm0, %ymm0
        vmovshdup %ymm11, %ymm12
        vpmuldq %ymm9, %ymm11, %ymm13
	xorq	%rcx, %rax
	movq	-112(%rsp), %rsi
	xorq	%r10, %r8
	rorx	$36, %rax, %rax
	rorx	$61, %r8, %r8
	xorq	%rbp, %r9
	andn	%r8, %rdi, %rbx
	xorq	%rax, %rbx
	rorx	$19, %r9, %r9
	movq	%rbx, -112(%rsp)
        vpmuldq %ymm9, %ymm12, %ymm12
        vpmulld %ymm8, %ymm11, %ymm14
        vmovshdup %ymm13, %ymm13
        vpblendd $0xaa, %ymm12, %ymm13, %ymm13
	xorq	%r11, %rsi
	andn	%r9, %r8, %rbx
	xorq	%rdi, %rbx
	rorx	$3, %rsi, %rsi
	movq	%rbx, -64(%rsp)
	andn	%rsi, %r9, %rbx
	xorq	%r8, %rbx
	andn	%rax, %rsi, %r8
	xorq	%r9, %r8
	andn	%rdi, %rax, %rax
        vpmulld %ymm15, %ymm13, %ymm13
        vpsubd %ymm13, %ymm14, %ymm2
        vpsubd %ymm3, %ymm1, %ymm11
        vpaddd %ymm3, %ymm1, %ymm1
	movq	(%rsp), %r9
	movq	%rbx, -32(%rsp)
	movq	%r8, 8(%rsp)
	movq	%rax, %r8
	movq	-72(%rsp), %rax
	xorq	%rsi, %r8
	movq	-40(%rsp), %rsi
	xorq	%rdx, %r9
	movq	%r8, 56(%rsp)
	movq	-16(%rsp), %r8
        vmovshdup %ymm11, %ymm12
        vpmuldq %ymm9, %ymm11, %ymm13
        vpmuldq %ymm9, %ymm12, %ymm12
        vpmulld %ymm8, %ymm11, %ymm14
	xorq	%rbp, %rax
	rorx	$56, %r9, %rdi
	xorq	%r11, %rsi
	movq	72(%rsp), %r9
	rorx	$63, %rax, %rax
	xorq	%rcx, %r8
	rorx	$58, %rsi, %rsi
	rorx	$39, %r8, %r8
	andn	%r8, %rsi, %rbx
	xorq	%rax, %rbx
        vmovshdup %ymm13, %ymm13
        vpblendd $0xaa, %ymm12, %ymm13, %ymm13
        vpmulld %ymm15, %ymm13, %ymm13
        vpsubd %ymm13, %ymm14, %ymm3
	xorq	%r10, %r9
	movq	%rbx, -72(%rsp)
	andn	%rdi, %r8, %rbx
	movq	%rbx, %rbp
	rorx	$46, %r9, %r9
	xorq	%rsi, %rbp
	andn	%r9, %rdi, %rbx
	movq	%rbp, -40(%rsp)
	movq	%rbx, %rbp
	xorq	%r8, %rbp
        vpbroadcastd 16(%r13), %ymm8
        vpbroadcastd 20(%r13), %ymm9
        vpsubd %ymm6, %ymm4, %ymm11
        vpaddd %ymm6, %ymm4, %ymm4
	andn	%rax, %r9, %r8
	andn	%rsi, %rax, %rax
	xorq	%r9, %rax
	movq	-120(%rsp), %rsi
	movq	-24(%rsp), %r9
	xorq	%rdi, %r8
	movq	%rax, (%rsp)
	movq	-104(%rsp), %rdi
	movq	40(%rsp), %rax
	movq	%r8, -16(%rsp)
        vmovshdup %ymm11, %ymm12
        vpmuldq %ymm9, %ymm11, %ymm13
        vpmuldq %ymm9, %ymm12, %ymm12
        vpmulld %ymm8, %ymm11, %ymm14
	movq	-48(%rsp), %r8
	xorq	%rsi, %r9
	movq	-8(%rsp), %rsi
	xorq	%rdx, %rax
	xorq	%r10, %rdi
	rorx	$54, %r9, %r9
	rorx	$28, %rdi, %rdi
	xorq	%r11, %r8
	andn	%r9, %rdi, %rbx
	rorx	$37, %rax, %rax
        vmovshdup %ymm13, %ymm13
        vpblendd $0xaa, %ymm12, %ymm13, %ymm13
        vpmulld %ymm15, %ymm13, %ymm13
        vpsubd %ymm13, %ymm14, %ymm6
	xorq	%rax, %rbx
	xorq	%rcx, %rsi
	rorx	$49, %r8, %r8
	movq	%rbx, -104(%rsp)
	andn	%r8, %r9, %rbx
	xorq	%rdi, %rbx
	rorx	$8, %rsi, %rsi
	movq	%rbx, -48(%rsp)
	andn	%rsi, %r8, %rbx
	xorq	%r9, %rbx
	andn	%rax, %rsi, %r9
	andn	%rdi, %rax, %rax
	xorq	%r9, %r8
	movq	%rax, %r9
	movq	%rbx, -24(%rsp)
	xorq	%rsi, %r9
	movq	%r9, -8(%rsp)
	movq	-56(%rsp), %rax
	movq	-120(%rsp), %rbx
	movq	80(%rsp), %rdi
        vpsubd %ymm7, %ymm5, %ymm11
        vpaddd %ymm7, %ymm5, %ymm5
        vmovshdup %ymm11, %ymm12
        vpmuldq %ymm9, %ymm11, %ymm13
	xorq	%r11, %rax
	movq	24(%rsp), %r11
	xorq	%rbx, %rdi
	rorx	$2, %rax, %rax
	xorq	%r11, %rcx
	movq	32(%rsp), %r11
	rorx	$62, %rdi, %rdi
	rorx	$9, %rcx, %rcx
	xorq	%rdx, %r11
	movq	-88(%rsp), %rdx
        vpmuldq %ymm9, %ymm12, %ymm12
        vpmulld %ymm8, %ymm11, %ymm14
        vmovshdup %ymm13, %ymm13
        vpblendd $0xaa, %ymm12, %ymm13, %ymm13
	rorx	$25, %r11, %rsi
	andn	%rsi, %rcx, %r9
	movq	-40(%rsp), %r11
	xorq	%r10, %rdx
	movq	%r9, %r10
	rorx	$23, %rdx, %rdx
	andn	%rdx, %rsi, %r9
	xorq	%rcx, %r9
	xorq	%rax, %r10
	movq	%r9, %rbx
        vpmulld %ymm15, %ymm13, %ymm13
        vpsubd %ymm13, %ymm14, %ymm7
        vpbroadcastd 0(%r13), %ymm8
        vpbroadcastd 4(%r13), %ymm9
	andn	%rdi, %rdx, %r9
	xorq	%rsi, %r9
	andn	%rax, %rdi, %rsi
	xorq	%rdx, %rsi
	movq	-72(%rsp), %rdx
	movq	%r9, -88(%rsp)
	andn	%rcx, %rax, %rax
	movq	%rsi, -56(%rsp)
	movq	-104(%rsp), %rsi
	xorq	%rdi, %rax
        vpsubd %ymm4, %ymm0, %ymm11
        vpaddd %ymm4, %ymm0, %ymm0
        vmovshdup %ymm11, %ymm12
        vpmuldq %ymm9, %ymm11, %ymm13
	movq	-80(%rsp), %r9
	movq	-112(%rsp), %rdi
	movq	%r10, 24(%rsp)
	xorq	%rsi, %rdx
	movq	-96(%rsp), %rsi
	movq	%rbx, 32(%rsp)
	xorq	%r10, %rdx
	movq	-64(%rsp), %r10
	movq	-88(%rsp), %rcx
	xorq	%rsi, %rdx
        vpmuldq %ymm9, %ymm12, %ymm12
        vpmulld %ymm8, %ymm11, %ymm14
        vmovshdup %ymm13, %ymm13
        vpblendd $0xaa, %ymm12, %ymm13, %ymm13
	xorq	%r10, %r9
	movq	-48(%rsp), %r10
	xorq	%rdi, %rdx
	movq	16(%rsp), %rdi
	xorq	%r11, %r9
	movq	-32(%rsp), %r11
	xorq	%r10, %r9
	movq	-16(%rsp), %r10
	xorq	%rbx, %r9
	movq	-24(%rsp), %rbx
        vpmulld %ymm15, %ymm13, %ymm13
        vpsubd %ymm13, %ymm14, %ymm4
        vpsubd %ymm5, %ymm1, %ymm11
        vpaddd %ymm5, %ymm1, %ymm1
	xorq	%r11, %rdi
	movq	-56(%rsp), %r11
	xorq	%rbx, %rdi
	movq	8(%rsp), %rbx
	xorq	%rcx, %rdi
	movq	(%rsp), %rcx
	xorq	%rbp, %rdi
	xorq	%r10, %rbx
	movq	48(%rsp), %r10
	movq	%rbx, %rsi
        vmovshdup %ymm11, %ymm12
        vpmuldq %ymm9, %ymm11, %ymm13
        vpmuldq %ymm9, %ymm12, %ymm12
        vpmulld %ymm8, %ymm11, %ymm14
	movq	56(%rsp), %rbx
	xorq	%r8, %rsi
	xorq	%r11, %rsi
	xorq	%rcx, %rbx
	movq	64(%rsp), %r11
	movq	%rbx, %rcx
	xorq	%r10, %rsi
	rorx	$63, %r9, %r10
	movq	%r10, %rbx
	xorq	%r11, %rcx
        vmovshdup %ymm13, %ymm13
        vpblendd $0xaa, %ymm12, %ymm13, %ymm13
        vpmulld %ymm15, %ymm13, %ymm13
        vpsubd %ymm13, %ymm14, %ymm5
	movq	-8(%rsp), %r11
	rorx	$63, %rdi, %r10
	xorq	%rdx, %r10
	xorq	%rax, %rcx
	rorx	$63, %rdx, %rdx
	xorq	%rsi, %rdx
	xorq	%r11, %rcx
	rorx	$63, %rsi, %r11
	movq	-96(%rsp), %rsi
	xorq	%r9, %r11
        vpsubd %ymm6, %ymm2, %ymm11
        vpaddd %ymm6, %ymm2, %ymm2
        vmovshdup %ymm11, %ymm12
        vpmuldq %ymm9, %ymm11, %ymm13
	xorq	%rcx, %rbx
	xorq	%r11, %rbp
	rorx	$63, %rcx, %rcx
	xorq	%rdi, %rcx
	movq	%rbx, -120(%rsp)
	movq	-64(%rsp), %r9
	xorq	%rbx, %rsi
	xorq	%rcx, %r8
	rorx	$43, %r8, %r8
	xorq	%rdx, %rax
        vpmuldq %ymm9, %ymm12, %ymm12
        vpmulld %ymm8, %ymm11, %ymm14
        vmovshdup %ymm13, %ymm13
        vpblendd $0xaa, %ymm12, %ymm13, %ymm13
	xorq	%r10, %r9
	rorx	$50, %rax, %rax
	rorx	$20, %r9, %rdi
	rorx	$21, %rbp, %r9
	andn	%r9, %rdi, %rbx
	xorq	%rsi, %rbx
	movabsq	$-9223372034707259384, %rbp
	xorq	%rbp, %rbx
	movq	96(%rsp), %rbp
	movq	%rbx, 0(%rbp)
        vpmulld %ymm15, %ymm13, %ymm13
        vpsubd %ymm13, %ymm14, %ymm6
        vpsubd %ymm7, %ymm3, %ymm11
        vpaddd %ymm7, %ymm3, %ymm3
	andn	%r8, %r9, %rbx
	xorq	%rdi, %rbx
	movq	%rbx, 8(%rbp)
	andn	%rax, %r8, %rbx
	xorq	%r9, %rbx
	andn	%rsi, %rax, %r9
	andn	%rdi, %rsi, %rsi
	xorq	%rax, %rsi
	xorq	%r8, %r9
	movq	%rbx, 16(%rbp)
        vmovshdup %ymm11, %ymm12
        vpmuldq %ymm9, %ymm11, %ymm13
        vpmuldq %ymm9, %ymm12, %ymm12
        vpmulld %ymm8, %ymm11, %ymm14
	movq	48(%rsp), %rax
	movq	-120(%rsp), %rbx
	movq	%rsi, 32(%rbp)
	movq	56(%rsp), %rsi
	movq	-72(%rsp), %r8
	movq	%r9, 24(%rbp)
	movq	-48(%rsp), %r9
	xorq	%rcx, %rax
	xorq	%rdx, %rsi
	xorq	%rbx, %r8
        vmovshdup %ymm13, %ymm13
        vpblendd $0xaa, %ymm12, %ymm13, %ymm13
        vpmulld %ymm15, %ymm13, %ymm13
        vpsubd %ymm13, %ymm14, %ymm7
	rorx	$36, %rax, %rax
	rorx	$44, %rsi, %rdi
	movq	-88(%rsp), %rsi
	xorq	%r10, %r9
	rorx	$61, %r8, %r8
	andn	%r8, %rdi, %rbx
	xorq	%rax, %rbx
	rorx	$19, %r9, %r9
	movq	%rbx, 40(%rbp)
	xorq	%r11, %rsi
        vpbroadcastd 56(%r13), %ymm8
        vpbroadcastd 60(%r13), %ymm9
        vmovshdup %ymm0, %ymm12
        vpmuldq %ymm9, %ymm0, %ymm13
	andn	%r9, %r8, %rbx
	xorq	%rdi, %rbx
	rorx	$3, %rsi, %rsi
	movq	%rbx, 48(%rbp)
	andn	%rsi, %r9, %rbx
	xorq	%r8, %rbx
	andn	%rax, %rsi, %r8
	andn	%rdi, %rax, %rax
	xorq	%rsi, %rax
	xorq	%r9, %r8
        vpmuldq %ymm9, %ymm12, %ymm12
        vpmulld %ymm8, %ymm0, %ymm14
        vmovshdup %ymm13, %ymm13
        vpblendd $0xaa, %ymm12, %ymm13, %ymm13
	movq	-32(%rsp), %rsi
	movq	-8(%rsp), %r9
	movq	%rax, 72(%rbp)
	movq	-80(%rsp), %rax
	movq	%rbx, 56(%rbp)
	xorq	%r11, %rsi
	movq	-120(%rsp), %rbx
	movq	%r8, 64(%rbp)
	xorq	%rdx, %r9
	rorx	$58, %rsi, %rdi
        vpmulld %ymm15, %ymm13, %ymm13
        vpsubd %ymm13, %ymm14, %ymm0
        vmovshdup %ymm1, %ymm12
        vpmuldq %ymm9, %ymm1, %ymm13
	movq	-16(%rsp), %rsi
	xorq	%r10, %rax
	rorx	$56, %r9, %r9
	rorx	$63, %rax, %rax
	xorq	%rcx, %rsi
	rorx	$39, %rsi, %r8
	movq	24(%rsp), %rsi
	xorq	%rbx, %rsi
	andn	%r8, %rdi, %rbx
	xorq	%rax, %rbx
        vpmuldq %ymm9, %ymm12, %ymm12
        vpmulld %ymm8, %ymm1, %ymm14
        vmovshdup %ymm13, %ymm13
        vpblendd $0xaa, %ymm12, %ymm13, %ymm13
	movq	%rbx, 80(%rbp)
	andn	%r9, %r8, %rbx
	xorq	%rdi, %rbx
	rorx	$46, %rsi, %rsi
	movq	%rbx, 88(%rbp)
	andn	%rsi, %r9, %rbx
	xorq	%r8, %rbx
	andn	%rax, %rsi, %r8
	andn	%rdi, %rax, %rax
	xorq	%r9, %r8
        vpmulld %ymm15, %ymm13, %ymm13
        vpsubd %ymm13, %ymm14, %ymm1
        vmovshdup %ymm2, %ymm12
        vpmuldq %ymm9, %ymm2, %ymm13
	xorq	%rsi, %rax
	movq	%rbx, 96(%rbp)
	movq	-112(%rsp), %rdi
	movq	-120(%rsp), %rbx
	movq	%r8, 104(%rbp)
	movq	%rax, 112(%rbp)
	movq	64(%rsp), %rax
	movq	-40(%rsp), %r9
	movq	-24(%rsp), %r8
	xorq	%rbx, %rdi
        vpmuldq %ymm9, %ymm12, %ymm12
        vpmulld %ymm8, %ymm2, %ymm14
        vmovshdup %ymm13, %ymm13
        vpblendd $0xaa, %ymm12, %ymm13, %ymm13
	movq	-56(%rsp), %rsi
	xorq	%rdx, %rax
	rorx	$28, %rdi, %rdi
	xorq	%r10, %r9
	rorx	$37, %rax, %rax
	xorq	%r11, %r8
	rorx	$54, %r9, %r9
	xorq	%rcx, %rsi
	andn	%r9, %rdi, %rbx
	xorq	%rax, %rbx
        vpmulld %ymm15, %ymm13, %ymm13
        vpsubd %ymm13, %ymm14, %ymm2
        vmovshdup %ymm3, %ymm12
        vpmuldq %ymm9, %ymm3, %ymm13
	movq	%rbx, 120(%rbp)
	rorx	$49, %r8, %r8
	andn	%r8, %r9, %rbx
	xorq	%rdi, %rbx
	movq	%rbx, 128(%rbp)
	rorx	$8, %rsi, %rsi
	andn	%rsi, %r8, %rbx
	xorq	%r9, %rbx
	andn	%rax, %rsi, %r9
	andn	%rdi, %rax, %rax
        vpmuldq %ymm9, %ymm12, %ymm12
        vpmulld %ymm8, %ymm3, %ymm14
        vmovshdup %ymm13, %ymm13
        vpblendd $0xaa, %ymm12, %ymm13, %ymm13
	movq	(%rsp), %rdi
	xorq	%rsi, %rax
	movq	%rax, 152(%rbp)
	movq	-104(%rsp), %rsi
	xorq	%r8, %r9
	movq	16(%rsp), %rax
	movq	8(%rsp), %r8
	xorq	%rdx, %rdi
	movq	%rbx, 136(%rbp)
	movq	-120(%rsp), %rdx
        vpmulld %ymm15, %ymm13, %ymm13
        vpsubd %ymm13, %ymm14, %ymm3
        vmovdqa %ymm0, 0(%r14,%r12)
        vmovdqa %ymm1, 128(%r14,%r12)
	rorx	$25, %rdi, %rdi
	movq	%r9, 144(%rbp)
	xorq	%r8, %rcx
	xorq	%r11, %rax
	xorq	%rdx, %rsi
	movq	32(%rsp), %rdx
	rorx	$2, %rax, %rax
	rorx	$9, %rcx, %rcx
	andn	%rdi, %rcx, %r8
	xorq	%rax, %r8
        vmovdqa %ymm2, 256(%r14,%r12)
        vmovdqa %ymm3, 384(%r14,%r12)
        vmovdqa %ymm4, 512(%r14,%r12)
        vmovdqa %ymm5, 640(%r14,%r12)
	rorx	$23, %rsi, %rsi
	movq	%r8, 160(%rbp)
	xorq	%r10, %rdx
	andn	%rsi, %rdi, %r8
	xorq	%rcx, %r8
	movq	%r8, 168(%rbp)
	rorx	$62, %rdx, %rdx
	andn	%rdx, %rsi, %r8
	xorq	%r8, %rdi
	movq	%rdi, 176(%rbp)
        vmovdqa %ymm6, 768(%r14,%r12)
        vmovdqa %ymm7, 896(%r14,%r12)
        addq $32, %r12
	andn	%rax, %rdx, %rdi
	andn	%rcx, %rax, %rax
	xorq	%rdi, %rsi
	xorq	%rdx, %rax
	movq	%rsi, 184(%rbp)
	movq	%rax, 192(%rbp)
	addq	$104, %rsp
	popq	%rbx
	popq	%rbp
        popq %r15
        popq %r14
        popq %r13
        popq %r12
        vzeroupper
        ret
.section .note.GNU-stack,"",%progbits
