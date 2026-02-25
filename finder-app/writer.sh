#!/bin/bash

if [ $# -ne 2 ] ;  then
	echo  -e "\nFile/write string not specified\n"
	exit 1
fi

mkdir -p "$(dirname "$1")"

if [ ! -d $(dirname $1) ] ;  then
        echo  -e "\nFile directory not present\n"
        exit 1
fi

if [ -d $1 ] ;  then
        echo  -e "\nProvide file name not file directory\n"
        exit 1
fi

# Create/overwrite file with write string content
echo $2 > $1

if [ ! -e $1 ] ;  then
	echo "File not created"
	exit 1
fi

exit 0

