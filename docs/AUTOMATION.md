# Automation

KG_WIKI ships with two optional automation hooks.

## Claude Code SessionStart

The installer merges a `SessionStart` hook into `.claude/settings.json`.
At session start, resume, or clear, the hook prints:

- The first 60 lines of `wiki/index.md`
- The last 15 lines of `wiki/log.md`

This gives Claude Code enough context to know the wiki exists before the user
asks a question.

Disable it during install:

```bash
./scripts/install.sh /path/to/project --no-session-hook
```

## Git Post-Commit Updates

The installer can add a `.git/hooks/post-commit` wrapper that runs
`.kg-wiki/hooks/post-commit-wiki-update.sh`.

The hook watches common source, config, dependency, test, docs, plans, and agent
instruction files. When a relevant commit lands, it runs Claude Code in the
background with `.kg-wiki/prompts/project-update.md`.

Disable it during install:

```bash
./scripts/install.sh /path/to/project --no-git-hook
```

## Environment Variables

- `CLAUDE_BIN`: Claude Code binary name or path. Default: `claude`
- `CLAUDE_WIKI_MAX_BUDGET_USD`: budget for automated calls. Default: `0.50`
- `CLAUDE_WIKI_ALLOWED_TOOLS`: tool allowlist for hook calls. Default: `Read,Write,Edit,Bash(git:*)`
- `KG_WIKI_WATCH_REGEX`: custom regex for files that should trigger updates
- `KG_WIKI_SYNC_MARKER_DIR`: directory where post-commit hooks write project sync markers

Example:

```bash
export KG_WIKI_SYNC_MARKER_DIR="$HOME/wikis/.sync-needed"
export CLAUDE_WIKI_MAX_BUDGET_USD="0.25"
```

## Logs

Hook logs live in:

```text
.kg-wiki/logs/post-commit-update.log
```

This directory is ignored by Git.
