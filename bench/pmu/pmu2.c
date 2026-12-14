#define _GNU_SOURCE
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
#include <string.h>
#include <unistd.h>
#include <sched.h>
#include <sys/ioctl.h>
#include <sys/syscall.h>
#include <linux/perf_event.h>
/* PMU of one routine: KIND 0 = x4 Keccak, 1 = NTT(poly, roots) */
#if KIND==0
void PQNS(uint64_t*,const uint64_t*,const uint64_t*,uint64_t*,const uint16_t*,const uint8_t*);
extern const uint64_t IOTA[], ROT[];
static uint64_t st[100] __attribute__((aligned(64))); static uint64_t tape[570] __attribute__((aligned(64)));
static uint16_t off[4]={0,109*8,218*8,327*8};
#define CALL() PQNS(st,IOTA,ROT,tape,off,0)
#else
void FN(int32_t*,const int32_t*); extern const int32_t ROOTS[];
static int32_t p[256] __attribute__((aligned(64)));
#define CALL() do{FN(p,ROOTS);p[0]&=0xfffff;}while(0)
#endif
static int ev(uint32_t type, uint64_t cfg, int group){
  struct perf_event_attr a; memset(&a,0,sizeof a); a.size=sizeof a; a.type=type; a.config=cfg;
  a.disabled=(group<0); a.exclude_kernel=1; a.exclude_hv=1; a.read_format=PERF_FORMAT_GROUP;
  return syscall(SYS_perf_event_open,&a,0,-1,group,0);
}
int main(int argc,char**argv){cpu_set_t c;CPU_ZERO(&c);CPU_SET(1,&c);sched_setaffinity(0,sizeof c,&c);
 int g=ev(PERF_TYPE_HARDWARE,PERF_COUNT_HW_CPU_CYCLES,-1); if(g<0){perror("perf_event_open");return 0;}
 int n=1; ev(PERF_TYPE_HARDWARE,PERF_COUNT_HW_INSTRUCTIONS,g); n++;
 for(int i=1;i<argc&&n<8;i++){uint64_t cfg=strtoull(argv[i],0,16); if(ev(PERF_TYPE_RAW,cfg,g)>=0)n++; else fprintf(stderr,"raw %s failed\n",argv[i]);}
 for(int i=0;i<2000;i++) CALL();
 ioctl(g,PERF_EVENT_IOC_RESET,PERF_IOC_FLAG_GROUP); ioctl(g,PERF_EVENT_IOC_ENABLE,PERF_IOC_FLAG_GROUP);
 for(int i=0;i<20000;i++) CALL();
 ioctl(g,PERF_EVENT_IOC_DISABLE,PERF_IOC_FLAG_GROUP);
 uint64_t buf[16]; if(read(g,buf,sizeof buf)<0){perror("read");return 0;}
 printf("cyc %.1f ins %.1f IPC %.2f",buf[1]/2e4,buf[2]/2e4,(double)buf[2]/buf[1]);
 for(uint64_t i=2;i<buf[0];i++) printf(" %s=%.1f",argv[i-1],buf[i+1]/2e4);
 printf("\n"); return 0;}
