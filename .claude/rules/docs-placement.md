---
paths:
  - "**/*.md"
---

# Where docs go

- Plans: `docs/plans/YYYY-MM-DD-<topic>.md` (existing convention). Not `.claude/plans/`.
- User docs: `docs/` (`install.md`, `troubleshooting.md`, `update.md`); English versions beside them with `_en`.
- Agent-facing usage docs: `agent_reach/skill/SKILL.md` and `SKILL_en.md`; deep docs in `agent_reach/skill/references/`. Change both languages together.
- Release notes: `CHANGELOG.md`, section `## [x.y.z] - YYYY-MM-DD`, Chinese then English. The release workflow reads it.
- Team config and dev-only references: `.claude/`.
- No new Markdown at repo root.
