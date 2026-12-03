#!/usr/bin/env bash
set -euo pipefail

skill="${C4_SKILL_DIR:-$HOME/.agents/skills/c4-architecture}"
root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

for model in "$root"/docs/architecture/*/c4-model.json; do
  if [[ "${1:-}" == "--check" ]]; then
    node "$skill/scripts/build.mjs" "$model" --check
  else
    node "$skill/scripts/build.mjs" "$model" -o "$(dirname "$model")/architecture.html"
  fi
done
