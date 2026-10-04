#!/usr/bin/env bash

##### VARIABLES AND SOURCE #####



##### FUNCTIONS #####

function configure_tmux {

	# TODO: place tmux config dotfile
	
	printf '%s\n' "Getting tpm"
	git clone https://github.com/tmux-plugins/tpm ~/.tmux/plugins/tpm

	printf '%s\n' "Fetching my tmux config"
	git clone git@github.com:eXpl017/tmuxConfig.git ~/tmuxConfig

	printf '%s\n' "Copying config files"
	cp ~/tmuxConfig/tmux.conf "${XDG_CONFIG_HOME}/tmux/tmux.conf"

	cat <<-EOF
	To apply config and install plugins:
	    - start a tmux session, configs are applied
	    - in the tmux session, open the tmux.conf file
	      use `Prefix + I` to install plugins
	EOF
}
