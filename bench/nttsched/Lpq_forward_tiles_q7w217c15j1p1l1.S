/* SPDX-License-Identifier: Apache-2.0 OR ISC OR MIT */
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
        vmovdqa 0(%rdi,%rax), %ymm0
        vmovdqa 128(%rdi,%rax), %ymm1
        vmovdqa 256(%rdi,%rax), %ymm2
        vmovdqa 384(%rdi,%rax), %ymm3
        vmovdqa 512(%rdi,%rax), %ymm4
        vmovdqa 640(%rdi,%rax), %ymm5
        vmovdqa 768(%rdi,%rax), %ymm6
        vmovdqa 896(%rdi,%rax), %ymm7
        /* Layer 0, distance 128. */
        vpbroadcastd 0(%rsi), %ymm8
        vpbroadcastd 4(%rsi), %ymm9
        vpxor %ymm15, %ymm4, %ymm12
        vpmaddwd %ymm8, %ymm12, %ymm13
        vpmaddwd %ymm9, %ymm12, %ymm12
        vpxor %ymm15, %ymm13, %ymm13
        vpmaddwd %ymm14, %ymm13, %ymm13
        vpaddd %ymm13, %ymm12, %ymm11
        vpsubd %ymm11, %ymm0, %ymm4
        vpaddd %ymm11, %ymm0, %ymm0
        vpxor %ymm15, %ymm5, %ymm12
        vpmaddwd %ymm8, %ymm12, %ymm13
        vpmaddwd %ymm9, %ymm12, %ymm12
        vpxor %ymm15, %ymm13, %ymm13
        vpmaddwd %ymm14, %ymm13, %ymm13
        vpaddd %ymm13, %ymm12, %ymm11
        vpsubd %ymm11, %ymm1, %ymm5
        vpaddd %ymm11, %ymm1, %ymm1
        vpxor %ymm15, %ymm6, %ymm12
        vpmaddwd %ymm8, %ymm12, %ymm13
        vpmaddwd %ymm9, %ymm12, %ymm12
        vpxor %ymm15, %ymm13, %ymm13
        vpmaddwd %ymm14, %ymm13, %ymm13
        vpaddd %ymm13, %ymm12, %ymm11
        vpsubd %ymm11, %ymm2, %ymm6
        vpaddd %ymm11, %ymm2, %ymm2
        vpxor %ymm15, %ymm7, %ymm12
        vpmaddwd %ymm8, %ymm12, %ymm13
        vpmaddwd %ymm9, %ymm12, %ymm12
        vpxor %ymm15, %ymm13, %ymm13
        vpmaddwd %ymm14, %ymm13, %ymm13
        vpaddd %ymm13, %ymm12, %ymm11
        vpsubd %ymm11, %ymm3, %ymm7
        vpaddd %ymm11, %ymm3, %ymm3
        /* Layer 1, distance 64. */
        vpbroadcastd 8(%rsi), %ymm8
        vpbroadcastd 12(%rsi), %ymm9
        vpxor %ymm15, %ymm2, %ymm12
        vpmaddwd %ymm8, %ymm12, %ymm13
        vpmaddwd %ymm9, %ymm12, %ymm12
        vpxor %ymm15, %ymm13, %ymm13
        vpmaddwd %ymm14, %ymm13, %ymm13
        vpaddd %ymm13, %ymm12, %ymm11
        vpsubd %ymm11, %ymm0, %ymm2
        vpaddd %ymm11, %ymm0, %ymm0
        vpxor %ymm15, %ymm3, %ymm12
        vpmaddwd %ymm8, %ymm12, %ymm13
        vpmaddwd %ymm9, %ymm12, %ymm12
        vpxor %ymm15, %ymm13, %ymm13
        vpmaddwd %ymm14, %ymm13, %ymm13
        vpaddd %ymm13, %ymm12, %ymm11
        vpsubd %ymm11, %ymm1, %ymm3
        vpaddd %ymm11, %ymm1, %ymm1
        vpbroadcastd 16(%rsi), %ymm8
        vpbroadcastd 20(%rsi), %ymm9
        vpxor %ymm15, %ymm6, %ymm12
        vpmaddwd %ymm8, %ymm12, %ymm13
        vpmaddwd %ymm9, %ymm12, %ymm12
        vpxor %ymm15, %ymm13, %ymm13
        vpmaddwd %ymm14, %ymm13, %ymm13
        vpaddd %ymm13, %ymm12, %ymm11
        vpsubd %ymm11, %ymm4, %ymm6
        vpaddd %ymm11, %ymm4, %ymm4
        vpxor %ymm15, %ymm7, %ymm12
        vpmaddwd %ymm8, %ymm12, %ymm13
        vpmaddwd %ymm9, %ymm12, %ymm12
        vpxor %ymm15, %ymm13, %ymm13
        vpmaddwd %ymm14, %ymm13, %ymm13
        vpaddd %ymm13, %ymm12, %ymm11
        vpsubd %ymm11, %ymm5, %ymm7
        vpaddd %ymm11, %ymm5, %ymm5
        /* Layer 2, distance 32. */
        vpbroadcastd 24(%rsi), %ymm8
        vpbroadcastd 28(%rsi), %ymm9
        vpxor %ymm15, %ymm1, %ymm12
        vpmaddwd %ymm8, %ymm12, %ymm13
        vpmaddwd %ymm9, %ymm12, %ymm12
        vpxor %ymm15, %ymm13, %ymm13
        vpmaddwd %ymm14, %ymm13, %ymm13
        vpaddd %ymm13, %ymm12, %ymm11
        vpsubd %ymm11, %ymm0, %ymm1
        vpaddd %ymm11, %ymm0, %ymm0
        vpbroadcastd 32(%rsi), %ymm8
        vpbroadcastd 36(%rsi), %ymm9
        vpxor %ymm15, %ymm3, %ymm12
        vpmaddwd %ymm8, %ymm12, %ymm13
        vpmaddwd %ymm9, %ymm12, %ymm12
        vpxor %ymm15, %ymm13, %ymm13
        vpmaddwd %ymm14, %ymm13, %ymm13
        vpaddd %ymm13, %ymm12, %ymm11
        vpsubd %ymm11, %ymm2, %ymm3
        vpaddd %ymm11, %ymm2, %ymm2
        vpbroadcastd 40(%rsi), %ymm8
        vpbroadcastd 44(%rsi), %ymm9
        vpxor %ymm15, %ymm5, %ymm12
        vpmaddwd %ymm8, %ymm12, %ymm13
        vpmaddwd %ymm9, %ymm12, %ymm12
        vpxor %ymm15, %ymm13, %ymm13
        vpmaddwd %ymm14, %ymm13, %ymm13
        vpaddd %ymm13, %ymm12, %ymm11
        vpsubd %ymm11, %ymm4, %ymm5
        vpaddd %ymm11, %ymm4, %ymm4
        vpbroadcastd 48(%rsi), %ymm8
        vpbroadcastd 52(%rsi), %ymm9
        vpxor %ymm15, %ymm7, %ymm12
        vpmaddwd %ymm8, %ymm12, %ymm13
        vpmaddwd %ymm9, %ymm12, %ymm12
        vpxor %ymm15, %ymm13, %ymm13
        vpmaddwd %ymm14, %ymm13, %ymm13
        vpaddd %ymm13, %ymm12, %ymm11
        vpsubd %ymm11, %ymm6, %ymm7
        vpaddd %ymm11, %ymm6, %ymm6
        vmovdqa %ymm0, 0(%rdi,%rax)
        vmovdqa %ymm1, 128(%rdi,%rax)
        vmovdqa %ymm2, 256(%rdi,%rax)
        vmovdqa %ymm3, 384(%rdi,%rax)
        vmovdqa %ymm4, 512(%rdi,%rax)
        vmovdqa %ymm5, 640(%rdi,%rax)
        vmovdqa %ymm6, 768(%rdi,%rax)
        vmovdqa %ymm7, 896(%rdi,%rax)
        addq $32, %rax
        cmpq $128, %rax
        jne Lpq_forward_wide
        addq $64, %rsi
        xorl %eax, %eax
Lpq_forward_tiles:
        vmovdqa 224(%rdi,%rax), %ymm0
        vmovdqa 96(%rdi,%rax), %ymm1
        vpbroadcastd 8(%rsi), %ymm2
        vpxor %ymm15, %ymm0, %ymm0
        vpxor %ymm15, %ymm1, %ymm1
        vpbroadcastd 0(%rsi), %ymm3
        vpmaddwd %ymm2, %ymm0, %ymm4
        vpmaddwd %ymm3, %ymm1, %ymm5
        vpbroadcastd 12(%rsi), %ymm6
        vpxor %ymm15, %ymm4, %ymm4
        vpbroadcastd 4(%rsi), %ymm7
        vpxor %ymm15, %ymm5, %ymm5
        vpmaddwd %ymm7, %ymm1, %ymm1
        vpmaddwd %ymm14, %ymm5, %ymm5
        vmovdqa 64(%rdi,%rax), %ymm8
        vpmaddwd %ymm14, %ymm4, %ymm4
        vmovdqa 160(%rdi,%rax), %ymm9
        vpmaddwd %ymm6, %ymm0, %ymm0
        vmovdqa 32(%rdi,%rax), %ymm10
        vmovdqa 192(%rdi,%rax), %ymm11
        vpaddd %ymm4, %ymm0, %ymm0
        vpaddd %ymm5, %ymm1, %ymm1
        vpsubd %ymm0, %ymm9, %ymm4
        vpaddd %ymm0, %ymm9, %ymm0
        vpxor %ymm15, %ymm11, %ymm11
        vpsubd %ymm1, %ymm10, %ymm5
        vpaddd %ymm1, %ymm10, %ymm1
        vpxor %ymm15, %ymm8, %ymm8
        vpxor %ymm15, %ymm0, %ymm0
        vpbroadcastd 40(%rsi), %ymm9
        vpmaddwd %ymm2, %ymm11, %ymm2
        vpbroadcastd 32(%rsi), %ymm10
        vpxor %ymm15, %ymm1, %ymm1
        vpxor %ymm15, %ymm4, %ymm4
        vpbroadcastd 16(%rsi), %ymm12
        vpmaddwd %ymm3, %ymm8, %ymm3
        vpxor %ymm15, %ymm5, %ymm5
        vpmaddwd %ymm10, %ymm0, %ymm10
        vpmaddwd %ymm12, %ymm1, %ymm12
        vpxor %ymm15, %ymm3, %ymm3
        vpmaddwd %ymm9, %ymm4, %ymm9
        vpxor %ymm15, %ymm2, %ymm2
        vpxor %ymm15, %ymm10, %ymm10
        vpmaddwd %ymm6, %ymm11, %ymm6
        vpbroadcastd 24(%rsi), %ymm11
        vpmaddwd %ymm11, %ymm5, %ymm11
        vpmaddwd %ymm14, %ymm2, %ymm2
        vpxor %ymm15, %ymm9, %ymm9
        vpxor %ymm15, %ymm11, %ymm11
        vpmaddwd %ymm7, %ymm8, %ymm7
        vpbroadcastd 20(%rsi), %ymm8
        vpxor %ymm15, %ymm12, %ymm12
        vpmaddwd %ymm14, %ymm3, %ymm3
        vpmaddwd %ymm14, %ymm11, %ymm11
        vpmaddwd %ymm14, %ymm12, %ymm12
        vpmaddwd %ymm8, %ymm1, %ymm1
        vmovdqa 128(%rdi,%rax), %ymm8
        vpaddd %ymm3, %ymm7, %ymm3
        vpbroadcastd 28(%rsi), %ymm7
        vpmaddwd %ymm7, %ymm5, %ymm5
        vpbroadcastd 36(%rsi), %ymm7
        vpmaddwd %ymm14, %ymm9, %ymm9
        vpaddd %ymm2, %ymm6, %ymm2
        vmovdqa 0(%rdi,%rax), %ymm6
        vpmaddwd %ymm7, %ymm0, %ymm0
        vpbroadcastd 44(%rsi), %ymm7
        vpmaddwd %ymm14, %ymm10, %ymm10
        vpmaddwd %ymm7, %ymm4, %ymm4
        vpaddd %ymm3, %ymm6, %ymm7
        vpaddd %ymm10, %ymm0, %ymm0
        vpsubd %ymm3, %ymm6, %ymm3
        vpaddd %ymm11, %ymm5, %ymm5
        vpaddd %ymm2, %ymm8, %ymm6
        vpaddd %ymm12, %ymm1, %ymm1
        vpaddd %ymm9, %ymm4, %ymm4
        vpsubd %ymm2, %ymm8, %ymm2
        vpaddd %ymm0, %ymm6, %ymm8
        vpaddd %ymm1, %ymm7, %ymm9
        vpaddd %ymm4, %ymm2, %ymm10
        vpsubd %ymm5, %ymm3, %ymm11
        vpsubd %ymm0, %ymm6, %ymm0
        vpaddd %ymm5, %ymm3, %ymm3
        vpsubd %ymm1, %ymm7, %ymm1
        vpsubd %ymm4, %ymm2, %ymm2
        vpunpckhdq %ymm2, %ymm10, %ymm4
        vpunpckhdq %ymm11, %ymm3, %ymm5
        vpunpckhdq %ymm0, %ymm8, %ymm6
        vpunpckhdq %ymm1, %ymm9, %ymm7
        vpunpckhqdq %ymm4, %ymm6, %ymm12
        vpunpckldq %ymm2, %ymm10, %ymm2
        vpunpckhqdq %ymm5, %ymm7, %ymm10
        vpunpckldq %ymm11, %ymm3, %ymm3
        vperm2i128 $0x31, %ymm12, %ymm10, %ymm11
        vpxor %ymm15, %ymm11, %ymm11
        vpunpckldq %ymm1, %ymm9, %ymm1
        vmovdqa 64(%rsi), %ymm9
        vpunpckldq %ymm0, %ymm8, %ymm0
        vpmaddwd %ymm9, %ymm11, %ymm8
        vpunpcklqdq %ymm4, %ymm6, %ymm4
        vmovdqa 96(%rsi), %ymm6
        vpxor %ymm15, %ymm8, %ymm8
        vpunpcklqdq %ymm5, %ymm7, %ymm5
        vpunpckhqdq %ymm2, %ymm0, %ymm7
        vpmaddwd %ymm6, %ymm11, %ymm11
        vpmaddwd %ymm14, %ymm8, %ymm8
        vpaddd %ymm8, %ymm11, %ymm8
        vpunpckhqdq %ymm3, %ymm1, %ymm11
        vperm2i128 $0x20, %ymm12, %ymm10, %ymm10
        vperm2i128 $0x31, %ymm7, %ymm11, %ymm12
        vpxor %ymm15, %ymm12, %ymm12
        vpunpcklqdq %ymm3, %ymm1, %ymm1
        vperm2i128 $0x31, %ymm4, %ymm5, %ymm3
        vpxor %ymm15, %ymm3, %ymm3
        vpunpcklqdq %ymm2, %ymm0, %ymm0
        vpsubd %ymm8, %ymm10, %ymm2
        vpaddd %ymm8, %ymm10, %ymm8
        vmovdqa 192(%rsi), %ymm10
        vpxor %ymm15, %ymm2, %ymm2
        vpxor %ymm15, %ymm8, %ymm8
        vperm2i128 $0x20, %ymm4, %ymm5, %ymm4
        vmovdqa 128(%rsi), %ymm5
        vperm2i128 $0x20, %ymm7, %ymm11, %ymm7
        vpmaddwd %ymm9, %ymm12, %ymm11
        vpxor %ymm15, %ymm11, %ymm11
        vpmaddwd %ymm6, %ymm12, %ymm12
        vpmaddwd %ymm14, %ymm11, %ymm11
        vpaddd %ymm11, %ymm12, %ymm11
        vpmaddwd %ymm9, %ymm3, %ymm12
        vpxor %ymm15, %ymm12, %ymm12
        vpmaddwd %ymm6, %ymm3, %ymm3
        vpmaddwd %ymm14, %ymm12, %ymm12
        vpaddd %ymm12, %ymm3, %ymm3
        vpmaddwd %ymm10, %ymm2, %ymm12
        vpxor %ymm15, %ymm12, %ymm12
        vpmaddwd %ymm14, %ymm12, %ymm12
        vperm2i128 $0x20, %ymm0, %ymm1, %ymm13
        vperm2i128 $0x31, %ymm0, %ymm1, %ymm0
        vpxor %ymm15, %ymm0, %ymm0
        vpmaddwd %ymm9, %ymm0, %ymm9
        vpxor %ymm15, %ymm9, %ymm9
        vpmaddwd %ymm6, %ymm0, %ymm0
        vpmaddwd %ymm5, %ymm8, %ymm1
        vpxor %ymm15, %ymm1, %ymm1
        vpmaddwd %ymm14, %ymm1, %ymm1
        vpmaddwd %ymm14, %ymm9, %ymm9
        vpaddd %ymm9, %ymm0, %ymm0
        vmovdqa 160(%rsi), %ymm6
        vpmaddwd %ymm6, %ymm8, %ymm8
        vpaddd %ymm1, %ymm8, %ymm1
        vmovdqa 224(%rsi), %ymm8
        vpmaddwd %ymm8, %ymm2, %ymm2
        vpaddd %ymm12, %ymm2, %ymm2
        vpaddd %ymm3, %ymm4, %ymm9
        vpsubd %ymm3, %ymm4, %ymm3
        vpaddd %ymm11, %ymm7, %ymm4
        vpsubd %ymm11, %ymm7, %ymm7
        vpaddd %ymm1, %ymm4, %ymm11
        vpsubd %ymm1, %ymm4, %ymm1
        vpaddd %ymm2, %ymm7, %ymm4
        vpxor %ymm15, %ymm9, %ymm9
        vpxor %ymm15, %ymm3, %ymm3
        vpsubd %ymm2, %ymm7, %ymm2
        vpxor %ymm15, %ymm2, %ymm2
        vmovdqa 320(%rsi), %ymm7
        vpmaddwd %ymm5, %ymm9, %ymm5
        vpmaddwd %ymm10, %ymm3, %ymm10
        vpxor %ymm15, %ymm1, %ymm1
        vpxor %ymm15, %ymm4, %ymm4
        vpxor %ymm15, %ymm11, %ymm11
        vpxor %ymm15, %ymm10, %ymm10
        vpmaddwd %ymm7, %ymm1, %ymm7
        vpxor %ymm15, %ymm5, %ymm5
        vpmaddwd %ymm14, %ymm10, %ymm10
        vpxor %ymm15, %ymm7, %ymm7
        vpmaddwd %ymm14, %ymm5, %ymm5
        vpmaddwd %ymm8, %ymm3, %ymm3
        vmovdqa 384(%rsi), %ymm8
        vpmaddwd %ymm8, %ymm4, %ymm8
        vpxor %ymm15, %ymm8, %ymm8
        vpmaddwd %ymm6, %ymm9, %ymm6
        vmovdqa 256(%rsi), %ymm9
        vpmaddwd %ymm9, %ymm11, %ymm9
        vpxor %ymm15, %ymm9, %ymm9
        vpmaddwd %ymm14, %ymm9, %ymm9
        vpaddd %ymm10, %ymm3, %ymm3
        vmovdqa 448(%rsi), %ymm10
        vpmaddwd %ymm10, %ymm2, %ymm10
        vpxor %ymm15, %ymm10, %ymm10
        vpmaddwd %ymm14, %ymm8, %ymm8
        vpmaddwd %ymm14, %ymm10, %ymm10
        vpmaddwd %ymm14, %ymm7, %ymm7
        vpaddd %ymm5, %ymm6, %ymm5
        vmovdqa 480(%rsi), %ymm6
        vpmaddwd %ymm6, %ymm2, %ymm2
        vmovdqa 416(%rsi), %ymm6
        vpmaddwd %ymm6, %ymm4, %ymm4
        vmovdqa 352(%rsi), %ymm6
        vpmaddwd %ymm6, %ymm1, %ymm1
        vmovdqa 288(%rsi), %ymm6
        vpaddd %ymm7, %ymm1, %ymm1
        vpsubd %ymm0, %ymm13, %ymm7
        vpaddd %ymm0, %ymm13, %ymm0
        vpmaddwd %ymm6, %ymm11, %ymm6
        vpaddd %ymm8, %ymm4, %ymm4
        vpsubd %ymm5, %ymm0, %ymm8
        vpaddd %ymm9, %ymm6, %ymm6
        vpsubd %ymm3, %ymm7, %ymm9
        vpaddd %ymm3, %ymm7, %ymm3
        vpaddd %ymm10, %ymm2, %ymm2
        vpaddd %ymm5, %ymm0, %ymm0
        vpaddd %ymm6, %ymm0, %ymm5
        vpsubd %ymm6, %ymm0, %ymm0
        vpsubd %ymm1, %ymm8, %ymm6
        vpaddd %ymm4, %ymm3, %ymm7
        vpaddd %ymm1, %ymm8, %ymm1
        vpsubd %ymm4, %ymm3, %ymm3
        vpaddd %ymm2, %ymm9, %ymm4
        vpsubd %ymm2, %ymm9, %ymm2
        vpunpckldq %ymm3, %ymm7, %ymm8
        vpunpckldq %ymm0, %ymm5, %ymm9
        vpunpckhdq %ymm6, %ymm1, %ymm10
        vpunpckhdq %ymm0, %ymm5, %ymm0
        vpunpckhdq %ymm3, %ymm7, %ymm3
        vpunpckhdq %ymm2, %ymm4, %ymm5
        vpunpckldq %ymm2, %ymm4, %ymm2
        vpunpckldq %ymm6, %ymm1, %ymm1
        vpunpcklqdq %ymm10, %ymm0, %ymm4
        vpunpckhqdq %ymm2, %ymm8, %ymm6
        vpunpckhqdq %ymm5, %ymm3, %ymm7
        vpunpckhqdq %ymm10, %ymm0, %ymm0
        vpunpcklqdq %ymm2, %ymm8, %ymm2
        vpunpcklqdq %ymm5, %ymm3, %ymm3
        vpunpcklqdq %ymm1, %ymm9, %ymm5
        vpunpckhqdq %ymm1, %ymm9, %ymm1
        vperm2i128 $0x20, %ymm2, %ymm5, %ymm8
        vperm2i128 $0x31, %ymm3, %ymm4, %ymm9
        vperm2i128 $0x31, %ymm7, %ymm0, %ymm10
        vperm2i128 $0x31, %ymm6, %ymm1, %ymm11
        vperm2i128 $0x20, %ymm7, %ymm0, %ymm0
        vperm2i128 $0x20, %ymm6, %ymm1, %ymm1
        vperm2i128 $0x20, %ymm3, %ymm4, %ymm3
        vperm2i128 $0x31, %ymm2, %ymm5, %ymm2
        vpaddd 224(%rdx,%rax), %ymm10, %ymm10
        vpaddd 32(%rdx,%rax), %ymm1, %ymm1
        vpaddd 160(%rdx,%rax), %ymm11, %ymm11
        vpaddd 128(%rdx,%rax), %ymm2, %ymm2
        vpaddd 96(%rdx,%rax), %ymm0, %ymm0
        vpaddd 192(%rdx,%rax), %ymm9, %ymm9
        vpaddd 64(%rdx,%rax), %ymm3, %ymm3
        vpaddd 0(%rdx,%rax), %ymm8, %ymm8
        vmovdqa %ymm10, 224(%rdi,%rax)
        vmovdqa %ymm1, 32(%rdi,%rax)
        vmovdqa %ymm3, 64(%rdi,%rax)
        vmovdqa %ymm8, 0(%rdi,%rax)
        vmovdqa %ymm2, 128(%rdi,%rax)
        vmovdqa %ymm11, 160(%rdi,%rax)
        vmovdqa %ymm0, 96(%rdi,%rax)
        vmovdqa %ymm9, 192(%rdi,%rax)
        addq $512, %rsi
        addq $256, %rax
        cmpq $1024, %rax
        jne Lpq_forward_tiles
        vzeroupper
        retq
        .cfi_endproc

MLD_ASM_FN_SIZE(pq_forward)
#if defined(__ELF__)
.section .note.GNU-stack,"",%progbits
#endif
