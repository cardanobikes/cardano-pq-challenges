#include <stdio.h>
#include <stdint.h>
#include <x86intrin.h>
int slhdsa_sha2_128s_verify_x86_64(const uint8_t*,const uint8_t*,const uint8_t*);
extern unsigned long long PT[8];
int main(int c,char**v){(void)c;static uint8_t b[1<<22];FILE*f=fopen(v[1],"rb");size_t n=fread(b,1,sizeof b,f)/7920;if(n>256)n=256;
for(int r=0;r<4;r++){for(int k=0;k<8;k++)PT[k]=0;uint64_t t=__rdtsc();for(size_t i=0;i<n;i++){const uint8_t*p=b+7920*i;slhdsa_sha2_128s_verify_x86_64(p,p+7888,p+32);}t=__rdtsc()-t;
double x=(double)n; printf("total %.0f wots %.0f tl %.0f hpath+digits %.0f fors %.0f ftl %.0f hmsg %.0f other %.0f\n",t/x,PT[0]/x,PT[1]/x,(PT[6]-PT[0]-PT[1])/x,PT[3]/x,PT[4]/x,PT[5]/x,(t-PT[6]-PT[3]-PT[4]-PT[5])/x);}}
