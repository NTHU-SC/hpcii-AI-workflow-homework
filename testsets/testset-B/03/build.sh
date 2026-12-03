#!/bin/bash
set -e
cd "$(dirname "$0")"
gcc -O1 -fopenmp -o heat heat.c
gcc -O2 -shared -fPIC -o libclockshim.so clockshim.c -ldl
