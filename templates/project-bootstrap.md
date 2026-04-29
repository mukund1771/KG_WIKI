Create a self-maintaining project wiki for this repository.

First inspect the repository structure, package manager files, framework files, source directories, tests, docs, plans, todos, and recent git history. Do not document generated folders, vendored dependencies, build outputs, or secrets.

Create these core pages:

- `wiki/index.md`: categorized catalog of all wiki pages
- `wiki/log.md`: operation log
- `wiki/gaps.md`: missing docs, unresolved questions, stale areas
- `wiki/architecture.md`: high-level structure and runtime flow
- `wiki/active-areas.md`: recent activity from git history
- `wiki/decisions.md`: lightweight ADRs inferred only from source, docs, comments, and git history
- `wiki/dependencies.md`: important libraries and why they appear to be used
- `wiki/testing.md`: test strategy, commands, fixtures, and risk areas

Then create domain-specific pages based on the repository:

- Backend apps: data model, routes/controllers, services, jobs, queues, integrations
- Frontend apps: routes/pages, components, state management, styling/design system, API clients
- Libraries: public APIs, package layout, build/release process, examples
- ML/data repos: datasets, pipelines, notebooks, training/eval flow, artifacts
- Infrastructure repos: environments, deployment flow, providers, secrets handling, runbooks

If the project has `plans/`, `todos/`, `docs/`, or similar directories, create:

- `wiki/plans-and-initiatives.md`: active plans grouped by status and priority
- `wiki/technical-debt.md`: extracted debt and deferred work
- `wiki/roadmap.md`: synthesized development direction grounded in the files read

Use YAML frontmatter on every page:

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

Start each page with a one-sentence TLDR. Use `[[backlinks]]` between related pages. Mark uncertain historical rationale as `confidence: low` and add it to `wiki/gaps.md`.

Finally:

1. Update `wiki/index.md` with every page created.
2. Append an operation entry to `wiki/log.md` with timestamp, trigger, files read, pages changed, and remaining gaps.
3. Ensure `CLAUDE.md` contains this exact instruction: `Always check wiki/ before answering questions about this project's architecture, patterns, or decisions.`
