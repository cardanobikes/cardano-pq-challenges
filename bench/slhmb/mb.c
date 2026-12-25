#include "pqverify.h"
#include <stdio.h>
#include <x86intrin.h>
#include "base.h"
#include "k.h"
static uint8_t B[8][64];
int main(void){ struct slh_mid mid; uint32_t st[8]={1,2,3,4,5,6,7,8}; slh_mid_load(&mid,st);
#define T(n,call) {uint64_t best=~0ull; for(int t=0;t<3000;t++){uint64_t a=__rdtsc(); for(int i=0;i<16;i++){call;} uint64_t d=__rdtsc()-a; if(d<best)best=d;} printf("mb x%d %.1f TSC/hash\n",n,best/16.0/n);}
#define b(i) B[i]
#define o(i) B[i]+22
 T(1,k1(&mid,&mid,b(0),o(0))) T(2,k2(&mid,&mid,b(0),b(1),o(0),o(1))) T(3,k3(&mid,&mid,b(0),b(1),b(2),o(0),o(1),o(2)))
 T(4,k4(&mid,&mid,b(0),b(1),b(2),b(3),o(0),o(1),o(2),o(3))) T(5,k5(&mid,&mid,b(0),b(1),b(2),b(3),b(4),o(0),o(1),o(2),o(3),o(4)))
 T(6,k6(&mid,&mid,b(0),b(1),b(2),b(3),b(4),b(5),o(0),o(1),o(2),o(3),o(4),o(5)))
 T(8,k8(&mid,&mid,b(0),b(1),b(2),b(3),b(4),b(5),b(6),b(7),o(0),o(1),o(2),o(3),o(4),o(5),o(6),o(7)))
 return 0;}
