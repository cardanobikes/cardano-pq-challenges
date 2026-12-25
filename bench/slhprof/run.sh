#!/bin/bash
H=$(cd "$(dirname "$0")" && pwd); CH=$1; cd $H
$CH/judge/bin/cases --raw workload 1000 > /tmp/wl.bin || exit 0
gcc -std=gnu99 -O2 -fno-jump-tables -march=x86-64 -mtune=generic -mavx2 -msha -mbmi -mbmi2 -madx -Iinclude -Isrc prof.c -o /tmp/prof 2>&1 | head -5 && /tmp/prof /tmp/wl.bin | sed 's/^/prof /'
