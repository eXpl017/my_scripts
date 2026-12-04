#!/usr/bin/env bash

# THIS FILE CONTAINS HELPER FUNCTIONS USED BY INSTALLERS/SETUP SCRIPTS

# to print a divider
function print_div {
    if [[ ! -v "${COLUMNS}" ]]; then
        width=$(tput cols)
    else
        width="${COLUMNS}"
    fi

    printf '#%.0s' $(seq 1 "${width}")
}

# to check if command is installed on the system
function is_tool_installed {
    local tool="$1"
    command -v "${tool}" >/dev/null 2>&1
}

# to create new ssh keys
function create_ssh_keys {
	local dir_name="${1}"
	local key_name="${2}"

	printf '\n%s' "[+] Creating SSH keypair"

	if [[ ! -f "${dir_name}/${key_name}" ]]; then
		printf '\n\t%s' "[-] Creating ssh keys at \"${dir_name}/${key_name}\"."
		ssh-keygen -t ecdsa -b 521 -f "${dir_name}/${key_name}"
		printf '\n\t%s' "[-] Done"
	else
		printf '\n\t%s' "[-] Keys exist, proceeding"
	fi
}
