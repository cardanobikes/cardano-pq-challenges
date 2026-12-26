#!/bin/bash
# Phase profile of the SHA2 record (benchmark only).
H=$(cd "$(dirname "$0")" && pwd); CH=$1; cd $H
$CH/judge/bin/cases --raw workload 1000 > /tmp/wl.bin || exit 0
gcc -std=gnu99 -O2 -fno-jump-tables -march=x86-64 -mtune=generic -mavx2 -msha -mbmi -mbmi2 -madx -Iinclude src/x86_64/verify.c drv9.c -o /tmp/d9p && /tmp/d9p /tmp/wl.bin | tail -2 | sed 's/^/prof /'
