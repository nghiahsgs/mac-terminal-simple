#!/bin/zsh
# install.sh — import profile "Clear Dark" và set làm Default + Startup profile
# Usage: ./install.sh

set -euo pipefail

PROFILE="Clear Dark"
TERMINAL_FILE="${0:A:h}/${PROFILE}.terminal"

[[ -f "$TERMINAL_FILE" ]] || { echo "❌ Không tìm thấy $TERMINAL_FILE"; exit 1; }

echo "→ Import profile '$PROFILE' vào Terminal.app…"
open "$TERMINAL_FILE"
sleep 1

echo "→ Set '$PROFILE' làm Default + Startup profile…"
defaults write com.apple.Terminal "Default Window Settings" -string "$PROFILE"
defaults write com.apple.Terminal "Startup Window Settings" -string "$PROFILE"

echo "✅ Xong! Tắt mở lại Terminal.app để áp dụng."
echo "   (Check: Terminal → Settings… (⌘,) → Profiles → Clear Dark có dấu 'Default')"
