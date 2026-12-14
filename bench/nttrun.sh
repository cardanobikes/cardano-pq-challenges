#!/bin/bash
# NTT microbench: record's pq_forward/pq_inverse vs bench/nttsched/*.S
# (files named L<fn>_<loop>_<params>.S: one loop rescheduled).
set -euo pipefail
H=$(cd "$(dirname "$0")" && pwd); R=$1; I=$2; T=$(mktemp -d)
python3 - $R/x86_64/roots.inc $T/roots.c <<'PY'
import sys,re
s=open(sys.argv[1]).read(); out='#include <stdint.h>\n'
for name,new in [('pq_forward_roots','ROOTS_F'),('pq_inverse_roots','ROOTS_I')]:
    m=re.search(name+r'\[(\d*)\]\s*=\s*\{(.*?)\};',s,re.S)
    out+='__attribute__((aligned(64))) const int32_t %s[%s] = {%s};\n'%(new,m.group(1),m.group(2))
open(sys.argv[2],'w').write(out)
PY
mk() { # name file fn
  local D=$T/$1; mkdir -p $D
  gcc-13 -std=c99 -O2 -march=x86-64 -mavx2 -I$R/x86_64 -I$R -I$I -c $2 -o $D/s.o
  local NS=$(nm $D/s.o | awk -v f=$3 '$2=="T" && $3 ~ f {print $3}')
  local RT=ROOTS_F; [ $3 = pq_inverse ] && RT=ROOTS_I
  gcc-13 -O2 -DFN=$NS -DROOTS=$RT $H/ntt.c $T/roots.c $D/s.o -o $T/x-$1
}
mk recF $R/x86_64/pq_forward.S pq_forward; mk recI $R/x86_64/pq_inverse.S pq_inverse; names="recF recI"
for f in $H/nttsched/*.S; do n=$(basename $f .S); fn=pq_forward; case $n in Lpq_inverse*) fn=pq_inverse;; esac; mk $n $f $fn; names="$names $n"; done
CPU=$(($(nproc)-1))
for r in 1 2 3; do for n in $names; do echo "$n $(taskset -c $CPU $T/x-$n)"; done; done > $T/res
python3 - $T/res <<'PY'
import sys,collections,statistics
d=collections.defaultdict(list); chk={}
for l in open(sys.argv[1]):
    p=l.split(); d[p[0]].append(float(p[1])); chk[p[0]]=p[-1]
bF=statistics.median(d['recF']); bI=statistics.median(d['recI'])
bad=[n for n in chk if chk[n]!=chk['recI' if 'inverse' in n or n=='recI' else 'recF']]
print("ntt recF %.1f recI %.1f wrong: %s"%(bF,bI,bad))
for n,v in sorted(d.items()):
    b=bI if ('inverse' in n or n=='recI') else bF
    print("nttall %s %.1f %.4f"%(n,statistics.median(v),b/statistics.median(v)))
PY
