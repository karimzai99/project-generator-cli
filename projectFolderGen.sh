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

files=() # empty array for files 

echo "enter file name (type 'done' to finish)"

while true
do
	read -p "File: " fileName

	if [ "$fileName" == "done" ]
	then
		break
	fi

	files+=("${fileName}")
done

echo "files enterd: "

for file in "${files[@]}"; do
	echo "$file"
done


# preview 
echo "Project name: $projectName"

echo "directories:"

for dir in  "${directories[@]}"; do 
	echo "- $dir"
done

echo "files"

for file in "${files[@]}"; do
	echo "- $file"
done

# confirmation to create or terminate 

read -p "Create this project? (y/n) " createChoice

if [ "$createChoice" == 'y' ] || [ "$createChoice" == "Y" ] 
then


		# directory making
		mkdir "$projectName"

		for dir in "${directories[@]}"; do 
			mkdir -p "$projectName/$dir"
		done


		### file making


		for file in "${files[@]}"; do

			parentDir=$(dirname "$file")
			mkdir -p "$projectName/$parentDir"
			touch "$projectName/$file"

		done

		#### git feature

		read -p "Do you want to initialize a Git repository? (y/n): " gitChoice 

		if [ "$gitChoice" == "y" ] || [ "$gitChoice" == "Y" ]
		then
			cd "$projectName"
			git init

		else 
			echo "Git Initialization skipped."
		fi

	else 
		echo "Project creation cancelled."
		exit
fi

