#!/bin/bash
# SHAKE A/B kit on the Threadripper.
set -e
cd ~ && rm -rf trshk && mkdir trshk && cd trshk
git clone -q --depth 1 https://github.com/Ryun1/improve.blue up
git clone -q --depth 1 -b pqv-bench https://github.com/cardanobikes/cardano-pq-challenges bb
C=up/challenges/slhdsa-shake128s-verify
cp -r $C/baseline rec && (cd rec && patch -p1 -s < ../$C/submissions/ramosn-shake-stride.patch)
cp bb/bench/tr/wlk.bin wl.bin
echo ok
