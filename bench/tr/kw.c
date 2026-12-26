#include <stdint.h>
#include <stdio.h>
#include <x86intrin.h>
#include "pqverify.h"
#include "x86_64/batch4.h"
#define K(n) void n(uint64_t*,const uint64_t*,const uint64_t*,uint64_t*);
K(kw12)K(kw16)K(kw18)K(kw24)
static uint64_t st[100]__attribute__((aligned(32))),sc[25],rc[1000]__attribute__((aligned(32)));
#define T(c) ({double best=1e9;for(int r=0;r<41;r++){unsigned long long t=__rdtsc();for(int i=0;i<500;i++){c;}t=__rdtsc()-t;if(t/500.0<best)best=t/500.0;}best;})
int main(void){for(int i=0;i<44;i++)st[i]=i*0x9E3779B97F4A7C15ull;for(int i=0;i<25;i++)sc[i]=i*0x9E3779B97F4A7C15ull;for(int i=0;i<1000;i++)rc[i]=i*77;
double a=T(slh_fh4(st,slh_iota,slh_masks)),b=T(slh_fh4s(st,slh_mix_lo,slh_masks,sc)),c=T(kw12(st,rc,slh_masks,sc)),d=T(kw16(st,rc,slh_masks,sc)),e=T(kw18(st,rc,slh_masks,sc)),f=T(kw24(st,rc,slh_masks,sc));
printf("cost fh4 %.0f fh4s %.0f | woven 12: %.0f 16: %.0f 18: %.0f 24: %.0f\n",a,b,c,d,e,f);
return 0;}
