Synchronize a shared master wiki from multiple project-local wikis.

Read the master `wiki/index.md`, `wiki/log.md`, `wiki/gaps.md`, and the project wiki indexes for active projects. For each project with a wiki, read its architecture, decisions, dependencies, active areas, testing, gaps, and plans pages when present.

Update the master wiki:

- `wiki/project-inventory.md`: project summaries and wiki status
- `wiki/patterns.md`: patterns used by two or more projects
- `wiki/conventions.md`: shared coding, testing, and agent workflow conventions
- `wiki/dependencies-overview.md`: notable dependency choices across projects
- `wiki/learnings.md`: recurring pitfalls, bugs, and lessons
- `wiki/gaps.md`: unresolved cross-project questions
- `wiki/index.md`: catalog any new master pages

Do not copy full project-specific details into the master wiki. Summarize only cross-project knowledge, reusable patterns, and links to project wiki pages.

Append an operation entry to `wiki/log.md` with timestamp, projects read, pages updated, and remaining gaps.
