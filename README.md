# Max's Dotfiles

My personal, keep-it-simple config files for macOS development environments.

## What's Inside

- Git global configuration (`.gitconfig`, `.gitignore`)
- Shell environment settings (`.zprofile`, `.zshrc`)
- Scripts, in three folders:
  - `scripts-bin/`: command-line scripts, linked into `~/bin` (on PATH) by `scripts-bin/update-bin-symlinks`
  - `scripts-raycast/`: Raycast script commands (add this folder in Raycast's settings)
  - `scripts-setup/`: run-once setup scripts (`symlink-dotfiles.sh`, `osx-defaults.sh` and its helper)