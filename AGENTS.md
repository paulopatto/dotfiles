# Instruções para agentes

Use o playbook do sistema em que os comandos serão executados. No Linux,
consulte `/etc/os-release`. No macOS, `uname -s` retorna `Darwin`. No Windows,
use `wsl --list --verbose` para identificar a distribuição e a versão do WSL.

| Sistema | Playbook |
| --- | --- |
| Omarchy / Arch Linux | [Omarchy](docs/agents/omarchy.md) |
| Ubuntu | [Ubuntu](docs/agents/ubuntu.md) |
| Fedora | [Fedora](docs/agents/fedora.md) |
| macOS | [macOS](docs/agents/macos.md) |
| Windows com Ubuntu no WSL 2 | [Windows](docs/agents/windows.md) |

## Configurar o ambiente

1. Confira o checkout e os pacotes solicitados em [README.md](README.md).
   Execute o bootstrap do playbook na raiz do repositório como o usuário
   que vai usar os dotfiles. O script solicita privilégios para os pacotes
   de sistema quando necessário.
2. Simule o Stow com `stow --simulate --verbose --restow mise opencode nvim`,
   ajustando os nomes conforme o escopo. Se houver conflitos, preserve os
   arquivos existentes e combine com o usuário como migrá-los. No Omarchy,
   confira especialmente os links e diretórios fornecidos pelo sistema.
3. Aplique os pacotes selecionados e execute `mise install` para instalar
   as ferramentas de [config.toml](mise/.config/mise/config.toml). Use
   `mise exec -- <comando>` em shells sem ativação interativa.
4. Instale Docker e 1Password quando solicitados. Deixe a autenticação nos
   aplicativos com o usuário. Mantenha tokens e chaves fora do checkout,
   dos logs e do histórico do shell.
5. Verifique as versões, os links e os serviços selecionados conforme o
   playbook. Informe conflitos e passos que dependem de login interativo.

URL raw da versão em `main`, disponível após a publicação nessa branch.

<https://raw.githubusercontent.com/paulopatto/dotfiles/main/AGENTS.md>
