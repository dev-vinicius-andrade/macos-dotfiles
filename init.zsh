#! /bin/zsh
export DOTFILES_DIR="$( cd "$( dirname "$0" )" &> /dev/null && pwd )"

add_scritps_permissions() {
  source "$DOTFILES_DIR/.scripts/spinning_progress_bar.zsh"
  local total_files=$(ls -l "$DOTFILES_DIR/.scripts/init"/**/*(.) | wc -l)
  local current_file=0
  printf "\nAdding permissions to scripts...\n"
  for file in "$DOTFILES_DIR/.scripts/init"/**/*(.); do
    local message="Adding permissions to $file"
    if [[ -f "$file" ]]; then
      report_progress "$current_file" "$total_files" "$message"
      chmod u+r+x "$file"
    fi
    current_file=$((current_file + 1))
    sleep 1
  done
  report_progress "$current_file" "$total_files" "Finished adding permissions to scripts"
  end_progress
}
setup() {
  echo "Starting setup ..."
  add_scritps_permissions
  printf "\n Scripts Dir: $DOTFILES_DIR\n"

  "$DOTFILES_DIR/.scripts/init/defaults.zsh" "$1"
  "$DOTFILES_DIR/.scripts/init/nerdfonts.zsh" "$1"
  "$DOTFILES_DIR/.scripts/init/nvim.zsh" "$1"
  "$DOTFILES_DIR/.scripts/init/tmux.zsh" "$1" "$DOTFILES_DIR"
  "$DOTFILES_DIR/.scripts/init/alacritty.zsh" "$1" "$DOTFILES_DIR"
  echo 'Finished setup ...'
}

setup $1
