#include <stdio.h>
#include <stdint.h>
int ENTRY(const uint8_t*,const uint8_t*,const uint8_t*);
int main(int c,char**v){static uint8_t b[1<<23];FILE*f=fopen(v[1],"rb");size_t n=fread(b,1,sizeof b,f)/7920;int s=0;if(n>64)n=64;for(int r=0;r<REPS;r++)for(size_t i=0;i<n;i++){const uint8_t*p=b+7920*i;s+=ENTRY(p,p+7888,p+32);}return s==12345;}
