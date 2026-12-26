#!/bin/bash
H=$(cd "$(dirname "$0")" && pwd); P=/usr/lib/linux-tools/6.8.0-155-generic/perf
for t in "$@"; do echo "== $t"; bash $H/pf.sh $t slhdsa_shake_128s_verify_x86_64 wlk.bin 12
taskset -c 5 $P stat -M PipelineL1 /tmp/pf_$t/k $H/wlk.bin 2>&1 | grep "#" ; taskset -c 5 $P stat -M PipelineL2 /tmp/pf_$t/k $H/wlk.bin 2>&1 | grep "#"; done
