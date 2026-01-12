#!/bin/bash
set -euo pipefail

# Parse arguments
MAX_ITERATIONS=20
while [[ $# -gt 0 ]]; do
  case $1 in
    --max) MAX_ITERATIONS="$2"; shift 2 ;;
    *) shift ;;
  esac
done

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROMPT_FILE="$SCRIPT_DIR/prompt.md"
STATE_FILE=".claude/ralph-loop-state.json"

mkdir -p .claude

# Initialize state if needed
if [[ ! -f "$STATE_FILE" ]]; then
  echo '{"iteration": 0}' > "$STATE_FILE"
fi

for ((i=1; i<=MAX_ITERATIONS; i++)); do
  echo ""
  echo "═══════════════════════════════════════════════════"
  echo "🔄 Ralph iteration $i/$MAX_ITERATIONS"
  echo "═══════════════════════════════════════════════════"

  # Update iteration
  jq ".iteration = $i" "$STATE_FILE" > "${STATE_FILE}.tmp" && mv "${STATE_FILE}.tmp" "$STATE_FILE"

  # Check completion
  READY_COUNT=$(bd ready 2>/dev/null | grep -c "^beads-" || echo "0")
  IN_PROGRESS=$(bd list --status=in_progress 2>/dev/null | grep -c "^beads-" || echo "0")

  if [[ "$READY_COUNT" == "0" && "$IN_PROGRESS" == "0" ]]; then
    echo "✅ All issues resolved after $i iterations"
    rm -f "$STATE_FILE"
    exit 0
  fi

  echo "📋 Ready: $READY_COUNT | In Progress: $IN_PROGRESS"
  echo ""

  # Run Claude with fresh context
  cat "$PROMPT_FILE" | claude --dangerously-skip-permissions

done

echo ""
echo "⚠️  Max iterations ($MAX_ITERATIONS) reached"
echo "    Run again to continue, or check remaining issues with: bd ready"
rm -f "$STATE_FILE"
exit 1
