# SCF Plugin Implementation Plan

> **For Claude:** REQUIRED SUB-SKILL: Use superpowers:executing-plans to implement this plan task-by-task.

**Goal:** Package the Super Claude Framework as a standalone Claude Code plugin (`scf`) that gives any user a complete project workflow system — agents, self-contained commands, cross-session status tracking, and memory routing — with no external dependencies.

**Architecture:** Two-tier: a Claude Code plugin (agents, commands, hooks) for universal behaviors + a `/scf:setup-project` command that scaffolds project-level structure (.claude/rules/, docs/STATUS.md, CLAUDE.md templates). All commands are self-contained — no external skill invocations. Cross-platform via run-hook.cmd polyglot wrapper.

**Tech Stack:** Bash hooks, Markdown commands/agents/templates, JSON metadata — zero runtime dependencies. Git is a hard requirement.

---

## Hard Constraints — Never Violate
- Do NOT modify `~/.claude/` (source files are read-only)
- Do NOT modify `D:\Projects\news-aggregator\claude-project\` (read-only source)
- No TypeScript, no Node.js, no SQLite
- No `post-tool-failure` hook (event name unverified for public plugin)
- Commands must be self-contained — no `invoke systematic-debugging skill` etc.
- Do NOT install plugin without explicit user approval

## Source Files (READ-ONLY reference)
- `C:\Users\PC\.claude\CLAUDE.md` → `templates/global-claude.md`
- `C:\Users\PC\.claude\rules\behaviors.md` → `templates/global-rules/behaviors.md`
- `C:\Users\PC\.claude\rules\memory.md` → `templates/global-rules/memory.md`
- `C:\Users\PC\.claude\agents\*.md` → `agents/` (direct port)
- `C:\Users\PC\.claude\hooks\session-start` → `hooks/session-start` (adapt for plugin)
- `D:\Projects\news-aggregator\claude-project\CLAUDE.md` → `templates/project-claude.md`
- `D:\Projects\news-aggregator\claude-project\.claude\rules\*.md` → `templates/project-rules/`

---

## Task 1: Initialize repo and directory structure

**Files:**
- Create: `D:\Projects\sellf-skills\super-claude-framework-all-in-one\.gitignore`
- Create: directories for all plugin components

**Step 1: Git init**
```bash
cd "D:/Projects/sellf-skills/super-claude-framework-all-in-one"
git init
git checkout -b main
```
Expected: `Initialized empty Git repository`

**Step 2: Create all directories**
```bash
mkdir -p .claude-plugin agents commands hooks templates/global-rules templates/project-rules docs/windows
```

**Step 3: Create .gitignore**
```
.DS_Store
Thumbs.db
*.swp
*.swo
```

**Step 4: Verify structure**
```bash
find . -type d | sort
```
Expected: `.claude-plugin`, `agents`, `commands`, `hooks`, `templates`, `templates/global-rules`, `templates/project-rules`, `docs`, `docs/windows`

**Step 5: Commit**
```bash
git add .gitignore
git commit -m "init: scaffold plugin directory structure"
```

---

## Task 2: Plugin metadata

**Files:**
- Create: `.claude-plugin/plugin.json`
- Create: `.claude-plugin/marketplace.json`
- Create: `LICENSE`

**Step 1: Create plugin.json**
```json
{
  "name": "scf",
  "description": "Super Claude Framework: agents, workflow commands, cross-session project tracking, and self-correction loop for any Claude Code project",
  "version": "1.0.0",
  "author": {
    "name": "YOUR_GITHUB_USERNAME",
    "email": ""
  },
  "homepage": "https://github.com/YOUR_GITHUB_USERNAME/super-claude-framework-all-in-one",
  "repository": "https://github.com/YOUR_GITHUB_USERNAME/super-claude-framework-all-in-one",
  "license": "MIT",
  "keywords": ["workflow", "agents", "debugging", "best-practices", "project-tracking", "memory", "self-correction"]
}
```

**Step 2: Create marketplace.json**
```json
{
  "name": "scf-marketplace",
  "description": "Marketplace for Super Claude Framework",
  "owner": {
    "name": "YOUR_GITHUB_USERNAME",
    "email": ""
  },
  "plugins": [
    {
      "name": "scf",
      "description": "Super Claude Framework: complete workflow system for Claude Code",
      "version": "1.0.0",
      "source": "./",
      "author": {
        "name": "YOUR_GITHUB_USERNAME"
      }
    }
  ]
}
```

**Step 3: Create LICENSE**
```
MIT License

Copyright (c) 2026 YOUR_GITHUB_USERNAME

Permission is hereby granted, free of charge, to any person obtaining a copy
of this software and associated documentation files (the "Software"), to deal
in the Software without restriction, including without limitation the rights
to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
copies of the Software, and to permit persons to whom the Software is
furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all
copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
SOFTWARE.
```

**Step 4: Verify**
```bash
cat .claude-plugin/plugin.json | python -m json.tool
```
Expected: Valid JSON printed without errors

**Step 5: Commit**
```bash
git add .claude-plugin/ LICENSE
git commit -m "feat: add plugin metadata and MIT license"
```

---

## Task 3: Port agents

**Files:**
- Read: `C:\Users\PC\.claude\agents\reviewer.md`
- Read: `C:\Users\PC\.claude\agents\debugger.md`
- Read: `C:\Users\PC\.claude\agents\security-reviewer.md`
- Create: `agents/reviewer.md`, `agents/debugger.md`, `agents/security-reviewer.md`

**Step 1:** Read each source file and copy verbatim to `agents/`. No changes needed — agents have no external skill dependencies.

**Step 2: Verify frontmatter on each**
```bash
head -6 agents/reviewer.md agents/debugger.md agents/security-reviewer.md
```
Expected: Each file starts with `---`, has `name:`, `description:`, `tools:` fields.

**Step 3: Commit**
```bash
git add agents/
git commit -m "feat: add reviewer, debugger, and security-reviewer agents"
```

---

## Task 4: Write commands/debug.md

**Files:**
- Create: `commands/debug.md`

**Step 1: Write file**

The command must be self-contained. Do NOT reference `systematic-debugging` skill. Embed the full protocol directly.

```markdown
---
description: Activate systematic debugging mode for a bug or test failure
---

Enter systematic debugging mode. Follow this protocol exactly — do not skip steps.

## Protocol

### Step 1: Reproduce
Run the failing test or command. Confirm the exact error message and stack trace.
If you cannot reproduce the failure, say so explicitly and ask the user for more information.
Do NOT proceed until the failure is reproduced.

### Step 2: Isolate
Narrow down which file, function, and line causes the failure.
- Read the stack trace top-to-bottom
- Use Grep to trace the call chain
- Read each relevant file before forming conclusions
State: "The failure originates in `file:line` because..."

### Step 3: Hypothesize
State your hypothesis for the root cause in exactly one sentence.
Format: "The root cause is [specific condition] in [specific location]."

### Step 4: Verify
Confirm the hypothesis before proposing any fix:
- Run a targeted test or add a temporary diagnostic print
- If the hypothesis is wrong, return to Step 2 — do not guess a different fix

### Step 5: Fix
Only after Steps 1-4 are complete:
- Propose the minimal change that addresses the root cause
- Do not refactor surrounding code
- Do not patch symptoms

## Hard Rules
- Never propose a fix before completing Steps 1-4
- Never patch symptoms — fix the root cause
- If the bug is in a dependency, say so. Do not work around it silently.

## After Resolution
Write the root cause and fix to project memory using the memory routing policy in your CLAUDE.md.
```

**Step 2: Verify**
```bash
head -3 commands/debug.md
```
Expected: First line is `---`, second is `description: Activate systematic debugging...`

---

## Task 5: Write commands/review.md

**Files:**
- Create: `commands/review.md`

**Step 1: Write file**

```markdown
---
description: Run a code review on specified files or recent changes
---

Run a code review.

## Scope
1. If the user specified a path or file, review that scope.
2. If no scope specified, review all uncommitted changes: run `git diff` and `git diff --cached`.
3. If no uncommitted changes, ask the user what to review.

## How to Review
Spawn the `scf:reviewer` agent to perform the review.

The reviewer agent will:
- Check for logic errors, edge cases, over-engineering, and security gaps
- Produce numbered findings with severity (critical/high/medium/low), `file:line`, issue, and suggested fix
- Report "No issues found" if the code is clean

## After Review
Present all findings to the user. Ask which findings, if any, should be addressed now.
Do not fix anything without explicit confirmation.
```

**Step 2: Verify**
```bash
grep "description:" commands/review.md
```
Expected: `description: Run a code review on specified files or recent changes`

---

## Task 6: Write commands/wrap-up.md

**Files:**
- Create: `commands/wrap-up.md`

**Step 1: Write file**

```markdown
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
```

---

## Task 7: Write commands/doctor.md

**Files:**
- Create: `commands/doctor.md`

**Step 1: Write file**

```markdown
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
Read `~/.claude/settings.json`. Verify `hooks.SessionStart` entry exists and points to a valid file.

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
```

---

## Task 8: Write commands/explore.md

**Files:**
- Create: `commands/explore.md`

**Step 1: Write file**

```markdown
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
```

---

## Task 9: Write commands/learn-rule.md

**Files:**
- Create: `commands/learn-rule.md`

**Step 1: Write file**

```markdown
---
description: Capture a correction or rule immediately — routes to the right memory location
---

Capture a correction or new rule right now. Do not defer to /scf:wrap-up.

## Step 1: Understand the Rule
Ask the user (or infer from context):
- What did Claude do wrong?
- What is the correct behavior?
- When does this apply?

## Step 2: Determine Scope

**Project-specific** (applies only to this project):
→ Write to project native memory at `~/.claude/projects/[hash]/memory/MEMORY.md`

**Universal** (applies across all projects, confirmed by user):
→ Write to `~/.claude/memory/MEMORY.md`
→ Maximum 60 lines. Summarize oldest entries if over limit.

**Already occurred 2+ times in this project**:
→ Promote to `.claude/rules/` in the appropriate file:
  - Code style → `coding-standards.md`
  - Architecture → `architecture.md`
  - Testing → `testing.md`
  - Data handling → `pipeline.md`
  - Universal behavior → `~/.claude/rules/behaviors.md`

## Step 3: Write the Rule
Use this format exactly:
```
## [Short descriptive title]
- **Wrong:** [what Claude did incorrectly]
- **Correct:** [what Claude should do instead]
- **Context:** [when this applies]
```

## Step 4: Confirm
Tell the user:
- What the rule says
- Where it was written
- That it will be applied in future sessions
```

---

## Task 10: Write commands/progress.md

**Files:**
- Create: `commands/progress.md`

Note: Named `progress` not `status` — `/status` is a Claude Code built-in command.

**Step 1: Write file**

```markdown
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
```

---

## Task 11: Write commands/setup-project.md

**Files:**
- Create: `commands/setup-project.md`

**Step 1: Write file**

```markdown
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
```

**Step 2: Verify**
```bash
grep "description:" commands/setup-project.md
```
Expected: `description: One-command project setup — scaffolds .claude/, docs/, CLAUDE.md, and global config`

**Step 3: Commit all commands**
```bash
git add commands/
git commit -m "feat: add 8 self-contained slash commands"
```

---

## Task 12: Create hooks

**Files:**
- Create: `hooks/hooks.json`
- Create: `hooks/run-hook.cmd`
- Create: `hooks/session-start`

**Step 1: Create hooks.json**
```json
{
  "hooks": {
    "SessionStart": [
      {
        "matcher": "",
        "hooks": [
          {
            "type": "command",
            "command": "'${CLAUDE_PLUGIN_ROOT}/hooks/run-hook.cmd' session-start"
          }
        ]
      }
    ]
  }
}
```

**Step 2: Create run-hook.cmd** (polyglot Windows CMD + Unix bash wrapper)
```cmd
: << 'CMDBLOCK'
@echo off
REM Cross-platform polyglot wrapper. CMD runs batch portion, bash runs Unix portion.
REM Usage: run-hook.cmd <script-name> [args...]

if "%~1"=="" (
    echo run-hook.cmd: missing script name >&2
    exit /b 1
)

set "HOOK_DIR=%~dp0"

if exist "C:\Program Files\Git\bin\bash.exe" (
    "C:\Program Files\Git\bin\bash.exe" -l -c "cd \"$(cygpath -u \"%HOOK_DIR%\")\" && \"./%~1\""
    exit /b %ERRORLEVEL%
)
if exist "C:\Program Files (x86)\Git\bin\bash.exe" (
    "C:\Program Files (x86)\Git\bin\bash.exe" -l -c "cd \"$(cygpath -u \"%HOOK_DIR%\")\" && \"./%~1\""
    exit /b %ERRORLEVEL%
)
where bash >nul 2>nul
if %ERRORLEVEL% equ 0 (
    bash -l -c "cd \"$(cygpath -u \"%HOOK_DIR%\" 2>/dev/null || echo \"%HOOK_DIR%\")\" && \"./%~1\""
    exit /b %ERRORLEVEL%
)
exit /b 0
CMDBLOCK

# Unix: run the named script directly
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]:-$0}")" && pwd)"
SCRIPT_NAME="$1"
shift
exec bash "${SCRIPT_DIR}/${SCRIPT_NAME}" "$@"
```

**Step 3: Create hooks/session-start** (bash script)

Read `C:\Users\PC\.claude\hooks\session-start` and adapt: replace `~/.claude/hooks/` references with `${CLAUDE_PLUGIN_ROOT}/hooks/` — no other changes needed. The script logic is identical.

Verify the file uses the pure-bash JSON escaping function (character-by-character loop), NOT sed — sed may not be available in all Git Bash environments.

**Step 4: Make executable**
```bash
chmod +x hooks/session-start
```

**Step 5: Verify hooks.json**
```bash
python -m json.tool hooks/hooks.json
```
Expected: Valid JSON, no errors

**Step 6: Commit**
```bash
git add hooks/
git commit -m "feat: add cross-platform SessionStart hook with run-hook.cmd wrapper"
```

---

## Task 13: Create templates

**Files:**
- Create: `templates/global-claude.md`
- Create: `templates/global-rules/behaviors.md`
- Create: `templates/global-rules/memory.md`
- Create: `templates/global-memory.md`
- Create: `templates/project-claude.md`
- Create: `templates/project-local.md`
- Create: `templates/project-rules/architecture.md`
- Create: `templates/project-rules/coding-standards.md`
- Create: `templates/project-rules/testing.md`
- Create: `templates/project-rules/pipeline.md`
- Create: `templates/status.md`

**Step 1: Port global templates**
Read each source file and copy to `templates/`:
- `C:\Users\PC\.claude\CLAUDE.md` → `templates/global-claude.md`
  - Remove any user-specific content (Obsidian vault path, personal GitHub)
  - Keep: identity line, universal rules, routing table, memory section structure
- `C:\Users\PC\.claude\rules\behaviors.md` → `templates/global-rules/behaviors.md` (verbatim)
- `C:\Users\PC\.claude\rules\memory.md` → `templates/global-rules/memory.md` (verbatim)

**Step 2: Create templates/global-memory.md** (starter MEMORY.md for new users)
```markdown
# Global Memory — Universal Preferences

## Communication
<!-- Add your communication preferences here. Examples:
- Prefer concise, direct responses. No emojis. No filler.
- Always provide file:line references when discussing code.
-->

## Tooling
<!-- Add your tooling preferences here. Examples:
- Platform: [OS + shell]
- Package manager: [npm/bun/pip/etc]
- Editor: [VS Code/Neovim/etc]
-->

## Workflow Preferences
<!-- Add cross-project workflow preferences here. Examples:
- Always show plan before executing
- Prefer subagent-driven development for large tasks
-->
```

**Step 3: Port project templates**
Read each source file and copy to `templates/`, removing project-specific content:
- `D:\Projects\news-aggregator\claude-project\CLAUDE.md` → `templates/project-claude.md`
  - Replace "News Aggregator" with `[Your Project Name]`
  - Replace tech stack with `<!-- TBD -->` placeholders
  - Keep structure, headings, and pointer to .claude/rules/
  - Keep docs/context/ reference section with commented-out @ imports
- `D:\Projects\news-aggregator\claude-project\CLAUDE.local.md` → `templates/project-local.md` (verbatim)
- `D:\Projects\news-aggregator\claude-project\.claude\rules\architecture.md` → `templates/project-rules/architecture.md` (verbatim — already generic)
- `D:\Projects\news-aggregator\claude-project\.claude\rules\coding-standards.md` → `templates/project-rules/coding-standards.md` (verbatim)
- `D:\Projects\news-aggregator\claude-project\.claude\rules\testing.md` → `templates/project-rules/testing.md` (verbatim)
- `D:\Projects\news-aggregator\claude-project\.claude\rules\pipeline.md` → `templates/project-rules/pipeline.md` (verbatim)
- `D:\Projects\news-aggregator\claude-project\docs\STATUS.md` → `templates/status.md`
  - Replace "News Aggregator" with `[Your Project Name]`
  - Replace all done/in-progress/up-next items with placeholder text
  - Keep structure, headings, date format

**Step 4: Verify count**
```bash
find templates/ -name "*.md" | wc -l
```
Expected: 11

**Step 5: Commit**
```bash
git add templates/
git commit -m "feat: add global and project template files"
```

---

## Task 14: Write README.md

**Files:**
- Create: `README.md`

**Step 1: Write README.md**

Content must cover:
1. **What This Is** — one paragraph, no hype
2. **Requirements** — Git (hard requirement), Claude Code
3. **Installation** (30 seconds)
   ```
   /plugin marketplace add YOUR_GITHUB_USERNAME/super-claude-framework-all-in-one
   /plugin install scf@scf-marketplace
   ```
4. **First-Time Setup**
   Run `/scf:setup-project` in your project directory
5. **Commands Reference** — table with command, description, when to use
   | Command | Description |
   |---|---|
   | `/scf:setup-project` | First-time setup — scaffolds project structure |
   | `/scf:debug` | Systematic debugging: reproduce → isolate → root cause → fix |
   | `/scf:review` | Code review via reviewer agent |
   | `/scf:wrap-up` | Session end: update STATUS.md, capture learnings, suggest commit |
   | `/scf:progress` | Show current project status from STATUS.md |
   | `/scf:learn-rule` | Capture a correction immediately |
   | `/scf:doctor` | Health check — verify configuration integrity |
   | `/scf:explore` | Read-only research mode |
6. **Agents** — reviewer (read-only), debugger (root-cause first), security-reviewer (OWASP)
7. **How Cross-Session Tracking Works** — STATUS.md + session-start hook + /scf:progress in worktrees
8. **Memory Routing** — global MEMORY.md vs project memory vs .claude/rules/
9. **Works Alongside Superpowers** — note that both can coexist, different scopes
10. **License** — MIT

**Step 2: Verify**
```bash
wc -l README.md
```
Expected: Under 200 lines

**Step 3: Commit**
```bash
git add README.md
git commit -m "docs: add README with installation and command reference"
```

---

## Task 15: Write docs/windows/polyglot-hooks.md

**Files:**
- Create: `docs/windows/polyglot-hooks.md`

**Step 1:** Read `C:\Users\PC\.claude\plugins\cache\claude-plugins-official\superpowers\4.3.1\docs\windows\polyglot-hooks.md` and copy verbatim. This is the canonical reference for the cross-platform hook pattern we use.

**Step 2: Commit**
```bash
git add docs/
git commit -m "docs: add Windows cross-platform hook documentation"
```

---

## Task 16: Code review

**Step 1:** Run `superpowers:requesting-code-review` skill to review all created files against this plan.

Review must check:
- All 8 commands are self-contained (no external skill references)
- `hooks.json` event name matches working convention
- `run-hook.cmd` polyglot syntax is correct
- Templates are generic (no user-specific content)
- `plugin.json` is valid JSON with correct schema
- `progress.md` command is NOT named `status.md`
- No files modify `~/.claude/` or the news-aggregator project

**Step 2:** Fix any critical or important findings.

**Step 3:** Final commit
```bash
git add -A
git status  # verify only plugin repo files
git commit -m "fix: apply code review findings"
```

---

## Verification Checklist (do not mark complete until all pass)

```bash
# 1. File count
find . -name "*.md" -not -path "./.git/*" | wc -l
# Expected: ~30 files

# 2. JSON validity
python -m json.tool .claude-plugin/plugin.json
python -m json.tool hooks/hooks.json

# 3. No /status command (should be /progress)
ls commands/
# Expected: debug.md, review.md, wrap-up.md, doctor.md, explore.md, learn-rule.md, progress.md, setup-project.md

# 4. No external skill references in commands
grep -r "systematic-debugging\|verification-before-completion\|invoke.*skill" commands/
# Expected: no matches

# 5. Hook is executable
ls -la hooks/session-start
# Expected: -rwxr-xr-x

# 6. Git log
git log --oneline
# Expected: 7-8 commits
```
