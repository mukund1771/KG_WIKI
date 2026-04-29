# KG_WIKI

Self-maintaining Markdown memory for AI coding assistants.

KG_WIKI turns any codebase into a project with durable AI memory: a `wiki/`
folder, raw notes, agent instructions, optional Claude Code hooks, and prompts
for bootstrapping and maintaining the knowledge base.

## Quick Start

Clone this repo, then run the installer against the project you want to equip:

```bash
git clone <your-fork-or-origin> KG_WIKI
cd KG_WIKI
./scripts/install.sh /path/to/your/project
```

Then bootstrap the first wiki pass:

```bash
cd /path/to/your/project
claude -p "$(cat .kg-wiki/prompts/project-bootstrap.md)"
```

Or let the installer run the bootstrap step for you:

```bash
./scripts/install.sh /path/to/your/project --run-bootstrap
```

## What It Installs

- `wiki/`: project memory pages, starting with `index.md`, `log.md`, and `gaps.md`
- `raw/notes/`: drop zone for articles, meeting notes, specs, and context to ingest
- `.kg-wiki/`: prompts and hook scripts used by automation
- `CLAUDE.md`: a knowledge-base protocol for Claude Code
- `.cursor/rules/self-maintaining-wiki.mdc`: the same protocol for Cursor agents
- `.git/hooks/post-commit`: optional background wiki updates after relevant commits
- `.claude/settings.json`: optional SessionStart hook that prints wiki context

The generated `.qmd/` directory is ignored by Git. QMD is optional; `rg` and
direct file reads are enough for small wikis.

## Common Commands

Install without Git or Claude session hooks:

```bash
./scripts/install.sh /path/to/project --no-git-hook --no-session-hook
```

Refresh wiki pages after the latest commit:

```bash
cd /path/to/project
claude -p "$(cat .kg-wiki/prompts/project-update.md)"
```

Create a shared master wiki from several project wikis:

```bash
mkdir -p ~/wikis/master
cd ~/wikis/master
claude --add-dir /path/to/project-a --add-dir /path/to/project-b \
  -p "$(cat /path/to/KG_WIKI/templates/master-sync.md)"
```

## Requirements

- Bash
- Git for hook-based updates
- Claude Code CLI for automatic wiki generation and maintenance
- Optional: QMD for local semantic search over `wiki/`

## Repository Layout

- `scripts/install.sh`: installer your team runs
- `hooks/`: reusable hook scripts copied into target projects
- `templates/`: prompts and agent instruction templates
- `docs/`: operating guide and automation notes
- `examples/`: sample config files

## Publishing Note

Before publishing publicly, choose the license and replace the clone URL in this
README with the final repository URL.
