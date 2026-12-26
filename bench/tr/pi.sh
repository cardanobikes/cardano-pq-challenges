#!/bin/bash
# pi.sh TREE ENTRY WL: instructions per symbol and per source line, per verify
H=$(cd "$(dirname "$0")" && pwd); D=/tmp/pf_$1; P=/usr/lib/linux-tools/6.8.0-155-generic/perf
taskset -c 5 $P record -q -c 100003 -o $D/i -e instructions:u $D/k $H/$3 >/dev/null 2>&1
$P report -i $D/i --stdio --sort symbol 2>/dev/null | grep -v "^#" | grep -v "^$" | head -12
$P report -i $D/i --stdio --sort symbol,srcline 2>/dev/null | grep "batch4.h\|verify\|immintrin\|avx2intrin\|string" | head -${4:-40} | awk '{print $1,$3,$4}'
