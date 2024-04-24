#! /bin/zsh
function install_package() {
    if brew list --formula -1 | grep -q "^$1\$"; then
        printf "$1 is already installed"
    else
        brew install $1
    fi
}
function install_packages(){
  install_package "neovim"
  install_package "ripgrep"
  install_package "delve"
}
function create_neovim_symbolic_links() {

    printf "\n----------------------------------------------\n"
    if [ ! -d ~/.config/nvim ]; then
        printf "Creating ~/.config/nvim directory..."
        mkdir -p ~/.config/nvim
    else
        printf "~/.config/nvim"

    fi
    if [ -L ~/.config/nvim/init.lua ]; then
        # ask the user if they want to delete the existing file
        if [ "$1" = "--skip" ]; then
          printf "[-] Skipping fonts download: [-]"
          return 1
        fi  
        printf "\nSymbolic link already exists: $1\n"
        printf "Do you want to override it? [y/n]: [n]"
        read -r answer
        if [ "$answer" = "y" ]; then
            rm ~/.config/nvim/init.lua
            rm -rf ~/.config/nvim/lua
        else
            printf "\nSkipping ~/.config/nvim/init.lua...\n"
            return 1
        fi
        ln -sfnv ~/macos-dotfiles/.nvim/init.lua ~/.config/nvim/init.lua
        ln -sfnv ~/macos-dotfiles/.nvim/lua ~/.config/nvim/lua
        ln -sfnv ~/macos-dotfiles/.nvim/lazy-lock.json ~/.config/nvim/lua/lazy-lock.json
    else
        ln -sfnv ~/macos-dotfiles/.nvim/init.lua ~/.config/nvim/init.lua
        ln -sfnv ~/macos-dotfiles/.nvim/lua ~/.config/nvim/lua
        ln -sfnv ~/macos-dotfiles/.nvim/lazy-lock.json ~/.config/nvim/lua/lazy-lock.json
    fi
    printf "\n----------------------------------------------\n"
}

if [[ "$1" = "--skip" ]]; then
  install_packages "--skip"
  create_neovim_symbolic_links "--skip"
else
  create_neovim_symbolic_links  
fi
