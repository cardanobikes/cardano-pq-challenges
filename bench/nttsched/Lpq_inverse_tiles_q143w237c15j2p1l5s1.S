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
        vmovdqa 0(%rdi,%rax), %ymm0
        vmovdqa 32(%rdi,%rax), %ymm1
        vmovdqa 160(%rdi,%rax), %ymm2
        vmovdqa 224(%rdi,%rax), %ymm3
        vmovdqa 192(%rdi,%rax), %ymm4
        vmovdqa 128(%rdi,%rax), %ymm5
        vmovdqa 96(%rdi,%rax), %ymm6
        vmovdqa 64(%rdi,%rax), %ymm7
        vmovdqa 480(%rsi), %ymm8
        vmovdqa 352(%rsi), %ymm9
        vmovdqa 416(%rsi), %ymm10
        vpunpckldq %ymm1, %ymm0, %ymm11
        vpunpckhdq %ymm1, %ymm0, %ymm0
        vpunpckhdq %ymm2, %ymm5, %ymm1
        vpunpckldq %ymm3, %ymm4, %ymm12
        vpunpckldq %ymm2, %ymm5, %ymm2
        vpunpcklqdq %ymm12, %ymm2, %ymm5
        vpunpckldq %ymm6, %ymm7, %ymm13
        vpunpckhqdq %ymm13, %ymm11, %ymm14
        vpunpcklqdq %ymm13, %ymm11, %ymm11
        vpunpckhdq %ymm3, %ymm4, %ymm3
        vpunpcklqdq %ymm3, %ymm1, %ymm4
        vpunpckhqdq %ymm3, %ymm1, %ymm1
        vperm2i128 $0x31, %ymm5, %ymm11, %ymm3
        vpunpckhdq %ymm6, %ymm7, %ymm6
        vpunpckhqdq %ymm12, %ymm2, %ymm2
        vpunpckhqdq %ymm6, %ymm0, %ymm7
        vperm2i128 $0x31, %ymm1, %ymm7, %ymm12
        vperm2i128 $0x20, %ymm2, %ymm14, %ymm13
        vpunpcklqdq %ymm6, %ymm0, %ymm0
        vperm2i128 $0x20, %ymm4, %ymm0, %ymm6
        vperm2i128 $0x31, %ymm4, %ymm0, %ymm0
        vperm2i128 $0x31, %ymm2, %ymm14, %ymm2
        vperm2i128 $0x20, %ymm1, %ymm7, %ymm1
        vperm2i128 $0x20, %ymm5, %ymm11, %ymm5
        vpsubd %ymm2, %ymm3, %ymm4
        vpsubd %ymm13, %ymm5, %ymm7
        vmovshdup %ymm4, %ymm11
        vmovshdup %ymm10, %ymm14
        vpmuldq %ymm14, %ymm11, %ymm11
        vmovdqa 288(%rsi), %ymm14
        vpmuldq %ymm10, %ymm4, %ymm10
        movl $8380417, %edx
        vpmulld 384(%rsi), %ymm4, %ymm4
        vmovshdup %ymm10, %ymm10
        vpblendd $0xaa, %ymm11, %ymm10, %ymm10
        vmovshdup %ymm14, %ymm11
        vpmuldq %ymm14, %ymm7, %ymm14
        vmovshdup %ymm14, %ymm14
        vpaddd %ymm2, %ymm3, %ymm2
        vpsubd %ymm12, %ymm0, %ymm3
        vpaddd %ymm12, %ymm0, %ymm0
        vpmuldq %ymm8, %ymm3, %ymm12
        vmovshdup %ymm8, %ymm8
        vmovshdup %ymm12, %ymm12
        vpaddd %ymm13, %ymm5, %ymm5
        vmovshdup %ymm9, %ymm13
        vmovd %edx, %xmm15
        vpbroadcastd %xmm15, %ymm15
        vpmulld %ymm15, %ymm10, %ymm10
        vpsubd %ymm10, %ymm4, %ymm4
        movl $8380417, %edx
        vmovshdup %ymm7, %ymm10
        vpmuldq %ymm11, %ymm10, %ymm10
        vpmulld 256(%rsi), %ymm7, %ymm7
        vpblendd $0xaa, %ymm10, %ymm14, %ymm10
        vpsubd %ymm1, %ymm6, %ymm11
        vpmuldq %ymm9, %ymm11, %ymm9
        vpmulld %ymm15, %ymm10, %ymm10
        vmovshdup %ymm9, %ymm9
        vpaddd %ymm1, %ymm6, %ymm1
        vmovshdup %ymm3, %ymm6
        vpmuldq %ymm8, %ymm6, %ymm6
        vmovshdup %ymm11, %ymm8
        vpmuldq %ymm13, %ymm8, %ymm8
        vpmulld 448(%rsi), %ymm3, %ymm3
        vpmulld 320(%rsi), %ymm11, %ymm11
        vpblendd $0xaa, %ymm8, %ymm9, %ymm8
        vpmulld %ymm15, %ymm8, %ymm8
        vpblendd $0xaa, %ymm6, %ymm12, %ymm6
        vpmulld %ymm15, %ymm6, %ymm6
        vmovdqa 224(%rsi), %ymm9
        vmovdqa 160(%rsi), %ymm12
        vpsubd %ymm0, %ymm2, %ymm13
        vpsubd %ymm10, %ymm7, %ymm7
        vmovshdup %ymm9, %ymm10
        vpsubd %ymm6, %ymm3, %ymm3
        vpsubd %ymm3, %ymm4, %ymm6
        vpsubd %ymm8, %ymm11, %ymm8
        vmovshdup %ymm13, %ymm11
        vpmuldq %ymm10, %ymm11, %ymm11
        vpaddd %ymm0, %ymm2, %ymm0
        vpsubd %ymm8, %ymm7, %ymm2
        vpaddd %ymm8, %ymm7, %ymm7
        vpmuldq %ymm9, %ymm13, %ymm8
        vpmuldq %ymm9, %ymm6, %ymm9
        vpmulld 192(%rsi), %ymm13, %ymm13
        vmovshdup %ymm8, %ymm8
        vmovshdup %ymm9, %ymm9
        vpblendd $0xaa, %ymm11, %ymm8, %ymm8
        vmovshdup %ymm6, %ymm11
        vpmuldq %ymm10, %ymm11, %ymm10
        vpsubd %ymm1, %ymm5, %ymm11
        vpmulld 192(%rsi), %ymm6, %ymm6
        vpmulld %ymm15, %ymm8, %ymm8
        vpblendd $0xaa, %ymm10, %ymm9, %ymm9
        vpmuldq %ymm12, %ymm11, %ymm10
        vpmulld %ymm15, %ymm9, %ymm9
        vmovshdup %ymm10, %ymm10
        vpaddd %ymm1, %ymm5, %ymm1
        vmovshdup %ymm2, %ymm5
        vpaddd %ymm3, %ymm4, %ymm3
        vmovshdup %ymm12, %ymm4
        vpmuldq %ymm12, %ymm2, %ymm12
        vpmuldq %ymm4, %ymm5, %ymm5
        vpmulld 128(%rsi), %ymm2, %ymm2
        vmovshdup %ymm12, %ymm12
        vpblendd $0xaa, %ymm5, %ymm12, %ymm5
        vmovshdup %ymm11, %ymm12
        vpmuldq %ymm4, %ymm12, %ymm4
        vpmulld 128(%rsi), %ymm11, %ymm11
        vpmulld %ymm15, %ymm5, %ymm5
        vpblendd $0xaa, %ymm4, %ymm10, %ymm4
        vpmulld %ymm15, %ymm4, %ymm4
        vmovdqa 96(%rsi), %ymm10
        vpsubd %ymm3, %ymm7, %ymm12
        vpsubd %ymm9, %ymm6, %ymm6
        vpmuldq %ymm10, %ymm12, %ymm9
        vpsubd %ymm8, %ymm13, %ymm8
        vpsubd %ymm0, %ymm1, %ymm13
        vpsubd %ymm5, %ymm2, %ymm2
        vpsubd %ymm6, %ymm2, %ymm5
        vpsubd %ymm4, %ymm11, %ymm4
        vmovshdup %ymm13, %ymm11
        vmovshdup %ymm9, %ymm9
        vpaddd %ymm0, %ymm1, %ymm0
        vmovshdup %ymm12, %ymm1
        vpmulld 64(%rsi), %ymm12, %ymm12
        vpaddd %ymm3, %ymm7, %ymm3
        vpmuldq %ymm10, %ymm5, %ymm7
        vmovshdup %ymm7, %ymm7
        vpaddd %ymm6, %ymm2, %ymm2
        vpsubd %ymm8, %ymm4, %ymm6
        vpaddd %ymm8, %ymm4, %ymm4
        vmovshdup %ymm6, %ymm8
        vmovshdup %ymm10, %ymm14
        vpmuldq %ymm14, %ymm1, %ymm1
        vpmuldq %ymm14, %ymm8, %ymm8
        vpmuldq %ymm14, %ymm11, %ymm11
        vpblendd $0xaa, %ymm1, %ymm9, %ymm1
        vpmulld %ymm15, %ymm1, %ymm1
        vpsubd %ymm1, %ymm12, %ymm1
        vpmuldq %ymm10, %ymm6, %ymm9
        vpmuldq %ymm10, %ymm13, %ymm10
        vpmulld 64(%rsi), %ymm6, %ymm6
        vpmulld 64(%rsi), %ymm13, %ymm13
        vmovshdup %ymm9, %ymm9
        vpblendd $0xaa, %ymm8, %ymm9, %ymm8
        vmovshdup %ymm5, %ymm9
        vpmuldq %ymm14, %ymm9, %ymm9
        vpmulld %ymm15, %ymm8, %ymm8
        vpmulld 64(%rsi), %ymm5, %ymm5
        vmovshdup %ymm10, %ymm10
        vpblendd $0xaa, %ymm11, %ymm10, %ymm10
        vpmulld %ymm15, %ymm10, %ymm10
        vpblendd $0xaa, %ymm9, %ymm7, %ymm7
        vpmulld %ymm15, %ymm7, %ymm7
        vpunpckldq %ymm2, %ymm4, %ymm9
        vpunpckhdq %ymm3, %ymm0, %ymm11
        vpunpckhdq %ymm2, %ymm4, %ymm2
        vpunpckldq %ymm3, %ymm0, %ymm0
        vpunpcklqdq %ymm2, %ymm11, %ymm3
        vpunpckhqdq %ymm2, %ymm11, %ymm2
        vpunpckhqdq %ymm9, %ymm0, %ymm4
        vpunpcklqdq %ymm9, %ymm0, %ymm0
        vpbroadcastd 28(%rsi), %ymm9
        vpbroadcastd 20(%rsi), %ymm11
        vpbroadcastd 36(%rsi), %ymm12
        vpbroadcastd 44(%rsi), %ymm14
        vpsubd %ymm8, %ymm6, %ymm6
        vpsubd %ymm10, %ymm13, %ymm10
        vpunpckldq %ymm1, %ymm10, %ymm8
        vpunpckhdq %ymm1, %ymm10, %ymm1
        vpsubd %ymm7, %ymm5, %ymm5
        vpunpckhdq %ymm5, %ymm6, %ymm7
        vpunpckhqdq %ymm7, %ymm1, %ymm10
        vpunpckldq %ymm5, %ymm6, %ymm5
        vperm2i128 $0x31, %ymm10, %ymm2, %ymm6
        vperm2i128 $0x20, %ymm10, %ymm2, %ymm2
        vpunpcklqdq %ymm5, %ymm8, %ymm10
        vpunpckhqdq %ymm5, %ymm8, %ymm5
        vpunpcklqdq %ymm7, %ymm1, %ymm1
        vperm2i128 $0x20, %ymm10, %ymm0, %ymm7
        vperm2i128 $0x31, %ymm5, %ymm4, %ymm8
        vperm2i128 $0x31, %ymm10, %ymm0, %ymm0
        vperm2i128 $0x20, %ymm1, %ymm3, %ymm10
        vperm2i128 $0x31, %ymm1, %ymm3, %ymm1
        vperm2i128 $0x20, %ymm5, %ymm4, %ymm4
        vpsubd %ymm6, %ymm1, %ymm3
        vpsubd %ymm8, %ymm0, %ymm5
        vpsubd %ymm2, %ymm10, %ymm13
        vpaddd %ymm2, %ymm10, %ymm2
        vpsubd %ymm4, %ymm7, %ymm10
        vpaddd %ymm6, %ymm1, %ymm1
        vpmuldq %ymm14, %ymm3, %ymm6
        vmovshdup %ymm6, %ymm6
        vpaddd %ymm4, %ymm7, %ymm4
        vmovshdup %ymm5, %ymm7
        vpmuldq %ymm12, %ymm7, %ymm7
        vpmuldq %ymm12, %ymm5, %ymm12
        vmovshdup %ymm12, %ymm12
        vpblendd $0xaa, %ymm7, %ymm12, %ymm7
        vmovshdup %ymm3, %ymm12
        vpmuldq %ymm14, %ymm12, %ymm12
        vmovshdup %ymm10, %ymm14
        vpmuldq %ymm11, %ymm14, %ymm14
        vpmuldq %ymm11, %ymm10, %ymm11
        vpblendd $0xaa, %ymm12, %ymm6, %ymm6
        vmovshdup %ymm13, %ymm12
        vpmuldq %ymm9, %ymm12, %ymm12
        vpmuldq %ymm9, %ymm13, %ymm9
        vmovshdup %ymm11, %ymm11
        vpblendd $0xaa, %ymm14, %ymm11, %ymm11
        vmovd %edx, %xmm14
        vpbroadcastd %xmm14, %ymm14
        vpmulld %ymm14, %ymm7, %ymm7
        vpmulld %ymm14, %ymm11, %ymm11
        vmovshdup %ymm9, %ymm9
        vpblendd $0xaa, %ymm12, %ymm9, %ymm9
        vpbroadcastd 40(%rsi), %ymm12
        vpmulld %ymm14, %ymm6, %ymm6
        vpmulld %ymm14, %ymm9, %ymm9
        vpmulld %ymm12, %ymm3, %ymm3
        vpbroadcastd 24(%rsi), %ymm12
        vpmulld %ymm12, %ymm13, %ymm12
        vpbroadcastd 32(%rsi), %ymm13
        vpmulld %ymm13, %ymm5, %ymm5
        vpbroadcastd 16(%rsi), %ymm13
        vpmulld %ymm13, %ymm10, %ymm10
        vpbroadcastd 12(%rsi), %ymm13
        vpaddd %ymm8, %ymm0, %ymm0
        vpbroadcastd 4(%rsi), %ymm8
        vpsubd %ymm6, %ymm3, %ymm3
        vpsubd %ymm1, %ymm0, %ymm6
        vpsubd %ymm9, %ymm12, %ymm9
        vpsubd %ymm2, %ymm4, %ymm12
        vpsubd %ymm7, %ymm5, %ymm5
        vmovshdup %ymm6, %ymm7
        vpmuldq %ymm13, %ymm7, %ymm7
        vpsubd %ymm11, %ymm10, %ymm10
        vpsubd %ymm3, %ymm5, %ymm11
        vpaddd %ymm1, %ymm0, %ymm0
        vmovshdup %ymm11, %ymm1
        vpmuldq %ymm13, %ymm1, %ymm1
        vpaddd %ymm2, %ymm4, %ymm2
        vmovshdup %ymm12, %ymm4
        vpmuldq %ymm8, %ymm4, %ymm4
        vpaddd %ymm3, %ymm5, %ymm3
        vpsubd %ymm9, %ymm10, %ymm5
        vpaddd %ymm9, %ymm10, %ymm9
        vpmuldq %ymm13, %ymm11, %ymm10
        vpmuldq %ymm13, %ymm6, %ymm13
        vmovshdup %ymm10, %ymm10
        vpblendd $0xaa, %ymm1, %ymm10, %ymm1
        vmovshdup %ymm5, %ymm10
        vpmuldq %ymm8, %ymm10, %ymm10
        vpmulld %ymm14, %ymm1, %ymm1
        vmovshdup %ymm13, %ymm13
        vpblendd $0xaa, %ymm7, %ymm13, %ymm7
        vpmuldq %ymm8, %ymm5, %ymm13
        vpmuldq %ymm8, %ymm12, %ymm8
        vpmulld %ymm14, %ymm7, %ymm7
        vmovshdup %ymm13, %ymm13
        vpblendd $0xaa, %ymm10, %ymm13, %ymm10
        vpbroadcastd 0(%rsi), %ymm13
        vpmulld %ymm13, %ymm12, %ymm12
        vpmulld %ymm13, %ymm5, %ymm5
        vpbroadcastd 8(%rsi), %ymm13
        vpmulld %ymm14, %ymm10, %ymm10
        vpmulld %ymm13, %ymm11, %ymm11
        vmovshdup %ymm8, %ymm8
        vpmulld %ymm13, %ymm6, %ymm6
        vpblendd $0xaa, %ymm4, %ymm8, %ymm4
        vpmulld %ymm14, %ymm4, %ymm4
        vmovdqa %ymm0, 128(%rdi,%rax)
        vmovdqa %ymm2, 0(%rdi,%rax)
        vmovdqa %ymm9, 32(%rdi,%rax)
        vmovdqa %ymm3, 160(%rdi,%rax)
        vpsubd %ymm10, %ymm5, %ymm5
        vmovdqa %ymm5, 96(%rdi,%rax)
        vpsubd %ymm7, %ymm6, %ymm6
        vmovdqa %ymm6, 192(%rdi,%rax)
        vpsubd %ymm1, %ymm11, %ymm1
        vmovdqa %ymm1, 224(%rdi,%rax)
        vpsubd %ymm4, %ymm12, %ymm4
        vmovdqa %ymm4, 64(%rdi,%rax)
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
