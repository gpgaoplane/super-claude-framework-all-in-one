---
description: End-of-session ritual — summarize work, update STATUS.md, capture learnings
---

Run the end-of-session wrap-up ritual. Complete ALL steps in order.

## Step 1: Summarize This Session
List what was accomplished as bullet points. Be specific — file names, features, fixes, decisions made.

## Step 2: Capture Learnings
Review the session for patterns and corrections:

- **Project-specific patterns or corrections** → write to project native memory at `~/.claude/projects/[hash]/memory/`
  - Format: `## [Short title]\n- **Wrong:** what Claude did\n- **Correct:** what Claude should do\n- **Context:** when this applies`
- **Patterns seen 2+ times in this project** → promote to `.claude/rules/` (ask user first, then write)
- **Universal preferences that apply across all projects** → write to `~/.claude/memory/MEMORY.md`
  - Max 60 lines. If over limit, summarize oldest entries first.
  - Only write here if confirmed to apply across 2+ projects.

## Step 3: Update docs/STATUS.md
Detect the default branch:
```bash
git symbolic-ref refs/remotes/origin/HEAD 2>/dev/null | sed 's|.*/||' || \
  git branch --list main master | head -1 | tr -d ' *'
```

If in a worktree (not on default branch), read current STATUS.md via:
```bash
git show <default-branch>:docs/STATUS.md
```

Update STATUS.md:
- Move completed items from "In Progress" → "Done"
- Add newly discovered items to "Up Next"
- Update "Current Phase" if a milestone was reached
- Update "Last Updated" to today's date
- Write a one-line handoff note under "## Handoff Note"

## Step 4: Suggest Commit
If uncommitted changes exist, suggest a commit message. Do NOT commit automatically.

## Step 5: Print Summary
```
Session complete.
Done: [bullet list]
Handoff: [one-line note]
Next session: [what to focus on]
```
