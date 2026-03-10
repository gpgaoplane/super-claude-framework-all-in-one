---
description: Health check — verify SCF configuration integrity
---

Run a health check on the SCF configuration. Check ALL items and report results.

## Checks

### 1. Git Repository
```bash
git rev-parse --git-dir 2>/dev/null && echo "OK" || echo "FAIL — not a git repo"
```
SCF requires git. If this fails, stop and tell the user to run `git init`.

### 2. File Size Limits
Check line counts and report:
- `~/.claude/CLAUDE.md` — target: under 100 lines
- Project `CLAUDE.md` (in current directory) — target: under 180 lines
- `~/.claude/memory/MEMORY.md` — target: under 60 lines

Run: `wc -l ~/.claude/CLAUDE.md ~/.claude/memory/MEMORY.md CLAUDE.md 2>/dev/null`

### 3. Required Global Files
Check these exist and are non-empty:
- `~/.claude/CLAUDE.md`
- `~/.claude/rules/behaviors.md`
- `~/.claude/rules/memory.md`
- `~/.claude/memory/MEMORY.md`

### 4. Required Project Files
Check these exist in the current project directory:
- `CLAUDE.md`
- `.claude/settings.json`
- `docs/STATUS.md`

### 5. Hook Registration
Check if SCF's SessionStart hook is active. Two possible locations:
- Plugin-managed: verify `hooks/hooks.json` in the plugin directory contains a `SessionStart` entry
- Manual: check `~/.claude/settings.json` for a `hooks.SessionStart` entry pointing to the session-start script

If neither is present, warn: "SessionStart hook not configured. Context will not appear on session start."

### 6. STATUS.md Freshness
If `docs/STATUS.md` exists, read the "Last Updated" field.
If older than 7 days, warn: "STATUS.md hasn't been updated in X days. Run /scf:wrap-up."

## Output Format
```
SCF Health Check
─────────────────────────────────
Git repo           OK / FAIL
Global CLAUDE.md   OK (37 lines) / WARN (142 lines — over 100 target)
Project CLAUDE.md  OK / MISSING
Memory MEMORY.md   OK (12 lines) / WARN (over 60 — prune recommended)
Hook registration  OK / WARN — not configured
STATUS.md          OK (updated 2 days ago) / WARN (8 days old)
─────────────────────────────────
```

For any FAIL or WARN, print a specific one-line remediation step.
