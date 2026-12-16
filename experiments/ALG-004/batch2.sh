#!/bin/bash
cd "$(dirname "$0")"
run(){ timeout 900 ${PYTHON:-python3} -I search.py "$@" ; }
run 4 6 23 40 1
for m in 41 42 43 44 45 46 48 50; do run 8 4 $m 30 2; done
