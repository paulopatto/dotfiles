#!/usr/bin/env bash
set -euo pipefail

tests=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)
repo=$(cd -- "$tests/../.." && pwd)
suite=${1:-all}
case "$suite" in
  all|lazy|dap|acp) ;;
  *) echo "Usage: $0 [all|lazy|dap|acp]" >&2; exit 2 ;;
esac

work=$(mktemp -d)
trap 'rm -rf -- "$work"' EXIT
mkdir -p "$work/config"
cp -R "$repo/nvim/.config/nvim" "$work/config/"
cp -R "$tests/fixtures" "$work/project"

if [[ $suite == all || $suite == dap ]]; then
  # RubyGems can resolve user gems relative to the original XDG data directory.
  gem_path="$(ruby -rrubygems -e 'print Gem.path.join(File::PATH_SEPARATOR)')"
  export GEM_PATH="$gem_path"
fi

# Avante's child process must still use the caller's OpenCode configuration.
export DOTFILES_OPENCODE_CONFIG_HOME=${XDG_CONFIG_HOME:-$HOME/.config}
export DOTFILES_OPENCODE_DATA_HOME=${XDG_DATA_HOME:-$HOME/.local/share}
export DOTFILES_OPENCODE_STATE_HOME=${XDG_STATE_HOME:-$HOME/.local/state}
export DOTFILES_OPENCODE_CACHE_HOME=${XDG_CACHE_HOME:-$HOME/.cache}
export XDG_CONFIG_HOME="$work/config"
export XDG_DATA_HOME=${NVIM_SMOKE_DATA_HOME:-$work/data}
export XDG_STATE_HOME="$work/state"
export XDG_CACHE_HOME="$work/cache"
export DOTFILES_NVIM_TESTS="$tests"
export DOTFILES_NVIM_PROJECT="$work/project"
unset NVIM_APPNAME

run() {
  local label=$1 limit=$2
  shift 2
  local status=0
  timeout "$limit" "$@" || status=$?
  printf '\n%s exit=%s\n' "$label" "$status"
  return "$status"
}

driver='+lua local ok, err = xpcall(dofile, debug.traceback, vim.env.DOTFILES_NVIM_TESTS .. "/" .. vim.env.NVIM_SMOKE_SCRIPT .. ".lua"); if not ok then io.stderr:write(err .. "\n"); vim.cmd("cquit") end'

cd "$work/project"
if [[ $suite == all || $suite == lazy ]]; then
  NVIM_SMOKE_SCRIPT=lazy run "Lazy sync" 600 nvim --headless "$driver" '+Lazy! sync' '+qa!'
fi
if [[ $suite == all || $suite == dap ]]; then
  export NVIM_SMOKE_SCRIPT=dap
  for language in python javascript typescript ruby; do
    DAP_LANG=$language run "DAP $language" 90 nvim --headless "$driver" '+qa!'
  done
  cd "$work/project/java"
  # Preserve the caller's mise configuration while Neovim uses isolated XDG paths.
  # shellcheck disable=SC2016
  run "DAP Java" 300 env XDG_CONFIG_HOME="$DOTFILES_OPENCODE_CONFIG_HOME" \
    mise exec java@25 maven -- bash -c '
      mvn -q -DskipTests compile &&
      XDG_CONFIG_HOME="$1" DAP_LANG=java nvim --headless "$2" "+qa!"
    ' bash "$XDG_CONFIG_HOME" "$driver"
  cd "$work/project"
fi
if [[ $suite == all || $suite == acp ]]; then
  NVIM_SMOKE_SCRIPT=acp run "Avante ACP" 210 nvim --headless "$driver" '+qa!'
fi
