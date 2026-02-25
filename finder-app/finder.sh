#!/bin/bash

if [ $# -ne 2 ] ;  then
	echo  -e "\nFile directory/search string not specified\n"
	exit 1
fi


if [ ! -d $1 ] ;  then
	echo  -e "\nFile directory not present\n"
	exit 1
fi

num=$(find $1 -type f | wc -l)
match=$(grep -r $2* $1 | wc -l)

echo  "The number of files are $num and the number of matching lines are $match"

exit 0

