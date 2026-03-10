# Memory Write Routing Policy

## Where to Write

### Global Memory (`~/.claude/memory/MEMORY.md`)
Write here ONLY when:
- The user states a personal preference (communication style, tooling choice, workflow preference)
- A Claude Code quirk or workaround is confirmed to apply across 2+ different projects
- A universal debugging pattern is discovered that works regardless of language/framework

Never write project-specific content here. Max 60 lines. If over 60, summarize oldest entries first.

### Project Native Memory (`~/.claude/projects/[hash]/memory/`)
Write here when:
- A bug is fixed and the root cause is worth remembering
- A project-specific pattern or convention is discovered
- The user corrects Claude on project-specific behavior
- A tool failure pattern is detected (logged by post-tool-failure hook)
- Session handoff notes from /wrap-up

This is the default destination. When unsure, write here.

### Project Rules (`.claude/rules/`)
Promote from project memory to rules when:
- The same correction has been made 2+ times in the same project
- A pattern is confirmed stable and should apply to all future sessions
- The user explicitly says "always do X" or "never do Y" for this project

### Global Rules (`~/.claude/rules/`)
Promote from project rules or global memory when:
- The same pattern applies across 2+ different projects
- The user explicitly says this should apply everywhere

## When to Write
- After `/learn-rule` — immediately, to the location determined by the rule's scope
- After `/wrap-up` — review session for patterns worth persisting
- After a correction — write the correct behavior to project memory
- After a non-obvious bug resolution — write the root cause and fix to project memory

## Pruning
- Global MEMORY.md: prune when exceeding 60 lines. Keep highest-signal entries.
- Project memory: prune during /wrap-up if entries are stale or superseded by rules.
- Never delete a rule without user confirmation.
