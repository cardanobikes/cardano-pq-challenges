/*
 * Keccak-f[1600] on four lane-interleaved states with AVX2 (word w of state l
 * at 8 * (4w + l)), the rounds of mldsa-native
 * (dev/fips202/x86_64/src/keccak_f1600_x4_avx2_asm.S), with its transposes on entry and
 * exit replaced by straight loads and stores of the interleaved words (cardanobikes). Used here for SLH-DSA-SHAKE-128s's F and H
 * (cardanobikes).
 *
 * Copyright (c) The mlkem-native project authors
 * Copyright (c) The mldsa-native project authors
 * SPDX-License-Identifier: Apache-2.0 OR ISC OR MIT
 *
 * void slh_keccak_f1600_x4i(uint64_t states[100], const uint64_t rc[24],
 *                               const uint64_t rho8[4], const uint64_t rho56[4])
 */

#if defined(__APPLE__)
#define SLH_SYM(s) _##s
#else
#define SLH_SYM(s) s
#endif

.text
.balign 4
.global SLH_SYM(slh_keccak_f1600_x4i)
SLH_SYM(slh_keccak_f1600_x4i):

        .cfi_startproc
        movq %rsp, %r11
        .cfi_def_cfa_register %r11
        andq $-0x20, %rsp
        subq $0x300, %rsp            # imm = 0x300
        vmovdqu 0x0(%rdi), %ymm0
        vmovdqu %ymm0, 0x0(%rsp)
        vmovdqu 0x20(%rdi), %ymm0
        vmovdqu %ymm0, 0x20(%rsp)
        vmovdqu 0x40(%rdi), %ymm0
        vmovdqu %ymm0, 0x40(%rsp)
        vmovdqu 0x60(%rdi), %ymm0
        vmovdqu %ymm0, 0x60(%rsp)
        vmovdqu 0x80(%rdi), %ymm0
        vmovdqu %ymm0, 0x80(%rsp)
        vmovdqu 0xa0(%rdi), %ymm0
        vmovdqu %ymm0, 0xa0(%rsp)
        vmovdqu 0xc0(%rdi), %ymm0
        vmovdqu %ymm0, 0xc0(%rsp)
        vmovdqu 0x120(%rdi), %ymm0
        vmovdqu %ymm0, 0xe0(%rsp)
        vmovdqu 0x140(%rdi), %ymm0
        vmovdqu %ymm0, 0x100(%rsp)
        vmovdqu 0x1a0(%rdi), %ymm0
        vmovdqu %ymm0, 0x120(%rsp)
        vmovdqu 0x1c0(%rdi), %ymm0
        vmovdqu %ymm0, 0x140(%rsp)
        vmovdqu 0x200(%rdi), %ymm0
        vmovdqu %ymm0, 0x160(%rsp)
        vmovdqu 0x220(%rdi), %ymm0
        vmovdqu %ymm0, 0x180(%rsp)
        vmovdqu 0x260(%rdi), %ymm0
        vmovdqu %ymm0, 0x1a0(%rsp)
        vmovdqu 0x280(%rdi), %ymm0
        vmovdqu %ymm0, 0x1c0(%rsp)
        vmovdqu 0x2e0(%rdi), %ymm0
        vmovdqu %ymm0, 0x1e0(%rsp)
        vmovdqu 0xe0(%rdi), %ymm10
        vmovdqu 0x100(%rdi), %ymm14
        vmovdqu 0x100(%rdi), %ymm11
        vmovdqu 0x160(%rdi), %ymm8
        vmovdqu 0x180(%rdi), %ymm15
        vmovdqu 0x1e0(%rdi), %ymm9
        vmovdqu 0x240(%rdi), %ymm13
        vmovdqu 0x280(%rdi), %ymm12
        vmovdqu 0x2a0(%rdi), %ymm3
        vmovdqu 0x2c0(%rdi), %ymm7
        vmovdqu 0x2e0(%rdi), %ymm4
        vmovdqu 0x300(%rdi), %ymm2
        movq $0x0, %r10
Lmld_keccak_f1600_x4_avx2:
        vmovdqu 0xa0(%rsp), %ymm4
        vpxor 0x1c0(%rsp), %ymm9, %ymm0
        vmovdqu %ymm9, 0x200(%rsp)
        vmovdqu %ymm10, %ymm9
        vmovdqu 0xc0(%rsp), %ymm11
        vmovdqu 0x160(%rsp), %ymm12
        vmovdqu %ymm3, 0x240(%rsp)
        vpxor 0x100(%rsp), %ymm4, %ymm1
        vmovdqu 0x40(%rsp), %ymm10
        vmovdqu %ymm4, 0x220(%rsp)
        vpxor %ymm3, %ymm12, %ymm12
        vmovdqu 0x20(%rsp), %ymm6
        vmovdqu 0x140(%rsp), %ymm4
        vmovdqu %ymm14, 0x2a0(%rsp)
        vpxor %ymm1, %ymm0, %ymm0
        vpxor %ymm8, %ymm11, %ymm1
        vpxor 0x180(%rsp), %ymm7, %ymm11
        vmovdqu %ymm10, 0x280(%rsp)
        vpxor %ymm1, %ymm12, %ymm12
        vpxor %ymm15, %ymm9, %ymm1
        vmovdqu 0xe0(%rsp), %ymm3
        vmovdqu %ymm8, 0x260(%rsp)
        vpxor %ymm1, %ymm11, %ymm11
        vpxor 0x120(%rsp), %ymm14, %ymm1
        vpxor %ymm6, %ymm12, %ymm12
        vmovdqu 0x60(%rsp), %ymm8
        vpxor %ymm10, %ymm11, %ymm11
        vpxor 0x1e0(%rsp), %ymm13, %ymm10
        vpxor %ymm4, %ymm3, %ymm3
        vmovdqu %ymm4, 0x2c0(%rsp)
        vpsrlq $0x3f, %ymm12, %ymm4
        vpsrlq $0x3f, %ymm11, %ymm5
        vpxor (%rsp), %ymm0, %ymm0
        vpxor %ymm1, %ymm10, %ymm10
        vmovdqu 0x80(%rsp), %ymm1
        vpxor %ymm8, %ymm10, %ymm10
        vmovdqu %ymm1, %ymm14
        vpxor 0x1a0(%rsp), %ymm2, %ymm1
        vmovdqu %ymm14, 0x2e0(%rsp)
        vpxor %ymm3, %ymm1, %ymm1
        vpsllq $0x1, %ymm12, %ymm3
        vpor %ymm4, %ymm3, %ymm3
        vpsllq $0x1, %ymm11, %ymm4
        vpxor %ymm1, %ymm14, %ymm1
        vpor %ymm5, %ymm4, %ymm4
        vpsrlq $0x3f, %ymm10, %ymm14
        vpxor %ymm1, %ymm3, %ymm3
        vpsllq $0x1, %ymm10, %ymm5
        vpxor %ymm0, %ymm4, %ymm4
        vpor %ymm5, %ymm14, %ymm5
        vpxor %ymm6, %ymm4, %ymm6
        vpxor %ymm5, %ymm12, %ymm5
        vpsrlq $0x3f, %ymm1, %ymm12
        vpsllq $0x1, %ymm1, %ymm1
        vpxor %ymm7, %ymm5, %ymm7
        vpxor %ymm5, %ymm9, %ymm9
        vpor %ymm1, %ymm12, %ymm1
        vpxor (%rsp), %ymm3, %ymm12
        vpxor %ymm1, %ymm11, %ymm1
        vpsrlq $0x3f, %ymm0, %ymm11
        vpsllq $0x1, %ymm0, %ymm0
        vpxor %ymm1, %ymm13, %ymm13
        vpxor %ymm1, %ymm8, %ymm8
        vpor %ymm0, %ymm11, %ymm0
        vpxor %ymm0, %ymm10, %ymm0
        vpxor 0xc0(%rsp), %ymm4, %ymm10
        vpxor %ymm2, %ymm0, %ymm2
        vpsrlq $0x14, %ymm10, %ymm11
        vpsllq $0x2c, %ymm10, %ymm10
        vpor %ymm11, %ymm10, %ymm10
        vpxor %ymm5, %ymm15, %ymm11
        vpbroadcastq (%rsi), %ymm15
        vpsrlq $0x15, %ymm11, %ymm14
        vpsllq $0x2b, %ymm11, %ymm11
        vpor %ymm14, %ymm11, %ymm11
        vpandn %ymm11, %ymm10, %ymm14
        vpxor %ymm15, %ymm14, %ymm14
        vpxor %ymm12, %ymm14, %ymm15
        vpsrlq $0x2b, %ymm13, %ymm14
        vpsllq $0x15, %ymm13, %ymm13
        vmovdqu %ymm15, (%rsp)
        vpor %ymm14, %ymm13, %ymm13
        vpandn %ymm13, %ymm11, %ymm14
        vpxor %ymm10, %ymm14, %ymm15
        vpsrlq $0x32, %ymm2, %ymm14
        vpsllq $0xe, %ymm2, %ymm2
        vmovdqu %ymm15, 0x20(%rsp)
        vpor %ymm2, %ymm14, %ymm2
        vpandn %ymm2, %ymm13, %ymm14
        vpxor %ymm11, %ymm14, %ymm11
        vmovdqu %ymm11, 0x40(%rsp)
        vpandn %ymm12, %ymm2, %ymm11
        vpandn %ymm10, %ymm12, %ymm12
        vpxor %ymm13, %ymm11, %ymm11
        vmovdqu %ymm11, 0x60(%rsp)
        vpxor %ymm2, %ymm12, %ymm11
        vpsrlq $0x24, %ymm8, %ymm2
        vpsllq $0x1c, %ymm8, %ymm8
        vmovdqu %ymm11, 0x80(%rsp)
        vpor %ymm2, %ymm8, %ymm8
        vpxor 0xe0(%rsp), %ymm0, %ymm2
        vpsrlq $0x2c, %ymm2, %ymm10
        vpsllq $0x14, %ymm2, %ymm2
        vpor %ymm2, %ymm10, %ymm2
        vpxor 0x100(%rsp), %ymm3, %ymm10
        vpsrlq $0x3d, %ymm10, %ymm11
        vpsllq $0x3, %ymm10, %ymm10
        vpor %ymm11, %ymm10, %ymm10
        vpandn %ymm10, %ymm2, %ymm11
        vpxor %ymm8, %ymm11, %ymm11
        vmovdqu %ymm11, 0xa0(%rsp)
        vpxor 0x160(%rsp), %ymm4, %ymm11
        vpsrlq $0x13, %ymm11, %ymm12
        vpsllq $0x2d, %ymm11, %ymm11
        vpor %ymm12, %ymm11, %ymm11
        vpandn %ymm11, %ymm10, %ymm12
        vpxor %ymm2, %ymm12, %ymm12
        vmovdqu %ymm12, 0xc0(%rsp)
        vpsrlq $0x3, %ymm7, %ymm12
        vpsllq $0x3d, %ymm7, %ymm7
        vpor %ymm7, %ymm12, %ymm7
        vpandn %ymm7, %ymm11, %ymm12
        vpxor %ymm10, %ymm12, %ymm10
        vpandn %ymm8, %ymm7, %ymm12
        vpandn %ymm2, %ymm8, %ymm8
        vpsrlq $0x3f, %ymm6, %ymm2
        vpsllq $0x1, %ymm6, %ymm6
        vpxor %ymm11, %ymm12, %ymm14
        vpor %ymm2, %ymm6, %ymm6
        vpsrlq $0x3a, %ymm9, %ymm2
        vpxor %ymm7, %ymm8, %ymm12
        vpsllq $0x6, %ymm9, %ymm9
        vmovdqu %ymm12, 0xe0(%rsp)
        vpxor 0x1a0(%rsp), %ymm0, %ymm7
        vpor %ymm2, %ymm9, %ymm9
        vpxor 0x120(%rsp), %ymm1, %ymm2
        vpshufb (%rdx), %ymm7, %ymm7
        vpsrlq $0x27, %ymm2, %ymm11
        vpsllq $0x19, %ymm2, %ymm2
        vpor %ymm2, %ymm11, %ymm11
        vpandn %ymm11, %ymm9, %ymm2
        vpandn %ymm7, %ymm11, %ymm8
        vpxor %ymm6, %ymm2, %ymm12
        vpxor 0x1c0(%rsp), %ymm3, %ymm2
        vpxor %ymm9, %ymm8, %ymm8
        vmovdqu %ymm12, 0x100(%rsp)
        vpsrlq $0x2e, %ymm2, %ymm12
        vpsllq $0x12, %ymm2, %ymm2
        vpor %ymm2, %ymm12, %ymm2
        vpandn %ymm2, %ymm7, %ymm12
        vpxor %ymm11, %ymm12, %ymm15
        vpandn %ymm6, %ymm2, %ymm11
        vpandn %ymm9, %ymm6, %ymm6
        vpxor %ymm7, %ymm11, %ymm12
        vmovdqu %ymm12, 0x120(%rsp)
        vpxor %ymm2, %ymm6, %ymm12
        vpxor 0x2e0(%rsp), %ymm0, %ymm6
        vpxor 0x2c0(%rsp), %ymm0, %ymm0
        vmovdqu %ymm12, 0x140(%rsp)
        vpsrlq $0x25, %ymm6, %ymm2
        vpsllq $0x1b, %ymm6, %ymm6
        vpor %ymm6, %ymm2, %ymm2
        vpxor 0x220(%rsp), %ymm3, %ymm6
        vpxor 0x200(%rsp), %ymm3, %ymm3
        vpsrlq $0x1c, %ymm6, %ymm7
        vpsllq $0x24, %ymm6, %ymm6
        vpor %ymm6, %ymm7, %ymm7
        vpxor 0x260(%rsp), %ymm4, %ymm6
        vpxor 0x240(%rsp), %ymm4, %ymm4
        vpsrlq $0x36, %ymm6, %ymm12
        vpsllq $0xa, %ymm6, %ymm6
        vpor %ymm6, %ymm12, %ymm12
        vpxor 0x180(%rsp), %ymm5, %ymm6
        vpxor 0x280(%rsp), %ymm5, %ymm5
        vpandn %ymm12, %ymm7, %ymm9
        vpsrlq $0x31, %ymm6, %ymm11
        vpsllq $0xf, %ymm6, %ymm6
        vpxor %ymm2, %ymm9, %ymm9
        vpor %ymm6, %ymm11, %ymm11
        vpandn %ymm11, %ymm12, %ymm6
        vpxor %ymm7, %ymm6, %ymm6
        vmovdqu %ymm6, 0x160(%rsp)
        vpxor 0x1e0(%rsp), %ymm1, %ymm6
        vpxor 0x2a0(%rsp), %ymm1, %ymm1
        vpshufb (%rcx), %ymm6, %ymm6
        vpandn %ymm6, %ymm11, %ymm13
        vpxor %ymm12, %ymm13, %ymm13
        vmovdqu %ymm13, 0x180(%rsp)
        vpandn %ymm2, %ymm6, %ymm13
        vpandn %ymm7, %ymm2, %ymm2
        vpxor %ymm6, %ymm2, %ymm2
        vpsrlq $0x3e, %ymm4, %ymm6
        vpxor %ymm11, %ymm13, %ymm13
        vmovdqu %ymm2, 0x1a0(%rsp)
        vpsrlq $0x2, %ymm5, %ymm2
        vpsllq $0x3e, %ymm5, %ymm5
        vpor %ymm5, %ymm2, %ymm2
        vpsrlq $0x9, %ymm1, %ymm5
        vpsllq $0x37, %ymm1, %ymm1
        vpsllq $0x2, %ymm4, %ymm4
        vpor %ymm1, %ymm5, %ymm1
        vpsrlq $0x19, %ymm0, %ymm5
        vpor %ymm4, %ymm6, %ymm4
        vpsllq $0x27, %ymm0, %ymm0
        vpor %ymm0, %ymm5, %ymm5
        vpandn %ymm5, %ymm1, %ymm0
        vpxor %ymm2, %ymm0, %ymm0
        vmovdqu %ymm0, 0x1c0(%rsp)
        vpsrlq $0x17, %ymm3, %ymm0
        vpsllq $0x29, %ymm3, %ymm3
        vpor %ymm3, %ymm0, %ymm0
        vpandn %ymm4, %ymm0, %ymm7
        vpandn %ymm0, %ymm5, %ymm3
        vpxor %ymm5, %ymm7, %ymm7
        vpandn %ymm2, %ymm4, %ymm5
        vpandn %ymm1, %ymm2, %ymm2
        vpxor %ymm0, %ymm5, %ymm5
        vpxor %ymm1, %ymm3, %ymm3
        vpxor %ymm4, %ymm2, %ymm2
        vmovdqu %ymm5, 0x1e0(%rsp)
        addq $0x8, %rsi
        addq $0x1, %r10
        cmpq $0x18, %r10
        jne Lmld_keccak_f1600_x4_avx2
        vmovdqu 0x0(%rsp), %ymm0
        vmovdqu %ymm0, 0x0(%rdi)
        vmovdqu 0x20(%rsp), %ymm0
        vmovdqu %ymm0, 0x20(%rdi)
        vmovdqu 0x40(%rsp), %ymm0
        vmovdqu %ymm0, 0x40(%rdi)
        vmovdqu 0x60(%rsp), %ymm0
        vmovdqu %ymm0, 0x60(%rdi)
        vmovdqu 0x80(%rsp), %ymm0
        vmovdqu %ymm0, 0x80(%rdi)
        vmovdqu 0xa0(%rsp), %ymm0
        vmovdqu %ymm0, 0xa0(%rdi)
        vmovdqu 0xc0(%rsp), %ymm0
        vmovdqu %ymm0, 0xc0(%rdi)
        vmovdqu %ymm10, 0xe0(%rdi)
        vmovdqu %ymm14, 0x100(%rdi)
        vmovdqu 0xe0(%rsp), %ymm0
        vmovdqu %ymm0, 0x120(%rdi)
        vmovdqu 0x100(%rsp), %ymm0
        vmovdqu %ymm0, 0x140(%rdi)
        vmovdqu %ymm8, 0x160(%rdi)
        vmovdqu %ymm15, 0x180(%rdi)
        vmovdqu 0x120(%rsp), %ymm0
        vmovdqu %ymm0, 0x1a0(%rdi)
        vmovdqu 0x140(%rsp), %ymm0
        vmovdqu %ymm0, 0x1c0(%rdi)
        vmovdqu %ymm9, 0x1e0(%rdi)
        vmovdqu 0x160(%rsp), %ymm0
        vmovdqu %ymm0, 0x200(%rdi)
        vmovdqu 0x180(%rsp), %ymm0
        vmovdqu %ymm0, 0x220(%rdi)
        vmovdqu %ymm13, 0x240(%rdi)
        vmovdqu 0x1a0(%rsp), %ymm0
        vmovdqu %ymm0, 0x260(%rdi)
        vmovdqu 0x1c0(%rsp), %ymm0
        vmovdqu %ymm0, 0x280(%rdi)
        vmovdqu %ymm3, 0x2a0(%rdi)
        vmovdqu %ymm7, 0x2c0(%rdi)
        vmovdqu 0x1e0(%rsp), %ymm0
        vmovdqu %ymm0, 0x2e0(%rdi)
        vmovdqu %ymm2, 0x300(%rdi)
        vzeroupper
        movq %r11, %rsp
        .cfi_def_cfa_register %rsp
        retq
        .cfi_endproc

#if defined(__ELF__)
.size SLH_SYM(slh_keccak_f1600_x4i), .-SLH_SYM(slh_keccak_f1600_x4i)
.section .note.GNU-stack,"",%progbits
#endif
