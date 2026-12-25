#include <stdio.h>
#include <stdint.h>
#include <x86intrin.h>
#include "pqverify.h"
extern uint64_t pt[8];
int main(int c,char**v){ (void)c; static uint8_t buf[1<<22]; FILE*f=fopen(v[1],"rb"); size_t n=fread(buf,1,sizeof buf,f)/7920; if(n>256)n=256;
 for(int r=0;r<3;r++){ for(int k=0;k<8;k++)pt[k]=0; uint64_t t=__rdtsc(); for(size_t i=0;i<n;i++){const uint8_t*p=buf+7920*i; slhdsa_sha2_128s_verify_x86_64(p,p+7888,p+32);} t=__rdtsc()-t;
 printf("phase total %.0f wots %.0f T_l %.0f Hpath %.0f fors %.0f init %.0f TSC/verify\n",(double)t/n,(double)pt[0]/n,(double)pt[1]/n,(double)pt[2]/n,(double)pt[3]/n,(double)pt[4]/n);}}
