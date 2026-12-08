#!/bin/bash

# Shell Options
shopt -s extglob

# This script's directory
SCRIPT_DIRECTORY=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" &>/dev/null && pwd)

# The repository directory
REPOSITORY_DIRECTORY=$(cd $SCRIPT_DIRECTORY && git rev-parse --show-toplevel)

# Source - Directory to deploy from
SOURCE_DIRECTORY=$REPOSITORY_DIRECTORY/hermes

# Destination - Directory to deploy to
DESTINATION_DIRECTORY=/home/hermes_admin

# Deploy Configuration Files
mkdir -p $DESTINATION_DIRECTORY/.hermes
cp -r $SOURCE_DIRECTORY/.hermes/* $DESTINATION_DIRECTORY/.hermes
