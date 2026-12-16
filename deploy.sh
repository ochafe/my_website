#!/bin/sh

# If a command fails then the deploy stops
set -e

printf "\033[0;32mDeploying updates to GitHub...\033[0m\n"

# Build the project.
hugo -t ananke # if using a theme, replace with `hugo -t <YOURTHEME>`

# Go To Public folder
cd public

# Add changes to git.
git add .

# Commit changes (only if there are changes to commit)
msg="rebuilding site $(date)"
if [ -n "$*" ]; then
	msg="$*"
fi
git commit -m "$msg" || echo "No changes to commit in public"

# Push build repo
git push origin main

# Come back up to the Project Root and update submodule reference
cd ..
git add public
git commit -m "$msg" || echo "No submodule changes to commit"
git push origin main