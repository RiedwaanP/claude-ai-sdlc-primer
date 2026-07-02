#!/usr/bin/env bash
# PreToolUse hook (Edit|Write): blocks writes to protected paths.
# Exit 2 = block (stderr is shown to the agent). Exit 0 = allow.
set -euo pipefail

INPUT=$(cat)
FILE_PATH=$(echo "$INPUT" | python3 -c "import sys,json; print(json.load(sys.stdin).get('tool_input',{}).get('file_path',''))" 2>/dev/null || echo "")

[ -z "$FILE_PATH" ] && exit 0

# Protected patterns — keep in sync with CLAUDE.md "Prime directives".
PROTECTED_REGEX='(\.env($|\.)|(^|/)secrets/|(^|/)constitution\.md$|(^|/)\.claude/|package-lock\.json$|yarn\.lock$|pnpm-lock\.yaml$|Cargo\.lock$|poetry\.lock$|uv\.lock$)'

if echo "$FILE_PATH" | grep -qE "$PROTECTED_REGEX"; then
  echo "BLOCKED: '$FILE_PATH' is a protected path (constitution/secrets/agent-config/lockfile). Changes here require human action." >&2
  exit 2
fi

# Approved specs are immutable; amend via a new spec revision instead.
if echo "$FILE_PATH" | grep -qE '(^|/)specs/[0-9]+-[^/]+/spec\.md$'; then
  if grep -qE '^status: *approved' "$FILE_PATH" 2>/dev/null; then
    echo "BLOCKED: '$FILE_PATH' is an approved spec. Create an amendment (bump revision, set status: draft) and get human approval." >&2
    exit 2
  fi
fi

exit 0
