#! /bin/zsh
SCRIPT_DIR="$( cd "$( dirname "$0" )" &> /dev/null && pwd )"

printf "\n\n"
printf "$SCRIPT_DIR\n\n"
add_scritps_permissions() {
  source "$SCRIPT_DIR/.scripts/spinning_progress_bar.zsh"
  local total_files=$(ls -l "$SCRIPT_DIR/.scripts/init"/**/*(.) | wc -l)
  local current_file=0
  printf "\nAdding permissions to scripts...\n"
  for file in "$SCRIPT_DIR/.scripts/init"/**/*(.); do
    report_progress current_file total_files
    if [[ -f "$file" ]]; then
      printf "\nAdding permissions to %s\n" "$file"
      chmod u+r+x "$file"
    fi
    current_file=$((current_file + 1))
  done
  report_progress current_file total_files
  end_progress
}
setup() {
  echo "Starting setup ..."
  add_scritps_permissions
  "$SCRIPT_DIR/.scripts/init/defaults.zsh" $1
  "$SCRIPT_DIR/.scripts/init/nerdfonts.zsh" $1
  "$SCRIPT_DIR/.scripts/init/nvim.zsh" $1
  "$SCRIPT_DIR/.scripts/init/tmux.zsh" $1 $SCRIPT_DIR
  echo 'Finished setup ...'
}

setup $1
