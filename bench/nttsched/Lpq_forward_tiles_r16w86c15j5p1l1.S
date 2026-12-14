/* SPDX-License-Identifier: Apache-2.0 OR ISC OR MIT */
/* SysV. rdi is the aligned 256-word polynomial. rsi is the
 * table described in roots.inc. ymm15 holds q during products.
 * Both transforms use ordinary coefficient order within a tile. */
#include "backend.h"

.text
.balign 4
.global MLD_ASM_NAMESPACE(pq_forward)
MLD_ASM_FN_SYMBOL(pq_forward)
        .cfi_startproc
        movl $8380417, %edx
        vmovd %edx, %xmm15
        vpbroadcastd %xmm15, %ymm15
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
        vmovshdup %ymm4, %ymm12
        vpmuldq %ymm9, %ymm4, %ymm13
        vpmuldq %ymm9, %ymm12, %ymm12
        vpmulld %ymm8, %ymm4, %ymm14
        vmovshdup %ymm13, %ymm13
        vpblendd $0xaa, %ymm12, %ymm13, %ymm13
        vpmulld %ymm15, %ymm13, %ymm13
        vpsubd %ymm13, %ymm14, %ymm11
        vpsubd %ymm11, %ymm0, %ymm4
        vpaddd %ymm11, %ymm0, %ymm0
        vmovshdup %ymm5, %ymm12
        vpmuldq %ymm9, %ymm5, %ymm13
        vpmuldq %ymm9, %ymm12, %ymm12
        vpmulld %ymm8, %ymm5, %ymm14
        vmovshdup %ymm13, %ymm13
        vpblendd $0xaa, %ymm12, %ymm13, %ymm13
        vpmulld %ymm15, %ymm13, %ymm13
        vpsubd %ymm13, %ymm14, %ymm11
        vpsubd %ymm11, %ymm1, %ymm5
        vpaddd %ymm11, %ymm1, %ymm1
        vmovshdup %ymm6, %ymm12
        vpmuldq %ymm9, %ymm6, %ymm13
        vpmuldq %ymm9, %ymm12, %ymm12
        vpmulld %ymm8, %ymm6, %ymm14
        vmovshdup %ymm13, %ymm13
        vpblendd $0xaa, %ymm12, %ymm13, %ymm13
        vpmulld %ymm15, %ymm13, %ymm13
        vpsubd %ymm13, %ymm14, %ymm11
        vpsubd %ymm11, %ymm2, %ymm6
        vpaddd %ymm11, %ymm2, %ymm2
        vmovshdup %ymm7, %ymm12
        vpmuldq %ymm9, %ymm7, %ymm13
        vpmuldq %ymm9, %ymm12, %ymm12
        vpmulld %ymm8, %ymm7, %ymm14
        vmovshdup %ymm13, %ymm13
        vpblendd $0xaa, %ymm12, %ymm13, %ymm13
        vpmulld %ymm15, %ymm13, %ymm13
        vpsubd %ymm13, %ymm14, %ymm11
        vpsubd %ymm11, %ymm3, %ymm7
        vpaddd %ymm11, %ymm3, %ymm3
        /* Layer 1, distance 64. */
        vpbroadcastd 8(%rsi), %ymm8
        vpbroadcastd 12(%rsi), %ymm9
        vmovshdup %ymm2, %ymm12
        vpmuldq %ymm9, %ymm2, %ymm13
        vpmuldq %ymm9, %ymm12, %ymm12
        vpmulld %ymm8, %ymm2, %ymm14
        vmovshdup %ymm13, %ymm13
        vpblendd $0xaa, %ymm12, %ymm13, %ymm13
        vpmulld %ymm15, %ymm13, %ymm13
        vpsubd %ymm13, %ymm14, %ymm11
        vpsubd %ymm11, %ymm0, %ymm2
        vpaddd %ymm11, %ymm0, %ymm0
        vmovshdup %ymm3, %ymm12
        vpmuldq %ymm9, %ymm3, %ymm13
        vpmuldq %ymm9, %ymm12, %ymm12
        vpmulld %ymm8, %ymm3, %ymm14
        vmovshdup %ymm13, %ymm13
        vpblendd $0xaa, %ymm12, %ymm13, %ymm13
        vpmulld %ymm15, %ymm13, %ymm13
        vpsubd %ymm13, %ymm14, %ymm11
        vpsubd %ymm11, %ymm1, %ymm3
        vpaddd %ymm11, %ymm1, %ymm1
        vpbroadcastd 16(%rsi), %ymm8
        vpbroadcastd 20(%rsi), %ymm9
        vmovshdup %ymm6, %ymm12
        vpmuldq %ymm9, %ymm6, %ymm13
        vpmuldq %ymm9, %ymm12, %ymm12
        vpmulld %ymm8, %ymm6, %ymm14
        vmovshdup %ymm13, %ymm13
        vpblendd $0xaa, %ymm12, %ymm13, %ymm13
        vpmulld %ymm15, %ymm13, %ymm13
        vpsubd %ymm13, %ymm14, %ymm11
        vpsubd %ymm11, %ymm4, %ymm6
        vpaddd %ymm11, %ymm4, %ymm4
        vmovshdup %ymm7, %ymm12
        vpmuldq %ymm9, %ymm7, %ymm13
        vpmuldq %ymm9, %ymm12, %ymm12
        vpmulld %ymm8, %ymm7, %ymm14
        vmovshdup %ymm13, %ymm13
        vpblendd $0xaa, %ymm12, %ymm13, %ymm13
        vpmulld %ymm15, %ymm13, %ymm13
        vpsubd %ymm13, %ymm14, %ymm11
        vpsubd %ymm11, %ymm5, %ymm7
        vpaddd %ymm11, %ymm5, %ymm5
        /* Layer 2, distance 32. */
        vpbroadcastd 24(%rsi), %ymm8
        vpbroadcastd 28(%rsi), %ymm9
        vmovshdup %ymm1, %ymm12
        vpmuldq %ymm9, %ymm1, %ymm13
        vpmuldq %ymm9, %ymm12, %ymm12
        vpmulld %ymm8, %ymm1, %ymm14
        vmovshdup %ymm13, %ymm13
        vpblendd $0xaa, %ymm12, %ymm13, %ymm13
        vpmulld %ymm15, %ymm13, %ymm13
        vpsubd %ymm13, %ymm14, %ymm11
        vpsubd %ymm11, %ymm0, %ymm1
        vpaddd %ymm11, %ymm0, %ymm0
        vpbroadcastd 32(%rsi), %ymm8
        vpbroadcastd 36(%rsi), %ymm9
        vmovshdup %ymm3, %ymm12
        vpmuldq %ymm9, %ymm3, %ymm13
        vpmuldq %ymm9, %ymm12, %ymm12
        vpmulld %ymm8, %ymm3, %ymm14
        vmovshdup %ymm13, %ymm13
        vpblendd $0xaa, %ymm12, %ymm13, %ymm13
        vpmulld %ymm15, %ymm13, %ymm13
        vpsubd %ymm13, %ymm14, %ymm11
        vpsubd %ymm11, %ymm2, %ymm3
        vpaddd %ymm11, %ymm2, %ymm2
        vpbroadcastd 40(%rsi), %ymm8
        vpbroadcastd 44(%rsi), %ymm9
        vmovshdup %ymm5, %ymm12
        vpmuldq %ymm9, %ymm5, %ymm13
        vpmuldq %ymm9, %ymm12, %ymm12
        vpmulld %ymm8, %ymm5, %ymm14
        vmovshdup %ymm13, %ymm13
        vpblendd $0xaa, %ymm12, %ymm13, %ymm13
        vpmulld %ymm15, %ymm13, %ymm13
        vpsubd %ymm13, %ymm14, %ymm11
        vpsubd %ymm11, %ymm4, %ymm5
        vpaddd %ymm11, %ymm4, %ymm4
        vpbroadcastd 48(%rsi), %ymm8
        vpbroadcastd 52(%rsi), %ymm9
        vmovshdup %ymm7, %ymm12
        vpmuldq %ymm9, %ymm7, %ymm13
        vpmuldq %ymm9, %ymm12, %ymm12
        vpmulld %ymm8, %ymm7, %ymm14
        vmovshdup %ymm13, %ymm13
        vpblendd $0xaa, %ymm12, %ymm13, %ymm13
        vpmulld %ymm15, %ymm13, %ymm13
        vpsubd %ymm13, %ymm14, %ymm11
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
        vpbroadcastd 12(%rsi), %ymm0
        vmovdqa 224(%rdi,%rax), %ymm1
        vpbroadcastd 4(%rsi), %ymm2
        vmovdqa 96(%rdi,%rax), %ymm3
        vpmuldq %ymm0, %ymm1, %ymm4
        vmovshdup %ymm3, %ymm5
        vpmuldq %ymm2, %ymm3, %ymm6
        vpmuldq %ymm2, %ymm5, %ymm5
        vmovshdup %ymm1, %ymm7
        vpmuldq %ymm0, %ymm7, %ymm7
        vmovshdup %ymm6, %ymm6
        movl $8380417, %edx
        vmovd %edx, %xmm8
        vmovshdup %ymm4, %ymm4
        vpblendd $0xaa, %ymm7, %ymm4, %ymm4
        vpbroadcastd %xmm8, %ymm8
        vpmulld %ymm8, %ymm4, %ymm4
        vpblendd $0xaa, %ymm5, %ymm6, %ymm5
        vpmulld %ymm8, %ymm5, %ymm5
        vpbroadcastd 0(%rsi), %ymm6
        vpbroadcastd 8(%rsi), %ymm7
        vpmulld %ymm7, %ymm1, %ymm1
        vpmulld %ymm6, %ymm3, %ymm3
        vmovdqa 160(%rdi,%rax), %ymm9
        vmovdqa 32(%rdi,%rax), %ymm10
        vmovdqa 64(%rdi,%rax), %ymm11
        vmovdqa 192(%rdi,%rax), %ymm12
        vmovshdup %ymm12, %ymm13
        vpmuldq %ymm0, %ymm12, %ymm14
        vpmuldq %ymm0, %ymm13, %ymm0
        vpmuldq %ymm2, %ymm11, %ymm13
        vpsubd %ymm5, %ymm3, %ymm3
        vpsubd %ymm3, %ymm10, %ymm5
        vpaddd %ymm3, %ymm10, %ymm3
        vpbroadcastd 36(%rsi), %ymm10
        vpsubd %ymm4, %ymm1, %ymm1
        vpsubd %ymm1, %ymm9, %ymm4
        vpaddd %ymm1, %ymm9, %ymm1
        vmovshdup %ymm11, %ymm9
        vpmuldq %ymm2, %ymm9, %ymm2
        vpbroadcastd 20(%rsi), %ymm9
        vmovshdup %ymm13, %ymm13
        vpblendd $0xaa, %ymm2, %ymm13, %ymm2
        vpbroadcastd 28(%rsi), %ymm13
        vpmulld %ymm8, %ymm2, %ymm2
        vmovshdup %ymm14, %ymm14
        vpblendd $0xaa, %ymm0, %ymm14, %ymm0
        vmovshdup %ymm3, %ymm14
        vpmuldq %ymm9, %ymm14, %ymm14
        vpmuldq %ymm9, %ymm3, %ymm9
        vpmulld %ymm8, %ymm0, %ymm0
        vpmulld %ymm6, %ymm11, %ymm6
        vmovshdup %ymm1, %ymm11
        vpmuldq %ymm10, %ymm11, %ymm11
        vpmuldq %ymm10, %ymm1, %ymm10
        vmovshdup %ymm10, %ymm10
        vmovshdup %ymm9, %ymm9
        vpmulld %ymm7, %ymm12, %ymm7
        vmovshdup %ymm5, %ymm12
        vpmuldq %ymm13, %ymm12, %ymm12
        vpmuldq %ymm13, %ymm5, %ymm13
        vmovshdup %ymm13, %ymm13
        vpblendd $0xaa, %ymm12, %ymm13, %ymm12
        vpbroadcastd 24(%rsi), %ymm13
        vpblendd $0xaa, %ymm14, %ymm9, %ymm9
        vpmulld %ymm8, %ymm9, %ymm9
        vpbroadcastd 32(%rsi), %ymm14
        vpmulld %ymm14, %ymm1, %ymm1
        vpbroadcastd 16(%rsi), %ymm14
        vpmulld %ymm14, %ymm3, %ymm3
        vpblendd $0xaa, %ymm11, %ymm10, %ymm10
        vpmulld %ymm8, %ymm12, %ymm12
        vpmulld %ymm13, %ymm5, %ymm5
        vmovdqa 128(%rdi,%rax), %ymm11
        vmovdqa 0(%rdi,%rax), %ymm13
        vpbroadcastd 44(%rsi), %ymm14
        vpmulld %ymm8, %ymm10, %ymm10
        vpsubd %ymm9, %ymm3, %ymm3
        vmovshdup %ymm4, %ymm9
        vpmuldq %ymm14, %ymm9, %ymm9
        vpmuldq %ymm14, %ymm4, %ymm14
        vmovshdup %ymm14, %ymm14
        vpblendd $0xaa, %ymm9, %ymm14, %ymm9
        vpbroadcastd 40(%rsi), %ymm14
        vpmulld %ymm14, %ymm4, %ymm4
        vpmulld %ymm8, %ymm9, %ymm8
        vpsubd %ymm2, %ymm6, %ymm2
        vpaddd %ymm2, %ymm13, %ymm6
        vpsubd %ymm3, %ymm6, %ymm9
        vpsubd %ymm2, %ymm13, %ymm2
        vpaddd %ymm3, %ymm6, %ymm3
        vpsubd %ymm12, %ymm5, %ymm5
        vpsubd %ymm5, %ymm2, %ymm6
        vpaddd %ymm5, %ymm2, %ymm2
        vpsubd %ymm0, %ymm7, %ymm0
        vpaddd %ymm0, %ymm11, %ymm5
        vpsubd %ymm0, %ymm11, %ymm0
        vpsubd %ymm10, %ymm1, %ymm1
        vpaddd %ymm1, %ymm5, %ymm7
        vpunpckhdq %ymm9, %ymm3, %ymm10
        vpsubd %ymm1, %ymm5, %ymm1
        vpunpckhdq %ymm1, %ymm7, %ymm5
        vpunpckhdq %ymm6, %ymm2, %ymm11
        vpunpckhqdq %ymm11, %ymm10, %ymm12
        vpsubd %ymm8, %ymm4, %ymm4
        vpsubd %ymm4, %ymm0, %ymm8
        vpaddd %ymm4, %ymm0, %ymm0
        vpunpckhdq %ymm8, %ymm0, %ymm4
        vpunpckhqdq %ymm4, %ymm5, %ymm13
        vperm2i128 $0x31, %ymm13, %ymm12, %ymm14
        movl $8380417, %edx
        vpunpckldq %ymm1, %ymm7, %ymm1
        vmovshdup %ymm14, %ymm7
        vpunpckldq %ymm6, %ymm2, %ymm2
        vmovdqa 96(%rsi), %ymm6
        vpunpcklqdq %ymm11, %ymm10, %ymm10
        vpmuldq %ymm6, %ymm14, %ymm11
        vpmulld 64(%rsi), %ymm14, %ymm14
        vmovshdup %ymm11, %ymm11
        vpunpckldq %ymm8, %ymm0, %ymm0
        vmovshdup %ymm6, %ymm8
        vpmuldq %ymm8, %ymm7, %ymm7
        vpblendd $0xaa, %ymm7, %ymm11, %ymm7
        vmovd %edx, %xmm11
        vpbroadcastd %xmm11, %ymm11
        vpmulld %ymm11, %ymm7, %ymm7
        vperm2i128 $0x20, %ymm13, %ymm12, %ymm12
        vpunpckhqdq %ymm0, %ymm1, %ymm13
        vpunpckldq %ymm9, %ymm3, %ymm3
        vpunpckhqdq %ymm2, %ymm3, %ymm9
        vpunpcklqdq %ymm4, %ymm5, %ymm4
        vperm2i128 $0x31, %ymm13, %ymm9, %ymm5
        vpsubd %ymm7, %ymm14, %ymm7
        vperm2i128 $0x31, %ymm4, %ymm10, %ymm14
        vpunpcklqdq %ymm0, %ymm1, %ymm0
        vmovshdup %ymm14, %ymm1
        vpmuldq %ymm8, %ymm1, %ymm1
        vpunpcklqdq %ymm2, %ymm3, %ymm2
        vpaddd %ymm7, %ymm12, %ymm3
        vpsubd %ymm7, %ymm12, %ymm7
        vmovshdup %ymm5, %ymm12
        vpmuldq %ymm8, %ymm12, %ymm12
        vperm2i128 $0x20, %ymm4, %ymm10, %ymm4
        vpmuldq %ymm6, %ymm5, %ymm10
        vmovshdup %ymm10, %ymm10
        vpmulld 64(%rsi), %ymm5, %ymm5
        vpblendd $0xaa, %ymm12, %ymm10, %ymm10
        vmovdqa 160(%rsi), %ymm12
        vpmulld %ymm11, %ymm10, %ymm10
        vperm2i128 $0x20, %ymm13, %ymm9, %ymm9
        vmovshdup %ymm12, %ymm13
        vpsubd %ymm10, %ymm5, %ymm5
        vpmuldq %ymm12, %ymm3, %ymm10
        vmovshdup %ymm10, %ymm10
        vperm2i128 $0x20, %ymm0, %ymm2, %ymm15
        vperm2i128 $0x31, %ymm0, %ymm2, %ymm0
        vmovshdup %ymm0, %ymm2
        vpmuldq %ymm8, %ymm2, %ymm2
        vpmuldq %ymm6, %ymm0, %ymm8
        vpmuldq %ymm6, %ymm14, %ymm6
        vmovshdup %ymm6, %ymm6
        vpblendd $0xaa, %ymm1, %ymm6, %ymm1
        vpmulld %ymm11, %ymm1, %ymm1
        vpmulld 64(%rsi), %ymm14, %ymm14
        vpsubd %ymm1, %ymm14, %ymm1
        vmovshdup %ymm7, %ymm6
        vmovshdup %ymm8, %ymm8
        vpblendd $0xaa, %ymm2, %ymm8, %ymm2
        vmovdqa 224(%rsi), %ymm8
        vpmulld 64(%rsi), %ymm0, %ymm0
        vpmulld %ymm11, %ymm2, %ymm2
        vpsubd %ymm2, %ymm0, %ymm0
        vpmuldq %ymm8, %ymm7, %ymm2
        vpmulld 192(%rsi), %ymm7, %ymm7
        vmovshdup %ymm2, %ymm2
        vpsubd %ymm0, %ymm15, %ymm14
        vpaddd %ymm0, %ymm15, %ymm0
        vpsubd %ymm5, %ymm9, %ymm15
        vpaddd %ymm5, %ymm9, %ymm5
        vpsubd %ymm1, %ymm4, %ymm9
        vpaddd %ymm1, %ymm4, %ymm1
        vpmuldq %ymm12, %ymm1, %ymm12
        vmovshdup %ymm12, %ymm12
        vmovshdup %ymm1, %ymm4
        vpmuldq %ymm13, %ymm4, %ymm4
        vpblendd $0xaa, %ymm4, %ymm12, %ymm4
        vpmulld %ymm11, %ymm4, %ymm4
        vpmulld 128(%rsi), %ymm1, %ymm1
        vpsubd %ymm4, %ymm1, %ymm1
        vmovshdup %ymm3, %ymm4
        vpmuldq %ymm13, %ymm4, %ymm4
        vmovshdup %ymm8, %ymm12
        vpmuldq %ymm12, %ymm6, %ymm6
        vpmulld 128(%rsi), %ymm3, %ymm3
        vpblendd $0xaa, %ymm4, %ymm10, %ymm4
        vpmulld %ymm11, %ymm4, %ymm4
        vpblendd $0xaa, %ymm6, %ymm2, %ymm2
        vpmulld %ymm11, %ymm2, %ymm2
        vmovdqa 416(%rsi), %ymm6
        vpmuldq %ymm8, %ymm9, %ymm8
        vmovdqa 288(%rsi), %ymm10
        vpsubd %ymm2, %ymm7, %ymm2
        vpaddd %ymm2, %ymm15, %ymm7
        vpsubd %ymm2, %ymm15, %ymm2
        vmovshdup %ymm7, %ymm13
        vpsubd %ymm4, %ymm3, %ymm3
        vmovshdup %ymm10, %ymm4
        vmovshdup %ymm8, %ymm8
        vpsubd %ymm1, %ymm0, %ymm15
        vpaddd %ymm1, %ymm0, %ymm0
        vpsubd %ymm3, %ymm5, %ymm1
        vpaddd %ymm3, %ymm5, %ymm3
        vpmuldq %ymm10, %ymm3, %ymm10
        vmovshdup %ymm10, %ymm10
        vmovshdup %ymm9, %ymm5
        vpmuldq %ymm12, %ymm5, %ymm5
        vpmulld 192(%rsi), %ymm9, %ymm9
        vpblendd $0xaa, %ymm5, %ymm8, %ymm5
        vmovshdup %ymm1, %ymm8
        vpmulld %ymm11, %ymm5, %ymm5
        vpsubd %ymm5, %ymm9, %ymm5
        vmovshdup %ymm3, %ymm9
        vpmuldq %ymm4, %ymm9, %ymm4
        vmovshdup %ymm6, %ymm9
        vpmuldq %ymm9, %ymm13, %ymm9
        vmovdqa 480(%rsi), %ymm12
        vpmuldq %ymm6, %ymm7, %ymm6
        vpmulld 256(%rsi), %ymm3, %ymm3
        vpblendd $0xaa, %ymm4, %ymm10, %ymm4
        vpmuldq %ymm12, %ymm2, %ymm10
        vmovshdup %ymm12, %ymm12
        vmovshdup %ymm10, %ymm10
        vmovshdup %ymm6, %ymm6
        vpblendd $0xaa, %ymm9, %ymm6, %ymm6
        vmovshdup %ymm2, %ymm9
        vpmuldq %ymm12, %ymm9, %ymm9
        vmovdqa 352(%rsi), %ymm12
        vpblendd $0xaa, %ymm9, %ymm10, %ymm9
        vpmuldq %ymm12, %ymm1, %ymm10
        vmovshdup %ymm12, %ymm12
        vpmuldq %ymm12, %ymm8, %ymm8
        vmovshdup %ymm10, %ymm10
        vpmulld %ymm11, %ymm9, %ymm9
        vpmulld 384(%rsi), %ymm7, %ymm7
        vpmulld %ymm11, %ymm4, %ymm4
        vpmulld %ymm11, %ymm6, %ymm6
        vpmulld 320(%rsi), %ymm1, %ymm1
        vpmulld 448(%rsi), %ymm2, %ymm2
        vpblendd $0xaa, %ymm8, %ymm10, %ymm8
        vpmulld %ymm11, %ymm8, %ymm8
        vpsubd %ymm5, %ymm14, %ymm10
        vpsubd %ymm4, %ymm3, %ymm3
        vpaddd %ymm5, %ymm14, %ymm5
        vpsubd %ymm3, %ymm0, %ymm4
        vpsubd %ymm6, %ymm7, %ymm6
        vpsubd %ymm6, %ymm5, %ymm7
        vpaddd %ymm6, %ymm5, %ymm5
        vpunpckldq %ymm7, %ymm5, %ymm6
        vpunpckhdq %ymm7, %ymm5, %ymm5
        vpaddd %ymm3, %ymm0, %ymm0
        vpunpckhdq %ymm4, %ymm0, %ymm3
        vpunpckldq %ymm4, %ymm0, %ymm0
        vpsubd %ymm9, %ymm2, %ymm2
        vpaddd %ymm2, %ymm10, %ymm4
        vpsubd %ymm2, %ymm10, %ymm2
        vpunpckhdq %ymm2, %ymm4, %ymm7
        vpunpcklqdq %ymm7, %ymm5, %ymm9
        vpunpckldq %ymm2, %ymm4, %ymm2
        vpunpcklqdq %ymm2, %ymm6, %ymm4
        vpunpckhqdq %ymm7, %ymm5, %ymm5
        vpsubd %ymm8, %ymm1, %ymm1
        vpaddd %ymm1, %ymm15, %ymm7
        vpsubd %ymm1, %ymm15, %ymm1
        vpunpckhdq %ymm1, %ymm7, %ymm8
        vpunpckhqdq %ymm2, %ymm6, %ymm2
        vpunpckldq %ymm1, %ymm7, %ymm1
        vpunpcklqdq %ymm1, %ymm0, %ymm6
        vpunpckhqdq %ymm1, %ymm0, %ymm0
        vperm2i128 $0x20, %ymm2, %ymm0, %ymm1
        vperm2i128 $0x20, %ymm4, %ymm6, %ymm7
        vmovdqa %ymm1, 32(%rdi,%rax)
        vmovdqa %ymm7, 0(%rdi,%rax)
        vperm2i128 $0x31, %ymm2, %ymm0, %ymm0
        vmovdqa %ymm0, 160(%rdi,%rax)
        vpunpckhqdq %ymm8, %ymm3, %ymm0
        vperm2i128 $0x31, %ymm5, %ymm0, %ymm1
        vmovdqa %ymm1, 224(%rdi,%rax)
        vpunpcklqdq %ymm8, %ymm3, %ymm3
        vperm2i128 $0x31, %ymm4, %ymm6, %ymm4
        vmovdqa %ymm4, 128(%rdi,%rax)
        vperm2i128 $0x31, %ymm9, %ymm3, %ymm1
        vmovdqa %ymm1, 192(%rdi,%rax)
        vperm2i128 $0x20, %ymm5, %ymm0, %ymm0
        vmovdqa %ymm0, 96(%rdi,%rax)
        vperm2i128 $0x20, %ymm9, %ymm3, %ymm3
        vmovdqa %ymm3, 64(%rdi,%rax)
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
