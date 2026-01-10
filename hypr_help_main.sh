#!/bin/bash

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$SCRIPT_DIR"

source "./scripts/paths.sh"
source "./scripts/global_functions.sh"

# Enable debugging and log output to a file
exec >> $DEBUG_LOG 2>&1
set -x

verify_execute_cpp $MAIN_JSON_CPP_OUTPUT $MAIN_JSON_CPP

# Cpp script to read the json file

JSON_RUNNER="$MAIN_JSON_CPP_OUTPUT $MAIN_JSON"

# Display the output in wofi
WOFI_CMD="wofi --dmenu --style=$LAUNCHER_STYLE"

# Get all commands with their keys and display in wofi
selected=$($JSON_RUNNER | awk '/^App Name:/ {print substr($0, 11)}' | $WOFI_CMD -p "Select Help")

# If an app was selected, get its corresponding path
if [ -n "$selected" ]; then
    app_path=$($JSON_RUNNER | awk -v app="$selected" '
        /^App Name:/ {name=substr($0, 11)}
        /^App Path:/ {if (name == app) {print substr($0, 11); exit}}
    ')
    app_type=$($JSON_RUNNER | awk -v app="$selected" '
        /^App Name:/ {name=substr($0, 11)}
        /^App Type:/ {if (name == app) {print substr($0, 11); exit}}
    ')
    if [ -z "$app_path" ]; then
        app_path="Path not found."
        exit 1
    fi

    notify-send "App: $selected" "Path: $app_path" -t 3000

    if [ "$app_type" == "executable" ]; then
        bash "$app_path"
    elif [ "$app_type" == "note" ]; then
        evince -w "$app_path" &
    fi
fi
