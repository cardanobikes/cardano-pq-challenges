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
        vmovdqa 224(%rdi,%rax), %ymm0
        vmovdqa 128(%rdi,%rax), %ymm1
        vmovdqa 96(%rdi,%rax), %ymm2
        vmovdqa 192(%rdi,%rax), %ymm3
        vmovdqa 160(%rdi,%rax), %ymm4
        vmovdqa 32(%rdi,%rax), %ymm5
        vmovdqa 64(%rdi,%rax), %ymm6
        vmovdqa 0(%rdi,%rax), %ymm7
        vmovdqa 416(%rsi), %ymm8
        vmovdqa 352(%rsi), %ymm9
        vmovshdup %ymm8, %ymm10
        vmovdqa 480(%rsi), %ymm11
        vpunpckldq %ymm5, %ymm7, %ymm12
        vpunpckhdq %ymm0, %ymm3, %ymm13
        vpunpckldq %ymm0, %ymm3, %ymm0
        vpunpckhdq %ymm5, %ymm7, %ymm5
        vmovdqa 288(%rsi), %ymm3
        vmovshdup %ymm3, %ymm7
        movl $8380417, %edx
        vpunpckldq %ymm2, %ymm6, %ymm14
        vpunpckhdq %ymm2, %ymm6, %ymm2
        vpunpckldq %ymm4, %ymm1, %ymm6
        vpunpckhdq %ymm4, %ymm1, %ymm1
        vpunpcklqdq %ymm14, %ymm12, %ymm4
        vpunpckhqdq %ymm14, %ymm12, %ymm12
        vpunpcklqdq %ymm2, %ymm5, %ymm14
        vpunpckhqdq %ymm2, %ymm5, %ymm2
        vpunpcklqdq %ymm0, %ymm6, %ymm5
        vpunpckhqdq %ymm0, %ymm6, %ymm0
        vpunpcklqdq %ymm13, %ymm1, %ymm6
        vpunpckhqdq %ymm13, %ymm1, %ymm1
        vperm2i128 $0x20, %ymm5, %ymm4, %ymm13
        vperm2i128 $0x31, %ymm5, %ymm4, %ymm4
        vperm2i128 $0x20, %ymm0, %ymm12, %ymm5
        vperm2i128 $0x31, %ymm0, %ymm12, %ymm0
        vperm2i128 $0x20, %ymm6, %ymm14, %ymm12
        vperm2i128 $0x31, %ymm6, %ymm14, %ymm6
        vperm2i128 $0x20, %ymm1, %ymm2, %ymm14
        vperm2i128 $0x31, %ymm1, %ymm2, %ymm1
        vmovd %edx, %xmm2
        vpbroadcastd %xmm2, %ymm2
        vpsubd %ymm5, %ymm13, %ymm15
        vpmuldq %ymm3, %ymm15, %ymm3
        vmovshdup %ymm3, %ymm3
        vpaddd %ymm5, %ymm13, %ymm5
        vmovshdup %ymm15, %ymm13
        vpmuldq %ymm7, %ymm13, %ymm7
        vpmulld 256(%rsi), %ymm15, %ymm15
        vpblendd $0xaa, %ymm7, %ymm3, %ymm3
        vpmulld %ymm2, %ymm3, %ymm3
        vpsubd %ymm3, %ymm15, %ymm3
        vpsubd %ymm14, %ymm12, %ymm7
        vpaddd %ymm14, %ymm12, %ymm12
        vpmuldq %ymm9, %ymm7, %ymm13
        vmovshdup %ymm9, %ymm9
        vmovshdup %ymm13, %ymm13
        vmovshdup %ymm7, %ymm14
        vpmuldq %ymm9, %ymm14, %ymm9
        vpmulld 320(%rsi), %ymm7, %ymm7
        vpblendd $0xaa, %ymm9, %ymm13, %ymm9
        vpsubd %ymm1, %ymm6, %ymm13
        vpmulld %ymm2, %ymm9, %ymm9
        vpaddd %ymm1, %ymm6, %ymm1
        vpmuldq %ymm11, %ymm13, %ymm6
        vmovshdup %ymm11, %ymm11
        vmovshdup %ymm6, %ymm6
        vpsubd %ymm9, %ymm7, %ymm7
        vmovshdup %ymm13, %ymm9
        vpmulld 448(%rsi), %ymm13, %ymm13
        vpmuldq %ymm11, %ymm9, %ymm9
        vpsubd %ymm0, %ymm4, %ymm11
        vpmuldq %ymm8, %ymm11, %ymm8
        vmovshdup %ymm8, %ymm8
        vpblendd $0xaa, %ymm9, %ymm6, %ymm6
        vmovshdup %ymm11, %ymm9
        vpmuldq %ymm10, %ymm9, %ymm9
        vpmulld %ymm2, %ymm6, %ymm6
        vpmulld 384(%rsi), %ymm11, %ymm11
        vpblendd $0xaa, %ymm9, %ymm8, %ymm8
        vpmulld %ymm2, %ymm8, %ymm8
        vpsubd %ymm7, %ymm3, %ymm9
        vpsubd %ymm12, %ymm5, %ymm10
        vpaddd %ymm0, %ymm4, %ymm0
        vpsubd %ymm1, %ymm0, %ymm4
        vpsubd %ymm6, %ymm13, %ymm6
        vmovshdup %ymm9, %ymm13
        vpsubd %ymm8, %ymm11, %ymm8
        vpsubd %ymm6, %ymm8, %ymm11
        vpaddd %ymm7, %ymm3, %ymm3
        vmovshdup %ymm10, %ymm7
        vpaddd %ymm12, %ymm5, %ymm5
        vmovdqa 160(%rsi), %ymm12
        vpaddd %ymm6, %ymm8, %ymm6
        vmovshdup %ymm12, %ymm8
        vpmuldq %ymm8, %ymm7, %ymm7
        vpmuldq %ymm8, %ymm13, %ymm8
        vpmuldq %ymm12, %ymm9, %ymm13
        vpmuldq %ymm12, %ymm10, %ymm12
        vpmulld 128(%rsi), %ymm10, %ymm10
        vmovshdup %ymm12, %ymm12
        vpmulld 128(%rsi), %ymm9, %ymm9
        vpblendd $0xaa, %ymm7, %ymm12, %ymm7
        vmovdqa 224(%rsi), %ymm12
        vpmulld %ymm2, %ymm7, %ymm7
        vmovshdup %ymm13, %ymm13
        vpblendd $0xaa, %ymm8, %ymm13, %ymm8
        vmovshdup %ymm12, %ymm13
        vpmulld %ymm2, %ymm8, %ymm8
        vpaddd %ymm1, %ymm0, %ymm0
        vpmuldq %ymm12, %ymm4, %ymm1
        vpmuldq %ymm12, %ymm11, %ymm12
        vmovshdup %ymm12, %ymm12
        vmovshdup %ymm1, %ymm1
        vpsubd %ymm7, %ymm10, %ymm7
        vmovshdup %ymm11, %ymm10
        vpmuldq %ymm13, %ymm10, %ymm10
        vpmulld 192(%rsi), %ymm11, %ymm11
        vpblendd $0xaa, %ymm10, %ymm12, %ymm10
        vmovshdup %ymm4, %ymm12
        vpmuldq %ymm13, %ymm12, %ymm12
        vpmulld %ymm2, %ymm10, %ymm10
        vpmulld 192(%rsi), %ymm4, %ymm4
        vpblendd $0xaa, %ymm12, %ymm1, %ymm1
        vpmulld %ymm2, %ymm1, %ymm1
        vpsubd %ymm0, %ymm5, %ymm12
        vmovdqa 96(%rsi), %ymm13
        vpsubd %ymm8, %ymm9, %ymm8
        vmovshdup %ymm13, %ymm9
        vpsubd %ymm10, %ymm11, %ymm10
        vpsubd %ymm10, %ymm8, %ymm11
        vpsubd %ymm1, %ymm4, %ymm1
        vpsubd %ymm1, %ymm7, %ymm4
        vpaddd %ymm10, %ymm8, %ymm8
        vmovshdup %ymm11, %ymm10
        vpmuldq %ymm9, %ymm10, %ymm10
        vpaddd %ymm0, %ymm5, %ymm0
        vpsubd %ymm6, %ymm3, %ymm5
        vpaddd %ymm1, %ymm7, %ymm1
        vpmuldq %ymm13, %ymm5, %ymm7
        vmovshdup %ymm7, %ymm7
        vpaddd %ymm6, %ymm3, %ymm3
        vmovshdup %ymm12, %ymm6
        vpmuldq %ymm9, %ymm6, %ymm6
        movl $8380417, %edx
        vpmuldq %ymm13, %ymm12, %ymm14
        vpmulld 64(%rsi), %ymm12, %ymm12
        vmovshdup %ymm14, %ymm14
        vpblendd $0xaa, %ymm6, %ymm14, %ymm6
        vpmulld %ymm2, %ymm6, %ymm6
        vpsubd %ymm6, %ymm12, %ymm6
        vmovshdup %ymm4, %ymm12
        vpmuldq %ymm9, %ymm12, %ymm12
        vmovshdup %ymm5, %ymm14
        vpmuldq %ymm9, %ymm14, %ymm9
        vpmulld 64(%rsi), %ymm5, %ymm5
        vpblendd $0xaa, %ymm9, %ymm7, %ymm7
        vpmuldq %ymm13, %ymm11, %ymm9
        vpmuldq %ymm13, %ymm4, %ymm13
        vpmulld 64(%rsi), %ymm4, %ymm4
        vpmulld 64(%rsi), %ymm11, %ymm11
        vpmulld %ymm2, %ymm7, %ymm7
        vmovshdup %ymm13, %ymm13
        vpblendd $0xaa, %ymm12, %ymm13, %ymm12
        vpmulld %ymm2, %ymm12, %ymm12
        vmovshdup %ymm9, %ymm9
        vpblendd $0xaa, %ymm10, %ymm9, %ymm9
        vpmulld %ymm2, %ymm9, %ymm2
        vpunpckldq %ymm8, %ymm1, %ymm9
        vpunpckldq %ymm3, %ymm0, %ymm10
        vpunpckhqdq %ymm9, %ymm10, %ymm13
        vpunpcklqdq %ymm9, %ymm10, %ymm9
        vpunpckhdq %ymm8, %ymm1, %ymm1
        vpbroadcastd 20(%rsi), %ymm8
        vpunpckhdq %ymm3, %ymm0, %ymm0
        vpunpcklqdq %ymm1, %ymm0, %ymm3
        vpunpckhqdq %ymm1, %ymm0, %ymm0
        vpsubd %ymm7, %ymm5, %ymm5
        vpunpckldq %ymm5, %ymm6, %ymm1
        vpunpckhdq %ymm5, %ymm6, %ymm5
        vpsubd %ymm2, %ymm11, %ymm2
        vpsubd %ymm12, %ymm4, %ymm4
        vpunpckhdq %ymm2, %ymm4, %ymm6
        vpunpckldq %ymm2, %ymm4, %ymm2
        vpunpcklqdq %ymm2, %ymm1, %ymm4
        vperm2i128 $0x31, %ymm4, %ymm9, %ymm7
        vpunpckhqdq %ymm6, %ymm5, %ymm10
        vperm2i128 $0x31, %ymm10, %ymm0, %ymm11
        vperm2i128 $0x20, %ymm4, %ymm9, %ymm4
        vpunpckhqdq %ymm2, %ymm1, %ymm1
        vperm2i128 $0x31, %ymm1, %ymm13, %ymm2
        vpsubd %ymm2, %ymm7, %ymm9
        vpunpcklqdq %ymm6, %ymm5, %ymm5
        vperm2i128 $0x31, %ymm5, %ymm3, %ymm6
        vpsubd %ymm11, %ymm6, %ymm12
        vperm2i128 $0x20, %ymm10, %ymm0, %ymm0
        vpbroadcastd 44(%rsi), %ymm10
        vperm2i128 $0x20, %ymm1, %ymm13, %ymm1
        vpsubd %ymm1, %ymm4, %ymm13
        vperm2i128 $0x20, %ymm5, %ymm3, %ymm3
        vpmuldq %ymm8, %ymm13, %ymm5
        vmovshdup %ymm5, %ymm5
        vpaddd %ymm11, %ymm6, %ymm6
        vpsubd %ymm0, %ymm3, %ymm11
        vpaddd %ymm0, %ymm3, %ymm0
        vmovshdup %ymm11, %ymm3
        vpaddd %ymm1, %ymm4, %ymm1
        vpbroadcastd 36(%rsi), %ymm4
        vpaddd %ymm2, %ymm7, %ymm2
        vmovshdup %ymm12, %ymm7
        vpmuldq %ymm10, %ymm7, %ymm7
        vpmuldq %ymm10, %ymm12, %ymm10
        vmovshdup %ymm10, %ymm10
        vpblendd $0xaa, %ymm7, %ymm10, %ymm7
        vmovshdup %ymm13, %ymm10
        vpmuldq %ymm8, %ymm10, %ymm8
        vpmuldq %ymm4, %ymm9, %ymm10
        vpblendd $0xaa, %ymm8, %ymm5, %ymm5
        vpbroadcastd 28(%rsi), %ymm8
        vpmuldq %ymm8, %ymm3, %ymm3
        vpmuldq %ymm8, %ymm11, %ymm8
        vmovshdup %ymm10, %ymm10
        vmovshdup %ymm8, %ymm8
        vpblendd $0xaa, %ymm3, %ymm8, %ymm3
        vmovshdup %ymm9, %ymm8
        vpmuldq %ymm4, %ymm8, %ymm4
        vmovd %edx, %xmm8
        vpbroadcastd %xmm8, %ymm8
        vpmulld %ymm8, %ymm7, %ymm7
        vpmulld %ymm8, %ymm3, %ymm3
        vpmulld %ymm8, %ymm5, %ymm5
        vpblendd $0xaa, %ymm4, %ymm10, %ymm4
        vpbroadcastd 16(%rsi), %ymm10
        vpmulld %ymm10, %ymm13, %ymm10
        vpbroadcastd 32(%rsi), %ymm13
        vpmulld %ymm13, %ymm9, %ymm9
        vpbroadcastd 24(%rsi), %ymm13
        vpmulld %ymm13, %ymm11, %ymm11
        vpmulld %ymm8, %ymm4, %ymm4
        vpbroadcastd 40(%rsi), %ymm13
        vpmulld %ymm13, %ymm12, %ymm12
        vpbroadcastd 4(%rsi), %ymm13
        vpsubd %ymm5, %ymm10, %ymm5
        vpsubd %ymm6, %ymm2, %ymm10
        vpsubd %ymm7, %ymm12, %ymm7
        vpsubd %ymm0, %ymm1, %ymm12
        vpsubd %ymm4, %ymm9, %ymm4
        vpsubd %ymm7, %ymm4, %ymm9
        vpsubd %ymm3, %ymm11, %ymm3
        vpmuldq %ymm13, %ymm12, %ymm11
        vmovshdup %ymm11, %ymm11
        vpaddd %ymm6, %ymm2, %ymm2
        vmovshdup %ymm9, %ymm6
        vmovdqa %ymm2, 128(%rdi,%rax)
        vmovshdup %ymm12, %ymm2
        vpmuldq %ymm13, %ymm2, %ymm2
        vpblendd $0xaa, %ymm2, %ymm11, %ymm2
        vpbroadcastd 12(%rsi), %ymm11
        vpmuldq %ymm11, %ymm6, %ymm6
        vpmulld %ymm8, %ymm2, %ymm2
        vpaddd %ymm0, %ymm1, %ymm0
        vpmuldq %ymm11, %ymm9, %ymm1
        vmovshdup %ymm1, %ymm1
        vpblendd $0xaa, %ymm6, %ymm1, %ymm1
        vmovshdup %ymm10, %ymm6
        vpmuldq %ymm11, %ymm6, %ymm6
        vpmuldq %ymm11, %ymm10, %ymm11
        vmovshdup %ymm11, %ymm11
        vpblendd $0xaa, %ymm6, %ymm11, %ymm6
        vpsubd %ymm3, %ymm5, %ymm11
        vpmulld %ymm8, %ymm6, %ymm6
        vpmulld %ymm8, %ymm1, %ymm1
        vpaddd %ymm3, %ymm5, %ymm3
        vpmuldq %ymm13, %ymm11, %ymm5
        vmovshdup %ymm5, %ymm5
        vmovdqa %ymm3, 32(%rdi,%rax)
        vmovshdup %ymm11, %ymm3
        vpmuldq %ymm13, %ymm3, %ymm3
        vpbroadcastd 0(%rsi), %ymm13
        vpmulld %ymm13, %ymm12, %ymm12
        vpmulld %ymm13, %ymm11, %ymm11
        vpbroadcastd 8(%rsi), %ymm13
        vpmulld %ymm13, %ymm9, %ymm9
        vpblendd $0xaa, %ymm3, %ymm5, %ymm3
        vpmulld %ymm13, %ymm10, %ymm10
        vpmulld %ymm8, %ymm3, %ymm3
        vmovdqa %ymm0, 0(%rdi,%rax)
        vpaddd %ymm7, %ymm4, %ymm4
        vmovdqa %ymm4, 160(%rdi,%rax)
        vpsubd %ymm1, %ymm9, %ymm1
        vmovdqa %ymm1, 224(%rdi,%rax)
        vpsubd %ymm6, %ymm10, %ymm6
        vmovdqa %ymm6, 192(%rdi,%rax)
        vpsubd %ymm3, %ymm11, %ymm3
        vmovdqa %ymm3, 96(%rdi,%rax)
        vpsubd %ymm2, %ymm12, %ymm2
        vmovdqa %ymm2, 64(%rdi,%rax)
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
