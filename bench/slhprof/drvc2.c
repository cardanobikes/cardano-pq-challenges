#include <stdio.h>
#include <stdint.h>
#include <string.h>
#include <x86intrin.h>
#include "pqverify.h"
#include "../slhmb/base.h"
#include "../slhmb/k.h"
extern uint64_t it_cnt, wt;
int main(int c,char**v){ (void)c; static uint8_t buf[1<<22]; FILE*f=fopen(v[1],"rb"); size_t n=fread(buf,1,sizeof buf,f)/7920; if(n>256)n=256;
 static uint8_t B[8][64]; struct slh_mid mid; uint32_t st[8]={1,2,3,4,5,6,7,8}; slh_mid_load(&mid,st);
 for(int rep=0;rep<3;rep++){
 it_cnt=0; wt=0; uint64_t t=__rdtsc(); for(size_t i=0;i<n;i++){const uint8_t*p=buf+7920*i; slhdsa_sha2_128s_verify_x86_64(p,p+7888,p+32);} t=__rdtsc()-t;
 uint64_t k=__rdtsc(); for(uint64_t i=0;i<it_cnt;i++) k4(&mid,&mid,B[0],B[1],B[2],B[3],B[0]+22,B[1]+22,B[2]+22,B[3]+22); k=__rdtsc()-k;
 printf("engine %.0f TSC/iter   bare k4 %.0f TSC/iter   (iters %lu, wots %.0f%% of verify)\n",(double)wt/it_cnt,(double)k/it_cnt,it_cnt/n,100.0*wt/t);}
}
