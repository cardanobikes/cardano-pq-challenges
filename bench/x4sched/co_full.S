/*
 * Copyright (c) The mlkem-native project authors
 * Copyright (c) The mldsa-native project authors
 * SPDX-License-Identifier: Apache-2.0 OR ISC OR MIT
 */
/* Four interleaved SHAKE states, SysV ABI.
 * rdi is a 32-byte aligned array of 25 vectors. rsi and rdx
 * point to the round constants and the byte shuffle masks.
 * rcx points to the output tape. r8 holds four unsigned byte offsets and a chain flag.
 * Each output area is 200 bytes, disjoint from the other three.
 * r9 is NULL or a 136-byte SHAKE256 block to absorb in lane 0. */
#include "backend.h"

#if defined(MLD_SYS_X86_64_AVX2) && \
    defined(MLD_FIPS202_X86_64_NEED_X4_AVX2) && \
    !defined(MLD_CONFIG_MULTILEVEL_NO_SHARED)

/* Four-state permutation for the public inputs of verification.
 * Each vector carries the same word of all four states. Keep C[0..4]
 * in ymm5..9 across rounds, accumulating parities as chi produces
 * each row. Six words from the last two rows feed the next
 * round's first three rows in ymm10..15. Load the first two
 * words of row zero as XOR operands later in the round.
 * The round body interleaves independent operations. The
 * dependency order preserves register and scratch-slot lifetimes.
 * Other words alternate between the state and aligned stack slots.
 * The last row consumes each theta difference exactly once, freeing
 * its register for the corresponding rotated word. The first row
 * starts the new parities. The byte rotations use the supplied masks.
 * v + v computes v << 1 independently in each lane. */
.text
.balign 4
.global MLD_ASM_NAMESPACE(stream_avx2)
MLD_ASM_FN_SYMBOL(stream_avx2)

        .cfi_startproc
        pushq %rbx
        pushq %rbp
        pushq %r12
        pushq %r13
        pushq %r14
        pushq %r15
        movq %rsp, %r11
        .cfi_def_cfa_register %r11
        andq $-0x20, %rsp
        subq $1696, %rsp
        movq %rcx, 640(%rsp)
        movq %r9, 656(%rsp)
        /* A VEX vmovq clears the other three lanes. Combine the
         * rate update with the first theta parity accumulation.
         * The pointer depends only on the fixed public schedule. */
        testq %r9, %r9
        je Lpq_squeeze
        vmovq 0(%r9), %xmm0
        vpxor 0(%rdi), %ymm0, %ymm5
        vmovdqa %ymm5, 0(%rdi)
        vmovq 8(%r9), %xmm1
        vpxor 32(%rdi), %ymm1, %ymm6
        vmovdqa %ymm6, 32(%rdi)
        vmovq 16(%r9), %xmm2
        vpxor 64(%rdi), %ymm2, %ymm7
        vmovdqa %ymm7, 64(%rdi)
        vmovq 24(%r9), %xmm3
        vpxor 96(%rdi), %ymm3, %ymm8
        vmovdqa %ymm8, 96(%rdi)
        vmovq 32(%r9), %xmm4
        vpxor 128(%rdi), %ymm4, %ymm9
        vmovdqa %ymm9, 128(%rdi)
        vmovq 40(%r9), %xmm0
        vpxor 160(%rdi), %ymm0, %ymm0
        vmovdqa %ymm0, 160(%rdi)
        vpxor %ymm0, %ymm5, %ymm5
        vmovq 48(%r9), %xmm1
        vpxor 192(%rdi), %ymm1, %ymm1
        vmovdqa %ymm1, 192(%rdi)
        vpxor %ymm1, %ymm6, %ymm6
        vmovq 56(%r9), %xmm2
        vpxor 224(%rdi), %ymm2, %ymm2
        vmovdqa %ymm2, 224(%rdi)
        vpxor %ymm2, %ymm7, %ymm7
        vmovq 64(%r9), %xmm3
        vpxor 256(%rdi), %ymm3, %ymm3
        vmovdqa %ymm3, 256(%rdi)
        vpxor %ymm3, %ymm8, %ymm8
        vmovq 72(%r9), %xmm4
        vpxor 288(%rdi), %ymm4, %ymm4
        vmovdqa %ymm4, 288(%rdi)
        vpxor %ymm4, %ymm9, %ymm9
        /* Words 10..12 stay in registers until the first rho. */
        vmovq 80(%r9), %xmm0
        vpxor 320(%rdi), %ymm0, %ymm11
        vpxor %ymm11, %ymm5, %ymm5
        vmovq 88(%r9), %xmm1
        vpxor 352(%rdi), %ymm1, %ymm12
        vpxor %ymm12, %ymm6, %ymm6
        vmovq 96(%r9), %xmm2
        vpxor 384(%rdi), %ymm2, %ymm10
        vpxor %ymm10, %ymm7, %ymm7
        vmovq 104(%r9), %xmm3
        vpxor 416(%rdi), %ymm3, %ymm3
        vmovdqa %ymm3, 416(%rdi)
        vpxor %ymm3, %ymm8, %ymm8
        vmovq 112(%r9), %xmm4
        vpxor 448(%rdi), %ymm4, %ymm4
        vmovdqa %ymm4, 448(%rdi)
        vpxor %ymm4, %ymm9, %ymm9
        vmovq 120(%r9), %xmm0
        vpxor 480(%rdi), %ymm0, %ymm0
        vmovdqa %ymm0, 480(%rdi)
        vpxor %ymm0, %ymm5, %ymm5
        vmovq 128(%r9), %xmm1
        vpxor 512(%rdi), %ymm1, %ymm1
        vmovdqa %ymm1, 512(%rdi)
        vpxor %ymm1, %ymm6, %ymm6
        jmp Lpq_shared
Lpq_squeeze:
        vmovdqa 0(%rdi), %ymm5
        vmovdqa 32(%rdi), %ymm6
        vmovdqa 64(%rdi), %ymm7
        vmovdqa 96(%rdi), %ymm8
        vmovdqa 128(%rdi), %ymm9
        vpxor 160(%rdi), %ymm5, %ymm5
        vpxor 192(%rdi), %ymm6, %ymm6
        vpxor 224(%rdi), %ymm7, %ymm7
        vpxor 256(%rdi), %ymm8, %ymm8
        vpxor 288(%rdi), %ymm9, %ymm9
        vmovdqa 320(%rdi), %ymm11
        vpxor %ymm11, %ymm5, %ymm5
        vmovdqa 352(%rdi), %ymm12
        vpxor %ymm12, %ymm6, %ymm6
        vmovdqa 384(%rdi), %ymm10
        vpxor %ymm10, %ymm7, %ymm7
        vpxor 416(%rdi), %ymm8, %ymm8
        vpxor 448(%rdi), %ymm9, %ymm9
        vpxor 480(%rdi), %ymm5, %ymm5
        vpxor 512(%rdi), %ymm6, %ymm6
Lpq_shared:
        vpxor 544(%rdi), %ymm7, %ymm7
        vpxor 576(%rdi), %ymm8, %ymm8
        vpxor 608(%rdi), %ymm9, %ymm9
        vpxor 640(%rdi), %ymm5, %ymm5
        vpxor 672(%rdi), %ymm6, %ymm6
        vmovdqa 704(%rdi), %ymm14
        vpxor %ymm14, %ymm7, %ymm7
        vmovdqa 736(%rdi), %ymm15
        vpxor %ymm15, %ymm8, %ymm8
        vmovdqa 768(%rdi), %ymm13
        vpxor %ymm13, %ymm9, %ymm9
        /* Rho has a 36-bit bias for 23 rounds. Each pair runs
         * from the state into a dense 19-vector scratch bank and
         * back. The six carried words never leave the registers.
         * Save the tape base above the bank until the last round. */
        leaq 704(%rsi), %r10
        movq %rcx, 608(%rsp)
        leaq 576(%rdi), %rcx
        leaq 256(%rsp), %rax
        leaq 512(%rsp), %r9
        addq $128, %rdi
        jmp Lpq_first
Lpq_second:
        vpsrlq $63, %ymm6, %ymm4
        vpaddq %ymm6, %ymm6, %ymm0
        movq 1216(%rsp), %rbx
        vpaddq %ymm8, %ymm8, %ymm2
        xorq 1256(%rsp), %rbx
        vpaddq %ymm7, %ymm7, %ymm1
        xorq 1296(%rsp), %rbx
        vpaddq %ymm9, %ymm9, %ymm3
        xorq 1336(%rsp), %rbx
        vpor %ymm4, %ymm0, %ymm0
        xorq 1376(%rsp), %rbx
        vpsrlq $63, %ymm7, %ymm4
        movq 1224(%rsp), %rbp
        vpor %ymm4, %ymm1, %ymm1
        xorq 1264(%rsp), %rbp
        vpsrlq $63, %ymm8, %ymm4
        xorq 1304(%rsp), %rbp
        vpxor %ymm5, %ymm1, %ymm1
        xorq 1344(%rsp), %rbp
        vpxor %ymm0, %ymm9, %ymm0
        xorq 1384(%rsp), %rbp
        vpor %ymm4, %ymm2, %ymm2
        movq 1232(%rsp), %r15
        vpsrlq $63, %ymm9, %ymm4
        xorq 1272(%rsp), %r15
        vpor %ymm4, %ymm3, %ymm3
        xorq 1312(%rsp), %r15
        vpsrlq $63, %ymm5, %ymm4
        xorq 1352(%rsp), %r15
        vpaddq %ymm5, %ymm5, %ymm5
        xorq 1392(%rsp), %r15
        vpxor %ymm6, %ymm2, %ymm2
        vpor %ymm4, %ymm5, %ymm4
        movq 1240(%rsp), %r12
        vpxor %ymm4, %ymm8, %ymm4
        xorq 1280(%rsp), %r12
        vpxor %ymm7, %ymm3, %ymm3
        xorq 1320(%rsp), %r12
        vpxor %ymm2, %ymm10, %ymm7
        xorq 1360(%rsp), %r12
        vpxor 0(%rsp), %ymm0, %ymm10
        xorq 1400(%rsp), %r12
        vpxor -32(%r9), %ymm3, %ymm8
        movq 1248(%rsp), %r13
        vpxor %ymm4, %ymm13, %ymm9
        xorq 1288(%rsp), %r13
        vpxor -64(%rax), %ymm1, %ymm13
        xorq 1328(%rsp), %r13
        vpsrlq $28, %ymm10, %ymm5
        xorq 1368(%rsp), %r13
        vpsllq $36, %ymm10, %ymm10
        xorq 1408(%rsp), %r13
        vpshufb 32(%rdx), %ymm13, %ymm13
        rorxq $63, %rbp, %r14
        vpxor 32(%rax), %ymm4, %ymm6
        xorq %r13, %r14
        vpor %ymm5, %ymm10, %ymm10
        movq %r14, 1616(%rsp)
        vpsrlq $49, %ymm7, %ymm5
        rorxq $63, %r15, %r14
        vpsllq $15, %ymm7, %ymm7
        xorq %rbx, %r14
        vpor %ymm5, %ymm7, %ymm7
        movq %r14, 1624(%rsp)
        vpsrlq $7, %ymm8, %ymm5
        vpsllq $57, %ymm8, %ymm8
        rorxq $63, %r12, %r14
        vpor %ymm5, %ymm8, %ymm8
        xorq %rbp, %r14
        vpsrlq $14, %ymm9, %ymm5
        movq %r14, 1632(%rsp)
        vpsllq $50, %ymm9, %ymm9
        rorxq $63, %r13, %r14
        vpor %ymm5, %ymm9, %ymm9
        xorq %r15, %r14
        vpandn %ymm7, %ymm13, %ymm5
        movq %r14, 1640(%rsp)
        vpshufb 96(%rdx), %ymm6, %ymm6
        rorxq $63, %rbx, %r14
        vpxor %ymm5, %ymm10, %ymm5
        xorq %r12, %r14
        vpxor 32(%rsi), %ymm5, %ymm5
        movq %r14, 1648(%rsp)
        vpxor %ymm1, %ymm12, %ymm12
        movq 1216(%rsp), %rbx
        vmovdqa %ymm5, -128(%rdi)
        xorq 1616(%rsp), %rbx
        vpandn %ymm8, %ymm7, %ymm5
        movq 1264(%rsp), %rbp
        vpxor %ymm5, %ymm13, %ymm5
        xorq 1624(%rsp), %rbp
        vmovdqa %ymm5, -96(%rdi)
        rorxq $20, %rbp, %rbp
        vpandn %ymm9, %ymm8, %ymm5
        movq 1312(%rsp), %r15
        vpxor %ymm7, %ymm5, %ymm7
        xorq 1632(%rsp), %r15
        vpandn %ymm10, %ymm9, %ymm5
        vpxor %ymm5, %ymm8, %ymm8
        rorxq $21, %r15, %r15
        vpandn %ymm13, %ymm10, %ymm5
        movq 1360(%rsp), %r12
        vpxor %ymm0, %ymm11, %ymm10
        xorq 1640(%rsp), %r12
        vpxor -96(%r9), %ymm1, %ymm11
        rorxq $43, %r12, %r12
        vpxor %ymm5, %ymm9, %ymm9
        movq 1408(%rsp), %r13
        vpxor 96(%rsp), %ymm3, %ymm5
        xorq 1648(%rsp), %r13
        vpxor %ymm2, %ymm14, %ymm13
        rorxq $50, %r13, %r13
        vmovdqa %ymm8, -32(%rdi)
        andnq %r15, %rbp, %r14
        vmovdqa %ymm9, 0(%rdi)
        xorq %rbx, %r14
        vpsrlq $47, %ymm11, %ymm14
        xorq $0x8082, %r14
        vpsllq $17, %ymm11, %ymm11
        movq %r14, 1416(%rsp)
        vmovdqa %ymm7, -64(%rdi)
        andnq %r12, %r15, %r14
        vpor %ymm14, %ymm11, %ymm11
        xorq %rbp, %r14
        vpsrlq $31, %ymm13, %ymm14
        movq %r14, 1424(%rsp)
        vpsllq $33, %ymm13, %ymm13
        andnq %r13, %r12, %r14
        vpor %ymm14, %ymm13, %ymm13
        xorq %r15, %r14
        vpsrlq $25, %ymm10, %ymm14
        vpsllq $39, %ymm10, %ymm10
        movq %r14, 1432(%rsp)
        vpor %ymm14, %ymm10, %ymm10
        andnq %rbx, %r13, %r14
        vpandn %ymm5, %ymm13, %ymm14
        xorq %r12, %r14
        vpxor %ymm11, %ymm14, %ymm14
        movq %r14, 1440(%rsp)
        vmovdqa %ymm14, 128(%rdi)
        andnq %rbp, %rbx, %r14
        vpxor %ymm14, %ymm8, %ymm8
        xorq %r13, %r14
        vpandn %ymm6, %ymm5, %ymm14
        movq %r14, 1448(%rsp)
        vpxor %ymm13, %ymm14, %ymm14
        movq 1240(%rsp), %rbx
        vmovdqa %ymm14, 160(%rdi)
        xorq 1640(%rsp), %rbx
        vpxor %ymm14, %ymm9, %ymm9
        rorxq $36, %rbx, %rbx
        vpandn %ymm10, %ymm6, %ymm14
        movq 1288(%rsp), %rbp
        vpxor %ymm5, %ymm14, %ymm5
        xorq 1648(%rsp), %rbp
        vpandn %ymm11, %ymm10, %ymm14
        rorxq $44, %rbp, %rbp
        vpxor %ymm6, %ymm14, %ymm6
        movq 1296(%rsp), %r15
        vpandn %ymm13, %ymm11, %ymm14
        xorq 1616(%rsp), %r15
        vpxor -64(%r9), %ymm2, %ymm13
        rorxq $61, %r15, %r15
        vpxor -96(%rax), %ymm0, %ymm11
        vpxor %ymm10, %ymm14, %ymm14
        movq 1344(%rsp), %r12
        vpxor -128(%rax), %ymm4, %ymm10
        xorq 1624(%rsp), %r12
        vmovdqa %ymm14, 96(%rdi)
        rorxq $19, %r12, %r12
        vpxor %ymm7, %ymm14, %ymm7
        movq 1392(%rsp), %r13
        vpxor %ymm3, %ymm15, %ymm14
        xorq 1632(%rsp), %r13
        vpshufb 0(%rdx), %ymm11, %ymm11
        rorxq $3, %r13, %r13
        vpsrlq $18, %ymm12, %ymm15
        andnq %r15, %rbp, %r14
        vpsllq $46, %ymm12, %ymm12
        xorq %rbx, %r14
        vmovdqa %ymm6, 64(%rdi)
        movq %r14, 1456(%rsp)
        vpor %ymm15, %ymm12, %ymm12
        andnq %r12, %r15, %r14
        vpsrlq $13, %ymm13, %ymm15
        xorq %rbp, %r14
        vpsllq $51, %ymm13, %ymm13
        movq %r14, 1464(%rsp)
        vpor %ymm15, %ymm13, %ymm13
        andnq %r13, %r12, %r14
        vpsrlq $36, %ymm14, %ymm15
        xorq %r15, %r14
        vmovdqa %ymm5, 32(%rdi)
        movq %r14, 1472(%rsp)
        vpsllq $28, %ymm14, %ymm14
        andnq %rbx, %r13, %r14
        vpor %ymm15, %ymm14, %ymm14
        vpsrlq $1, %ymm10, %ymm15
        xorq %r12, %r14
        vpsllq $63, %ymm10, %ymm10
        movq %r14, 1480(%rsp)
        vpor %ymm15, %ymm10, %ymm10
        andnq %rbp, %rbx, %r14
        vpandn %ymm13, %ymm12, %ymm15
        xorq %r13, %r14
        vpxor %ymm11, %ymm15, %ymm15
        movq %r14, 1488(%rsp)
        vmovdqa %ymm15, -64(%rcx)
        movq 1224(%rsp), %rbx
        vpxor %ymm6, %ymm15, %ymm6
        xorq 1624(%rsp), %rbx
        vpandn %ymm14, %ymm13, %ymm15
        rorxq $63, %rbx, %rbx
        vpxor %ymm12, %ymm15, %ymm15
        movq 1272(%rsp), %rbp
        vmovdqa %ymm15, -32(%rcx)
        xorq 1632(%rsp), %rbp
        vpxor %ymm7, %ymm15, %ymm7
        rorxq $58, %rbp, %rbp
        vpandn %ymm10, %ymm14, %ymm15
        movq 1320(%rsp), %r15
        vpxor %ymm13, %ymm15, %ymm15
        xorq 1640(%rsp), %r15
        vpxor 0(%r9), %ymm4, %ymm13
        rorxq $39, %r15, %r15
        vmovdqa %ymm15, 0(%rcx)
        movq 1368(%rsp), %r12
        vpxor %ymm15, %ymm8, %ymm8
        vpandn %ymm11, %ymm10, %ymm15
        xorq 1648(%rsp), %r12
        vpxor %ymm14, %ymm15, %ymm15
        rorxq $56, %r12, %r12
        vpxor 32(%r9), %ymm0, %ymm14
        movq 1376(%rsp), %r13
        vmovdqa %ymm15, 32(%rcx)
        xorq 1616(%rsp), %r13
        vpxor %ymm15, %ymm9, %ymm9
        rorxq $46, %r13, %r13
        vpandn %ymm12, %ymm11, %ymm15
        andnq %r15, %rbp, %r14
        vpxor -32(%rax), %ymm2, %ymm12
        xorq %rbx, %r14
        vpxor 32(%rsp), %ymm1, %ymm11
        movq %r14, 1496(%rsp)
        vpxor 96(%rax), %ymm4, %ymm4
        andnq %r12, %r15, %r14
        vpxor 64(%r9), %ymm1, %ymm1
        xorq %rbp, %r14
        vpxor -96(%rdi), %ymm6, %ymm6
        movq %r14, 1504(%rsp)
        vpxor %ymm10, %ymm15, %ymm15
        andnq %r13, %r12, %r14
        vpxor 64(%rax), %ymm3, %ymm10
        xorq %r15, %r14
        vmovdqa %ymm15, -96(%rcx)
        movq %r14, 1512(%rsp)
        vpxor %ymm5, %ymm15, %ymm5
        andnq %rbx, %r13, %r14
        vpsrlq $20, %ymm13, %ymm15
        xorq %r12, %r14
        vpsllq $44, %ymm13, %ymm13
        vpxor 0(%rax), %ymm3, %ymm3
        movq %r14, 1520(%rsp)
        vpxor 64(%rsp), %ymm2, %ymm2
        andnq %rbp, %rbx, %r14
        vpxor -128(%r9), %ymm0, %ymm0
        xorq %r13, %r14
        vpor %ymm15, %ymm13, %ymm13
        movq %r14, 1528(%rsp)
        vpsrlq $10, %ymm14, %ymm15
        movq 1248(%rsp), %rbx
        vpsllq $54, %ymm14, %ymm14
        xorq 1648(%rsp), %rbx
        vpor %ymm15, %ymm14, %ymm14
        rorxq $37, %rbx, %rbx
        vpsrlq $27, %ymm11, %ymm15
        movq 1256(%rsp), %rbp
        vpsllq $37, %ymm11, %ymm11
        xorq 1616(%rsp), %rbp
        vpor %ymm15, %ymm11, %ymm11
        rorxq $28, %rbp, %rbp
        vpsrlq $22, %ymm12, %ymm15
        movq 1304(%rsp), %r15
        vpsllq $42, %ymm12, %ymm12
        xorq 1624(%rsp), %r15
        vpxor -128(%rdi), %ymm5, %ymm5
        rorxq $54, %r15, %r15
        vpor %ymm15, %ymm12, %ymm12
        movq 1352(%rsp), %r12
        vpsrlq $3, %ymm10, %ymm15
        xorq 1632(%rsp), %r12
        vpsllq $61, %ymm10, %ymm10
        rorxq $49, %r12, %r12
        vpor %ymm15, %ymm10, %ymm10
        vpandn %ymm11, %ymm14, %ymm15
        movq 1400(%rsp), %r13
        vpxor %ymm13, %ymm15, %ymm15
        xorq 1640(%rsp), %r13
        vmovdqa %ymm15, 288(%rdi)
        rorxq $8, %r13, %r13
        vpxor %ymm15, %ymm8, %ymm8
        andnq %r15, %rbp, %r14
        vpandn %ymm12, %ymm11, %ymm15
        xorq %rbx, %r14
        vpxor %ymm14, %ymm15, %ymm15
        movq %r14, 1536(%rsp)
        vmovdqa %ymm15, -128(%rcx)
        andnq %r12, %r15, %r14
        vpxor %ymm15, %ymm9, %ymm9
        xorq %rbp, %r14
        vpandn %ymm10, %ymm12, %ymm15
        movq %r14, 1544(%rsp)
        vpxor %ymm11, %ymm15, %ymm11
        andnq %r13, %r12, %r14
        vpandn %ymm13, %ymm10, %ymm15
        xorq %r15, %r14
        vpxor %ymm12, %ymm15, %ymm12
        movq %r14, 1552(%rsp)
        vpandn %ymm14, %ymm13, %ymm15
        andnq %rbx, %r13, %r14
        vpxor %ymm10, %ymm15, %ymm10
        xorq %r12, %r14
        vpsrlq $26, %ymm1, %ymm15
        movq %r14, 1560(%rsp)
        vpsllq $38, %ymm1, %ymm1
        andnq %rbp, %rbx, %r14
        vpor %ymm1, %ymm15, %ymm1
        vpsrlq $30, %ymm2, %ymm15
        xorq %r13, %r14
        vpsllq $34, %ymm2, %ymm2
        movq %r14, 1568(%rsp)
        vpor %ymm2, %ymm15, %ymm2
        movq 1232(%rsp), %rbx
        vpsrlq $37, %ymm3, %ymm15
        xorq 1632(%rsp), %rbx
        vpsllq $27, %ymm3, %ymm3
        rorxq $2, %rbx, %rbx
        vpxor %ymm5, %ymm11, %ymm5
        movq 1280(%rsp), %rbp
        vpxor %ymm6, %ymm12, %ymm6
        xorq 1640(%rsp), %rbp
        vpor %ymm3, %ymm15, %ymm3
        rorxq $9, %rbp, %rbp
        vpsrlq $53, %ymm4, %ymm15
        movq 1328(%rsp), %r15
        vpsllq $11, %ymm4, %ymm4
        xorq 1648(%rsp), %r15
        vpxor %ymm7, %ymm10, %ymm7
        rorxq $25, %r15, %r15
        vpor %ymm4, %ymm15, %ymm4
        movq 1336(%rsp), %r12
        vpsrlq $51, %ymm0, %ymm15
        xorq 1616(%rsp), %r12
        vpsllq $13, %ymm0, %ymm0
        rorxq $23, %r12, %r12
        vpor %ymm0, %ymm15, %ymm0
        movq 1384(%rsp), %r13
        vpandn %ymm3, %ymm2, %ymm15
        xorq 1624(%rsp), %r13
        vpxor %ymm1, %ymm15, %ymm13
        vpandn %ymm4, %ymm3, %ymm15
        rorxq $62, %r13, %r13
        vpxor %ymm2, %ymm15, %ymm15
        andnq %r15, %rbp, %r14
        vmovdqa %ymm15, 64(%rcx)
        xorq %rbx, %r14
        vpxor %ymm5, %ymm15, %ymm5
        movq %r14, 1576(%rsp)
        vpandn %ymm0, %ymm4, %ymm15
        andnq %r12, %r15, %r14
        vpxor %ymm13, %ymm9, %ymm9
        xorq %rbp, %r14
        vpxor %ymm3, %ymm15, %ymm15
        movq %r14, 1584(%rsp)
        vmovdqa %ymm15, 96(%rcx)
        andnq %r13, %r12, %r14
        vpxor %ymm6, %ymm15, %ymm6
        xorq %r15, %r14
        vpandn %ymm1, %ymm0, %ymm15
        movq %r14, 1592(%rsp)
        vpxor %ymm4, %ymm15, %ymm14
        andnq %rbx, %r13, %r14
        vpandn %ymm2, %ymm1, %ymm15
        xorq %r12, %r14
        vpxor %ymm0, %ymm15, %ymm15
        movq %r14, 1600(%rsp)
        vpxor %ymm7, %ymm14, %ymm7
        andnq %rbp, %rbx, %r14
        vpxor %ymm15, %ymm8, %ymm8
        xorq %r13, %r14
        addq $64, %rsi
        movq %r14, 1608(%rsp)
Lpq_first:
        vpsrlq $63, %ymm6, %ymm4
        vpaddq %ymm6, %ymm6, %ymm0
        movq 1216(%rsp), %rbx
        vpaddq %ymm8, %ymm8, %ymm2
        xorq 1256(%rsp), %rbx
        vpaddq %ymm7, %ymm7, %ymm1
        xorq 1296(%rsp), %rbx
        vpaddq %ymm9, %ymm9, %ymm3
        xorq 1336(%rsp), %rbx
        vpor %ymm4, %ymm0, %ymm0
        xorq 1376(%rsp), %rbx
        vpsrlq $63, %ymm7, %ymm4
        movq 1224(%rsp), %rbp
        vpor %ymm4, %ymm1, %ymm1
        xorq 1264(%rsp), %rbp
        vpsrlq $63, %ymm8, %ymm4
        xorq 1304(%rsp), %rbp
        vpxor %ymm5, %ymm1, %ymm1
        xorq 1344(%rsp), %rbp
        vpxor %ymm0, %ymm9, %ymm0
        xorq 1384(%rsp), %rbp
        vpor %ymm4, %ymm2, %ymm2
        movq 1232(%rsp), %r15
        vpsrlq $63, %ymm9, %ymm4
        xorq 1272(%rsp), %r15
        vpor %ymm4, %ymm3, %ymm3
        xorq 1312(%rsp), %r15
        vpsrlq $63, %ymm5, %ymm4
        xorq 1352(%rsp), %r15
        vpaddq %ymm5, %ymm5, %ymm5
        xorq 1392(%rsp), %r15
        vpxor %ymm6, %ymm2, %ymm2
        vpor %ymm4, %ymm5, %ymm4
        movq 1240(%rsp), %r12
        vpxor %ymm4, %ymm8, %ymm4
        xorq 1280(%rsp), %r12
        vpxor %ymm7, %ymm3, %ymm3
        xorq 1320(%rsp), %r12
        vpxor %ymm2, %ymm10, %ymm7
        xorq 1360(%rsp), %r12
        vpxor -128(%rdi), %ymm0, %ymm10
        xorq 1400(%rsp), %r12
        vpxor 0(%rcx), %ymm3, %ymm8
        movq 1248(%rsp), %r13
        vpxor %ymm4, %ymm13, %ymm9
        xorq 1288(%rsp), %r13
        vpxor 64(%rdi), %ymm1, %ymm13
        xorq 1328(%rsp), %r13
        vpsrlq $28, %ymm10, %ymm5
        xorq 1368(%rsp), %r13
        vpsllq $36, %ymm10, %ymm10
        xorq 1408(%rsp), %r13
        vpshufb 32(%rdx), %ymm13, %ymm13
        rorxq $63, %rbp, %r14
        vpxor 160(%rdi), %ymm4, %ymm6
        xorq %r13, %r14
        vpor %ymm5, %ymm10, %ymm10
        movq %r14, 1616(%rsp)
        vpsrlq $49, %ymm7, %ymm5
        rorxq $63, %r15, %r14
        vpsllq $15, %ymm7, %ymm7
        xorq %rbx, %r14
        vpor %ymm5, %ymm7, %ymm7
        movq %r14, 1624(%rsp)
        vpsrlq $7, %ymm8, %ymm5
        vpsllq $57, %ymm8, %ymm8
        rorxq $63, %r12, %r14
        vpor %ymm5, %ymm8, %ymm8
        xorq %rbp, %r14
        vpsrlq $14, %ymm9, %ymm5
        movq %r14, 1632(%rsp)
        vpsllq $50, %ymm9, %ymm9
        rorxq $63, %r13, %r14
        vpor %ymm5, %ymm9, %ymm9
        xorq %r15, %r14
        vpandn %ymm7, %ymm13, %ymm5
        movq %r14, 1640(%rsp)
        vpshufb 96(%rdx), %ymm6, %ymm6
        rorxq $63, %rbx, %r14
        vpxor %ymm5, %ymm10, %ymm5
        xorq %r12, %r14
        vpxor 0(%rsi), %ymm5, %ymm5
        movq %r14, 1648(%rsp)
        vpxor %ymm1, %ymm12, %ymm12
        movq 1216(%rsp), %rbx
        vmovdqa %ymm5, 0(%rsp)
        xorq 1616(%rsp), %rbx
        vpandn %ymm8, %ymm7, %ymm5
        movq 1264(%rsp), %rbp
        vpxor %ymm5, %ymm13, %ymm5
        xorq 1624(%rsp), %rbp
        vmovdqa %ymm5, 32(%rsp)
        rorxq $20, %rbp, %rbp
        vpandn %ymm9, %ymm8, %ymm5
        movq 1312(%rsp), %r15
        vpxor %ymm7, %ymm5, %ymm7
        xorq 1632(%rsp), %r15
        vpandn %ymm10, %ymm9, %ymm5
        vpxor %ymm5, %ymm8, %ymm8
        rorxq $21, %r15, %r15
        vpandn %ymm13, %ymm10, %ymm5
        movq 1360(%rsp), %r12
        vpxor %ymm0, %ymm11, %ymm10
        xorq 1640(%rsp), %r12
        vpxor -64(%rcx), %ymm1, %ymm11
        rorxq $43, %r12, %r12
        vpxor %ymm5, %ymm9, %ymm9
        movq 1408(%rsp), %r13
        vpxor -32(%rdi), %ymm3, %ymm5
        xorq 1648(%rsp), %r13
        vpxor %ymm2, %ymm14, %ymm13
        rorxq $50, %r13, %r13
        vmovdqa %ymm8, 96(%rsp)
        andnq %r15, %rbp, %r14
        vmovdqa %ymm9, -128(%rax)
        xorq %rbx, %r14
        vpsrlq $47, %ymm11, %ymm14
        xorq $0x8082, %r14
        vpsllq $17, %ymm11, %ymm11
        movq %r14, 1416(%rsp)
        vmovdqa %ymm7, 64(%rsp)
        andnq %r12, %r15, %r14
        vpor %ymm14, %ymm11, %ymm11
        xorq %rbp, %r14
        vpsrlq $31, %ymm13, %ymm14
        movq %r14, 1424(%rsp)
        vpsllq $33, %ymm13, %ymm13
        andnq %r13, %r12, %r14
        vpor %ymm14, %ymm13, %ymm13
        xorq %r15, %r14
        vpsrlq $25, %ymm10, %ymm14
        vpsllq $39, %ymm10, %ymm10
        movq %r14, 1432(%rsp)
        vpor %ymm14, %ymm10, %ymm10
        andnq %rbx, %r13, %r14
        vpandn %ymm5, %ymm13, %ymm14
        xorq %r12, %r14
        vpxor %ymm11, %ymm14, %ymm14
        movq %r14, 1440(%rsp)
        vmovdqa %ymm14, 0(%rax)
        andnq %rbp, %rbx, %r14
        vpxor %ymm14, %ymm8, %ymm8
        xorq %r13, %r14
        vpandn %ymm6, %ymm5, %ymm14
        movq %r14, 1448(%rsp)
        vpxor %ymm13, %ymm14, %ymm14
        movq 1240(%rsp), %rbx
        vmovdqa %ymm14, 32(%rax)
        xorq 1640(%rsp), %rbx
        vpxor %ymm14, %ymm9, %ymm9
        rorxq $36, %rbx, %rbx
        vpandn %ymm10, %ymm6, %ymm14
        movq 1288(%rsp), %rbp
        vpxor %ymm5, %ymm14, %ymm5
        xorq 1648(%rsp), %rbp
        vpandn %ymm11, %ymm10, %ymm14
        rorxq $44, %rbp, %rbp
        vpxor %ymm6, %ymm14, %ymm6
        movq 1296(%rsp), %r15
        vpandn %ymm13, %ymm11, %ymm14
        xorq 1616(%rsp), %r15
        vpxor -32(%rcx), %ymm2, %ymm13
        rorxq $61, %r15, %r15
        vpxor 32(%rdi), %ymm0, %ymm11
        vpxor %ymm10, %ymm14, %ymm14
        movq 1344(%rsp), %r12
        vpxor 0(%rdi), %ymm4, %ymm10
        xorq 1624(%rsp), %r12
        vmovdqa %ymm14, -32(%rax)
        rorxq $19, %r12, %r12
        vpxor %ymm7, %ymm14, %ymm7
        movq 1392(%rsp), %r13
        vpxor %ymm3, %ymm15, %ymm14
        xorq 1632(%rsp), %r13
        vpshufb 0(%rdx), %ymm11, %ymm11
        rorxq $3, %r13, %r13
        vpsrlq $18, %ymm12, %ymm15
        andnq %r15, %rbp, %r14
        vpsllq $46, %ymm12, %ymm12
        xorq %rbx, %r14
        vmovdqa %ymm6, -64(%rax)
        movq %r14, 1456(%rsp)
        vpor %ymm15, %ymm12, %ymm12
        andnq %r12, %r15, %r14
        vpsrlq $13, %ymm13, %ymm15
        xorq %rbp, %r14
        vpsllq $51, %ymm13, %ymm13
        movq %r14, 1464(%rsp)
        vpor %ymm15, %ymm13, %ymm13
        andnq %r13, %r12, %r14
        vpsrlq $36, %ymm14, %ymm15
        xorq %r15, %r14
        vmovdqa %ymm5, -96(%rax)
        movq %r14, 1472(%rsp)
        vpsllq $28, %ymm14, %ymm14
        andnq %rbx, %r13, %r14
        vpor %ymm15, %ymm14, %ymm14
        vpsrlq $1, %ymm10, %ymm15
        xorq %r12, %r14
        vpsllq $63, %ymm10, %ymm10
        movq %r14, 1480(%rsp)
        vpor %ymm15, %ymm10, %ymm10
        andnq %rbp, %rbx, %r14
        vpandn %ymm13, %ymm12, %ymm15
        xorq %r13, %r14
        vpxor %ymm11, %ymm15, %ymm15
        movq %r14, 1488(%rsp)
        vmovdqa %ymm15, -96(%r9)
        movq 1224(%rsp), %rbx
        vpxor %ymm6, %ymm15, %ymm6
        xorq 1624(%rsp), %rbx
        vpandn %ymm14, %ymm13, %ymm15
        rorxq $63, %rbx, %rbx
        vpxor %ymm12, %ymm15, %ymm15
        movq 1272(%rsp), %rbp
        vmovdqa %ymm15, -64(%r9)
        xorq 1632(%rsp), %rbp
        vpxor %ymm7, %ymm15, %ymm7
        rorxq $58, %rbp, %rbp
        vpandn %ymm10, %ymm14, %ymm15
        movq 1320(%rsp), %r15
        vpxor %ymm13, %ymm15, %ymm15
        xorq 1640(%rsp), %r15
        vpxor 32(%rcx), %ymm4, %ymm13
        rorxq $39, %r15, %r15
        vmovdqa %ymm15, -32(%r9)
        movq 1368(%rsp), %r12
        vpxor %ymm15, %ymm8, %ymm8
        vpandn %ymm11, %ymm10, %ymm15
        xorq 1648(%rsp), %r12
        vpxor %ymm14, %ymm15, %ymm15
        rorxq $56, %r12, %r12
        vpxor 64(%rcx), %ymm0, %ymm14
        movq 1376(%rsp), %r13
        vmovdqa %ymm15, 0(%r9)
        xorq 1616(%rsp), %r13
        vpxor %ymm15, %ymm9, %ymm9
        rorxq $46, %r13, %r13
        vpandn %ymm12, %ymm11, %ymm15
        andnq %r15, %rbp, %r14
        vpxor 96(%rdi), %ymm2, %ymm12
        xorq %rbx, %r14
        vpxor -96(%rdi), %ymm1, %ymm11
        movq %r14, 1496(%rsp)
        vpxor -128(%rcx), %ymm4, %ymm4
        andnq %r12, %r15, %r14
        vpxor 96(%rcx), %ymm1, %ymm1
        xorq %rbp, %r14
        vpxor 32(%rsp), %ymm6, %ymm6
        movq %r14, 1504(%rsp)
        vpxor %ymm10, %ymm15, %ymm15
        andnq %r13, %r12, %r14
        vpxor 288(%rdi), %ymm3, %ymm10
        xorq %r15, %r14
        vmovdqa %ymm15, -128(%r9)
        movq %r14, 1512(%rsp)
        vpxor %ymm5, %ymm15, %ymm5
        andnq %rbx, %r13, %r14
        vpsrlq $20, %ymm13, %ymm15
        xorq %r12, %r14
        vpsllq $44, %ymm13, %ymm13
        vpxor 128(%rdi), %ymm3, %ymm3
        movq %r14, 1520(%rsp)
        vpxor -64(%rdi), %ymm2, %ymm2
        andnq %rbp, %rbx, %r14
        vpxor -96(%rcx), %ymm0, %ymm0
        xorq %r13, %r14
        vpor %ymm15, %ymm13, %ymm13
        movq %r14, 1528(%rsp)
        vpsrlq $10, %ymm14, %ymm15
        movq 1248(%rsp), %rbx
        vpsllq $54, %ymm14, %ymm14
        xorq 1648(%rsp), %rbx
        vpor %ymm15, %ymm14, %ymm14
        rorxq $37, %rbx, %rbx
        vpsrlq $27, %ymm11, %ymm15
        movq 1256(%rsp), %rbp
        vpsllq $37, %ymm11, %ymm11
        xorq 1616(%rsp), %rbp
        vpor %ymm15, %ymm11, %ymm11
        rorxq $28, %rbp, %rbp
        vpsrlq $22, %ymm12, %ymm15
        movq 1304(%rsp), %r15
        vpsllq $42, %ymm12, %ymm12
        xorq 1624(%rsp), %r15
        vpxor 0(%rsp), %ymm5, %ymm5
        rorxq $54, %r15, %r15
        vpor %ymm15, %ymm12, %ymm12
        movq 1352(%rsp), %r12
        vpsrlq $3, %ymm10, %ymm15
        xorq 1632(%rsp), %r12
        vpsllq $61, %ymm10, %ymm10
        rorxq $49, %r12, %r12
        vpor %ymm15, %ymm10, %ymm10
        vpandn %ymm11, %ymm14, %ymm15
        movq 1400(%rsp), %r13
        vpxor %ymm13, %ymm15, %ymm15
        xorq 1640(%rsp), %r13
        vmovdqa %ymm15, 64(%rax)
        rorxq $8, %r13, %r13
        vpxor %ymm15, %ymm8, %ymm8
        andnq %r15, %rbp, %r14
        vpandn %ymm12, %ymm11, %ymm15
        xorq %rbx, %r14
        vpxor %ymm14, %ymm15, %ymm15
        movq %r14, 1536(%rsp)
        vmovdqa %ymm15, 96(%rax)
        andnq %r12, %r15, %r14
        vpxor %ymm15, %ymm9, %ymm9
        xorq %rbp, %r14
        vpandn %ymm10, %ymm12, %ymm15
        movq %r14, 1544(%rsp)
        vpxor %ymm11, %ymm15, %ymm11
        andnq %r13, %r12, %r14
        vpandn %ymm13, %ymm10, %ymm15
        xorq %r15, %r14
        vpxor %ymm12, %ymm15, %ymm12
        movq %r14, 1552(%rsp)
        vpandn %ymm14, %ymm13, %ymm15
        andnq %rbx, %r13, %r14
        vpxor %ymm10, %ymm15, %ymm10
        xorq %r12, %r14
        vpsrlq $26, %ymm1, %ymm15
        movq %r14, 1560(%rsp)
        vpsllq $38, %ymm1, %ymm1
        andnq %rbp, %rbx, %r14
        vpor %ymm1, %ymm15, %ymm1
        vpsrlq $30, %ymm2, %ymm15
        xorq %r13, %r14
        vpsllq $34, %ymm2, %ymm2
        movq %r14, 1568(%rsp)
        vpor %ymm2, %ymm15, %ymm2
        movq 1232(%rsp), %rbx
        vpsrlq $37, %ymm3, %ymm15
        xorq 1632(%rsp), %rbx
        vpsllq $27, %ymm3, %ymm3
        rorxq $2, %rbx, %rbx
        vpxor %ymm5, %ymm11, %ymm5
        movq 1280(%rsp), %rbp
        vpxor %ymm6, %ymm12, %ymm6
        xorq 1640(%rsp), %rbp
        vpor %ymm3, %ymm15, %ymm3
        rorxq $9, %rbp, %rbp
        vpsrlq $53, %ymm4, %ymm15
        movq 1328(%rsp), %r15
        vpsllq $11, %ymm4, %ymm4
        xorq 1648(%rsp), %r15
        vpxor %ymm7, %ymm10, %ymm7
        rorxq $25, %r15, %r15
        vpor %ymm4, %ymm15, %ymm4
        movq 1336(%rsp), %r12
        vpsrlq $51, %ymm0, %ymm15
        xorq 1616(%rsp), %r12
        vpsllq $13, %ymm0, %ymm0
        rorxq $23, %r12, %r12
        vpor %ymm0, %ymm15, %ymm0
        movq 1384(%rsp), %r13
        vpandn %ymm3, %ymm2, %ymm15
        xorq 1624(%rsp), %r13
        vpxor %ymm1, %ymm15, %ymm13
        vpandn %ymm4, %ymm3, %ymm15
        rorxq $62, %r13, %r13
        vpxor %ymm2, %ymm15, %ymm15
        andnq %r15, %rbp, %r14
        vmovdqa %ymm15, 32(%r9)
        xorq %rbx, %r14
        vpxor %ymm5, %ymm15, %ymm5
        movq %r14, 1576(%rsp)
        vpandn %ymm0, %ymm4, %ymm15
        andnq %r12, %r15, %r14
        vpxor %ymm13, %ymm9, %ymm9
        xorq %rbp, %r14
        vpxor %ymm3, %ymm15, %ymm15
        movq %r14, 1584(%rsp)
        vmovdqa %ymm15, 64(%r9)
        andnq %r13, %r12, %r14
        vpxor %ymm6, %ymm15, %ymm6
        xorq %r15, %r14
        vpandn %ymm1, %ymm0, %ymm15
        movq %r14, 1592(%rsp)
        vpxor %ymm4, %ymm15, %ymm14
        andnq %rbx, %r13, %r14
        vpandn %ymm2, %ymm1, %ymm15
        xorq %r12, %r14
        vpxor %ymm0, %ymm15, %ymm15
        movq %r14, 1600(%rsp)
        vpxor %ymm7, %ymm14, %ymm7
        andnq %rbp, %rbx, %r14
        vpxor %ymm15, %ymm8, %ymm8
        xorq %r13, %r14
        cmpq %r10, %rsi
        movq %r14, 1608(%rsp)
        jne Lpq_second
        addq $32, %rsi
        subq $128, %rdi
        movq 608(%rsp), %rcx
        /* Theta uses ymm4 for the right shifts. C0 dies before D4. */
        vpsrlq $63, %ymm6, %ymm4
        vpaddq %ymm6, %ymm6, %ymm0
        vpor %ymm4, %ymm0, %ymm0
        vpxor %ymm9, %ymm0, %ymm0
        vpsrlq $63, %ymm7, %ymm4
        vpaddq %ymm7, %ymm7, %ymm1
        vpor %ymm4, %ymm1, %ymm1
        vpxor %ymm5, %ymm1, %ymm1
        vpsrlq $63, %ymm8, %ymm4
        vpaddq %ymm8, %ymm8, %ymm2
        vpor %ymm4, %ymm2, %ymm2
        vpxor %ymm6, %ymm2, %ymm2
        vpsrlq $63, %ymm9, %ymm4
        vpaddq %ymm9, %ymm9, %ymm3
        vpor %ymm4, %ymm3, %ymm3
        vpxor %ymm7, %ymm3, %ymm3
        vpsrlq $63, %ymm5, %ymm4
        vpaddq %ymm5, %ymm5, %ymm5
        vpor %ymm4, %ymm5, %ymm4
        vpxor %ymm8, %ymm4, %ymm4
        cmpw $0, 8(%r8)
        jne Lpq_chain
        /* The last chi has no parities to feed. Transpose the outputs
         * as pairs of words and write the two halves separately. */
        movzwq 0(%r8), %rax
        addq %rcx, %rax
        movzwq 2(%r8), %r9
        addq %rcx, %r9
        movzwq 4(%r8), %r10
        addq %rcx, %r10
        movzwq 6(%r8), %r8
        addq %rcx, %r8
        /* Park one carried word beyond the scratch bank
         * to free a temporary for the first output transpose. */
        vmovdqa %ymm12, 608(%rsp)
        /* Final rho bias is 4 since 23*36 + 4 = 13*64. */
        vpxor %ymm10, %ymm2, %ymm10
        vpxor %ymm13, %ymm4, %ymm13
        vpxor 0(%rsp), %ymm0, %ymm5
        vpxor 192(%rsp), %ymm1, %ymm6
        vpxor 480(%rsp), %ymm3, %ymm7
        vpsrlq $60, %ymm5, %ymm8
        vpsllq $4, %ymm5, %ymm5
        vpor %ymm8, %ymm5, %ymm5
        vpshufb 128(%rdx), %ymm6, %ymm6
        vpsrlq $17, %ymm10, %ymm8
        vpsllq $47, %ymm10, %ymm10
        vpor %ymm8, %ymm10, %ymm10
        vpsrlq $39, %ymm7, %ymm8
        vpsllq $25, %ymm7, %ymm7
        vpor %ymm8, %ymm7, %ymm7
        vpsrlq $46, %ymm13, %ymm8
        vpsllq $18, %ymm13, %ymm13
        vpor %ymm8, %ymm13, %ymm13
        vpandn %ymm10, %ymm6, %ymm8
        vpxor %ymm5, %ymm8, %ymm8
        vpxor 0(%rsi), %ymm8, %ymm8
        vmovdqa %ymm8, 0(%rdi)
        vpandn %ymm7, %ymm10, %ymm9
        vpxor %ymm6, %ymm9, %ymm9
        vmovdqa %ymm9, 32(%rdi)
        vpandn %ymm13, %ymm7, %ymm12
        vpxor %ymm10, %ymm12, %ymm12
        vmovdqa %ymm12, 64(%rdi)
        vpandn %ymm5, %ymm13, %ymm10
        vpxor %ymm7, %ymm10, %ymm10
        vmovdqa %ymm10, 96(%rdi)
        vpunpcklqdq %ymm9, %ymm8, %ymm7
        vpunpckhqdq %ymm9, %ymm8, %ymm8
        vpunpcklqdq %ymm10, %ymm12, %ymm9
        vpunpckhqdq %ymm10, %ymm12, %ymm12
        vperm2i128 $0x20, %ymm9, %ymm7, %ymm10
        vmovdqu %ymm10, 0(%rax)
        vperm2i128 $0x31, %ymm9, %ymm7, %ymm7
        vmovdqu %ymm7, 0(%r10)
        vperm2i128 $0x20, %ymm12, %ymm8, %ymm10
        vmovdqu %ymm10, 0(%r9)
        vperm2i128 $0x31, %ymm12, %ymm8, %ymm8
        vmovdqu %ymm8, 0(%r8)
        vpandn %ymm6, %ymm5, %ymm7
        vpxor %ymm13, %ymm7, %ymm7
        vmovdqa %ymm7, 128(%rdi)
        /* Output row 1. */
        vpxor %ymm11, %ymm0, %ymm11
        vpxor %ymm14, %ymm2, %ymm14
        vpxor 96(%rsp), %ymm3, %ymm5
        vpxor 288(%rsp), %ymm4, %ymm6
        vpxor 416(%rsp), %ymm1, %ymm8
        vpshufd $0xb1, %ymm5, %ymm5
        vpshufb 64(%rdx), %ymm6, %ymm6
        vpsrlq $57, %ymm11, %ymm9
        vpsllq $7, %ymm11, %ymm11
        vpor %ymm9, %ymm11, %ymm11
        vpsrlq $15, %ymm8, %ymm9
        vpsllq $49, %ymm8, %ymm8
        vpor %ymm9, %ymm8, %ymm8
        vpsrlq $63, %ymm14, %ymm9
        vpsllq $1, %ymm14, %ymm14
        vpor %ymm9, %ymm14, %ymm14
        vpandn %ymm11, %ymm6, %ymm9
        vpxor %ymm5, %ymm9, %ymm9
        vmovdqa %ymm9, 160(%rdi)
        vpandn %ymm8, %ymm11, %ymm10
        vpxor %ymm6, %ymm10, %ymm10
        vmovdqa %ymm10, 192(%rdi)
        vpandn %ymm14, %ymm8, %ymm12
        vpxor %ymm11, %ymm12, %ymm12
        vmovdqa %ymm12, 224(%rdi)
        vpunpcklqdq %ymm9, %ymm7, %ymm11
        vpunpckhqdq %ymm9, %ymm7, %ymm7
        vpunpcklqdq %ymm12, %ymm10, %ymm9
        vpunpckhqdq %ymm12, %ymm10, %ymm10
        vperm2i128 $0x20, %ymm9, %ymm11, %ymm12
        vmovdqu %ymm12, 32(%rax)
        vperm2i128 $0x31, %ymm9, %ymm11, %ymm11
        vmovdqu %ymm11, 32(%r10)
        vperm2i128 $0x20, %ymm10, %ymm7, %ymm12
        vmovdqu %ymm12, 32(%r9)
        vperm2i128 $0x31, %ymm10, %ymm7, %ymm7
        vmovdqu %ymm7, 32(%r8)
        vpandn %ymm5, %ymm14, %ymm7
        vpxor %ymm8, %ymm7, %ymm7
        vmovdqa %ymm7, 256(%rdi)
        vpandn %ymm6, %ymm5, %ymm8
        vpxor %ymm14, %ymm8, %ymm8
        vmovdqa %ymm8, 288(%rdi)
        /* Output row 2. */
        vpxor 32(%rsp), %ymm1, %ymm5
        vpxor 224(%rsp), %ymm2, %ymm6
        vpxor 320(%rsp), %ymm3, %ymm9
        vpxor 512(%rsp), %ymm4, %ymm10
        vpxor 544(%rsp), %ymm0, %ymm11
        vpsrlq $59, %ymm5, %ymm12
        vpsllq $5, %ymm5, %ymm5
        vpor %ymm12, %ymm5, %ymm5
        vpsrlq $54, %ymm6, %ymm12
        vpsllq $10, %ymm6, %ymm6
        vpor %ymm12, %ymm6, %ymm6
        vpsrlq $35, %ymm9, %ymm12
        vpsllq $29, %ymm9, %ymm9
        vpor %ymm12, %ymm9, %ymm9
        vpsrlq $52, %ymm10, %ymm12
        vpsllq $12, %ymm10, %ymm10
        vpor %ymm12, %ymm10, %ymm10
        vpsrlq $42, %ymm11, %ymm12
        vpsllq $22, %ymm11, %ymm11
        vpor %ymm12, %ymm11, %ymm11
        vpandn %ymm9, %ymm6, %ymm12
        vpxor %ymm5, %ymm12, %ymm12
        vmovdqa %ymm12, 320(%rdi)
        vpandn %ymm10, %ymm9, %ymm13
        vpxor %ymm6, %ymm13, %ymm13
        vmovdqa %ymm13, 352(%rdi)
        vpunpcklqdq %ymm8, %ymm7, %ymm14
        vpunpckhqdq %ymm8, %ymm7, %ymm7
        vpunpcklqdq %ymm13, %ymm12, %ymm8
        vpunpckhqdq %ymm13, %ymm12, %ymm12
        vperm2i128 $0x20, %ymm8, %ymm14, %ymm13
        vmovdqu %ymm13, 64(%rax)
        vperm2i128 $0x31, %ymm8, %ymm14, %ymm14
        vmovdqu %ymm14, 64(%r10)
        vperm2i128 $0x20, %ymm12, %ymm7, %ymm13
        vmovdqu %ymm13, 64(%r9)
        vperm2i128 $0x31, %ymm12, %ymm7, %ymm7
        vmovdqu %ymm7, 64(%r8)
        vpandn %ymm11, %ymm10, %ymm7
        vpxor %ymm9, %ymm7, %ymm7
        vmovdqa %ymm7, 384(%rdi)
        vpandn %ymm5, %ymm11, %ymm8
        vpxor %ymm10, %ymm8, %ymm8
        vmovdqa %ymm8, 416(%rdi)
        vpandn %ymm6, %ymm5, %ymm9
        vpxor %ymm11, %ymm9, %ymm9
        vmovdqa %ymm9, 448(%rdi)
        /* Output row 3. */
        vpxor %ymm15, %ymm3, %ymm15
        vpxor 128(%rsp), %ymm4, %ymm5
        vpxor 160(%rsp), %ymm0, %ymm6
        vpxor 608(%rsp), %ymm1, %ymm10
        vpxor 448(%rsp), %ymm2, %ymm11
        vpsrlq $33, %ymm5, %ymm12
        vpsllq $31, %ymm5, %ymm5
        vpor %ymm12, %ymm5, %ymm5
        vpshufb 160(%rdx), %ymm6, %ymm6
        vpsrlq $50, %ymm10, %ymm12
        vpsllq $14, %ymm10, %ymm10
        vpor %ymm12, %ymm10, %ymm10
        vpsrlq $45, %ymm11, %ymm12
        vpsllq $19, %ymm11, %ymm11
        vpor %ymm12, %ymm11, %ymm11
        vpsrlq $4, %ymm15, %ymm12
        vpsllq $60, %ymm15, %ymm15
        vpor %ymm12, %ymm15, %ymm15
        vpandn %ymm10, %ymm6, %ymm12
        vpxor %ymm5, %ymm12, %ymm12
        vmovdqa %ymm12, 480(%rdi)
        vpunpcklqdq %ymm8, %ymm7, %ymm13
        vpunpckhqdq %ymm8, %ymm7, %ymm7
        vpunpcklqdq %ymm12, %ymm9, %ymm8
        vpunpckhqdq %ymm12, %ymm9, %ymm9
        vperm2i128 $0x20, %ymm8, %ymm13, %ymm12
        vmovdqu %ymm12, 96(%rax)
        vperm2i128 $0x31, %ymm8, %ymm13, %ymm13
        vmovdqu %ymm13, 96(%r10)
        vperm2i128 $0x20, %ymm9, %ymm7, %ymm12
        vmovdqu %ymm12, 96(%r9)
        vperm2i128 $0x31, %ymm9, %ymm7, %ymm7
        vmovdqu %ymm7, 96(%r8)
        vpandn %ymm11, %ymm10, %ymm7
        vpxor %ymm6, %ymm7, %ymm7
        vmovdqa %ymm7, 512(%rdi)
        vpandn %ymm15, %ymm11, %ymm8
        vpxor %ymm10, %ymm8, %ymm8
        vmovdqa %ymm8, 544(%rdi)
        vpandn %ymm5, %ymm15, %ymm9
        vpxor %ymm11, %ymm9, %ymm9
        vmovdqa %ymm9, 576(%rdi)
        vpandn %ymm6, %ymm5, %ymm10
        vpxor %ymm15, %ymm10, %ymm10
        vmovdqa %ymm10, 608(%rdi)
        vpunpcklqdq %ymm8, %ymm7, %ymm5
        vpunpckhqdq %ymm8, %ymm7, %ymm7
        vpunpcklqdq %ymm10, %ymm9, %ymm8
        vpunpckhqdq %ymm10, %ymm9, %ymm9
        vperm2i128 $0x20, %ymm8, %ymm5, %ymm10
        vmovdqu %ymm10, 128(%rax)
        vperm2i128 $0x31, %ymm8, %ymm5, %ymm5
        vmovdqu %ymm5, 128(%r10)
        vperm2i128 $0x20, %ymm9, %ymm7, %ymm10
        vmovdqu %ymm10, 128(%r9)
        vperm2i128 $0x31, %ymm9, %ymm7, %ymm7
        vmovdqu %ymm7, 128(%r8)
        /* Output row 4. */
        vpxor 64(%rsp), %ymm2, %ymm5
        vpxor 256(%rsp), %ymm3, %ymm6
        vpxor 352(%rsp), %ymm4, %ymm7
        vpxor 384(%rsp), %ymm0, %ymm8
        vpxor 576(%rsp), %ymm1, %ymm9
        vpsrlq $62, %ymm5, %ymm0
        vpsllq $2, %ymm5, %ymm5
        vpor %ymm0, %ymm5, %ymm5
        vpsrlq $5, %ymm6, %ymm0
        vpsllq $59, %ymm6, %ymm6
        vpor %ymm0, %ymm6, %ymm6
        vpsrlq $21, %ymm7, %ymm0
        vpsllq $43, %ymm7, %ymm7
        vpor %ymm0, %ymm7, %ymm7
        vpsrlq $19, %ymm8, %ymm0
        vpsllq $45, %ymm8, %ymm8
        vpor %ymm0, %ymm8, %ymm8
        vpsrlq $58, %ymm9, %ymm0
        vpsllq $6, %ymm9, %ymm9
        vpor %ymm0, %ymm9, %ymm9
        vpandn %ymm7, %ymm6, %ymm0
        vpxor %ymm5, %ymm0, %ymm0
        vmovdqa %ymm0, 640(%rdi)
        vpandn %ymm8, %ymm7, %ymm1
        vpxor %ymm6, %ymm1, %ymm1
        vmovdqa %ymm1, 672(%rdi)
        vpandn %ymm9, %ymm8, %ymm2
        vpxor %ymm7, %ymm2, %ymm2
        vmovdqa %ymm2, 704(%rdi)
        vpandn %ymm5, %ymm9, %ymm3
        vpxor %ymm8, %ymm3, %ymm3
        vmovdqa %ymm3, 736(%rdi)
        vpunpcklqdq %ymm1, %ymm0, %ymm4
        vpunpckhqdq %ymm1, %ymm0, %ymm0
        vpunpcklqdq %ymm3, %ymm2, %ymm1
        vpunpckhqdq %ymm3, %ymm2, %ymm2
        vperm2i128 $0x20, %ymm1, %ymm4, %ymm3
        vmovdqu %ymm3, 160(%rax)
        vperm2i128 $0x31, %ymm1, %ymm4, %ymm4
        vmovdqu %ymm4, 160(%r10)
        vperm2i128 $0x20, %ymm2, %ymm0, %ymm3
        vmovdqu %ymm3, 160(%r9)
        vperm2i128 $0x31, %ymm2, %ymm0, %ymm0
        vmovdqu %ymm0, 160(%r8)
        vpandn %ymm6, %ymm5, %ymm0
        vpxor %ymm9, %ymm0, %ymm0
        vmovdqa %ymm0, 768(%rdi)
        vmovq %xmm0, 192(%rax)
        vmovhpd %xmm0, 192(%r9)
        vextracti128 $1, %ymm0, %xmm0
        vmovq %xmm0, 192(%r10)
        vmovhpd %xmm0, 192(%r8)
        jmp Lpq_done
Lpq_chain:
        /* Only the three matrix rates leave this intermediate
         * permutation. XOR the next block into lane zero before
         * saving the state, while chi outputs are still live. */
        movq 656(%rsp), %rax
        addq $136, %rax
        movq %rax, 656(%rsp)
        leaq 10(%r8), %r9
        movq %r9, 648(%rsp)
        movzwq 2(%r8), %r9
        addq %rcx, %r9
        movzwq 4(%r8), %r10
        addq %rcx, %r10
        movzwq 6(%r8), %r8
        addq %rcx, %r8
        vmovdqa %ymm12, 608(%rsp)
        /* Final rho bias is 4 since 23*36 + 4 = 13*64. */
        vpxor %ymm10, %ymm2, %ymm10
        vpxor %ymm13, %ymm4, %ymm13
        vpxor 0(%rsp), %ymm0, %ymm5
        vpxor 192(%rsp), %ymm1, %ymm6
        vpxor 480(%rsp), %ymm3, %ymm7
        vpsrlq $60, %ymm5, %ymm8
        vpsllq $4, %ymm5, %ymm5
        vpor %ymm8, %ymm5, %ymm5
        vpshufb 128(%rdx), %ymm6, %ymm6
        vpsrlq $17, %ymm10, %ymm8
        vpsllq $47, %ymm10, %ymm10
        vpor %ymm8, %ymm10, %ymm10
        vpsrlq $39, %ymm7, %ymm8
        vpsllq $25, %ymm7, %ymm7
        vpor %ymm8, %ymm7, %ymm7
        vpsrlq $46, %ymm13, %ymm8
        vpsllq $18, %ymm13, %ymm13
        vpor %ymm8, %ymm13, %ymm13
        vpandn %ymm10, %ymm6, %ymm8
        vpxor %ymm5, %ymm8, %ymm8
        vpxor 0(%rsi), %ymm8, %ymm8
        vmovq 0(%rax), %xmm9
        vpxor %ymm9, %ymm8, %ymm8
        vmovdqa %ymm8, 0(%rdi)
        vpandn %ymm7, %ymm10, %ymm9
        vpxor %ymm6, %ymm9, %ymm9
        vmovq 8(%rax), %xmm12
        vpxor %ymm12, %ymm9, %ymm9
        vmovdqa %ymm9, 32(%rdi)
        vpandn %ymm13, %ymm7, %ymm12
        vpxor %ymm10, %ymm12, %ymm12
        vmovq 16(%rax), %xmm10
        vpxor %ymm10, %ymm12, %ymm12
        vmovdqa %ymm12, 64(%rdi)
        vpandn %ymm5, %ymm13, %ymm10
        vpxor %ymm7, %ymm10, %ymm10
        vmovq 24(%rax), %xmm7
        vpxor %ymm7, %ymm10, %ymm10
        vmovdqa %ymm10, 96(%rdi)
        vpunpcklqdq %ymm9, %ymm8, %ymm7
        vpunpckhqdq %ymm9, %ymm8, %ymm8
        vpunpcklqdq %ymm10, %ymm12, %ymm9
        vpunpckhqdq %ymm10, %ymm12, %ymm12
        vperm2i128 $0x31, %ymm9, %ymm7, %ymm7
        vmovdqu %ymm7, 0(%r10)
        vinserti128 $1, %xmm12, %ymm8, %ymm9
        vmovdqu %ymm9, 0(%r9)
        vperm2i128 $0x31, %ymm12, %ymm8, %ymm8
        vmovdqu %ymm8, 0(%r8)
        vpandn %ymm6, %ymm5, %ymm7
        vpxor %ymm13, %ymm7, %ymm7
        vmovq 32(%rax), %xmm8
        vpxor %ymm8, %ymm7, %ymm7
        vmovdqa %ymm7, 128(%rdi)
        /* Output row 1. */
        vpxor %ymm11, %ymm0, %ymm11
        vpxor %ymm14, %ymm2, %ymm14
        vpxor 96(%rsp), %ymm3, %ymm5
        vpxor 288(%rsp), %ymm4, %ymm6
        vpxor 416(%rsp), %ymm1, %ymm8
        vpshufd $0xb1, %ymm5, %ymm5
        vpshufb 64(%rdx), %ymm6, %ymm6
        vpsrlq $57, %ymm11, %ymm9
        vpsllq $7, %ymm11, %ymm11
        vpor %ymm9, %ymm11, %ymm11
        vpsrlq $15, %ymm8, %ymm9
        vpsllq $49, %ymm8, %ymm8
        vpor %ymm9, %ymm8, %ymm8
        vpsrlq $63, %ymm14, %ymm9
        vpsllq $1, %ymm14, %ymm14
        vpor %ymm9, %ymm14, %ymm14
        vpandn %ymm11, %ymm6, %ymm9
        vpxor %ymm5, %ymm9, %ymm9
        vmovq 40(%rax), %xmm10
        vpxor %ymm10, %ymm9, %ymm9
        vmovdqa %ymm9, 160(%rdi)
        vpandn %ymm8, %ymm11, %ymm10
        vpxor %ymm6, %ymm10, %ymm10
        vmovq 48(%rax), %xmm12
        vpxor %ymm12, %ymm10, %ymm10
        vmovdqa %ymm10, 192(%rdi)
        vpandn %ymm14, %ymm8, %ymm12
        vpxor %ymm11, %ymm12, %ymm12
        vmovq 56(%rax), %xmm11
        vpxor %ymm11, %ymm12, %ymm12
        vmovdqa %ymm12, 224(%rdi)
        vpunpcklqdq %ymm9, %ymm7, %ymm11
        vpunpckhqdq %ymm9, %ymm7, %ymm7
        vpunpcklqdq %ymm12, %ymm10, %ymm9
        vpunpckhqdq %ymm12, %ymm10, %ymm10
        vperm2i128 $0x31, %ymm9, %ymm11, %ymm11
        vmovdqu %ymm11, 32(%r10)
        vinserti128 $1, %xmm10, %ymm7, %ymm9
        vmovdqu %ymm9, 32(%r9)
        vperm2i128 $0x31, %ymm10, %ymm7, %ymm7
        vmovdqu %ymm7, 32(%r8)
        vpandn %ymm5, %ymm14, %ymm7
        vpxor %ymm8, %ymm7, %ymm7
        vmovq 64(%rax), %xmm9
        vpxor %ymm9, %ymm7, %ymm7
        vmovdqa %ymm7, 256(%rdi)
        vpandn %ymm6, %ymm5, %ymm8
        vpxor %ymm14, %ymm8, %ymm8
        vmovq 72(%rax), %xmm9
        vpxor %ymm9, %ymm8, %ymm8
        vmovdqa %ymm8, 288(%rdi)
        /* Output row 2. */
        vpxor 32(%rsp), %ymm1, %ymm5
        vpxor 224(%rsp), %ymm2, %ymm6
        vpxor 320(%rsp), %ymm3, %ymm9
        vpxor 512(%rsp), %ymm4, %ymm10
        vpxor 544(%rsp), %ymm0, %ymm11
        vpsrlq $59, %ymm5, %ymm12
        vpsllq $5, %ymm5, %ymm5
        vpor %ymm12, %ymm5, %ymm5
        vpsrlq $54, %ymm6, %ymm12
        vpsllq $10, %ymm6, %ymm6
        vpor %ymm12, %ymm6, %ymm6
        vpsrlq $35, %ymm9, %ymm12
        vpsllq $29, %ymm9, %ymm9
        vpor %ymm12, %ymm9, %ymm9
        vpsrlq $52, %ymm10, %ymm12
        vpsllq $12, %ymm10, %ymm10
        vpor %ymm12, %ymm10, %ymm10
        vpsrlq $42, %ymm11, %ymm12
        vpsllq $22, %ymm11, %ymm11
        vpor %ymm12, %ymm11, %ymm11
        vpandn %ymm9, %ymm6, %ymm12
        vpxor %ymm5, %ymm12, %ymm12
        vmovq 80(%rax), %xmm13
        vpxor %ymm13, %ymm12, %ymm12
        vmovdqa %ymm12, 320(%rdi)
        vpandn %ymm10, %ymm9, %ymm13
        vpxor %ymm6, %ymm13, %ymm13
        vmovq 88(%rax), %xmm14
        vpxor %ymm14, %ymm13, %ymm13
        vmovdqa %ymm13, 352(%rdi)
        vpunpcklqdq %ymm8, %ymm7, %ymm14
        vpunpckhqdq %ymm8, %ymm7, %ymm7
        vpunpcklqdq %ymm13, %ymm12, %ymm8
        vpunpckhqdq %ymm13, %ymm12, %ymm12
        vperm2i128 $0x31, %ymm8, %ymm14, %ymm14
        vmovdqu %ymm14, 64(%r10)
        vinserti128 $1, %xmm12, %ymm7, %ymm8
        vmovdqu %ymm8, 64(%r9)
        vperm2i128 $0x31, %ymm12, %ymm7, %ymm7
        vmovdqu %ymm7, 64(%r8)
        vpandn %ymm11, %ymm10, %ymm7
        vpxor %ymm9, %ymm7, %ymm7
        vmovq 96(%rax), %xmm12
        vpxor %ymm12, %ymm7, %ymm7
        vmovdqa %ymm7, 384(%rdi)
        vpandn %ymm5, %ymm11, %ymm8
        vpxor %ymm10, %ymm8, %ymm8
        vmovq 104(%rax), %xmm12
        vpxor %ymm12, %ymm8, %ymm8
        vmovdqa %ymm8, 416(%rdi)
        vpandn %ymm6, %ymm5, %ymm9
        vpxor %ymm11, %ymm9, %ymm9
        vmovq 112(%rax), %xmm12
        vpxor %ymm12, %ymm9, %ymm9
        vmovdqa %ymm9, 448(%rdi)
        /* Output row 3. */
        vpxor %ymm15, %ymm3, %ymm15
        vpxor 128(%rsp), %ymm4, %ymm5
        vpxor 160(%rsp), %ymm0, %ymm6
        vpxor 608(%rsp), %ymm1, %ymm10
        vpxor 448(%rsp), %ymm2, %ymm11
        vpsrlq $33, %ymm5, %ymm12
        vpsllq $31, %ymm5, %ymm5
        vpor %ymm12, %ymm5, %ymm5
        vpshufb 160(%rdx), %ymm6, %ymm6
        vpsrlq $50, %ymm10, %ymm12
        vpsllq $14, %ymm10, %ymm10
        vpor %ymm12, %ymm10, %ymm10
        vpsrlq $45, %ymm11, %ymm12
        vpsllq $19, %ymm11, %ymm11
        vpor %ymm12, %ymm11, %ymm11
        vpsrlq $4, %ymm15, %ymm12
        vpsllq $60, %ymm15, %ymm15
        vpor %ymm12, %ymm15, %ymm15
        vpandn %ymm10, %ymm6, %ymm12
        vpxor %ymm5, %ymm12, %ymm12
        vmovq 120(%rax), %xmm13
        vpxor %ymm13, %ymm12, %ymm12
        vmovdqa %ymm12, 480(%rdi)
        vpunpcklqdq %ymm8, %ymm7, %ymm13
        vpunpckhqdq %ymm8, %ymm7, %ymm7
        vpunpcklqdq %ymm12, %ymm9, %ymm8
        vpunpckhqdq %ymm12, %ymm9, %ymm9
        vperm2i128 $0x31, %ymm8, %ymm13, %ymm13
        vmovdqu %ymm13, 96(%r10)
        vinserti128 $1, %xmm9, %ymm7, %ymm8
        vmovdqu %ymm8, 96(%r9)
        vperm2i128 $0x31, %ymm9, %ymm7, %ymm7
        vmovdqu %ymm7, 96(%r8)
        vpandn %ymm11, %ymm10, %ymm7
        vpxor %ymm6, %ymm7, %ymm7
        vmovq 128(%rax), %xmm12
        vpxor %ymm12, %ymm7, %ymm7
        vmovdqa %ymm7, 512(%rdi)
        vpandn %ymm15, %ymm11, %ymm8
        vpxor %ymm10, %ymm8, %ymm8
        vmovdqa %ymm8, 544(%rdi)
        vpandn %ymm5, %ymm15, %ymm9
        vpxor %ymm11, %ymm9, %ymm9
        vmovdqa %ymm9, 576(%rdi)
        vpandn %ymm6, %ymm5, %ymm10
        vpxor %ymm15, %ymm10, %ymm10
        vmovdqa %ymm10, 608(%rdi)
        vpunpcklqdq %ymm8, %ymm7, %ymm5
        vpunpckhqdq %ymm8, %ymm7, %ymm7
        vpunpcklqdq %ymm10, %ymm9, %ymm8
        vpunpckhqdq %ymm10, %ymm9, %ymm9
        vperm2i128 $0x31, %ymm8, %ymm5, %ymm5
        vmovdqu %ymm5, 128(%r10)
        vinserti128 $1, %xmm9, %ymm7, %ymm8
        vmovdqu %ymm8, 128(%r9)
        vperm2i128 $0x31, %ymm9, %ymm7, %ymm7
        vmovdqu %ymm7, 128(%r8)
        /* Output row 4. */
        vpxor 64(%rsp), %ymm2, %ymm5
        vpxor 256(%rsp), %ymm3, %ymm6
        vpxor 352(%rsp), %ymm4, %ymm7
        vpxor 384(%rsp), %ymm0, %ymm8
        vpxor 576(%rsp), %ymm1, %ymm9
        vpsrlq $62, %ymm5, %ymm0
        vpsllq $2, %ymm5, %ymm5
        vpor %ymm0, %ymm5, %ymm5
        vpsrlq $5, %ymm6, %ymm0
        vpsllq $59, %ymm6, %ymm6
        vpor %ymm0, %ymm6, %ymm6
        vpsrlq $21, %ymm7, %ymm0
        vpsllq $43, %ymm7, %ymm7
        vpor %ymm0, %ymm7, %ymm7
        vpsrlq $19, %ymm8, %ymm0
        vpsllq $45, %ymm8, %ymm8
        vpor %ymm0, %ymm8, %ymm8
        vpsrlq $58, %ymm9, %ymm0
        vpsllq $6, %ymm9, %ymm9
        vpor %ymm0, %ymm9, %ymm9
        vpandn %ymm7, %ymm6, %ymm0
        vpxor %ymm5, %ymm0, %ymm0
        vmovdqa %ymm0, 640(%rdi)
        vpandn %ymm8, %ymm7, %ymm1
        vpxor %ymm6, %ymm1, %ymm1
        vmovdqa %ymm1, 672(%rdi)
        vpandn %ymm9, %ymm8, %ymm2
        vpxor %ymm7, %ymm2, %ymm2
        vmovdqa %ymm2, 704(%rdi)
        vpandn %ymm5, %ymm9, %ymm3
        vpxor %ymm8, %ymm3, %ymm3
        vmovdqa %ymm3, 736(%rdi)
        vmovhpd %xmm0, 160(%r9)
        vextracti128 $1, %ymm0, %xmm0
        vmovq %xmm0, 160(%r10)
        vmovhpd %xmm0, 160(%r8)
        vpandn %ymm6, %ymm5, %ymm0
        vpxor %ymm9, %ymm0, %ymm0
        vmovdqa %ymm0, 768(%rdi)
        subq $736, %rsi
        movq 640(%rsp), %rcx
        movq 648(%rsp), %r8
        jmp Lpq_squeeze
Lpq_done:
        vzeroupper
        movq %r11, %rsp
        popq %r15
        popq %r14
        popq %r13
        popq %r12
        popq %rbp
        popq %rbx
        .cfi_def_cfa_register %rsp
        retq
        .cfi_endproc

MLD_ASM_FN_SIZE(stream_avx2)

/* SysV. Preserve lane zero of the interleaved state in rdi.
 * rsi supplies rho and rdx the three nonces with SHAKE suffix.
 * VEX vmovq clears the top 192 bits for the zero padding. */
.balign 4
.global MLD_ASM_NAMESPACE(pq_group)
MLD_ASM_FN_SYMBOL(pq_group)
        .cfi_startproc
        vmovq 0(%rdi), %xmm0
        vpbroadcastq 0(%rsi), %ymm4
        vpblendd $0xfc, %ymm4, %ymm0, %ymm0
        vmovdqa %ymm0, 0(%rdi)
        vmovq 32(%rdi), %xmm1
        vpbroadcastq 8(%rsi), %ymm4
        vpblendd $0xfc, %ymm4, %ymm1, %ymm1
        vmovdqa %ymm1, 32(%rdi)
        vmovq 64(%rdi), %xmm2
        vpbroadcastq 16(%rsi), %ymm4
        vpblendd $0xfc, %ymm4, %ymm2, %ymm2
        vmovdqa %ymm2, 64(%rdi)
        vmovq 96(%rdi), %xmm3
        vpbroadcastq 24(%rsi), %ymm4
        vpblendd $0xfc, %ymm4, %ymm3, %ymm3
        vmovdqa %ymm3, 96(%rdi)
        vmovq 128(%rdi), %xmm0
        vpblendd $0xfc, (%rdx), %ymm0, %ymm0
        vmovdqa %ymm0, 128(%rdi)
        vmovq 160(%rdi), %xmm1
        vmovdqa %ymm1, 160(%rdi)
        vmovq 192(%rdi), %xmm2
        vmovdqa %ymm2, 192(%rdi)
        vmovq 224(%rdi), %xmm3
        vmovdqa %ymm3, 224(%rdi)
        vmovq 256(%rdi), %xmm0
        vmovdqa %ymm0, 256(%rdi)
        vmovq 288(%rdi), %xmm1
        vmovdqa %ymm1, 288(%rdi)
        vmovq 320(%rdi), %xmm2
        vmovdqa %ymm2, 320(%rdi)
        vmovq 352(%rdi), %xmm3
        vmovdqa %ymm3, 352(%rdi)
        vmovq 384(%rdi), %xmm0
        vmovdqa %ymm0, 384(%rdi)
        vmovq 416(%rdi), %xmm1
        vmovdqa %ymm1, 416(%rdi)
        vmovq 448(%rdi), %xmm2
        vmovdqa %ymm2, 448(%rdi)
        vmovq 480(%rdi), %xmm3
        vmovdqa %ymm3, 480(%rdi)
        vmovq 512(%rdi), %xmm0
        vmovdqa %ymm0, 512(%rdi)
        vmovq 544(%rdi), %xmm1
        vmovdqa %ymm1, 544(%rdi)
        vmovq 576(%rdi), %xmm2
        vmovdqa %ymm2, 576(%rdi)
        vmovq 608(%rdi), %xmm3
        vmovdqa %ymm3, 608(%rdi)
        vpcmpeqd %ymm5, %ymm5, %ymm5
        vpsllq $63, %ymm5, %ymm5
        vmovq 640(%rdi), %xmm0
        vpblendd $0xfc, %ymm5, %ymm0, %ymm0
        vmovdqa %ymm0, 640(%rdi)
        vmovq 672(%rdi), %xmm1
        vmovdqa %ymm1, 672(%rdi)
        vmovq 704(%rdi), %xmm2
        vmovdqa %ymm2, 704(%rdi)
        vmovq 736(%rdi), %xmm3
        vmovdqa %ymm3, 736(%rdi)
        vmovq 768(%rdi), %xmm0
        vmovdqa %ymm0, 768(%rdi)
        vzeroupper
        retq
        .cfi_endproc
MLD_ASM_FN_SIZE(pq_group)

/* SysV rdx supplies the last 288 bytes. Alternate between the state and the stack
 * for two rounds at a time. Save the round pointer on the stack so
 * the first three column parities can stay live while chi runs.
 * The last row consumes all five theta differences, freeing two
 * registers for the remaining parities. SysV rdi state, rsi iota. */
.text
.balign 16
.global MLD_ASM_NAMESPACE(pq_keccak)
MLD_ASM_FN_SYMBOL(pq_keccak)
        .cfi_startproc
        pushq %rbx
        .cfi_adjust_cfa_offset 8
        .cfi_offset %rbx, -16
        pushq %rbp
        .cfi_adjust_cfa_offset 8
        .cfi_offset %rbp, -24
        pushq %r12
        .cfi_adjust_cfa_offset 8
        .cfi_offset %r12, -32
        pushq %r13
        .cfi_adjust_cfa_offset 8
        .cfi_offset %r13, -40
        pushq %r14
        .cfi_adjust_cfa_offset 8
        .cfi_offset %r14, -48
        pushq %r15
        .cfi_adjust_cfa_offset 8
        .cfi_offset %r15, -56
        subq $248, %rsp
        .cfi_adjust_cfa_offset 248
        leaq 192(%rsi), %rax
        movq %rax, 208(%rsp)
        movq %rsi, 216(%rsp)
        leaq 272(%rdx), %rax
        movq %rax, 224(%rsp)
        addq $96, %rdi
Lpq_absorb288:
        movq 216(%rsp), %rax
        movq %rax, 200(%rsp)
        movq %rdx, 232(%rsp)
        cmpq 224(%rsp), %rdx
        je Lpq_pad288
        vmovdqu 0(%rdx), %ymm0
        vpxor -96(%rdi), %ymm0, %ymm0
        vmovdqu %ymm0, -96(%rdi)
        vmovdqu 32(%rdx), %ymm1
        vpxor -64(%rdi), %ymm1, %ymm1
        vmovdqu %ymm1, -64(%rdi)
        vmovdqu 64(%rdx), %ymm2
        vpxor -32(%rdi), %ymm2, %ymm2
        vmovdqu %ymm2, -32(%rdi)
        vmovdqu 96(%rdx), %ymm3
        vpxor 0(%rdi), %ymm3, %ymm3
        vmovdqu %ymm3, 0(%rdi)
        movq 128(%rdx), %rax
        xorq %rax, 32(%rdi)
        jmp Lpq_init288
Lpq_pad288:
        movq 0(%rdx), %rax
        movq 8(%rdx), %rbx
        xorq %rax, -96(%rdi)
        xorq %rbx, -88(%rdi)
        xorq $31, -80(%rdi)
        movabsq $0x8000000000000000, %rax
        xorq %rax, 32(%rdi)
Lpq_init288:
        movq -96(%rdi), %r14
        movq -88(%rdi), %r15
        movq -80(%rdi), %rsi
        movq -72(%rdi), %rbp
        movq -64(%rdi), %r8
        xorq -56(%rdi), %r14
        xorq -48(%rdi), %r15
        xorq -40(%rdi), %rsi
        xorq -32(%rdi), %rbp
        xorq -24(%rdi), %r8
        xorq -16(%rdi), %r14
        xorq -8(%rdi), %r15
        xorq 0(%rdi), %rsi
        xorq 8(%rdi), %rbp
        xorq 16(%rdi), %r8
        xorq 24(%rdi), %r14
        xorq 32(%rdi), %r15
        xorq 40(%rdi), %rsi
        xorq 48(%rdi), %rbp
        xorq 56(%rdi), %r8
        xorq 64(%rdi), %r14
        xorq 72(%rdi), %r15
        xorq 80(%rdi), %rsi
        xorq 88(%rdi), %rbp
        xorq 96(%rdi), %r8
        /* Carry words 22 and 24 until the next two Pi rows. */
        movq 80(%rdi), %rcx
        movq 96(%rdi), %rdx
Lpq_pair:
        /* Theta from the five live parities. */
        rorxq $63, %r15, %r9
        rorxq $63, %rsi, %r10
        rorxq $63, %rbp, %r11
        rorxq $63, %r8, %r12
        rorxq $63, %r14, %r13
        xorq %r8, %r9
        xorq %r14, %r10
        xorq %r15, %r11
        xorq %rsi, %r12
        xorq %rbp, %r13
        /* Pi row 0 and chi. */
        movq %r9, %rax
        movq %r10, %rbx
        movq %r11, %rsi
        movq %r12, %rbp
        xorq -96(%rdi), %rax
        xorq -48(%rdi), %rbx
        xorq 0(%rdi), %rsi
        xorq 48(%rdi), %rbp
        xorq %r13, %rdx
        rorxq $20, %rbx, %rbx
        rorxq $21, %rsi, %rsi
        rorxq $43, %rbp, %rbp
        rorxq $50, %rdx, %r8
        movq 200(%rsp), %r15
        andnq %rsi, %rbx, %r14
        xorq %rax, %r14
        xorq 0(%r15), %r14
        movq %r14, 0(%rsp)
        andnq %rbp, %rsi, %r15
        xorq %rbx, %r15
        movq %r15, 8(%rsp)
        andnq %r8, %rbp, %rdx
        xorq %rdx, %rsi
        movq %rsi, 16(%rsp)
        andnq %rax, %r8, %rdx
        xorq %rbp, %rdx
        movq %rdx, 24(%rsp)
        andnq %rbx, %rax, %rdx
        xorq %r8, %rdx
        movq %rdx, 32(%rsp)
        /* Pi row 1 and chi. */
        movq %r12, %rax
        movq %r13, %rbx
        movq %r10, %rbp
        xorq %r11, %rcx
        xorq -72(%rdi), %rax
        xorq -24(%rdi), %rbx
        xorq 32(%rdi), %rbp
        rorxq $3, %rcx, %r8
        movq %r9, %rcx
        xorq -16(%rdi), %rcx
        rorxq $36, %rax, %rax
        rorxq $44, %rbx, %rbx
        rorxq $61, %rcx, %rcx
        rorxq $19, %rbp, %rbp
        andnq %rcx, %rbx, %rdx
        xorq %rax, %rdx
        movq %rdx, 40(%rsp)
        xorq %rdx, %r14
        andnq %rbp, %rcx, %rdx
        xorq %rbx, %rdx
        movq %rdx, 48(%rsp)
        xorq %rdx, %r15
        andnq %r8, %rbp, %rdx
        xorq %rcx, %rdx
        movq %rdx, 56(%rsp)
        xorq %rdx, %rsi
        andnq %rax, %r8, %rdx
        xorq %rbp, %rdx
        movq %rdx, 64(%rsp)
        andnq %rbx, %rax, %rdx
        xorq %r8, %rdx
        movq %rdx, 72(%rsp)
        /* Pi row 2 and chi. */
        movq %r10, %rax
        movq %r11, %rbx
        movq %r12, %rcx
        movq %r13, %rbp
        movq %r9, %r8
        xorq -88(%rdi), %rax
        xorq -40(%rdi), %rbx
        xorq 8(%rdi), %rcx
        xorq 56(%rdi), %rbp
        xorq 64(%rdi), %r8
        rorxq $63, %rax, %rax
        rorxq $58, %rbx, %rbx
        rorxq $39, %rcx, %rcx
        rorxq $56, %rbp, %rbp
        rorxq $46, %r8, %r8
        andnq %rcx, %rbx, %rdx
        xorq %rax, %rdx
        movq %rdx, 80(%rsp)
        xorq %rdx, %r14
        andnq %rbp, %rcx, %rdx
        xorq %rbx, %rdx
        movq %rdx, 88(%rsp)
        xorq %rdx, %r15
        andnq %r8, %rbp, %rdx
        xorq %rcx, %rdx
        movq %rdx, 96(%rsp)
        xorq %rdx, %rsi
        andnq %rax, %r8, %rdx
        xorq %rbp, %rdx
        movq %rdx, 104(%rsp)
        andnq %rbx, %rax, %rdx
        xorq %r8, %rdx
        movq %rdx, 112(%rsp)
        /* Pi row 3 and chi. */
        movq %r13, %rax
        movq %r9, %rbx
        movq %r10, %rcx
        movq %r11, %rbp
        movq %r12, %r8
        xorq -64(%rdi), %rax
        xorq -56(%rdi), %rbx
        xorq -8(%rdi), %rcx
        xorq 40(%rdi), %rbp
        xorq 88(%rdi), %r8
        rorxq $37, %rax, %rax
        rorxq $28, %rbx, %rbx
        rorxq $54, %rcx, %rcx
        rorxq $49, %rbp, %rbp
        rorxq $8, %r8, %r8
        andnq %rcx, %rbx, %rdx
        xorq %rax, %rdx
        movq %rdx, 120(%rsp)
        xorq %rdx, %r14
        andnq %rbp, %rcx, %rdx
        xorq %rbx, %rdx
        movq %rdx, 128(%rsp)
        xorq %rdx, %r15
        andnq %r8, %rbp, %rdx
        xorq %rcx, %rdx
        movq %rdx, 136(%rsp)
        xorq %rdx, %rsi
        andnq %rax, %r8, %rdx
        xorq %rbp, %rdx
        movq %rdx, 144(%rsp)
        andnq %rbx, %rax, %rdx
        xorq %r8, %rdx
        movq %rdx, 152(%rsp)
        /* Pi row 4 and chi. */
        xorq -80(%rdi), %r11
        xorq -32(%rdi), %r12
        xorq 16(%rdi), %r13
        xorq 24(%rdi), %r9
        xorq 72(%rdi), %r10
        rorxq $2, %r11, %rax
        rorxq $9, %r12, %rbx
        rorxq $25, %r13, %rcx
        rorxq $23, %r9, %rbp
        rorxq $62, %r10, %r8
        movq 24(%rsp), %r12
        movq 32(%rsp), %r13
        xorq 64(%rsp), %r12
        xorq 72(%rsp), %r13
        xorq 104(%rsp), %r12
        xorq 112(%rsp), %r13
        xorq 144(%rsp), %r12
        xorq 152(%rsp), %r13
        andnq %rcx, %rbx, %rdx
        xorq %rax, %rdx
        movq %rdx, 160(%rsp)
        xorq %rdx, %r14
        andnq %rbp, %rcx, %rdx
        xorq %rbx, %rdx
        movq %rdx, 168(%rsp)
        xorq %rdx, %r15
        andnq %r8, %rbp, %rdx
        xorq %rdx, %rcx
        xorq %rcx, %rsi
        andnq %rax, %r8, %rdx
        xorq %rbp, %rdx
        movq %rdx, 184(%rsp)
        xorq %rdx, %r12
        movq %r12, %rbp
        andnq %rbx, %rax, %rdx
        xorq %r8, %rdx
        xorq %rdx, %r13
        movq %r13, %r8
        /* Theta from the five live parities. */
        rorxq $63, %r15, %r9
        rorxq $63, %rsi, %r10
        rorxq $63, %rbp, %r11
        rorxq $63, %r8, %r12
        rorxq $63, %r14, %r13
        xorq %r8, %r9
        xorq %r14, %r10
        xorq %r15, %r11
        xorq %rsi, %r12
        xorq %rbp, %r13
        /* Pi row 0 and chi. */
        movq %r9, %rax
        movq %r10, %rbx
        movq %r11, %rsi
        movq %r12, %rbp
        xorq 0(%rsp), %rax
        xorq 48(%rsp), %rbx
        xorq 96(%rsp), %rsi
        xorq 144(%rsp), %rbp
        xorq %r13, %rdx
        rorxq $20, %rbx, %rbx
        rorxq $21, %rsi, %rsi
        rorxq $43, %rbp, %rbp
        rorxq $50, %rdx, %r8
        movq 200(%rsp), %r15
        andnq %rsi, %rbx, %r14
        xorq %rax, %r14
        xorq 8(%r15), %r14
        addq $16, %r15
        movq %r15, 200(%rsp)
        movq %r14, -96(%rdi)
        andnq %rbp, %rsi, %r15
        xorq %rbx, %r15
        movq %r15, -88(%rdi)
        andnq %r8, %rbp, %rdx
        xorq %rdx, %rsi
        movq %rsi, -80(%rdi)
        andnq %rax, %r8, %rdx
        xorq %rbp, %rdx
        movq %rdx, -72(%rdi)
        /* The final digest consumes only the first four words. */
        movq 200(%rsp), %rdx
        cmpq 208(%rsp), %rdx
        jne Lpq_continue288
        movq 232(%rsp), %rdx
        cmpq 224(%rsp), %rdx
        je Lpq_done288
Lpq_continue288:
        andnq %rbx, %rax, %rdx
        xorq %r8, %rdx
        movq %rdx, -64(%rdi)
        /* Pi row 1 and chi. */
        movq %r12, %rax
        movq %r13, %rbx
        movq %r10, %rbp
        xorq %r11, %rcx
        xorq 24(%rsp), %rax
        xorq 72(%rsp), %rbx
        xorq 128(%rsp), %rbp
        rorxq $3, %rcx, %r8
        movq %r9, %rcx
        xorq 80(%rsp), %rcx
        rorxq $36, %rax, %rax
        rorxq $44, %rbx, %rbx
        rorxq $61, %rcx, %rcx
        rorxq $19, %rbp, %rbp
        andnq %rcx, %rbx, %rdx
        xorq %rax, %rdx
        movq %rdx, -56(%rdi)
        xorq %rdx, %r14
        andnq %rbp, %rcx, %rdx
        xorq %rbx, %rdx
        movq %rdx, -48(%rdi)
        xorq %rdx, %r15
        andnq %r8, %rbp, %rdx
        xorq %rcx, %rdx
        movq %rdx, -40(%rdi)
        xorq %rdx, %rsi
        andnq %rax, %r8, %rdx
        xorq %rbp, %rdx
        movq %rdx, -32(%rdi)
        andnq %rbx, %rax, %rdx
        xorq %r8, %rdx
        movq %rdx, -24(%rdi)
        /* Pi row 2 and chi. */
        movq %r10, %rax
        movq %r11, %rbx
        movq %r12, %rcx
        movq %r13, %rbp
        movq %r9, %r8
        xorq 8(%rsp), %rax
        xorq 56(%rsp), %rbx
        xorq 104(%rsp), %rcx
        xorq 152(%rsp), %rbp
        xorq 160(%rsp), %r8
        rorxq $63, %rax, %rax
        rorxq $58, %rbx, %rbx
        rorxq $39, %rcx, %rcx
        rorxq $56, %rbp, %rbp
        rorxq $46, %r8, %r8
        andnq %rcx, %rbx, %rdx
        xorq %rax, %rdx
        movq %rdx, -16(%rdi)
        xorq %rdx, %r14
        andnq %rbp, %rcx, %rdx
        xorq %rbx, %rdx
        movq %rdx, -8(%rdi)
        xorq %rdx, %r15
        andnq %r8, %rbp, %rdx
        xorq %rcx, %rdx
        movq %rdx, 0(%rdi)
        xorq %rdx, %rsi
        andnq %rax, %r8, %rdx
        xorq %rbp, %rdx
        movq %rdx, 8(%rdi)
        andnq %rbx, %rax, %rdx
        xorq %r8, %rdx
        movq %rdx, 16(%rdi)
        /* Pi row 3 and chi. */
        movq %r13, %rax
        movq %r9, %rbx
        movq %r10, %rcx
        movq %r11, %rbp
        movq %r12, %r8
        xorq 32(%rsp), %rax
        xorq 40(%rsp), %rbx
        xorq 88(%rsp), %rcx
        xorq 136(%rsp), %rbp
        xorq 184(%rsp), %r8
        rorxq $37, %rax, %rax
        rorxq $28, %rbx, %rbx
        rorxq $54, %rcx, %rcx
        rorxq $49, %rbp, %rbp
        rorxq $8, %r8, %r8
        andnq %rcx, %rbx, %rdx
        xorq %rax, %rdx
        movq %rdx, 24(%rdi)
        xorq %rdx, %r14
        andnq %rbp, %rcx, %rdx
        xorq %rbx, %rdx
        movq %rdx, 32(%rdi)
        xorq %rdx, %r15
        andnq %r8, %rbp, %rdx
        xorq %rcx, %rdx
        movq %rdx, 40(%rdi)
        xorq %rdx, %rsi
        andnq %rax, %r8, %rdx
        xorq %rbp, %rdx
        movq %rdx, 48(%rdi)
        andnq %rbx, %rax, %rdx
        xorq %r8, %rdx
        movq %rdx, 56(%rdi)
        /* Pi row 4 and chi. */
        xorq 16(%rsp), %r11
        xorq 64(%rsp), %r12
        xorq 112(%rsp), %r13
        xorq 120(%rsp), %r9
        xorq 168(%rsp), %r10
        rorxq $2, %r11, %rax
        rorxq $9, %r12, %rbx
        rorxq $25, %r13, %rcx
        rorxq $23, %r9, %rbp
        rorxq $62, %r10, %r8
        movq -72(%rdi), %r12
        movq -64(%rdi), %r13
        xorq -32(%rdi), %r12
        xorq -24(%rdi), %r13
        xorq 8(%rdi), %r12
        xorq 16(%rdi), %r13
        xorq 48(%rdi), %r12
        xorq 56(%rdi), %r13
        andnq %rcx, %rbx, %rdx
        xorq %rax, %rdx
        movq %rdx, 64(%rdi)
        xorq %rdx, %r14
        andnq %rbp, %rcx, %rdx
        xorq %rbx, %rdx
        movq %rdx, 72(%rdi)
        xorq %rdx, %r15
        andnq %r8, %rbp, %rdx
        xorq %rdx, %rcx
        xorq %rcx, %rsi
        andnq %rax, %r8, %rdx
        xorq %rbp, %rdx
        movq %rdx, 88(%rdi)
        xorq %rdx, %r12
        movq %r12, %rbp
        andnq %rbx, %rax, %rdx
        xorq %r8, %rdx
        xorq %rdx, %r13
        movq %r13, %r8
        movq 200(%rsp), %rax
        cmpq 208(%rsp), %rax
        jne Lpq_pair
        movq %rcx, 80(%rdi)
        movq %rdx, 96(%rdi)
        movq 232(%rsp), %rdx
        addq $136, %rdx
        jmp Lpq_absorb288
Lpq_done288:
        vzeroupper
        addq $248, %rsp
        .cfi_adjust_cfa_offset -248
        popq %r15
        .cfi_adjust_cfa_offset -8
        .cfi_restore %r15
        popq %r14
        .cfi_adjust_cfa_offset -8
        .cfi_restore %r14
        popq %r13
        .cfi_adjust_cfa_offset -8
        .cfi_restore %r13
        popq %r12
        .cfi_adjust_cfa_offset -8
        .cfi_restore %r12
        popq %rbp
        .cfi_adjust_cfa_offset -8
        .cfi_restore %rbp
        popq %rbx
        .cfi_adjust_cfa_offset -8
        .cfi_restore %rbx
        retq
        .cfi_endproc
MLD_ASM_FN_SIZE(pq_keccak)

#endif /* MLD_SYS_X86_64_AVX2 && MLD_FIPS202_X86_64_NEED_X4_AVX2 && \
          !MLD_CONFIG_MULTILEVEL_NO_SHARED */

#if defined(__ELF__)
.section .note.GNU-stack,"",%progbits
#endif
