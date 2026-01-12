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
PROGRESS_FILE=".claude/ralph-progress.md"

mkdir -p .claude

# Initialize state if needed
if [[ ! -f "$STATE_FILE" ]]; then
  echo '{"iteration": 0, "started_at": "'"$(date -Iseconds)"'"}' > "$STATE_FILE"
fi

# Initialize progress file if needed
if [[ ! -f "$PROGRESS_FILE" ]]; then
  cat > "$PROGRESS_FILE" << 'EOF'
# Ralph Loop Progress

Shared state between iterations. Claude updates this each iteration.

## Current Session

Started: $(date)

## Iteration Log

(Claude will add entries here)

## Blockers & Notes

(Claude will document blockers and handoff notes here)
EOF
fi

for ((i=1; i<=MAX_ITERATIONS; i++)); do
  echo ""
  echo "═══════════════════════════════════════════════════"
  echo "🔄 Ralph iteration $i/$MAX_ITERATIONS"
  echo "═══════════════════════════════════════════════════"

  # Update iteration in state
  jq ".iteration = $i" "$STATE_FILE" > "${STATE_FILE}.tmp" && mv "${STATE_FILE}.tmp" "$STATE_FILE"

  # Check completion before starting
  READY_COUNT=$(bd ready 2>/dev/null | grep -c "^beads-" || echo "0")
  IN_PROGRESS=$(bd list --status=in_progress 2>/dev/null | grep -c "^beads-" || echo "0")

  if [[ "$READY_COUNT" == "0" && "$IN_PROGRESS" == "0" ]]; then
    echo "✅ All issues resolved after $((i-1)) iterations"
    echo ""
    echo "Session complete. Progress file: $PROGRESS_FILE"
    rm -f "$STATE_FILE"
    exit 0
  fi

  echo "📋 Ready: $READY_COUNT | In Progress: $IN_PROGRESS"
  echo ""

  # Run Claude with fresh context
  cat "$PROMPT_FILE" | claude --dangerously-skip-permissions

  echo ""
  echo "───────────────────────────────────────────────────"
  echo "Iteration $i complete. Restarting with fresh context..."
  echo "───────────────────────────────────────────────────"
done

echo ""
echo "⚠️  Max iterations ($MAX_ITERATIONS) reached"
echo "    Progress saved to: $PROGRESS_FILE"
echo "    Run again to continue, or check: bd ready"
rm -f "$STATE_FILE"
exit 1
