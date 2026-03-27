#!/bin/bash
# Ежедневная сводка по всем агентам
set -euo pipefail
BASE="${1:-$HOME/.openclaw-lab}"
DATE=$(date +%Y-%m-%d)
echo "=== Daily Rollup: $DATE ==="
for agent in jarvis friday karen edith homer; do
  DIARY="$BASE/workspaces/$agent/memory/$DATE.md"
  if [ -f "$DIARY" ]; then
    echo ""
    echo "--- $agent ---"
    head -20 "$DIARY"
  fi
done
