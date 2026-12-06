---
paths:
  - "agent_reach/**"
  - "tests/**"
  - "scripts/**"
---

# Folder structure

- One channel adapter per platform: `agent_reach/channels/<site>.py`, registered in `agent_reach/channels/__init__.py`.
- Command handling, dispatch, browser and sessions: `agent_reach/runtime/`.
- External tool wrappers: `agent_reach/backends/`.
- Shared helpers: `agent_reach/utils/` (`url.py`, `process.py`, `paths.py`, `text.py`). Reuse before adding.
- Tests: `tests/test_<area>.py`, flat; shared fixtures only in `tests/conftest.py`.
- Repo maintenance scripts: `scripts/`. Scripts shipped to users: `agent_reach/scripts/`.
- No new top-level package or folder without the user's approval.
