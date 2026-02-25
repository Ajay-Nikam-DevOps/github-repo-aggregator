#!/bin/bash

# ==========================================================
# GitHub Repository Aggregator
# Merges all public repositories from a source user
# into a single target repository as folders.
# ==========================================================

set -e

SOURCE_USER=$1
TARGET_REPO=$2

if [ -z "$SOURCE_USER" ] || [ -z "$TARGET_REPO" ]; then
    echo "Usage: $0 <SOURCE_USERNAME> <TARGET_SSH_URL>"
    echo "Example:"
    echo "./merge-repos.sh ajay200123 git@github.com:username/repo.git"
    exit 1
fi

echo "========================================"
echo "Source User: $SOURCE_USER"
echo "Target Repo: $TARGET_REPO"
echo "========================================"

TARGET_DIR=$(basename -s .git "$TARGET_REPO")

echo "Cloning target repository..."
git clone "$TARGET_REPO"
cd "$TARGET_DIR"

# Install GitHub CLI if missing
if ! command -v gh &> /dev/null
then
    echo "Installing GitHub CLI..."
    sudo apt update
    sudo apt install gh -y
fi

# Check authentication
if ! gh auth status &> /dev/null
then
    echo "Please login to GitHub CLI"
    gh auth login
fi

echo "Fetching public repositories from $SOURCE_USER..."

for repo in $(gh repo list "$SOURCE_USER" --limit 1000 --public --json name -q '.[].name'); do
    echo "Processing: $repo"

    git clone "https://github.com/$SOURCE_USER/$repo.git" temp_repo

    mkdir -p "$repo"
    cp -r temp_repo/. "$repo/" 2>/dev/null || true

    rm -rf "$repo/.git"
    rm -rf temp_repo
done

echo "Checking for files larger than 100MB..."
find . -type f -size +100M -delete

echo "Committing changes..."
git add .
git commit -m "Merged all public repos from $SOURCE_USER into folders" || echo "Nothing to commit"

echo "Force pushing to main branch..."
git branch -M main
git push origin main --force

echo "========================================"
echo "✅ Process Completed Successfully!"
echo "========================================"
