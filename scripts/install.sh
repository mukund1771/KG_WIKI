#!/usr/bin/env bash
set -euo pipefail

usage() {
  cat <<'USAGE'
Usage: install.sh [project_dir] [options]

Options:
  --run-bootstrap       Run Claude Code after installing the scaffold
  --no-git-hook         Do not install the post-commit wiki updater
  --no-session-hook     Do not configure the Claude Code SessionStart hook
  --no-claude-md        Do not create or append CLAUDE.md
  --no-cursor-rule      Do not create the Cursor rule
  -h, --help            Show this help

Environment:
  CLAUDE_BIN                    Claude Code binary name or path (default: claude)
  CLAUDE_WIKI_MAX_BUDGET_USD    Budget for automated Claude calls (default: 0.50)
USAGE
}

target_dir=""
run_bootstrap=0
install_git_hook=1
install_session_hook=1
install_claude_md=1
install_cursor_rule=1

while [[ $# -gt 0 ]]; do
  case "$1" in
    --run-bootstrap)
      run_bootstrap=1
      shift
      ;;
    --no-git-hook)
      install_git_hook=0
      shift
      ;;
    --no-session-hook)
      install_session_hook=0
      shift
      ;;
    --no-claude-md)
      install_claude_md=0
      shift
      ;;
    --no-cursor-rule)
      install_cursor_rule=0
      shift
      ;;
    -h|--help)
      usage
      exit 0
      ;;
    -*)
      printf "Unknown option: %s\n\n" "$1" >&2
      usage >&2
      exit 1
      ;;
    *)
      if [[ -n "${target_dir}" ]]; then
        printf "Unexpected argument: %s\n\n" "$1" >&2
        usage >&2
        exit 1
      fi
      target_dir="$1"
      shift
      ;;
  esac
done

script_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd -P)"
kg_wiki_dir="$(cd "${script_dir}/.." && pwd -P)"

if [[ -z "${target_dir}" ]]; then
  target_dir="$(pwd -P)"
fi

if [[ ! -d "${target_dir}" ]]; then
  printf "Project directory not found: %s\n" "${target_dir}" >&2
  exit 1
fi

cd "${target_dir}"
project_dir="$(pwd -P)"
today="$(date +%F)"

mkdir -p \
  "wiki" \
  "raw/notes" \
  ".kg-wiki/prompts" \
  ".kg-wiki/hooks" \
  ".kg-wiki/logs"

touch "raw/notes/.gitkeep"

copy_template() {
  local source="$1"
  local target="$2"
  cp "${kg_wiki_dir}/${source}" "${target}"
}

copy_template "templates/project-bootstrap.md" ".kg-wiki/prompts/project-bootstrap.md"
copy_template "templates/project-update.md" ".kg-wiki/prompts/project-update.md"
copy_template "templates/master-sync.md" ".kg-wiki/prompts/master-sync.md"
copy_template "templates/page-template.md" ".kg-wiki/prompts/page-template.md"
copy_template "hooks/post-commit-wiki-update.sh" ".kg-wiki/hooks/post-commit-wiki-update.sh"
copy_template "hooks/session-start.sh" ".kg-wiki/hooks/session-start.sh"
chmod +x ".kg-wiki/hooks/post-commit-wiki-update.sh" ".kg-wiki/hooks/session-start.sh"

if [[ ! -f "wiki/index.md" ]]; then
  cat > "wiki/index.md" <<EOF
---
title: Project Wiki Index
type: project-summary
source_paths:
  - .
created: ${today}
updated: ${today}
tags:
  - project
  - knowledge-base
confidence: medium
---

TLDR: This project wiki is ready to be bootstrapped.

## Start Here

- [[gaps]]: unanswered questions and missing documentation
- [[log]]: wiki operation history

## Next Step

Run the bootstrap prompt from \`.kg-wiki/prompts/project-bootstrap.md\` to populate this wiki.
EOF
fi

if [[ ! -f "wiki/log.md" ]]; then
  cat > "wiki/log.md" <<EOF
---
title: Project Wiki Log
type: tooling
source_paths:
  - wiki/
created: ${today}
updated: ${today}
tags:
  - audit
confidence: medium
---

TLDR: This file records project wiki operations.

## ${today}

- Initialized project wiki scaffold with KG_WIKI.
EOF
fi

if [[ ! -f "wiki/gaps.md" ]]; then
  cat > "wiki/gaps.md" <<EOF
---
title: Project Knowledge Gaps
type: gap
source_paths:
  - .
created: ${today}
updated: ${today}
tags:
  - gaps
confidence: medium
---

TLDR: This file tracks missing or uncertain project knowledge.

## Bootstrap Gaps

- Project wiki has not been fully bootstrapped yet.
EOF
fi

ensure_gitignore_entry() {
  local file=".gitignore"
  touch "${file}"

  if ! grep -q "^# KG_WIKI$" "${file}"; then
    cat >> "${file}" <<'EOF'

# KG_WIKI
.qmd/
.kg-wiki/logs/
.sync-needed/
EOF
  fi
}

ensure_claude_md() {
  if [[ "${install_claude_md}" -ne 1 ]]; then
    return
  fi

  if [[ -f "CLAUDE.md" ]]; then
    if ! grep -q "Always check wiki/ before answering questions" "CLAUDE.md"; then
      cat >> "CLAUDE.md" <<'EOF'

## Knowledge Base Protocol

Always check wiki/ before answering questions about this project's architecture, patterns, or decisions.

Use this search order:

1. Read `wiki/index.md`.
2. Read relevant pages under `wiki/`.
3. Search `raw/notes/` for uncompiled context.
4. Search source code and git history.

When durable project context is discovered, update `wiki/` before finishing. Add unresolved questions to `wiki/gaps.md` and append meaningful wiki operations to `wiki/log.md`.
EOF
    fi
  else
    copy_template "templates/CLAUDE.md" "CLAUDE.md"
  fi
}

ensure_cursor_rule() {
  if [[ "${install_cursor_rule}" -ne 1 ]]; then
    return
  fi

  mkdir -p ".cursor/rules"
  if [[ ! -f ".cursor/rules/self-maintaining-wiki.mdc" ]]; then
    copy_template "templates/self-maintaining-wiki.mdc" ".cursor/rules/self-maintaining-wiki.mdc"
  fi
}

install_post_commit_hook() {
  if [[ "${install_git_hook}" -ne 1 ]]; then
    return
  fi

  if [[ ! -d ".git" ]]; then
    printf "Skipping Git hook because %s is not a Git repository.\n" "${project_dir}"
    return
  fi

  mkdir -p ".git/hooks"
  local hook_target=".git/hooks/post-commit"

  if [[ -f "${hook_target}" ]] && grep -q "KG_WIKI post-commit wiki update" "${hook_target}"; then
    return
  fi

  local backup=""
  if [[ -f "${hook_target}" ]]; then
    backup=".git/hooks/post-commit.before-kg-wiki.$(date +%Y%m%d%H%M%S)"
    cp "${hook_target}" "${backup}"
  fi

  {
    printf '#!/usr/bin/env bash\n'
    printf 'set -euo pipefail\n\n'
    printf '# KG_WIKI post-commit wiki update\n'
    if [[ -n "${backup}" ]]; then
      printf '"%s" "$@" || true\n' "${project_dir}/${backup}"
    fi
    printf '"%s/.kg-wiki/hooks/post-commit-wiki-update.sh" "$@" || true\n' "${project_dir}"
  } > "${hook_target}"

  chmod +x "${hook_target}"
}

install_session_start_hook() {
  if [[ "${install_session_hook}" -ne 1 ]]; then
    return
  fi

  mkdir -p ".claude"
  local settings_file=".claude/settings.json"
  local command="${project_dir}/.kg-wiki/hooks/session-start.sh"
  local python_bin

  python_bin="$(command -v python3 || command -v python || true)"
  if [[ -z "${python_bin}" ]]; then
    if [[ -f "${settings_file}" ]]; then
      printf "Skipping Claude SessionStart merge because Python is unavailable and %s already exists.\n" "${settings_file}" >&2
      return
    fi

    cat > "${settings_file}" <<EOF
{
  "hooks": {
    "SessionStart": [
      {
        "matcher": "startup|resume|clear",
        "hooks": [
          {
            "type": "command",
            "command": "${command}"
          }
        ]
      }
    ]
  }
}
EOF
    return
  fi

  "${python_bin}" - "${settings_file}" "${command}" <<'PY'
import json
import sys
from pathlib import Path

settings_path = Path(sys.argv[1])
command = sys.argv[2]

if settings_path.exists() and settings_path.read_text().strip():
    data = json.loads(settings_path.read_text())
else:
    data = {}

hooks = data.setdefault("hooks", {})
session_start = hooks.setdefault("SessionStart", [])

for entry in session_start:
    for hook in entry.get("hooks", []):
        if hook.get("type") == "command" and hook.get("command") == command:
            break
    else:
        continue
    break
else:
    session_start.append({
        "matcher": "startup|resume|clear",
        "hooks": [
            {
                "type": "command",
                "command": command,
            }
        ],
    })

settings_path.write_text(json.dumps(data, indent=2) + "\n")
PY
}

run_bootstrap_prompt() {
  if [[ "${run_bootstrap}" -ne 1 ]]; then
    return
  fi

  local claude_bin="${CLAUDE_BIN:-claude}"
  if ! command -v "${claude_bin}" >/dev/null 2>&1; then
    printf "Claude Code binary not found: %s\n" "${claude_bin}" >&2
    exit 1
  fi

  "${claude_bin}" -p "$(cat ".kg-wiki/prompts/project-bootstrap.md")" \
    --max-budget-usd "${CLAUDE_WIKI_MAX_BUDGET_USD:-0.50}"
}

ensure_gitignore_entry
ensure_claude_md
ensure_cursor_rule
install_post_commit_hook
install_session_start_hook
run_bootstrap_prompt

printf "KG_WIKI installed in %s\n" "${project_dir}"
printf "Next: cd %q && claude -p \"\$(cat .kg-wiki/prompts/project-bootstrap.md)\"\n" "${project_dir}"
