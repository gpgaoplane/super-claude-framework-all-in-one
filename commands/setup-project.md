---
description: One-command project setup — scaffolds .claude/, docs/, CLAUDE.md, and global config
---

Run the SCF project setup wizard. This scaffolds a new project with the full SCF structure.

## Prerequisites Check
Before doing anything:
1. Verify this is a git repo: `git rev-parse --git-dir` — if not, tell user to run `git init` first and stop.
2. Check if `.claude/` already exists — if yes, ask user: "`.claude/` already exists. Overwrite or skip existing files?" (default: skip)

## Step 1: Global Config (ask once per machine)
Check if `~/.claude/CLAUDE.md` exists.
- If NOT: "Would you like to set up global Claude config (~/.claude/CLAUDE.md, rules/, memory/)? [Y/n]"
  - If yes: create from templates (see Global Setup below)
  - If no: skip

## Step 2: Present Rule Sets
Ask which project rule sets to install:
```
Available rule sets for .claude/rules/:
  [1] behaviors.md — verification, minimal changes, atomic commits
  [2] memory.md — write routing, prune rules, promotion triggers
  [3] architecture.md — module boundaries, import rules
  [4] coding-standards.md — naming, error handling, code organization
  [5] testing.md — what to test, mocking approach, coverage
  [6] pipeline.md — data handling, ingestion, ranking rules

Install? (all / 1,2,3 / skip): [default: all]
```

## Step 3: Scaffold Project Structure
Create the following (skip if already exists):

```
.claude/
├── settings.json
└── rules/
    └── [selected rule files]
CLAUDE.md              (from template — user fills in tech stack)
CLAUDE.local.md        (from template — personal overrides)
docs/
├── STATUS.md          (initialized with current date)
├── plans/             (empty dir)
└── context/           (empty dir — for reference docs)
```

Settings.json content:
```json
{
  "permissions": {
    "allow": [
      "Read",
      "Glob",
      "Grep",
      "Bash(git *)",
      "Bash(ls *)"
    ]
  }
}
```

## Step 4: Add CLAUDE.local.md to .gitignore
```bash
grep -q "CLAUDE.local.md" .gitignore 2>/dev/null || echo "CLAUDE.local.md" >> .gitignore
```

## Step 5: Print Summary
List every file and directory created. Then print:
```
SCF project setup complete.

Next steps:
1. Fill in CLAUDE.md with your tech stack and conventions
2. Add context docs to docs/context/ and import them with @ in CLAUDE.md
3. Run /scf:doctor to verify your configuration
4. Start working — use /scf:wrap-up at the end of each session
```

---
## Global Setup (if user opted in)
Create these files (skip if exist):
- `~/.claude/CLAUDE.md` — from templates/global-claude.md
- `~/.claude/rules/behaviors.md` — from templates/global-rules/behaviors.md
- `~/.claude/rules/memory.md` — from templates/global-rules/memory.md
- `~/.claude/memory/MEMORY.md` — from templates/global-memory.md (starter preferences)
