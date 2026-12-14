#!/bin/bash
# Probe: one inverse NTT (AVX2) and one scalar Keccak-f1600, run back to back
# vs instruction-interleaved (zip.S). Shows how much a scalar permutation
# costs when co-run with vector work on this CPU.
set -euo pipefail
cd "$(dirname "$0")"; T=$(mktemp -d)
gcc-13 -c pq_inverse.S -o $T/inv.o && gcc-13 -c zip.S -o $T/zip.o
gcc-13 -O2 -mbmi -mbmi2 -DINV=pq_inverse t.c roots.c keccak.c $T/zip.o $T/inv.o -o $T/t
for i in 1 2 3; do taskset -c $(($(nproc)-1)) $T/t || true; done
