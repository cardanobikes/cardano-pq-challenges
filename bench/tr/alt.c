/* which condition makes slh_fh4s dearer in the engine than alone */
#include <stdio.h>
#include <stdint.h>
#include <x86intrin.h>
#include "x86_64/verify.c"
static uint64_t one[25];
#define T(n,k,c) ({double best=1e18;for(int r=0;r<n;r++){unsigned long long t=__rdtsc();for(int i=0;i<300;i++){c;}t=__rdtsc()-t;if(t/300.0/k<best)best=t/300.0/k;}best;})
int main(void){uint64_t st[100]__attribute__((aligned(32))),sc[25];uint64_t v0=1,v1=2,sadr=0;const __m256i step=_mm256_set1_epi64x(1ll<<56);__m256i*adrs=(__m256i*)(st+20);
for(int i=0;i<100;i++)st[i]=i<44?i*0x9E3779B97F4A7C15ull:0;for(int i=0;i<25;i++)sc[i]=one[i]=i*0x9E3779B97F4A7C15ull;
for(int q=0;q<3;q++){
double a=T(31,2,slh_fh4s(st,slh_mix_lo,slh_masks,sc);slh_fh4s(st,slh_mix_lo,slh_masks,sc));
double b=T(31,2,slh_fh4s(st,slh_mix_lo,slh_masks,sc);slh_fh4s(st,slh_mix_hi,slh_masks,sc));
double c=T(31,2,memcpy(sc,one,200);sc[5]=sadr;sc[6]=v0;sc[7]=v1;slh_fh4s(st,slh_mix_lo,slh_masks,sc);slh_fh4s(st,slh_mix_hi,slh_masks,sc);v0=sc[0];v1=sc[1];sadr+=1ull<<56);
double d=T(31,2,slh_fh4s(st,slh_mix_lo,slh_masks,sc);*adrs=_mm256_add_epi64(*adrs,step);slh_fh4s(st,slh_mix_hi,slh_masks,sc);*adrs=_mm256_add_epi64(*adrs,step));
double e=T(31,2,memcpy(sc,one,200);sc[5]=sadr;sc[6]=v0;sc[7]=v1;slh_fh4s(st,slh_mix_lo,slh_masks,sc);*adrs=_mm256_add_epi64(*adrs,step);slh_fh4s(st,slh_mix_hi,slh_masks,sc);*adrs=_mm256_add_epi64(*adrs,step);v0=sc[0];v1=sc[1];sadr+=1ull<<56);
double f=T(31,2,_mm_lfence();slh_fh4s(st,slh_mix_lo,slh_masks,sc);_mm_lfence();slh_fh4s(st,slh_mix_hi,slh_masks,sc));
double g=T(31,1,slh_fh4(st,slh_iota,slh_masks));double h=T(31,1,_mm_lfence();slh_fh4(st,slh_iota,slh_masks));
printf("alt lo/lo %.0f lo/hi %.0f +reset %.0f +step %.0f both %.0f fenced %.0f | fh4 %.0f fenced %.0f\n",a,b,c,d,e,f,g,h);}return (int)v0&0;}
