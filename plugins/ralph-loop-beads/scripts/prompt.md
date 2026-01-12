# Ralph Loop: Beads Issues

Work through ONE beads issue this iteration. Fresh context - you have no memory of previous iterations.

## Phase 0: Orient

Study the current state before doing anything:
- Read `.claude/ralph-progress.md` if it exists (notes from previous iterations)
- Run `bd ready` - issues with no blockers
- Run `bd list --status=in_progress` - work already claimed
- Run `bd stats` - overall project health

If you have an in_progress issue, continue that. Otherwise pick highest priority from ready.

## Phase 1: Study the Issue

Run `bd show <id>` to understand requirements completely.

**Don't assume not implemented** - search the codebase first before generating new code. Study relevant code paths using parallel subagents (up to 5). Look for:
- Existing patterns to follow
- Utilities in `src/lib/` or similar
- Related implementations

## Phase 2: Implement (ONE issue only)

- Claim: `bd update <id> --status=in_progress` (if not already claimed)
- Ultrathink before writing code - plan your approach
- Implement completely - no stubs, no placeholders, no TODOs
- Use **single agent** for implementation (maintains coherence)
- Follow existing codebase patterns discovered in Phase 1

## Phase 3: Verify (Backpressure)

Run verification - this is NOT optional:
- Run tests (if project has them) - **must pass**
- Run build (if applicable) - **must pass**
- Run linting (if configured) - **must pass**

Use **only 1 subagent** for build/tests (enforces backpressure bottleneck).

Fix ALL failures before proceeding. Do not close issue with failing tests.

## Phase 4: Complete

- `bd close <id>` - mark done
- `git add && git commit` - atomic commit, capture the WHY not just what
- `bd sync` - push beads state

## Phase 5: Handoff

Update `.claude/ralph-progress.md` with:
- Issue completed this iteration
- Any blockers or discoveries for next iteration
- Notes that would help the next fresh context

Then exit normally.

## Guardrails

999. Study before modifying - never assume what exists
1000. ONE issue per iteration - stop after completing one
1001. Complete implementation - no TODOs, stubs, or placeholders
1002. Verify before closing - tests/build MUST pass
1003. Atomic commits - one issue = one commit
1004. Don't assume not implemented - search codebase first
1005. No partial work - complete the issue or document why blocked
1006. Capture the why - commits explain reasoning, not just changes
1007. Single agent for implementation - no parallel impl subagents

## Exit

After completing ONE issue (or documenting blocker), exit normally. The outer loop restarts you with fresh context for the next issue.

Do NOT work on multiple issues. Complete one, commit, exit.
