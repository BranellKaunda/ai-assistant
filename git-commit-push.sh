#!/bin/bash
set -e
# This is script for git add, commit and push workflow

# Define colours for output
RED='\033[0;31m'
GREEN='\033[0;32m'
NC='\033[0m' # No Colour

echo "Welcome $USER! Beggining git workflow..."

git add .
echo "'git add .' ${GREEN}successful${NC}"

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
		echo "${RED}Error:${NC} Commit message cannot be empty for a new commit. Aborting"
		exit 1
	fi


	git commit -m "$MESSAGE" 
	git push origin main
fi


