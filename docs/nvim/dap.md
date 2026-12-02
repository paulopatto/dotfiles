# Depuração com DAP

Abra o arquivo do projeto, marque um breakpoint na linha executável e inicie o perfil com `<leader>dc`. A configuração de Java usa as classes principais descobertas pelo JDTLS.

| Atalho | Ação |
| --- | --- |
| `<leader>db` | Alternar breakpoint |
| `<leader>dc` | Iniciar ou continuar |
| `<leader>du` | Alternar a interface do DAP |
| `<leader>di` | Entrar na chamada |
| `<leader>do` | Sair da chamada |
| `<leader>dO` | Executar a linha sem entrar na chamada |
| `<leader>dt` | Terminar a sessão |
| `<leader>dr` | Alternar o REPL do depurador |
| `<leader>ds` | Consultar a sessão ativa |

## Ferramentas por stack

| Stack | Dependências | Perfil |
| --- | --- | --- |
| Python | Python, Mason `debugpy` | `file` |
| JavaScript e TypeScript | Node.js, Mason `js-debug-adapter` e `tsx` para TypeScript | `Launch file` |
| Java | JDK 25, Maven, Mason `jdtls`, `java-debug-adapter` e `java-test` | Classe principal detectada pelo JDTLS |
| Ruby | Ruby e `rdbg` do gem `debug` | `debug current file` |

Os cinco pacotes Mason da tabela são instalados pela configuração. Use `:Mason` para verificar se a instalação terminou. Os extras também podem instalar formatadores e linters, como `erb-formatter`, `erb-lint` e `hadolint`.

Use `mise install java@25 maven npm:tsx` para disponibilizar as ferramentas do smoke. Ative o mise no shell ou execute o smoke com `mise exec npm:tsx -- tests/nvim/run.sh dap`. O runner usa `mise exec java@25 maven` para compilar o projeto Java de teste e iniciar o Neovim com o mesmo JDK. Em Ruby, instale o gem com `gem install debug` se `rdbg` ainda estiver ausente. Em TypeScript, a configuração resolve o executável `tsx` para um caminho absoluto, dando preferência à instalação do mise.
