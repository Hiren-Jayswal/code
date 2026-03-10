#!/bin/bash
# Setup script to configure interviewstreet upstream remote
# and use the dataengineeringqa branch

set -e

UPSTREAM_URL="https://github.com/interviewstreet/code.git"
BRANCH="dataengineeringqa"

echo "Setting up interviewstreet upstream remote..."

# Add or update the upstream remote
if git remote get-url interviewstreet &>/dev/null; then
    git remote set-url interviewstreet "$UPSTREAM_URL"
    echo "Updated existing interviewstreet remote."
else
    git remote add interviewstreet "$UPSTREAM_URL"
    echo "Added interviewstreet remote."
fi

echo "Fetching $BRANCH branch from interviewstreet..."
git fetch interviewstreet "$BRANCH"

echo "Checking out $BRANCH branch..."
git checkout -B "$BRANCH" "interviewstreet/$BRANCH"

echo ""
echo "Done! You are now on the '$BRANCH' branch tracking interviewstreet/code."
echo "Run 'git push origin $BRANCH' to push to your fork."
