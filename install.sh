#!/usr/bin/env bash
set -euo pipefail

# agent-skills installer
# Copies skills to Hermes profile skill directory

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
HERMES_SKILLS="${HERMES_SKILLS:-$HOME/.hermes/skills}"

# Colors
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
NC='\033[0m'

log()  { echo -e "${GREEN}[✓]${NC} $1"; }
warn() { echo -e "${YELLOW}[!]${NC} $1"; }
err()  { echo -e "${RED}[✗]${NC} $1"; }

usage() {
  cat <<EOF
Usage: $0 [options]

Options:
  --all          Install all skills
  --product      Install product skills (uteke, cora-code, covecto)
  --design       Install design skills
  --flutter      Install Flutter skills
  --other        Install workflow skills (hybrid-memory, humanizer, copywriting)
  --extensions   Install Hermes extensions (uteke-recall, uteke-extract)
  --dest <path>  Override destination (default: ~/.hermes/skills/)
  -h, --help     Show this help

Examples:
  $0 --all
  $0 --design --flutter
  $0 --product --dest ~/custom/path
EOF
  exit 0
}

# Parse args
INSTALL_ALL=false
INSTALL_PRODUCT=false
INSTALL_DESIGN=false
INSTALL_FLUTTER=false
INSTALL_OTHER=false
INSTALL_EXTENSIONS=false

while [[ $# -gt 0 ]]; do
  case "$1" in
    --all)         INSTALL_ALL=true ;;
    --product)     INSTALL_PRODUCT=true ;;
    --design)      INSTALL_DESIGN=true ;;
    --flutter)     INSTALL_FLUTTER=true ;;
    --other)       INSTALL_OTHER=true ;;
    --extensions)  INSTALL_EXTENSIONS=true ;;
    --dest)        HERMES_SKILLS="$2"; shift ;;
    -h|--help)     usage ;;
    *)             err "Unknown option: $1"; usage ;;
  esac
  shift
done

# If nothing selected, show help
if [[ "$INSTALL_ALL" == false && "$INSTALL_PRODUCT" == false && "$INSTALL_DESIGN" == false && \
      "$INSTALL_FLUTTER" == false && "$INSTALL_OTHER" == false && "$INSTALL_EXTENSIONS" == false ]]; then
  warn "No options selected. Use --all or pick categories."
  usage
fi

# Expand ~
HERMES_SKILLS="${HERMES_SKILLS/#\~/$HOME}"

# Create dest
mkdir -p "$HERMES_SKILLS"
log "Destination: $HERMES_SKILLS"

install_category() {
  local category="$1"
  local src="$SCRIPT_DIR/$category"
  
  if [[ ! -d "$src" ]]; then
    warn "Category '$category' not found at $src"
    return
  fi
  
  local dest="$HERMES_SKILLS/$category"
  mkdir -p "$dest"
  
  for skill_dir in "$src"/*/; do
    [[ -d "$skill_dir" ]] || continue
    local skill_name
    skill_name="$(basename "$skill_dir")"
    cp -r "$skill_dir" "$dest/"
    log "Installed $category/$skill_name"
  done
}

# Install
if [[ "$INSTALL_ALL" == true ]]; then
  INSTALL_PRODUCT=true
  INSTALL_DESIGN=true
  INSTALL_FLUTTER=true
  INSTALL_OTHER=true
  INSTALL_EXTENSIONS=true
fi

[[ "$INSTALL_PRODUCT" == true ]]    && install_category "product"
[[ "$INSTALL_DESIGN" == true ]]     && install_category "design"
[[ "$INSTALL_FLUTTER" == true ]]    && install_category "flutter"
[[ "$INSTALL_OTHER" == true ]]      && install_category "other"
[[ "$INSTALL_EXTENSIONS" == true ]] && install_category "extensions"

log "Done! Restart Hermes to load new skills."
