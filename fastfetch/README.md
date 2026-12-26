# ▍Fastfetch

System info with a BMO ASCII logo.

[← Back to main](../README.md)

## Install

```bash
sudo apt update && sudo apt install fastfetch
```

## Apply

Run from this folder.

```bash
[ -e ~/.config/fastfetch ] && mv ~/.config/fastfetch ~/.config/fastfetch.bak.$(date +%s)
mkdir -p ~/.config/fastfetch
cp config.jsonc bmo.txt ~/.config/fastfetch/
fastfetch
```

Icons need a [Nerd Font](https://www.nerdfonts.com/font-downloads).
