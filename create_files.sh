#!/bin/bash

create_files() {
	local	nb_file=$1
	local	prefix=$2
	shift 2
	local	strs=("$@")

	for ((i = 0; i < nb_file; i++)); do
		local filename=$prefix
		local rand_str=($(printf "%s\n" "${strs[@]}" | shuf))
		for str in "${rand_str[@]}"; do
			local len=$((RANDOM % 3 + 1))
			local digits=""
			for ((j = 0; j < len; j++)); do
				digits+=$((RANDOM % 10))
			done
			filename+=$digits
			filename+=$str
		done
		if [ -e "$filename" ]; then
			echo "$filename already exist, skiping $filename..."
			(( i-- ))
		else
			touch "$filename"
		fi
	done
}
