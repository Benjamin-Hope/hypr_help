#!/bin/bash

source "./scripts/paths.sh"
source "./scripts/global_functions.sh"

verify_execute_cpp $HELP_FILTER_JSON_CPP_OUTPUT $HELP_FILTER_JSON_CPP

JSON_RUNNER="$HELP_FILTER_JSON_CPP_OUTPUT $HELPER_COMMANDS_JSON"

# Display the output in wofi
WOFI_CMD="wofi --dmenu --style=$HOME/.config/wofi/styles/styles.css"

# Get all commands with their keys and display in wofi
selected=$($JSON_RUNNER | awk '/^Command:/ {cmd=$2} /^Keys:/ {$1=""; keys=$0; print cmd " |" keys}' | $WOFI_CMD -p "Select Command")

# If a command was selected, extract just the command name
if [ -n "$selected" ]; then
    cmd_name=$(echo "$selected" | cut -d'|' -f1 | xargs)
    details=$($JSON_RUNNER | awk "/^Command: $cmd_name$/,/^------------------$/" | sed '1d;$d')

    notify-send "Command: $cmd_name" "$details" -t 10000
fi
