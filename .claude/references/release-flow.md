# Release and CI flow

Source: `.github/workflows/pytest.yml`, `.github/workflows/release.yml`. Read those if this file disagrees.

## CI on push / PR (`pytest.yml`)

- Linux: `pip install -c constraints.txt -e .[dev]`, `pytest -q`, `mypy agent_reach`.
- Windows: same install, `pytest -q` under Git Bash.
- Wheel gate: `python -m build`, install the wheel in a clean venv, smoke-run it. Catches packaging bugs that `-e` installs hide.

## Release (`release.yml`, on tag `v*`)

1. Tag must equal `version` in `pyproject.toml` and `__version__` in `agent_reach/__init__.py`.
2. `pytest -q`.
3. `python scripts/check_release_acceptance.py` - needs real per-channel acceptance evidence; pending or blocked channels stop the release.
4. Build wheel and `agent-reach.zip` (`git archive`), smoke-install both, run `agent-reach version` and `channels`.
5. Notes come from the `## [x.y.z]` section of `CHANGELOG.md`; missing section fails the release.
6. `gh release create`.

## Before tagging (checklist)

- Bump both version strings together.
- Add the `CHANGELOG.md` section.
- Real channel acceptance recorded for this source.
- CI green on the commit.
- Tagging publishes to users: only with the user's explicit go-ahead.
