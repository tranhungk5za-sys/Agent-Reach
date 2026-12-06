---
name: failure-triage
description: How the tester classifies and reports Agent-Reach check failures in as few lines as possible.
---

# Failure triage

Classify each failure, then report one line each: `<kind>: <test or path:line>: <shortest decisive error line>`.

| Kind | Signs | Note for the lead |
|---|---|---|
| `regression` | assertion fails in code the diff touched | send back to builder |
| `old-break` | fails on `main` too (check with `git stash` only if the brief allows, else say unknown) | not caused by this change |
| `env` | `ModuleNotFoundError`, missing binary, permission on temp dir | setup problem, not code |
| `network` | test tried a real host (`URLError`, DNS, proxy) | test must mock the network |
| `flaky` | passes on one re-run | name it, do not hide it |
| `platform` | path or encoding issue only on one OS | Windows/POSIX difference |
| `lint` | ruff code like `F401`, `I001` | give the code and `path:line` |
| `type` | mypy `error: ... [code]` | give `path:line` and the code |

Rules:
- The shortest decisive line is the `assert`/`E` line or the exception's last line, not the traceback.
- Group identical failures: `3x regression: tests/test_x.py::test_a,b,c: KeyError 'url'`.
- End with a one-line total: `pytest 2 failed / 410 passed; ruff ok; mypy 1 error`.
- No guesses about the fix; the builder decides.
