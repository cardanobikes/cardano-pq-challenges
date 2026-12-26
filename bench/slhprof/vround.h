#define VROL(x,n) ((n)==8? _mm256_shuffle_epi8((x),R8): (n)==56? _mm256_shuffle_epi8((x),R56): _mm256_or_si256(_mm256_slli_epi64((x),(n)),_mm256_srli_epi64((x),64-(n))))
#define VKROUND(A,r) do { \
  __m256i C0 = _mm256_xor_si256(_mm256_xor_si256(_mm256_xor_si256(_mm256_xor_si256(A[0],A[5]),A[10]),A[15]),A[20]); \
  __m256i C1 = _mm256_xor_si256(_mm256_xor_si256(_mm256_xor_si256(_mm256_xor_si256(A[1],A[6]),A[11]),A[16]),A[21]); \
  __m256i C2 = _mm256_xor_si256(_mm256_xor_si256(_mm256_xor_si256(_mm256_xor_si256(A[2],A[7]),A[12]),A[17]),A[22]); \
  __m256i C3 = _mm256_xor_si256(_mm256_xor_si256(_mm256_xor_si256(_mm256_xor_si256(A[3],A[8]),A[13]),A[18]),A[23]); \
  __m256i C4 = _mm256_xor_si256(_mm256_xor_si256(_mm256_xor_si256(_mm256_xor_si256(A[4],A[9]),A[14]),A[19]),A[24]); \
  __m256i D0 = _mm256_xor_si256(C4,VROL(C1,1)), D1 = _mm256_xor_si256(C0,VROL(C2,1)), D2 = _mm256_xor_si256(C1,VROL(C3,1)); \
  __m256i D3 = _mm256_xor_si256(C2,VROL(C4,1)), D4 = _mm256_xor_si256(C3,VROL(C0,1)); \
  __m256i B0 = _mm256_xor_si256(A[0],D0); \
  __m256i B1 = VROL(_mm256_xor_si256(A[6],D1),44); \
  __m256i B2 = VROL(_mm256_xor_si256(A[12],D2),43); \
  __m256i B3 = VROL(_mm256_xor_si256(A[18],D3),21); \
  __m256i B4 = VROL(_mm256_xor_si256(A[24],D4),14); \
  __m256i E0, E1, E2, E3, E4; \
  E0 = _mm256_xor_si256(_mm256_xor_si256(B0,_mm256_andnot_si256(B1,B2)),_mm256_set1_epi64x((long long)(r))); \
  E1 = _mm256_xor_si256(B1,_mm256_andnot_si256(B2,B3)); \
  E2 = _mm256_xor_si256(B2,_mm256_andnot_si256(B3,B4)); \
  E3 = _mm256_xor_si256(B3,_mm256_andnot_si256(B4,B0)); \
  E4 = _mm256_xor_si256(B4,_mm256_andnot_si256(B0,B1)); \
  B0 = VROL(_mm256_xor_si256(A[3],D3),28); \
  B1 = VROL(_mm256_xor_si256(A[9],D4),20); \
  B2 = VROL(_mm256_xor_si256(A[10],D0),3); \
  B3 = VROL(_mm256_xor_si256(A[16],D1),45); \
  B4 = VROL(_mm256_xor_si256(A[22],D2),61); \
  __m256i F0 = _mm256_xor_si256(B0,_mm256_andnot_si256(B1,B2)), F1 = _mm256_xor_si256(B1,_mm256_andnot_si256(B2,B3)), F2 = _mm256_xor_si256(B2,_mm256_andnot_si256(B3,B4)), F3 = _mm256_xor_si256(B3,_mm256_andnot_si256(B4,B0)), F4 = _mm256_xor_si256(B4,_mm256_andnot_si256(B0,B1)); \
  B0 = VROL(_mm256_xor_si256(A[1],D1),1); \
  B1 = VROL(_mm256_xor_si256(A[7],D2),6); \
  B2 = VROL(_mm256_xor_si256(A[13],D3),25); \
  B3 = VROL(_mm256_xor_si256(A[19],D4),8); \
  B4 = VROL(_mm256_xor_si256(A[20],D0),18); \
  __m256i G0 = _mm256_xor_si256(B0,_mm256_andnot_si256(B1,B2)), G1 = _mm256_xor_si256(B1,_mm256_andnot_si256(B2,B3)), G2 = _mm256_xor_si256(B2,_mm256_andnot_si256(B3,B4)), G3 = _mm256_xor_si256(B3,_mm256_andnot_si256(B4,B0)), G4 = _mm256_xor_si256(B4,_mm256_andnot_si256(B0,B1)); \
  B0 = VROL(_mm256_xor_si256(A[4],D4),27); \
  B1 = VROL(_mm256_xor_si256(A[5],D0),36); \
  B2 = VROL(_mm256_xor_si256(A[11],D1),10); \
  B3 = VROL(_mm256_xor_si256(A[17],D2),15); \
  B4 = VROL(_mm256_xor_si256(A[23],D3),56); \
  __m256i H0 = _mm256_xor_si256(B0,_mm256_andnot_si256(B1,B2)), H1 = _mm256_xor_si256(B1,_mm256_andnot_si256(B2,B3)), H2 = _mm256_xor_si256(B2,_mm256_andnot_si256(B3,B4)), H3 = _mm256_xor_si256(B3,_mm256_andnot_si256(B4,B0)), H4 = _mm256_xor_si256(B4,_mm256_andnot_si256(B0,B1)); \
  B0 = VROL(_mm256_xor_si256(A[2],D2),62); \
  B1 = VROL(_mm256_xor_si256(A[8],D3),55); \
  B2 = VROL(_mm256_xor_si256(A[14],D4),39); \
  B3 = VROL(_mm256_xor_si256(A[15],D0),41); \
  B4 = VROL(_mm256_xor_si256(A[21],D1),2); \
  A[20] = _mm256_xor_si256(B0,_mm256_andnot_si256(B1,B2)); \
  A[21] = _mm256_xor_si256(B1,_mm256_andnot_si256(B2,B3)); \
  A[22] = _mm256_xor_si256(B2,_mm256_andnot_si256(B3,B4)); \
  A[23] = _mm256_xor_si256(B3,_mm256_andnot_si256(B4,B0)); \
  A[24] = _mm256_xor_si256(B4,_mm256_andnot_si256(B0,B1)); \
  A[0] = E0; \
  A[1] = E1; \
  A[2] = E2; \
  A[3] = E3; \
  A[4] = E4; \
  A[5] = F0; \
  A[6] = F1; \
  A[7] = F2; \
  A[8] = F3; \
  A[9] = F4; \
  A[10] = G0; \
  A[11] = G1; \
  A[12] = G2; \
  A[13] = G3; \
  A[14] = G4; \
  A[15] = H0; \
  A[16] = H1; \
  A[17] = H2; \
  A[18] = H3; \
  A[19] = H4; \
} while (0)
