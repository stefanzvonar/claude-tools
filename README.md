# Stefan's Claude Tools

Claude Code plugins for development workflows.

## Installation

```bash
# Add the marketplace
claude plugin marketplace add stefanzvonar/claude-tools

# Install plugins
claude plugin install ralph-loop-beads@stefan-claude-tools
```

## Plugins

### ralph-loop-beads

[Ralph Playbook](https://github.com/ClaytonFarr/ralph-playbook) methodology for working through [beads](https://github.com/anthropics/beads) issues.

**Features:**
- Fresh context each iteration (outer bash loop restarts Claude)
- One issue per iteration (optimal context utilization)
- Backpressure (verification before commit)
- Numbered guardrails (deterministic behavior)

**Usage:**
```bash
/ralph-loop-beads:loop           # Default 20 iterations
/ralph-loop-beads:loop --max 50  # Custom limit
```

**How it works:**
1. Outer bash loop checks `bd ready` for available issues
2. Starts Claude with fresh context window
3. Claude works on ONE issue (claim → implement → verify → close → commit)
4. Claude exits, loop restarts with fresh context
5. Repeats until all issues resolved or max iterations

**Controls:**
- Stop early: Ctrl+C
- Resume: run command again
- Check progress: `bd stats`

**Requirements:**
- [beads](https://github.com/anthropics/beads) CLI installed
- Git repository with `.beads/` directory

**Generated Files:**

The plugin creates files in `.claude/` for session state:
- `ralph-loop-state.json` - iteration counter
- `ralph-progress.md` - handoff notes between iterations

Add to your `.gitignore`:
```
.claude/ralph-*
.claude/settings.local.json
```
