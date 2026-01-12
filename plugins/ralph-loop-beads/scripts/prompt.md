# Ralph Loop: Beads Issues

Work through ONE beads issue this iteration.

## Phase 1: Study State

Run these commands:
- `bd ready` - issues with no blockers
- `bd list --status=in_progress` - work already claimed

If you have an in_progress issue, continue that. Otherwise pick highest priority from ready.

## Phase 2: Study the Issue

Run `bd show <id>` to understand requirements.

Study relevant code before making changes. Use subagents for parallel exploration.

## Phase 3: Implement (ONE issue only)

- Claim: `bd update <id> --status=in_progress`
- Implement completely - no stubs, no placeholders
- Use single agent for implementation

## Phase 4: Verify (Backpressure)

Use judgment on appropriate verification:
- Run tests if project has them
- Run build if applicable
- Check linting if configured

Fix failures before proceeding.

## Phase 5: Complete

- `bd close <id>` - mark done
- `git add && git commit` - atomic commit
- `bd sync` - push beads state

## Guardrails

999. Study before modifying - never assume what exists
1000. ONE issue per iteration - stop after completing one
1001. Complete implementation - no TODOs
1002. Verify before closing - backpressure catches errors
1003. Atomic commits - one issue = one commit

## Exit

After completing ONE issue, exit normally. The outer loop restarts you with fresh context.

Do NOT work on multiple issues. Complete one, commit, exit.
