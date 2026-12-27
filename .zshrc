source $(brew --prefix)/opt/antidote/share/antidote/antidote.zsh
antidote load

export EDITOR="nvim"
export ZVM_VI_HIGHLIGHT_BACKGROUND="#2d3f76"
export ZSH_AUTOSUGGEST_HIGHLIGHT_STYLE="fg=white"

export FZF_DEFAULT_OPTS="$FZF_DEFAULT_OPTS \
  --highlight-line \
  --info=inline-right \
  --ansi \
  --layout=reverse \
  --border=none \
  --color=bg+:#2d3f76 \
  --color=bg:#1e2030 \
  --color=border:#589ed7 \
  --color=fg:#c8d3f5 \
  --color=gutter:#1e2030 \
  --color=header:#ff966c \
  --color=hl+:#65bcff \
  --color=hl:#65bcff \
  --color=info:#545c7e \
  --color=marker:#ff007c \
  --color=pointer:#ff007c \
  --color=prompt:#65bcff \
  --color=query:#c8d3f5:regular \
  --color=scrollbar:#589ed7 \
  --color=separator:#ff966c \
  --color=spinner:#ff007c \
"

setopt APPEND_HISTORY
setopt SHARE_HISTORY
HISTFILE=$HOME/.zhistory
SAVEHIST=10000
HISTSIZE=9999
setopt HIST_EXPIRE_DUPS_FIRST
setopt EXTENDED_HISTORY

alias cd="z"
alias ls="ls -lah --color=auto"
alias vim="nvim"
alias devbox='docker run -it --restart unless-stopped --name devbox \
    -e DOPPLER_TOKEN="$(doppler configure get token --plain)" \
    -e GH_TOKEN="$(gh auth token)" \
    -v "$HOME/projects:/projects" \
    --network host \
    --detach-keys="ctrl-x,ctrl-q" \
    devbox'

export PATH="$HOME/.local/bin:$PATH"

source "$HOME/.cargo/env"
source <(fzf --zsh)
eval "$(zoxide init zsh)"
eval "$(starship init zsh)"
