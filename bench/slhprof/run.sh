#!/bin/bash
# Profiles on the runner: phases of the prefix build, and the chain engine against the bare kernel.
H=$(cd "$(dirname "$0")" && pwd); CH=$1; cd $H
$CH/judge/bin/cases --raw workload 1000 > /tmp/wl.bin || { echo "prof: no cases"; exit 0; }
F="-std=c99 -O2 -fno-jump-tables -march=x86-64 -mtune=generic -mavx2 -msha -mbmi -mbmi2 -madx -Iinclude"
gcc $F src_ph/x86_64/verify.c drvph.c -o /tmp/dph && /tmp/dph /tmp/wl.bin | sed 's/^/prof /'
gcc $F -I../slhmb src_eng/x86_64/verify.c drvc2.c -o /tmp/deng && /tmp/deng /tmp/wl.bin | sed 's/^/prof /'
