# ws

## Purpose

Launch workspace env in Hyprland. Opens 3 terminals on workspace 1 running `claude`, then workspace 2 with `ai-usagebar-tui`, `gh pr list`, Spotify. Drops into `claude` in target dir.

## Installation

```bash
bash install.sh
source ~/.bashrc   # or ~/.zshrc
```

Installs `ws` to `~/.local/bin`. Adds to PATH if missing.

Requirements: Hyprland + one of: ghostty, kitty, alacritty, wezterm.

`ai-usagebar-tui`: [akitaonrails/ai-usagebar](https://github.com/akitaonrails/ai-usagebar)

## Usage

```bash
ws              # use current directory
ws ~/project    # use specified directory
```
