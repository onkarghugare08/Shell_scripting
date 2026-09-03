#!/bin/bash

read -p "Enter the number= " num

if [[ $num > 0 ]]; then
	echo "Number is Positive"
elif [[ $num < 0 ]]; then
	echo "Number is Negative"
else
	echo "Number is Zero"

fi
