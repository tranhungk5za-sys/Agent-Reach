---
name: secret-scan
description: Scan Agent-Reach commits and files for leaked secrets (tokens, cookies, keys) with trufflehog, gitleaks, or a grep fallback. Use before commit, push, release, or on /harden.
---

# Secret scan

Use the first tool that exists (`command -v`):

1. **trufflehog**
   - Branch commits: `trufflehog git file://. --since-commit <base> --branch HEAD --results=verified,unknown --fail`
   - Working files: `trufflehog filesystem $(git diff --name-only <base>) $(git ls-files -o --exclude-standard)`
2. **gitleaks**
   - Branch commits: `gitleaks git --log-opts="<base>..HEAD" --redact`
   - Working files: `gitleaks dir . --redact`
3. **Fallback grep** over `git diff <base>` plus untracked files, for: `ghp_`, `github_pat_`, `sk-`, `AKIA`, `xox[bp]-`, `-----BEGIN .*PRIVATE KEY`, `Cookie:`, `Authorization: Bearer`, `web_session=`, `sessionid=`, `a1=`. Say the scan was a fallback.

Do not install a scanner unless the brief allows it.

## Repo notes

- Tests such as `tests/test_scrub_credentials.py` and `tests/test_url_security.py` hold fake credentials on purpose. Report them as `fixture` only if they look real.
- `.env`, `.agent-reach/` and browser profiles are never committed; any hit there is high.

## Report

One line per finding: `high|medium|fixture: path:line (or commit:path): <kind>`. Never print the secret value, not even partly. End with the tool used and the range scanned. A real leak: tell the user to revoke the credential; deleting the line does not remove it from git history.
