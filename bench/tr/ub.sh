#!/bin/bash
H=$(cd "$(dirname "$0")" && pwd); gcc -O2 -msha -mavx2 $H/ub.c -o /tmp/ub && taskset -c 2 /tmp/ub
