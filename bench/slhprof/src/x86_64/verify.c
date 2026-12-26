#include <x86intrin.h>
unsigned long long PT[8];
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
  unsigned order[SLH_LEN + 1], n = 0, next = 0, v, i, l, busy = 4;
  unsigned lane[4];
  uint8_t *o[4];
  struct slh_adrs a = *wots;
  struct slh_mid mid1 = *mid0;

  memcpy(d, digit, sizeof d);
  /* Exemption (3): FIPS 205 makes each chain's length its digit; the lanes
   * are scheduled on those lengths. */
  PQV_DECLASSIFY(d, sizeof d);
  /* Chain 0's block, as words, is the template: the others differ only in
   * the chain index (word 4, low half), the start (word 5, high half) and
   * the value (words 5 to 9), which are put in as words directly. */
  a.w[6] = 0;
  a.w[7] = 0;
  slh_fblock(blk, &a, sig);
  slh_mid_prefix(&mid1, blk);
  {
    const __m128i g0 = _mm_shuffle_epi8(_mm_loadu_si128((const __m128i *)(const void *)blk), bs);
    const __m128i g1 = _mm_and_si128(
        _mm_shuffle_epi8(_mm_loadu_si128((const __m128i *)(const void *)(blk + 16)), bs),
        _mm_set_epi32(0, 0, (int)0xffff0000u, -1));
    const __m128i g3 = _mm_shuffle_epi8(_mm_loadu_si128((const __m128i *)(const void *)(blk + 48)), bs);
    const __m128i pad = _mm_set_epi32(0, 0, 0x8000, 0);
    for (i = 0; i < SLH_LEN; i++)
    {
      __m128i v = _mm_shuffle_epi8(_mm_loadu_si128((const __m128i *)(const void *)(sig + i * SLH_N)), bs);
      __m128i hi = _mm_srli_epi32(v, 16), lo = _mm_slli_epi32(v, 16);
      __m128i k = _mm_or_si128(g1, _mm_set_epi32(0, 0, (int)((uint32_t)d[i] << 16), (int)(i << 16)));
      _mm_store_si128((__m128i *)(void *)wblk[i], g0);
      _mm_store_si128((__m128i *)(void *)(wblk[i] + 4),
                      _mm_or_si128(k, _mm_or_si128(_mm_slli_si128(hi, 4), _mm_slli_si128(lo, 8))));
      _mm_store_si128((__m128i *)(void *)(wblk[i] + 8),
                      _mm_or_si128(pad, _mm_or_si128(_mm_srli_si128(hi, 12), _mm_srli_si128(lo, 8))));
      _mm_store_si128((__m128i *)(void *)(wblk[i] + 12), g3);
      left[i] = (uint8_t)(15 - d[i]);
    }
    memcpy(out, sig, SLH_LEN * SLH_N);
  }
  /* An idle lane hashes a spare block whose result nobody reads. */
  memcpy(wblk[SLH_LEN], wblk[0], sizeof wblk[0]);
  left[SLH_LEN] = 0;
  /* Longest chains first, so the lanes run out together: a counting sort
   * on the digits, stable, without data-dependent branches. */
  {
    unsigned cnt[16] = {0}, pos[16];
    for (i = 0; i < SLH_LEN; i++)
    {
      cnt[d[i]]++;
    }
    for (v = 0; v < 16; v++)
    {
      pos[v] = n;
      n += cnt[v];
    }
    n -= cnt[15];
    for (i = 0; i < SLH_LEN; i++)
    {
      order[pos[d[i]]++] = i;
    }
  }
  for (l = 0; l < 4; l++)
  {
    lane[l] = next < n ? order[next++] : SLH_LEN;
    o[l] = lane[l] != SLH_LEN ? out + lane[l] * SLH_N : spare;
  }
  while (busy)
  {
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

/* The words of an F or H block from its address words and value pair:
 * the pair starts at byte 22, two bytes into word 5 (cardanobikes). */
static inline void slh_wblock(uint32_t w[16], __m128i g0, __m128i k, __m128i l, __m128i r,
                              __m128i tail)
{
  __m128i lh = _mm_srli_epi32(l, 16), ll = _mm_slli_epi32(l, 16);
  __m128i rh = _mm_srli_epi32(r, 16), rl = _mm_slli_epi32(r, 16);
  _mm_store_si128((__m128i *)(void *)w, g0);
  _mm_store_si128((__m128i *)(void *)(w + 4),
                  _mm_or_si128(k, _mm_or_si128(_mm_slli_si128(lh, 4), _mm_slli_si128(ll, 8))));
  _mm_store_si128((__m128i *)(void *)(w + 8),
                  _mm_or_si128(_mm_or_si128(_mm_srli_si128(ll, 8), _mm_srli_si128(lh, 12)),
                               _mm_or_si128(_mm_slli_si128(rh, 4), _mm_slli_si128(rl, 8))));
  _mm_store_si128((__m128i *)(void *)(w + 12),
                  _mm_or_si128(tail, _mm_or_si128(_mm_srli_si128(rl, 8), _mm_srli_si128(rh, 12))));
}

/* The 14 FORS roots, four trees at a time, with blocks kept as words: each
 * level's blocks are built in registers from the digests, the path nodes
 * and the addresses (cardanobikes). */
static void slh_fors_roots4(const struct slh_mid *mid0, uint8_t out[SLH_K * SLH_N],
                            const uint8_t *sig, const uint32_t index[SLH_K],
                            const struct slh_adrs *fors)
{
  const __m128i bs = SLH_BSWAP;
  const __m128i ftail = _mm_set_epi32(8 * (64 + 38), 0, 0, 0);
  const __m128i htail = _mm_set_epi32(8 * (64 + 54), 0, 0x8000, 0);
  const __m128i fpad = _mm_set_epi32(0, 0, 0x8000, 0);
  uint32_t wb[4][16] __attribute__((aligned(16)));
  __m128i dg[4], g0;
  uint8_t blk[64];
  unsigned t0, l, j;
  struct slh_mid mid1 = *mid0;
  struct slh_adrs a = *fors;

  a.w[6] = 0;
  a.w[7] = 0;
  slh_fblock(blk, &a, sig);
  slh_mid_prefix(&mid1, blk);
  g0 = _mm_shuffle_epi8(_mm_loadu_si128((const __m128i *)(const void *)blk), bs);
  memset(wb, 0, sizeof wb);
  for (t0 = 0; t0 < SLH_K; t0 += 4)
  {
    unsigned g = SLH_K - t0 < 4 ? SLH_K - t0 : 4;
    uint32_t idx[4];
    for (l = 0; l < 4; l++)
    {
      unsigned t = t0 + (l < g ? l : 0);
      const uint8_t *s = sig + t * SLH_FORS_TREE_BYTES;
      __m128i v = _mm_shuffle_epi8(_mm_loadu_si128((const __m128i *)(const void *)s), bs);
      __m128i vh = _mm_srli_epi32(v, 16), vl = _mm_slli_epi32(v, 16);
      idx[l] = ((uint32_t)t << SLH_A) + index[t];
      _mm_store_si128((__m128i *)(void *)wb[l], g0);
      _mm_store_si128((__m128i *)(void *)(wb[l] + 4),
                      _mm_or_si128(_mm_set_epi32(0, 0, (int)((idx[l] & 0xffff) << 16), (int)(idx[l] >> 16)),
                                   _mm_or_si128(_mm_slli_si128(vh, 4), _mm_slli_si128(vl, 8))));
      _mm_store_si128((__m128i *)(void *)(wb[l] + 8),
                      _mm_or_si128(fpad, _mm_or_si128(_mm_srli_si128(vh, 12), _mm_srli_si128(vl, 8))));
      _mm_store_si128((__m128i *)(void *)(wb[l] + 12), ftail);
    }
    for (j = 0;; j++)
    {
      if (g == 4)
      {
        slh_x4o(&mid1, wb[0], wb[1], wb[2], wb[3], dg);
      }
      else
      {
        slh_x2o(&mid1, wb[0], wb[1], dg);
      }
      if (j == SLH_A)
      {
        break;
      }
      for (l = 0; l < 4; l++)
      {
        unsigned t = t0 + (l < g ? l : 0);
        __m128i sw = _mm_shuffle_epi8(
            _mm_loadu_si128((const __m128i *)(const void *)(sig + t * SLH_FORS_TREE_BYTES + (j + 1) * SLH_N)), bs);
        __m128i mask = _mm_set1_epi32(-(int)((index[t] >> j) & 1));
        uint32_t ti = idx[l] >> (j + 1);
        slh_wblock(wb[l], g0,
                   _mm_set_epi32(0, 0, (int)((ti & 0xffff) << 16), (int)(((j + 1) << 16) | (ti >> 16))),
                   _mm_or_si128(_mm_and_si128(mask, sw), _mm_andnot_si128(mask, dg[l])),
                   _mm_or_si128(_mm_and_si128(mask, dg[l]), _mm_andnot_si128(mask, sw)), htail);
      }
    }
    for (l = 0; l < g; l++)
    {
      _mm_storeu_si128((__m128i *)(void *)(out + (t0 + l) * SLH_N), _mm_shuffle_epi8(dg[l], bs));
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

/* One compression on message words held in registers, from the layer's
 * prefix state; returns the digest's A, B, C, D as words (cardanobikes). */
static inline __m128i slh_x1r(const struct slh_mid *mid, __m128i w0, __m128i w1, __m128i w2,
                              __m128i w3)
{
  __m128i m0[4], a0 = mid->sabef, c0 = mid->scdgh;
  m0[0] = w0;
  m0[1] = w1;
  m0[2] = w2;
  m0[3] = w3;
  {
    const __m128i kw_ = SLH_KW(1);
    SLH_QR(0, 1);
  }
  {
    const __m128i kw_ = SLH_KW(2);
    SLH_QR(0, 2);
  }
  {
    const __m128i kw_ = SLH_KW(3);
    SLH_QR(0, 3);
  }
  {
    const __m128i kw_ = SLH_KW(4);
    SLH_QR(0, 4);
  }
  {
    const __m128i kw_ = SLH_KW(5);
    SLH_QR(0, 5);
  }
  {
    const __m128i kw_ = SLH_KW(6);
    SLH_QR(0, 6);
  }
  {
    const __m128i kw_ = SLH_KW(7);
    SLH_QR(0, 7);
  }
  {
    const __m128i kw_ = SLH_KW(8);
    SLH_QR(0, 8);
  }
  {
    const __m128i kw_ = SLH_KW(9);
    SLH_QR(0, 9);
  }
  {
    const __m128i kw_ = SLH_KW(10);
    SLH_QR(0, 10);
  }
  {
    const __m128i kw_ = SLH_KW(11);
    SLH_QR(0, 11);
  }
  {
    const __m128i kw_ = SLH_KW(12);
    SLH_QR(0, 12);
  }
  {
    const __m128i kw_ = SLH_KW(13);
    SLH_QR(0, 13);
  }
  {
    const __m128i kw_ = SLH_KW(14);
    SLH_QR(0, 14);
  }
  {
    const __m128i kw_ = SLH_KW(15);
    SLH_QR(0, 15);
  }
  a0 = _mm_shuffle_epi32(_mm_add_epi32(a0, mid->abef), 0x0b);
  c0 = _mm_shuffle_epi32(_mm_add_epi32(c0, mid->cdgh), 0x0b);
  return _mm_unpacklo_epi64(a0, c0);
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
{unsigned long long t_=__rdtsc();slh_wots_ends4(mid0, ends, sig, digit, a); PT[0]+=__rdtsc()-t_;}
  slh_adrs_type(a, SLH_WOTS_PK, leaf, 0, 0);
{unsigned long long t_=__rdtsc();slh_tl(h, node, a, ends, sizeof ends); PT[1]+=__rdtsc()-t_;}
  sig += SLH_LEN * SLH_N;
  /* The authentication path with the node in registers: each H block is
   * assembled from the node's words, the path node's and the address, so
   * no digest goes through memory between the nine hashes. */
  {
    const __m128i bs = SLH_BSWAP;
    const __m128i keep = _mm_set_epi32(0, 0, -1, -1);
    const __m128i keep5 = _mm_set_epi32(0, 0, (int)0xffff0000u, -1);
    const __m128i pad = _mm_set_epi32(8 * (64 + 54), 0, 0x8000, 0);
    const uint8_t zero[SLH_N] = {0};
    __m128i d = _mm_shuffle_epi8(_mm_loadu_si128((const __m128i *)(const void *)node), bs);
    for (j = 0; j < SLH_HP; j++)
    {
      __m128i w0, k, sw, mask, l, r, lh, ll, rh, rl;
      slh_adrs_type(a, SLH_TREE, 0, j + 1, leaf >> (j + 1));
      slh_hblock(b, a, zero, zero, 0);
      if (j == 0)
      {
        slh_mid_prefix(&mid1, b);
      }
      w0 = _mm_shuffle_epi8(_mm_loadu_si128((const __m128i *)(const void *)b), bs);
      k = _mm_and_si128(_mm_shuffle_epi8(_mm_loadu_si128((const __m128i *)(const void *)(b + 16)), bs),
                        keep5);
      sw = _mm_shuffle_epi8(_mm_loadu_si128((const __m128i *)(const void *)sig), bs);
      mask = _mm_set1_epi32(-(int)((leaf >> j) & 1));
      l = _mm_or_si128(_mm_and_si128(mask, sw), _mm_andnot_si128(mask, d));
      r = _mm_or_si128(_mm_and_si128(mask, d), _mm_andnot_si128(mask, sw));
      lh = _mm_srli_epi32(l, 16);
      ll = _mm_slli_epi32(l, 16);
      rh = _mm_srli_epi32(r, 16);
      rl = _mm_slli_epi32(r, 16);
      d = slh_x1r(mid, w0,
                  _mm_or_si128(k, _mm_or_si128(_mm_slli_si128(lh, 4), _mm_slli_si128(ll, 8))),
                  _mm_or_si128(_mm_or_si128(_mm_srli_si128(ll, 8), _mm_srli_si128(lh, 12)),
                               _mm_or_si128(_mm_slli_si128(rh, 4), _mm_slli_si128(rl, 8))),
                  _mm_or_si128(pad, _mm_or_si128(_mm_srli_si128(rl, 8), _mm_srli_si128(rh, 12))));
      sig += SLH_N;
    }
    (void)keep;
    _mm_storeu_si128((__m128i *)(void *)node, _mm_shuffle_epi8(d, bs));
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
{unsigned long long t_=__rdtsc();slh_h_msg(digest, sig, pk, msg); PT[5]+=__rdtsc()-t_;}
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
{unsigned long long t_=__rdtsc();slh_fors_roots4(&mid, roots, sig + SLH_SIG_FORS, index, &a); PT[3]+=__rdtsc()-t_;}
  slh_adrs_type(&a, SLH_FORS_ROOTS, leaf, 0, 0);
{unsigned long long t_=__rdtsc();slh_tl(&h, node, &a, roots, sizeof roots); PT[4]+=__rdtsc()-t_;}

  for (i = 0; i < SLH_D; i++)
  {
    slh_adrs_tree(&a, i, tree);
{unsigned long long t_=__rdtsc();slh_xmss_root4(&h, &mid, node, sig + SLH_SIG_HT + i * SLH_XMSS_BYTES, &a, leaf); PT[6]+=__rdtsc()-t_;}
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
