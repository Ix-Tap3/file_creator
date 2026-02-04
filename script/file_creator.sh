#!/bin/bash

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

source "$SCRIPT_DIR/parse.sh"
source "$SCRIPT_DIR/create_files.sh"

parse "$@"
create_files "$nb_file" "$prefix" "${strs[@]}"
echo "Files created successfully !"
