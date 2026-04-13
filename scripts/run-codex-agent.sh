#!/usr/bin/env bash

set -euo pipefail

PROMPT_SOURCE="${1:-}"

if [[ -z "${PROMPT_SOURCE}" ]]; then
  echo "Usage: $0 <prompt-file-or-text>" >&2
  exit 1
fi

if [[ -f "./dmtools.env" ]]; then
  # shellcheck disable=SC1091
  set -a && source "./dmtools.env" && set +a
fi

mkdir -p output

if [[ -f "${PROMPT_SOURCE}" ]]; then
  PROMPT_FILE="${PROMPT_SOURCE}"
else
  PROMPT_FILE="$(mktemp)"
  trap 'rm -f "${PROMPT_FILE}"' EXIT
  printf '%s\n' "${PROMPT_SOURCE}" > "${PROMPT_FILE}"
fi

codex exec \
  --full-auto \
  --skip-git-repo-check \
  --sandbox workspace-write \
  -C "$(pwd)" \
  -o output/response.md \
  - < "${PROMPT_FILE}"
