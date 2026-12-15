#!/bin/bash
# x4 Keccak microbench: record's stream_avx2.S vs each bench/x4sched/*.S
# (rescheduled loop bodies). Usage: x4run.sh <rec-src-dir> <include-dir>
set -euo pipefail
H=$(cd "$(dirname "$0")" && pwd); R=$1; I=$2; T=$(mktemp -d)
mk() { # name file
  local D=$T/$1; mkdir -p $D
  gcc-13 -std=c99 -O2 -march=x86-64 -mavx2 -mbmi -mbmi2 -I$R/x86_64 -I$R -I$I -c $2 -o $D/s.o
  python3 - $R/x86_64/orbit.inc $D/t.c <<'PY'
import sys,re
s=open(sys.argv[1]).read(); out='#include <stdint.h>\n#define PQ_IOTA(c) c,c,c,c\n'
for name,new in [('pq_iota','IOTA'),('pq_rotations','ROT')]:
    m=re.search(r'MLD_ALIGN static const uint64_t '+name+r'\[(\d+)\] = \{(.*?)\};',s,re.S)
    out+='__attribute__((aligned(32))) const uint64_t %s[%s] = {%s};\n'%(new,m.group(1),m.group(2))
open(sys.argv[2],'w').write(out)
PY
  local NS=$(nm $D/s.o | awk '/ T .*stream_avx2/{print $3}')
  gcc-13 -O2 -DPQNS=$NS $H/x4.c $D/t.c $D/s.o -o $T/x-$1
}
mk rec $R/x86_64/stream_avx2.S; names=rec
for f in $H/x4sched/*.S; do n=$(basename $f .S); mk $n $f; names="$names $n"; done
CPU=$(($(nproc)-1))
for r in 1 2 3; do for n in $names; do echo "$n $(taskset -c $CPU $T/x-$n)"; done; done > $T/res
python3 - $T/res <<'PY'
import sys,collections,statistics
d=collections.defaultdict(list); chk={}
for l in open(sys.argv[1]):
    p=l.split(); d[p[0]].append(float(p[1])); chk[p[0]]=p[-1]
b=statistics.median(d['rec']); bad=[n for n in chk if chk[n]!=chk['rec']]
print("x4 rec median %.1f TSC; wrong checksums: %s"%(b,bad))
for n,v in sorted(d.items()):
    print("x4all %s %.1f"%(n,statistics.median(v)))
for n,v in sorted(d.items(), key=lambda kv: statistics.median(kv[1]))[:15]:
    print("x4 %-14s %.1f  %.4f"%(n,statistics.median(v),b/statistics.median(v)))
PY
