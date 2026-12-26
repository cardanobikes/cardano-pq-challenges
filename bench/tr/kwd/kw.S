.text
.balign 16
.global kw12
kw12:
        pushq %rbx
        pushq %rbp
        pushq %r12
        pushq %r13
        pushq %r14
        pushq %r15
        movq %rsp, %rax
        andq $-32, %rsp
        subq $1696, %rsp
        movq %rax, 1664(%rsp)
        movq %rdi, 1672(%rsp)
        leaq 1152(%rsi), %rax
        movq %rax, 1680(%rsp)
        vmovdqa 0(%rdx), %ymm0
        vmovdqa %ymm0, 1312(%rsp)
        vmovdqa 32(%rdx), %ymm0
        vmovdqa %ymm0, 1344(%rsp)
        vmovdqa 64(%rdx), %ymm0
        vmovdqa %ymm0, 1376(%rsp)
        vmovdqa 96(%rdx), %ymm0
        vmovdqa %ymm0, 1408(%rsp)
        leaq 96(%rcx), %r14
        leaq 1536(%rsp), %r15
        vmovdqa 0(%rdi), %ymm12
        vmovdqa 32(%rdi), %ymm13
        vmovdqa 64(%rdi), %ymm1
        vmovdqa 96(%rdi), %ymm2
        vmovdqa 128(%rdi), %ymm3
        vmovdqa 160(%rdi), %ymm8
        vmovdqa 192(%rdi), %ymm9
        vmovdqa 224(%rdi), %ymm10
        vmovdqa 256(%rdi), %ymm11
        vmovdqa 288(%rdi), %ymm0
        vmovdqa 320(%rdi), %ymm14
        vmovdqa 512(%rdi), %ymm6
        vmovdqa %ymm12, 608(%rsp)
        vmovdqa %ymm13, 640(%rsp)
        vmovdqa %ymm1, 672(%rsp)
        vmovdqa %ymm2, 704(%rsp)
        vmovdqa %ymm3, 736(%rsp)
        vmovdqa %ymm8, 768(%rsp)
        vmovdqa %ymm9, 800(%rsp)
        vmovdqa %ymm10, 832(%rsp)
        vmovdqa %ymm11, 864(%rsp)
        vmovdqa %ymm0, 896(%rsp)
        vmovdqa %ymm6, 1120(%rsp)
        vpxor %ymm8, %ymm12, %ymm12
        vpxor %ymm9, %ymm13, %ymm13
        vpxor %ymm10, %ymm1, %ymm1
        vpxor %ymm11, %ymm2, %ymm2
        vpxor %ymm0, %ymm3, %ymm3
        vpxor %ymm14, %ymm12, %ymm12
        vpxor %ymm6, %ymm13, %ymm13
        vpxor %ymm7, %ymm7, %ymm7
        vpxor %ymm15, %ymm15, %ymm15
        vpxor %ymm6, %ymm6, %ymm6
        vpxor %ymm5, %ymm5, %ymm5
        vpxor %ymm4, %ymm4, %ymm4
        vmovdqa %ymm7, 1024(%rsp)
        vmovdqa %ymm7, 1056(%rsp)
        vmovdqa %ymm7, 1088(%rsp)
        vmovdqa %ymm7, 1152(%rsp)
        vmovdqa %ymm7, 1216(%rsp)
        vmovdqa %ymm7, 1280(%rsp)
        vpsrlq $63, %ymm13, %ymm11
        vpaddq %ymm13, %ymm13, %ymm8
        vpaddq %ymm2, %ymm2, %ymm10
        vpaddq %ymm1, %ymm1, %ymm9
        vpaddq %ymm3, %ymm3, %ymm0
        vpor %ymm11, %ymm8, %ymm8
        vpsrlq $63, %ymm1, %ymm11
        vpor %ymm11, %ymm9, %ymm9
        vpsrlq $63, %ymm2, %ymm11
        vpxor %ymm12, %ymm9, %ymm9
        vpxor %ymm3, %ymm8, %ymm8
        vpor %ymm11, %ymm10, %ymm10
        vpsrlq $63, %ymm3, %ymm11
        vpor %ymm0, %ymm11, %ymm0
        vpsrlq $63, %ymm12, %ymm11
        vpaddq %ymm12, %ymm12, %ymm12
        vpxor %ymm13, %ymm10, %ymm10
        vpor %ymm11, %ymm12, %ymm11
        vpxor %ymm2, %ymm11, %ymm11
        vpxor %ymm1, %ymm0, %ymm0
        vpxor %ymm12, %ymm12, %ymm12
        vpxor %ymm13, %ymm13, %ymm13
Lp_kw12:
        vpxor %ymm0, %ymm12, %ymm1
        vpxor %ymm6, %ymm11, %ymm3
        vpxor %ymm4, %ymm10, %ymm6
        movq -96(%r14), %rax
        vpsrlq $7, %ymm1, %ymm4
        vpsllq $57, %ymm1, %ymm1
        movq -88(%r14), %rbx
        vpxor 608(%rsp), %ymm8, %ymm2
        vpor %ymm1, %ymm4, %ymm1
        movq -80(%r14), %rcx
        vpsrlq $14, %ymm3, %ymm4
        vpsllq $50, %ymm3, %ymm3
        movq -72(%r14), %rdx
        vpor %ymm4, %ymm3, %ymm3
        vpsrlq $28, %ymm2, %ymm4
        movq -64(%r14), %rdi
        vpsllq $36, %ymm2, %ymm2
        vpor %ymm4, %ymm2, %ymm2
        xorq -56(%r14), %rax
        vpxor 800(%rsp), %ymm9, %ymm12
        vpandn %ymm2, %ymm3, %ymm4
        vpxor %ymm1, %ymm4, %ymm4
        xorq -48(%r14), %rbx
        vmovdqa %ymm4, 96(%rsp)
        vpshufb 1344(%rsp), %ymm12, %ymm4
        xorq -40(%r14), %rcx
        vpandn %ymm4, %ymm2, %ymm12
        vpxor %ymm3, %ymm12, %ymm12
        xorq -32(%r14), %rdx
        vmovdqa %ymm12, 192(%rsp)
        vpsrlq $49, %ymm6, %ymm12
        xorq -24(%r14), %rdi
        vpsllq $15, %ymm6, %ymm6
        vpor %ymm6, %ymm12, %ymm6
        xorq -16(%r14), %rax
        vpandn %ymm6, %ymm4, %ymm12
        vpxor %ymm2, %ymm12, %ymm2
        xorq -8(%r14), %rbx
        vpxor 0(%rsi), %ymm2, %ymm12
        vpandn %ymm1, %ymm6, %ymm2
        xorq 0(%r14), %rcx
        vpandn %ymm3, %ymm1, %ymm1
        vpxor %ymm4, %ymm2, %ymm2
        vpxor 896(%rsp), %ymm11, %ymm4
        xorq 8(%r14), %rdx
        vpxor %ymm1, %ymm6, %ymm3
        vpxor %ymm8, %ymm14, %ymm1
        xorq 16(%r14), %rdi
        vpxor %ymm7, %ymm10, %ymm6
        vpxor 1120(%rsp), %ymm9, %ymm7
        xorq 24(%r14), %rax
        vmovdqa %ymm3, 448(%rsp)
        vpshufb 1408(%rsp), %ymm4, %ymm3
        xorq 32(%r14), %rbx
        vpsrlq $25, %ymm1, %ymm4
        vpsllq $39, %ymm1, %ymm1
        xorq 40(%r14), %rcx
        vpor %ymm1, %ymm4, %ymm1
        vpsrlq $47, %ymm7, %ymm4
        xorq 48(%r14), %rdx
        vpsllq $17, %ymm7, %ymm7
        vpor %ymm4, %ymm7, %ymm7
        vpandn %ymm7, %ymm1, %ymm4
        xorq 56(%r14), %rdi
        vmovdqa %ymm2, 288(%rsp)
        vpxor %ymm4, %ymm3, %ymm4
        xorq 64(%r14), %rax
        vmovdqa %ymm4, 32(%rsp)
        vpxor %ymm4, %ymm2, %ymm4
        xorq 72(%r14), %rbx
        vpsrlq $31, %ymm6, %ymm2
        vpsllq $33, %ymm6, %ymm6
        xorq 80(%r14), %rcx
        vpor %ymm2, %ymm6, %ymm2
        vpxor 704(%rsp), %ymm0, %ymm6
        xorq 88(%r14), %rdx
        vpandn %ymm2, %ymm7, %ymm14
        vpxor %ymm1, %ymm14, %ymm14
        xorq 96(%r14), %rdi
        vmovdqa %ymm14, 320(%rsp)
        vpandn %ymm6, %ymm2, %ymm14
        rorxq $63, %rbx, %r8
        vpxor %ymm7, %ymm14, %ymm14
        vpandn %ymm3, %ymm6, %ymm7
        vpandn %ymm1, %ymm3, %ymm3
        xorq %rdi, %r8
        vmovdqa %ymm12, 0(%rsp)
        vpxor %ymm6, %ymm3, %ymm1
        rorxq $63, %rcx, %r9
        vpxor %ymm0, %ymm15, %ymm3
        vmovdqa %ymm1, 224(%rsp)
        xorq %rax, %r9
        vpxor %ymm1, %ymm12, %ymm6
        vpxor 736(%rsp), %ymm11, %ymm1
        rorxq $63, %rdx, %r10
        vpsrlq $36, %ymm3, %ymm12
        vpsllq $28, %ymm3, %ymm3
        xorq %rbx, %r10
        vpxor %ymm5, %ymm9, %ymm15
        vpor %ymm3, %ymm12, %ymm12
        rorxq $63, %rdi, %r11
        vpsrlq $1, %ymm1, %ymm3
        vpsllq $63, %ymm1, %ymm1
        xorq %rcx, %r11
        vpxor %ymm2, %ymm7, %ymm2
        vpxor 768(%rsp), %ymm8, %ymm7
        vpxor 1152(%rsp), %ymm10, %ymm5
        rorxq $63, %rax, %r12
        vpor %ymm1, %ymm3, %ymm3
        vpsrlq $18, %ymm15, %ymm1
        xorq %rdx, %r12
        vpsllq $46, %ymm15, %ymm15
        vpshufb 1312(%rsp), %ymm7, %ymm7
        movq -96(%r14), %rax
        vpor %ymm1, %ymm15, %ymm1
        vpsrlq $13, %ymm5, %ymm15
        xorq %r8, %rax
        vpsllq $51, %ymm5, %ymm5
        vpor %ymm5, %ymm15, %ymm5
        movq -48(%r14), %rbx
        vpandn %ymm7, %ymm3, %ymm15
        vmovdqa %ymm2, 128(%rsp)
        xorq %r9, %rbx
        vpxor %ymm12, %ymm15, %ymm15
        vmovdqa %ymm15, 384(%rsp)
        vpxor %ymm2, %ymm15, %ymm15
        rorxq $20, %rbx, %rbx
        vpandn %ymm1, %ymm7, %ymm2
        vpxor %ymm2, %ymm3, %ymm2
        movq 0(%r14), %rcx
        vmovdqa %ymm2, 544(%rsp)
        vpxor %ymm2, %ymm6, %ymm2
        xorq %r10, %rcx
        vpandn %ymm5, %ymm1, %ymm6
        vpxor %ymm7, %ymm6, %ymm6
        rorxq $21, %rcx, %rcx
        vpandn %ymm12, %ymm5, %ymm7
        vpxor %ymm1, %ymm7, %ymm7
        movq 48(%r14), %rdx
        vpandn %ymm3, %ymm12, %ymm1
        vmovdqa %ymm14, 480(%rsp)
        xorq %r11, %rdx
        vpxor %ymm1, %ymm5, %ymm12
        vpxor %ymm12, %ymm14, %ymm3
        rorxq $43, %rdx, %rdx
        vpxor %ymm13, %ymm8, %ymm14
        vpxor 1216(%rsp), %ymm11, %ymm13
        vpxor 640(%rsp), %ymm9, %ymm5
        movq 96(%r14), %rdi
        vpsrlq $20, %ymm13, %ymm1
        vpsllq $44, %ymm13, %ymm13
        xorq %r12, %rdi
        vmovdqa %ymm7, 256(%rsp)
        vpor %ymm1, %ymm13, %ymm13
        rorxq $50, %rdi, %rdi
        vpsrlq $10, %ymm14, %ymm1
        vpsllq $54, %ymm14, %ymm14
        andnq %rcx, %rbx, %rbp
        vpxor 832(%rsp), %ymm10, %ymm7
        vpor %ymm1, %ymm14, %ymm1
        xorq %rax, %rbp
        vpsrlq $27, %ymm5, %ymm14
        vpsllq $37, %ymm5, %ymm5
        xorq 64(%rsi), %rbp
        vmovdqa %ymm6, 160(%rsp)
        vpxor %ymm6, %ymm4, %ymm6
        vpxor 1024(%rsp), %ymm0, %ymm4
        movq %rbp, -96(%r15)
        vpor %ymm5, %ymm14, %ymm5
        vpsrlq $22, %ymm7, %ymm14
        andnq %rdx, %rcx, %r13
        vpsllq $42, %ymm7, %ymm7
        vpor %ymm7, %ymm14, %ymm7
        xorq %rbx, %r13
        vpsrlq $3, %ymm4, %ymm14
        vpsllq $61, %ymm4, %ymm4
        movq %r13, -88(%r15)
        vpor %ymm4, %ymm14, %ymm4
        vpandn %ymm5, %ymm1, %ymm14
        andnq %rdi, %rdx, %rbp
        vpxor %ymm13, %ymm14, %ymm14
        vmovdqa %ymm14, 352(%rsp)
        xorq %rcx, %rbp
        vpxor %ymm3, %ymm14, %ymm3
        vpandn %ymm7, %ymm5, %ymm14
        movq %rbp, -80(%r15)
        vpxor %ymm1, %ymm14, %ymm14
        vpxor 672(%rsp), %ymm10, %ymm10
        vmovdqa %ymm14, 512(%rsp)
        andnq %rax, %rdi, %r13
        vpxor %ymm14, %ymm15, %ymm15
        vpandn %ymm4, %ymm7, %ymm14
        xorq %rdx, %r13
        vpxor 864(%rsp), %ymm0, %ymm0
        vpxor %ymm5, %ymm14, %ymm14
        movq %r13, -72(%r15)
        vpandn %ymm13, %ymm4, %ymm5
        vpandn %ymm1, %ymm13, %ymm13
        andnq %rbx, %rax, %rbp
        vpxor 192(%rsp), %ymm15, %ymm1
        vpxor 1056(%rsp), %ymm11, %ymm15
        xorq %rdi, %rbp
        vpxor 1088(%rsp), %ymm8, %ymm11
        vpsllq $34, %ymm10, %ymm8
        movq %rbp, -64(%r15)
        vpxor %ymm4, %ymm13, %ymm4
        vpxor 1280(%rsp), %ymm9, %ymm13
        movq -72(%r14), %rax
        vpsrlq $30, %ymm10, %ymm9
        vpor %ymm9, %ymm8, %ymm10
        vpsrlq $37, %ymm0, %ymm8
        xorq %r11, %rax
        vpsllq $27, %ymm0, %ymm0
        vpor %ymm0, %ymm8, %ymm9
        rorxq $36, %rax, %rax
        vpsllq $11, %ymm15, %ymm8
        vpsrlq $53, %ymm15, %ymm0
        movq -24(%r14), %rbx
        vpor %ymm0, %ymm8, %ymm15
        vpsrlq $51, %ymm11, %ymm8
        xorq %r12, %rbx
        vpsllq $13, %ymm11, %ymm0
        vpxor %ymm7, %ymm5, %ymm5
        rorxq $44, %rbx, %rbx
        vpor %ymm0, %ymm8, %ymm0
        vpsrlq $26, %ymm13, %ymm8
        movq -16(%r14), %rcx
        vpsllq $38, %ymm13, %ymm13
        vpxor %ymm5, %ymm6, %ymm7
        vpor %ymm8, %ymm13, %ymm11
        xorq %r8, %rcx
        vpandn %ymm0, %ymm15, %ymm8
        vpxor %ymm9, %ymm8, %ymm8
        rorxq $61, %rcx, %rcx
        vpandn %ymm15, %ymm9, %ymm13
        vmovdqa %ymm8, 576(%rsp)
        movq 32(%r14), %rdx
        vpxor %ymm7, %ymm8, %ymm8
        vpandn %ymm11, %ymm0, %ymm7
        xorq %r9, %rdx
        vpxor 96(%rsp), %ymm3, %ymm6
        vpxor %ymm7, %ymm15, %ymm7
        rorxq $19, %rdx, %rdx
        vpandn %ymm10, %ymm11, %ymm15
        vpxor %ymm0, %ymm15, %ymm15
        movq 80(%r14), %rdi
        vpxor 448(%rsp), %ymm4, %ymm3
        vpxor %ymm6, %ymm15, %ymm0
        xorq %r10, %rdi
        vpxor %ymm2, %ymm14, %ymm2
        vpxor %ymm10, %ymm13, %ymm13
        vpandn %ymm9, %ymm10, %ymm6
        rorxq $3, %rdi, %rdi
        vpaddq %ymm0, %ymm0, %ymm10
        vpsrlq $63, %ymm0, %ymm9
        andnq %rcx, %rbx, %rbp
        vpxor 320(%rsp), %ymm3, %ymm3
        vpxor %ymm2, %ymm13, %ymm2
        xorq %rax, %rbp
        vpxor %ymm6, %ymm11, %ymm6
        vpor %ymm9, %ymm10, %ymm11
        movq %rbp, -56(%r15)
        vpxor 256(%rsp), %ymm3, %ymm3
        vpaddq %ymm2, %ymm2, %ymm9
        andnq %rdx, %rcx, %r13
        vpxor %ymm8, %ymm11, %ymm10
        vpsrlq $63, %ymm2, %ymm11
        xorq %rbx, %r13
        vpxor %ymm7, %ymm3, %ymm3
        vpor %ymm11, %ymm9, %ymm11
        vpsrlq $63, %ymm3, %ymm9
        movq %r13, -48(%r15)
        vpxor %ymm0, %ymm11, %ymm11
        vpaddq %ymm3, %ymm3, %ymm0
        andnq %rdi, %rdx, %rbp
        vpxor %ymm1, %ymm6, %ymm1
        vpor %ymm0, %ymm9, %ymm9
        xorq %rcx, %rbp
        vpaddq %ymm1, %ymm1, %ymm0
        vpxor %ymm2, %ymm9, %ymm9
        movq %rbp, -40(%r15)
        vpsrlq $63, %ymm1, %ymm2
        vpor %ymm0, %ymm2, %ymm0
        andnq %rax, %rdi, %r13
        vpsrlq $63, %ymm8, %ymm2
        vpxor %ymm0, %ymm3, %ymm0
        xorq %rdx, %r13
        vpaddq %ymm8, %ymm8, %ymm3
        vpor %ymm2, %ymm3, %ymm2
        movq %r13, -32(%r15)
        vpxor %ymm1, %ymm2, %ymm8
        vpxor %ymm0, %ymm12, %ymm3
        vpxor %ymm6, %ymm11, %ymm6
        andnq %rbx, %rax, %rbp
        vpsrlq $63, %ymm3, %ymm12
        vpaddq %ymm3, %ymm3, %ymm3
        xorq %rdi, %rbp
        vpxor %ymm4, %ymm10, %ymm2
        vpxor 0(%rsp), %ymm8, %ymm4
        movq %rbp, -24(%r15)
        vpor %ymm3, %ymm12, %ymm3
        vpsrlq $6, %ymm6, %ymm12
        movq -88(%r14), %rax
        vpsllq $58, %ymm6, %ymm6
        vpor %ymm6, %ymm12, %ymm6
        xorq %r9, %rax
        vpsrlq $20, %ymm4, %ymm12
        vpsllq $44, %ymm4, %ymm4
        rorxq $63, %rax, %rax
        vpor %ymm4, %ymm12, %ymm12
        vpxor 32(%rsp), %ymm9, %ymm1
        movq -40(%r14), %rbx
        vpandn %ymm12, %ymm6, %ymm4
        vpxor %ymm3, %ymm4, %ymm4
        vmovdqa %ymm4, 704(%rsp)
        xorq %r10, %rbx
        vpshufb 1376(%rsp), %ymm1, %ymm4
        vpandn %ymm4, %ymm12, %ymm1
        rorxq $58, %rbx, %rbx
        vpxor %ymm1, %ymm6, %ymm1
        vpandn %ymm6, %ymm3, %ymm6
        movq 8(%r14), %rcx
        vmovdqa %ymm1, 736(%rsp)
        vpsrlq $41, %ymm2, %ymm1
        xorq %r11, %rcx
        vpsllq $23, %ymm2, %ymm2
        vpor %ymm1, %ymm2, %ymm1
        rorxq $39, %rcx, %rcx
        vpandn %ymm1, %ymm4, %ymm2
        vpxor %ymm1, %ymm6, %ymm6
        movq 56(%r14), %rdx
        vpxor %ymm2, %ymm12, %ymm12
        vpandn %ymm3, %ymm1, %ymm2
        vmovdqa %ymm6, 672(%rsp)
        xorq %r12, %rdx
        vpxor %ymm8, %ymm14, %ymm6
        vpxor 160(%rsp), %ymm9, %ymm1
        rorxq $56, %rdx, %rdx
        vpxor %ymm4, %ymm2, %ymm2
        vpsrlq $17, %ymm6, %ymm4
        movq 64(%r14), %rdi
        vpsllq $47, %ymm6, %ymm6
        vpor %ymm4, %ymm6, %ymm6
        xorq %r8, %rdi
        vpsrlq $39, %ymm1, %ymm4
        vpsllq $25, %ymm1, %ymm1
        rorxq $46, %rdi, %rdi
        vpxor %ymm7, %ymm10, %ymm3
        vpor %ymm1, %ymm4, %ymm4
        andnq %rcx, %rbx, %rbp
        vpxor 128(%rsp), %ymm11, %ymm7
        vpandn %ymm4, %ymm6, %ymm1
        xorq %rax, %rbp
        vmovdqa %ymm2, 640(%rsp)
        vpxor %ymm1, %ymm7, %ymm1
        vmovdqa %ymm1, 800(%rsp)
        movq %rbp, -16(%r15)
        vpxor %ymm1, %ymm2, %ymm2
        vpsrlq $23, %ymm3, %ymm1
        andnq %rdx, %rcx, %r13
        vpsllq $41, %ymm3, %ymm3
        vpxor 96(%rsp), %ymm0, %ymm14
        xorq %rbx, %r13
        vpor %ymm1, %ymm3, %ymm1
        vpandn %ymm1, %ymm4, %ymm3
        movq %r13, -8(%r15)
        vpshufb 1312(%rsp), %ymm14, %ymm14
        vpxor %ymm6, %ymm3, %ymm3
        andnq %rdi, %rdx, %rbp
        vpandn %ymm6, %ymm7, %ymm6
        vpxor 32(%rsi), %ymm12, %ymm12
        xorq %rcx, %rbp
        vmovdqa %ymm3, 832(%rsp)
        vpandn %ymm14, %ymm1, %ymm3
        vpxor %ymm6, %ymm14, %ymm6
        movq %rbp, 0(%r15)
        vpxor %ymm4, %ymm3, %ymm4
        vpandn %ymm7, %ymm14, %ymm3
        andnq %rax, %rdi, %r13
        vmovdqa %ymm6, 768(%rsp)
        vpxor %ymm6, %ymm12, %ymm7
        xorq %rdx, %r13
        vpxor %ymm0, %ymm15, %ymm6
        vpxor 192(%rsp), %ymm11, %ymm15
        movq %r13, 8(%r15)
        vpxor %ymm5, %ymm9, %ymm14
        vpsrlq $28, %ymm6, %ymm5
        andnq %rbx, %rax, %rbp
        vpsllq $36, %ymm6, %ymm6
        vpxor %ymm1, %ymm3, %ymm3
        xorq %rdi, %rbp
        vpxor 224(%rsp), %ymm8, %ymm1
        vpor %ymm5, %ymm6, %ymm6
        movq %rbp, 16(%r15)
        vpsrlq $57, %ymm15, %ymm5
        vpsllq $7, %ymm15, %ymm15
        vmovdqa %ymm12, 608(%rsp)
        movq -64(%r14), %rax
        vpxor 256(%rsp), %ymm10, %ymm12
        vpor %ymm5, %ymm15, %ymm15
        xorq %r12, %rax
        vpshufb 1344(%rsp), %ymm1, %ymm5
        vpsrlq $10, %ymm14, %ymm1
        rorxq $37, %rax, %rax
        vpsllq $54, %ymm14, %ymm14
        vpor %ymm1, %ymm14, %ymm1
        movq -56(%r14), %rbx
        vpsrlq $5, %ymm12, %ymm14
        vpsllq $59, %ymm12, %ymm12
        xorq %r8, %rbx
        vpor %ymm12, %ymm14, %ymm12
        vpandn %ymm5, %ymm15, %ymm14
        rorxq $28, %rbx, %rbx
        vmovdqa %ymm3, 896(%rsp)
        vpxor %ymm6, %ymm14, %ymm14
        movq -8(%r14), %rcx
        vmovdqa %ymm14, 1216(%rsp)
        vpxor %ymm3, %ymm14, %ymm14
        vpandn %ymm1, %ymm5, %ymm3
        xorq %r9, %rcx
        vpxor %ymm3, %ymm15, %ymm3
        vpxor %ymm3, %ymm7, %ymm7
        rorxq $54, %rcx, %rcx
        vmovdqa %ymm3, 1088(%rsp)
        vpandn %ymm12, %ymm1, %ymm3
        movq 40(%r14), %rdx
        vpxor %ymm5, %ymm3, %ymm5
        vpandn %ymm6, %ymm12, %ymm3
        xorq %r10, %rdx
        vpxor %ymm1, %ymm3, %ymm1
        vmovdqa %ymm1, 1152(%rsp)
        rorxq $49, %rdx, %rdx
        vpandn %ymm15, %ymm6, %ymm1
        vpxor 384(%rsp), %ymm11, %ymm6
        movq 88(%r14), %rdi
        vpxor %ymm1, %ymm12, %ymm12
        vpxor %ymm13, %ymm8, %ymm1
        vpsrlq $12, %ymm6, %ymm13
        xorq %r11, %rdi
        vpsllq $52, %ymm6, %ymm6
        vpxor 288(%rsp), %ymm9, %ymm15
        rorxq $8, %rdi, %rdi
        vpor %ymm6, %ymm13, %ymm13
        vpsrlq $2, %ymm1, %ymm6
        andnq %rcx, %rbx, %rbp
        vpsllq $62, %ymm1, %ymm1
        vpxor %ymm5, %ymm2, %ymm2
        xorq %rax, %rbp
        vmovdqa %ymm5, 1120(%rsp)
        vpxor 320(%rsp), %ymm10, %ymm5
        movq %rbp, 24(%r15)
        vpor %ymm1, %ymm6, %ymm6
        vpsrlq $19, %ymm15, %ymm1
        andnq %rdx, %rcx, %r13
        vpsllq $45, %ymm15, %ymm15
        vmovdqa %ymm4, 864(%rsp)
        xorq %rbx, %r13
        vpxor %ymm4, %ymm12, %ymm3
        vpxor 352(%rsp), %ymm0, %ymm4
        vpor %ymm1, %ymm15, %ymm1
        movq %r13, 32(%r15)
        vpsrlq $14, %ymm5, %ymm15
        vpsllq $50, %ymm5, %ymm5
        andnq %rdi, %rdx, %rbp
        vpor %ymm5, %ymm15, %ymm5
        vpsrlq $59, %ymm4, %ymm15
        xorq %rcx, %rbp
        vpsllq $5, %ymm4, %ymm4
        vpor %ymm4, %ymm15, %ymm4
        movq %rbp, 40(%r15)
        vpandn %ymm1, %ymm6, %ymm15
        vpxor %ymm13, %ymm15, %ymm15
        andnq %rax, %rdi, %r13
        vmovdqa %ymm15, 1024(%rsp)
        vpxor %ymm3, %ymm15, %ymm15
        xorq %rdx, %r13
        vpandn %ymm5, %ymm1, %ymm3
        vpxor %ymm6, %ymm3, %ymm3
        vmovdqa %ymm3, 1056(%rsp)
        movq %r13, 48(%r15)
        vpxor %ymm3, %ymm14, %ymm3
        vpandn %ymm4, %ymm5, %ymm14
        andnq %rbx, %rax, %rbp
        vpxor %ymm1, %ymm14, %ymm14
        vpandn %ymm13, %ymm4, %ymm1
        xorq %rdi, %rbp
        vpxor %ymm1, %ymm5, %ymm5
        vpxor %ymm5, %ymm2, %ymm1
        movq %rbp, 56(%r15)
        vpandn %ymm6, %ymm13, %ymm2
        vpxor 448(%rsp), %ymm10, %ymm10
        movq -80(%r14), %rax
        vpxor %ymm4, %ymm2, %ymm4
        vpxor 480(%rsp), %ymm0, %ymm0
        xorq %r10, %rax
        vpxor 672(%rsp), %ymm4, %ymm13
        vpxor 704(%rsp), %ymm15, %ymm2
        rorxq $2, %rax, %rax
        vpxor 832(%rsp), %ymm13, %ymm15
        vpxor 512(%rsp), %ymm11, %ymm13
        vpsrlq $22, %ymm10, %ymm11
        movq -32(%r14), %rbx
        vpsllq $42, %ymm10, %ymm10
        vpxor 576(%rsp), %ymm9, %ymm9
        xorq %r11, %rbx
        vpxor 544(%rsp), %ymm8, %ymm6
        vpsllq $35, %ymm0, %ymm8
        rorxq $9, %rbx, %rbx
        vpor %ymm11, %ymm10, %ymm11
        vpsrlq $29, %ymm0, %ymm10
        movq 16(%r14), %rcx
        vpsrlq $45, %ymm13, %ymm0
        vpsllq $19, %ymm13, %ymm13
        xorq %r12, %rcx
        vpor %ymm10, %ymm8, %ymm8
        vpsrlq $43, %ymm6, %ymm10
        rorxq $25, %rcx, %rcx
        vpsllq $21, %ymm6, %ymm6
        vpor %ymm0, %ymm13, %ymm0
        movq 24(%r14), %rdx
        vpsrlq $18, %ymm9, %ymm13
        vpsllq $46, %ymm9, %ymm9
        vpor %ymm6, %ymm10, %ymm6
        xorq %r8, %rdx
        vpor %ymm13, %ymm9, %ymm10
        vpandn %ymm0, %ymm8, %ymm13
        rorxq $23, %rdx, %rdx
        vpxor %ymm7, %ymm14, %ymm7
        vpxor %ymm11, %ymm13, %ymm13
        movq 72(%r14), %rdi
        vpxor %ymm7, %ymm13, %ymm9
        vpandn %ymm6, %ymm0, %ymm7
        xorq %r9, %rdi
        vpxor %ymm7, %ymm8, %ymm7
        vpxor 1152(%rsp), %ymm15, %ymm15
        rorxq $62, %rdi, %rdi
        vpxor %ymm1, %ymm7, %ymm1
        vmovdqa %ymm7, 1280(%rsp)
        andnq %rcx, %rbx, %rbp
        vpandn %ymm10, %ymm6, %ymm7
        vpxor %ymm0, %ymm7, %ymm7
        vpxor %ymm7, %ymm15, %ymm0
        xorq %rax, %rbp
        vpandn %ymm11, %ymm10, %ymm15
        vpandn %ymm8, %ymm11, %ymm11
        movq %rbp, 64(%r15)
        vpxor %ymm6, %ymm15, %ymm15
        vpxor 736(%rsp), %ymm3, %ymm3
        andnq %rdx, %rcx, %r13
        vpxor %ymm10, %ymm11, %ymm6
        vpxor %ymm2, %ymm15, %ymm2
        xorq %rbx, %r13
        vpxor %ymm6, %ymm3, %ymm8
        vpaddq %ymm2, %ymm2, %ymm10
        movq %r13, 72(%r15)
        vpsrlq $63, %ymm2, %ymm3
        vpsrlq $63, %ymm9, %ymm11
        andnq %rdi, %rdx, %rbp
        vpor %ymm3, %ymm10, %ymm3
        vpxor %ymm1, %ymm3, %ymm10
        xorq %rcx, %rbp
        vpaddq %ymm9, %ymm9, %ymm3
        vpor %ymm3, %ymm11, %ymm3
        vpxor %ymm2, %ymm3, %ymm11
        movq %rbp, 80(%r15)
        vpsrlq $63, %ymm0, %ymm3
        vpaddq %ymm0, %ymm0, %ymm2
        andnq %rax, %rdi, %r13
        vpor %ymm3, %ymm2, %ymm3
        vpsrlq $63, %ymm8, %ymm2
        xorq %rdx, %r13
        vpxor %ymm3, %ymm9, %ymm9
        vpaddq %ymm8, %ymm8, %ymm3
        movq %r13, 88(%r15)
        vpor %ymm2, %ymm3, %ymm2
        vpxor %ymm0, %ymm2, %ymm0
        andnq %rbx, %rax, %rbp
        vpsrlq $63, %ymm1, %ymm2
        vpaddq %ymm1, %ymm1, %ymm1
        xorq %rdi, %rbp
        vpor %ymm1, %ymm2, %ymm1
        vpxor %ymm1, %ymm8, %ymm8
        movq %rbp, 96(%r15)
        vpxor %ymm0, %ymm12, %ymm1
        vpxor %ymm6, %ymm11, %ymm3
        vpxor %ymm4, %ymm10, %ymm6
        movq -96(%r15), %rax
        vpsrlq $7, %ymm1, %ymm4
        vpsllq $57, %ymm1, %ymm1
        movq -88(%r15), %rbx
        vpxor 608(%rsp), %ymm8, %ymm2
        vpor %ymm1, %ymm4, %ymm1
        movq -80(%r15), %rcx
        vpsrlq $14, %ymm3, %ymm4
        vpsllq $50, %ymm3, %ymm3
        movq -72(%r15), %rdx
        vpor %ymm4, %ymm3, %ymm3
        vpsrlq $28, %ymm2, %ymm4
        movq -64(%r15), %rdi
        vpsllq $36, %ymm2, %ymm2
        vpor %ymm4, %ymm2, %ymm2
        xorq -56(%r15), %rax
        vpxor 800(%rsp), %ymm9, %ymm12
        vpandn %ymm2, %ymm3, %ymm4
        vpxor %ymm1, %ymm4, %ymm4
        xorq -48(%r15), %rbx
        vmovdqa %ymm4, 96(%rsp)
        vpshufb 1344(%rsp), %ymm12, %ymm4
        xorq -40(%r15), %rcx
        vpandn %ymm4, %ymm2, %ymm12
        vpxor %ymm3, %ymm12, %ymm12
        xorq -32(%r15), %rdx
        vmovdqa %ymm12, 192(%rsp)
        vpsrlq $49, %ymm6, %ymm12
        xorq -24(%r15), %rdi
        vpsllq $15, %ymm6, %ymm6
        vpor %ymm6, %ymm12, %ymm6
        xorq -16(%r15), %rax
        vpandn %ymm6, %ymm4, %ymm12
        vpxor %ymm2, %ymm12, %ymm2
        xorq -8(%r15), %rbx
        vpxor 96(%rsi), %ymm2, %ymm12
        vpandn %ymm1, %ymm6, %ymm2
        xorq 0(%r15), %rcx
        vpandn %ymm3, %ymm1, %ymm1
        vpxor %ymm4, %ymm2, %ymm2
        vpxor 896(%rsp), %ymm11, %ymm4
        xorq 8(%r15), %rdx
        vpxor %ymm1, %ymm6, %ymm3
        vpxor %ymm8, %ymm14, %ymm1
        xorq 16(%r15), %rdi
        vpxor %ymm7, %ymm10, %ymm6
        vpxor 1120(%rsp), %ymm9, %ymm7
        xorq 24(%r15), %rax
        vmovdqa %ymm3, 448(%rsp)
        vpshufb 1408(%rsp), %ymm4, %ymm3
        xorq 32(%r15), %rbx
        vpsrlq $25, %ymm1, %ymm4
        vpsllq $39, %ymm1, %ymm1
        xorq 40(%r15), %rcx
        vpor %ymm1, %ymm4, %ymm1
        vpsrlq $47, %ymm7, %ymm4
        xorq 48(%r15), %rdx
        vpsllq $17, %ymm7, %ymm7
        vpor %ymm4, %ymm7, %ymm7
        vpandn %ymm7, %ymm1, %ymm4
        xorq 56(%r15), %rdi
        vmovdqa %ymm2, 288(%rsp)
        vpxor %ymm4, %ymm3, %ymm4
        xorq 64(%r15), %rax
        vmovdqa %ymm4, 32(%rsp)
        vpxor %ymm4, %ymm2, %ymm4
        xorq 72(%r15), %rbx
        vpsrlq $31, %ymm6, %ymm2
        vpsllq $33, %ymm6, %ymm6
        xorq 80(%r15), %rcx
        vpor %ymm2, %ymm6, %ymm2
        vpxor 704(%rsp), %ymm0, %ymm6
        xorq 88(%r15), %rdx
        vpandn %ymm2, %ymm7, %ymm14
        vpxor %ymm1, %ymm14, %ymm14
        xorq 96(%r15), %rdi
        vmovdqa %ymm14, 320(%rsp)
        vpandn %ymm6, %ymm2, %ymm14
        rorxq $63, %rbx, %r8
        vpxor %ymm7, %ymm14, %ymm14
        vpandn %ymm3, %ymm6, %ymm7
        vpandn %ymm1, %ymm3, %ymm3
        xorq %rdi, %r8
        vmovdqa %ymm12, 0(%rsp)
        vpxor %ymm6, %ymm3, %ymm1
        rorxq $63, %rcx, %r9
        vpxor %ymm0, %ymm15, %ymm3
        vmovdqa %ymm1, 224(%rsp)
        xorq %rax, %r9
        vpxor %ymm1, %ymm12, %ymm6
        vpxor 736(%rsp), %ymm11, %ymm1
        rorxq $63, %rdx, %r10
        vpsrlq $36, %ymm3, %ymm12
        vpsllq $28, %ymm3, %ymm3
        xorq %rbx, %r10
        vpxor %ymm5, %ymm9, %ymm15
        vpor %ymm3, %ymm12, %ymm12
        rorxq $63, %rdi, %r11
        vpsrlq $1, %ymm1, %ymm3
        vpsllq $63, %ymm1, %ymm1
        xorq %rcx, %r11
        vpxor %ymm2, %ymm7, %ymm2
        vpxor 768(%rsp), %ymm8, %ymm7
        vpxor 1152(%rsp), %ymm10, %ymm5
        rorxq $63, %rax, %r12
        vpor %ymm1, %ymm3, %ymm3
        vpsrlq $18, %ymm15, %ymm1
        xorq %rdx, %r12
        vpsllq $46, %ymm15, %ymm15
        vpshufb 1312(%rsp), %ymm7, %ymm7
        movq -96(%r15), %rax
        vpor %ymm1, %ymm15, %ymm1
        vpsrlq $13, %ymm5, %ymm15
        xorq %r8, %rax
        vpsllq $51, %ymm5, %ymm5
        vpor %ymm5, %ymm15, %ymm5
        movq -48(%r15), %rbx
        vpandn %ymm7, %ymm3, %ymm15
        vmovdqa %ymm2, 128(%rsp)
        xorq %r9, %rbx
        vpxor %ymm12, %ymm15, %ymm15
        vmovdqa %ymm15, 384(%rsp)
        vpxor %ymm2, %ymm15, %ymm15
        rorxq $20, %rbx, %rbx
        vpandn %ymm1, %ymm7, %ymm2
        vpxor %ymm2, %ymm3, %ymm2
        movq 0(%r15), %rcx
        vmovdqa %ymm2, 544(%rsp)
        vpxor %ymm2, %ymm6, %ymm2
        xorq %r10, %rcx
        vpandn %ymm5, %ymm1, %ymm6
        vpxor %ymm7, %ymm6, %ymm6
        rorxq $21, %rcx, %rcx
        vpandn %ymm12, %ymm5, %ymm7
        vpxor %ymm1, %ymm7, %ymm7
        movq 48(%r15), %rdx
        vpandn %ymm3, %ymm12, %ymm1
        vmovdqa %ymm14, 480(%rsp)
        xorq %r11, %rdx
        vpxor %ymm1, %ymm5, %ymm12
        vpxor %ymm12, %ymm14, %ymm3
        rorxq $43, %rdx, %rdx
        vpxor %ymm13, %ymm8, %ymm14
        vpxor 1216(%rsp), %ymm11, %ymm13
        vpxor 640(%rsp), %ymm9, %ymm5
        movq 96(%r15), %rdi
        vpsrlq $20, %ymm13, %ymm1
        vpsllq $44, %ymm13, %ymm13
        xorq %r12, %rdi
        vmovdqa %ymm7, 256(%rsp)
        vpor %ymm1, %ymm13, %ymm13
        rorxq $50, %rdi, %rdi
        vpsrlq $10, %ymm14, %ymm1
        vpsllq $54, %ymm14, %ymm14
        andnq %rcx, %rbx, %rbp
        vpxor 832(%rsp), %ymm10, %ymm7
        vpor %ymm1, %ymm14, %ymm1
        xorq %rax, %rbp
        vpsrlq $27, %ymm5, %ymm14
        vpsllq $37, %ymm5, %ymm5
        xorq 160(%rsi), %rbp
        vmovdqa %ymm6, 160(%rsp)
        vpxor %ymm6, %ymm4, %ymm6
        vpxor 1024(%rsp), %ymm0, %ymm4
        movq %rbp, -96(%r14)
        vpor %ymm5, %ymm14, %ymm5
        vpsrlq $22, %ymm7, %ymm14
        andnq %rdx, %rcx, %r13
        vpsllq $42, %ymm7, %ymm7
        vpor %ymm7, %ymm14, %ymm7
        xorq %rbx, %r13
        vpsrlq $3, %ymm4, %ymm14
        vpsllq $61, %ymm4, %ymm4
        movq %r13, -88(%r14)
        vpor %ymm4, %ymm14, %ymm4
        vpandn %ymm5, %ymm1, %ymm14
        andnq %rdi, %rdx, %rbp
        vpxor %ymm13, %ymm14, %ymm14
        vmovdqa %ymm14, 352(%rsp)
        xorq %rcx, %rbp
        vpxor %ymm3, %ymm14, %ymm3
        vpandn %ymm7, %ymm5, %ymm14
        movq %rbp, -80(%r14)
        vpxor %ymm1, %ymm14, %ymm14
        vpxor 672(%rsp), %ymm10, %ymm10
        vmovdqa %ymm14, 512(%rsp)
        andnq %rax, %rdi, %r13
        vpxor %ymm14, %ymm15, %ymm15
        vpandn %ymm4, %ymm7, %ymm14
        xorq %rdx, %r13
        vpxor 864(%rsp), %ymm0, %ymm0
        vpxor %ymm5, %ymm14, %ymm14
        movq %r13, -72(%r14)
        vpandn %ymm13, %ymm4, %ymm5
        vpandn %ymm1, %ymm13, %ymm13
        andnq %rbx, %rax, %rbp
        vpxor 192(%rsp), %ymm15, %ymm1
        vpxor 1056(%rsp), %ymm11, %ymm15
        xorq %rdi, %rbp
        vpxor 1088(%rsp), %ymm8, %ymm11
        vpsllq $34, %ymm10, %ymm8
        movq %rbp, -64(%r14)
        vpxor %ymm4, %ymm13, %ymm4
        vpxor 1280(%rsp), %ymm9, %ymm13
        movq -72(%r15), %rax
        vpsrlq $30, %ymm10, %ymm9
        vpor %ymm9, %ymm8, %ymm10
        vpsrlq $37, %ymm0, %ymm8
        xorq %r11, %rax
        vpsllq $27, %ymm0, %ymm0
        vpor %ymm0, %ymm8, %ymm9
        rorxq $36, %rax, %rax
        vpsllq $11, %ymm15, %ymm8
        vpsrlq $53, %ymm15, %ymm0
        movq -24(%r15), %rbx
        vpor %ymm0, %ymm8, %ymm15
        vpsrlq $51, %ymm11, %ymm8
        xorq %r12, %rbx
        vpsllq $13, %ymm11, %ymm0
        vpxor %ymm7, %ymm5, %ymm5
        rorxq $44, %rbx, %rbx
        vpor %ymm0, %ymm8, %ymm0
        vpsrlq $26, %ymm13, %ymm8
        movq -16(%r15), %rcx
        vpsllq $38, %ymm13, %ymm13
        vpxor %ymm5, %ymm6, %ymm7
        vpor %ymm8, %ymm13, %ymm11
        xorq %r8, %rcx
        vpandn %ymm0, %ymm15, %ymm8
        vpxor %ymm9, %ymm8, %ymm8
        rorxq $61, %rcx, %rcx
        vpandn %ymm15, %ymm9, %ymm13
        vmovdqa %ymm8, 576(%rsp)
        movq 32(%r15), %rdx
        vpxor %ymm7, %ymm8, %ymm8
        vpandn %ymm11, %ymm0, %ymm7
        xorq %r9, %rdx
        vpxor 96(%rsp), %ymm3, %ymm6
        vpxor %ymm7, %ymm15, %ymm7
        rorxq $19, %rdx, %rdx
        vpandn %ymm10, %ymm11, %ymm15
        vpxor %ymm0, %ymm15, %ymm15
        movq 80(%r15), %rdi
        vpxor 448(%rsp), %ymm4, %ymm3
        vpxor %ymm6, %ymm15, %ymm0
        xorq %r10, %rdi
        vpxor %ymm2, %ymm14, %ymm2
        vpxor %ymm10, %ymm13, %ymm13
        vpandn %ymm9, %ymm10, %ymm6
        rorxq $3, %rdi, %rdi
        vpaddq %ymm0, %ymm0, %ymm10
        vpsrlq $63, %ymm0, %ymm9
        andnq %rcx, %rbx, %rbp
        vpxor 320(%rsp), %ymm3, %ymm3
        vpxor %ymm2, %ymm13, %ymm2
        xorq %rax, %rbp
        vpxor %ymm6, %ymm11, %ymm6
        vpor %ymm9, %ymm10, %ymm11
        movq %rbp, -56(%r14)
        vpxor 256(%rsp), %ymm3, %ymm3
        vpaddq %ymm2, %ymm2, %ymm9
        andnq %rdx, %rcx, %r13
        vpxor %ymm8, %ymm11, %ymm10
        vpsrlq $63, %ymm2, %ymm11
        xorq %rbx, %r13
        vpxor %ymm7, %ymm3, %ymm3
        vpor %ymm11, %ymm9, %ymm11
        vpsrlq $63, %ymm3, %ymm9
        movq %r13, -48(%r14)
        vpxor %ymm0, %ymm11, %ymm11
        vpaddq %ymm3, %ymm3, %ymm0
        andnq %rdi, %rdx, %rbp
        vpxor %ymm1, %ymm6, %ymm1
        vpor %ymm0, %ymm9, %ymm9
        xorq %rcx, %rbp
        vpaddq %ymm1, %ymm1, %ymm0
        vpxor %ymm2, %ymm9, %ymm9
        movq %rbp, -40(%r14)
        vpsrlq $63, %ymm1, %ymm2
        vpor %ymm0, %ymm2, %ymm0
        andnq %rax, %rdi, %r13
        vpsrlq $63, %ymm8, %ymm2
        vpxor %ymm0, %ymm3, %ymm0
        xorq %rdx, %r13
        vpaddq %ymm8, %ymm8, %ymm3
        vpor %ymm2, %ymm3, %ymm2
        movq %r13, -32(%r14)
        vpxor %ymm1, %ymm2, %ymm8
        vpxor %ymm0, %ymm12, %ymm3
        vpxor %ymm6, %ymm11, %ymm6
        andnq %rbx, %rax, %rbp
        vpsrlq $63, %ymm3, %ymm12
        vpaddq %ymm3, %ymm3, %ymm3
        xorq %rdi, %rbp
        vpxor %ymm4, %ymm10, %ymm2
        vpxor 0(%rsp), %ymm8, %ymm4
        movq %rbp, -24(%r14)
        vpor %ymm3, %ymm12, %ymm3
        vpsrlq $6, %ymm6, %ymm12
        movq -88(%r15), %rax
        vpsllq $58, %ymm6, %ymm6
        vpor %ymm6, %ymm12, %ymm6
        xorq %r9, %rax
        vpsrlq $20, %ymm4, %ymm12
        vpsllq $44, %ymm4, %ymm4
        rorxq $63, %rax, %rax
        vpor %ymm4, %ymm12, %ymm12
        vpxor 32(%rsp), %ymm9, %ymm1
        movq -40(%r15), %rbx
        vpandn %ymm12, %ymm6, %ymm4
        vpxor %ymm3, %ymm4, %ymm4
        vmovdqa %ymm4, 704(%rsp)
        xorq %r10, %rbx
        vpshufb 1376(%rsp), %ymm1, %ymm4
        vpandn %ymm4, %ymm12, %ymm1
        rorxq $58, %rbx, %rbx
        vpxor %ymm1, %ymm6, %ymm1
        vpandn %ymm6, %ymm3, %ymm6
        movq 8(%r15), %rcx
        vmovdqa %ymm1, 736(%rsp)
        vpsrlq $41, %ymm2, %ymm1
        xorq %r11, %rcx
        vpsllq $23, %ymm2, %ymm2
        vpor %ymm1, %ymm2, %ymm1
        rorxq $39, %rcx, %rcx
        vpandn %ymm1, %ymm4, %ymm2
        vpxor %ymm1, %ymm6, %ymm6
        movq 56(%r15), %rdx
        vpxor %ymm2, %ymm12, %ymm12
        vpandn %ymm3, %ymm1, %ymm2
        vmovdqa %ymm6, 672(%rsp)
        xorq %r12, %rdx
        vpxor %ymm8, %ymm14, %ymm6
        vpxor 160(%rsp), %ymm9, %ymm1
        rorxq $56, %rdx, %rdx
        vpxor %ymm4, %ymm2, %ymm2
        vpsrlq $17, %ymm6, %ymm4
        movq 64(%r15), %rdi
        vpsllq $47, %ymm6, %ymm6
        vpor %ymm4, %ymm6, %ymm6
        xorq %r8, %rdi
        vpsrlq $39, %ymm1, %ymm4
        vpsllq $25, %ymm1, %ymm1
        rorxq $46, %rdi, %rdi
        vpxor %ymm7, %ymm10, %ymm3
        vpor %ymm1, %ymm4, %ymm4
        andnq %rcx, %rbx, %rbp
        vpxor 128(%rsp), %ymm11, %ymm7
        vpandn %ymm4, %ymm6, %ymm1
        xorq %rax, %rbp
        vmovdqa %ymm2, 640(%rsp)
        vpxor %ymm1, %ymm7, %ymm1
        vmovdqa %ymm1, 800(%rsp)
        movq %rbp, -16(%r14)
        vpxor %ymm1, %ymm2, %ymm2
        vpsrlq $23, %ymm3, %ymm1
        andnq %rdx, %rcx, %r13
        vpsllq $41, %ymm3, %ymm3
        vpxor 96(%rsp), %ymm0, %ymm14
        xorq %rbx, %r13
        vpor %ymm1, %ymm3, %ymm1
        vpandn %ymm1, %ymm4, %ymm3
        movq %r13, -8(%r14)
        vpshufb 1312(%rsp), %ymm14, %ymm14
        vpxor %ymm6, %ymm3, %ymm3
        andnq %rdi, %rdx, %rbp
        vpandn %ymm6, %ymm7, %ymm6
        vpxor 128(%rsi), %ymm12, %ymm12
        xorq %rcx, %rbp
        vmovdqa %ymm3, 832(%rsp)
        vpandn %ymm14, %ymm1, %ymm3
        vpxor %ymm6, %ymm14, %ymm6
        movq %rbp, 0(%r14)
        vpxor %ymm4, %ymm3, %ymm4
        vpandn %ymm7, %ymm14, %ymm3
        andnq %rax, %rdi, %r13
        vmovdqa %ymm6, 768(%rsp)
        vpxor %ymm6, %ymm12, %ymm7
        xorq %rdx, %r13
        vpxor %ymm0, %ymm15, %ymm6
        vpxor 192(%rsp), %ymm11, %ymm15
        movq %r13, 8(%r14)
        vpxor %ymm5, %ymm9, %ymm14
        vpsrlq $28, %ymm6, %ymm5
        andnq %rbx, %rax, %rbp
        vpsllq $36, %ymm6, %ymm6
        vpxor %ymm1, %ymm3, %ymm3
        xorq %rdi, %rbp
        vpxor 224(%rsp), %ymm8, %ymm1
        vpor %ymm5, %ymm6, %ymm6
        movq %rbp, 16(%r14)
        vpsrlq $57, %ymm15, %ymm5
        vpsllq $7, %ymm15, %ymm15
        vmovdqa %ymm12, 608(%rsp)
        movq -64(%r15), %rax
        vpxor 256(%rsp), %ymm10, %ymm12
        vpor %ymm5, %ymm15, %ymm15
        xorq %r12, %rax
        vpshufb 1344(%rsp), %ymm1, %ymm5
        vpsrlq $10, %ymm14, %ymm1
        rorxq $37, %rax, %rax
        vpsllq $54, %ymm14, %ymm14
        vpor %ymm1, %ymm14, %ymm1
        movq -56(%r15), %rbx
        vpsrlq $5, %ymm12, %ymm14
        vpsllq $59, %ymm12, %ymm12
        xorq %r8, %rbx
        vpor %ymm12, %ymm14, %ymm12
        vpandn %ymm5, %ymm15, %ymm14
        rorxq $28, %rbx, %rbx
        vmovdqa %ymm3, 896(%rsp)
        vpxor %ymm6, %ymm14, %ymm14
        movq -8(%r15), %rcx
        vmovdqa %ymm14, 1216(%rsp)
        vpxor %ymm3, %ymm14, %ymm14
        vpandn %ymm1, %ymm5, %ymm3
        xorq %r9, %rcx
        vpxor %ymm3, %ymm15, %ymm3
        vpxor %ymm3, %ymm7, %ymm7
        rorxq $54, %rcx, %rcx
        vmovdqa %ymm3, 1088(%rsp)
        vpandn %ymm12, %ymm1, %ymm3
        movq 40(%r15), %rdx
        vpxor %ymm5, %ymm3, %ymm5
        vpandn %ymm6, %ymm12, %ymm3
        xorq %r10, %rdx
        vpxor %ymm1, %ymm3, %ymm1
        vmovdqa %ymm1, 1152(%rsp)
        rorxq $49, %rdx, %rdx
        vpandn %ymm15, %ymm6, %ymm1
        vpxor 384(%rsp), %ymm11, %ymm6
        movq 88(%r15), %rdi
        vpxor %ymm1, %ymm12, %ymm12
        vpxor %ymm13, %ymm8, %ymm1
        vpsrlq $12, %ymm6, %ymm13
        xorq %r11, %rdi
        vpsllq $52, %ymm6, %ymm6
        vpxor 288(%rsp), %ymm9, %ymm15
        rorxq $8, %rdi, %rdi
        vpor %ymm6, %ymm13, %ymm13
        vpsrlq $2, %ymm1, %ymm6
        andnq %rcx, %rbx, %rbp
        vpsllq $62, %ymm1, %ymm1
        vpxor %ymm5, %ymm2, %ymm2
        xorq %rax, %rbp
        vmovdqa %ymm5, 1120(%rsp)
        vpxor 320(%rsp), %ymm10, %ymm5
        movq %rbp, 24(%r14)
        vpor %ymm1, %ymm6, %ymm6
        vpsrlq $19, %ymm15, %ymm1
        andnq %rdx, %rcx, %r13
        vpsllq $45, %ymm15, %ymm15
        vmovdqa %ymm4, 864(%rsp)
        xorq %rbx, %r13
        vpxor %ymm4, %ymm12, %ymm3
        vpxor 352(%rsp), %ymm0, %ymm4
        vpor %ymm1, %ymm15, %ymm1
        movq %r13, 32(%r14)
        vpsrlq $14, %ymm5, %ymm15
        vpsllq $50, %ymm5, %ymm5
        andnq %rdi, %rdx, %rbp
        vpor %ymm5, %ymm15, %ymm5
        vpsrlq $59, %ymm4, %ymm15
        xorq %rcx, %rbp
        vpsllq $5, %ymm4, %ymm4
        vpor %ymm4, %ymm15, %ymm4
        movq %rbp, 40(%r14)
        vpandn %ymm1, %ymm6, %ymm15
        vpxor %ymm13, %ymm15, %ymm15
        andnq %rax, %rdi, %r13
        vmovdqa %ymm15, 1024(%rsp)
        vpxor %ymm3, %ymm15, %ymm15
        xorq %rdx, %r13
        vpandn %ymm5, %ymm1, %ymm3
        vpxor %ymm6, %ymm3, %ymm3
        vmovdqa %ymm3, 1056(%rsp)
        movq %r13, 48(%r14)
        vpxor %ymm3, %ymm14, %ymm3
        vpandn %ymm4, %ymm5, %ymm14
        andnq %rbx, %rax, %rbp
        vpxor %ymm1, %ymm14, %ymm14
        vpandn %ymm13, %ymm4, %ymm1
        xorq %rdi, %rbp
        vpxor %ymm1, %ymm5, %ymm5
        vpxor %ymm5, %ymm2, %ymm1
        movq %rbp, 56(%r14)
        vpandn %ymm6, %ymm13, %ymm2
        vpxor 448(%rsp), %ymm10, %ymm10
        movq -80(%r15), %rax
        vpxor %ymm4, %ymm2, %ymm4
        vpxor 480(%rsp), %ymm0, %ymm0
        xorq %r10, %rax
        vpxor 672(%rsp), %ymm4, %ymm13
        vpxor 704(%rsp), %ymm15, %ymm2
        rorxq $2, %rax, %rax
        vpxor 832(%rsp), %ymm13, %ymm15
        vpxor 512(%rsp), %ymm11, %ymm13
        vpsrlq $22, %ymm10, %ymm11
        movq -32(%r15), %rbx
        vpsllq $42, %ymm10, %ymm10
        vpxor 576(%rsp), %ymm9, %ymm9
        xorq %r11, %rbx
        vpxor 544(%rsp), %ymm8, %ymm6
        vpsllq $35, %ymm0, %ymm8
        rorxq $9, %rbx, %rbx
        vpor %ymm11, %ymm10, %ymm11
        vpsrlq $29, %ymm0, %ymm10
        movq 16(%r15), %rcx
        vpsrlq $45, %ymm13, %ymm0
        vpsllq $19, %ymm13, %ymm13
        xorq %r12, %rcx
        vpor %ymm10, %ymm8, %ymm8
        vpsrlq $43, %ymm6, %ymm10
        rorxq $25, %rcx, %rcx
        vpsllq $21, %ymm6, %ymm6
        vpor %ymm0, %ymm13, %ymm0
        movq 24(%r15), %rdx
        vpsrlq $18, %ymm9, %ymm13
        vpsllq $46, %ymm9, %ymm9
        vpor %ymm6, %ymm10, %ymm6
        xorq %r8, %rdx
        vpor %ymm13, %ymm9, %ymm10
        vpandn %ymm0, %ymm8, %ymm13
        rorxq $23, %rdx, %rdx
        vpxor %ymm7, %ymm14, %ymm7
        vpxor %ymm11, %ymm13, %ymm13
        movq 72(%r15), %rdi
        vpxor %ymm7, %ymm13, %ymm9
        vpandn %ymm6, %ymm0, %ymm7
        xorq %r9, %rdi
        vpxor %ymm7, %ymm8, %ymm7
        vpxor 1152(%rsp), %ymm15, %ymm15
        rorxq $62, %rdi, %rdi
        vpxor %ymm1, %ymm7, %ymm1
        vmovdqa %ymm7, 1280(%rsp)
        andnq %rcx, %rbx, %rbp
        vpandn %ymm10, %ymm6, %ymm7
        vpxor %ymm0, %ymm7, %ymm7
        vpxor %ymm7, %ymm15, %ymm0
        xorq %rax, %rbp
        vpandn %ymm11, %ymm10, %ymm15
        vpandn %ymm8, %ymm11, %ymm11
        movq %rbp, 64(%r14)
        vpxor %ymm6, %ymm15, %ymm15
        vpxor 736(%rsp), %ymm3, %ymm3
        andnq %rdx, %rcx, %r13
        vpxor %ymm10, %ymm11, %ymm6
        vpxor %ymm2, %ymm15, %ymm2
        xorq %rbx, %r13
        vpxor %ymm6, %ymm3, %ymm8
        vpaddq %ymm2, %ymm2, %ymm10
        movq %r13, 72(%r14)
        vpsrlq $63, %ymm2, %ymm3
        vpsrlq $63, %ymm9, %ymm11
        andnq %rdi, %rdx, %rbp
        vpor %ymm3, %ymm10, %ymm3
        vpxor %ymm1, %ymm3, %ymm10
        xorq %rcx, %rbp
        vpaddq %ymm9, %ymm9, %ymm3
        vpor %ymm3, %ymm11, %ymm3
        vpxor %ymm2, %ymm3, %ymm11
        movq %rbp, 80(%r14)
        vpsrlq $63, %ymm0, %ymm3
        vpaddq %ymm0, %ymm0, %ymm2
        andnq %rax, %rdi, %r13
        vpor %ymm3, %ymm2, %ymm3
        vpsrlq $63, %ymm8, %ymm2
        xorq %rdx, %r13
        vpxor %ymm3, %ymm9, %ymm9
        vpaddq %ymm8, %ymm8, %ymm3
        movq %r13, 88(%r14)
        vpor %ymm2, %ymm3, %ymm2
        vpxor %ymm0, %ymm2, %ymm0
        andnq %rbx, %rax, %rbp
        vpsrlq $63, %ymm1, %ymm2
        vpaddq %ymm1, %ymm1, %ymm1
        xorq %rdi, %rbp
        vpor %ymm1, %ymm2, %ymm1
        vpxor %ymm1, %ymm8, %ymm8
        movq %rbp, 96(%r14)
        addq $192, %rsi
        cmpq 1680(%rsp), %rsi
        jne Lp_kw12
        vzeroupper
        movq 1664(%rsp), %rsp
        popq %r15
        popq %r14
        popq %r13
        popq %r12
        popq %rbp
        popq %rbx
        retq
.balign 16
.global kw16
kw16:
        pushq %rbx
        pushq %rbp
        pushq %r12
        pushq %r13
        pushq %r14
        pushq %r15
        movq %rsp, %rax
        andq $-32, %rsp
        subq $1696, %rsp
        movq %rax, 1664(%rsp)
        movq %rdi, 1672(%rsp)
        leaq 1152(%rsi), %rax
        movq %rax, 1680(%rsp)
        vmovdqa 0(%rdx), %ymm0
        vmovdqa %ymm0, 1312(%rsp)
        vmovdqa 32(%rdx), %ymm0
        vmovdqa %ymm0, 1344(%rsp)
        vmovdqa 64(%rdx), %ymm0
        vmovdqa %ymm0, 1376(%rsp)
        vmovdqa 96(%rdx), %ymm0
        vmovdqa %ymm0, 1408(%rsp)
        leaq 96(%rcx), %r14
        leaq 1536(%rsp), %r15
        vmovdqa 0(%rdi), %ymm12
        vmovdqa 32(%rdi), %ymm13
        vmovdqa 64(%rdi), %ymm1
        vmovdqa 96(%rdi), %ymm2
        vmovdqa 128(%rdi), %ymm3
        vmovdqa 160(%rdi), %ymm8
        vmovdqa 192(%rdi), %ymm9
        vmovdqa 224(%rdi), %ymm10
        vmovdqa 256(%rdi), %ymm11
        vmovdqa 288(%rdi), %ymm0
        vmovdqa 320(%rdi), %ymm14
        vmovdqa 512(%rdi), %ymm6
        vmovdqa %ymm12, 608(%rsp)
        vmovdqa %ymm13, 640(%rsp)
        vmovdqa %ymm1, 672(%rsp)
        vmovdqa %ymm2, 704(%rsp)
        vmovdqa %ymm3, 736(%rsp)
        vmovdqa %ymm8, 768(%rsp)
        vmovdqa %ymm9, 800(%rsp)
        vmovdqa %ymm10, 832(%rsp)
        vmovdqa %ymm11, 864(%rsp)
        vmovdqa %ymm0, 896(%rsp)
        vmovdqa %ymm6, 1120(%rsp)
        vpxor %ymm8, %ymm12, %ymm12
        vpxor %ymm9, %ymm13, %ymm13
        vpxor %ymm10, %ymm1, %ymm1
        vpxor %ymm11, %ymm2, %ymm2
        vpxor %ymm0, %ymm3, %ymm3
        vpxor %ymm14, %ymm12, %ymm12
        vpxor %ymm6, %ymm13, %ymm13
        vpxor %ymm7, %ymm7, %ymm7
        vpxor %ymm15, %ymm15, %ymm15
        vpxor %ymm6, %ymm6, %ymm6
        vpxor %ymm5, %ymm5, %ymm5
        vpxor %ymm4, %ymm4, %ymm4
        vmovdqa %ymm7, 1024(%rsp)
        vmovdqa %ymm7, 1056(%rsp)
        vmovdqa %ymm7, 1088(%rsp)
        vmovdqa %ymm7, 1152(%rsp)
        vmovdqa %ymm7, 1216(%rsp)
        vmovdqa %ymm7, 1280(%rsp)
        vpsrlq $63, %ymm13, %ymm11
        vpaddq %ymm13, %ymm13, %ymm8
        vpaddq %ymm2, %ymm2, %ymm10
        vpaddq %ymm1, %ymm1, %ymm9
        vpaddq %ymm3, %ymm3, %ymm0
        vpor %ymm11, %ymm8, %ymm8
        vpsrlq $63, %ymm1, %ymm11
        vpor %ymm11, %ymm9, %ymm9
        vpsrlq $63, %ymm2, %ymm11
        vpxor %ymm12, %ymm9, %ymm9
        vpxor %ymm3, %ymm8, %ymm8
        vpor %ymm11, %ymm10, %ymm10
        vpsrlq $63, %ymm3, %ymm11
        vpor %ymm0, %ymm11, %ymm0
        vpsrlq $63, %ymm12, %ymm11
        vpaddq %ymm12, %ymm12, %ymm12
        vpxor %ymm13, %ymm10, %ymm10
        vpor %ymm11, %ymm12, %ymm11
        vpxor %ymm2, %ymm11, %ymm11
        vpxor %ymm1, %ymm0, %ymm0
        vpxor %ymm12, %ymm12, %ymm12
        vpxor %ymm13, %ymm13, %ymm13
Lp_kw16:
        vpxor %ymm0, %ymm12, %ymm1
        vpxor %ymm6, %ymm11, %ymm3
        movq -96(%r14), %rax
        vpxor %ymm4, %ymm10, %ymm6
        vpsrlq $7, %ymm1, %ymm4
        movq -88(%r14), %rbx
        vpsllq $57, %ymm1, %ymm1
        movq -80(%r14), %rcx
        vpxor 608(%rsp), %ymm8, %ymm2
        vpor %ymm1, %ymm4, %ymm1
        movq -72(%r14), %rdx
        vpsrlq $14, %ymm3, %ymm4
        vpsllq $50, %ymm3, %ymm3
        movq -64(%r14), %rdi
        vpor %ymm4, %ymm3, %ymm3
        xorq -56(%r14), %rax
        vpsrlq $28, %ymm2, %ymm4
        vpsllq $36, %ymm2, %ymm2
        xorq -48(%r14), %rbx
        vpor %ymm4, %ymm2, %ymm2
        xorq -40(%r14), %rcx
        vpxor 800(%rsp), %ymm9, %ymm12
        vpandn %ymm2, %ymm3, %ymm4
        xorq -32(%r14), %rdx
        vpxor %ymm1, %ymm4, %ymm4
        vmovdqa %ymm4, 96(%rsp)
        xorq -24(%r14), %rdi
        vpshufb 1344(%rsp), %ymm12, %ymm4
        xorq -16(%r14), %rax
        vpandn %ymm4, %ymm2, %ymm12
        vpxor %ymm3, %ymm12, %ymm12
        xorq -8(%r14), %rbx
        vmovdqa %ymm12, 192(%rsp)
        xorq 0(%r14), %rcx
        vpsrlq $49, %ymm6, %ymm12
        vpsllq $15, %ymm6, %ymm6
        xorq 8(%r14), %rdx
        vpor %ymm6, %ymm12, %ymm6
        vpandn %ymm6, %ymm4, %ymm12
        xorq 16(%r14), %rdi
        vpxor %ymm2, %ymm12, %ymm2
        xorq 24(%r14), %rax
        vpxor 0(%rsi), %ymm2, %ymm12
        vpandn %ymm1, %ymm6, %ymm2
        xorq 32(%r14), %rbx
        vpandn %ymm3, %ymm1, %ymm1
        vpxor %ymm4, %ymm2, %ymm2
        xorq 40(%r14), %rcx
        vpxor 896(%rsp), %ymm11, %ymm4
        xorq 48(%r14), %rdx
        vpxor %ymm1, %ymm6, %ymm3
        vpxor %ymm8, %ymm14, %ymm1
        xorq 56(%r14), %rdi
        vpxor %ymm7, %ymm10, %ymm6
        xorq 64(%r14), %rax
        vpxor 1120(%rsp), %ymm9, %ymm7
        vmovdqa %ymm3, 448(%rsp)
        xorq 72(%r14), %rbx
        vpshufb 1408(%rsp), %ymm4, %ymm3
        vpsrlq $25, %ymm1, %ymm4
        xorq 80(%r14), %rcx
        vpsllq $39, %ymm1, %ymm1
        xorq 88(%r14), %rdx
        vpor %ymm1, %ymm4, %ymm1
        vpsrlq $47, %ymm7, %ymm4
        xorq 96(%r14), %rdi
        vpsllq $17, %ymm7, %ymm7
        rorxq $63, %rbx, %r8
        vpor %ymm4, %ymm7, %ymm7
        vpandn %ymm7, %ymm1, %ymm4
        xorq %rdi, %r8
        vmovdqa %ymm2, 288(%rsp)
        vpxor %ymm4, %ymm3, %ymm4
        rorxq $63, %rcx, %r9
        vmovdqa %ymm4, 32(%rsp)
        xorq %rax, %r9
        vpxor %ymm4, %ymm2, %ymm4
        vpsrlq $31, %ymm6, %ymm2
        rorxq $63, %rdx, %r10
        vpsllq $33, %ymm6, %ymm6
        vpor %ymm2, %ymm6, %ymm2
        xorq %rbx, %r10
        vpxor 704(%rsp), %ymm0, %ymm6
        rorxq $63, %rdi, %r11
        vpandn %ymm2, %ymm7, %ymm14
        vpxor %ymm1, %ymm14, %ymm14
        xorq %rcx, %r11
        vmovdqa %ymm14, 320(%rsp)
        rorxq $63, %rax, %r12
        vpandn %ymm6, %ymm2, %ymm14
        vpxor %ymm7, %ymm14, %ymm14
        xorq %rdx, %r12
        vpandn %ymm3, %ymm6, %ymm7
        vpandn %ymm1, %ymm3, %ymm3
        movq -96(%r14), %rax
        vmovdqa %ymm12, 0(%rsp)
        xorq %r8, %rax
        vpxor %ymm6, %ymm3, %ymm1
        vpxor %ymm0, %ymm15, %ymm3
        movq -48(%r14), %rbx
        vmovdqa %ymm1, 224(%rsp)
        xorq %r9, %rbx
        vpxor %ymm1, %ymm12, %ymm6
        vpxor 736(%rsp), %ymm11, %ymm1
        rorxq $20, %rbx, %rbx
        vpsrlq $36, %ymm3, %ymm12
        vpsllq $28, %ymm3, %ymm3
        movq 0(%r14), %rcx
        vpxor %ymm5, %ymm9, %ymm15
        xorq %r10, %rcx
        vpor %ymm3, %ymm12, %ymm12
        vpsrlq $1, %ymm1, %ymm3
        rorxq $21, %rcx, %rcx
        vpsllq $63, %ymm1, %ymm1
        movq 48(%r14), %rdx
        vpxor %ymm2, %ymm7, %ymm2
        vpxor 768(%rsp), %ymm8, %ymm7
        xorq %r11, %rdx
        vpxor 1152(%rsp), %ymm10, %ymm5
        vpor %ymm1, %ymm3, %ymm3
        rorxq $43, %rdx, %rdx
        vpsrlq $18, %ymm15, %ymm1
        movq 96(%r14), %rdi
        vpsllq $46, %ymm15, %ymm15
        vpshufb 1312(%rsp), %ymm7, %ymm7
        xorq %r12, %rdi
        vpor %ymm1, %ymm15, %ymm1
        vpsrlq $13, %ymm5, %ymm15
        rorxq $50, %rdi, %rdi
        vpsllq $51, %ymm5, %ymm5
        andnq %rcx, %rbx, %rbp
        vpor %ymm5, %ymm15, %ymm5
        vpandn %ymm7, %ymm3, %ymm15
        xorq %rax, %rbp
        vmovdqa %ymm2, 128(%rsp)
        xorq 64(%rsi), %rbp
        vpxor %ymm12, %ymm15, %ymm15
        vmovdqa %ymm15, 384(%rsp)
        movq %rbp, -96(%r15)
        vpxor %ymm2, %ymm15, %ymm15
        vpandn %ymm1, %ymm7, %ymm2
        andnq %rdx, %rcx, %r13
        vpxor %ymm2, %ymm3, %ymm2
        xorq %rbx, %r13
        vmovdqa %ymm2, 544(%rsp)
        vpxor %ymm2, %ymm6, %ymm2
        movq %r13, -88(%r15)
        vpandn %ymm5, %ymm1, %ymm6
        andnq %rdi, %rdx, %rbp
        vpxor %ymm7, %ymm6, %ymm6
        vpandn %ymm12, %ymm5, %ymm7
        xorq %rcx, %rbp
        vpxor %ymm1, %ymm7, %ymm7
        vpandn %ymm3, %ymm12, %ymm1
        movq %rbp, -80(%r15)
        vmovdqa %ymm14, 480(%rsp)
        andnq %rax, %rdi, %r13
        vpxor %ymm1, %ymm5, %ymm12
        vpxor %ymm12, %ymm14, %ymm3
        xorq %rdx, %r13
        vpxor %ymm13, %ymm8, %ymm14
        vpxor 1216(%rsp), %ymm11, %ymm13
        movq %r13, -72(%r15)
        vpxor 640(%rsp), %ymm9, %ymm5
        andnq %rbx, %rax, %rbp
        vpsrlq $20, %ymm13, %ymm1
        vpsllq $44, %ymm13, %ymm13
        xorq %rdi, %rbp
        vmovdqa %ymm7, 256(%rsp)
        movq %rbp, -64(%r15)
        vpor %ymm1, %ymm13, %ymm13
        vpsrlq $10, %ymm14, %ymm1
        movq -72(%r14), %rax
        vpsllq $54, %ymm14, %ymm14
        vpxor 832(%rsp), %ymm10, %ymm7
        xorq %r11, %rax
        vpor %ymm1, %ymm14, %ymm1
        rorxq $36, %rax, %rax
        vpsrlq $27, %ymm5, %ymm14
        vpsllq $37, %ymm5, %ymm5
        movq -24(%r14), %rbx
        vmovdqa %ymm6, 160(%rsp)
        xorq %r12, %rbx
        vpxor %ymm6, %ymm4, %ymm6
        vpxor 1024(%rsp), %ymm0, %ymm4
        rorxq $44, %rbx, %rbx
        vpor %ymm5, %ymm14, %ymm5
        vpsrlq $22, %ymm7, %ymm14
        movq -16(%r14), %rcx
        vpsllq $42, %ymm7, %ymm7
        xorq %r8, %rcx
        vpor %ymm7, %ymm14, %ymm7
        vpsrlq $3, %ymm4, %ymm14
        rorxq $61, %rcx, %rcx
        vpsllq $61, %ymm4, %ymm4
        vpor %ymm4, %ymm14, %ymm4
        movq 32(%r14), %rdx
        vpandn %ymm5, %ymm1, %ymm14
        xorq %r9, %rdx
        vpxor %ymm13, %ymm14, %ymm14
        vmovdqa %ymm14, 352(%rsp)
        rorxq $19, %rdx, %rdx
        vpxor %ymm3, %ymm14, %ymm3
        movq 80(%r14), %rdi
        vpandn %ymm7, %ymm5, %ymm14
        vpxor %ymm1, %ymm14, %ymm14
        xorq %r10, %rdi
        vpxor 672(%rsp), %ymm10, %ymm10
        vmovdqa %ymm14, 512(%rsp)
        rorxq $3, %rdi, %rdi
        vpxor %ymm14, %ymm15, %ymm15
        andnq %rcx, %rbx, %rbp
        vpandn %ymm4, %ymm7, %ymm14
        vpxor 864(%rsp), %ymm0, %ymm0
        xorq %rax, %rbp
        vpxor %ymm5, %ymm14, %ymm14
        movq %rbp, -56(%r15)
        vpandn %ymm13, %ymm4, %ymm5
        vpandn %ymm1, %ymm13, %ymm13
        andnq %rdx, %rcx, %r13
        vpxor 192(%rsp), %ymm15, %ymm1
        vpxor 1056(%rsp), %ymm11, %ymm15
        xorq %rbx, %r13
        vpxor 1088(%rsp), %ymm8, %ymm11
        movq %r13, -48(%r15)
        vpsllq $34, %ymm10, %ymm8
        vpxor %ymm4, %ymm13, %ymm4
        andnq %rdi, %rdx, %rbp
        vpxor 1280(%rsp), %ymm9, %ymm13
        xorq %rcx, %rbp
        vpsrlq $30, %ymm10, %ymm9
        vpor %ymm9, %ymm8, %ymm10
        movq %rbp, -40(%r15)
        vpsrlq $37, %ymm0, %ymm8
        vpsllq $27, %ymm0, %ymm0
        andnq %rax, %rdi, %r13
        vpor %ymm0, %ymm8, %ymm9
        xorq %rdx, %r13
        vpsllq $11, %ymm15, %ymm8
        vpsrlq $53, %ymm15, %ymm0
        movq %r13, -32(%r15)
        vpor %ymm0, %ymm8, %ymm15
        vpsrlq $51, %ymm11, %ymm8
        andnq %rbx, %rax, %rbp
        vpsllq $13, %ymm11, %ymm0
        xorq %rdi, %rbp
        vpxor %ymm7, %ymm5, %ymm5
        vpor %ymm0, %ymm8, %ymm0
        movq %rbp, -24(%r15)
        vpsrlq $26, %ymm13, %ymm8
        movq -88(%r14), %rax
        vpsllq $38, %ymm13, %ymm13
        vpxor %ymm5, %ymm6, %ymm7
        xorq %r9, %rax
        vpor %ymm8, %ymm13, %ymm11
        vpandn %ymm0, %ymm15, %ymm8
        rorxq $63, %rax, %rax
        vpxor %ymm9, %ymm8, %ymm8
        movq -40(%r14), %rbx
        vpandn %ymm15, %ymm9, %ymm13
        vmovdqa %ymm8, 576(%rsp)
        xorq %r10, %rbx
        vpxor %ymm7, %ymm8, %ymm8
        rorxq $58, %rbx, %rbx
        vpandn %ymm11, %ymm0, %ymm7
        vpxor 96(%rsp), %ymm3, %ymm6
        movq 8(%r14), %rcx
        vpxor %ymm7, %ymm15, %ymm7
        vpandn %ymm10, %ymm11, %ymm15
        xorq %r11, %rcx
        vpxor %ymm0, %ymm15, %ymm15
        rorxq $39, %rcx, %rcx
        vpxor 448(%rsp), %ymm4, %ymm3
        vpxor %ymm6, %ymm15, %ymm0
        movq 56(%r14), %rdx
        vpxor %ymm2, %ymm14, %ymm2
        vpxor %ymm10, %ymm13, %ymm13
        xorq %r12, %rdx
        vpandn %ymm9, %ymm10, %ymm6
        rorxq $56, %rdx, %rdx
        vpaddq %ymm0, %ymm0, %ymm10
        vpsrlq $63, %ymm0, %ymm9
        movq 64(%r14), %rdi
        vpxor 320(%rsp), %ymm3, %ymm3
        xorq %r8, %rdi
        vpxor %ymm2, %ymm13, %ymm2
        vpxor %ymm6, %ymm11, %ymm6
        rorxq $46, %rdi, %rdi
        vpor %ymm9, %ymm10, %ymm11
        vpxor 256(%rsp), %ymm3, %ymm3
        andnq %rcx, %rbx, %rbp
        vpaddq %ymm2, %ymm2, %ymm9
        xorq %rax, %rbp
        vpxor %ymm8, %ymm11, %ymm10
        vpsrlq $63, %ymm2, %ymm11
        movq %rbp, -16(%r15)
        vpxor %ymm7, %ymm3, %ymm3
        andnq %rdx, %rcx, %r13
        vpor %ymm11, %ymm9, %ymm11
        vpsrlq $63, %ymm3, %ymm9
        xorq %rbx, %r13
        vpxor %ymm0, %ymm11, %ymm11
        vpaddq %ymm3, %ymm3, %ymm0
        movq %r13, -8(%r15)
        vpxor %ymm1, %ymm6, %ymm1
        andnq %rdi, %rdx, %rbp
        vpor %ymm0, %ymm9, %ymm9
        vpaddq %ymm1, %ymm1, %ymm0
        xorq %rcx, %rbp
        vpxor %ymm2, %ymm9, %ymm9
        vpsrlq $63, %ymm1, %ymm2
        movq %rbp, 0(%r15)
        vpor %ymm0, %ymm2, %ymm0
        andnq %rax, %rdi, %r13
        vpsrlq $63, %ymm8, %ymm2
        vpxor %ymm0, %ymm3, %ymm0
        xorq %rdx, %r13
        vpaddq %ymm8, %ymm8, %ymm3
        movq %r13, 8(%r15)
        vpor %ymm2, %ymm3, %ymm2
        vpxor %ymm1, %ymm2, %ymm8
        andnq %rbx, %rax, %rbp
        vpxor %ymm0, %ymm12, %ymm3
        vpxor %ymm6, %ymm11, %ymm6
        xorq %rdi, %rbp
        vpsrlq $63, %ymm3, %ymm12
        movq %rbp, 16(%r15)
        vpaddq %ymm3, %ymm3, %ymm3
        vpxor %ymm4, %ymm10, %ymm2
        movq -64(%r14), %rax
        vpxor 0(%rsp), %ymm8, %ymm4
        xorq %r12, %rax
        vpor %ymm3, %ymm12, %ymm3
        vpsrlq $6, %ymm6, %ymm12
        rorxq $37, %rax, %rax
        vpsllq $58, %ymm6, %ymm6
        vpor %ymm6, %ymm12, %ymm6
        movq -56(%r14), %rbx
        vpsrlq $20, %ymm4, %ymm12
        xorq %r8, %rbx
        vpsllq $44, %ymm4, %ymm4
        vpor %ymm4, %ymm12, %ymm12
        rorxq $28, %rbx, %rbx
        vpxor 32(%rsp), %ymm9, %ymm1
        movq -8(%r14), %rcx
        vpandn %ymm12, %ymm6, %ymm4
        vpxor %ymm3, %ymm4, %ymm4
        xorq %r9, %rcx
        vmovdqa %ymm4, 704(%rsp)
        vpshufb 1376(%rsp), %ymm1, %ymm4
        rorxq $54, %rcx, %rcx
        vpandn %ymm4, %ymm12, %ymm1
        movq 40(%r14), %rdx
        vpxor %ymm1, %ymm6, %ymm1
        vpandn %ymm6, %ymm3, %ymm6
        xorq %r10, %rdx
        vmovdqa %ymm1, 736(%rsp)
        vpsrlq $41, %ymm2, %ymm1
        rorxq $49, %rdx, %rdx
        vpsllq $23, %ymm2, %ymm2
        movq 88(%r14), %rdi
        vpor %ymm1, %ymm2, %ymm1
        vpandn %ymm1, %ymm4, %ymm2
        xorq %r11, %rdi
        vpxor %ymm1, %ymm6, %ymm6
        rorxq $8, %rdi, %rdi
        vpxor %ymm2, %ymm12, %ymm12
        vpandn %ymm3, %ymm1, %ymm2
        andnq %rcx, %rbx, %rbp
        vmovdqa %ymm6, 672(%rsp)
        vpxor %ymm8, %ymm14, %ymm6
        xorq %rax, %rbp
        vpxor 160(%rsp), %ymm9, %ymm1
        movq %rbp, 24(%r15)
        vpxor %ymm4, %ymm2, %ymm2
        vpsrlq $17, %ymm6, %ymm4
        andnq %rdx, %rcx, %r13
        vpsllq $47, %ymm6, %ymm6
        xorq %rbx, %r13
        vpor %ymm4, %ymm6, %ymm6
        vpsrlq $39, %ymm1, %ymm4
        movq %r13, 32(%r15)
        vpsllq $25, %ymm1, %ymm1
        vpxor %ymm7, %ymm10, %ymm3
        andnq %rdi, %rdx, %rbp
        vpor %ymm1, %ymm4, %ymm4
        xorq %rcx, %rbp
        vpxor 128(%rsp), %ymm11, %ymm7
        vpandn %ymm4, %ymm6, %ymm1
        movq %rbp, 40(%r15)
        vmovdqa %ymm2, 640(%rsp)
        vpxor %ymm1, %ymm7, %ymm1
        andnq %rax, %rdi, %r13
        vmovdqa %ymm1, 800(%rsp)
        xorq %rdx, %r13
        vpxor %ymm1, %ymm2, %ymm2
        vpsrlq $23, %ymm3, %ymm1
        movq %r13, 48(%r15)
        vpsllq $41, %ymm3, %ymm3
        andnq %rbx, %rax, %rbp
        vpxor 96(%rsp), %ymm0, %ymm14
        vpor %ymm1, %ymm3, %ymm1
        xorq %rdi, %rbp
        vpandn %ymm1, %ymm4, %ymm3
        vpshufb 1312(%rsp), %ymm14, %ymm14
        movq %rbp, 56(%r15)
        vpxor %ymm6, %ymm3, %ymm3
        movq -80(%r14), %rax
        vpandn %ymm6, %ymm7, %ymm6
        vpxor 32(%rsi), %ymm12, %ymm12
        xorq %r10, %rax
        vmovdqa %ymm3, 832(%rsp)
        rorxq $2, %rax, %rax
        vpandn %ymm14, %ymm1, %ymm3
        vpxor %ymm6, %ymm14, %ymm6
        movq -32(%r14), %rbx
        vpxor %ymm4, %ymm3, %ymm4
        vpandn %ymm7, %ymm14, %ymm3
        xorq %r11, %rbx
        vmovdqa %ymm6, 768(%rsp)
        rorxq $9, %rbx, %rbx
        vpxor %ymm6, %ymm12, %ymm7
        vpxor %ymm0, %ymm15, %ymm6
        movq 16(%r14), %rcx
        vpxor 192(%rsp), %ymm11, %ymm15
        vpxor %ymm5, %ymm9, %ymm14
        xorq %r12, %rcx
        vpsrlq $28, %ymm6, %ymm5
        rorxq $25, %rcx, %rcx
        vpsllq $36, %ymm6, %ymm6
        vpxor %ymm1, %ymm3, %ymm3
        movq 24(%r14), %rdx
        vpxor 224(%rsp), %ymm8, %ymm1
        xorq %r8, %rdx
        vpor %ymm5, %ymm6, %ymm6
        vpsrlq $57, %ymm15, %ymm5
        rorxq $23, %rdx, %rdx
        vpsllq $7, %ymm15, %ymm15
        vmovdqa %ymm12, 608(%rsp)
        movq 72(%r14), %rdi
        vpxor 256(%rsp), %ymm10, %ymm12
        xorq %r9, %rdi
        vpor %ymm5, %ymm15, %ymm15
        vpshufb 1344(%rsp), %ymm1, %ymm5
        rorxq $62, %rdi, %rdi
        vpsrlq $10, %ymm14, %ymm1
        andnq %rcx, %rbx, %rbp
        vpsllq $54, %ymm14, %ymm14
        vpor %ymm1, %ymm14, %ymm1
        xorq %rax, %rbp
        vpsrlq $5, %ymm12, %ymm14
        vpsllq $59, %ymm12, %ymm12
        movq %rbp, 64(%r15)
        vpor %ymm12, %ymm14, %ymm12
        andnq %rdx, %rcx, %r13
        vpandn %ymm5, %ymm15, %ymm14
        vmovdqa %ymm3, 896(%rsp)
        xorq %rbx, %r13
        vpxor %ymm6, %ymm14, %ymm14
        movq %r13, 72(%r15)
        vmovdqa %ymm14, 1216(%rsp)
        vpxor %ymm3, %ymm14, %ymm14
        andnq %rdi, %rdx, %rbp
        vpandn %ymm1, %ymm5, %ymm3
        vpxor %ymm3, %ymm15, %ymm3
        xorq %rcx, %rbp
        vpxor %ymm3, %ymm7, %ymm7
        movq %rbp, 80(%r15)
        vmovdqa %ymm3, 1088(%rsp)
        vpandn %ymm12, %ymm1, %ymm3
        andnq %rax, %rdi, %r13
        vpxor %ymm5, %ymm3, %ymm5
        vpandn %ymm6, %ymm12, %ymm3
        xorq %rdx, %r13
        vpxor %ymm1, %ymm3, %ymm1
        movq %r13, 88(%r15)
        vmovdqa %ymm1, 1152(%rsp)
        vpandn %ymm15, %ymm6, %ymm1
        andnq %rbx, %rax, %rbp
        vpxor 384(%rsp), %ymm11, %ymm6
        xorq %rdi, %rbp
        vpxor %ymm1, %ymm12, %ymm12
        vpxor %ymm13, %ymm8, %ymm1
        movq %rbp, 96(%r15)
        vpsrlq $12, %ymm6, %ymm13
        vpsllq $52, %ymm6, %ymm6
        movq -96(%r15), %rax
        vpxor 288(%rsp), %ymm9, %ymm15
        movq -88(%r15), %rbx
        vpor %ymm6, %ymm13, %ymm13
        vpsrlq $2, %ymm1, %ymm6
        movq -80(%r15), %rcx
        vpsllq $62, %ymm1, %ymm1
        movq -72(%r15), %rdx
        vpxor %ymm5, %ymm2, %ymm2
        vmovdqa %ymm5, 1120(%rsp)
        movq -64(%r15), %rdi
        vpxor 320(%rsp), %ymm10, %ymm5
        vpor %ymm1, %ymm6, %ymm6
        xorq -56(%r15), %rax
        vpsrlq $19, %ymm15, %ymm1
        xorq -48(%r15), %rbx
        vpsllq $45, %ymm15, %ymm15
        vmovdqa %ymm4, 864(%rsp)
        xorq -40(%r15), %rcx
        vpxor %ymm4, %ymm12, %ymm3
        vpxor 352(%rsp), %ymm0, %ymm4
        xorq -32(%r15), %rdx
        vpor %ymm1, %ymm15, %ymm1
        xorq -24(%r15), %rdi
        vpsrlq $14, %ymm5, %ymm15
        vpsllq $50, %ymm5, %ymm5
        xorq -16(%r15), %rax
        vpor %ymm5, %ymm15, %ymm5
        xorq -8(%r15), %rbx
        vpsrlq $59, %ymm4, %ymm15
        vpsllq $5, %ymm4, %ymm4
        xorq 0(%r15), %rcx
        vpor %ymm4, %ymm15, %ymm4
        vpandn %ymm1, %ymm6, %ymm15
        xorq 8(%r15), %rdx
        vpxor %ymm13, %ymm15, %ymm15
        xorq 16(%r15), %rdi
        vmovdqa %ymm15, 1024(%rsp)
        vpxor %ymm3, %ymm15, %ymm15
        xorq 24(%r15), %rax
        vpandn %ymm5, %ymm1, %ymm3
        xorq 32(%r15), %rbx
        vpxor %ymm6, %ymm3, %ymm3
        vmovdqa %ymm3, 1056(%rsp)
        xorq 40(%r15), %rcx
        vpxor %ymm3, %ymm14, %ymm3
        vpandn %ymm4, %ymm5, %ymm14
        xorq 48(%r15), %rdx
        vpxor %ymm1, %ymm14, %ymm14
        xorq 56(%r15), %rdi
        vpandn %ymm13, %ymm4, %ymm1
        vpxor %ymm1, %ymm5, %ymm5
        xorq 64(%r15), %rax
        vpxor %ymm5, %ymm2, %ymm1
        xorq 72(%r15), %rbx
        vpandn %ymm6, %ymm13, %ymm2
        vpxor 448(%rsp), %ymm10, %ymm10
        xorq 80(%r15), %rcx
        vpxor %ymm4, %ymm2, %ymm4
        vpxor 480(%rsp), %ymm0, %ymm0
        xorq 88(%r15), %rdx
        vpxor 672(%rsp), %ymm4, %ymm13
        xorq 96(%r15), %rdi
        vpxor 704(%rsp), %ymm15, %ymm2
        vpxor 832(%rsp), %ymm13, %ymm15
        rorxq $63, %rbx, %r8
        vpxor 512(%rsp), %ymm11, %ymm13
        vpsrlq $22, %ymm10, %ymm11
        xorq %rdi, %r8
        vpsllq $42, %ymm10, %ymm10
        rorxq $63, %rcx, %r9
        vpxor 576(%rsp), %ymm9, %ymm9
        vpxor 544(%rsp), %ymm8, %ymm6
        xorq %rax, %r9
        vpsllq $35, %ymm0, %ymm8
        rorxq $63, %rdx, %r10
        vpor %ymm11, %ymm10, %ymm11
        vpsrlq $29, %ymm0, %ymm10
        xorq %rbx, %r10
        vpsrlq $45, %ymm13, %ymm0
        vpsllq $19, %ymm13, %ymm13
        rorxq $63, %rdi, %r11
        vpor %ymm10, %ymm8, %ymm8
        xorq %rcx, %r11
        vpsrlq $43, %ymm6, %ymm10
        vpsllq $21, %ymm6, %ymm6
        rorxq $63, %rax, %r12
        vpor %ymm0, %ymm13, %ymm0
        xorq %rdx, %r12
        vpsrlq $18, %ymm9, %ymm13
        vpsllq $46, %ymm9, %ymm9
        movq -96(%r15), %rax
        vpor %ymm6, %ymm10, %ymm6
        vpor %ymm13, %ymm9, %ymm10
        xorq %r8, %rax
        vpandn %ymm0, %ymm8, %ymm13
        movq -48(%r15), %rbx
        vpxor %ymm7, %ymm14, %ymm7
        vpxor %ymm11, %ymm13, %ymm13
        xorq %r9, %rbx
        vpxor %ymm7, %ymm13, %ymm9
        vpandn %ymm6, %ymm0, %ymm7
        rorxq $20, %rbx, %rbx
        vpxor %ymm7, %ymm8, %ymm7
        movq 0(%r15), %rcx
        vpxor 1152(%rsp), %ymm15, %ymm15
        vpxor %ymm1, %ymm7, %ymm1
        xorq %r10, %rcx
        vmovdqa %ymm7, 1280(%rsp)
        rorxq $21, %rcx, %rcx
        vpandn %ymm10, %ymm6, %ymm7
        vpxor %ymm0, %ymm7, %ymm7
        movq 48(%r15), %rdx
        vpxor %ymm7, %ymm15, %ymm0
        vpandn %ymm11, %ymm10, %ymm15
        xorq %r11, %rdx
        vpandn %ymm8, %ymm11, %ymm11
        rorxq $43, %rdx, %rdx
        vpxor %ymm6, %ymm15, %ymm15
        vpxor 736(%rsp), %ymm3, %ymm3
        movq 96(%r15), %rdi
        vpxor %ymm10, %ymm11, %ymm6
        xorq %r12, %rdi
        vpxor %ymm2, %ymm15, %ymm2
        vpxor %ymm6, %ymm3, %ymm8
        rorxq $50, %rdi, %rdi
        vpaddq %ymm2, %ymm2, %ymm10
        vpsrlq $63, %ymm2, %ymm3
        andnq %rcx, %rbx, %rbp
        vpsrlq $63, %ymm9, %ymm11
        xorq %rax, %rbp
        vpor %ymm3, %ymm10, %ymm3
        vpxor %ymm1, %ymm3, %ymm10
        xorq 64(%rsi), %rbp
        vpaddq %ymm9, %ymm9, %ymm3
        vpor %ymm3, %ymm11, %ymm3
        movq %rbp, -96(%r14)
        vpxor %ymm2, %ymm3, %ymm11
        andnq %rdx, %rcx, %r13
        vpsrlq $63, %ymm0, %ymm3
        vpaddq %ymm0, %ymm0, %ymm2
        xorq %rbx, %r13
        vpor %ymm3, %ymm2, %ymm3
        movq %r13, -88(%r14)
        vpsrlq $63, %ymm8, %ymm2
        vpxor %ymm3, %ymm9, %ymm9
        andnq %rdi, %rdx, %rbp
        vpaddq %ymm8, %ymm8, %ymm3
        vpor %ymm2, %ymm3, %ymm2
        xorq %rcx, %rbp
        vpxor %ymm0, %ymm2, %ymm0
        movq %rbp, -80(%r14)
        vpsrlq $63, %ymm1, %ymm2
        vpaddq %ymm1, %ymm1, %ymm1
        andnq %rax, %rdi, %r13
        vpor %ymm1, %ymm2, %ymm1
        xorq %rdx, %r13
        vpxor %ymm1, %ymm8, %ymm8
        vpxor %ymm0, %ymm12, %ymm1
        movq %r13, -72(%r14)
        vpxor %ymm6, %ymm11, %ymm3
        vpxor %ymm4, %ymm10, %ymm6
        andnq %rbx, %rax, %rbp
        vpsrlq $7, %ymm1, %ymm4
        xorq %rdi, %rbp
        vpsllq $57, %ymm1, %ymm1
        vpxor 608(%rsp), %ymm8, %ymm2
        movq %rbp, -64(%r14)
        vpor %ymm1, %ymm4, %ymm1
        movq -72(%r15), %rax
        vpsrlq $14, %ymm3, %ymm4
        vpsllq $50, %ymm3, %ymm3
        xorq %r11, %rax
        vpor %ymm4, %ymm3, %ymm3
        vpsrlq $28, %ymm2, %ymm4
        rorxq $36, %rax, %rax
        vpsllq $36, %ymm2, %ymm2
        movq -24(%r15), %rbx
        vpor %ymm4, %ymm2, %ymm2
        vpxor 800(%rsp), %ymm9, %ymm12
        xorq %r12, %rbx
        vpandn %ymm2, %ymm3, %ymm4
        vpxor %ymm1, %ymm4, %ymm4
        rorxq $44, %rbx, %rbx
        vmovdqa %ymm4, 96(%rsp)
        movq -16(%r15), %rcx
        vpshufb 1344(%rsp), %ymm12, %ymm4
        vpandn %ymm4, %ymm2, %ymm12
        xorq %r8, %rcx
        vpxor %ymm3, %ymm12, %ymm12
        rorxq $61, %rcx, %rcx
        vmovdqa %ymm12, 192(%rsp)
        vpsrlq $49, %ymm6, %ymm12
        movq 32(%r15), %rdx
        vpsllq $15, %ymm6, %ymm6
        vpor %ymm6, %ymm12, %ymm6
        xorq %r9, %rdx
        vpandn %ymm6, %ymm4, %ymm12
        rorxq $19, %rdx, %rdx
        vpxor %ymm2, %ymm12, %ymm2
        vpxor 96(%rsi), %ymm2, %ymm12
        movq 80(%r15), %rdi
        vpandn %ymm1, %ymm6, %ymm2
        xorq %r10, %rdi
        vpandn %ymm3, %ymm1, %ymm1
        vpxor %ymm4, %ymm2, %ymm2
        rorxq $3, %rdi, %rdi
        vpxor 896(%rsp), %ymm11, %ymm4
        vpxor %ymm1, %ymm6, %ymm3
        andnq %rcx, %rbx, %rbp
        vpxor %ymm8, %ymm14, %ymm1
        xorq %rax, %rbp
        vpxor %ymm7, %ymm10, %ymm6
        vpxor 1120(%rsp), %ymm9, %ymm7
        movq %rbp, -56(%r14)
        vmovdqa %ymm3, 448(%rsp)
        vpshufb 1408(%rsp), %ymm4, %ymm3
        andnq %rdx, %rcx, %r13
        vpsrlq $25, %ymm1, %ymm4
        xorq %rbx, %r13
        vpsllq $39, %ymm1, %ymm1
        vpor %ymm1, %ymm4, %ymm1
        movq %r13, -48(%r14)
        vpsrlq $47, %ymm7, %ymm4
        andnq %rdi, %rdx, %rbp
        vpsllq $17, %ymm7, %ymm7
        vpor %ymm4, %ymm7, %ymm7
        xorq %rcx, %rbp
        vpandn %ymm7, %ymm1, %ymm4
        vmovdqa %ymm2, 288(%rsp)
        movq %rbp, -40(%r14)
        vpxor %ymm4, %ymm3, %ymm4
        andnq %rax, %rdi, %r13
        vmovdqa %ymm4, 32(%rsp)
        vpxor %ymm4, %ymm2, %ymm4
        xorq %rdx, %r13
        vpsrlq $31, %ymm6, %ymm2
        movq %r13, -32(%r14)
        vpsllq $33, %ymm6, %ymm6
        vpor %ymm2, %ymm6, %ymm2
        andnq %rbx, %rax, %rbp
        vpxor 704(%rsp), %ymm0, %ymm6
        vpandn %ymm2, %ymm7, %ymm14
        xorq %rdi, %rbp
        vpxor %ymm1, %ymm14, %ymm14
        movq %rbp, -24(%r14)
        vmovdqa %ymm14, 320(%rsp)
        vpandn %ymm6, %ymm2, %ymm14
        movq -88(%r15), %rax
        vpxor %ymm7, %ymm14, %ymm14
        vpandn %ymm3, %ymm6, %ymm7
        xorq %r9, %rax
        vpandn %ymm1, %ymm3, %ymm3
        rorxq $63, %rax, %rax
        vmovdqa %ymm12, 0(%rsp)
        vpxor %ymm6, %ymm3, %ymm1
        movq -40(%r15), %rbx
        vpxor %ymm0, %ymm15, %ymm3
        xorq %r10, %rbx
        vmovdqa %ymm1, 224(%rsp)
        vpxor %ymm1, %ymm12, %ymm6
        rorxq $58, %rbx, %rbx
        vpxor 736(%rsp), %ymm11, %ymm1
        vpsrlq $36, %ymm3, %ymm12
        movq 8(%r15), %rcx
        vpsllq $28, %ymm3, %ymm3
        xorq %r11, %rcx
        vpxor %ymm5, %ymm9, %ymm15
        vpor %ymm3, %ymm12, %ymm12
        rorxq $39, %rcx, %rcx
        vpsrlq $1, %ymm1, %ymm3
        movq 56(%r15), %rdx
        vpsllq $63, %ymm1, %ymm1
        vpxor %ymm2, %ymm7, %ymm2
        xorq %r12, %rdx
        vpxor 768(%rsp), %ymm8, %ymm7
        vpxor 1152(%rsp), %ymm10, %ymm5
        rorxq $56, %rdx, %rdx
        vpor %ymm1, %ymm3, %ymm3
        movq 64(%r15), %rdi
        vpsrlq $18, %ymm15, %ymm1
        vpsllq $46, %ymm15, %ymm15
        xorq %r8, %rdi
        vpshufb 1312(%rsp), %ymm7, %ymm7
        rorxq $46, %rdi, %rdi
        vpor %ymm1, %ymm15, %ymm1
        vpsrlq $13, %ymm5, %ymm15
        andnq %rcx, %rbx, %rbp
        vpsllq $51, %ymm5, %ymm5
        vpor %ymm5, %ymm15, %ymm5
        xorq %rax, %rbp
        vpandn %ymm7, %ymm3, %ymm15
        movq %rbp, -16(%r14)
        vmovdqa %ymm2, 128(%rsp)
        vpxor %ymm12, %ymm15, %ymm15
        andnq %rdx, %rcx, %r13
        vmovdqa %ymm15, 384(%rsp)
        vpxor %ymm2, %ymm15, %ymm15
        xorq %rbx, %r13
        vpandn %ymm1, %ymm7, %ymm2
        movq %r13, -8(%r14)
        vpxor %ymm2, %ymm3, %ymm2
        vmovdqa %ymm2, 544(%rsp)
        andnq %rdi, %rdx, %rbp
        vpxor %ymm2, %ymm6, %ymm2
        xorq %rcx, %rbp
        vpandn %ymm5, %ymm1, %ymm6
        vpxor %ymm7, %ymm6, %ymm6
        movq %rbp, 0(%r14)
        vpandn %ymm12, %ymm5, %ymm7
        vpxor %ymm1, %ymm7, %ymm7
        andnq %rax, %rdi, %r13
        vpandn %ymm3, %ymm12, %ymm1
        xorq %rdx, %r13
        vmovdqa %ymm14, 480(%rsp)
        vpxor %ymm1, %ymm5, %ymm12
        movq %r13, 8(%r14)
        vpxor %ymm12, %ymm14, %ymm3
        andnq %rbx, %rax, %rbp
        vpxor %ymm13, %ymm8, %ymm14
        vpxor 1216(%rsp), %ymm11, %ymm13
        xorq %rdi, %rbp
        vpxor 640(%rsp), %ymm9, %ymm5
        vpsrlq $20, %ymm13, %ymm1
        movq %rbp, 16(%r14)
        vpsllq $44, %ymm13, %ymm13
        movq -64(%r15), %rax
        vmovdqa %ymm7, 256(%rsp)
        vpor %ymm1, %ymm13, %ymm13
        xorq %r12, %rax
        vpsrlq $10, %ymm14, %ymm1
        vpsllq $54, %ymm14, %ymm14
        rorxq $37, %rax, %rax
        vpxor 832(%rsp), %ymm10, %ymm7
        movq -56(%r15), %rbx
        vpor %ymm1, %ymm14, %ymm1
        vpsrlq $27, %ymm5, %ymm14
        xorq %r8, %rbx
        vpsllq $37, %ymm5, %ymm5
        rorxq $28, %rbx, %rbx
        vmovdqa %ymm6, 160(%rsp)
        vpxor %ymm6, %ymm4, %ymm6
        movq -8(%r15), %rcx
        vpxor 1024(%rsp), %ymm0, %ymm4
        vpor %ymm5, %ymm14, %ymm5
        xorq %r9, %rcx
        vpsrlq $22, %ymm7, %ymm14
        rorxq $54, %rcx, %rcx
        vpsllq $42, %ymm7, %ymm7
        vpor %ymm7, %ymm14, %ymm7
        movq 40(%r15), %rdx
        vpsrlq $3, %ymm4, %ymm14
        xorq %r10, %rdx
        vpsllq $61, %ymm4, %ymm4
        vpor %ymm4, %ymm14, %ymm4
        rorxq $49, %rdx, %rdx
        vpandn %ymm5, %ymm1, %ymm14
        vpxor %ymm13, %ymm14, %ymm14
        movq 88(%r15), %rdi
        vmovdqa %ymm14, 352(%rsp)
        xorq %r11, %rdi
        vpxor %ymm3, %ymm14, %ymm3
        vpandn %ymm7, %ymm5, %ymm14
        rorxq $8, %rdi, %rdi
        vpxor %ymm1, %ymm14, %ymm14
        vpxor 672(%rsp), %ymm10, %ymm10
        andnq %rcx, %rbx, %rbp
        vmovdqa %ymm14, 512(%rsp)
        xorq %rax, %rbp
        vpxor %ymm14, %ymm15, %ymm15
        vpandn %ymm4, %ymm7, %ymm14
        movq %rbp, 24(%r14)
        vpxor 864(%rsp), %ymm0, %ymm0
        andnq %rdx, %rcx, %r13
        vpxor %ymm5, %ymm14, %ymm14
        vpandn %ymm13, %ymm4, %ymm5
        xorq %rbx, %r13
        vpandn %ymm1, %ymm13, %ymm13
        vpxor 192(%rsp), %ymm15, %ymm1
        movq %r13, 32(%r14)
        vpxor 1056(%rsp), %ymm11, %ymm15
        andnq %rdi, %rdx, %rbp
        vpxor 1088(%rsp), %ymm8, %ymm11
        vpsllq $34, %ymm10, %ymm8
        xorq %rcx, %rbp
        vpxor %ymm4, %ymm13, %ymm4
        movq %rbp, 40(%r14)
        vpxor 1280(%rsp), %ymm9, %ymm13
        vpsrlq $30, %ymm10, %ymm9
        andnq %rax, %rdi, %r13
        vpor %ymm9, %ymm8, %ymm10
        vpsrlq $37, %ymm0, %ymm8
        xorq %rdx, %r13
        vpsllq $27, %ymm0, %ymm0
        movq %r13, 48(%r14)
        vpor %ymm0, %ymm8, %ymm9
        vpsllq $11, %ymm15, %ymm8
        andnq %rbx, %rax, %rbp
        vpsrlq $53, %ymm15, %ymm0
        xorq %rdi, %rbp
        vpor %ymm0, %ymm8, %ymm15
        vpsrlq $51, %ymm11, %ymm8
        movq %rbp, 56(%r14)
        vpsllq $13, %ymm11, %ymm0
        vpxor %ymm7, %ymm5, %ymm5
        movq -80(%r15), %rax
        vpor %ymm0, %ymm8, %ymm0
        xorq %r10, %rax
        vpsrlq $26, %ymm13, %ymm8
        vpsllq $38, %ymm13, %ymm13
        rorxq $2, %rax, %rax
        vpxor %ymm5, %ymm6, %ymm7
        vpor %ymm8, %ymm13, %ymm11
        movq -32(%r15), %rbx
        vpandn %ymm0, %ymm15, %ymm8
        xorq %r11, %rbx
        vpxor %ymm9, %ymm8, %ymm8
        vpandn %ymm15, %ymm9, %ymm13
        rorxq $9, %rbx, %rbx
        vmovdqa %ymm8, 576(%rsp)
        movq 16(%r15), %rcx
        vpxor %ymm7, %ymm8, %ymm8
        vpandn %ymm11, %ymm0, %ymm7
        xorq %r12, %rcx
        vpxor 96(%rsp), %ymm3, %ymm6
        vpxor %ymm7, %ymm15, %ymm7
        rorxq $25, %rcx, %rcx
        vpandn %ymm10, %ymm11, %ymm15
        movq 24(%r15), %rdx
        vpxor %ymm0, %ymm15, %ymm15
        vpxor 448(%rsp), %ymm4, %ymm3
        xorq %r8, %rdx
        vpxor %ymm6, %ymm15, %ymm0
        rorxq $23, %rdx, %rdx
        vpxor %ymm2, %ymm14, %ymm2
        vpxor %ymm10, %ymm13, %ymm13
        movq 72(%r15), %rdi
        vpandn %ymm9, %ymm10, %ymm6
        vpaddq %ymm0, %ymm0, %ymm10
        xorq %r9, %rdi
        vpsrlq $63, %ymm0, %ymm9
        rorxq $62, %rdi, %rdi
        vpxor 320(%rsp), %ymm3, %ymm3
        vpxor %ymm2, %ymm13, %ymm2
        andnq %rcx, %rbx, %rbp
        vpxor %ymm6, %ymm11, %ymm6
        vpor %ymm9, %ymm10, %ymm11
        xorq %rax, %rbp
        vpxor 256(%rsp), %ymm3, %ymm3
        movq %rbp, 64(%r14)
        vpaddq %ymm2, %ymm2, %ymm9
        vpxor %ymm8, %ymm11, %ymm10
        andnq %rdx, %rcx, %r13
        vpsrlq $63, %ymm2, %ymm11
        xorq %rbx, %r13
        vpxor %ymm7, %ymm3, %ymm3
        vpor %ymm11, %ymm9, %ymm11
        movq %r13, 72(%r14)
        vpsrlq $63, %ymm3, %ymm9
        vpxor %ymm0, %ymm11, %ymm11
        andnq %rdi, %rdx, %rbp
        vpaddq %ymm3, %ymm3, %ymm0
        xorq %rcx, %rbp
        vpxor %ymm1, %ymm6, %ymm1
        vpor %ymm0, %ymm9, %ymm9
        movq %rbp, 80(%r14)
        vpaddq %ymm1, %ymm1, %ymm0
        andnq %rax, %rdi, %r13
        vpxor %ymm2, %ymm9, %ymm9
        vpsrlq $63, %ymm1, %ymm2
        xorq %rdx, %r13
        vpor %ymm0, %ymm2, %ymm0
        vpsrlq $63, %ymm8, %ymm2
        movq %r13, 88(%r14)
        vpxor %ymm0, %ymm3, %ymm0
        andnq %rbx, %rax, %rbp
        vpaddq %ymm8, %ymm8, %ymm3
        vpor %ymm2, %ymm3, %ymm2
        xorq %rdi, %rbp
        vpxor %ymm1, %ymm2, %ymm8
        movq %rbp, 96(%r14)
        vpxor %ymm0, %ymm12, %ymm3
        vpxor %ymm6, %ymm11, %ymm6
        movq -96(%r14), %rax
        vpsrlq $63, %ymm3, %ymm12
        vpaddq %ymm3, %ymm3, %ymm3
        movq -88(%r14), %rbx
        vpxor %ymm4, %ymm10, %ymm2
        movq -80(%r14), %rcx
        vpxor 0(%rsp), %ymm8, %ymm4
        vpor %ymm3, %ymm12, %ymm3
        movq -72(%r14), %rdx
        vpsrlq $6, %ymm6, %ymm12
        vpsllq $58, %ymm6, %ymm6
        movq -64(%r14), %rdi
        vpor %ymm6, %ymm12, %ymm6
        xorq -56(%r14), %rax
        vpsrlq $20, %ymm4, %ymm12
        vpsllq $44, %ymm4, %ymm4
        xorq -48(%r14), %rbx
        vpor %ymm4, %ymm12, %ymm12
        xorq -40(%r14), %rcx
        vpxor 32(%rsp), %ymm9, %ymm1
        vpandn %ymm12, %ymm6, %ymm4
        xorq -32(%r14), %rdx
        vpxor %ymm3, %ymm4, %ymm4
        vmovdqa %ymm4, 704(%rsp)
        xorq -24(%r14), %rdi
        vpshufb 1376(%rsp), %ymm1, %ymm4
        xorq -16(%r14), %rax
        vpandn %ymm4, %ymm12, %ymm1
        vpxor %ymm1, %ymm6, %ymm1
        xorq -8(%r14), %rbx
        vpandn %ymm6, %ymm3, %ymm6
        xorq 0(%r14), %rcx
        vmovdqa %ymm1, 736(%rsp)
        vpsrlq $41, %ymm2, %ymm1
        xorq 8(%r14), %rdx
        vpsllq $23, %ymm2, %ymm2
        vpor %ymm1, %ymm2, %ymm1
        xorq 16(%r14), %rdi
        vpandn %ymm1, %ymm4, %ymm2
        xorq 24(%r14), %rax
        vpxor %ymm1, %ymm6, %ymm6
        vpxor %ymm2, %ymm12, %ymm12
        xorq 32(%r14), %rbx
        vpandn %ymm3, %ymm1, %ymm2
        vmovdqa %ymm6, 672(%rsp)
        xorq 40(%r14), %rcx
        vpxor %ymm8, %ymm14, %ymm6
        xorq 48(%r14), %rdx
        vpxor 160(%rsp), %ymm9, %ymm1
        vpxor %ymm4, %ymm2, %ymm2
        xorq 56(%r14), %rdi
        vpsrlq $17, %ymm6, %ymm4
        xorq 64(%r14), %rax
        vpsllq $47, %ymm6, %ymm6
        vpor %ymm4, %ymm6, %ymm6
        xorq 72(%r14), %rbx
        vpsrlq $39, %ymm1, %ymm4
        vpsllq $25, %ymm1, %ymm1
        xorq 80(%r14), %rcx
        vpxor %ymm7, %ymm10, %ymm3
        xorq 88(%r14), %rdx
        vpor %ymm1, %ymm4, %ymm4
        vpxor 128(%rsp), %ymm11, %ymm7
        xorq 96(%r14), %rdi
        vpandn %ymm4, %ymm6, %ymm1
        rorxq $63, %rbx, %r8
        vmovdqa %ymm2, 640(%rsp)
        vpxor %ymm1, %ymm7, %ymm1
        xorq %rdi, %r8
        vmovdqa %ymm1, 800(%rsp)
        vpxor %ymm1, %ymm2, %ymm2
        rorxq $63, %rcx, %r9
        vpsrlq $23, %ymm3, %ymm1
        xorq %rax, %r9
        vpsllq $41, %ymm3, %ymm3
        vpxor 96(%rsp), %ymm0, %ymm14
        rorxq $63, %rdx, %r10
        vpor %ymm1, %ymm3, %ymm1
        vpandn %ymm1, %ymm4, %ymm3
        xorq %rbx, %r10
        vpshufb 1312(%rsp), %ymm14, %ymm14
        rorxq $63, %rdi, %r11
        vpxor %ymm6, %ymm3, %ymm3
        vpandn %ymm6, %ymm7, %ymm6
        xorq %rcx, %r11
        vpxor 128(%rsi), %ymm12, %ymm12
        rorxq $63, %rax, %r12
        vmovdqa %ymm3, 832(%rsp)
        vpandn %ymm14, %ymm1, %ymm3
        xorq %rdx, %r12
        vpxor %ymm6, %ymm14, %ymm6
        vpxor %ymm4, %ymm3, %ymm4
        movq -96(%r14), %rax
        vpandn %ymm7, %ymm14, %ymm3
        xorq %r8, %rax
        vmovdqa %ymm6, 768(%rsp)
        vpxor %ymm6, %ymm12, %ymm7
        movq -48(%r14), %rbx
        vpxor %ymm0, %ymm15, %ymm6
        xorq %r9, %rbx
        vpxor 192(%rsp), %ymm11, %ymm15
        vpxor %ymm5, %ymm9, %ymm14
        rorxq $20, %rbx, %rbx
        vpsrlq $28, %ymm6, %ymm5
        vpsllq $36, %ymm6, %ymm6
        movq 0(%r14), %rcx
        vpxor %ymm1, %ymm3, %ymm3
        xorq %r10, %rcx
        vpxor 224(%rsp), %ymm8, %ymm1
        vpor %ymm5, %ymm6, %ymm6
        rorxq $21, %rcx, %rcx
        vpsrlq $57, %ymm15, %ymm5
        movq 48(%r14), %rdx
        vpsllq $7, %ymm15, %ymm15
        vmovdqa %ymm12, 608(%rsp)
        xorq %r11, %rdx
        vpxor 256(%rsp), %ymm10, %ymm12
        vpor %ymm5, %ymm15, %ymm15
        rorxq $43, %rdx, %rdx
        vpshufb 1344(%rsp), %ymm1, %ymm5
        movq 96(%r14), %rdi
        vpsrlq $10, %ymm14, %ymm1
        vpsllq $54, %ymm14, %ymm14
        xorq %r12, %rdi
        vpor %ymm1, %ymm14, %ymm1
        vpsrlq $5, %ymm12, %ymm14
        rorxq $50, %rdi, %rdi
        vpsllq $59, %ymm12, %ymm12
        andnq %rcx, %rbx, %rbp
        vpor %ymm12, %ymm14, %ymm12
        vpandn %ymm5, %ymm15, %ymm14
        xorq %rax, %rbp
        vmovdqa %ymm3, 896(%rsp)
        xorq 160(%rsi), %rbp
        vpxor %ymm6, %ymm14, %ymm14
        vmovdqa %ymm14, 1216(%rsp)
        movq %rbp, -96(%r15)
        vpxor %ymm3, %ymm14, %ymm14
        vpandn %ymm1, %ymm5, %ymm3
        andnq %rdx, %rcx, %r13
        vpxor %ymm3, %ymm15, %ymm3
        xorq %rbx, %r13
        vpxor %ymm3, %ymm7, %ymm7
        vmovdqa %ymm3, 1088(%rsp)
        movq %r13, -88(%r15)
        vpandn %ymm12, %ymm1, %ymm3
        andnq %rdi, %rdx, %rbp
        vpxor %ymm5, %ymm3, %ymm5
        vpandn %ymm6, %ymm12, %ymm3
        xorq %rcx, %rbp
        vpxor %ymm1, %ymm3, %ymm1
        vmovdqa %ymm1, 1152(%rsp)
        movq %rbp, -80(%r15)
        vpandn %ymm15, %ymm6, %ymm1
        andnq %rax, %rdi, %r13
        vpxor 384(%rsp), %ymm11, %ymm6
        vpxor %ymm1, %ymm12, %ymm12
        xorq %rdx, %r13
        vpxor %ymm13, %ymm8, %ymm1
        vpsrlq $12, %ymm6, %ymm13
        movq %r13, -72(%r15)
        vpsllq $52, %ymm6, %ymm6
        andnq %rbx, %rax, %rbp
        vpxor 288(%rsp), %ymm9, %ymm15
        vpor %ymm6, %ymm13, %ymm13
        xorq %rdi, %rbp
        vpsrlq $2, %ymm1, %ymm6
        movq %rbp, -64(%r15)
        vpsllq $62, %ymm1, %ymm1
        vpxor %ymm5, %ymm2, %ymm2
        movq -72(%r14), %rax
        vmovdqa %ymm5, 1120(%rsp)
        vpxor 320(%rsp), %ymm10, %ymm5
        xorq %r11, %rax
        vpor %ymm1, %ymm6, %ymm6
        rorxq $36, %rax, %rax
        vpsrlq $19, %ymm15, %ymm1
        vpsllq $45, %ymm15, %ymm15
        movq -24(%r14), %rbx
        vmovdqa %ymm4, 864(%rsp)
        xorq %r12, %rbx
        vpxor %ymm4, %ymm12, %ymm3
        vpxor 352(%rsp), %ymm0, %ymm4
        rorxq $44, %rbx, %rbx
        vpor %ymm1, %ymm15, %ymm1
        vpsrlq $14, %ymm5, %ymm15
        movq -16(%r14), %rcx
        vpsllq $50, %ymm5, %ymm5
        xorq %r8, %rcx
        vpor %ymm5, %ymm15, %ymm5
        vpsrlq $59, %ymm4, %ymm15
        rorxq $61, %rcx, %rcx
        vpsllq $5, %ymm4, %ymm4
        vpor %ymm4, %ymm15, %ymm4
        movq 32(%r14), %rdx
        vpandn %ymm1, %ymm6, %ymm15
        xorq %r9, %rdx
        vpxor %ymm13, %ymm15, %ymm15
        vmovdqa %ymm15, 1024(%rsp)
        rorxq $19, %rdx, %rdx
        vpxor %ymm3, %ymm15, %ymm15
        movq 80(%r14), %rdi
        vpandn %ymm5, %ymm1, %ymm3
        vpxor %ymm6, %ymm3, %ymm3
        xorq %r10, %rdi
        vmovdqa %ymm3, 1056(%rsp)
        vpxor %ymm3, %ymm14, %ymm3
        rorxq $3, %rdi, %rdi
        vpandn %ymm4, %ymm5, %ymm14
        andnq %rcx, %rbx, %rbp
        vpxor %ymm1, %ymm14, %ymm14
        vpandn %ymm13, %ymm4, %ymm1
        xorq %rax, %rbp
        vpxor %ymm1, %ymm5, %ymm5
        movq %rbp, -56(%r15)
        vpxor %ymm5, %ymm2, %ymm1
        vpandn %ymm6, %ymm13, %ymm2
        andnq %rdx, %rcx, %r13
        vpxor 448(%rsp), %ymm10, %ymm10
        vpxor %ymm4, %ymm2, %ymm4
        xorq %rbx, %r13
        vpxor 480(%rsp), %ymm0, %ymm0
        movq %r13, -48(%r15)
        vpxor 672(%rsp), %ymm4, %ymm13
        vpxor 704(%rsp), %ymm15, %ymm2
        andnq %rdi, %rdx, %rbp
        vpxor 832(%rsp), %ymm13, %ymm15
        xorq %rcx, %rbp
        vpxor 512(%rsp), %ymm11, %ymm13
        vpsrlq $22, %ymm10, %ymm11
        movq %rbp, -40(%r15)
        vpsllq $42, %ymm10, %ymm10
        vpxor 576(%rsp), %ymm9, %ymm9
        andnq %rax, %rdi, %r13
        vpxor 544(%rsp), %ymm8, %ymm6
        xorq %rdx, %r13
        vpsllq $35, %ymm0, %ymm8
        vpor %ymm11, %ymm10, %ymm11
        movq %r13, -32(%r15)
        vpsrlq $29, %ymm0, %ymm10
        vpsrlq $45, %ymm13, %ymm0
        andnq %rbx, %rax, %rbp
        vpsllq $19, %ymm13, %ymm13
        xorq %rdi, %rbp
        vpor %ymm10, %ymm8, %ymm8
        vpsrlq $43, %ymm6, %ymm10
        movq %rbp, -24(%r15)
        vpsllq $21, %ymm6, %ymm6
        movq -88(%r14), %rax
        vpor %ymm0, %ymm13, %ymm0
        vpsrlq $18, %ymm9, %ymm13
        xorq %r9, %rax
        vpsllq $46, %ymm9, %ymm9
        vpor %ymm6, %ymm10, %ymm6
        rorxq $63, %rax, %rax
        vpor %ymm13, %ymm9, %ymm10
        movq -40(%r14), %rbx
        vpandn %ymm0, %ymm8, %ymm13
        vpxor %ymm7, %ymm14, %ymm7
        xorq %r10, %rbx
        vpxor %ymm11, %ymm13, %ymm13
        rorxq $58, %rbx, %rbx
        vpxor %ymm7, %ymm13, %ymm9
        vpandn %ymm6, %ymm0, %ymm7
        movq 8(%r14), %rcx
        vpxor %ymm7, %ymm8, %ymm7
        vpxor 1152(%rsp), %ymm15, %ymm15
        xorq %r11, %rcx
        vpxor %ymm1, %ymm7, %ymm1
        rorxq $39, %rcx, %rcx
        vmovdqa %ymm7, 1280(%rsp)
        vpandn %ymm10, %ymm6, %ymm7
        movq 56(%r14), %rdx
        vpxor %ymm0, %ymm7, %ymm7
        vpxor %ymm7, %ymm15, %ymm0
        xorq %r12, %rdx
        vpandn %ymm11, %ymm10, %ymm15
        rorxq $56, %rdx, %rdx
        vpandn %ymm8, %ymm11, %ymm11
        vpxor %ymm6, %ymm15, %ymm15
        movq 64(%r14), %rdi
        vpxor 736(%rsp), %ymm3, %ymm3
        xorq %r8, %rdi
        vpxor %ymm10, %ymm11, %ymm6
        vpxor %ymm2, %ymm15, %ymm2
        rorxq $46, %rdi, %rdi
        vpxor %ymm6, %ymm3, %ymm8
        vpaddq %ymm2, %ymm2, %ymm10
        andnq %rcx, %rbx, %rbp
        vpsrlq $63, %ymm2, %ymm3
        xorq %rax, %rbp
        vpsrlq $63, %ymm9, %ymm11
        vpor %ymm3, %ymm10, %ymm3
        movq %rbp, -16(%r15)
        vpxor %ymm1, %ymm3, %ymm10
        andnq %rdx, %rcx, %r13
        vpaddq %ymm9, %ymm9, %ymm3
        vpor %ymm3, %ymm11, %ymm3
        xorq %rbx, %r13
        vpxor %ymm2, %ymm3, %ymm11
        vpsrlq $63, %ymm0, %ymm3
        movq %r13, -8(%r15)
        vpaddq %ymm0, %ymm0, %ymm2
        andnq %rdi, %rdx, %rbp
        vpor %ymm3, %ymm2, %ymm3
        vpsrlq $63, %ymm8, %ymm2
        xorq %rcx, %rbp
        vpxor %ymm3, %ymm9, %ymm9
        vpaddq %ymm8, %ymm8, %ymm3
        movq %rbp, 0(%r15)
        vpor %ymm2, %ymm3, %ymm2
        andnq %rax, %rdi, %r13
        vpxor %ymm0, %ymm2, %ymm0
        vpsrlq $63, %ymm1, %ymm2
        xorq %rdx, %r13
        vpaddq %ymm1, %ymm1, %ymm1
        movq %r13, 8(%r15)
        vpor %ymm1, %ymm2, %ymm1
        vpxor %ymm1, %ymm8, %ymm8
        andnq %rbx, %rax, %rbp
        vpxor %ymm0, %ymm12, %ymm1
        vpxor %ymm6, %ymm11, %ymm3
        xorq %rdi, %rbp
        vpxor %ymm4, %ymm10, %ymm6
        movq %rbp, 16(%r15)
        vpsrlq $7, %ymm1, %ymm4
        vpsllq $57, %ymm1, %ymm1
        movq -64(%r14), %rax
        vpxor 608(%rsp), %ymm8, %ymm2
        xorq %r12, %rax
        vpor %ymm1, %ymm4, %ymm1
        vpsrlq $14, %ymm3, %ymm4
        rorxq $37, %rax, %rax
        vpsllq $50, %ymm3, %ymm3
        vpor %ymm4, %ymm3, %ymm3
        movq -56(%r14), %rbx
        vpsrlq $28, %ymm2, %ymm4
        xorq %r8, %rbx
        vpsllq $36, %ymm2, %ymm2
        vpor %ymm4, %ymm2, %ymm2
        rorxq $28, %rbx, %rbx
        vpxor 800(%rsp), %ymm9, %ymm12
        movq -8(%r14), %rcx
        vpandn %ymm2, %ymm3, %ymm4
        vpxor %ymm1, %ymm4, %ymm4
        xorq %r9, %rcx
        vmovdqa %ymm4, 96(%rsp)
        vpshufb 1344(%rsp), %ymm12, %ymm4
        rorxq $54, %rcx, %rcx
        vpandn %ymm4, %ymm2, %ymm12
        movq 40(%r14), %rdx
        vpxor %ymm3, %ymm12, %ymm12
        vmovdqa %ymm12, 192(%rsp)
        xorq %r10, %rdx
        vpsrlq $49, %ymm6, %ymm12
        vpsllq $15, %ymm6, %ymm6
        rorxq $49, %rdx, %rdx
        vpor %ymm6, %ymm12, %ymm6
        movq 88(%r14), %rdi
        vpandn %ymm6, %ymm4, %ymm12
        vpxor %ymm2, %ymm12, %ymm2
        xorq %r11, %rdi
        vpxor 192(%rsi), %ymm2, %ymm12
        rorxq $8, %rdi, %rdi
        vpandn %ymm1, %ymm6, %ymm2
        vpandn %ymm3, %ymm1, %ymm1
        andnq %rcx, %rbx, %rbp
        vpxor %ymm4, %ymm2, %ymm2
        vpxor 896(%rsp), %ymm11, %ymm4
        xorq %rax, %rbp
        vpxor %ymm1, %ymm6, %ymm3
        movq %rbp, 24(%r15)
        vpxor %ymm8, %ymm14, %ymm1
        vpxor %ymm7, %ymm10, %ymm6
        andnq %rdx, %rcx, %r13
        vpxor 1120(%rsp), %ymm9, %ymm7
        xorq %rbx, %r13
        vmovdqa %ymm3, 448(%rsp)
        vpshufb 1408(%rsp), %ymm4, %ymm3
        movq %r13, 32(%r15)
        vpsrlq $25, %ymm1, %ymm4
        vpsllq $39, %ymm1, %ymm1
        andnq %rdi, %rdx, %rbp
        vpor %ymm1, %ymm4, %ymm1
        xorq %rcx, %rbp
        vpsrlq $47, %ymm7, %ymm4
        vpsllq $17, %ymm7, %ymm7
        movq %rbp, 40(%r15)
        vpor %ymm4, %ymm7, %ymm7
        vpandn %ymm7, %ymm1, %ymm4
        andnq %rax, %rdi, %r13
        vmovdqa %ymm2, 288(%rsp)
        xorq %rdx, %r13
        vpxor %ymm4, %ymm3, %ymm4
        vmovdqa %ymm4, 32(%rsp)
        movq %r13, 48(%r15)
        vpxor %ymm4, %ymm2, %ymm4
        andnq %rbx, %rax, %rbp
        vpsrlq $31, %ymm6, %ymm2
        vpsllq $33, %ymm6, %ymm6
        xorq %rdi, %rbp
        vpor %ymm2, %ymm6, %ymm2
        vpxor 704(%rsp), %ymm0, %ymm6
        movq %rbp, 56(%r15)
        vpandn %ymm2, %ymm7, %ymm14
        movq -80(%r14), %rax
        vpxor %ymm1, %ymm14, %ymm14
        vmovdqa %ymm14, 320(%rsp)
        xorq %r10, %rax
        vpandn %ymm6, %ymm2, %ymm14
        rorxq $2, %rax, %rax
        vpxor %ymm7, %ymm14, %ymm14
        vpandn %ymm3, %ymm6, %ymm7
        movq -32(%r14), %rbx
        vpandn %ymm1, %ymm3, %ymm3
        vmovdqa %ymm12, 0(%rsp)
        xorq %r11, %rbx
        vpxor %ymm6, %ymm3, %ymm1
        rorxq $9, %rbx, %rbx
        vpxor %ymm0, %ymm15, %ymm3
        vmovdqa %ymm1, 224(%rsp)
        movq 16(%r14), %rcx
        vpxor %ymm1, %ymm12, %ymm6
        vpxor 736(%rsp), %ymm11, %ymm1
        xorq %r12, %rcx
        vpsrlq $36, %ymm3, %ymm12
        rorxq $25, %rcx, %rcx
        vpsllq $28, %ymm3, %ymm3
        vpxor %ymm5, %ymm9, %ymm15
        movq 24(%r14), %rdx
        vpor %ymm3, %ymm12, %ymm12
        xorq %r8, %rdx
        vpsrlq $1, %ymm1, %ymm3
        vpsllq $63, %ymm1, %ymm1
        rorxq $23, %rdx, %rdx
        vpxor %ymm2, %ymm7, %ymm2
        vpxor 768(%rsp), %ymm8, %ymm7
        movq 72(%r14), %rdi
        vpxor 1152(%rsp), %ymm10, %ymm5
        xorq %r9, %rdi
        vpor %ymm1, %ymm3, %ymm3
        vpsrlq $18, %ymm15, %ymm1
        rorxq $62, %rdi, %rdi
        vpsllq $46, %ymm15, %ymm15
        andnq %rcx, %rbx, %rbp
        vpshufb 1312(%rsp), %ymm7, %ymm7
        vpor %ymm1, %ymm15, %ymm1
        xorq %rax, %rbp
        vpsrlq $13, %ymm5, %ymm15
        vpsllq $51, %ymm5, %ymm5
        movq %rbp, 64(%r15)
        vpor %ymm5, %ymm15, %ymm5
        andnq %rdx, %rcx, %r13
        vpandn %ymm7, %ymm3, %ymm15
        vmovdqa %ymm2, 128(%rsp)
        xorq %rbx, %r13
        vpxor %ymm12, %ymm15, %ymm15
        movq %r13, 72(%r15)
        vmovdqa %ymm15, 384(%rsp)
        vpxor %ymm2, %ymm15, %ymm15
        andnq %rdi, %rdx, %rbp
        vpandn %ymm1, %ymm7, %ymm2
        vpxor %ymm2, %ymm3, %ymm2
        xorq %rcx, %rbp
        vmovdqa %ymm2, 544(%rsp)
        movq %rbp, 80(%r15)
        vpxor %ymm2, %ymm6, %ymm2
        vpandn %ymm5, %ymm1, %ymm6
        andnq %rax, %rdi, %r13
        vpxor %ymm7, %ymm6, %ymm6
        vpandn %ymm12, %ymm5, %ymm7
        xorq %rdx, %r13
        vpxor %ymm1, %ymm7, %ymm7
        movq %r13, 88(%r15)
        vpandn %ymm3, %ymm12, %ymm1
        vmovdqa %ymm14, 480(%rsp)
        andnq %rbx, %rax, %rbp
        vpxor %ymm1, %ymm5, %ymm12
        xorq %rdi, %rbp
        vpxor %ymm12, %ymm14, %ymm3
        vpxor %ymm13, %ymm8, %ymm14
        movq %rbp, 96(%r15)
        vpxor 1216(%rsp), %ymm11, %ymm13
        vpxor 640(%rsp), %ymm9, %ymm5
        movq -96(%r15), %rax
        vpsrlq $20, %ymm13, %ymm1
        movq -88(%r15), %rbx
        vpsllq $44, %ymm13, %ymm13
        vmovdqa %ymm7, 256(%rsp)
        movq -80(%r15), %rcx
        vpor %ymm1, %ymm13, %ymm13
        movq -72(%r15), %rdx
        vpsrlq $10, %ymm14, %ymm1
        vpsllq $54, %ymm14, %ymm14
        movq -64(%r15), %rdi
        vpxor 832(%rsp), %ymm10, %ymm7
        vpor %ymm1, %ymm14, %ymm1
        xorq -56(%r15), %rax
        vpsrlq $27, %ymm5, %ymm14
        xorq -48(%r15), %rbx
        vpsllq $37, %ymm5, %ymm5
        vmovdqa %ymm6, 160(%rsp)
        xorq -40(%r15), %rcx
        vpxor %ymm6, %ymm4, %ymm6
        vpxor 1024(%rsp), %ymm0, %ymm4
        xorq -32(%r15), %rdx
        vpor %ymm5, %ymm14, %ymm5
        xorq -24(%r15), %rdi
        vpsrlq $22, %ymm7, %ymm14
        vpsllq $42, %ymm7, %ymm7
        xorq -16(%r15), %rax
        vpor %ymm7, %ymm14, %ymm7
        xorq -8(%r15), %rbx
        vpsrlq $3, %ymm4, %ymm14
        vpsllq $61, %ymm4, %ymm4
        xorq 0(%r15), %rcx
        vpor %ymm4, %ymm14, %ymm4
        vpandn %ymm5, %ymm1, %ymm14
        xorq 8(%r15), %rdx
        vpxor %ymm13, %ymm14, %ymm14
        xorq 16(%r15), %rdi
        vmovdqa %ymm14, 352(%rsp)
        vpxor %ymm3, %ymm14, %ymm3
        xorq 24(%r15), %rax
        vpandn %ymm7, %ymm5, %ymm14
        xorq 32(%r15), %rbx
        vpxor %ymm1, %ymm14, %ymm14
        vpxor 672(%rsp), %ymm10, %ymm10
        xorq 40(%r15), %rcx
        vmovdqa %ymm14, 512(%rsp)
        vpxor %ymm14, %ymm15, %ymm15
        xorq 48(%r15), %rdx
        vpandn %ymm4, %ymm7, %ymm14
        xorq 56(%r15), %rdi
        vpxor 864(%rsp), %ymm0, %ymm0
        vpxor %ymm5, %ymm14, %ymm14
        xorq 64(%r15), %rax
        vpandn %ymm13, %ymm4, %ymm5
        xorq 72(%r15), %rbx
        vpandn %ymm1, %ymm13, %ymm13
        vpxor 192(%rsp), %ymm15, %ymm1
        xorq 80(%r15), %rcx
        vpxor 1056(%rsp), %ymm11, %ymm15
        vpxor 1088(%rsp), %ymm8, %ymm11
        xorq 88(%r15), %rdx
        vpsllq $34, %ymm10, %ymm8
        xorq 96(%r15), %rdi
        vpxor %ymm4, %ymm13, %ymm4
        vpxor 1280(%rsp), %ymm9, %ymm13
        rorxq $63, %rbx, %r8
        vpsrlq $30, %ymm10, %ymm9
        vpor %ymm9, %ymm8, %ymm10
        xorq %rdi, %r8
        vpsrlq $37, %ymm0, %ymm8
        rorxq $63, %rcx, %r9
        vpsllq $27, %ymm0, %ymm0
        vpor %ymm0, %ymm8, %ymm9
        xorq %rax, %r9
        vpsllq $11, %ymm15, %ymm8
        rorxq $63, %rdx, %r10
        vpsrlq $53, %ymm15, %ymm0
        vpor %ymm0, %ymm8, %ymm15
        xorq %rbx, %r10
        vpsrlq $51, %ymm11, %ymm8
        vpsllq $13, %ymm11, %ymm0
        rorxq $63, %rdi, %r11
        vpxor %ymm7, %ymm5, %ymm5
        xorq %rcx, %r11
        vpor %ymm0, %ymm8, %ymm0
        vpsrlq $26, %ymm13, %ymm8
        rorxq $63, %rax, %r12
        vpsllq $38, %ymm13, %ymm13
        xorq %rdx, %r12
        vpxor %ymm5, %ymm6, %ymm7
        vpor %ymm8, %ymm13, %ymm11
        movq -96(%r15), %rax
        vpandn %ymm0, %ymm15, %ymm8
        vpxor %ymm9, %ymm8, %ymm8
        xorq %r8, %rax
        vpandn %ymm15, %ymm9, %ymm13
        movq -48(%r15), %rbx
        vmovdqa %ymm8, 576(%rsp)
        vpxor %ymm7, %ymm8, %ymm8
        xorq %r9, %rbx
        vpandn %ymm11, %ymm0, %ymm7
        vpxor 96(%rsp), %ymm3, %ymm6
        rorxq $20, %rbx, %rbx
        vpxor %ymm7, %ymm15, %ymm7
        movq 0(%r15), %rcx
        vpandn %ymm10, %ymm11, %ymm15
        vpxor %ymm0, %ymm15, %ymm15
        xorq %r10, %rcx
        vpxor 448(%rsp), %ymm4, %ymm3
        rorxq $21, %rcx, %rcx
        vpxor %ymm6, %ymm15, %ymm0
        vpxor %ymm2, %ymm14, %ymm2
        movq 48(%r15), %rdx
        vpxor %ymm10, %ymm13, %ymm13
        vpandn %ymm9, %ymm10, %ymm6
        xorq %r11, %rdx
        vpaddq %ymm0, %ymm0, %ymm10
        rorxq $43, %rdx, %rdx
        vpsrlq $63, %ymm0, %ymm9
        vpxor 320(%rsp), %ymm3, %ymm3
        movq 96(%r15), %rdi
        vpxor %ymm2, %ymm13, %ymm2
        xorq %r12, %rdi
        vpxor %ymm6, %ymm11, %ymm6
        vpor %ymm9, %ymm10, %ymm11
        rorxq $50, %rdi, %rdi
        vpxor 256(%rsp), %ymm3, %ymm3
        vpaddq %ymm2, %ymm2, %ymm9
        andnq %rcx, %rbx, %rbp
        vpxor %ymm8, %ymm11, %ymm10
        xorq %rax, %rbp
        vpsrlq $63, %ymm2, %ymm11
        vpxor %ymm7, %ymm3, %ymm3
        xorq 256(%rsi), %rbp
        vpor %ymm11, %ymm9, %ymm11
        vpsrlq $63, %ymm3, %ymm9
        movq %rbp, -96(%r14)
        vpxor %ymm0, %ymm11, %ymm11
        andnq %rdx, %rcx, %r13
        vpaddq %ymm3, %ymm3, %ymm0
        vpxor %ymm1, %ymm6, %ymm1
        xorq %rbx, %r13
        vpor %ymm0, %ymm9, %ymm9
        movq %r13, -88(%r14)
        vpaddq %ymm1, %ymm1, %ymm0
        vpxor %ymm2, %ymm9, %ymm9
        andnq %rdi, %rdx, %rbp
        vpsrlq $63, %ymm1, %ymm2
        vpor %ymm0, %ymm2, %ymm0
        xorq %rcx, %rbp
        vpsrlq $63, %ymm8, %ymm2
        movq %rbp, -80(%r14)
        vpxor %ymm0, %ymm3, %ymm0
        vpaddq %ymm8, %ymm8, %ymm3
        andnq %rax, %rdi, %r13
        vpor %ymm2, %ymm3, %ymm2
        xorq %rdx, %r13
        vpxor %ymm1, %ymm2, %ymm8
        vpxor %ymm0, %ymm12, %ymm3
        movq %r13, -72(%r14)
        vpxor %ymm6, %ymm11, %ymm6
        vpsrlq $63, %ymm3, %ymm12
        andnq %rbx, %rax, %rbp
        vpaddq %ymm3, %ymm3, %ymm3
        xorq %rdi, %rbp
        vpxor %ymm4, %ymm10, %ymm2
        vpxor 0(%rsp), %ymm8, %ymm4
        movq %rbp, -64(%r14)
        vpor %ymm3, %ymm12, %ymm3
        movq -72(%r15), %rax
        vpsrlq $6, %ymm6, %ymm12
        vpsllq $58, %ymm6, %ymm6
        xorq %r11, %rax
        vpor %ymm6, %ymm12, %ymm6
        vpsrlq $20, %ymm4, %ymm12
        rorxq $36, %rax, %rax
        vpsllq $44, %ymm4, %ymm4
        movq -24(%r15), %rbx
        vpor %ymm4, %ymm12, %ymm12
        vpxor 32(%rsp), %ymm9, %ymm1
        xorq %r12, %rbx
        vpandn %ymm12, %ymm6, %ymm4
        vpxor %ymm3, %ymm4, %ymm4
        rorxq $44, %rbx, %rbx
        vmovdqa %ymm4, 704(%rsp)
        movq -16(%r15), %rcx
        vpshufb 1376(%rsp), %ymm1, %ymm4
        vpandn %ymm4, %ymm12, %ymm1
        xorq %r8, %rcx
        vpxor %ymm1, %ymm6, %ymm1
        rorxq $61, %rcx, %rcx
        vpandn %ymm6, %ymm3, %ymm6
        vmovdqa %ymm1, 736(%rsp)
        movq 32(%r15), %rdx
        vpsrlq $41, %ymm2, %ymm1
        vpsllq $23, %ymm2, %ymm2
        xorq %r9, %rdx
        vpor %ymm1, %ymm2, %ymm1
        rorxq $19, %rdx, %rdx
        vpandn %ymm1, %ymm4, %ymm2
        vpxor %ymm1, %ymm6, %ymm6
        movq 80(%r15), %rdi
        vpxor %ymm2, %ymm12, %ymm12
        xorq %r10, %rdi
        vpandn %ymm3, %ymm1, %ymm2
        vmovdqa %ymm6, 672(%rsp)
        rorxq $3, %rdi, %rdi
        vpxor %ymm8, %ymm14, %ymm6
        vpxor 160(%rsp), %ymm9, %ymm1
        andnq %rcx, %rbx, %rbp
        vpxor %ymm4, %ymm2, %ymm2
        xorq %rax, %rbp
        vpsrlq $17, %ymm6, %ymm4
        vpsllq $47, %ymm6, %ymm6
        movq %rbp, -56(%r14)
        vpor %ymm4, %ymm6, %ymm6
        vpsrlq $39, %ymm1, %ymm4
        andnq %rdx, %rcx, %r13
        vpsllq $25, %ymm1, %ymm1
        xorq %rbx, %r13
        vpxor %ymm7, %ymm10, %ymm3
        vpor %ymm1, %ymm4, %ymm4
        movq %r13, -48(%r14)
        vpxor 128(%rsp), %ymm11, %ymm7
        andnq %rdi, %rdx, %rbp
        vpandn %ymm4, %ymm6, %ymm1
        vmovdqa %ymm2, 640(%rsp)
        xorq %rcx, %rbp
        vpxor %ymm1, %ymm7, %ymm1
        vmovdqa %ymm1, 800(%rsp)
        movq %rbp, -40(%r14)
        vpxor %ymm1, %ymm2, %ymm2
        andnq %rax, %rdi, %r13
        vpsrlq $23, %ymm3, %ymm1
        vpsllq $41, %ymm3, %ymm3
        xorq %rdx, %r13
        vpxor 96(%rsp), %ymm0, %ymm14
        movq %r13, -32(%r14)
        vpor %ymm1, %ymm3, %ymm1
        vpandn %ymm1, %ymm4, %ymm3
        andnq %rbx, %rax, %rbp
        vpshufb 1312(%rsp), %ymm14, %ymm14
        vpxor %ymm6, %ymm3, %ymm3
        xorq %rdi, %rbp
        vpandn %ymm6, %ymm7, %ymm6
        movq %rbp, -24(%r14)
        vpxor 224(%rsi), %ymm12, %ymm12
        vmovdqa %ymm3, 832(%rsp)
        movq -88(%r15), %rax
        vpandn %ymm14, %ymm1, %ymm3
        vpxor %ymm6, %ymm14, %ymm6
        xorq %r9, %rax
        vpxor %ymm4, %ymm3, %ymm4
        rorxq $63, %rax, %rax
        vpandn %ymm7, %ymm14, %ymm3
        vmovdqa %ymm6, 768(%rsp)
        movq -40(%r15), %rbx
        vpxor %ymm6, %ymm12, %ymm7
        xorq %r10, %rbx
        vpxor %ymm0, %ymm15, %ymm6
        vpxor 192(%rsp), %ymm11, %ymm15
        rorxq $58, %rbx, %rbx
        vpxor %ymm5, %ymm9, %ymm14
        vpsrlq $28, %ymm6, %ymm5
        movq 8(%r15), %rcx
        vpsllq $36, %ymm6, %ymm6
        xorq %r11, %rcx
        vpxor %ymm1, %ymm3, %ymm3
        vpxor 224(%rsp), %ymm8, %ymm1
        rorxq $39, %rcx, %rcx
        vpor %ymm5, %ymm6, %ymm6
        movq 56(%r15), %rdx
        vpsrlq $57, %ymm15, %ymm5
        vpsllq $7, %ymm15, %ymm15
        xorq %r12, %rdx
        vmovdqa %ymm12, 608(%rsp)
        vpxor 256(%rsp), %ymm10, %ymm12
        rorxq $56, %rdx, %rdx
        vpor %ymm5, %ymm15, %ymm15
        movq 64(%r15), %rdi
        vpshufb 1344(%rsp), %ymm1, %ymm5
        vpsrlq $10, %ymm14, %ymm1
        xorq %r8, %rdi
        vpsllq $54, %ymm14, %ymm14
        rorxq $46, %rdi, %rdi
        vpor %ymm1, %ymm14, %ymm1
        vpsrlq $5, %ymm12, %ymm14
        andnq %rcx, %rbx, %rbp
        vpsllq $59, %ymm12, %ymm12
        vpor %ymm12, %ymm14, %ymm12
        xorq %rax, %rbp
        vpandn %ymm5, %ymm15, %ymm14
        movq %rbp, -16(%r14)
        vmovdqa %ymm3, 896(%rsp)
        vpxor %ymm6, %ymm14, %ymm14
        andnq %rdx, %rcx, %r13
        vmovdqa %ymm14, 1216(%rsp)
        vpxor %ymm3, %ymm14, %ymm14
        xorq %rbx, %r13
        vpandn %ymm1, %ymm5, %ymm3
        movq %r13, -8(%r14)
        vpxor %ymm3, %ymm15, %ymm3
        vpxor %ymm3, %ymm7, %ymm7
        andnq %rdi, %rdx, %rbp
        vmovdqa %ymm3, 1088(%rsp)
        xorq %rcx, %rbp
        vpandn %ymm12, %ymm1, %ymm3
        vpxor %ymm5, %ymm3, %ymm5
        movq %rbp, 0(%r14)
        vpandn %ymm6, %ymm12, %ymm3
        vpxor %ymm1, %ymm3, %ymm1
        andnq %rax, %rdi, %r13
        vmovdqa %ymm1, 1152(%rsp)
        xorq %rdx, %r13
        vpandn %ymm15, %ymm6, %ymm1
        vpxor 384(%rsp), %ymm11, %ymm6
        movq %r13, 8(%r14)
        vpxor %ymm1, %ymm12, %ymm12
        andnq %rbx, %rax, %rbp
        vpxor %ymm13, %ymm8, %ymm1
        vpsrlq $12, %ymm6, %ymm13
        xorq %rdi, %rbp
        vpsllq $52, %ymm6, %ymm6
        vpxor 288(%rsp), %ymm9, %ymm15
        movq %rbp, 16(%r14)
        vpor %ymm6, %ymm13, %ymm13
        movq -64(%r15), %rax
        vpsrlq $2, %ymm1, %ymm6
        vpsllq $62, %ymm1, %ymm1
        xorq %r12, %rax
        vpxor %ymm5, %ymm2, %ymm2
        vmovdqa %ymm5, 1120(%rsp)
        rorxq $37, %rax, %rax
        vpxor 320(%rsp), %ymm10, %ymm5
        movq -56(%r15), %rbx
        vpor %ymm1, %ymm6, %ymm6
        vpsrlq $19, %ymm15, %ymm1
        xorq %r8, %rbx
        vpsllq $45, %ymm15, %ymm15
        rorxq $28, %rbx, %rbx
        vmovdqa %ymm4, 864(%rsp)
        vpxor %ymm4, %ymm12, %ymm3
        movq -8(%r15), %rcx
        vpxor 352(%rsp), %ymm0, %ymm4
        vpor %ymm1, %ymm15, %ymm1
        xorq %r9, %rcx
        vpsrlq $14, %ymm5, %ymm15
        rorxq $54, %rcx, %rcx
        vpsllq $50, %ymm5, %ymm5
        vpor %ymm5, %ymm15, %ymm5
        movq 40(%r15), %rdx
        vpsrlq $59, %ymm4, %ymm15
        xorq %r10, %rdx
        vpsllq $5, %ymm4, %ymm4
        vpor %ymm4, %ymm15, %ymm4
        rorxq $49, %rdx, %rdx
        vpandn %ymm1, %ymm6, %ymm15
        vpxor %ymm13, %ymm15, %ymm15
        movq 88(%r15), %rdi
        vmovdqa %ymm15, 1024(%rsp)
        xorq %r11, %rdi
        vpxor %ymm3, %ymm15, %ymm15
        vpandn %ymm5, %ymm1, %ymm3
        rorxq $8, %rdi, %rdi
        vpxor %ymm6, %ymm3, %ymm3
        vmovdqa %ymm3, 1056(%rsp)
        andnq %rcx, %rbx, %rbp
        vpxor %ymm3, %ymm14, %ymm3
        xorq %rax, %rbp
        vpandn %ymm4, %ymm5, %ymm14
        vpxor %ymm1, %ymm14, %ymm14
        movq %rbp, 24(%r14)
        vpandn %ymm13, %ymm4, %ymm1
        andnq %rdx, %rcx, %r13
        vpxor %ymm1, %ymm5, %ymm5
        vpxor %ymm5, %ymm2, %ymm1
        xorq %rbx, %r13
        vpandn %ymm6, %ymm13, %ymm2
        vpxor 448(%rsp), %ymm10, %ymm10
        movq %r13, 32(%r14)
        vpxor %ymm4, %ymm2, %ymm4
        andnq %rdi, %rdx, %rbp
        vpxor 480(%rsp), %ymm0, %ymm0
        vpxor 672(%rsp), %ymm4, %ymm13
        xorq %rcx, %rbp
        vpxor 704(%rsp), %ymm15, %ymm2
        movq %rbp, 40(%r14)
        vpxor 832(%rsp), %ymm13, %ymm15
        vpxor 512(%rsp), %ymm11, %ymm13
        andnq %rax, %rdi, %r13
        vpsrlq $22, %ymm10, %ymm11
        vpsllq $42, %ymm10, %ymm10
        xorq %rdx, %r13
        vpxor 576(%rsp), %ymm9, %ymm9
        movq %r13, 48(%r14)
        vpxor 544(%rsp), %ymm8, %ymm6
        vpsllq $35, %ymm0, %ymm8
        andnq %rbx, %rax, %rbp
        vpor %ymm11, %ymm10, %ymm11
        xorq %rdi, %rbp
        vpsrlq $29, %ymm0, %ymm10
        vpsrlq $45, %ymm13, %ymm0
        movq %rbp, 56(%r14)
        vpsllq $19, %ymm13, %ymm13
        vpor %ymm10, %ymm8, %ymm8
        movq -80(%r15), %rax
        vpsrlq $43, %ymm6, %ymm10
        xorq %r10, %rax
        vpsllq $21, %ymm6, %ymm6
        vpor %ymm0, %ymm13, %ymm0
        rorxq $2, %rax, %rax
        vpsrlq $18, %ymm9, %ymm13
        vpsllq $46, %ymm9, %ymm9
        movq -32(%r15), %rbx
        vpor %ymm6, %ymm10, %ymm6
        xorq %r11, %rbx
        vpor %ymm13, %ymm9, %ymm10
        vpandn %ymm0, %ymm8, %ymm13
        rorxq $9, %rbx, %rbx
        vpxor %ymm7, %ymm14, %ymm7
        movq 16(%r15), %rcx
        vpxor %ymm11, %ymm13, %ymm13
        vpxor %ymm7, %ymm13, %ymm9
        xorq %r12, %rcx
        vpandn %ymm6, %ymm0, %ymm7
        vpxor %ymm7, %ymm8, %ymm7
        rorxq $25, %rcx, %rcx
        vpxor 1152(%rsp), %ymm15, %ymm15
        movq 24(%r15), %rdx
        vpxor %ymm1, %ymm7, %ymm1
        vmovdqa %ymm7, 1280(%rsp)
        xorq %r8, %rdx
        vpandn %ymm10, %ymm6, %ymm7
        rorxq $23, %rdx, %rdx
        vpxor %ymm0, %ymm7, %ymm7
        vpxor %ymm7, %ymm15, %ymm0
        movq 72(%r15), %rdi
        vpandn %ymm11, %ymm10, %ymm15
        vpandn %ymm8, %ymm11, %ymm11
        xorq %r9, %rdi
        vpxor %ymm6, %ymm15, %ymm15
        rorxq $62, %rdi, %rdi
        vpxor 736(%rsp), %ymm3, %ymm3
        vpxor %ymm10, %ymm11, %ymm6
        andnq %rcx, %rbx, %rbp
        vpxor %ymm2, %ymm15, %ymm2
        vpxor %ymm6, %ymm3, %ymm8
        xorq %rax, %rbp
        vpaddq %ymm2, %ymm2, %ymm10
        movq %rbp, 64(%r14)
        vpsrlq $63, %ymm2, %ymm3
        vpsrlq $63, %ymm9, %ymm11
        andnq %rdx, %rcx, %r13
        vpor %ymm3, %ymm10, %ymm3
        xorq %rbx, %r13
        vpxor %ymm1, %ymm3, %ymm10
        vpaddq %ymm9, %ymm9, %ymm3
        movq %r13, 72(%r14)
        vpor %ymm3, %ymm11, %ymm3
        vpxor %ymm2, %ymm3, %ymm11
        andnq %rdi, %rdx, %rbp
        vpsrlq $63, %ymm0, %ymm3
        xorq %rcx, %rbp
        vpaddq %ymm0, %ymm0, %ymm2
        vpor %ymm3, %ymm2, %ymm3
        movq %rbp, 80(%r14)
        vpsrlq $63, %ymm8, %ymm2
        andnq %rax, %rdi, %r13
        vpxor %ymm3, %ymm9, %ymm9
        vpaddq %ymm8, %ymm8, %ymm3
        xorq %rdx, %r13
        vpor %ymm2, %ymm3, %ymm2
        vpxor %ymm0, %ymm2, %ymm0
        movq %r13, 88(%r14)
        vpsrlq $63, %ymm1, %ymm2
        andnq %rbx, %rax, %rbp
        vpaddq %ymm1, %ymm1, %ymm1
        vpor %ymm1, %ymm2, %ymm1
        xorq %rdi, %rbp
        vpxor %ymm1, %ymm8, %ymm8
        movq %rbp, 96(%r14)
        addq $288, %rsi
        cmpq 1680(%rsp), %rsi
        jne Lp_kw16
        vzeroupper
        movq 1664(%rsp), %rsp
        popq %r15
        popq %r14
        popq %r13
        popq %r12
        popq %rbp
        popq %rbx
        retq
.balign 16
.global kw18
kw18:
        pushq %rbx
        pushq %rbp
        pushq %r12
        pushq %r13
        pushq %r14
        pushq %r15
        movq %rsp, %rax
        andq $-32, %rsp
        subq $1696, %rsp
        movq %rax, 1664(%rsp)
        movq %rdi, 1672(%rsp)
        leaq 1152(%rsi), %rax
        movq %rax, 1680(%rsp)
        vmovdqa 0(%rdx), %ymm0
        vmovdqa %ymm0, 1312(%rsp)
        vmovdqa 32(%rdx), %ymm0
        vmovdqa %ymm0, 1344(%rsp)
        vmovdqa 64(%rdx), %ymm0
        vmovdqa %ymm0, 1376(%rsp)
        vmovdqa 96(%rdx), %ymm0
        vmovdqa %ymm0, 1408(%rsp)
        leaq 96(%rcx), %r14
        leaq 1536(%rsp), %r15
        vmovdqa 0(%rdi), %ymm12
        vmovdqa 32(%rdi), %ymm13
        vmovdqa 64(%rdi), %ymm1
        vmovdqa 96(%rdi), %ymm2
        vmovdqa 128(%rdi), %ymm3
        vmovdqa 160(%rdi), %ymm8
        vmovdqa 192(%rdi), %ymm9
        vmovdqa 224(%rdi), %ymm10
        vmovdqa 256(%rdi), %ymm11
        vmovdqa 288(%rdi), %ymm0
        vmovdqa 320(%rdi), %ymm14
        vmovdqa 512(%rdi), %ymm6
        vmovdqa %ymm12, 608(%rsp)
        vmovdqa %ymm13, 640(%rsp)
        vmovdqa %ymm1, 672(%rsp)
        vmovdqa %ymm2, 704(%rsp)
        vmovdqa %ymm3, 736(%rsp)
        vmovdqa %ymm8, 768(%rsp)
        vmovdqa %ymm9, 800(%rsp)
        vmovdqa %ymm10, 832(%rsp)
        vmovdqa %ymm11, 864(%rsp)
        vmovdqa %ymm0, 896(%rsp)
        vmovdqa %ymm6, 1120(%rsp)
        vpxor %ymm8, %ymm12, %ymm12
        vpxor %ymm9, %ymm13, %ymm13
        vpxor %ymm10, %ymm1, %ymm1
        vpxor %ymm11, %ymm2, %ymm2
        vpxor %ymm0, %ymm3, %ymm3
        vpxor %ymm14, %ymm12, %ymm12
        vpxor %ymm6, %ymm13, %ymm13
        vpxor %ymm7, %ymm7, %ymm7
        vpxor %ymm15, %ymm15, %ymm15
        vpxor %ymm6, %ymm6, %ymm6
        vpxor %ymm5, %ymm5, %ymm5
        vpxor %ymm4, %ymm4, %ymm4
        vmovdqa %ymm7, 1024(%rsp)
        vmovdqa %ymm7, 1056(%rsp)
        vmovdqa %ymm7, 1088(%rsp)
        vmovdqa %ymm7, 1152(%rsp)
        vmovdqa %ymm7, 1216(%rsp)
        vmovdqa %ymm7, 1280(%rsp)
        vpsrlq $63, %ymm13, %ymm11
        vpaddq %ymm13, %ymm13, %ymm8
        vpaddq %ymm2, %ymm2, %ymm10
        vpaddq %ymm1, %ymm1, %ymm9
        vpaddq %ymm3, %ymm3, %ymm0
        vpor %ymm11, %ymm8, %ymm8
        vpsrlq $63, %ymm1, %ymm11
        vpor %ymm11, %ymm9, %ymm9
        vpsrlq $63, %ymm2, %ymm11
        vpxor %ymm12, %ymm9, %ymm9
        vpxor %ymm3, %ymm8, %ymm8
        vpor %ymm11, %ymm10, %ymm10
        vpsrlq $63, %ymm3, %ymm11
        vpor %ymm0, %ymm11, %ymm0
        vpsrlq $63, %ymm12, %ymm11
        vpaddq %ymm12, %ymm12, %ymm12
        vpxor %ymm13, %ymm10, %ymm10
        vpor %ymm11, %ymm12, %ymm11
        vpxor %ymm2, %ymm11, %ymm11
        vpxor %ymm1, %ymm0, %ymm0
        vpxor %ymm12, %ymm12, %ymm12
        vpxor %ymm13, %ymm13, %ymm13
Lp_kw18:
        vpxor %ymm0, %ymm12, %ymm1
        vpxor %ymm6, %ymm11, %ymm3
        movq -96(%r14), %rax
        vpxor %ymm4, %ymm10, %ymm6
        movq -88(%r14), %rbx
        vpsrlq $7, %ymm1, %ymm4
        vpsllq $57, %ymm1, %ymm1
        movq -80(%r14), %rcx
        vpxor 608(%rsp), %ymm8, %ymm2
        movq -72(%r14), %rdx
        vpor %ymm1, %ymm4, %ymm1
        vpsrlq $14, %ymm3, %ymm4
        movq -64(%r14), %rdi
        vpsllq $50, %ymm3, %ymm3
        xorq -56(%r14), %rax
        vpor %ymm4, %ymm3, %ymm3
        vpsrlq $28, %ymm2, %ymm4
        xorq -48(%r14), %rbx
        vpsllq $36, %ymm2, %ymm2
        xorq -40(%r14), %rcx
        vpor %ymm4, %ymm2, %ymm2
        xorq -32(%r14), %rdx
        vpxor 800(%rsp), %ymm9, %ymm12
        vpandn %ymm2, %ymm3, %ymm4
        xorq -24(%r14), %rdi
        vpxor %ymm1, %ymm4, %ymm4
        xorq -16(%r14), %rax
        vmovdqa %ymm4, 96(%rsp)
        vpshufb 1344(%rsp), %ymm12, %ymm4
        xorq -8(%r14), %rbx
        vpandn %ymm4, %ymm2, %ymm12
        xorq 0(%r14), %rcx
        vpxor %ymm3, %ymm12, %ymm12
        vmovdqa %ymm12, 192(%rsp)
        xorq 8(%r14), %rdx
        vpsrlq $49, %ymm6, %ymm12
        xorq 16(%r14), %rdi
        vpsllq $15, %ymm6, %ymm6
        xorq 24(%r14), %rax
        vpor %ymm6, %ymm12, %ymm6
        vpandn %ymm6, %ymm4, %ymm12
        xorq 32(%r14), %rbx
        vpxor %ymm2, %ymm12, %ymm2
        xorq 40(%r14), %rcx
        vpxor 0(%rsi), %ymm2, %ymm12
        vpandn %ymm1, %ymm6, %ymm2
        xorq 48(%r14), %rdx
        vpandn %ymm3, %ymm1, %ymm1
        xorq 56(%r14), %rdi
        vpxor %ymm4, %ymm2, %ymm2
        vpxor 896(%rsp), %ymm11, %ymm4
        xorq 64(%r14), %rax
        vpxor %ymm1, %ymm6, %ymm3
        xorq 72(%r14), %rbx
        vpxor %ymm8, %ymm14, %ymm1
        xorq 80(%r14), %rcx
        vpxor %ymm7, %ymm10, %ymm6
        vpxor 1120(%rsp), %ymm9, %ymm7
        xorq 88(%r14), %rdx
        vmovdqa %ymm3, 448(%rsp)
        xorq 96(%r14), %rdi
        vpshufb 1408(%rsp), %ymm4, %ymm3
        vpsrlq $25, %ymm1, %ymm4
        rorxq $63, %rbx, %r8
        vpsllq $39, %ymm1, %ymm1
        xorq %rdi, %r8
        vpor %ymm1, %ymm4, %ymm1
        vpsrlq $47, %ymm7, %ymm4
        rorxq $63, %rcx, %r9
        vpsllq $17, %ymm7, %ymm7
        xorq %rax, %r9
        vpor %ymm4, %ymm7, %ymm7
        vpandn %ymm7, %ymm1, %ymm4
        rorxq $63, %rdx, %r10
        vmovdqa %ymm2, 288(%rsp)
        xorq %rbx, %r10
        vpxor %ymm4, %ymm3, %ymm4
        rorxq $63, %rdi, %r11
        vmovdqa %ymm4, 32(%rsp)
        vpxor %ymm4, %ymm2, %ymm4
        xorq %rcx, %r11
        vpsrlq $31, %ymm6, %ymm2
        rorxq $63, %rax, %r12
        vpsllq $33, %ymm6, %ymm6
        vpor %ymm2, %ymm6, %ymm2
        xorq %rdx, %r12
        vpxor 704(%rsp), %ymm0, %ymm6
        movq -96(%r14), %rax
        vpandn %ymm2, %ymm7, %ymm14
        vpxor %ymm1, %ymm14, %ymm14
        xorq %r8, %rax
        vmovdqa %ymm14, 320(%rsp)
        movq -48(%r14), %rbx
        vpandn %ymm6, %ymm2, %ymm14
        xorq %r9, %rbx
        vpxor %ymm7, %ymm14, %ymm14
        vpandn %ymm3, %ymm6, %ymm7
        rorxq $20, %rbx, %rbx
        vpandn %ymm1, %ymm3, %ymm3
        movq 0(%r14), %rcx
        vmovdqa %ymm12, 0(%rsp)
        vpxor %ymm6, %ymm3, %ymm1
        xorq %r10, %rcx
        vpxor %ymm0, %ymm15, %ymm3
        rorxq $21, %rcx, %rcx
        vmovdqa %ymm1, 224(%rsp)
        vpxor %ymm1, %ymm12, %ymm6
        movq 48(%r14), %rdx
        vpxor 736(%rsp), %ymm11, %ymm1
        xorq %r11, %rdx
        vpsrlq $36, %ymm3, %ymm12
        rorxq $43, %rdx, %rdx
        vpsllq $28, %ymm3, %ymm3
        vpxor %ymm5, %ymm9, %ymm15
        movq 96(%r14), %rdi
        vpor %ymm3, %ymm12, %ymm12
        xorq %r12, %rdi
        vpsrlq $1, %ymm1, %ymm3
        vpsllq $63, %ymm1, %ymm1
        rorxq $50, %rdi, %rdi
        vpxor %ymm2, %ymm7, %ymm2
        andnq %rcx, %rbx, %rbp
        vpxor 768(%rsp), %ymm8, %ymm7
        vpxor 1152(%rsp), %ymm10, %ymm5
        xorq %rax, %rbp
        vpor %ymm1, %ymm3, %ymm3
        xorq 64(%rsi), %rbp
        vpsrlq $18, %ymm15, %ymm1
        vpsllq $46, %ymm15, %ymm15
        movq %rbp, -96(%r15)
        vpshufb 1312(%rsp), %ymm7, %ymm7
        andnq %rdx, %rcx, %r13
        vpor %ymm1, %ymm15, %ymm1
        xorq %rbx, %r13
        vpsrlq $13, %ymm5, %ymm15
        vpsllq $51, %ymm5, %ymm5
        movq %r13, -88(%r15)
        vpor %ymm5, %ymm15, %ymm5
        andnq %rdi, %rdx, %rbp
        vpandn %ymm7, %ymm3, %ymm15
        vmovdqa %ymm2, 128(%rsp)
        xorq %rcx, %rbp
        vpxor %ymm12, %ymm15, %ymm15
        movq %rbp, -80(%r15)
        vmovdqa %ymm15, 384(%rsp)
        vpxor %ymm2, %ymm15, %ymm15
        andnq %rax, %rdi, %r13
        vpandn %ymm1, %ymm7, %ymm2
        xorq %rdx, %r13
        vpxor %ymm2, %ymm3, %ymm2
        movq %r13, -72(%r15)
        vmovdqa %ymm2, 544(%rsp)
        vpxor %ymm2, %ymm6, %ymm2
        andnq %rbx, %rax, %rbp
        vpandn %ymm5, %ymm1, %ymm6
        xorq %rdi, %rbp
        vpxor %ymm7, %ymm6, %ymm6
        vpandn %ymm12, %ymm5, %ymm7
        movq %rbp, -64(%r15)
        vpxor %ymm1, %ymm7, %ymm7
        movq -72(%r14), %rax
        vpandn %ymm3, %ymm12, %ymm1
        vmovdqa %ymm14, 480(%rsp)
        xorq %r11, %rax
        vpxor %ymm1, %ymm5, %ymm12
        rorxq $36, %rax, %rax
        vpxor %ymm12, %ymm14, %ymm3
        movq -24(%r14), %rbx
        vpxor %ymm13, %ymm8, %ymm14
        vpxor 1216(%rsp), %ymm11, %ymm13
        xorq %r12, %rbx
        vpxor 640(%rsp), %ymm9, %ymm5
        rorxq $44, %rbx, %rbx
        vpsrlq $20, %ymm13, %ymm1
        vpsllq $44, %ymm13, %ymm13
        movq -16(%r14), %rcx
        vmovdqa %ymm7, 256(%rsp)
        xorq %r8, %rcx
        vpor %ymm1, %ymm13, %ymm13
        vpsrlq $10, %ymm14, %ymm1
        rorxq $61, %rcx, %rcx
        vpsllq $54, %ymm14, %ymm14
        movq 32(%r14), %rdx
        vpxor 832(%rsp), %ymm10, %ymm7
        vpor %ymm1, %ymm14, %ymm1
        xorq %r9, %rdx
        vpsrlq $27, %ymm5, %ymm14
        rorxq $19, %rdx, %rdx
        vpsllq $37, %ymm5, %ymm5
        movq 80(%r14), %rdi
        vmovdqa %ymm6, 160(%rsp)
        vpxor %ymm6, %ymm4, %ymm6
        xorq %r10, %rdi
        vpxor 1024(%rsp), %ymm0, %ymm4
        rorxq $3, %rdi, %rdi
        vpor %ymm5, %ymm14, %ymm5
        vpsrlq $22, %ymm7, %ymm14
        andnq %rcx, %rbx, %rbp
        vpsllq $42, %ymm7, %ymm7
        xorq %rax, %rbp
        vpor %ymm7, %ymm14, %ymm7
        vpsrlq $3, %ymm4, %ymm14
        movq %rbp, -56(%r15)
        vpsllq $61, %ymm4, %ymm4
        andnq %rdx, %rcx, %r13
        vpor %ymm4, %ymm14, %ymm4
        xorq %rbx, %r13
        vpandn %ymm5, %ymm1, %ymm14
        vpxor %ymm13, %ymm14, %ymm14
        movq %r13, -48(%r15)
        vmovdqa %ymm14, 352(%rsp)
        andnq %rdi, %rdx, %rbp
        vpxor %ymm3, %ymm14, %ymm3
        vpandn %ymm7, %ymm5, %ymm14
        xorq %rcx, %rbp
        vpxor %ymm1, %ymm14, %ymm14
        movq %rbp, -40(%r15)
        vpxor 672(%rsp), %ymm10, %ymm10
        vmovdqa %ymm14, 512(%rsp)
        andnq %rax, %rdi, %r13
        vpxor %ymm14, %ymm15, %ymm15
        xorq %rdx, %r13
        vpandn %ymm4, %ymm7, %ymm14
        movq %r13, -32(%r15)
        vpxor 864(%rsp), %ymm0, %ymm0
        vpxor %ymm5, %ymm14, %ymm14
        andnq %rbx, %rax, %rbp
        vpandn %ymm13, %ymm4, %ymm5
        xorq %rdi, %rbp
        vpandn %ymm1, %ymm13, %ymm13
        vpxor 192(%rsp), %ymm15, %ymm1
        movq %rbp, -24(%r15)
        vpxor 1056(%rsp), %ymm11, %ymm15
        movq -88(%r14), %rax
        vpxor 1088(%rsp), %ymm8, %ymm11
        vpsllq $34, %ymm10, %ymm8
        xorq %r9, %rax
        vpxor %ymm4, %ymm13, %ymm4
        rorxq $63, %rax, %rax
        vpxor 1280(%rsp), %ymm9, %ymm13
        movq -40(%r14), %rbx
        vpsrlq $30, %ymm10, %ymm9
        vpor %ymm9, %ymm8, %ymm10
        xorq %r10, %rbx
        vpsrlq $37, %ymm0, %ymm8
        rorxq $58, %rbx, %rbx
        vpsllq $27, %ymm0, %ymm0
        vpor %ymm0, %ymm8, %ymm9
        movq 8(%r14), %rcx
        vpsllq $11, %ymm15, %ymm8
        xorq %r11, %rcx
        vpsrlq $53, %ymm15, %ymm0
        vpor %ymm0, %ymm8, %ymm15
        rorxq $39, %rcx, %rcx
        vpsrlq $51, %ymm11, %ymm8
        movq 56(%r14), %rdx
        vpsllq $13, %ymm11, %ymm0
        vpxor %ymm7, %ymm5, %ymm5
        xorq %r12, %rdx
        vpor %ymm0, %ymm8, %ymm0
        rorxq $56, %rdx, %rdx
        vpsrlq $26, %ymm13, %ymm8
        movq 64(%r14), %rdi
        vpsllq $38, %ymm13, %ymm13
        vpxor %ymm5, %ymm6, %ymm7
        xorq %r8, %rdi
        vpor %ymm8, %ymm13, %ymm11
        rorxq $46, %rdi, %rdi
        vpandn %ymm0, %ymm15, %ymm8
        vpxor %ymm9, %ymm8, %ymm8
        andnq %rcx, %rbx, %rbp
        vpandn %ymm15, %ymm9, %ymm13
        xorq %rax, %rbp
        vmovdqa %ymm8, 576(%rsp)
        vpxor %ymm7, %ymm8, %ymm8
        movq %rbp, -16(%r15)
        vpandn %ymm11, %ymm0, %ymm7
        andnq %rdx, %rcx, %r13
        vpxor 96(%rsp), %ymm3, %ymm6
        xorq %rbx, %r13
        vpxor %ymm7, %ymm15, %ymm7
        vpandn %ymm10, %ymm11, %ymm15
        movq %r13, -8(%r15)
        vpxor %ymm0, %ymm15, %ymm15
        andnq %rdi, %rdx, %rbp
        vpxor 448(%rsp), %ymm4, %ymm3
        vpxor %ymm6, %ymm15, %ymm0
        xorq %rcx, %rbp
        vpxor %ymm2, %ymm14, %ymm2
        movq %rbp, 0(%r15)
        vpxor %ymm10, %ymm13, %ymm13
        vpandn %ymm9, %ymm10, %ymm6
        andnq %rax, %rdi, %r13
        vpaddq %ymm0, %ymm0, %ymm10
        xorq %rdx, %r13
        vpsrlq $63, %ymm0, %ymm9
        movq %r13, 8(%r15)
        vpxor 320(%rsp), %ymm3, %ymm3
        vpxor %ymm2, %ymm13, %ymm2
        andnq %rbx, %rax, %rbp
        vpxor %ymm6, %ymm11, %ymm6
        xorq %rdi, %rbp
        vpor %ymm9, %ymm10, %ymm11
        vpxor 256(%rsp), %ymm3, %ymm3
        movq %rbp, 16(%r15)
        vpaddq %ymm2, %ymm2, %ymm9
        movq -64(%r14), %rax
        vpxor %ymm8, %ymm11, %ymm10
        vpsrlq $63, %ymm2, %ymm11
        xorq %r12, %rax
        vpxor %ymm7, %ymm3, %ymm3
        rorxq $37, %rax, %rax
        vpor %ymm11, %ymm9, %ymm11
        vpsrlq $63, %ymm3, %ymm9
        movq -56(%r14), %rbx
        vpxor %ymm0, %ymm11, %ymm11
        xorq %r8, %rbx
        vpaddq %ymm3, %ymm3, %ymm0
        rorxq $28, %rbx, %rbx
        vpxor %ymm1, %ymm6, %ymm1
        vpor %ymm0, %ymm9, %ymm9
        movq -8(%r14), %rcx
        vpaddq %ymm1, %ymm1, %ymm0
        xorq %r9, %rcx
        vpxor %ymm2, %ymm9, %ymm9
        vpsrlq $63, %ymm1, %ymm2
        rorxq $54, %rcx, %rcx
        vpor %ymm0, %ymm2, %ymm0
        movq 40(%r14), %rdx
        vpsrlq $63, %ymm8, %ymm2
        vpxor %ymm0, %ymm3, %ymm0
        xorq %r10, %rdx
        vpaddq %ymm8, %ymm8, %ymm3
        rorxq $49, %rdx, %rdx
        vpor %ymm2, %ymm3, %ymm2
        movq 88(%r14), %rdi
        vpxor %ymm1, %ymm2, %ymm8
        vpxor %ymm0, %ymm12, %ymm3
        xorq %r11, %rdi
        vpxor %ymm6, %ymm11, %ymm6
        rorxq $8, %rdi, %rdi
        vpsrlq $63, %ymm3, %ymm12
        vpaddq %ymm3, %ymm3, %ymm3
        andnq %rcx, %rbx, %rbp
        vpxor %ymm4, %ymm10, %ymm2
        xorq %rax, %rbp
        vpxor 0(%rsp), %ymm8, %ymm4
        vpor %ymm3, %ymm12, %ymm3
        movq %rbp, 24(%r15)
        vpsrlq $6, %ymm6, %ymm12
        andnq %rdx, %rcx, %r13
        vpsllq $58, %ymm6, %ymm6
        xorq %rbx, %r13
        vpor %ymm6, %ymm12, %ymm6
        vpsrlq $20, %ymm4, %ymm12
        movq %r13, 32(%r15)
        vpsllq $44, %ymm4, %ymm4
        andnq %rdi, %rdx, %rbp
        vpor %ymm4, %ymm12, %ymm12
        vpxor 32(%rsp), %ymm9, %ymm1
        xorq %rcx, %rbp
        vpandn %ymm12, %ymm6, %ymm4
        movq %rbp, 40(%r15)
        vpxor %ymm3, %ymm4, %ymm4
        vmovdqa %ymm4, 704(%rsp)
        andnq %rax, %rdi, %r13
        vpshufb 1376(%rsp), %ymm1, %ymm4
        xorq %rdx, %r13
        vpandn %ymm4, %ymm12, %ymm1
        vpxor %ymm1, %ymm6, %ymm1
        movq %r13, 48(%r15)
        vpandn %ymm6, %ymm3, %ymm6
        andnq %rbx, %rax, %rbp
        vmovdqa %ymm1, 736(%rsp)
        xorq %rdi, %rbp
        vpsrlq $41, %ymm2, %ymm1
        vpsllq $23, %ymm2, %ymm2
        movq %rbp, 56(%r15)
        vpor %ymm1, %ymm2, %ymm1
        movq -80(%r14), %rax
        vpandn %ymm1, %ymm4, %ymm2
        vpxor %ymm1, %ymm6, %ymm6
        xorq %r10, %rax
        vpxor %ymm2, %ymm12, %ymm12
        rorxq $2, %rax, %rax
        vpandn %ymm3, %ymm1, %ymm2
        vmovdqa %ymm6, 672(%rsp)
        movq -32(%r14), %rbx
        vpxor %ymm8, %ymm14, %ymm6
        xorq %r11, %rbx
        vpxor 160(%rsp), %ymm9, %ymm1
        rorxq $9, %rbx, %rbx
        vpxor %ymm4, %ymm2, %ymm2
        vpsrlq $17, %ymm6, %ymm4
        movq 16(%r14), %rcx
        vpsllq $47, %ymm6, %ymm6
        xorq %r12, %rcx
        vpor %ymm4, %ymm6, %ymm6
        vpsrlq $39, %ymm1, %ymm4
        rorxq $25, %rcx, %rcx
        vpsllq $25, %ymm1, %ymm1
        movq 24(%r14), %rdx
        vpxor %ymm7, %ymm10, %ymm3
        vpor %ymm1, %ymm4, %ymm4
        xorq %r8, %rdx
        vpxor 128(%rsp), %ymm11, %ymm7
        rorxq $23, %rdx, %rdx
        vpandn %ymm4, %ymm6, %ymm1
        movq 72(%r14), %rdi
        vmovdqa %ymm2, 640(%rsp)
        vpxor %ymm1, %ymm7, %ymm1
        xorq %r9, %rdi
        vmovdqa %ymm1, 800(%rsp)
        rorxq $62, %rdi, %rdi
        vpxor %ymm1, %ymm2, %ymm2
        vpsrlq $23, %ymm3, %ymm1
        andnq %rcx, %rbx, %rbp
        vpsllq $41, %ymm3, %ymm3
        xorq %rax, %rbp
        vpxor 96(%rsp), %ymm0, %ymm14
        vpor %ymm1, %ymm3, %ymm1
        movq %rbp, 64(%r15)
        vpandn %ymm1, %ymm4, %ymm3
        andnq %rdx, %rcx, %r13
        vpshufb 1312(%rsp), %ymm14, %ymm14
        xorq %rbx, %r13
        vpxor %ymm6, %ymm3, %ymm3
        vpandn %ymm6, %ymm7, %ymm6
        movq %r13, 72(%r15)
        vpxor 32(%rsi), %ymm12, %ymm12
        andnq %rdi, %rdx, %rbp
        vmovdqa %ymm3, 832(%rsp)
        vpandn %ymm14, %ymm1, %ymm3
        xorq %rcx, %rbp
        vpxor %ymm6, %ymm14, %ymm6
        movq %rbp, 80(%r15)
        vpxor %ymm4, %ymm3, %ymm4
        vpandn %ymm7, %ymm14, %ymm3
        andnq %rax, %rdi, %r13
        vmovdqa %ymm6, 768(%rsp)
        xorq %rdx, %r13
        vpxor %ymm6, %ymm12, %ymm7
        vpxor %ymm0, %ymm15, %ymm6
        movq %r13, 88(%r15)
        vpxor 192(%rsp), %ymm11, %ymm15
        andnq %rbx, %rax, %rbp
        vpxor %ymm5, %ymm9, %ymm14
        xorq %rdi, %rbp
        vpsrlq $28, %ymm6, %ymm5
        vpsllq $36, %ymm6, %ymm6
        movq %rbp, 96(%r15)
        vpxor %ymm1, %ymm3, %ymm3
        movq -96(%r15), %rax
        vpxor 224(%rsp), %ymm8, %ymm1
        vpor %ymm5, %ymm6, %ymm6
        movq -88(%r15), %rbx
        vpsrlq $57, %ymm15, %ymm5
        movq -80(%r15), %rcx
        vpsllq $7, %ymm15, %ymm15
        vmovdqa %ymm12, 608(%rsp)
        movq -72(%r15), %rdx
        vpxor 256(%rsp), %ymm10, %ymm12
        movq -64(%r15), %rdi
        vpor %ymm5, %ymm15, %ymm15
        xorq -56(%r15), %rax
        vpshufb 1344(%rsp), %ymm1, %ymm5
        vpsrlq $10, %ymm14, %ymm1
        xorq -48(%r15), %rbx
        vpsllq $54, %ymm14, %ymm14
        xorq -40(%r15), %rcx
        vpor %ymm1, %ymm14, %ymm1
        vpsrlq $5, %ymm12, %ymm14
        xorq -32(%r15), %rdx
        vpsllq $59, %ymm12, %ymm12
        xorq -24(%r15), %rdi
        vpor %ymm12, %ymm14, %ymm12
        vpandn %ymm5, %ymm15, %ymm14
        xorq -16(%r15), %rax
        vmovdqa %ymm3, 896(%rsp)
        xorq -8(%r15), %rbx
        vpxor %ymm6, %ymm14, %ymm14
        xorq 0(%r15), %rcx
        vmovdqa %ymm14, 1216(%rsp)
        vpxor %ymm3, %ymm14, %ymm14
        xorq 8(%r15), %rdx
        vpandn %ymm1, %ymm5, %ymm3
        xorq 16(%r15), %rdi
        vpxor %ymm3, %ymm15, %ymm3
        vpxor %ymm3, %ymm7, %ymm7
        xorq 24(%r15), %rax
        vmovdqa %ymm3, 1088(%rsp)
        xorq 32(%r15), %rbx
        vpandn %ymm12, %ymm1, %ymm3
        vpxor %ymm5, %ymm3, %ymm5
        xorq 40(%r15), %rcx
        vpandn %ymm6, %ymm12, %ymm3
        xorq 48(%r15), %rdx
        vpxor %ymm1, %ymm3, %ymm1
        vmovdqa %ymm1, 1152(%rsp)
        xorq 56(%r15), %rdi
        vpandn %ymm15, %ymm6, %ymm1
        xorq 64(%r15), %rax
        vpxor 384(%rsp), %ymm11, %ymm6
        xorq 72(%r15), %rbx
        vpxor %ymm1, %ymm12, %ymm12
        vpxor %ymm13, %ymm8, %ymm1
        xorq 80(%r15), %rcx
        vpsrlq $12, %ymm6, %ymm13
        xorq 88(%r15), %rdx
        vpsllq $52, %ymm6, %ymm6
        vpxor 288(%rsp), %ymm9, %ymm15
        xorq 96(%r15), %rdi
        vpor %ymm6, %ymm13, %ymm13
        rorxq $63, %rbx, %r8
        vpsrlq $2, %ymm1, %ymm6
        vpsllq $62, %ymm1, %ymm1
        xorq %rdi, %r8
        vpxor %ymm5, %ymm2, %ymm2
        rorxq $63, %rcx, %r9
        vmovdqa %ymm5, 1120(%rsp)
        xorq %rax, %r9
        vpxor 320(%rsp), %ymm10, %ymm5
        vpor %ymm1, %ymm6, %ymm6
        rorxq $63, %rdx, %r10
        vpsrlq $19, %ymm15, %ymm1
        xorq %rbx, %r10
        vpsllq $45, %ymm15, %ymm15
        vmovdqa %ymm4, 864(%rsp)
        rorxq $63, %rdi, %r11
        vpxor %ymm4, %ymm12, %ymm3
        xorq %rcx, %r11
        vpxor 352(%rsp), %ymm0, %ymm4
        vpor %ymm1, %ymm15, %ymm1
        rorxq $63, %rax, %r12
        vpsrlq $14, %ymm5, %ymm15
        xorq %rdx, %r12
        vpsllq $50, %ymm5, %ymm5
        movq -96(%r15), %rax
        vpor %ymm5, %ymm15, %ymm5
        vpsrlq $59, %ymm4, %ymm15
        xorq %r8, %rax
        vpsllq $5, %ymm4, %ymm4
        movq -48(%r15), %rbx
        vpor %ymm4, %ymm15, %ymm4
        vpandn %ymm1, %ymm6, %ymm15
        xorq %r9, %rbx
        vpxor %ymm13, %ymm15, %ymm15
        rorxq $20, %rbx, %rbx
        vmovdqa %ymm15, 1024(%rsp)
        vpxor %ymm3, %ymm15, %ymm15
        movq 0(%r15), %rcx
        vpandn %ymm5, %ymm1, %ymm3
        xorq %r10, %rcx
        vpxor %ymm6, %ymm3, %ymm3
        vmovdqa %ymm3, 1056(%rsp)
        rorxq $21, %rcx, %rcx
        vpxor %ymm3, %ymm14, %ymm3
        movq 48(%r15), %rdx
        vpandn %ymm4, %ymm5, %ymm14
        xorq %r11, %rdx
        vpxor %ymm1, %ymm14, %ymm14
        vpandn %ymm13, %ymm4, %ymm1
        rorxq $43, %rdx, %rdx
        vpxor %ymm1, %ymm5, %ymm5
        movq 96(%r15), %rdi
        vpxor %ymm5, %ymm2, %ymm1
        vpandn %ymm6, %ymm13, %ymm2
        xorq %r12, %rdi
        vpxor 448(%rsp), %ymm10, %ymm10
        rorxq $50, %rdi, %rdi
        vpxor %ymm4, %ymm2, %ymm4
        vpxor 480(%rsp), %ymm0, %ymm0
        andnq %rcx, %rbx, %rbp
        vpxor 672(%rsp), %ymm4, %ymm13
        xorq %rax, %rbp
        vpxor 704(%rsp), %ymm15, %ymm2
        xorq 64(%rsi), %rbp
        vpxor 832(%rsp), %ymm13, %ymm15
        vpxor 512(%rsp), %ymm11, %ymm13
        movq %rbp, -96(%r14)
        vpsrlq $22, %ymm10, %ymm11
        andnq %rdx, %rcx, %r13
        vpsllq $42, %ymm10, %ymm10
        vpxor 576(%rsp), %ymm9, %ymm9
        xorq %rbx, %r13
        vpxor 544(%rsp), %ymm8, %ymm6
        movq %r13, -88(%r14)
        vpsllq $35, %ymm0, %ymm8
        vpor %ymm11, %ymm10, %ymm11
        andnq %rdi, %rdx, %rbp
        vpsrlq $29, %ymm0, %ymm10
        xorq %rcx, %rbp
        vpsrlq $45, %ymm13, %ymm0
        movq %rbp, -80(%r14)
        vpsllq $19, %ymm13, %ymm13
        vpor %ymm10, %ymm8, %ymm8
        andnq %rax, %rdi, %r13
        vpsrlq $43, %ymm6, %ymm10
        xorq %rdx, %r13
        vpsllq $21, %ymm6, %ymm6
        vpor %ymm0, %ymm13, %ymm0
        movq %r13, -72(%r14)
        vpsrlq $18, %ymm9, %ymm13
        andnq %rbx, %rax, %rbp
        vpsllq $46, %ymm9, %ymm9
        vpor %ymm6, %ymm10, %ymm6
        xorq %rdi, %rbp
        vpor %ymm13, %ymm9, %ymm10
        movq %rbp, -64(%r14)
        vpandn %ymm0, %ymm8, %ymm13
        movq -72(%r15), %rax
        vpxor %ymm7, %ymm14, %ymm7
        vpxor %ymm11, %ymm13, %ymm13
        xorq %r11, %rax
        vpxor %ymm7, %ymm13, %ymm9
        rorxq $36, %rax, %rax
        vpandn %ymm6, %ymm0, %ymm7
        vpxor %ymm7, %ymm8, %ymm7
        movq -24(%r15), %rbx
        vpxor 1152(%rsp), %ymm15, %ymm15
        xorq %r12, %rbx
        vpxor %ymm1, %ymm7, %ymm1
        vmovdqa %ymm7, 1280(%rsp)
        rorxq $44, %rbx, %rbx
        vpandn %ymm10, %ymm6, %ymm7
        movq -16(%r15), %rcx
        vpxor %ymm0, %ymm7, %ymm7
        vpxor %ymm7, %ymm15, %ymm0
        xorq %r8, %rcx
        vpandn %ymm11, %ymm10, %ymm15
        rorxq $61, %rcx, %rcx
        vpandn %ymm8, %ymm11, %ymm11
        movq 32(%r15), %rdx
        vpxor %ymm6, %ymm15, %ymm15
        vpxor 736(%rsp), %ymm3, %ymm3
        xorq %r9, %rdx
        vpxor %ymm10, %ymm11, %ymm6
        rorxq $19, %rdx, %rdx
        vpxor %ymm2, %ymm15, %ymm2
        vpxor %ymm6, %ymm3, %ymm8
        movq 80(%r15), %rdi
        vpaddq %ymm2, %ymm2, %ymm10
        xorq %r10, %rdi
        vpsrlq $63, %ymm2, %ymm3
        vpsrlq $63, %ymm9, %ymm11
        rorxq $3, %rdi, %rdi
        vpor %ymm3, %ymm10, %ymm3
        andnq %rcx, %rbx, %rbp
        vpxor %ymm1, %ymm3, %ymm10
        xorq %rax, %rbp
        vpaddq %ymm9, %ymm9, %ymm3
        vpor %ymm3, %ymm11, %ymm3
        movq %rbp, -56(%r14)
        vpxor %ymm2, %ymm3, %ymm11
        andnq %rdx, %rcx, %r13
        vpsrlq $63, %ymm0, %ymm3
        vpaddq %ymm0, %ymm0, %ymm2
        xorq %rbx, %r13
        vpor %ymm3, %ymm2, %ymm3
        movq %r13, -48(%r14)
        vpsrlq $63, %ymm8, %ymm2
        vpxor %ymm3, %ymm9, %ymm9
        andnq %rdi, %rdx, %rbp
        vpaddq %ymm8, %ymm8, %ymm3
        xorq %rcx, %rbp
        vpor %ymm2, %ymm3, %ymm2
        movq %rbp, -40(%r14)
        vpxor %ymm0, %ymm2, %ymm0
        vpsrlq $63, %ymm1, %ymm2
        andnq %rax, %rdi, %r13
        vpaddq %ymm1, %ymm1, %ymm1
        xorq %rdx, %r13
        vpor %ymm1, %ymm2, %ymm1
        vpxor %ymm1, %ymm8, %ymm8
        movq %r13, -32(%r14)
        vpxor %ymm0, %ymm12, %ymm1
        andnq %rbx, %rax, %rbp
        vpxor %ymm6, %ymm11, %ymm3
        vpxor %ymm4, %ymm10, %ymm6
        xorq %rdi, %rbp
        vpsrlq $7, %ymm1, %ymm4
        movq %rbp, -24(%r14)
        vpsllq $57, %ymm1, %ymm1
        vpxor 608(%rsp), %ymm8, %ymm2
        movq -88(%r15), %rax
        vpor %ymm1, %ymm4, %ymm1
        xorq %r9, %rax
        vpsrlq $14, %ymm3, %ymm4
        rorxq $63, %rax, %rax
        vpsllq $50, %ymm3, %ymm3
        vpor %ymm4, %ymm3, %ymm3
        movq -40(%r15), %rbx
        vpsrlq $28, %ymm2, %ymm4
        xorq %r10, %rbx
        vpsllq $36, %ymm2, %ymm2
        vpor %ymm4, %ymm2, %ymm2
        rorxq $58, %rbx, %rbx
        vpxor 800(%rsp), %ymm9, %ymm12
        movq 8(%r15), %rcx
        vpandn %ymm2, %ymm3, %ymm4
        vpxor %ymm1, %ymm4, %ymm4
        xorq %r11, %rcx
        vmovdqa %ymm4, 96(%rsp)
        rorxq $39, %rcx, %rcx
        vpshufb 1344(%rsp), %ymm12, %ymm4
        movq 56(%r15), %rdx
        vpandn %ymm4, %ymm2, %ymm12
        vpxor %ymm3, %ymm12, %ymm12
        xorq %r12, %rdx
        vmovdqa %ymm12, 192(%rsp)
        rorxq $56, %rdx, %rdx
        vpsrlq $49, %ymm6, %ymm12
        vpsllq $15, %ymm6, %ymm6
        movq 64(%r15), %rdi
        vpor %ymm6, %ymm12, %ymm6
        xorq %r8, %rdi
        vpandn %ymm6, %ymm4, %ymm12
        vpxor %ymm2, %ymm12, %ymm2
        rorxq $46, %rdi, %rdi
        vpxor 96(%rsi), %ymm2, %ymm12
        andnq %rcx, %rbx, %rbp
        vpandn %ymm1, %ymm6, %ymm2
        xorq %rax, %rbp
        vpandn %ymm3, %ymm1, %ymm1
        vpxor %ymm4, %ymm2, %ymm2
        movq %rbp, -16(%r14)
        vpxor 896(%rsp), %ymm11, %ymm4
        andnq %rdx, %rcx, %r13
        vpxor %ymm1, %ymm6, %ymm3
        vpxor %ymm8, %ymm14, %ymm1
        xorq %rbx, %r13
        vpxor %ymm7, %ymm10, %ymm6
        movq %r13, -8(%r14)
        vpxor 1120(%rsp), %ymm9, %ymm7
        vmovdqa %ymm3, 448(%rsp)
        andnq %rdi, %rdx, %rbp
        vpshufb 1408(%rsp), %ymm4, %ymm3
        xorq %rcx, %rbp
        vpsrlq $25, %ymm1, %ymm4
        vpsllq $39, %ymm1, %ymm1
        movq %rbp, 0(%r14)
        vpor %ymm1, %ymm4, %ymm1
        andnq %rax, %rdi, %r13
        vpsrlq $47, %ymm7, %ymm4
        xorq %rdx, %r13
        vpsllq $17, %ymm7, %ymm7
        vpor %ymm4, %ymm7, %ymm7
        movq %r13, 8(%r14)
        vpandn %ymm7, %ymm1, %ymm4
        andnq %rbx, %rax, %rbp
        vmovdqa %ymm2, 288(%rsp)
        vpxor %ymm4, %ymm3, %ymm4
        xorq %rdi, %rbp
        vmovdqa %ymm4, 32(%rsp)
        movq %rbp, 16(%r14)
        vpxor %ymm4, %ymm2, %ymm4
        vpsrlq $31, %ymm6, %ymm2
        movq -64(%r15), %rax
        vpsllq $33, %ymm6, %ymm6
        xorq %r12, %rax
        vpor %ymm2, %ymm6, %ymm2
        rorxq $37, %rax, %rax
        vpxor 704(%rsp), %ymm0, %ymm6
        vpandn %ymm2, %ymm7, %ymm14
        movq -56(%r15), %rbx
        vpxor %ymm1, %ymm14, %ymm14
        xorq %r8, %rbx
        vmovdqa %ymm14, 320(%rsp)
        vpandn %ymm6, %ymm2, %ymm14
        rorxq $28, %rbx, %rbx
        vpxor %ymm7, %ymm14, %ymm14
        movq -8(%r15), %rcx
        vpandn %ymm3, %ymm6, %ymm7
        vpandn %ymm1, %ymm3, %ymm3
        xorq %r9, %rcx
        vmovdqa %ymm12, 0(%rsp)
        rorxq $54, %rcx, %rcx
        vpxor %ymm6, %ymm3, %ymm1
        movq 40(%r15), %rdx
        vpxor %ymm0, %ymm15, %ymm3
        vmovdqa %ymm1, 224(%rsp)
        xorq %r10, %rdx
        vpxor %ymm1, %ymm12, %ymm6
        rorxq $49, %rdx, %rdx
        vpxor 736(%rsp), %ymm11, %ymm1
        vpsrlq $36, %ymm3, %ymm12
        movq 88(%r15), %rdi
        vpsllq $28, %ymm3, %ymm3
        xorq %r11, %rdi
        vpxor %ymm5, %ymm9, %ymm15
        vpor %ymm3, %ymm12, %ymm12
        rorxq $8, %rdi, %rdi
        vpsrlq $1, %ymm1, %ymm3
        andnq %rcx, %rbx, %rbp
        vpsllq $63, %ymm1, %ymm1
        xorq %rax, %rbp
        vpxor %ymm2, %ymm7, %ymm2
        vpxor 768(%rsp), %ymm8, %ymm7
        movq %rbp, 24(%r14)
        vpxor 1152(%rsp), %ymm10, %ymm5
        andnq %rdx, %rcx, %r13
        vpor %ymm1, %ymm3, %ymm3
        vpsrlq $18, %ymm15, %ymm1
        xorq %rbx, %r13
        vpsllq $46, %ymm15, %ymm15
        movq %r13, 32(%r14)
        vpshufb 1312(%rsp), %ymm7, %ymm7
        vpor %ymm1, %ymm15, %ymm1
        andnq %rdi, %rdx, %rbp
        vpsrlq $13, %ymm5, %ymm15
        xorq %rcx, %rbp
        vpsllq $51, %ymm5, %ymm5
        vpor %ymm5, %ymm15, %ymm5
        movq %rbp, 40(%r14)
        vpandn %ymm7, %ymm3, %ymm15
        andnq %rax, %rdi, %r13
        vmovdqa %ymm2, 128(%rsp)
        xorq %rdx, %r13
        vpxor %ymm12, %ymm15, %ymm15
        vmovdqa %ymm15, 384(%rsp)
        movq %r13, 48(%r14)
        vpxor %ymm2, %ymm15, %ymm15
        andnq %rbx, %rax, %rbp
        vpandn %ymm1, %ymm7, %ymm2
        vpxor %ymm2, %ymm3, %ymm2
        xorq %rdi, %rbp
        vmovdqa %ymm2, 544(%rsp)
        movq %rbp, 56(%r14)
        vpxor %ymm2, %ymm6, %ymm2
        vpandn %ymm5, %ymm1, %ymm6
        movq -80(%r15), %rax
        vpxor %ymm7, %ymm6, %ymm6
        xorq %r10, %rax
        vpandn %ymm12, %ymm5, %ymm7
        rorxq $2, %rax, %rax
        vpxor %ymm1, %ymm7, %ymm7
        vpandn %ymm3, %ymm12, %ymm1
        movq -32(%r15), %rbx
        vmovdqa %ymm14, 480(%rsp)
        xorq %r11, %rbx
        vpxor %ymm1, %ymm5, %ymm12
        vpxor %ymm12, %ymm14, %ymm3
        rorxq $9, %rbx, %rbx
        vpxor %ymm13, %ymm8, %ymm14
        movq 16(%r15), %rcx
        vpxor 1216(%rsp), %ymm11, %ymm13
        vpxor 640(%rsp), %ymm9, %ymm5
        xorq %r12, %rcx
        vpsrlq $20, %ymm13, %ymm1
        rorxq $25, %rcx, %rcx
        vpsllq $44, %ymm13, %ymm13
        movq 24(%r15), %rdx
        vmovdqa %ymm7, 256(%rsp)
        vpor %ymm1, %ymm13, %ymm13
        xorq %r8, %rdx
        vpsrlq $10, %ymm14, %ymm1
        rorxq $23, %rdx, %rdx
        vpsllq $54, %ymm14, %ymm14
        vpxor 832(%rsp), %ymm10, %ymm7
        movq 72(%r15), %rdi
        vpor %ymm1, %ymm14, %ymm1
        xorq %r9, %rdi
        vpsrlq $27, %ymm5, %ymm14
        vpsllq $37, %ymm5, %ymm5
        rorxq $62, %rdi, %rdi
        vmovdqa %ymm6, 160(%rsp)
        andnq %rcx, %rbx, %rbp
        vpxor %ymm6, %ymm4, %ymm6
        vpxor 1024(%rsp), %ymm0, %ymm4
        xorq %rax, %rbp
        vpor %ymm5, %ymm14, %ymm5
        movq %rbp, 64(%r14)
        vpsrlq $22, %ymm7, %ymm14
        andnq %rdx, %rcx, %r13
        vpsllq $42, %ymm7, %ymm7
        vpor %ymm7, %ymm14, %ymm7
        xorq %rbx, %r13
        vpsrlq $3, %ymm4, %ymm14
        movq %r13, 72(%r14)
        vpsllq $61, %ymm4, %ymm4
        vpor %ymm4, %ymm14, %ymm4
        andnq %rdi, %rdx, %rbp
        vpandn %ymm5, %ymm1, %ymm14
        xorq %rcx, %rbp
        vpxor %ymm13, %ymm14, %ymm14
        vmovdqa %ymm14, 352(%rsp)
        movq %rbp, 80(%r14)
        vpxor %ymm3, %ymm14, %ymm3
        andnq %rax, %rdi, %r13
        vpandn %ymm7, %ymm5, %ymm14
        xorq %rdx, %r13
        vpxor %ymm1, %ymm14, %ymm14
        vpxor 672(%rsp), %ymm10, %ymm10
        movq %r13, 88(%r14)
        vmovdqa %ymm14, 512(%rsp)
        andnq %rbx, %rax, %rbp
        vpxor %ymm14, %ymm15, %ymm15
        vpandn %ymm4, %ymm7, %ymm14
        xorq %rdi, %rbp
        vpxor 864(%rsp), %ymm0, %ymm0
        movq %rbp, 96(%r14)
        vpxor %ymm5, %ymm14, %ymm14
        vpandn %ymm13, %ymm4, %ymm5
        movq -96(%r14), %rax
        vpandn %ymm1, %ymm13, %ymm13
        movq -88(%r14), %rbx
        vpxor 192(%rsp), %ymm15, %ymm1
        movq -80(%r14), %rcx
        vpxor 1056(%rsp), %ymm11, %ymm15
        vpxor 1088(%rsp), %ymm8, %ymm11
        movq -72(%r14), %rdx
        vpsllq $34, %ymm10, %ymm8
        movq -64(%r14), %rdi
        vpxor %ymm4, %ymm13, %ymm4
        vpxor 1280(%rsp), %ymm9, %ymm13
        xorq -56(%r14), %rax
        vpsrlq $30, %ymm10, %ymm9
        xorq -48(%r14), %rbx
        vpor %ymm9, %ymm8, %ymm10
        vpsrlq $37, %ymm0, %ymm8
        xorq -40(%r14), %rcx
        vpsllq $27, %ymm0, %ymm0
        xorq -32(%r14), %rdx
        vpor %ymm0, %ymm8, %ymm9
        vpsllq $11, %ymm15, %ymm8
        xorq -24(%r14), %rdi
        vpsrlq $53, %ymm15, %ymm0
        xorq -16(%r14), %rax
        vpor %ymm0, %ymm8, %ymm15
        xorq -8(%r14), %rbx
        vpsrlq $51, %ymm11, %ymm8
        vpsllq $13, %ymm11, %ymm0
        xorq 0(%r14), %rcx
        vpxor %ymm7, %ymm5, %ymm5
        xorq 8(%r14), %rdx
        vpor %ymm0, %ymm8, %ymm0
        vpsrlq $26, %ymm13, %ymm8
        xorq 16(%r14), %rdi
        vpsllq $38, %ymm13, %ymm13
        xorq 24(%r14), %rax
        vpxor %ymm5, %ymm6, %ymm7
        vpor %ymm8, %ymm13, %ymm11
        xorq 32(%r14), %rbx
        vpandn %ymm0, %ymm15, %ymm8
        xorq 40(%r14), %rcx
        vpxor %ymm9, %ymm8, %ymm8
        xorq 48(%r14), %rdx
        vpandn %ymm15, %ymm9, %ymm13
        vmovdqa %ymm8, 576(%rsp)
        xorq 56(%r14), %rdi
        vpxor %ymm7, %ymm8, %ymm8
        xorq 64(%r14), %rax
        vpandn %ymm11, %ymm0, %ymm7
        vpxor 96(%rsp), %ymm3, %ymm6
        xorq 72(%r14), %rbx
        vpxor %ymm7, %ymm15, %ymm7
        xorq 80(%r14), %rcx
        vpandn %ymm10, %ymm11, %ymm15
        vpxor %ymm0, %ymm15, %ymm15
        xorq 88(%r14), %rdx
        vpxor 448(%rsp), %ymm4, %ymm3
        xorq 96(%r14), %rdi
        vpxor %ymm6, %ymm15, %ymm0
        rorxq $63, %rbx, %r8
        vpxor %ymm2, %ymm14, %ymm2
        vpxor %ymm10, %ymm13, %ymm13
        xorq %rdi, %r8
        vpandn %ymm9, %ymm10, %ymm6
        rorxq $63, %rcx, %r9
        vpaddq %ymm0, %ymm0, %ymm10
        vpsrlq $63, %ymm0, %ymm9
        xorq %rax, %r9
        vpxor 320(%rsp), %ymm3, %ymm3
        rorxq $63, %rdx, %r10
        vpxor %ymm2, %ymm13, %ymm2
        vpxor %ymm6, %ymm11, %ymm6
        xorq %rbx, %r10
        vpor %ymm9, %ymm10, %ymm11
        rorxq $63, %rdi, %r11
        vpxor 256(%rsp), %ymm3, %ymm3
        xorq %rcx, %r11
        vpaddq %ymm2, %ymm2, %ymm9
        vpxor %ymm8, %ymm11, %ymm10
        rorxq $63, %rax, %r12
        vpsrlq $63, %ymm2, %ymm11
        xorq %rdx, %r12
        vpxor %ymm7, %ymm3, %ymm3
        vpor %ymm11, %ymm9, %ymm11
        movq -96(%r14), %rax
        vpsrlq $63, %ymm3, %ymm9
        xorq %r8, %rax
        vpxor %ymm0, %ymm11, %ymm11
        vpaddq %ymm3, %ymm3, %ymm0
        movq -48(%r14), %rbx
        vpxor %ymm1, %ymm6, %ymm1
        xorq %r9, %rbx
        vpor %ymm0, %ymm9, %ymm9
        vpaddq %ymm1, %ymm1, %ymm0
        rorxq $20, %rbx, %rbx
        vpxor %ymm2, %ymm9, %ymm9
        movq 0(%r14), %rcx
        vpsrlq $63, %ymm1, %ymm2
        xorq %r10, %rcx
        vpor %ymm0, %ymm2, %ymm0
        vpsrlq $63, %ymm8, %ymm2
        rorxq $21, %rcx, %rcx
        vpxor %ymm0, %ymm3, %ymm0
        movq 48(%r14), %rdx
        vpaddq %ymm8, %ymm8, %ymm3
        vpor %ymm2, %ymm3, %ymm2
        xorq %r11, %rdx
        vpxor %ymm1, %ymm2, %ymm8
        rorxq $43, %rdx, %rdx
        vpxor %ymm0, %ymm12, %ymm3
        vpxor %ymm6, %ymm11, %ymm6
        movq 96(%r14), %rdi
        vpsrlq $63, %ymm3, %ymm12
        xorq %r12, %rdi
        vpaddq %ymm3, %ymm3, %ymm3
        rorxq $50, %rdi, %rdi
        vpxor %ymm4, %ymm10, %ymm2
        vpxor 0(%rsp), %ymm8, %ymm4
        andnq %rcx, %rbx, %rbp
        vpor %ymm3, %ymm12, %ymm3
        xorq %rax, %rbp
        vpsrlq $6, %ymm6, %ymm12
        vpsllq $58, %ymm6, %ymm6
        xorq 160(%rsi), %rbp
        vpor %ymm6, %ymm12, %ymm6
        movq %rbp, -96(%r15)
        vpsrlq $20, %ymm4, %ymm12
        vpsllq $44, %ymm4, %ymm4
        andnq %rdx, %rcx, %r13
        vpor %ymm4, %ymm12, %ymm12
        xorq %rbx, %r13
        vpxor 32(%rsp), %ymm9, %ymm1
        movq %r13, -88(%r15)
        vpandn %ymm12, %ymm6, %ymm4
        vpxor %ymm3, %ymm4, %ymm4
        andnq %rdi, %rdx, %rbp
        vmovdqa %ymm4, 704(%rsp)
        xorq %rcx, %rbp
        vpshufb 1376(%rsp), %ymm1, %ymm4
        vpandn %ymm4, %ymm12, %ymm1
        movq %rbp, -80(%r15)
        vpxor %ymm1, %ymm6, %ymm1
        andnq %rax, %rdi, %r13
        vpandn %ymm6, %ymm3, %ymm6
        vmovdqa %ymm1, 736(%rsp)
        xorq %rdx, %r13
        vpsrlq $41, %ymm2, %ymm1
        movq %r13, -72(%r15)
        vpsllq $23, %ymm2, %ymm2
        vpor %ymm1, %ymm2, %ymm1
        andnq %rbx, %rax, %rbp
        vpandn %ymm1, %ymm4, %ymm2
        xorq %rdi, %rbp
        vpxor %ymm1, %ymm6, %ymm6
        movq %rbp, -64(%r15)
        vpxor %ymm2, %ymm12, %ymm12
        vpandn %ymm3, %ymm1, %ymm2
        movq -72(%r14), %rax
        vmovdqa %ymm6, 672(%rsp)
        xorq %r11, %rax
        vpxor %ymm8, %ymm14, %ymm6
        vpxor 160(%rsp), %ymm9, %ymm1
        rorxq $36, %rax, %rax
        vpxor %ymm4, %ymm2, %ymm2
        movq -24(%r14), %rbx
        vpsrlq $17, %ymm6, %ymm4
        vpsllq $47, %ymm6, %ymm6
        xorq %r12, %rbx
        vpor %ymm4, %ymm6, %ymm6
        rorxq $44, %rbx, %rbx
        vpsrlq $39, %ymm1, %ymm4
        movq -16(%r14), %rcx
        vpsllq $25, %ymm1, %ymm1
        vpxor %ymm7, %ymm10, %ymm3
        xorq %r8, %rcx
        vpor %ymm1, %ymm4, %ymm4
        rorxq $61, %rcx, %rcx
        vpxor 128(%rsp), %ymm11, %ymm7
        vpandn %ymm4, %ymm6, %ymm1
        movq 32(%r14), %rdx
        vmovdqa %ymm2, 640(%rsp)
        xorq %r9, %rdx
        vpxor %ymm1, %ymm7, %ymm1
        vmovdqa %ymm1, 800(%rsp)
        rorxq $19, %rdx, %rdx
        vpxor %ymm1, %ymm2, %ymm2
        movq 80(%r14), %rdi
        vpsrlq $23, %ymm3, %ymm1
        xorq %r10, %rdi
        vpsllq $41, %ymm3, %ymm3
        vpxor 96(%rsp), %ymm0, %ymm14
        rorxq $3, %rdi, %rdi
        vpor %ymm1, %ymm3, %ymm1
        andnq %rcx, %rbx, %rbp
        vpandn %ymm1, %ymm4, %ymm3
        vpshufb 1312(%rsp), %ymm14, %ymm14
        xorq %rax, %rbp
        vpxor %ymm6, %ymm3, %ymm3
        movq %rbp, -56(%r15)
        vpandn %ymm6, %ymm7, %ymm6
        vpxor 128(%rsi), %ymm12, %ymm12
        andnq %rdx, %rcx, %r13
        vmovdqa %ymm3, 832(%rsp)
        xorq %rbx, %r13
        vpandn %ymm14, %ymm1, %ymm3
        vpxor %ymm6, %ymm14, %ymm6
        movq %r13, -48(%r15)
        vpxor %ymm4, %ymm3, %ymm4
        andnq %rdi, %rdx, %rbp
        vpandn %ymm7, %ymm14, %ymm3
        xorq %rcx, %rbp
        vmovdqa %ymm6, 768(%rsp)
        vpxor %ymm6, %ymm12, %ymm7
        movq %rbp, -40(%r15)
        vpxor %ymm0, %ymm15, %ymm6
        andnq %rax, %rdi, %r13
        vpxor 192(%rsp), %ymm11, %ymm15
        vpxor %ymm5, %ymm9, %ymm14
        xorq %rdx, %r13
        vpsrlq $28, %ymm6, %ymm5
        movq %r13, -32(%r15)
        vpsllq $36, %ymm6, %ymm6
        vpxor %ymm1, %ymm3, %ymm3
        andnq %rbx, %rax, %rbp
        vpxor 224(%rsp), %ymm8, %ymm1
        xorq %rdi, %rbp
        vpor %ymm5, %ymm6, %ymm6
        movq %rbp, -24(%r15)
        vpsrlq $57, %ymm15, %ymm5
        vpsllq $7, %ymm15, %ymm15
        movq -88(%r14), %rax
        vmovdqa %ymm12, 608(%rsp)
        xorq %r9, %rax
        vpxor 256(%rsp), %ymm10, %ymm12
        vpor %ymm5, %ymm15, %ymm15
        rorxq $63, %rax, %rax
        vpshufb 1344(%rsp), %ymm1, %ymm5
        movq -40(%r14), %rbx
        vpsrlq $10, %ymm14, %ymm1
        vpsllq $54, %ymm14, %ymm14
        xorq %r10, %rbx
        vpor %ymm1, %ymm14, %ymm1
        rorxq $58, %rbx, %rbx
        vpsrlq $5, %ymm12, %ymm14
        movq 8(%r14), %rcx
        vpsllq $59, %ymm12, %ymm12
        vpor %ymm12, %ymm14, %ymm12
        xorq %r11, %rcx
        vpandn %ymm5, %ymm15, %ymm14
        rorxq $39, %rcx, %rcx
        vmovdqa %ymm3, 896(%rsp)
        vpxor %ymm6, %ymm14, %ymm14
        movq 56(%r14), %rdx
        vmovdqa %ymm14, 1216(%rsp)
        xorq %r12, %rdx
        vpxor %ymm3, %ymm14, %ymm14
        vpandn %ymm1, %ymm5, %ymm3
        rorxq $56, %rdx, %rdx
        vpxor %ymm3, %ymm15, %ymm3
        movq 64(%r14), %rdi
        vpxor %ymm3, %ymm7, %ymm7
        xorq %r8, %rdi
        vmovdqa %ymm3, 1088(%rsp)
        vpandn %ymm12, %ymm1, %ymm3
        rorxq $46, %rdi, %rdi
        vpxor %ymm5, %ymm3, %ymm5
        andnq %rcx, %rbx, %rbp
        vpandn %ymm6, %ymm12, %ymm3
        vpxor %ymm1, %ymm3, %ymm1
        xorq %rax, %rbp
        vmovdqa %ymm1, 1152(%rsp)
        movq %rbp, -16(%r15)
        vpandn %ymm15, %ymm6, %ymm1
        vpxor 384(%rsp), %ymm11, %ymm6
        andnq %rdx, %rcx, %r13
        vpxor %ymm1, %ymm12, %ymm12
        xorq %rbx, %r13
        vpxor %ymm13, %ymm8, %ymm1
        vpsrlq $12, %ymm6, %ymm13
        movq %r13, -8(%r15)
        vpsllq $52, %ymm6, %ymm6
        andnq %rdi, %rdx, %rbp
        vpxor 288(%rsp), %ymm9, %ymm15
        xorq %rcx, %rbp
        vpor %ymm6, %ymm13, %ymm13
        vpsrlq $2, %ymm1, %ymm6
        movq %rbp, 0(%r15)
        vpsllq $62, %ymm1, %ymm1
        andnq %rax, %rdi, %r13
        vpxor %ymm5, %ymm2, %ymm2
        vmovdqa %ymm5, 1120(%rsp)
        xorq %rdx, %r13
        vpxor 320(%rsp), %ymm10, %ymm5
        movq %r13, 8(%r15)
        vpor %ymm1, %ymm6, %ymm6
        vpsrlq $19, %ymm15, %ymm1
        andnq %rbx, %rax, %rbp
        vpsllq $45, %ymm15, %ymm15
        xorq %rdi, %rbp
        vmovdqa %ymm4, 864(%rsp)
        movq %rbp, 16(%r15)
        vpxor %ymm4, %ymm12, %ymm3
        vpxor 352(%rsp), %ymm0, %ymm4
        movq -64(%r14), %rax
        vpor %ymm1, %ymm15, %ymm1
        xorq %r12, %rax
        vpsrlq $14, %ymm5, %ymm15
        vpsllq $50, %ymm5, %ymm5
        rorxq $37, %rax, %rax
        vpor %ymm5, %ymm15, %ymm5
        movq -56(%r14), %rbx
        vpsrlq $59, %ymm4, %ymm15
        vpsllq $5, %ymm4, %ymm4
        xorq %r8, %rbx
        vpor %ymm4, %ymm15, %ymm4
        rorxq $28, %rbx, %rbx
        vpandn %ymm1, %ymm6, %ymm15
        movq -8(%r14), %rcx
        vpxor %ymm13, %ymm15, %ymm15
        vmovdqa %ymm15, 1024(%rsp)
        xorq %r9, %rcx
        vpxor %ymm3, %ymm15, %ymm15
        rorxq $54, %rcx, %rcx
        vpandn %ymm5, %ymm1, %ymm3
        vpxor %ymm6, %ymm3, %ymm3
        movq 40(%r14), %rdx
        vmovdqa %ymm3, 1056(%rsp)
        xorq %r10, %rdx
        vpxor %ymm3, %ymm14, %ymm3
        vpandn %ymm4, %ymm5, %ymm14
        rorxq $49, %rdx, %rdx
        vpxor %ymm1, %ymm14, %ymm14
        movq 88(%r14), %rdi
        vpandn %ymm13, %ymm4, %ymm1
        vpxor %ymm1, %ymm5, %ymm5
        xorq %r11, %rdi
        vpxor %ymm5, %ymm2, %ymm1
        rorxq $8, %rdi, %rdi
        vpandn %ymm6, %ymm13, %ymm2
        andnq %rcx, %rbx, %rbp
        vpxor 448(%rsp), %ymm10, %ymm10
        vpxor %ymm4, %ymm2, %ymm4
        xorq %rax, %rbp
        vpxor 480(%rsp), %ymm0, %ymm0
        movq %rbp, 24(%r15)
        vpxor 672(%rsp), %ymm4, %ymm13
        vpxor 704(%rsp), %ymm15, %ymm2
        andnq %rdx, %rcx, %r13
        vpxor 832(%rsp), %ymm13, %ymm15
        xorq %rbx, %r13
        vpxor 512(%rsp), %ymm11, %ymm13
        vpsrlq $22, %ymm10, %ymm11
        movq %r13, 32(%r15)
        vpsllq $42, %ymm10, %ymm10
        andnq %rdi, %rdx, %rbp
        vpxor 576(%rsp), %ymm9, %ymm9
        xorq %rcx, %rbp
        vpxor 544(%rsp), %ymm8, %ymm6
        vpsllq $35, %ymm0, %ymm8
        movq %rbp, 40(%r15)
        vpor %ymm11, %ymm10, %ymm11
        andnq %rax, %rdi, %r13
        vpsrlq $29, %ymm0, %ymm10
        vpsrlq $45, %ymm13, %ymm0
        xorq %rdx, %r13
        vpsllq $19, %ymm13, %ymm13
        movq %r13, 48(%r15)
        vpor %ymm10, %ymm8, %ymm8
        vpsrlq $43, %ymm6, %ymm10
        andnq %rbx, %rax, %rbp
        vpsllq $21, %ymm6, %ymm6
        xorq %rdi, %rbp
        vpor %ymm0, %ymm13, %ymm0
        movq %rbp, 56(%r15)
        vpsrlq $18, %ymm9, %ymm13
        vpsllq $46, %ymm9, %ymm9
        movq -80(%r14), %rax
        vpor %ymm6, %ymm10, %ymm6
        xorq %r10, %rax
        vpor %ymm13, %ymm9, %ymm10
        vpandn %ymm0, %ymm8, %ymm13
        rorxq $2, %rax, %rax
        vpxor %ymm7, %ymm14, %ymm7
        movq -32(%r14), %rbx
        vpxor %ymm11, %ymm13, %ymm13
        vpxor %ymm7, %ymm13, %ymm9
        xorq %r11, %rbx
        vpandn %ymm6, %ymm0, %ymm7
        rorxq $9, %rbx, %rbx
        vpxor %ymm7, %ymm8, %ymm7
        vpxor 1152(%rsp), %ymm15, %ymm15
        movq 16(%r14), %rcx
        vpxor %ymm1, %ymm7, %ymm1
        xorq %r12, %rcx
        vmovdqa %ymm7, 1280(%rsp)
        rorxq $25, %rcx, %rcx
        vpandn %ymm10, %ymm6, %ymm7
        vpxor %ymm0, %ymm7, %ymm7
        movq 24(%r14), %rdx
        vpxor %ymm7, %ymm15, %ymm0
        xorq %r8, %rdx
        vpandn %ymm11, %ymm10, %ymm15
        vpandn %ymm8, %ymm11, %ymm11
        rorxq $23, %rdx, %rdx
        vpxor %ymm6, %ymm15, %ymm15
        movq 72(%r14), %rdi
        vpxor 736(%rsp), %ymm3, %ymm3
        vpxor %ymm10, %ymm11, %ymm6
        xorq %r9, %rdi
        vpxor %ymm2, %ymm15, %ymm2
        rorxq $62, %rdi, %rdi
        vpxor %ymm6, %ymm3, %ymm8
        andnq %rcx, %rbx, %rbp
        vpaddq %ymm2, %ymm2, %ymm10
        vpsrlq $63, %ymm2, %ymm3
        xorq %rax, %rbp
        vpsrlq $63, %ymm9, %ymm11
        movq %rbp, 64(%r15)
        vpor %ymm3, %ymm10, %ymm3
        vpxor %ymm1, %ymm3, %ymm10
        andnq %rdx, %rcx, %r13
        vpaddq %ymm9, %ymm9, %ymm3
        xorq %rbx, %r13
        vpor %ymm3, %ymm11, %ymm3
        vpxor %ymm2, %ymm3, %ymm11
        movq %r13, 72(%r15)
        vpsrlq $63, %ymm0, %ymm3
        andnq %rdi, %rdx, %rbp
        vpaddq %ymm0, %ymm0, %ymm2
        xorq %rcx, %rbp
        vpor %ymm3, %ymm2, %ymm3
        vpsrlq $63, %ymm8, %ymm2
        movq %rbp, 80(%r15)
        vpxor %ymm3, %ymm9, %ymm9
        andnq %rax, %rdi, %r13
        vpaddq %ymm8, %ymm8, %ymm3
        vpor %ymm2, %ymm3, %ymm2
        xorq %rdx, %r13
        vpxor %ymm0, %ymm2, %ymm0
        movq %r13, 88(%r15)
        vpsrlq $63, %ymm1, %ymm2
        vpaddq %ymm1, %ymm1, %ymm1
        andnq %rbx, %rax, %rbp
        vpor %ymm1, %ymm2, %ymm1
        xorq %rdi, %rbp
        vpxor %ymm1, %ymm8, %ymm8
        movq %rbp, 96(%r15)
        vpxor %ymm0, %ymm12, %ymm1
        vpxor %ymm6, %ymm11, %ymm3
        movq -96(%r15), %rax
        vpxor %ymm4, %ymm10, %ymm6
        movq -88(%r15), %rbx
        vpsrlq $7, %ymm1, %ymm4
        vpsllq $57, %ymm1, %ymm1
        movq -80(%r15), %rcx
        vpxor 608(%rsp), %ymm8, %ymm2
        movq -72(%r15), %rdx
        vpor %ymm1, %ymm4, %ymm1
        vpsrlq $14, %ymm3, %ymm4
        movq -64(%r15), %rdi
        vpsllq $50, %ymm3, %ymm3
        xorq -56(%r15), %rax
        vpor %ymm4, %ymm3, %ymm3
        vpsrlq $28, %ymm2, %ymm4
        xorq -48(%r15), %rbx
        vpsllq $36, %ymm2, %ymm2
        xorq -40(%r15), %rcx
        vpor %ymm4, %ymm2, %ymm2
        xorq -32(%r15), %rdx
        vpxor 800(%rsp), %ymm9, %ymm12
        vpandn %ymm2, %ymm3, %ymm4
        xorq -24(%r15), %rdi
        vpxor %ymm1, %ymm4, %ymm4
        xorq -16(%r15), %rax
        vmovdqa %ymm4, 96(%rsp)
        vpshufb 1344(%rsp), %ymm12, %ymm4
        xorq -8(%r15), %rbx
        vpandn %ymm4, %ymm2, %ymm12
        xorq 0(%r15), %rcx
        vpxor %ymm3, %ymm12, %ymm12
        vmovdqa %ymm12, 192(%rsp)
        xorq 8(%r15), %rdx
        vpsrlq $49, %ymm6, %ymm12
        xorq 16(%r15), %rdi
        vpsllq $15, %ymm6, %ymm6
        xorq 24(%r15), %rax
        vpor %ymm6, %ymm12, %ymm6
        vpandn %ymm6, %ymm4, %ymm12
        xorq 32(%r15), %rbx
        vpxor %ymm2, %ymm12, %ymm2
        xorq 40(%r15), %rcx
        vpxor 192(%rsi), %ymm2, %ymm12
        vpandn %ymm1, %ymm6, %ymm2
        xorq 48(%r15), %rdx
        vpandn %ymm3, %ymm1, %ymm1
        xorq 56(%r15), %rdi
        vpxor %ymm4, %ymm2, %ymm2
        vpxor 896(%rsp), %ymm11, %ymm4
        xorq 64(%r15), %rax
        vpxor %ymm1, %ymm6, %ymm3
        xorq 72(%r15), %rbx
        vpxor %ymm8, %ymm14, %ymm1
        xorq 80(%r15), %rcx
        vpxor %ymm7, %ymm10, %ymm6
        vpxor 1120(%rsp), %ymm9, %ymm7
        xorq 88(%r15), %rdx
        vmovdqa %ymm3, 448(%rsp)
        xorq 96(%r15), %rdi
        vpshufb 1408(%rsp), %ymm4, %ymm3
        vpsrlq $25, %ymm1, %ymm4
        rorxq $63, %rbx, %r8
        vpsllq $39, %ymm1, %ymm1
        xorq %rdi, %r8
        vpor %ymm1, %ymm4, %ymm1
        vpsrlq $47, %ymm7, %ymm4
        rorxq $63, %rcx, %r9
        vpsllq $17, %ymm7, %ymm7
        xorq %rax, %r9
        vpor %ymm4, %ymm7, %ymm7
        vpandn %ymm7, %ymm1, %ymm4
        rorxq $63, %rdx, %r10
        vmovdqa %ymm2, 288(%rsp)
        xorq %rbx, %r10
        vpxor %ymm4, %ymm3, %ymm4
        rorxq $63, %rdi, %r11
        vmovdqa %ymm4, 32(%rsp)
        vpxor %ymm4, %ymm2, %ymm4
        xorq %rcx, %r11
        vpsrlq $31, %ymm6, %ymm2
        rorxq $63, %rax, %r12
        vpsllq $33, %ymm6, %ymm6
        vpor %ymm2, %ymm6, %ymm2
        xorq %rdx, %r12
        vpxor 704(%rsp), %ymm0, %ymm6
        movq -96(%r15), %rax
        vpandn %ymm2, %ymm7, %ymm14
        vpxor %ymm1, %ymm14, %ymm14
        xorq %r8, %rax
        vmovdqa %ymm14, 320(%rsp)
        movq -48(%r15), %rbx
        vpandn %ymm6, %ymm2, %ymm14
        xorq %r9, %rbx
        vpxor %ymm7, %ymm14, %ymm14
        vpandn %ymm3, %ymm6, %ymm7
        rorxq $20, %rbx, %rbx
        vpandn %ymm1, %ymm3, %ymm3
        movq 0(%r15), %rcx
        vmovdqa %ymm12, 0(%rsp)
        vpxor %ymm6, %ymm3, %ymm1
        xorq %r10, %rcx
        vpxor %ymm0, %ymm15, %ymm3
        rorxq $21, %rcx, %rcx
        vmovdqa %ymm1, 224(%rsp)
        vpxor %ymm1, %ymm12, %ymm6
        movq 48(%r15), %rdx
        vpxor 736(%rsp), %ymm11, %ymm1
        xorq %r11, %rdx
        vpsrlq $36, %ymm3, %ymm12
        rorxq $43, %rdx, %rdx
        vpsllq $28, %ymm3, %ymm3
        vpxor %ymm5, %ymm9, %ymm15
        movq 96(%r15), %rdi
        vpor %ymm3, %ymm12, %ymm12
        xorq %r12, %rdi
        vpsrlq $1, %ymm1, %ymm3
        vpsllq $63, %ymm1, %ymm1
        rorxq $50, %rdi, %rdi
        vpxor %ymm2, %ymm7, %ymm2
        andnq %rcx, %rbx, %rbp
        vpxor 768(%rsp), %ymm8, %ymm7
        vpxor 1152(%rsp), %ymm10, %ymm5
        xorq %rax, %rbp
        vpor %ymm1, %ymm3, %ymm3
        xorq 256(%rsi), %rbp
        vpsrlq $18, %ymm15, %ymm1
        vpsllq $46, %ymm15, %ymm15
        movq %rbp, -96(%r14)
        vpshufb 1312(%rsp), %ymm7, %ymm7
        andnq %rdx, %rcx, %r13
        vpor %ymm1, %ymm15, %ymm1
        xorq %rbx, %r13
        vpsrlq $13, %ymm5, %ymm15
        vpsllq $51, %ymm5, %ymm5
        movq %r13, -88(%r14)
        vpor %ymm5, %ymm15, %ymm5
        andnq %rdi, %rdx, %rbp
        vpandn %ymm7, %ymm3, %ymm15
        vmovdqa %ymm2, 128(%rsp)
        xorq %rcx, %rbp
        vpxor %ymm12, %ymm15, %ymm15
        movq %rbp, -80(%r14)
        vmovdqa %ymm15, 384(%rsp)
        vpxor %ymm2, %ymm15, %ymm15
        andnq %rax, %rdi, %r13
        vpandn %ymm1, %ymm7, %ymm2
        xorq %rdx, %r13
        vpxor %ymm2, %ymm3, %ymm2
        movq %r13, -72(%r14)
        vmovdqa %ymm2, 544(%rsp)
        vpxor %ymm2, %ymm6, %ymm2
        andnq %rbx, %rax, %rbp
        vpandn %ymm5, %ymm1, %ymm6
        xorq %rdi, %rbp
        vpxor %ymm7, %ymm6, %ymm6
        vpandn %ymm12, %ymm5, %ymm7
        movq %rbp, -64(%r14)
        vpxor %ymm1, %ymm7, %ymm7
        movq -72(%r15), %rax
        vpandn %ymm3, %ymm12, %ymm1
        vmovdqa %ymm14, 480(%rsp)
        xorq %r11, %rax
        vpxor %ymm1, %ymm5, %ymm12
        rorxq $36, %rax, %rax
        vpxor %ymm12, %ymm14, %ymm3
        movq -24(%r15), %rbx
        vpxor %ymm13, %ymm8, %ymm14
        vpxor 1216(%rsp), %ymm11, %ymm13
        xorq %r12, %rbx
        vpxor 640(%rsp), %ymm9, %ymm5
        rorxq $44, %rbx, %rbx
        vpsrlq $20, %ymm13, %ymm1
        vpsllq $44, %ymm13, %ymm13
        movq -16(%r15), %rcx
        vmovdqa %ymm7, 256(%rsp)
        xorq %r8, %rcx
        vpor %ymm1, %ymm13, %ymm13
        vpsrlq $10, %ymm14, %ymm1
        rorxq $61, %rcx, %rcx
        vpsllq $54, %ymm14, %ymm14
        movq 32(%r15), %rdx
        vpxor 832(%rsp), %ymm10, %ymm7
        vpor %ymm1, %ymm14, %ymm1
        xorq %r9, %rdx
        vpsrlq $27, %ymm5, %ymm14
        rorxq $19, %rdx, %rdx
        vpsllq $37, %ymm5, %ymm5
        movq 80(%r15), %rdi
        vmovdqa %ymm6, 160(%rsp)
        vpxor %ymm6, %ymm4, %ymm6
        xorq %r10, %rdi
        vpxor 1024(%rsp), %ymm0, %ymm4
        rorxq $3, %rdi, %rdi
        vpor %ymm5, %ymm14, %ymm5
        vpsrlq $22, %ymm7, %ymm14
        andnq %rcx, %rbx, %rbp
        vpsllq $42, %ymm7, %ymm7
        xorq %rax, %rbp
        vpor %ymm7, %ymm14, %ymm7
        vpsrlq $3, %ymm4, %ymm14
        movq %rbp, -56(%r14)
        vpsllq $61, %ymm4, %ymm4
        andnq %rdx, %rcx, %r13
        vpor %ymm4, %ymm14, %ymm4
        xorq %rbx, %r13
        vpandn %ymm5, %ymm1, %ymm14
        vpxor %ymm13, %ymm14, %ymm14
        movq %r13, -48(%r14)
        vmovdqa %ymm14, 352(%rsp)
        andnq %rdi, %rdx, %rbp
        vpxor %ymm3, %ymm14, %ymm3
        vpandn %ymm7, %ymm5, %ymm14
        xorq %rcx, %rbp
        vpxor %ymm1, %ymm14, %ymm14
        movq %rbp, -40(%r14)
        vpxor 672(%rsp), %ymm10, %ymm10
        vmovdqa %ymm14, 512(%rsp)
        andnq %rax, %rdi, %r13
        vpxor %ymm14, %ymm15, %ymm15
        xorq %rdx, %r13
        vpandn %ymm4, %ymm7, %ymm14
        movq %r13, -32(%r14)
        vpxor 864(%rsp), %ymm0, %ymm0
        vpxor %ymm5, %ymm14, %ymm14
        andnq %rbx, %rax, %rbp
        vpandn %ymm13, %ymm4, %ymm5
        xorq %rdi, %rbp
        vpandn %ymm1, %ymm13, %ymm13
        vpxor 192(%rsp), %ymm15, %ymm1
        movq %rbp, -24(%r14)
        vpxor 1056(%rsp), %ymm11, %ymm15
        movq -88(%r15), %rax
        vpxor 1088(%rsp), %ymm8, %ymm11
        vpsllq $34, %ymm10, %ymm8
        xorq %r9, %rax
        vpxor %ymm4, %ymm13, %ymm4
        rorxq $63, %rax, %rax
        vpxor 1280(%rsp), %ymm9, %ymm13
        movq -40(%r15), %rbx
        vpsrlq $30, %ymm10, %ymm9
        vpor %ymm9, %ymm8, %ymm10
        xorq %r10, %rbx
        vpsrlq $37, %ymm0, %ymm8
        rorxq $58, %rbx, %rbx
        vpsllq $27, %ymm0, %ymm0
        vpor %ymm0, %ymm8, %ymm9
        movq 8(%r15), %rcx
        vpsllq $11, %ymm15, %ymm8
        xorq %r11, %rcx
        vpsrlq $53, %ymm15, %ymm0
        vpor %ymm0, %ymm8, %ymm15
        rorxq $39, %rcx, %rcx
        vpsrlq $51, %ymm11, %ymm8
        movq 56(%r15), %rdx
        vpsllq $13, %ymm11, %ymm0
        vpxor %ymm7, %ymm5, %ymm5
        xorq %r12, %rdx
        vpor %ymm0, %ymm8, %ymm0
        rorxq $56, %rdx, %rdx
        vpsrlq $26, %ymm13, %ymm8
        movq 64(%r15), %rdi
        vpsllq $38, %ymm13, %ymm13
        vpxor %ymm5, %ymm6, %ymm7
        xorq %r8, %rdi
        vpor %ymm8, %ymm13, %ymm11
        rorxq $46, %rdi, %rdi
        vpandn %ymm0, %ymm15, %ymm8
        vpxor %ymm9, %ymm8, %ymm8
        andnq %rcx, %rbx, %rbp
        vpandn %ymm15, %ymm9, %ymm13
        xorq %rax, %rbp
        vmovdqa %ymm8, 576(%rsp)
        vpxor %ymm7, %ymm8, %ymm8
        movq %rbp, -16(%r14)
        vpandn %ymm11, %ymm0, %ymm7
        andnq %rdx, %rcx, %r13
        vpxor 96(%rsp), %ymm3, %ymm6
        xorq %rbx, %r13
        vpxor %ymm7, %ymm15, %ymm7
        vpandn %ymm10, %ymm11, %ymm15
        movq %r13, -8(%r14)
        vpxor %ymm0, %ymm15, %ymm15
        andnq %rdi, %rdx, %rbp
        vpxor 448(%rsp), %ymm4, %ymm3
        vpxor %ymm6, %ymm15, %ymm0
        xorq %rcx, %rbp
        vpxor %ymm2, %ymm14, %ymm2
        movq %rbp, 0(%r14)
        vpxor %ymm10, %ymm13, %ymm13
        vpandn %ymm9, %ymm10, %ymm6
        andnq %rax, %rdi, %r13
        vpaddq %ymm0, %ymm0, %ymm10
        xorq %rdx, %r13
        vpsrlq $63, %ymm0, %ymm9
        movq %r13, 8(%r14)
        vpxor 320(%rsp), %ymm3, %ymm3
        vpxor %ymm2, %ymm13, %ymm2
        andnq %rbx, %rax, %rbp
        vpxor %ymm6, %ymm11, %ymm6
        xorq %rdi, %rbp
        vpor %ymm9, %ymm10, %ymm11
        vpxor 256(%rsp), %ymm3, %ymm3
        movq %rbp, 16(%r14)
        vpaddq %ymm2, %ymm2, %ymm9
        movq -64(%r15), %rax
        vpxor %ymm8, %ymm11, %ymm10
        vpsrlq $63, %ymm2, %ymm11
        xorq %r12, %rax
        vpxor %ymm7, %ymm3, %ymm3
        rorxq $37, %rax, %rax
        vpor %ymm11, %ymm9, %ymm11
        vpsrlq $63, %ymm3, %ymm9
        movq -56(%r15), %rbx
        vpxor %ymm0, %ymm11, %ymm11
        xorq %r8, %rbx
        vpaddq %ymm3, %ymm3, %ymm0
        rorxq $28, %rbx, %rbx
        vpxor %ymm1, %ymm6, %ymm1
        vpor %ymm0, %ymm9, %ymm9
        movq -8(%r15), %rcx
        vpaddq %ymm1, %ymm1, %ymm0
        xorq %r9, %rcx
        vpxor %ymm2, %ymm9, %ymm9
        vpsrlq $63, %ymm1, %ymm2
        rorxq $54, %rcx, %rcx
        vpor %ymm0, %ymm2, %ymm0
        movq 40(%r15), %rdx
        vpsrlq $63, %ymm8, %ymm2
        vpxor %ymm0, %ymm3, %ymm0
        xorq %r10, %rdx
        vpaddq %ymm8, %ymm8, %ymm3
        rorxq $49, %rdx, %rdx
        vpor %ymm2, %ymm3, %ymm2
        movq 88(%r15), %rdi
        vpxor %ymm1, %ymm2, %ymm8
        vpxor %ymm0, %ymm12, %ymm3
        xorq %r11, %rdi
        vpxor %ymm6, %ymm11, %ymm6
        rorxq $8, %rdi, %rdi
        vpsrlq $63, %ymm3, %ymm12
        vpaddq %ymm3, %ymm3, %ymm3
        andnq %rcx, %rbx, %rbp
        vpxor %ymm4, %ymm10, %ymm2
        xorq %rax, %rbp
        vpxor 0(%rsp), %ymm8, %ymm4
        vpor %ymm3, %ymm12, %ymm3
        movq %rbp, 24(%r14)
        vpsrlq $6, %ymm6, %ymm12
        andnq %rdx, %rcx, %r13
        vpsllq $58, %ymm6, %ymm6
        xorq %rbx, %r13
        vpor %ymm6, %ymm12, %ymm6
        vpsrlq $20, %ymm4, %ymm12
        movq %r13, 32(%r14)
        vpsllq $44, %ymm4, %ymm4
        andnq %rdi, %rdx, %rbp
        vpor %ymm4, %ymm12, %ymm12
        vpxor 32(%rsp), %ymm9, %ymm1
        xorq %rcx, %rbp
        vpandn %ymm12, %ymm6, %ymm4
        movq %rbp, 40(%r14)
        vpxor %ymm3, %ymm4, %ymm4
        vmovdqa %ymm4, 704(%rsp)
        andnq %rax, %rdi, %r13
        vpshufb 1376(%rsp), %ymm1, %ymm4
        xorq %rdx, %r13
        vpandn %ymm4, %ymm12, %ymm1
        vpxor %ymm1, %ymm6, %ymm1
        movq %r13, 48(%r14)
        vpandn %ymm6, %ymm3, %ymm6
        andnq %rbx, %rax, %rbp
        vmovdqa %ymm1, 736(%rsp)
        xorq %rdi, %rbp
        vpsrlq $41, %ymm2, %ymm1
        vpsllq $23, %ymm2, %ymm2
        movq %rbp, 56(%r14)
        vpor %ymm1, %ymm2, %ymm1
        movq -80(%r15), %rax
        vpandn %ymm1, %ymm4, %ymm2
        vpxor %ymm1, %ymm6, %ymm6
        xorq %r10, %rax
        vpxor %ymm2, %ymm12, %ymm12
        rorxq $2, %rax, %rax
        vpandn %ymm3, %ymm1, %ymm2
        vmovdqa %ymm6, 672(%rsp)
        movq -32(%r15), %rbx
        vpxor %ymm8, %ymm14, %ymm6
        xorq %r11, %rbx
        vpxor 160(%rsp), %ymm9, %ymm1
        rorxq $9, %rbx, %rbx
        vpxor %ymm4, %ymm2, %ymm2
        vpsrlq $17, %ymm6, %ymm4
        movq 16(%r15), %rcx
        vpsllq $47, %ymm6, %ymm6
        xorq %r12, %rcx
        vpor %ymm4, %ymm6, %ymm6
        vpsrlq $39, %ymm1, %ymm4
        rorxq $25, %rcx, %rcx
        vpsllq $25, %ymm1, %ymm1
        movq 24(%r15), %rdx
        vpxor %ymm7, %ymm10, %ymm3
        vpor %ymm1, %ymm4, %ymm4
        xorq %r8, %rdx
        vpxor 128(%rsp), %ymm11, %ymm7
        rorxq $23, %rdx, %rdx
        vpandn %ymm4, %ymm6, %ymm1
        movq 72(%r15), %rdi
        vmovdqa %ymm2, 640(%rsp)
        vpxor %ymm1, %ymm7, %ymm1
        xorq %r9, %rdi
        vmovdqa %ymm1, 800(%rsp)
        rorxq $62, %rdi, %rdi
        vpxor %ymm1, %ymm2, %ymm2
        vpsrlq $23, %ymm3, %ymm1
        andnq %rcx, %rbx, %rbp
        vpsllq $41, %ymm3, %ymm3
        xorq %rax, %rbp
        vpxor 96(%rsp), %ymm0, %ymm14
        vpor %ymm1, %ymm3, %ymm1
        movq %rbp, 64(%r14)
        vpandn %ymm1, %ymm4, %ymm3
        andnq %rdx, %rcx, %r13
        vpshufb 1312(%rsp), %ymm14, %ymm14
        xorq %rbx, %r13
        vpxor %ymm6, %ymm3, %ymm3
        vpandn %ymm6, %ymm7, %ymm6
        movq %r13, 72(%r14)
        vpxor 224(%rsi), %ymm12, %ymm12
        andnq %rdi, %rdx, %rbp
        vmovdqa %ymm3, 832(%rsp)
        vpandn %ymm14, %ymm1, %ymm3
        xorq %rcx, %rbp
        vpxor %ymm6, %ymm14, %ymm6
        movq %rbp, 80(%r14)
        vpxor %ymm4, %ymm3, %ymm4
        vpandn %ymm7, %ymm14, %ymm3
        andnq %rax, %rdi, %r13
        vmovdqa %ymm6, 768(%rsp)
        xorq %rdx, %r13
        vpxor %ymm6, %ymm12, %ymm7
        vpxor %ymm0, %ymm15, %ymm6
        movq %r13, 88(%r14)
        vpxor 192(%rsp), %ymm11, %ymm15
        andnq %rbx, %rax, %rbp
        vpxor %ymm5, %ymm9, %ymm14
        xorq %rdi, %rbp
        vpsrlq $28, %ymm6, %ymm5
        vpsllq $36, %ymm6, %ymm6
        movq %rbp, 96(%r14)
        vpxor %ymm1, %ymm3, %ymm3
        movq -96(%r14), %rax
        vpxor 224(%rsp), %ymm8, %ymm1
        vpor %ymm5, %ymm6, %ymm6
        movq -88(%r14), %rbx
        vpsrlq $57, %ymm15, %ymm5
        movq -80(%r14), %rcx
        vpsllq $7, %ymm15, %ymm15
        vmovdqa %ymm12, 608(%rsp)
        movq -72(%r14), %rdx
        vpxor 256(%rsp), %ymm10, %ymm12
        movq -64(%r14), %rdi
        vpor %ymm5, %ymm15, %ymm15
        xorq -56(%r14), %rax
        vpshufb 1344(%rsp), %ymm1, %ymm5
        vpsrlq $10, %ymm14, %ymm1
        xorq -48(%r14), %rbx
        vpsllq $54, %ymm14, %ymm14
        xorq -40(%r14), %rcx
        vpor %ymm1, %ymm14, %ymm1
        vpsrlq $5, %ymm12, %ymm14
        xorq -32(%r14), %rdx
        vpsllq $59, %ymm12, %ymm12
        xorq -24(%r14), %rdi
        vpor %ymm12, %ymm14, %ymm12
        vpandn %ymm5, %ymm15, %ymm14
        xorq -16(%r14), %rax
        vmovdqa %ymm3, 896(%rsp)
        xorq -8(%r14), %rbx
        vpxor %ymm6, %ymm14, %ymm14
        xorq 0(%r14), %rcx
        vmovdqa %ymm14, 1216(%rsp)
        vpxor %ymm3, %ymm14, %ymm14
        xorq 8(%r14), %rdx
        vpandn %ymm1, %ymm5, %ymm3
        xorq 16(%r14), %rdi
        vpxor %ymm3, %ymm15, %ymm3
        vpxor %ymm3, %ymm7, %ymm7
        xorq 24(%r14), %rax
        vmovdqa %ymm3, 1088(%rsp)
        xorq 32(%r14), %rbx
        vpandn %ymm12, %ymm1, %ymm3
        vpxor %ymm5, %ymm3, %ymm5
        xorq 40(%r14), %rcx
        vpandn %ymm6, %ymm12, %ymm3
        xorq 48(%r14), %rdx
        vpxor %ymm1, %ymm3, %ymm1
        vmovdqa %ymm1, 1152(%rsp)
        xorq 56(%r14), %rdi
        vpandn %ymm15, %ymm6, %ymm1
        xorq 64(%r14), %rax
        vpxor 384(%rsp), %ymm11, %ymm6
        xorq 72(%r14), %rbx
        vpxor %ymm1, %ymm12, %ymm12
        vpxor %ymm13, %ymm8, %ymm1
        xorq 80(%r14), %rcx
        vpsrlq $12, %ymm6, %ymm13
        xorq 88(%r14), %rdx
        vpsllq $52, %ymm6, %ymm6
        vpxor 288(%rsp), %ymm9, %ymm15
        xorq 96(%r14), %rdi
        vpor %ymm6, %ymm13, %ymm13
        rorxq $63, %rbx, %r8
        vpsrlq $2, %ymm1, %ymm6
        vpsllq $62, %ymm1, %ymm1
        xorq %rdi, %r8
        vpxor %ymm5, %ymm2, %ymm2
        rorxq $63, %rcx, %r9
        vmovdqa %ymm5, 1120(%rsp)
        xorq %rax, %r9
        vpxor 320(%rsp), %ymm10, %ymm5
        vpor %ymm1, %ymm6, %ymm6
        rorxq $63, %rdx, %r10
        vpsrlq $19, %ymm15, %ymm1
        xorq %rbx, %r10
        vpsllq $45, %ymm15, %ymm15
        vmovdqa %ymm4, 864(%rsp)
        rorxq $63, %rdi, %r11
        vpxor %ymm4, %ymm12, %ymm3
        xorq %rcx, %r11
        vpxor 352(%rsp), %ymm0, %ymm4
        vpor %ymm1, %ymm15, %ymm1
        rorxq $63, %rax, %r12
        vpsrlq $14, %ymm5, %ymm15
        xorq %rdx, %r12
        vpsllq $50, %ymm5, %ymm5
        movq -96(%r14), %rax
        vpor %ymm5, %ymm15, %ymm5
        vpsrlq $59, %ymm4, %ymm15
        xorq %r8, %rax
        vpsllq $5, %ymm4, %ymm4
        movq -48(%r14), %rbx
        vpor %ymm4, %ymm15, %ymm4
        vpandn %ymm1, %ymm6, %ymm15
        xorq %r9, %rbx
        vpxor %ymm13, %ymm15, %ymm15
        rorxq $20, %rbx, %rbx
        vmovdqa %ymm15, 1024(%rsp)
        vpxor %ymm3, %ymm15, %ymm15
        movq 0(%r14), %rcx
        vpandn %ymm5, %ymm1, %ymm3
        xorq %r10, %rcx
        vpxor %ymm6, %ymm3, %ymm3
        vmovdqa %ymm3, 1056(%rsp)
        rorxq $21, %rcx, %rcx
        vpxor %ymm3, %ymm14, %ymm3
        movq 48(%r14), %rdx
        vpandn %ymm4, %ymm5, %ymm14
        xorq %r11, %rdx
        vpxor %ymm1, %ymm14, %ymm14
        vpandn %ymm13, %ymm4, %ymm1
        rorxq $43, %rdx, %rdx
        vpxor %ymm1, %ymm5, %ymm5
        movq 96(%r14), %rdi
        vpxor %ymm5, %ymm2, %ymm1
        vpandn %ymm6, %ymm13, %ymm2
        xorq %r12, %rdi
        vpxor 448(%rsp), %ymm10, %ymm10
        rorxq $50, %rdi, %rdi
        vpxor %ymm4, %ymm2, %ymm4
        vpxor 480(%rsp), %ymm0, %ymm0
        andnq %rcx, %rbx, %rbp
        vpxor 672(%rsp), %ymm4, %ymm13
        xorq %rax, %rbp
        vpxor 704(%rsp), %ymm15, %ymm2
        xorq 256(%rsi), %rbp
        vpxor 832(%rsp), %ymm13, %ymm15
        vpxor 512(%rsp), %ymm11, %ymm13
        movq %rbp, -96(%r15)
        vpsrlq $22, %ymm10, %ymm11
        andnq %rdx, %rcx, %r13
        vpsllq $42, %ymm10, %ymm10
        vpxor 576(%rsp), %ymm9, %ymm9
        xorq %rbx, %r13
        vpxor 544(%rsp), %ymm8, %ymm6
        movq %r13, -88(%r15)
        vpsllq $35, %ymm0, %ymm8
        vpor %ymm11, %ymm10, %ymm11
        andnq %rdi, %rdx, %rbp
        vpsrlq $29, %ymm0, %ymm10
        xorq %rcx, %rbp
        vpsrlq $45, %ymm13, %ymm0
        movq %rbp, -80(%r15)
        vpsllq $19, %ymm13, %ymm13
        vpor %ymm10, %ymm8, %ymm8
        andnq %rax, %rdi, %r13
        vpsrlq $43, %ymm6, %ymm10
        xorq %rdx, %r13
        vpsllq $21, %ymm6, %ymm6
        vpor %ymm0, %ymm13, %ymm0
        movq %r13, -72(%r15)
        vpsrlq $18, %ymm9, %ymm13
        andnq %rbx, %rax, %rbp
        vpsllq $46, %ymm9, %ymm9
        vpor %ymm6, %ymm10, %ymm6
        xorq %rdi, %rbp
        vpor %ymm13, %ymm9, %ymm10
        movq %rbp, -64(%r15)
        vpandn %ymm0, %ymm8, %ymm13
        movq -72(%r14), %rax
        vpxor %ymm7, %ymm14, %ymm7
        vpxor %ymm11, %ymm13, %ymm13
        xorq %r11, %rax
        vpxor %ymm7, %ymm13, %ymm9
        rorxq $36, %rax, %rax
        vpandn %ymm6, %ymm0, %ymm7
        vpxor %ymm7, %ymm8, %ymm7
        movq -24(%r14), %rbx
        vpxor 1152(%rsp), %ymm15, %ymm15
        xorq %r12, %rbx
        vpxor %ymm1, %ymm7, %ymm1
        vmovdqa %ymm7, 1280(%rsp)
        rorxq $44, %rbx, %rbx
        vpandn %ymm10, %ymm6, %ymm7
        movq -16(%r14), %rcx
        vpxor %ymm0, %ymm7, %ymm7
        vpxor %ymm7, %ymm15, %ymm0
        xorq %r8, %rcx
        vpandn %ymm11, %ymm10, %ymm15
        rorxq $61, %rcx, %rcx
        vpandn %ymm8, %ymm11, %ymm11
        movq 32(%r14), %rdx
        vpxor %ymm6, %ymm15, %ymm15
        vpxor 736(%rsp), %ymm3, %ymm3
        xorq %r9, %rdx
        vpxor %ymm10, %ymm11, %ymm6
        rorxq $19, %rdx, %rdx
        vpxor %ymm2, %ymm15, %ymm2
        vpxor %ymm6, %ymm3, %ymm8
        movq 80(%r14), %rdi
        vpaddq %ymm2, %ymm2, %ymm10
        xorq %r10, %rdi
        vpsrlq $63, %ymm2, %ymm3
        vpsrlq $63, %ymm9, %ymm11
        rorxq $3, %rdi, %rdi
        vpor %ymm3, %ymm10, %ymm3
        andnq %rcx, %rbx, %rbp
        vpxor %ymm1, %ymm3, %ymm10
        xorq %rax, %rbp
        vpaddq %ymm9, %ymm9, %ymm3
        vpor %ymm3, %ymm11, %ymm3
        movq %rbp, -56(%r15)
        vpxor %ymm2, %ymm3, %ymm11
        andnq %rdx, %rcx, %r13
        vpsrlq $63, %ymm0, %ymm3
        vpaddq %ymm0, %ymm0, %ymm2
        xorq %rbx, %r13
        vpor %ymm3, %ymm2, %ymm3
        movq %r13, -48(%r15)
        vpsrlq $63, %ymm8, %ymm2
        vpxor %ymm3, %ymm9, %ymm9
        andnq %rdi, %rdx, %rbp
        vpaddq %ymm8, %ymm8, %ymm3
        xorq %rcx, %rbp
        vpor %ymm2, %ymm3, %ymm2
        movq %rbp, -40(%r15)
        vpxor %ymm0, %ymm2, %ymm0
        vpsrlq $63, %ymm1, %ymm2
        andnq %rax, %rdi, %r13
        vpaddq %ymm1, %ymm1, %ymm1
        xorq %rdx, %r13
        vpor %ymm1, %ymm2, %ymm1
        vpxor %ymm1, %ymm8, %ymm8
        movq %r13, -32(%r15)
        vpxor %ymm0, %ymm12, %ymm1
        andnq %rbx, %rax, %rbp
        vpxor %ymm6, %ymm11, %ymm3
        vpxor %ymm4, %ymm10, %ymm6
        xorq %rdi, %rbp
        vpsrlq $7, %ymm1, %ymm4
        movq %rbp, -24(%r15)
        vpsllq $57, %ymm1, %ymm1
        vpxor 608(%rsp), %ymm8, %ymm2
        movq -88(%r14), %rax
        vpor %ymm1, %ymm4, %ymm1
        xorq %r9, %rax
        vpsrlq $14, %ymm3, %ymm4
        rorxq $63, %rax, %rax
        vpsllq $50, %ymm3, %ymm3
        vpor %ymm4, %ymm3, %ymm3
        movq -40(%r14), %rbx
        vpsrlq $28, %ymm2, %ymm4
        xorq %r10, %rbx
        vpsllq $36, %ymm2, %ymm2
        vpor %ymm4, %ymm2, %ymm2
        rorxq $58, %rbx, %rbx
        vpxor 800(%rsp), %ymm9, %ymm12
        movq 8(%r14), %rcx
        vpandn %ymm2, %ymm3, %ymm4
        vpxor %ymm1, %ymm4, %ymm4
        xorq %r11, %rcx
        vmovdqa %ymm4, 96(%rsp)
        rorxq $39, %rcx, %rcx
        vpshufb 1344(%rsp), %ymm12, %ymm4
        movq 56(%r14), %rdx
        vpandn %ymm4, %ymm2, %ymm12
        vpxor %ymm3, %ymm12, %ymm12
        xorq %r12, %rdx
        vmovdqa %ymm12, 192(%rsp)
        rorxq $56, %rdx, %rdx
        vpsrlq $49, %ymm6, %ymm12
        vpsllq $15, %ymm6, %ymm6
        movq 64(%r14), %rdi
        vpor %ymm6, %ymm12, %ymm6
        xorq %r8, %rdi
        vpandn %ymm6, %ymm4, %ymm12
        vpxor %ymm2, %ymm12, %ymm2
        rorxq $46, %rdi, %rdi
        vpxor 288(%rsi), %ymm2, %ymm12
        andnq %rcx, %rbx, %rbp
        vpandn %ymm1, %ymm6, %ymm2
        xorq %rax, %rbp
        vpandn %ymm3, %ymm1, %ymm1
        vpxor %ymm4, %ymm2, %ymm2
        movq %rbp, -16(%r15)
        vpxor 896(%rsp), %ymm11, %ymm4
        andnq %rdx, %rcx, %r13
        vpxor %ymm1, %ymm6, %ymm3
        vpxor %ymm8, %ymm14, %ymm1
        xorq %rbx, %r13
        vpxor %ymm7, %ymm10, %ymm6
        movq %r13, -8(%r15)
        vpxor 1120(%rsp), %ymm9, %ymm7
        vmovdqa %ymm3, 448(%rsp)
        andnq %rdi, %rdx, %rbp
        vpshufb 1408(%rsp), %ymm4, %ymm3
        xorq %rcx, %rbp
        vpsrlq $25, %ymm1, %ymm4
        vpsllq $39, %ymm1, %ymm1
        movq %rbp, 0(%r15)
        vpor %ymm1, %ymm4, %ymm1
        andnq %rax, %rdi, %r13
        vpsrlq $47, %ymm7, %ymm4
        xorq %rdx, %r13
        vpsllq $17, %ymm7, %ymm7
        vpor %ymm4, %ymm7, %ymm7
        movq %r13, 8(%r15)
        vpandn %ymm7, %ymm1, %ymm4
        andnq %rbx, %rax, %rbp
        vmovdqa %ymm2, 288(%rsp)
        vpxor %ymm4, %ymm3, %ymm4
        xorq %rdi, %rbp
        vmovdqa %ymm4, 32(%rsp)
        movq %rbp, 16(%r15)
        vpxor %ymm4, %ymm2, %ymm4
        vpsrlq $31, %ymm6, %ymm2
        movq -64(%r14), %rax
        vpsllq $33, %ymm6, %ymm6
        xorq %r12, %rax
        vpor %ymm2, %ymm6, %ymm2
        rorxq $37, %rax, %rax
        vpxor 704(%rsp), %ymm0, %ymm6
        vpandn %ymm2, %ymm7, %ymm14
        movq -56(%r14), %rbx
        vpxor %ymm1, %ymm14, %ymm14
        xorq %r8, %rbx
        vmovdqa %ymm14, 320(%rsp)
        vpandn %ymm6, %ymm2, %ymm14
        rorxq $28, %rbx, %rbx
        vpxor %ymm7, %ymm14, %ymm14
        movq -8(%r14), %rcx
        vpandn %ymm3, %ymm6, %ymm7
        vpandn %ymm1, %ymm3, %ymm3
        xorq %r9, %rcx
        vmovdqa %ymm12, 0(%rsp)
        rorxq $54, %rcx, %rcx
        vpxor %ymm6, %ymm3, %ymm1
        movq 40(%r14), %rdx
        vpxor %ymm0, %ymm15, %ymm3
        vmovdqa %ymm1, 224(%rsp)
        xorq %r10, %rdx
        vpxor %ymm1, %ymm12, %ymm6
        rorxq $49, %rdx, %rdx
        vpxor 736(%rsp), %ymm11, %ymm1
        vpsrlq $36, %ymm3, %ymm12
        movq 88(%r14), %rdi
        vpsllq $28, %ymm3, %ymm3
        xorq %r11, %rdi
        vpxor %ymm5, %ymm9, %ymm15
        vpor %ymm3, %ymm12, %ymm12
        rorxq $8, %rdi, %rdi
        vpsrlq $1, %ymm1, %ymm3
        andnq %rcx, %rbx, %rbp
        vpsllq $63, %ymm1, %ymm1
        xorq %rax, %rbp
        vpxor %ymm2, %ymm7, %ymm2
        vpxor 768(%rsp), %ymm8, %ymm7
        movq %rbp, 24(%r15)
        vpxor 1152(%rsp), %ymm10, %ymm5
        andnq %rdx, %rcx, %r13
        vpor %ymm1, %ymm3, %ymm3
        vpsrlq $18, %ymm15, %ymm1
        xorq %rbx, %r13
        vpsllq $46, %ymm15, %ymm15
        movq %r13, 32(%r15)
        vpshufb 1312(%rsp), %ymm7, %ymm7
        vpor %ymm1, %ymm15, %ymm1
        andnq %rdi, %rdx, %rbp
        vpsrlq $13, %ymm5, %ymm15
        xorq %rcx, %rbp
        vpsllq $51, %ymm5, %ymm5
        vpor %ymm5, %ymm15, %ymm5
        movq %rbp, 40(%r15)
        vpandn %ymm7, %ymm3, %ymm15
        andnq %rax, %rdi, %r13
        vmovdqa %ymm2, 128(%rsp)
        xorq %rdx, %r13
        vpxor %ymm12, %ymm15, %ymm15
        vmovdqa %ymm15, 384(%rsp)
        movq %r13, 48(%r15)
        vpxor %ymm2, %ymm15, %ymm15
        andnq %rbx, %rax, %rbp
        vpandn %ymm1, %ymm7, %ymm2
        vpxor %ymm2, %ymm3, %ymm2
        xorq %rdi, %rbp
        vmovdqa %ymm2, 544(%rsp)
        movq %rbp, 56(%r15)
        vpxor %ymm2, %ymm6, %ymm2
        vpandn %ymm5, %ymm1, %ymm6
        movq -80(%r14), %rax
        vpxor %ymm7, %ymm6, %ymm6
        xorq %r10, %rax
        vpandn %ymm12, %ymm5, %ymm7
        rorxq $2, %rax, %rax
        vpxor %ymm1, %ymm7, %ymm7
        vpandn %ymm3, %ymm12, %ymm1
        movq -32(%r14), %rbx
        vmovdqa %ymm14, 480(%rsp)
        xorq %r11, %rbx
        vpxor %ymm1, %ymm5, %ymm12
        vpxor %ymm12, %ymm14, %ymm3
        rorxq $9, %rbx, %rbx
        vpxor %ymm13, %ymm8, %ymm14
        movq 16(%r14), %rcx
        vpxor 1216(%rsp), %ymm11, %ymm13
        vpxor 640(%rsp), %ymm9, %ymm5
        xorq %r12, %rcx
        vpsrlq $20, %ymm13, %ymm1
        rorxq $25, %rcx, %rcx
        vpsllq $44, %ymm13, %ymm13
        movq 24(%r14), %rdx
        vmovdqa %ymm7, 256(%rsp)
        vpor %ymm1, %ymm13, %ymm13
        xorq %r8, %rdx
        vpsrlq $10, %ymm14, %ymm1
        rorxq $23, %rdx, %rdx
        vpsllq $54, %ymm14, %ymm14
        vpxor 832(%rsp), %ymm10, %ymm7
        movq 72(%r14), %rdi
        vpor %ymm1, %ymm14, %ymm1
        xorq %r9, %rdi
        vpsrlq $27, %ymm5, %ymm14
        vpsllq $37, %ymm5, %ymm5
        rorxq $62, %rdi, %rdi
        vmovdqa %ymm6, 160(%rsp)
        andnq %rcx, %rbx, %rbp
        vpxor %ymm6, %ymm4, %ymm6
        vpxor 1024(%rsp), %ymm0, %ymm4
        xorq %rax, %rbp
        vpor %ymm5, %ymm14, %ymm5
        movq %rbp, 64(%r15)
        vpsrlq $22, %ymm7, %ymm14
        andnq %rdx, %rcx, %r13
        vpsllq $42, %ymm7, %ymm7
        vpor %ymm7, %ymm14, %ymm7
        xorq %rbx, %r13
        vpsrlq $3, %ymm4, %ymm14
        movq %r13, 72(%r15)
        vpsllq $61, %ymm4, %ymm4
        vpor %ymm4, %ymm14, %ymm4
        andnq %rdi, %rdx, %rbp
        vpandn %ymm5, %ymm1, %ymm14
        xorq %rcx, %rbp
        vpxor %ymm13, %ymm14, %ymm14
        vmovdqa %ymm14, 352(%rsp)
        movq %rbp, 80(%r15)
        vpxor %ymm3, %ymm14, %ymm3
        andnq %rax, %rdi, %r13
        vpandn %ymm7, %ymm5, %ymm14
        xorq %rdx, %r13
        vpxor %ymm1, %ymm14, %ymm14
        vpxor 672(%rsp), %ymm10, %ymm10
        movq %r13, 88(%r15)
        vmovdqa %ymm14, 512(%rsp)
        andnq %rbx, %rax, %rbp
        vpxor %ymm14, %ymm15, %ymm15
        vpandn %ymm4, %ymm7, %ymm14
        xorq %rdi, %rbp
        vpxor 864(%rsp), %ymm0, %ymm0
        movq %rbp, 96(%r15)
        vpxor %ymm5, %ymm14, %ymm14
        vpandn %ymm13, %ymm4, %ymm5
        movq -96(%r15), %rax
        vpandn %ymm1, %ymm13, %ymm13
        movq -88(%r15), %rbx
        vpxor 192(%rsp), %ymm15, %ymm1
        movq -80(%r15), %rcx
        vpxor 1056(%rsp), %ymm11, %ymm15
        vpxor 1088(%rsp), %ymm8, %ymm11
        movq -72(%r15), %rdx
        vpsllq $34, %ymm10, %ymm8
        movq -64(%r15), %rdi
        vpxor %ymm4, %ymm13, %ymm4
        vpxor 1280(%rsp), %ymm9, %ymm13
        xorq -56(%r15), %rax
        vpsrlq $30, %ymm10, %ymm9
        xorq -48(%r15), %rbx
        vpor %ymm9, %ymm8, %ymm10
        vpsrlq $37, %ymm0, %ymm8
        xorq -40(%r15), %rcx
        vpsllq $27, %ymm0, %ymm0
        xorq -32(%r15), %rdx
        vpor %ymm0, %ymm8, %ymm9
        vpsllq $11, %ymm15, %ymm8
        xorq -24(%r15), %rdi
        vpsrlq $53, %ymm15, %ymm0
        xorq -16(%r15), %rax
        vpor %ymm0, %ymm8, %ymm15
        xorq -8(%r15), %rbx
        vpsrlq $51, %ymm11, %ymm8
        vpsllq $13, %ymm11, %ymm0
        xorq 0(%r15), %rcx
        vpxor %ymm7, %ymm5, %ymm5
        xorq 8(%r15), %rdx
        vpor %ymm0, %ymm8, %ymm0
        vpsrlq $26, %ymm13, %ymm8
        xorq 16(%r15), %rdi
        vpsllq $38, %ymm13, %ymm13
        xorq 24(%r15), %rax
        vpxor %ymm5, %ymm6, %ymm7
        vpor %ymm8, %ymm13, %ymm11
        xorq 32(%r15), %rbx
        vpandn %ymm0, %ymm15, %ymm8
        xorq 40(%r15), %rcx
        vpxor %ymm9, %ymm8, %ymm8
        xorq 48(%r15), %rdx
        vpandn %ymm15, %ymm9, %ymm13
        vmovdqa %ymm8, 576(%rsp)
        xorq 56(%r15), %rdi
        vpxor %ymm7, %ymm8, %ymm8
        xorq 64(%r15), %rax
        vpandn %ymm11, %ymm0, %ymm7
        vpxor 96(%rsp), %ymm3, %ymm6
        xorq 72(%r15), %rbx
        vpxor %ymm7, %ymm15, %ymm7
        xorq 80(%r15), %rcx
        vpandn %ymm10, %ymm11, %ymm15
        vpxor %ymm0, %ymm15, %ymm15
        xorq 88(%r15), %rdx
        vpxor 448(%rsp), %ymm4, %ymm3
        xorq 96(%r15), %rdi
        vpxor %ymm6, %ymm15, %ymm0
        rorxq $63, %rbx, %r8
        vpxor %ymm2, %ymm14, %ymm2
        vpxor %ymm10, %ymm13, %ymm13
        xorq %rdi, %r8
        vpandn %ymm9, %ymm10, %ymm6
        rorxq $63, %rcx, %r9
        vpaddq %ymm0, %ymm0, %ymm10
        vpsrlq $63, %ymm0, %ymm9
        xorq %rax, %r9
        vpxor 320(%rsp), %ymm3, %ymm3
        rorxq $63, %rdx, %r10
        vpxor %ymm2, %ymm13, %ymm2
        vpxor %ymm6, %ymm11, %ymm6
        xorq %rbx, %r10
        vpor %ymm9, %ymm10, %ymm11
        rorxq $63, %rdi, %r11
        vpxor 256(%rsp), %ymm3, %ymm3
        xorq %rcx, %r11
        vpaddq %ymm2, %ymm2, %ymm9
        vpxor %ymm8, %ymm11, %ymm10
        rorxq $63, %rax, %r12
        vpsrlq $63, %ymm2, %ymm11
        xorq %rdx, %r12
        vpxor %ymm7, %ymm3, %ymm3
        vpor %ymm11, %ymm9, %ymm11
        movq -96(%r15), %rax
        vpsrlq $63, %ymm3, %ymm9
        xorq %r8, %rax
        vpxor %ymm0, %ymm11, %ymm11
        vpaddq %ymm3, %ymm3, %ymm0
        movq -48(%r15), %rbx
        vpxor %ymm1, %ymm6, %ymm1
        xorq %r9, %rbx
        vpor %ymm0, %ymm9, %ymm9
        vpaddq %ymm1, %ymm1, %ymm0
        rorxq $20, %rbx, %rbx
        vpxor %ymm2, %ymm9, %ymm9
        movq 0(%r15), %rcx
        vpsrlq $63, %ymm1, %ymm2
        xorq %r10, %rcx
        vpor %ymm0, %ymm2, %ymm0
        vpsrlq $63, %ymm8, %ymm2
        rorxq $21, %rcx, %rcx
        vpxor %ymm0, %ymm3, %ymm0
        movq 48(%r15), %rdx
        vpaddq %ymm8, %ymm8, %ymm3
        vpor %ymm2, %ymm3, %ymm2
        xorq %r11, %rdx
        vpxor %ymm1, %ymm2, %ymm8
        rorxq $43, %rdx, %rdx
        vpxor %ymm0, %ymm12, %ymm3
        vpxor %ymm6, %ymm11, %ymm6
        movq 96(%r15), %rdi
        vpsrlq $63, %ymm3, %ymm12
        xorq %r12, %rdi
        vpaddq %ymm3, %ymm3, %ymm3
        rorxq $50, %rdi, %rdi
        vpxor %ymm4, %ymm10, %ymm2
        vpxor 0(%rsp), %ymm8, %ymm4
        andnq %rcx, %rbx, %rbp
        vpor %ymm3, %ymm12, %ymm3
        xorq %rax, %rbp
        vpsrlq $6, %ymm6, %ymm12
        vpsllq $58, %ymm6, %ymm6
        xorq 352(%rsi), %rbp
        vpor %ymm6, %ymm12, %ymm6
        movq %rbp, -96(%r14)
        vpsrlq $20, %ymm4, %ymm12
        vpsllq $44, %ymm4, %ymm4
        andnq %rdx, %rcx, %r13
        vpor %ymm4, %ymm12, %ymm12
        xorq %rbx, %r13
        vpxor 32(%rsp), %ymm9, %ymm1
        movq %r13, -88(%r14)
        vpandn %ymm12, %ymm6, %ymm4
        vpxor %ymm3, %ymm4, %ymm4
        andnq %rdi, %rdx, %rbp
        vmovdqa %ymm4, 704(%rsp)
        xorq %rcx, %rbp
        vpshufb 1376(%rsp), %ymm1, %ymm4
        vpandn %ymm4, %ymm12, %ymm1
        movq %rbp, -80(%r14)
        vpxor %ymm1, %ymm6, %ymm1
        andnq %rax, %rdi, %r13
        vpandn %ymm6, %ymm3, %ymm6
        vmovdqa %ymm1, 736(%rsp)
        xorq %rdx, %r13
        vpsrlq $41, %ymm2, %ymm1
        movq %r13, -72(%r14)
        vpsllq $23, %ymm2, %ymm2
        vpor %ymm1, %ymm2, %ymm1
        andnq %rbx, %rax, %rbp
        vpandn %ymm1, %ymm4, %ymm2
        xorq %rdi, %rbp
        vpxor %ymm1, %ymm6, %ymm6
        movq %rbp, -64(%r14)
        vpxor %ymm2, %ymm12, %ymm12
        vpandn %ymm3, %ymm1, %ymm2
        movq -72(%r15), %rax
        vmovdqa %ymm6, 672(%rsp)
        xorq %r11, %rax
        vpxor %ymm8, %ymm14, %ymm6
        vpxor 160(%rsp), %ymm9, %ymm1
        rorxq $36, %rax, %rax
        vpxor %ymm4, %ymm2, %ymm2
        movq -24(%r15), %rbx
        vpsrlq $17, %ymm6, %ymm4
        vpsllq $47, %ymm6, %ymm6
        xorq %r12, %rbx
        vpor %ymm4, %ymm6, %ymm6
        rorxq $44, %rbx, %rbx
        vpsrlq $39, %ymm1, %ymm4
        movq -16(%r15), %rcx
        vpsllq $25, %ymm1, %ymm1
        vpxor %ymm7, %ymm10, %ymm3
        xorq %r8, %rcx
        vpor %ymm1, %ymm4, %ymm4
        rorxq $61, %rcx, %rcx
        vpxor 128(%rsp), %ymm11, %ymm7
        vpandn %ymm4, %ymm6, %ymm1
        movq 32(%r15), %rdx
        vmovdqa %ymm2, 640(%rsp)
        xorq %r9, %rdx
        vpxor %ymm1, %ymm7, %ymm1
        vmovdqa %ymm1, 800(%rsp)
        rorxq $19, %rdx, %rdx
        vpxor %ymm1, %ymm2, %ymm2
        movq 80(%r15), %rdi
        vpsrlq $23, %ymm3, %ymm1
        xorq %r10, %rdi
        vpsllq $41, %ymm3, %ymm3
        vpxor 96(%rsp), %ymm0, %ymm14
        rorxq $3, %rdi, %rdi
        vpor %ymm1, %ymm3, %ymm1
        andnq %rcx, %rbx, %rbp
        vpandn %ymm1, %ymm4, %ymm3
        vpshufb 1312(%rsp), %ymm14, %ymm14
        xorq %rax, %rbp
        vpxor %ymm6, %ymm3, %ymm3
        movq %rbp, -56(%r14)
        vpandn %ymm6, %ymm7, %ymm6
        vpxor 320(%rsi), %ymm12, %ymm12
        andnq %rdx, %rcx, %r13
        vmovdqa %ymm3, 832(%rsp)
        xorq %rbx, %r13
        vpandn %ymm14, %ymm1, %ymm3
        vpxor %ymm6, %ymm14, %ymm6
        movq %r13, -48(%r14)
        vpxor %ymm4, %ymm3, %ymm4
        andnq %rdi, %rdx, %rbp
        vpandn %ymm7, %ymm14, %ymm3
        xorq %rcx, %rbp
        vmovdqa %ymm6, 768(%rsp)
        vpxor %ymm6, %ymm12, %ymm7
        movq %rbp, -40(%r14)
        vpxor %ymm0, %ymm15, %ymm6
        andnq %rax, %rdi, %r13
        vpxor 192(%rsp), %ymm11, %ymm15
        vpxor %ymm5, %ymm9, %ymm14
        xorq %rdx, %r13
        vpsrlq $28, %ymm6, %ymm5
        movq %r13, -32(%r14)
        vpsllq $36, %ymm6, %ymm6
        vpxor %ymm1, %ymm3, %ymm3
        andnq %rbx, %rax, %rbp
        vpxor 224(%rsp), %ymm8, %ymm1
        xorq %rdi, %rbp
        vpor %ymm5, %ymm6, %ymm6
        movq %rbp, -24(%r14)
        vpsrlq $57, %ymm15, %ymm5
        vpsllq $7, %ymm15, %ymm15
        movq -88(%r15), %rax
        vmovdqa %ymm12, 608(%rsp)
        xorq %r9, %rax
        vpxor 256(%rsp), %ymm10, %ymm12
        vpor %ymm5, %ymm15, %ymm15
        rorxq $63, %rax, %rax
        vpshufb 1344(%rsp), %ymm1, %ymm5
        movq -40(%r15), %rbx
        vpsrlq $10, %ymm14, %ymm1
        vpsllq $54, %ymm14, %ymm14
        xorq %r10, %rbx
        vpor %ymm1, %ymm14, %ymm1
        rorxq $58, %rbx, %rbx
        vpsrlq $5, %ymm12, %ymm14
        movq 8(%r15), %rcx
        vpsllq $59, %ymm12, %ymm12
        vpor %ymm12, %ymm14, %ymm12
        xorq %r11, %rcx
        vpandn %ymm5, %ymm15, %ymm14
        rorxq $39, %rcx, %rcx
        vmovdqa %ymm3, 896(%rsp)
        vpxor %ymm6, %ymm14, %ymm14
        movq 56(%r15), %rdx
        vmovdqa %ymm14, 1216(%rsp)
        xorq %r12, %rdx
        vpxor %ymm3, %ymm14, %ymm14
        vpandn %ymm1, %ymm5, %ymm3
        rorxq $56, %rdx, %rdx
        vpxor %ymm3, %ymm15, %ymm3
        movq 64(%r15), %rdi
        vpxor %ymm3, %ymm7, %ymm7
        xorq %r8, %rdi
        vmovdqa %ymm3, 1088(%rsp)
        vpandn %ymm12, %ymm1, %ymm3
        rorxq $46, %rdi, %rdi
        vpxor %ymm5, %ymm3, %ymm5
        andnq %rcx, %rbx, %rbp
        vpandn %ymm6, %ymm12, %ymm3
        vpxor %ymm1, %ymm3, %ymm1
        xorq %rax, %rbp
        vmovdqa %ymm1, 1152(%rsp)
        movq %rbp, -16(%r14)
        vpandn %ymm15, %ymm6, %ymm1
        vpxor 384(%rsp), %ymm11, %ymm6
        andnq %rdx, %rcx, %r13
        vpxor %ymm1, %ymm12, %ymm12
        xorq %rbx, %r13
        vpxor %ymm13, %ymm8, %ymm1
        vpsrlq $12, %ymm6, %ymm13
        movq %r13, -8(%r14)
        vpsllq $52, %ymm6, %ymm6
        andnq %rdi, %rdx, %rbp
        vpxor 288(%rsp), %ymm9, %ymm15
        xorq %rcx, %rbp
        vpor %ymm6, %ymm13, %ymm13
        vpsrlq $2, %ymm1, %ymm6
        movq %rbp, 0(%r14)
        vpsllq $62, %ymm1, %ymm1
        andnq %rax, %rdi, %r13
        vpxor %ymm5, %ymm2, %ymm2
        vmovdqa %ymm5, 1120(%rsp)
        xorq %rdx, %r13
        vpxor 320(%rsp), %ymm10, %ymm5
        movq %r13, 8(%r14)
        vpor %ymm1, %ymm6, %ymm6
        vpsrlq $19, %ymm15, %ymm1
        andnq %rbx, %rax, %rbp
        vpsllq $45, %ymm15, %ymm15
        xorq %rdi, %rbp
        vmovdqa %ymm4, 864(%rsp)
        movq %rbp, 16(%r14)
        vpxor %ymm4, %ymm12, %ymm3
        vpxor 352(%rsp), %ymm0, %ymm4
        movq -64(%r15), %rax
        vpor %ymm1, %ymm15, %ymm1
        xorq %r12, %rax
        vpsrlq $14, %ymm5, %ymm15
        vpsllq $50, %ymm5, %ymm5
        rorxq $37, %rax, %rax
        vpor %ymm5, %ymm15, %ymm5
        movq -56(%r15), %rbx
        vpsrlq $59, %ymm4, %ymm15
        vpsllq $5, %ymm4, %ymm4
        xorq %r8, %rbx
        vpor %ymm4, %ymm15, %ymm4
        rorxq $28, %rbx, %rbx
        vpandn %ymm1, %ymm6, %ymm15
        movq -8(%r15), %rcx
        vpxor %ymm13, %ymm15, %ymm15
        vmovdqa %ymm15, 1024(%rsp)
        xorq %r9, %rcx
        vpxor %ymm3, %ymm15, %ymm15
        rorxq $54, %rcx, %rcx
        vpandn %ymm5, %ymm1, %ymm3
        vpxor %ymm6, %ymm3, %ymm3
        movq 40(%r15), %rdx
        vmovdqa %ymm3, 1056(%rsp)
        xorq %r10, %rdx
        vpxor %ymm3, %ymm14, %ymm3
        vpandn %ymm4, %ymm5, %ymm14
        rorxq $49, %rdx, %rdx
        vpxor %ymm1, %ymm14, %ymm14
        movq 88(%r15), %rdi
        vpandn %ymm13, %ymm4, %ymm1
        vpxor %ymm1, %ymm5, %ymm5
        xorq %r11, %rdi
        vpxor %ymm5, %ymm2, %ymm1
        rorxq $8, %rdi, %rdi
        vpandn %ymm6, %ymm13, %ymm2
        andnq %rcx, %rbx, %rbp
        vpxor 448(%rsp), %ymm10, %ymm10
        vpxor %ymm4, %ymm2, %ymm4
        xorq %rax, %rbp
        vpxor 480(%rsp), %ymm0, %ymm0
        movq %rbp, 24(%r14)
        vpxor 672(%rsp), %ymm4, %ymm13
        vpxor 704(%rsp), %ymm15, %ymm2
        andnq %rdx, %rcx, %r13
        vpxor 832(%rsp), %ymm13, %ymm15
        xorq %rbx, %r13
        vpxor 512(%rsp), %ymm11, %ymm13
        vpsrlq $22, %ymm10, %ymm11
        movq %r13, 32(%r14)
        vpsllq $42, %ymm10, %ymm10
        andnq %rdi, %rdx, %rbp
        vpxor 576(%rsp), %ymm9, %ymm9
        xorq %rcx, %rbp
        vpxor 544(%rsp), %ymm8, %ymm6
        vpsllq $35, %ymm0, %ymm8
        movq %rbp, 40(%r14)
        vpor %ymm11, %ymm10, %ymm11
        andnq %rax, %rdi, %r13
        vpsrlq $29, %ymm0, %ymm10
        vpsrlq $45, %ymm13, %ymm0
        xorq %rdx, %r13
        vpsllq $19, %ymm13, %ymm13
        movq %r13, 48(%r14)
        vpor %ymm10, %ymm8, %ymm8
        vpsrlq $43, %ymm6, %ymm10
        andnq %rbx, %rax, %rbp
        vpsllq $21, %ymm6, %ymm6
        xorq %rdi, %rbp
        vpor %ymm0, %ymm13, %ymm0
        movq %rbp, 56(%r14)
        vpsrlq $18, %ymm9, %ymm13
        vpsllq $46, %ymm9, %ymm9
        movq -80(%r15), %rax
        vpor %ymm6, %ymm10, %ymm6
        xorq %r10, %rax
        vpor %ymm13, %ymm9, %ymm10
        vpandn %ymm0, %ymm8, %ymm13
        rorxq $2, %rax, %rax
        vpxor %ymm7, %ymm14, %ymm7
        movq -32(%r15), %rbx
        vpxor %ymm11, %ymm13, %ymm13
        vpxor %ymm7, %ymm13, %ymm9
        xorq %r11, %rbx
        vpandn %ymm6, %ymm0, %ymm7
        rorxq $9, %rbx, %rbx
        vpxor %ymm7, %ymm8, %ymm7
        vpxor 1152(%rsp), %ymm15, %ymm15
        movq 16(%r15), %rcx
        vpxor %ymm1, %ymm7, %ymm1
        xorq %r12, %rcx
        vmovdqa %ymm7, 1280(%rsp)
        rorxq $25, %rcx, %rcx
        vpandn %ymm10, %ymm6, %ymm7
        vpxor %ymm0, %ymm7, %ymm7
        movq 24(%r15), %rdx
        vpxor %ymm7, %ymm15, %ymm0
        xorq %r8, %rdx
        vpandn %ymm11, %ymm10, %ymm15
        vpandn %ymm8, %ymm11, %ymm11
        rorxq $23, %rdx, %rdx
        vpxor %ymm6, %ymm15, %ymm15
        movq 72(%r15), %rdi
        vpxor 736(%rsp), %ymm3, %ymm3
        vpxor %ymm10, %ymm11, %ymm6
        xorq %r9, %rdi
        vpxor %ymm2, %ymm15, %ymm2
        rorxq $62, %rdi, %rdi
        vpxor %ymm6, %ymm3, %ymm8
        andnq %rcx, %rbx, %rbp
        vpaddq %ymm2, %ymm2, %ymm10
        vpsrlq $63, %ymm2, %ymm3
        xorq %rax, %rbp
        vpsrlq $63, %ymm9, %ymm11
        movq %rbp, 64(%r14)
        vpor %ymm3, %ymm10, %ymm3
        vpxor %ymm1, %ymm3, %ymm10
        andnq %rdx, %rcx, %r13
        vpaddq %ymm9, %ymm9, %ymm3
        xorq %rbx, %r13
        vpor %ymm3, %ymm11, %ymm3
        vpxor %ymm2, %ymm3, %ymm11
        movq %r13, 72(%r14)
        vpsrlq $63, %ymm0, %ymm3
        andnq %rdi, %rdx, %rbp
        vpaddq %ymm0, %ymm0, %ymm2
        xorq %rcx, %rbp
        vpor %ymm3, %ymm2, %ymm3
        vpsrlq $63, %ymm8, %ymm2
        movq %rbp, 80(%r14)
        vpxor %ymm3, %ymm9, %ymm9
        andnq %rax, %rdi, %r13
        vpaddq %ymm8, %ymm8, %ymm3
        vpor %ymm2, %ymm3, %ymm2
        xorq %rdx, %r13
        vpxor %ymm0, %ymm2, %ymm0
        movq %r13, 88(%r14)
        vpsrlq $63, %ymm1, %ymm2
        vpaddq %ymm1, %ymm1, %ymm1
        andnq %rbx, %rax, %rbp
        vpor %ymm1, %ymm2, %ymm1
        xorq %rdi, %rbp
        vpxor %ymm1, %ymm8, %ymm8
        movq %rbp, 96(%r14)
        addq $384, %rsi
        cmpq 1680(%rsp), %rsi
        jne Lp_kw18
        vzeroupper
        movq 1664(%rsp), %rsp
        popq %r15
        popq %r14
        popq %r13
        popq %r12
        popq %rbp
        popq %rbx
        retq
.balign 16
.global kw24
kw24:
        pushq %rbx
        pushq %rbp
        pushq %r12
        pushq %r13
        pushq %r14
        pushq %r15
        movq %rsp, %rax
        andq $-32, %rsp
        subq $1696, %rsp
        movq %rax, 1664(%rsp)
        movq %rdi, 1672(%rsp)
        leaq 1152(%rsi), %rax
        movq %rax, 1680(%rsp)
        vmovdqa 0(%rdx), %ymm0
        vmovdqa %ymm0, 1312(%rsp)
        vmovdqa 32(%rdx), %ymm0
        vmovdqa %ymm0, 1344(%rsp)
        vmovdqa 64(%rdx), %ymm0
        vmovdqa %ymm0, 1376(%rsp)
        vmovdqa 96(%rdx), %ymm0
        vmovdqa %ymm0, 1408(%rsp)
        leaq 96(%rcx), %r14
        leaq 1536(%rsp), %r15
        vmovdqa 0(%rdi), %ymm12
        vmovdqa 32(%rdi), %ymm13
        vmovdqa 64(%rdi), %ymm1
        vmovdqa 96(%rdi), %ymm2
        vmovdqa 128(%rdi), %ymm3
        vmovdqa 160(%rdi), %ymm8
        vmovdqa 192(%rdi), %ymm9
        vmovdqa 224(%rdi), %ymm10
        vmovdqa 256(%rdi), %ymm11
        vmovdqa 288(%rdi), %ymm0
        vmovdqa 320(%rdi), %ymm14
        vmovdqa 512(%rdi), %ymm6
        vmovdqa %ymm12, 608(%rsp)
        vmovdqa %ymm13, 640(%rsp)
        vmovdqa %ymm1, 672(%rsp)
        vmovdqa %ymm2, 704(%rsp)
        vmovdqa %ymm3, 736(%rsp)
        vmovdqa %ymm8, 768(%rsp)
        vmovdqa %ymm9, 800(%rsp)
        vmovdqa %ymm10, 832(%rsp)
        vmovdqa %ymm11, 864(%rsp)
        vmovdqa %ymm0, 896(%rsp)
        vmovdqa %ymm6, 1120(%rsp)
        vpxor %ymm8, %ymm12, %ymm12
        vpxor %ymm9, %ymm13, %ymm13
        vpxor %ymm10, %ymm1, %ymm1
        vpxor %ymm11, %ymm2, %ymm2
        vpxor %ymm0, %ymm3, %ymm3
        vpxor %ymm14, %ymm12, %ymm12
        vpxor %ymm6, %ymm13, %ymm13
        vpxor %ymm7, %ymm7, %ymm7
        vpxor %ymm15, %ymm15, %ymm15
        vpxor %ymm6, %ymm6, %ymm6
        vpxor %ymm5, %ymm5, %ymm5
        vpxor %ymm4, %ymm4, %ymm4
        vmovdqa %ymm7, 1024(%rsp)
        vmovdqa %ymm7, 1056(%rsp)
        vmovdqa %ymm7, 1088(%rsp)
        vmovdqa %ymm7, 1152(%rsp)
        vmovdqa %ymm7, 1216(%rsp)
        vmovdqa %ymm7, 1280(%rsp)
        vpsrlq $63, %ymm13, %ymm11
        vpaddq %ymm13, %ymm13, %ymm8
        vpaddq %ymm2, %ymm2, %ymm10
        vpaddq %ymm1, %ymm1, %ymm9
        vpaddq %ymm3, %ymm3, %ymm0
        vpor %ymm11, %ymm8, %ymm8
        vpsrlq $63, %ymm1, %ymm11
        vpor %ymm11, %ymm9, %ymm9
        vpsrlq $63, %ymm2, %ymm11
        vpxor %ymm12, %ymm9, %ymm9
        vpxor %ymm3, %ymm8, %ymm8
        vpor %ymm11, %ymm10, %ymm10
        vpsrlq $63, %ymm3, %ymm11
        vpor %ymm0, %ymm11, %ymm0
        vpsrlq $63, %ymm12, %ymm11
        vpaddq %ymm12, %ymm12, %ymm12
        vpxor %ymm13, %ymm10, %ymm10
        vpor %ymm11, %ymm12, %ymm11
        vpxor %ymm2, %ymm11, %ymm11
        vpxor %ymm1, %ymm0, %ymm0
        vpxor %ymm12, %ymm12, %ymm12
        vpxor %ymm13, %ymm13, %ymm13
Lp_kw24:
        vpxor %ymm0, %ymm12, %ymm1
        vpxor %ymm6, %ymm11, %ymm3
        movq -96(%r14), %rax
        vpxor %ymm4, %ymm10, %ymm6
        movq -88(%r14), %rbx
        vpsrlq $7, %ymm1, %ymm4
        movq -80(%r14), %rcx
        vpsllq $57, %ymm1, %ymm1
        movq -72(%r14), %rdx
        vpxor 608(%rsp), %ymm8, %ymm2
        movq -64(%r14), %rdi
        vpor %ymm1, %ymm4, %ymm1
        xorq -56(%r14), %rax
        vpsrlq $14, %ymm3, %ymm4
        xorq -48(%r14), %rbx
        vpsllq $50, %ymm3, %ymm3
        xorq -40(%r14), %rcx
        vpor %ymm4, %ymm3, %ymm3
        xorq -32(%r14), %rdx
        vpsrlq $28, %ymm2, %ymm4
        xorq -24(%r14), %rdi
        vpsllq $36, %ymm2, %ymm2
        xorq -16(%r14), %rax
        vpor %ymm4, %ymm2, %ymm2
        xorq -8(%r14), %rbx
        vpxor 800(%rsp), %ymm9, %ymm12
        xorq 0(%r14), %rcx
        vpandn %ymm2, %ymm3, %ymm4
        vpxor %ymm1, %ymm4, %ymm4
        xorq 8(%r14), %rdx
        vmovdqa %ymm4, 96(%rsp)
        xorq 16(%r14), %rdi
        vpshufb 1344(%rsp), %ymm12, %ymm4
        xorq 24(%r14), %rax
        vpandn %ymm4, %ymm2, %ymm12
        xorq 32(%r14), %rbx
        vpxor %ymm3, %ymm12, %ymm12
        xorq 40(%r14), %rcx
        vmovdqa %ymm12, 192(%rsp)
        xorq 48(%r14), %rdx
        vpsrlq $49, %ymm6, %ymm12
        xorq 56(%r14), %rdi
        vpsllq $15, %ymm6, %ymm6
        xorq 64(%r14), %rax
        vpor %ymm6, %ymm12, %ymm6
        xorq 72(%r14), %rbx
        vpandn %ymm6, %ymm4, %ymm12
        xorq 80(%r14), %rcx
        vpxor %ymm2, %ymm12, %ymm2
        xorq 88(%r14), %rdx
        vpxor 0(%rsi), %ymm2, %ymm12
        xorq 96(%r14), %rdi
        vpandn %ymm1, %ymm6, %ymm2
        rorxq $63, %rbx, %r8
        vpandn %ymm3, %ymm1, %ymm1
        vpxor %ymm4, %ymm2, %ymm2
        xorq %rdi, %r8
        vpxor 896(%rsp), %ymm11, %ymm4
        rorxq $63, %rcx, %r9
        vpxor %ymm1, %ymm6, %ymm3
        xorq %rax, %r9
        vpxor %ymm8, %ymm14, %ymm1
        rorxq $63, %rdx, %r10
        vpxor %ymm7, %ymm10, %ymm6
        xorq %rbx, %r10
        vpxor 1120(%rsp), %ymm9, %ymm7
        rorxq $63, %rdi, %r11
        vmovdqa %ymm3, 448(%rsp)
        xorq %rcx, %r11
        vpshufb 1408(%rsp), %ymm4, %ymm3
        rorxq $63, %rax, %r12
        vpsrlq $25, %ymm1, %ymm4
        xorq %rdx, %r12
        vpsllq $39, %ymm1, %ymm1
        movq -96(%r14), %rax
        vpor %ymm1, %ymm4, %ymm1
        xorq %r8, %rax
        vpsrlq $47, %ymm7, %ymm4
        movq -48(%r14), %rbx
        vpsllq $17, %ymm7, %ymm7
        xorq %r9, %rbx
        vpor %ymm4, %ymm7, %ymm7
        vpandn %ymm7, %ymm1, %ymm4
        rorxq $20, %rbx, %rbx
        vmovdqa %ymm2, 288(%rsp)
        movq 0(%r14), %rcx
        vpxor %ymm4, %ymm3, %ymm4
        xorq %r10, %rcx
        vmovdqa %ymm4, 32(%rsp)
        rorxq $21, %rcx, %rcx
        vpxor %ymm4, %ymm2, %ymm4
        movq 48(%r14), %rdx
        vpsrlq $31, %ymm6, %ymm2
        xorq %r11, %rdx
        vpsllq $33, %ymm6, %ymm6
        rorxq $43, %rdx, %rdx
        vpor %ymm2, %ymm6, %ymm2
        movq 96(%r14), %rdi
        vpxor 704(%rsp), %ymm0, %ymm6
        xorq %r12, %rdi
        vpandn %ymm2, %ymm7, %ymm14
        rorxq $50, %rdi, %rdi
        vpxor %ymm1, %ymm14, %ymm14
        andnq %rcx, %rbx, %rbp
        vmovdqa %ymm14, 320(%rsp)
        xorq %rax, %rbp
        vpandn %ymm6, %ymm2, %ymm14
        xorq 64(%rsi), %rbp
        vpxor %ymm7, %ymm14, %ymm14
        vpandn %ymm3, %ymm6, %ymm7
        movq %rbp, -96(%r15)
        vpandn %ymm1, %ymm3, %ymm3
        andnq %rdx, %rcx, %r13
        vmovdqa %ymm12, 0(%rsp)
        xorq %rbx, %r13
        vpxor %ymm6, %ymm3, %ymm1
        movq %r13, -88(%r15)
        vpxor %ymm0, %ymm15, %ymm3
        andnq %rdi, %rdx, %rbp
        vmovdqa %ymm1, 224(%rsp)
        xorq %rcx, %rbp
        vpxor %ymm1, %ymm12, %ymm6
        movq %rbp, -80(%r15)
        vpxor 736(%rsp), %ymm11, %ymm1
        andnq %rax, %rdi, %r13
        vpsrlq $36, %ymm3, %ymm12
        xorq %rdx, %r13
        vpsllq $28, %ymm3, %ymm3
        movq %r13, -72(%r15)
        vpxor %ymm5, %ymm9, %ymm15
        andnq %rbx, %rax, %rbp
        vpor %ymm3, %ymm12, %ymm12
        xorq %rdi, %rbp
        vpsrlq $1, %ymm1, %ymm3
        movq %rbp, -64(%r15)
        vpsllq $63, %ymm1, %ymm1
        movq -72(%r14), %rax
        vpxor %ymm2, %ymm7, %ymm2
        vpxor 768(%rsp), %ymm8, %ymm7
        xorq %r11, %rax
        vpxor 1152(%rsp), %ymm10, %ymm5
        rorxq $36, %rax, %rax
        vpor %ymm1, %ymm3, %ymm3
        movq -24(%r14), %rbx
        vpsrlq $18, %ymm15, %ymm1
        xorq %r12, %rbx
        vpsllq $46, %ymm15, %ymm15
        rorxq $44, %rbx, %rbx
        vpshufb 1312(%rsp), %ymm7, %ymm7
        movq -16(%r14), %rcx
        vpor %ymm1, %ymm15, %ymm1
        xorq %r8, %rcx
        vpsrlq $13, %ymm5, %ymm15
        rorxq $61, %rcx, %rcx
        vpsllq $51, %ymm5, %ymm5
        movq 32(%r14), %rdx
        vpor %ymm5, %ymm15, %ymm5
        xorq %r9, %rdx
        vpandn %ymm7, %ymm3, %ymm15
        rorxq $19, %rdx, %rdx
        vmovdqa %ymm2, 128(%rsp)
        movq 80(%r14), %rdi
        vpxor %ymm12, %ymm15, %ymm15
        xorq %r10, %rdi
        vmovdqa %ymm15, 384(%rsp)
        vpxor %ymm2, %ymm15, %ymm15
        rorxq $3, %rdi, %rdi
        vpandn %ymm1, %ymm7, %ymm2
        andnq %rcx, %rbx, %rbp
        vpxor %ymm2, %ymm3, %ymm2
        xorq %rax, %rbp
        vmovdqa %ymm2, 544(%rsp)
        movq %rbp, -56(%r15)
        vpxor %ymm2, %ymm6, %ymm2
        andnq %rdx, %rcx, %r13
        vpandn %ymm5, %ymm1, %ymm6
        xorq %rbx, %r13
        vpxor %ymm7, %ymm6, %ymm6
        movq %r13, -48(%r15)
        vpandn %ymm12, %ymm5, %ymm7
        andnq %rdi, %rdx, %rbp
        vpxor %ymm1, %ymm7, %ymm7
        xorq %rcx, %rbp
        vpandn %ymm3, %ymm12, %ymm1
        movq %rbp, -40(%r15)
        vmovdqa %ymm14, 480(%rsp)
        andnq %rax, %rdi, %r13
        vpxor %ymm1, %ymm5, %ymm12
        xorq %rdx, %r13
        vpxor %ymm12, %ymm14, %ymm3
        movq %r13, -32(%r15)
        vpxor %ymm13, %ymm8, %ymm14
        vpxor 1216(%rsp), %ymm11, %ymm13
        andnq %rbx, %rax, %rbp
        vpxor 640(%rsp), %ymm9, %ymm5
        xorq %rdi, %rbp
        vpsrlq $20, %ymm13, %ymm1
        movq %rbp, -24(%r15)
        vpsllq $44, %ymm13, %ymm13
        movq -88(%r14), %rax
        vmovdqa %ymm7, 256(%rsp)
        xorq %r9, %rax
        vpor %ymm1, %ymm13, %ymm13
        rorxq $63, %rax, %rax
        vpsrlq $10, %ymm14, %ymm1
        movq -40(%r14), %rbx
        vpsllq $54, %ymm14, %ymm14
        xorq %r10, %rbx
        vpxor 832(%rsp), %ymm10, %ymm7
        rorxq $58, %rbx, %rbx
        vpor %ymm1, %ymm14, %ymm1
        movq 8(%r14), %rcx
        vpsrlq $27, %ymm5, %ymm14
        xorq %r11, %rcx
        vpsllq $37, %ymm5, %ymm5
        rorxq $39, %rcx, %rcx
        vmovdqa %ymm6, 160(%rsp)
        movq 56(%r14), %rdx
        vpxor %ymm6, %ymm4, %ymm6
        vpxor 1024(%rsp), %ymm0, %ymm4
        xorq %r12, %rdx
        vpor %ymm5, %ymm14, %ymm5
        rorxq $56, %rdx, %rdx
        vpsrlq $22, %ymm7, %ymm14
        movq 64(%r14), %rdi
        vpsllq $42, %ymm7, %ymm7
        xorq %r8, %rdi
        vpor %ymm7, %ymm14, %ymm7
        rorxq $46, %rdi, %rdi
        vpsrlq $3, %ymm4, %ymm14
        andnq %rcx, %rbx, %rbp
        vpsllq $61, %ymm4, %ymm4
        xorq %rax, %rbp
        vpor %ymm4, %ymm14, %ymm4
        movq %rbp, -16(%r15)
        vpandn %ymm5, %ymm1, %ymm14
        andnq %rdx, %rcx, %r13
        vpxor %ymm13, %ymm14, %ymm14
        xorq %rbx, %r13
        vmovdqa %ymm14, 352(%rsp)
        movq %r13, -8(%r15)
        vpxor %ymm3, %ymm14, %ymm3
        andnq %rdi, %rdx, %rbp
        vpandn %ymm7, %ymm5, %ymm14
        xorq %rcx, %rbp
        vpxor %ymm1, %ymm14, %ymm14
        vpxor 672(%rsp), %ymm10, %ymm10
        movq %rbp, 0(%r15)
        vmovdqa %ymm14, 512(%rsp)
        andnq %rax, %rdi, %r13
        vpxor %ymm14, %ymm15, %ymm15
        xorq %rdx, %r13
        vpandn %ymm4, %ymm7, %ymm14
        movq %r13, 8(%r15)
        vpxor 864(%rsp), %ymm0, %ymm0
        andnq %rbx, %rax, %rbp
        vpxor %ymm5, %ymm14, %ymm14
        xorq %rdi, %rbp
        vpandn %ymm13, %ymm4, %ymm5
        movq %rbp, 16(%r15)
        vpandn %ymm1, %ymm13, %ymm13
        movq -64(%r14), %rax
        vpxor 192(%rsp), %ymm15, %ymm1
        xorq %r12, %rax
        vpxor 1056(%rsp), %ymm11, %ymm15
        rorxq $37, %rax, %rax
        vpxor 1088(%rsp), %ymm8, %ymm11
        movq -56(%r14), %rbx
        vpsllq $34, %ymm10, %ymm8
        xorq %r8, %rbx
        vpxor %ymm4, %ymm13, %ymm4
        rorxq $28, %rbx, %rbx
        vpxor 1280(%rsp), %ymm9, %ymm13
        movq -8(%r14), %rcx
        vpsrlq $30, %ymm10, %ymm9
        vpor %ymm9, %ymm8, %ymm10
        xorq %r9, %rcx
        vpsrlq $37, %ymm0, %ymm8
        rorxq $54, %rcx, %rcx
        vpsllq $27, %ymm0, %ymm0
        movq 40(%r14), %rdx
        vpor %ymm0, %ymm8, %ymm9
        xorq %r10, %rdx
        vpsllq $11, %ymm15, %ymm8
        rorxq $49, %rdx, %rdx
        vpsrlq $53, %ymm15, %ymm0
        movq 88(%r14), %rdi
        vpor %ymm0, %ymm8, %ymm15
        xorq %r11, %rdi
        vpsrlq $51, %ymm11, %ymm8
        rorxq $8, %rdi, %rdi
        vpsllq $13, %ymm11, %ymm0
        andnq %rcx, %rbx, %rbp
        vpxor %ymm7, %ymm5, %ymm5
        xorq %rax, %rbp
        vpor %ymm0, %ymm8, %ymm0
        movq %rbp, 24(%r15)
        vpsrlq $26, %ymm13, %ymm8
        andnq %rdx, %rcx, %r13
        vpsllq $38, %ymm13, %ymm13
        xorq %rbx, %r13
        vpxor %ymm5, %ymm6, %ymm7
        vpor %ymm8, %ymm13, %ymm11
        movq %r13, 32(%r15)
        vpandn %ymm0, %ymm15, %ymm8
        andnq %rdi, %rdx, %rbp
        vpxor %ymm9, %ymm8, %ymm8
        xorq %rcx, %rbp
        vpandn %ymm15, %ymm9, %ymm13
        movq %rbp, 40(%r15)
        vmovdqa %ymm8, 576(%rsp)
        andnq %rax, %rdi, %r13
        vpxor %ymm7, %ymm8, %ymm8
        xorq %rdx, %r13
        vpandn %ymm11, %ymm0, %ymm7
        movq %r13, 48(%r15)
        vpxor 96(%rsp), %ymm3, %ymm6
        andnq %rbx, %rax, %rbp
        vpxor %ymm7, %ymm15, %ymm7
        xorq %rdi, %rbp
        vpandn %ymm10, %ymm11, %ymm15
        movq %rbp, 56(%r15)
        vpxor %ymm0, %ymm15, %ymm15
        movq -80(%r14), %rax
        vpxor 448(%rsp), %ymm4, %ymm3
        xorq %r10, %rax
        vpxor %ymm6, %ymm15, %ymm0
        rorxq $2, %rax, %rax
        vpxor %ymm2, %ymm14, %ymm2
        vpxor %ymm10, %ymm13, %ymm13
        movq -32(%r14), %rbx
        vpandn %ymm9, %ymm10, %ymm6
        xorq %r11, %rbx
        vpaddq %ymm0, %ymm0, %ymm10
        rorxq $9, %rbx, %rbx
        vpsrlq $63, %ymm0, %ymm9
        movq 16(%r14), %rcx
        vpxor 320(%rsp), %ymm3, %ymm3
        xorq %r12, %rcx
        vpxor %ymm2, %ymm13, %ymm2
        rorxq $25, %rcx, %rcx
        vpxor %ymm6, %ymm11, %ymm6
        movq 24(%r14), %rdx
        vpor %ymm9, %ymm10, %ymm11
        xorq %r8, %rdx
        vpxor 256(%rsp), %ymm3, %ymm3
        rorxq $23, %rdx, %rdx
        vpaddq %ymm2, %ymm2, %ymm9
        movq 72(%r14), %rdi
        vpxor %ymm8, %ymm11, %ymm10
        xorq %r9, %rdi
        vpsrlq $63, %ymm2, %ymm11
        rorxq $62, %rdi, %rdi
        vpxor %ymm7, %ymm3, %ymm3
        andnq %rcx, %rbx, %rbp
        vpor %ymm11, %ymm9, %ymm11
        vpsrlq $63, %ymm3, %ymm9
        xorq %rax, %rbp
        vpxor %ymm0, %ymm11, %ymm11
        movq %rbp, 64(%r15)
        vpaddq %ymm3, %ymm3, %ymm0
        andnq %rdx, %rcx, %r13
        vpxor %ymm1, %ymm6, %ymm1
        xorq %rbx, %r13
        vpor %ymm0, %ymm9, %ymm9
        movq %r13, 72(%r15)
        vpaddq %ymm1, %ymm1, %ymm0
        andnq %rdi, %rdx, %rbp
        vpxor %ymm2, %ymm9, %ymm9
        xorq %rcx, %rbp
        vpsrlq $63, %ymm1, %ymm2
        movq %rbp, 80(%r15)
        vpor %ymm0, %ymm2, %ymm0
        andnq %rax, %rdi, %r13
        vpsrlq $63, %ymm8, %ymm2
        xorq %rdx, %r13
        vpxor %ymm0, %ymm3, %ymm0
        movq %r13, 88(%r15)
        vpaddq %ymm8, %ymm8, %ymm3
        andnq %rbx, %rax, %rbp
        vpor %ymm2, %ymm3, %ymm2
        xorq %rdi, %rbp
        vpxor %ymm1, %ymm2, %ymm8
        movq %rbp, 96(%r15)
        vpxor %ymm0, %ymm12, %ymm3
        vpxor %ymm6, %ymm11, %ymm6
        movq -96(%r15), %rax
        vpsrlq $63, %ymm3, %ymm12
        movq -88(%r15), %rbx
        vpaddq %ymm3, %ymm3, %ymm3
        movq -80(%r15), %rcx
        vpxor %ymm4, %ymm10, %ymm2
        movq -72(%r15), %rdx
        vpxor 0(%rsp), %ymm8, %ymm4
        movq -64(%r15), %rdi
        vpor %ymm3, %ymm12, %ymm3
        xorq -56(%r15), %rax
        vpsrlq $6, %ymm6, %ymm12
        xorq -48(%r15), %rbx
        vpsllq $58, %ymm6, %ymm6
        xorq -40(%r15), %rcx
        vpor %ymm6, %ymm12, %ymm6
        xorq -32(%r15), %rdx
        vpsrlq $20, %ymm4, %ymm12
        xorq -24(%r15), %rdi
        vpsllq $44, %ymm4, %ymm4
        xorq -16(%r15), %rax
        vpor %ymm4, %ymm12, %ymm12
        xorq -8(%r15), %rbx
        vpxor 32(%rsp), %ymm9, %ymm1
        xorq 0(%r15), %rcx
        vpandn %ymm12, %ymm6, %ymm4
        vpxor %ymm3, %ymm4, %ymm4
        xorq 8(%r15), %rdx
        vmovdqa %ymm4, 704(%rsp)
        xorq 16(%r15), %rdi
        vpshufb 1376(%rsp), %ymm1, %ymm4
        xorq 24(%r15), %rax
        vpandn %ymm4, %ymm12, %ymm1
        xorq 32(%r15), %rbx
        vpxor %ymm1, %ymm6, %ymm1
        xorq 40(%r15), %rcx
        vpandn %ymm6, %ymm3, %ymm6
        xorq 48(%r15), %rdx
        vmovdqa %ymm1, 736(%rsp)
        xorq 56(%r15), %rdi
        vpsrlq $41, %ymm2, %ymm1
        xorq 64(%r15), %rax
        vpsllq $23, %ymm2, %ymm2
        xorq 72(%r15), %rbx
        vpor %ymm1, %ymm2, %ymm1
        xorq 80(%r15), %rcx
        vpandn %ymm1, %ymm4, %ymm2
        xorq 88(%r15), %rdx
        vpxor %ymm1, %ymm6, %ymm6
        xorq 96(%r15), %rdi
        vpxor %ymm2, %ymm12, %ymm12
        rorxq $63, %rbx, %r8
        vpandn %ymm3, %ymm1, %ymm2
        vmovdqa %ymm6, 672(%rsp)
        xorq %rdi, %r8
        vpxor %ymm8, %ymm14, %ymm6
        rorxq $63, %rcx, %r9
        vpxor 160(%rsp), %ymm9, %ymm1
        xorq %rax, %r9
        vpxor %ymm4, %ymm2, %ymm2
        rorxq $63, %rdx, %r10
        vpsrlq $17, %ymm6, %ymm4
        xorq %rbx, %r10
        vpsllq $47, %ymm6, %ymm6
        rorxq $63, %rdi, %r11
        vpor %ymm4, %ymm6, %ymm6
        xorq %rcx, %r11
        vpsrlq $39, %ymm1, %ymm4
        rorxq $63, %rax, %r12
        vpsllq $25, %ymm1, %ymm1
        xorq %rdx, %r12
        vpxor %ymm7, %ymm10, %ymm3
        movq -96(%r15), %rax
        vpor %ymm1, %ymm4, %ymm4
        xorq %r8, %rax
        vpxor 128(%rsp), %ymm11, %ymm7
        movq -48(%r15), %rbx
        vpandn %ymm4, %ymm6, %ymm1
        xorq %r9, %rbx
        vmovdqa %ymm2, 640(%rsp)
        vpxor %ymm1, %ymm7, %ymm1
        rorxq $20, %rbx, %rbx
        vmovdqa %ymm1, 800(%rsp)
        movq 0(%r15), %rcx
        vpxor %ymm1, %ymm2, %ymm2
        xorq %r10, %rcx
        vpsrlq $23, %ymm3, %ymm1
        rorxq $21, %rcx, %rcx
        vpsllq $41, %ymm3, %ymm3
        movq 48(%r15), %rdx
        vpxor 96(%rsp), %ymm0, %ymm14
        xorq %r11, %rdx
        vpor %ymm1, %ymm3, %ymm1
        rorxq $43, %rdx, %rdx
        vpandn %ymm1, %ymm4, %ymm3
        movq 96(%r15), %rdi
        vpshufb 1312(%rsp), %ymm14, %ymm14
        xorq %r12, %rdi
        vpxor %ymm6, %ymm3, %ymm3
        rorxq $50, %rdi, %rdi
        vpandn %ymm6, %ymm7, %ymm6
        andnq %rcx, %rbx, %rbp
        vpxor 32(%rsi), %ymm12, %ymm12
        xorq %rax, %rbp
        vmovdqa %ymm3, 832(%rsp)
        xorq 64(%rsi), %rbp
        vpandn %ymm14, %ymm1, %ymm3
        vpxor %ymm6, %ymm14, %ymm6
        movq %rbp, -96(%r14)
        vpxor %ymm4, %ymm3, %ymm4
        andnq %rdx, %rcx, %r13
        vpandn %ymm7, %ymm14, %ymm3
        xorq %rbx, %r13
        vmovdqa %ymm6, 768(%rsp)
        movq %r13, -88(%r14)
        vpxor %ymm6, %ymm12, %ymm7
        andnq %rdi, %rdx, %rbp
        vpxor %ymm0, %ymm15, %ymm6
        xorq %rcx, %rbp
        vpxor 192(%rsp), %ymm11, %ymm15
        movq %rbp, -80(%r14)
        vpxor %ymm5, %ymm9, %ymm14
        andnq %rax, %rdi, %r13
        vpsrlq $28, %ymm6, %ymm5
        xorq %rdx, %r13
        vpsllq $36, %ymm6, %ymm6
        movq %r13, -72(%r14)
        vpxor %ymm1, %ymm3, %ymm3
        andnq %rbx, %rax, %rbp
        vpxor 224(%rsp), %ymm8, %ymm1
        xorq %rdi, %rbp
        vpor %ymm5, %ymm6, %ymm6
        movq %rbp, -64(%r14)
        vpsrlq $57, %ymm15, %ymm5
        movq -72(%r15), %rax
        vpsllq $7, %ymm15, %ymm15
        vmovdqa %ymm12, 608(%rsp)
        xorq %r11, %rax
        vpxor 256(%rsp), %ymm10, %ymm12
        rorxq $36, %rax, %rax
        vpor %ymm5, %ymm15, %ymm15
        movq -24(%r15), %rbx
        vpshufb 1344(%rsp), %ymm1, %ymm5
        xorq %r12, %rbx
        vpsrlq $10, %ymm14, %ymm1
        rorxq $44, %rbx, %rbx
        vpsllq $54, %ymm14, %ymm14
        movq -16(%r15), %rcx
        vpor %ymm1, %ymm14, %ymm1
        xorq %r8, %rcx
        vpsrlq $5, %ymm12, %ymm14
        rorxq $61, %rcx, %rcx
        vpsllq $59, %ymm12, %ymm12
        movq 32(%r15), %rdx
        vpor %ymm12, %ymm14, %ymm12
        xorq %r9, %rdx
        vpandn %ymm5, %ymm15, %ymm14
        rorxq $19, %rdx, %rdx
        vmovdqa %ymm3, 896(%rsp)
        movq 80(%r15), %rdi
        vpxor %ymm6, %ymm14, %ymm14
        xorq %r10, %rdi
        vmovdqa %ymm14, 1216(%rsp)
        vpxor %ymm3, %ymm14, %ymm14
        rorxq $3, %rdi, %rdi
        vpandn %ymm1, %ymm5, %ymm3
        andnq %rcx, %rbx, %rbp
        vpxor %ymm3, %ymm15, %ymm3
        xorq %rax, %rbp
        vpxor %ymm3, %ymm7, %ymm7
        movq %rbp, -56(%r14)
        vmovdqa %ymm3, 1088(%rsp)
        andnq %rdx, %rcx, %r13
        vpandn %ymm12, %ymm1, %ymm3
        xorq %rbx, %r13
        vpxor %ymm5, %ymm3, %ymm5
        movq %r13, -48(%r14)
        vpandn %ymm6, %ymm12, %ymm3
        andnq %rdi, %rdx, %rbp
        vpxor %ymm1, %ymm3, %ymm1
        xorq %rcx, %rbp
        vmovdqa %ymm1, 1152(%rsp)
        movq %rbp, -40(%r14)
        vpandn %ymm15, %ymm6, %ymm1
        andnq %rax, %rdi, %r13
        vpxor 384(%rsp), %ymm11, %ymm6
        xorq %rdx, %r13
        vpxor %ymm1, %ymm12, %ymm12
        movq %r13, -32(%r14)
        vpxor %ymm13, %ymm8, %ymm1
        vpsrlq $12, %ymm6, %ymm13
        andnq %rbx, %rax, %rbp
        vpsllq $52, %ymm6, %ymm6
        xorq %rdi, %rbp
        vpxor 288(%rsp), %ymm9, %ymm15
        movq %rbp, -24(%r14)
        vpor %ymm6, %ymm13, %ymm13
        movq -88(%r15), %rax
        vpsrlq $2, %ymm1, %ymm6
        xorq %r9, %rax
        vpsllq $62, %ymm1, %ymm1
        rorxq $63, %rax, %rax
        vpxor %ymm5, %ymm2, %ymm2
        movq -40(%r15), %rbx
        vmovdqa %ymm5, 1120(%rsp)
        xorq %r10, %rbx
        vpxor 320(%rsp), %ymm10, %ymm5
        rorxq $58, %rbx, %rbx
        vpor %ymm1, %ymm6, %ymm6
        movq 8(%r15), %rcx
        vpsrlq $19, %ymm15, %ymm1
        xorq %r11, %rcx
        vpsllq $45, %ymm15, %ymm15
        rorxq $39, %rcx, %rcx
        vmovdqa %ymm4, 864(%rsp)
        movq 56(%r15), %rdx
        vpxor %ymm4, %ymm12, %ymm3
        vpxor 352(%rsp), %ymm0, %ymm4
        xorq %r12, %rdx
        vpor %ymm1, %ymm15, %ymm1
        rorxq $56, %rdx, %rdx
        vpsrlq $14, %ymm5, %ymm15
        movq 64(%r15), %rdi
        vpsllq $50, %ymm5, %ymm5
        xorq %r8, %rdi
        vpor %ymm5, %ymm15, %ymm5
        rorxq $46, %rdi, %rdi
        vpsrlq $59, %ymm4, %ymm15
        andnq %rcx, %rbx, %rbp
        vpsllq $5, %ymm4, %ymm4
        xorq %rax, %rbp
        vpor %ymm4, %ymm15, %ymm4
        movq %rbp, -16(%r14)
        vpandn %ymm1, %ymm6, %ymm15
        andnq %rdx, %rcx, %r13
        vpxor %ymm13, %ymm15, %ymm15
        xorq %rbx, %r13
        vmovdqa %ymm15, 1024(%rsp)
        movq %r13, -8(%r14)
        vpxor %ymm3, %ymm15, %ymm15
        andnq %rdi, %rdx, %rbp
        vpandn %ymm5, %ymm1, %ymm3
        xorq %rcx, %rbp
        vpxor %ymm6, %ymm3, %ymm3
        vmovdqa %ymm3, 1056(%rsp)
        movq %rbp, 0(%r14)
        vpxor %ymm3, %ymm14, %ymm3
        andnq %rax, %rdi, %r13
        vpandn %ymm4, %ymm5, %ymm14
        xorq %rdx, %r13
        vpxor %ymm1, %ymm14, %ymm14
        movq %r13, 8(%r14)
        vpandn %ymm13, %ymm4, %ymm1
        andnq %rbx, %rax, %rbp
        vpxor %ymm1, %ymm5, %ymm5
        xorq %rdi, %rbp
        vpxor %ymm5, %ymm2, %ymm1
        movq %rbp, 16(%r14)
        vpandn %ymm6, %ymm13, %ymm2
        movq -64(%r15), %rax
        vpxor 448(%rsp), %ymm10, %ymm10
        xorq %r12, %rax
        vpxor %ymm4, %ymm2, %ymm4
        rorxq $37, %rax, %rax
        vpxor 480(%rsp), %ymm0, %ymm0
        movq -56(%r15), %rbx
        vpxor 672(%rsp), %ymm4, %ymm13
        xorq %r8, %rbx
        vpxor 704(%rsp), %ymm15, %ymm2
        rorxq $28, %rbx, %rbx
        vpxor 832(%rsp), %ymm13, %ymm15
        movq -8(%r15), %rcx
        vpxor 512(%rsp), %ymm11, %ymm13
        vpsrlq $22, %ymm10, %ymm11
        xorq %r9, %rcx
        vpsllq $42, %ymm10, %ymm10
        rorxq $54, %rcx, %rcx
        vpxor 576(%rsp), %ymm9, %ymm9
        movq 40(%r15), %rdx
        vpxor 544(%rsp), %ymm8, %ymm6
        xorq %r10, %rdx
        vpsllq $35, %ymm0, %ymm8
        rorxq $49, %rdx, %rdx
        vpor %ymm11, %ymm10, %ymm11
        movq 88(%r15), %rdi
        vpsrlq $29, %ymm0, %ymm10
        xorq %r11, %rdi
        vpsrlq $45, %ymm13, %ymm0
        rorxq $8, %rdi, %rdi
        vpsllq $19, %ymm13, %ymm13
        andnq %rcx, %rbx, %rbp
        vpor %ymm10, %ymm8, %ymm8
        xorq %rax, %rbp
        vpsrlq $43, %ymm6, %ymm10
        movq %rbp, 24(%r14)
        vpsllq $21, %ymm6, %ymm6
        andnq %rdx, %rcx, %r13
        vpor %ymm0, %ymm13, %ymm0
        xorq %rbx, %r13
        vpsrlq $18, %ymm9, %ymm13
        vpsllq $46, %ymm9, %ymm9
        movq %r13, 32(%r14)
        vpor %ymm6, %ymm10, %ymm6
        andnq %rdi, %rdx, %rbp
        vpor %ymm13, %ymm9, %ymm10
        xorq %rcx, %rbp
        vpandn %ymm0, %ymm8, %ymm13
        movq %rbp, 40(%r14)
        vpxor %ymm7, %ymm14, %ymm7
        andnq %rax, %rdi, %r13
        vpxor %ymm11, %ymm13, %ymm13
        xorq %rdx, %r13
        vpxor %ymm7, %ymm13, %ymm9
        movq %r13, 48(%r14)
        vpandn %ymm6, %ymm0, %ymm7
        andnq %rbx, %rax, %rbp
        vpxor %ymm7, %ymm8, %ymm7
        xorq %rdi, %rbp
        vpxor 1152(%rsp), %ymm15, %ymm15
        movq %rbp, 56(%r14)
        vpxor %ymm1, %ymm7, %ymm1
        movq -80(%r15), %rax
        vmovdqa %ymm7, 1280(%rsp)
        xorq %r10, %rax
        vpandn %ymm10, %ymm6, %ymm7
        rorxq $2, %rax, %rax
        vpxor %ymm0, %ymm7, %ymm7
        vpxor %ymm7, %ymm15, %ymm0
        movq -32(%r15), %rbx
        vpandn %ymm11, %ymm10, %ymm15
        xorq %r11, %rbx
        vpandn %ymm8, %ymm11, %ymm11
        rorxq $9, %rbx, %rbx
        vpxor %ymm6, %ymm15, %ymm15
        movq 16(%r15), %rcx
        vpxor 736(%rsp), %ymm3, %ymm3
        xorq %r12, %rcx
        vpxor %ymm10, %ymm11, %ymm6
        rorxq $25, %rcx, %rcx
        vpxor %ymm2, %ymm15, %ymm2
        movq 24(%r15), %rdx
        vpxor %ymm6, %ymm3, %ymm8
        xorq %r8, %rdx
        vpaddq %ymm2, %ymm2, %ymm10
        rorxq $23, %rdx, %rdx
        vpsrlq $63, %ymm2, %ymm3
        movq 72(%r15), %rdi
        vpsrlq $63, %ymm9, %ymm11
        xorq %r9, %rdi
        vpor %ymm3, %ymm10, %ymm3
        rorxq $62, %rdi, %rdi
        vpxor %ymm1, %ymm3, %ymm10
        andnq %rcx, %rbx, %rbp
        vpaddq %ymm9, %ymm9, %ymm3
        vpor %ymm3, %ymm11, %ymm3
        xorq %rax, %rbp
        vpxor %ymm2, %ymm3, %ymm11
        movq %rbp, 64(%r14)
        vpsrlq $63, %ymm0, %ymm3
        andnq %rdx, %rcx, %r13
        vpaddq %ymm0, %ymm0, %ymm2
        xorq %rbx, %r13
        vpor %ymm3, %ymm2, %ymm3
        movq %r13, 72(%r14)
        vpsrlq $63, %ymm8, %ymm2
        andnq %rdi, %rdx, %rbp
        vpxor %ymm3, %ymm9, %ymm9
        xorq %rcx, %rbp
        vpaddq %ymm8, %ymm8, %ymm3
        movq %rbp, 80(%r14)
        vpor %ymm2, %ymm3, %ymm2
        andnq %rax, %rdi, %r13
        vpxor %ymm0, %ymm2, %ymm0
        xorq %rdx, %r13
        vpsrlq $63, %ymm1, %ymm2
        movq %r13, 88(%r14)
        vpaddq %ymm1, %ymm1, %ymm1
        andnq %rbx, %rax, %rbp
        vpor %ymm1, %ymm2, %ymm1
        xorq %rdi, %rbp
        vpxor %ymm1, %ymm8, %ymm8
        movq %rbp, 96(%r14)
        addq $96, %rsi
        cmpq 1680(%rsp), %rsi
        jne Lp_kw24
        vzeroupper
        movq 1664(%rsp), %rsp
        popq %r15
        popq %r14
        popq %r13
        popq %r12
        popq %rbp
        popq %rbx
        retq
.section .note.GNU-stack,"",%progbits
