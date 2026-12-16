# shellcheck shell=sh

export PNPM_HOME="${PNPM_HOME:-$HOME/Library/pnpm}"

DOTFILES_PLATFORM_PATHS="/Applications/Xcode.app/Contents/Developer/Toolchains/XcodeDefault.xctoolchain/usr/bin"
for brew_prefix in /opt/homebrew /usr/local; do
  if [ -d "$brew_prefix/bin" ]; then
    # python3/libexec/bin has the plain `python` that mise needs for pipx tools.
    DOTFILES_PLATFORM_PATHS="$brew_prefix/opt/python3/libexec/bin:$brew_prefix/sbin:$brew_prefix/bin:$DOTFILES_PLATFORM_PATHS"
  fi
done
export DOTFILES_PLATFORM_PATHS
