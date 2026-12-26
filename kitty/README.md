# ▍Kitty

Terminal config with Gnome-ish gray-on-black colors.

[← Back to main](../README.md)

## Install

```bash
sudo apt update && sudo apt install kitty
```

Install [JetBrainsMono Nerd Font](https://www.nerdfonts.com/font-downloads) too.

## Apply

Run from this folder. An existing config is backed up first.

```bash
[ -e ~/.config/kitty ] && mv ~/.config/kitty ~/.config/kitty.bak.$(date +%s)
mkdir -p ~/.config/kitty
cp *.conf ~/.config/kitty/
```

Reload with `Ctrl+Shift+F5`.

## Keys (all with `Ctrl+Shift`)

| Key | Action |
| :--- | :--- |
| `Enter` / `T` / `W` | New window / new tab / close window |
| `←` `→` | Previous / next tab |
| `F` / `V` | Horizontal / vertical split |
| `H` `J` `K` `L` | Move between splits |
| `Z` | Zoom current window |
| `C` / `P` | Copy / paste |
| `=` `-` `Backspace` | Font bigger / smaller / reset |
