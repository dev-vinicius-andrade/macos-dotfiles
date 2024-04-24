#! /bin/zsh
check_if_symbolic_link_or_file_exists_ask_if_override() {
    local target_file="$HOME/$1"
    if [ -L "$target_file" ]; then
        printf "\nSymbolic link already exists: $1\n"
        printf "Do you want to override it? [y/n]: [n]"
        read -r answer
        if [ "$answer" = "y" ]; then
            ln -sfnv "$PWD/$1" "$target_file"
        else
            printf "\nSkipping $1...\n"
            return 1
        fi
    elif [ -f "$target_file" ]; then
        printf "\nFile already exists: $1\n"
        printf "Do you want to override it? [y/n]: "
        read -r answer
        if [ "$answer" = "y" ]; then
            cp -fv "$1" "$target_file"
        else
            printf "\nSkipping $1...\n"
            return 1
        fi
    else
        ln -sfnv "$PWD/$1" "$target_file"
    fi

    return 0
}

zsh_create_symbolic_links() {
    printf "\n----------------------------------------------\n"
    if [[ "$1" = "--skip" ]]; then
      printf "\nSkip flag set, skipping creation of zsh symbolic links...\n"
      return 1
    fi
    printf "\nCreating zsh symbolic links...\n"
    check_if_symbolic_link_or_file_exists_ask_if_override .zshenv
    check_if_symbolic_link_or_file_exists_ask_if_override .zshrc
    printf "\nFinished creating zsh symbolic links...\n"

    printf "\n----------------------------------------------\n"
}

run() {
    zsh_create_symbolic_links $1
}

if [[ "$1" = "--skip" ]]; then
    run "--skip"
else
    run
fi
