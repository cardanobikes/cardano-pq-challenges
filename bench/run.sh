#!/bin/bash
# Benchmark the mldsa44-verify record (ramosn-mldsa44-paired by default) against
# variant patches (bench/variants/*.patch, -p1 against the patched src/).
# TSC per verify on the judge's workload; variants interleaved on one core.
set -euo pipefail
H=$(cd "$(dirname "$0")" && pwd); W=$PWD/work; mkdir -p $W; cd $W
lscpu | grep -E "Model name|^CPU\(s\)|Flags" | cut -c1-120
git clone -q --depth 1 https://github.com/Ryun1/improve.blue up
C=$W/up/challenges/mldsa44-verify
(cd $C/judge && cargo build -q --locked --release --bin cases --target-dir $W/target)
$W/target/release/cases --raw workload ${SEED:-7} > wl.bin
I=$C/reference/include
F="-std=c99 -O2 -fno-stack-protector -fno-jump-tables -march=x86-64 -mtune=generic -fcf-protection=none -mavx2 -mpopcnt -mbmi -mbmi2 -madx -I$I"
cp -r $C/baseline base && (cd base && patch -p1 -s < $C/submissions/${RECORD:-cardanobikes-fifth-state}.patch) && mv base/src rec
build() { # name dir [driver]
  local T=$W/obj-$1; mkdir -p $T
  for u in $2/x86_64/*.c $2/x86_64/*.S; do gcc-13 $F -c $u -o $T/$(basename $u).o; done
  gcc-13 -O2 ${3:-$H/drv.c} $T/*.o -o $W/v-$1
}
names="rec"; build rec rec
for p in $H/variants/*.patch; do n=$(basename $p .patch); rm -rf $n; cp -r rec $n
  [ -s $p ] && (cd $n && patch -p1 -s < $p)
  case $n in *p) build $n $n $H/drvp.c; profs="${profs:-} $n";; *) build $n $n; names="$names $n";; esac; done
CPU=$(($(nproc)-1))
[ -x $H/pmu/run.sh ] && $H/pmu/run.sh $W/rec $I || true
if ls $H/x4sched/*.S >/dev/null 2>&1; then echo "== x4 schedules =="; $H/x4run.sh $W/rec $I; fi
if [ -x $H/perm/run.sh ]; then $H/perm/run.sh; fi
if [ -x $H/co/run.sh ]; then echo "== co-run kernels =="; $H/co/run.sh $W/rec $I $CPU; fi
if ls $H/nttsched/*.S >/dev/null 2>&1; then echo "== ntt schedules =="; $H/nttrun.sh $W/rec $I; fi
if [ -s $H/prof.patch ]; then rm -rf prof; cp -r rec prof; (cd prof && patch -p1 -s < $H/prof.patch); build prof prof $H/drvp.c
  echo "== profile (rdtsc probes, rec) =="; taskset -c $CPU $W/v-prof wl.bin 10; fi
for n in ${profs:-}; do echo "== profile $n =="; taskset -c $CPU $W/v-$n wl.bin 10; done
if [ -s $H/phase.list ]; then echo "== layout phases =="; $H/phase.sh $W $I $CPU $H/drv.c $(cat $H/phase.list); fi
for r in $(seq 1 ${ROUNDS:-15}); do for n in $names; do
  taskset -c $CPU $W/v-$n wl.bin 10 | awk -v n=$n '{if($1!="ok=768/1024"){print "WRONG",n,$1 > "/dev/stderr"; exit 1} print n, $3, $5}' >> res.txt; done; done
python3 - <<'PY'
import collections,statistics
d=collections.defaultdict(list)
for l in open('res.txt'):
    n,mn,md=l.split(); d[n].append(float(md))
base=statistics.median(d['rec'])
for n,v in d.items():
    m=statistics.median(v); print(f"{n:12s} median {m:8.0f} TSC  speedup vs rec {base/m:.4f}  (n={len(v)}, spread {min(v):.0f}-{max(v):.0f})")
PY
