#!/bin/bash
set -e
# This is script for git add, commit and push workflow

echo "Welcome $USER! Beggining git workflow..."

git add .
echo "'git add .' successful"

read -p "git commit --amend [y/N]?" CHOICE
read -p "Commit message (leave empty to keep previous message on amend): git -m " MESSAGE

if [[ ${CHOICE^^} == "Y*" ]]; then
	#Keep the previous message (-m) on --amend
	if [ -z "$MESSAGE"]; then
		git commit --amend --no-edit
	else 
	git commit --amend -m "$MESSAGE"
	fi
	git push origin main --force-with-lease 
else
	#Stop and warn if creating a new commit with an empty message
	if [ -z "$MESSAGE" ]; then
		echo "Error: Commit message cannot be empty for a new commit. Aborting"
		exit 1
	fi


	git commit -m "$MESSAGE" 
	git push origin main
fi


