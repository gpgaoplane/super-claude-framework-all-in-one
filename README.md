# Super Claude Framework (scf)

SCF is a Claude Code plugin that gives any project a complete workflow system: systematic debugging, code review, session tracking, self-correction loop, and cross-session progress via `docs/STATUS.md`. It installs a global config tier (`~/.claude/`) and a project tier (`.claude/`, `docs/`), wires up lifecycle hooks, and provides eight slash commands covering the full development loop. No external dependencies. Git required.

## Requirements

- Claude Code (latest)
- Git (required — STATUS.md tracking depends on it)

## Installation

```
/plugin marketplace add YOUR_GITHUB_USERNAME/super-claude-framework-all-in-one
/plugin install scf@scf-marketplace
```

Then run `/scf:setup-project` in your project directory.

## First-Time Setup

Run `/scf:setup-project` in any git repo. It will:

- Ask to create global config (`~/.claude/`) if not present
- Let you choose which rule sets to install
- Scaffold `.claude/`, `docs/STATUS.md`, `CLAUDE.md`, `CLAUDE.local.md`

## Commands Reference

| Command | Description | When to Use |
|---|---|---|
| `/scf:setup-project` | First-time setup — scaffolds project structure | New project or fresh machine |
| `/scf:debug` | Systematic debugging: reproduce → isolate → root cause → fix | Any bug or test failure |
| `/scf:review` | Code review via reviewer agent | Before merging, after implementing a feature |
| `/scf:wrap-up` | Session end: update STATUS.md, capture learnings, suggest commit | End of every work session |
| `/scf:progress` | Show current project status from STATUS.md | Check where you left off |
| `/scf:learn-rule` | Capture a correction immediately — routes to right memory location | When Claude makes a mistake |
| `/scf:doctor` | Health check — verify configuration integrity | After setup or if something feels off |
| `/scf:explore` | Read-only research mode — explore code without making changes | Understanding unfamiliar code |

## Agents

Three agents are included. They are spawned automatically by commands but can also be invoked directly.

- **scf:reviewer** — Read-only code reviewer. Checks logic, edge cases, over-engineering, security. Reports numbered findings with severity.
- **scf:debugger** — Root-cause-first debugger. Refuses to propose fixes until root cause is confirmed.
- **scf:security-reviewer** — OWASP Top 10 focused. Strictly read-only.

## How Cross-Session Tracking Works

- `docs/STATUS.md` lives on the default branch (main/master)
- The SessionStart hook reads `STATUS.md` and prints context at the start of each session
- In git worktrees (feature branches), `/scf:progress` reads STATUS.md via `git show <default-branch>:docs/STATUS.md`
- Update STATUS.md with `/scf:wrap-up` at the end of each session

## Memory Routing

Three tiers:

- `~/.claude/memory/MEMORY.md` — universal preferences confirmed across 2+ projects (max 60 lines)
- `~/.claude/projects/[hash]/memory/` — project-specific bugs, patterns, decisions
- `.claude/rules/` — patterns confirmed 2+ times in a project, promoted from project memory

Use `/scf:learn-rule` to capture corrections immediately. Use `/scf:wrap-up` to review and route session learnings.

## Works Alongside Superpowers

SCF uses the `/scf:` command namespace and does not conflict with the superpowers plugin. Both can be installed simultaneously. The SessionStart hook is additive.

## License

MIT
