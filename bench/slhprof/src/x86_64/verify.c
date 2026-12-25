#include <x86intrin.h>
static unsigned long long ptw, pit;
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

/* The 35 chain ends of one layer, through four lanes, longest chain first;
 * a lane that finishes takes the next chain. Each chain's block stays in
 * memory as message words and the kernel turns it into the next step's
 * block itself, so a step is one kernel call. */
static void slh_wots_ends4(const struct slh_mid *mid0, uint8_t out[SLH_LEN * SLH_N],
                           const uint8_t *sig, const uint8_t digit[SLH_LEN],
                           const struct slh_adrs *wots)
{
  const __m128i bs = SLH_BSWAP;
  uint32_t wblk[SLH_LEN + 1][16] __attribute__((aligned(16)));
  uint8_t blk[64], spare[SLH_N], d[SLH_LEN], left[SLH_LEN + 1];
  unsigned order[SLH_LEN], n = 0, next = 0, v, i, l, busy = 4;
  unsigned lane[4];
  uint8_t *o[4];
  struct slh_adrs a = *wots;
  struct slh_mid mid1 = *mid0;

  memcpy(d, digit, sizeof d);
  /* Exemption (3): FIPS 205 makes each chain's length its digit; the lanes
   * are scheduled on those lengths. */
  PQV_DECLASSIFY(d, sizeof d);
  for (i = 0; i < SLH_LEN; i++)
  {
    a.w[6] = i;
    a.w[7] = d[i];
    slh_fblock(blk, &a, sig + i * SLH_N);
    if (i == 0)
    {
      slh_mid_prefix(&mid1, blk);
    }
    for (l = 0; l < 4; l++)
    {
      _mm_store_si128((__m128i *)(void *)(wblk[i] + 4 * l),
                      _mm_shuffle_epi8(_mm_loadu_si128((const __m128i *)(const void *)(blk + 16 * l)), bs));
    }
    left[i] = (uint8_t)(15 - d[i]);
    memcpy(out + i * SLH_N, sig + i * SLH_N, SLH_N);
  }
  /* An idle lane hashes a spare block whose result nobody reads. */
  memcpy(wblk[SLH_LEN], wblk[0], sizeof wblk[0]);
  left[SLH_LEN] = 0;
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
  for (l = 0; l < 4; l++)
  {
    lane[l] = next < n ? order[next++] : SLH_LEN;
    o[l] = lane[l] != SLH_LEN ? out + lane[l] * SLH_N : spare;
  }
  while (busy)
  {
    pit++;
    slh_x4w(&mid1, wblk[lane[0]], wblk[lane[1]], wblk[lane[2]], wblk[lane[3]], o[0], o[1], o[2],
            o[3]);
    busy = 0;
    for (l = 0; l < 4; l++)
    {
      unsigned c = lane[l];
      if (left[c] > 1)
      {
        left[c]--;
        busy++;
        continue;
      }
      left[c] = 0;
      lane[l] = next < n ? order[next++] : SLH_LEN;
      o[l] = lane[l] != SLH_LEN ? out + lane[l] * SLH_N : spare;
      busy += lane[l] != SLH_LEN;
    }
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
  {unsigned long long t_=__rdtsc();slh_wots_ends4(mid0, ends, sig, digit, a); ptw+=__rdtsc()-t_;}
  slh_adrs_type(a, SLH_WOTS_PK, leaf, 0, 0);
  slh_tl(h, node, a, ends, sizeof ends);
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

  slh_adrs_tree(&a, 0, tree);
  slh_adrs_type(&a, SLH_FORS_TREE, leaf, 0, 0);
  slh_fors_roots4(&mid, roots, sig + SLH_SIG_FORS, index, &a);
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
