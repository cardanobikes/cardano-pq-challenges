#define _GNU_SOURCE
#include <stdio.h>
#include <stdint.h>
#include <sched.h>
#include <x86intrin.h>
void pq_perm(uint64_t*);
int main(){cpu_set_t c;CPU_ZERO(&c);CPU_SET(1,&c);sched_setaffinity(0,sizeof c,&c);
 static uint64_t s[25]; for(int i=0;i<25;i++)s[i]=i*0x9e3779b97f4a7c15ull;
 uint64_t best=~0ull; for(int r=0;r<30;r++){uint64_t t=__rdtsc(); for(int i=0;i<2000;i++)pq_perm(s); t=__rdtsc()-t; if(t<best)best=t;}
 printf("%.1f TSC/perm chk %016llx\n",best/2000.0,(unsigned long long)s[3]);}
