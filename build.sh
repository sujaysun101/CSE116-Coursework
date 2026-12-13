#!/usr/bin/env bash
set -u
pass=0; fail=0; skip=0
for dir in */; do
  dir="${dir%/}"
  if ls "$dir"/*.scala >/dev/null 2>&1; then
    if command -v scalac >/dev/null; then scalac -d /tmp/cse116-out $(find "$dir" -name '*.scala') && { echo "PASS $dir"; pass=$((pass+1)); } || { echo "FAIL $dir"; fail=$((fail+1)); }; else echo "SKIP $dir (no scalac)"; skip=$((skip+1)); fi
  elif ls "$dir"/*.java >/dev/null 2>&1; then
    javac -d /tmp/cse116-out $(find "$dir" -name '*.java') && { echo "PASS $dir"; pass=$((pass+1)); } || { echo "FAIL $dir"; fail=$((fail+1)); }
  elif ls "$dir"/*.py >/dev/null 2>&1; then
    python3 -m compileall -q "$dir" && { echo "PASS $dir"; pass=$((pass+1)); } || { echo "FAIL $dir"; fail=$((fail+1)); }
  else echo "SKIP $dir"; skip=$((skip+1)); fi
done
echo "$pass passed, $fail failed, $skip skipped"
test "$fail" -eq 0
