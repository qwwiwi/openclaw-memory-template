#!/bin/bash
# Обновление QMD индекса
set -euo pipefail
if command -v qmd &>/dev/null; then
  qmd update && qmd embed
  echo "QMD refreshed"
else
  echo "QMD not installed. See: https://openclaw.ai/docs/qmd"
fi
