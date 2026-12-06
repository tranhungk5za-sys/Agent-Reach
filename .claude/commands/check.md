---
description: Run pytest, ruff and mypy through the tester agent and report failures only.
argument-hint: "[test path or -k keyword]"
---

Use the `tester` agent to run the Agent-Reach checks.

Scope: $ARGUMENTS (if empty: full suite, `ruff check .`, `mypy agent_reach`).

Relay the tester's report as-is. Do not fix anything.
