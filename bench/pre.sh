for r in 1 2; do bash $(dirname $0)/tr/abq.sh lf u4 wlk.bin slhdsa_shake_128s_verify_x86_64; done
bash $(dirname $0)/tr/abq.sh u3 u4 wlk.bin slhdsa_shake_128s_verify_x86_64 | sed 's/abq/abq u3-u4/'
