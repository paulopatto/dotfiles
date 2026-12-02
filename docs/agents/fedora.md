# Fedora

## mise e Stow

O bootstrap usa DNF para instalar Stow, Git e dependências de build.
Se o mise estiver ausente, o script usa o instalador oficial.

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

Siga a instalação do Docker Engine e do Compose pelo repositório RPM oficial.
Confirme que `newuidmap` e `newgidmap` estão disponíveis e que seu usuário
tem intervalos de UID e GID subordinados. Instale `docker-ce-rootless-extras`
e rode `dockerd-rootless-setuptool.sh install` como seu usuário.
[Docker Engine no Fedora](https://docs.docker.com/engine/install/fedora/)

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
