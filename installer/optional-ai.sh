#!/usr/bin/env bash
set -euo pipefail

usage() {
    echo "Uso: $0 [--dry-run] [--with-codex] [--with-cursor] [--with-chatgpt]"
    echo 'Sem flags --with-*, pergunta em um terminal. Resposta padrão: não.'
}

dry_run=false
with_codex=false
with_cursor=false
with_chatgpt=false
interactive=false

for argument in "$@"; do
    case "$argument" in
        --dry-run) dry_run=true ;;
        --with-codex) with_codex=true ;;
        --with-cursor) with_cursor=true ;;
        --with-chatgpt) with_chatgpt=true ;;
        -h|--help) usage; exit 0 ;;
        *) usage >&2; echo "Opção desconhecida: $argument" >&2; exit 2 ;;
    esac
done

confirm() {
    local answer
    read -r -p "Instalar $1? [s/N] " answer &&
        [[ "$answer" =~ ^([sS]([iI][mM])?|[yY]([eE][sS])?)$ ]]
}

if ! "$with_codex" && ! "$with_cursor" && ! "$with_chatgpt" && [[ -t 0 ]]; then
    interactive=true
    if confirm 'Codex CLI'; then with_codex=true; fi
    if confirm 'Cursor'; then with_cursor=true; fi
    if confirm 'ChatGPT desktop com Codex'; then with_chatgpt=true; fi
fi

if ! "$with_codex" && ! "$with_cursor" && ! "$with_chatgpt"; then
    echo 'Nenhum aplicativo selecionado.'
    exit 0
fi

run() {
    if "$dry_run"; then
        printf 'Simulação:'
        printf ' %q' "$@"
        printf '\n'
    else
        "$@"
    fi
}

as_root() {
    if (( EUID == 0 )); then
        run "$@"
    elif "$interactive"; then
        run sudo "$@"
    else
        run sudo -n "$@"
    fi
}

install_linux_app() (
    local app=$1 package url arch deb_arch rpm_arch directory
    local -a installer
    local cursor_url=https://api2.cursor.sh/updates/download/golden
    local chatgpt_url=https://persistent.oaistatic.com/codex-app-prod/linux
    case "$(uname -m)" in
        x86_64) arch=x64; deb_arch=amd64; rpm_arch=x86_64 ;;
        aarch64|arm64) arch=arm64; deb_arch=arm64; rpm_arch=aarch64 ;;
        *) echo 'Arquitetura Linux não suportada.' >&2; exit 1 ;;
    esac

    # shellcheck source=/dev/null
    source /etc/os-release
    case " ${ID} ${ID_LIKE:-} " in
        *" ubuntu "*|*" debian "*)
            if [[ "$app" == cursor ]]; then
                package=cursor.deb
                url="$cursor_url/linux-$arch-deb/cursor/latest"
            else
                package="chatgpt_${deb_arch}.deb"
                url="$chatgpt_url/deb/latest/$package"
            fi
            installer=(apt-get install -y)
            ;;
        *" fedora "*)
            if [[ "$app" == cursor ]]; then
                package=cursor.rpm
                url="$cursor_url/linux-$arch-rpm/cursor/latest"
            else
                package="chatgpt.$rpm_arch.rpm"
                url="$chatgpt_url/rpm/latest/$package"
            fi
            installer=(dnf install -y)
            ;;
        *" arch "*|*" omarchy "*)
            if [[ "$app" == cursor ]]; then
                package=cursor.AppImage
                url="$cursor_url/linux-$arch/cursor/latest"
            elif "$interactive"; then
                package=install-arch.sh
                url="$chatgpt_url/$package"
            else
                if ! "$dry_run" && ! pacman-conf --repo-list | grep -Fx openai-chatgpt >/dev/null; then
                    echo 'Configure o repositório OpenAI pelo instalador oficial interativo e sincronize com sudo pacman -Syu: https://learn.chatgpt.com/docs/linux/linux-app' >&2
                    exit 1
                fi
                as_root pacman -S --needed --noconfirm openai-chatgpt/chatgpt-bin
                exit
            fi
            ;;
        *) echo "Distribuição Linux não suportada: $ID." >&2; exit 1 ;;
    esac

    directory='<temporario>'
    if ! "$dry_run"; then
        directory=$(mktemp -d)
        trap 'rm -rf -- "$directory"' EXIT
    fi
    run curl --proto '=https' -fsSL -o "$directory/$package" "$url"
    case "$package" in
        *.AppImage)
            run mkdir -p "$HOME/.local/bin"
            run install -m 0755 "$directory/$package" "$HOME/.local/bin/cursor"
            ;;
        install-arch.sh) as_root bash "$directory/$package" ;;
        *) as_root "${installer[@]}" "$directory/$package" ;;
    esac
)

install_desktop() {
    case "$(uname -s)" in
        Darwin) run brew install --cask "$1" ;;
        Linux) install_linux_app "$1" ;;
        *) echo 'Sistema não suportado. No Windows, use installer/optional-ai.ps1.' >&2; return 1 ;;
    esac
}

if "$with_codex"; then
    export PATH="$HOME/.local/bin:$PATH"
    run mise install node@lts
    run mise exec node@lts -- npm install --global @openai/codex
fi
if "$with_cursor"; then install_desktop cursor; fi
if "$with_chatgpt"; then install_desktop chatgpt; fi
