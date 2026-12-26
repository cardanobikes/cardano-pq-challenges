#!/bin/bash
# ab.sh VARIANT_PATCH (overpatch on the record's src): paired A/B, record=A, variant=B, pinned.
set -e
cd ~/trsha; P=$1; N=${2:-v}
rm -rf $N && cp -r rec $N && (cd $N/src && patch -p1 -s < ~/trsha/$P)
F="-std=gnu99 -O2 -fno-jump-tables -march=x86-64 -mtune=generic -mavx2 -msha -mbmi -mbmi2 -madx"
gcc $F -Irec/include -c rec/src/x86_64/verify.c -o a.o && objcopy --redefine-sym slhdsa_sha2_128s_verify_x86_64=vA a.o A.o
gcc $F -I$N/include -c $N/src/x86_64/verify.c -o b.o && objcopy --redefine-sym slhdsa_sha2_128s_verify_x86_64=vB b.o B.o
gcc -O2 bb/bench/tr/cmp.c A.o B.o -o cmp && ./cmp wl.bin
gcc -O2 bb/bench/tr/pair.c A.o B.o -o pair && for i in 1 2 3; do taskset -c 5 ./pair wl.bin; done
