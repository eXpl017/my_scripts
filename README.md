# Setup Scripts

## Scripts to setup my dev-env on Debian

- Repo for my dev-env setup
- Installs the tools I frequently use, configures them
- My `dotfiles` repo contains the configurations I use, these scripts use that for setup

## Directory Structure

```bash
.
├── bashrc              # contains env vars, aliases, functions to source
│   ├── env.sh
│   └── tools.sh
├── lib                 # contains helper funcs to be used by other scripts
│   └── helper_funcs.sh
├── main.sh             # main setup script
├── misc_installs.sh    # contains functions to install tools not directly installable via 'apt'
├── README.md
└── tools_setup         # contains scripts to configure my tools
    ├── git_setup.sh
    ├── tmux_setup.sh
    └── vim_setup.sh
```

## Assumtions

- I am running these scripts on a debian-based distro
- I have sudo permissions
- My user is already created


## Further additions

There are a lot of things I would like to add in here, including the below which I have in mind:
- [ ] linking the scripts to the main script and ask for user input to install only what he wants
- [ ] add script to use when creating new python projects - to setup virtual env, install my mostly used libs etc.
- [ ] bash functions file, containing all custom functions I created to make life easier
- hopefully many more

