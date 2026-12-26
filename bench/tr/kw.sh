#!/bin/bash
H=$(cd "$(dirname "$0")" && pwd); D=/tmp/kw; rm -rf $D; mkdir -p $D; tar xzf $H/w1.tgz -C $D
gcc -std=gnu99 -O2 -w -mavx2 -mbmi -mbmi2 -I$D/include -I$D/src $H/kw.c $D/src/x86_64/*.S $H/kwd/kw.S -o $D/k && for i in 1 2 3; do taskset -c 2 $D/k; done
