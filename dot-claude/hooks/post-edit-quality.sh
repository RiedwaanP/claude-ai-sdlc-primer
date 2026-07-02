#!/usr/bin/env bash
# PostToolUse hook (Edit|Write): auto-format + lint the touched file.
# POPULATE: replace the commands below with your stack's formatter/linter.
set -uo pipefail

INPUT=$(cat)
FILE_PATH=$(echo "$INPUT" | python3 -c "import sys,json; print(json.load(sys.stdin).get('tool_input',{}).get('file_path',''))" 2>/dev/null || echo "")

[ -z "$FILE_PATH" ] || [ ! -f "$FILE_PATH" ] && exit 0

case "$FILE_PATH" in
  *.ts|*.tsx|*.js|*.jsx|*.json|*.css)
    npx prettier --write "$FILE_PATH" >/dev/null 2>&1 || true
    npx eslint --fix "$FILE_PATH" >/dev/null 2>&1 || true
    ;;
  *.py)
    ruff format "$FILE_PATH" >/dev/null 2>&1 || true
    ruff check --fix "$FILE_PATH" >/dev/null 2>&1 || true
    ;;
  # POPULATE: add cases for your stack (go fmt, cargo fmt, swiftformat, ktlint...)
esac

exit 0
