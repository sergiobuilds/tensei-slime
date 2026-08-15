#!/usr/bin/env bash
set -euo pipefail

ROOT=$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)

if rg -n \
  '(/home/campbell|Sergio|svvys|geneva|Tailscale|Cloudflare|정동|회계법인|Aiur|jdac|myeol|elite@|gmail|API key|token)' \
  "$ROOT" \
  --glob '!tests/test-public-safety.sh' \
  --glob '!.git/**'; then
  echo "public safety scan found private or environment-specific strings" >&2
  exit 1
fi
