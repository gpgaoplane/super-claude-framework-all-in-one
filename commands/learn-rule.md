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
