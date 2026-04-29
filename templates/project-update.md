Update this repository's wiki based on the latest code changes.

Read:

- `git show --stat --name-only HEAD`
- `git show --format=fuller --no-ext-diff HEAD`
- `wiki/index.md`
- `wiki/log.md`
- `wiki/gaps.md`
- Files changed in `HEAD` that are relevant to architecture, data models, routes, services, jobs, dependencies, tests, docs, plans, tasks, deployment, or agent workflow

Update only wiki pages affected by the commit. Create new pages only when the commit introduces a durable concept that does not fit an existing page.

Rules:

- Keep pages concise and source-grounded.
- Preserve existing useful content.
- Use `[[backlinks]]` for related concepts.
- Mark uncertain rationale as `confidence: low`.
- Add unresolved questions to `wiki/gaps.md`.
- Append an operation entry to `wiki/log.md` with timestamp, trigger commit, files read, pages changed, and gaps.
- Do not modify source code unless explicitly asked; this prompt is only for wiki maintenance.
