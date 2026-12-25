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

#include "../slhinc/sha256_k.h"

struct slh_mid
{
  __m128i abef, cdgh;
};

static inline void slh_mid_load(struct slh_mid *m, const uint32_t st[8])
{
  __m128i t = _mm_shuffle_epi32(_mm_loadu_si128((const __m128i *)(const void *)st), 0xb1);
  __m128i s1 = _mm_shuffle_epi32(_mm_loadu_si128((const __m128i *)(const void *)(st + 4)), 0x1b);
  m->abef = _mm_alignr_epi8(t, s1, 8);
  m->cdgh = _mm_blend_epi16(s1, t, 0xf0);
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
#endif
