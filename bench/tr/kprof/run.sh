#!/bin/bash
# run.sh TREE: serial-path profile of a SHAKE tree on this machine.
H=$(cd "$(dirname "$0")" && pwd); T=$1
gcc -std=gnu99 -O2 -fno-jump-tables -march=x86-64 -mtune=generic -mavx2 -mbmi -mbmi2 -madx -I$T/include -I$T/src $H/prof.c $T/src/x86_64/keccak_x4i_avx2.S -o /tmp/kprof 2>&1 | grep -E "error" | head -5
taskset -c 5 /tmp/kprof ${2:-$HOME/trshk/wl.bin}
