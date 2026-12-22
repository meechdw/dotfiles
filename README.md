# dotfiles

This repository contains my configuration files.

## How to

Install Homebrew:

```sh
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
```

Install rustup:

```sh
curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs | sh
```

Run the following command to setup the environment for the first time, or to update it after making
changes:

```sh
just sync
```

### Development container

Build the image:

```sh
just build
```

Authenticate with Doppler:

```sh
doppler login
```

Run the container interactively:

```sh
devbox
```

Use the same command to update the environment after making changes:

```sh
just sync
```
