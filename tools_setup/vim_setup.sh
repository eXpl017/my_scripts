#!/usr/bin/env bash

##### VARIABLES AND SOURCE #####

readonly VIM_CONFIG_PATH="${XDG_CONFIG_HOME}/vim"


##### FUNCTIONS #####

function vim_setup {

    printf '%s\n' "[+] Setting up Vim"

    local dotfiles_path="$1"

    # backup current vim config
    if [[ -d "${VIM_CONFIG_PATH}" ]]; then
        printf '%s\n' "[+] Backing up current vim config"
        mv "${VIM_CONFIG_PATH}" "${HOME}/.vim.bak.$(date +%F)"
    fi

    # creating fresh vim directory tree
    printf '\n%s' "[+] Creating required directories under \"${VIM_CONFIG_PATH}\""
    local req_dirs=(autoload plugged colors backup)
    for req_dir in "${req_dirs[@]}"; do
        mkdir -p "${VIM_CONFIG_PATH}/${req_dir}"
    done

    # copy config files to vim
    printf '%s\n' "[+] Copying config to \"${VIM_CONFIG_PATH}\""
    cp "${dotfiles_path}/vim" "${VIM_CONFIG_PATH}/"

    # install plugins and close all vim sessions
    printf '%s\n' "[+] Installing plugins"
    vim +PlugInstall +qa

    printf '%s\n' "[+] Vim setup complete!"

}
