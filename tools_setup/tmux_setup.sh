#!/usr/bin/env bash

##### VARIABLES AND SOURCE #####

readonly TMUX_CONFIG_PATH="${XDG_CONFIG_HOME}/tmux"


##### FUNCTIONS #####

function tmux_setup {

	# TODO: place tmux config dotfile

	printf '%s\n' "[+] Setting up Tmux"

	local dotfiles_path="$1"

	# get TPM
	printf '%s\n' "[+] Getting tpm"
	git clone https://github.com/tmux-plugins/tpm ~/.tmux/plugins/tpm

	printf '%s\n' "Copying config files"
	cp "${dotfiles_path}/tmux/tmux.conf" "${TMUX_CONFIG_PATH}/"

	cat <<-EOF
	To apply config and install plugins:
	    - start a tmux session, configs are applied
	    - in the tmux session, open the tmux.conf file
	      use "<Prefix> + I" to install plugins
	EOF

	printf '%s\n' "[+] Done"

}
