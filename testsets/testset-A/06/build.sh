#!/bin/bash
set -e
cd "$(dirname "$0")"
gcc -O3 -fopenmp -o heat heat.c
