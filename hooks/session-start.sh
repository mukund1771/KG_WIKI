#!/usr/bin/env bash
set -euo pipefail

repo_root="$(git rev-parse --show-toplevel 2>/dev/null || pwd -P)"
cd "${repo_root}"

if [[ ! -f "wiki/index.md" ]]; then
  exit 0
fi

printf "\n## Project Wiki Context\n\n"
printf "Read wiki/index.md before architecture, planning, pattern, or decision questions.\n\n"

printf "### wiki/index.md\n\n"
sed -n '1,60p' "wiki/index.md"

if [[ -f "wiki/log.md" ]]; then
  printf "\n### Recent wiki/log.md entries\n\n"
  tail -n 15 "wiki/log.md"
fi
