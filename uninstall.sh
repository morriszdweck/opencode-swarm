#!/usr/bin/env bash
set -euo pipefail

# OpenCode Swarm — uninstaller

GREEN='\033[0;32m'
CYAN='\033[0;36m'
YELLOW='\033[1;33m'
NC='\033[0m'

MODE="global"
PROJECT_DIR=""

while [[ $# -gt 0 ]]; do
  case "$1" in
    --global)  MODE="global"; shift ;;
    --project) MODE="project"; shift ;;
    --dir)     PROJECT_DIR="$2"; MODE="project"; shift 2 ;;
    --help|-h)
      echo "Usage: ./uninstall.sh [--global] [--project] [--dir PATH]"
      exit 0
      ;;
    *) echo "Unknown option: $1" >&2; exit 1 ;;
  esac
done

if [[ "$MODE" == "global" ]]; then
  BASE="${XDG_CONFIG_HOME:-$HOME/.config}/opencode"
else
  BASE="${PROJECT_DIR:-$PWD}/.opencode"
fi

AGENTS_DIR="$BASE/agents"
SKILLS_DIR="$BASE/skills"

echo -e "${YELLOW}Uninstalling OpenCode Swarm from $BASE ...${NC}"

for name in swarm researcher reviewer optimizer uiux-designer; do
  f="$AGENTS_DIR/$name.md"
  if [[ -f "$f" ]]; then
    rm "$f"
    echo -e "${GREEN}✔${NC} removed $f"
  fi
done

if [[ -f "$SKILLS_DIR/opencode-swarm/SKILL.md" ]]; then
  rm -rf "$SKILLS_DIR/opencode-swarm"
  echo -e "${GREEN}✔${NC} removed $SKILLS_DIR/opencode-swarm"
fi

echo -e "${CYAN}Done.${NC} Restart opencode to apply."
