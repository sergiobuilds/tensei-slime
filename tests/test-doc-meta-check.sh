#!/usr/bin/env bash
set -euo pipefail

ROOT=$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)
TMP=$(mktemp -d)
trap 'rm -rf "$TMP"' EXIT

mkdir -p "$TMP/project/docs"
cat > "$TMP/project/docs/material.md" <<'DOC'
---
doc_kind: project-material
status: canonical
version: 2026-01-01_v1
canonical_path: self
---

# Material
DOC

"$ROOT/bin/doc-meta-check" "$TMP/project/docs/material.md"

cat > "$TMP/project/docs/bad.md" <<'DOC'
# Missing Metadata
DOC

if "$ROOT/bin/doc-meta-check" "$TMP/project/docs/bad.md" >/tmp/tensei-slime-doc-meta.out 2>&1; then
  echo "missing metadata should fail" >&2
  exit 1
fi

cat > "$TMP/project/docs/rule.md" <<'DOC'
---
doc_kind: rule
status: canonical
version: 2026-01-01_v1
canonical_path: self
---

# Rule
DOC

if "$ROOT/bin/doc-meta-check" "$TMP/project/docs/rule.md" >/tmp/tensei-slime-doc-meta.out 2>&1; then
  echo "non-drawer doc_kind should fail" >&2
  exit 1
fi
