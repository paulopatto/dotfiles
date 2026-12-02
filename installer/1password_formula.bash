#!/usr/bin/env bash
# O bootstrap chama esta função após carregar a fórmula com source.
install_1password() {
  bash "${BASH_SOURCE[0]}" "$@" || exit $?
}

if [[ ${BASH_SOURCE[0]} != "$0" ]]; then
  return
fi

set -euo pipefail

download_base=https://downloads.1password.com/linux
signing_key="$download_base/keys/1password.asc"

install_arch() {
  local helper package
  local -a missing=()
  for package in "$@"; do
    if ! pacman -Q "$package" >/dev/null 2>&1; then
      missing+=("$package")
    fi
  done
  if (( ${#missing[@]} == 0 )); then
    return
  fi

  if command -v yay >/dev/null; then
    helper=yay
  elif command -v paru >/dev/null; then
    helper=paru
  else
    echo 'Instale yay ou paru para acessar os pacotes do AUR.' >&2
    return 1
  fi

  curl -fsSL "$signing_key" | gpg --import
  "$helper" -S --needed "${missing[@]}"
}

install_apt() {
  local arch=$1 keyring policy signature_keyring
  shift
  keyring=/usr/share/keyrings/1password-archive-keyring.gpg
  policy=/etc/debsig/policies/AC2D62742012EA22
  signature_keyring=/usr/share/debsig/keyrings/AC2D62742012EA22

  curl -fsSL "$signing_key" | gpg --batch --dearmor | sudo tee "$keyring" >/dev/null
  sudo mkdir -p "$policy" "$signature_keyring"
  curl -fsSL "$download_base/debian/debsig/1password.pol" | sudo tee "$policy/1password.pol" >/dev/null
  sudo install -m 0644 "$keyring" "$signature_keyring/debsig.gpg"
  printf 'deb [arch=%s signed-by=%s] %s/debian/%s stable main\n' \
    "$arch" "$keyring" "$download_base" "$arch" | sudo tee /etc/apt/sources.list.d/1password.list >/dev/null

  sudo apt-get update
  sudo apt-get install -y "$@"
}

install_fedora() {
  sudo rpm --import "$signing_key"
  sudo tee /etc/yum.repos.d/1password.repo >/dev/null <<'REPO'
[1password]
name=1Password Stable Channel
baseurl=https://downloads.1password.com/linux/rpm/stable/$basearch
enabled=1
gpgcheck=1
repo_gpgcheck=1
gpgkey=https://downloads.1password.com/linux/keys/1password.asc
REPO
  sudo dnf install -y "$@"
}

packages=(1password-cli)
case "${1:-}" in
  '') packages+=(1password) ;;
  --cli-only) ;;
  *) echo "Uso: $0 [--cli-only]" >&2; exit 2 ;;
esac
if (( $# > 1 )); then
  echo "Uso: $0 [--cli-only]" >&2
  exit 2
fi

case "$(uname -s)" in
  Darwin) brew install --cask "${packages[@]}" ;;
  Linux)
    if command -v pacman >/dev/null; then
      install_arch "${packages[@]}"
    elif command -v dnf >/dev/null; then
      install_fedora "${packages[@]}"
    elif command -v apt-get >/dev/null; then
      arch=$(dpkg --print-architecture)
      if [[ $arch != amd64 && ${#packages[@]} -gt 1 ]]; then
        echo 'O pacote desktop APT requer amd64. Use --cli-only e consulte https://support.1password.com/install-linux/#arm-or-other-distributions-targz para o desktop.' >&2
        exit 1
      fi
      install_apt "$arch" "${packages[@]}"
    else
      echo 'Distribuição Linux não suportada.' >&2
      exit 1
    fi
    ;;
  *) echo 'No Windows, execute installer/1password/install.ps1 no PowerShell.' >&2; exit 1 ;;
esac

op --version
