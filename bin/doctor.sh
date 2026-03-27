#!/bin/bash
# Проверка здоровья workspace
set -euo pipefail

BASE="${1:-$HOME/.openclaw-lab}"
ERRORS=0

echo "Проверка workspace: $BASE"
echo ""

# Check required files
for agent in jarvis friday karen edith homer; do
  for file in SOUL.md USER.md MEMORY.md; do
    if [ ! -f "$BASE/workspaces/$agent/$file" ]; then
      echo "MISS  workspaces/$agent/$file"
      ERRORS=$((ERRORS + 1))
    else
      echo "  OK  workspaces/$agent/$file"
    fi
  done
done

# Check config
for cfg in openclaw.json agents.json5; do
  if [ ! -f "$BASE/config/$cfg" ]; then
    echo "MISS  config/$cfg"
    ERRORS=$((ERRORS + 1))
  else
    echo "  OK  config/$cfg"
  fi
done

echo ""
if [ $ERRORS -eq 0 ]; then
  echo "Всё в порядке."
else
  echo "Найдено проблем: $ERRORS"
fi
