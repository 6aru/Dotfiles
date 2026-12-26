# ▍Yazi

Three panes, rounded borders, size and date columns, Git branch and a key hint bar.

[← Back to main](../README.md)

## Install

Needs Yazi **26.8.15 or newer**. Use the official APT repository:

```bash
curl -fsSL https://yazi-rs.github.io/builds/yazi-keyring.gpg | sudo tee /usr/share/keyrings/yazi-keyring.gpg >/dev/null
echo 'deb [signed-by=/usr/share/keyrings/yazi-keyring.gpg] https://yazi-rs.github.io/builds/ stable main' | sudo tee /etc/apt/sources.list.d/yazi.list >/dev/null
sudo apt update && sudo apt install yazi git
```

A [Nerd Font](https://www.nerdfonts.com/font-downloads) is needed for the icons.

## Apply

Run from this folder. The script renames any existing `~/.config/yazi`, then downloads the plugins.

```bash
bash install.sh
```

## Keys

| Key | Action |
| :--- | :--- |
| `Enter` / `l` | Open file or enter folder |
| `Space` | Select |
| `y` `x` `p` | Copy, cut, paste |
| `r` `d` `a` | Rename, trash, new |
| `/` | Find |
| `.` | Show hidden files |
| `T` | Show or hide preview |
| `~` | All keys |

## Update

```bash
sudo apt update && sudo apt install --only-upgrade yazi
ya pkg upgrade
```
