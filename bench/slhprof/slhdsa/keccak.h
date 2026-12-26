/*
 * Keccak-f[1600] (FIPS 202 section 3), written once for any lane type: the
 * including unit defines KV (the type), KXOR, KANDN (~a & b), KROL and KSET
 * (a 64-bit constant), then instantiates SLH_KECCAK_F1600(name).
 * Derived from pq-code-package/slhdsa-c @ 4d41884 (Copyright (c) The slhdsa-c
 * project authors), reduced to the verify of one parameter set. See NOTICE.
 * SPDX-License-Identifier: Apache-2.0 OR ISC OR MIT
 */
#ifndef SLH_KECCAK_H
#define SLH_KECCAK_H

#include <stdint.h>

static const uint64_t slh_keccak_rc[24] = {
    0x0000000000000001ull, 0x0000000000008082ull, 0x800000000000808aull, 0x8000000080008000ull,
    0x000000000000808bull, 0x0000000080000001ull, 0x8000000080008081ull, 0x8000000000008009ull,
    0x000000000000008aull, 0x0000000000000088ull, 0x0000000080008009ull, 0x000000008000000aull,
    0x000000008000808bull, 0x800000000000008bull, 0x8000000000008089ull, 0x8000000000008003ull,
    0x8000000000008002ull, 0x8000000000000080ull, 0x000000000000800aull, 0x800000008000000aull,
    0x8000000080008081ull, 0x8000000000008080ull, 0x0000000080000001ull, 0x8000000080008008ull};

#define SLH_X5(a, b, c, d, e) KXOR(KXOR(KXOR(a, b), KXOR(c, d)), e)
/* b[y + 5x'] row y of chi, from the five lanes rho and pi bring to it. */
#define SLH_CHI(y, b0, b1, b2, b3, b4)      \
  do                                        \
  {                                         \
    KV p0 = b0, p1 = b1, p2 = b2, p3 = b3, p4 = b4; \
    t[(y) + 0] = KXOR(p0, KANDN(p1, p2));   \
    t[(y) + 1] = KXOR(p1, KANDN(p2, p3));   \
    t[(y) + 2] = KXOR(p2, KANDN(p3, p4));   \
    t[(y) + 3] = KXOR(p3, KANDN(p4, p0));   \
    t[(y) + 4] = KXOR(p4, KANDN(p0, p1));   \
  } while (0)
#define SLH_L(i, x, n) KROL(KXOR(s[i], d[x]), n)

#define SLH_KECCAK_F1600(name)                                                             \
  static void name(KV s[25])                                                               \
  {                                                                                        \
    unsigned r, i;                                                                         \
    for (r = 0; r < 24; r++)                                                               \
    {                                                                                      \
      KV c[5], d[5], t[25];                                                                \
      for (i = 0; i < 5; i++)                                                              \
      {                                                                                    \
        c[i] = SLH_X5(s[i], s[i + 5], s[i + 10], s[i + 15], s[i + 20]);                    \
      }                                                                                    \
      d[0] = KXOR(c[4], KROL(c[1], 1));                                                    \
      d[1] = KXOR(c[0], KROL(c[2], 1));                                                    \
      d[2] = KXOR(c[1], KROL(c[3], 1));                                                    \
      d[3] = KXOR(c[2], KROL(c[4], 1));                                                    \
      d[4] = KXOR(c[3], KROL(c[0], 1));                                                    \
      SLH_CHI(0, KXOR(s[0], d[0]), SLH_L(6, 1, 44), SLH_L(12, 2, 43), SLH_L(18, 3, 21),    \
              SLH_L(24, 4, 14));                                                           \
      SLH_CHI(5, SLH_L(3, 3, 28), SLH_L(9, 4, 20), SLH_L(10, 0, 3), SLH_L(16, 1, 45),      \
              SLH_L(22, 2, 61));                                                           \
      SLH_CHI(10, SLH_L(1, 1, 1), SLH_L(7, 2, 6), SLH_L(13, 3, 25), SLH_L(19, 4, 8),       \
              SLH_L(20, 0, 18));                                                           \
      SLH_CHI(15, SLH_L(4, 4, 27), SLH_L(5, 0, 36), SLH_L(11, 1, 10), SLH_L(17, 2, 15),    \
              SLH_L(23, 3, 56));                                                           \
      SLH_CHI(20, SLH_L(2, 2, 62), SLH_L(8, 3, 55), SLH_L(14, 4, 39), SLH_L(15, 0, 41),    \
              SLH_L(21, 1, 2));                                                            \
      t[0] = KXOR(t[0], KSET(slh_keccak_rc[r]));                                           \
      for (i = 0; i < 25; i++)                                                             \
      {                                                                                    \
        s[i] = t[i];                                                                       \
      }                                                                                    \
    }                                                                                      \
  }

/* A scalar Keccak-f[1600] with each round's lanes in local variables and
 * rho and pi folded into the chi groups (cardanobikes): about 1.8 times as
 * fast as SLH_KECCAK_F1600 over uint64_t, which copies the state through an
 * array each round. */
#define SLH_ROL(x, n) (((x) << (n)) | ((x) >> (64 - (n))))
#define SLH_KROUND(A,r) do { \
  uint64_t C0 = A[0]^A[5]^A[10]^A[15]^A[20]; \
  uint64_t C1 = A[1]^A[6]^A[11]^A[16]^A[21]; \
  uint64_t C2 = A[2]^A[7]^A[12]^A[17]^A[22]; \
  uint64_t C3 = A[3]^A[8]^A[13]^A[18]^A[23]; \
  uint64_t C4 = A[4]^A[9]^A[14]^A[19]^A[24]; \
  uint64_t D0 = C4^SLH_ROL(C1,1), D1 = C0^SLH_ROL(C2,1), D2 = C1^SLH_ROL(C3,1); \
  uint64_t D3 = C2^SLH_ROL(C4,1), D4 = C3^SLH_ROL(C0,1); \
  uint64_t B0 = A[0]^D0; \
  uint64_t B1 = SLH_ROL(A[6]^D1,44); \
  uint64_t B2 = SLH_ROL(A[12]^D2,43); \
  uint64_t B3 = SLH_ROL(A[18]^D3,21); \
  uint64_t B4 = SLH_ROL(A[24]^D4,14); \
  uint64_t E0,E1,E2,E3,E4; \
  E0 = B0^(~B1&B2)^(r); E1 = B1^(~B2&B3); E2 = B2^(~B3&B4); E3 = B3^(~B4&B0); E4 = B4^(~B0&B1); \
  B0 = SLH_ROL(A[3]^D3,28); B1 = SLH_ROL(A[9]^D4,20); B2 = SLH_ROL(A[10]^D0,3); \
  B3 = SLH_ROL(A[16]^D1,45); B4 = SLH_ROL(A[22]^D2,61); \
  uint64_t F0 = B0^(~B1&B2), F1 = B1^(~B2&B3), F2 = B2^(~B3&B4), F3 = B3^(~B4&B0), F4 = B4^(~B0&B1); \
  B0 = SLH_ROL(A[1]^D1,1); B1 = SLH_ROL(A[7]^D2,6); B2 = SLH_ROL(A[13]^D3,25); \
  B3 = SLH_ROL(A[19]^D4,8); B4 = SLH_ROL(A[20]^D0,18); \
  uint64_t G0 = B0^(~B1&B2), G1 = B1^(~B2&B3), G2 = B2^(~B3&B4), G3 = B3^(~B4&B0), G4 = B4^(~B0&B1); \
  B0 = SLH_ROL(A[4]^D4,27); B1 = SLH_ROL(A[5]^D0,36); B2 = SLH_ROL(A[11]^D1,10); \
  B3 = SLH_ROL(A[17]^D2,15); B4 = SLH_ROL(A[23]^D3,56); \
  uint64_t H0 = B0^(~B1&B2), H1 = B1^(~B2&B3), H2 = B2^(~B3&B4), H3 = B3^(~B4&B0), H4 = B4^(~B0&B1); \
  B0 = SLH_ROL(A[2]^D2,62); B1 = SLH_ROL(A[8]^D3,55); B2 = SLH_ROL(A[14]^D4,39); \
  B3 = SLH_ROL(A[15]^D0,41); B4 = SLH_ROL(A[21]^D1,2); \
  A[20] = B0^(~B1&B2); A[21] = B1^(~B2&B3); A[22] = B2^(~B3&B4); A[23] = B3^(~B4&B0); A[24] = B4^(~B0&B1); \
  A[0]=E0; A[1]=E1; A[2]=E2; A[3]=E3; A[4]=E4; \
  A[5]=F0; A[6]=F1; A[7]=F2; A[8]=F3; A[9]=F4; \
  A[10]=G0; A[11]=G1; A[12]=G2; A[13]=G3; A[14]=G4; \
  A[15]=H0; A[16]=H1; A[17]=H2; A[18]=H3; A[19]=H4; \
} while (0)

static void slh_keccak_fast(uint64_t A[25])
{
  unsigned r;
  for (r = 0; r < 24; r++)
  {
    SLH_KROUND(A, slh_keccak_rc[r]);
  }
}

#endif
