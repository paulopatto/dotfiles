# OpenCode com OMO-Slim

O OpenCode é o agente de código base e oferece uma interface de terminal (TUI)
para usar diferentes provedores. O plugin Oh My OpenCode Slim (OMO-Slim)
configura os agentes e a seleção de modelos por preset. O preset inicial
prioriza o OpenCode Go, serviço por assinatura da OpenCode, e usa a OpenAI
como alternativa.

## Instalação

Depois do bootstrap de mise e GNU Stow, execute na raiz do repositório:

```sh
stow --restow mise opencode
./installer/install-opencode.sh
mise exec -- opencode
```

Se houver conflitos com arquivos existentes, faça backup dos três arquivos
gerenciados pelo pacote antes de aplicar o Stow. O mise instala o OpenCode v2
pelo pacote npm `@opencode/cli`. Se você já usa `mise install` para instalar
todas as ferramentas do repositório, esse comando inclui o OpenCode.

O OpenCode carrega e instala o OMO-Slim automaticamente na primeira execução.
O pacote Stow fornece `opencode.json` (plugin, LSP habilitado e atualização
automática do OpenCode desativada), `oh-my-opencode-slim.json` (presets e
fallback) e `cli.json` (tema do sistema).

## Conectar provedores

- **OpenCode Go** — assine o Go no OpenCode Console e copie a chave de API.
  Na TUI, execute `/connect`, selecione **OpenCode Go** e cole a chave.
  [Documentação do OpenCode Go](https://opencode.ai/v2/docs/console/go/)
- **OpenAI / ChatGPT** — na TUI, execute `/connect`, selecione **OpenAI**
  e escolha o login com ChatGPT para autorizar o acesso via OAuth no navegador.
  [Autenticação de provedores](https://opencode.ai/docs/cli/providers/)

Mantenha as credenciais no armazenamento local do OpenCode, fora dos arquivos
gerenciados pelo Stow. Use `/models` para consultar o catálogo disponível e
escolher um modelo para a conversa.

## Presets e fallback

| Preset | Provedor principal | Fallback |
| --- | --- | --- |
| `opencode-go` (padrão) | OpenCode Go. O observer usa `opencode-go/mimo-v2.6-flash`. | OpenAI |
| `openai` | OpenAI | OpenCode Go |

Quando o OMO-Slim detecta uma falha elegível, ele tenta as alternativas na
ordem da lista `model` de cada agente. Conecte os dois provedores para usar
o fallback entre eles. O sufixo `#` em alguns IDs seleciona a variante de
raciocínio do modelo.
[Configuração do OMO-Slim](https://github.com/alvinunreal/oh-my-opencode-slim/blob/master/docs/configuration.md)

Abra `/preset` na TUI e aplique o perfil desejado. No OpenCode v2, também é
possível executar `/preset openai` ou `/preset opencode-go` diretamente.
O OMO-Slim grava a seleção na configuração do usuário. Com os links do Stow
aplicados, confira `git diff` antes de incluir mudanças de preset em um commit.
Inicie uma nova conversa para usar os modelos do preset escolhido.
[Comandos de preset do OMO-Slim](https://github.com/alvinunreal/oh-my-opencode-slim/blob/master/docs/preset-switching.md)
