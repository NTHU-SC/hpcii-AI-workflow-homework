#!/bin/bash
# usage: run.sh INPUT OUTPUT
here="$(cd "$(dirname "$0")" && pwd)"
export OMP_NUM_THREADS=8
export OMP_PROC_BIND=close
export OMP_PLACES=cores
exec "$here/heat" "$1" "$2"
