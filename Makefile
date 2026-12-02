# List of packages to manage with GNU Stow
STOW_PACKAGES := mise git mcphub nvim onepassword opencode tmux vscode zsh

# The stow command defaults to the parent of the current directory,
# but we explicitly set it to HOME for clarity.
STOW_TARGET := $(HOME)

# Variaveis
SHELL := /bin/bash
XDG_CONFIG_HOME := $(shell echo ~)/.config
DOTFILES_HOME := $(shell pwd)


.PHONY: all bootstrap link unlink test

all: bootstrap
	@$(MAKE) link

link:
	@echo "Linking dotfiles to $(STOW_TARGET)..."
	@mkdir -p "$(STOW_TARGET)/.config/1Password/ssh"
	@stow --restow $(STOW_PACKAGES)

unlink:
	@echo "Unlinking dotfiles from $(STOW_TARGET)..."
	@stow --delete $(STOW_PACKAGES)


bootstrap:
	@echo "Verificando a necessidade de bootstrap..."
	@if [ ! -f .bootstrap ] || ! command -v stow >/dev/null || \
		{ ! command -v mise >/dev/null && [ ! -x "$(HOME)/.local/bin/mise" ]; }; then \
		echo "Executando bootstrap de dependências do sistema..."; \
		./installer/bootstrap.sh && touch .bootstrap && \
			echo "Bootstrap concluído."; \
	else \
		echo "Bootstrap já realizado."; \
	fi
# nvim:
# 	@echo "--> Configuring neovim"
# 	@if [ ! -L "$(XDG_CONFIG_HOME)/nvim" ]; then \
# 		echo "Creating symlink for neovim config"; \
# 		ln -s "$(DOTFILES_DIR)/nvim" "$(XDG_CONFIG_DIR)/nvim"; \
# 		else \
# 		echo "neovim config symlink already exists"; \
# 		fi
# 	@echo "Installing/updating neovim plugins..."
# 	# @nvim --headless -c 'autocmd User PackerComplete quitall' -c 'PackerSync'
# 	@nvim --headless "+Lazy! sync" +qa

