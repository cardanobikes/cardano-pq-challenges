/* verify time against (calls x bare kernel cost) in one process */
#include <stdio.h>
#include <stdint.h>
#include <x86intrin.h>
#include "x86_64/verify.c"
static uint64_t st[100]__attribute__((aligned(32))),sc[25];
#define T(n,c) ({double best=1e18;for(int r=0;r<n;r++){unsigned long long t=__rdtsc();for(int i=0;i<300;i++){c;}t=__rdtsc()-t;if(t/300.0<best)best=t/300.0;}best;})
int main(int ac,char**v){static uint8_t b[1<<20];FILE*f=fopen(v[1],"rb");size_t n=fread(b,1,sizeof b,f)/7920;if(n>64)n=64;(void)ac;
for(int i=0;i<44;i++)st[i]=i*0x9E3779B97F4A7C15ull;for(int i=0;i<25;i++)sc[i]=i*0x9E3779B97F4A7C15ull;
for(int q=0;q<3;q++){double k0=T(21,slh_fh4(st,slh_iota,slh_masks)),k1=T(21,slh_fh4s(st,slh_mix_lo,slh_masks,sc)),
#ifdef W1
k2=T(21,slh_fh4a(st,slh_mix_lo,slh_masks,sc)),k3=T(21,slh_fh4w(st,slh_mix_hi,slh_masks,sc)),
#else
k2=k1,k3=k1,
#endif
f1=T(21,slh_f1(sc,slh_keccak_rc,slh_keccak_rc+24)),fw=T(21,slh_f1w(sc,slh_keccak_rc,slh_keccak_rc+24));
double best=1e18,one[64];for(int i=0;i<64;i++)one[i]=1e18;
for(int r=0;r<41;r++)for(size_t i=0;i<n;i++){const uint8_t*p=b+7920*i;unsigned long long t=__rdtsc();slhdsa_shake_128s_verify_x86_64(p,p+7888,p+32);t=__rdtsc()-t;if(t<one[i])one[i]=t;}
double m=0;int c=0;for(size_t i=0;i<n;i++)if(one[i]>50000){m+=one[i];c++;}m/=c;
double k=13.2*k0+52.9*k1+242.8*k2+242.8*k3+(4+1.1)*f1+70*fw;
printf("gap verify %.0f kernels %.0f gap %.1f%% = %.0f per call (n %d)\n",m,k,100*(m-k)/m,(m-k)/552,c);}return 0;}
