#!/usr/bin/env bash
set -euo pipefail

# OpenCode Swarm — installer
# Usage:
#   curl -fsSL https://raw.githubusercontent.com/morriszdweck/opencode-swarm/main/install.sh | bash
#   ./install.sh [--global] [--project] [--dir /path/to/project]
#
# Defaults to --global (installs to ~/.config/opencode/agents/)

REPO_URL="https://github.com/morriszdweck/opencode-swarm"
RAW_URL="https://raw.githubusercontent.com/morriszdweck/opencode-swarm/main"

# colors
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
CYAN='\033[0;36m'
RED='\033[0;31m'
NC='\033[0m'

info()  { echo -e "${CYAN}▸${NC} $*"; }
ok()    { echo -e "${GREEN}✔${NC} $*"; }
warn()  { echo -e "${YELLOW}⚠${NC} $*"; }
fail()  { echo -e "${RED}✘${NC} $*" >&2; exit 1; }

MODE="global"
PROJECT_DIR=""

while [[ $# -gt 0 ]]; do
  case "$1" in
    --global)  MODE="global"; shift ;;
    --project) MODE="project"; shift ;;
    --dir)     PROJECT_DIR="$2"; MODE="project"; shift 2 ;;
    --help|-h)
      echo "OpenCode Swarm installer"
      echo ""
      echo "Usage:"
      echo "  ./install.sh [--global] [--project] [--dir PATH]"
      echo ""
      echo "Options:"
      echo "  --global     Install to ~/.config/opencode/agents/ (default)"
      echo "  --project    Install to ./.opencode/agents/ (current project)"
      echo "  --dir PATH   Install to PATH/.opencode/agents/"
      echo "  --help       Show this help"
      exit 0
      ;;
    *) fail "Unknown option: $1 (try --help)" ;;
  esac
done

# Resolve source dir (where this script lives, or temp download)
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" 2>/dev/null && pwd || echo ".")"

if [[ -d "$SCRIPT_DIR/agents" ]]; then
  SRC_DIR="$SCRIPT_DIR"
else
  # Running via curl | bash — need to fetch
  info "Downloading OpenCode Swarm..."
  TMP_DIR="$(mktemp -d)"
  trap 'rm -rf "$TMP_DIR"' EXIT
  if command -v curl >/dev/null 2>&1; then
    curl -fsSL "$REPO_URL/archive/main.tar.gz" -o "$TMP_DIR/swarm.tar.gz"
  elif command -v wget >/dev/null 2>&1; then
    wget -qO "$TMP_DIR/swarm.tar.gz" "$REPO_URL/archive/main.tar.gz"
  else
    fail "Need curl or wget to download"
  fi
  tar -xzf "$TMP_DIR/swarm.tar.gz" -C "$TMP_DIR"
  SRC_DIR="$TMP_DIR/opencode-swarm-main"
fi

# Resolve destination
if [[ "$MODE" == "global" ]]; then
  DEST_BASE="${XDG_CONFIG_HOME:-$HOME/.config}/opencode"
  DEST_AGENTS="$DEST_BASE/agents"
  DEST_SKILLS="$DEST_BASE/skills"
else
  if [[ -n "$PROJECT_DIR" ]]; then
    DEST_BASE="$PROJECT_DIR/.opencode"
  else
    DEST_BASE="$PWD/.opencode"
  fi
  DEST_AGENTS="$DEST_BASE/agents"
  DEST_SKILLS="$DEST_BASE/skills"
fi

echo ""
echo -e "${YELLOW}  ██████╗ ██████╗ ███████╗███╗   ██╗ ██████╗ ██████╗ ██████╗ ███████╗${NC}"
echo -e "${YELLOW} ██╔═══██╗██╔══██╗██╔════╝████╗  ██║██╔════╝██╔═══██╗██╔══██╗██╔════╝${NC}"
echo -e "${YELLOW} ██║   ██║██████╔╝█████╗  ██╔██╗ ██║██║     ██║   ██║██║  ██║█████╗  ${NC}"
echo -e "${CYAN} ██║   ██║██╔═══╝ ██╔══╝  ██║╚██╗██║██║     ██║   ██║██║  ██║██╔══╝  ${NC}"
echo -e "${CYAN} ╚██████╔╝██║     ███████╗██║ ╚████║╚██████╗╚██████╔╝██████╔╝███████╗${NC}"
echo -e "${CYAN}  ╚═════╝ ╚═╝     ╚══════╝╚═╝  ╚═══╝ ╚═════╝ ╚═════╝ ╚═════╝ ╚══════╝${NC}"
echo -e "              ${YELLOW}SWARM${NC}  ·  autonomous agent orchestration for opencode"
echo ""

info "Source: $SRC_DIR"
info "Destination: $DEST_AGENTS"
echo ""

mkdir -p "$DEST_AGENTS"
mkdir -p "$DEST_SKILLS"

# Copy agents
COUNT=0
for f in "$SRC_DIR"/agents/*.md; do
  [[ -f "$f" ]] || continue
  name="$(basename "$f")"
  cp "$f" "$DEST_AGENTS/$name"
  ok "Installed agent: $name → $DEST_AGENTS/$name"
  COUNT=$((COUNT+1))
done

# Copy skill (optional)
if [[ -d "$SRC_DIR/skills/opencode-swarm" ]]; then
  mkdir -p "$DEST_SKILLS/opencode-swarm"
  cp "$SRC_DIR/skills/opencode-swarm/SKILL.md" "$DEST_SKILLS/opencode-swarm/SKILL.md"
  ok "Installed skill: opencode-swarm → $DEST_SKILLS/opencode-swarm/SKILL.md"
fi

echo ""
ok "Installed $COUNT agents to $DEST_AGENTS"
echo ""

# Verify
if command -v opencode >/dev/null 2>&1; then
  info "opencode found: $(opencode --version 2>&1 | head -n1)"
else
  warn "opencode not found on PATH — install it from https://opencode.ai"
fi

echo ""
echo -e "${GREEN}Done!${NC} Restart opencode to load the new agents."
echo ""
echo -e "  Try it:"
echo -e "    ${CYAN}opencode${NC}  →  select ${YELLOW}swarm${NC} agent (Tab)  →  ${CYAN}\"Build a todo app with auth and tests\"${NC}"
echo ""
echo -e "  Or via command:"
echo -e "    ${CYAN}/swarm  Research the best vector DB, then implement RAG with parallel sub-agents${NC}"
echo ""
if [[ "$MODE" == "global" ]]; then
  echo -e "  Installed globally. To also add to current project: ${CYAN}./install.sh --project${NC}"
else
  echo -e "  Installed to project: ${CYAN}$DEST_BASE${NC} — commit .opencode/ to share with your team"
fi
echo ""
echo -e "  Docs: ${CYAN}$REPO_URL${NC}"
echo -e "  Uninstall: ${CYAN}./uninstall.sh${NC}  or  ${CYAN}curl -fsSL $RAW_URL/uninstall.sh | bash${NC}"
echo ""
