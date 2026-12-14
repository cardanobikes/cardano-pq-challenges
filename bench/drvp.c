#define _GNU_SOURCE
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
#include <string.h>
#include <sched.h>
#include <x86intrin.h>
int mldsa44_verify_x86_64(const uint8_t*, const uint8_t*, const uint8_t*);
int main(int argc,char**argv){
  cpu_set_t c; CPU_ZERO(&c); CPU_SET(1,&c); sched_setaffinity(0,sizeof c,&c);
  FILE*f=fopen(argv[1],"rb"); static uint8_t buf[1024*3764]; size_t n=fread(buf,1,sizeof buf,f)/3764;
  int reps=argc>2?atoi(argv[2]):20; static uint8_t slot[4096] __attribute__((aligned(4096))); uint64_t best=~0ull; long ok=0;
  uint64_t *per=calloc(reps,8);
  for(int r=0;r<reps;r++){ uint64_t d=0;
    for(size_t i=0;i<n;i++){memcpy(slot,buf+3764*i,3764); const uint8_t*p=slot; uint64_t t0=__rdtsc(); ok+=mldsa44_verify_x86_64(p,p+3732,p+1312); d+=__rdtsc()-t0;}
 per[r]=d; if(d<best)best=d;}
  /* median */
  for(int i=0;i<reps;i++)for(int j=i+1;j<reps;j++)if(per[j]<per[i]){uint64_t t=per[i];per[i]=per[j];per[j]=t;}
  {extern uint64_t pt_acc[8],pt_cnt[8]; const char*nm[]={"x4step","take","dot","invntt","subtract","pack","finish","pre(hint,unpk,fwd)"}; for(int i=0;i<8;i++) printf("%-12s calls/verify %.2f  TSC/verify %.0f  per-call %.0f\n",nm[i],(double)pt_cnt[i]/(n*reps),(double)pt_acc[i]/(n*reps),(double)pt_acc[i]/(pt_cnt[i]?pt_cnt[i]:1));}
  printf("ok=%ld/%ld  min %.0f  med %.0f TSC/verify\n",ok/reps,(long)n,(double)best/n,(double)per[reps/2]/n);
}
