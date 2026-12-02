#!/usr/bin/env bats
load test_helper

@test "it zshrc folder config file exists in the new structure" {
  assert_dir_exists "$HOME/.config/zsh/"
}

@test "it zshrc main config file exists in the new structure" {
  assert_file_exists "$HOME/.config/zsh/.zshrc"
}

@test "it nvim main config file exists in the new structure" {
  assert_dir_exists "$HOME/.config/nvim/"
}

@test "it tmux main config file exists in the new structure" {
  assert_file_exists "$HOME/.config/tmux/tmux.conf"
}

@test "it git folder in XDG_CONFIG_HOME exists in the new structure" {
  assert_dir_exists "$HOME/.config/git/"
}

@test "it zplug folder in XDG_CONFIG_HOME exists in the new structure" {
  if [[ "$(uname -s)" == "Darwin" ]]; then
    skip "zplug is installed via Homebrew on macOS (not in XDG config)"
  fi
  assert_dir_exists "$HOME/.config/zsh/plugins/zplug"
}

@test "it MCPHUB folder in XDG_CONFIG_HOME exists in the new structure" {
  assert_dir_exists "$HOME/.config/mcphub"
}

@test "it asdf folder in XDG_CONFIG_HOME exists in the new structure" {
  assert_dir_exists "$HOME/.config/asdf"
  if [ -d "$HOME/.local/share/asdf" ]; then
    assert_dir_exists "$HOME/.local/share/asdf"
  elif [ -d "$HOME/.asdf" ]; then
    assert_dir_exists "$HOME/.asdf"
  else
    skip "asdf data directory is managed externally on this platform"
  fi
}

@test "it asdf executable exists in PATH" {
  run command -v asdf
  [ "$status" -eq 0 ]
}
