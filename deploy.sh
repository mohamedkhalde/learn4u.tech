#!/usr/bin/env bash
# Usage: ./deploy.sh YOUR_GITHUB_USERNAME
set -e; cd "$(dirname "$0")"; U=${1:?GitHub username required}
[ -d .git ] || { git init; git branch -M main; }
git add .; git commit -m "Publish learn4u.tech" || true
git remote remove origin 2>/dev/null || true
git remote add origin "https://github.com/$U/learn4u.tech.git"; git push -u origin main
