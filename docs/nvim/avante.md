# Avante via OpenCode ACP

O Avante inicia `opencode acp` em modo agentic e pede ao OpenCode o modelo `opencode-go/deepseek-v4.1-flash`. Disponibilize `opencode` no PATH, por exemplo via mise, e autentique o provedor OpenCode Go com `/connect` na interface do OpenCode. O Avante reaproveita a autenticação local da CLI.

| Atalho ou comando | Ação |
| --- | --- |
| `<leader>aa` | Fazer uma pergunta |
| `<leader>ac` | Abrir o chat |
| `<leader>ae` | Editar com Avante |
| `<leader>ap` | Trocar de provedor |
| `<leader>am` | Abrir o seletor de modelos do Avante |
| `:Avante acp models` | Abrir o seletor de modelos da sessão ACP |

## Módulos nativos

O ACP depende do módulo Rust do Avante. Para compilar localmente, disponibilize Rust e Cargo no PATH e execute `:AvanteBuild source=true`. Para baixar as bibliotecas da release, use `:AvanteBuild source=false` com `curl` e `tar` disponíveis. Reinicie o Neovim após instalar os módulos. A estrutura de comandos usa os plugins `mega.cmdparse` e `mega.logging`, instalados pelo Lazy.

O smoke `tests/nvim/run.sh acp` abre uma conexão, cria uma sessão e verifica que o prompt recebe `OK` e finaliza o turno.
