---
title: KG_WIKI Project Wiki Index
type: project-summary
source_paths:
  - README.md
  - scripts/install.sh
  - hooks/
  - templates/
created: 2026-04-29
updated: 2026-04-29
tags:
  - kg-wiki
  - knowledge-base
confidence: high
---

TLDR: `KG_WIKI` is a reusable installer and template kit for adding self-maintaining AI memory to code repositories.

## Start Here

- [[architecture]]: repository structure and runtime flow
- [[gaps]]: remaining product and portability questions
- [[log]]: wiki operation history

## Installed Assets

- `scripts/install.sh`: main setup command for target repositories
- `hooks/post-commit-wiki-update.sh`: background Claude Code updater after relevant commits
- `hooks/session-start.sh`: Claude Code SessionStart context printer
- `templates/project-bootstrap.md`: first-pass project wiki generation prompt
- `templates/project-update.md`: incremental update prompt
- `templates/master-sync.md`: multi-project master wiki prompt
- `templates/CLAUDE.md`: Claude Code project instruction template
- `templates/self-maintaining-wiki.mdc`: Cursor rule template

## Docs

- `README.md`: public quick start
- `docs/BOOTSTRAP.md`: first wiki generation flow
- `docs/AUTOMATION.md`: hooks and environment variables
- `docs/TEAM_ROLLOUT.md`: team adoption checklist
