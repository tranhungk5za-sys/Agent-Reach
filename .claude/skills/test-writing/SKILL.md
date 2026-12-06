---
name: test-writing
description: How to write tests in Agent-Reach - file layout, mocking the network, fixtures, platform skips.
---

# Writing tests in Agent-Reach

- One file per area: `tests/test_<channel_or_area>.py`. Add to the existing file before making a new one.
- Plain pytest functions, `assert` statements. No test classes unless the file already uses them.
- Never hit a real platform or the network. Stub the module's fetch helper, as `tests/test_v2ex_channel.py` stubs `_get_json` with `unittest.mock.patch`. `monkeypatch.setattr` is also fine.
- Go through the public path where you can: `run_action(channel, action, params)` from `agent_reach/runtime/dispatch.py` checks the result shape, not only the helper.
- Assert on the result contract: `ok`, `items` fields (`title`, `url`, `author`, `published_at`, `text`), or `error.code` for failures.
- Errors: use `pytest.raises(ReachError)` and check `.code`, or check `error.code` in the result.
- `tests/conftest.py` contains the suite-wide installer containment and fixtures such as `bash_executable`; read it before adding a fixture so you reuse one.
- Files and config: use `tmp_path`; never write to the real home.
- OS-specific behavior: `@pytest.mark.skipif(os.name == "nt", reason="...")`, as in `tests/test_private_file_writes.py`.
- Registry changes: add the URL sample to `tests/test_channel_contracts.py`.
- One test per behavior; name it after the behavior: `test_<what>_<when>`.
- A bug fix gets a test that fails before the fix.
