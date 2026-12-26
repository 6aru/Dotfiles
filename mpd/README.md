# ▍MPD

Local music server, listening on `localhost:6600`.

[← Back to main](../README.md)

## Install

```bash
sudo apt update && sudo apt install mpd mpc
sudo systemctl disable --now mpd.service mpd.socket   # stop the system-wide copy
systemctl --user disable --now mpd.service mpd.socket
```

## Apply

Run from this folder.

```bash
mkdir -p ~/.config/mpd/playlists ~/Music
[ -e ~/.config/mpd/mpd.conf ] && cp ~/.config/mpd/mpd.conf ~/.config/mpd/mpd.conf.bak
cp mpd.conf ~/.config/mpd/
cp playlists/*.m3u ~/.config/mpd/playlists/
```

The playlists only play if the same files exist in your `~/Music`.

## Run

```bash
mpd ~/.config/mpd/mpd.conf
mpc update
```

## Check and restart

```bash
mpc status            # "Connection refused" means MPD isn't running
pgrep -af mpd         # shows the config in use
ss -ltn | grep 6600   # shows the listening port
pkill -x mpd && sleep 1 && mpd ~/.config/mpd/mpd.conf
```

The config also serves an HTTP stream at `http://localhost:8000`.
