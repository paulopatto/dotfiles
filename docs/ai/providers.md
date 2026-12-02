# Provedores e apps de IA

| Ferramenta | Quando usar |
| --- | --- |
| OpenCode (base) | Para o fluxo padrão no terminal ou no Avante via ACP, com os presets OMO-Slim e escolha de provedor. |
| Codex CLI | Para trabalhar no repositório pelo terminal ou automatizar tarefas com `codex exec`. |
| Cursor | Para usar o agente do Cursor no editor e revisar alterações junto ao código. |
| ChatGPT desktop com Codex | Para conversas e trabalho com arquivos locais no ChatGPT ou tarefas de desenvolvimento no modo Codex. |

## OpenCode

Aplique os pacotes Stow `mise` e `opencode` e execute
`./installer/install-opencode.sh`. Abra o OpenCode e execute `/connect`.
Selecione **OpenCode Go** para autenticar com uma chave desse serviço ou
**OpenAI** para entrar com a conta ChatGPT pelo navegador.
[Instalação, presets e autenticação do OpenCode](opencode.md)

## Instalar os apps opcionais

Na raiz do repositório, execute o instalador sem flags para responder aos
prompts. Enter pula o aplicativo. As flags `--with-codex`, `--with-cursor`
e `--with-chatgpt` podem ser combinadas e selecionam somente os apps indicados,
sem perguntas. Com a entrada redirecionada e sem seleção, o instalador sai
sem instalar nada. Use `--dry-run` para visualizar os comandos.

Linux e macOS:

```bash
./installer/optional-ai.sh
./installer/optional-ai.sh --dry-run --with-codex --with-cursor --with-chatgpt
./installer/optional-ai.sh --with-codex
```

Windows, no PowerShell 7:

```powershell
.\installer\optional-ai.ps1
.\installer\optional-ai.ps1 --dry-run --with-codex --with-cursor --with-chatgpt
.\installer\optional-ai.ps1 --with-codex
```

- **Linux e macOS** — o Codex CLI requer mise e usa npm com o Node LTS
  gerenciado pelo mise. No macOS, os apps gráficos usam Homebrew. Consulte os
  [requisitos do ChatGPT para macOS](https://help.openai.com/en/articles/9275200-downloading-the-chatgpt-macos-app).
- **Ubuntu/Debian e Fedora** — os apps gráficos usam os pacotes oficiais DEB
  ou RPM. Em modo não interativo, a instalação requer root ou acesso via
  `sudo -n`.
- **Omarchy/Arch** — o Cursor usa o AppImage oficial em
  `~/.local/bin/cursor`. Para a primeira instalação do ChatGPT, rode o
  instalador interativo e selecione o app para configurar o repositório
  OpenAI e confirmar a atualização do sistema. A flag `--with-chatgpt`
  requer esse repositório já configurado e sincronizado com `sudo pacman -Syu`,
  além de acesso via root ou `sudo -n`.
  [Instalação oficial do ChatGPT no Linux](https://learn.chatgpt.com/docs/linux/linux-app)
- **Windows** — instale Node.js LTS com npm para o Codex CLI. Os apps
  gráficos usam WinGet, com o ChatGPT distribuído pela Microsoft Store.
  [Instalação oficial do ChatGPT no Windows](https://learn.chatgpt.com/docs/app/windows)

## Entrar no Codex CLI

No Linux ou macOS, execute `mise exec node@lts -- codex login`. No Windows,
execute `codex login` em um novo terminal. Entre com a conta ChatGPT no
navegador para usar o Codex pelo seu plano, sem chave de API da OpenAI.
Use `codex login status` para conferir a sessão, com o mesmo prefixo do mise
no Linux ou macOS. Depois, execute `codex` na pasta do projeto.
[Autenticação do Codex](https://learn.chatgpt.com/docs/auth)

## Entrar no Cursor

Abra o editor e siga o fluxo de login com sua conta Cursor. Use o Agent
para trabalhar com o contexto do projeto aberto.
[Primeiros passos no Cursor](https://cursor.com/docs/get-started/quickstart)

## Entrar no ChatGPT desktop

Abra o app e entre com sua conta ChatGPT. Selecione **Codex** e abra a pasta
do projeto para uma tarefa de desenvolvimento. Esse fluxo usa a conta
ChatGPT e dispensa uma chave de API.
[Primeiros passos no ChatGPT desktop](https://learn.chatgpt.com/docs/app)
