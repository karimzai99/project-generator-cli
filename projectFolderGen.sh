#!/usr/bin/env bash

###########
#
#
#  PROJECT GENERATOR 
#
#
##########

echo "===================="

echo "Project generator"

echo "===================="

read -p "Enter Project Name: " projectName

echo "Project Name: $projectName"

directories=() # empty array decleration 

echo "Add directories (type 'done' to finish)"

while true
do 
	
	read -p "Directory: " directoryName
	
	if [ "$directoryName" == "done" ] 
	then
		break
	fi

	directories+=("${directoryName}")

done

echo "Directories entered: "

for dir in "${directories[@]}"; do 
	echo "$dir"
done
