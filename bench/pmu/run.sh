#!/bin/bash
# PMU probe (Intel runners expose a vPMU; AMD ones do not): x4 Keccak,
# forward and inverse NTT; cycles, instructions, uops per port.
set -uo pipefail
H=$(cd "$(dirname "$0")/.." && pwd); R=$1; I=$2; T=$(mktemp -d)
sudo -n sysctl -q kernel.perf_event_paranoid=-1 2>/dev/null
grep -q GenuineIntel /proc/cpuinfo || { echo "pmu: not Intel, skipped"; exit 0; }
python3 - $R/x86_64/orbit.inc $R/x86_64/roots.inc $T/t.c <<'PY'
import sys,re
s=open(sys.argv[1]).read()+open(sys.argv[2]).read(); out='#include <stdint.h>\n'
for name,new,ty in [('pq_iota','IOTA','uint64_t'),('pq_rotations','ROT','uint64_t'),('pq_forward_roots','ROOTS_F','int32_t'),('pq_inverse_roots','ROOTS_I','int32_t')]:
    m=re.search(name+r'\[(\d*)\]\s*=\s*\{(.*?)\};',s,re.S)
    out+='__attribute__((aligned(64))) const %s %s[%s] = {%s};\n'%(ty,new,m.group(1),m.group(2))
open(sys.argv[3],'w').write(out)
PY
F="-std=c99 -O2 -march=x86-64 -mavx2 -I$R/x86_64 -I$R -I$I"
for u in stream_avx2 pq_forward pq_inverse pq_dot pq_sparse; do gcc-13 $F -c $R/x86_64/$u.S -o $T/$u.o; done
sym(){ nm $T/$1.o | awk -v f=$1 '$2=="T" && $3 ~ f {print $3}'; }
gcc-13 -O2 -DKIND=0 -DPQNS=$(sym stream_avx2) $H/pmu/pmu2.c $T/t.c $T/stream_avx2.o -o $T/x4
gcc-13 -O2 -DKIND=1 -DFN=$(sym pq_forward) -DROOTS=ROOTS_F $H/pmu/pmu2.c $T/t.c $T/pq_forward.o -o $T/fwd
gcc-13 -O2 -DKIND=1 -DFN=$(sym pq_inverse) -DROOTS=ROOTS_I $H/pmu/pmu2.c $T/t.c $T/pq_inverse.o -o $T/inv
for b in x4 fwd inv; do
  # GLC/RWC uops_dispatched: 01 p0, 02 p1, 04 p2_3_10, 10 p4_9, 20 p5_11, 40 p6, 80 p7_8
  echo "pmu $b A $($T/$b 0x01b2 0x02b2 0x20b2 0x40b2 2>&1)"
  echo "pmu $b B $($T/$b 0x04b2 0x10b2 0x80b2 0x01a6 2>&1)"
done
