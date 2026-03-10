# Global Claude Code Configuration

## Identity
<!-- Customize: describe your communication style preferences -->

## Universal Rules
1. **Verify before complete** — never claim "done" or "fixed" without running verification. Evidence before assertions.
2. **Read before modify** — always read a file before editing it. Understand context first.
3. **Minimal changes** — only change what was asked. No unrequested refactors, comments, or type annotations.
4. **Atomic commits** — one logical change per commit. Message explains why, not what.
5. **No over-engineering** — YAGNI. Three similar lines > premature abstraction. No feature flags for one-off changes.
6. **No backwards-compat hacks** — no renamed _vars, no re-exports, no "// removed" comments. Delete cleanly.

## Context Discipline
- Suggest `/compact` when context feels heavy or conversation is long
- Use `/clear` when switching to an unrelated task
- Keep CLAUDE.md files under their line targets (global: 100, project: 180)

## Routing Table
- Bug or test failure detected → run `/scf:debug`
- About to claim work is done → verify manually before claiming done
- Starting a new feature → plan the approach first
- Need an implementation plan → write a plan to `docs/plans/`
- Multiple independent tasks → use multiple subagents
- Feature work needing isolation → create a git worktree

## Memory Write Routing
- **Global memory** (`~/.claude/memory/MEMORY.md`): personal preferences, universal Claude quirks confirmed across 2+ projects. Max 60 lines.
- **Project memory** (native `~/.claude/projects/[hash]/memory/`): bugs, patterns, decisions, corrections specific to a project.
- **Project rules** (`.claude/rules/`): patterns confirmed 2+ times in a project get promoted here.
- When in doubt, write to project memory. Only promote to global after cross-project confirmation.

## Global Memory
Read `~/.claude/memory/MEMORY.md` for persistent cross-project preferences and known quirks. This file is the single source for universal learned knowledge.

## Extended Rules
See `~/.claude/rules/behaviors.md` and `~/.claude/rules/memory.md` for detailed behavioral and memory routing policies.
