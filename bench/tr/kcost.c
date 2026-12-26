#include <stdint.h>
#include <stdio.h>
#include <string.h>
#include <x86intrin.h>
#include "pqverify.h"
#include "x86_64/batch4.h"
static uint64_t st[100]__attribute__((aligned(32))),sc[25];
#define T(c) ({double best=1e9;for(int r=0;r<41;r++){unsigned long long t=__rdtsc();for(int i=0;i<500;i++){c;}t=__rdtsc()-t;if(t/500.0<best)best=t/500.0;}best;})
int main(void){for(int i=0;i<44;i++)st[i]=i*0x9E3779B97F4A7C15ull;for(int i=0;i<25;i++)sc[i]=i*0x9E3779B97F4A7C15ull;
double a=T(slh_fh4(st,slh_iota,slh_masks)),b=T(slh_fh4s(st,slh_mix_lo,slh_masks,sc)),c=T(slh_fh4a(st,slh_mix_lo,slh_masks,sc)),d=T(slh_fh4w(st,slh_mix_hi,slh_masks,sc)),e=T(slh_f1(sc,slh_keccak_rc,slh_keccak_rc+24)),f=T(slh_f1w(sc,slh_keccak_rc,slh_keccak_rc+24));
printf("cost fh4 %.0f fh4s %.0f fh4a %.0f fh4w %.0f f1 %.0f f1w %.0f\n",a,b,c,d,e,f);return 0;}
