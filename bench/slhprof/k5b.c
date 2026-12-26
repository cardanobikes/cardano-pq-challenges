#include <stdint.h>
#include <stdio.h>
#include <string.h>
#include <immintrin.h>
#include <x86intrin.h>
#include "slhdsa/keccak.h"
#include "vround.h"
void slh_keccak_f1600_x4i(uint64_t states[100], const uint64_t rc[24], const uint64_t *r8, const uint64_t *r56);
static const uint64_t r8[4]={0x0605040302010007ull,0x0E0D0C0B0A09080Full,0x0605040302010007ull,0x0E0D0C0B0A09080Full};
static const uint64_t r56[4]={0x0007060504030201ull,0x080F0E0D0C0B0A09ull,0x0007060504030201ull,0x080F0E0D0C0B0A09ull};
__attribute__((noinline)) static void cx4(__m256i *A){ const __m256i R8=_mm256_loadu_si256((const void*)r8),R56=_mm256_loadu_si256((const void*)r56); for(unsigned r=0;r<24;r++){ VKROUND(A, slh_keccak_rc[r]); } }
__attribute__((noinline)) static void cx5(__m256i *V, uint64_t *A){ const __m256i R8=_mm256_loadu_si256((const void*)r8),R56=_mm256_loadu_si256((const void*)r56); for(unsigned r=0;r<24;r++){ VKROUND(V, slh_keccak_rc[r]); SLH_KROUND(A, slh_keccak_rc[r]); } }
int main(void){
  static uint64_t st[100] __attribute__((aligned(32))); static __m256i S[25]; uint64_t A[25]={1};
  memset(S,1,sizeof S);
  for(int rep=0;rep<5;rep++){
  unsigned long long t0=__rdtsc(); for(int i=0;i<20000;i++) slh_keccak_f1600_x4i(st,slh_keccak_rc,r8,r56);
  unsigned long long t1=__rdtsc(); for(int i=0;i<20000;i++) cx4(S);
  unsigned long long t2=__rdtsc(); for(int i=0;i<20000;i++) cx5(S,A);
  unsigned long long t3=__rdtsc(); for(int i=0;i<20000;i++) slh_keccak_fast(A);
  unsigned long long t4=__rdtsc();
  printf("asm x4 %.0f  C x4 %.0f  C x4+1 %.0f (per x4 call; per perm %.0f)  scalar %.0f   TSC\n",(t1-t0)/20000.0,(t2-t1)/20000.0,(t3-t2)/20000.0,(t3-t2)/20000.0/5,(t4-t3)/20000.0);}
  printf("%llu\n",(unsigned long long)(A[0]^(uint64_t)_mm256_extract_epi64(S[3],1)^st[7]));
}
