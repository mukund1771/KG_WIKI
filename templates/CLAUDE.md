# CLAUDE.md

## Knowledge Base Protocol

Always check wiki/ before answering questions about this project's architecture, patterns, or decisions.

Use this search order:

1. Read `wiki/index.md`.
2. Read relevant pages under `wiki/`.
3. Search `raw/notes/` for uncompiled context.
4. Search source code and git history.

When durable project context is discovered, update `wiki/` before finishing:

- Project-specific facts go in `wiki/`.
- Unknowns, stale docs, and unanswered questions go in `wiki/gaps.md`.
- Meaningful wiki create/update/search operations go in `wiki/log.md`.

Prefer QMD semantic search when available. Fall back to direct file reads and `rg` when QMD is unavailable.

## Wiki Page Format

Each durable wiki page should start with YAML frontmatter:

```yaml
---
title: Page Title
type: architecture|decision|model|service|controller|project-summary|convention|tooling|gap
source_paths:
  - relative/path
created: YYYY-MM-DD
updated: YYYY-MM-DD
tags: []
confidence: high|medium|low
---
```

After the frontmatter, start with a one-sentence TLDR.
