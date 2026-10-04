#!/usr/bin/env bash

##### VAR DECLARATION AND SOURCE #####

SOURCE_PATH="$(realpath "$(dirname -- "${BASH_SOURCE[0]}")")"
readonly SOURCE_PATH
source "${SOURCE_PATH}/helper_funcs.sh"

readonly GITHUB_KEY_DIR="${HOME}/.ssh/github_keys"
readonly GITHUB_KEY_NAME="github"

##### FUNCTIONS #####

function configure_git {

	# TODO: place global git config dotfile

	if [[ ! -d "$GITHUB_KEY_DIR" ]]; then
		printf '\n%s' "[+] ${GITHUB_KEY_DIR} doesn't exist, creating"
		mkdir -p "${GITHUB_KEY_DIR}"
	else
		printf '\n%s' "[-] Directory exists, proceeding..."
	fi

	create_ssh_keypair "${GITHUB_KEY_DIR}" "${GITHUB_KEY_NAME}"

	printf '\n%s' "[+] Adding Github host config to ssh config."
	printf 'Host github\n\tHostName github.com\n\tIdentityFile "%s"\n' "${GITHUB_KEY_DIR}/${GITHUB_KEY_NAME}" >> "${HOME}/.ssh/config"
}
