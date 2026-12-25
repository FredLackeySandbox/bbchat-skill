#!/usr/bin/env bash
set -euo pipefail

# Syncs the canonical bbchat-etiquette SKILL.md into all sibling bbchat-* repositories
# under a given workspace root (default: parent directory of this repo).

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SKILL_SRC="${SCRIPT_DIR}/SKILL.md"
WORKSPACE_ROOT="${1:-$(dirname "${SCRIPT_DIR}")}"

if [[ ! -f "${SKILL_SRC}" ]]; then
  echo "ERROR: Missing canonical SKILL.md at ${SKILL_SRC}" >&2
  exit 1
fi

count=0
for repo in "${WORKSPACE_ROOT}"/bbchat-*; do
  [[ -d "${repo}" ]] || continue
  base="$(basename "${repo}")"
  [[ "${base}" == "bbchat-skill" ]] && continue

  dest="${repo}/skills/bbchat-etiquette"
  mkdir -p "${dest}"
  cp "${SKILL_SRC}" "${dest}/SKILL.md"
  echo "Synced -> ${dest}/SKILL.md"
  count=$((count + 1))
done

echo "Done: synced canonical bbchat-etiquette skill into ${count} sibling bbchat-* repos."
