# Team Rollout

Use this checklist to make KG_WIKI usable across a team.

## Maintainer Checklist

1. Publish KG_WIKI to your organization Git host.
2. Pick and add a license before public release.
3. Update the clone URL in `README.md`.
4. Decide whether post-commit automation is allowed by default.
5. Decide whether QMD is required or optional for your team.
6. Add project-specific examples if your stack needs focused prompts.

## Teammate Installation

```bash
git clone <org-url>/KG_WIKI.git
cd KG_WIKI
./scripts/install.sh /path/to/project
cd /path/to/project
claude -p "$(cat .kg-wiki/prompts/project-bootstrap.md)"
```

## Suggested Team Conventions

- Put durable decisions in `wiki/decisions.md`.
- Put unresolved questions in `wiki/gaps.md`.
- Put raw meeting notes, articles, and specs in `raw/notes/`.
- Keep wiki pages concise and linked with `[[backlinks]]`.
- Do not commit `.qmd/` or `.kg-wiki/logs/`.
- Review large wiki updates like code changes when they affect shared decisions.

## Master Wiki Pattern

For teams with multiple repos, create a separate master wiki repository or
directory. Sync project wikis into it with `templates/master-sync.md`, and keep
only cross-project patterns there.
