#include <stdio.h>
#include <stdint.h>
#include <x86intrin.h>
extern unsigned long long PH[12];
int slhdsa_sha2_128s_verify_x86_64(const uint8_t*,const uint8_t*,const uint8_t*);
int main(int c,char**v){static uint8_t b[1<<22];FILE*f=fopen(v[1],"rb");size_t n=fread(b,1,sizeof b,f)/7920;if(n>64)n=64;(void)c;
double best=1e18,bp[12];
for(int r=0;r<41;r++){for(int k=0;k<12;k++)PH[k]=0;unsigned long long t=__rdtsc();for(size_t i=0;i<n;i++){const uint8_t*p=b+7920*i;slhdsa_sha2_128s_verify_x86_64(p,p+7888,p+32);}t=__rdtsc()-t;if(t<best){best=t;for(int k=0;k<12;k++)bp[k]=(double)PH[k]/n;}}
double x=best/n; const char*nm[]={"hmsg","fors","tk","auth","begin","wsetup","w5c","tails","","","tlrun"};
printf("shph total %.0f |",x);for(int k=0;k<11;k++)if(k!=8&&k!=9)printf(" %s %.0f",nm[k],bp[k]);double s=0;for(int k=0;k<11;k++)s+=bp[k];printf(" | other %.0f\n",x-s);return 0;}
