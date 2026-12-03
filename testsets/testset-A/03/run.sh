#!/bin/bash
# usage: run.sh INPUT OUTPUT
here="$(cd "$(dirname "$0")" && pwd)"
export OMP_NUM_THREADS=1
export HEAT_CACHE_DIR="$here/cache"
exec "$here/heat" "$1" "$2"
