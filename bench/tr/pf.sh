#!/bin/bash
# pf.sh TREE ENTRY WL: counters and hot spots per verify (Threadripper)
H=$(cd "$(dirname "$0")" && pwd); D=/tmp/pf_$1; rm -rf $D; mkdir -p $D; tar xzf $H/$1.tgz -C $D; P=/usr/lib/linux-tools/6.8.0-155-generic/perf
gcc -std=gnu99 -O2 -g -w -DENTRY=$2 -DREPS=60 -fno-jump-tables -march=x86-64 -mtune=generic -mavx2 -msha -mbmi -mbmi2 -madx -I$D/include -I$D/src $D/src/x86_64/verify.c $(ls $D/src/x86_64/*.S 2>/dev/null) $H/pmain.c -o $D/k
taskset -c 5 $P stat -x, -e cycles:u,instructions:u,branches:u,branch-misses:u $D/k $H/$3 2>&1 | awk -F, '{printf "%s per verify %.0f\n",$3,$1/3840}'
taskset -c 5 $P record -q -o $D/p -e cycles:u $D/k $H/$3 >/dev/null 2>&1; $P report -i $D/p --stdio --sort symbol 2>/dev/null | grep -v "^#" | grep -v "^$" | head -14
taskset -c 5 $P record -q -o $D/m -e branch-misses:u $D/k $H/$3 >/dev/null 2>&1; $P report -i $D/m --stdio --sort symbol,srcline 2>/dev/null | grep -v "^#" | grep -v "^$" | head -${4:-16}
