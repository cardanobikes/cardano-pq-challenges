#!/bin/bash
H=$(cd "$(dirname "$0")" && pwd); D=/tmp/kcost_$1; rm -rf $D; mkdir -p $D; tar xzf $H/$1.tgz -C $D
gcc -std=gnu99 -O2 -w -mavx2 -mbmi -mbmi2 -I$D/include -I$D/src $H/${2:-kcost}.c $D/src/x86_64/*.S -o $D/k && for i in 1 2 3; do taskset -c 2 $D/k; done
