#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SKILL_SRC="${SCRIPT_DIR}/SKILL.md"
SKILL_NAME="bbchat-etiquette"

if [[ ! -f "${SKILL_SRC}" ]]; then
  echo "ERROR: Canonical SKILL.md not found at ${SKILL_SRC}" >&2
  exit 1
fi

TARGET_DIR=""
INSTALL_ALL=false

while [[ $# -gt 0 ]]; do
  case "$1" in
    --target|-t)
      TARGET_DIR="${2:-}"
      shift 2
      ;;
    --all)
      INSTALL_ALL=true
      shift
      ;;
    -h|--help)
      echo "Usage: $0 [--target DIR] [--all]"
      echo "  --target DIR   Install SKILL.md directly into DIR/SKILL.md"
      echo "  --all          Install into ~/.agents/skills plus every detected harness skill dir"
      exit 0
      ;;
    *)
      echo "Unknown option: $1" >&2
      exit 1
      ;;
  esac
done

install_to() {
  local dest="$1"
  mkdir -p "${dest}"
  cp "${SKILL_SRC}" "${dest}/SKILL.md"
  echo "Installed ${SKILL_NAME} -> ${dest}/SKILL.md"
}

if [[ -n "${TARGET_DIR}" ]]; then
  install_to "${TARGET_DIR}"
  exit 0
fi

# Always install to universal ~/.agents/skills/bbchat-etiquette
install_to "${HOME}/.agents/skills/${SKILL_NAME}"

# Also install into any detected harness skill directories
CANDIDATE_ROOTS=(
  "${HOME}/.claude/skills"
  "${HOME}/.codex/skills"
  "${HOME}/.gemini/skills"
  "${HOME}/.openclaw/skills"
  "${HOME}/.hermes/skills"
  "${HOME}/.config/opencode/skills"
  "${HOME}/.config/goose/skills"
  "${HOME}/.nanobot/skills"
)

for root in "${CANDIDATE_ROOTS[@]}"; do
  parent="$(dirname "${root}")"
  if [[ "${INSTALL_ALL}" == "true" ]] || [[ -d "${root}" ]] || [[ -d "${parent}" ]]; then
    install_to "${root}/${SKILL_NAME}"
  fi
done
