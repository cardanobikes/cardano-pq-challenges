#!/bin/bash
# SHA2 A/B kit on the Threadripper: record tree, variants, paired timing pinned to one core.
set -e
cd ~ && rm -rf trsha && mkdir trsha && cd trsha
git clone -q --depth 1 https://github.com/Ryun1/improve.blue up
git clone -q --depth 1 -b pqv-bench https://github.com/cardanobikes/cardano-pq-challenges bb
C=up/challenges/slhdsa128s-verify
cp -r $C/baseline rec && (cd rec && patch -p1 -s < ../$C/submissions/ramosn-sha2-fourlane.patch)
echo rec ok
cp bb/bench/tr/wl.bin wl.bin
ls -la wl.bin
