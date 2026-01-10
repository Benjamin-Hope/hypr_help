#!/bin/bash

# This bash script sets up required paths for the other scripts in the project.
# Reasoning:
# 1. Centralized management of file paths.
# 2. Easier updates and maintenance.
# 3. In hyprland binding there might be issues in path management and access.

# Repo path
PARENT_DIR=$( dirname -- "$( cd -- "$( dirname -- "${BASH_SOURCE[0]}" )" &> /dev/null && pwd )" )
BUILD_DIR="$PARENT_DIR/build"
SCRIPTS_DIR="$PARENT_DIR/scripts"
ASSETS_DIR="$PARENT_DIR/assets"

    # Main Json Menu
    MAIN_JSON="$ASSETS_DIR/main_access.json"
    MAIN_JSON_CPP="$SCRIPTS_DIR/main_page.cpp"
    MAIN_JSON_CPP_OUTPUT="$BUILD_DIR/main_page_json"

    # Help Filter Json Menu
    HELPER_COMMANDS_JSON="$ASSETS_DIR/help_commands.json"
    HELP_FILTER_JSON_CPP="$SCRIPTS_DIR/help_filter.cpp"
    HELP_FILTER_JSON_CPP_OUTPUT="$BUILD_DIR/help_filter_json"

# App Launcher:
LAUNCHER_STYLE="$HOME/.config/wofi/styles/styles.css"

# Debug Log File:
DEBUG_LOG="/tmp/hypr_help_debug.log"
DEBUG_LOG_AUTO_RUNNER="/tmp/hypr_help_auto_runner_debug.log"

# Checksum file
CHECKSUM_PATH=$BUILD_DIR/checksums
CHECKSUM_JSON="$CHECKSUM_PATH/help_commands.sha256"
