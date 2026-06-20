#!/bin/bash
set -e

# Load .env
export $(grep -v '^#' .env | xargs)

if [ -z "$GITHUB_TOKEN" ] || [ "$GITHUB_TOKEN" = "your_personal_access_token_here" ]; then
  echo "Error: Set GITHUB_TOKEN in .env first"
  exit 1
fi

REMOTE="https://${GITHUB_USER}:${GITHUB_TOKEN}@github.com/${GITHUB_USER}/${GITHUB_REPO}.git"

git remote set-url origin "$REMOTE"
git push -u origin main
git remote set-url origin "https://github.com/${GITHUB_USER}/${GITHUB_REPO}.git"

echo "Pushed to https://github.com/${GITHUB_USER}/${GITHUB_REPO}"
