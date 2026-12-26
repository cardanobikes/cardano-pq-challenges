#!/bin/bash
# abq.sh REC NEW WL SYM: per-case best-of paired timing, quick
H=$(cd "$(dirname "$0")" && pwd); D=/tmp/abq_$2; rm -rf $D; mkdir -p $D
F="-std=gnu99 -O2 -fno-jump-tables -march=x86-64 -mtune=generic -mavx2 -msha -mbmi -mbmi2 -madx"
for x in $1:vA $2:vB; do t=${x%:*}; s=${x#*:}; mkdir $D/$s; tar xzf $H/$t.tgz -C $D/$s; gcc $F -w -I$D/$s/include -c $D/$s/src/x86_64/verify.c -o $D/$s/v.o; o=$D/$s/v.o
 for f in $D/$s/src/x86_64/*.S; do [ -f $f ] && gcc -c $f -o $f.o && o="$o $f.o"; done; ld -r $o -o $D/$s.o; objcopy --redefine-sym $4=$s --keep-global-symbol=$s $D/$s.o; done
cat > $D/q.c <<'E'
#include <stdio.h>
#include <stdint.h>
#include <stdlib.h>
#include <x86intrin.h>
int vA(const uint8_t*,const uint8_t*,const uint8_t*); int vB(const uint8_t*,const uint8_t*,const uint8_t*);
static int c(const void*a,const void*b){double x=*(double*)a-*(double*)b;return x<0?-1:x>0;}
int main(int ac,char**v){static uint8_t b[1<<22];FILE*f=fopen(v[1],"rb");size_t n=fread(b,1,sizeof b,f)/7920;(void)ac;double R[61];
double ma=1e18,mb=1e18;for(int r=0;r<61;r++){unsigned long long a=0,q=0,t;for(size_t i=0;i<n;i++){const uint8_t*p=b+7920*i;int o=(i^r)&1;for(int k=0;k<2;k++){t=__rdtsc();(k^o?vB:vA)(p,p+7888,p+32);t=__rdtsc()-t;if(k^o)q+=t;else a+=t;}}R[r]=(double)a/q;if(a<ma)ma=a;if(q<mb)mb=q;}
qsort(R,61,sizeof *R,c);printf("abq speedup median %.4f [%.4f %.4f] of-min %.4f (%.0f -> %.0f)\n",R[30],R[15],R[45],ma/mb,ma/n,mb/n);return 0;}
E
gcc -O2 $D/q.c $D/vA.o $D/vB.o -o $D/q && $D/q $H/$3
