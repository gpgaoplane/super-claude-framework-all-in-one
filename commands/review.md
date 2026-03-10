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
