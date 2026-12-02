#!/usr/bin/env bash
set -eu

repo_dir=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd -P)
if [[ ! -x $repo_dir/.githooks/commit-msg ]]; then
    printf 'git-hooks: The commit-msg hook must be executable.\n' >&2
    exit 1
fi

git -C "$repo_dir" config --local --replace-all core.hooksPath .githooks
printf 'Git hooks path set to .githooks.\n'
