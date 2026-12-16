#!/usr/bin/env bash

# Makes Caps Lock act as Control. hidutil's mapping is lost on restart, so a
# launch agent sets it again at every login.

set -euo pipefail

repo_root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

# shellcheck source=scripts/lib/os.sh
source "$repo_root/scripts/lib/os.sh"

require_os darwin

label="local.caps-lock-to-control"
agent="$HOME/Library/LaunchAgents/$label.plist"
domain="gui/$(id -u)"

mkdir -p "$HOME/Library/LaunchAgents"
install -m 644 "$repo_root/profiles/darwin/launch-agents/$label.plist" "$agent"

# An agent that is already loaded has to go before it can be loaded again.
launchctl bootout "$domain/$label" 2>/dev/null || true
launchctl bootstrap "$domain" "$agent"
