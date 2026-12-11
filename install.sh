#!/usr/bin/env bash
set -euo pipefail

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
BIN_DIR="$HOME/.local/bin"

echo "Installing Xaudio from $REPO_DIR..."

if ! command -v easyeffects >/dev/null 2>&1 && ! flatpak info com.github.wwmm.easyeffects >/dev/null 2>&1; then
  echo "EasyEffects is not installed yet. Install it first with:"
  echo "  sudo apt update && sudo apt install -y easyeffects lsp-plugins-lv2"
  echo "  (or: flatpak install flathub com.github.wwmm.easyeffects)"
  exit 1
fi

chmod +x "$REPO_DIR/xaudio"
mkdir -p "$BIN_DIR"
ln -sf "$REPO_DIR/xaudio" "$BIN_DIR/xaudio"

"$BIN_DIR/xaudio" apply

echo ""
echo "Done! Run 'xaudio status' anytime to verify your audio state."
