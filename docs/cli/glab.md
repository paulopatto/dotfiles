# GitLab CLI (`glab`)

## Instalação e autenticação

Com o mise configurado pelos dotfiles, instale a CLI e siga o login
interativo. Se o projeto estiver em uma instância própria, passe o domínio
dela em `--hostname`.

```bash
mise install glab
glab --version
glab auth login --hostname gitlab.com
glab auth status --hostname gitlab.com
```

Em automações, injete `GITLAB_TOKEN` pelo gerenciador de segredos do ambiente
e aponte `GITLAB_HOST` para a instância desejada.

## Merge requests

No GitLab, a proposta de integração é um merge request (MR). No clone de
um projeto GitLab, publique a branch de trabalho e abra um MR em rascunho.
Ajuste a branch de destino ao seu projeto.

```bash
git push -u origin HEAD
glab mr create --target-branch main --draft --fill --push=false
glab mr list
glab mr view --web
```

## Revisões

Substitua `42` pelo número do MR no projeto. Examine o diff e comente os
ajustes necessários. Aprove quando os critérios de revisão forem atendidos.

```bash
glab mr diff 42
glab mr note create 42 --message "Inclua um teste para a sessão expirada."
glab mr approve 42
```

## Issues

```bash
glab issue list --search "login"
glab issue create --title "Sessão expirada impede login" \
  --description "Após expirar a sessão, clicar em Entrar mantém a página atual."
glab issue view 17
```

## Releases

Confira a tag remota e crie a release com as notas de `release-notes.md`.
O operador `&&` só executa a publicação se a tag existir no remoto.

```bash
git ls-remote --exit-code --tags origin refs/tags/v1.2.0 &&
  glab release create v1.2.0 --name "v1.2.0" --notes-file release-notes.md
glab release view v1.2.0
```

## Pipelines de CI/CD

Liste os pipelines e acompanhe o mais recente da branch de trabalho.
Use o ID do pipeline e o nome do job para abrir o log correspondente.
Para disparar um pipeline manualmente, a configuração de CI do projeto
precisa permitir a execução para a referência escolhida.

```bash
glab ci list
glab ci status --branch feat/login --live
glab ci trace lint --pipeline-id 123456789
glab ci run --branch feat/login
```

[Manual do GitLab CLI](https://docs.gitlab.com/cli/)
