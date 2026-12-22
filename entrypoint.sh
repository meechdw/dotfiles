#!/usr/bin/env bash
set -euo pipefail

dotfiles=/projects/dotfiles

brew bundle install --file="$dotfiles/Brewfile"

stow -Rv -d "$dotfiles" -t "$HOME" --ignore='entrypoint\.sh' .

opencode service set env DEEPSEEK_API_KEY "$(doppler secrets get DEEPSEEK_API_KEY --plain)"

exec "$@"
