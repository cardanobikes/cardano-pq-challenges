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
        vmovdqa 0(%rdi,%rax), %ymm8
        vmovdqa 32(%rdi,%rax), %ymm9
        vmovdqa 64(%rdi,%rax), %ymm10
        vmovdqa 96(%rdi,%rax), %ymm11
        vmovdqa 128(%rdi,%rax), %ymm12
        vmovdqa 160(%rdi,%rax), %ymm13
        vmovdqa 192(%rdi,%rax), %ymm14
        vmovdqa 224(%rdi,%rax), %ymm15
        vpunpckldq %ymm9, %ymm8, %ymm0
        vpunpckhdq %ymm9, %ymm8, %ymm1
        vpunpckldq %ymm11, %ymm10, %ymm2
        vpunpckhdq %ymm11, %ymm10, %ymm3
        vpunpckldq %ymm13, %ymm12, %ymm4
        vpunpckhdq %ymm13, %ymm12, %ymm5
        vpunpckldq %ymm15, %ymm14, %ymm6
        vpunpckhdq %ymm15, %ymm14, %ymm7
        vpunpcklqdq %ymm2, %ymm0, %ymm8
        vpunpckhqdq %ymm2, %ymm0, %ymm10
        vpunpcklqdq %ymm3, %ymm1, %ymm9
        vpunpckhqdq %ymm3, %ymm1, %ymm11
        vpunpcklqdq %ymm6, %ymm4, %ymm12
        vpunpckhqdq %ymm6, %ymm4, %ymm14
        vpunpcklqdq %ymm7, %ymm5, %ymm13
        vpunpckhqdq %ymm7, %ymm5, %ymm15
        vperm2i128 $0x20, %ymm12, %ymm8, %ymm0
        vperm2i128 $0x31, %ymm12, %ymm8, %ymm4
        vperm2i128 $0x20, %ymm14, %ymm10, %ymm1
        vperm2i128 $0x31, %ymm14, %ymm10, %ymm5
        vperm2i128 $0x20, %ymm13, %ymm9, %ymm2
        vperm2i128 $0x31, %ymm13, %ymm9, %ymm6
        vperm2i128 $0x20, %ymm15, %ymm11, %ymm3
        vperm2i128 $0x31, %ymm15, %ymm11, %ymm7
        movl $8380417, %edx
        vmovd %edx, %xmm15
        vpbroadcastd %xmm15, %ymm15
        /* Layer 7, distance 1. */
        vmovdqa 288(%rsi), %ymm9
        vmovshdup %ymm9, %ymm10
        vpsubd %ymm1, %ymm0, %ymm11
        vpaddd %ymm1, %ymm0, %ymm0
        vmovshdup %ymm11, %ymm12
        vpmuldq %ymm9, %ymm11, %ymm13
        vpmuldq %ymm10, %ymm12, %ymm12
        vpmulld 256(%rsi), %ymm11, %ymm14
        vmovshdup %ymm13, %ymm13
        vpblendd $0xaa, %ymm12, %ymm13, %ymm13
        vpmulld %ymm15, %ymm13, %ymm13
        vpsubd %ymm13, %ymm14, %ymm1
        vmovdqa 352(%rsi), %ymm9
        vmovshdup %ymm9, %ymm10
        vpsubd %ymm3, %ymm2, %ymm11
        vpaddd %ymm3, %ymm2, %ymm2
        vmovshdup %ymm11, %ymm12
        vpmuldq %ymm9, %ymm11, %ymm13
        vpmuldq %ymm10, %ymm12, %ymm12
        vpmulld 320(%rsi), %ymm11, %ymm14
        vmovshdup %ymm13, %ymm13
        vpblendd $0xaa, %ymm12, %ymm13, %ymm13
        vpmulld %ymm15, %ymm13, %ymm13
        vpsubd %ymm13, %ymm14, %ymm3
        vmovdqa 416(%rsi), %ymm9
        vmovshdup %ymm9, %ymm10
        vpsubd %ymm5, %ymm4, %ymm11
        vpaddd %ymm5, %ymm4, %ymm4
        vmovshdup %ymm11, %ymm12
        vpmuldq %ymm9, %ymm11, %ymm13
        vpmuldq %ymm10, %ymm12, %ymm12
        vpmulld 384(%rsi), %ymm11, %ymm14
        vmovshdup %ymm13, %ymm13
        vpblendd $0xaa, %ymm12, %ymm13, %ymm13
        vpmulld %ymm15, %ymm13, %ymm13
        vpsubd %ymm13, %ymm14, %ymm5
        vmovdqa 480(%rsi), %ymm9
        vmovshdup %ymm9, %ymm10
        vpsubd %ymm7, %ymm6, %ymm11
        vpaddd %ymm7, %ymm6, %ymm6
        vmovshdup %ymm11, %ymm12
        vpmuldq %ymm9, %ymm11, %ymm13
        vpmuldq %ymm10, %ymm12, %ymm12
        vpmulld 448(%rsi), %ymm11, %ymm14
        vmovshdup %ymm13, %ymm13
        vpblendd $0xaa, %ymm12, %ymm13, %ymm13
        vpmulld %ymm15, %ymm13, %ymm13
        vpsubd %ymm13, %ymm14, %ymm7
        /* Layer 6, distance 2. */
        vmovdqa 160(%rsi), %ymm9
        vmovshdup %ymm9, %ymm10
        vpsubd %ymm2, %ymm0, %ymm11
        vpaddd %ymm2, %ymm0, %ymm0
        vmovshdup %ymm11, %ymm12
        vpmuldq %ymm9, %ymm11, %ymm13
        vpmuldq %ymm10, %ymm12, %ymm12
        vpmulld 128(%rsi), %ymm11, %ymm14
        vmovshdup %ymm13, %ymm13
        vpblendd $0xaa, %ymm12, %ymm13, %ymm13
        vpmulld %ymm15, %ymm13, %ymm13
        vpsubd %ymm13, %ymm14, %ymm2
        vpsubd %ymm3, %ymm1, %ymm11
        vpaddd %ymm3, %ymm1, %ymm1
        vmovshdup %ymm11, %ymm12
        vpmuldq %ymm9, %ymm11, %ymm13
        vpmuldq %ymm10, %ymm12, %ymm12
        vpmulld 128(%rsi), %ymm11, %ymm14
        vmovshdup %ymm13, %ymm13
        vpblendd $0xaa, %ymm12, %ymm13, %ymm13
        vpmulld %ymm15, %ymm13, %ymm13
        vpsubd %ymm13, %ymm14, %ymm3
        vmovdqa 224(%rsi), %ymm9
        vmovshdup %ymm9, %ymm10
        vpsubd %ymm6, %ymm4, %ymm11
        vpaddd %ymm6, %ymm4, %ymm4
        vmovshdup %ymm11, %ymm12
        vpmuldq %ymm9, %ymm11, %ymm13
        vpmuldq %ymm10, %ymm12, %ymm12
        vpmulld 192(%rsi), %ymm11, %ymm14
        vmovshdup %ymm13, %ymm13
        vpblendd $0xaa, %ymm12, %ymm13, %ymm13
        vpmulld %ymm15, %ymm13, %ymm13
        vpsubd %ymm13, %ymm14, %ymm6
        vpsubd %ymm7, %ymm5, %ymm11
        vpaddd %ymm7, %ymm5, %ymm5
        vmovshdup %ymm11, %ymm12
        vpmuldq %ymm9, %ymm11, %ymm13
        vpmuldq %ymm10, %ymm12, %ymm12
        vpmulld 192(%rsi), %ymm11, %ymm14
        vmovshdup %ymm13, %ymm13
        vpblendd $0xaa, %ymm12, %ymm13, %ymm13
        vpmulld %ymm15, %ymm13, %ymm13
        vpsubd %ymm13, %ymm14, %ymm7
        /* Layer 5, distance 4. */
        vmovdqa 96(%rsi), %ymm9
        vmovshdup %ymm9, %ymm10
        vpsubd %ymm4, %ymm0, %ymm11
        vpaddd %ymm4, %ymm0, %ymm0
        vmovshdup %ymm11, %ymm12
        vpmuldq %ymm9, %ymm11, %ymm13
        vpmuldq %ymm10, %ymm12, %ymm12
        vpmulld 64(%rsi), %ymm11, %ymm14
        vmovshdup %ymm13, %ymm13
        vpblendd $0xaa, %ymm12, %ymm13, %ymm13
        vpmulld %ymm15, %ymm13, %ymm13
        vpsubd %ymm13, %ymm14, %ymm4
        vpsubd %ymm5, %ymm1, %ymm11
        vpaddd %ymm5, %ymm1, %ymm1
        vmovshdup %ymm11, %ymm12
        vpmuldq %ymm9, %ymm11, %ymm13
        vpmuldq %ymm10, %ymm12, %ymm12
        vpmulld 64(%rsi), %ymm11, %ymm14
        vmovshdup %ymm13, %ymm13
        vpblendd $0xaa, %ymm12, %ymm13, %ymm13
        vpmulld %ymm15, %ymm13, %ymm13
        vpsubd %ymm13, %ymm14, %ymm5
        vpsubd %ymm6, %ymm2, %ymm11
        vpaddd %ymm6, %ymm2, %ymm2
        vmovshdup %ymm11, %ymm12
        vpmuldq %ymm9, %ymm11, %ymm13
        vpmuldq %ymm10, %ymm12, %ymm12
        vpmulld 64(%rsi), %ymm11, %ymm14
        vmovshdup %ymm13, %ymm13
        vpblendd $0xaa, %ymm12, %ymm13, %ymm13
        vpmulld %ymm15, %ymm13, %ymm13
        vpsubd %ymm13, %ymm14, %ymm6
        vpsubd %ymm7, %ymm3, %ymm11
        vpaddd %ymm7, %ymm3, %ymm3
        vmovshdup %ymm11, %ymm12
        vpmuldq %ymm9, %ymm11, %ymm13
        vpmuldq %ymm10, %ymm12, %ymm12
        vpmulld 64(%rsi), %ymm11, %ymm14
        vmovshdup %ymm13, %ymm13
        vpblendd $0xaa, %ymm12, %ymm13, %ymm13
        vpmulld %ymm15, %ymm13, %ymm13
        vpsubd %ymm13, %ymm14, %ymm7
        /* 8x8 transpose with no separate register-bank copy. */
        vpunpckldq %ymm1, %ymm0, %ymm8
        vpunpckhdq %ymm1, %ymm0, %ymm0
        vpunpckldq %ymm3, %ymm2, %ymm9
        vpunpckhdq %ymm3, %ymm2, %ymm2
        vpunpckldq %ymm5, %ymm4, %ymm10
        vpunpckhdq %ymm5, %ymm4, %ymm4
        vpunpckldq %ymm7, %ymm6, %ymm11
        vpunpckhdq %ymm7, %ymm6, %ymm6
        vpunpcklqdq %ymm9, %ymm8, %ymm12
        vpunpckhqdq %ymm9, %ymm8, %ymm8
        vpunpcklqdq %ymm2, %ymm0, %ymm9
        vpunpckhqdq %ymm2, %ymm0, %ymm13
        vpunpcklqdq %ymm11, %ymm10, %ymm14
        vpunpckhqdq %ymm11, %ymm10, %ymm10
        vpunpcklqdq %ymm6, %ymm4, %ymm11
        vpunpckhqdq %ymm6, %ymm4, %ymm15
        vperm2i128 $0x20, %ymm14, %ymm12, %ymm0
        vperm2i128 $0x31, %ymm14, %ymm12, %ymm4
        vperm2i128 $0x20, %ymm10, %ymm8, %ymm1
        vperm2i128 $0x31, %ymm10, %ymm8, %ymm5
        vperm2i128 $0x20, %ymm11, %ymm9, %ymm2
        vperm2i128 $0x31, %ymm11, %ymm9, %ymm6
        vperm2i128 $0x20, %ymm15, %ymm13, %ymm3
        vperm2i128 $0x31, %ymm15, %ymm13, %ymm7
        movl $8380417, %edx
        vmovd %edx, %xmm15
        vpbroadcastd %xmm15, %ymm15
        /* Layer 4, distance 8. */
        vpbroadcastd 16(%rsi), %ymm8
        vpbroadcastd 20(%rsi), %ymm9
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
        vpbroadcastd 24(%rsi), %ymm8
        vpbroadcastd 28(%rsi), %ymm9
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
        vpbroadcastd 32(%rsi), %ymm8
        vpbroadcastd 36(%rsi), %ymm9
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
        vpbroadcastd 40(%rsi), %ymm8
        vpbroadcastd 44(%rsi), %ymm9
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
        /* Layer 3, distance 16. */
        vpbroadcastd 0(%rsi), %ymm8
        vpbroadcastd 4(%rsi), %ymm9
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
        vpbroadcastd 8(%rsi), %ymm8
        vpbroadcastd 12(%rsi), %ymm9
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
        vpbroadcastd 28(%rsi), %ymm8
        vpbroadcastd 36(%rsi), %ymm9
        vpbroadcastd 44(%rsi), %ymm10
        vpsubd %ymm1, %ymm0, %ymm11
        vmovshdup %ymm11, %ymm12
        vpmuldq %ymm8, %ymm11, %ymm13
        vpsubd %ymm3, %ymm2, %ymm14
        vpmuldq %ymm8, %ymm12, %ymm8
        vmovshdup %ymm14, %ymm12
        vpmuldq %ymm9, %ymm12, %ymm12
        vpmuldq %ymm9, %ymm14, %ymm9
        vmovshdup %ymm13, %ymm13
        vmovshdup %ymm9, %ymm9
        vpblendd $0xaa, %ymm8, %ymm13, %ymm8
        vpsubd %ymm5, %ymm4, %ymm13
        vpmulld %ymm15, %ymm8, %ymm8
        vpblendd $0xaa, %ymm12, %ymm9, %ymm9
        vmovshdup %ymm13, %ymm12
        vpmuldq %ymm10, %ymm12, %ymm12
        vpmuldq %ymm10, %ymm13, %ymm10
        vpmulld %ymm15, %ymm9, %ymm9
        vmovshdup %ymm10, %ymm10
        vpaddd %ymm1, %ymm0, %ymm0
        vpbroadcastd 24(%rsi), %ymm1
        vpmulld %ymm1, %ymm11, %ymm1
        vpbroadcastd 52(%rsi), %ymm11
        vpblendd $0xaa, %ymm12, %ymm10, %ymm10
        vpsubd %ymm7, %ymm6, %ymm12
        vpmulld %ymm15, %ymm10, %ymm10
        vpaddd %ymm3, %ymm2, %ymm2
        vmovshdup %ymm12, %ymm3
        vpmuldq %ymm11, %ymm3, %ymm3
        vpmuldq %ymm11, %ymm12, %ymm11
        vpaddd %ymm5, %ymm4, %ymm4
        vpbroadcastd 32(%rsi), %ymm5
        vpmulld %ymm5, %ymm14, %ymm5
        vpbroadcastd 40(%rsi), %ymm14
        vpmulld %ymm14, %ymm13, %ymm13
        vpbroadcastd 48(%rsi), %ymm14
        vpmulld %ymm14, %ymm12, %ymm12
        vpaddd %ymm7, %ymm6, %ymm6
        vpsubd %ymm8, %ymm1, %ymm1
        vmovshdup %ymm11, %ymm11
        vpblendd $0xaa, %ymm3, %ymm11, %ymm3
        vpmulld %ymm15, %ymm3, %ymm3
        vpbroadcastd 12(%rsi), %ymm7
        vpsubd %ymm2, %ymm0, %ymm8
        vmovshdup %ymm8, %ymm11
        vpmuldq %ymm7, %ymm8, %ymm14
        vpsubd %ymm9, %ymm5, %ymm5
        vpsubd %ymm5, %ymm1, %ymm9
        vpsubd %ymm10, %ymm13, %ymm10
        vpbroadcastd 20(%rsi), %ymm13
        vpmuldq %ymm7, %ymm11, %ymm11
        vpsubd %ymm3, %ymm12, %ymm3
        vpsubd %ymm6, %ymm4, %ymm12
        vmovshdup %ymm14, %ymm14
        vpblendd $0xaa, %ymm11, %ymm14, %ymm11
        vmovshdup %ymm9, %ymm14
        vpmuldq %ymm7, %ymm14, %ymm14
        vpmuldq %ymm7, %ymm9, %ymm7
        vpmulld %ymm15, %ymm11, %ymm11
        vmovshdup %ymm7, %ymm7
        vpblendd $0xaa, %ymm14, %ymm7, %ymm7
        vmovshdup %ymm12, %ymm14
        vpmuldq %ymm13, %ymm14, %ymm14
        vpmulld %ymm15, %ymm7, %ymm7
        vpaddd %ymm2, %ymm0, %ymm0
        vpmuldq %ymm13, %ymm12, %ymm2
        vmovshdup %ymm2, %ymm2
        vpblendd $0xaa, %ymm14, %ymm2, %ymm2
        vpbroadcastd 8(%rsi), %ymm14
        vpmulld %ymm14, %ymm8, %ymm8
        vpmulld %ymm14, %ymm9, %ymm9
        vpsubd %ymm3, %ymm10, %ymm14
        vpmulld %ymm15, %ymm2, %ymm2
        vpaddd %ymm5, %ymm1, %ymm1
        vmovshdup %ymm14, %ymm5
        vpmuldq %ymm13, %ymm5, %ymm5
        vpmuldq %ymm13, %ymm14, %ymm13
        vmovshdup %ymm13, %ymm13
        vpblendd $0xaa, %ymm5, %ymm13, %ymm5
        vpbroadcastd 16(%rsi), %ymm13
        vpmulld %ymm15, %ymm5, %ymm5
        vpmulld %ymm13, %ymm12, %ymm12
        vpmulld %ymm13, %ymm14, %ymm13
        vpaddd %ymm6, %ymm4, %ymm4
        vpaddd %ymm3, %ymm10, %ymm3
        vpsubd %ymm11, %ymm8, %ymm8
        vpbroadcastd 4(%rsi), %ymm6
        vpsubd %ymm4, %ymm0, %ymm10
        vpaddd %ymm4, %ymm0, %ymm0
        vpsubd %ymm7, %ymm9, %ymm7
        vpsubd %ymm3, %ymm1, %ymm4
        vpaddd %ymm3, %ymm1, %ymm1
        vmovshdup %ymm10, %ymm3
        vpmuldq %ymm6, %ymm10, %ymm9
        vmovshdup %ymm4, %ymm11
        vpmuldq %ymm6, %ymm4, %ymm14
        vpsubd %ymm2, %ymm12, %ymm2
        vpsubd %ymm2, %ymm8, %ymm12
        vpaddd %ymm2, %ymm8, %ymm2
        vpsubd %ymm5, %ymm13, %ymm5
        vpsubd %ymm5, %ymm7, %ymm8
        vmovshdup %ymm12, %ymm13
        vpmuldq %ymm6, %ymm3, %ymm3
        vpmuldq %ymm6, %ymm11, %ymm11
        vpmuldq %ymm6, %ymm13, %ymm13
        vmovshdup %ymm9, %ymm9
        vmovshdup %ymm14, %ymm14
        vpblendd $0xaa, %ymm3, %ymm9, %ymm3
        vpmuldq %ymm6, %ymm12, %ymm9
        vpmulld %ymm15, %ymm3, %ymm3
        vmovshdup %ymm9, %ymm9
        vpblendd $0xaa, %ymm11, %ymm14, %ymm11
        vpbroadcastd 0(%rsi), %ymm14
        vpaddd %ymm5, %ymm7, %ymm5
        vmovshdup %ymm8, %ymm7
        vpmuldq %ymm6, %ymm7, %ymm7
        vpmuldq %ymm6, %ymm8, %ymm6
        vpblendd $0xaa, %ymm13, %ymm9, %ymm9
        vpmulld %ymm14, %ymm10, %ymm10
        vpbroadcastd 60(%rsi), %ymm13
        vpmulld %ymm14, %ymm4, %ymm4
        vmovshdup %ymm6, %ymm6
        vpmulld %ymm15, %ymm11, %ymm11
        vpmulld %ymm14, %ymm12, %ymm12
        vpmulld %ymm15, %ymm9, %ymm9
        vpmulld %ymm14, %ymm8, %ymm8
        vpbroadcastd 56(%rsi), %ymm14
        vpblendd $0xaa, %ymm7, %ymm6, %ymm6
        vpmulld %ymm15, %ymm6, %ymm6
        vpsubd %ymm3, %ymm10, %ymm3
        vmovshdup %ymm0, %ymm7
        vpmuldq %ymm13, %ymm0, %ymm10
        vpmuldq %ymm13, %ymm7, %ymm7
        vpmulld %ymm14, %ymm0, %ymm0
        vmovshdup %ymm10, %ymm10
        vpblendd $0xaa, %ymm7, %ymm10, %ymm7
        vmovshdup %ymm1, %ymm10
        vpmulld %ymm15, %ymm7, %ymm7
        vpsubd %ymm11, %ymm4, %ymm4
        vpmuldq %ymm13, %ymm1, %ymm11
        vpmuldq %ymm13, %ymm10, %ymm10
        vpmulld %ymm14, %ymm1, %ymm1
        vmovshdup %ymm11, %ymm11
        vpblendd $0xaa, %ymm10, %ymm11, %ymm10
        vmovshdup %ymm2, %ymm11
        vpmuldq %ymm13, %ymm11, %ymm11
        vpmulld %ymm15, %ymm10, %ymm10
        vpsubd %ymm9, %ymm12, %ymm9
        vpmuldq %ymm13, %ymm2, %ymm12
        vpmulld %ymm14, %ymm2, %ymm2
        vpmulld %ymm14, %ymm5, %ymm14
        vmovshdup %ymm12, %ymm12
        vpblendd $0xaa, %ymm11, %ymm12, %ymm11
        vmovshdup %ymm5, %ymm12
        vpmuldq %ymm13, %ymm5, %ymm5
        vpmuldq %ymm13, %ymm12, %ymm12
        vpmulld %ymm15, %ymm11, %ymm11
        vmovshdup %ymm5, %ymm5
        vpblendd $0xaa, %ymm12, %ymm5, %ymm5
        vpsubd %ymm6, %ymm8, %ymm6
        vpmulld %ymm15, %ymm5, %ymm5
        vpsubd %ymm7, %ymm0, %ymm0
        vmovdqa %ymm3, 512(%rdi,%rax)
        vmovdqa %ymm0, 0(%rdi,%rax)
        vmovdqa %ymm4, 640(%rdi,%rax)
        vmovdqa %ymm9, 768(%rdi,%rax)
        vmovdqa %ymm6, 896(%rdi,%rax)
        vpsubd %ymm10, %ymm1, %ymm1
        vmovdqa %ymm1, 128(%rdi,%rax)
        vpsubd %ymm11, %ymm2, %ymm2
        vmovdqa %ymm2, 256(%rdi,%rax)
        vpsubd %ymm5, %ymm14, %ymm5
        vmovdqa %ymm5, 384(%rdi,%rax)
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
