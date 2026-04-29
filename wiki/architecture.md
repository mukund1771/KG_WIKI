---
title: KG_WIKI Architecture
type: architecture
source_paths:
  - scripts/install.sh
  - hooks/post-commit-wiki-update.sh
  - hooks/session-start.sh
  - templates/
created: 2026-04-29
updated: 2026-04-29
tags:
  - installer
  - hooks
  - templates
confidence: high
---

TLDR: `KG_WIKI` installs a portable wiki scaffold into another repository and equips Claude Code and Cursor with prompts and rules to maintain it.

## Runtime Flow

1. A teammate clones `KG_WIKI` and runs `scripts/install.sh /path/to/project`.
2. The installer creates `wiki/`, `raw/notes/`, `.kg-wiki/prompts/`, and `.kg-wiki/hooks/` in the target repository.
3. The installer adds or appends agent instructions through `CLAUDE.md` and `.cursor/rules/self-maintaining-wiki.mdc`.
4. The optional Claude Code SessionStart hook prints `wiki/index.md` and recent `wiki/log.md` entries into new sessions.
5. The optional Git `post-commit` hook detects relevant code changes and runs Claude Code in the background with the incremental update prompt.

## Design Choices

- The public repo avoids user-specific absolute paths. Target projects receive repo-local `.kg-wiki/` assets.
- QMD is optional. The prompts prefer QMD when available but fall back to file reads and `rg`.
- Automation is opt-out with `--no-git-hook`, `--no-session-hook`, `--no-claude-md`, and `--no-cursor-rule`.
- Automated Claude calls use a budget cap and a tool allowlist by default.

## Related Pages

- [[gaps]]
- [[log]]
