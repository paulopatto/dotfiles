# macOS

## mise e Stow

Configure o Homebrew no PATH e, se necessário, instale as ferramentas de
linha de comando da Apple com `xcode-select --install`. Na raiz do checkout,
rode o bootstrap e simule os links.

```sh
./installer/bootstrap-mise.sh
stow --simulate --verbose --restow mise opencode nvim
```

Após resolver conflitos, aplique os pacotes e instale as ferramentas.

```sh
stow --restow mise opencode nvim
mise install
```

## OpenCode e Neovim

Abra `mise exec -- opencode` e conecte o provedor com `/connect`. Abra
`mise exec -- nvim` para instalar os plugins e rode `:checkhealth` no editor.
[OpenCode](../ai/opencode.md) · [Neovim](../nvim/index.md)

## Docker opcional

Instale o Docker Desktop para Apple Silicon ou Intel conforme o Mac. Abra
o aplicativo em **Aplicativos** e aguarde o engine iniciar. No terminal,
valide com `docker compose version` e `docker run --rm hello-world`.
[Instalação do Docker Desktop para macOS](https://docs.docker.com/desktop/setup/install/mac-install/)

## 1Password opcional

Instale a CLI com `brew install --cask 1password-cli` e verifique com
`op --version`. No aplicativo, habilite a integração em **Settings →
Developer** e autorize `op signin`. Para Git via SSH, habilite o agente
e configure seu socket conforme o guia.
[Agente SSH](https://www.1password.dev/ssh/agent/)
