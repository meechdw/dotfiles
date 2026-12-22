default:
    just --list

build:
    docker build -t devbox .

sync:
    #!/usr/bin/env zsh
    set -euo pipefail
    brew bundle
    stow -Rv -t ~ .
    exec zsh

lint:
    stylua --check .
    prettier --check .

format:
    stylua .
    prettier --write .
