# dotfiles

O mise gerencia runtimes e CLIs declarados em
[config.toml](mise/.config/mise/config.toml). O GNU Stow aplica configurações
por pacote via links simbólicos no diretório pessoal. O bootstrap instala o
Stow do sistema para criar os primeiros links. O mise instala também o
Stow 2.4.1 a partir do código-fonte oficial.

## Bootstrap

Com Git disponível, clone o repositório e entre no checkout.

```sh
git clone https://github.com/paulopatto/dotfiles.git
cd dotfiles
```

| Sistema | Pré-requisito | Comando na raiz | Playbook |
| --- | --- | --- | --- |
| Omarchy / Arch Linux | pacman | `./installer/bootstrap-mise.sh` | [Omarchy](docs/agents/omarchy.md) |
| Ubuntu | APT | `./installer/bootstrap-mise.sh` | [Ubuntu](docs/agents/ubuntu.md) |
| Fedora | DNF | `./installer/bootstrap-mise.sh` | [Fedora](docs/agents/fedora.md) |
| macOS | Homebrew no PATH | `./installer/bootstrap-mise.sh` | [macOS](docs/agents/macos.md) |
| Windows | Ubuntu no WSL 2 | `.\installer\bootstrap-mise.ps1` | [Windows](docs/agents/windows.md) |

No Windows, prepare o Ubuntu com `wsl --install -d Ubuntu` no PowerShell e
abra a distribuição para configurar o usuário Linux. Para um checkout no
sistema de arquivos do WSL, rode `./installer/bootstrap-mise.sh` no Ubuntu.
Para um checkout do Windows com finais de linha LF, o script PowerShell
executa o bootstrap dentro do WSL.

## Aplicar pacotes manualmente

Em um shell Bash ou Zsh, inclua `~/.local/bin` no PATH para detectar o mise
instalado pelo bootstrap em Ubuntu e Fedora.

```sh
export PATH="$HOME/.local/bin:$PATH"
```

Na raiz do checkout, faça uma simulação dos pacotes desejados antes de criar
os links. Resolva conflitos preservando os arquivos existentes.

```sh
stow --simulate --verbose --restow mise opencode nvim
```

Execute a linha correspondente a cada pacote que quiser aplicar.

```sh
stow --restow mise
stow --restow git
stow --restow mcphub
stow --restow nvim
stow --restow opencode
stow --restow tmux
stow --restow vscode
stow --restow zsh
```

`make link` aplica todos os pacotes listados acima. Depois de aplicar o
pacote `mise`, instale as ferramentas e confira as versões.

```sh
mise install
mise exec -- opencode --version
mise exec -- nvim --version
```

O pacote `zsh` ativa o mise ao carregar a configuração. No Bash, use
`eval "$(mise activate bash)"` na sessão ou no arquivo de inicialização.

## Opcionais

- **Docker** para containers. Use o roteiro do sistema para configurar
  Docker Engine rootless no Linux ou Docker Desktop no macOS e Windows.
  O instalador do repositório está no [PR de Docker](https://github.com/paulopatto/dotfiles/pull/115).
- **1Password** para segredos e autenticação SSH. Use a CLI e, para o agente
  SSH, habilite a integração no aplicativo desktop. O instalador e o pacote
  Stow estão no [PR de 1Password](https://github.com/paulopatto/dotfiles/pull/114).
- **Codex, Cursor e ChatGPT** podem ser instalados conforme a necessidade.
  O roteiro de instalação sob demanda está no [PR de apps de IA](https://github.com/paulopatto/dotfiles/pull/116).

## Documentação

- [Instruções para agentes](AGENTS.md)
- [OpenCode e OMO-Slim](docs/ai/opencode.md)
- [Neovim com LazyVim, Avante e DAP](docs/nvim/index.md)
- [Documentação no repositório](docs/Home.md)
- [GitHub Pages](https://paulopatto.github.io/dotfiles/) após a publicação do site
