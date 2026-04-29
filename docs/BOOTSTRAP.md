# Bootstrapping A Project Wiki

KG_WIKI is designed for one command setup plus one AI bootstrap pass.

## 1. Install The Scaffold

From the KG_WIKI clone:

```bash
./scripts/install.sh /path/to/project
```

This creates `wiki/`, `raw/notes/`, `.kg-wiki/`, agent instructions, `.gitignore`
entries, and optional hooks.

## 2. Generate The First Wiki

From the target project:

```bash
claude -p "$(cat .kg-wiki/prompts/project-bootstrap.md)"
```

The prompt asks Claude Code to inspect the repository, docs, plans, tests, and
git history, then create the initial knowledge pages.

## 3. Verify The Agent Uses It

Start a fresh Claude Code or Cursor session and ask an architecture or planning
question. The assistant should read `wiki/index.md` before searching the code.

If it does not, make the instruction in `CLAUDE.md` or
`.cursor/rules/self-maintaining-wiki.mdc` stricter:

```text
Always check wiki/ before answering questions about this project's architecture, patterns, or decisions.
```

## Recommended First Passes

For large repositories, run focused passes after the general bootstrap:

- Data model and schema evolution
- Routes, controllers, pages, or API surface
- Services, jobs, pipelines, and integrations
- Plans, todos, docs, and technical debt
- Gap analysis against source files and routes

Append every meaningful operation to `wiki/log.md`.
