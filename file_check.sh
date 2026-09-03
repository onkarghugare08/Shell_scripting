#!/bin/bash

read -p "Enter that file name: " file_name

if [[ -f "$file_name" ]]; then
	echo "File $file_name is exists"
else
	echo "File $file_name is not exists"

fi
