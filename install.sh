#!/usr/bin/env bash
set -euo pipefail

REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PLUGIN_NAME="marketing-war-room"
TARGET_HOST="${1:-antigravity}"
SCOPE="${2:-global}"
PROJECT_PATH="${3:-$(pwd)}"

install_antigravity() {
  local dest
  if [[ "$SCOPE" == "global" ]]; then
    dest="$HOME/.gemini/config/plugins/$PLUGIN_NAME"
  else
    dest="$PROJECT_PATH/.agents/plugins/$PLUGIN_NAME"
  fi
  mkdir -p "$dest"
  for item in "$REPO_ROOT"/* "$REPO_ROOT"/.[!.]*; do
    local base
    base="$(basename "$item")"
    [[ "$base" == ".git" || "$base" == "." || "$base" == ".." ]] && continue
    [[ -e "$item" ]] && cp -R "$item" "$dest/"
  done
  echo "Installed $PLUGIN_NAME plugin for Antigravity -> $dest"
}

install_skills_dir() {
  local dest="$1"
  mkdir -p "$dest"
  cp -R "$REPO_ROOT/skills/"* "$dest/"
  echo "Installed $PLUGIN_NAME skills -> $dest"
}

case "$TARGET_HOST" in
  antigravity) install_antigravity ;;
  claude) [[ "$SCOPE" == "global" ]] && install_skills_dir "$HOME/.claude/skills" || install_skills_dir "$PROJECT_PATH/.claude/skills" ;;
  cursor) [[ "$SCOPE" == "global" ]] && install_skills_dir "$HOME/.cursor/skills" || install_skills_dir "$PROJECT_PATH/.cursor/skills" ;;
  codex)  [[ "$SCOPE" == "global" ]] && install_skills_dir "$HOME/.codex/skills"  || install_skills_dir "$PROJECT_PATH/.codex/skills" ;;
  all)
    install_antigravity
    [[ "$SCOPE" == "global" ]] && install_skills_dir "$HOME/.claude/skills" || install_skills_dir "$PROJECT_PATH/.claude/skills"
    [[ "$SCOPE" == "global" ]] && install_skills_dir "$HOME/.cursor/skills" || install_skills_dir "$PROJECT_PATH/.cursor/skills"
    [[ "$SCOPE" == "global" ]] && install_skills_dir "$HOME/.codex/skills"  || install_skills_dir "$PROJECT_PATH/.codex/skills"
    ;;
  *)
    echo "Usage: $0 [antigravity|claude|cursor|codex|all] [global|project] [project_path]" >&2
    exit 1
    ;;
esac
