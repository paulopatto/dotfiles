#!/usr/bin/env bash
set -euo pipefail

as_root() {
    if (( EUID == 0 )); then
        "$@"
    else
        sudo "$@"
    fi
}

case "$(uname -s)" in
    Darwin)
        if ! command -v brew >/dev/null; then
            echo "Instale o Homebrew e habilite brew no PATH." >&2
            exit 1
        fi
        brew install mise stow git make
        ;;
    Linux)
        # shellcheck source=/dev/null
        source /etc/os-release
        case " ${ID} ${ID_LIKE:-} " in
            *" arch "*|*" omarchy "*)
                as_root pacman -S --needed --noconfirm mise stow base-devel ca-certificates curl git libyaml
                ;;
            *" ubuntu "*|*" debian "*)
                as_root apt-get update
                as_root apt-get install -y stow ca-certificates curl git build-essential libffi-dev libssl-dev libyaml-dev zlib1g-dev
                ;;
            *" fedora "*)
                as_root dnf install -y stow ca-certificates curl git gcc gcc-c++ make libffi-devel openssl-devel libyaml-devel zlib-devel
                ;;
            *)
                echo "Distribuição Linux não suportada: ${ID}." >&2
                exit 1
                ;;
        esac
        if ! command -v mise >/dev/null && [[ ! -x "$HOME/.local/bin/mise" ]]; then
            curl -fsSL https://mise.run | sh
        fi
        ;;
    *)
        echo "Sistema não suportado. No Windows, use installer/bootstrap-mise.ps1." >&2
        exit 1
        ;;
esac

export PATH="$HOME/.local/bin:$PATH"
mkdir -p "$HOME/.config"
mise --version
stow --version
