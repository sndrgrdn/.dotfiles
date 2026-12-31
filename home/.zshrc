export VISUAL="cursor"
export EDITOR="cursor"
export HOMEBREW_PREFIX="/opt/homebrew"
export BUN_INSTALL="$HOME/.bun"
export PNPM_HOME="$HOME/.pnpm"

typeset -U path
path=(
  "$HOME/.local/bin"
  "$BUN_INSTALL/bin"
  "$PNPM_HOME"
  "/opt/homebrew/bin"
  "/opt/homebrew/sbin"
  $path
)

HISTFILE="$HOME/.zsh_history"
HISTSIZE=50000
SAVEHIST=50000
setopt AUTO_CD APPEND_HISTORY SHARE_HISTORY HIST_IGNORE_ALL_DUPS HIST_IGNORE_SPACE HIST_REDUCE_BLANKS

autoload -Uz compinit
compinit -C
zstyle ':completion:*' matcher-list 'm:{a-z}={A-Za-z}'

[[ -f "$HOME/.orbstack/shell/init.zsh" ]] && source "$HOME/.orbstack/shell/init.zsh" 2>/dev/null

if [[ -x "$HOME/.local/bin/mise" ]]; then
  eval "$("$HOME/.local/bin/mise" activate zsh)"
elif command -v mise >/dev/null 2>&1; then
  eval "$(mise activate zsh)"
fi

command -v starship >/dev/null 2>&1 && eval "$(starship init zsh)"
command -v zoxide >/dev/null 2>&1 && eval "$(zoxide init zsh)"
command -v fzf >/dev/null 2>&1 && source <(fzf --zsh)

zd() {
  if [[ $# -eq 0 ]]; then
    builtin cd ~
  elif [[ -d "$1" ]]; then
    builtin cd "$1"
  else
    z "$@" && printf "\U000F17A9 %s\n" "$PWD" || echo "Error: Directory not found"
  fi
}

c() {
  if [[ $# -eq 0 ]]; then
    cursor .
  else
    cursor "$@"
  fi
}

dot() {
  if [[ $# -eq 0 ]]; then
    mise -C "$HOME/.dotfiles" tasks
  else
    mise -C "$HOME/.dotfiles" run "$@"
  fi
}

alias ls='eza -lh --group-directories-first --icons=auto'
alias lsa='ls -a'
alias lt='eza --tree --level=2 --long --icons --git'
alias lta='lt -a'
alias cd='zd'

alias ..='cd ..'
alias ...='cd ../..'
alias ....='cd ../../..'
alias nproc='sysctl -n hw.ncpu'
alias q='exit'
alias tailf='tail -f'
alias top='btop'
alias df='df -h'
alias du='du -h'
alias cp='cp -iv'
alias mv='mv -iv'
alias grep='grep --color=auto --exclude-dir={.bzr,CVS,.git,.hg,.svn,.idea,.tox}'

alias r='rails'
alias rc='rails console'
alias rr='rails routes'

alias b='bundle'
alias ba='bundle add'
alias bi='bundle install'
alias bu='bundle update'
alias be='bundle exec'

alias g='git'
alias gs='git st'
alias oc='opencode'
alias ccx='claude --dangerously-skip-permissions'
alias reload='exec zsh'
alias p='clear && pi'
alias mup='MISE_MINIMUM_RELEASE_AGE=0 mise up'

[[ -f "/opt/homebrew/share/zsh-autosuggestions/zsh-autosuggestions.zsh" ]] && source "/opt/homebrew/share/zsh-autosuggestions/zsh-autosuggestions.zsh"
[[ -f "/opt/homebrew/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh" ]] && source "/opt/homebrew/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh"
