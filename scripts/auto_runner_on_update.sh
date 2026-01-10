#!/bin/bash

# This scripts will detect updates on all files 
#and run the required scripts to update dependencies.

source "./paths.sh"

# Enable debugging and log output to a file
exec >> $DEBUG_LOG_AUTO_RUNNER 2>&1
set -x

function calculate_checksum() 
{
    local file_path="$1"
    local checksum_path="$2"
    sha256sum "$file_path" > "$checksum_path"
}

## Use checksum to detect changes in files (sha256sum)

if [ ! -d "$CHECKSUM_PATH" ]; then
    mkdir -p $CHECKSUM_PATH

    calculate_checksum $HELPER_COMMANDS_JSON $CHECKSUM_JSON
fi


