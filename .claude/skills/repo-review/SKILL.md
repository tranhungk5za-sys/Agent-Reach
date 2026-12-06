---
name: repo-review
description: Review checklist specific to Agent-Reach - read-only policy, credential safety, Windows compatibility, tests.
---

# Agent-Reach review checklist

Check each item against the diff and the code it touches.

1. **Read-only.** No code path posts, comments, likes, follows, messages or writes to any platform.
2. **Credentials.** Cookies, tokens, passwords and API keys never reach logs, results, error messages or exceptions. URLs in messages go through `scrub_url_credentials`. Config paths are checked with `ensure_no_symlink_path`. Nothing asks the user for a password.
3. **Network safety.** Hosts validated before fetching (`normalize_public_http_url`, `host_matches`, `domain_matches`); timeouts and response-size caps on every call; no TLS verification disabled.
4. **Errors.** Failures raise `ReachError` with a code from `agent_reach/runtime/result.py` and a usable hint. No silent `except: pass` that hides data loss.
5. **Windows.** Subprocesses use `utf8_subprocess_env()` and `windows_hidden_kwargs()`; paths built with `pathlib`, not string joins.
6. **Temp files.** Use `private_temporary_directory`; nothing sensitive left in shared temp dirs.
7. **Tests.** New behavior has a test; network is mocked; `tests/test_channel_contracts.py` updated for registry changes.
8. **Docs.** User-visible CLI or channel changes are reflected in `agent_reach/skill/SKILL.md` and `SKILL_en.md` where relevant.
