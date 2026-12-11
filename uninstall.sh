#!/usr/bin/env bash
set -euo pipefail

rm -f \
  "$HOME/.local/bin/xaudio" \
  "$HOME/.config/wireplumber/policy.lua.d/51-bluetooth-keep-a2dp.lua" \
  "$HOME/.config/easyeffects/output/Laptop-Speakers-Balanced.json" \
  "$HOME/.config/easyeffects/output/Laptop-Speakers-Warm-Bass.json" \
  "$HOME/.config/easyeffects/output/Flat-Headphones.json"

systemctl --user restart wireplumber >/dev/null 2>&1 || true
echo "Xaudio removed and WirePlumber restarted."
