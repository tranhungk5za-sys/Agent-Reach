---
name: cli-dev
description: How to add or change an agent-reach CLI subcommand in agent_reach/runtime/cli.py.
---

# CLI development

- Entry: `agent_reach/cli.py:main` hands off to `agent_reach/runtime/cli.py`.
- Each subcommand is a `_cmd_<name>(args: Sequence[str]) -> int` function. The dispatch table near the end of `runtime/cli.py` maps the first word to it. Anything not matched goes to `_cmd_action(channel, rest)` as `agent-reach <channel> <action>`.
- Add a subcommand: write `_cmd_<name>`, add one branch to the dispatch table, follow the arg parsing style of the nearest similar `_cmd_*`.
- Output: default is one line of JSON. Keep that contract; human text only behind the existing `--text` style flags.
- Return code: `0` on success, non-zero on failure; failures still print the JSON error with `error.code` and `error.hint` from `agent_reach/runtime/result.py`.
- Channel actions belong on the channel (`Action`/`Param` in `agent_reach/channels/base.py`), not as new top-level subcommands.
- Keep stdout UTF-8 safe; see `tests/test_cli_encoding.py`.
- Tests: `tests/test_unified_entry.py` and `tests/test_cli_encoding.py` cover entry behavior; add cases there.
- User-visible changes: update `agent_reach/skill/SKILL.md` and `SKILL_en.md` command lists.
