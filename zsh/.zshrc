# ============================================================
# POWERLEVEL10K - INSTANT PROMPT
# ============================================================

if [[ -r "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh" ]]; then
  source "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
fi


# ============================================================
# OH MY ZSH
# ============================================================

export ZSH="$HOME/.oh-my-zsh"

ZSH_THEME="powerlevel10k/powerlevel10k"


# ============================================================
# OH MY ZSH PLUGINS
# ============================================================

plugins=(
  git
  z
  command-not-found
  sudo
  zsh-autosuggestions
  zsh-syntax-highlighting
)


# ============================================================
# INITIALIZE OH MY ZSH
# ============================================================

source "$ZSH/oh-my-zsh.sh"


# ============================================================
# EDITOR
# ============================================================

export EDITOR='nvim'
export VISUAL='nvim'


# ============================================================
# LANGUAGE
# ============================================================

export LANG=en_US.UTF-8
export LC_ALL=en_US.UTF-8


# ============================================================
# PATH
# ============================================================

export PATH="$HOME/.local/bin:$PATH"


# ============================================================
# NVM
# ============================================================

export NVM_DIR="$HOME/.nvm"

if [ -s "$NVM_DIR/nvm.sh" ]; then
  source "$NVM_DIR/nvm.sh"
fi


# ============================================================
# TMUX ALIASES
# ============================================================

alias t='tmux'
alias ta='tmux attach -t'
alias tls='tmux ls'


# ============================================================
# CREAR SESIÓN TMUX
# ============================================================

tn() {
  if [[ -z "$1" ]]; then
    echo "Uso: tn <nombre>"
    return 1
  fi

  tmux new-session -s "$1"
}


# ============================================================
# ELIMINAR SESIÓN TMUX
# ============================================================

tkill() {
  if [[ -z "$1" ]]; then
    echo "Uso: tkill <nombre>"
    return 1
  fi

  tmux kill-session -t "$1"
}


# ============================================================
# LIMPIAR TODAS LAS SESIONES TMUX
# ============================================================

alias tmux-clean="tmux kill-server 2>/dev/null; rm -rf ~/.local/share/tmux/resurrect/* && echo 'sesiones de tmux eliminadas'"


# ============================================================
# GIT ALIASES
# ============================================================

alias gs='git status'
alias ga='git add'
alias gc='git commit'
alias gp='git push'
alias gl='git log --oneline --graph --decorate'
alias gd='git diff'
alias gco='git checkout'
alias gb='git branch'


# ============================================================
# LAZYGIT
# ============================================================

alias lz='lazygit'


# ============================================================
# DIRECTORIOS
# ============================================================

alias universidad='cd /home/geronimo/universidad'


# ============================================================
# POWERLEVEL10K
# ============================================================

[[ ! -f ~/.p10k.zsh ]] || source ~/.p10k.zsh
export PATH="$HOME/.local/bin:$PATH"
export PATH="$PATH:/snap/bin"
