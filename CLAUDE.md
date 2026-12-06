# Agent-Reach

Read-only CLI that lets AI agents search and read X, Reddit, YouTube, Bilibili, Xiaohongshu, GitHub, V2EX, Xueqiu, LinkedIn, Boss, Instagram, Facebook, Xiaoyuzhou and the web. Python 3.10+, entry `agent-reach` -> `agent_reach/cli.py:main`.

## Project map

| Path | Role |
|---|---|
| `agent_reach/runtime/` | CLI commands (`cli.py`), dispatch, browser, sessions, install/manage |
| `agent_reach/channels/` | one adapter per platform; registry in `__init__.py` |
| `agent_reach/backends/` | OpenCLI, CloakBrowser, Boss wrappers |
| `agent_reach/utils/` | URL safety, subprocess env, paths, text |
| `agent_reach/skill/` | SKILL.md shipped to user agents (zh + en) |
| `tests/` | pytest, network always mocked |
| `docs/`, `docs/plans/` | user docs, dated plans |
| `.github/workflows/` | CI (`pytest.yml`), release on tag (`release.yml`) |

## Rules

- Read-only toward platforms: no posting, commenting, liking, messaging.
- Never log, return or commit cookies, tokens, passwords. Never ask the user for a password.
- Windows and Python 3.10 must keep working.
- Checks: `python -m pytest -q`, `ruff check .`, `mypy agent_reach`.
- A tag `v*` publishes a release: only with the user's explicit go-ahead.
- Topic rules load by path from `.claude/rules/`.

## Team (`.claude/agents/`)

| Job | Agent | Model | Skills |
|---|---|---|---|
| Ideas, plan, dispatch | `lead` | claude-opus-5-5 | `team-lead`, `ponytail` |
| Find code | `scout` | haiku | `code-map`, `ponytail` |
| Edit 1-3 files | `builder` | sonnet | `channel-dev`, `cli-dev`, `test-writing`, `ponytail` |
| Run pytest/ruff/mypy | `tester` | haiku | `test-run`, `failure-triage`, `ponytail` |
| Review before commit | `reviewer` | opus | `repo-review`, `ponytail` |
| CI, release, secrets | `devops` | sonnet | `secret-scan`, `ponytail` |

Start the lead as the main agent: `claude --agent lead`. Without it, delegate the same way and brief subagents with paths and a done-criterion, never pasted file contents.

Every agent loads `ponytail` (smallest complete change). It is vendored in `.claude/skills/ponytail/` under its MIT license so it works without the plugin.

## Other `.claude/` pieces

- Commands: `/check` (tests via `tester`), `/harden` (secret scan + security review).
- Output styles: `De hieu` (plain Vietnamese for newcomers), `Kien truc su` (architect view). Pick with `/output-style`.
- Hook: `hooks/docs-placement-reminder.sh` after Write/Edit of Markdown outside the agreed places.
- References: `references/release-flow.md`.
- Personal: `CLAUDE.local.md` and `.claude/settings.local.json` are gitignored.
