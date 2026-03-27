#!/bin/bash
# Установка шаблона в ~/.openclaw-lab
set -euo pipefail

TARGET="${1:-$HOME/.openclaw-lab}"

if [ -d "$TARGET" ]; then
  echo "Директория $TARGET уже существует."
  echo "Удалите или переименуйте её, затем запустите снова."
  exit 1
fi

SCRIPT_DIR="$(cd "$(dirname "$0")/.." && pwd)"
cp -r "$SCRIPT_DIR" "$TARGET"
rm -rf "$TARGET/.git"

echo "Установлено в $TARGET"
echo ""
echo "Следующие шаги:"
echo "  1. Отредактируйте workspaces/jarvis/SOUL.md"
echo "  2. Отредактируйте workspaces/jarvis/USER.md"
echo "  3. Настройте config/openclaw.json"
