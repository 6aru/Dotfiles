# ▍rmpc

MPD client with a monochrome "Player" theme. Set up [MPD](../mpd/README.md) first.

[← Back to main](../README.md)

## Install

Get rmpc from its [releases page](https://github.com/mierak/rmpc/releases), or with a recent Rust toolchain:

```bash
cargo install rmpc --locked
```

## Apply

Run from this folder.

```bash
[ -e ~/.config/rmpc ] && mv ~/.config/rmpc ~/.config/rmpc.bak.$(date +%s)
mkdir -p ~/.config/rmpc
cp -r config.ron themes ~/.config/rmpc/
rmpc
```

## Keys

| Key | Action |
| :--- | :--- |
| `1` `2` `3` `4` | Queue, Playlists, Library, Artists |
| `F` | Search |
| `p` / `s` | Pause / stop |
| `>` `<` | Next / previous track |
| `f` `b` | Seek forward / back |
| `.` `,` | Volume up / down |
| `z` `x` `c` `v` | Repeat, random, consume, single |
| `u` | Update library |
| `?` / `q` | Help / quit |
