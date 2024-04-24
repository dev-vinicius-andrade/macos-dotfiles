#! /bin/zsh
source "$DOTFILES_DIR/package_installer.zsh"
install_alacrity_if_not_exists() {
  if ! command -v alacritty &> /dev/null; then
    printf "\n alacritty not found, installing..."
    brew install alacritty

  else
    printf "\n alacritty already installed, skipping..."
  fi
  if [ ! -d "$HOME/.config/alacritty" ]; then
    mkdir -p "$HOME/.config/alacritty"
  fi
}

create_alacritty_symbolic_link(){
  local skip="$1"
  local dir="$2"
  local file="$3"
  printf "\nSkip:$skip"
  printf "\nDir: $dir"
  printf "\nFile: $file"

  if [ "$skip" = "true" ]; then
    printf "\n Skipping alacritty symbolic links creation..."
    return 1
  fi

  if [ -L "$HOME/.config/alacritty/$file" ]; then
    
    printf "\n$file already exists..."
    printf "\nDo you want to override it? [y/n]: [n] "
    read -r answer
    if [ "$answer" = "y" ]; then
      ln -sfnv "$dir/alacritty/$file" "$HOME/.config/alacritty/$file"
    else
      printf "\nSkipping creation of $file symbolic link $1...\n"
      return 1
    fi
  else
    ln -sfnv "$dir/alacritty/$file" "$HOME/.config/alacritty/$file"
  fi

}
create_alacritty_symbolic_links(){
  local skip="$1"
  local dir="$2"

  printf "\n----------------------------------------------\n"
  printf "\nCreating alacritty symbolic links..."
  create_alacritty_symbolic_link "$skip" "$dir" "alacritty.toml"
  create_alacritty_symbolic_link "$skip" "$dir" "themes"

  printf "\n----------------------------------------------\n"
}

install_alacrity_if_not_exists
create_alacritty_symbolic_links "$1" "$2"
