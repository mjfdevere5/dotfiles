#!/bin/bash

# Required parameters:
# @raycast.schemaVersion 1
# @raycast.title Ansible: Homebrew
# @raycast.mode silent

# Optional parameters:
# @raycast.icon 🍺
# @raycast.packageName Ansible

# Documentation:
# @raycast.description Runs `ansible-playbook main.yml --tags homebrew -K` in a new Terminal window
# @raycast.author you

PLAYBOOK_DIR="$HOME/coding/mac-setup"

CMD="cd '$PLAYBOOK_DIR' && ansible-playbook main.yml --tags homebrew -K"

osascript <<EOF
tell application "iTerm"
    activate
    set newWindow to (create window with default profile)
    tell current session of newWindow
        write text "$CMD"
    end tell
end tell
EOF
