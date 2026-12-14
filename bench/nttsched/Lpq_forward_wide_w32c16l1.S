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
        vmovdqa 896(%rdi,%rax), %ymm0
        vpbroadcastd 4(%rsi), %ymm1
        vpbroadcastd 0(%rsi), %ymm2
        vmovdqa 384(%rdi,%rax), %ymm3
        vmovdqa 640(%rdi,%rax), %ymm4
        vmovdqa 768(%rdi,%rax), %ymm5
        vmovshdup %ymm4, %ymm6
        vpmuldq %ymm1, %ymm4, %ymm7
        vmovshdup %ymm5, %ymm8
        vpmuldq %ymm1, %ymm5, %ymm9
        vpmuldq %ymm1, %ymm6, %ymm6
        vpmuldq %ymm1, %ymm8, %ymm8
        vmovshdup %ymm7, %ymm7
        vpmulld %ymm2, %ymm4, %ymm4
        vpblendd $0xaa, %ymm6, %ymm7, %ymm6
        vpmulld %ymm15, %ymm6, %ymm6
        vmovdqa 128(%rdi,%rax), %ymm7
        vmovdqa 256(%rdi,%rax), %ymm10
        vmovdqa 512(%rdi,%rax), %ymm11
        vmovshdup %ymm11, %ymm12
        vpmuldq %ymm1, %ymm11, %ymm13
        vpmuldq %ymm1, %ymm12, %ymm12
        vpsubd %ymm6, %ymm4, %ymm4
        vpsubd %ymm4, %ymm7, %ymm6
        vpaddd %ymm4, %ymm7, %ymm4
        vmovshdup %ymm13, %ymm13
        vpmulld %ymm2, %ymm11, %ymm11
        vpblendd $0xaa, %ymm12, %ymm13, %ymm12
        vpmulld %ymm15, %ymm12, %ymm12
        vmovdqa 0(%rdi,%rax), %ymm7
        vmovshdup %ymm0, %ymm13
        vpmuldq %ymm1, %ymm0, %ymm14
        vpmuldq %ymm1, %ymm13, %ymm1
        vpmulld %ymm2, %ymm0, %ymm0
        vmovshdup %ymm14, %ymm14
        vpblendd $0xaa, %ymm1, %ymm14, %ymm1
        vpmulld %ymm15, %ymm1, %ymm1
        vpsubd %ymm1, %ymm0, %ymm0
        vpsubd %ymm0, %ymm3, %ymm1
        vpaddd %ymm0, %ymm3, %ymm0
        vmovshdup %ymm9, %ymm9
        vpblendd $0xaa, %ymm8, %ymm9, %ymm8
        vpmulld %ymm2, %ymm5, %ymm2
        vpmulld %ymm15, %ymm8, %ymm8
        vpsubd %ymm8, %ymm2, %ymm2
        vpsubd %ymm2, %ymm10, %ymm3
        vpaddd %ymm2, %ymm10, %ymm2
        vpsubd %ymm12, %ymm11, %ymm11
        vpbroadcastd 8(%rsi), %ymm5
        vpsubd %ymm11, %ymm7, %ymm8
        vpbroadcastd 12(%rsi), %ymm9
        vpaddd %ymm11, %ymm7, %ymm7
        vpbroadcastd 20(%rsi), %ymm10
        vmovshdup %ymm0, %ymm11
        vpmuldq %ymm9, %ymm0, %ymm12
        vmovshdup %ymm1, %ymm13
        vpmuldq %ymm9, %ymm11, %ymm11
        vpbroadcastd 16(%rsi), %ymm14
        vpmulld %ymm5, %ymm0, %ymm0
        vmovshdup %ymm12, %ymm12
        vpblendd $0xaa, %ymm11, %ymm12, %ymm11
        vpmulld %ymm15, %ymm11, %ymm11
        vmovshdup %ymm2, %ymm12
        vpmuldq %ymm9, %ymm12, %ymm12
        vpmuldq %ymm9, %ymm2, %ymm9
        vpmuldq %ymm10, %ymm13, %ymm13
        vpsubd %ymm11, %ymm0, %ymm0
        vpmuldq %ymm10, %ymm1, %ymm11
        vpmulld %ymm14, %ymm1, %ymm1
        vmovshdup %ymm9, %ymm9
        vpmulld %ymm5, %ymm2, %ymm2
        vmovshdup %ymm11, %ymm11
        vpblendd $0xaa, %ymm13, %ymm11, %ymm11
        vpsubd %ymm0, %ymm4, %ymm5
        vpaddd %ymm0, %ymm4, %ymm0
        vmovshdup %ymm3, %ymm4
        vpmuldq %ymm10, %ymm3, %ymm13
        vpmuldq %ymm10, %ymm4, %ymm4
        vpblendd $0xaa, %ymm12, %ymm9, %ymm9
        vpmulld %ymm15, %ymm11, %ymm11
        vpmulld %ymm14, %ymm3, %ymm3
        vmovshdup %ymm13, %ymm13
        vpmulld %ymm15, %ymm9, %ymm9
        vpsubd %ymm11, %ymm1, %ymm1
        vpblendd $0xaa, %ymm4, %ymm13, %ymm4
        vpmulld %ymm15, %ymm4, %ymm4
        vpsubd %ymm9, %ymm2, %ymm2
        vpsubd %ymm1, %ymm6, %ymm9
        vpsubd %ymm2, %ymm7, %ymm10
        vpaddd %ymm1, %ymm6, %ymm1
        vpaddd %ymm2, %ymm7, %ymm2
        vpbroadcastd 28(%rsi), %ymm6
        vpbroadcastd 36(%rsi), %ymm7
        vmovshdup %ymm0, %ymm11
        vpmuldq %ymm6, %ymm0, %ymm12
        vmovshdup %ymm5, %ymm13
        vpmuldq %ymm7, %ymm5, %ymm14
        vpmuldq %ymm6, %ymm11, %ymm6
        vpmuldq %ymm7, %ymm13, %ymm7
        vpbroadcastd 24(%rsi), %ymm11
        vpbroadcastd 32(%rsi), %ymm13
        vmovshdup %ymm12, %ymm12
        vmovshdup %ymm14, %ymm14
        vpmulld %ymm11, %ymm0, %ymm0
        vpmulld %ymm13, %ymm5, %ymm5
        vpblendd $0xaa, %ymm6, %ymm12, %ymm6
        vpblendd $0xaa, %ymm7, %ymm14, %ymm7
        vpmulld %ymm15, %ymm6, %ymm6
        vpsubd %ymm4, %ymm3, %ymm3
        vpmulld %ymm15, %ymm7, %ymm7
        vpsubd %ymm3, %ymm8, %ymm4
        vpaddd %ymm3, %ymm8, %ymm3
        vpbroadcastd 44(%rsi), %ymm8
        vpbroadcastd 52(%rsi), %ymm11
        vmovshdup %ymm1, %ymm12
        vpmuldq %ymm8, %ymm1, %ymm13
        vmovshdup %ymm9, %ymm14
        vpmuldq %ymm8, %ymm12, %ymm8
        vpmuldq %ymm11, %ymm9, %ymm12
        vpmuldq %ymm11, %ymm14, %ymm11
        vpbroadcastd 40(%rsi), %ymm14
        vmovshdup %ymm13, %ymm13
        vpmulld %ymm14, %ymm1, %ymm1
        vpbroadcastd 48(%rsi), %ymm14
        vpblendd $0xaa, %ymm8, %ymm13, %ymm8
        vpmulld %ymm15, %ymm8, %ymm8
        vpmulld %ymm14, %ymm9, %ymm9
        vpsubd %ymm6, %ymm0, %ymm0
        vmovshdup %ymm12, %ymm12
        vpsubd %ymm0, %ymm2, %ymm6
        vpblendd $0xaa, %ymm11, %ymm12, %ymm11
        vpaddd %ymm0, %ymm2, %ymm0
        vpmulld %ymm15, %ymm11, %ymm11
        vpsubd %ymm7, %ymm5, %ymm5
        vpsubd %ymm5, %ymm10, %ymm2
        vpaddd %ymm5, %ymm10, %ymm5
        vmovdqa %ymm0, 0(%rdi,%rax)
        vmovdqa %ymm6, 128(%rdi,%rax)
        vmovdqa %ymm5, 256(%rdi,%rax)
        vmovdqa %ymm2, 384(%rdi,%rax)
        vpsubd %ymm8, %ymm1, %ymm1
        vpsubd %ymm1, %ymm3, %ymm0
        vpaddd %ymm1, %ymm3, %ymm1
        vmovdqa %ymm1, 512(%rdi,%rax)
        vmovdqa %ymm0, 640(%rdi,%rax)
        vpsubd %ymm11, %ymm9, %ymm9
        vpsubd %ymm9, %ymm4, %ymm0
        vpaddd %ymm9, %ymm4, %ymm4
        vmovdqa %ymm0, 896(%rdi,%rax)
        vmovdqa %ymm4, 768(%rdi,%rax)
        addq $32, %rax
        cmpq $128, %rax
        jne Lpq_forward_wide
        addq $64, %rsi
        xorl %eax, %eax
Lpq_forward_tiles:
        vmovdqa 0(%rdi,%rax), %ymm0
        vmovdqa 32(%rdi,%rax), %ymm1
        vmovdqa 64(%rdi,%rax), %ymm2
        vmovdqa 96(%rdi,%rax), %ymm3
        vmovdqa 128(%rdi,%rax), %ymm4
        vmovdqa 160(%rdi,%rax), %ymm5
        vmovdqa 192(%rdi,%rax), %ymm6
        vmovdqa 224(%rdi,%rax), %ymm7
        movl $8380417, %edx
        vmovd %edx, %xmm15
        vpbroadcastd %xmm15, %ymm15
        /* Layer 3, distance 16. */
        vpbroadcastd 0(%rsi), %ymm8
        vpbroadcastd 4(%rsi), %ymm9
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
        vpbroadcastd 8(%rsi), %ymm8
        vpbroadcastd 12(%rsi), %ymm9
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
        /* Layer 4, distance 8. */
        vpbroadcastd 16(%rsi), %ymm8
        vpbroadcastd 20(%rsi), %ymm9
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
        vpbroadcastd 24(%rsi), %ymm8
        vpbroadcastd 28(%rsi), %ymm9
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
        vpbroadcastd 32(%rsi), %ymm8
        vpbroadcastd 36(%rsi), %ymm9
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
        vpbroadcastd 40(%rsi), %ymm8
        vpbroadcastd 44(%rsi), %ymm9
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
        /* Layer 5, distance 4. */
        vmovdqa 96(%rsi), %ymm9
        vmovshdup %ymm9, %ymm10
        vmovshdup %ymm4, %ymm12
        vpmuldq %ymm9, %ymm4, %ymm13
        vpmuldq %ymm10, %ymm12, %ymm12
        vpmulld 64(%rsi), %ymm4, %ymm14
        vmovshdup %ymm13, %ymm13
        vpblendd $0xaa, %ymm12, %ymm13, %ymm13
        vpmulld %ymm15, %ymm13, %ymm13
        vpsubd %ymm13, %ymm14, %ymm11
        vpsubd %ymm11, %ymm0, %ymm4
        vpaddd %ymm11, %ymm0, %ymm0
        vmovshdup %ymm5, %ymm12
        vpmuldq %ymm9, %ymm5, %ymm13
        vpmuldq %ymm10, %ymm12, %ymm12
        vpmulld 64(%rsi), %ymm5, %ymm14
        vmovshdup %ymm13, %ymm13
        vpblendd $0xaa, %ymm12, %ymm13, %ymm13
        vpmulld %ymm15, %ymm13, %ymm13
        vpsubd %ymm13, %ymm14, %ymm11
        vpsubd %ymm11, %ymm1, %ymm5
        vpaddd %ymm11, %ymm1, %ymm1
        vmovshdup %ymm6, %ymm12
        vpmuldq %ymm9, %ymm6, %ymm13
        vpmuldq %ymm10, %ymm12, %ymm12
        vpmulld 64(%rsi), %ymm6, %ymm14
        vmovshdup %ymm13, %ymm13
        vpblendd $0xaa, %ymm12, %ymm13, %ymm13
        vpmulld %ymm15, %ymm13, %ymm13
        vpsubd %ymm13, %ymm14, %ymm11
        vpsubd %ymm11, %ymm2, %ymm6
        vpaddd %ymm11, %ymm2, %ymm2
        vmovshdup %ymm7, %ymm12
        vpmuldq %ymm9, %ymm7, %ymm13
        vpmuldq %ymm10, %ymm12, %ymm12
        vpmulld 64(%rsi), %ymm7, %ymm14
        vmovshdup %ymm13, %ymm13
        vpblendd $0xaa, %ymm12, %ymm13, %ymm13
        vpmulld %ymm15, %ymm13, %ymm13
        vpsubd %ymm13, %ymm14, %ymm11
        vpsubd %ymm11, %ymm3, %ymm7
        vpaddd %ymm11, %ymm3, %ymm3
        /* Layer 6, distance 2. */
        vmovdqa 160(%rsi), %ymm9
        vmovshdup %ymm9, %ymm10
        vmovshdup %ymm2, %ymm12
        vpmuldq %ymm9, %ymm2, %ymm13
        vpmuldq %ymm10, %ymm12, %ymm12
        vpmulld 128(%rsi), %ymm2, %ymm14
        vmovshdup %ymm13, %ymm13
        vpblendd $0xaa, %ymm12, %ymm13, %ymm13
        vpmulld %ymm15, %ymm13, %ymm13
        vpsubd %ymm13, %ymm14, %ymm11
        vpsubd %ymm11, %ymm0, %ymm2
        vpaddd %ymm11, %ymm0, %ymm0
        vmovshdup %ymm3, %ymm12
        vpmuldq %ymm9, %ymm3, %ymm13
        vpmuldq %ymm10, %ymm12, %ymm12
        vpmulld 128(%rsi), %ymm3, %ymm14
        vmovshdup %ymm13, %ymm13
        vpblendd $0xaa, %ymm12, %ymm13, %ymm13
        vpmulld %ymm15, %ymm13, %ymm13
        vpsubd %ymm13, %ymm14, %ymm11
        vpsubd %ymm11, %ymm1, %ymm3
        vpaddd %ymm11, %ymm1, %ymm1
        vmovdqa 224(%rsi), %ymm9
        vmovshdup %ymm9, %ymm10
        vmovshdup %ymm6, %ymm12
        vpmuldq %ymm9, %ymm6, %ymm13
        vpmuldq %ymm10, %ymm12, %ymm12
        vpmulld 192(%rsi), %ymm6, %ymm14
        vmovshdup %ymm13, %ymm13
        vpblendd $0xaa, %ymm12, %ymm13, %ymm13
        vpmulld %ymm15, %ymm13, %ymm13
        vpsubd %ymm13, %ymm14, %ymm11
        vpsubd %ymm11, %ymm4, %ymm6
        vpaddd %ymm11, %ymm4, %ymm4
        vmovshdup %ymm7, %ymm12
        vpmuldq %ymm9, %ymm7, %ymm13
        vpmuldq %ymm10, %ymm12, %ymm12
        vpmulld 192(%rsi), %ymm7, %ymm14
        vmovshdup %ymm13, %ymm13
        vpblendd $0xaa, %ymm12, %ymm13, %ymm13
        vpmulld %ymm15, %ymm13, %ymm13
        vpsubd %ymm13, %ymm14, %ymm11
        vpsubd %ymm11, %ymm5, %ymm7
        vpaddd %ymm11, %ymm5, %ymm5
        /* Layer 7, distance 1. */
        vmovdqa 288(%rsi), %ymm9
        vmovshdup %ymm9, %ymm10
        vmovshdup %ymm1, %ymm12
        vpmuldq %ymm9, %ymm1, %ymm13
        vpmuldq %ymm10, %ymm12, %ymm12
        vpmulld 256(%rsi), %ymm1, %ymm14
        vmovshdup %ymm13, %ymm13
        vpblendd $0xaa, %ymm12, %ymm13, %ymm13
        vpmulld %ymm15, %ymm13, %ymm13
        vpsubd %ymm13, %ymm14, %ymm11
        vpsubd %ymm11, %ymm0, %ymm1
        vpaddd %ymm11, %ymm0, %ymm0
        vmovdqa 352(%rsi), %ymm9
        vmovshdup %ymm9, %ymm10
        vmovshdup %ymm3, %ymm12
        vpmuldq %ymm9, %ymm3, %ymm13
        vpmuldq %ymm10, %ymm12, %ymm12
        vpmulld 320(%rsi), %ymm3, %ymm14
        vmovshdup %ymm13, %ymm13
        vpblendd $0xaa, %ymm12, %ymm13, %ymm13
        vpmulld %ymm15, %ymm13, %ymm13
        vpsubd %ymm13, %ymm14, %ymm11
        vpsubd %ymm11, %ymm2, %ymm3
        vpaddd %ymm11, %ymm2, %ymm2
        vmovdqa 416(%rsi), %ymm9
        vmovshdup %ymm9, %ymm10
        vmovshdup %ymm5, %ymm12
        vpmuldq %ymm9, %ymm5, %ymm13
        vpmuldq %ymm10, %ymm12, %ymm12
        vpmulld 384(%rsi), %ymm5, %ymm14
        vmovshdup %ymm13, %ymm13
        vpblendd $0xaa, %ymm12, %ymm13, %ymm13
        vpmulld %ymm15, %ymm13, %ymm13
        vpsubd %ymm13, %ymm14, %ymm11
        vpsubd %ymm11, %ymm4, %ymm5
        vpaddd %ymm11, %ymm4, %ymm4
        vmovdqa 480(%rsi), %ymm9
        vmovshdup %ymm9, %ymm10
        vmovshdup %ymm7, %ymm12
        vpmuldq %ymm9, %ymm7, %ymm13
        vpmuldq %ymm10, %ymm12, %ymm12
        vpmulld 448(%rsi), %ymm7, %ymm14
        vmovshdup %ymm13, %ymm13
        vpblendd $0xaa, %ymm12, %ymm13, %ymm13
        vpmulld %ymm15, %ymm13, %ymm13
        vpsubd %ymm13, %ymm14, %ymm11
        vpsubd %ymm11, %ymm6, %ymm7
        vpaddd %ymm11, %ymm6, %ymm6
        vpunpckldq %ymm1, %ymm0, %ymm8
        vpunpckhdq %ymm1, %ymm0, %ymm9
        vpunpckldq %ymm3, %ymm2, %ymm10
        vpunpckhdq %ymm3, %ymm2, %ymm11
        vpunpckldq %ymm5, %ymm4, %ymm12
        vpunpckhdq %ymm5, %ymm4, %ymm13
        vpunpckldq %ymm7, %ymm6, %ymm14
        vpunpckhdq %ymm7, %ymm6, %ymm15
        vpunpcklqdq %ymm10, %ymm8, %ymm0
        vpunpckhqdq %ymm10, %ymm8, %ymm2
        vpunpcklqdq %ymm11, %ymm9, %ymm1
        vpunpckhqdq %ymm11, %ymm9, %ymm3
        vpunpcklqdq %ymm14, %ymm12, %ymm4
        vpunpckhqdq %ymm14, %ymm12, %ymm6
        vpunpcklqdq %ymm15, %ymm13, %ymm5
        vpunpckhqdq %ymm15, %ymm13, %ymm7
        vperm2i128 $0x20, %ymm4, %ymm0, %ymm8
        vperm2i128 $0x31, %ymm4, %ymm0, %ymm12
        vperm2i128 $0x20, %ymm6, %ymm2, %ymm9
        vperm2i128 $0x31, %ymm6, %ymm2, %ymm13
        vperm2i128 $0x20, %ymm5, %ymm1, %ymm10
        vperm2i128 $0x31, %ymm5, %ymm1, %ymm14
        vperm2i128 $0x20, %ymm7, %ymm3, %ymm11
        vperm2i128 $0x31, %ymm7, %ymm3, %ymm15
        vmovdqa %ymm8, 0(%rdi,%rax)
        vmovdqa %ymm9, 32(%rdi,%rax)
        vmovdqa %ymm10, 64(%rdi,%rax)
        vmovdqa %ymm11, 96(%rdi,%rax)
        vmovdqa %ymm12, 128(%rdi,%rax)
        vmovdqa %ymm13, 160(%rdi,%rax)
        vmovdqa %ymm14, 192(%rdi,%rax)
        vmovdqa %ymm15, 224(%rdi,%rax)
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
