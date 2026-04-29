---
title: KG_WIKI Knowledge Gaps
type: gap
source_paths:
  - README.md
  - docs/
created: 2026-04-29
updated: 2026-04-29
tags:
  - gaps
  - roadmap
confidence: medium
---

TLDR: The first public version is usable, but publishing details and platform-specific validation remain open.

## Open Questions

- What final Git remote URL should replace the placeholder clone command in `README.md`?
- Should post-commit automation be enabled by default for all team repos, or should teams opt in per repo?
- Should QMD setup be included in the installer once the team standardizes its install command?
- Should the repo ship stack-specific prompt packs for Rails, Node, Python, ML, or infrastructure projects?
- Should the license remain MIT before public release?

## Validation Gaps

- The installer has been smoke tested on macOS with temporary Git repos.
- Linux CI has not been added yet.
- Claude Code hook schema should be rechecked against the team's installed Claude Code version before a broad rollout.
