#!/usr/bin/env bash

##### VARIABLES AND SOURCE #####

SOURCE_PATH="$(realpath "$(dirname -- "${BASH_SOURCE[0]}")")"
readonly SOURCE_PATH
source "${SOURCE_PATH}/helper_funcs.sh"

readonly VIM_CONFIG_PATH="${HOME}/.vim"


##### FUNCTIONS #####

function vim_setup {

	# TODO: I am planning to use VIMINIT env var to store the config at 
	# XDG_CONFIG_HOME. vim doesnt read from XDG_CONFIG_HOME, so i need
	# to make this change.
	#
	# TODO: Backing up current config and storing it at HOME/.vim should
	# be fine. Nothing robust, but these scripts will likely only run on
	# fresh installs. So need to make some changes


    printf '%s\n' "[+] Setting up Vim"

    # backup current vim config
    if [[ -d "${VIM_CONFIG_PATH}" ]]; then
        printf '%s\n' "[+] Backing up current vim config"
        mv "${VIM_CONFIG_PATH}" "${HOME}"/.vim.bak."$(date +%F)"
    fi

    # creating fresh .vim directory tree with subdirs for config
    mkdir "${VIM_CONFIG_PATH}"
    declare -a req_dirs=(autoload plugged colors backup)
    for dir_ in "${req_dirs[@]}"; do
        mkdir "${VIM_CONFIG_PATH}/${dir_}"
    done
    printf '%s\n' "[+] Created required directories under \"${VIM_CONFIG_PATH}\""

    # fetch my vim config files from github
    printf '%s\n' "[+] Cloning vimConfig in user home directory"
    if [[ -d "${USER_HOME}"/vimConfig ]]; then
        printf '%s\n' "[-] vimConfig dir is already present, please pull latest changes from github."
    else
        git clone https://github.com/eXpl017/vimConfig.git "${HOME}"/vimConfig
    fi

    # copy config files to .vim
    printf '%s\n' "[+] Copying config to .vim/"
    cp "${HOME}"/vimConfig/{autoclose.vim,vimrc} "${VIM_CONFIG_PATH}"/

    # install plugins and close all vim sessions
    printf '%s\n' "[+] Installing plugins"
    vim +PlugInstall +qa
}
