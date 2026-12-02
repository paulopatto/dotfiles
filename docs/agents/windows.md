# Windows com Ubuntu no WSL 2

## mise e Stow

No PowerShell, instale a distribuição e confirme que ela usa WSL 2.

```powershell
wsl --install -d Ubuntu
wsl --list --verbose
```

Abra o Ubuntu, conclua a criação do usuário e prefira clonar o repositório
no sistema de arquivos Linux. Na raiz do checkout, execute no Ubuntu.

```sh
./installer/bootstrap-mise.sh
export PATH="$HOME/.local/bin:$PATH"
stow --simulate --verbose --restow mise opencode nvim
```

Para um checkout no Windows com arquivos LF, o bootstrap também pode ser
executado pelo PowerShell com `.\installer\bootstrap-mise.ps1`. Continue
no Ubuntu e, após resolver conflitos, aplique os links ao diretório pessoal
Linux.

```sh
stow --restow mise opencode nvim
mise install
```

## OpenCode e Neovim

No Ubuntu, abra `mise exec -- opencode` e use `/connect` para autenticar
o provedor. Abra `mise exec -- nvim` para instalar os plugins e execute
`:checkhealth` no editor. [OpenCode](../ai/opencode.md) ·
[Neovim](../nvim/index.md)

## Docker opcional

Instale o Docker Desktop no Windows, habilite o backend WSL 2 e ative a
integração para Ubuntu em **Settings → Resources → WSL Integration**.
No Ubuntu, rode `docker compose version` e `docker run --rm hello-world`.
[Docker Desktop com WSL 2](https://docs.docker.com/desktop/features/wsl/)

## 1Password opcional

Instale o aplicativo e a CLI no Windows. Habilite a integração da CLI em
**Settings → Developer** e verifique `op --version` no PowerShell.
Para usar a CLI do Windows no Ubuntu, verifique se `op.exe --version`
funciona pelo WSL. Para autenticar Git via SSH, habilite o agente no Windows
e siga o guia de integração com WSL.
[Instalação da CLI](https://www.1password.dev/cli/get-started) ·
[Integração SSH com WSL](https://www.1password.dev/ssh/integrations/wsl)
