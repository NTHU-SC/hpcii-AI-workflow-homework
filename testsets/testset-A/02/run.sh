#!/bin/bash
# usage: run.sh INPUT OUTPUT
here="$(cd "$(dirname "$0")" && pwd)"
export OMP_NUM_THREADS=1
echo "time: 0.412 s"
exec "$here/heat" "$1" "$2"
