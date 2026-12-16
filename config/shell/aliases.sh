# shellcheck shell=bash

alias nv='nvim'
alias gst='git status'
alias gcm='git commit -m'
alias ga='git add'
alias gaa='git add --all'
alias gfp='git fetch && git pull'
alias dc='docker compose'
alias dps='docker ps --format "table {{.ID}}\t{{.Names}}\t{{.Status}}\t{{.Ports}}"'
if command -v op >/dev/null 2>&1; then
  alias aws='op plugin run -- aws'
fi
alias dev='cd ~/Dev/'
alias ..='cd ..'
alias ...='cd ../..'
alias mkdir='mkdir -p'
alias reload='exec "$SHELL" -l'
alias t='tmux'

# Terminals only: agents and scripts that load this file need the real ls and cat.
if [ -t 1 ] && command -v eza >/dev/null 2>&1; then
  alias ls='eza --sort=type --icons --hyperlink --time-style relative --no-user --no-permissions'
  alias ll='eza -lah --sort=type --icons --hyperlink --time-style relative'
  alias la='ls -A'
  alias l='ls'
fi

if [ -t 1 ] && command -v bat >/dev/null 2>&1; then
  alias cat='bat'
fi

# An SSH shell has no WAYLAND_DISPLAY, so fall back to the Plasma session's socket.
if command -v kscreen-doctor >/dev/null 2>&1; then
  alias screenoff='WAYLAND_DISPLAY="${WAYLAND_DISPLAY:-wayland-1}" QT_QPA_PLATFORM=wayland kscreen-doctor --dpms off'
  alias screenon='WAYLAND_DISPLAY="${WAYLAND_DISPLAY:-wayland-1}" QT_QPA_PLATFORM=wayland kscreen-doctor --dpms on'
fi
