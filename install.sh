#!/usr/bin/env bash
# Installs heat-guard into ~/.local/bin
set -euo pipefail
HERE="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
mkdir -p "$HOME/.local/bin"
install -m 755 "$HERE/heat-guard" "$HOME/.local/bin/heat-guard"
echo "Installed: $HOME/.local/bin/heat-guard"
case ":$PATH:" in
  *":$HOME/.local/bin:"*) ;;
  *) echo "NOTE: ~/.local/bin is not in your PATH yet. Log out and back in, or run: source ~/.profile";;
esac
