#!/usr/bin/env bash

set -euo pipefail

INSTALL_DIR="$HOME/.local/bin"
SCRIPT_NAME="ws"

mkdir -p "$INSTALL_DIR"

cat > "$INSTALL_DIR/$SCRIPT_NAME" <<'EOF'
#!/usr/bin/env bash

set -euo pipefail

DIR="${1:-$(pwd)}"

[[ -d "$DIR" ]] || {
  echo "Directory not found: $DIR" >&2
  exit 1
}

if command -v ghostty >/dev/null 2>&1; then
  TERM="ghostty"
elif command -v kitty >/dev/null 2>&1; then
  TERM="kitty"
elif command -v alacritty >/dev/null 2>&1; then
  TERM="alacritty"
elif command -v wezterm >/dev/null 2>&1; then
  TERM="wezterm start"
else
  echo "No supported terminal emulator found." >&2
  exit 1
fi

open_terminal() {
  local workspace="$1"
  local command="$2"
  local cwd="$3"

  if [[ -n "$command" ]]; then
    hyprctl dispatch exec "[workspace $workspace] $TERM --working-directory='$cwd' -e bash -c '$command; exec bash'"
  else
    hyprctl dispatch exec "[workspace $workspace] $TERM --working-directory='$cwd'"
  fi
}

echo "Starting workspace environment..."

for _ in {1..3}; do
  open_terminal 1 "claude" "$DIR"
done

open_terminal 2 "ai-usagebar-tui" "$HOME"
open_terminal 2 "gh pr list" "$DIR"

hyprctl dispatch exec "[workspace 2] spotify"

claude
EOF

chmod +x "$INSTALL_DIR/$SCRIPT_NAME"

ensure_path() {
  local rc="$1"
  local line='export PATH="$HOME/.local/bin:$PATH"'

  [[ -f "$rc" ]] || return
  grep -q '\.local/bin' "$rc" && return

  {
    echo
    echo '# Added by ws installer'
    echo "$line"
  } >> "$rc"
}

ensure_path "$HOME/.bashrc"
ensure_path "$HOME/.zshrc"

echo "Installed: $INSTALL_DIR/$SCRIPT_NAME"
echo "Reload your shell:"
echo "  source ~/.bashrc"
echo "or"
echo "  source ~/.zshrc"
echo
echo "Usage:"
echo "  ws"
echo "  ws ~/project"