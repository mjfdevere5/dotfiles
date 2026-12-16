# Max's Dotfiles

My personal, keep-it-simple config files for macOS development environments.

## What's Inside

- `home/`: dotfiles, laid out as they sit in the home folder and symlinked there by `scripts-setup/symlink-dotfiles.sh` (add new ones to its list):
  - Git global configuration (`.gitconfig`, `.gitignore`)
  - Shell environment settings (`.zprofile`, `.zshrc`)
  - Atuin shell history settings (`.atuin/config.toml`)
  - iTerm profile (`Library/Application Support/iTerm2/DynamicProfiles/max.json`)
- Scripts, in three folders:
  - `scripts-bin/`: command-line scripts, linked into `~/bin` (on PATH) by `scripts-bin/update-bin-symlinks`
  - `scripts-raycast/`: Raycast script commands (add this folder in Raycast's settings)
  - `scripts-setup/`: run-once setup scripts (`symlink-dotfiles.sh`, `osx-defaults.sh` and its helper)

The mac-setup playbook clones this repo and runs `symlink-dotfiles.sh`.
