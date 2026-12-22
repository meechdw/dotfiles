FROM homebrew/brew:latest

ARG USERNAME=meech

USER root

RUN usermod -l $USERNAME -d /home/$USERNAME -m -s /home/linuxbrew/.linuxbrew/bin/zsh linuxbrew \
    && groupmod -n $USERNAME linuxbrew \
    && ln -s /home/$USERNAME /home/linuxbrew

ENV LANG=en_US.UTF-8 \
    LC_ALL=en_US.UTF-8 \
    TERM=xterm-256color \
    CONTAINER_NAME=devbox

COPY --chmod=755 entrypoint.sh /usr/local/bin/entrypoint.sh

USER $USERNAME

RUN brew install zsh stow && brew cleanup

RUN curl --proto "=https" --tlsv1.2 -sSf https://sh.rustup.rs | sh -s -- -y

WORKDIR /projects

ENTRYPOINT ["/usr/local/bin/entrypoint.sh"]
CMD ["/home/linuxbrew/.linuxbrew/bin/zsh", "-lic", "tmux new-session -A -s projects"]
