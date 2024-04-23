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
create_symbolic_link() {
  local skip="$1"
  local dir="$2"
  if [ -L "$HOME/.tmux.conf" ]; then
    if [ "$skip" = "--skip" ]; then
      printf "\n [-] Skipping creation of tmux config symbolic link... [-]"
      return 1
    fi  
    printf "\ntmux.conf already exists..."
    printf "\nDo you want to override it? [y/n]: [n] "
    read -r answer
    if [ "$answer" = "y" ]; then
      ln -sfnv "$HOME/.tmux.conf" "$dir/.tmux/.tmux.conf"
    else
      printf "\nSkipping creation of .tmux.conf symbolic link $1...\n"
      return 1
    fi
  else
    ln -sfnv "$dir/.tmux/.tmux.conf" "$HOME/.tmux.conf"
  fi
}
install_tmux_if_not_exists
create_symbolic_link "$1" "$2"
