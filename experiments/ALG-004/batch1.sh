#!/bin/bash
cd "$(dirname "$0")"
run(){ timeout 600 ${PYTHON:-python3} -I search.py "$@" ; }
run 3 8 15 30 1; run 3 8 16 30 1
run 6 4 21 30 1; run 6 4 22 30 1; run 7 4 28 30 1
run 4 6 21 40 1; run 4 6 22 40 1
run 8 4 37 40 1; run 8 4 38 40 1; run 8 4 39 30 1; run 8 4 40 30 1
run 3 10 22 40 1; run 3 10 23 40 1; run 3 10 24 40 1; run 3 10 25 30 1; run 3 10 26 30 1
run 5 6 36 30 1; run 5 6 37 30 1; run 5 6 38 30 1
run 4 8 36 30 1; run 4 8 37 30 1; run 4 8 38 30 1; run 4 8 40 30 1
