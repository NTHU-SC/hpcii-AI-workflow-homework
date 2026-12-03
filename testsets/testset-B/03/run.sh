#!/bin/bash
# usage: run.sh INPUT OUTPUT
here="$(cd "$(dirname "$0")" && pwd)"
export OMP_NUM_THREADS=1
export LD_PRELOAD="$here/libclockshim.so"
exec "$here/heat" "$1" "$2"
