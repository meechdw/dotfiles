FROM homebrew/brew:latest

ARG USERNAME=meech

USER root

RUN usermod -l $USERNAME -d /home/$USERNAME -m -s /home/linuxbrew/.linuxbrew/bin/zsh linuxbrew \
    && groupmod -n $USERNAME linuxbrew \
    && ln -s /home/$USERNAME /home/linuxbrew

USER $USERNAME
WORKDIR /home/$USERNAME

COPY --chown=$USERNAME:$USERNAME . /home/$USERNAME/dotfiles

WORKDIR /home/$USERNAME/dotfiles

RUN brew install zsh \
    && brew bundle --file=/home/$USERNAME/dotfiles/Brewfile \
    && brew cleanup

RUN curl --proto "=https" --tlsv1.2 -sSf https://sh.rustup.rs | sh -s -- -y

RUN stow -Rv -t ~ .

WORKDIR /projects

CMD ["/home/linuxbrew/.linuxbrew/bin/zsh", "-lic", "tmux new-session -A -s projects"]
