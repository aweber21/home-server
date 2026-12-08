#!/bin/bash

# Shell Options
shopt -s extglob

# This script's directory
SCRIPT_DIRECTORY=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" &>/dev/null && pwd)

# The repository directory
REPOSITORY_DIRECTORY=$(cd $SCRIPT_DIRECTORY && git rev-parse --show-toplevel)

# Source - Directory to back up from
SOURCE_DIRECTORY=/home/hermes_admin

# Destination - Directory to back up to
DESTINATION_DIRECTORY=$REPOSITORY_DIRECTORY/hermes

# Back Up Configuration Files
mkdir -p $DESTINATION_DIRECTORY/.hermes
cp -r $SOURCE_DIRECTORY/.hermes/{config.yaml,SOUL.md,cron,memories,plugins,profiles,skills} $DESTINATION_DIRECTORY/.hermes
