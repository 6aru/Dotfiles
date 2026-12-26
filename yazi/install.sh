#!/usr/bin/env bash
set -euo pipefail
command -v ya >/dev/null || { echo "Install Yazi first (see README)."; exit 1; }
src="$(cd "$(dirname "$0")" && pwd)"
dst="$HOME/.config/yazi"
[ -e "$dst" ] && mv "$dst" "$dst.bak.$(date +%s)"
mkdir -p "$dst"
cp "$src"/{yazi,keymap,theme}.toml "$dst"/
for p in full-border git smart-enter smart-paste toggle-pane; do
  ya pkg add "yazi-rs/plugins:$p"
done
cp "$src"/init.lua "$dst"/
echo "Done. Run: yazi"
