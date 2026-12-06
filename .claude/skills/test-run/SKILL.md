---
name: test-run
description: How to run Agent-Reach checks like CI does - setup, full suite, subsets, lint and type checks.
---

# Running checks

## Setup (only if imports or tools are missing)

`pip install -c constraints.txt -e .[dev]` - same as CI (`.github/workflows/pytest.yml`). Report before installing if the brief did not allow it.

## Commands (repo root)

| Check | Command |
|---|---|
| Full tests | `python -m pytest -q` |
| One file | `python -m pytest -q tests/test_<x>.py` |
| One test | `python -m pytest -q tests/test_<x>.py::test_<name>` |
| By keyword | `python -m pytest -q -k <word>` |
| Stop at first failure | add `-x` |
| Lint | `ruff check .` (rules E, F, I; line length 100) |
| Types | `mypy agent_reach` (tests excluded by config) |
| Clean-env integration | `bash test.sh` - slow; isolated venv and HOME; run only when asked |

## Order

1. Run the subset the brief names first; it is fastest.
2. Then the full suite, ruff, mypy, unless the brief says subset only.
3. Re-run a failure once with `-x -q tests/<file>::<test>` to confirm it is stable before reporting.

Never edit code or tests to make a check pass.
