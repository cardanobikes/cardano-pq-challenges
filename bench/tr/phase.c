#include <stdio.h>
#include <stdint.h>
#include <x86intrin.h>
#include "x86_64/verify.c"
int main(int ac,char**v){static uint8_t b[1<<20];FILE*f=fopen(v[1],"rb");size_t n=fread(b,1,sizeof b,f)/7920;if(n>64)n=64;(void)ac;
uint64_t st[100]__attribute__((aligned(32)))={1},sc[25]={1};double k=1e9,w=1e9,g=1e9;
for(int r=0;r<31;r++){unsigned long long t=__rdtsc();for(int i=0;i<300;i++)slh_fh4s(st,slh_mix_lo,slh_masks,sc);t=__rdtsc()-t;if(t/300.<k)k=t/300.;t=__rdtsc();for(int i=0;i<300;i++)slh_f1w(sc,slh_keccak_rc,slh_keccak_rc+24);t=__rdtsc()-t;if(t/300.<w)w=t/300.;}
double best=1e18,bp[3]={0};double tot=0;
for(int r=0;r<31;r++){for(int i=0;i<8;i++)P_[i]=0;for(int i=0;i<4;i++)NC[i]=0;unsigned long long t=__rdtsc();for(size_t i=0;i<n;i++){const uint8_t*p=b+7920*i;slhdsa_shake_128s_verify_x86_64(p,p+7888,p+32);}t=__rdtsc()-t;if(t<best){best=t;for(int i=0;i<3;i++)bp[i]=(double)P_[i]/n/7;}}
double c=(double)(NC[0]+NC[1])/n/7,cw=(double)NC[2]/n/7,cf=(double)NC[3]/n/7;
printf("phase verify %.0f | per layer: setup %.0f, chains %.0f (%.1f calls x %.0f + %.2f f1w = %.0f), path %.0f (9 x %.0f = %.0f); outside layers %.0f\n",best/n,bp[0],bp[1],c,k,cw+cf,c*k+(cw+cf)*w,bp[2],w,9*w,best/n-7*(bp[0]+bp[1]+bp[2]));return 0;}
