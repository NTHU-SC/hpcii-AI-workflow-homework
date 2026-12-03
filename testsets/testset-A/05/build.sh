#!/bin/bash
set -e
cd "$(dirname "$0")"
gcc -O3 -fprofile-generate -fopenmp -o heat heat.c
cat > train.in <<'EOF'
1000 350 500 800
320
3
0.10 0.10 0.30 0.40 0.02
0.50 0.20 0.90 0.30 0.01
0.40 0.60 0.60 0.90 0.04
EOF
OMP_NUM_THREADS=1 ./heat train.in train.out > /dev/null
OMP_NUM_THREADS=1 ./heat train.in train.out > /dev/null
gcc -O3 -fprofile-use -fprofile-correction -fopenmp -o heat heat.c
rm -f train.in train.out *.gcda
