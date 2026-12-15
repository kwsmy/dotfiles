#!/usr/bin/env bash
set -euo pipefail

bash <(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)

prefix="/home/linuxbrew/.linuxbrew"
"$prefix/bin/brew" bundle

sudo add-shell "$prefix/bin/zsh"
chsh -s "$prefix/bin/zsh"
