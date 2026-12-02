# Omarchy / Arch Linux

## mise e Stow

O bootstrap usa `pacman` para instalar mise, Stow, Git e dependências
de build. Confira as configurações do Omarchy antes de aplicar os links,
especialmente os de Neovim e Zsh.

Na raiz do checkout, simule os links e resolva conflitos antes de executar
`stow --restow`.

```sh
./installer/bootstrap-mise.sh
export PATH="$HOME/.local/bin:$PATH"
stow --simulate --verbose --restow mise opencode nvim
```

```sh
stow --restow mise opencode nvim
mise install
```

## OpenCode e Neovim

Execute `mise exec -- opencode` e use `/connect` para autenticar o provedor.
Abra `mise exec -- nvim` para a primeira instalação de plugins e rode
`:checkhealth` no editor. Consulte os guias de [OpenCode](../ai/opencode.md)
e [Neovim](../nvim/index.md).

## Docker opcional

Instale Docker Engine, Compose e Buildx pelos repositórios do Arch.

```sh
sudo pacman -S --needed docker docker-compose docker-buildx
```

Para rootless, instale `docker-rootless-extras` do AUR e confira os
mapeamentos de UID e GID subordinados. Ative o socket e selecione o contexto
como seu usuário. Crie o contexto somente se ele estiver ausente.

```sh
systemctl --user enable --now docker.socket
docker context create rootless --docker "host=unix://${XDG_RUNTIME_DIR}/docker.sock"
docker context use rootless
```

[Pacote rootless no AUR](https://aur.archlinux.org/packages/docker-rootless-extras)

Confira o contexto ativo com `docker context show` e a opção `rootless`
com `docker info --format '{{json .SecurityOptions}}'`. Depois, teste
`docker compose version` e `docker run --rm hello-world`.
[Configuração rootless](https://docs.docker.com/engine/security/rootless/)

## 1Password opcional

Instale a CLI para sua distribuição e confirme com `op --version`. Com o
aplicativo desktop instalado, habilite a integração da CLI em **Settings →
Developer**, execute `op signin` e autorize no aplicativo. Para autenticação
Git por SSH, habilite o agente e configure o cliente conforme a documentação.
[Instalação da CLI](https://www.1password.dev/cli/get-started) ·
[Agente SSH](https://www.1password.dev/ssh/agent/)
