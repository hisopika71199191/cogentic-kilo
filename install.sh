#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
AGENTS_SRC="$SCRIPT_DIR/agents"
TARGET_DIR="${XDG_CONFIG_HOME:-$HOME/.config}/kilo/agents"
ACTION="install"

usage() {
  cat <<'EOF'
Usage: ./install.sh [--global | --project <dir>] [--uninstall]

Options:
  --global           Install agents into ~/.config/kilo/agents/ (default)
  --project <dir>    Install agents into <dir>/.kilo/agents/
  --uninstall        Remove installed cogentic*.md agents from the target directory
  -h, --help         Show this help message
EOF
}

while [[ $# -gt 0 ]]; do
  case "$1" in
    --global)
      TARGET_DIR="${XDG_CONFIG_HOME:-$HOME/.config}/kilo/agents"
      shift
      ;;
    --project)
      if [[ $# -lt 2 ]]; then
        echo "Error: --project requires a directory argument" >&2
        exit 1
      fi
      TARGET_DIR="$2/.kilo/agents"
      shift 2
      ;;
    --uninstall)
      ACTION="uninstall"
      shift
      ;;
    -h|--help)
      usage
      exit 0
      ;;
    *)
      echo "Unknown option: $1" >&2
      usage >&2
      exit 1
      ;;
  esac
done

if [[ "$ACTION" == "uninstall" ]]; then
  for f in "$AGENTS_SRC"/cogentic*.md; do
    base="$(basename "$f")"
    if [[ -f "$TARGET_DIR/$base" ]]; then
      rm -f "$TARGET_DIR/$base"
      echo "Removed $TARGET_DIR/$base"
    fi
  done
  exit 0
fi

mkdir -p "$TARGET_DIR"
for f in "$AGENTS_SRC"/cogentic*.md; do
  base="$(basename "$f")"
  cp "$f" "$TARGET_DIR/$base"
  echo "Installed $TARGET_DIR/$base"
done

if command -v kilo >/dev/null 2>&1; then
  echo ""
  echo "Registered Kilo agents:"
  kilo agent list | grep -E '^cogentic' || true
fi
