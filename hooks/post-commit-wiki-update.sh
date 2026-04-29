#!/usr/bin/env bash
set -euo pipefail

repo_root="$(git rev-parse --show-toplevel 2>/dev/null || true)"
if [[ -z "${repo_root}" ]]; then
  exit 0
fi

cd "${repo_root}"

if [[ ! -d "wiki" || ! -f ".kg-wiki/prompts/project-update.md" ]]; then
  exit 0
fi

changed_files="$(git show --pretty="" --name-only HEAD || true)"
if [[ -z "${changed_files}" ]]; then
  exit 0
fi

watch_regex="${KG_WIKI_WATCH_REGEX:-(^src/|^app/|^lib/|^packages/|^config/|^db/|^docs/|^plans/|^todos/|^test/|^tests/|^spec/|package\.json$|pnpm-lock\.yaml$|yarn\.lock$|package-lock\.json$|Gemfile$|Gemfile\.lock$|go\.mod$|go\.sum$|pyproject\.toml$|poetry\.lock$|requirements.*\.txt$|Cargo\.toml$|Cargo\.lock$|CLAUDE\.md$|AGENTS\.md$|\.cursor/rules/)}"

if ! printf "%s\n" "${changed_files}" | grep -E "${watch_regex}" >/dev/null; then
  exit 0
fi

claude_bin="${CLAUDE_BIN:-claude}"
mkdir -p ".kg-wiki/logs"
log_file=".kg-wiki/logs/post-commit-update.log"

if ! command -v "${claude_bin}" >/dev/null 2>&1; then
  printf "%s Claude binary not found: %s\n" "$(date -u +"%Y-%m-%dT%H:%M:%SZ")" "${claude_bin}" >> "${log_file}"
  exit 0
fi

prompt_file=".kg-wiki/logs/latest-update-prompt.txt"

cat > "${prompt_file}" <<PROMPT
Update this repository's wiki based on the latest commit.

Commit:
$(git rev-parse --short HEAD)

Changed files:
${changed_files}

Use the protocol in .kg-wiki/prompts/project-update.md.
Read wiki/index.md, wiki/log.md, wiki/gaps.md, the latest commit, and the relevant changed files.
Update only affected wiki pages. Add unresolved questions to wiki/gaps.md. Append an operation entry to wiki/log.md.
PROMPT

(
  nohup "${claude_bin}" -p "$(cat "${prompt_file}")" \
    --max-budget-usd "${CLAUDE_WIKI_MAX_BUDGET_USD:-0.50}" \
    --allowedTools "${CLAUDE_WIKI_ALLOWED_TOOLS:-Read,Write,Edit,Bash(git:*)}" \
    --bare >> "${log_file}" 2>&1 || true

  if [[ -n "${KG_WIKI_SYNC_MARKER_DIR:-}" ]]; then
    mkdir -p "${KG_WIKI_SYNC_MARKER_DIR}"
    project_name="$(basename "${repo_root}")"
    date -u +"%Y-%m-%dT%H:%M:%SZ" > "${KG_WIKI_SYNC_MARKER_DIR}/${project_name}"
  fi
) &

exit 0
