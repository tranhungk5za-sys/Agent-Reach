#!/usr/bin/env bash
# PostToolUse hook: remind Claude where Markdown belongs when it writes one elsewhere.
# shortcut: file_path is pulled with sed, not a JSON parser; paths containing '"' are missed, use jq if that matters.
input=$(cat)
path=$(printf '%s' "$input" | sed -n 's/.*"file_path"[[:space:]]*:[[:space:]]*"\([^"]*\)".*/\1/p' | head -n1)
[ -z "$path" ] && exit 0
rel=${path#"${CLAUDE_PROJECT_DIR:-$PWD}/"}
case "$rel" in
  /*) exit 0 ;;  # outside the project: not ours to place
  *.md) ;;
  *) exit 0 ;;
esac
case "$rel" in
  docs/*|.claude/*|agent_reach/skill/*|README.md|CHANGELOG.md|CONTRIBUTING.md|SECURITY.md|CLAUDE.md|CLAUDE.local.md) exit 0 ;;
esac
msg="Docs placement: $rel is outside the agreed places. Plans go in docs/plans/YYYY-MM-DD-topic.md, user docs in docs/, agent-facing docs in agent_reach/skill/, team config in .claude/. Move it unless the user asked for this path."
printf '{"hookSpecificOutput":{"hookEventName":"PostToolUse","additionalContext":"%s"}}\n' "$msg"
