---
name: channel-dev
description: How to add or change an Agent-Reach channel adapter under agent_reach/channels/ following the repo pattern.
---

# Channel development

## Where things are

- Base classes: `agent_reach/channels/base.py` - `Channel` (`name`, `description`, `level`, `actions`, `can_handle(url)`), `Action`, `Param`.
- Registry: `agent_reach/channels/__init__.py` - `ALL_CHANNELS`, `get_channel(name)`, `get_all_channels()`. A new channel must be added to `ALL_CHANNELS`.
- Browser-backed sites: subclass `OpenCLISiteChannel` in `agent_reach/channels/_opencli_site.py`.
- Simple public-API example: `agent_reach/channels/v2ex.py`.
- Results and errors: `agent_reach/runtime/result.py` - `make_item`, `ReachError`, and codes `NEED_SETUP`, `NEED_LOGIN`, `UPSTREAM_BROKEN`, `TIMEOUT`, `RATE_LIMITED`, `PLATFORM_BLOCKED`, `NOT_FOUND`, `BAD_INPUT`.

## Rules

- Read-only. No posting, commenting, liking, messaging or any write action on a platform.
- `level` is one of `default`, `optional`, `experimental`.
- Every `Action` backend method named in `action.backends` must exist on the channel.
- Build URLs with `urlencode`; validate hosts before fetching (see `_validate_api_url` in `v2ex.py`).
- Cap response size and set timeouts on every network call.
- Subprocesses: pass `env=utf8_subprocess_env()` (`agent_reach/utils/process.py`) and the Windows hidden-window kwargs used elsewhere.
- Never log or return cookies, tokens or credentials; use `scrub_url_credentials` for URLs in messages.
- Raise `ReachError` with the right code and a short `hint`; never return a bare exception string.

## Tests

- `tests/test_channel_contracts.py` checks every registered channel; add a URL sample there for a new channel.
- Add or update `tests/test_<channel>.py`. Mock the network; tests never hit real platforms.
- Run: `python -m pytest -q tests/test_channel_contracts.py tests/test_<channel>.py`.
