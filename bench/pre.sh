for t in lf u5; do echo "phase $t"; bash $(dirname $0)/tr/phase.sh $t | tail -1; done
