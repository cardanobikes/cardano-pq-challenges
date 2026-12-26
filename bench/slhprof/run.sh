#!/bin/bash
# Microbench: AVX2 x4 Keccak alone, scalar alone, and both in one round loop.
H=$(cd "$(dirname "$0")" && pwd); cd $H
gcc -O2 -mavx2 -I. k5b.c keccak_x4i_avx2.S -o /tmp/k5b 2>&1 | head -3 && /tmp/k5b | head -4 | sed 's/^/prof /'
