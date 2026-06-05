#!/usr/bin/env bash
# Usage: ./push.sh https://github.com/<your-username>/aps-brats-website.git
set -e
if [ -z "$1" ]; then
  echo "Usage: ./push.sh <github-repo-url>"
  echo "Create an empty repo on github.com first (no README), then pass its URL."
  exit 1
fi
rm -rf .git
git init -b main
git config user.name "Tejas Dhole"
git config user.email "tejasdhole.work@gmail.com"
git add .
git commit -m "Initial commit: APS Brats landing page"
git remote add origin "$1"
git push -u origin main
echo "Done. Pushed to $1"
