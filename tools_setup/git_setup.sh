#!/usr/bin/env bash


##### VAR DECLARATION AND SOURCE #####

readonly GITHUB_KEY_DIR="${HOME}/.ssh/github_keys"
readonly GITHUB_KEY_NAME="github"


##### FUNCTIONS #####

function git_setup {

	# TODO: place global git config dotfile

	printf '%s\n' "[+] Configuring git"

	# create ssh keypair for git
	printf '%s\n' '[+] Generating SSH keypair for git, if not present'
	if [[ ! -d "$GITHUB_KEY_DIR" ]]; then
		printf '%s\n' "[+] Directory ${GITHUB_KEY_DIR} doesn't exist, creating"
		mkdir -p "${GITHUB_KEY_DIR}"
	else
		printf '\n%s' "[-] Directory ${GITHUB_KEY_DIR} exists, proceeding"
	fi

	create_ssh_keys "${GITHUB_KEY_DIR}" "${GITHUB_KEY_NAME}"

	# add github host config for github.com
	printf '\n%s' "[+] Adding Github host config to ssh config."
	printf 'Host github\n\tHostName github.com\n\tIdentityFile "%s"\n' "${GITHUB_KEY_DIR}/${GITHUB_KEY_NAME}" >> "${HOME}/.ssh/config"


	printf '%s\n' "[+] Done"

}
