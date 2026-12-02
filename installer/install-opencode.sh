#!/usr/bin/env bash
set -euo pipefail

export PATH="$HOME/.local/bin:$PATH"

# Use the version declared in the global mise config linked by Stow.
mise install node opencode
mise exec -- opencode --version
