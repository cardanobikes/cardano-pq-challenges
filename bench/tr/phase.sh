#!/bin/bash
H=$(cd "$(dirname "$0")" && pwd); D=/tmp/ph_$1; rm -rf $D; mkdir -p $D; tar xzf $H/$1.tgz -C $D; python3 $H/phase.py $D
gcc -std=gnu99 -O2 -w -fno-jump-tables -march=x86-64 -mtune=generic -mavx2 -mbmi -mbmi2 -madx -I$D/include -I$D/src $H/phase.c $D/src/x86_64/*.S -o $D/k && for i in 1 2; do $D/k $H/wlk.bin; done
