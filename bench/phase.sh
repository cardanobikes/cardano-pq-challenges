#!/bin/bash
# Judge-like layout phases: each tree's units partially linked into one
# tree.o (merge script as in the judge kit), then linked after a 0/16/32/48
# byte pad. Interleaved rounds; per-phase medians and ratios vs rec.
# Usage: phase.sh <workdir> <include-dir> <cpu> <driver.c> name...
set -euo pipefail
W=$1; I=$2; CPU=$3; DRV=$4; shift 4
C="-std=c99 -O2 -fno-stack-protector -fstack-clash-protection -D_FORTIFY_SOURCE=0 -fno-jump-tables -march=x86-64 -mtune=generic -fcf-protection=none -I$I"
ISA="-mavx2 -mpopcnt -mbmi -mbmi2 -madx"
L="-Wl,-z,noexecstack -Wl,-z,separate-code -Wl,-z,relro -Wl,-z,now"
gcc-13 -O2 -c $DRV -o $W/phdrv.o
for n in rec "$@"; do O=$W/ph-$n; rm -rf $O; mkdir -p $O; k=0; objs=""
  for u in $(ls $W/$n/x86_64/*.c $W/$n/x86_64/*.S | sort); do gcc-13 $C $ISA -c $u -o $O/u$k.o; objs="$objs $O/u$k.o"; k=$((k+1)); done
  printf 'SECTIONS\n{\n  .text : {\n    *(.text .text.*)\n  }\n}\n' > $O/merge.ld
  ld -r -T $O/merge.ld -o $O/tree.o $objs
  for p in 0 16 32 48; do
    printf '\t.text\n\t.p2align 0\n\t.globl pqv_layout_pad\npqv_layout_pad:\n\t.fill %d, 1, 0xcc\n\t.section .note.GNU-stack,"",%%progbits\n' $p > $O/pad$p.S
    gcc-13 -c $O/pad$p.S -o $O/pad$p.o
    if [ $p = 0 ]; then gcc-13 $L $W/phdrv.o $O/tree.o -o $O/x$p; else gcc-13 $L $W/phdrv.o $O/pad$p.o $O/tree.o -o $O/x$p; fi
  done; done
rm -f $W/phres.txt
for r in $(seq 1 ${PROUNDS:-8}); do for p in 0 16 32 48; do for n in rec "$@"; do
  taskset -c $CPU $W/ph-$n/x$p $W/wl.bin 10 | awk -v n=$n -v p=$p '{if($1!="ok=768/1024"){print "WRONG",n,p > "/dev/stderr"; exit 1} print n, p, $5}' >> $W/phres.txt; done; done; done
python3 - $W/phres.txt <<'PY'
import sys,collections,statistics
d=collections.defaultdict(list)
for l in open(sys.argv[1]):
    n,p,v=l.split(); d[(n,p)].append(float(v))
names=sorted({n for n,p in d}, key=lambda n:(n!='rec',n))
for n in names:
    if n=='rec': continue
    rs=[]
    for p in ['0','16','32','48']:
        r=statistics.median(d[('rec',p)])/statistics.median(d[(n,p)]); rs.append(r)
    print(f"phase {n:10s} " + "  ".join(f"p{p} {r:.4f}" for p,r in zip(['0','16','32','48'],rs)) + f"   mean {sum(rs)/4:.4f}   rec medians " + " ".join(f"{statistics.median(d[('rec',p)]):.0f}" for p in ['0','16','32','48']))
PY
