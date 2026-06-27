#!/usr/bin/env bash
set -euo pipefail

ROOT=$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)

while IFS= read -r file; do
  bash -n "$file"
done < <(find "$ROOT/bin" "$ROOT/hooks" "$ROOT/tests" "$ROOT/.githooks" -type f | sort)
