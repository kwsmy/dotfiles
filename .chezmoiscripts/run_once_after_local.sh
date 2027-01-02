#!/usr/bin/env bash
set -euo pipefail

bash <(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)

source <(/home/linuxbrew/.linuxbrew/bin/brew shellenv bash)
brew bundle

zsh="$(command -v zsh)"
sudo add-shell "$zsh"
chsh -s "$zsh"
