/* SPDX-License-Identifier: Apache-2.0 OR ISC OR MIT */
/* SysV. rdi is the aligned 256-word polynomial. rsi is the
 * table described in roots.inc. ymm15 selects bit 15, ymm14
 * holds the pair (128,8191).
 * Both transforms use ordinary coefficient order within a tile. */
#include "backend.h"

.text
.balign 4
.global MLD_ASM_NAMESPACE(pq_inverse)
MLD_ASM_FN_SYMBOL(pq_inverse)
        .cfi_startproc
        leaq 2112(%rsi), %rdx
        movl $32768, %ecx
        vmovd %ecx, %xmm15
        vpbroadcastd %xmm15, %ymm15
        movl $536805504, %ecx
        vmovd %ecx, %xmm14
        vpbroadcastd %xmm14, %ymm14
        addq $64, %rsi
        xorl %eax, %eax
Lpq_inverse_tiles:
        vmovdqa 0(%rdi,%rax), %ymm0
        vmovdqa 32(%rdi,%rax), %ymm1
        vmovdqa 64(%rdi,%rax), %ymm2
        vmovdqa 96(%rdi,%rax), %ymm3
        vmovdqa 128(%rdi,%rax), %ymm4
        vmovdqa 160(%rdi,%rax), %ymm5
        vmovdqa 192(%rdi,%rax), %ymm6
        vmovdqa 224(%rdi,%rax), %ymm7
        /* Transpose in place, keeping both split constants live. */
        vpunpckldq %ymm1, %ymm0, %ymm8
        vpunpckhdq %ymm1, %ymm0, %ymm9
        vpunpckldq %ymm3, %ymm2, %ymm10
        vpunpckhdq %ymm3, %ymm2, %ymm11
        vpunpckldq %ymm5, %ymm4, %ymm0
        vpunpckhdq %ymm5, %ymm4, %ymm1
        vpunpckldq %ymm7, %ymm6, %ymm2
        vpunpckhdq %ymm7, %ymm6, %ymm3
        vpunpcklqdq %ymm10, %ymm8, %ymm4
        vpunpckhqdq %ymm10, %ymm8, %ymm5
        vpunpcklqdq %ymm11, %ymm9, %ymm6
        vpunpckhqdq %ymm11, %ymm9, %ymm7
        vpunpcklqdq %ymm2, %ymm0, %ymm8
        vpunpckhqdq %ymm2, %ymm0, %ymm9
        vpunpcklqdq %ymm3, %ymm1, %ymm10
        vpunpckhqdq %ymm3, %ymm1, %ymm11
        vperm2i128 $0x20, %ymm8, %ymm4, %ymm0
        vperm2i128 $0x31, %ymm8, %ymm4, %ymm4
        vperm2i128 $0x20, %ymm9, %ymm5, %ymm1
        vperm2i128 $0x31, %ymm9, %ymm5, %ymm5
        vperm2i128 $0x20, %ymm10, %ymm6, %ymm2
        vperm2i128 $0x31, %ymm10, %ymm6, %ymm6
        vperm2i128 $0x20, %ymm11, %ymm7, %ymm3
        vperm2i128 $0x31, %ymm11, %ymm7, %ymm7
        /* Layer 7, distance 1. */
        vmovdqa 256(%rsi), %ymm8
        vmovdqa 288(%rsi), %ymm9
        vpsubd %ymm1, %ymm0, %ymm12
        vpaddd %ymm1, %ymm0, %ymm0
        vpxor %ymm15, %ymm12, %ymm12
        vpmaddwd %ymm8, %ymm12, %ymm13
        vpmaddwd %ymm9, %ymm12, %ymm12
        vpxor %ymm15, %ymm13, %ymm13
        vpmaddwd %ymm14, %ymm13, %ymm13
        vpaddd %ymm13, %ymm12, %ymm1
        vmovdqa 320(%rsi), %ymm8
        vmovdqa 352(%rsi), %ymm9
        vpsubd %ymm3, %ymm2, %ymm12
        vpaddd %ymm3, %ymm2, %ymm2
        vpxor %ymm15, %ymm12, %ymm12
        vpmaddwd %ymm8, %ymm12, %ymm13
        vpmaddwd %ymm9, %ymm12, %ymm12
        vpxor %ymm15, %ymm13, %ymm13
        vpmaddwd %ymm14, %ymm13, %ymm13
        vpaddd %ymm13, %ymm12, %ymm3
        vmovdqa 384(%rsi), %ymm8
        vmovdqa 416(%rsi), %ymm9
        vpsubd %ymm5, %ymm4, %ymm12
        vpaddd %ymm5, %ymm4, %ymm4
        vpxor %ymm15, %ymm12, %ymm12
        vpmaddwd %ymm8, %ymm12, %ymm13
        vpmaddwd %ymm9, %ymm12, %ymm12
        vpxor %ymm15, %ymm13, %ymm13
        vpmaddwd %ymm14, %ymm13, %ymm13
        vpaddd %ymm13, %ymm12, %ymm5
        vmovdqa 448(%rsi), %ymm8
        vmovdqa 480(%rsi), %ymm9
        vpsubd %ymm7, %ymm6, %ymm12
        vpaddd %ymm7, %ymm6, %ymm6
        vpxor %ymm15, %ymm12, %ymm12
        vpmaddwd %ymm8, %ymm12, %ymm13
        vpmaddwd %ymm9, %ymm12, %ymm12
        vpxor %ymm15, %ymm13, %ymm13
        vpmaddwd %ymm14, %ymm13, %ymm13
        vpaddd %ymm13, %ymm12, %ymm7
        /* Layer 6, distance 2. */
        vmovdqa 128(%rsi), %ymm8
        vmovdqa 160(%rsi), %ymm9
        vpsubd %ymm2, %ymm0, %ymm12
        vpaddd %ymm2, %ymm0, %ymm0
        vpxor %ymm15, %ymm12, %ymm12
        vpmaddwd %ymm8, %ymm12, %ymm13
        vpmaddwd %ymm9, %ymm12, %ymm12
        vpxor %ymm15, %ymm13, %ymm13
        vpmaddwd %ymm14, %ymm13, %ymm13
        vpaddd %ymm13, %ymm12, %ymm2
        vpsubd %ymm3, %ymm1, %ymm12
        vpaddd %ymm3, %ymm1, %ymm1
        vpxor %ymm15, %ymm12, %ymm12
        vpmaddwd %ymm8, %ymm12, %ymm13
        vpmaddwd %ymm9, %ymm12, %ymm12
        vpxor %ymm15, %ymm13, %ymm13
        vpmaddwd %ymm14, %ymm13, %ymm13
        vpaddd %ymm13, %ymm12, %ymm3
        vmovdqa 192(%rsi), %ymm8
        vmovdqa 224(%rsi), %ymm9
        vpsubd %ymm6, %ymm4, %ymm12
        vpaddd %ymm6, %ymm4, %ymm4
        vpxor %ymm15, %ymm12, %ymm12
        vpmaddwd %ymm8, %ymm12, %ymm13
        vpmaddwd %ymm9, %ymm12, %ymm12
        vpxor %ymm15, %ymm13, %ymm13
        vpmaddwd %ymm14, %ymm13, %ymm13
        vpaddd %ymm13, %ymm12, %ymm6
        vpsubd %ymm7, %ymm5, %ymm12
        vpaddd %ymm7, %ymm5, %ymm5
        vpxor %ymm15, %ymm12, %ymm12
        vpmaddwd %ymm8, %ymm12, %ymm13
        vpmaddwd %ymm9, %ymm12, %ymm12
        vpxor %ymm15, %ymm13, %ymm13
        vpmaddwd %ymm14, %ymm13, %ymm13
        vpaddd %ymm13, %ymm12, %ymm7
        /* Layer 5, distance 4. */
        vmovdqa 64(%rsi), %ymm8
        vmovdqa 96(%rsi), %ymm9
        vpsubd %ymm4, %ymm0, %ymm12
        vpaddd %ymm4, %ymm0, %ymm0
        vpxor %ymm15, %ymm12, %ymm12
        vpmaddwd %ymm8, %ymm12, %ymm13
        vpmaddwd %ymm9, %ymm12, %ymm12
        vpxor %ymm15, %ymm13, %ymm13
        vpmaddwd %ymm14, %ymm13, %ymm13
        vpaddd %ymm13, %ymm12, %ymm4
        vpsubd %ymm5, %ymm1, %ymm12
        vpaddd %ymm5, %ymm1, %ymm1
        vpxor %ymm15, %ymm12, %ymm12
        vpmaddwd %ymm8, %ymm12, %ymm13
        vpmaddwd %ymm9, %ymm12, %ymm12
        vpxor %ymm15, %ymm13, %ymm13
        vpmaddwd %ymm14, %ymm13, %ymm13
        vpaddd %ymm13, %ymm12, %ymm5
        vpsubd %ymm6, %ymm2, %ymm12
        vpaddd %ymm6, %ymm2, %ymm2
        vpxor %ymm15, %ymm12, %ymm12
        vpmaddwd %ymm8, %ymm12, %ymm13
        vpmaddwd %ymm9, %ymm12, %ymm12
        vpxor %ymm15, %ymm13, %ymm13
        vpmaddwd %ymm14, %ymm13, %ymm13
        vpaddd %ymm13, %ymm12, %ymm6
        vpsubd %ymm7, %ymm3, %ymm12
        vpaddd %ymm7, %ymm3, %ymm3
        vpxor %ymm15, %ymm12, %ymm12
        vpmaddwd %ymm8, %ymm12, %ymm13
        vpmaddwd %ymm9, %ymm12, %ymm12
        vpxor %ymm15, %ymm13, %ymm13
        vpmaddwd %ymm14, %ymm13, %ymm13
        vpaddd %ymm13, %ymm12, %ymm7
        /* Transpose in place, keeping both split constants live. */
        vpunpckldq %ymm1, %ymm0, %ymm8
        vpunpckhdq %ymm1, %ymm0, %ymm9
        vpunpckldq %ymm3, %ymm2, %ymm10
        vpunpckhdq %ymm3, %ymm2, %ymm11
        vpunpckldq %ymm5, %ymm4, %ymm0
        vpunpckhdq %ymm5, %ymm4, %ymm1
        vpunpckldq %ymm7, %ymm6, %ymm2
        vpunpckhdq %ymm7, %ymm6, %ymm3
        vpunpcklqdq %ymm10, %ymm8, %ymm4
        vpunpckhqdq %ymm10, %ymm8, %ymm5
        vpunpcklqdq %ymm11, %ymm9, %ymm6
        vpunpckhqdq %ymm11, %ymm9, %ymm7
        vpunpcklqdq %ymm2, %ymm0, %ymm8
        vpunpckhqdq %ymm2, %ymm0, %ymm9
        vpunpcklqdq %ymm3, %ymm1, %ymm10
        vpunpckhqdq %ymm3, %ymm1, %ymm11
        vperm2i128 $0x20, %ymm8, %ymm4, %ymm0
        vperm2i128 $0x31, %ymm8, %ymm4, %ymm4
        vperm2i128 $0x20, %ymm9, %ymm5, %ymm1
        vperm2i128 $0x31, %ymm9, %ymm5, %ymm5
        vperm2i128 $0x20, %ymm10, %ymm6, %ymm2
        vperm2i128 $0x31, %ymm10, %ymm6, %ymm6
        vperm2i128 $0x20, %ymm11, %ymm7, %ymm3
        vperm2i128 $0x31, %ymm11, %ymm7, %ymm7
        /* Layer 4, distance 8. */
        vpbroadcastd 16(%rsi), %ymm8
        vpbroadcastd 20(%rsi), %ymm9
        vpsubd %ymm1, %ymm0, %ymm12
        vpaddd %ymm1, %ymm0, %ymm0
        vpxor %ymm15, %ymm12, %ymm12
        vpmaddwd %ymm8, %ymm12, %ymm13
        vpmaddwd %ymm9, %ymm12, %ymm12
        vpxor %ymm15, %ymm13, %ymm13
        vpmaddwd %ymm14, %ymm13, %ymm13
        vpaddd %ymm13, %ymm12, %ymm1
        vpbroadcastd 24(%rsi), %ymm8
        vpbroadcastd 28(%rsi), %ymm9
        vpsubd %ymm3, %ymm2, %ymm12
        vpaddd %ymm3, %ymm2, %ymm2
        vpxor %ymm15, %ymm12, %ymm12
        vpmaddwd %ymm8, %ymm12, %ymm13
        vpmaddwd %ymm9, %ymm12, %ymm12
        vpxor %ymm15, %ymm13, %ymm13
        vpmaddwd %ymm14, %ymm13, %ymm13
        vpaddd %ymm13, %ymm12, %ymm3
        vpbroadcastd 32(%rsi), %ymm8
        vpbroadcastd 36(%rsi), %ymm9
        vpsubd %ymm5, %ymm4, %ymm12
        vpaddd %ymm5, %ymm4, %ymm4
        vpxor %ymm15, %ymm12, %ymm12
        vpmaddwd %ymm8, %ymm12, %ymm13
        vpmaddwd %ymm9, %ymm12, %ymm12
        vpxor %ymm15, %ymm13, %ymm13
        vpmaddwd %ymm14, %ymm13, %ymm13
        vpaddd %ymm13, %ymm12, %ymm5
        vpbroadcastd 40(%rsi), %ymm8
        vpbroadcastd 44(%rsi), %ymm9
        vpsubd %ymm7, %ymm6, %ymm12
        vpaddd %ymm7, %ymm6, %ymm6
        vpxor %ymm15, %ymm12, %ymm12
        vpmaddwd %ymm8, %ymm12, %ymm13
        vpmaddwd %ymm9, %ymm12, %ymm12
        vpxor %ymm15, %ymm13, %ymm13
        vpmaddwd %ymm14, %ymm13, %ymm13
        vpaddd %ymm13, %ymm12, %ymm7
        /* Layer 3, distance 16. */
        vpbroadcastd 0(%rsi), %ymm8
        vpbroadcastd 4(%rsi), %ymm9
        vpsubd %ymm2, %ymm0, %ymm12
        vpaddd %ymm2, %ymm0, %ymm0
        vpxor %ymm15, %ymm12, %ymm12
        vpmaddwd %ymm8, %ymm12, %ymm13
        vpmaddwd %ymm9, %ymm12, %ymm12
        vpxor %ymm15, %ymm13, %ymm13
        vpmaddwd %ymm14, %ymm13, %ymm13
        vpaddd %ymm13, %ymm12, %ymm2
        vpsubd %ymm3, %ymm1, %ymm12
        vpaddd %ymm3, %ymm1, %ymm1
        vpxor %ymm15, %ymm12, %ymm12
        vpmaddwd %ymm8, %ymm12, %ymm13
        vpmaddwd %ymm9, %ymm12, %ymm12
        vpxor %ymm15, %ymm13, %ymm13
        vpmaddwd %ymm14, %ymm13, %ymm13
        vpaddd %ymm13, %ymm12, %ymm3
        vpbroadcastd 8(%rsi), %ymm8
        vpbroadcastd 12(%rsi), %ymm9
        vpsubd %ymm6, %ymm4, %ymm12
        vpaddd %ymm6, %ymm4, %ymm4
        vpxor %ymm15, %ymm12, %ymm12
        vpmaddwd %ymm8, %ymm12, %ymm13
        vpmaddwd %ymm9, %ymm12, %ymm12
        vpxor %ymm15, %ymm13, %ymm13
        vpmaddwd %ymm14, %ymm13, %ymm13
        vpaddd %ymm13, %ymm12, %ymm6
        vpsubd %ymm7, %ymm5, %ymm12
        vpaddd %ymm7, %ymm5, %ymm5
        vpxor %ymm15, %ymm12, %ymm12
        vpmaddwd %ymm8, %ymm12, %ymm13
        vpmaddwd %ymm9, %ymm12, %ymm12
        vpxor %ymm15, %ymm13, %ymm13
        vpmaddwd %ymm14, %ymm13, %ymm13
        vpaddd %ymm13, %ymm12, %ymm7
        vmovdqa %ymm0, 0(%rdi,%rax)
        vmovdqa %ymm1, 32(%rdi,%rax)
        vmovdqa %ymm2, 64(%rdi,%rax)
        vmovdqa %ymm3, 96(%rdi,%rax)
        vmovdqa %ymm4, 128(%rdi,%rax)
        vmovdqa %ymm5, 160(%rdi,%rax)
        vmovdqa %ymm6, 192(%rdi,%rax)
        vmovdqa %ymm7, 224(%rdi,%rax)
        addq $512, %rsi
        addq $256, %rax
        cmpq $1024, %rax
        jne Lpq_inverse_tiles
        subq $2112, %rsi
        xorl %eax, %eax
Lpq_inverse_wide:
        vmovdqa 0(%rdi,%rax), %ymm0
        vmovdqa 128(%rdi,%rax), %ymm1
        vmovdqa 256(%rdi,%rax), %ymm2
        vmovdqa 384(%rdi,%rax), %ymm3
        vmovdqa 512(%rdi,%rax), %ymm4
        vmovdqa 640(%rdi,%rax), %ymm5
        vmovdqa 768(%rdi,%rax), %ymm6
        vmovdqa 896(%rdi,%rax), %ymm7
        vpsubd %ymm1, %ymm0, %ymm8
        vpsubd %ymm3, %ymm2, %ymm9
        vpbroadcastd 24(%rsi), %ymm10
        vpxor %ymm15, %ymm8, %ymm8
        vpbroadcastd 32(%rsi), %ymm11
        vpxor %ymm15, %ymm9, %ymm9
        vpmaddwd %ymm10, %ymm8, %ymm10
        vpmaddwd %ymm11, %ymm9, %ymm11
        vpbroadcastd 28(%rsi), %ymm12
        vpxor %ymm15, %ymm10, %ymm10
        vpbroadcastd 36(%rsi), %ymm13
        vpxor %ymm15, %ymm11, %ymm11
        vpmaddwd %ymm12, %ymm8, %ymm8
        vpmaddwd %ymm14, %ymm10, %ymm10
        vpmaddwd %ymm13, %ymm9, %ymm9
        vpmaddwd %ymm14, %ymm11, %ymm11
        vpaddd %ymm1, %ymm0, %ymm0
        vpsubd %ymm5, %ymm4, %ymm1
        vpbroadcastd 40(%rsi), %ymm12
        vpxor %ymm15, %ymm1, %ymm1
        vpmaddwd %ymm12, %ymm1, %ymm12
        vpbroadcastd 44(%rsi), %ymm13
        vpaddd %ymm10, %ymm8, %ymm8
        vpxor %ymm15, %ymm12, %ymm12
        vpmaddwd %ymm13, %ymm1, %ymm1
        vpmaddwd %ymm14, %ymm12, %ymm12
        vpaddd %ymm3, %ymm2, %ymm2
        vpsubd %ymm7, %ymm6, %ymm3
        vpbroadcastd 48(%rsi), %ymm10
        vpxor %ymm15, %ymm3, %ymm3
        vpmaddwd %ymm10, %ymm3, %ymm10
        vpbroadcastd 52(%rsi), %ymm13
        vpaddd %ymm11, %ymm9, %ymm9
        vpxor %ymm15, %ymm10, %ymm10
        vpmaddwd %ymm13, %ymm3, %ymm3
        vpmaddwd %ymm14, %ymm10, %ymm10
        vpaddd %ymm5, %ymm4, %ymm4
        vpaddd %ymm12, %ymm1, %ymm1
        vpaddd %ymm7, %ymm6, %ymm6
        vpaddd %ymm10, %ymm3, %ymm3
        vpsubd %ymm2, %ymm0, %ymm5
        vpsubd %ymm9, %ymm8, %ymm7
        vpbroadcastd 8(%rsi), %ymm10
        vpxor %ymm15, %ymm5, %ymm5
        vpxor %ymm15, %ymm7, %ymm7
        vpmaddwd %ymm10, %ymm5, %ymm11
        vpmaddwd %ymm10, %ymm7, %ymm10
        vpbroadcastd 12(%rsi), %ymm12
        vpbroadcastd 16(%rsi), %ymm13
        vpxor %ymm15, %ymm11, %ymm11
        vpxor %ymm15, %ymm10, %ymm10
        vpmaddwd %ymm12, %ymm5, %ymm5
        vpmaddwd %ymm14, %ymm11, %ymm11
        vpmaddwd %ymm12, %ymm7, %ymm7
        vpbroadcastd 20(%rsi), %ymm12
        vpmaddwd %ymm14, %ymm10, %ymm10
        vpaddd %ymm2, %ymm0, %ymm0
        vpsubd %ymm6, %ymm4, %ymm2
        vpxor %ymm15, %ymm2, %ymm2
        vpaddd %ymm11, %ymm5, %ymm5
        vpmaddwd %ymm13, %ymm2, %ymm11
        vpxor %ymm15, %ymm11, %ymm11
        vpmaddwd %ymm12, %ymm2, %ymm2
        vpmaddwd %ymm14, %ymm11, %ymm11
        vpaddd %ymm9, %ymm8, %ymm8
        vpsubd %ymm3, %ymm1, %ymm9
        vpxor %ymm15, %ymm9, %ymm9
        vpmaddwd %ymm13, %ymm9, %ymm13
        vpxor %ymm15, %ymm13, %ymm13
        vpmaddwd %ymm12, %ymm9, %ymm9
        vpaddd %ymm10, %ymm7, %ymm7
        vpmaddwd %ymm14, %ymm13, %ymm13
        vpaddd %ymm6, %ymm4, %ymm4
        vpaddd %ymm11, %ymm2, %ymm2
        vpaddd %ymm3, %ymm1, %ymm1
        vpaddd %ymm13, %ymm9, %ymm9
        vpsubd %ymm4, %ymm0, %ymm3
        vpaddd %ymm4, %ymm0, %ymm0
        vpbroadcastd 56(%rsi), %ymm4
        vpbroadcastd 0(%rsi), %ymm6
        vpxor %ymm15, %ymm3, %ymm3
        vpxor %ymm15, %ymm0, %ymm0
        vpmaddwd %ymm6, %ymm3, %ymm10
        vpmaddwd %ymm4, %ymm0, %ymm11
        vpbroadcastd 60(%rsi), %ymm12
        vpsubd %ymm1, %ymm8, %ymm13
        vpaddd %ymm1, %ymm8, %ymm1
        vpbroadcastd 4(%rsi), %ymm8
        vpxor %ymm15, %ymm13, %ymm13
        vpxor %ymm15, %ymm10, %ymm10
        vpxor %ymm15, %ymm11, %ymm11
        vpmaddwd %ymm8, %ymm3, %ymm3
        vpxor %ymm15, %ymm1, %ymm1
        vpmaddwd %ymm14, %ymm10, %ymm10
        vpmaddwd %ymm12, %ymm0, %ymm0
        vpmaddwd %ymm14, %ymm11, %ymm11
        vpaddd %ymm10, %ymm3, %ymm3
        vpsubd %ymm2, %ymm5, %ymm10
        vpaddd %ymm2, %ymm5, %ymm2
        vpmaddwd %ymm6, %ymm13, %ymm5
        vpxor %ymm15, %ymm5, %ymm5
        vpmaddwd %ymm8, %ymm13, %ymm13
        vpmaddwd %ymm14, %ymm5, %ymm5
        vpaddd %ymm11, %ymm0, %ymm0
        vpxor %ymm15, %ymm10, %ymm10
        vpxor %ymm15, %ymm2, %ymm2
        vpmaddwd %ymm4, %ymm1, %ymm11
        vpxor %ymm15, %ymm11, %ymm11
        vpmaddwd %ymm12, %ymm1, %ymm1
        vpmaddwd %ymm14, %ymm11, %ymm11
        vpaddd %ymm5, %ymm13, %ymm5
        vpsubd %ymm9, %ymm7, %ymm13
        vpaddd %ymm9, %ymm7, %ymm7
        vpmaddwd %ymm6, %ymm10, %ymm9
        vpxor %ymm15, %ymm9, %ymm9
        vpmaddwd %ymm8, %ymm10, %ymm10
        vpmaddwd %ymm14, %ymm9, %ymm9
        vpaddd %ymm11, %ymm1, %ymm1
        vpxor %ymm15, %ymm13, %ymm13
        vpxor %ymm15, %ymm7, %ymm7
        vpmaddwd %ymm4, %ymm2, %ymm11
        vpmaddwd %ymm6, %ymm13, %ymm6
        vpmaddwd %ymm4, %ymm7, %ymm4
        vpxor %ymm15, %ymm11, %ymm11
        vpxor %ymm15, %ymm6, %ymm6
        vpmaddwd %ymm12, %ymm2, %ymm2
        vpmaddwd %ymm14, %ymm11, %ymm11
        vpmaddwd %ymm8, %ymm13, %ymm8
        vpmaddwd %ymm14, %ymm6, %ymm6
        vpaddd %ymm9, %ymm10, %ymm9
        vpxor %ymm15, %ymm4, %ymm4
        vpmaddwd %ymm12, %ymm7, %ymm7
        vpmaddwd %ymm14, %ymm4, %ymm4
        vpaddd %ymm11, %ymm2, %ymm2
        vpaddd %ymm6, %ymm8, %ymm6
        vpaddd %ymm4, %ymm7, %ymm4
        vpaddd 0(%rdx,%rax), %ymm0, %ymm0
        vpaddd 128(%rdx,%rax), %ymm1, %ymm1
        vpaddd 256(%rdx,%rax), %ymm2, %ymm2
        vpaddd 384(%rdx,%rax), %ymm4, %ymm4
        vpaddd 512(%rdx,%rax), %ymm3, %ymm3
        vpaddd 640(%rdx,%rax), %ymm5, %ymm5
        vpaddd 768(%rdx,%rax), %ymm9, %ymm9
        vpaddd 896(%rdx,%rax), %ymm6, %ymm6
        vmovdqa %ymm0, 0(%rdi,%rax)
        vmovdqa %ymm1, 128(%rdi,%rax)
        vmovdqa %ymm2, 256(%rdi,%rax)
        vmovdqa %ymm4, 384(%rdi,%rax)
        vmovdqa %ymm3, 512(%rdi,%rax)
        vmovdqa %ymm5, 640(%rdi,%rax)
        vmovdqa %ymm9, 768(%rdi,%rax)
        vmovdqa %ymm6, 896(%rdi,%rax)
        addq $32, %rax
        cmpq $128, %rax
        jne Lpq_inverse_wide
        vzeroupper
        retq
        .cfi_endproc

MLD_ASM_FN_SIZE(pq_inverse)
#if defined(__ELF__)
.section .note.GNU-stack,"",%progbits
#endif
