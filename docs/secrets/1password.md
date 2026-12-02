# 1Password CLI e agente SSH

## Instalação

Execute na raiz dos dotfiles. Por padrão, os instaladores incluem a CLI e o aplicativo desktop.

| Sistema | Comando | Requisitos |
| --- | --- | --- |
| Omarchy / Arch Linux | `bash installer/1password_formula.bash` | `yay` ou `paru` para os pacotes ausentes no AUR |
| Ubuntu / Debian | `bash installer/1password_formula.bash` | APT, sudo, curl e GnuPG. O pacote desktop APT requer amd64. Em ARM64, rode com `--cli-only` e siga o [guia do desktop para ARM](https://support.1password.com/install-linux/#arm-or-other-distributions-targz). |
| Fedora | `bash installer/1password_formula.bash` | DNF e sudo |
| macOS | `bash installer/1password_formula.bash` | Homebrew no PATH |
| Windows nativo | `.\installer\1password\install.ps1` | PowerShell e WinGet |

Em máquinas sem interface gráfica, passe `--cli-only` no Bash ou `-CliOnly` no PowerShell. Confirme a instalação com `op --version`. No WSL, para usar a integração com o aplicativo do Windows, execute o instalador no PowerShell do host e chame `op.exe` no WSL. [Guia oficial da CLI](https://www.1password.dev/cli/get-started)

## Login e cofre da CLI

1. Entre na sua conta no aplicativo desktop e habilite **Settings → Developer → Integrate with 1Password CLI**. No Linux, habilite também a autenticação do sistema e tenha um agente PolKit ativo. No Windows, configure o Windows Hello.
2. Execute `op signin` e autorize no aplicativo. Com várias contas, selecione a conta que contém o cofre. Use `op vault list` para confirmar o acesso.
3. Crie um cofre dedicado, por exemplo `CLI`, e um item `Example API` com um campo oculto `token`. Adapte os nomes do exemplo ao seu cofre. Para automação sem interface gráfica, use uma conta de serviço com acesso restrito a esse cofre e forneça `OP_SERVICE_ACCOUNT_TOKEN` pelo gerenciador de segredos do ambiente. [Contas de serviço](https://www.1password.dev/service-accounts)

## Executar comandos com segredos

Crie um arquivo `.env.op` com referências.

```dotenv
EXAMPLE_API_TOKEN="op://CLI/Example API/token"
```

Use `op run -- <cmd>` para resolver as referências no ambiente do processo filho. O mesmo padrão funciona com tarefas do mise e dispensa segredos no `mise.toml` ou na configuração global aplicada pelos dotfiles.

```sh
op run --env-file=.env.op -- mise run exemplo
```

Substitua `exemplo` por uma tarefa que consuma `EXAMPLE_API_TOKEN`. Evite imprimir o ambiente ou executá-la com rastreamento de shell. [Referência de op run](https://developer.1password.com/docs/cli/reference/commands/run/)

## Gerar arquivos com templates

Para programas que leem um arquivo de configuração, use um template de texto como `token.txt.tpl` com a referência ao campo.

```text
{{ op://CLI/Example API/token }}
```

Gere o arquivo fora do repositório e remova-o após o uso. Execute em Bash ou Zsh.

```sh
(
  umask 077
  workdir=$(mktemp -d) || exit
  trap 'rm -rf -- "$workdir"' EXIT
  op inject -i token.txt.tpl -o "$workdir/token.txt" || exit
  meu-programa --token-file "$workdir/token.txt"
)
```

O arquivo gerado contém o segredo em texto puro. Versione somente o template. [Referência de op inject](https://developer.1password.com/docs/cli/reference/commands/inject/)

## Agente SSH

1. No aplicativo, crie um cofre `SSH` e gere ou importe chaves como itens da categoria **SSH Key**. Cadastre somente a chave pública no servidor ou provedor Git.
2. Habilite **Settings → Developer → Use the SSH agent**.
3. Em Linux e macOS, rode `stow --no-folding --restow onepassword` na raiz dos dotfiles para aplicar `~/.config/1Password/ssh/agent.toml`. Se já houver um arquivo local, preserve-o e incorpore a regra desejada. Se o aplicativo usar um `XDG_CONFIG_HOME` diferente, coloque o arquivo no caminho correspondente. No Windows, copie o [agent.toml](../../onepassword/.config/1Password/ssh/agent.toml) para `%LOCALAPPDATA%\1Password\config\ssh\agent.toml`.
4. A regra `[[ssh-keys]]` oferece as chaves do cofre `SSH`. Para limitar a um item, adicione `item = "Chave de trabalho"` na mesma regra. Use o nome do seu item e bloqueie e desbloqueie o aplicativo para recarregar. [Configuração do agente](https://www.1password.dev/ssh/agent/config)

No Linux, use o caminho abaixo em `~/.ssh/config`. Troque o host pelo seu destino.

```sshconfig
Host github.com
    IdentityAgent ~/.1password/agent.sock
```

No macOS, use `IdentityAgent "~/Library/Group Containers/2BUA8C4S2C.com.1password/t/agent.sock"`. No Windows, use o Microsoft OpenSSH e siga as instruções do aplicativo para liberar o pipe do agente caso o serviço `ssh-agent` do Windows esteja ativo. Para o WSL, consulte a integração dedicada. [Compatibilidade de clientes SSH](https://www.1password.dev/ssh/agent/compatibility)

Para listar as chaves públicas oferecidas, rode `SSH_AUTH_SOCK="$HOME/.1password/agent.sock" ssh-add -L` no Linux. No macOS, substitua o caminho do socket. No PowerShell, rode `ssh-add -L` com o Microsoft OpenSSH. Depois, teste a autenticação com `ssh -T git@github.com` se cadastrou a chave no GitHub e aprove a solicitação no aplicativo.

O pacote `onepassword` também é aplicado pelo `make link`. Os valores dos cofres e as chaves privadas ficam no 1Password. Para a alternativa autohospedada, consulte o [roadmap do Vaultwarden](vaultwarden.md).
