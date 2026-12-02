# Docker

## Linux

Execute `./installer/docker.sh` na raiz do repositório. O script usa
`sudo` para instalar os pacotes. Em uma instalação existente, confira os pacotes
conflitantes antes de migrar para o repositório oficial.

| Sistema | Origem dos pacotes |
| --- | --- |
| Omarchy / Arch | Docker Engine, Compose e Buildx via pacman, mais `docker-rootless-extras` do AUR via yay ou paru. |
| Ubuntu | Docker Engine, plugins Compose e Buildx e os extras rootless via APT, pelo repositório oficial do Docker. |
| Fedora | Docker Engine, plugins Compose e Buildx e os extras rootless via DNF, pelo repositório oficial do Docker. |

Referências de instalação para [Arch](https://aur.archlinux.org/packages/docker-rootless-extras),
[Ubuntu](https://docs.docker.com/engine/install/ubuntu/) e
[Fedora](https://docs.docker.com/engine/install/fedora/).

### Configurar o Docker rootless

Em uma sessão normal do usuário, verifique os mapeamentos de UID e GID
subordinados. Cada arquivo precisa de um intervalo de pelo menos 65.536 IDs
para o usuário. Se faltar, peça ao administrador para reservar um intervalo
livre em cada arquivo. Os intervalos de usuários diferentes devem ser
disjuntos.

```bash
command -v newuidmap newgidmap
getsubids "$(id -un)"
getsubids -g "$(id -un)"
```

O administrador pode atribuir os intervalos reservados com
`sudo usermod --add-subuids INÍCIO-FIM USUÁRIO` e
`sudo usermod --add-subgids INÍCIO-FIM USUÁRIO`, usando o intervalo livre
correspondente a cada arquivo. Em seguida, repita as verificações.

Se você estiver migrando de um daemon do sistema e puder interromper seus
containers, desative as unidades de sistema antes de configurar o rootless.
Imagens, volumes e containers do daemon do sistema ficam no armazenamento
dele.

```bash
sudo systemctl disable --now docker.service docker.socket
```

No **Omarchy / Arch**, habilite o socket fornecido por
`docker-rootless-extras`. A primeira conexão inicia o daemon do usuário.

```bash
systemctl --user daemon-reload
systemctl --user enable --now docker.socket
```

No **Ubuntu / Fedora**, rode a ferramenta oficial, que configura
`docker.service` no systemd do usuário e cria o contexto `rootless`.
Essa instalação usa o serviço de usuário para iniciar o daemon.

```bash
dockerd-rootless-setuptool.sh install
systemctl --user enable --now docker.service
```

Selecione o contexto. A criação é necessária quando ele ainda não existe.
Limpe as variáveis nesta sessão se elas apontarem para outro daemon.

```bash
unset DOCKER_HOST DOCKER_CONTEXT
if ! docker context inspect rootless >/dev/null 2>&1; then
  docker context create rootless --docker "host=unix://${XDG_RUNTIME_DIR}/docker.sock"
fi
docker context use rootless
docker info --format '{{json .SecurityOptions}}'
```

A saída deve incluir `name=rootless`. Para manter o systemd do usuário
disponível fora da sessão de login, habilite `sudo loginctl enable-linger "$(id -un)"`.
Se o daemon falhar ao iniciar, consulte as instruções da distribuição.
[Modo rootless](https://docs.docker.com/engine/security/rootless/),
[solução de problemas](https://docs.docker.com/engine/security/rootless/troubleshoot/).

### Rootless e grupo docker

No modo rootless, o daemon e os containers executam em namespaces de usuário
sem privilégios de root no host. Isso reduz o impacto de uma falha no daemon,
com limitações em recursos como a publicação de portas abaixo de 1024 na
configuração padrão. No modo de sistema, o daemon roda como root e o grupo
`docker` concede acesso ao socket sem `sudo`. Esse acesso equivale a
privilégios de root no host. Se a conta estiver nos dois modos, o contexto
rootless seleciona o daemon do usuário e a associação ao grupo continua
concedendo acesso ao daemon de sistema quando disponível.
[Permissões do grupo docker](https://docs.docker.com/engine/install/linux-postinstall/),
[limitações e configuração do rootless](https://docs.docker.com/engine/security/rootless/tips/).

## macOS e Windows

- **macOS**. Com Homebrew, execute `./installer/docker.sh`. Abra o
  Docker Desktop em Aplicativos. [Instalação no macOS](https://docs.docker.com/desktop/setup/install/mac-install/).
- **Windows**. No Git Bash, execute `./installer/docker.sh`. No PowerShell,
  use `winget install --exact --id Docker.DockerDesktop --source winget`.
  Abra o Docker Desktop no menu Iniciar e use o backend WSL 2 para
  containers Linux. [Instalação no Windows](https://docs.docker.com/desktop/setup/install/windows-install/).

O Docker Desktop fornece Compose e Buildx. Use `docker context ls` para ver o
contexto ativo e selecionar o contexto criado pelo Desktop, normalmente
`desktop-linux` com o backend de containers Linux.

## Compose, Buildx e smoke test

```bash
docker context ls
docker compose version
docker buildx version
./tests/docker/run.sh
```

O smoke usa o contexto ativo para rodar `hello-world`, validar a fixture com
`docker compose config -q` e executar `docker compose up --abort-on-container-exit`.
Ao sair, o script remove os recursos do projeto Compose do teste. No Windows,
rode o script em Bash com a integração Docker Desktop habilitada na
distribuição WSL. Em um projeto, use `docker compose up -d` para subir os
serviços e `docker compose down` para removê-los.

Podman é uma alternativa futura para containers rootless no Linux.
