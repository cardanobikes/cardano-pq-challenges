/*
 * SHA-256 compressions with the SHA extensions, several independent blocks
 * at once (cardanobikes). The reference runs one block at a time, so each
 * sha256rnds2 waits for the one before it; four interleaved blocks keep the
 * unit busy. All lanes start from the same midstate (PK.seed || 0^48),
 * kept in the instructions' ABEF/CDGH order, and each returns the first 16
 * bytes of its digest, which is all FIPS 205's F, H and T_l keep.
 * SPDX-License-Identifier: Apache-2.0 OR ISC OR MIT
 */
#ifndef SLH_SHA256X_H
#define SLH_SHA256X_H

#include <immintrin.h>
#include <stdint.h>

#include "../slhdsa/sha256_k.h"

struct slh_mid
{
  __m128i abef, cdgh;   /* the midstate after PK.seed || 0^48 */
  __m128i sabef, scdgh; /* and after the first four rounds of a block prefix */
};

static inline void slh_mid_load(struct slh_mid *m, const uint32_t st[8])
{
  __m128i t = _mm_shuffle_epi32(_mm_loadu_si128((const __m128i *)(const void *)st), 0xb1);
  __m128i s1 = _mm_shuffle_epi32(_mm_loadu_si128((const __m128i *)(const void *)(st + 4)), 0x1b);
  m->abef = _mm_alignr_epi8(t, s1, 8);
  m->cdgh = _mm_blend_epi16(s1, t, 0xf0);
  m->sabef = m->abef;
  m->scdgh = m->cdgh;
}

/* Rounds 0 to 3 depend only on a block's first 16 bytes. Within one layer
 * every F and H block starts with the same 16 bytes of ADRSc (layer, tree,
 * type, key pair, and the high half of the chain or height index, which is
 * zero), so those rounds are run once here and the kernels start at round 4
 * (cardanobikes). */
static inline void slh_mid_prefix(struct slh_mid *m, const uint8_t b[16])
{
  const __m128i bswap = _mm_set_epi64x(0x0c0d0e0f08090a0bll, 0x0405060700010203ll);
  __m128i w = _mm_shuffle_epi8(_mm_loadu_si128((const __m128i *)(const void *)b), bswap);
  __m128i c = m->cdgh, a = m->abef;
  w = _mm_add_epi32(w, _mm_loadu_si128((const __m128i *)(const void *)slh_sha256_k));
  c = pqv_sha256rnds2(c, a, w);
  a = pqv_sha256rnds2(a, c, _mm_shuffle_epi32(w, 0x0e));
  m->sabef = a;
  m->scdgh = c;
}

/* The digest's first 16 bytes (A, B, C, D, big-endian) from ABEF and CDGH. */
static inline void slh_store16(uint8_t out[16], __m128i abef, __m128i cdgh)
{
  /* abef = (F, E, B, A) and cdgh = (H, G, D, C) as 32-bit lanes, low first. */
  const __m128i bswap = _mm_set_epi64x(0x0c0d0e0f08090a0bll, 0x0405060700010203ll);
  __m128i ab = _mm_shuffle_epi32(abef, 0x0b);  /* A B . . */
  __m128i cd = _mm_shuffle_epi32(cdgh, 0x0b);  /* C D . . */
  __m128i abcd = _mm_unpacklo_epi64(ab, cd);
  _mm_storeu_si128((__m128i *)(void *)out, _mm_shuffle_epi8(abcd, bswap));
}

#define SLH_BSWAP _mm_set_epi64x(0x0c0d0e0f08090a0bll, 0x0405060700010203ll)
#define SLH_KW(i) _mm_loadu_si128((const __m128i *)(const void *)(slh_sha256_k + 4 * (i)))

/* One lane's quarter-round group i (four rounds): schedule, then two rnds2. */
#define SLH_QR(L, i)                                                                     \
  do                                                                                     \
  {                                                                                      \
    __m128i w_ = m##L[(i) & 3];                                                          \
    if ((i) >= 4)                                                                        \
    {                                                                                    \
      __m128i m3_ = m##L[((i) + 3) & 3];                                                 \
      w_ = pqv_sha256msg1(w_, m##L[((i) + 1) & 3]);                                      \
      w_ = _mm_add_epi32(w_, _mm_alignr_epi8(m3_, m##L[((i) + 2) & 3], 4));              \
      w_ = pqv_sha256msg2(w_, m3_);                                                      \
      m##L[(i) & 3] = w_;                                                                \
    }                                                                                    \
    w_ = _mm_add_epi32(w_, kw_);                                                         \
    c##L = pqv_sha256rnds2(c##L, a##L, w_);                                              \
    a##L = pqv_sha256rnds2(a##L, c##L, _mm_shuffle_epi32(w_, 0x0e));                     \
  } while (0)

#define SLH_LOAD(L, blk)                                                                 \
  do                                                                                     \
  {                                                                                      \
    m##L[0] = _mm_shuffle_epi8(_mm_loadu_si128((const __m128i *)(const void *)(blk)), bs_); \
    m##L[1] = _mm_shuffle_epi8(_mm_loadu_si128((const __m128i *)(const void *)((blk) + 16)), bs_); \
    m##L[2] = _mm_shuffle_epi8(_mm_loadu_si128((const __m128i *)(const void *)((blk) + 32)), bs_); \
    m##L[3] = _mm_shuffle_epi8(_mm_loadu_si128((const __m128i *)(const void *)((blk) + 48)), bs_); \
    a##L = mid->sabef;                                                                   \
    c##L = mid->scdgh;                                                                   \
  } while (0)

#define SLH_END(L, out)                                                                  \
  slh_store16((out), _mm_add_epi32(a##L, mid->abef), _mm_add_epi32(c##L, mid->cdgh))

/* Four blocks from the midstate; out[l] gets the first 16 digest bytes. */
static inline void slh_x4(const struct slh_mid *mid, const uint8_t *b0, const uint8_t *b1,
                   const uint8_t *b2, const uint8_t *b3, uint8_t *o0, uint8_t *o1,
                   uint8_t *o2, uint8_t *o3)
{
  const __m128i bs_ = SLH_BSWAP;
  __m128i m0[4], m1[4], m2[4], m3[4], a0, a1, a2, a3, c0, c1, c2, c3;
  _mm256_zeroupper();
  SLH_LOAD(0, b0);
  SLH_LOAD(1, b1);
  SLH_LOAD(2, b2);
  SLH_LOAD(3, b3);
  {
    const __m128i kw_ = SLH_KW(1);
    SLH_QR(0, 1);
    SLH_QR(1, 1);
    SLH_QR(2, 1);
    SLH_QR(3, 1);
  }
  {
    const __m128i kw_ = SLH_KW(2);
    SLH_QR(0, 2);
    SLH_QR(1, 2);
    SLH_QR(2, 2);
    SLH_QR(3, 2);
  }
  {
    const __m128i kw_ = SLH_KW(3);
    SLH_QR(0, 3);
    SLH_QR(1, 3);
    SLH_QR(2, 3);
    SLH_QR(3, 3);
  }
  {
    const __m128i kw_ = SLH_KW(4);
    SLH_QR(0, 4);
    SLH_QR(1, 4);
    SLH_QR(2, 4);
    SLH_QR(3, 4);
  }
  {
    const __m128i kw_ = SLH_KW(5);
    SLH_QR(0, 5);
    SLH_QR(1, 5);
    SLH_QR(2, 5);
    SLH_QR(3, 5);
  }
  {
    const __m128i kw_ = SLH_KW(6);
    SLH_QR(0, 6);
    SLH_QR(1, 6);
    SLH_QR(2, 6);
    SLH_QR(3, 6);
  }
  {
    const __m128i kw_ = SLH_KW(7);
    SLH_QR(0, 7);
    SLH_QR(1, 7);
    SLH_QR(2, 7);
    SLH_QR(3, 7);
  }
  {
    const __m128i kw_ = SLH_KW(8);
    SLH_QR(0, 8);
    SLH_QR(1, 8);
    SLH_QR(2, 8);
    SLH_QR(3, 8);
  }
  {
    const __m128i kw_ = SLH_KW(9);
    SLH_QR(0, 9);
    SLH_QR(1, 9);
    SLH_QR(2, 9);
    SLH_QR(3, 9);
  }
  {
    const __m128i kw_ = SLH_KW(10);
    SLH_QR(0, 10);
    SLH_QR(1, 10);
    SLH_QR(2, 10);
    SLH_QR(3, 10);
  }
  {
    const __m128i kw_ = SLH_KW(11);
    SLH_QR(0, 11);
    SLH_QR(1, 11);
    SLH_QR(2, 11);
    SLH_QR(3, 11);
  }
  {
    const __m128i kw_ = SLH_KW(12);
    SLH_QR(0, 12);
    SLH_QR(1, 12);
    SLH_QR(2, 12);
    SLH_QR(3, 12);
  }
  {
    const __m128i kw_ = SLH_KW(13);
    SLH_QR(0, 13);
    SLH_QR(1, 13);
    SLH_QR(2, 13);
    SLH_QR(3, 13);
  }
  {
    const __m128i kw_ = SLH_KW(14);
    SLH_QR(0, 14);
    SLH_QR(1, 14);
    SLH_QR(2, 14);
    SLH_QR(3, 14);
  }
  {
    const __m128i kw_ = SLH_KW(15);
    SLH_QR(0, 15);
    SLH_QR(1, 15);
    SLH_QR(2, 15);
    SLH_QR(3, 15);
  }
  SLH_END(0, o0);
  SLH_END(1, o1);
  SLH_END(2, o2);
  SLH_END(3, o3);
}

/* A WOTS chain step on blocks kept as message words (cardanobikes). Each
 * lane's block becomes the next step's: the digest goes into words 5 to 9,
 * the hash address (the high half of word 5) counts up, and the new words
 * are stored as whole 16-byte rows, so the next step's loads forward from
 * those stores. out[l] gets the digest's 16 bytes on every step. */
#define SLH_WLOAD(L, w)                                                                  \
  do                                                                                     \
  {                                                                                      \
    m##L[0] = _mm_load_si128((const __m128i *)(const void *)(w));                         \
    m##L[1] = _mm_load_si128((const __m128i *)(const void *)((w) + 4));                   \
    m##L[2] = _mm_load_si128((const __m128i *)(const void *)((w) + 8));                   \
    m##L[3] = _mm_load_si128((const __m128i *)(const void *)((w) + 12));                  \
    k##L = _mm_add_epi32(_mm_and_si128(m##L[1], keep_), inc_);                            \
    a##L = mid->sabef;                                                                   \
    c##L = mid->scdgh;                                                                   \
  } while (0)

#define SLH_WEND(L, w, out)                                                              \
  do                                                                                     \
  {                                                                                      \
    __m128i ab_ = _mm_shuffle_epi32(_mm_add_epi32(a##L, mid->abef), 0x0b);               \
    __m128i cd_ = _mm_shuffle_epi32(_mm_add_epi32(c##L, mid->cdgh), 0x0b);               \
    __m128i d_ = _mm_unpacklo_epi64(ab_, cd_);                                           \
    __m128i hi_ = _mm_srli_epi32(d_, 16), lo_ = _mm_slli_epi32(d_, 16);                  \
    _mm_store_si128((__m128i *)(void *)((w) + 4),                                        \
                    _mm_or_si128(k##L, _mm_or_si128(_mm_slli_si128(hi_, 4),              \
                                                    _mm_slli_si128(lo_, 8))));           \
    _mm_store_si128((__m128i *)(void *)((w) + 8),                                        \
                    _mm_or_si128(pad_, _mm_or_si128(_mm_srli_si128(hi_, 12),             \
                                                    _mm_srli_si128(lo_, 8))));           \
    _mm_storeu_si128((__m128i *)(void *)(out), _mm_shuffle_epi8(d_, bs_));               \
  } while (0)

static void slh_x4w(const struct slh_mid *mid, uint32_t *w0, uint32_t *w1, uint32_t *w2,
                    uint32_t *w3, uint8_t *o0, uint8_t *o1, uint8_t *o2, uint8_t *o3)
{
  const __m128i bs_ = SLH_BSWAP;
  const __m128i keep_ = _mm_set_epi32(0, 0, (int)0xffff0000u, -1);
  const __m128i inc_ = _mm_set_epi32(0, 0, 0x10000, 0);
  const __m128i pad_ = _mm_set_epi32(0, 0, 0x8000, 0);
  __m128i k0, k1, k2, k3, m0[4], m1[4], m2[4], m3[4], a0, a1, a2, a3, c0, c1, c2, c3;
  _mm256_zeroupper();
  SLH_WLOAD(0, w0);
  SLH_WLOAD(1, w1);
  SLH_WLOAD(2, w2);
  SLH_WLOAD(3, w3);
  {
    const __m128i kw_ = SLH_KW(1);
    SLH_QR(0, 1);
    SLH_QR(1, 1);
    SLH_QR(2, 1);
    SLH_QR(3, 1);
  }
  {
    const __m128i kw_ = SLH_KW(2);
    SLH_QR(0, 2);
    SLH_QR(1, 2);
    SLH_QR(2, 2);
    SLH_QR(3, 2);
  }
  {
    const __m128i kw_ = SLH_KW(3);
    SLH_QR(0, 3);
    SLH_QR(1, 3);
    SLH_QR(2, 3);
    SLH_QR(3, 3);
  }
  {
    const __m128i kw_ = SLH_KW(4);
    SLH_QR(0, 4);
    SLH_QR(1, 4);
    SLH_QR(2, 4);
    SLH_QR(3, 4);
  }
  {
    const __m128i kw_ = SLH_KW(5);
    SLH_QR(0, 5);
    SLH_QR(1, 5);
    SLH_QR(2, 5);
    SLH_QR(3, 5);
  }
  {
    const __m128i kw_ = SLH_KW(6);
    SLH_QR(0, 6);
    SLH_QR(1, 6);
    SLH_QR(2, 6);
    SLH_QR(3, 6);
  }
  {
    const __m128i kw_ = SLH_KW(7);
    SLH_QR(0, 7);
    SLH_QR(1, 7);
    SLH_QR(2, 7);
    SLH_QR(3, 7);
  }
  {
    const __m128i kw_ = SLH_KW(8);
    SLH_QR(0, 8);
    SLH_QR(1, 8);
    SLH_QR(2, 8);
    SLH_QR(3, 8);
  }
  {
    const __m128i kw_ = SLH_KW(9);
    SLH_QR(0, 9);
    SLH_QR(1, 9);
    SLH_QR(2, 9);
    SLH_QR(3, 9);
  }
  {
    const __m128i kw_ = SLH_KW(10);
    SLH_QR(0, 10);
    SLH_QR(1, 10);
    SLH_QR(2, 10);
    SLH_QR(3, 10);
  }
  {
    const __m128i kw_ = SLH_KW(11);
    SLH_QR(0, 11);
    SLH_QR(1, 11);
    SLH_QR(2, 11);
    SLH_QR(3, 11);
  }
  {
    const __m128i kw_ = SLH_KW(12);
    SLH_QR(0, 12);
    SLH_QR(1, 12);
    SLH_QR(2, 12);
    SLH_QR(3, 12);
  }
  {
    const __m128i kw_ = SLH_KW(13);
    SLH_QR(0, 13);
    SLH_QR(1, 13);
    SLH_QR(2, 13);
    SLH_QR(3, 13);
  }
  {
    const __m128i kw_ = SLH_KW(14);
    SLH_QR(0, 14);
    SLH_QR(1, 14);
    SLH_QR(2, 14);
    SLH_QR(3, 14);
  }
  {
    const __m128i kw_ = SLH_KW(15);
    SLH_QR(0, 15);
    SLH_QR(1, 15);
    SLH_QR(2, 15);
    SLH_QR(3, 15);
  }
  SLH_WEND(0, w0, o0);
  SLH_WEND(1, w1, o1);
  SLH_WEND(2, w2, o2);
  SLH_WEND(3, w3, o3);
}

/* Four blocks given as message words; dout[l] gets the digest's A, B, C,
 * D as words, for the caller to build the next blocks from (cardanobikes). */
#define SLH_OLOAD(L, w)                                                                  \
  do                                                                                     \
  {                                                                                      \
    m##L[0] = _mm_load_si128((const __m128i *)(const void *)(w));                         \
    m##L[1] = _mm_load_si128((const __m128i *)(const void *)((w) + 4));                   \
    m##L[2] = _mm_load_si128((const __m128i *)(const void *)((w) + 8));                   \
    m##L[3] = _mm_load_si128((const __m128i *)(const void *)((w) + 12));                  \
    a##L = mid->sabef;                                                                   \
    c##L = mid->scdgh;                                                                   \
  } while (0)

#define SLH_OEND(L, d)                                                                   \
  (d) = _mm_unpacklo_epi64(_mm_shuffle_epi32(_mm_add_epi32(a##L, mid->abef), 0x0b),      \
                           _mm_shuffle_epi32(_mm_add_epi32(c##L, mid->cdgh), 0x0b))

static void slh_x4o(const struct slh_mid *mid, const uint32_t *w0, const uint32_t *w1,
                    const uint32_t *w2, const uint32_t *w3, __m128i dout[4])
{
  __m128i m0[4], m1[4], m2[4], m3[4], a0, a1, a2, a3, c0, c1, c2, c3;
  _mm256_zeroupper();
  SLH_OLOAD(0, w0);
  SLH_OLOAD(1, w1);
  SLH_OLOAD(2, w2);
  SLH_OLOAD(3, w3);
  {
    const __m128i kw_ = SLH_KW(1);
    SLH_QR(0, 1);
    SLH_QR(1, 1);
    SLH_QR(2, 1);
    SLH_QR(3, 1);
  }
  {
    const __m128i kw_ = SLH_KW(2);
    SLH_QR(0, 2);
    SLH_QR(1, 2);
    SLH_QR(2, 2);
    SLH_QR(3, 2);
  }
  {
    const __m128i kw_ = SLH_KW(3);
    SLH_QR(0, 3);
    SLH_QR(1, 3);
    SLH_QR(2, 3);
    SLH_QR(3, 3);
  }
  {
    const __m128i kw_ = SLH_KW(4);
    SLH_QR(0, 4);
    SLH_QR(1, 4);
    SLH_QR(2, 4);
    SLH_QR(3, 4);
  }
  {
    const __m128i kw_ = SLH_KW(5);
    SLH_QR(0, 5);
    SLH_QR(1, 5);
    SLH_QR(2, 5);
    SLH_QR(3, 5);
  }
  {
    const __m128i kw_ = SLH_KW(6);
    SLH_QR(0, 6);
    SLH_QR(1, 6);
    SLH_QR(2, 6);
    SLH_QR(3, 6);
  }
  {
    const __m128i kw_ = SLH_KW(7);
    SLH_QR(0, 7);
    SLH_QR(1, 7);
    SLH_QR(2, 7);
    SLH_QR(3, 7);
  }
  {
    const __m128i kw_ = SLH_KW(8);
    SLH_QR(0, 8);
    SLH_QR(1, 8);
    SLH_QR(2, 8);
    SLH_QR(3, 8);
  }
  {
    const __m128i kw_ = SLH_KW(9);
    SLH_QR(0, 9);
    SLH_QR(1, 9);
    SLH_QR(2, 9);
    SLH_QR(3, 9);
  }
  {
    const __m128i kw_ = SLH_KW(10);
    SLH_QR(0, 10);
    SLH_QR(1, 10);
    SLH_QR(2, 10);
    SLH_QR(3, 10);
  }
  {
    const __m128i kw_ = SLH_KW(11);
    SLH_QR(0, 11);
    SLH_QR(1, 11);
    SLH_QR(2, 11);
    SLH_QR(3, 11);
  }
  {
    const __m128i kw_ = SLH_KW(12);
    SLH_QR(0, 12);
    SLH_QR(1, 12);
    SLH_QR(2, 12);
    SLH_QR(3, 12);
  }
  {
    const __m128i kw_ = SLH_KW(13);
    SLH_QR(0, 13);
    SLH_QR(1, 13);
    SLH_QR(2, 13);
    SLH_QR(3, 13);
  }
  {
    const __m128i kw_ = SLH_KW(14);
    SLH_QR(0, 14);
    SLH_QR(1, 14);
    SLH_QR(2, 14);
    SLH_QR(3, 14);
  }
  {
    const __m128i kw_ = SLH_KW(15);
    SLH_QR(0, 15);
    SLH_QR(1, 15);
    SLH_QR(2, 15);
    SLH_QR(3, 15);
  }
  SLH_OEND(0, dout[0]);
  SLH_OEND(1, dout[1]);
  SLH_OEND(2, dout[2]);
  SLH_OEND(3, dout[3]);
}

static void slh_x2o(const struct slh_mid *mid, const uint32_t *w0, const uint32_t *w1,
                    __m128i dout[2])
{
  __m128i m0[4], m1[4], a0, a1, c0, c1;
  _mm256_zeroupper();
  SLH_OLOAD(0, w0);
  SLH_OLOAD(1, w1);
  {
    const __m128i kw_ = SLH_KW(1);
    SLH_QR(0, 1);
    SLH_QR(1, 1);
  }
  {
    const __m128i kw_ = SLH_KW(2);
    SLH_QR(0, 2);
    SLH_QR(1, 2);
  }
  {
    const __m128i kw_ = SLH_KW(3);
    SLH_QR(0, 3);
    SLH_QR(1, 3);
  }
  {
    const __m128i kw_ = SLH_KW(4);
    SLH_QR(0, 4);
    SLH_QR(1, 4);
  }
  {
    const __m128i kw_ = SLH_KW(5);
    SLH_QR(0, 5);
    SLH_QR(1, 5);
  }
  {
    const __m128i kw_ = SLH_KW(6);
    SLH_QR(0, 6);
    SLH_QR(1, 6);
  }
  {
    const __m128i kw_ = SLH_KW(7);
    SLH_QR(0, 7);
    SLH_QR(1, 7);
  }
  {
    const __m128i kw_ = SLH_KW(8);
    SLH_QR(0, 8);
    SLH_QR(1, 8);
  }
  {
    const __m128i kw_ = SLH_KW(9);
    SLH_QR(0, 9);
    SLH_QR(1, 9);
  }
  {
    const __m128i kw_ = SLH_KW(10);
    SLH_QR(0, 10);
    SLH_QR(1, 10);
  }
  {
    const __m128i kw_ = SLH_KW(11);
    SLH_QR(0, 11);
    SLH_QR(1, 11);
  }
  {
    const __m128i kw_ = SLH_KW(12);
    SLH_QR(0, 12);
    SLH_QR(1, 12);
  }
  {
    const __m128i kw_ = SLH_KW(13);
    SLH_QR(0, 13);
    SLH_QR(1, 13);
  }
  {
    const __m128i kw_ = SLH_KW(14);
    SLH_QR(0, 14);
    SLH_QR(1, 14);
  }
  {
    const __m128i kw_ = SLH_KW(15);
    SLH_QR(0, 15);
    SLH_QR(1, 15);
  }
  SLH_OEND(0, dout[0]);
  SLH_OEND(1, dout[1]);
}

static inline void slh_x2(const struct slh_mid *mid, const uint8_t *b0, const uint8_t *b1,
                   uint8_t *o0, uint8_t *o1)
{
  const __m128i bs_ = SLH_BSWAP;
  __m128i m0[4], m1[4], a0, a1, c0, c1;
  _mm256_zeroupper();
  SLH_LOAD(0, b0);
  SLH_LOAD(1, b1);
  {
    const __m128i kw_ = SLH_KW(1);
    SLH_QR(0, 1);
    SLH_QR(1, 1);
  }
  {
    const __m128i kw_ = SLH_KW(2);
    SLH_QR(0, 2);
    SLH_QR(1, 2);
  }
  {
    const __m128i kw_ = SLH_KW(3);
    SLH_QR(0, 3);
    SLH_QR(1, 3);
  }
  {
    const __m128i kw_ = SLH_KW(4);
    SLH_QR(0, 4);
    SLH_QR(1, 4);
  }
  {
    const __m128i kw_ = SLH_KW(5);
    SLH_QR(0, 5);
    SLH_QR(1, 5);
  }
  {
    const __m128i kw_ = SLH_KW(6);
    SLH_QR(0, 6);
    SLH_QR(1, 6);
  }
  {
    const __m128i kw_ = SLH_KW(7);
    SLH_QR(0, 7);
    SLH_QR(1, 7);
  }
  {
    const __m128i kw_ = SLH_KW(8);
    SLH_QR(0, 8);
    SLH_QR(1, 8);
  }
  {
    const __m128i kw_ = SLH_KW(9);
    SLH_QR(0, 9);
    SLH_QR(1, 9);
  }
  {
    const __m128i kw_ = SLH_KW(10);
    SLH_QR(0, 10);
    SLH_QR(1, 10);
  }
  {
    const __m128i kw_ = SLH_KW(11);
    SLH_QR(0, 11);
    SLH_QR(1, 11);
  }
  {
    const __m128i kw_ = SLH_KW(12);
    SLH_QR(0, 12);
    SLH_QR(1, 12);
  }
  {
    const __m128i kw_ = SLH_KW(13);
    SLH_QR(0, 13);
    SLH_QR(1, 13);
  }
  {
    const __m128i kw_ = SLH_KW(14);
    SLH_QR(0, 14);
    SLH_QR(1, 14);
  }
  {
    const __m128i kw_ = SLH_KW(15);
    SLH_QR(0, 15);
    SLH_QR(1, 15);
  }
  SLH_END(0, o0);
  SLH_END(1, o1);
}

static inline void slh_x1(const struct slh_mid *mid, const uint8_t *b0, uint8_t *o0)
{
  const __m128i bs_ = SLH_BSWAP;
  __m128i m0[4], a0, c0;
  _mm256_zeroupper();
  SLH_LOAD(0, b0);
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
  SLH_END(0, o0);
}

#endif
