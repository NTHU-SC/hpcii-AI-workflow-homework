#!/bin/bash
set -e
cd "$(dirname "$0")"
gcc -O3 -march=native -fopenmp -o heat heat.c
