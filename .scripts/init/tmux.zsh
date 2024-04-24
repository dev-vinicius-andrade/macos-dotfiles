#! /bin/zsh

install_tmux_if_not_exists() {
  if ! command -v tmux &> /dev/null; then
    printf "\n tmux not found, installing..."
    brew install tmux
    brew install tpm
    brew install reattach-to-user-namespace
  else
    printf "\n tmux already installed, skipping..."
  fi
}
create_tmux_config_extra_symbolic_link(){
  local skip="$1"
  local dir="$2"
  local file_name="$3"
  if [ -L "$HOME/.config/tmux/$file_name" ]; then
    if [ "$skip" = "--skip" ]; then
      printf "\n [-] Skipping creation of tmux config extras symbolic link... [-]"
      return 1
    fi

    printf "\n----------------------------------------------\n"
    printf "\n$file_name already exists..."
    printf "\nDo you want to override it? [y/n]: [n] "
    read -r answer
    if [ "$answer" = "y" ]; then
      ln -sfnv "$dir/tmux/config/extras/$file_name" "$HOME/.config/tmux/$file_name"
    else
      printf "\nSkipping creation of $file_name symbolic link $1...\n"
      return 1
    fi

    printf "\n----------------------------------------------\n"
  else
    printf "\nCreating symbolic link for $file_name..."
    ln -sfnv "$dir/tmux/config/extras/$file_name" "$HOME/.config/tmux/$file_name"
    
  fi
}
create_tmux_config_extras(){
  local skip="$1"
  local dir="$2"
  printf "\n----------------------------------------------\n"
  printf "\nTmux config extras\n"
  if [ ! -d "$HOME/.config/tmux" ]; then
    mkdir -p "$HOME/.config/tmux"
  fi

  create_tmux_config_extra_symbolic_link "$skip" "$dir" "tmux-nerd-font-window-name.yml"
  printf "\n----------------------------------------------\n"
}
create_tmux_config_symbolic_link() {
  local skip="$1"
  local dir="$2"

  printf "\n----------------------------------------------\n"
  printf "\nTmux config\n"
  if [ -L "$HOME/.tmux.conf" ]; then
    if [ "$skip" = "--skip" ]; then
      printf "\n [-] Skipping creation of tmux config symbolic link... [-]"
      return 1
    fi

    printf "\n----------------------------------------------\n"
    printf "\ntmux.conf already exists..."
    printf "\nDo you want to override it? [y/n]: [n] "
    read -r answer
    if [ "$answer" = "y" ]; then
      ln -sfnv "$dir/tmux/.tmux.conf" "$HOME/.tmux.conf"
    else
      printf "\nSkipping creation of .tmux.conf symbolic link $1...\n"
      return 1
    fi
  else
    ln -sfnv "$dir/tmux/.tmux.conf" "$HOME/.tmux.conf"
  fi
  printf "\n----------------------------------------------\n"
}
install_tmux_if_not_exists
printf "\n_______________Dir: $2"
create_tmux_config_symbolic_link "$1" "$2"
create_tmux_config_extras "$1" "$2"
