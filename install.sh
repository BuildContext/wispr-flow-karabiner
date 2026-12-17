#!/usr/bin/env bash
# Installs the Wispr Flow Karabiner-Elements preset.
set -euo pipefail

GITHUB_USER="BuildContext"
RAW_URL="https://raw.githubusercontent.com/${GITHUB_USER}/wispr-flow-karabiner/main/wispr-flow.json"
DEST_DIR="${HOME}/.config/karabiner/assets/complex_modifications"
DEST_FILE="${DEST_DIR}/wispr-flow.json"

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]:-$0}")" 2>/dev/null && pwd || echo "")"

if [ ! -d "$DEST_DIR" ]; then
  echo "Creating $DEST_DIR"
  mkdir -p "$DEST_DIR"
fi

if [ -n "$SCRIPT_DIR" ] && [ -f "$SCRIPT_DIR/wispr-flow.json" ]; then
  cp "$SCRIPT_DIR/wispr-flow.json" "$DEST_FILE"
  echo "Copied wispr-flow.json -> $DEST_FILE"
else
  echo "Downloading wispr-flow.json from GitHub..."
  curl -fsSL "$RAW_URL" -o "$DEST_FILE"
  echo "Downloaded -> $DEST_FILE"
fi

echo
echo "Next: open Karabiner-Elements -> Complex Modifications -> Add predefined rule"
echo "      and enable BOTH 'Wispr Flow' rules (F4 and F5)."
echo

read -r -p "Prevent macOS from switching Spaces when Wispr Flow launches (workspaces-auto-swoosh = NO, restarts Dock)? [y/N] " answer </dev/tty || answer=""
case "$answer" in
  [yY]|[yY][eE][sS])
    defaults write com.apple.dock workspaces-auto-swoosh -bool NO && killall Dock
    echo "Done: Dock restarted with workspaces-auto-swoosh disabled."
    ;;
  *)
    echo "Skipped Spaces tweak."
    ;;
esac
