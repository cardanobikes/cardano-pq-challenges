#!/bin/bash
# Accept-style scoring with the judge's own bench (paired CPU time vs the reference, per tree),
# like Accept: each tree is scored in the same job, same machine, same seed; ratios vs the first tree.
# bench/judge.list: "name submission [overpatch]" (overpatch is -p1 against the tree's src/).
set -uo pipefail
H=$(cd "$(dirname "$0")" && pwd); W=$PWD/jw; mkdir -p $W; cd $W
lscpu | grep -E "Model name" | cut -c1-100
if [ -d $H/slhmb ]; then (cd $H/slhmb && python3 gen.py > k.h && gcc -O2 -march=x86-64 -mtune=generic -mavx2 -msha -mbmi2 -I. mb.c -o /tmp/slhmb && /tmp/slhmb) || echo "mb failed"; fi
git clone -q --depth 1 https://github.com/Ryun1/improve.blue up
CH=${CH:-$(cat $H/challenge 2>/dev/null || echo mldsa44-verify)}
C=$W/up/challenges/$CH
echo "challenge $CH"
(cd $C && ./setup.sh > $W/setup.json 2> $W/setup.err) || { tail -5 $W/setup.err; cat $W/setup.json; exit 1; }
[ -f $H/pre.sh ] && bash $H/pre.sh
[ -n "${PREONLY:-}" ] && exit 0
[ -x $H/slhprof/run.sh ] && $H/slhprof/run.sh $C
names=()
while read -r n sub over; do
  [ -z "$n" ] && continue
  rm -rf $W/t_$n; cp -r $C/baseline $W/t_$n
  case $sub in @*) rm -rf $W/t_$n/src; tar xzf $H/tr/${sub#@}.tgz -C $W/t_$n src; names+=($n); continue;; esac
  (cd $W/t_$n && patch -p1 -s < $C/submissions/$sub.patch) || { echo "patch $n failed"; exit 1; }
  if [ -n "${over:-}" ]; then (cd $W/t_$n/src && patch -p1 -s < $H/../$over) || { echo "overpatch $n failed"; exit 1; }; fi
  names+=($n)
done < $H/judge.list
if [ -n "${VERIFY:-}" ] && [ "${SHARD:-1}" = 1 ]; then
  rm -rf $C/candidate/src; mkdir -p $C/candidate; cp -r $W/t_$VERIFY/src $C/candidate/src
  (cd $C && ./build.sh > $W/vb.json 2>&1 && CB_SEED=4242 ./verifier/run > $W/ver.json 2>&1); echo "verify $VERIFY rc=$?"; tail -c 600 $W/ver.json; echo
fi
SH=${SHARD:-1}
for i in 1 2; do seed=$((SH*1000+i))
  for n in "${names[@]}"; do
    rm -rf $C/candidate/src; mkdir -p $C/candidate; cp -r $W/t_$n/src $C/candidate/src
    (cd $C && ./build.sh > $W/build_$n.json 2>&1) || { echo "build $n failed"; tail -3 $W/build_$n.json; continue; }
    (cd $C && CB_SEED=$seed ./bench/run > $W/b_${n}_$seed.json 2>$W/b_${n}_$seed.err)
    python3 -c "
import json,sys
d=json.load(open('$W/b_${n}_$seed.json')); m=d.get('metrics',d)
print('judge seed $seed $n speedup', m.get('speedup'), 'guard', m.get('guard'), 'portable', m.get('portable_speedup'), 'us', m.get('us_per_verify'), 'ref_us', m.get('reference_us_per_verify'))" || { echo "bench $n seed $seed failed"; head -c 400 $W/b_${n}_$seed.json; }
  done
done
