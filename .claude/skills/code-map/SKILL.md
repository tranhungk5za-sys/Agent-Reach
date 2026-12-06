---
name: code-map
description: Map of the Agent-Reach codebase and search recipes, so the scout finds code in few searches.
---

# Agent-Reach code map

| Area | Path | What lives there |
|---|---|---|
| CLI entry | `agent_reach/cli.py` (`main`) | `agent-reach` script entry, hands off to runtime |
| CLI commands | `agent_reach/runtime/cli.py` | `_cmd_read`, `_cmd_channels`, `_cmd_check`, `_cmd_doctor`, `_cmd_login`, `_cmd_logout`, `_cmd_browser`, `_cmd_skill`, `_cmd_management`, `_cmd_action`; dispatch table near the end of the file |
| Action dispatch | `agent_reach/runtime/dispatch.py` | `run_action(channel, action_name, params)` |
| Results, error codes | `agent_reach/runtime/result.py` | `make_item`, `ReachError`, `NEED_SETUP` ... `BAD_INPUT` |
| Install/add/remove | `agent_reach/runtime/manage.py`, `tools.py` | channel install and tool setup |
| Browser, sessions | `agent_reach/runtime/browser*.py`, `cdp.py`, `sessions.py`, `session_reuse.py` | dedicated browser, login reuse |
| Public-web fallback | `agent_reach/runtime/public_web.py` | `backend: public-web` |
| Channels | `agent_reach/channels/<site>.py`, `base.py`, `__init__.py` | one adapter per platform; registry `ALL_CHANNELS` |
| Backends | `agent_reach/backends/` | `opencli.py`, `cloak.py`, `boss_native.py` |
| Config | `agent_reach/config.py` | `Config`, `ConfigError` |
| Utils | `agent_reach/utils/` | `url.py` (URL safety), `process.py` (subprocess env), `paths.py`, `text.py` |
| Audio | `agent_reach/transcribe.py` | download, compress, chunk audio |
| Agent skill doc | `agent_reach/skill/SKILL.md`, `SKILL_en.md`, `references/` | instructions shipped to user agents |
| Tests | `tests/test_<area>.py`, `tests/conftest.py` | one file per channel or area |

## Search recipes

- Definition: Grep `^(def|class) <name>\b` in `agent_reach/`.
- Callers: Grep `\b<name>\(` across `agent_reach/` and `tests/`.
- A channel by site: Glob `agent_reach/channels/<site>*.py`, then Grep `name = "<site>"`.
- A CLI subcommand: Grep `"<subcommand>"` in `agent_reach/runtime/cli.py`.
- An error code's users: Grep `\b<CODE>\b` in `agent_reach/`.
- Tests for X: Glob `tests/test_*<x>*.py`, then Grep the symbol in `tests/`.

Search `agent_reach/` and `tests/` first. Skip `docs/`, `.git/` and `CHANGELOG.md` unless asked.
