/* Cold-call co-run microbench: before every x4 call, execute 32 KB of
 * straight-line code and touch 64 KB of data (as the verify's NTTs and
 * sampling do between calls), then time that one call. Median of 3000. */
#define _GNU_SOURCE
#include <stdio.h>
#include <stdint.h>
#include <string.h>
#include <stdlib.h>
#include <sched.h>
#include <x86intrin.h>
struct co { uint64_t *src, *dst; const uint64_t *rc; };
void REC(uint64_t*,const uint64_t*,const uint64_t*,uint64_t*,const uint16_t*,const uint8_t*);
void CO(uint64_t*,const uint64_t*,const uint64_t*,uint64_t*,const uint16_t*,const uint8_t*, struct co*);
void thrash(void);
extern const uint64_t IOTA[], ROT[];
static uint64_t tab[8][192] __attribute__((aligned(128)));
static volatile uint64_t junk[8192];
static int cmp(const void*a,const void*b){uint64_t x=*(const uint64_t*)a,y=*(const uint64_t*)b;return x<y?-1:x>y;}
typedef struct { uint64_t lanes[100] __attribute__((aligned(32))); uint64_t tape[785] __attribute__((aligned(32))); uint64_t fifth[2][25] __attribute__((aligned(32))); struct co co; } ws;
int main(int argc,char**argv){ cpu_set_t c; CPU_ZERO(&c); CPU_SET(atoi(argv[1]),&c); sched_setaffinity(0,sizeof c,&c);
  for(int q=0;q<8;q++) memcpy(tab[q],IOTA,96*8);
  static ws w; memset(&w,0,sizeof w);
  static const uint16_t off[5]={32,32+896,32+1792,32+2688,0};
  enum{N=3000}; static uint64_t t[2][N];
  for(int rep=0;rep<2;rep++) for(int k=0;k<N;k++){
    for(int mode=0;mode<2;mode++){
      thrash(); for(int i=0;i<8192;i+=8) junk[i]++;
      w.co.src=w.fifth[0]; w.co.dst=w.fifth[1]; w.co.rc=0;
      uint64_t t0=__rdtsc();
      if(mode) CO(w.lanes,tab[k&3],ROT,w.tape,off,0,&w.co); else REC(w.lanes,IOTA,ROT,w.tape,off,0);
      t[mode][k]=__rdtsc()-t0; } }
  qsort(t[0],N,8,cmp); qsort(t[1],N,8,cmp);
  printf("cold x4 %.0f  x4+co %.0f  co cost per cold call %.0f\n",(double)t[0][N/2],(double)t[1][N/2],(double)t[1][N/2]-(double)t[0][N/2]);
  return 0; }
