---
description: Show current project progress from docs/STATUS.md
---

Read and display the current project progress.

## Step 1: Detect Context
```bash
git rev-parse --show-toplevel 2>/dev/null || echo "not a git repo"
git worktree list 2>/dev/null
git rev-parse --abbrev-ref HEAD 2>/dev/null
```

## Step 2: Find STATUS.md
Detect the default branch:
```bash
git symbolic-ref refs/remotes/origin/HEAD 2>/dev/null | sed 's|.*/||'
```
Fallback: check for `main` then `master`.

- If on the default branch: read `docs/STATUS.md` directly
- If in a worktree (different branch): read via `git show <default-branch>:docs/STATUS.md`
- If STATUS.md not found anywhere: report "No STATUS.md found. Run /scf:setup-project to initialize."

## Step 3: Display
```
─────────────────────────────────────────
Project: [basename of repo] | Phase: [Current Phase value]
Branch: [current branch → inferred scope]

Done:
  - [completed items]

In Progress:
  - [active items]

Up Next:
  - [next items]

Blockers: [blockers or "None"]
Active Plan: [plan file path]
Last Updated: [date] | Handoff: [handoff note]
─────────────────────────────────────────
```

## Note
To update STATUS.md, use `/scf:wrap-up`. Do not edit STATUS.md manually.
