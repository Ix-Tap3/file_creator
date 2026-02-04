#!/bin/bash

parse() {
	local found=false

	if [ -z $1 ]; then
		echo "Usage : $0 nb_file prefix strs..."
		exit 1
	fi
	if [ "$1" = "-r" ]; then
		if [ -z $2 ]; then
			echo "Usage : $0 -r prefix"
			exit 1
		fi
		for file in "$2"*; do
			if [ -e "$file" ]; then
				found=true
			fi
		done
		if [ "$found" = false ]; then
			echo "Nothing to be suppressed..."
			exit 0
		fi
		if rm -rf "$2"*; then
			echo "Files removed successfully !"
			exit 0
		else
			echo "Error : impossible to remove files..."
			exit 1
		fi
	fi
	nb_file=$1
	prefix=$2
	shift 2
	strs=("$@")
}
