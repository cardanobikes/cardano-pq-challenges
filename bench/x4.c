#define _GNU_SOURCE
#include <stdio.h>
#include <stdint.h>
#include <sched.h>
#include <x86intrin.h>
void PQNS(uint64_t*,const uint64_t*,const uint64_t*,uint64_t*,const uint16_t*,const uint8_t*);
extern const uint64_t IOTA[], ROT[];
int main(){cpu_set_t c;CPU_ZERO(&c);CPU_SET(1,&c);sched_setaffinity(0,sizeof c,&c);
 static uint64_t st[100] __attribute__((aligned(64))); static uint64_t tape[570] __attribute__((aligned(64)));
 uint16_t off[5]={0,109*8,218*8,327*8,0}; for(int i=0;i<100;i++)st[i]=i*0x9e3779b97f4a7c15ull;
 uint64_t best=~0ull; for(int r=0;r<30;r++){uint64_t t=__rdtsc(); for(int i=0;i<2000;i++) PQNS(st,IOTA,ROT,tape,off,0); t=__rdtsc()-t; if(t<best)best=t;}
 printf("%.1f TSC/call  chk %llx\n",best/2000.0,(unsigned long long)st[7]);}
