#include <stdio.h>
#include <stdint.h>
#include <x86intrin.h>
int vA(const uint8_t*,const uint8_t*,const uint8_t*); int vB(const uint8_t*,const uint8_t*,const uint8_t*);
int main(int c,char**v){(void)c; static uint8_t buf[1<<22]; FILE*f=fopen(v[1],"rb"); size_t n=fread(buf,1,sizeof buf,f)/7920; if(n>256)n=256;
 double ra[64]; int k=0; uint64_t ta=0,tb=0;
 for(int r=0;r<64;r++){ uint64_t t0=__rdtsc(); for(size_t i=0;i<n;i++){const uint8_t*p=buf+7920*i; vA(p,p+7888,p+32);} uint64_t t1=__rdtsc(); for(size_t i=0;i<n;i++){const uint8_t*p=buf+7920*i; vB(p,p+7888,p+32);} uint64_t t2=__rdtsc(); ra[k++]=(double)(t2-t1)/(t1-t0); ta+=t1-t0; tb+=t2-t1;}
 for(int i=0;i<k;i++)for(int j=i+1;j<k;j++)if(ra[j]<ra[i]){double x=ra[i];ra[i]=ra[j];ra[j]=x;}
 printf("B/A median %.4f  (A=%.0f B=%.0f cyc/verify)\n",ra[k/2],ta/0.636/64/n,tb/0.636/64/n);}
