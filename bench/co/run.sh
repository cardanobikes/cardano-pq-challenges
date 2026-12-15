#!/bin/bash
# Co-run density microbench: the record's x4 call vs stream_cod kernels running R scalar Keccak
# rounds of a fifth state per P first-round passes (bench/co/cod_R_P.S, 12R/P rounds per call).
# Usage: run.sh <rec-src-dir> <include-dir> <cpu>
set -euo pipefail
H=$(cd "$(dirname "$0")" && pwd); R=$1; I=$2; CPU=$3; T=$(mktemp -d)
gcc-13 -std=c99 -O2 -march=x86-64 -mavx2 -mbmi -mbmi2 -I$R/x86_64 -I$R -I$I -c $R/x86_64/stream_avx2.S -o $T/rec.o
python3 - $R/x86_64/orbit.inc $T/t.c <<'PY'
import sys,re
s=open(sys.argv[1]).read(); out='#include <stdint.h>\n#define PQ_IOTA(c) c,c,c,c\n'
for name,new in [('pq_iota','IOTA'),('pq_rotations','ROT')]:
    m=re.search(r'MLD_ALIGN static const uint64_t '+name+r'\[(\d+)\] = \{(.*?)\};',s,re.S)
    out+='__attribute__((aligned(32))) const uint64_t %s[%s] = {%s};\n'%(new,m.group(1),m.group(2))
open(sys.argv[2],'w').write(out)
PY
python3 -c "print('.text\n.globl thrash\nthrash:'); [print('        addq \$1, %rax') for _ in range(8192)]; print('        ret\n.section .note.GNU-stack,\"\",%progbits')" > $T/thrash.S
gcc-13 -c $T/thrash.S -o $T/thrash.o
RN=$(nm $T/rec.o | awk '/ T .*stream_avx2/{print $3}')
for f in $H/*.S; do n=$(basename $f .S)
  case $n in coe) r=1; p=1;; cof) r=2; p=1;; *) rp=${n#cod_}; r=${rp%_*}; p=${rp#*_};; esac
  cp $f $R/x86_64/zz_$n.S
  gcc-13 -std=c99 -O2 -march=x86-64 -mavx2 -mbmi -mbmi2 -I$R/x86_64 -I$R -I$I -c $R/x86_64/zz_$n.S -o $T/$n.o; rm $R/x86_64/zz_$n.S
  CN=$(nm $T/$n.o | awk '/ T .*stream_co/{print $3}')
  gcc-13 -O2 -DRR=$r -DPP=$p -DREC=$RN -DCO=$CN $H/drv.c $T/t.c $T/rec.o $T/$n.o -o $T/x-$n
  gcc-13 -O2 -DREC=$RN -DCO=$CN $H/drvcold.c $T/t.c $T/rec.o $T/$n.o $T/thrash.o -o $T/y-$n
done
for rep in 1 2 3; do for f in $H/*.S; do n=$(basename $f .S); echo "co $n $(taskset -c $CPU $T/x-$n $CPU)"; done; done
for rep in 1 2; do for f in $H/*.S; do n=$(basename $f .S); echo "co $n $(taskset -c $CPU $T/y-$n $CPU)"; done; done
