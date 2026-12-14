/* SPDX-License-Identifier: Apache-2.0 OR ISC OR MIT */
/* SysV. rdi is the aligned 256-word polynomial. rsi is the
 * table described in roots.inc. ymm15 holds q during products.
 * Both transforms use ordinary coefficient order within a tile. */
#include "backend.h"

.text
.balign 4
.global MLD_ASM_NAMESPACE(pq_inverse)
MLD_ASM_FN_SYMBOL(pq_inverse)
        .cfi_startproc
        addq $64, %rsi
        xorl %eax, %eax
Lpq_inverse_tiles:
        vmovdqa 128(%rdi,%rax), %ymm0
        vmovdqa 192(%rdi,%rax), %ymm1
        vmovdqa 64(%rdi,%rax), %ymm2
        vmovdqa 224(%rdi,%rax), %ymm3
        vmovdqa 96(%rdi,%rax), %ymm4
        vmovdqa 32(%rdi,%rax), %ymm5
        vmovdqa 0(%rdi,%rax), %ymm6
        vmovdqa 160(%rdi,%rax), %ymm7
        vmovdqa 480(%rsi), %ymm8
        vmovdqa 288(%rsi), %ymm9
        vmovdqa 416(%rsi), %ymm10
        vmovshdup %ymm8, %ymm11
        vpunpckldq %ymm5, %ymm6, %ymm12
        vpunpckldq %ymm3, %ymm1, %ymm13
        vpunpckldq %ymm4, %ymm2, %ymm14
        vpunpckhdq %ymm4, %ymm2, %ymm2
        vpunpcklqdq %ymm14, %ymm12, %ymm4
        vpunpckhqdq %ymm14, %ymm12, %ymm12
        vpunpckhdq %ymm3, %ymm1, %ymm1
        vpunpckldq %ymm7, %ymm0, %ymm3
        vpunpcklqdq %ymm13, %ymm3, %ymm14
        vpunpckhdq %ymm5, %ymm6, %ymm5
        vperm2i128 $0x31, %ymm14, %ymm4, %ymm6
        vpunpckhqdq %ymm13, %ymm3, %ymm3
        vpunpckhqdq %ymm2, %ymm5, %ymm13
        vpunpckhdq %ymm7, %ymm0, %ymm0
        vpunpckhqdq %ymm1, %ymm0, %ymm7
        vpunpcklqdq %ymm2, %ymm5, %ymm2
        vperm2i128 $0x31, %ymm7, %ymm13, %ymm5
        vpunpcklqdq %ymm1, %ymm0, %ymm0
        vperm2i128 $0x20, %ymm0, %ymm2, %ymm1
        vperm2i128 $0x31, %ymm0, %ymm2, %ymm0
        vperm2i128 $0x20, %ymm3, %ymm12, %ymm2
        vperm2i128 $0x20, %ymm7, %ymm13, %ymm7
        vperm2i128 $0x31, %ymm3, %ymm12, %ymm3
        vperm2i128 $0x20, %ymm14, %ymm4, %ymm4
        vpsubd %ymm2, %ymm4, %ymm12
        vpsubd %ymm5, %ymm0, %ymm13
        vpmuldq %ymm8, %ymm13, %ymm8
        vpmuldq %ymm9, %ymm12, %ymm14
        vmovshdup %ymm9, %ymm9
        movl $8380417, %edx
        vmovshdup %ymm14, %ymm14
        vmovshdup %ymm8, %ymm8
        vpaddd %ymm2, %ymm4, %ymm2
        vpsubd %ymm7, %ymm1, %ymm4
        vpaddd %ymm7, %ymm1, %ymm1
        vmovshdup %ymm4, %ymm7
        vpaddd %ymm5, %ymm0, %ymm0
        vmovshdup %ymm12, %ymm5
        vpmuldq %ymm9, %ymm5, %ymm5
        vpsubd %ymm3, %ymm6, %ymm9
        vpmulld 256(%rsi), %ymm12, %ymm12
        vpblendd $0xaa, %ymm5, %ymm14, %ymm5
        vmovdqa 352(%rsi), %ymm14
        vpaddd %ymm3, %ymm6, %ymm3
        vmovshdup %ymm14, %ymm6
        vpmuldq %ymm14, %ymm4, %ymm14
        vpmuldq %ymm6, %ymm7, %ymm6
        vpmuldq %ymm10, %ymm9, %ymm7
        vmovshdup %ymm10, %ymm10
        vpmulld 320(%rsi), %ymm4, %ymm4
        vmovshdup %ymm7, %ymm7
        vmovshdup %ymm14, %ymm14
        vpblendd $0xaa, %ymm6, %ymm14, %ymm6
        vmovshdup %ymm13, %ymm14
        vpmuldq %ymm11, %ymm14, %ymm11
        vmovshdup %ymm9, %ymm14
        vpmuldq %ymm10, %ymm14, %ymm10
        vmovd %edx, %xmm14
        vpmulld 448(%rsi), %ymm13, %ymm13
        vpmulld 384(%rsi), %ymm9, %ymm9
        vpbroadcastd %xmm14, %ymm14
        vpmulld %ymm14, %ymm5, %ymm5
        vpblendd $0xaa, %ymm10, %ymm7, %ymm7
        vpmulld %ymm14, %ymm7, %ymm7
        vpmulld %ymm14, %ymm6, %ymm6
        vpblendd $0xaa, %ymm11, %ymm8, %ymm8
        vpmulld %ymm14, %ymm8, %ymm8
        vmovdqa 224(%rsi), %ymm10
        vpsubd %ymm0, %ymm3, %ymm11
        vpsubd %ymm7, %ymm9, %ymm7
        vpsubd %ymm1, %ymm2, %ymm9
        vpsubd %ymm5, %ymm12, %ymm5
        vmovdqa 160(%rsi), %ymm12
        vpsubd %ymm6, %ymm4, %ymm4
        vpsubd %ymm4, %ymm5, %ymm6
        vpsubd %ymm8, %ymm13, %ymm8
        vmovshdup %ymm6, %ymm13
        vpaddd %ymm0, %ymm3, %ymm0
        vpsubd %ymm8, %ymm7, %ymm3
        vpaddd %ymm8, %ymm7, %ymm7
        vmovshdup %ymm3, %ymm8
        vpaddd %ymm1, %ymm2, %ymm1
        vmovshdup %ymm10, %ymm2
        vpmuldq %ymm2, %ymm8, %ymm8
        vpaddd %ymm4, %ymm5, %ymm4
        vpmuldq %ymm10, %ymm3, %ymm5
        vpmuldq %ymm10, %ymm11, %ymm10
        vpmulld 192(%rsi), %ymm3, %ymm3
        vmovshdup %ymm5, %ymm5
        vpblendd $0xaa, %ymm8, %ymm5, %ymm5
        vmovshdup %ymm11, %ymm8
        vpmuldq %ymm2, %ymm8, %ymm2
        vmovshdup %ymm12, %ymm8
        vpmuldq %ymm8, %ymm13, %ymm13
        vpmulld 192(%rsi), %ymm11, %ymm11
        vpmulld %ymm14, %ymm5, %ymm5
        vmovshdup %ymm10, %ymm10
        vpblendd $0xaa, %ymm2, %ymm10, %ymm2
        vpmuldq %ymm12, %ymm6, %ymm10
        vpmuldq %ymm12, %ymm9, %ymm12
        vpmulld 128(%rsi), %ymm6, %ymm6
        vpmulld %ymm14, %ymm2, %ymm2
        vmovshdup %ymm10, %ymm10
        vpblendd $0xaa, %ymm13, %ymm10, %ymm10
        vmovshdup %ymm9, %ymm13
        vpmuldq %ymm8, %ymm13, %ymm8
        vpmulld %ymm14, %ymm10, %ymm10
        vmovshdup %ymm12, %ymm12
        vpmulld 128(%rsi), %ymm9, %ymm9
        vpblendd $0xaa, %ymm8, %ymm12, %ymm8
        vpmulld %ymm14, %ymm8, %ymm8
        vpsubd %ymm7, %ymm4, %ymm12
        vpsubd %ymm0, %ymm1, %ymm13
        vpsubd %ymm5, %ymm3, %ymm3
        vmovshdup %ymm13, %ymm5
        vpsubd %ymm10, %ymm6, %ymm6
        vpsubd %ymm3, %ymm6, %ymm10
        vpsubd %ymm2, %ymm11, %ymm2
        vmovdqa 96(%rsi), %ymm11
        vpsubd %ymm8, %ymm9, %ymm8
        vpmuldq %ymm11, %ymm13, %ymm9
        vpmulld 64(%rsi), %ymm13, %ymm13
        vmovshdup %ymm9, %ymm9
        vpaddd %ymm7, %ymm4, %ymm4
        vpsubd %ymm2, %ymm8, %ymm7
        vpaddd %ymm0, %ymm1, %ymm0
        vpmuldq %ymm11, %ymm7, %ymm1
        vmovshdup %ymm1, %ymm1
        vpaddd %ymm2, %ymm8, %ymm2
        vpmuldq %ymm11, %ymm12, %ymm8
        vmovshdup %ymm8, %ymm8
        vpaddd %ymm3, %ymm6, %ymm3
        vmovshdup %ymm7, %ymm6
        vpmulld 64(%rsi), %ymm7, %ymm7
        movl $8380417, %edx
        vmovshdup %ymm11, %ymm15
        vpmuldq %ymm11, %ymm10, %ymm11
        vpmuldq %ymm15, %ymm5, %ymm5
        vpmuldq %ymm15, %ymm6, %ymm6
        vmovshdup %ymm11, %ymm11
        vpblendd $0xaa, %ymm5, %ymm9, %ymm5
        vpmulld %ymm14, %ymm5, %ymm5
        vpblendd $0xaa, %ymm6, %ymm1, %ymm1
        vmovshdup %ymm10, %ymm6
        vpmuldq %ymm15, %ymm6, %ymm6
        vpmulld 64(%rsi), %ymm10, %ymm10
        vpmulld %ymm14, %ymm1, %ymm1
        vpblendd $0xaa, %ymm6, %ymm11, %ymm6
        vmovshdup %ymm12, %ymm9
        vpmuldq %ymm15, %ymm9, %ymm9
        vpmulld %ymm14, %ymm6, %ymm6
        vpmulld 64(%rsi), %ymm12, %ymm12
        vpblendd $0xaa, %ymm9, %ymm8, %ymm8
        vpmulld %ymm14, %ymm8, %ymm8
        vpunpckhdq %ymm3, %ymm2, %ymm9
        vpunpckhdq %ymm4, %ymm0, %ymm11
        vpunpckldq %ymm4, %ymm0, %ymm0
        vpunpckhqdq %ymm9, %ymm11, %ymm4
        vpunpcklqdq %ymm9, %ymm11, %ymm9
        vpunpckldq %ymm3, %ymm2, %ymm2
        vpbroadcastd 44(%rsi), %ymm3
        vpbroadcastd 20(%rsi), %ymm11
        vpunpcklqdq %ymm2, %ymm0, %ymm14
        vpsubd %ymm5, %ymm13, %ymm5
        vpunpckhqdq %ymm2, %ymm0, %ymm0
        vpsubd %ymm1, %ymm7, %ymm1
        vpbroadcastd 28(%rsi), %ymm2
        vpbroadcastd 36(%rsi), %ymm7
        vpsubd %ymm6, %ymm10, %ymm6
        vpunpckldq %ymm6, %ymm1, %ymm10
        vpunpckhdq %ymm6, %ymm1, %ymm1
        vpsubd %ymm8, %ymm12, %ymm8
        vpunpckldq %ymm8, %ymm5, %ymm6
        vpunpckhdq %ymm8, %ymm5, %ymm5
        vpunpcklqdq %ymm10, %ymm6, %ymm8
        vpunpckhqdq %ymm1, %ymm5, %ymm12
        vpunpckhqdq %ymm10, %ymm6, %ymm6
        vperm2i128 $0x20, %ymm6, %ymm0, %ymm10
        vpunpcklqdq %ymm1, %ymm5, %ymm1
        vperm2i128 $0x31, %ymm12, %ymm4, %ymm5
        vperm2i128 $0x20, %ymm1, %ymm9, %ymm13
        vperm2i128 $0x31, %ymm1, %ymm9, %ymm1
        vperm2i128 $0x31, %ymm6, %ymm0, %ymm0
        vperm2i128 $0x20, %ymm12, %ymm4, %ymm4
        vpsubd %ymm4, %ymm13, %ymm6
        vperm2i128 $0x20, %ymm8, %ymm14, %ymm9
        vperm2i128 $0x31, %ymm8, %ymm14, %ymm8
        vpsubd %ymm0, %ymm8, %ymm12
        vmovshdup %ymm12, %ymm14
        vpmuldq %ymm7, %ymm14, %ymm14
        vpmuldq %ymm7, %ymm12, %ymm7
        vmovshdup %ymm7, %ymm7
        vpblendd $0xaa, %ymm14, %ymm7, %ymm7
        vpsubd %ymm5, %ymm1, %ymm14
        vpaddd %ymm5, %ymm1, %ymm1
        vmovshdup %ymm14, %ymm5
        vpmuldq %ymm3, %ymm5, %ymm5
        vpmuldq %ymm3, %ymm14, %ymm3
        vmovshdup %ymm3, %ymm3
        vpblendd $0xaa, %ymm5, %ymm3, %ymm3
        vpsubd %ymm10, %ymm9, %ymm5
        vpaddd %ymm0, %ymm8, %ymm0
        vpmuldq %ymm11, %ymm5, %ymm8
        vmovshdup %ymm8, %ymm8
        vpaddd %ymm10, %ymm9, %ymm9
        vmovshdup %ymm5, %ymm10
        vpmuldq %ymm11, %ymm10, %ymm10
        vmovshdup %ymm6, %ymm11
        vpmuldq %ymm2, %ymm11, %ymm11
        vpmuldq %ymm2, %ymm6, %ymm2
        vpblendd $0xaa, %ymm10, %ymm8, %ymm8
        vmovd %edx, %xmm10
        vpbroadcastd %xmm10, %ymm10
        vpmulld %ymm10, %ymm3, %ymm3
        vpmulld %ymm10, %ymm7, %ymm7
        vpmulld %ymm10, %ymm8, %ymm8
        vmovshdup %ymm2, %ymm2
        vpblendd $0xaa, %ymm11, %ymm2, %ymm2
        vpbroadcastd 24(%rsi), %ymm11
        vpmulld %ymm11, %ymm6, %ymm6
        vpbroadcastd 32(%rsi), %ymm11
        vpmulld %ymm10, %ymm2, %ymm2
        vpmulld %ymm11, %ymm12, %ymm11
        vpbroadcastd 16(%rsi), %ymm12
        vpmulld %ymm12, %ymm5, %ymm5
        vpbroadcastd 40(%rsi), %ymm12
        vpmulld %ymm12, %ymm14, %ymm12
        vpbroadcastd 4(%rsi), %ymm14
        vpaddd %ymm4, %ymm13, %ymm4
        vpsubd %ymm1, %ymm0, %ymm13
        vpsubd %ymm2, %ymm6, %ymm2
        vpbroadcastd 12(%rsi), %ymm6
        vpsubd %ymm7, %ymm11, %ymm7
        vpsubd %ymm4, %ymm9, %ymm11
        vpsubd %ymm8, %ymm5, %ymm5
        vpmuldq %ymm6, %ymm13, %ymm8
        vpsubd %ymm3, %ymm12, %ymm3
        vpsubd %ymm3, %ymm7, %ymm12
        vmovshdup %ymm8, %ymm8
        vpaddd %ymm3, %ymm7, %ymm3
        vmovshdup %ymm11, %ymm7
        vpmuldq %ymm14, %ymm7, %ymm7
        vmovdqa %ymm3, 160(%rdi,%rax)
        vpsubd %ymm2, %ymm5, %ymm3
        vpaddd %ymm4, %ymm9, %ymm4
        vpmuldq %ymm14, %ymm3, %ymm9
        vmovshdup %ymm9, %ymm9
        vmovdqa %ymm4, 0(%rdi,%rax)
        vmovshdup %ymm3, %ymm4
        vpmuldq %ymm14, %ymm4, %ymm4
        vpmuldq %ymm14, %ymm11, %ymm14
        vpblendd $0xaa, %ymm4, %ymm9, %ymm4
        vpmuldq %ymm6, %ymm12, %ymm9
        vpmulld %ymm10, %ymm4, %ymm4
        vmovshdup %ymm14, %ymm14
        vpblendd $0xaa, %ymm7, %ymm14, %ymm7
        vmovshdup %ymm12, %ymm14
        vpmuldq %ymm6, %ymm14, %ymm14
        vpmulld %ymm10, %ymm7, %ymm7
        vmovshdup %ymm9, %ymm9
        vpblendd $0xaa, %ymm14, %ymm9, %ymm9
        vmovshdup %ymm13, %ymm14
        vpmuldq %ymm6, %ymm14, %ymm6
        vpbroadcastd 0(%rsi), %ymm14
        vpmulld %ymm10, %ymm9, %ymm9
        vpmulld %ymm14, %ymm3, %ymm3
        vpmulld %ymm14, %ymm11, %ymm11
        vpbroadcastd 8(%rsi), %ymm14
        vpmulld %ymm14, %ymm13, %ymm13
        vpblendd $0xaa, %ymm6, %ymm8, %ymm6
        vpmulld %ymm14, %ymm12, %ymm12
        vpmulld %ymm10, %ymm6, %ymm6
        vpaddd %ymm1, %ymm0, %ymm0
        vpaddd %ymm2, %ymm5, %ymm2
        vmovdqa %ymm0, 128(%rdi,%rax)
        vmovdqa %ymm2, 32(%rdi,%rax)
        vpsubd %ymm4, %ymm3, %ymm3
        vmovdqa %ymm3, 96(%rdi,%rax)
        vpsubd %ymm7, %ymm11, %ymm7
        vmovdqa %ymm7, 64(%rdi,%rax)
        vpsubd %ymm6, %ymm13, %ymm6
        vmovdqa %ymm6, 192(%rdi,%rax)
        vpsubd %ymm9, %ymm12, %ymm9
        vmovdqa %ymm9, 224(%rdi,%rax)
        addq $512, %rsi
        addq $256, %rax
        cmpq $1024, %rax
        jne Lpq_inverse_tiles
        subq $2112, %rsi
        movl $8380417, %edx
        vmovd %edx, %xmm15
        vpbroadcastd %xmm15, %ymm15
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
        /* Layer 2, distance 32. */
        vpbroadcastd 24(%rsi), %ymm8
        vpbroadcastd 28(%rsi), %ymm9
        vpsubd %ymm1, %ymm0, %ymm11
        vpaddd %ymm1, %ymm0, %ymm0
        vmovshdup %ymm11, %ymm12
        vpmuldq %ymm9, %ymm11, %ymm13
        vpmuldq %ymm9, %ymm12, %ymm12
        vpmulld %ymm8, %ymm11, %ymm14
        vmovshdup %ymm13, %ymm13
        vpblendd $0xaa, %ymm12, %ymm13, %ymm13
        vpmulld %ymm15, %ymm13, %ymm13
        vpsubd %ymm13, %ymm14, %ymm1
        vpbroadcastd 32(%rsi), %ymm8
        vpbroadcastd 36(%rsi), %ymm9
        vpsubd %ymm3, %ymm2, %ymm11
        vpaddd %ymm3, %ymm2, %ymm2
        vmovshdup %ymm11, %ymm12
        vpmuldq %ymm9, %ymm11, %ymm13
        vpmuldq %ymm9, %ymm12, %ymm12
        vpmulld %ymm8, %ymm11, %ymm14
        vmovshdup %ymm13, %ymm13
        vpblendd $0xaa, %ymm12, %ymm13, %ymm13
        vpmulld %ymm15, %ymm13, %ymm13
        vpsubd %ymm13, %ymm14, %ymm3
        vpbroadcastd 40(%rsi), %ymm8
        vpbroadcastd 44(%rsi), %ymm9
        vpsubd %ymm5, %ymm4, %ymm11
        vpaddd %ymm5, %ymm4, %ymm4
        vmovshdup %ymm11, %ymm12
        vpmuldq %ymm9, %ymm11, %ymm13
        vpmuldq %ymm9, %ymm12, %ymm12
        vpmulld %ymm8, %ymm11, %ymm14
        vmovshdup %ymm13, %ymm13
        vpblendd $0xaa, %ymm12, %ymm13, %ymm13
        vpmulld %ymm15, %ymm13, %ymm13
        vpsubd %ymm13, %ymm14, %ymm5
        vpbroadcastd 48(%rsi), %ymm8
        vpbroadcastd 52(%rsi), %ymm9
        vpsubd %ymm7, %ymm6, %ymm11
        vpaddd %ymm7, %ymm6, %ymm6
        vmovshdup %ymm11, %ymm12
        vpmuldq %ymm9, %ymm11, %ymm13
        vpmuldq %ymm9, %ymm12, %ymm12
        vpmulld %ymm8, %ymm11, %ymm14
        vmovshdup %ymm13, %ymm13
        vpblendd $0xaa, %ymm12, %ymm13, %ymm13
        vpmulld %ymm15, %ymm13, %ymm13
        vpsubd %ymm13, %ymm14, %ymm7
        /* Layer 1, distance 64. */
        vpbroadcastd 8(%rsi), %ymm8
        vpbroadcastd 12(%rsi), %ymm9
        vpsubd %ymm2, %ymm0, %ymm11
        vpaddd %ymm2, %ymm0, %ymm0
        vmovshdup %ymm11, %ymm12
        vpmuldq %ymm9, %ymm11, %ymm13
        vpmuldq %ymm9, %ymm12, %ymm12
        vpmulld %ymm8, %ymm11, %ymm14
        vmovshdup %ymm13, %ymm13
        vpblendd $0xaa, %ymm12, %ymm13, %ymm13
        vpmulld %ymm15, %ymm13, %ymm13
        vpsubd %ymm13, %ymm14, %ymm2
        vpsubd %ymm3, %ymm1, %ymm11
        vpaddd %ymm3, %ymm1, %ymm1
        vmovshdup %ymm11, %ymm12
        vpmuldq %ymm9, %ymm11, %ymm13
        vpmuldq %ymm9, %ymm12, %ymm12
        vpmulld %ymm8, %ymm11, %ymm14
        vmovshdup %ymm13, %ymm13
        vpblendd $0xaa, %ymm12, %ymm13, %ymm13
        vpmulld %ymm15, %ymm13, %ymm13
        vpsubd %ymm13, %ymm14, %ymm3
        vpbroadcastd 16(%rsi), %ymm8
        vpbroadcastd 20(%rsi), %ymm9
        vpsubd %ymm6, %ymm4, %ymm11
        vpaddd %ymm6, %ymm4, %ymm4
        vmovshdup %ymm11, %ymm12
        vpmuldq %ymm9, %ymm11, %ymm13
        vpmuldq %ymm9, %ymm12, %ymm12
        vpmulld %ymm8, %ymm11, %ymm14
        vmovshdup %ymm13, %ymm13
        vpblendd $0xaa, %ymm12, %ymm13, %ymm13
        vpmulld %ymm15, %ymm13, %ymm13
        vpsubd %ymm13, %ymm14, %ymm6
        vpsubd %ymm7, %ymm5, %ymm11
        vpaddd %ymm7, %ymm5, %ymm5
        vmovshdup %ymm11, %ymm12
        vpmuldq %ymm9, %ymm11, %ymm13
        vpmuldq %ymm9, %ymm12, %ymm12
        vpmulld %ymm8, %ymm11, %ymm14
        vmovshdup %ymm13, %ymm13
        vpblendd $0xaa, %ymm12, %ymm13, %ymm13
        vpmulld %ymm15, %ymm13, %ymm13
        vpsubd %ymm13, %ymm14, %ymm7
        /* Layer 0, distance 128. */
        vpbroadcastd 0(%rsi), %ymm8
        vpbroadcastd 4(%rsi), %ymm9
        vpsubd %ymm4, %ymm0, %ymm11
        vpaddd %ymm4, %ymm0, %ymm0
        vmovshdup %ymm11, %ymm12
        vpmuldq %ymm9, %ymm11, %ymm13
        vpmuldq %ymm9, %ymm12, %ymm12
        vpmulld %ymm8, %ymm11, %ymm14
        vmovshdup %ymm13, %ymm13
        vpblendd $0xaa, %ymm12, %ymm13, %ymm13
        vpmulld %ymm15, %ymm13, %ymm13
        vpsubd %ymm13, %ymm14, %ymm4
        vpsubd %ymm5, %ymm1, %ymm11
        vpaddd %ymm5, %ymm1, %ymm1
        vmovshdup %ymm11, %ymm12
        vpmuldq %ymm9, %ymm11, %ymm13
        vpmuldq %ymm9, %ymm12, %ymm12
        vpmulld %ymm8, %ymm11, %ymm14
        vmovshdup %ymm13, %ymm13
        vpblendd $0xaa, %ymm12, %ymm13, %ymm13
        vpmulld %ymm15, %ymm13, %ymm13
        vpsubd %ymm13, %ymm14, %ymm5
        vpsubd %ymm6, %ymm2, %ymm11
        vpaddd %ymm6, %ymm2, %ymm2
        vmovshdup %ymm11, %ymm12
        vpmuldq %ymm9, %ymm11, %ymm13
        vpmuldq %ymm9, %ymm12, %ymm12
        vpmulld %ymm8, %ymm11, %ymm14
        vmovshdup %ymm13, %ymm13
        vpblendd $0xaa, %ymm12, %ymm13, %ymm13
        vpmulld %ymm15, %ymm13, %ymm13
        vpsubd %ymm13, %ymm14, %ymm6
        vpsubd %ymm7, %ymm3, %ymm11
        vpaddd %ymm7, %ymm3, %ymm3
        vmovshdup %ymm11, %ymm12
        vpmuldq %ymm9, %ymm11, %ymm13
        vpmuldq %ymm9, %ymm12, %ymm12
        vpmulld %ymm8, %ymm11, %ymm14
        vmovshdup %ymm13, %ymm13
        vpblendd $0xaa, %ymm12, %ymm13, %ymm13
        vpmulld %ymm15, %ymm13, %ymm13
        vpsubd %ymm13, %ymm14, %ymm7
        vpbroadcastd 56(%rsi), %ymm8
        vpbroadcastd 60(%rsi), %ymm9
        vmovshdup %ymm0, %ymm12
        vpmuldq %ymm9, %ymm0, %ymm13
        vpmuldq %ymm9, %ymm12, %ymm12
        vpmulld %ymm8, %ymm0, %ymm14
        vmovshdup %ymm13, %ymm13
        vpblendd $0xaa, %ymm12, %ymm13, %ymm13
        vpmulld %ymm15, %ymm13, %ymm13
        vpsubd %ymm13, %ymm14, %ymm0
        vmovshdup %ymm1, %ymm12
        vpmuldq %ymm9, %ymm1, %ymm13
        vpmuldq %ymm9, %ymm12, %ymm12
        vpmulld %ymm8, %ymm1, %ymm14
        vmovshdup %ymm13, %ymm13
        vpblendd $0xaa, %ymm12, %ymm13, %ymm13
        vpmulld %ymm15, %ymm13, %ymm13
        vpsubd %ymm13, %ymm14, %ymm1
        vmovshdup %ymm2, %ymm12
        vpmuldq %ymm9, %ymm2, %ymm13
        vpmuldq %ymm9, %ymm12, %ymm12
        vpmulld %ymm8, %ymm2, %ymm14
        vmovshdup %ymm13, %ymm13
        vpblendd $0xaa, %ymm12, %ymm13, %ymm13
        vpmulld %ymm15, %ymm13, %ymm13
        vpsubd %ymm13, %ymm14, %ymm2
        vmovshdup %ymm3, %ymm12
        vpmuldq %ymm9, %ymm3, %ymm13
        vpmuldq %ymm9, %ymm12, %ymm12
        vpmulld %ymm8, %ymm3, %ymm14
        vmovshdup %ymm13, %ymm13
        vpblendd $0xaa, %ymm12, %ymm13, %ymm13
        vpmulld %ymm15, %ymm13, %ymm13
        vpsubd %ymm13, %ymm14, %ymm3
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
        jne Lpq_inverse_wide
        vzeroupper
        retq
        .cfi_endproc

MLD_ASM_FN_SIZE(pq_inverse)
#if defined(__ELF__)
.section .note.GNU-stack,"",%progbits
#endif
