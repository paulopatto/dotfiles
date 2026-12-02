#!/usr/bin/env bash
set -euo pipefail

fixture="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/compose.yaml"
compose=(docker compose -p "dotfiles-docker-smoke-$$-$RANDOM" -f "$fixture")

docker run --rm hello-world
"${compose[@]}" config -q

cleanup() {
  local status=$?
  "${compose[@]}" down || { (( status != 0 )) || status=1; }
  exit "$status"
}
trap cleanup EXIT

"${compose[@]}" up --abort-on-container-exit --exit-code-from hello
