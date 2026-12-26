#!/bin/bash
# Instruction mix (by mnemonic) and sample share for a symbol in the mldsa record.
cd ~/trml; P=/usr/lib/linux-tools/6.8.0-155-generic/perf
for s in "$@"; do
echo "== $s"
$P annotate -i perf.data --stdio -s $s 2>/dev/null | awk -F: '/^ +[0-9.]+ +:/{p=$1+0; split($3,a," "); m=a[1]; if(m!=""){c[m]++; w[m]+=p; n++}} END{for(k in c) printf "%-14s %5d insns %6.2f%%\n",k,c[k],w[k]; print "total insns",n}' | sort -k2 -nr | head -14
done
