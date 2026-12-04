#!/usr/bin/env bash

set -Eeuo pipefail
IFS=$'\n\t'


##### VAR DECLARATION #####

readonly BASHRC_PATH="${HOME}/.bashrc"
readonly DOTFILES_PATH="${HOME}/dotfiles"
readonly TOOLS_TO_INSTALL=(curl xclip git tmux vim jq yq ripgrep shellcheck)


##### FUNCTIONS #####

function install_packages {

	printf '%s\n' "[+] Updating apt package lists."
	sudo apt-get -qq update

	printf '%s\n' "[+] Installing tools"
	local tool
	for tool in "${TOOLS_TO_INSTALL[@]}"; do
	if is_tool_installed "$tool"; then
	    printf '%s\n' "[-] ${tool} is already available on the system!"
	else
	    printf '%s\n' "\n[-] Installing ${tool}"
	    sudo apt-get -y -qq install "${tool}"
	    printf '%s\n' "[-] Done"
	fi
	done

	printf '%s\n' "[+] Done with installing tools."

}


function check_installed_packages {

	printf '%s\n' "[+] Performing check to see if tools installed"
	
	local tool
	for tool in "${TOOLS_TO_INSTALL[@]}"
	do
	    if is_tool_installed "$tool"; then
		continue
	    else
		printf '%s\n' "[-] ${tool} not installed."
	    fi
	done

	printf '%s\n' "[+] Done"

}


function configure_bashrc {

	printf '%s\n' "[+] Making changes to bashrc..."
	# TODO: add all vars defined in bashrc/env.sh			
	printf '%s\n' "Done."

}


function show_user_info {

	# current user info
	printf '\n[+] Current user info:\n\t%s' "$(id)"

	# check sudo permissions
	printf '\n[+] Current user sudo permissions:\n\t%s' "$(sudo -l)"

	# system info
	printf '\n[+] Basic system version info:'
	printf '\n\t[-] /proc/version\n\t  %s' "$(</proc/version)"
	printf '\n\t[-] uname -a\n\t%s' "$(uname -a)"
	printf '\n\t[-] /etc/os-release\n\t%s' "$(</etc/os-release)"

}


function get_dotfiles {

	printf '\n%s' "[+] Cloning dotfiles repo to \"${DOTFILES_PATH}\""
	git clone git@github.com:eXpl017/dotfiles.git "${DOTFILES_PATH}"
	printf '\n%s' "[+] Done"

}


function main {

	install_packages
	check_installed_packages
	configure_bashrc
	show_user_info
	get_dotfiles

}


# bash source guard
if [[ "${BASH_SOURCE[0]}" == "${0}" ]]; then
	main "$@"
fi
