#!/bin/bash
H=$(cd "$(dirname "$0")" && pwd); D=/tmp/shph_$1; rm -rf $D; mkdir -p $D; tar xzf $H/$1.tgz -C $D; python3 $H/shph.py $D
gcc -std=gnu99 -O2 -w -fno-jump-tables -march=x86-64 -mtune=generic -mavx2 -msha -mbmi -mbmi2 -madx -I$D/include $D/src/x86_64/verify.c $H/shph.c -o $D/k && for i in 1 2; do $D/k $H/wl.bin; done
