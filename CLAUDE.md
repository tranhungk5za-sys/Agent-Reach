# Agent-Reach - agent team

This repo ships a dev team of subagents in `.claude/agents/`. Each has one job, its own model and its own skill, so expensive models only do the work that needs them.

| Job | Agent | Model | Skill |
|---|---|---|---|
| Ideas, plan, dispatch | `lead` | claude-opus-5-5 | `team-lead` |
| Find code | `scout` | haiku | - |
| Edit 1-3 files | `builder` | sonnet | `channel-dev` |
| Run pytest/ruff/mypy | `tester` | haiku | - |
| Review before commit | `reviewer` | opus | `repo-review` |

Start the lead as the main agent: `claude --agent lead`.

Without the lead, delegate the same way: `scout` before reading many files, `builder` for edits, `tester` after edits, `reviewer` before commit. Brief subagents with paths and a done-criterion, never pasted file contents.
