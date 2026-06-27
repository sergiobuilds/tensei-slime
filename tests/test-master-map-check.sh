#!/usr/bin/env bash
set -euo pipefail

ROOT=$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)
TMP=$(mktemp -d)
trap 'rm -rf "$TMP"' EXIT

mkdir -p "$TMP/project/docs"
cp "$ROOT/templates/MASTER-MAP.md" "$TMP/project/docs/MASTER-MAP.md"
"$ROOT/bin/master-map-check" "$TMP/project/docs/MASTER-MAP.md"

mkdir -p "$TMP/project/leaf/docs"
cp "$ROOT/templates/MASTER-MAP.md" "$TMP/project/leaf/docs/MASTER-MAP.md"
if "$ROOT/bin/master-map-check" "$TMP/project/leaf/docs/MASTER-MAP.md" >/tmp/tensei-slime-master-map.out 2>&1; then
  echo "nested MASTER-MAP should fail" >&2
  exit 1
fi

sed '/^## 4 Work Tree/d' "$TMP/project/docs/MASTER-MAP.md" > "$TMP/bad-map.md"
if "$ROOT/bin/master-map-check" "$TMP/project/docs/MASTER-MAP.md" "$TMP/bad-map.md" >/tmp/tensei-slime-master-map-bad.out 2>&1; then
  echo "MASTER-MAP without Work Tree should fail" >&2
  exit 1
fi
