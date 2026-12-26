#!/bin/sh
# Links these files into your home folder. Run it from where you want to keep
# this folder (such as ~/dotfiles), because the links point back here.
#
#   sh install.sh --dry-run   show what would happen, change nothing
#   sh install.sh             do it
#
# Anything already in the way is renamed to <name>.backup-<date>, never deleted.
# It does not install any apps. Do that first with: brew bundle
set -eu

dry=0
case "${1:-}" in
  "") ;;
  --dry-run) dry=1 ;;
  *) echo "Usage: sh install.sh [--dry-run]" >&2; exit 2 ;;
esac

here=$(cd "$(dirname "$0")" && pwd -P)
stamp=$(date +%Y%m%d-%H%M%S)

run() {
  echo "  $*"
  [ "$dry" = 1 ] || "$@"
}

link() {
  from="$here/$1"
  to="$2"
  if [ "$(readlink "$to" 2>/dev/null || true)" = "$from" ]; then
    echo "  already linked: $to"
    return
  fi
  run mkdir -p "$(dirname "$to")"
  if [ -e "$to" ] || [ -L "$to" ]; then
    run mv "$to" "$to.backup-$stamp"
  fi
  run ln -s "$from" "$to"
}

[ "$dry" = 1 ] && echo "Dry run. Nothing will change."

# Downloads can lose the "can be run" flag
run chmod +x "$here/bin/dev"

link nvim "$HOME/.config/nvim"
link tmux/tmux.conf "$HOME/.config/tmux/tmux.conf"
link ghostty/config.ghostty "$HOME/.config/ghostty/config.ghostty"
link zsh/dev.zsh "$HOME/.config/zsh/dev.zsh"
link dev/config "$HOME/.config/dev/config"
link opencode/opencode.json "$HOME/.config/opencode/opencode.json"
link bin/dev "$HOME/.local/bin/dev"

# shellcheck disable=SC2016  # written to .zshrc as is
line='source "$HOME/.config/zsh/dev.zsh"'
if grep -qsF "$line" "$HOME/.zshrc"; then
  echo "  already in ~/.zshrc"
else
  echo "  add to ~/.zshrc: $line"
  [ "$dry" = 1 ] || printf '\n%s\n' "$line" >>"$HOME/.zshrc"
fi

echo "Done. Open a new terminal window and run: dev"
