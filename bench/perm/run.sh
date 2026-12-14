#!/bin/bash
# Scalar Keccak-f1600 single-permutation variants (tail of verify).
set -euo pipefail
cd "$(dirname "$0")"; T=$(mktemp -d); CPU=$(($(nproc)-1))
for f in p_*.S; do gcc-13 -O2 perm.c $f -o $T/${f%.S}; done
for r in 1 2 3; do for f in p_*.S; do echo "permall ${f%.S} $(taskset -c $CPU $T/${f%.S})"; done; done | awk '{print $1,$2,$3,$6}' | sort | awk '{k=$2; v[k]=v[k]" "$3; c[k]=$4} END{for(k in v) print "permall", k, v[k], c[k]}'
