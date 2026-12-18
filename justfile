default:
    just --list

sync:
    #!/usr/bin/env zsh
    brew bundle
    stow -Rv -t ~ .
    source ~/.zshrc

lint:
    stylua --check .
    prettier --check .

format:
    stylua .
    prettier --write .
