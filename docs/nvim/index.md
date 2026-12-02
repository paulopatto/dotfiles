# Neovim com LazyVim

O pacote Stow `nvim` instala o starter do LazyVim, as personalizações em Lua e o `lazy-lock.json` com as revisões dos plugins. Use uma versão do Neovim compatível com LazyVim, Git, GNU Stow e as ferramentas do [mise](../../README.md).

A partir da raiz do repositório, preserve uma cópia da configuração local existente antes de instalar o pacote.

```sh
stow --no-folding --restow nvim
nvim --headless '+Lazy! restore' +qa
```

No Omarchy, mantenha `~/.config/nvim/lua/plugins/theme.lua` apontando para o `neovim.lua` do tema ativo. Se estiver instalando em um perfil novo e esse arquivo ainda não existir, crie o link depois do Stow.

```sh
ln -s "${XDG_STATE_HOME:-$HOME/.local/state}/omarchy/current/theme/neovim.lua" \
  "${XDG_CONFIG_HOME:-$HOME/.config}/nvim/lua/plugins/theme.lua"
```

O plugin de recarga reaplica o tema e a transparência quando o Lazy detecta a troca. Em ambientes sem Omarchy, o LazyVim usa seu tema padrão. O líder padrão é <kbd>Espaço</kbd>.

## Extras

- `ai.avante` para [Avante e OpenCode via ACP](avante.md).
- `dap.core` para [depuração](dap.md).
- `lang.python`, `lang.typescript`, `lang.java`, `lang.ruby` e `lang.docker` para os respectivos ambientes.
- `editor.neo-tree` para a árvore do projeto. Os seletores de arquivos e texto usam [Snacks](snacks.md).

## Smokes headless

Rode da raiz do repositório. O smoke usa uma cópia da configuração do branch, inicia uma sessão DAP por linguagem e abre uma sessão ACP com um prompt curto. O primeiro uso pode baixar plugins, parsers e ferramentas Mason. Antes dos smokes de DAP e ACP, instale as ferramentas descritas nas páginas de cada integração.

```sh
tests/nvim/run.sh lazy
tests/nvim/run.sh dap
tests/nvim/run.sh acp
```

Para reutilizar os plugins, módulos nativos e pacotes Mason entre execuções, aponte `NVIM_SMOKE_DATA_HOME` para um diretório dedicado fora da instalação ativa. Por exemplo, use `NVIM_SMOKE_DATA_HOME=/tmp/dotfiles-nvim-data tests/nvim/run.sh all`. O `Lazy! sync` atualiza plugins nesse diretório. O teste ACP usa a autenticação do OpenCode do usuário.
