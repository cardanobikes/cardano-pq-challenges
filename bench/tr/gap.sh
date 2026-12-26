#!/bin/bash
H=$(cd "$(dirname "$0")" && pwd); D=/tmp/gap_$1; rm -rf $D; mkdir -p $D; tar xzf $H/$1.tgz -C $D; grep -q fh4a $D/src/x86_64/batch4.h && W=-DW1
gcc -std=gnu99 -O2 -w -fno-jump-tables -march=x86-64 -mtune=generic -mavx2 -mbmi -mbmi2 -madx $W -I$D/include -I$D/src $H/gap.c $D/src/x86_64/*.S -o $D/k && $D/k $H/wlk.bin | tail -${2:-2}
