#!/bin/bash
# mldsa44-verify kit on the current record (lisicky-seamless), reusing ~/trkit's driver.
set -e
cd ~/trsha/up && git pull -q && cd ~
rm -rf trml && mkdir trml && cd trml
cp ~/trkit/drv.c ~/trkit/build.sh ~/trkit/run.sh ~/trkit/wl.bin .
mkdir variants
C=~/trsha/up/challenges/mldsa44-verify
cp -r $C/baseline rec && (cd rec && patch -p1 -s < $C/submissions/lisicky-seamless.patch)
./build.sh rec/src bin/rec 2>&1 | tail -3; mkdir -p bin
taskset -c 5 bin/rec wl.bin 10
