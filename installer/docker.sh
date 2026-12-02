#!/usr/bin/env bash
set -euo pipefail

install_ubuntu() {
  sudo apt-get update
  sudo apt-get install -y ca-certificates curl
  sudo install -d -m 0755 /etc/apt/keyrings
  sudo curl -fsSL https://download.docker.com/linux/ubuntu/gpg -o /etc/apt/keyrings/docker.asc
  sudo chmod a+r /etc/apt/keyrings/docker.asc
  sudo tee /etc/apt/sources.list.d/docker.sources >/dev/null <<REPO
Types: deb
URIs: https://download.docker.com/linux/ubuntu
Suites: ${UBUNTU_CODENAME:-${VERSION_CODENAME:?}}
Components: stable
Architectures: $(dpkg --print-architecture)
Signed-By: /etc/apt/keyrings/docker.asc
REPO
  sudo apt-get update
  sudo apt-get install -y docker-ce docker-ce-cli containerd.io docker-compose-plugin \
    docker-buildx-plugin docker-ce-rootless-extras uidmap dbus-user-session
}

install_fedora() {
  if [[ ! -f /etc/yum.repos.d/docker-ce.repo ]]; then
    sudo dnf config-manager addrepo --from-repofile=https://download.docker.com/linux/fedora/docker-ce.repo
  fi
  sudo dnf install -y docker-ce docker-ce-cli containerd.io docker-compose-plugin \
    docker-buildx-plugin docker-ce-rootless-extras shadow-utils dbus-daemon slirp4netns fuse-overlayfs
}

install_arch() {
  local helper
  if ! pacman -Q docker-rootless-extras >/dev/null 2>&1; then
    if command -v yay >/dev/null; then
      helper=yay
    elif command -v paru >/dev/null; then
      helper=paru
    else
      echo 'Instale yay ou paru para obter docker-rootless-extras do AUR.' >&2
      return 1
    fi
  fi

  sudo pacman -S --needed docker docker-compose docker-buildx
  if [[ -n ${helper:-} ]]; then
    "$helper" -S --needed docker-rootless-extras
  fi
}

case "$(uname -s)" in
  Darwin)
    brew install --cask docker-desktop
    echo 'Abra o Docker Desktop para concluir a configuração.'
    ;;
  Linux)
    if (( EUID == 0 )); then
      echo 'Execute como usuário normal. O instalador usa sudo para instalar pacotes.' >&2
      exit 1
    fi
    # shellcheck disable=SC1091
    source /etc/os-release
    case "$ID" in
      arch|omarchy) install_arch ;;
      ubuntu) install_ubuntu ;;
      fedora) install_fedora ;;
      *) echo "Distribuição Linux não suportada: $ID" >&2; exit 1 ;;
    esac
    echo 'Configure a sessão rootless seguindo docs/docker.md.'
    ;;
  MINGW*|MSYS*|CYGWIN*)
    winget.exe install --exact --id Docker.DockerDesktop --source winget
    echo 'Abra o Docker Desktop no menu Iniciar para concluir a configuração.'
    ;;
  *)
    echo "Sistema não suportado: $(uname -s)" >&2
    exit 1
    ;;
esac
