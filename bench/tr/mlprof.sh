#!/bin/bash
# perf profile of the mldsa44-verify record on one pinned core.
cd ~/trml; P=/usr/lib/linux-tools/6.8.0-155-generic/perf
taskset -c 5 $P stat -e cycles:u,instructions:u -x, bin/rec wl.bin 30 2>&1 | tail -3
taskset -c 5 $P record -q -o perf.data -e cycles:u bin/rec wl.bin 30 > /dev/null 2>&1
$P report -i perf.data --stdio --sort symbol 2>/dev/null | grep -v "^#" | grep -v "^$" | head -25
