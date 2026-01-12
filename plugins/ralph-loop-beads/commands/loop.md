---
description: Work through beads issues with fresh context loops
argument-hint: [--max N]
allowed-tools: ["Bash"]
---

# Ralph Loop: Beads Issues

Work through beads issues using Ralph methodology with fresh context each iteration.

Run the loop:

```!
"${CLAUDE_PLUGIN_ROOT}/scripts/loop.sh" $ARGUMENTS
```

The loop will:
1. Check `bd ready` for available issues
2. Start Claude with fresh context
3. Work on ONE issue per iteration
4. Exit and restart for next issue
5. Stop when all issues resolved or max iterations reached

**Controls:**
- Stop early: Ctrl+C
- Resume: run command again
- Check progress: `bd stats`
