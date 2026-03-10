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
