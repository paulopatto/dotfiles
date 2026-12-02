# dotfiles

O GNU Stow aplica as configurações de cada aplicativo ao diretório pessoal por
links simbólicos. O mise instala as versões globais de runtimes e CLIs definidas
em `mise/.config/mise/config.toml`. O bootstrap instala uma cópia do Stow pelo
gerenciador de pacotes do sistema para criar os links iniciais. O mise instala
a versão 2.4.1 a partir do código-fonte oficial.

## Bootstrap

Execute a partir da raiz do repositório. O bootstrap instala mise, GNU Stow,
Git e ferramentas básicas de build.

| Sistema | Instalação | Comando |
| --- | --- | --- |
| Omarchy / Arch Linux | pacman | `./installer/bootstrap-mise.sh` |
| Ubuntu | apt e instalador oficial do mise | `./installer/bootstrap-mise.sh` |
| Fedora | dnf e instalador oficial do mise | `./installer/bootstrap-mise.sh` |
| macOS | Homebrew já configurado no PATH | `./installer/bootstrap-mise.sh` |
| Windows | PowerShell com Ubuntu no WSL | `.\installer\bootstrap-mise.ps1` |

No Windows, prepare o Ubuntu com `wsl --install -d Ubuntu` e abra a
distribuição para configurar o usuário Linux. Use um checkout com finais de
linha LF, de preferência no sistema de arquivos do WSL. Aplique os links e
execute o mise no shell Linux.

## Aplicar configurações e instalar ferramentas

No Bash ou Zsh, habilite o diretório usado pelo instalador do mise em
Ubuntu e Fedora:

```sh
export PATH="$HOME/.local/bin:$PATH"
```

Na raiz do repositório, `make link` aplica todos os pacotes do Makefile.
Para aplicar um pacote individualmente, execute o comando correspondente:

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

Depois de aplicar o pacote `mise`, instale as ferramentas declaradas:

```sh
mise install
```

O pacote `zsh` ativa o mise quando o Zsh carrega sua configuração. No Bash,
rode `eval "$(mise activate bash)"` ou inclua o comando na configuração do
shell.

Veja o [guia do OpenCode](docs/ai/opencode.md) para conectar os provedores e
alternar os presets do OMO-Slim.

## Segredos

- [1Password CLI e agente SSH](docs/secrets/1password.md)
- [Roadmap de segredos com Vaultwarden e rbw](docs/secrets/vaultwarden.md)
