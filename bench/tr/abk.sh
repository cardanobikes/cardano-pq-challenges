#!/bin/bash
# abk.sh PATCH NAME: SHAKE paired A/B (record=A), pinned to one core.
set -e
cd ~/trshk; P=$1; N=${2:-v}
rm -rf $N && cp -r rec $N && (cd $N/src && patch -p1 -s < ~/trshk/$P)
F="-std=gnu99 -O2 -fno-jump-tables -march=x86-64 -mtune=generic -mavx2 -mbmi -mbmi2 -madx"
for t in rec $N; do gcc $F -I$t/include -c $t/src/x86_64/verify.c -o $t.o; gcc -c $t/src/x86_64/keccak_x4i_avx2.S -o ${t}_k.o; done
objcopy --redefine-sym slhdsa_shake_128s_verify_x86_64=vA rec.o A.o
objcopy --redefine-sym slhdsa_shake_128s_verify_x86_64=vB $N.o B.o
objcopy --redefine-sym slh_fh4=slh_fh4_B ${N}_k.o Bk.o; objcopy --redefine-sym slh_fh4=slh_fh4_B B.o B2.o
gcc -O2 bb/bench/tr/cmp.c A.o rec_k.o B2.o Bk.o -o cmp && ./cmp wl.bin
gcc -O2 bb/bench/tr/pair.c A.o rec_k.o B2.o Bk.o -o pair && for i in 1 2 3; do taskset -c 5 ./pair wl.bin; done
