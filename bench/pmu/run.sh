#!/bin/bash
# PMU probe on the x4 Keccak call: core cycles, instructions and raw events.
set -uo pipefail
H=$(cd "$(dirname "$0")/.." && pwd); R=$1; I=$2; T=$(mktemp -d)
sudo -n sysctl -q kernel.perf_event_paranoid=-1 2>/dev/null; echo "pmu paranoid=$(cat /proc/sys/kernel/perf_event_paranoid 2>/dev/null)"
gcc-13 -std=c99 -O2 -march=x86-64 -mavx2 -I$R/x86_64 -I$R -I$I -c $R/x86_64/stream_avx2.S -o $T/s.o
python3 - $R/x86_64/orbit.inc $T/t.c <<'PY'
import sys,re
s=open(sys.argv[1]).read(); out='#include <stdint.h>\n'
for name,new in [('pq_iota','IOTA'),('pq_rotations','ROT')]:
    m=re.search(r'MLD_ALIGN static const uint64_t '+name+r'\[(\d+)\] = \{(.*?)\};',s,re.S)
    out+='__attribute__((aligned(32))) const uint64_t %s[%s] = {%s};\n'%(new,m.group(1),m.group(2))
open(sys.argv[2],'w').write(out)
PY
NS=$(nm $T/s.o | awk '/ T .*stream_avx2/{print $3}')
gcc-13 -O2 -DPQNS=$NS $H/pmu/pmu.c $T/t.c $T/s.o -o $T/p || exit 0
if grep -q AMD /proc/cpuinfo; then
  # Zen: 0x0ae dispatch stall 1 (umask: 0x01 int phys reg, 0x02 load q, 0x04 store q, 0x08 int sched?, 0x20 FP reg file, 0x40 FP sched, 0x80 FP misc)
  $T/p 0x00ae 0x01ae 0x20ae 0x40ae 2>&1 | sed 's/^/pmu zen-a /'
  $T/p 0x02ae 0x04ae 0x80ae 0x00af 2>&1 | sed 's/^/pmu zen-b /'
  $T/p 0x0103 0x0203 0x0403 0x0803 2>&1 | sed 's/^/pmu zen-c /'
else
  # Intel: uops_dispatched.port_0/1/5_6 (0xb2) and resource stalls
  $T/p 0x01b2 0x02b2 0x04b2 0x08b2 2>&1 | sed 's/^/pmu intel-a /'
  $T/p 0x02a2 0x08a2 0x10a2 0x01a2 2>&1 | sed 's/^/pmu intel-b /'
fi
