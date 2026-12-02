# GitHub CLI (`gh`)

## Instalação e autenticação

Com o mise configurado pelos dotfiles, instale a CLI e autentique-se pelo
navegador. Para GitHub Enterprise Server, troque `github.com` pelo host da
instância nos dois comandos de autenticação.

```bash
mise install gh
gh --version
gh auth login --hostname github.com --web
gh auth status --hostname github.com
```

Em automações, injete `GH_TOKEN` pelo gerenciador de segredos do ambiente.
Para GitHub Enterprise Server, use `GH_ENTERPRISE_TOKEN` e defina `GH_HOST`
para o host da instância.

## Pull requests

Execute os exemplos no clone do repositório. A partir de uma branch de
trabalho com commits, publique a branch e abra um rascunho com destino a
`main`. Ajuste a branch de destino ao seu projeto.

```bash
git push -u origin HEAD
gh pr create --base main --draft --fill
gh pr status
gh pr view --web
```

## Revisões

Substitua `42` pelo número do PR. Confira o diff e escolha a ação adequada ao
resultado da revisão.

```bash
gh pr diff 42
gh pr review 42 --comment --body "Qual cenário cobre a falha de autenticação?"
gh pr review 42 --request-changes --body "Inclua um teste para a sessão expirada."
gh pr review 42 --approve --body "Diff e testes revisados."
```

## Issues

```bash
gh issue list --state open --search "login"
gh issue create --title "Sessão expirada impede login" \
  --body "Após expirar a sessão, clicar em Entrar mantém a página atual."
gh issue view 17 --comments
```

## Releases

Crie um rascunho com notas geradas a partir de uma tag que já exista no
remoto. Revise o rascunho antes da publicação.

```bash
gh release create v1.2.0 --verify-tag --generate-notes --draft
gh release view v1.2.0 --web
```

## GitHub Actions

Liste os checks do PR e encontre o ID da execução na listagem de runs.
Substitua `123456789` pelo ID encontrado. Se a execução falhar, veja o log
dos jobs com falha.

```bash
gh pr checks 42
gh run list --branch feat/login --limit 5
gh run watch 123456789 --exit-status
gh run view 123456789 --log-failed
```

[Manual do GitHub CLI](https://cli.github.com/manual/)
