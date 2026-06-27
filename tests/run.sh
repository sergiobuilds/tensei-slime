#!/usr/bin/env bash
set -euo pipefail

ROOT=$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)
fail=0

run_test() {
  local name=$1
  shift
  printf '[test] %s\n' "$name"
  if "$@"; then
    printf '[pass] %s\n' "$name"
  else
    printf '[fail] %s\n' "$name" >&2
    fail=1
  fi
}

run_test "master map contract" "$ROOT/tests/test-master-map-check.sh"
run_test "doc metadata contract" "$ROOT/tests/test-doc-meta-check.sh"
run_test "doc registry contract" "$ROOT/tests/test-doc-registry-check.sh"
run_test "project scaffold" "$ROOT/tests/test-project-scaffold.sh"
run_test "shell syntax" "$ROOT/tests/test-shell-syntax.sh"
run_test "public safety scan" "$ROOT/tests/test-public-safety.sh"

exit "$fail"
