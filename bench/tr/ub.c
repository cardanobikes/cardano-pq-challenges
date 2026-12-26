/* SHA-NI unit microbench: TSC per instruction, in loops of 1000 */
#include <stdio.h>
#include <stdint.h>
#include <immintrin.h>
#include <x86intrin.h>
#define N 2000
#define R2(c,a,w) c=_mm_sha256rnds2_epu32(c,a,w)
static __m128i S[64];
#define TIME(name,per,body) { double best=1e18; for(int r=0;r<41;r++){ unsigned long long t=__rdtsc(); for(int i=0;i<N;i++){ body; __asm__ volatile("" ::: "memory"); } t=__rdtsc()-t; double v=(double)t/N/(per); if(v<best)best=v;} printf("ub %-34s %.3f\n",name,best); }
int main(void){
  __m128i a0=_mm_set1_epi32(1),a1=_mm_set1_epi32(2),a2=_mm_set1_epi32(3),a3=_mm_set1_epi32(4),a4=_mm_set1_epi32(5),a5=_mm_set1_epi32(6),a6=_mm_set1_epi32(7),a7=_mm_set1_epi32(8),a8=_mm_set1_epi32(9),a9=_mm_set1_epi32(10);
  __m128i w=_mm_set1_epi32(11),x=_mm_set1_epi32(12),y=_mm_set1_epi32(13),z=_mm_set1_epi32(14),p0=w,p1=x,p2=y,p3=z,p4=w,p5=x,p6=y,p7=z;
  for(int i=0;i<64;i++)S[i]=_mm_set1_epi32(i);
  TIME("rnds2 latency (1 chain)",8, R2(a0,a1,w);R2(a1,a0,w);R2(a0,a1,w);R2(a1,a0,w);R2(a0,a1,w);R2(a1,a0,w);R2(a0,a1,w);R2(a1,a0,w))
  TIME("rnds2 throughput (10 chains)",10, R2(a0,w,x);R2(a1,w,x);R2(a2,w,x);R2(a3,w,x);R2(a4,w,x);R2(a5,w,x);R2(a6,w,x);R2(a7,w,x);R2(a8,w,x);R2(a9,w,x))
  TIME("msg1 throughput (8)",8, p0=_mm_sha256msg1_epu32(p0,w);p1=_mm_sha256msg1_epu32(p1,w);p2=_mm_sha256msg1_epu32(p2,w);p3=_mm_sha256msg1_epu32(p3,w);p4=_mm_sha256msg1_epu32(p4,w);p5=_mm_sha256msg1_epu32(p5,w);p6=_mm_sha256msg1_epu32(p6,w);p7=_mm_sha256msg1_epu32(p7,w))
  TIME("msg2 throughput (8)",8, p0=_mm_sha256msg2_epu32(p0,w);p1=_mm_sha256msg2_epu32(p1,w);p2=_mm_sha256msg2_epu32(p2,w);p3=_mm_sha256msg2_epu32(p3,w);p4=_mm_sha256msg2_epu32(p4,w);p5=_mm_sha256msg2_epu32(p5,w);p6=_mm_sha256msg2_epu32(p6,w);p7=_mm_sha256msg2_epu32(p7,w))
  TIME("10 rnds2 + 10 pshufd (per rnds2)",10, R2(a0,w,x);R2(a1,w,x);R2(a2,w,x);R2(a3,w,x);R2(a4,w,x);R2(a5,w,x);R2(a6,w,x);R2(a7,w,x);R2(a8,w,x);R2(a9,w,x);p0=_mm_shuffle_epi32(p0,0x0e);p1=_mm_shuffle_epi32(p1,0x0e);p2=_mm_shuffle_epi32(p2,0x0e);p3=_mm_shuffle_epi32(p3,0x0e);p4=_mm_shuffle_epi32(p4,0x0e);p5=_mm_shuffle_epi32(p5,0x0e);p6=_mm_shuffle_epi32(p6,0x0e);p7=_mm_shuffle_epi32(p7,0x0e);y=_mm_shuffle_epi32(y,0x0e);z=_mm_shuffle_epi32(z,0x0e))
  TIME("10 rnds2 + 5 msg1 + 5 msg2",10, R2(a0,w,x);R2(a1,w,x);R2(a2,w,x);R2(a3,w,x);R2(a4,w,x);R2(a5,w,x);R2(a6,w,x);R2(a7,w,x);R2(a8,w,x);R2(a9,w,x);p0=_mm_sha256msg1_epu32(p0,w);p1=_mm_sha256msg1_epu32(p1,w);p2=_mm_sha256msg1_epu32(p2,w);p3=_mm_sha256msg1_epu32(p3,w);p4=_mm_sha256msg1_epu32(p4,w);p5=_mm_sha256msg2_epu32(p5,w);p6=_mm_sha256msg2_epu32(p6,w);p7=_mm_sha256msg2_epu32(p7,w);y=_mm_sha256msg2_epu32(y,w);z=_mm_sha256msg2_epu32(z,w))
  TIME("10 rnds2 + 10 palignr",10, R2(a0,w,x);R2(a1,w,x);R2(a2,w,x);R2(a3,w,x);R2(a4,w,x);R2(a5,w,x);R2(a6,w,x);R2(a7,w,x);R2(a8,w,x);R2(a9,w,x);p0=_mm_alignr_epi8(p0,w,4);p1=_mm_alignr_epi8(p1,w,4);p2=_mm_alignr_epi8(p2,w,4);p3=_mm_alignr_epi8(p3,w,4);p4=_mm_alignr_epi8(p4,w,4);p5=_mm_alignr_epi8(p5,w,4);p6=_mm_alignr_epi8(p6,w,4);p7=_mm_alignr_epi8(p7,w,4);y=_mm_alignr_epi8(y,w,4);z=_mm_alignr_epi8(z,w,4))
  TIME("10 rnds2 + 10 movq loads",10, R2(a0,w,x);R2(a1,w,x);R2(a2,w,x);R2(a3,w,x);R2(a4,w,x);R2(a5,w,x);R2(a6,w,x);R2(a7,w,x);R2(a8,w,x);R2(a9,w,x);p0=_mm_add_epi32(p0,_mm_loadl_epi64(&S[1]));p1=_mm_add_epi32(p1,_mm_loadl_epi64(&S[2]));p2=_mm_add_epi32(p2,_mm_loadl_epi64(&S[3]));p3=_mm_add_epi32(p3,_mm_loadl_epi64(&S[4]));p4=_mm_add_epi32(p4,_mm_loadl_epi64(&S[5]));p5=_mm_add_epi32(p5,_mm_loadl_epi64(&S[6]));p6=_mm_add_epi32(p6,_mm_loadl_epi64(&S[7]));p7=_mm_add_epi32(p7,_mm_loadl_epi64(&S[8]));y=_mm_add_epi32(y,_mm_loadl_epi64(&S[9]));z=_mm_add_epi32(z,_mm_loadl_epi64(&S[10])))
  TIME("10 rnds2 + 10 pshufb",10, R2(a0,w,x);R2(a1,w,x);R2(a2,w,x);R2(a3,w,x);R2(a4,w,x);R2(a5,w,x);R2(a6,w,x);R2(a7,w,x);R2(a8,w,x);R2(a9,w,x);p0=_mm_shuffle_epi8(p0,w);p1=_mm_shuffle_epi8(p1,w);p2=_mm_shuffle_epi8(p2,w);p3=_mm_shuffle_epi8(p3,w);p4=_mm_shuffle_epi8(p4,w);p5=_mm_shuffle_epi8(p5,w);p6=_mm_shuffle_epi8(p6,w);p7=_mm_shuffle_epi8(p7,w);y=_mm_shuffle_epi8(y,w);z=_mm_shuffle_epi8(z,w))
  TIME("10 rnds2 + 10 paddd",10, R2(a0,w,x);R2(a1,w,x);R2(a2,w,x);R2(a3,w,x);R2(a4,w,x);R2(a5,w,x);R2(a6,w,x);R2(a7,w,x);R2(a8,w,x);R2(a9,w,x);p0=_mm_add_epi32(p0,w);p1=_mm_add_epi32(p1,w);p2=_mm_add_epi32(p2,w);p3=_mm_add_epi32(p3,w);p4=_mm_add_epi32(p4,w);p5=_mm_add_epi32(p5,w);p6=_mm_add_epi32(p6,w);p7=_mm_add_epi32(p7,w);y=_mm_add_epi32(y,w);z=_mm_add_epi32(z,w))
  __m128i o=_mm_xor_si128(_mm_xor_si128(_mm_xor_si128(a0,a1),_mm_xor_si128(a2,a3)),_mm_xor_si128(_mm_xor_si128(a4,a5),_mm_xor_si128(a6,_mm_xor_si128(a7,_mm_xor_si128(a8,a9)))));
  o=_mm_xor_si128(o,_mm_xor_si128(_mm_xor_si128(p0,p1),_mm_xor_si128(_mm_xor_si128(p2,p3),_mm_xor_si128(_mm_xor_si128(p4,p5),_mm_xor_si128(_mm_xor_si128(p6,p7),_mm_xor_si128(y,z))))));
  return _mm_cvtsi128_si32(o)==12345;
}
