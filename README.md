# dotfiles

This repository contains my configuration files for macOS.

## How to

On a fresh machine, first install Homebrew:

```sh
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
```

Then install rustup:

```sh
curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs | sh
```

Run the following command to setup the environment for the first time, or to update it after making
changes:

```sh
just sync
```

### Development container

To development in a Linux container, first build the image:

```sh
just build
```

Then, run the container interactively:

```sh
devbox
```
