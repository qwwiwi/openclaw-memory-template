#!/bin/bash
# Синхронизация shared state → mirrors
set -euo pipefail
BASE="${1:-$HOME/.openclaw-lab}"
for dir in tasks agents projects; do
  if [ -d "$BASE/shared/state/$dir" ]; then
    rsync -a "$BASE/shared/state/$dir/" "$BASE/shared/mirrors/$dir/" 2>/dev/null
  fi
done
echo "Mirrors synced"
