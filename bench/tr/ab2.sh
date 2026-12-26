#!/bin/bash
# ab2.sh REC.tgz NEW.tgz WL SYMBOL [REPS]: paired A/B of two trees, one pinned core.
set -e; H=$(cd "$(dirname "$0")" && pwd); D=~/ab2; mkdir -p $D
F="-std=gnu99 -O2 -fno-jump-tables -march=x86-64 -mtune=generic -mavx2 -msha -mbmi -mbmi2 -madx"
for x in $1:vA $2:vB; do t=${x%:*}; s=${x#*:}; rm -rf $D/$s; mkdir $D/$s; tar xzf $H/$t -C $D/$s
 gcc $F -w -I$D/$s/include -c $D/$s/src/x86_64/verify.c -o $D/$s/v.o; o=$D/$s/v.o
 for f in $D/$s/src/x86_64/*.S; do [ -f $f ] && gcc -c $f -o $f.o && o="$o $f.o"; done
 ld -r $o -o $D/$s.o; objcopy --redefine-sym $4=$s --keep-global-symbol=$s $D/$s.o; done
gcc -O2 -w $H/cmp.c $D/vA.o $D/vB.o -o $D/cmp; $D/cmp $H/$3
gcc -O2 -w $H/pair.c $D/vA.o $D/vB.o -o $D/pair; for i in $(seq ${5:-3}); do taskset -c 5 $D/pair $H/$3; done
