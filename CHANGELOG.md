# Changelog

## v1.1.1 - 2026-07-16

### Bug Fixes

- **nvim:** Fix vim.schedule callback calling ft_to_lang() on Telescope
- **nvim:** Apply patch  to update treesiter with neovim 0.12 (#106)
- **nvim:** resolve erro de deprecacao do lspconfig
- **lspconfig:** support both new and legacy mason-lspconfig APIs
- **lspconfig:** ensure mason-lspconfig is initialized before handlers
- **mason-lspconfig:** remove invalid and non-LSP entries
- **zsh:** zshrc filename
- **git:** ssh program (#95)

### Features

- **nvim:** improve history snacks command
- **nvim:** Add bash alias to zen mode of Avante.nvim
- **nvim:** Add new plugin git-worktree (#104)
- **nvim:** Configure plugin snacks.nvim (#101)
- **tmux:** Using catpuccin theme
- **git:** usinh a shor ssh key
- **installer:** Add asdf install formula (#96)
- **zsh:** Change theme to catpuccin

### Maintenance

- **mcphub:** lazy-load plugin to avoid startup dependency errors
- **zsh:** Some adjustes on zsh
- **installer:** Split installer in many bash files (#94)

### Refactoring

- **nvim:** migrate java setup from jdtls to nvim-java (#103)
- **lspconfig:** migrate to setup_handlers API
- **zsh:** reorganize config into modular .conf.zsh files

## v1.1.0 - 2025-10-02

### Bug Fixes

- **nvim:** ruby-lsp installation and refactor LSP configuration :adhesive_bandage:  (#69)
- **ci:** Changes auth clone to wiki workflow (#54)
- release-drafter.conf.yaml
- **git:** Custom config for git-ssh (#33)

### Documentation

- avanterules user guide (#57)
- Update file names (#56)

### Features

- **git:** Initial config to LFS (#86)
- **nvim:** configurar e integrar o MCPHub.nvim (#71)
- **nvim:** New nvim theme github (#83)
- **nvim:** Add theme Onedark (Atom) (#82)
- **asdf:** Update python project and dependency manager
- **nvim:** Add railscast theme (#70)
- **neovim:** Add java :coffee:  debugging support (#43)
- **nvim:** Improves git integration and workflow (#67)
- **zsh:** install GNU Stow on Ubuntu, Fedora, and macOS (#59)
- **asdf:** Add ASDF_NODEJS_LEGACY_FILE_DYNAMIC_STRATEGY (#58)
- **neovim:** improve python tools support (#47)
- **wiki:** Creates action to sync docs (#53)
- **neovim:** vim-floaterm: Terminal manager for (neo)vim (#48)
- **neovim:** Update LSP server
- **neovim:** Add support to python-ruff
- **neovim:** Add support to Terraform langague server (#46)
- **neovim:** Setup Neovim for Kotlin Development (#38)
- **neovim:** Support and config to Avante.nvim -  plugin for AI Code Assistant (AI Drive Coding) (#31)
- **zsh:** Folder to configs OS envs (#32)

### Maintenance

- **nvim:** Changes ondark to not default theme (#84)
- **core:** create GEMINI.md to guide the AI assistant gemini-cli (#68)
- **neovim:** Comment ruff configs
- **neovim:** Update config to gitsigns
- **neovim:** Add ruff formatter and diagnostics
- **neovim:** Config avante to use Gemini (#39)
- **install:** Ensure solargraph installed (#37)
- **asdf:** update asdfrc option (#36)
- **system:** adds support to libff devel (#35)

## v1.0.1 - 2025-02-16

### Bug Fixes

- **zsh:** Android home envs at zshrc (#27)
- golang resource

### Features

- **install:** Improves at install script (#30)
- **ci:** Add release-drafter (#29)
- **asdf:** Configs java
- Instructions to install lua
- **nvim:** Add config neovim to install script and organize script in functions
- Add jq as essetial packages
- Use gcloud via asdf
- Ensure installed essential packages (#25)
- **nvim:** Outline symbols (#24)
- **nvim:** Iluminate plugin for automatically highlighting other uses of the word under the cursor using either LSP, Tree-sitter, or regex matching. (#23)
- **nvim:** Todo comments (#22)
- Plugin to comments (#21)
- **nvim:** Add GBrowse support of Fugitive (#20)
- **nvim:** Debugging w/ nvim-dap (#18)
- **nvim:** Add plugin auto pairs (#19)
- **nvim:** Ident liner (#11)
- **nvim:** Ident liner

## v1.0.0 - 2024-04-27

### Bug Fixes

- **nvim:** Fix eslint_d lsp
- typo
- gitmodules
- try fix bats submodules

### Features

- **nvim:** Code completion and Snippets.
- **nvim:** Change lsp format shortcut
- **nvim:** Some keybindings
- **nvim:** remove outdated files
- **neovim:** Add LSP reame command
- **asdf:** Add eslint_d to auto installed pkgs
- **git:** remove gitmodules outdated
- **neovim:** Add some LSP commands
- **neovim:** Update telescope keymaps
- **neovim:** Add toggle behaviour to neo-tree
- **tmux:** Add plugin tmuxifier
- **neovim:** Change file explorer
- **neovim:** Config telescope to ignore some files
- **neovim:** Ignoring files on telescope
- **zsh:** Use omz and addons via zplug
- **zsh:** Update omz theme
- **zsh:** spaces
- Add alias ipy
- Using python3 as default python
- **tmux:** Add plugin tmuxfier
- Zen Tmux (#2)
- **vscode:** Config VSCode
- **asdf:** Add solargraph as default gem
- default package for node, ruby & python
- Android envs
- more bats tests
- Try fix zsh history
- initial bats tests
- Simples dotfiles
- Add ubuntu workflow
- disable gui on vbox
- changes virtualbox job
- Upgrade actions/checkout to v3
- Basic Vagrant

### Maintenance

- changes bats tests name

### Tests

- run bootstrap
