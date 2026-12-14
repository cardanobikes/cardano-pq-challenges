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
        vmovdqa 192(%rdi,%rax), %ymm0
        vmovdqa 96(%rdi,%rax), %ymm1
        vmovdqa 160(%rdi,%rax), %ymm2
        vmovdqa 0(%rdi,%rax), %ymm3
        vmovdqa 32(%rdi,%rax), %ymm4
        vmovdqa 64(%rdi,%rax), %ymm5
        vmovdqa 224(%rdi,%rax), %ymm6
        vmovdqa 128(%rdi,%rax), %ymm7
        vmovdqa 352(%rsi), %ymm8
        vmovdqa 288(%rsi), %ymm9
        vpunpckhdq %ymm4, %ymm3, %ymm10
        vpunpckldq %ymm6, %ymm0, %ymm11
        vpunpckldq %ymm2, %ymm7, %ymm12
        vpunpckhqdq %ymm11, %ymm12, %ymm13
        vpunpcklqdq %ymm11, %ymm12, %ymm11
        vpunpckldq %ymm4, %ymm3, %ymm3
        vpunpckhdq %ymm1, %ymm5, %ymm4
        vpunpckhqdq %ymm4, %ymm10, %ymm12
        vpunpcklqdq %ymm4, %ymm10, %ymm4
        vpunpckhdq %ymm2, %ymm7, %ymm2
        vpunpckldq %ymm1, %ymm5, %ymm1
        vpunpckhdq %ymm6, %ymm0, %ymm0
        vpunpckhqdq %ymm0, %ymm2, %ymm5
        vpunpcklqdq %ymm0, %ymm2, %ymm0
        vpunpcklqdq %ymm1, %ymm3, %ymm2
        vperm2i128 $0x20, %ymm0, %ymm4, %ymm6
        vmovshdup %ymm9, %ymm7
        vpunpckhqdq %ymm1, %ymm3, %ymm1
        vperm2i128 $0x31, %ymm13, %ymm1, %ymm3
        vperm2i128 $0x20, %ymm13, %ymm1, %ymm1
        vperm2i128 $0x31, %ymm11, %ymm2, %ymm10
        vperm2i128 $0x20, %ymm5, %ymm12, %ymm13
        vperm2i128 $0x31, %ymm5, %ymm12, %ymm5
        vperm2i128 $0x20, %ymm11, %ymm2, %ymm2
        vperm2i128 $0x31, %ymm0, %ymm4, %ymm0
        vpsubd %ymm5, %ymm0, %ymm4
        vmovshdup %ymm4, %ymm11
        vpsubd %ymm3, %ymm10, %ymm12
        vmovshdup %ymm12, %ymm14
        vmovdqa 480(%rsi), %ymm15
        movl $8380417, %edx
        vpaddd %ymm3, %ymm10, %ymm3
        vmovshdup %ymm15, %ymm10
        vpmuldq %ymm15, %ymm4, %ymm15
        vpmuldq %ymm10, %ymm11, %ymm10
        vmovdqa 416(%rsi), %ymm11
        vpmulld 448(%rsi), %ymm4, %ymm4
        vmovshdup %ymm15, %ymm15
        vpblendd $0xaa, %ymm10, %ymm15, %ymm10
        vmovshdup %ymm11, %ymm15
        vpmuldq %ymm15, %ymm14, %ymm14
        vpsubd %ymm1, %ymm2, %ymm15
        vpmuldq %ymm11, %ymm12, %ymm11
        vpmuldq %ymm9, %ymm15, %ymm9
        vpmulld 384(%rsi), %ymm12, %ymm12
        vmovshdup %ymm11, %ymm11
        vpblendd $0xaa, %ymm14, %ymm11, %ymm11
        vmovshdup %ymm15, %ymm14
        vpmuldq %ymm7, %ymm14, %ymm7
        vpsubd %ymm13, %ymm6, %ymm14
        vpmulld 256(%rsi), %ymm15, %ymm15
        vmovshdup %ymm9, %ymm9
        vpblendd $0xaa, %ymm7, %ymm9, %ymm7
        vmovshdup %ymm14, %ymm9
        vpaddd %ymm1, %ymm2, %ymm1
        vmovshdup %ymm8, %ymm2
        vpmuldq %ymm8, %ymm14, %ymm8
        vpmuldq %ymm2, %ymm9, %ymm2
        vmovd %edx, %xmm9
        vmovshdup %ymm8, %ymm8
        vpmulld 320(%rsi), %ymm14, %ymm14
        vpbroadcastd %xmm9, %ymm9
        vpmulld %ymm9, %ymm11, %ymm11
        vpblendd $0xaa, %ymm2, %ymm8, %ymm2
        vpmulld %ymm9, %ymm2, %ymm2
        vpmulld %ymm9, %ymm7, %ymm7
        vpmulld %ymm9, %ymm10, %ymm10
        vmovdqa 160(%rsi), %ymm8
        vpaddd %ymm5, %ymm0, %ymm0
        vmovshdup %ymm8, %ymm5
        vpaddd %ymm13, %ymm6, %ymm6
        vpsubd %ymm6, %ymm1, %ymm13
        vpsubd %ymm11, %ymm12, %ymm11
        vmovshdup %ymm13, %ymm12
        vpsubd %ymm2, %ymm14, %ymm2
        vpsubd %ymm0, %ymm3, %ymm14
        vpsubd %ymm7, %ymm15, %ymm7
        vmovshdup %ymm14, %ymm15
        vpsubd %ymm10, %ymm4, %ymm4
        vpsubd %ymm2, %ymm7, %ymm10
        vpmuldq %ymm5, %ymm12, %ymm12
        vpaddd %ymm6, %ymm1, %ymm1
        vmovshdup %ymm10, %ymm6
        vpmuldq %ymm5, %ymm6, %ymm5
        vpmuldq %ymm8, %ymm13, %ymm6
        vpmuldq %ymm8, %ymm10, %ymm8
        vpmulld 128(%rsi), %ymm13, %ymm13
        vmovshdup %ymm8, %ymm8
        vpblendd $0xaa, %ymm5, %ymm8, %ymm5
        vpsubd %ymm4, %ymm11, %ymm8
        vpmulld %ymm9, %ymm5, %ymm5
        vmovshdup %ymm6, %ymm6
        vpblendd $0xaa, %ymm12, %ymm6, %ymm6
        vmovshdup %ymm8, %ymm12
        vpmulld %ymm9, %ymm6, %ymm6
        vpmulld 128(%rsi), %ymm10, %ymm10
        vpaddd %ymm0, %ymm3, %ymm0
        vmovdqa 224(%rsi), %ymm3
        vpaddd %ymm2, %ymm7, %ymm2
        vmovshdup %ymm3, %ymm7
        vpmuldq %ymm7, %ymm12, %ymm12
        vpmuldq %ymm7, %ymm15, %ymm7
        vpmuldq %ymm3, %ymm14, %ymm15
        vpmuldq %ymm3, %ymm8, %ymm3
        vpmulld 192(%rsi), %ymm8, %ymm8
        vpmulld 192(%rsi), %ymm14, %ymm14
        vmovshdup %ymm3, %ymm3
        vmovshdup %ymm15, %ymm15
        vpblendd $0xaa, %ymm7, %ymm15, %ymm7
        vpmulld %ymm9, %ymm7, %ymm7
        vpblendd $0xaa, %ymm12, %ymm3, %ymm3
        vpmulld %ymm9, %ymm3, %ymm3
        vpsubd %ymm0, %ymm1, %ymm12
        vpsubd %ymm5, %ymm10, %ymm5
        vmovdqa 96(%rsi), %ymm10
        vpsubd %ymm6, %ymm13, %ymm6
        vmovshdup %ymm10, %ymm13
        vpmuldq %ymm10, %ymm12, %ymm15
        vpaddd %ymm4, %ymm11, %ymm4
        vpsubd %ymm4, %ymm2, %ymm11
        vpsubd %ymm7, %ymm14, %ymm7
        vpmuldq %ymm10, %ymm11, %ymm14
        vpsubd %ymm3, %ymm8, %ymm3
        vpsubd %ymm3, %ymm5, %ymm8
        vmovshdup %ymm14, %ymm14
        vmovshdup %ymm15, %ymm15
        vpaddd %ymm4, %ymm2, %ymm2
        vpmuldq %ymm10, %ymm8, %ymm4
        vmovshdup %ymm4, %ymm4
        vpaddd %ymm3, %ymm5, %ymm3
        vmovshdup %ymm11, %ymm5
        vpmuldq %ymm13, %ymm5, %ymm5
        vpmulld 64(%rsi), %ymm11, %ymm11
        vpblendd $0xaa, %ymm5, %ymm14, %ymm5
        vpsubd %ymm7, %ymm6, %ymm14
        vpmuldq %ymm10, %ymm14, %ymm10
        vpmulld %ymm9, %ymm5, %ymm5
        vmovshdup %ymm10, %ymm10
        vpaddd %ymm7, %ymm6, %ymm6
        vmovshdup %ymm14, %ymm7
        vpmuldq %ymm13, %ymm7, %ymm7
        vpmulld 64(%rsi), %ymm14, %ymm14
        vpblendd $0xaa, %ymm7, %ymm10, %ymm7
        vmovshdup %ymm8, %ymm10
        vpmuldq %ymm13, %ymm10, %ymm10
        vpmulld 64(%rsi), %ymm8, %ymm8
        vpmulld %ymm9, %ymm7, %ymm7
        vpblendd $0xaa, %ymm10, %ymm4, %ymm4
        vmovshdup %ymm12, %ymm10
        vpmuldq %ymm13, %ymm10, %ymm10
        vpmulld %ymm9, %ymm4, %ymm4
        vpblendd $0xaa, %ymm10, %ymm15, %ymm10
        vpmulld 64(%rsi), %ymm12, %ymm12
        vpmulld %ymm9, %ymm10, %ymm9
        vpunpckhdq %ymm3, %ymm6, %ymm10
        vpaddd %ymm0, %ymm1, %ymm0
        vpunpckldq %ymm3, %ymm6, %ymm3
        vpunpckldq %ymm2, %ymm0, %ymm1
        vpunpckhdq %ymm2, %ymm0, %ymm0
        vpunpcklqdq %ymm3, %ymm1, %ymm2
        vpunpckhqdq %ymm3, %ymm1, %ymm1
        vpunpckhqdq %ymm10, %ymm0, %ymm3
        vpsubd %ymm4, %ymm8, %ymm4
        vpsubd %ymm5, %ymm11, %ymm5
        vpsubd %ymm7, %ymm14, %ymm7
        vpunpckldq %ymm4, %ymm7, %ymm6
        vpunpckhdq %ymm4, %ymm7, %ymm4
        vpsubd %ymm9, %ymm12, %ymm9
        vpunpckhdq %ymm5, %ymm9, %ymm7
        vpunpcklqdq %ymm4, %ymm7, %ymm8
        vpunpckldq %ymm5, %ymm9, %ymm5
        vpunpckhqdq %ymm6, %ymm5, %ymm9
        vperm2i128 $0x20, %ymm9, %ymm1, %ymm11
        vpunpcklqdq %ymm6, %ymm5, %ymm5
        vpbroadcastd 28(%rsi), %ymm6
        vperm2i128 $0x20, %ymm5, %ymm2, %ymm12
        vperm2i128 $0x31, %ymm5, %ymm2, %ymm2
        vpunpcklqdq %ymm10, %ymm0, %ymm0
        vperm2i128 $0x20, %ymm8, %ymm0, %ymm5
        vperm2i128 $0x31, %ymm8, %ymm0, %ymm0
        vpunpckhqdq %ymm4, %ymm7, %ymm4
        vperm2i128 $0x31, %ymm4, %ymm3, %ymm7
        vperm2i128 $0x20, %ymm4, %ymm3, %ymm3
        vpsubd %ymm7, %ymm0, %ymm4
        vperm2i128 $0x31, %ymm9, %ymm1, %ymm1
        vpbroadcastd 20(%rsi), %ymm8
        vpbroadcastd 44(%rsi), %ymm9
        vpmuldq %ymm9, %ymm4, %ymm10
        vpbroadcastd 36(%rsi), %ymm13
        vmovshdup %ymm4, %ymm14
        vpsubd %ymm1, %ymm2, %ymm15
        vpmuldq %ymm9, %ymm14, %ymm9
        vpmuldq %ymm13, %ymm15, %ymm14
        vmovshdup %ymm10, %ymm10
        movl $8380417, %edx
        vmovshdup %ymm14, %ymm14
        vpblendd $0xaa, %ymm9, %ymm10, %ymm9
        vmovshdup %ymm15, %ymm10
        vpmuldq %ymm13, %ymm10, %ymm10
        vpsubd %ymm11, %ymm12, %ymm13
        vpblendd $0xaa, %ymm10, %ymm14, %ymm10
        vmovshdup %ymm13, %ymm14
        vpmuldq %ymm8, %ymm14, %ymm14
        vpmuldq %ymm8, %ymm13, %ymm8
        vmovshdup %ymm8, %ymm8
        vpblendd $0xaa, %ymm14, %ymm8, %ymm8
        vpsubd %ymm3, %ymm5, %ymm14
        vpaddd %ymm3, %ymm5, %ymm3
        vpmuldq %ymm6, %ymm14, %ymm5
        vmovshdup %ymm5, %ymm5
        vpaddd %ymm7, %ymm0, %ymm0
        vmovshdup %ymm14, %ymm7
        vpmuldq %ymm6, %ymm7, %ymm6
        vmovd %edx, %xmm7
        vpbroadcastd %xmm7, %ymm7
        vpmulld %ymm7, %ymm10, %ymm10
        vpmulld %ymm7, %ymm9, %ymm9
        vpblendd $0xaa, %ymm6, %ymm5, %ymm5
        vpbroadcastd 16(%rsi), %ymm6
        vpmulld %ymm7, %ymm5, %ymm5
        vpmulld %ymm6, %ymm13, %ymm6
        vpbroadcastd 24(%rsi), %ymm13
        vpmulld %ymm13, %ymm14, %ymm13
        vpbroadcastd 40(%rsi), %ymm14
        vpmulld %ymm14, %ymm4, %ymm4
        vpbroadcastd 32(%rsi), %ymm14
        vpmulld %ymm14, %ymm15, %ymm14
        vpmulld %ymm7, %ymm8, %ymm8
        vpbroadcastd 12(%rsi), %ymm15
        vpaddd %ymm11, %ymm12, %ymm11
        vpaddd %ymm1, %ymm2, %ymm1
        vpsubd %ymm0, %ymm1, %ymm2
        vpbroadcastd 4(%rsi), %ymm12
        vpsubd %ymm5, %ymm13, %ymm5
        vpsubd %ymm9, %ymm4, %ymm4
        vmovshdup %ymm2, %ymm9
        vpsubd %ymm8, %ymm6, %ymm6
        vpsubd %ymm5, %ymm6, %ymm8
        vpsubd %ymm10, %ymm14, %ymm10
        vpsubd %ymm4, %ymm10, %ymm13
        vmovshdup %ymm13, %ymm14
        vpmuldq %ymm15, %ymm9, %ymm9
        vpmuldq %ymm15, %ymm14, %ymm14
        vpaddd %ymm0, %ymm1, %ymm0
        vpmuldq %ymm15, %ymm13, %ymm1
        vpmuldq %ymm15, %ymm2, %ymm15
        vmovshdup %ymm1, %ymm1
        vpblendd $0xaa, %ymm14, %ymm1, %ymm1
        vmovshdup %ymm8, %ymm14
        vpmuldq %ymm12, %ymm14, %ymm14
        vpmulld %ymm7, %ymm1, %ymm1
        vmovshdup %ymm15, %ymm15
        vpblendd $0xaa, %ymm9, %ymm15, %ymm9
        vpsubd %ymm3, %ymm11, %ymm15
        vpmulld %ymm7, %ymm9, %ymm9
        vpaddd %ymm3, %ymm11, %ymm3
        vpmuldq %ymm12, %ymm15, %ymm11
        vmovshdup %ymm11, %ymm11
        vmovdqa %ymm3, 0(%rdi,%rax)
        vmovshdup %ymm15, %ymm3
        vpmuldq %ymm12, %ymm3, %ymm3
        vpmuldq %ymm12, %ymm8, %ymm12
        vpblendd $0xaa, %ymm3, %ymm11, %ymm3
        vpbroadcastd 0(%rsi), %ymm11
        vpmulld %ymm7, %ymm3, %ymm3
        vpmulld %ymm11, %ymm15, %ymm15
        vpmulld %ymm11, %ymm8, %ymm8
        vpbroadcastd 8(%rsi), %ymm11
        vpmulld %ymm11, %ymm13, %ymm13
        vmovshdup %ymm12, %ymm12
        vpblendd $0xaa, %ymm14, %ymm12, %ymm12
        vpmulld %ymm11, %ymm2, %ymm2
        vpmulld %ymm7, %ymm12, %ymm7
        vmovdqa %ymm0, 128(%rdi,%rax)
        vpaddd %ymm4, %ymm10, %ymm4
        vmovdqa %ymm4, 160(%rdi,%rax)
        vpsubd %ymm3, %ymm15, %ymm3
        vpaddd %ymm5, %ymm6, %ymm5
        vmovdqa %ymm5, 32(%rdi,%rax)
        vpsubd %ymm9, %ymm2, %ymm2
        vmovdqa %ymm2, 192(%rdi,%rax)
        vmovdqa %ymm3, 64(%rdi,%rax)
        vpsubd %ymm1, %ymm13, %ymm1
        vmovdqa %ymm1, 224(%rdi,%rax)
        vpsubd %ymm7, %ymm8, %ymm7
        vmovdqa %ymm7, 96(%rdi,%rax)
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
