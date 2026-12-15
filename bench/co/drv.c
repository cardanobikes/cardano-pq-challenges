#define _GNU_SOURCE
#include <stdio.h>
#include <stdint.h>
#include <string.h>
#include <sched.h>
#include <stdlib.h>
#include <x86intrin.h>
struct co { uint64_t *src, *dst; };
void REC(uint64_t*,const uint64_t*,const uint64_t*,uint64_t*,const uint16_t*,const uint8_t*);
void CO(uint64_t*,const uint64_t*,const uint64_t*,uint64_t*,const uint16_t*,const uint8_t*, struct co*);
extern const uint64_t IOTA[], ROT[];
static uint64_t TAB[192] __attribute__((aligned(128)));
typedef struct { uint64_t lanes[100] __attribute__((aligned(32))); uint64_t tape[785] __attribute__((aligned(32))); uint64_t fifth[2][25] __attribute__((aligned(32))); struct co co; } ws;
static __attribute__((noinline)) void run(int mode, uint64_t *best){
  ws w; memset(&w,0,sizeof w);
  static const uint16_t off[5]={32,32+896,32+1792,32+2688,0};
  for(int r=0;r<400;r++){ uint64_t t0=__rdtsc();
    for(int k=0;k<8;k++){ if(mode){ w.co.src=w.fifth[0];w.co.dst=w.fifth[1]; CO(w.lanes,TAB,ROT,w.tape,off,0,&w.co);} else REC(w.lanes,IOTA,ROT,w.tape,off,0); }
    uint64_t d=__rdtsc()-t0; if(d<*best)*best=d; }
  __asm__ volatile(""::"r"(&w):"memory"); }
int main(int argc,char**argv){ cpu_set_t c; CPU_ZERO(&c); CPU_SET(atoi(argv[1]),&c); sched_setaffinity(0,sizeof c,&c);
  memcpy(TAB,IOTA,96*8); for(int k=0;k<12;k++) TAB[96+8*k+2]=k%PP;
  uint64_t b0=~0ull,b1=~0ull; for(int i=0;i<10;i++){ run(0,&b0); run(1,&b1);}
  printf("d=%d x4 %.1f  x4+co %.1f  co cost per call %.1f\n", 12*RR/PP, b0/8.0, b1/8.0, (b1-b0)/8.0); }
