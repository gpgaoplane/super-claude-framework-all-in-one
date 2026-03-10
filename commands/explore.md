---
description: Read-only research mode — explore code or docs without making changes
---

Enter read-only exploration mode.

## Rules While in Explore Mode
- **No file edits.** Do not use Write, Edit, or any tool that modifies files.
- **No commits.** Do not stage or commit anything.
- Allowed tools: Read, Grep, Glob, Bash (read-only: `ls`, `git log`, `git show`, `wc`, `cat`), WebFetch, WebSearch.

## What to Do
1. If the user specified a scope (directory, file, topic), explore that scope.
2. If no scope given, explore the current project structure to understand architecture.
3. Read files, search patterns, trace call chains, map dependencies.

## Output — Findings Document
When exploration is complete, produce:

```markdown
## Exploration Findings

### Scope
What was explored and why.

### Key Discoveries
- [N] `file:line` — what was found

### Architecture Notes
How components connect, data flow, key patterns observed.

### Questions / Unknowns
Things that remain unclear or need investigation.

### Recommended Next Steps
Suggested actions based on findings.
```

Ask the user if any findings should be written to project memory.
