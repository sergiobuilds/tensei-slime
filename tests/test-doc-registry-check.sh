#!/usr/bin/env bash
set -euo pipefail

ROOT=$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)
TMP=$(mktemp -d)
trap 'rm -rf "$TMP"' EXIT

mkdir -p "$TMP/project/docs"
cp "$ROOT/templates/MASTER-MAP.md" "$TMP/project/docs/MASTER-MAP.md"
cat >> "$TMP/project/docs/MASTER-MAP.md" <<'DOC'

Registered material: material.md
DOC
touch "$TMP/project/docs/material.md"
touch "$TMP/project/docs/orphan.md"

(cd "$TMP/project" && "$ROOT/bin/doc-registry-check" docs/material.md)
if (cd "$TMP/project" && "$ROOT/bin/doc-registry-check" docs/orphan.md >/tmp/tensei-slime-doc-registry.out 2>&1); then
  echo "unregistered docs file should fail" >&2
  exit 1
fi
