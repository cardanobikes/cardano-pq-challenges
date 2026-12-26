#include <stdio.h>
#include <stdint.h>
int vA(const uint8_t*,const uint8_t*,const uint8_t*);
int vB(const uint8_t*,const uint8_t*,const uint8_t*);
int main(int c,char**v){(void)c;static uint8_t b[1<<23];FILE*f=fopen(v[1],"rb");size_t n=fread(b,1,sizeof b,f)/7920,i;int diff=0,ok=0;
for(i=0;i<n;i++){const uint8_t*p=b+7920*i;int a=vA(p,p+7888,p+32),bb=vB(p,p+7888,p+32);diff+=a!=bb;ok+=a==0;}
printf("cases %zu ok %d diff %d\n",n,ok,diff);return diff;}
