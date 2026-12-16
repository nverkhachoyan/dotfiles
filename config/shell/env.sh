# shellcheck shell=sh

export XDG_CONFIG_HOME="${XDG_CONFIG_HOME:-$HOME/.config}"
export XDG_CACHE_HOME="${XDG_CACHE_HOME:-$HOME/.cache}"
export XDG_DATA_HOME="${XDG_DATA_HOME:-$HOME/.local/share}"
export XDG_STATE_HOME="${XDG_STATE_HOME:-$HOME/.local/state}"

export EDITOR="${EDITOR:-nvim}"
export VISUAL="${VISUAL:-nvim}"
export HOMEBREW_NO_ENV_HINTS=1

export AWS_CONFIG_FILE="${AWS_CONFIG_FILE:-$XDG_CONFIG_HOME/aws/config}"
export AWS_SHARED_CREDENTIALS_FILE="${AWS_SHARED_CREDENTIALS_FILE:-$XDG_CONFIG_HOME/aws/credentials}"
export DOCKER_CONFIG="${DOCKER_CONFIG:-$XDG_CONFIG_HOME/docker}"
export KUBECONFIG="${KUBECONFIG:-$XDG_CONFIG_HOME/kube/config}"
export MODAL_CONFIG_PATH="${MODAL_CONFIG_PATH:-$XDG_CONFIG_HOME/modal/config.toml}"
export CODEX_HOME="${CODEX_HOME:-$XDG_CONFIG_HOME/codex}"
export NODE_REPL_HISTORY="$XDG_DATA_HOME/node_history"
export DOTNET_CLI_HOME="$XDG_DATA_HOME/dotnet"
export GOPATH="$HOME/Dev/go"
export CARGO_HOME="$XDG_DATA_HOME/cargo"
export RUSTUP_HOME="${RUSTUP_HOME:-$XDG_DATA_HOME/rustup}"
export BUN_INSTALL="${BUN_INSTALL:-$HOME/.bun}"

# Put a directory first in PATH, unless it's missing or already there.
path_prepend() {
  [ -d "$1" ] || return 0

  case ":$PATH:" in
    *":$1:"*)
      ;;
    *)
      PATH="$1:$PATH"
      ;;
  esac
}

DOTFILES_OS=""
case "$(uname -s 2>/dev/null || printf unknown)" in
  Darwin)
    DOTFILES_OS="darwin"
    ;;
  Linux)
    DOTFILES_OS="linux"
    ;;
esac
export DOTFILES_OS

if [ -n "$DOTFILES_OS" ] && [ -f "$XDG_CONFIG_HOME/shell/env.d/$DOTFILES_OS.sh" ]; then
  # shellcheck source=/dev/null
  . "$XDG_CONFIG_HOME/shell/env.d/$DOTFILES_OS.sh"
fi

# Lowest priority first, so user tools win over Homebrew and the system.
path_prepend "/usr/local/sbin"
path_prepend "/usr/local/bin"

# Split by hand: zsh doesn't split an unquoted $DOTFILES_PLATFORM_PATHS on IFS.
platform_paths="${DOTFILES_PLATFORM_PATHS:-}"
while [ -n "$platform_paths" ]; do
  path_prepend "${platform_paths%%:*}"
  case "$platform_paths" in
    *:*) platform_paths="${platform_paths#*:}" ;;
    *) platform_paths="" ;;
  esac
done
unset platform_paths

path_prepend "$HOME/.config/emacs/bin"
path_prepend "$HOME/.lmstudio/bin"
path_prepend "$HOME/.opencode/bin"
path_prepend "$HOME/.photon/bin"
path_prepend "$BUN_INSTALL/bin"
path_prepend "$GOPATH/bin"
path_prepend "${PNPM_HOME:+$PNPM_HOME/bin}"
path_prepend "$CARGO_HOME/bin"
path_prepend "$HOME/bin"
path_prepend "$HOME/.local/bin"
# Last, because installers drop their own node and uv into ~/.local/bin.
path_prepend "$XDG_DATA_HOME/mise/shims"

export PATH
unset -f path_prepend
