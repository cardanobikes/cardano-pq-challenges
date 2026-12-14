#define _GNU_SOURCE
#include <stdio.h>
#include <stdint.h>
#include <string.h>
#include <sched.h>
#include <x86intrin.h>
void zipk(int32_t*,const int32_t*,uint64_t*);
void kperm(uint64_t*);
void INV(int32_t*,const int32_t*);
extern const int32_t ROOTS[];
int main(){cpu_set_t c;CPU_ZERO(&c);CPU_SET(1,&c);sched_setaffinity(0,sizeof c,&c);
 static int32_t p1[256] __attribute__((aligned(64))),p2[256] __attribute__((aligned(64))); uint64_t s1[25],s2[25];
 for(int i=0;i<256;i++)p1[i]=p2[i]=(i*7919)%8380417; for(int i=0;i<25;i++)s1[i]=s2[i]=i*0x9e3779b97f4a7c15ull;
 INV(p1,ROOTS); kperm(s1); zipk(p2,ROOTS,s2);
 printf("correct: poly %d state %d\n",!memcmp(p1,p2,1024),!memcmp(s1,s2,200));
 uint64_t b1=~0ull,b2=~0ull,b3=~0ull,b4=~0ull;
 for(int r=0;r<50;r++){uint64_t t;
  t=__rdtsc(); for(int i=0;i<1000;i++){INV(p1,ROOTS);} t=__rdtsc()-t; if(t<b1)b1=t;
  t=__rdtsc(); for(int i=0;i<1000;i++){kperm(s1);} t=__rdtsc()-t; if(t<b2)b2=t;
  t=__rdtsc(); for(int i=0;i<1000;i++){INV(p1,ROOTS);kperm(s1);} t=__rdtsc()-t; if(t<b3)b3=t;
  t=__rdtsc(); for(int i=0;i<1000;i++){zipk(p2,ROOTS,s2);} t=__rdtsc()-t; if(t<b4)b4=t;}
 printf("invntt %.0f  kperm %.0f  seq %.0f  zipped %.0f  (saved %.0f TSC per pair)\n",b1/1e3,b2/1e3,b3/1e3,b4/1e3,(b3-b4)/1e3);
 return p1[3]^p2[5]^(int)s1[0]^(int)s2[0];}
