#!/usr/bin/env bash
# Removes the heat-guard command from ~/.local/bin
set -euo pipefail
rm -f "$HOME/.local/bin/heat-guard"
echo "Removed: $HOME/.local/bin/heat-guard"
