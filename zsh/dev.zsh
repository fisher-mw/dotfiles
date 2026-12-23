# Loaded from ~/.zshrc. Your shell settings for this setup.
typeset -U path
path=("$HOME/.local/bin" $path)

# Homebrew keeps Java out of the way by default. The Java tools need it.
[[ -d /opt/homebrew/opt/openjdk/bin ]] && path=(/opt/homebrew/opt/openjdk/bin $path)

export EDITOR=nvim
export VISUAL=nvim
alias v=nvim
alias lg=lazygit

# Ctrl-r searches history, Ctrl-t finds files. `z name` jumps to a folder.
if [[ -o interactive ]]; then
  (( $+commands[fzf] )) && source <(fzf --zsh)
  (( $+commands[zoxide] )) && eval "$(zoxide init zsh)"
fi
