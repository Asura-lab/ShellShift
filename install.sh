#!/usr/bin/env bash
set -euo pipefail

log() { printf '%s\n' "$*"; }

# 1) Try common Claude Code locations (non-breaking; if none exist, prompt)
DEFAULT_CANDIDATES=(
  "$HOME/.claude/team"
  "$HOME/.claude/teams"
)

# 2) Detect first existing candidate; otherwise fallback to first.
TARGET_DIR=""
for d in "${DEFAULT_CANDIDATES[@]}"; do
  if [ -d "$d" ]; then
    TARGET_DIR="$d"
    break
  fi
done

# 3) If nothing found, prompt user.
if [ -z "$TARGET_DIR" ]; then
  printf '%s\n' "ShellShift install: Claude Code team directory олдсонгүй." 
  printf '%s\n' "Default candidates:" 
  for d in "${DEFAULT_CANDIDATES[@]}"; do
    printf ' - %s\n' "$d"
  done

  read -r -p "Өөр team directory path оруулна уу (Enter = default: ${DEFAULT_CANDIDATES[0]}): " USER_PATH || true
  if [ -n "${USER_PATH:-}" ]; then
    TARGET_DIR="$USER_PATH"
  else
    TARGET_DIR="${DEFAULT_CANDIDATES[0]}"
  fi
fi

log "Target dir: $TARGET_DIR"
mkdir -p "$TARGET_DIR"

# 4) Copy only what we own.
# Repo root-д agents/ болон design/ хавтаснууд байна гэж таамаглана.
# Canonical mapping нь: 
#  - ~.claude/team/00-principles.md  ← design/team-principles.md
#  - ~.claude/team/01-handoff.md     ← design/handoff-protocol.md
#  - ~.claude/agents/<kebab>.md      ← agents/<agent file> canonical нэрээр

copy_agent() {
  local src="$1"
  local dst="$2"

  if [ ! -f "$src" ]; then
    echo "Missing source: $src" >&2
    exit 1
  fi

  cp "$src" "$dst"
}

# Principles / handoff (optional if you rename to repo-file names)
# Recommend: в future үед README/agent-format-ыг нэгтгээд exact filenames ашигла.

# --- Core team files ---
# TODO: Та repo-file name-уудыг яг тогтоосны дараа доорх filename-г автоматаар тааруул.

# --- Core team files (shared) ---
TEAM_DIR="$TARGET_DIR"

copy_agent "design/team-principles.md" "$TEAM_DIR/00-principles.md"
copy_agent "design/handoff-protocol.md" "$TEAM_DIR/01-handoff.md"

# --- Agents (canonical kebab filenames) ---
AGENTS_DIR="$HOME/.claude/agents"
mkdir -p "$AGENTS_DIR"

copy_agent "agents/product-planner.md" "$AGENTS_DIR/product-planner.md"
copy_agent "agents/fullstack-engineer.md" "$AGENTS_DIR/fullstack-engineer.md"
copy_agent "agents/ui-ux-designer.md" "$AGENTS_DIR/ui-ux-designer.md"
copy_agent "agents/qa-engineer.md" "$AGENTS_DIR/qa-engineer.md"
copy_agent "agents/threed-web-developer.md" "$AGENTS_DIR/threed-web-developer.md"
copy_agent "agents/code-reviewer.md" "$AGENTS_DIR/code-reviewer.md"
copy_agent "agents/security-auditor.md" "$AGENTS_DIR/security-auditor.md"
copy_agent "agents/devops-engineer.md" "$AGENTS_DIR/devops-engineer.md"
copy_agent "agents/technical-writer.md" "$AGENTS_DIR/technical-writer.md"

log "ShellShift install complete."
log "Next: Claude Code-д team сонголт/refresh хийх (шаардлагатай бол)."
