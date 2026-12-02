# Agente de documentação no CI

O workflow `OpenCode docs agent` roda quando um pull request muda arquivos de
`installer/**`, `*/.config/**` ou `Makefile`. Ele envia ao OpenCode Go o diff
desses caminhos e dá ao agente uma cópia dos Markdown de `docs/` e de
`mkdocs.yml`, quando esse arquivo existe. O agente atualiza as páginas afetadas
e ajusta a seção `nav` quando os caminhos ou nomes das páginas mudam.

## Autenticação

Configure o secret de repositório `OPENCODE_API_KEY` com uma chave do OpenCode
Console que tenha acesso ao Go. O workflow tenta primeiro trocar o token OIDC
do GitHub por um token temporário do Console, com audiência
`https://opencode.ai/console`. Se a troca falhar, usa o secret como contingência.
Para usar somente OIDC, autorize a identidade desse repositório no Console.

## Publicação e limites

- O OpenCode recebe apenas a credencial do Console. A credencial do GitHub
  com acesso de escrita fica em outro job.
- O job de publicação aceita alterações apenas em arquivos regulares e não
  executáveis `docs/**/*.md` e `mkdocs.yml`. Quando há um patch, cria um commit
  na branch do PR se ela ainda aponta para o SHA analisado. O merge continua
  manual.
- PRs de forks e do Dependabot são ignorados. Regras de proteção da branch
  podem impedir o push do bot.
- A cobertura depende dos caminhos monitorados e da qualidade da saída do
  modelo. Revise o commit no PR, incluindo os links e a navegação. Em branches
  sem `mkdocs.yml`, o agente atualiza somente os Markdown.

## Teste simulado de Docker para Podman

Em um repositório descartável, troque `docker` por `podman` no instalador.
Use esse diff como entrada e simule a resposta do OpenCode atualizando uma
página de Docker para Podman e o item correspondente em `nav`. O resultado
esperado é um commit com a página e a configuração de navegação na branch do
PR. Repita com uma alteração no `Makefile` adicionada ao patch, ou com a
branch já avançada, e verifique se o push é bloqueado. A simulação verifica
o processamento do patch e o push sem consumir a API do Console.
