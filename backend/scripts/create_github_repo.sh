#!/usr/bin/env bash
# Usage:
#   ./create_github_repo.sh my-repo-name [public|private] [origin-remote-name]
# Example:
#   ./create_github_repo.sh ecommerce-mern-backend public origin

set -e

REPO_NAME="${1:-ecommerce-mern-backend}"
VISIBILITY="${2:-public}"       # public or private
REMOTE_NAME="${3:-origin}"
ROOT_DIR="$(cd "$(dirname "$0")/.." && pwd)"

# Check gh CLI
if ! command -v gh >/dev/null 2>&1; then
  echo "gh (GitHub CLI) is not installed. Install from https://cli.github.com/ and authenticate with 'gh auth login'."
  exit 1
fi

# Ensure authenticated
if ! gh auth status >/dev/null 2>&1; then
  echo "Please authenticate: gh auth login"
  exit 1
fi

cd "$ROOT_DIR"

# Init git if needed
if [ ! -d .git ]; then
  git init
  git add .
  git commit -m "Initial commit"
else
  # ensure there is at least one commit
  if ! git rev-parse --verify HEAD >/dev/null 2>&1; then
    git add .
    git commit -m "Initial commit"
  fi
fi

# Create repository on GitHub (under your user account)
echo "Creating repository '$REPO_NAME' (visibility: $VISIBILITY) on GitHub..."
gh repo create "$REPO_NAME" --"$VISIBILITY" --source=. --remote="$REMOTE_NAME" --push --confirm

echo "Repository created and pushed. Remote '$REMOTE_NAME' set to $(git remote get-url "$REMOTE_NAME")"
