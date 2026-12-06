---
description: Security sweep of the current branch - secret scan plus repo-review checklist.
argument-hint: "[base ref, default main]"
---

Base ref: $ARGUMENTS (if empty: `main`).

1. Use the `devops` agent to run the `secret-scan` skill on commits since the base ref and on uncommitted files.
2. Use the `reviewer` agent to review the diff against the base ref with the `repo-review` checklist, items 1-6 first.
3. Report both lists, most severe first. Never print a secret value; give `path:line` and the kind only.

Do not fix anything; ask the user which findings to send to `builder`.
