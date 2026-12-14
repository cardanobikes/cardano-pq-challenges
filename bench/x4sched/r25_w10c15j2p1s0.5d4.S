/*
 * Copyright (c) The mlkem-native project authors
 * Copyright (c) The mldsa-native project authors
 * SPDX-License-Identifier: Apache-2.0 OR ISC OR MIT
 */
/* Four interleaved SHAKE states, SysV ABI.
 * rdi is a 32-byte aligned array of 25 vectors. rsi and rdx
 * point to the round constants and the byte shuffle masks.
 * rcx points to the output tape. r8 holds four unsigned byte offsets.
 * Each output area is 200 bytes, disjoint from the other three.
 * r9 is NULL or a 136-byte SHAKE256 block to absorb in lane 0. */
#include "backend.h"

#if defined(MLD_SYS_X86_64_AVX2) && \
    defined(MLD_FIPS202_X86_64_NEED_X4_AVX2) && \
    !defined(MLD_CONFIG_MULTILEVEL_NO_SHARED)

/* Four-state permutation for the public inputs of verification.
 * Each vector carries the same word of all four states. Keep C[0..4]
 * in ymm5..9 across rounds, accumulating parities as chi produces
 * each row. Four words from the last two rows feed the next
 * round's first two rows directly in ymm10, ymm12, ymm13 and ymm14.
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
        movq %rsp, %r11
        .cfi_def_cfa_register %r11
        andq $-0x20, %rsp
        subq $0x300, %rsp            # imm = 0x300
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
        vmovq 80(%r9), %xmm0
        vpxor 320(%rdi), %ymm0, %ymm0
        vmovdqa %ymm0, 320(%rdi)
        vpxor %ymm0, %ymm5, %ymm5
        vmovq 88(%r9), %xmm1
        vpxor 352(%rdi), %ymm1, %ymm1
        vmovdqa %ymm1, 352(%rdi)
        vpxor %ymm1, %ymm6, %ymm6
        vmovq 96(%r9), %xmm2
        vpxor 384(%rdi), %ymm2, %ymm2
        vmovdqa %ymm2, 384(%rdi)
        vpxor %ymm2, %ymm7, %ymm7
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
        vpxor 320(%rdi), %ymm5, %ymm5
        vpxor 352(%rdi), %ymm6, %ymm6
        vpxor 384(%rdi), %ymm7, %ymm7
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
        vpxor 704(%rdi), %ymm7, %ymm7
        vpxor 736(%rdi), %ymm8, %ymm8
        vmovdqa 768(%rdi), %ymm14
        vpxor %ymm14, %ymm9, %ymm9
        vmovdqa 384(%rdi), %ymm10
        vmovdqa 320(%rdi), %ymm12
        vmovdqa 704(%rdi), %ymm13
        leaq 192(%rsi), %r10

/* A uniform bit rotation commutes with theta, pi and chi.
 * Add 36 then 44 to the rho offsets, rotate iota accordingly.
 * The cumulative rotation is zero mod 64 after 24 rounds. */
Lpq_pair:
        vpaddq %ymm6, %ymm6, %ymm0
        vpaddq %ymm7, %ymm7, %ymm1
        vpaddq %ymm8, %ymm8, %ymm2
        vpaddq %ymm9, %ymm9, %ymm3
        vpsrlq $63, %ymm6, %ymm4
        vpsrlq $63, %ymm9, %ymm11
        vpor %ymm4, %ymm0, %ymm0
        vpsrlq $63, %ymm7, %ymm4
        vpor %ymm11, %ymm3, %ymm3
        vpaddq %ymm5, %ymm5, %ymm11
        vpor %ymm4, %ymm1, %ymm1
        vpsrlq $63, %ymm5, %ymm4
        vpor %ymm4, %ymm11, %ymm4
        vpxor %ymm5, %ymm1, %ymm5
        vpsrlq $63, %ymm8, %ymm1
        vpxor %ymm7, %ymm3, %ymm7
        vpxor %ymm9, %ymm0, %ymm9
        vpor %ymm1, %ymm2, %ymm1
        vpxor 576(%rdi), %ymm7, %ymm0
        vpxor %ymm6, %ymm1, %ymm6
        vpxor 192(%rdi), %ymm5, %ymm1
        vpxor %ymm8, %ymm4, %ymm8
        vpxor 0(%rdi), %ymm9, %ymm2
        vpxor %ymm14, %ymm8, %ymm14
        vpxor %ymm10, %ymm6, %ymm10
        vpsrlq $14, %ymm14, %ymm3
        vpsrlq $7, %ymm0, %ymm4
        vpsllq $57, %ymm0, %ymm0
        vpsllq $36, %ymm2, %ymm11
        vpsrlq $28, %ymm2, %ymm2
        vpsllq $50, %ymm14, %ymm14
        vpor %ymm2, %ymm11, %ymm2
        vpsllq $15, %ymm10, %ymm11
        vpsrlq $49, %ymm10, %ymm10
        vpshufb 32(%rdx), %ymm1, %ymm1
        vpor %ymm3, %ymm14, %ymm14
        vpor %ymm4, %ymm0, %ymm0
        vpor %ymm10, %ymm11, %ymm10
        vpandn %ymm10, %ymm1, %ymm3
        vpandn %ymm0, %ymm10, %ymm4
        vpandn %ymm14, %ymm0, %ymm11
        vpxor %ymm10, %ymm11, %ymm10
        vpandn %ymm2, %ymm14, %ymm11
        vpxor %ymm1, %ymm4, %ymm4
        vpxor %ymm2, %ymm3, %ymm3
        vpxor %ymm0, %ymm11, %ymm0
        vpbroadcastq 0(%rsi), %ymm11
        vpxor %ymm11, %ymm3, %ymm3
        vpandn %ymm1, %ymm2, %ymm1
        vmovdqa %ymm0, 96(%rsp)
        vmovdqa %ymm3, 0(%rsp)
        vpxor %ymm12, %ymm9, %ymm12
        vpxor %ymm14, %ymm1, %ymm14
        vmovdqa %ymm14, 128(%rsp)
        vmovdqa %ymm4, 32(%rsp)
        vpxor %ymm13, %ymm6, %ymm13
        vpxor 288(%rdi), %ymm8, %ymm1
        vpxor 96(%rdi), %ymm7, %ymm2
        vmovdqa %ymm10, 64(%rsp)
        vpxor 512(%rdi), %ymm5, %ymm11
        vpshufb 96(%rdx), %ymm1, %ymm1
        vpsrlq $25, %ymm12, %ymm15
        vpsllq $39, %ymm12, %ymm12
        vpor %ymm15, %ymm12, %ymm12
        vpsrlq $47, %ymm11, %ymm15
        vpsllq $17, %ymm11, %ymm11
        vpor %ymm15, %ymm11, %ymm11
        vpsrlq $31, %ymm13, %ymm15
        vpsllq $33, %ymm13, %ymm13
        vpor %ymm15, %ymm13, %ymm13
        vpandn %ymm12, %ymm1, %ymm15
        vpxor %ymm2, %ymm15, %ymm15
        vpxor %ymm15, %ymm3, %ymm3
        vmovdqa %ymm15, 160(%rsp)
        vpandn %ymm11, %ymm12, %ymm15
        vpxor %ymm1, %ymm15, %ymm15
        vpandn %ymm1, %ymm2, %ymm1
        vpandn %ymm2, %ymm13, %ymm2
        vpxor %ymm11, %ymm2, %ymm2
        vpandn %ymm13, %ymm11, %ymm11
        vpxor %ymm12, %ymm11, %ymm12
        vpxor %ymm2, %ymm0, %ymm0
        vpxor %ymm15, %ymm4, %ymm4
        vpxor %ymm13, %ymm1, %ymm13
        vpxor %ymm12, %ymm10, %ymm10
        vmovdqa %ymm15, 192(%rsp)
        vpxor 128(%rdi), %ymm8, %ymm1
        vpxor 160(%rdi), %ymm9, %ymm11
        vpxor %ymm13, %ymm14, %ymm14
        vmovdqa %ymm12, 224(%rsp)
        vpxor 352(%rdi), %ymm5, %ymm12
        vmovdqa %ymm13, 288(%rsp)
        vpxor 544(%rdi), %ymm6, %ymm13
        vmovdqa %ymm2, 256(%rsp)
        vpxor 736(%rdi), %ymm7, %ymm2
        vpshufb 0(%rdx), %ymm11, %ymm11
        vpsrlq $1, %ymm1, %ymm15
        vpsllq $63, %ymm1, %ymm1
        vpor %ymm15, %ymm1, %ymm1
        vpsrlq $18, %ymm12, %ymm15
        vpsllq $46, %ymm12, %ymm12
        vpor %ymm15, %ymm12, %ymm12
        vpsrlq $13, %ymm13, %ymm15
        vpsllq $51, %ymm13, %ymm13
        vpor %ymm15, %ymm13, %ymm13
        vpsrlq $36, %ymm2, %ymm15
        vpsllq $28, %ymm2, %ymm2
        vpor %ymm15, %ymm2, %ymm2
        vpandn %ymm12, %ymm11, %ymm15
        vpxor %ymm1, %ymm15, %ymm15
        vpxor %ymm15, %ymm3, %ymm3
        vmovdqa %ymm15, 480(%rsp)
        vpandn %ymm13, %ymm12, %ymm15
        vpxor %ymm11, %ymm15, %ymm15
        vpandn %ymm11, %ymm1, %ymm11
        vpandn %ymm1, %ymm2, %ymm1
        vpxor %ymm15, %ymm4, %ymm4
        vpxor %ymm2, %ymm11, %ymm11
        vpandn %ymm2, %ymm13, %ymm2
        vpxor %ymm12, %ymm2, %ymm12
        vpxor %ymm13, %ymm1, %ymm13
        vpxor %ymm13, %ymm0, %ymm0
        vpxor %ymm12, %ymm10, %ymm10
        vmovdqa %ymm13, 576(%rsp)
        vmovdqa %ymm15, 512(%rsp)
        vpxor 608(%rdi), %ymm8, %ymm13
        vpxor 640(%rdi), %ymm9, %ymm1
        vpxor %ymm11, %ymm14, %ymm14
        vmovdqa %ymm11, 608(%rsp)
        vmovdqa %ymm12, 544(%rsp)
        vpxor 32(%rdi), %ymm5, %ymm12
        vpxor 416(%rdi), %ymm7, %ymm2
        vpxor 224(%rdi), %ymm6, %ymm11
        vpsrlq $20, %ymm13, %ymm15
        vpsllq $44, %ymm13, %ymm13
        vpor %ymm15, %ymm13, %ymm13
        vpsrlq $10, %ymm1, %ymm15
        vpsllq $54, %ymm1, %ymm1
        vpor %ymm15, %ymm1, %ymm1
        vpsrlq $27, %ymm12, %ymm15
        vpsllq $37, %ymm12, %ymm12
        vpor %ymm15, %ymm12, %ymm12
        vpsrlq $22, %ymm11, %ymm15
        vpsllq $42, %ymm11, %ymm11
        vpor %ymm15, %ymm11, %ymm11
        vpsrlq $3, %ymm2, %ymm15
        vpsllq $61, %ymm2, %ymm2
        vpor %ymm15, %ymm2, %ymm2
        vpandn %ymm12, %ymm1, %ymm15
        vpxor %ymm13, %ymm15, %ymm15
        vpxor %ymm15, %ymm0, %ymm0
        vmovdqa %ymm15, 416(%rsp)
        vpandn %ymm11, %ymm12, %ymm15
        vpxor %ymm1, %ymm15, %ymm15
        vpandn %ymm1, %ymm13, %ymm1
        vpandn %ymm13, %ymm2, %ymm13
        vpxor %ymm11, %ymm13, %ymm13
        vpandn %ymm2, %ymm11, %ymm11
        vpxor %ymm13, %ymm4, %ymm4
        vpxor %ymm12, %ymm11, %ymm12
        vpxor %ymm2, %ymm1, %ymm1
        vpxor %ymm15, %ymm14, %ymm14
        vpxor %ymm1, %ymm10, %ymm10
        vpxor %ymm12, %ymm3, %ymm3
        vmovdqa %ymm13, 352(%rsp)
        vmovdqa %ymm15, 448(%rsp)
        vpxor 64(%rdi), %ymm6, %ymm6
        vpxor 448(%rdi), %ymm8, %ymm8
        vpxor 480(%rdi), %ymm9, %ymm9
        vpxor 256(%rdi), %ymm7, %ymm7
        vpxor 672(%rdi), %ymm5, %ymm5
        vpsllq $27, %ymm7, %ymm13
        vpsllq $11, %ymm8, %ymm2
        vpsllq $34, %ymm6, %ymm11
        vpsrlq $30, %ymm6, %ymm6
        vpor %ymm6, %ymm11, %ymm6
        vpsllq $38, %ymm5, %ymm11
        vpsrlq $26, %ymm5, %ymm5
        vpsrlq $53, %ymm8, %ymm8
        vpsrlq $37, %ymm7, %ymm7
        vpor %ymm5, %ymm11, %ymm5
        vpsllq $13, %ymm9, %ymm11
        vpsrlq $51, %ymm9, %ymm9
        vpor %ymm9, %ymm11, %ymm9
        vpor %ymm8, %ymm2, %ymm8
        vpor %ymm7, %ymm13, %ymm13
        vpandn %ymm9, %ymm8, %ymm7
        vpxor %ymm13, %ymm7, %ymm7
        vpandn %ymm5, %ymm9, %ymm2
        vpandn %ymm8, %ymm13, %ymm11
        vpxor %ymm8, %ymm2, %ymm8
        vpandn %ymm6, %ymm5, %ymm2
        vpxor %ymm7, %ymm4, %ymm4
        vpxor %ymm6, %ymm11, %ymm11
        vpxor %ymm9, %ymm2, %ymm9
        vpxor %ymm8, %ymm10, %ymm10
        vpxor %ymm11, %ymm3, %ymm3
        vpxor %ymm9, %ymm0, %ymm0
        vmovdqa %ymm11, 640(%rsp)
        vpandn %ymm13, %ymm6, %ymm13
        vpxor %ymm5, %ymm13, %ymm13
        vpxor %ymm13, %ymm14, %ymm14
        vmovdqa %ymm9, 736(%rsp)
        vmovdqa %ymm7, 672(%rsp)
        vpsrlq $63, %ymm10, %ymm7
        vpsrlq $63, %ymm14, %ymm6
        vpaddq %ymm4, %ymm4, %ymm5
        vpsrlq $63, %ymm0, %ymm9
        vpsrlq $63, %ymm4, %ymm2
        vpaddq %ymm14, %ymm14, %ymm11
        vpor %ymm2, %ymm5, %ymm5
        vpaddq %ymm0, %ymm0, %ymm2
        vpor %ymm6, %ymm11, %ymm6
        vpaddq %ymm10, %ymm10, %ymm11
        vpor %ymm7, %ymm11, %ymm7
        vpaddq %ymm3, %ymm3, %ymm11
        vpxor %ymm10, %ymm6, %ymm6
        vpor %ymm9, %ymm2, %ymm9
        vpxor %ymm14, %ymm5, %ymm5
        vpsrlq $63, %ymm3, %ymm10
        vpor %ymm10, %ymm11, %ymm10
        vpxor 0(%rsp), %ymm5, %ymm14
        vpxor %ymm4, %ymm9, %ymm9
        vpxor %ymm0, %ymm10, %ymm0
        vpxor %ymm3, %ymm7, %ymm7
        vpxor 576(%rsp), %ymm6, %ymm10
        vpxor %ymm1, %ymm9, %ymm1
        vpxor 192(%rsp), %ymm7, %ymm2
        vpsllq $23, %ymm1, %ymm3
        vpsrlq $41, %ymm1, %ymm1
        vpxor %ymm13, %ymm0, %ymm13
        vpsrlq $6, %ymm13, %ymm4
        vpsrlq $63, %ymm10, %ymm11
        vpshufb 64(%rdx), %ymm2, %ymm2
        vpor %ymm1, %ymm3, %ymm1
        vpsrlq $20, %ymm14, %ymm3
        vpsllq $58, %ymm13, %ymm13
        vpsllq $44, %ymm14, %ymm14
        vpaddq %ymm10, %ymm10, %ymm10
        vpor %ymm4, %ymm13, %ymm13
        vpor %ymm11, %ymm10, %ymm10
        vpor %ymm3, %ymm14, %ymm14
        vpandn %ymm1, %ymm2, %ymm3
        vpxor %ymm14, %ymm3, %ymm3
        vpandn %ymm14, %ymm13, %ymm4
        vpbroadcastq 8(%rsi), %ymm11
        vpxor %ymm10, %ymm4, %ymm4
        vpxor %ymm11, %ymm3, %ymm3
        vpandn %ymm2, %ymm14, %ymm14
        vpandn %ymm10, %ymm1, %ymm11
        vpxor %ymm2, %ymm11, %ymm2
        vpandn %ymm13, %ymm10, %ymm10
        vpxor %ymm1, %ymm10, %ymm10
        vmovdqa %ymm3, 0(%rdi)
        vpxor %ymm12, %ymm5, %ymm12
        vpxor %ymm13, %ymm14, %ymm13
        vmovdqa %ymm4, 96(%rdi)
        vmovdqa %ymm13, 128(%rdi)
        vmovdqa %ymm2, 32(%rdi)
        vpxor 96(%rsp), %ymm6, %ymm14
        vpxor %ymm8, %ymm9, %ymm8
        vpxor 288(%rsp), %ymm0, %ymm1
        vmovdqa %ymm10, 64(%rdi)
        vpxor 512(%rsp), %ymm7, %ymm11
        vpshufb 0(%rdx), %ymm14, %ymm14
        vpsrlq $17, %ymm12, %ymm15
        vpsllq $47, %ymm12, %ymm12
        vpor %ymm15, %ymm12, %ymm12
        vpsrlq $39, %ymm11, %ymm15
        vpsllq $25, %ymm11, %ymm11
        vpor %ymm15, %ymm11, %ymm11
        vpsrlq $23, %ymm8, %ymm15
        vpsllq $41, %ymm8, %ymm8
        vpor %ymm15, %ymm8, %ymm8
        vpandn %ymm12, %ymm1, %ymm15
        vpxor %ymm14, %ymm15, %ymm15
        vpxor %ymm15, %ymm3, %ymm3
        vmovdqa %ymm15, 160(%rdi)
        vpandn %ymm11, %ymm12, %ymm15
        vpxor %ymm1, %ymm15, %ymm15
        vpandn %ymm1, %ymm14, %ymm1
        vpandn %ymm14, %ymm8, %ymm14
        vpxor %ymm15, %ymm2, %ymm2
        vpxor %ymm11, %ymm14, %ymm14
        vpandn %ymm8, %ymm11, %ymm11
        vpxor %ymm12, %ymm11, %ymm12
        vpxor %ymm14, %ymm4, %ymm4
        vpxor %ymm8, %ymm1, %ymm8
        vpxor %ymm12, %ymm10, %ymm10
        vmovdqa %ymm14, 256(%rdi)
        vmovdqa %ymm12, 224(%rdi)
        vmovdqa %ymm15, 192(%rdi)
        vpxor 352(%rsp), %ymm7, %ymm12
        vpxor 736(%rsp), %ymm6, %ymm14
        vpxor 544(%rsp), %ymm9, %ymm1
        vpxor 160(%rsp), %ymm5, %ymm11
        vpshufb 32(%rdx), %ymm11, %ymm11
        vpxor %ymm8, %ymm13, %ymm13
        vmovdqa %ymm8, 288(%rdi)
        vpxor 128(%rsp), %ymm0, %ymm8
        vpsrlq $57, %ymm8, %ymm15
        vpsllq $7, %ymm8, %ymm8
        vpor %ymm15, %ymm8, %ymm8
        vpsrlq $10, %ymm12, %ymm15
        vpsllq $54, %ymm12, %ymm12
        vpor %ymm15, %ymm12, %ymm12
        vpsrlq $5, %ymm1, %ymm15
        vpsllq $59, %ymm1, %ymm1
        vpor %ymm15, %ymm1, %ymm1
        vpsrlq $28, %ymm14, %ymm15
        vpsllq $36, %ymm14, %ymm14
        vpor %ymm15, %ymm14, %ymm14
        vpandn %ymm12, %ymm11, %ymm15
        vpxor %ymm8, %ymm15, %ymm15
        vpxor %ymm15, %ymm3, %ymm3
        vmovdqa %ymm15, 480(%rdi)
        vpandn %ymm1, %ymm12, %ymm15
        vpxor %ymm11, %ymm15, %ymm15
        vpandn %ymm11, %ymm8, %ymm11
        vpandn %ymm8, %ymm14, %ymm8
        vpxor %ymm1, %ymm8, %ymm8
        vpandn %ymm14, %ymm1, %ymm1
        vpxor %ymm12, %ymm1, %ymm12
        vpxor %ymm8, %ymm4, %ymm4
        vpxor %ymm12, %ymm10, %ymm1
        vpxor %ymm15, %ymm2, %ymm2
        vpxor %ymm14, %ymm11, %ymm14
        vmovdqa %ymm15, 512(%rdi)
        vpxor 640(%rsp), %ymm5, %ymm10
        vpxor 608(%rsp), %ymm0, %ymm11
        vpxor %ymm14, %ymm13, %ymm13
        vmovdqa %ymm8, 576(%rdi)
        vmovdqa %ymm12, 544(%rdi)
        vpxor 416(%rsp), %ymm6, %ymm12
        vpxor 32(%rsp), %ymm7, %ymm8
        vmovdqa %ymm14, 608(%rdi)
        vpxor 224(%rsp), %ymm9, %ymm14
        vpsrlq $12, %ymm11, %ymm15
        vpsllq $52, %ymm11, %ymm11
        vpor %ymm15, %ymm11, %ymm11
        vpsrlq $2, %ymm10, %ymm15
        vpsllq $62, %ymm10, %ymm10
        vpor %ymm15, %ymm10, %ymm10
        vpsrlq $19, %ymm8, %ymm15
        vpsllq $45, %ymm8, %ymm8
        vpor %ymm15, %ymm8, %ymm8
        vpsrlq $14, %ymm14, %ymm15
        vpsllq $50, %ymm14, %ymm14
        vpor %ymm15, %ymm14, %ymm14
        vpsrlq $59, %ymm12, %ymm15
        vpsllq $5, %ymm12, %ymm12
        vpor %ymm15, %ymm12, %ymm12
        vpandn %ymm8, %ymm10, %ymm15
        vpxor %ymm11, %ymm15, %ymm15
        vmovdqa %ymm15, 416(%rdi)
        vpxor %ymm15, %ymm4, %ymm4
        vpandn %ymm14, %ymm8, %ymm15
        vpxor %ymm10, %ymm15, %ymm15
        vpandn %ymm10, %ymm11, %ymm10
        vpandn %ymm11, %ymm12, %ymm11
        vpxor %ymm12, %ymm10, %ymm10
        vpandn %ymm12, %ymm14, %ymm12
        vpxor %ymm8, %ymm12, %ymm12
        vpxor %ymm14, %ymm11, %ymm14
        vpxor %ymm14, %ymm2, %ymm2
        vpxor %ymm15, %ymm13, %ymm11
        vmovdqa %ymm14, 352(%rdi)
        vpxor %ymm12, %ymm3, %ymm3
        vpxor %ymm10, %ymm1, %ymm1
        vmovdqa %ymm15, 448(%rdi)
        vpxor 480(%rsp), %ymm5, %ymm5
        vpxor 448(%rsp), %ymm0, %ymm0
        vpxor 64(%rsp), %ymm9, %ymm9
        vpxor 672(%rsp), %ymm7, %ymm7
        vpxor 256(%rsp), %ymm6, %ymm6
        vpsrlq $43, %ymm5, %ymm13
        vpsrlq $22, %ymm9, %ymm8
        vpsllq $42, %ymm9, %ymm9
        vpsllq $21, %ymm5, %ymm5
        vpsrlq $45, %ymm0, %ymm14
        vpsllq $19, %ymm0, %ymm0
        vpor %ymm13, %ymm5, %ymm5
        vpsrlq $18, %ymm7, %ymm15
        vpor %ymm14, %ymm0, %ymm13
        vpsllq $35, %ymm6, %ymm14
        vpsrlq $29, %ymm6, %ymm6
        vpor %ymm6, %ymm14, %ymm14
        vpor %ymm8, %ymm9, %ymm9
        vpsllq $46, %ymm7, %ymm7
        vpor %ymm15, %ymm7, %ymm15
        vpandn %ymm5, %ymm13, %ymm7
        vpandn %ymm13, %ymm14, %ymm6
        vpxor %ymm9, %ymm6, %ymm0
        vpandn %ymm15, %ymm5, %ymm6
        vpxor %ymm13, %ymm6, %ymm13
        vpandn %ymm9, %ymm15, %ymm6
        vpxor %ymm14, %ymm7, %ymm8
        vmovdqa %ymm8, 672(%rdi)
        vpxor %ymm13, %ymm1, %ymm7
        vpxor %ymm5, %ymm6, %ymm1
        vpxor %ymm8, %ymm2, %ymm6
        vpxor %ymm0, %ymm3, %ymm5
        vpxor %ymm1, %ymm4, %ymm8
        vmovdqa %ymm0, 640(%rdi)
        vpandn %ymm14, %ymm9, %ymm14
        vpxor %ymm15, %ymm14, %ymm14
        vmovdqa %ymm1, 736(%rdi)
        vpxor %ymm14, %ymm11, %ymm9
        addq $16, %rsi
        cmpq %r10, %rsi
        jne Lpq_pair
        vmovdqa %ymm10, 384(%rdi)
        vmovdqa %ymm14, 768(%rdi)
        vmovdqa %ymm12, 320(%rdi)
        vmovdqa %ymm13, 704(%rdi)

        /* The caller can permute again directly. Emit one copy in
         * stream order, with capacity to resume a short sample. */
        movzwq 0(%r8), %rax
        addq %rcx, %rax
        movzwq 2(%r8), %r9
        addq %rcx, %r9
        movzwq 4(%r8), %rdx
        addq %rcx, %rdx
        movzwq 6(%r8), %r10
        addq %rcx, %r10
        vmovdqa 0(%rdi), %ymm0
        vmovdqa 32(%rdi), %ymm1
        vmovdqa 64(%rdi), %ymm2
        vmovdqa 96(%rdi), %ymm3
        vpunpcklqdq %ymm1, %ymm0, %ymm10
        vpunpckhqdq %ymm1, %ymm0, %ymm11
        vpunpcklqdq %ymm3, %ymm2, %ymm12
        vpunpckhqdq %ymm3, %ymm2, %ymm13
        vperm2i128 $0x20, %ymm12, %ymm10, %ymm0
        vmovdqu %ymm0, 0(%rax)
        vperm2i128 $0x20, %ymm13, %ymm11, %ymm1
        vmovdqu %ymm1, 0(%r9)
        vperm2i128 $0x31, %ymm12, %ymm10, %ymm2
        vmovdqu %ymm2, 0(%rdx)
        vperm2i128 $0x31, %ymm13, %ymm11, %ymm3
        vmovdqu %ymm3, 0(%r10)
        vmovdqa 128(%rdi), %ymm0
        vmovdqa 160(%rdi), %ymm1
        vmovdqa 192(%rdi), %ymm2
        vmovdqa 224(%rdi), %ymm3
        vpunpcklqdq %ymm1, %ymm0, %ymm10
        vpunpckhqdq %ymm1, %ymm0, %ymm11
        vpunpcklqdq %ymm3, %ymm2, %ymm12
        vpunpckhqdq %ymm3, %ymm2, %ymm13
        vperm2i128 $0x20, %ymm12, %ymm10, %ymm0
        vmovdqu %ymm0, 32(%rax)
        vperm2i128 $0x20, %ymm13, %ymm11, %ymm1
        vmovdqu %ymm1, 32(%r9)
        vperm2i128 $0x31, %ymm12, %ymm10, %ymm2
        vmovdqu %ymm2, 32(%rdx)
        vperm2i128 $0x31, %ymm13, %ymm11, %ymm3
        vmovdqu %ymm3, 32(%r10)
        vmovdqa 256(%rdi), %ymm0
        vmovdqa 288(%rdi), %ymm1
        vmovdqa 320(%rdi), %ymm2
        vmovdqa 352(%rdi), %ymm3
        vpunpcklqdq %ymm1, %ymm0, %ymm10
        vpunpckhqdq %ymm1, %ymm0, %ymm11
        vpunpcklqdq %ymm3, %ymm2, %ymm12
        vpunpckhqdq %ymm3, %ymm2, %ymm13
        vperm2i128 $0x20, %ymm12, %ymm10, %ymm0
        vmovdqu %ymm0, 64(%rax)
        vperm2i128 $0x20, %ymm13, %ymm11, %ymm1
        vmovdqu %ymm1, 64(%r9)
        vperm2i128 $0x31, %ymm12, %ymm10, %ymm2
        vmovdqu %ymm2, 64(%rdx)
        vperm2i128 $0x31, %ymm13, %ymm11, %ymm3
        vmovdqu %ymm3, 64(%r10)
        vmovdqa 384(%rdi), %ymm0
        vmovdqa 416(%rdi), %ymm1
        vmovdqa 448(%rdi), %ymm2
        vmovdqa 480(%rdi), %ymm3
        vpunpcklqdq %ymm1, %ymm0, %ymm10
        vpunpckhqdq %ymm1, %ymm0, %ymm11
        vpunpcklqdq %ymm3, %ymm2, %ymm12
        vpunpckhqdq %ymm3, %ymm2, %ymm13
        vperm2i128 $0x20, %ymm12, %ymm10, %ymm0
        vmovdqu %ymm0, 96(%rax)
        vperm2i128 $0x20, %ymm13, %ymm11, %ymm1
        vmovdqu %ymm1, 96(%r9)
        vperm2i128 $0x31, %ymm12, %ymm10, %ymm2
        vmovdqu %ymm2, 96(%rdx)
        vperm2i128 $0x31, %ymm13, %ymm11, %ymm3
        vmovdqu %ymm3, 96(%r10)
        vmovdqa 512(%rdi), %ymm0
        vmovdqa 544(%rdi), %ymm1
        vmovdqa 576(%rdi), %ymm2
        vmovdqa 608(%rdi), %ymm3
        vpunpcklqdq %ymm1, %ymm0, %ymm10
        vpunpckhqdq %ymm1, %ymm0, %ymm11
        vpunpcklqdq %ymm3, %ymm2, %ymm12
        vpunpckhqdq %ymm3, %ymm2, %ymm13
        vperm2i128 $0x20, %ymm12, %ymm10, %ymm0
        vmovdqu %ymm0, 128(%rax)
        vperm2i128 $0x20, %ymm13, %ymm11, %ymm1
        vmovdqu %ymm1, 128(%r9)
        vperm2i128 $0x31, %ymm12, %ymm10, %ymm2
        vmovdqu %ymm2, 128(%rdx)
        vperm2i128 $0x31, %ymm13, %ymm11, %ymm3
        vmovdqu %ymm3, 128(%r10)
        vmovdqa 640(%rdi), %ymm0
        vmovdqa 672(%rdi), %ymm1
        vmovdqa 704(%rdi), %ymm2
        vmovdqa 736(%rdi), %ymm3
        vpunpcklqdq %ymm1, %ymm0, %ymm10
        vpunpckhqdq %ymm1, %ymm0, %ymm11
        vpunpcklqdq %ymm3, %ymm2, %ymm12
        vpunpckhqdq %ymm3, %ymm2, %ymm13
        vperm2i128 $0x20, %ymm12, %ymm10, %ymm0
        vmovdqu %ymm0, 160(%rax)
        vperm2i128 $0x20, %ymm13, %ymm11, %ymm1
        vmovdqu %ymm1, 160(%r9)
        vperm2i128 $0x31, %ymm12, %ymm10, %ymm2
        vmovdqu %ymm2, 160(%rdx)
        vperm2i128 $0x31, %ymm13, %ymm11, %ymm3
        vmovdqu %ymm3, 160(%r10)
        vmovq %xmm14, 192(%rax)
        vmovhpd %xmm14, 192(%r9)
        vextracti128 $1, %ymm14, %xmm15
        vmovq %xmm15, 192(%rdx)
        vmovhpd %xmm15, 192(%r10)
        vzeroupper
        movq %r11, %rsp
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

#endif /* MLD_SYS_X86_64_AVX2 && MLD_FIPS202_X86_64_NEED_X4_AVX2 && \
          !MLD_CONFIG_MULTILEVEL_NO_SHARED */

#if defined(__ELF__)
.section .note.GNU-stack,"",%progbits
#endif
