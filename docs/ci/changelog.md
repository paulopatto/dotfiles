# Changelog automático

O workflow [Update changelog](../../.github/workflows/changelog.yml) roda a cada
push em `main`, inclusive após o merge de um PR. O git-cliff lê o histórico
completo de `main` e usa as tags alcançáveis no formato `vMAJOR.MINOR.PATCH` para
delimitar versões. As mudanças após a última tag aparecem em **Unreleased**.

Quando o arquivo muda, o workflow atualiza [CHANGELOG.md](../../CHANGELOG.md)
com o commit `docs(changelog): update changelog [skip ci]`. O push usa o token
automático do GitHub Actions com `contents: write`. Esse push do bot não inicia
outra execução. Para publicar, as regras de `main` precisam permitir o push do
GitHub Actions.

## Mensagens de commit

Use o formato `tipo(escopo): descrição`, com escopo opcional. Se o PR for
integrado por squash, use esse formato na mensagem final do squash.

| Tipo | Seção no changelog |
| --- | --- |
| `feat` | Features |
| `fix` | Bug Fixes |
| `docs` | Documentation |
| `perf`, `refactor`, `style`, `test` | Performance, Refactoring, Styling, Tests |
| `build`, `ci`, `revert`, `chore` | Build, CI, Reverts, Maintenance |

Mudanças incompatíveis recebem a marca **Breaking** quando a mensagem usa
`!` após o tipo ou escopo, ou inclui um rodapé `BREAKING CHANGE:`.
A [configuração do git-cliff](../../cliff.toml) ignora commits de merge,
mensagens fora da convenção, tipos sem seção configurada, tarefas rotineiras
com escopo `release`, `deps-dev` ou `changelog` e o commit gerado pelo bot.

## Regenerar localmente

Em um checkout de `main` com histórico completo, atualize as tags e execute o
git-cliff na mesma versão usada pelo workflow.

```sh
git fetch --tags origin
mise exec git-cliff@2.14.2 -- git-cliff --config cliff.toml --use-branch-tags --offline --no-exec --output CHANGELOG.md
```
