#!/usr/bin/env bash
set -euo pipefail

DOMAIN="aquam-six11.surge.sh"

if ! command -v surge >/dev/null 2>&1; then
  echo "surge CLI not found. Install with: npm install -g surge"
  exit 1
fi

echo "Deploying Aquam legal site to https://${DOMAIN}"
surge . "${DOMAIN}"
