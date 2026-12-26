for r in 1 2; do bash $(dirname $0)/tr/abq.sh lf u3 wlk.bin slhdsa_shake_128s_verify_x86_64; done
bash $(dirname $0)/tr/abq.sh u2 u3 wlk.bin slhdsa_shake_128s_verify_x86_64 | sed 's/abq/abq u2-u3/'
