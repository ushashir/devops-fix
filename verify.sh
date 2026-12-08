#!/usr/bin/env bash
# Checks the stack end to end through nginx.
BASE="${BASE:-http://localhost:8080}"
pass=0; fail=0

check() {
  local name="$1" path="$2" expect="$3"
  body=$(curl -s -m 5 "$BASE$path")
  if echo "$body" | grep -q "$expect"; then
    echo "PASS  $name  ->  $body"; pass=$((pass+1))
  else
    echo "FAIL  $name  ->  ${body:-<no response>}"; fail=$((fail+1))
  fi
}

check "health " /health '"status"'
check "counter" /       '"hits"'
check "db     " /db     'PostgreSQL'

echo "----"
echo "$pass passed, $fail failed"
[ "$fail" -eq 0 ]
