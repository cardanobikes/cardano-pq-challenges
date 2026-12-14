#define _GNU_SOURCE
#include <stdio.h>
#include <stdint.h>
#include <sched.h>
#include <x86intrin.h>
void FN(int32_t*,const int32_t*);
extern const int32_t ROOTS[];
int main(){cpu_set_t c;CPU_ZERO(&c);CPU_SET(1,&c);sched_setaffinity(0,sizeof c,&c);
 static int32_t p[256] __attribute__((aligned(64)));
 uint64_t h=0; for(int i=0;i<256;i++)p[i]=(i*7919)%8380417-4190208;
 for(int i=0;i<3;i++){FN(p,ROOTS); for(int j=0;j<256;j++){p[j]%=8380417; h=h*31+(uint32_t)p[j];}}
 uint64_t best=~0ull; for(int r=0;r<30;r++){uint64_t t=__rdtsc(); for(int i=0;i<2000;i++){FN(p,ROOTS);p[0]&=0xfffff;} t=__rdtsc()-t; if(t<best)best=t;}
 printf("%.1f TSC/call chk %016llx\n",best/2000.0,(unsigned long long)h);}
