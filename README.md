<div align="center">

If you support my work and want to keep me motivated to continue developing useful open source tools, consider leaving a [GitHub star](https://github.com/dev-vinicius-andrade/macos-dotfiles/stargazers). ⭐ And if you really think it is worth it, support me by [buying me a coffee](https://buymeacoffee.com/andradev.io). ☕

<a href="https://buymeacoffee.com/andradev.io"><img src="https://cdn.buymeacoffee.com/buttons/v2/default-yellow.png" alt="Buy Me A Coffee" height="48"></a>

</div>

# macos-dotfiles

Repository to version my current macos dotfiles

# Clone and give script permission

```shell
cd ˜/ && git clone git@github.com:dev-vinicius-andrade/macos-dotfiles.git && chmod +x ˜/macos-dotfiles/init.sh
```

# Pre requisites

## Install Homebrew

Only for macos
Homebrew is a package manager for macOS. It allows you to install and manage packages and applications from the command line.

```shell
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
```

## Install direnv

Direnv is an environment switcher for the shell. It knows how to hook into bash, zsh, tcsh, fish shell and elvish to load or unload environment variables depending on the current directory. This allows project-specific environment variables without cluttering the ~/.profile file.

### Brew

```shell
brew install direnv
```

### Pacman

```shell
sudo pacman -S direnv
```

### Apt

```shell
sudo apt install direnv
```

## Install neofetch

Neofetch is a command-line system information tool written in bash 3.2+. Neofetch displays information about your system next to an image, your OS logo, or any ASCII file of your choice. The main purpose of Neofetch is to be used in screenshots to show other users what OS/Distro you're running, what Theme/Icons you're using, etc.

### Brew

```shell
brew install neofetch
```

### Pacman

```shell
sudo pacman -S neofetch
```

### Apt

```shell
sudo apt install neofetch
```
