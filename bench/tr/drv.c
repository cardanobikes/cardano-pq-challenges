#include <stdio.h>
#include <stdint.h>
#include <string.h>
#include <x86intrin.h>
#include "pqverify.h"
int main(int c,char**v){ (void)c; static uint8_t buf[1<<22]; FILE*f=fopen(v[1],"rb"); size_t n=fread(buf,1,sizeof buf,f)/7920; if(n>256)n=256;
 int ok=0; uint64_t best=~0ull;
 for(int r=0;r<20;r++){ uint64_t t=__rdtsc(); ok=0; for(size_t i=0;i<n;i++){ const uint8_t*p=buf+7920*i; ok+=slhdsa_sha2_128s_verify_x86_64(p,p+32+7856,p+32);} t=__rdtsc()-t; if(t<best)best=t;}
 printf("ok %d/%zu  %.0f core cycles/verify\n",ok,n,(double)best/n/0.636);}
