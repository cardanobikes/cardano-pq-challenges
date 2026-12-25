#include <stdint.h>
#include <x86intrin.h>
uint64_t pt[8];
/*
 * The x86_64 entry: SLH-DSA-SHA2-128s verify over the SHA extensions, with
 * independent hashes run four at a time (cardanobikes, after the reference).
 *
 * - WOTS+ chains: the 35 chains of a layer go through four lanes, longest
 *   first; a lane that finishes its chain takes the next one.
 * - FORS: the 14 trees climb in groups of four, level by level.
 * - The serial rest (H_msg, T_l, the XMSS path) keeps the reference's code,
 *   except that H, one block, runs from the midstate directly.
 *
 * Derived from pq-code-package/slhdsa-c @ 4d41884 (Copyright (c) The slhdsa-c
 * project authors), reduced to the verify of one parameter set. See NOTICE.
 * SPDX-License-Identifier: Apache-2.0 OR ISC OR MIT
 */
#include "pqverify.h"

#include "sha256_ni.h"
#include "sha256x.h"

#include "../slhdsa/sha2.h"

/* An F block: ADRSc (22), value (16), padding; the length is fixed. */
static void slh_fblock(uint8_t b[64], const struct slh_adrs *a, const uint8_t v[SLH_N])
{
  memset(b, 0, 64);
  slh_adrsc(b, a);
  memcpy(b + 22, v, SLH_N);
  b[38] = 0x80;
  slh_store32(b + 60, 8 * (64 + 38));
}

/* An H block: ADRSc (22), the ordered pair (32), padding. */
static void slh_hblock(uint8_t b[64], const struct slh_adrs *a, const uint8_t l[SLH_N],
                       const uint8_t r[SLH_N], uint32_t bit)
{
  memset(b, 0, 64);
  slh_adrsc(b, a);
  slh_order(b + 22, l, r, bit);
  b[54] = 0x80;
  slh_store32(b + 60, 8 * (64 + 54));
}

/* The 35 chain ends of one layer. Each lane keeps its chain's block in
 * registers as big-endian words; a step changes only the hash address (in
 * W5) and the value (W5 low half to W9), rebuilt from the digest words. */
#define SLH_CQR(L, i)                                                                    \
  do                                                                                     \
  {                                                                                      \
    __m128i w_ = s##L[(i) & 3];                                                          \
    if ((i) >= 4)                                                                        \
    {                                                                                    \
      __m128i m3_ = s##L[((i) + 3) & 3];                                                 \
      w_ = pqv_sha256msg1(w_, s##L[((i) + 1) & 3]);                                      \
      w_ = _mm_add_epi32(w_, _mm_alignr_epi8(m3_, s##L[((i) + 2) & 3], 4));              \
      w_ = pqv_sha256msg2(w_, m3_);                                                      \
      s##L[(i) & 3] = w_;                                                                \
    }                                                                                    \
    w_ = _mm_add_epi32(w_, kw_);                                                         \
    c##L = pqv_sha256rnds2(c##L, a##L, w_);                                              \
    a##L = pqv_sha256rnds2(a##L, c##L, _mm_shuffle_epi32(w_, 0x0e));                     \
  } while (0)
#define SLH_C4(i)                                                                        \
  do                                                                                     \
  {                                                                                      \
    const __m128i kw_ = SLH_KW(i);                                                       \
    SLH_CQR(0, i);                                                                       \
    SLH_CQR(1, i);                                                                       \
    SLH_CQR(2, i);                                                                       \
    SLH_CQR(3, i);                                                                       \
  } while (0)
/* The digest's A, B, C, D as words (low lane first). */
#define SLH_ABCD(L)                                                                      \
  _mm_unpacklo_epi64(_mm_shuffle_epi32(_mm_add_epi32(a##L, mid->abef), 0x0b),            \
                     _mm_shuffle_epi32(_mm_add_epi32(c##L, mid->cdgh), 0x0b))
#define SLH_LANE_START(L)                                                                \
  do                                                                                     \
  {                                                                                      \
    s##L[0] = M[L][0];                                                                   \
    s##L[1] = M[L][1];                                                                   \
    s##L[2] = M[L][2];                                                                   \
    s##L[3] = M[L][3];                                                                   \
    a##L = mid->sabef;                                                                   \
    c##L = mid->scdgh;                                                                   \
  } while (0)
#define SLH_LANE_LOAD(L)                                                                 \
  do                                                                                     \
  {                                                                                      \
    cur[L] = next < n ? (int)order[next++] : -1;                                         \
    if (cur[L] >= 0)                                                                     \
    {                                                                                    \
      const uint8_t *b_ = blk[cur[L]];                                                   \
      M[L][0] = _mm_shuffle_epi8(_mm_loadu_si128((const __m128i *)(const void *)b_), bs);  \
      M[L][1] = _mm_shuffle_epi8(_mm_loadu_si128((const __m128i *)(const void *)(b_ + 16)), bs); \
      M[L][2] = _mm_shuffle_epi8(_mm_loadu_si128((const __m128i *)(const void *)(b_ + 32)), bs); \
      M[L][3] = _mm_shuffle_epi8(_mm_loadu_si128((const __m128i *)(const void *)(b_ + 48)), bs); \
      K[L] = _mm_and_si128(M[L][1], keep);                                               \
      left[L] = (unsigned)(15 - d[cur[L]]);                                              \
    }                                                                                    \
  } while (0)
#define SLH_LANE_STEP(L)                                                                 \
  do                                                                                     \
  {                                                                                      \
    if (cur[L] >= 0)                                                                     \
    {                                                                                    \
      __m128i v_ = SLH_ABCD(L), hi_ = _mm_srli_epi32(v_, 16), lo_ = _mm_slli_epi32(v_, 16); \
      if (--left[L] == 0)                                                                \
      {                                                                                  \
        _mm_storeu_si128((__m128i *)(void *)(out + (unsigned)cur[L] * SLH_N),           \
                         _mm_shuffle_epi8(v_, bs));                                      \
        SLH_LANE_LOAD(L);                                                                \
      }                                                                                  \
      else                                                                               \
      {                                                                                  \
        K[L] = _mm_add_epi32(K[L], inc);                                                 \
        M[L][1] = _mm_or_si128(K[L], _mm_or_si128(_mm_slli_si128(hi_, 4), _mm_slli_si128(lo_, 8))); \
        M[L][2] = _mm_or_si128(pad, _mm_or_si128(_mm_srli_si128(hi_, 12), _mm_srli_si128(lo_, 8))); \
      }                                                                                  \
    }                                                                                    \
  } while (0)

static void slh_wots_ends4(const struct slh_mid *mid0, uint8_t out[SLH_LEN * SLH_N],
                           const uint8_t *sig, const uint8_t digit[SLH_LEN],
                           const struct slh_adrs *wots)
{
  const __m128i bs = SLH_BSWAP;
  const __m128i keep = _mm_set_epi32(0, 0, (int)0xffff0000u, -1);
  const __m128i inc = _mm_set_epi32(0, 0, 0x10000, 0);
  const __m128i pad = _mm_set_epi32(0, 0, 0x8000, 0);
  uint8_t blk[SLH_LEN][64], d[SLH_LEN];
  unsigned order[SLH_LEN], left[4] = {0, 0, 0, 0}, n = 0, next = 0, v, i;
  int cur[4];
  __m128i M[4][4], K[4];
  struct slh_mid mid1;
  const struct slh_mid *mid = &mid1;
  struct slh_adrs a = *wots;

  memcpy(d, digit, sizeof d);
  /* Exemption (3): FIPS 205 makes each chain's length its digit; the lanes
   * are scheduled on those lengths. */
  PQV_DECLASSIFY(d, sizeof d);
  for (i = 0; i < SLH_LEN; i++)
  {
    a.w[6] = i;
    a.w[7] = d[i];
    slh_fblock(blk[i], &a, sig + i * SLH_N);
    if (d[i] == 15)
    {
      memcpy(out + i * SLH_N, sig + i * SLH_N, SLH_N);
    }
  }
  /* Longest chains first, so the lanes run out together. */
  for (v = 0; v < 15; v++)
  {
    for (i = 0; i < SLH_LEN; i++)
    {
      if (d[i] == v)
      {
        order[n++] = i;
      }
    }
  }
  mid1 = *mid0;
  slh_mid_prefix(&mid1, blk[0]);
  memset(M, 0, sizeof M);
  memset(K, 0, sizeof K);
  SLH_LANE_LOAD(0);
  SLH_LANE_LOAD(1);
  SLH_LANE_LOAD(2);
  SLH_LANE_LOAD(3);
  _mm256_zeroupper();
  while ((cur[0] & cur[1] & cur[2] & cur[3]) >= 0 || cur[0] >= 0 || cur[1] >= 0 ||
         cur[2] >= 0 || cur[3] >= 0)
  {
    __m128i s0[4], s1[4], s2[4], s3[4], a0, a1, a2, a3, c0, c1, c2, c3;
    SLH_LANE_START(0);
    SLH_LANE_START(1);
    SLH_LANE_START(2);
    SLH_LANE_START(3);
    SLH_C4(1); SLH_C4(2); SLH_C4(3);
    SLH_C4(4); SLH_C4(5); SLH_C4(6); SLH_C4(7);
    SLH_C4(8); SLH_C4(9); SLH_C4(10); SLH_C4(11);
    SLH_C4(12); SLH_C4(13); SLH_C4(14); SLH_C4(15);
    SLH_LANE_STEP(0);
    SLH_LANE_STEP(1);
    SLH_LANE_STEP(2);
    SLH_LANE_STEP(3);
  }
}

/* The 14 FORS roots, four trees at a time. */
static void slh_fors_roots4(const struct slh_mid *mid0, uint8_t out[SLH_K * SLH_N],
                            const uint8_t *sig, const uint32_t index[SLH_K],
                            const struct slh_adrs *fors)
{
  uint8_t blk[4][64], node[4][SLH_N];
  unsigned t0, l, j;
  struct slh_mid mid1 = *mid0;
  const struct slh_mid *mid = &mid1;
  for (t0 = 0; t0 < SLH_K; t0 += 4)
  {
    unsigned g = SLH_K - t0 < 4 ? SLH_K - t0 : 4;
    struct slh_adrs a[4];
    for (l = 0; l < g; l++)
    {
      unsigned t = t0 + l;
      a[l] = *fors;
      a[l].w[6] = 0;
      a[l].w[7] = ((uint32_t)t << SLH_A) + index[t];
      slh_fblock(blk[l], &a[l], sig + t * SLH_FORS_TREE_BYTES);
    }
    if (t0 == 0)
    {
      slh_mid_prefix(&mid1, blk[0]);
    }
    for (j = 0; j <= SLH_A; j++)
    {
      if (g == 4)
      {
        slh_x4(mid, blk[0], blk[1], blk[2], blk[3], node[0], node[1], node[2], node[3]);
      }
      else
      {
        slh_x2(mid, blk[0], blk[1], node[0], node[1]);
      }
      if (j == SLH_A)
      {
        break;
      }
      for (l = 0; l < g; l++)
      {
        unsigned t = t0 + l;
        a[l].w[6] = j + 1;
        a[l].w[7] >>= 1;
        slh_hblock(blk[l], &a[l], node[l], sig + t * SLH_FORS_TREE_BYTES + (j + 1) * SLH_N,
                   index[t] >> j);
      }
    }
    for (l = 0; l < g; l++)
    {
      memcpy(out + (t0 + l) * SLH_N, node[l], SLH_N);
    }
  }
}

static void slh_digits(uint8_t digit[SLH_LEN], const uint8_t m[SLH_N])
{
  unsigned i, sum = 0;
  for (i = 0; i < SLH_N; i++)
  {
    digit[2 * i] = m[i] >> 4;
    digit[2 * i + 1] = m[i] & 15;
    sum += 30u - (unsigned)(m[i] >> 4) - (unsigned)(m[i] & 15);
  }
  digit[32] = (uint8_t)(sum >> 8);
  digit[33] = (uint8_t)((sum >> 4) & 15);
  digit[34] = (uint8_t)(sum & 15);
}

static void slh_xmss_root4(const struct slh_hash *h, const struct slh_mid *mid0,
                           uint8_t node[SLH_N], const uint8_t *sig, struct slh_adrs *a,
                           uint32_t leaf)
{
  uint8_t ends[SLH_LEN * SLH_N], digit[SLH_LEN], b[64];
  unsigned j;
  struct slh_mid mid1 = *mid0;
  const struct slh_mid *mid = &mid1;
  slh_digits(digit, node);
  slh_adrs_type(a, SLH_WOTS_HASH, leaf, 0, 0);
  {uint64_t t=__rdtsc(); slh_wots_ends4(mid0, ends, sig, digit, a); pt[0]+=__rdtsc()-t;}
  slh_adrs_type(a, SLH_WOTS_PK, leaf, 0, 0);
  {uint64_t t=__rdtsc(); slh_tl(h, node, a, ends, sizeof ends); pt[1]+=__rdtsc()-t;}
  {uint64_t t=__rdtsc();
  sig += SLH_LEN * SLH_N;
  for (j = 0; j < SLH_HP; j++)
  {
    slh_adrs_type(a, SLH_TREE, 0, j + 1, leaf >> (j + 1));
    slh_hblock(b, a, node, sig, leaf >> j);
    if (j == 0)
    {
      slh_mid_prefix(&mid1, b);
    }
    slh_x1(mid, b, node);
    sig += SLH_N;
  }
  pt[2]+=__rdtsc()-t;}
}

int slhdsa_sha2_128s_verify_x86_64(const uint8_t pk[32], const uint8_t msg[32],
                                   const uint8_t sig[7856])
{
  struct slh_hash h;
  struct slh_mid mid;
  struct slh_adrs a;
  uint8_t digest[SLH_M], roots[SLH_K * SLH_N], node[SLH_N], bad = 0;
  uint32_t index[SLH_K], leaf;
  uint64_t tree = 0;
  unsigned i, r;

  uint64_t t0=__rdtsc();
  slh_init(&h, pk);
  slh_mid_load(&mid, h.seed);
  slh_h_msg(digest, sig, pk, msg);
  /* 14 indices of 12 bits, then 54 bits of tree, then 9 bits of leaf. */
  for (i = 0; i < SLH_K; i += 2)
  {
    const uint8_t *p = digest + 3 * (i / 2);
    index[i] = ((uint32_t)p[0] << 4) | (p[1] >> 4);
    index[i + 1] = ((uint32_t)(p[1] & 15) << 8) | p[2];
  }
  for (i = 21; i < 28; i++)
  {
    tree = (tree << 8) | digest[i];
  }
  tree &= ((uint64_t)1 << 54) - 1;
  leaf = (((uint32_t)digest[28] << 8) | digest[29]) & 511;

  pt[4]+=__rdtsc()-t0;
  slh_adrs_tree(&a, 0, tree);
  slh_adrs_type(&a, SLH_FORS_TREE, leaf, 0, 0);
  {uint64_t t=__rdtsc(); slh_fors_roots4(&mid, roots, sig + SLH_SIG_FORS, index, &a); pt[3]+=__rdtsc()-t;}
  slh_adrs_type(&a, SLH_FORS_ROOTS, leaf, 0, 0);
  slh_tl(&h, node, &a, roots, sizeof roots);

  for (i = 0; i < SLH_D; i++)
  {
    slh_adrs_tree(&a, i, tree);
    slh_xmss_root4(&h, &mid, node, sig + SLH_SIG_HT + i * SLH_XMSS_BYTES, &a, leaf);
    leaf = (uint32_t)tree & 511;
    tree >>= SLH_HP;
  }
  for (i = 0; i < SLH_N; i++)
  {
    bad |= (uint8_t)(node[i] ^ pk[SLH_N + i]);
  }
  r = bad == 0;
  /* Exemption (1): the final accept or reject. */
  PQV_DECLASSIFY(&r, sizeof r);
  return (int)r;
}
