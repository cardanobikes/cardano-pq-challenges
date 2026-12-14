/*
 * Copyright (c) The mlkem-native project authors
 * Copyright (c) The mldsa-native project authors
 * SPDX-License-Identifier: Apache-2.0 OR ISC OR MIT
 */
/* Four interleaved SHAKE states, SysV ABI.
 * rdi is a 32-byte aligned array of 25 vectors. rsi and rdx
 * point to the round constants and the byte shuffle masks.
 * rcx points to the output tape. r8 holds four unsigned byte offsets.
 * Each output area is 200 bytes, disjoint from the other three. */
#include "backend.h"

#if defined(MLD_SYS_X86_64_AVX2) && \
    defined(MLD_FIPS202_X86_64_NEED_X4_AVX2) && \
    !defined(MLD_CONFIG_MULTILEVEL_NO_SHARED)

/* Four-state permutation for the public inputs of verification.
 * Each vector carries the same word of all four states. Keep C[0..4]
 * in ymm5..9 across rounds, accumulating parities as chi produces
 * each row, and keep A[4,4] in ymm14. Remaining words alternate
 * between the caller's state area and 24 aligned stack slots.
 * In each round ymm0..4 are theta differences, ymm10..14 form one
 * row of pi, and ymm15 is scratch. The byte rotations use the supplied masks.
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
        vpxor 544(%rdi), %ymm7, %ymm7
        vpxor 576(%rdi), %ymm8, %ymm8
        vpxor 608(%rdi), %ymm9, %ymm9
        vpxor 640(%rdi), %ymm5, %ymm5
        vpxor 672(%rdi), %ymm6, %ymm6
        vpxor 704(%rdi), %ymm7, %ymm7
        vpxor 736(%rdi), %ymm8, %ymm8
        vmovdqa 768(%rdi), %ymm14
        vpxor %ymm14, %ymm9, %ymm9
        leaq 192(%rsi), %r10

/* A uniform bit rotation commutes with theta, pi and chi.
 * Add 28 then 36 to the rho offsets, rotate iota accordingly.
 * The cumulative rotation is zero mod 64 after 24 rounds. */
Lpq_pair:
        vpsrlq $63, %ymm5, %ymm0
        vpsrlq $63, %ymm8, %ymm1
        vpsrlq $63, %ymm7, %ymm2
        vpaddq %ymm6, %ymm6, %ymm3
        vpsrlq $63, %ymm9, %ymm4
        vpsrlq $63, %ymm6, %ymm10
        vpaddq %ymm8, %ymm8, %ymm11
        vpor %ymm1, %ymm11, %ymm12
        vpaddq %ymm5, %ymm5, %ymm1
        vpaddq %ymm9, %ymm9, %ymm11
        vpor %ymm10, %ymm3, %ymm13
        vpaddq %ymm7, %ymm7, %ymm3
        vpor %ymm4, %ymm11, %ymm10
        vpor %ymm0, %ymm1, %ymm4
        vpor %ymm2, %ymm3, %ymm0
        vpxor %ymm5, %ymm0, %ymm1
        vpxor %ymm8, %ymm4, %ymm0
        vpxor 192(%rdi), %ymm1, %ymm2
        vpxor %ymm6, %ymm12, %ymm3
        vpxor %ymm7, %ymm10, %ymm4
        vpxor %ymm9, %ymm13, %ymm5
        vpxor 0(%rdi), %ymm5, %ymm6
        vpxor 576(%rdi), %ymm4, %ymm7
        vpxor 384(%rdi), %ymm3, %ymm8
        vpsrlq $57, %ymm8, %ymm9
        vpshufb 0(%rdx), %ymm2, %ymm10
        vpsllq $28, %ymm6, %ymm2
        vpsllq $7, %ymm8, %ymm11
        vpsrlq $36, %ymm6, %ymm8
        vpor %ymm8, %ymm2, %ymm6
        vpxor %ymm14, %ymm0, %ymm2
        vpsrlq $15, %ymm7, %ymm8
        vpor %ymm9, %ymm11, %ymm12
        vpbroadcastq 0(%rsi), %ymm9
        vpsllq $49, %ymm7, %ymm11
        vpandn %ymm12, %ymm10, %ymm7
        vpxor %ymm6, %ymm7, %ymm13
        vpxor %ymm9, %ymm13, %ymm7
        vmovdqa %ymm7, 0(%rsp)
        vpsrlq $22, %ymm2, %ymm9
        vpsllq $42, %ymm2, %ymm13
        vpor %ymm9, %ymm13, %ymm2
        vpor %ymm8, %ymm11, %ymm9
        vpandn %ymm2, %ymm9, %ymm8
        vpandn %ymm9, %ymm12, %ymm11
        vpxor %ymm12, %ymm8, %ymm13
        vpxor %ymm10, %ymm11, %ymm8
        vmovdqa %ymm13, 64(%rsp)
        vmovdqa %ymm8, 32(%rsp)
        vpxor 128(%rdi), %ymm0, %ymm11
        vpandn %ymm10, %ymm6, %ymm12
        vpandn %ymm6, %ymm2, %ymm10
        vpxor %ymm9, %ymm10, %ymm6
        vpxor 352(%rdi), %ymm1, %ymm9
        vpxor 160(%rdi), %ymm5, %ymm10
        vmovdqa %ymm6, 96(%rsp)
        vpxor 544(%rdi), %ymm3, %ymm14
        vpxor 736(%rdi), %ymm4, %ymm15
        vpxor %ymm2, %ymm12, %ymm2
        vpsrlq $9, %ymm11, %ymm12
        vmovdqa %ymm2, 128(%rsp)
        vpsllq $55, %ymm11, %ymm11
        vpor %ymm12, %ymm11, %ymm11
        vpsrlq $26, %ymm9, %ymm12
        vpsllq $38, %ymm9, %ymm9
        vpor %ymm12, %ymm9, %ymm9
        vpandn %ymm9, %ymm10, %ymm12
        vpxor %ymm11, %ymm12, %ymm12
        vpxor %ymm12, %ymm7, %ymm7
        vmovdqa %ymm12, 480(%rsp)
        vpsllq $43, %ymm14, %ymm12
        vpsrlq $21, %ymm14, %ymm14
        vpor %ymm14, %ymm12, %ymm12
        vpsllq $20, %ymm15, %ymm14
        vpsrlq $44, %ymm15, %ymm15
        vpor %ymm15, %ymm14, %ymm14
        vpandn %ymm12, %ymm9, %ymm15
        vpxor %ymm10, %ymm15, %ymm15
        vpxor %ymm15, %ymm8, %ymm8
        vmovdqa %ymm15, 512(%rsp)
        vpandn %ymm11, %ymm14, %ymm15
        vpxor %ymm12, %ymm15, %ymm15
        vpxor %ymm15, %ymm6, %ymm6
        vpandn %ymm14, %ymm12, %ymm12
        vpxor %ymm9, %ymm12, %ymm9
        vpandn %ymm10, %ymm11, %ymm12
        vmovdqa %ymm15, 576(%rsp)
        vpxor %ymm9, %ymm13, %ymm10
        vpxor %ymm14, %ymm12, %ymm11
        vmovdqa %ymm9, 544(%rsp)
        vpxor 704(%rdi), %ymm3, %ymm9
        vpxor 288(%rdi), %ymm0, %ymm12
        vpxor %ymm11, %ymm2, %ymm13
        vpxor 320(%rdi), %ymm5, %ymm2
        vpxor 512(%rdi), %ymm1, %ymm14
        vmovdqa %ymm11, 608(%rsp)
        vpshufb 64(%rdx), %ymm12, %ymm11
        vpxor 96(%rdi), %ymm4, %ymm12
        vpsrlq $33, %ymm2, %ymm15
        vpsllq $31, %ymm2, %ymm2
        vpor %ymm15, %ymm2, %ymm2
        vpshufb 96(%rdx), %ymm12, %ymm15
        vpsrlq $55, %ymm14, %ymm12
        vpsllq $9, %ymm14, %ymm14
        vpor %ymm12, %ymm14, %ymm12
        vpandn %ymm2, %ymm11, %ymm14
        vpxor %ymm15, %ymm14, %ymm14
        vpxor %ymm14, %ymm7, %ymm7
        vmovdqa %ymm14, 160(%rsp)
        vpandn %ymm12, %ymm2, %ymm14
        vpxor %ymm11, %ymm14, %ymm14
        vpxor %ymm14, %ymm8, %ymm8
        vmovdqa %ymm14, 192(%rsp)
        vpsrlq $39, %ymm9, %ymm14
        vpsllq $25, %ymm9, %ymm9
        vpor %ymm14, %ymm9, %ymm9
        vpandn %ymm15, %ymm9, %ymm14
        vpxor %ymm12, %ymm14, %ymm14
        vpxor %ymm14, %ymm6, %ymm6
        vpandn %ymm9, %ymm12, %ymm12
        vpxor %ymm2, %ymm12, %ymm2
        vpandn %ymm11, %ymm15, %ymm12
        vmovdqa %ymm14, 256(%rsp)
        vpxor %ymm2, %ymm10, %ymm11
        vpxor %ymm9, %ymm12, %ymm10
        vmovdqa %ymm2, 224(%rsp)
        vpxor 608(%rdi), %ymm0, %ymm2
        vpxor 640(%rdi), %ymm5, %ymm9
        vpxor 416(%rdi), %ymm4, %ymm12
        vpxor %ymm10, %ymm13, %ymm14
        vpxor 32(%rdi), %ymm1, %ymm13
        vmovdqa %ymm10, 288(%rsp)
        vpsllq $29, %ymm13, %ymm10
        vpxor 224(%rdi), %ymm3, %ymm15
        vpsrlq $35, %ymm13, %ymm13
        vpor %ymm13, %ymm10, %ymm10
        vpsrlq $11, %ymm12, %ymm13
        vpsllq $53, %ymm12, %ymm12
        vpor %ymm13, %ymm12, %ymm12
        vpsrlq $30, %ymm15, %ymm13
        vpsllq $34, %ymm15, %ymm15
        vpor %ymm13, %ymm15, %ymm13
        vpsllq $36, %ymm2, %ymm15
        vpsrlq $28, %ymm2, %ymm2
        vpor %ymm2, %ymm15, %ymm2
        vpandn %ymm12, %ymm13, %ymm15
        vpxor %ymm10, %ymm15, %ymm15
        vpxor %ymm15, %ymm7, %ymm7
        vmovdqa %ymm15, 320(%rsp)
        vpsrlq $18, %ymm9, %ymm15
        vpsllq $46, %ymm9, %ymm9
        vpor %ymm15, %ymm9, %ymm9
        vpandn %ymm2, %ymm12, %ymm15
        vpxor %ymm13, %ymm15, %ymm15
        vmovdqa %ymm15, 352(%rsp)
        vpxor %ymm15, %ymm8, %ymm8
        vpandn %ymm10, %ymm9, %ymm15
        vpxor %ymm2, %ymm15, %ymm15
        vpxor %ymm15, %ymm6, %ymm6
        vpandn %ymm9, %ymm2, %ymm2
        vpxor %ymm12, %ymm2, %ymm2
        vpandn %ymm13, %ymm10, %ymm12
        vpxor %ymm2, %ymm11, %ymm10
        vpxor %ymm9, %ymm12, %ymm11
        vmovdqa %ymm2, 384(%rsp)
        vpxor 64(%rdi), %ymm3, %ymm2
        vpxor %ymm11, %ymm14, %ymm3
        vpxor 256(%rdi), %ymm4, %ymm9
        vmovdqa %ymm15, 416(%rsp)
        vpsrlq $38, %ymm2, %ymm4
        vpxor 448(%rdi), %ymm0, %ymm12
        vpxor 672(%rdi), %ymm1, %ymm0
        vpxor 480(%rdi), %ymm5, %ymm1
        vmovdqa %ymm11, 448(%rsp)
        vpsllq $19, %ymm9, %ymm5
        vpsllq $26, %ymm2, %ymm11
        vpor %ymm4, %ymm11, %ymm2
        vpsrlq $45, %ymm9, %ymm4
        vpor %ymm4, %ymm5, %ymm9
        vpsrlq $61, %ymm12, %ymm4
        vpsrlq $59, %ymm1, %ymm5
        vpsllq $3, %ymm12, %ymm11
        vpsllq $5, %ymm1, %ymm12
        vpor %ymm4, %ymm11, %ymm1
        vpor %ymm5, %ymm12, %ymm4
        vpandn %ymm1, %ymm9, %ymm5
        vpxor %ymm2, %ymm5, %ymm11
        vmovdqa %ymm11, 640(%rsp)
        vpxor %ymm11, %ymm7, %ymm5
        vpsllq $30, %ymm0, %ymm7
        vpsrlq $34, %ymm0, %ymm11
        vpandn %ymm4, %ymm1, %ymm0
        vpor %ymm11, %ymm7, %ymm12
        vpandn %ymm12, %ymm4, %ymm7
        vpxor %ymm9, %ymm0, %ymm11
        vmovdqa %ymm11, 672(%rsp)
        vpxor %ymm1, %ymm7, %ymm0
        vpxor %ymm11, %ymm8, %ymm1
        vpandn %ymm2, %ymm12, %ymm7
        vpxor %ymm0, %ymm10, %ymm8
        vpxor %ymm4, %ymm7, %ymm10
        vpxor %ymm10, %ymm6, %ymm4
        vpandn %ymm9, %ymm2, %ymm6
        vpxor %ymm12, %ymm6, %ymm2
        vmovdqa %ymm10, 736(%rsp)
        vmovdqa %ymm0, 704(%rsp)
        vpxor %ymm2, %ymm3, %ymm0
        vpsrlq $63, %ymm1, %ymm3
        vpsrlq $63, %ymm0, %ymm6
        vpaddq %ymm1, %ymm1, %ymm7
        vpaddq %ymm8, %ymm8, %ymm9
        vpsrlq $63, %ymm4, %ymm10
        vpsrlq $63, %ymm5, %ymm11
        vpaddq %ymm4, %ymm4, %ymm12
        vpsrlq $63, %ymm8, %ymm13
        vpaddq %ymm5, %ymm5, %ymm14
        vpor %ymm13, %ymm9, %ymm15
        vpor %ymm11, %ymm14, %ymm9
        vpor %ymm3, %ymm7, %ymm11
        vpor %ymm10, %ymm12, %ymm3
        vpaddq %ymm0, %ymm0, %ymm7
        vpxor %ymm1, %ymm3, %ymm10
        vpxor %ymm4, %ymm9, %ymm1
        vpxor %ymm5, %ymm15, %ymm3
        vpor %ymm6, %ymm7, %ymm4
        vpxor 192(%rsp), %ymm3, %ymm5
        vpxor %ymm8, %ymm4, %ymm6
        vpxor %ymm0, %ymm11, %ymm4
        vpxor 384(%rsp), %ymm10, %ymm0
        vpxor 0(%rsp), %ymm4, %ymm7
        vpshufb 32(%rdx), %ymm5, %ymm8
        vpsllq $36, %ymm7, %ymm5
        vpsrlq $49, %ymm0, %ymm9
        vpxor 576(%rsp), %ymm6, %ymm11
        vpxor %ymm2, %ymm1, %ymm12
        vpsllq $15, %ymm0, %ymm2
        vpor %ymm9, %ymm2, %ymm0
        vpsrlq $28, %ymm7, %ymm2
        vpandn %ymm0, %ymm8, %ymm7
        vpor %ymm2, %ymm5, %ymm9
        vpsrlq $7, %ymm11, %ymm2
        vpxor %ymm9, %ymm7, %ymm5
        vpsllq $57, %ymm11, %ymm7
        vpor %ymm2, %ymm7, %ymm11
        vpandn %ymm11, %ymm0, %ymm2
        vpbroadcastq 8(%rsi), %ymm7
        vpxor %ymm7, %ymm5, %ymm13
        vmovdqa %ymm13, 0(%rdi)
        vpsllq $50, %ymm12, %ymm5
        vpsrlq $14, %ymm12, %ymm7
        vpor %ymm7, %ymm5, %ymm12
        vpandn %ymm12, %ymm11, %ymm5
        vpxor %ymm0, %ymm5, %ymm7
        vpxor %ymm8, %ymm2, %ymm0
        vmovdqa %ymm7, 64(%rdi)
        vmovdqa %ymm0, 32(%rdi)
        vpxor 128(%rsp), %ymm1, %ymm2
        vpandn %ymm9, %ymm12, %ymm5
        vpxor 160(%rsp), %ymm4, %ymm14
        vpandn %ymm8, %ymm9, %ymm15
        vpxor %ymm11, %ymm5, %ymm8
        vpxor 352(%rsp), %ymm3, %ymm5
        vpxor %ymm12, %ymm15, %ymm9
        vmovdqa %ymm8, 96(%rdi)
        vpxor 736(%rsp), %ymm6, %ymm11
        vpsrlq $1, %ymm2, %ymm12
        vpxor 544(%rsp), %ymm10, %ymm15
        vmovdqa %ymm9, 128(%rdi)
        vpsllq $63, %ymm2, %ymm2
        vpshufb 0(%rdx), %ymm14, %ymm14
        vpor %ymm12, %ymm2, %ymm2
        vpsllq $46, %ymm5, %ymm12
        vpsrlq $18, %ymm5, %ymm5
        vpor %ymm5, %ymm12, %ymm5
        vpsrlq $13, %ymm15, %ymm12
        vpsllq $51, %ymm15, %ymm15
        vpor %ymm12, %ymm15, %ymm12
        vpandn %ymm5, %ymm14, %ymm15
        vpxor %ymm2, %ymm15, %ymm15
        vmovdqa %ymm15, 480(%rdi)
        vpxor %ymm15, %ymm13, %ymm13
        vpsrlq $36, %ymm11, %ymm15
        vpsllq $28, %ymm11, %ymm11
        vpor %ymm15, %ymm11, %ymm11
        vpandn %ymm12, %ymm5, %ymm15
        vpxor %ymm14, %ymm15, %ymm15
        vpxor %ymm15, %ymm0, %ymm0
        vmovdqa %ymm15, 512(%rdi)
        vpandn %ymm2, %ymm11, %ymm15
        vpxor %ymm12, %ymm15, %ymm15
        vpxor %ymm15, %ymm8, %ymm8
        vpandn %ymm11, %ymm12, %ymm12
        vmovdqa %ymm15, 576(%rdi)
        vpxor %ymm5, %ymm12, %ymm15
        vpxor %ymm15, %ymm7, %ymm5
        vpandn %ymm14, %ymm2, %ymm7
        vpxor %ymm11, %ymm7, %ymm2
        vmovdqa %ymm15, 544(%rdi)
        vpxor 704(%rsp), %ymm10, %ymm7
        vpxor 320(%rsp), %ymm4, %ymm11
        vpxor 288(%rsp), %ymm1, %ymm12
        vpxor 96(%rsp), %ymm6, %ymm14
        vpxor 512(%rsp), %ymm3, %ymm15
        vpxor %ymm2, %ymm9, %ymm9
        vmovdqa %ymm2, 608(%rdi)
        vpsllq $39, %ymm11, %ymm2
        vpsrlq $25, %ymm11, %ymm11
        vpor %ymm11, %ymm2, %ymm2
        vpshufb 96(%rdx), %ymm12, %ymm11
        vpsllq $17, %ymm15, %ymm12
        vpsrlq $47, %ymm15, %ymm15
        vpor %ymm15, %ymm12, %ymm12
        vpandn %ymm2, %ymm11, %ymm15
        vpxor %ymm14, %ymm15, %ymm15
        vmovdqa %ymm15, 160(%rdi)
        vpxor %ymm15, %ymm13, %ymm13
        vpsrlq $31, %ymm7, %ymm15
        vpsllq $33, %ymm7, %ymm7
        vpor %ymm15, %ymm7, %ymm7
        vpandn %ymm12, %ymm2, %ymm15
        vpxor %ymm11, %ymm15, %ymm15
        vmovdqa %ymm15, 192(%rdi)
        vpxor %ymm15, %ymm0, %ymm0
        vpandn %ymm7, %ymm12, %ymm15
        vpxor %ymm2, %ymm15, %ymm2
        vpandn %ymm11, %ymm14, %ymm15
        vpandn %ymm14, %ymm7, %ymm11
        vpxor %ymm12, %ymm11, %ymm14
        vpxor %ymm2, %ymm5, %ymm11
        vpxor %ymm7, %ymm15, %ymm5
        vpxor %ymm14, %ymm8, %ymm7
        vmovdqa %ymm14, 256(%rdi)
        vmovdqa %ymm2, 224(%rdi)
        vpxor 32(%rsp), %ymm3, %ymm2
        vpxor 640(%rsp), %ymm4, %ymm8
        vpxor 608(%rsp), %ymm1, %ymm12
        vmovdqa %ymm5, 288(%rdi)
        vpxor 416(%rsp), %ymm6, %ymm14
        vpxor %ymm5, %ymm9, %ymm15
        vpsllq $37, %ymm2, %ymm5
        vpsrlq $27, %ymm2, %ymm9
        vpor %ymm9, %ymm5, %ymm2
        vpxor 224(%rsp), %ymm10, %ymm5
        vpsrlq $22, %ymm5, %ymm9
        vpsllq $42, %ymm5, %ymm5
        vpor %ymm9, %ymm5, %ymm5
        vpsrlq $3, %ymm14, %ymm9
        vpsllq $61, %ymm14, %ymm14
        vpor %ymm9, %ymm14, %ymm9
        vpandn %ymm9, %ymm5, %ymm14
        vpxor %ymm2, %ymm14, %ymm14
        vpxor %ymm14, %ymm13, %ymm13
        vmovdqa %ymm14, 320(%rdi)
        vpsllq $44, %ymm12, %ymm14
        vpsrlq $20, %ymm12, %ymm12
        vpor %ymm12, %ymm14, %ymm12
        vpsllq $54, %ymm8, %ymm14
        vpsrlq $10, %ymm8, %ymm8
        vpor %ymm8, %ymm14, %ymm8
        vpandn %ymm12, %ymm9, %ymm14
        vpxor %ymm5, %ymm14, %ymm14
        vmovdqa %ymm14, 352(%rdi)
        vpxor %ymm14, %ymm0, %ymm0
        vpandn %ymm8, %ymm12, %ymm14
        vpxor %ymm9, %ymm14, %ymm9
        vpandn %ymm5, %ymm2, %ymm14
        vpandn %ymm2, %ymm8, %ymm5
        vpxor %ymm12, %ymm5, %ymm2
        vpxor %ymm2, %ymm7, %ymm12
        vpxor %ymm9, %ymm11, %ymm11
        vpxor %ymm8, %ymm14, %ymm5
        vmovdqa %ymm9, 384(%rdi)
        vpxor 256(%rsp), %ymm6, %ymm7
        vmovdqa %ymm5, 448(%rdi)
        vpxor 64(%rsp), %ymm10, %ymm6
        vpxor %ymm5, %ymm15, %ymm8
        vmovdqa %ymm2, 416(%rdi)
        vpxor 480(%rsp), %ymm4, %ymm2
        vpsllq $34, %ymm6, %ymm4
        vpsrlq $30, %ymm6, %ymm5
        vpxor 448(%rsp), %ymm1, %ymm6
        vpxor 672(%rsp), %ymm3, %ymm1
        vpsrlq $37, %ymm7, %ymm3
        vpsrlq $53, %ymm6, %ymm9
        vpor %ymm5, %ymm4, %ymm10
        vpsllq $11, %ymm6, %ymm4
        vpor %ymm9, %ymm4, %ymm14
        vpsllq $27, %ymm7, %ymm4
        vpor %ymm3, %ymm4, %ymm7
        vpsllq $13, %ymm2, %ymm3
        vpsrlq $51, %ymm2, %ymm4
        vpor %ymm4, %ymm3, %ymm2
        vpandn %ymm14, %ymm7, %ymm3
        vpandn %ymm2, %ymm14, %ymm4
        vpxor %ymm10, %ymm3, %ymm9
        vpxor %ymm7, %ymm4, %ymm3
        vpxor %ymm9, %ymm13, %ymm5
        vpxor %ymm3, %ymm0, %ymm6
        vmovdqa %ymm9, 640(%rdi)
        vmovdqa %ymm3, 672(%rdi)
        vpsllq $38, %ymm1, %ymm0
        vpsrlq $26, %ymm1, %ymm3
        vpor %ymm3, %ymm0, %ymm1
        vpandn %ymm1, %ymm2, %ymm0
        vpxor %ymm14, %ymm0, %ymm3
        vpandn %ymm7, %ymm10, %ymm0
        vmovdqa %ymm3, 704(%rdi)
        vpxor %ymm3, %ymm11, %ymm7
        vpxor %ymm1, %ymm0, %ymm14
        vpxor %ymm14, %ymm8, %ymm9
        vpandn %ymm10, %ymm1, %ymm0
        vpxor %ymm2, %ymm0, %ymm1
        vmovdqa %ymm1, 736(%rdi)
        vpxor %ymm1, %ymm12, %ymm8
        addq $16, %rsi
        cmpq %r10, %rsi
        jne Lpq_pair
        vmovdqa %ymm14, 768(%rdi)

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

#endif /* MLD_SYS_X86_64_AVX2 && MLD_FIPS202_X86_64_NEED_X4_AVX2 && \
          !MLD_CONFIG_MULTILEVEL_NO_SHARED */

#if defined(__ELF__)
.section .note.GNU-stack,"",%progbits
#endif
