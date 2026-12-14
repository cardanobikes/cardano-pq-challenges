/* SPDX-License-Identifier: Apache-2.0 OR ISC OR MIT */
/* Loop bodies reordered by a dependency-preserving list scheduler with
 * registers re-allocated (cardanobikes); same operations as
 * lisicky-trident, whose design this is. */
/* SysV. rdi is the aligned 256-word polynomial. rsi is the
 * table described in roots.inc. ymm15 selects bit 15, ymm14
 * holds the pair (128,8191).
 * Both transforms use ordinary coefficient order within a tile. */
#include "backend.h"

.text
.balign 4
.global MLD_ASM_NAMESPACE(pq_forward)
MLD_ASM_FN_SYMBOL(pq_forward)
        .cfi_startproc
        leaq 2112(%rsi), %rdx
        movl $32768, %ecx
        vmovd %ecx, %xmm15
        vpbroadcastd %xmm15, %ymm15
        movl $536805504, %ecx
        vmovd %ecx, %xmm14
        vpbroadcastd %xmm14, %ymm14
        xorl %eax, %eax
Lpq_forward_wide:
        vmovdqa 896(%rdi,%rax), %ymm0
        vpbroadcastd 0(%rsi), %ymm1
        vpxor %ymm15, %ymm0, %ymm0
        vpmaddwd %ymm1, %ymm0, %ymm2
        vpbroadcastd 4(%rsi), %ymm3
        vmovdqa 640(%rdi,%rax), %ymm4
        vmovdqa 768(%rdi,%rax), %ymm5
        vpxor %ymm15, %ymm2, %ymm2
        vpmaddwd %ymm3, %ymm0, %ymm0
        vpmaddwd %ymm14, %ymm2, %ymm2
        vmovdqa 384(%rdi,%rax), %ymm6
        vpaddd %ymm2, %ymm0, %ymm0
        vpxor %ymm15, %ymm4, %ymm4
        vpxor %ymm15, %ymm5, %ymm5
        vpaddd %ymm0, %ymm6, %ymm2
        vpsubd %ymm0, %ymm6, %ymm0
        vpxor %ymm15, %ymm2, %ymm2
        vpxor %ymm15, %ymm0, %ymm0
        vpmaddwd %ymm1, %ymm4, %ymm6
        vpbroadcastd 16(%rsi), %ymm7
        vpbroadcastd 8(%rsi), %ymm8
        vpxor %ymm15, %ymm6, %ymm6
        vpmaddwd %ymm1, %ymm5, %ymm9
        vpmaddwd %ymm7, %ymm0, %ymm10
        vmovdqa 512(%rdi,%rax), %ymm11
        vpmaddwd %ymm3, %ymm4, %ymm4
        vpxor %ymm15, %ymm9, %ymm9
        vpmaddwd %ymm14, %ymm9, %ymm9
        vpxor %ymm15, %ymm10, %ymm10
        vpmaddwd %ymm14, %ymm6, %ymm6
        vpaddd %ymm6, %ymm4, %ymm4
        vpmaddwd %ymm8, %ymm2, %ymm6
        vpmaddwd %ymm3, %ymm5, %ymm5
        vpxor %ymm15, %ymm6, %ymm6
        vpaddd %ymm9, %ymm5, %ymm5
        vmovdqa 256(%rdi,%rax), %ymm9
        vpmaddwd %ymm14, %ymm6, %ymm6
        vpmaddwd %ymm14, %ymm10, %ymm10
        vpxor %ymm15, %ymm11, %ymm11
        vpmaddwd %ymm1, %ymm11, %ymm1
        vpmaddwd %ymm3, %ymm11, %ymm3
        vmovdqa 128(%rdi,%rax), %ymm11
        vpxor %ymm15, %ymm1, %ymm1
        vpmaddwd %ymm14, %ymm1, %ymm1
        vpaddd %ymm1, %ymm3, %ymm1
        vpbroadcastd 20(%rsi), %ymm3
        vpmaddwd %ymm3, %ymm0, %ymm0
        vpaddd %ymm10, %ymm0, %ymm0
        vpbroadcastd 12(%rsi), %ymm10
        vpmaddwd %ymm10, %ymm2, %ymm2
        vpaddd %ymm6, %ymm2, %ymm2
        vpsubd %ymm4, %ymm11, %ymm6
        vpaddd %ymm4, %ymm11, %ymm4
        vpaddd %ymm5, %ymm9, %ymm11
        vpsubd %ymm5, %ymm9, %ymm5
        vpsubd %ymm2, %ymm4, %ymm9
        vpxor %ymm15, %ymm11, %ymm11
        vpaddd %ymm2, %ymm4, %ymm2
        vpsubd %ymm0, %ymm6, %ymm4
        vpaddd %ymm0, %ymm6, %ymm0
        vpmaddwd %ymm8, %ymm11, %ymm8
        vpxor %ymm15, %ymm5, %ymm5
        vpbroadcastd 32(%rsi), %ymm6
        vpmaddwd %ymm7, %ymm5, %ymm7
        vpxor %ymm15, %ymm2, %ymm2
        vpxor %ymm15, %ymm9, %ymm9
        vpxor %ymm15, %ymm8, %ymm8
        vpmaddwd %ymm6, %ymm9, %ymm6
        vpmaddwd %ymm10, %ymm11, %ymm10
        vpbroadcastd 24(%rsi), %ymm11
        vpmaddwd %ymm14, %ymm8, %ymm8
        vpmaddwd %ymm11, %ymm2, %ymm11
        vpxor %ymm15, %ymm11, %ymm11
        vpxor %ymm15, %ymm7, %ymm7
        vpmaddwd %ymm14, %ymm7, %ymm7
        vpmaddwd %ymm3, %ymm5, %ymm3
        vmovdqa 0(%rdi,%rax), %ymm5
        vpxor %ymm15, %ymm0, %ymm0
        vpxor %ymm15, %ymm6, %ymm6
        vpmaddwd %ymm14, %ymm6, %ymm6
        vpmaddwd %ymm14, %ymm11, %ymm11
        vpaddd %ymm7, %ymm3, %ymm3
        vpbroadcastd 48(%rsi), %ymm7
        vpaddd %ymm8, %ymm10, %ymm8
        vpbroadcastd 40(%rsi), %ymm10
        vpmaddwd %ymm10, %ymm0, %ymm10
        vpxor %ymm15, %ymm10, %ymm10
        vpmaddwd %ymm14, %ymm10, %ymm10
        vpsubd %ymm1, %ymm5, %ymm12
        vpaddd %ymm1, %ymm5, %ymm1
        vpxor %ymm15, %ymm4, %ymm4
        vpmaddwd %ymm7, %ymm4, %ymm7
        vpxor %ymm15, %ymm7, %ymm7
        vpmaddwd %ymm14, %ymm7, %ymm7
        vpsubd %ymm8, %ymm1, %ymm5
        vpaddd %ymm8, %ymm1, %ymm1
        vpsubd %ymm3, %ymm12, %ymm8
        vpaddd %ymm3, %ymm12, %ymm3
        vpbroadcastd 28(%rsi), %ymm12
        vpmaddwd %ymm12, %ymm2, %ymm2
        vpaddd %ymm11, %ymm2, %ymm2
        vpbroadcastd 44(%rsi), %ymm11
        vpmaddwd %ymm11, %ymm0, %ymm0
        vpbroadcastd 52(%rsi), %ymm11
        vpmaddwd %ymm11, %ymm4, %ymm4
        vpbroadcastd 36(%rsi), %ymm11
        vpaddd %ymm7, %ymm4, %ymm4
        vpmaddwd %ymm11, %ymm9, %ymm9
        vpaddd %ymm6, %ymm9, %ymm6
        vpsubd %ymm2, %ymm1, %ymm7
        vpsubd %ymm4, %ymm8, %ymm9
        vpaddd %ymm10, %ymm0, %ymm0
        vpaddd %ymm2, %ymm1, %ymm1
        vpsubd %ymm6, %ymm5, %ymm2
        vpaddd %ymm0, %ymm3, %ymm10
        vpaddd %ymm4, %ymm8, %ymm4
        vmovdqa %ymm7, 128(%rdi,%rax)
        vpaddd %ymm6, %ymm5, %ymm5
        vmovdqa %ymm1, 0(%rdi,%rax)
        vmovdqa %ymm4, 768(%rdi,%rax)
        vmovdqa %ymm10, 512(%rdi,%rax)
        vpsubd %ymm0, %ymm3, %ymm0
        vmovdqa %ymm9, 896(%rdi,%rax)
        vmovdqa %ymm0, 640(%rdi,%rax)
        vmovdqa %ymm2, 384(%rdi,%rax)
        vmovdqa %ymm5, 256(%rdi,%rax)
        addq $32, %rax
        cmpq $128, %rax
        jne Lpq_forward_wide
        addq $64, %rsi
        xorl %eax, %eax
Lpq_forward_tiles:
        vmovdqa 96(%rdi,%rax), %ymm0
        vmovdqa 224(%rdi,%rax), %ymm1
        vmovdqa 32(%rdi,%rax), %ymm2
        vmovdqa 64(%rdi,%rax), %ymm3
        vmovdqa 160(%rdi,%rax), %ymm4
        vmovdqa 192(%rdi,%rax), %ymm5
        vpbroadcastd 0(%rsi), %ymm6
        vpbroadcastd 8(%rsi), %ymm7
        vpbroadcastd 4(%rsi), %ymm8
        vpbroadcastd 12(%rsi), %ymm9
        vpxor %ymm15, %ymm0, %ymm0
        vpmaddwd %ymm6, %ymm0, %ymm10
        vpxor %ymm15, %ymm1, %ymm1
        vpmaddwd %ymm7, %ymm1, %ymm11
        vpxor %ymm15, %ymm10, %ymm10
        vpxor %ymm15, %ymm11, %ymm11
        vpmaddwd %ymm8, %ymm0, %ymm0
        vpmaddwd %ymm14, %ymm10, %ymm10
        vpmaddwd %ymm9, %ymm1, %ymm1
        vpmaddwd %ymm14, %ymm11, %ymm11
        vpaddd %ymm10, %ymm0, %ymm0
        vpaddd %ymm11, %ymm1, %ymm1
        vmovdqa 0(%rdi,%rax), %ymm10
        vmovdqa 128(%rdi,%rax), %ymm11
        vpxor %ymm15, %ymm3, %ymm3
        vpsubd %ymm0, %ymm2, %ymm12
        vpaddd %ymm0, %ymm2, %ymm0
        vpxor %ymm15, %ymm5, %ymm5
        vpsubd %ymm1, %ymm4, %ymm2
        vpaddd %ymm1, %ymm4, %ymm1
        vpmaddwd %ymm6, %ymm3, %ymm6
        vpmaddwd %ymm7, %ymm5, %ymm7
        vpbroadcastd 16(%rsi), %ymm4
        vpxor %ymm15, %ymm0, %ymm0
        vpxor %ymm15, %ymm12, %ymm12
        vpxor %ymm15, %ymm1, %ymm1
        vpxor %ymm15, %ymm2, %ymm2
        vpxor %ymm15, %ymm6, %ymm6
        vpxor %ymm15, %ymm7, %ymm7
        vpmaddwd %ymm4, %ymm0, %ymm4
        vpmaddwd %ymm8, %ymm3, %ymm3
        vpbroadcastd 24(%rsi), %ymm8
        vpmaddwd %ymm8, %ymm12, %ymm8
        vpmaddwd %ymm14, %ymm6, %ymm6
        vpmaddwd %ymm9, %ymm5, %ymm5
        vpbroadcastd 32(%rsi), %ymm9
        vpmaddwd %ymm9, %ymm1, %ymm9
        vpmaddwd %ymm14, %ymm7, %ymm7
        vpxor %ymm15, %ymm4, %ymm4
        vpxor %ymm15, %ymm8, %ymm8
        vpxor %ymm15, %ymm9, %ymm9
        vpaddd %ymm6, %ymm3, %ymm3
        vpbroadcastd 40(%rsi), %ymm6
        vpmaddwd %ymm6, %ymm2, %ymm6
        vpxor %ymm15, %ymm6, %ymm6
        vpaddd %ymm7, %ymm5, %ymm5
        vpbroadcastd 20(%rsi), %ymm7
        vpmaddwd %ymm7, %ymm0, %ymm0
        vpbroadcastd 28(%rsi), %ymm7
        vpmaddwd %ymm14, %ymm4, %ymm4
        vpmaddwd %ymm7, %ymm12, %ymm7
        vpbroadcastd 36(%rsi), %ymm12
        vpmaddwd %ymm14, %ymm8, %ymm8
        vpmaddwd %ymm12, %ymm1, %ymm1
        vpbroadcastd 44(%rsi), %ymm12
        vpmaddwd %ymm14, %ymm9, %ymm9
        vpmaddwd %ymm12, %ymm2, %ymm2
        vpmaddwd %ymm14, %ymm6, %ymm6
        vpsubd %ymm3, %ymm10, %ymm12
        vpaddd %ymm3, %ymm10, %ymm3
        vpsubd %ymm5, %ymm11, %ymm10
        vpaddd %ymm5, %ymm11, %ymm5
        vpaddd %ymm4, %ymm0, %ymm0
        vpaddd %ymm8, %ymm7, %ymm7
        vpaddd %ymm9, %ymm1, %ymm1
        vpaddd %ymm6, %ymm2, %ymm2
        vpsubd %ymm0, %ymm3, %ymm4
        vpaddd %ymm0, %ymm3, %ymm0
        vpsubd %ymm7, %ymm12, %ymm3
        vpaddd %ymm7, %ymm12, %ymm7
        vpsubd %ymm1, %ymm5, %ymm6
        vpaddd %ymm1, %ymm5, %ymm1
        vpsubd %ymm2, %ymm10, %ymm5
        vpaddd %ymm2, %ymm10, %ymm2
        vpunpckhdq %ymm4, %ymm0, %ymm8
        vpunpckhdq %ymm3, %ymm7, %ymm9
        vpunpckhdq %ymm6, %ymm1, %ymm10
        vpunpckhdq %ymm5, %ymm2, %ymm11
        vpunpckhqdq %ymm9, %ymm8, %ymm12
        vpunpckldq %ymm4, %ymm0, %ymm0
        vpunpckhqdq %ymm11, %ymm10, %ymm4
        vpunpckldq %ymm3, %ymm7, %ymm3
        vperm2i128 $0x31, %ymm4, %ymm12, %ymm7
        vpxor %ymm15, %ymm7, %ymm7
        vpunpckldq %ymm6, %ymm1, %ymm1
        vmovdqa 64(%rsi), %ymm6
        vpunpckldq %ymm5, %ymm2, %ymm2
        vpmaddwd %ymm6, %ymm7, %ymm5
        vpxor %ymm15, %ymm5, %ymm5
        vpunpcklqdq %ymm9, %ymm8, %ymm8
        vmovdqa 96(%rsi), %ymm9
        vpunpcklqdq %ymm11, %ymm10, %ymm10
        vpunpckhqdq %ymm3, %ymm0, %ymm11
        vpmaddwd %ymm9, %ymm7, %ymm7
        vpmaddwd %ymm14, %ymm5, %ymm5
        vperm2i128 $0x20, %ymm4, %ymm12, %ymm4
        vpunpckhqdq %ymm2, %ymm1, %ymm12
        vpaddd %ymm5, %ymm7, %ymm5
        vperm2i128 $0x31, %ymm12, %ymm11, %ymm7
        vpxor %ymm15, %ymm7, %ymm7
        vpunpcklqdq %ymm3, %ymm0, %ymm0
        vperm2i128 $0x31, %ymm10, %ymm8, %ymm3
        vpxor %ymm15, %ymm3, %ymm3
        vpunpcklqdq %ymm2, %ymm1, %ymm1
        vpsubd %ymm5, %ymm4, %ymm2
        vpaddd %ymm5, %ymm4, %ymm4
        vpmaddwd %ymm6, %ymm7, %ymm5
        vpxor %ymm15, %ymm4, %ymm4
        vpxor %ymm15, %ymm2, %ymm2
        vpxor %ymm15, %ymm5, %ymm5
        vpmaddwd %ymm9, %ymm7, %ymm7
        vpmaddwd %ymm14, %ymm5, %ymm5
        vperm2i128 $0x20, %ymm12, %ymm11, %ymm11
        vpmaddwd %ymm6, %ymm3, %ymm12
        vpxor %ymm15, %ymm12, %ymm12
        vpmaddwd %ymm9, %ymm3, %ymm3
        vpmaddwd %ymm14, %ymm12, %ymm12
        vperm2i128 $0x20, %ymm10, %ymm8, %ymm8
        vmovdqa 128(%rsi), %ymm10
        vpaddd %ymm5, %ymm7, %ymm5
        vmovdqa 192(%rsi), %ymm7
        vpaddd %ymm12, %ymm3, %ymm3
        vpmaddwd %ymm10, %ymm4, %ymm12
        vpxor %ymm15, %ymm12, %ymm12
        vpmaddwd %ymm14, %ymm12, %ymm12
        vperm2i128 $0x20, %ymm1, %ymm0, %ymm13
        vperm2i128 $0x31, %ymm1, %ymm0, %ymm0
        vpxor %ymm15, %ymm0, %ymm0
        vpmaddwd %ymm6, %ymm0, %ymm6
        vpxor %ymm15, %ymm6, %ymm6
        vpmaddwd %ymm9, %ymm0, %ymm0
        vpmaddwd %ymm7, %ymm2, %ymm1
        vpxor %ymm15, %ymm1, %ymm1
        vpmaddwd %ymm14, %ymm1, %ymm1
        vpmaddwd %ymm14, %ymm6, %ymm6
        vpaddd %ymm6, %ymm0, %ymm0
        vmovdqa 160(%rsi), %ymm6
        vpmaddwd %ymm6, %ymm4, %ymm4
        vpaddd %ymm12, %ymm4, %ymm4
        vmovdqa 224(%rsi), %ymm9
        vpmaddwd %ymm9, %ymm2, %ymm2
        vpaddd %ymm1, %ymm2, %ymm1
        vpsubd %ymm5, %ymm11, %ymm2
        vpaddd %ymm5, %ymm11, %ymm5
        vpsubd %ymm3, %ymm8, %ymm11
        vpaddd %ymm3, %ymm8, %ymm3
        vpxor %ymm15, %ymm3, %ymm3
        vpsubd %ymm4, %ymm5, %ymm8
        vpaddd %ymm4, %ymm5, %ymm4
        vpxor %ymm15, %ymm11, %ymm11
        vpsubd %ymm1, %ymm2, %ymm5
        vpaddd %ymm1, %ymm2, %ymm1
        vpmaddwd %ymm10, %ymm3, %ymm10
        vpmaddwd %ymm7, %ymm11, %ymm7
        vmovdqa 256(%rsi), %ymm2
        vpxor %ymm15, %ymm4, %ymm4
        vpxor %ymm15, %ymm8, %ymm8
        vpxor %ymm15, %ymm1, %ymm1
        vpxor %ymm15, %ymm5, %ymm5
        vpxor %ymm15, %ymm10, %ymm10
        vpxor %ymm15, %ymm7, %ymm7
        vpmaddwd %ymm2, %ymm4, %ymm2
        vpmaddwd %ymm6, %ymm3, %ymm3
        vmovdqa 320(%rsi), %ymm6
        vpmaddwd %ymm6, %ymm8, %ymm6
        vpmaddwd %ymm14, %ymm10, %ymm10
        vpmaddwd %ymm9, %ymm11, %ymm9
        vmovdqa 384(%rsi), %ymm11
        vpmaddwd %ymm14, %ymm7, %ymm7
        vpxor %ymm15, %ymm2, %ymm2
        vpmaddwd %ymm11, %ymm1, %ymm11
        vpxor %ymm15, %ymm6, %ymm6
        vpaddd %ymm10, %ymm3, %ymm3
        vmovdqa 448(%rsi), %ymm10
        vpxor %ymm15, %ymm11, %ymm11
        vpmaddwd %ymm10, %ymm5, %ymm10
        vpxor %ymm15, %ymm10, %ymm10
        vpaddd %ymm7, %ymm9, %ymm7
        vmovdqa 288(%rsi), %ymm9
        vpmaddwd %ymm9, %ymm4, %ymm4
        vmovdqa 352(%rsi), %ymm9
        vpmaddwd %ymm14, %ymm2, %ymm2
        vpmaddwd %ymm14, %ymm6, %ymm6
        vpmaddwd %ymm9, %ymm8, %ymm8
        vmovdqa 416(%rsi), %ymm9
        vpmaddwd %ymm14, %ymm11, %ymm11
        vpmaddwd %ymm9, %ymm1, %ymm1
        vmovdqa 480(%rsi), %ymm9
        vpmaddwd %ymm14, %ymm10, %ymm10
        vpmaddwd %ymm9, %ymm5, %ymm5
        vpsubd %ymm0, %ymm13, %ymm9
        vpaddd %ymm0, %ymm13, %ymm0
        vmovdqa 352(%rdi,%rax), %ymm12
        vpxor %ymm15, %ymm12, %ymm12
        vpaddd %ymm2, %ymm4, %ymm2
        vmovdqa 480(%rdi,%rax), %ymm4
        vpxor %ymm15, %ymm4, %ymm4
        vpaddd %ymm6, %ymm8, %ymm6
        vmovdqa 288(%rdi,%rax), %ymm8
        vpaddd %ymm11, %ymm1, %ymm1
        vpbroadcastd 512(%rsi), %ymm11
        vpaddd %ymm10, %ymm5, %ymm5
        vpbroadcastd 520(%rsi), %ymm10
        vpsubd %ymm3, %ymm0, %ymm13
        vpaddd %ymm3, %ymm0, %ymm0
        vpsubd %ymm7, %ymm9, %ymm3
        vpaddd %ymm7, %ymm9, %ymm7
        vpsubd %ymm2, %ymm0, %ymm9
        vpaddd %ymm2, %ymm0, %ymm0
        vpsubd %ymm6, %ymm13, %ymm2
        vpaddd %ymm6, %ymm13, %ymm6
        vpsubd %ymm1, %ymm7, %ymm13
        vpaddd %ymm1, %ymm7, %ymm1
        vpsubd %ymm5, %ymm3, %ymm7
        vpaddd %ymm5, %ymm3, %ymm3
        vpunpckldq %ymm9, %ymm0, %ymm5
        vpunpckhdq %ymm9, %ymm0, %ymm0
        vpunpckldq %ymm2, %ymm6, %ymm9
        vpunpckhdq %ymm2, %ymm6, %ymm2
        vpunpckldq %ymm13, %ymm1, %ymm6
        vpunpckhdq %ymm13, %ymm1, %ymm1
        vpunpckldq %ymm7, %ymm3, %ymm13
        vpunpckhdq %ymm7, %ymm3, %ymm3
        vpunpcklqdq %ymm9, %ymm5, %ymm7
        vpunpckhqdq %ymm9, %ymm5, %ymm5
        vpunpcklqdq %ymm2, %ymm0, %ymm9
        vpunpckhqdq %ymm2, %ymm0, %ymm0
        vpunpcklqdq %ymm13, %ymm6, %ymm2
        vpunpckhqdq %ymm13, %ymm6, %ymm6
        vpunpcklqdq %ymm3, %ymm1, %ymm13
        vpunpckhqdq %ymm3, %ymm1, %ymm1
        vperm2i128 $0x20, %ymm2, %ymm7, %ymm3
        vperm2i128 $0x31, %ymm2, %ymm7, %ymm2
        vpaddd 0(%rdx,%rax), %ymm3, %ymm3
        vpaddd 128(%rdx,%rax), %ymm2, %ymm2
        vmovdqa %ymm3, 0(%rdi,%rax)
        vmovdqa 320(%rdi,%rax), %ymm3
        vpxor %ymm15, %ymm3, %ymm3
        vmovdqa %ymm2, 128(%rdi,%rax)
        vmovdqa 416(%rdi,%rax), %ymm2
        vperm2i128 $0x20, %ymm6, %ymm5, %ymm7
        vperm2i128 $0x31, %ymm6, %ymm5, %ymm5
        vpaddd 32(%rdx,%rax), %ymm7, %ymm7
        vpaddd 160(%rdx,%rax), %ymm5, %ymm5
        vmovdqa %ymm7, 32(%rdi,%rax)
        vmovdqa 448(%rdi,%rax), %ymm6
        vpxor %ymm15, %ymm6, %ymm6
        vmovdqa %ymm5, 160(%rdi,%rax)
        vpmaddwd %ymm11, %ymm12, %ymm5
        vpxor %ymm15, %ymm5, %ymm5
        vpmaddwd %ymm14, %ymm5, %ymm5
        vpmaddwd %ymm11, %ymm3, %ymm11
        vpxor %ymm15, %ymm11, %ymm11
        vpmaddwd %ymm14, %ymm11, %ymm11
        vperm2i128 $0x20, %ymm13, %ymm9, %ymm7
        vperm2i128 $0x31, %ymm13, %ymm9, %ymm9
        vpaddd 64(%rdx,%rax), %ymm7, %ymm7
        vpaddd 192(%rdx,%rax), %ymm9, %ymm9
        vmovdqa %ymm7, 64(%rdi,%rax)
        vpmaddwd %ymm10, %ymm4, %ymm7
        vpxor %ymm15, %ymm7, %ymm7
        vpmaddwd %ymm14, %ymm7, %ymm7
        vpmaddwd %ymm10, %ymm6, %ymm10
        vpxor %ymm15, %ymm10, %ymm10
        vpmaddwd %ymm14, %ymm10, %ymm10
        vmovdqa %ymm9, 192(%rdi,%rax)
        vpbroadcastd 516(%rsi), %ymm9
        vpmaddwd %ymm9, %ymm12, %ymm12
        vpaddd %ymm5, %ymm12, %ymm5
        vpbroadcastd 524(%rsi), %ymm12
        vpmaddwd %ymm12, %ymm4, %ymm4
        vpaddd %ymm7, %ymm4, %ymm4
        vmovdqa 256(%rdi,%rax), %ymm7
        vpmaddwd %ymm9, %ymm3, %ymm3
        vmovdqa 384(%rdi,%rax), %ymm9
        vpmaddwd %ymm12, %ymm6, %ymm6
        vpsubd %ymm5, %ymm8, %ymm12
        vpaddd %ymm5, %ymm8, %ymm5
        vpsubd %ymm4, %ymm2, %ymm8
        vpaddd %ymm4, %ymm2, %ymm2
        vpbroadcastd 528(%rsi), %ymm4
        vpxor %ymm15, %ymm5, %ymm5
        vpxor %ymm15, %ymm12, %ymm12
        vpxor %ymm15, %ymm2, %ymm2
        vpxor %ymm15, %ymm8, %ymm8
        vpmaddwd %ymm4, %ymm5, %ymm4
        vpxor %ymm15, %ymm4, %ymm4
        vperm2i128 $0x20, %ymm1, %ymm0, %ymm13
        vpaddd %ymm11, %ymm3, %ymm3
        vperm2i128 $0x31, %ymm1, %ymm0, %ymm0
        vpbroadcastd 536(%rsi), %ymm1
        vpmaddwd %ymm1, %ymm12, %ymm1
        vpxor %ymm15, %ymm1, %ymm1
        vpaddd %ymm10, %ymm6, %ymm6
        vpbroadcastd 544(%rsi), %ymm10
        vpmaddwd %ymm10, %ymm2, %ymm10
        vpxor %ymm15, %ymm10, %ymm10
        vpaddd 96(%rdx,%rax), %ymm13, %ymm13
        vpmaddwd %ymm14, %ymm4, %ymm4
        vpaddd 224(%rdx,%rax), %ymm0, %ymm0
        vpmaddwd %ymm14, %ymm1, %ymm1
        vmovdqa %ymm13, 96(%rdi,%rax)
        vpbroadcastd 552(%rsi), %ymm11
        vpmaddwd %ymm11, %ymm8, %ymm11
        vpxor %ymm15, %ymm11, %ymm11
        vpmaddwd %ymm14, %ymm10, %ymm10
        vpmaddwd %ymm14, %ymm11, %ymm11
        vmovdqa %ymm0, 224(%rdi,%rax)
        vpbroadcastd 532(%rsi), %ymm0
        vpmaddwd %ymm0, %ymm5, %ymm0
        vpbroadcastd 540(%rsi), %ymm5
        vpmaddwd %ymm5, %ymm12, %ymm5
        vpbroadcastd 548(%rsi), %ymm12
        vpmaddwd %ymm12, %ymm2, %ymm2
        vpbroadcastd 556(%rsi), %ymm12
        vpmaddwd %ymm12, %ymm8, %ymm8
        vpsubd %ymm3, %ymm7, %ymm12
        vpaddd %ymm3, %ymm7, %ymm3
        vpsubd %ymm6, %ymm9, %ymm7
        vpaddd %ymm6, %ymm9, %ymm6
        vpaddd %ymm4, %ymm0, %ymm0
        vpaddd %ymm1, %ymm5, %ymm1
        vpaddd %ymm10, %ymm2, %ymm2
        vpaddd %ymm11, %ymm8, %ymm8
        vpsubd %ymm0, %ymm3, %ymm4
        vpaddd %ymm0, %ymm3, %ymm0
        vpsubd %ymm1, %ymm12, %ymm3
        vpaddd %ymm1, %ymm12, %ymm1
        vpsubd %ymm2, %ymm6, %ymm5
        vpaddd %ymm2, %ymm6, %ymm2
        vpsubd %ymm8, %ymm7, %ymm6
        vpaddd %ymm8, %ymm7, %ymm7
        vpunpckhdq %ymm4, %ymm0, %ymm8
        vpunpckhdq %ymm3, %ymm1, %ymm9
        vpunpckhdq %ymm5, %ymm2, %ymm10
        vpunpckhdq %ymm6, %ymm7, %ymm11
        vpunpckhqdq %ymm9, %ymm8, %ymm12
        vpunpckldq %ymm4, %ymm0, %ymm0
        vpunpckhqdq %ymm11, %ymm10, %ymm4
        vpunpckldq %ymm3, %ymm1, %ymm1
        vperm2i128 $0x31, %ymm4, %ymm12, %ymm3
        vpxor %ymm15, %ymm3, %ymm3
        vpunpckldq %ymm5, %ymm2, %ymm2
        vmovdqa 576(%rsi), %ymm5
        vpunpckldq %ymm6, %ymm7, %ymm6
        vpmaddwd %ymm5, %ymm3, %ymm7
        vpxor %ymm15, %ymm7, %ymm7
        vpunpcklqdq %ymm9, %ymm8, %ymm8
        vmovdqa 608(%rsi), %ymm9
        vpunpcklqdq %ymm11, %ymm10, %ymm10
        vpunpckhqdq %ymm1, %ymm0, %ymm11
        vpmaddwd %ymm9, %ymm3, %ymm3
        vpmaddwd %ymm14, %ymm7, %ymm7
        vperm2i128 $0x20, %ymm4, %ymm12, %ymm4
        vpunpckhqdq %ymm6, %ymm2, %ymm12
        vpaddd %ymm7, %ymm3, %ymm3
        vperm2i128 $0x31, %ymm12, %ymm11, %ymm7
        vpxor %ymm15, %ymm7, %ymm7
        vpunpcklqdq %ymm1, %ymm0, %ymm0
        vperm2i128 $0x31, %ymm10, %ymm8, %ymm1
        vpxor %ymm15, %ymm1, %ymm1
        vpunpcklqdq %ymm6, %ymm2, %ymm2
        vpsubd %ymm3, %ymm4, %ymm6
        vpaddd %ymm3, %ymm4, %ymm3
        vpmaddwd %ymm5, %ymm7, %ymm4
        vpxor %ymm15, %ymm3, %ymm3
        vpxor %ymm15, %ymm6, %ymm6
        vpxor %ymm15, %ymm4, %ymm4
        vpmaddwd %ymm9, %ymm7, %ymm7
        vpmaddwd %ymm14, %ymm4, %ymm4
        vperm2i128 $0x20, %ymm12, %ymm11, %ymm11
        vpmaddwd %ymm5, %ymm1, %ymm12
        vpxor %ymm15, %ymm12, %ymm12
        vpmaddwd %ymm9, %ymm1, %ymm1
        vpmaddwd %ymm14, %ymm12, %ymm12
        vperm2i128 $0x20, %ymm10, %ymm8, %ymm8
        vmovdqa 640(%rsi), %ymm10
        vpaddd %ymm4, %ymm7, %ymm4
        vmovdqa 704(%rsi), %ymm7
        vpaddd %ymm12, %ymm1, %ymm1
        vpmaddwd %ymm10, %ymm3, %ymm12
        vpxor %ymm15, %ymm12, %ymm12
        vpmaddwd %ymm14, %ymm12, %ymm12
        vperm2i128 $0x20, %ymm2, %ymm0, %ymm13
        vperm2i128 $0x31, %ymm2, %ymm0, %ymm0
        vpxor %ymm15, %ymm0, %ymm0
        vpmaddwd %ymm5, %ymm0, %ymm5
        vpxor %ymm15, %ymm5, %ymm5
        vpmaddwd %ymm9, %ymm0, %ymm0
        vpmaddwd %ymm7, %ymm6, %ymm2
        vpxor %ymm15, %ymm2, %ymm2
        vpmaddwd %ymm14, %ymm2, %ymm2
        vpmaddwd %ymm14, %ymm5, %ymm5
        vpaddd %ymm5, %ymm0, %ymm0
        vmovdqa 672(%rsi), %ymm5
        vpmaddwd %ymm5, %ymm3, %ymm3
        vpaddd %ymm12, %ymm3, %ymm3
        vmovdqa 736(%rsi), %ymm9
        vpmaddwd %ymm9, %ymm6, %ymm6
        vpaddd %ymm2, %ymm6, %ymm2
        vpsubd %ymm4, %ymm11, %ymm6
        vpaddd %ymm4, %ymm11, %ymm4
        vpsubd %ymm1, %ymm8, %ymm11
        vpaddd %ymm1, %ymm8, %ymm1
        vpxor %ymm15, %ymm1, %ymm1
        vpsubd %ymm3, %ymm4, %ymm8
        vpaddd %ymm3, %ymm4, %ymm3
        vpxor %ymm15, %ymm11, %ymm11
        vpsubd %ymm2, %ymm6, %ymm4
        vpaddd %ymm2, %ymm6, %ymm2
        vpmaddwd %ymm10, %ymm1, %ymm10
        vpmaddwd %ymm7, %ymm11, %ymm7
        vmovdqa 768(%rsi), %ymm6
        vpxor %ymm15, %ymm3, %ymm3
        vpxor %ymm15, %ymm8, %ymm8
        vpxor %ymm15, %ymm2, %ymm2
        vpxor %ymm15, %ymm4, %ymm4
        vpxor %ymm15, %ymm10, %ymm10
        vpxor %ymm15, %ymm7, %ymm7
        vpmaddwd %ymm6, %ymm3, %ymm6
        vpmaddwd %ymm5, %ymm1, %ymm1
        vmovdqa 832(%rsi), %ymm5
        vpmaddwd %ymm5, %ymm8, %ymm5
        vpmaddwd %ymm14, %ymm10, %ymm10
        vpmaddwd %ymm9, %ymm11, %ymm9
        vmovdqa 896(%rsi), %ymm11
        vpmaddwd %ymm14, %ymm7, %ymm7
        vpxor %ymm15, %ymm6, %ymm6
        vpmaddwd %ymm11, %ymm2, %ymm11
        vpxor %ymm15, %ymm5, %ymm5
        vpaddd %ymm10, %ymm1, %ymm1
        vmovdqa 960(%rsi), %ymm10
        vpxor %ymm15, %ymm11, %ymm11
        vpmaddwd %ymm10, %ymm4, %ymm10
        vpxor %ymm15, %ymm10, %ymm10
        vpaddd %ymm7, %ymm9, %ymm7
        vmovdqa 800(%rsi), %ymm9
        vpmaddwd %ymm9, %ymm3, %ymm3
        vmovdqa 864(%rsi), %ymm9
        vpmaddwd %ymm14, %ymm6, %ymm6
        vpmaddwd %ymm14, %ymm5, %ymm5
        vpmaddwd %ymm9, %ymm8, %ymm8
        vmovdqa 928(%rsi), %ymm9
        vpmaddwd %ymm14, %ymm11, %ymm11
        vpmaddwd %ymm9, %ymm2, %ymm2
        vmovdqa 992(%rsi), %ymm9
        vpmaddwd %ymm14, %ymm10, %ymm10
        vpmaddwd %ymm9, %ymm4, %ymm4
        vpsubd %ymm0, %ymm13, %ymm9
        vpaddd %ymm0, %ymm13, %ymm0
        vpsubd %ymm7, %ymm9, %ymm12
        vpaddd %ymm7, %ymm9, %ymm7
        vpsubd %ymm1, %ymm0, %ymm9
        vpaddd %ymm1, %ymm0, %ymm0
        vpaddd %ymm6, %ymm3, %ymm3
        vpaddd %ymm5, %ymm8, %ymm5
        vpaddd %ymm11, %ymm2, %ymm2
        vpaddd %ymm10, %ymm4, %ymm4
        vpsubd %ymm3, %ymm0, %ymm1
        vpaddd %ymm3, %ymm0, %ymm0
        vpsubd %ymm5, %ymm9, %ymm3
        vpaddd %ymm5, %ymm9, %ymm5
        vpsubd %ymm2, %ymm7, %ymm6
        vpaddd %ymm2, %ymm7, %ymm2
        vpsubd %ymm4, %ymm12, %ymm7
        vpaddd %ymm4, %ymm12, %ymm4
        vpunpckldq %ymm1, %ymm0, %ymm8
        vpunpckhdq %ymm1, %ymm0, %ymm0
        vpunpckldq %ymm3, %ymm5, %ymm1
        vpunpckhdq %ymm3, %ymm5, %ymm3
        vpunpckldq %ymm6, %ymm2, %ymm5
        vpunpckhdq %ymm6, %ymm2, %ymm2
        vpunpckldq %ymm7, %ymm4, %ymm6
        vpunpckhdq %ymm7, %ymm4, %ymm4
        vpunpcklqdq %ymm1, %ymm8, %ymm7
        vpunpckhqdq %ymm1, %ymm8, %ymm1
        vpunpcklqdq %ymm3, %ymm0, %ymm8
        vpunpckhqdq %ymm3, %ymm0, %ymm0
        vpunpcklqdq %ymm6, %ymm5, %ymm3
        vpunpckhqdq %ymm6, %ymm5, %ymm5
        vpunpcklqdq %ymm4, %ymm2, %ymm6
        vpunpckhqdq %ymm4, %ymm2, %ymm2
        vperm2i128 $0x20, %ymm3, %ymm7, %ymm4
        vperm2i128 $0x31, %ymm3, %ymm7, %ymm3
        vperm2i128 $0x20, %ymm5, %ymm1, %ymm7
        vperm2i128 $0x31, %ymm5, %ymm1, %ymm1
        vperm2i128 $0x20, %ymm6, %ymm8, %ymm5
        vperm2i128 $0x31, %ymm6, %ymm8, %ymm6
        vperm2i128 $0x20, %ymm2, %ymm0, %ymm8
        vperm2i128 $0x31, %ymm2, %ymm0, %ymm0
        vpaddd 256(%rdx,%rax), %ymm4, %ymm4
        vpaddd 288(%rdx,%rax), %ymm7, %ymm7
        vpaddd 320(%rdx,%rax), %ymm5, %ymm5
        vpaddd 352(%rdx,%rax), %ymm8, %ymm8
        vpaddd 384(%rdx,%rax), %ymm3, %ymm3
        vpaddd 416(%rdx,%rax), %ymm1, %ymm1
        vpaddd 448(%rdx,%rax), %ymm6, %ymm6
        vpaddd 480(%rdx,%rax), %ymm0, %ymm0
        vmovdqa %ymm4, 256(%rdi,%rax)
        vmovdqa %ymm7, 288(%rdi,%rax)
        vmovdqa %ymm5, 320(%rdi,%rax)
        vmovdqa %ymm8, 352(%rdi,%rax)
        vmovdqa %ymm3, 384(%rdi,%rax)
        vmovdqa %ymm1, 416(%rdi,%rax)
        vmovdqa %ymm6, 448(%rdi,%rax)
        vmovdqa %ymm0, 480(%rdi,%rax)
        addq $1024, %rsi
        addq $512, %rax
        cmpq $1024, %rax
        jne Lpq_forward_tiles
        vzeroupper
        retq
        .cfi_endproc

MLD_ASM_FN_SIZE(pq_forward)
#if defined(__ELF__)
.section .note.GNU-stack,"",%progbits
#endif
