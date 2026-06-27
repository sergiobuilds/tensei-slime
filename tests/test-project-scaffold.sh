#!/usr/bin/env bash
set -euo pipefail

ROOT=$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)
TMP=$(mktemp -d)
trap 'rm -rf "$TMP"' EXIT

mkdir -p "$TMP/new-project"
TENSEI_MASTER_MAP_CHECK="$ROOT/bin/master-map-check" "$ROOT/bin/project-scaffold" "$TMP/new-project"

test -f "$TMP/new-project/docs/MASTER-MAP.md"
test -f "$TMP/new-project/docs/CHRONICLE.md"
"$ROOT/bin/master-map-check" "$TMP/new-project/docs/MASTER-MAP.md"

mkdir -p "$TMP/new-project/leaf"
if TENSEI_MASTER_MAP_CHECK="$ROOT/bin/master-map-check" "$ROOT/bin/project-scaffold" "$TMP/new-project/leaf" >/tmp/tensei-slime-scaffold.out 2>&1; then
  echo "nested project scaffold should fail when parent has a MasterMap" >&2
  exit 1
fi
