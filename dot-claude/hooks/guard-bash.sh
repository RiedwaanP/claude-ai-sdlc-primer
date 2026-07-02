#!/usr/bin/env bash
# PreToolUse hook (Bash): blocks destructive or secret-leaking commands.
set -euo pipefail

INPUT=$(cat)
CMD=$(echo "$INPUT" | python3 -c "import sys,json; print(json.load(sys.stdin).get('tool_input',{}).get('command',''))" 2>/dev/null || echo "")

[ -z "$CMD" ] && exit 0

# Destructive / dangerous patterns.
DENY_REGEX='(rm -rf /|rm -rf ~|git push --force|git push -f|git reset --hard origin|chmod -R 777|(^|[^a-zA-Z])curl .*(-d|--data).*(\.env|secret)|cat .*\.env)'

if echo "$CMD" | grep -qE "$DENY_REGEX"; then
  echo "BLOCKED: command matches a destructive/secret-exposure pattern. If intentional, a human must run it." >&2
  exit 2
fi

exit 0
